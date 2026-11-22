// SPDX-License-Identifier: GPL-2.0-or-later
/* Copyright(c) 2025 - 2028 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner's ALSA SoC Audio driver
 *
 * Copyright (c) 2025, huhaoxin <huhaoxin@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or (at your option) any later version.
 */

#define SUNXI_MODNAME		"sound-ahub-mach"
#include "snd_sunxi_log.h"
#include <linux/module.h>
#include <linux/time.h>
#include <sound/soc.h>
#include <sound/jack.h>

#include "snd_sunxi_adapter.h"
#include "snd_sunxi_common.h"
#include "snd_sunxi_jack.h"
#include "snd_sunxi_ahub_mach_utils.h"

#define DAI		"sound-dai"
#define CELL		"#sound-dai-cells"
#define PREFIX		"soundcard-mach,"

#define DRV_NAME	"sunxi-snd-ahub-mach"

static LIST_HEAD(module_list);
static unsigned int g_module_cnt;

static int simple_soc_probe(struct snd_soc_card *card)
{
	struct asoc_simple_priv *priv = snd_soc_card_get_drvdata(card);
	int ret;

	SND_LOG_DEBUG("\n");

	if (!priv) {
		SND_LOG_ERR("snd_soc_card priv invailed\n");
		return -1;
	}

	if (priv->jack_support) {
		ret = snd_sunxi_jack_register(card, priv->jack_support);
		if (ret < 0) {
			SND_LOG_ERR("jack init failed\n");
			return ret;
		}
	}

	return 0;
}

static int simple_soc_remove(struct snd_soc_card *card)
{
	struct asoc_simple_priv *priv = snd_soc_card_get_drvdata(card);

	SND_LOG_DEBUG("\n");

	if (!priv) {
		SND_LOG_ERR("snd_soc_card priv invailed\n");
		return -1;
	}

	if (priv->jack_support)
		snd_sunxi_jack_unregister(card, priv->jack_support);

	return 0;
}

static void asoc_simple_shutdown(struct snd_pcm_substream *substream)
{
}

static int asoc_simple_startup(struct snd_pcm_substream *substream)
{
	struct snd_soc_pcm_runtime *rtd = substream->private_data;
	struct asoc_simple_priv *priv = snd_soc_card_get_drvdata(rtd->card);
	if (priv->wait_time)
		sunxi_adpt_wait_time_conv(substream, priv->wait_time);
	return 0;
}

static int asoc_simple_hw_params(struct snd_pcm_substream *substream,
				 struct snd_pcm_hw_params *params)
{
	struct snd_soc_pcm_runtime *rtd = substream->private_data;
	struct snd_soc_dai *codec_dai;
	struct snd_soc_dai *cpu_dai = sunxi_adpt_rtd_cpu_dai(rtd);
	struct asoc_simple_priv *priv = snd_soc_card_get_drvdata(rtd->card);
	struct snd_soc_dai_link *dai_link = simple_priv_to_link(priv, rtd->num);
	struct simple_dai_props *dai_props = simple_priv_to_props(priv, rtd->num);
	struct asoc_simple_dai *dais = simple_priv_to_dais(priv, rtd->num);
	unsigned int mclk = 0;
	unsigned int cpu_pll_clk;
	unsigned int codec_fp;
	unsigned int codec_pllin_clk, codec_pllout_clk;
	unsigned int cpu_bclk_ratio, codec_bclk_ratio;
	unsigned int freq_point;
	int cpu_clk_div, codec_clk_div;
	int i, ret = 0;

	switch (params_rate(params)) {
	case 8000:
	case 12000:
	case 16000:
	case 24000:
	case 32000:
	case 48000:
	case 64000:
	case 96000:
	case 192000:
		freq_point = 24576000;
		codec_fp = dai_props->codec_pll_fp[1];
		break;
	case 11025:
	case 22050:
	case 44100:
	case 88200:
	case 176400:
		freq_point = 22579200;
		codec_fp = dai_props->codec_pll_fp[0];
		break;
	default:
		SND_LOG_ERR("Invalid rate %d\n", params_rate(params));
		return -EINVAL;
	}

