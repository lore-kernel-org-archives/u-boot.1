Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5D6606A331
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NcQwoDGo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGAAjHa7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C75B4820B1;
	Thu, 17 Dec 2026 07:59:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZJ0Nqb2ZZ4MV; Thu, 17 Dec 2026 07:59:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ACF6C82057
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494355;
	b=Jp55xrtsxcdfUQvc57naJUVwdLddVFYg78yZ66LNCaXhCq2+0/XQ8wtxdh7UAjX/SK+3
	 rynR0qhKxs53KWCHYDwFOd9HpJcIxNyi6t2VKZryQJf5btgj0ioqZlC06edKeoWi4BU3w
	 OWR6AYHjIvu0jGYGImAOl2WSZEyBG4Ej6EKP3XfsmNAB6Mguc+D20sZ53d1Y+S6Ohi1p7
	 qdMqoH07K+L8tP99Tn4sSgvku63QhKS6zPq1Gv2QS9yHo9NJocewC0XmuWcLQn3vRHPwd
	 t0nvdMdnEbmtDwmmM4Tok/Ihb1AccU5uNgiGZLs8HMtU3uum2Z4GVo/gWPPPafdzxNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494355;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nfsr/mVT/vrDYKDxEQWqzb/JMA70DfljVPvKaan4vEU=;
	b=PXNmuaOdkvVXPucBEHmd0agkd/D0MteNilXM53H2GuVB85kHDfSBDil50gsSm5p8/fT+
	 NanwvLljEPvXRD1MiM/wgDsy1GPzLreqhhIFf+GvO5ff8/JQSTJVudizlVIWekMW0I/7D
	 2otU+kI7YHQWcuYsfTA7eJPltAIcl52DhsGmWSxta6VseelAdizBjhy3/NBirMmxBe2JZ
	 v4M3gNEOZdeTdZr3miELkYv7+/PtSGs9vChzT/FWhDWC328vOZ3U0FQs15HMUAuY91dbT
	 ONKtV0biKBr/dPdLTZ8UtOeCzZkqkDv4FN1t3vnuVwWx7awPqptnDRh7UWDvTNVJTCA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGAAjHa7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494355;
	bh=nfsr/mVT/vrDYKDxEQWqzb/JMA70DfljVPvKaan4vEU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NcQwoDGoniyu4QVMsgiTDCwQH//DWbStNRXk2G9WLExVfEy9v/XM8eUyiwB6FEZRA
	 37uyxiwXDBzlnmXl1tES8e1GNRjFJDrqadKNCAdsPXn470gt3L/TV8Voer1eKzx26E
	 wbh3XxG5wJGvsOevolcFTDo0kSEH7qhLv6JYtUI5cO7xiOeY68d0KU8FVT1LLO6Cbf
	 NVJ2i0Jdai4O56qFMSzzq7MK4qpF6I82xj1pMX/ninlXICDHRk1WWCuRp+YaGnj88R
	 lybufhUypov80NXYODYSCI7C7lL4flAUhAJV7n9Bcs6ENEdgvvMQ+6OS4Ym/XcjPQ/
	 wjuSDnh746Lqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ACF6C82057;
	Thu, 17 Dec 2026 07:59:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 86D3F25C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:59:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8095482057
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:59:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PM7V_7o7U6iq for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:59:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6B5BE80FA3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=VGAAjHa7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6B5BE80FA3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:59:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E62F061196;
 Thu, 17 Dec 2026 07:59:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4B961F00936;
 Thu, 17 Dec 2026 07:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494351;
 bh=nfsr/mVT/vrDYKDxEQWqzb/JMA70DfljVPvKaan4vEU=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=VGAAjHa7dQKLFdrmqz2qtdSt6LdzO5SKyzYuJ7P4IlWXf9vh9pNvlQoXymTrUSq1c
 Du5CNZCHk3r9X5HSpzetYOEVU2MBfctrbWpPGNjSHDp7qmhvjDcngtyGXuJm/eKZzV
 mCW7eEDLmxiqBXip3e7Q6QoNEhOZoi56oKfJDJBOQ05dWKeskVCOTwGrI93mv/oizV
 0P3DIYbqnMtOhxdi0DZGINtzNLFCPXpzDU4wblAtzUwjPD8i2ws4w+z11KsU0tBRLQ
 qunpzQ114AXfxjc0KYDqZa+5m9ssUtJWoqu16GYExhdeT5ZYW8xqy+E7Hx4N7j0IHc
 kqBzTSWDIHBbQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] power: regulator: add Qualcomm RPM regulator
 driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Biswapriyo Nath <nathbappai@gmail.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Vincent Jardin <vjardin@free.fr>, Johan Jonker <jbx6244@gmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 ~postmarketos/upstreaming@lists.sr.ht
