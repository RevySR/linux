// SPDX-License-Identifier: GPL-2.0-only

#include <linux/err.h>
#include <linux/hwmon.h>
#include <linux/i2c.h>
#include <linux/init.h>
#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/of.h>
#include <linux/regmap.h>
#include <linux/sysfs.h>
#include <linux/platform_data/ina2xx.h>

/* INA238 register definitions */
#define INA238_CONFIG			0x0
#define INA238_ADC_CONFIG		0x1
#define INA238_SHUNT_CALIBRATION	0x2
#define INA238_SHUNT_VOLTAGE		0x4
#define INA238_BUS_VOLTAGE		0x5
#define INA238_DIE_TEMP			0x6
#define INA238_CURRENT			0x7
#define INA238_POWER			0x8
#define INA238_DIAG_ALERT		0xb
#define INA238_SHUNT_OVER_VOLTAGE	0xc
#define INA238_SHUNT_UNDER_VOLTAGE	0xd
#define INA238_BUS_OVER_VOLTAGE		0xe
#define INA238_BUS_UNDER_VOLTAGE	0xf
#define INA238_TEMP_LIMIT		0x10
#define INA238_POWER_LIMIT		0x11
#define INA238_DEVICE_ID		0x3f

#define INA238_CONFIG_ADCRANGE		BIT(4)

#define INA238_DIAG_ALERT_TMPOL		BIT(7)
#define INA238_DIAG_ALERT_SHNTOL	BIT(6)
#define INA238_DIAG_ALERT_SHNTUL	BIT(5)
#define INA238_DIAG_ALERT_BUSOL		BIT(4)
#define INA238_DIAG_ALERT_BUSUL		BIT(3)
#define INA238_DIAG_ALERT_POL		BIT(2)

#define INA238_REGISTERS		0x11

#define INA238_RSHUNT_DEFAULT		10000 /* uOhm */
#define INA238_RESISTOR_DEFAULT		10 /* mOhm */

#define INA238_DEFAULT_CURRENT		0x0
#define INA238_DEFAULT_VOLTAGE		0x0


#define INA238_CONFIG_DEFAULT		0x10

#define INA238_ADC_CONFIG_DEFAULT0	0xfb68
#define INA238_ADC_CONFIG_DEFAULT1	0xbb68
#define INA238_ADC_CONFIG_DEFAULT2	0xb002

#define INA238_DIAG_ALERT_DEFAULT	0x2000
#define INA238_CALIBRATION_VALUE0	12540
#define INA238_CALIBRATION_VALUE1	0x1000
#define INA238_CALIBRATION_VALUE2	0x400
#define INA238_FIXED_SHUNT		10000
#define CURRENT_LSB 	954

#define INA238_SHUNT_VOLTAGE_LSB	3125 /* 5 uV/lsb */
#define INA238_BUS_VOLTAGE_LSB		1953125 /* 195.3125 uV/lsb */
#define INA238_DIE_TEMP_LSB		7.8125 /* 125 mC/lsb */

#define INA238_USE_AVERAGE		1

static struct regmap_config ina238_regmap_config = {
	.max_register = INA238_REGISTERS,
	.reg_bits = 8,
	.val_bits = 16,
};

struct ina238_data {
	struct i2c_client *client;
	struct mutex config_lock;
	struct regmap *regmap;
	struct regmap *current_regmap;
	u32 rshunt;
	int gain;
	int store_current;
	int store_voltage;
	u32 shunt_resistor;
	int channel_id;
};

static ssize_t channel_id_show(struct device *dev, struct device_attribute *attr, char *buf)
{
    struct ina238_data *data = dev_get_drvdata(dev);
    return sprintf(buf, "%d\n", data->channel_id);
}
static DEVICE_ATTR_RO(channel_id);

static int ina238_read_reg24(const struct i2c_client *client, u8 reg, u32 *val)
{
	u8 data[3];
	int err;

	/* 24-bit register read */
	err = i2c_smbus_read_i2c_block_data(client, reg, 3, data);
	if (err < 0)
		return err;
	if (err != 3)
		return -EIO;
	*val = (data[0] << 16) | (data[1] << 8) | data[2];

	return 0;
}