	/* for cpudai pll clk */
	cpu_pll_clk	= freq_point * dai_props->cpu_pll_fs;
	cpu_clk_div	= cpu_pll_clk / params_rate(params);
	if (dai_props->codec_pllin_mode == 0) {			/* fp * fs mode */
		codec_pllin_clk = freq_point * dai_props->codec_pllin_fs;
	} else if (dai_props->codec_pllin_mode == 1) {		/* codec-fp * fs mode */
		codec_pllin_clk = codec_fp * dai_props->codec_pllin_fs;
	} else if (dai_props->codec_pllin_mode == 2) {		/* bclk mode */
		codec_pllin_clk = params_rate(params) * dais->slot_width * dais->slots;
	} else {
		SND_LOG_ERR("Invalid codec pllin mode\n");
		return -1;
	}

	if (dai_props->codec_pllout_mode == 0) {		/* fp * fs mode */
		codec_pllout_clk = freq_point * dai_props->codec_pllout_fs;
	} else if (dai_props->codec_pllout_mode == 1) {		/* codec-fp * fs mode */
		codec_pllout_clk = codec_fp * dai_props->codec_pllout_fs;
	} else if (dai_props->codec_pllout_mode == 2) {		/* bclk mode */
		codec_pllout_clk = params_rate(params) * dais->slot_width * dais->slots;
	} else {
		SND_LOG_ERR("Invalid codec pllout mode\n");
		return -1;
	}
	codec_clk_div	= codec_pllout_clk / params_rate(params);
	SND_LOG_DEBUG("freq point   : %u\n", freq_point);
	SND_LOG_DEBUG("cpu pllclk   : %u\n", cpu_pll_clk);
	SND_LOG_DEBUG("codec pllin_clk : %u\n", codec_pllin_clk);
	SND_LOG_DEBUG("codec pllout_clk : %u\n", codec_pllout_clk);
	SND_LOG_DEBUG("cpu clk_div  : %u\n", cpu_clk_div);
	SND_LOG_DEBUG("codec clk_div: %u\n", codec_clk_div);

	if (cpu_dai->driver->ops && cpu_dai->driver->ops->set_pll) {
		ret = snd_soc_dai_set_pll(cpu_dai, substream->stream, 0,
					  cpu_pll_clk, cpu_pll_clk);
		if (ret) {
			SND_LOG_ERR("cpu_dai set pllclk failed\n");
			return ret;
		}
	} else if (cpu_dai->component->driver->set_pll) {
		ret = snd_soc_component_set_pll(cpu_dai->component, substream->stream, 0,
						cpu_pll_clk, cpu_pll_clk);
		if (ret) {
			SND_LOG_ERR("cpu_dai set pllclk failed\n");
			return ret;
		}
	}
	sunxi_adpt_rtd_codec_dai(rtd, i, codec_dai) {
		if (codec_dai->driver->ops && codec_dai->driver->ops->set_pll) {
			ret = snd_soc_dai_set_pll(codec_dai, substream->stream, 0,
						  codec_pllin_clk, codec_pllout_clk);
			if (ret) {
				SND_LOG_ERR("codec_dai set pllclk failed\n");
				return ret;
			}
		} else if (codec_dai->component->driver->set_pll) {
			ret = snd_soc_component_set_pll(codec_dai->component, substream->stream, 0,
							codec_pllin_clk, codec_pllout_clk);
			if (ret) {
				SND_LOG_ERR("codec_dai set pllclk failed\n");
				return ret;
			}
		}
	}

