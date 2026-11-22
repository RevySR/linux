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
#include "icm42607_driver.h"
#include "debug.h"

static struct aglink_gyro_hwio_ops *hwio;
static inv_imu_device_t  imu_dev;

#define ICM_I2C_ADDR 0x69
#define SERIF_TYPE UI_I2C
#define ICM42607_GYRO_FS

struct icm_imu_pkt_t {
	u8 hires_en;
	u8 use_ln;
	u8 gyro_fs;
	u8 accel_fs;
	u32 pkt_num;
	u64 int_timestamp;
	u64 synctime_offset;
	struct gyro_pkt *gyro_dat;
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	/* gyro pkt system timestamp */
	u64 gyro_sys_ts;
	/* gyro pkt hardware device timestamp */
	u16 gyro_prev_ts;
	u64 gyro_sys_base_ts; //unit: us
	/* the base system timestamp of the first data packet
	 * from the gyro is obtained after being written to fifo_en.
	 */
	u64 gyro_read_ts; //unit: us
	u32 vin_frame_cnt;
	u64 vin_frame_ts;
	s32 trigger_source;
	u32 pkt_cnt;
	u32 rollover_num;
	u32 fsync_frame_cnt;
	u32 start_frame_cnt;
#endif
};

static struct gyro_config gyro_attri;
struct icm_imu_pkt_t icm_pkt;

static void sensor_event_cb(inv_imu_sensor_event_t *event, gyro_check_data func_check_data);
extern const struct icm_info icm42607_ids[];
extern const size_t icm42607_ids_arrsize;

#define ICM42607_SPEED_CNT_MAX 12
#define ICM42607_SPEED_CNT_MIN 5
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
/* ICM42607 gyroscope timestamp max numerical values, 16bit. */
#define ICM42607_GYRO_TIMESTAMP_MAX (65535)
#endif

u32 gyro_speed[8] = {1600000, 800000, 400000, 200000, 100000, 50000, 25000, 12500};

#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
/* The system timestamp written after fifo_en
 * is considered to be the system timestamp of the first packet of gyroscope data.
 */
void icm42607_write_fifo_en_done(void)
{
	icm_pkt.gyro_sys_base_ts = aglink_gyro_get_base_time();
	gyro_printk(AGLINK_GYRO_DBG_ALWY,
			"icm42607 write fifo_en done, gyro system base timestamp %llu\n",
			icm_pkt.gyro_sys_base_ts);
}
#endif

void inv_imu_sleep_us(u32 us)
{
	usleep_range(us, us);
}

uint64_t inv_imu_get_time_us(void)
{
	return div_u64(aglink_gyro_get_base_time(), NSEC_PER_USEC);
}

static char *icm42607_get_gyro_fs(void)
{
	switch (icm_pkt.gyro_fs) {
	case GYRO_CONFIG0_FS_SEL_2000dps:
		return "2000dps";
	case GYRO_CONFIG0_FS_SEL_1000dps:
		return "1000dps";
	case GYRO_CONFIG0_FS_SEL_500dps:
		return "500dps";
	case GYRO_CONFIG0_FS_SEL_250dps:
		return "250dps";
	default:
		return "unknow";
	}
}

static char *icm42607_get_accel_fs(void)
{
	switch (icm_pkt.accel_fs) {
	case ACCEL_CONFIG0_FS_SEL_2g:
		return "2g";
	case ACCEL_CONFIG0_FS_SEL_4g:
		return "4g";
	case ACCEL_CONFIG0_FS_SEL_8g:
		return "8g";
	case ACCEL_CONFIG0_FS_SEL_16g:
		return "16g";
	default:
		return "unknow";
	}
}

static s64 icm42607_from_fs_to_uradps(s32 lsb)
{
	switch (icm_pkt.gyro_fs) {
	case GYRO_CONFIG0_FS_SEL_2000dps:
		return lsb * 1065; // 61 * pai(3.1415926535) / 180 * 1000 = urad/s // fs2000
	case GYRO_CONFIG0_FS_SEL_1000dps:
		return lsb * 532; // 30.5 * pai(3.1415926535) / 180 * 1000 = urad/s // fs1000
	case GYRO_CONFIG0_FS_SEL_500dps:
		return lsb * 267; // 15.3 * pai(3.1415926535) / 180 * 1000 = urad/s // fs500
	case GYRO_CONFIG0_FS_SEL_250dps:
		return lsb * 133; // 7.6 * pai(3.1415926535) / 180 * 1000 = urad/s // fs250
	default:
		return lsb;
	}
}

