Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA54606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 01:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=af4sRiLF;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=gNAkRQFM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 81A506066A;
	Mon, 21 Dec 2026 01:10:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sP9LvNyV0Vxk; Mon, 21 Dec 2026 01:10:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A3CEB60663
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797815425;
	b=R8iT31s9zpkFG2UKEUA5uO7bIibrKvcbM7W/C3pD930WFaxQo5V3zbShIJBME1VaVEWq
	 wa5QtigbeIwuNkSYc33xQc7G6nivmR3b7S5lF9EUND+ChvPzhAteIKt/uJXIzYkU/OFkt
	 h9j5dK34qH3TBKLYEgDZj3XzaESpte0GeJEq1TRNn1xrXvgXbCp9z9TK4H8f4RorcoPKS
	 GF0iOBxxE/Cx98F1wtD8Tc9iRFk+aBOvUJFQoNLozS1uPxNgqifBB9sBK61hO5Zcr8aY5
	 8oqwh5990mQ/LB/CHYafY21Lmzs57Q+hqYqMI7nniBL8Ya71m499zZ43aTHkZT+rtuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797815425;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=cJrEWDk/HGpNHC58NZ1HwJ0LA5MXrq90sK4QQ48BQ9E=;
	b=NJtFZYtK2aOeV2VFexcPo/KNfzg1cCQrb0j3mIB+p2Z+qOAHD2/7SD81MSyT/vZqIVXe
	 yxv3rme+kOOqzSvAcfLpkjibn55j2WffmvyH2ChUX5VrELijlzevoGcdnC7N+157ezdt4
	 Ord3fh3mj0OEkIFlX01IMepvJsm5/jyc3XHCvCCUe6YA/+Y5CTNhibLURZoieqwHjFM4B
	 e+avrncAPgD2/jT8EqJmEG+kgpUAaTn7wI4J/nbjnZ9VbHArCuQFwRajCI9slO0OUihxs
	 9yJska55zyFOCYX35BuxnobDtDD5Xx2hhYEDBHFLhqJl4Shx7rBWjE4u8WWlpW3bKAQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797815425;
	bh=cJrEWDk/HGpNHC58NZ1HwJ0LA5MXrq90sK4QQ48BQ9E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=af4sRiLF8xZkZOzlwlSHJDAyRPm1OozDhmgM30vvjjKeYjgXDz3gDpnwVo+GzxAPX
	 toD/KmVPwlirVx5EIeBjBSEzqIE1XB6+qIXvt0BM2S+qCEKE27nq6yrFoXK9FahqW5
	 AA+xoYqC7t5iXqM2KEnFHo/YwsexVS6afNmlPOsd/4ffGKLAEUreas+SEQCYyOwTiB
	 48MqtZw2iKRtJv7bIRW2LISdvsXwlJhFWUNxliLw90T7sGc2bQ1UVkbBRm0VeD3W7S
	 Yz73pHR7ED1CZW0++onF0/Mw1sIYM8tlZ0Ka31J6tnopEgAI96sDPTiv/M0L8DKpF8
	 eBZXxgZjFsfuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3CEB60663;
	Mon, 21 Dec 2026 01:10:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EE28E2A8
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 01:10:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EBCD780CFE
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 01:10:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vUPJQ4bM2Y7M for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 01:10:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 63F4280A5A
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=marex@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=gNAkRQFM
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 63F4280A5A
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 01:10:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A2E5D111C3E; Mon, 21 Dec 2026 02:10:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1797815419;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=cJrEWDk/HGpNHC58NZ1HwJ0LA5MXrq90sK4QQ48BQ9E=;
 b=gNAkRQFMScQNuzfnhS/7o+I9kZmkzkzis14Pw3LgydqnyxgsQ0IPoCspM4SQxI+88sEbXB
 otCZanYTjTVt9G4xkWCn+fAD5I24wRojq3bJk2ndSr2gmz/yM+Xs+XPPaErkjo3iqo2sa/
 KvU7Ii//FGnFGWpGrXNQEfAV71b9FIq5XIYYjom5WkJpQgJyFughlTE1B4sycWp9W2FipN
 5JILEnb+f6TrrVQvI5XGW7y0SljHbOSa41DO8lrBxJY0ql7e0nIAUwfGwiPeCCS98WfXmC
 dKEgkcCd4draIroGQdBx2zevFYQ8/rBL7XcN+a+1UD8XMKlWkkfQYNYL3a337Q==