	if (cpu_dai->driver->ops && cpu_dai->driver->ops->set_clkdiv) {
		ret = snd_soc_dai_set_clkdiv(cpu_dai, 0, cpu_clk_div);
		if (ret) {
			SND_LOG_ERR("cpu_dai set clk_div failed\n");
			return ret;
		}
	}
	sunxi_adpt_rtd_codec_dai(rtd, i, codec_dai) {
		if (codec_dai->driver->ops && codec_dai->driver->ops->set_clkdiv) {
			ret = snd_soc_dai_set_clkdiv(codec_dai, 0, codec_clk_div);
			if (ret) {
				SND_LOG_ERR("cadec_dai set clk_div failed.\n");
				return ret;
			}
		}
	}

	/* use for i2s/pcm only */
	if (!(dais->slots && dais->slot_width))
		return 0;

	/* for cpudai & codecdai mclk */
	if (dai_props->mclk_fp[0] == 0 && dai_props->mclk_fp[1] == 0)
		mclk = params_rate(params) * dai_props->mclk_fs;
	else if (freq_point == 22579200)
		mclk = dai_props->mclk_fp[0] * dai_props->mclk_fs;
	else if (freq_point == 24576000)
		mclk = dai_props->mclk_fp[1] * dai_props->mclk_fs;
	cpu_bclk_ratio = cpu_pll_clk / (params_rate(params) * dais->slot_width * dais->slots);
	codec_bclk_ratio = codec_pllout_clk / (params_rate(params)
			   * dais->slot_width * dais->slots);
	SND_LOG_DEBUG("mclk-fs         : %u\n", dai_props->mclk_fs);
	SND_LOG_DEBUG("mclk-fp0        : %u\n", dai_props->mclk_fp[0]);
	SND_LOG_DEBUG("mclk-fp1        : %u\n", dai_props->mclk_fp[1]);
	SND_LOG_DEBUG("mclk            : %u\n", mclk);
	SND_LOG_DEBUG("cpu_bclk_ratio  : %u\n", cpu_bclk_ratio);
	SND_LOG_DEBUG("codec_bclk_ratio: %u\n", codec_bclk_ratio);

	ret = snd_sunxi_extparam_set_state_sync(rtd->card->name, EXTPARAM_ID_DAI_UCFMT,
						(void *)&dai_props->dai_ucfmt);
	if (ret) {
		SND_LOG_ERR("extparam set state sync failed\n");
		return ret;
	}

	if (cpu_dai->driver->ops && cpu_dai->driver->ops->set_sysclk) {
		ret = snd_soc_dai_set_sysclk(cpu_dai, 0, mclk, SND_SOC_CLOCK_OUT);
		if (ret) {
			SND_LOG_ERR("cpu_dai set sysclk(mclk) failed\n");
			return ret;
		}
	}
	sunxi_adpt_rtd_codec_dai(rtd, i, codec_dai) {
		if (codec_dai->driver->ops && codec_dai->driver->ops->set_sysclk) {
			ret = snd_soc_dai_set_sysclk(codec_dai, 0, mclk, SND_SOC_CLOCK_IN);
			if (ret) {
				SND_LOG_ERR("cadec_dai set sysclk(mclk) failed\n");
				return ret;
			}
		}
	}

	if (cpu_dai->driver->ops && cpu_dai->driver->ops->set_bclk_ratio) {
		ret = snd_soc_dai_set_bclk_ratio(cpu_dai, cpu_bclk_ratio);
		if (ret) {
			SND_LOG_ERR("cpu_dai set bclk failed\n");
			return ret;
		}
	}
	sunxi_adpt_rtd_codec_dai(rtd, i, codec_dai) {
		if (codec_dai->driver->ops && codec_dai->driver->ops->set_bclk_ratio) {
			ret = snd_soc_dai_set_bclk_ratio(codec_dai, codec_bclk_ratio);
			if (ret) {
				SND_LOG_ERR("codec_dai set bclk failed\n");
				return ret;
			}
		}
	}