static s64 icm42607_from_fs_to_ug(s32 lsb)
{
	switch (icm_pkt.accel_fs) {
	case ACCEL_CONFIG0_FS_SEL_2g:
		return lsb * 598; // 2 * 9.8 / 32768 * 1000000 // 2g
	case ACCEL_CONFIG0_FS_SEL_4g:
		return lsb * 1196; // 4 * 9.8 / 32768 * 1000000 // 4g
	case ACCEL_CONFIG0_FS_SEL_8g:
		return lsb * 2393; // 8 * 9.8 / 32768 * 1000000 // 8g
	case ACCEL_CONFIG0_FS_SEL_16g:
		return lsb * 4785; // 16 * 9.8 / 32768 * 1000000 // 16g
	default:
		return lsb;
	}
}

int icm42607_read_reg(struct inv_imu_serif *serif, uint8_t reg, uint8_t *buf, uint32_t len)
{
	return hwio->read(ICM_I2C_ADDR, reg, buf, len);
}

int icm42607_write_reg(struct inv_imu_serif *serif, uint8_t reg, const uint8_t *buf, uint32_t len)
{
	return hwio->write(ICM_I2C_ADDR, reg, buf, len);
}

static int configure_fifo(void)
{
	int rc = 0;
	inv_imu_interrupt_parameter_t int1_config = { (inv_imu_interrupt_value)0 };

	rc |= inv_imu_configure_fifo(&imu_dev, INV_IMU_FIFO_ENABLED);

	icm_pkt.int_timestamp = aglink_gyro_get_base_time();

	/*
	 * When CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN is enabled,
	 * the gyroscope FIFO data will be read actively by vin driver vsync trig,
	 * so there is no need to enable FIFO threshold interrupt.
	 */
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	rc |= inv_imu_configure_fifo_wm(&imu_dev, 0);
#else
	rc |= inv_imu_configure_fifo_wm(&imu_dev, gyro_attri.fifo_deep);
#endif

#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	int1_config.INV_FIFO_THS = INV_IMU_DISABLE;
#else
	/* Configure interrupts sources */
	int1_config.INV_FIFO_THS = INV_IMU_ENABLE;
#endif
	rc |= inv_imu_set_config_int1(&imu_dev, &int1_config);

	return rc;
}

static int configure_hires(u8 hires_en)
{
	int rc = 0;

	if (hires_en)
		rc |= inv_imu_enable_high_resolution_fifo(&imu_dev);
	else
		rc |= inv_imu_disable_high_resolution_fifo(&imu_dev);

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
		rc |= inv_imu_set_poweroff_mode(&imu_dev);
		break;
	case AGLINK_GYRO_POWER_MODE_STANDBY:
		pr_err("Configure power mode AGLINK_GYRO_POWER_MODE_STANDBY nothing\n");
		break;
	case AGLINK_GYRO_POWER_MODE_ACTIVE:
		rc |= inv_imu_enable_gyro_low_noise_mode(&imu_dev);
		rc |= inv_imu_enable_accel_low_noise_mode(&imu_dev);
		break;
	default:
		pr_err("Configure power mode unknow\n");
		break;
	}
	return rc;
}