Message-ID: <ba994db4-480e-4a62-97c4-bddc8639db91@nabladev.com>
Date: Mon, 21 Dec 2026 00:07:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] power: Implement a simple smb347 to enable vbus on USB
To: Lukas Timmermann <foss@timmermann.space>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Peng Fan <peng.fan@nxp.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>,
 Joy Zou <joy.zou@nxp.com>, Ye Li <ye.li@nxp.com>,
 Raymond Mao <raymondmaoca@gmail.com>, Vincent Jardin <vjardin@free.fr>
References: <20261220-smb347-powerdomain-v1-1-c06398fbcbc1@timmermann.space>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <20261220-smb347-powerdomain-v1-1-c06398fbcbc1@timmermann.space>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 11:52 PM, Lukas Timmermann wrote:

[...]

> +++ b/drivers/power/pmic/smb347.c
> @@ -0,0 +1,82 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * smb347 charger IC driver
> + *
> + * Copyright (c) 2026 Lukas Timmermann
> + *
> + * This driver only provides the bare minimum: I2C register access for the
> + * uclass, and binding the "usb-vbus" child node to the smb347_regulator
> + * driver. All actual charger configuration is left to whatever the
> + * bootloader/hardware already has set up.
> + */
> +
> +#include <dm.h>
> +#include <i2c.h>
> +#include <log.h>
> +#include <dm/lists.h>
> +#include <power/pmic.h>
> +#include <power/smb347.h>
> +
> +static int smb347_read(struct udevice *dev, uint reg, uint8_t *buff, int len)
> +{

return dm_i2c_read(dev, reg, buff, len);

> +	if (dm_i2c_read(dev, reg, buff, len)) {
> +		debug("%s: failed to read register 0x%x\n", __func__, reg);
> +		return -EIO;
> +	}
> +
> +	return 0;
> +}
> +
> +static int smb347_write(struct udevice *dev, uint reg, const uint8_t *buff,
> +			int len)
> +{

return dm_i2c_write(dev, reg, buff, len);

> +	if (dm_i2c_write(dev, reg, buff, len)) {
> +		debug("%s: failed to write register 0x%x\n", __func__, reg);
> +		return -EIO;
> +	}
> +
> +	return 0;
> +}
> +
> +static int smb347_bind(struct udevice *dev)
> +{
> +	struct udevice *regulator;
> +	ofnode usb_vbus_node;
> +	int ret;
> +
> +	usb_vbus_node = dev_read_subnode(dev, "usb-vbus");
> +	if (!ofnode_valid(usb_vbus_node)) {
> +		debug("%s: %s usb-vbus subnode not found!\n", __func__,
> +		      dev->name);

dev_dbg()

> +		return -ENXIO;
> +	}
> +
> +	debug("%s: '%s' - found usb-vbus subnode\n", __func__, dev->name);
> +
> +	ret = device_bind_driver_to_node(dev, SMB347_REG_DRIVER, "usb-vbus",
> +					 usb_vbus_node, &regulator);

return device_bind...();

> +	if (ret) {
> +		debug("%s: %s - no child found\n", __func__, dev->name);
> +		return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static struct dm_pmic_ops smb347_ops = {
> +	.read = smb347_read,
> +	.write = smb347_write,
> +};
> +
> +static const struct udevice_id smb347_ids[] = {
> +	{ .compatible = "summit,smb347" },

Are there already YAML DT bindings for this (in Linux) ?

> +	{ }
> +};
> +
> +U_BOOT_DRIVER(pmic_smb347) = {
> +	.name = "smb347_pmic",
> +	.id = UCLASS_PMIC,
> +	.of_match = smb347_ids,
> +	.bind = smb347_bind,
> +	.ops = &smb347_ops,
> +};

[...]

> diff --git a/drivers/power/regulator/Makefile b/drivers/power/regulator/Makefile
> index bfe3349e3e5..d2d9fc6c911 100644
> --- a/drivers/power/regulator/Makefile
> +++ b/drivers/power/regulator/Makefile
> @@ -29,6 +29,7 @@ obj-$(CONFIG_DM_REGULATOR_QCOM_RPMH) += qcom-rpmh-regulator.o
>   obj-$(CONFIG_DM_REGULATOR_QCOM_USB_VBUS) += qcom_usb_vbus_regulator.o
>   obj-$(CONFIG_$(PHASE_)REGULATOR_RK8XX) += rk8xx.o
>   obj-$(CONFIG_DM_REGULATOR_S2MPS11) += s2mps11_regulator.o
> +obj-$(CONFIG_REGULATOR_SMB347) += smb347_regulator.o
>   obj-$(CONFIG_REGULATOR_S5M8767) += s5m8767.o

Keep the list sorted.

>   obj-$(CONFIG_DM_REGULATOR_SANDBOX) += sandbox.o
>   obj-$(CONFIG_DM_REGULATOR_SPACEMIT_P1) += spacemit_p1_regulator.o
> diff --git a/drivers/power/regulator/smb347_regulator.c b/drivers/power/regulator/smb347_regulator.c
> new file mode 100644
> index 00000000000..470d91e9f6a
> --- /dev/null
> +++ b/drivers/power/regulator/smb347_regulator.c
> @@ -0,0 +1,70 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * smb347 charger IC regulator driver
> + *
> + * Copyright (c) 2026 Lukas Timmermann
> + *
> + * Models the smb347's OTG/boost switch (CMD_A bit 4) as a plain on/off
> + * regulator - nothing else. Enabling it is what turns on 5V on VBUS for
> + * USB host mode.
> + */
> +
> +#include <dm.h>
> +#include <log.h>
> +#include <power/pmic.h>
> +#include <power/regulator.h>
> +#include <power/smb347.h>
> +
> +static int smb347_reg_get_enable(struct udevice *dev)
> +{
> +	struct udevice *pmic = dev_get_parent(dev);
> +	int reg;
> +
> +	reg = pmic_reg_read(pmic, SMB347_CMD_A);

return !!(pmic_reg_read() & SMB347_CMD_A_OTG_ENABLED);

> +	if (reg < 0) {
> +		debug("%s: failed to read CMD_A register\n", __func__);
> +		return reg;
> +	}
> +
> +	return (reg & SMB347_CMD_A_OTG_ENABLED) == SMB347_CMD_A_OTG_ENABLED;
> +}
> +
> +static int smb347_reg_set_enable(struct udevice *dev, bool enable)
> +{
> +	struct udevice *pmic = dev_get_parent(dev);
> +	int reg;
> +
> +	reg = pmic_reg_read(pmic, SMB347_CMD_A);
> +	if (reg < 0) {
> +		debug("%s: failed to read CMD_A register\n", __func__);
> +		return reg;
> +	}
> +
> +	if (enable)
> +		reg |= SMB347_CMD_A_OTG_ENABLED;
> +	else
> +		reg &= ~SMB347_CMD_A_OTG_ENABLED;
> +
> +	return pmic_reg_write(pmic, SMB347_CMD_A, reg);
> +}
> +
> +static int smb347_reg_probe(struct udevice *dev)
> +{
> +	struct dm_regulator_uclass_plat *uc_pdata = dev_get_uclass_plat(dev);
> +
> +	uc_pdata->type = REGULATOR_TYPE_OTHER;

What does this do ?

> +
> +	return 0;
> +}
[...]