	if (cpu_dai->driver->ops && cpu_dai->driver->ops->set_fmt) {
		ret = snd_soc_dai_set_fmt(cpu_dai, dai_link->dai_fmt);
		if (ret) {
			SND_LOG_ERR("cpu dai set fmt failed\n");
			return ret;
		}
	}
	sunxi_adpt_rtd_codec_dai(rtd, i, codec_dai) {
		if (codec_dai->driver->ops && codec_dai->driver->ops->set_fmt) {
			ret = snd_soc_dai_set_fmt(codec_dai, dai_link->dai_fmt);
			if (ret) {
				SND_LOG_ERR("codec dai set fmt failed\n");
				return ret;
			}
		}
	}

	if (cpu_dai->driver->ops && cpu_dai->driver->ops->set_tdm_slot) {
		ret = snd_soc_dai_set_tdm_slot(cpu_dai, 0, 0, dais->slots, dais->slot_width);
		if (ret) {
			SND_LOG_ERR("cpu dai set tdm slot failed\n");
			return ret;
		}
	}
	sunxi_adpt_rtd_codec_dai(rtd, i, codec_dai) {
		if (codec_dai->driver->ops && codec_dai->driver->ops->set_tdm_slot) {
			ret = snd_soc_dai_set_tdm_slot(codec_dai, 0, 0, dais->slots,
							dais->slot_width);
			if (ret) {
				SND_LOG_ERR("codec dai set tdm slot failed\n");
				return ret;
			}
		}
	}

	return 0;
}

static struct snd_soc_ops simple_ops = {
	.startup = asoc_simple_startup,
	.shutdown = asoc_simple_shutdown,
	.hw_params = asoc_simple_hw_params,
};

static int asoc_simple_dai_init(struct snd_soc_pcm_runtime *rtd)
{
	int i, j;
	struct snd_soc_dai *codec_dai;
	struct snd_soc_dai *cpu_dai;
	struct snd_soc_component *component;
	struct snd_soc_dapm_context *dapm;
	struct snd_soc_card *card = rtd->card;
	const struct snd_kcontrol_new *controls = card->controls;
	struct snd_soc_dapm_widget *w;
	char prefixed_pin[80];
	const char *pin_name;
	const char *prefix;

	sunxi_adpt_rtd_codec_dai(rtd, i, codec_dai) {
		component = codec_dai->component;
		dapm = &component->dapm;
		prefix = component->name_prefix;
		for (j = 0; j < card->num_controls; j++) {
			if (controls[j].info == snd_soc_dapm_info_pin_switch) {
				if (prefix) {
					snprintf(prefixed_pin, sizeof(prefixed_pin), "%s %s",
						prefix, (const char *)controls[j].private_value);
					pin_name = prefixed_pin;
				} else {
					pin_name = (const char *)controls[j].private_value;
				}
				list_for_each_entry(w, &card->widgets, list)
					if (!strcmp(w->name, pin_name) && w->dapm == dapm)
						snd_soc_dapm_disable_pin(dapm, pin_name);
			}
		}
	}

	cpu_dai = sunxi_adpt_rtd_cpu_dai(rtd);
	component = cpu_dai->component;
	dapm = &component->dapm;
	prefix = component->name_prefix;
	for (j = 0; j < card->num_controls; j++) {
		if (controls[j].info == snd_soc_dapm_info_pin_switch) {
			if (prefix) {
				snprintf(prefixed_pin, sizeof(prefixed_pin), "%s %s",
					 prefix, (const char *)controls[j].private_value);
				pin_name = prefixed_pin;
			} else {
				pin_name = (const char *)controls[j].private_value;
			}
			list_for_each_entry(w, &card->widgets, list)
				if (!strcmp(w->name, pin_name) && w->dapm == dapm)
					snd_soc_dapm_disable_pin(dapm, pin_name);
		}
	}

	if (card->num_controls)
		snd_soc_dapm_sync(dapm);

	/* snd_soc_dai_set_sysclk(); */
	/* snd_soc_dai_set_tdm_slot(); */

	return 0;
}