static s32 icm42607_probe(struct aglink_gyro_hwio_ops *gyro_hwio, struct gyro_config config)
{
	int rc = 0;
	inv_imu_serif_t imu_serif;
	uint8_t whoami;
	inv_imu_int1_pin_config_t int1_pin_config;
	const struct icm_info *info;
	int tmp;

	hwio = gyro_hwio;

	imu_serif.context    = 0; /* no need */
	imu_serif.read_reg   = icm42607_read_reg;
	imu_serif.write_reg  = icm42607_write_reg;
	imu_serif.max_read   = 1024 * 32; /* maximum number of bytes allowed per serial read */
	imu_serif.max_write  = 1024 * 32; /* maximum number of bytes allowed per serial write */
	imu_serif.serif_type = SERIF_TYPE;

	inv_imu_init(&imu_dev, &imu_serif, sensor_event_cb);
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	inv_imu_register_fifo_en_done(&imu_dev, icm42607_write_fifo_en_done);
#endif

	inv_imu_get_who_am_i(&imu_dev, &whoami);

	for (tmp = 0; tmp < icm42607_ids_arrsize; tmp++) {
		info = &icm42607_ids[tmp];
		if (info->ids == whoami) {
			gyro_printk(AGLINK_GYRO_DBG_ALWY, "get whoami[0x%x] ic[%s]\n", info->ids, info->name);
			goto check_done;
		}
	}

	gyro_printk(AGLINK_GYRO_DBG_ERROR, "get whoami[0x%x] failed\n", whoami);
	return INV_ERROR;

check_done:

	memset(&gyro_attri, 0x00, sizeof(gyro_attri));
	memcpy(&gyro_attri, &config, sizeof(gyro_attri));

	if ((gyro_attri.gpio_num >= 0) && (gyro_attri.int_sel & GYRO_INT_MASK) == GYRO_INT1) {
		int1_pin_config.int_polarity =
			gyro_attri.gpio_active ? INT_CONFIG_INT1_POLARITY_HIGH : INT_CONFIG_INT1_POLARITY_LOW;
		int1_pin_config.int_mode     = INT_CONFIG_INT1_MODE_PULSED;
		int1_pin_config.int_drive    = INT_CONFIG_INT1_DRIVE_CIRCUIT_PP;
		rc |= inv_imu_set_pin_config_int1(&imu_dev, &int1_pin_config);
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "init int1\n");
	}

	/* Configure FSR (doesn't apply if FIFO is used in highres mode) */
#if IS_ENABLED(CONFIG_AG_LINK)
	icm_pkt.accel_fs = ACCEL_CONFIG0_FS_SEL_16g;
#else
	icm_pkt.accel_fs = ACCEL_CONFIG0_FS_SEL_4g;
#endif
	icm_pkt.gyro_fs = GYRO_CONFIG0_FS_SEL_2000dps;
	rc |= inv_imu_set_accel_fsr(&imu_dev, icm_pkt.accel_fs);
	rc |= inv_imu_set_gyro_fsr(&imu_dev, icm_pkt.gyro_fs);
	gyro_printk(AGLINK_GYRO_DBG_ALWY, "gyro fs: %s; accel fs: %s\n",
					icm42607_get_gyro_fs(), icm42607_get_accel_fs());

    /* Configure ODR */
	if (gyro_attri.speed > ICM42607_SPEED_CNT_MAX)
		gyro_attri.speed = ICM42607_SPEED_CNT_MAX;
	if (gyro_attri.speed < ICM42607_SPEED_CNT_MIN)
		gyro_attri.speed = ICM42607_SPEED_CNT_MIN;
	rc |= inv_imu_set_accel_frequency(&imu_dev, gyro_attri.speed);
	rc |= inv_imu_set_gyro_frequency(&imu_dev, gyro_attri.speed);

	rc |= inv_imu_config_apex(&imu_dev, SENSOR_APEX_DISABLE);

	icm_pkt.hires_en = 0;
	icm_pkt.use_ln = AGLINK_GYRO_POWER_MODE_ACTIVE;
	/* Variable configuration */
#if IS_ENABLED(CONFIG_AG_LINK)
	rc |= configure_fifo();
#endif
	rc |= configure_hires(icm_pkt.hires_en);
	rc |= configure_power_mode(icm_pkt.use_ln);

	return rc;
}

static s32 icm42607_remove(struct gyro_config config)
{
	return 0;
}

static s32 icm42607_fifo_start(gyro_debug_get_info func_get_info)
{
	int rc = 0;

	func_get_info(&gyro_attri, gyro_speed[gyro_attri.speed - 5]);
	inv_imu_enable_fsync(&imu_dev);

#if !IS_ENABLED(CONFIG_AG_LINK)
	rc = configure_fifo();
#endif

	return rc;
}

static s32 icm42607_fifo_stop(void)
{
	int rc = 0;
	inv_imu_interrupt_parameter_t int1_config = { (inv_imu_interrupt_value)0 };

	int1_config.INV_FIFO_THS = INV_IMU_DISABLE;
	rc |= inv_imu_set_config_int1(&imu_dev, &int1_config);

	rc |= inv_imu_configure_fifo(&imu_dev, INV_IMU_FIFO_DISABLED);

	inv_imu_disable_fsync(&imu_dev);
	return rc;
}

