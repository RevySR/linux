/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 *
 * Copyright (c) [2018] by InvenSense, Inc.
 *
 * Permission to use, copy, modify, and/or distribute this software for any
 * purpose with or without fee is hereby granted.
 *
 * THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
 * WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
 * MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY
 * SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
 * WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION
 * OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF OR IN
 * CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
 *
 */
#include "aglink_gyro.h"
#include "aglink_debugfs.h"
#include "t3470_driver.h"
#include "debug.h"

static struct aglink_gyro_hwio_ops *hwio;
static inv_imu_device_t  imu_dev;

#define ICM_I2C_ADDR 0x69
#define SERIF_TYPE UI_I2C
#define t3470_GYRO_FS

struct icm_imu_pkt_t {
	u8 gyro_fs;
	u8 accel_fs;
//#define ACCEL_ODR_US   20000
//#define GYRO_ODR_US   20000
//	u8 discard_accel_samples; /* Indicates how many accel samples should be discarded */
//	u8 discard_gyro_samples; /* Indicates how many gyro samples should be discarded */
	u8 fifo_state;
	u32 pkt_num;
	u64 int_timestamp;
	u64 synctime_offset;
	struct gyro_pkt *gyro_dat;
};

static struct gyro_config gyro_attri;
struct icm_imu_pkt_t icm_pkt;

#define T3470_SPEED_CNT_MAX 12
#define T3470_SPEED_CNT_MIN 5

u32 gyro_speed[8] = {800000, 400000, 200000, 100000, 50000, 25000, 12500, 6250};

u8 t3470_fifo_data[FIFO_MAX_SIZE];

static void t3470_sleep_us(u32 us)
{
	usleep_range(us, us);
}

static char *t3470_get_gyro_fs(void)
{
	switch (icm_pkt.gyro_fs) {
	case GYRO_CONFIG0_AP_GYRO_FS_SEL_2000_DPS:
		return "2000dps";
	case GYRO_CONFIG0_AP_GYRO_FS_SEL_1000_DPS:
		return "1000dps";
	case GYRO_CONFIG0_AP_GYRO_FS_SEL_500_DPS:
		return "500dps";
	case GYRO_CONFIG0_AP_GYRO_FS_SEL_250_DPS:
		return "250dps";
	default:
		return "unknow";
	}
}

static char *t3470_get_accel_fs(void)
{
	switch (icm_pkt.accel_fs) {
	case ACCEL_CONFIG0_AP_ACCEL_FS_SEL_2_G:
		return "2g";
	case ACCEL_CONFIG0_AP_ACCEL_FS_SEL_4_G:
		return "4g";
	case ACCEL_CONFIG0_AP_ACCEL_FS_SEL_8_G:
		return "8g";
	case ACCEL_CONFIG0_AP_ACCEL_FS_SEL_16_G:
		return "16g";
	default:
		return "unknow";
	}
}

static s64 t3470_from_fs_to_uradps(s32 lsb)
{
	switch (icm_pkt.gyro_fs) {
	case GYRO_CONFIG0_AP_GYRO_FS_SEL_2000_DPS:
		return lsb * 1065; // 61 * pai(3.1415926535) / 180 * 1000 = urad/s // fs2000
	case GYRO_CONFIG0_AP_GYRO_FS_SEL_1000_DPS:
		return lsb * 532; // 30.5 * pai(3.1415926535) / 180 * 1000 = urad/s // fs1000
	case GYRO_CONFIG0_AP_GYRO_FS_SEL_500_DPS:
		return lsb * 267; // 15.3 * pai(3.1415926535) / 180 * 1000 = urad/s // fs500
	case GYRO_CONFIG0_AP_GYRO_FS_SEL_250_DPS:
		return lsb * 133; // 7.6 * pai(3.1415926535) / 180 * 1000 = urad/s // fs250
	default:
		return lsb;
	}
}