static int simple_dai_link_of(struct device_node *node, struct asoc_simple_priv *priv, int index)
{
	struct device *dev = simple_priv_to_dev(priv);
	struct snd_soc_dai_link *dai_link = simple_priv_to_link(priv, index);
	struct simple_dai_props *dai_props = simple_priv_to_props(priv, index);
	struct asoc_simple_dai *dais = simple_priv_to_dais(priv, index);
	struct device_node *top_np = NULL;
	struct device_node *cpu = NULL;
	struct device_node *plat = NULL;
	struct device_node *codec = NULL;
	char prop[128];
	char *prefix = "";
	int ret, single_cpu;
	unsigned int i;

	prefix = PREFIX;
	top_np = node;

	snprintf(prop, sizeof(prop), "%scpu", prefix);
	cpu = of_get_child_by_name(top_np, prop);
	if (!cpu) {
		ret = -EINVAL;
		SND_LOG_ERR("Can't find %s DT node\n", prop);
		goto dai_link_of_err;
	}
	snprintf(prop, sizeof(prop), "%splat", prefix);
	plat = of_get_child_by_name(top_np, prop);

	snprintf(prop, sizeof(prop), "%scodec", prefix);
	codec = of_get_child_by_name(top_np, prop);
	if (!codec) {
		ret = -EINVAL;
		SND_LOG_ERR("Can't find %s DT node\n", prop);
		goto dai_link_of_err;
	}

	ret = asoc_simple_parse_daifmt(top_np, codec, prefix, &dai_link->dai_fmt);
	if (ret < 0)
		goto dai_link_of_err;

	ret = asoc_simple_parse_ucfmt(top_np, prefix, priv);
	if (ret < 0)
		goto dai_link_of_err;
	/* sunxi: parse stream direction
	 * ex1)
	 * top_node {
	 *	PREFIXplayback-only;
	 * }
	 * ex2)
	 * top_node {
	 *	PREFIXcapture-only;
	 * }
	 */
	ret = asoc_simple_parse_daistream(top_np, prefix, dai_link);
	if (ret < 0)
		goto dai_link_of_err;
	/* sunxi: parse slot-num & slot-width
	 * ex)
	 * top_node {
	 *	PREFIXplayslot-num	= <x>;
	 *	PREFIXplayslot-width	= <x>;
	 * }
	 */
	ret = asoc_simple_parse_tdm_slot(top_np, prefix, dais);
	if (ret < 0)
		goto dai_link_of_err;

	ret = asoc_simple_parse_cpu(cpu, dai_link, DAI, CELL, &single_cpu);
	if (ret < 0)
		goto dai_link_of_err;
	ret = snd_soc_of_get_dai_link_codecs(dev, codec, dai_link);
	if (ret < 0) {
		if (ret == -EPROBE_DEFER)
			goto dai_link_of_err;
		ret = asoc_simple_parse_dlc_name(dev, codec, prefix, dai_link);
		if (ret < 0) {
			dai_link->codecs = devm_kcalloc(dev, 1, sizeof(*(dai_link->codecs)),
							GFP_KERNEL);
			dai_link->num_codecs = 1;
			dai_link->codecs->name = "snd-soc-dummy";
			dai_link->codecs->dai_name = "snd-soc-dummy-dai";
			/* dai_link->codecs->name = "sunxi-dummy-codec"; */
			/* dai_link->codecs->dai_name = "sunxi-dummy-codec-dai"; */
			SND_LOG_DEBUG("use dummy codec for simple card.\n");
		}
	}
	ret = asoc_simple_parse_platform(plat, dai_link, DAI, CELL);
	if (ret < 0)
		goto dai_link_of_err;

	/* sunxi: parse pll-fs & mclk-fs
	 * ex)
	 * top_node {
	 *	PREFIXcpu {
	 *		PREFIXpll-fs	= <x>;
	 *		PREFIXmclk-fs	= <x>;
	 *	}
	 * }
	 */
	ret = asoc_simple_parse_tdm_clk(cpu, codec, prefix, dai_props);
	if (ret < 0)
		goto dai_link_of_err;

	ret = asoc_simple_set_dailink_name(dev, dai_link,
					   "%s-%s",
					   dai_link->cpus->dai_name,
					   dai_link->codecs->dai_name);
	if (ret < 0)
		goto dai_link_of_err;

	dai_link->ops = &simple_ops;
	dai_link->init = asoc_simple_dai_init;

	SND_LOG_ERR("name   : %s\n", dai_link->stream_name);
	SND_LOG_ERR("format : %x\n", dai_link->dai_fmt);
	SND_LOG_ERR("cpu    : %s\n", dai_link->cpus->dai_name);
	for (i = 0; i < dai_link->num_codecs; i++)
		SND_LOG_DEBUG("codec[%d] : %s\n", i, dai_link->codecs[i].dai_name);

	asoc_simple_canonicalize_cpu(dai_link, single_cpu);
	asoc_simple_canonicalize_platform(dai_link);

dai_link_of_err:
	of_node_put(cpu);
	of_node_put(plat);
	of_node_put(codec);

	return ret;
}