static int ina238_read_reghigher24(const struct i2c_client *client, u8 reg, u32 *val)
{
	u8 data[3];
	int err;
	u32 res = 0;

	/* 24-bit register read */
	err = i2c_smbus_read_i2c_block_data(client, reg, 3, data);
	if (err < 0)
		return err;
	if (err != 3)
		return -EIO;

	res |= (((data[0] << 16) | (data[1] << 8) | data[2]) >> 4);
	*val = res;

	return 0;
}

static int ina238_set_curr_resistor(struct device *dev, long val)
{
	struct ina238_data *data = dev_get_drvdata(dev);

	if (val > 0) {
		data->shunt_resistor = (u32)val;
	} else {
		data->shunt_resistor = INA238_RESISTOR_DEFAULT;
	}

	return 0;
}

static int ina238_read_in(struct device *dev, u32 attr, int channel,
			  long *val)
{
	struct ina238_data *data = dev_get_drvdata(dev);
	int reg, mask;
	int regval;
	int err;
	long long temp_a;
	long long temp_b;

	switch (channel) {
	case 0:
		switch (attr) {
		case hwmon_in_input:
			reg = INA238_SHUNT_VOLTAGE;
			break;
		case hwmon_in_max:
			reg = INA238_SHUNT_OVER_VOLTAGE;
			break;
		case hwmon_in_min:
			reg = INA238_SHUNT_UNDER_VOLTAGE;
			break;
		case hwmon_in_max_alarm:
			reg = INA238_DIAG_ALERT;
			mask = INA238_DIAG_ALERT_SHNTOL;
			break;
		case hwmon_in_min_alarm:
			reg = INA238_DIAG_ALERT;
			mask = INA238_DIAG_ALERT_SHNTUL;
			break;
		default:
			return -EOPNOTSUPP;
		}
		break;
	case 1:
		switch (attr) {
		case hwmon_in_input:
			reg = INA238_BUS_VOLTAGE;
			break;
		case hwmon_in_max:
			reg = INA238_BUS_OVER_VOLTAGE;
			break;
		case hwmon_in_min:
			reg = INA238_BUS_UNDER_VOLTAGE;
			break;
		case hwmon_in_max_alarm:
			reg = INA238_DIAG_ALERT;
			mask = INA238_DIAG_ALERT_BUSOL;
			break;
		case hwmon_in_min_alarm:
			reg = INA238_DIAG_ALERT;
			mask = INA238_DIAG_ALERT_BUSUL;
			break;
		default:
			return -EOPNOTSUPP;
		}
		break;
	default:
		return -EOPNOTSUPP;
	}

	if ((reg == INA238_SHUNT_VOLTAGE) || (reg == INA238_BUS_VOLTAGE))
		err = ina238_read_reg24(data->client, reg, &regval);
	else
		err = regmap_read(data->regmap, reg, &regval);

	if (err < 0)
		return err;

	switch (attr) {
	case hwmon_in_input:
	case hwmon_in_max:
	case hwmon_in_min:
		/* signed register, value in mV */
		if ((reg == INA238_SHUNT_VOLTAGE) || (reg == INA238_BUS_VOLTAGE))
			regval = (s32)regval;
		else
			regval = (s16)regval;

		if (channel == 0) {
			/* gain of 1 -> LSB / 4 */
			temp_a = ((long long)(regval >> 4)) * (long long)INA238_SHUNT_VOLTAGE_LSB;
			temp_b = 10 * (1000 * (4 - data->gain + 1));
		} else {
			temp_a = ((long long)(regval >> 4)) * (long long)INA238_BUS_VOLTAGE_LSB;
			temp_b = 1000 * 10000;
		}
		*val = temp_a / temp_b;
		break;
	case hwmon_in_max_alarm:
	case hwmon_in_min_alarm:
		*val = !!(regval & mask);
		break;
	}

	data->store_voltage = (int)*val;

	return 0;
}