static void sensor_event_cb(inv_imu_sensor_event_t *event, gyro_check_data func_check_data)
{
	static uint64_t fifo_timestamp;
	static uint64_t last_init_timestamp;
	s32 gyro_raw[3];
	s32 acc_raw[3];
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	/* gyro pkt hradware device timestamp interval, unit: us */
	u16 gyro_timestamp_inerval = 0;
#endif

	/* Compute timestamp in us */
	if (last_init_timestamp != icm_pkt.int_timestamp) {
		fifo_timestamp = icm_pkt.int_timestamp;
		last_init_timestamp = icm_pkt.int_timestamp;
	} else {
		fifo_timestamp += icm_pkt.synctime_offset;
	}

	if (!icm_pkt.gyro_dat)
		return;

	icm_pkt.gyro_dat[icm_pkt.pkt_num].time = fifo_timestamp;

	if (icm_pkt.hires_en) {
		gyro_raw[0] = ((int32_t)event->gyro[0] << 4) | event->gyro_high_res[0];
		gyro_raw[1] = ((int32_t)event->gyro[1] << 4) | event->gyro_high_res[1];
		gyro_raw[2] = ((int32_t)event->gyro[2] << 4) | event->gyro_high_res[2];
		acc_raw[0] = ((int32_t)event->accel[0] << 4) | event->accel_high_res[0];
		acc_raw[1] = ((int32_t)event->accel[1] << 4) | event->accel_high_res[1];
		acc_raw[2] = ((int32_t)event->accel[2] << 4) | event->accel_high_res[2];

		icm_pkt.gyro_dat[icm_pkt.pkt_num].gyr_dat.x =
			icm42607_from_fs_to_uradps(gyro_raw[0]);
		icm_pkt.gyro_dat[icm_pkt.pkt_num].gyr_dat.y =
			icm42607_from_fs_to_uradps(gyro_raw[1]);
		icm_pkt.gyro_dat[icm_pkt.pkt_num].gyr_dat.z =
			icm42607_from_fs_to_uradps(gyro_raw[2]);
		icm_pkt.gyro_dat[icm_pkt.pkt_num].acc_dat.x =
			icm42607_from_fs_to_ug(acc_raw[0]);
		icm_pkt.gyro_dat[icm_pkt.pkt_num].acc_dat.y =
			icm42607_from_fs_to_ug(acc_raw[1]);
		icm_pkt.gyro_dat[icm_pkt.pkt_num].acc_dat.z =
			icm42607_from_fs_to_ug(acc_raw[2]);
	} else {
		gyro_raw[0] = event->gyro[0];
		gyro_raw[1] = event->gyro[1];
		gyro_raw[2] = event->gyro[2];
		acc_raw[0] = event->accel[0];
		acc_raw[1] = event->accel[1];
		acc_raw[2] = event->accel[2];
		icm_pkt.gyro_dat[icm_pkt.pkt_num].gyr_dat.x =
			icm42607_from_fs_to_uradps(gyro_raw[0]);
		icm_pkt.gyro_dat[icm_pkt.pkt_num].gyr_dat.y =
			icm42607_from_fs_to_uradps(gyro_raw[1]);
		icm_pkt.gyro_dat[icm_pkt.pkt_num].gyr_dat.z =
			icm42607_from_fs_to_uradps(gyro_raw[2]);
		icm_pkt.gyro_dat[icm_pkt.pkt_num].acc_dat.x =
			icm42607_from_fs_to_ug(acc_raw[0]);
		icm_pkt.gyro_dat[icm_pkt.pkt_num].acc_dat.y =
			icm42607_from_fs_to_ug(acc_raw[1]);
		icm_pkt.gyro_dat[icm_pkt.pkt_num].acc_dat.z =
			icm42607_from_fs_to_ug(acc_raw[2]);
	}

#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	/* Then gyro pkt timestamp use gyro hardware deivce timestamp interval + gyro base system timestamp. */
	icm_pkt.gyro_dat[icm_pkt.pkt_num].temp = 25000 + event->temperature * 1000 / 2;

	if (!icm_pkt.gyro_sys_ts) {
		icm_pkt.gyro_dat[icm_pkt.pkt_num].time = icm_pkt.gyro_sys_base_ts;
		icm_pkt.gyro_sys_ts = icm_pkt.gyro_sys_base_ts;
	} else {
		if (event->timestamp_fsync > icm_pkt.gyro_prev_ts) {
			gyro_timestamp_inerval = event->timestamp_fsync - icm_pkt.gyro_prev_ts;
		} else {
			gyro_timestamp_inerval = event->timestamp_fsync + 1;
			gyro_timestamp_inerval += (ICM42607_GYRO_TIMESTAMP_MAX - icm_pkt.gyro_prev_ts);
			icm_pkt.rollover_num++;
		}
		if (event->sensor_mask & (1 << INV_SENSOR_FSYNC_EVENT))
			icm_pkt.gyro_sys_ts = icm_pkt.gyro_sys_ts + 1250000;
		else
			icm_pkt.gyro_sys_ts = icm_pkt.gyro_sys_ts + (gyro_timestamp_inerval * 1000);
		icm_pkt.gyro_dat[icm_pkt.pkt_num].time = icm_pkt.gyro_sys_ts;
	}
	icm_pkt.gyro_dat[icm_pkt.pkt_num].time = div_u64(icm_pkt.gyro_dat[icm_pkt.pkt_num].time, NSEC_PER_USEC);
	if (event->sensor_mask & (1 << INV_SENSOR_FSYNC_EVENT)) {
		icm_pkt.gyro_prev_ts += 1250;
		if (icm_pkt.gyro_prev_ts > ICM42607_GYRO_TIMESTAMP_MAX) {
			icm_pkt.gyro_prev_ts -= ICM42607_GYRO_TIMESTAMP_MAX;
		}
		if (icm_pkt.fsync_frame_cnt == 0) {
			gyro_printk(AGLINK_GYRO_DBG_MSG, "first fsync frame cnt %d\n", icm_pkt.vin_frame_cnt);
			/* enable fifo_en when start_frame_cnt, start get fifo_data when start_frame_cnt + 1 */
			icm_pkt.fsync_frame_cnt = icm_pkt.start_frame_cnt + 1;
		} else {
			icm_pkt.fsync_frame_cnt++;
		}
	} else
		icm_pkt.gyro_prev_ts = event->timestamp_fsync;
	if (icm_pkt.pkt_num == (icm_pkt.pkt_cnt - 1))
		icm_pkt.gyro_dat[icm_pkt.pkt_num].fifo_last_one = 1;
	else
		icm_pkt.gyro_dat[icm_pkt.pkt_num].fifo_last_one = 0;
	/*if (event->sensor_mask & (1 << INV_SENSOR_FSYNC_EVENT))
		icm_pkt.gyro_dat[icm_pkt.pkt_num].vin_frame_cnt = icm_pkt.fsync_frame_cnt;
	else
		icm_pkt.gyro_dat[icm_pkt.pkt_num].vin_frame_cnt = icm_pkt.vin_frame_cnt;*/
	icm_pkt.gyro_dat[icm_pkt.pkt_num].vin_frame_cnt = icm_pkt.fsync_frame_cnt;
	icm_pkt.gyro_dat[icm_pkt.pkt_num].gyro_read_ts = div_u64(icm_pkt.gyro_read_ts, NSEC_PER_USEC);
	icm_pkt.gyro_dat[icm_pkt.pkt_num].vin_frame_ts = div_u64(icm_pkt.vin_frame_ts, NSEC_PER_USEC);
	icm_pkt.gyro_dat[icm_pkt.pkt_num].trigger_source = icm_pkt.trigger_source;
	icm_pkt.gyro_dat[icm_pkt.pkt_num].gyro_ts = event->timestamp_fsync;
	icm_pkt.gyro_dat[icm_pkt.pkt_num].sensor_mask = event->sensor_mask;
	icm_pkt.gyro_dat[icm_pkt.pkt_num].vin_frame_cnt_raw = icm_pkt.vin_frame_cnt;
#endif

	func_check_data(icm_pkt.pkt_num, &icm_pkt.gyro_dat[icm_pkt.pkt_num]);
	icm_pkt.pkt_num++;
}