static s64 t3470_from_fs_to_ug(s32 lsb)
{
	switch (icm_pkt.accel_fs) {
	case ACCEL_CONFIG0_AP_ACCEL_FS_SEL_2_G:
		return lsb * 598; // 2 * 9.8 / 32768 * 1000000 // 2g
	case ACCEL_CONFIG0_AP_ACCEL_FS_SEL_4_G:
		return lsb * 1196; // 4 * 9.8 / 32768 * 1000000 // 4g
	case ACCEL_CONFIG0_AP_ACCEL_FS_SEL_8_G:
		return lsb * 2393; // 8 * 9.8 / 32768 * 1000000 // 8g
	case ACCEL_CONFIG0_AP_ACCEL_FS_SEL_16_G:
		return lsb * 4785; // 16 * 9.8 / 32768 * 1000000 // 16g
	default:
		return lsb;
	}
}

int t3470_read_reg(uint8_t reg, uint8_t *buf, uint32_t len)
{
	return hwio->read(ICM_I2C_ADDR, reg, buf, len);
}

int t3470_write_reg(uint8_t reg, const uint8_t *buf, uint32_t len)
{
	return hwio->write(ICM_I2C_ADDR, reg, buf, len);
}

static int configure_fifo(void)
{
	int rc = 0;
	inv_imu_int_state_t      int_config;
	inv_imu_fifo_config_t    fifo_config;

	/* FIFO configuration */
	rc |= inv_imu_get_fifo_config(&imu_dev, &fifo_config);
	fifo_config.gyro_en    = gyro_attri.gy_en;
	fifo_config.accel_en   = gyro_attri.xl_en;
	fifo_config.fifo_wm_th = gyro_attri.fifo_deep;
	fifo_config.fifo_depth = FIFO_DEPTH_1024;
	fifo_config.fifo_mode  = FIFO_CONFIG0_FIFO_MODE_STREAM;
	rc |= inv_imu_set_fifo_config(&imu_dev, &fifo_config);

	icm_pkt.int_timestamp = aglink_gyro_get_base_time();

	/* Interrupts configuration */
	memset(&int_config, INV_IMU_DISABLE, sizeof(int_config));
	int_config.INV_FIFO_THS = INV_IMU_ENABLE;
	// int_config.INV_UI_DRDY = INV_IMU_DISABLE;
	rc |= inv_imu_set_config_int(&imu_dev, INV_IMU_INT1, &int_config);

	return rc;
}

static int configure_power_mode(u8 use_ln)
{
	int rc = 0;

	switch (use_ln) {
	case AGLINK_GYRO_POWER_MODE_OFF:
		pr_err("Configure power mode AGLINK_GYRO_POWER_MODE_OFF nothing\n");
		break;
	case AGLINK_GYRO_POWER_MODE_SLEEP:
		rc |= inv_imu_set_accel_mode(&imu_dev, PWR_MGMT0_ACCEL_MODE_LP);
		rc |= inv_imu_set_gyro_mode(&imu_dev, PWR_MGMT0_GYRO_MODE_OFF);
		break;
	case AGLINK_GYRO_POWER_MODE_STANDBY:
		pr_err("Configure power mode AGLINK_GYRO_POWER_MODE_STANDBY nothing\n");
		break;
	case AGLINK_GYRO_POWER_MODE_ACTIVE:
		rc |= inv_imu_set_accel_mode(&imu_dev, PWR_MGMT0_ACCEL_MODE_LN);
		rc |= inv_imu_set_gyro_mode(&imu_dev, PWR_MGMT0_GYRO_MODE_LN);
		break;
	default:
		pr_err("Configure power mode unknow\n");
		break;
	}
	return rc;
}

static s32 t3470_probe(struct aglink_gyro_hwio_ops *gyro_hwio, struct gyro_config config)
{
	int rc = 0;
	uint8_t whoami;
	inv_imu_int_pin_config_t int_pin_config;
	//u32 imu_startup_time;

	hwio = gyro_hwio;

	imu_dev.transport.read_reg   = t3470_read_reg;
	imu_dev.transport.write_reg  = t3470_write_reg;
	imu_dev.transport.serif_type = SERIF_TYPE;
	imu_dev.transport.sleep_us   = t3470_sleep_us;

	inv_imu_get_who_am_i(&imu_dev, &whoami);

	if (INV_IMU_WHOAMI == whoami) {
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "get whoami[0x%x]\n", whoami);
		goto check_done;
	}

	gyro_printk(AGLINK_GYRO_DBG_ERROR, "get whoami[0x%x] failed\n", whoami);
	return INV_IMU_ERROR;