static int ina238_write_in(struct device *dev, u32 attr, int channel,
			   long val)
{
	struct ina238_data *data = dev_get_drvdata(dev);
	int regval;

	if (attr != hwmon_in_max && attr != hwmon_in_min)
		return -EOPNOTSUPP;
	/* convert decimal to register value */
	switch (channel) {
	case 0:
		regval = clamp_val(val, -163, 163);
		regval = (int)((regval * 1000 * (4 - data->gain + 1)) / (INA238_SHUNT_VOLTAGE_LSB) * 10);
		regval = clamp_val(regval, S16_MIN, S16_MAX);

		switch (attr) {
		case hwmon_in_max:
			return regmap_write(data->regmap,
					    INA238_SHUNT_OVER_VOLTAGE, regval);
		case hwmon_in_min:
			return regmap_write(data->regmap,
					    INA238_SHUNT_UNDER_VOLTAGE, regval);
		case hwmon_in_label:
			return ina238_set_curr_resistor(dev, val);
		default:
			return -EOPNOTSUPP;
		}
	case 1:
		/* signed value, positive values only. Clamp to max 102.396 V */
		regval = clamp_val(val, 0, 102396);
		regval = (int)(((regval * 1000) / INA238_BUS_VOLTAGE_LSB) * 10000);
		regval = clamp_val(regval, 0, 8388607);

		switch (attr) {
		case hwmon_in_max:
			return regmap_write(data->regmap,
					    INA238_BUS_OVER_VOLTAGE, regval);
		case hwmon_in_min:
			return regmap_write(data->regmap,
					    INA238_BUS_UNDER_VOLTAGE, regval);
		case hwmon_in_label:
			return ina238_set_curr_resistor(dev, val);
		default:
			return -EOPNOTSUPP;
		}
	default:
		return -EOPNOTSUPP;
	}
}

void print_current_with_3_decimal(s64 value)
{
    long integer_part, decimal_part;

    bool is_negative = (value < 0);
    if (is_negative)
		value = -value;

    integer_part = div_s64(value, 10000000);
    decimal_part = (value % 10000 + 5) / 10;
}

static long ina238_calculate_current(s32 regval, u32 shunt_resistor)
{
	s64 current_scaled;
	s32 current_20bit;
	long current_mA;

	if (shunt_resistor == 0)
		shunt_resistor = 10;

	current_20bit = (s32)(regval << 12) >> 12;

	current_scaled = (s64)current_20bit * 78125ULL;

	current_mA = div_s64(current_scaled + 5000000ULL, (s64)shunt_resistor * 1000000ULL);

	print_current_with_3_decimal(current_scaled);

	return current_mA;
}

static int ina238_read_current(struct device *dev, u32 attr, long *val)
{
	struct ina238_data *data = dev_get_drvdata(dev);
	s32 regval;
	int err;

	switch (attr) {
	case hwmon_curr_input:
		err = ina238_read_reghigher24(data->client, INA238_CURRENT, &regval);
		if (err < 0)
			return err;

		*val = ina238_calculate_current(regval, data->shunt_resistor);
		data->store_current = (int)*val;
		break;
	default:
		return -EOPNOTSUPP;
	}

	return 0;
}


static int ina238_read_power(struct device *dev, u32 attr, long *val)
{
	struct ina238_data *data = dev_get_drvdata(dev);
	s64 power_uw;
	s64 power_abs;
	long long decimal_part;
	long power;
	int regval;
	int err;

	switch (attr) {
	case hwmon_power_input:
		err = ina238_read_reg24(data->client, INA238_POWER, &regval);

		if (err)
			return err;

		/* calu power(mW) = regval * 0.025 */
		/* 0.025 = 25 / 1000 */
		/* power = (long)(regval * 25ULL + 500) / 1000;*/
		power_uw = (long)(data->store_voltage * data->store_current);
		power_abs = (power_uw < 0) ? -power_uw : power_uw;
		power = div_s64(power_abs + 500LL, 1000LL);
		decimal_part = power_abs % 1000LL;
		*val = clamp_val(power, 0, LONG_MAX);
		break;

	case hwmon_power_max:
		err = regmap_read(data->regmap, INA238_POWER_LIMIT, &regval);
		if (err)
			return err;

		/*Truncated 24-bit compare register, lower 8-bits are
		  truncated. Same conversion to/from uW as POWER register. */
		power = div_u64((regval << 8) * 1000ULL * INA238_FIXED_SHUNT *
			       data->gain, 20 * data->rshunt);
		*val = clamp_val(power, 0, LONG_MAX);
		break;
	case hwmon_power_max_alarm:
		err = regmap_read(data->regmap, INA238_DIAG_ALERT, &regval);
		if (err)
			return err;

		*val = !!(regval & INA238_DIAG_ALERT_POL);
		break;
	default:
		return -EOPNOTSUPP;
	}

	return 0;
}