static struct gyro_pkt *icm42607_get_fifo_data(s16 *dat_cnt, gyro_check_data func_check_data)
{
	int pkt_cnt;
	__maybe_unused static uint8_t first_wm;

	u64 sync_timestamp;

	pkt_cnt = inv_imu_get_frame_count(&imu_dev);
	if (pkt_cnt <= 0)
		goto out;

#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	icm_pkt.gyro_read_ts = aglink_gyro_get_base_time();
#endif
	sync_timestamp = aglink_gyro_get_base_time();

#if IS_ENABLED(CONFIG_AG_LINK)
	icm_pkt.synctime_offset = (sync_timestamp - icm_pkt.int_timestamp) / pkt_cnt;
#else
	if (pkt_cnt > 0) {
		icm_pkt.synctime_offset = sync_timestamp - icm_pkt.int_timestamp;
		(void)do_div(icm_pkt.synctime_offset, pkt_cnt);
	} else {
		icm_pkt.synctime_offset = 0;
	}
#endif

#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	icm_pkt.gyro_dat = (struct gyro_pkt *)aglink_gyro_zmalloc(pkt_cnt * sizeof(struct gyro_pkt));
	if (!icm_pkt.gyro_dat) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "malloc gyro buffer failed\n");
		goto out;
	}
	*dat_cnt = pkt_cnt;