check_done:

	memset(&gyro_attri, 0x00, sizeof(gyro_attri));
	memcpy(&gyro_attri, &config, sizeof(gyro_attri));

	rc |= inv_imu_soft_reset(&imu_dev);

	if ((gyro_attri.gpio_num >= 0) && (gyro_attri.int_sel & GYRO_INT_MASK) == GYRO_INT1) {
		int_pin_config.int_polarity =
			gyro_attri.gpio_active ? INTX_CONFIG_POLARITY_HIGH : INTX_CONFIG_POLARITY_LOW;
		int_pin_config.int_mode     = INTX_CONFIG_MODE_PULSE;
		int_pin_config.int_drive    = INTX_CONFIG_DRIVE_PP;
		rc |= inv_imu_set_pin_config_int(&imu_dev, INV_IMU_INT1, &int_pin_config);
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "init int1\n");
	}

	/* Configure FSR (doesn't apply if FIFO is used in highres mode) */
#if IS_ENABLED(CONFIG_AG_LINK)
	icm_pkt.accel_fs = ACCEL_CONFIG0_AP_ACCEL_FS_SEL_16_G;
#else
	icm_pkt.accel_fs = ACCEL_CONFIG0_AP_ACCEL_FS_SEL_4_G;
#endif
	icm_pkt.gyro_fs = GYRO_CONFIG0_AP_GYRO_FS_SEL_2000_DPS;
	rc |= inv_imu_set_accel_fsr(&imu_dev, icm_pkt.accel_fs);
	rc |= inv_imu_set_gyro_fsr(&imu_dev, icm_pkt.gyro_fs);
	gyro_printk(AGLINK_GYRO_DBG_ALWY, "gyro fs: %s; accel fs: %s\n",
					t3470_get_gyro_fs(), t3470_get_accel_fs());

    /* Configure ODR */
	if (gyro_attri.speed > T3470_SPEED_CNT_MAX)
		gyro_attri.speed = T3470_SPEED_CNT_MAX;
	if (gyro_attri.speed < T3470_SPEED_CNT_MIN)
		gyro_attri.speed = T3470_SPEED_CNT_MIN;
	rc |= inv_imu_set_accel_frequency(&imu_dev, gyro_attri.speed);
	rc |= inv_imu_set_gyro_frequency(&imu_dev, gyro_attri.speed);

	/* Set BW = ODR/4 */
	rc |= inv_imu_set_accel_ln_bw(&imu_dev, IPREG_SYS2_REG_6_ACCEL_LPFBW_DIV_4);
	rc |= inv_imu_set_gyro_ln_bw(&imu_dev, IPREG_SYS1_REG_9_GYRO_LPFBW_DIV_4);

	/* Variable configuration */
#if IS_ENABLED(CONFIG_AG_LINK)
	rc |= configure_fifo();
#endif
	rc |= configure_power_mode(AGLINK_GYRO_POWER_MODE_ACTIVE);

	/* Discard N samples to ignore samples at sensor enabling time */
	//if (gyro_attri.xl_en) {
	//	imu_startup_time = inv_imu_get_accel_startup_time(
	//	    &imu_dev, gyro_attri.speed, PWR_MGMT0_ACCEL_MODE_LN);
	//	icm_pkt.discard_accel_samples = (imu_startup_time / ACCEL_ODR_US) + 1;
	//}

	//if (gyro_attri.gy_en) {
	//	imu_startup_time = inv_imu_get_gyro_startup_time(&imu_dev, gyro_attri.speed);
	//	icm_pkt.discard_gyro_samples = (imu_startup_time / GYRO_ODR_US) + 1;
	//}

	return rc;
}

static s32 t3470_remove(struct gyro_config config)
{
	return 0;
}