static int ina238_write_power(struct device *dev, u32 attr, long val)
{
	struct ina238_data *data = dev_get_drvdata(dev);
	long regval;

	if (attr != hwmon_power_max)
		return -EOPNOTSUPP;

	/*Unsigned postive values. Compared against the 24-bit power register,
	 lower 8-bits are truncated. Same conversion to/from uW as POWER register.*/
	regval = clamp_val(val, 0, LONG_MAX);
	regval = div_u64(val * 20ULL * data->rshunt,
			 1000ULL * INA238_FIXED_SHUNT * data->gain);
	regval = clamp_val(regval >> 8, 0, U16_MAX);

	return regmap_write(data->regmap, INA238_POWER_LIMIT, regval);
}

static int ina238_read_temp(struct device *dev, u32 attr, long *val)
{
	struct ina238_data *data = dev_get_drvdata(dev);
	int regval;
	int err;

	switch (attr) {
	case hwmon_temp_input:
		err = regmap_read(data->regmap, INA238_DIE_TEMP, &regval);
		if (err)
			return err;

		/* Signed, bits 15-4 of register, result in mC */
		*val = (int)(((s16)regval >> 4) * (int)(INA238_DIE_TEMP_LSB * 10000) / 10000);
		break;
	case hwmon_temp_max:
		err = regmap_read(data->regmap, INA238_TEMP_LIMIT, &regval);
		if (err)
			return err;

		/* Signed, bits 15-4 of register, result in mC */
		*val = (int)(((s16)regval >> 4) * (int)(INA238_DIE_TEMP_LSB * 10000) / 10000);
		break;
	case hwmon_temp_max_alarm:
		err = regmap_read(data->regmap, INA238_DIAG_ALERT, &regval);
		if (err)
			return err;

		*val = !!(regval & INA238_DIAG_ALERT_TMPOL);
		break;
	default:
		return -EOPNOTSUPP;
	}

	return 0;
}

static int ina238_write_temp(struct device *dev, u32 attr, long val)
{
	struct ina238_data *data = dev_get_drvdata(dev);
	int regval;

	if (attr != hwmon_temp_max)
		return -EOPNOTSUPP;

	/* Signed, bits 15-4 of register */
	regval = (int)(((int)(val) / (int)(INA238_DIE_TEMP_LSB)) << 4);
	regval = clamp_val(regval, S16_MIN, S16_MAX) & 0xfff0;

	return regmap_write(data->regmap, INA238_TEMP_LIMIT, regval);
}

static int ina238_read(struct device *dev, enum hwmon_sensor_types type,
		       u32 attr, int channel, long *val)
{
	switch (type) {
	case hwmon_in:
		return ina238_read_in(dev, attr, channel, val);
	case hwmon_curr:
		return ina238_read_current(dev, attr, val);
	case hwmon_power:
		return ina238_read_power(dev, attr, val);
	case hwmon_temp:
		return ina238_read_temp(dev, attr, val);
	default:
		return -EOPNOTSUPP;
	}
	return 0;
}

static int ina238_write(struct device *dev, enum hwmon_sensor_types type,
		       u32 attr, int channel, long val)
{
	struct ina238_data *data = dev_get_drvdata(dev);
	int err;

	mutex_lock(&data->config_lock);

	switch (type) {
	case hwmon_in:
		err = ina238_write_in(dev, attr, channel, val);
		break;
	case hwmon_power:
		err = ina238_write_power(dev, attr, val);
		break;
	case hwmon_temp:
		err = ina238_write_temp(dev, attr, val);
		break;
	default:
		err = -EOPNOTSUPP;
		break;
	}

	mutex_unlock(&data->config_lock);
	return err;
}