In-Reply-To: <20261127-qcom-rpm-regulator-v1-1-c150ea719275@gmail.com>
References: <20261127-qcom-rpm-regulator-v1-0-c150ea719275@gmail.com>
 <20261127-qcom-rpm-regulator-v1-1-c150ea719275@gmail.com>
Date: Thu, 17 Dec 2026 13:29:01 +0530
Message-Id: <179749434133.26825.15804930457645688221.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9735;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=n/nHXTLaZvPA2KHvtkxsD5xhXpsmNcylY4fZaEbFp94=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVp3k+XVtiwju7NJ6tYHWDieej4Pj+mLjMFXu1n3xQ0
 Hpt+vtPRykLgxgXg6yYIkvq12/Ttgn9qw21OsEDM4eVCWQIAxenAExk6gWG/ylMnMsEGu+HRVyV
 eLXyf3L6MQFhsVebTyVfdbeIq2Yzc2BkWDn5t7qCu1Iov1TjDQPrqfrFCgYV2X/ybumv6El+7xb
 BBAA=
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add a regulator driver for Qualcomm SoCs using GLINK RPM transport.
> This helps to enable regulators which are disabled from reboot.
> 
> Signed-off-by: Biswapriyo Nath <nathbappai@gmail.com>
>
> diff --git a/drivers/power/regulator/Kconfig b/drivers/power/regulator/Kconfig
> index dbd24415cb5..79c4653da9b 100644
> --- a/drivers/power/regulator/Kconfig
> +++ b/drivers/power/regulator/Kconfig
> @@ -274,6 +274,15 @@ config DM_REGULATOR_QCOM_RPMH
>  	  implements get/set api for a limited set of regulators used
>  	  by u-boot.
>  
> +config DM_REGULATOR_QCOM_SMD_RPM
> +	bool "Enable driver model for Qualcomm SMD based RPM regulator"
> +	depends on DM_REGULATOR && QCOM_SMD_RPM
> +	help
> +	  Enable support for the regulators exposed by the Resource Power
> +	  Manager found in Qualcomm 8974 based devices. The driver
> +	  implements get/set api for a limited set of regulators used
> +	  by u-boot.
> +
>  config DM_REGULATOR_QCOM_USB_VBUS
>  	bool "Enable driver model for Qualcomm USB vbus regulator"
>  	depends on DM_REGULATOR && DM_PMIC
> diff --git a/drivers/power/regulator/Makefile b/drivers/power/regulator/Makefile
> index bfe3349e3e5..e8709f23fc1 100644
> --- a/drivers/power/regulator/Makefile
> +++ b/drivers/power/regulator/Makefile
> @@ -26,6 +26,7 @@ obj-$(CONFIG_$(PHASE_)DM_REGULATOR_COMMON) += regulator_common.o
>  obj-$(CONFIG_$(PHASE_)DM_REGULATOR_FIXED) += fixed.o
>  obj-$(CONFIG_$(PHASE_)DM_REGULATOR_GPIO) += gpio-regulator.o
>  obj-$(CONFIG_DM_REGULATOR_QCOM_RPMH) += qcom-rpmh-regulator.o
> +obj-$(CONFIG_DM_REGULATOR_QCOM_SMD_RPM) += qcom_smd-regulator.o
>  obj-$(CONFIG_DM_REGULATOR_QCOM_USB_VBUS) += qcom_usb_vbus_regulator.o
>  obj-$(CONFIG_$(PHASE_)REGULATOR_RK8XX) += rk8xx.o
>  obj-$(CONFIG_DM_REGULATOR_S2MPS11) += s2mps11_regulator.o
> diff --git a/drivers/power/regulator/qcom_smd-regulator.c b/drivers/power/regulator/qcom_smd-regulator.c
> new file mode 100644
> index 00000000000..8047b9b3dd0
> --- /dev/null
> +++ b/drivers/power/regulator/qcom_smd-regulator.c
> @@ -0,0 +1,439 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2015, Sony Mobile Communications AB.
> + * Copyright (c) 2012-2013, The Linux Foundation. All rights reserved.
> + */
> +
> +#include <dm.h>
> +#include <dm/device_compat.h>
> +#include <dm/device-internal.h>
> +#include <dm/lists.h>
> +#include <power/regulator.h>
> +#include <soc/qcom/smd-rpm.h>
> +
> +/**
> + * struct linear_range - table of selector - value pairs
> + *
> + * Define a lookup-table for range of values. Intended to help when looking
> + * for a register value matching certaing physical measure (like voltage).
> + * Usable when increment of one in register always results a constant increment
> + * of the physical measure (like voltage).
> + *
> + * @min:  Lowest value in range
> + * @min_sel: Lowest selector for range
> + * @max_sel: Highest selector for range
> + * @step: Value step size
> + */
> +struct linear_range {
> +	unsigned int min;
> +	unsigned int min_sel;
> +	unsigned int max_sel;
> +	unsigned int step;
> +};
> +
> +#define LINEAR_RANGE(_min, _min_sel, _max_sel, _step)		\
> +	{							\
> +		.min = _min,					\
> +		.min_sel = _min_sel,				\
> +		.max_sel = _max_sel,				\
> +		.step = _step,					\
> +	}
> +
> +/* Initialize struct linear_range for regulators */
> +#define REGULATOR_LINEAR_RANGE(_min_uV, _min_sel, _max_sel, _step_uV)	\
> +	LINEAR_RANGE(_min_uV, _min_sel, _max_sel, _step_uV)
> +
> +struct rpm_regulator_desc {
> +	const struct linear_range linear_ranges;
> +	int n_linear_ranges;
> +	unsigned int n_voltages;
> +	const struct dm_regulator_ops *ops;
> +};
> +
> +struct qcom_rpm_reg {
> +	struct udevice *dev;
> +	u32 type;
> +	u32 id;
> +
> +	const struct rpm_regulator_desc *desc;
> +
> +	int is_enabled;
> +	int uV;
> +	u32 load;
> +
> +	unsigned int enabled_updated:1;
> +	unsigned int uv_updated:1;
> +	unsigned int load_updated:1;
> +};
> +
> +struct rpm_regulator_req {
> +	__le32 key;
> +	__le32 nbytes;
> +	__le32 value;
> +};
> +
> +#define RPM_KEY_SWEN	0x6e657773 /* "swen" */
> +#define RPM_KEY_UV	0x00007675 /* "uv" */
> +#define RPM_KEY_MA	0x0000616d /* "ma" */
> +
> +static struct udevice *rpm_smd_dev;
> +
> +static int rpm_reg_write_active(struct qcom_rpm_reg *vreg)
> +{
> +	struct rpm_regulator_req req[3];
> +	int reqlen = 0;
> +	int ret;
> +
> +	if (vreg->enabled_updated) {
> +		req[reqlen].key = cpu_to_le32(RPM_KEY_SWEN);
> +		req[reqlen].nbytes = cpu_to_le32(sizeof(u32));
> +		req[reqlen].value = cpu_to_le32(vreg->is_enabled);
> +		reqlen++;
> +	}
> +
> +	if (vreg->uv_updated && vreg->is_enabled > 0) {
> +		req[reqlen].key = cpu_to_le32(RPM_KEY_UV);
> +		req[reqlen].nbytes = cpu_to_le32(sizeof(u32));
> +		req[reqlen].value = cpu_to_le32(vreg->uV);
> +		reqlen++;
> +	}
> +
> +	if (vreg->load_updated && vreg->is_enabled > 0) {
> +		req[reqlen].key = cpu_to_le32(RPM_KEY_MA);
> +		req[reqlen].nbytes = cpu_to_le32(sizeof(u32));
> +		req[reqlen].value = cpu_to_le32(vreg->load / 1000);
> +		reqlen++;
> +	}
> +
> +	if (!reqlen)
> +		return 0;
> +
> +	ret = qcom_rpm_smd_write(rpm_smd_dev, QCOM_SMD_RPM_ACTIVE_STATE,
> +				 vreg->type, vreg->id,
> +				 req, sizeof(req[0]) * reqlen);
> +	if (!ret) {
> +		vreg->enabled_updated = 0;
> +		vreg->uv_updated = 0;
> +		vreg->load_updated = 0;
> +	}
> +
> +	return ret;
> +}
> +
> +static int rpm_reg_get_voltage(struct udevice *rdev)
> +{
> +	struct qcom_rpm_reg *vreg = dev_get_priv(rdev);
> +
> +	return vreg->uV;
> +}
> +
> +static int rpm_reg_set_voltage(struct udevice *rdev, int uV)
> +{
> +	struct qcom_rpm_reg *vreg = dev_get_priv(rdev);
> +	const struct linear_range *uv_range;
> +	int ret;
> +	int old_uV = vreg->uV;
> +
> +	dev_dbg(vreg->dev, "%s: set_value %d (before %d)\n", rdev->name, uV, old_uV);
> +
> +	uv_range = &vreg->desc->linear_ranges;
> +	int min_uV = uv_range->min;
> +	int max_uV = uv_range->min + uv_range->max_sel * uv_range->step;
> +
> +	if (uV < min_uV || uV > max_uV) {
> +		dev_err(vreg->dev, "voltage %d is out-of-range [%d:%d]\n", uV, min_uV, max_uV);
> +		return -EINVAL;
> +	}
> +
> +	vreg->uV = uV;
> +	vreg->uv_updated = 1;
> +
> +	if (vreg->is_enabled == -EINVAL) {
> +		/*
> +		 * Cache the voltage and send it later when the regulator is
> +		 * enabled or disabled.
> +		 */
> +		return 0;
> +	}
> +
> +	ret = rpm_reg_write_active(vreg);
> +	if (ret)
> +		vreg->uV = old_uV;
> +
> +	return ret;
> +}
> +
> +static int rpm_reg_is_enabled(struct udevice *rdev)
> +{
> +	struct qcom_rpm_reg *vreg = dev_get_priv(rdev);
> +
> +	return vreg->is_enabled;
> +}
> +
> +static int rpm_reg_enable(struct udevice *rdev, bool enable)
> +{
> +	struct qcom_rpm_reg *vreg = dev_get_priv(rdev);
> +	int ret;
> +
> +	dev_dbg(vreg->dev, "%s: set_enable %d (before %d)\n", rdev->name, enable, vreg->is_enabled);
> +
> +	if (vreg->is_enabled <= 0 && !enable)
> +		return 0;
> +	if (vreg->is_enabled > 0 && enable)
> +		return 0;
> +
> +	if (vreg->is_enabled < 0) {
> +		ret = rpm_reg_set_voltage(rdev, vreg->uV);
> +		if (ret < 0)
> +			return ret;
> +	}
> +
> +	vreg->is_enabled = enable;
> +	vreg->enabled_updated = 1;
> +
> +	ret = rpm_reg_write_active(vreg);
> +	if (ret)
> +		vreg->is_enabled = !enable;
> +
> +	return ret;
> +}
> +
> +static const struct dm_regulator_ops rpm_smps_ldo_ops = {
> +	.get_value = rpm_reg_get_voltage,
> +	.set_value = rpm_reg_set_voltage,
> +	.get_enable = rpm_reg_is_enabled,
> +	.set_enable = rpm_reg_enable,
> +};
> +
> +static const struct rpm_regulator_desc pm8998_hfsmps = {
> +	.linear_ranges = REGULATOR_LINEAR_RANGE(320000, 0, 215, 8000),
> +	.n_linear_ranges = 1,
> +	.n_voltages = 216,
> +	.ops = &rpm_smps_ldo_ops,
> +};
> +
> +static const struct rpm_regulator_desc pm660_ht_lvpldo = {
> +	.linear_ranges = REGULATOR_LINEAR_RANGE(1504000, 0, 62, 8000),
> +	.n_linear_ranges = 1,
> +	.n_voltages = 63,
> +	.ops = &rpm_smps_ldo_ops,
> +};
> +
> +static const struct rpm_regulator_desc pm660_nldo660 = {
> +	.linear_ranges = REGULATOR_LINEAR_RANGE(320000, 0, 123, 8000),
> +	.n_linear_ranges = 1,
> +	.n_voltages = 124,
> +	.ops = &rpm_smps_ldo_ops,
> +};
> +
> +static const struct rpm_regulator_desc pm660_pldo660 = {
> +	.linear_ranges = REGULATOR_LINEAR_RANGE(1504000, 0, 255, 8000),
> +	.n_linear_ranges = 1,
> +	.n_voltages = 256,
> +	.ops = &rpm_smps_ldo_ops,
> +};
> +
> +static const struct rpm_regulator_desc pm6125_ftsmps = {
> +	.linear_ranges = REGULATOR_LINEAR_RANGE(300000, 0, 268, 4000),
> +	.n_linear_ranges = 1,
> +	.n_voltages = 269,
> +	.ops = &rpm_smps_ldo_ops,
> +};
> +
> +static const struct rpm_regulator_desc pm2250_lvftsmps = {
> +	.linear_ranges = REGULATOR_LINEAR_RANGE(320000, 0, 269, 4000),
> +	.n_linear_ranges = 1,
> +	.n_voltages = 270,
> +	.ops = &rpm_smps_ldo_ops,
> +};
> +
> +static const struct rpm_regulator_desc pm2250_ftsmps = {
> +	.linear_ranges = REGULATOR_LINEAR_RANGE(640000, 0, 269, 8000),
> +	.n_linear_ranges = 1,
> +	.n_voltages = 270,
> +	.ops = &rpm_smps_ldo_ops,
> +};
> +
> +struct rpm_regulator_data {
> +	const char *name;
> +	u32 type;
> +	u32 id;
> +	const struct rpm_regulator_desc *desc;
> +	const char *supply;
> +};
> +
> +static const struct rpm_regulator_data rpm_pm2250_regulators[] = {

Please rebase this on v3 of the RPM GLINK series and update the prerequisite info
accordingly. Also mention in the commit message which Linux commit/tag the driver and
these tables are taken from.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