static int sunxi_ahub_parse_of(struct asoc_simple_priv *priv)
{
	struct sunxi_ahub_mach *ahub_mach, *n;
	struct device *dev = simple_priv_to_dev(priv);
	struct snd_soc_card *card = simple_priv_to_card(priv);
	struct device_node *top_np = dev->of_node;
	int ret, i = 0;

	SND_LOG_DEBUG("\n");

	if (!top_np)
		return -EINVAL;

	/* DAPM widgets */
	ret = asoc_simple_parse_widgets(card, PREFIX);
	if (ret < 0) {
		SND_LOG_ERR("asoc_simple_parse_widgets failed\n");
		return ret;
	}

	/* DAPM routes */
	ret = asoc_simple_parse_routing(card, PREFIX);
	if (ret < 0) {
		SND_LOG_ERR("asoc_simple_parse_routing failed\n");
		return ret;
	}

	/* DAPM pin_switches */
	ret = asoc_simple_parse_pin_switches(card, PREFIX);
	if (ret < 0) {
		SND_LOG_ERR("asoc_simple_parse_pin_switches failed\n");
		return ret;
	}

	/* misc */
	ret = asoc_simple_parse_misc(top_np, PREFIX, priv);
	if (ret < 0) {
		SND_LOG_ERR("asoc_simple_parse_misc failed\n");
		return ret;
	}

	list_for_each_entry_safe(ahub_mach, n, &module_list, list) {
		/* For single DAI link & old style of DT node */
		ret = simple_dai_link_of(ahub_mach->node, priv, i++);
		if (ret < 0) {
			SND_LOG_ERR("simple_dai_link_of failed\n");
			return ret;
		}
	}

	ret = asoc_simple_parse_card_name(card, PREFIX);
	if (ret < 0) {
		SND_LOG_ERR("asoc_simple_parse_card_name failed\n");
		return ret;
	}

	return 0;
}

static int sunxi_ahub_register_card(struct device *dev)
{
	struct asoc_simple_priv *priv;
	struct snd_soc_card *card;
	int ret;

	SND_LOG_DEBUG("\n");

	/* Initialization of sound card resources */
	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
	if (!priv) {
		SND_LOG_ERR("alloc failed\n");
		return -ENOMEM;
	}

	card = simple_priv_to_card(priv);
	card->owner		= THIS_MODULE;
	card->dev		= dev;
	card->probe		= simple_soc_probe;
	card->remove		= simple_soc_remove;

	ret = asoc_simple_init_priv(priv, g_module_cnt);
	if (ret < 0) {
		SND_LOG_ERR("init priv failed\n");
		goto err;
	}

	ret = sunxi_ahub_parse_of(priv);
	if (ret < 0) {
		SND_LOG_ERR("parse dts failed\n");
		goto err;
	}

	snd_soc_card_set_drvdata(card, priv);

	/* asoc_simple_debug_info(priv); */
	ret = devm_snd_soc_register_card(dev, card);
	if (ret < 0) {
		SND_LOG_ERR("register card failed\n");
		goto err;
	}

	return 0;
err:
	asoc_simple_clean_reference(card);
	return ret;
}