static umode_t ina238_is_visible(const void *drvdata,
				 enum hwmon_sensor_types type,
				 u32 attr, int channel)
{
	switch (type) {
	case hwmon_in:
		switch (attr) {
		case hwmon_in_input:
		case hwmon_in_max_alarm:
		case hwmon_in_min_alarm:
			return 0444;
		case hwmon_in_max:
		case hwmon_in_min:
			return 0644;
		default:
			return 0;
		}
	case hwmon_curr:
		switch (attr) {
		case hwmon_curr_input:
			return 0444;
		default:
			return 0;
		}
	case hwmon_power:
		switch (attr) {
		case hwmon_power_input:
		case hwmon_power_max_alarm:
			return 0444;
		case hwmon_power_max:
			return 0644;
		default:
			return 0;
		}
	case hwmon_temp:
		switch (attr) {
		case hwmon_temp_input:
		case hwmon_temp_max_alarm:
			return 0444;
		case hwmon_temp_max:
			return 0644;
		default:
			return 0;
		}
	default:
		return 0;
	}
}

#define INA238_HWMON_IN_CONFIG (HWMON_I_INPUT | \
				HWMON_I_MAX | HWMON_I_MAX_ALARM | \
				HWMON_I_MIN | HWMON_I_MIN_ALARM)

static const struct hwmon_channel_info *ina238_info[] = {
	HWMON_CHANNEL_INFO(in,
			   /* 0: shunt voltage */
			   INA238_HWMON_IN_CONFIG,
			   /* 1: bus voltage */
			   INA238_HWMON_IN_CONFIG),
	HWMON_CHANNEL_INFO(curr,
			   /* 0: current through shunt */
			   HWMON_C_INPUT),
	HWMON_CHANNEL_INFO(power,
			   /* 0: power */
			   HWMON_P_INPUT | HWMON_P_MAX | HWMON_P_MAX_ALARM),
	HWMON_CHANNEL_INFO(temp,
			   /* 0: die temperature */
			   HWMON_T_INPUT | HWMON_T_MAX | HWMON_T_MAX_ALARM),
	NULL
};

static const struct hwmon_ops ina238_hwmon_ops = {
	.is_visible = ina238_is_visible,
	.read = ina238_read,
	.write = ina238_write,
};

static const struct hwmon_chip_info ina238_chip_info = {
	.ops = &ina238_hwmon_ops,
	.info = ina238_info,
};