static s32 t3470_fifo_start(gyro_debug_get_info func_get_info)
{
	int rc = 0;

	func_get_info(&gyro_attri, gyro_speed[gyro_attri.speed - 5]);

#if !IS_ENABLED(CONFIG_AG_LINK)
	rc = configure_fifo();
#endif

	return rc;
}

static s32 t3470_fifo_stop(void)
{
	int rc = 0;
	inv_imu_int_state_t      int_config;

	memset(&int_config, INV_IMU_DISABLE, sizeof(int_config));
	rc |= inv_imu_set_config_int(&imu_dev, INV_IMU_INT1, &int_config);

	return rc;
}

static struct gyro_pkt *t3470_get_fifo_data(s16 *dat_cnt, gyro_check_data func_check_data)
{
	u8 pkt_cnt;
	u8 frame_count;
	u8 gyro_cnt, accel_cnt;
	__maybe_unused static uint8_t first_wm;
	s32 gyro_raw[3];
	s32 acc_raw[3];
	u16 pkt_idx;
	u64 sync_timestamp;
	inv_imu_fifo_data_t imu_fifo_data;
	u8 fifo_map;
	u8 *t3470_fifo_data_cur;
	uint64_t fifo_timestamp;

	sync_timestamp = aglink_gyro_get_base_time();

	inv_imu_get_frame_count(&imu_dev, &frame_count);

	if (frame_count <= 0)
		goto out;

	if (gyro_attri.xl_en && gyro_attri.gy_en) {
		if (frame_count % 2)
			frame_count -= 1;
		pkt_cnt = frame_count >> 1;
	} else {
		pkt_cnt = frame_count;
	}

	if ((u16)frame_count * FIFO_FRAME_SIZE > FIFO_MAX_SIZE)
		frame_count = FIFO_MAX_SIZE / FIFO_FRAME_SIZE;

	fifo_map = gyro_attri.xl_en | (gyro_attri.gy_en << 1);

	inv_imu_get_fifo_data(&imu_dev, frame_count, t3470_fifo_data);

	icm_pkt.synctime_offset = sync_timestamp - icm_pkt.int_timestamp;
	(void)do_div(icm_pkt.synctime_offset, pkt_cnt);

	if (first_wm) {
		icm_pkt.gyro_dat = (struct gyro_pkt *)aglink_gyro_zmalloc(pkt_cnt * sizeof(struct gyro_pkt));
		if (!icm_pkt.gyro_dat) {
			gyro_printk(AGLINK_GYRO_DBG_ERROR, "malloc gyro buffer failed\n");
			goto out;
		}
		*dat_cnt = pkt_cnt;
	} else {
		icm_pkt.gyro_dat = NULL;
		*dat_cnt = 0;
		first_wm = 1;
		icm_pkt.int_timestamp = sync_timestamp;
		goto out;
	}

	icm_pkt.pkt_num = 0;
	fifo_timestamp = 0;
	gyro_cnt = 0;
	accel_cnt = 0;

	t3470_fifo_data_cur = t3470_fifo_data;