static int asoc_machine_dev_probe(struct platform_device *pdev)
{
	struct device *dev = &pdev->dev;
	struct device_node *np = dev->of_node;

	struct sunxi_ahub_mach *ahub_mach;
	unsigned int temp_val;
	int ret;

	SND_LOG_ERR("\n");

	ret = of_property_read_u32(np, "register-module-0", &temp_val);
	if (ret < 0) {
		/* Add the module to the linked list */
		if (np && of_device_is_available(np)) {
			ahub_mach = devm_kzalloc(dev, sizeof(*ahub_mach), GFP_KERNEL);
			if (!ahub_mach) {
				SND_LOG_ERR("alloc failed\n");
				return -ENOMEM;
			}

			INIT_LIST_HEAD(&ahub_mach->list);
			ahub_mach->dev = dev;
			ahub_mach->node = np;
			list_add_tail(&ahub_mach->list, &module_list);
			g_module_cnt++;
			return 0;
		} else {
			SND_LOG_ERR("machine dts available\n");
			goto err;
		}
	} else {
		/* Register all the nodes in the linked list to the sound card */
		ret = sunxi_ahub_register_card(dev);
		if (ret) {
			SND_LOG_ERR("register card failed\n");
			goto err;
		}
	}

	return 0;
err:
	devm_kfree(dev, ahub_mach);
	return -1;
}

static int asoc_machine_dev_remove(struct platform_device *pdev)
{
	struct device *dev = &pdev->dev;
	struct sunxi_ahub_mach *ahub_mach, *n;
	struct snd_soc_card *card = platform_get_drvdata(pdev);

	SND_LOG_DEBUG("\n");

	list_for_each_entry_safe(ahub_mach, n, &module_list, list) {
		list_del(&ahub_mach->list);
		if (ahub_mach) {
		    devm_kfree(dev, ahub_mach);
		    ahub_mach = NULL;
		}
	}

	return asoc_simple_clean_reference(card);
}

static const struct of_device_id snd_soc_sunxi_of_match[] = {
	{ .compatible = "allwinner," DRV_NAME, },
	{},
};
MODULE_DEVICE_TABLE(of, snd_soc_sunxi_of_match);

static struct platform_driver sunxi_soundcard_machine_driver = {
	.driver	= {
		.name		= DRV_NAME,
		.pm		= &snd_soc_pm_ops,
		.of_match_table	= snd_soc_sunxi_of_match,
	},
	.probe	= asoc_machine_dev_probe,
	.remove	= asoc_machine_dev_remove,
};

int __init sunxi_soundcard_machine_ahub_dev_init(void)
{
	int ret;

	ret = platform_driver_register(&sunxi_soundcard_machine_driver);
	if (ret != 0) {
		SND_LOG_ERR("platform driver register failed\n");
		return -EINVAL;
	}

	return ret;
}

void __exit sunxi_soundcard_machine_ahub_dev_exit(void)
{
	platform_driver_unregister(&sunxi_soundcard_machine_driver);
}

late_initcall(sunxi_soundcard_machine_ahub_dev_init);
module_exit(sunxi_soundcard_machine_ahub_dev_exit);

MODULE_AUTHOR("huhaoxin@allwinnertech.com");
MODULE_LICENSE("GPL");
MODULE_VERSION("0.0.1");
MODULE_DESCRIPTION("sunxi soundcard ahub machine");