static int ina238_probe(struct i2c_client *client)
{
	struct ina2xx_platform_data *pdata = dev_get_platdata(&client->dev);
	struct device *dev = &client->dev;
	struct device *hwmon_dev;
	struct ina238_data *data;
	int config;
	int ret;

	data = devm_kzalloc(dev, sizeof(*data), GFP_KERNEL);
	if (!data)
		return -ENOMEM;

	data->client = client;
	mutex_init(&data->config_lock);

	data->regmap = devm_regmap_init_i2c(client, &ina238_regmap_config);
	if (IS_ERR(data->regmap)) {
		dev_err(dev, "failed to allocate register map\n");
		return PTR_ERR(data->regmap);
	}

	/* load shunt value */
	data->rshunt = INA238_RSHUNT_DEFAULT;
	if (device_property_read_u32(dev, "shunt-resistor", &data->rshunt) < 0 && pdata)
		data->rshunt = pdata->shunt_uohms;
	if (data->rshunt == 0) {
		dev_err(dev, "invalid shunt resister value %u\n", data->rshunt);
		return -EINVAL;
	}

	/* load shunt gain value */
	if (device_property_read_u32(dev, "ti,shunt-gain", &data->gain) < 0)
		data->gain = 4;
	if (data->gain != 1 && data->gain != 4) {
		dev_err(dev, "invalid shunt gain value %u\n", data->gain);
		return -EINVAL;
	}

	if (device_property_read_u32(dev, "channel-id", &data->channel_id) < 0)
		data->channel_id = -1;  /* default is -1*/

	/* Setup CONFIG register */
	config = INA238_CONFIG_DEFAULT;
	if (data->gain == 1)
		config |= INA238_CONFIG_ADCRANGE; /* ADCRANGE = 1 is /1 */
	ret = regmap_write(data->regmap, INA238_CONFIG, config);
	printk("config ina238 register 0x%x value is 0x%x\n", INA238_CONFIG, config);
	if (ret < 0) {
		dev_err(dev, "error configuring the device: %d\n", ret);
		return -ENODEV;
	}

	/* Setup ADC_CONFIG register */
	if (INA238_USE_AVERAGE) {
		ret = regmap_write(data->regmap, INA238_ADC_CONFIG,
			   INA238_ADC_CONFIG_DEFAULT2);		/*use average mode*/
		printk("config ina238 register 0x%x value is 0x%x\n", INA238_ADC_CONFIG, INA238_ADC_CONFIG_DEFAULT2);
	} else {
		ret = regmap_write(data->regmap, INA238_ADC_CONFIG,
			   INA238_ADC_CONFIG_DEFAULT1);
		printk("config ina238 register 0x%x value is 0x%x\n", INA238_ADC_CONFIG, INA238_ADC_CONFIG_DEFAULT1);
	}
	if (ret < 0) {
		dev_err(dev, "error configuring the device: %d\n", ret);
		return -ENODEV;
	}

	/* Setup SHUNT_CALIBRATION register with fixed value */
	ret = regmap_write(data->regmap, INA238_SHUNT_CALIBRATION,
			   INA238_CALIBRATION_VALUE1);
	printk("config ina238 register 0x%x value is 0x%x\n", INA238_SHUNT_CALIBRATION, INA238_CALIBRATION_VALUE1);
	if (ret < 0) {
		dev_err(dev, "error configuring the device: %d\n", ret);
		return -ENODEV;
	}

	/* Setup alert/alarm configuration */
	ret = regmap_write(data->regmap, INA238_DIAG_ALERT,
			   0x1);
	printk("config ina238 register 0x%x value is 0x%x\n", INA238_DIAG_ALERT, 0x1);
	if (ret < 0) {
		dev_err(dev, "error configuring the device: %d\n", ret);
		return -ENODEV;
	}

	data->store_current = INA238_DEFAULT_CURRENT;
	data->store_voltage = INA238_DEFAULT_VOLTAGE;
	data->shunt_resistor = INA238_RESISTOR_DEFAULT;
	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name, data,
							 &ina238_chip_info,
							 NULL);
	if (IS_ERR(hwmon_dev))
		return PTR_ERR(hwmon_dev);

	ret = device_create_file(hwmon_dev, &dev_attr_channel_id);
	if (ret) {
		dev_err(dev, "failed to create channel_id sysfs entry\n");
		return ret;
	}

	dev_info(dev, "power monitor %s (Rshunt = %u uOhm, gain = %u)\n",
		 client->name, data->rshunt, data->gain);

	return 0;
}

static const struct i2c_device_id ina238_id[] = {
	{ "ina238", 0 },
	{ }
};
MODULE_DEVICE_TABLE(i2c, ina238_id);

static const struct of_device_id __maybe_unused ina238_of_match[] = {
	{ .compatible = "ti,ina238" },
	{ },
};
MODULE_DEVICE_TABLE(of, ina238_of_match);

static struct i2c_driver ina238_driver = {
	.class		= I2C_CLASS_HWMON,
	.driver = {
		.name	= "ina238",
		.of_match_table = of_match_ptr(ina238_of_match),
	},
	.probe_new		= ina238_probe,
	.id_table	= ina238_id,
};

module_i2c_driver(ina238_driver);

MODULE_LICENSE("GPL");
MODULE_AUTHOR("Nathan Rossi <nathan.rossi@digi.com>");
MODULE_DESCRIPTION("ina238 driver");