	for (pkt_idx = 0; pkt_idx < pkt_cnt; pkt_idx++) {
read_sensor:
		inv_imu_parse_fifo_frame(&imu_dev, t3470_fifo_data_cur, &imu_fifo_data);
		t3470_fifo_data_cur += FIFO_FRAME_SIZE;
		if (imu_fifo_data.header.bits.accel && gyro_attri.xl_en) {
			acc_raw[0] = imu_fifo_data.sensor_data[0];
			acc_raw[1] = imu_fifo_data.sensor_data[1];
			acc_raw[2] = imu_fifo_data.sensor_data[2];
			icm_pkt.gyro_dat[icm_pkt.pkt_num].acc_dat.x =
				t3470_from_fs_to_ug(acc_raw[0]);
			icm_pkt.gyro_dat[icm_pkt.pkt_num].acc_dat.y =
				t3470_from_fs_to_ug(acc_raw[1]);
			icm_pkt.gyro_dat[icm_pkt.pkt_num].acc_dat.z =
				t3470_from_fs_to_ug(acc_raw[2]);
			if (icm_pkt.fifo_state & gyro_attri.xl_en)
				gyro_printk(AGLINK_GYRO_DBG_ERROR, "lost gyro data fifo state[%d]\n", icm_pkt.fifo_state);
			icm_pkt.fifo_state |= gyro_attri.xl_en;
			accel_cnt++;
		} else if (imu_fifo_data.header.bits.gyro && gyro_attri.gy_en) {
			gyro_raw[0] = imu_fifo_data.sensor_data[0];
			gyro_raw[1] = imu_fifo_data.sensor_data[1];
			gyro_raw[2] = imu_fifo_data.sensor_data[2];
			icm_pkt.gyro_dat[icm_pkt.pkt_num].gyr_dat.x =
				t3470_from_fs_to_uradps(gyro_raw[0]);
			icm_pkt.gyro_dat[icm_pkt.pkt_num].gyr_dat.y =
				t3470_from_fs_to_uradps(gyro_raw[1]);
			icm_pkt.gyro_dat[icm_pkt.pkt_num].gyr_dat.z =
				t3470_from_fs_to_uradps(gyro_raw[2]);
			if (icm_pkt.fifo_state & (gyro_attri.gy_en << 1))
				gyro_printk(AGLINK_GYRO_DBG_ERROR, "lost accel data fifo state[%d]\n", icm_pkt.fifo_state);
			icm_pkt.fifo_state |= (gyro_attri.gy_en << 1);
			gyro_cnt++;
		}

		if ((icm_pkt.fifo_state & fifo_map) != fifo_map)
			goto read_sensor;
		icm_pkt.fifo_state = 0;
		if (!fifo_timestamp)
			fifo_timestamp = icm_pkt.int_timestamp;
		else
			fifo_timestamp += icm_pkt.synctime_offset;
		icm_pkt.gyro_dat[icm_pkt.pkt_num].time = fifo_timestamp;
		func_check_data(icm_pkt.pkt_num, &icm_pkt.gyro_dat[icm_pkt.pkt_num]);
		icm_pkt.pkt_num++;
	}

	if (gyro_attri.xl_en && gyro_attri.gy_en && gyro_cnt != accel_cnt)
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "gyro[%d] not equal to accel[%d]\n", gyro_cnt, accel_cnt);

	icm_pkt.int_timestamp = sync_timestamp;

	return icm_pkt.gyro_dat;
out:
	return NULL;
}

/*
 * Floating-point operations are generally prohibited in kernel space due to
 * lack of FPU context saving and absence of libgcc/libm support.
 *
 * In AI-glass configurations, CONFIG_AG_LINK is enabled along with kernel
 * video encoding libraries (e.g., rt_media), which explicitly link against
 * libgcc, thereby providing the required software floating-point routines
 * (e.g., __divsf3, __muldf3) and allowing compilation to succeed.
 *
 * However, in always-on (standalone AG_GYRO) configurations, these libraries
 * are not linked, so any floating-point usage results in undefined reference
 * errors during linking.
 *
 * To ensure build compatibility across all configurations, floating-point
 * code must be avoided. This restriction is temporarily enforced by
 * disabling AG_GYRO features that depend on floating-point when
 * CONFIG_AG_LINK is not enabled.
 */
static u64 t3470_get_sample_speed(void)
{
#if IS_ENABLED(CONFIG_AG_LINK)
	u32 speed;
	u8 div;
	if (gyro_attri.speed > T3470_SPEED_CNT_MAX)
		return 0;
	div = 1;
	if (gyro_attri.xl_en && gyro_attri.gy_en)
		div = 2;
	speed = gyro_speed[gyro_attri.speed - 5];
	return ((u64)gyro_attri.fifo_deep / div * 1000000000) / (speed / 1000);
#else
	return 0;
#endif
}

static u64 t3470_set_low_power(u8 low_power)
{
	configure_power_mode(low_power);
	return 0;
}

struct gyro_ops t3470_ops = {
	.probe = t3470_probe,
	.remove = t3470_remove,
	.read_fifo_start = t3470_fifo_start,
	.read_fifo_stop = t3470_fifo_stop,
	.get_fifo_dat = t3470_get_fifo_data,
	.get_speed = t3470_get_sample_speed,
	.set_low_power = t3470_set_low_power,
};