#else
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
	}
#endif

	icm_pkt.pkt_num = 0;
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	icm_pkt.pkt_cnt = pkt_cnt;
#endif

	inv_imu_get_data_from_fifo(&imu_dev, pkt_cnt, func_check_data);

	icm_pkt.int_timestamp = sync_timestamp;
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	icm_pkt.pkt_cnt = 0;
#endif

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
static u64 icm42607_get_sample_speed(void)
{
#if IS_ENABLED(CONFIG_AG_LINK)
	u32 speed;
	if (gyro_attri.speed > ICM42607_SPEED_CNT_MAX)
		return 0;
	speed = gyro_speed[gyro_attri.speed - 5];
	return ((u64)gyro_attri.fifo_deep * 1000000000) / (speed / 1000);
#else
	return 0;
#endif
}

#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
static s32 icm42607_fifo_start_external(u32 start_frame_cnt, gyro_debug_get_info func_get_info)
{
	int ret;

	if (!gyro_init) {
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "gyro cap not enabled, skip fifo start\n");
		return 0;
	}

	func_get_info(&gyro_attri, gyro_speed[gyro_attri.speed - 5]);
	icm_pkt.gyro_sys_ts = 0;
	icm_pkt.gyro_prev_ts = 0;
	icm_pkt.gyro_sys_base_ts = 0;
	icm_pkt.rollover_num = 0;
	icm_pkt.fsync_frame_cnt = 0;
	icm_pkt.start_frame_cnt = start_frame_cnt;

	inv_imu_enable_fsync(&imu_dev);

	ret = inv_imu_fifo_en(&imu_dev);

	return ret;
}

static struct gyro_pkt *icm42607_get_fifo_data_external(s16 *dat_cnt, u64 vin_frame_ts,
									u32 vin_frame_cnt, int trigger_source, gyro_check_data func_check_data)
{
	struct gyro_pkt *pkt;

	if (!gyro_init) {
		*dat_cnt = 0;
		return NULL;
	}

	icm_pkt.vin_frame_cnt = vin_frame_cnt;
	icm_pkt.vin_frame_ts = vin_frame_ts;
	icm_pkt.trigger_source = trigger_source;
	pkt = icm42607_get_fifo_data(dat_cnt, func_check_data);

	return pkt;
}
#endif

static u64 icm42607_set_low_power(u8 low_power)
{
	configure_power_mode(low_power);
	return 0;
}

struct gyro_ops icm42607_ops = {
	.probe = icm42607_probe,
	.remove = icm42607_remove,
	.read_fifo_start = icm42607_fifo_start,
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	.read_fifo_start_external = icm42607_fifo_start_external,
	.get_fifo_dat_external = icm42607_get_fifo_data_external,
#endif
	.read_fifo_stop = icm42607_fifo_stop,
	.get_fifo_dat = icm42607_get_fifo_data,
	.get_speed = icm42607_get_sample_speed,
	.set_low_power = icm42607_set_low_power,
};

