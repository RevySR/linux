# sunxi_dram_info Driver

Sunxi DRAM Information Driver - Provides DDR parameters through sysfs interface.

## Overview

This driver reads DRAM parameters from the device tree (`/dram` node) and exposes them via sysfs for userspace tools (like mtop) to access.

## Supported Platforms

| Platform | Compatible String | Bit Width Para | 16bit Code | 32bit Code |
|----------|-------------------|----------------|------------|------------|
| sun50iw15p1 | allwinner,sun50iw15p1 | dram_para07 | 1 | 0 |
| sun252iw1p1 | allwinner,sun252iw1p1 | dram_para04 | 2 | 3 |

## Sysfs Interface

```
/sys/class/dram/dram_info/
  |-- dram_clk       # DDR clock frequency in MHz
  |-- dram_type      # DDR type (DDR2/DDR3/DDR4/LPDDR2/LPDDR3/LPDDR4/LPDDR5)
  |-- dram_width     # Bus width in bits (16/32)
  |-- dram_bandwidth # Theoretical bandwidth in MB/s
  `-- dram_platform  # Detected platform name (for debugging)
```

## How to Add a New Platform

### Step 1: Understand Your Platform's DRAM Parameters

You need to determine how your platform encodes the DRAM bus width. Check the following sources:

#### Option A: Check device tree (DTS/DTSI)
```bash
# Search for dram_para in your board's DTS file
grep -r "dram_para0" device/config/chips/<chip>/configs/<board>/linux-6.6-xuantie/board.dts
```

Example output:
```dts
&dram {
    dram_para00 = <1056>;      /* Clock in MHz */
    dram_para01 = <8>;         /* DDR type: 8=LPDDR4 */
    dram_para04 = <0x000000d2>; /* Bus width encoded here */
};
```

#### Option B: Check sys_config.fex
```bash
# Search for dram_para in sys_config.fex
grep -E "^dram_(para[0-9]+|type|clk)" device/config/chips/<chip>/configs/<board>/sys_config.fex
```

Example output:
```ini
[dram_para]
dram_clk = 1056
dram_type = 8
dram_para1 = 0x000010d2
...
```

### Step 2: Decode the Bus Width

You need to determine which `dram_para` contains the bus width information and how to decode it:

1. **Identify the parameter index**: Check which `dram_paraXX` contains the bus width encoding

2. **Decode the value**: Look at the value and understand the encoding:
   - For sun50iw15 series: check `dram_para07`, `(value & 0x0F) == 0` => 32bit, `== 1` => 16bit
   - For sun252iw1 series: check `dram_para04`, `(value & 0x7) == 2` => 16bit, `== 3` => 32bit

3. **Document your findings**:
   - Which `dram_para` index contains the width info
   - What mask to apply
   - What values represent 16-bit vs 32-bit

### Step 3: Modify the Driver

Edit `sunxi_dram_info.c` and add your platform to the `platform_table[]` array:

```c
static const struct dram_param_mapping platform_table[] = {
    // ... existing entries ...

    {
        .platform = PLATFORM_SUNXXXXP1,
        .compatible = "allwinner,sunxxxxp1",  // Must match device tree compatible
        .width_para_index = N,    // Which dram_para (0-31)
        .width_16bit_code = X,    // Value for 16-bit width
        .width_32bit_code = Y,    // Value for 32-bit width
        .width_mask = 0xZ,        // Mask to apply before comparison
    },

    { /* sentinel */ }
};
```

You also need to add a new enum value in `enum sunxi_platform_type`:

```c
enum sunxi_platform_type {
    PLATFORM_UNKNOWN = 0,
    PLATFORM_SUN50IW15P1,
    PLATFORM_SUN252IW1P1,
    PLATFORM_SUNXXXXP1,      // Add your new platform
};
```

### Step 4: Verify Device Tree

Make sure your platform's device tree has the `/dram` node with the required properties:

```dts
&dram {
    dram_para00 = <1056>;   /* Clock in MHz */
    dram_para01 = <8>;      /* DDR type (2=DDR2, 3=DDR3, 8=LPDDR4, etc.) */
    dram_para04 = <0x...>;  /* Bus width encoding */
};
```

### Step 5: Build and Test

```bash
# Check sysfs output
cat /sys/class/dram/dram_info/dram_clk
cat /sys/class/dram/dram_info/dram_type
cat /sys/class/dram/dram_info/dram_width
cat /sys/class/dram/dram_info/dram_bandwidth
cat /sys/class/dram/dram_info/dram_platform
```

## FAQ

### "Failed to find dram node"
The device tree doesn't have a `/dram` node. Check your board's DTS file:
```dts
&dram {
    dram_para00 = <...>;
    dram_para01 = <...>;
};
```

### "Failed to read dram_paraXX"
The specific `dram_para` property doesn't exist in the device tree. Verify the property name and index.

### Wrong bus width detected
The encoding for your platform may be different. Check the actual value in the device tree and verify the encoding logic.

### Check platform detection
```bash
cat /sys/class/dram/dram_info/dram_platform
```
If it shows "unknown", the platform detection failed. Check the compatible string in your device tree matches what you added in `platform_table`.

## References

- [mtop utility](../../platform/allwinner/utils/mtop/) - Userspace tool that uses this driver
