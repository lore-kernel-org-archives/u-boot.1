Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98645606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 21:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JX8Z1Dzn;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HZYBr4EF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 53D2680D07;
	Mon, 14 Dec 2026 21:25:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1iv9SmwCq02j; Mon, 14 Dec 2026 21:25:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 92E1980D0F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797283558;
	b=PmtE/tm9GmFr8vsqIe5fKK5MzbTihuV+Jt6/eSSdgI7ncVJwP0XUPrPN8JQ/yKPqQoDF
	 GH3CxmmJjANSAIGFONUW+KpBFbqK0O37AcEpMQqU7VGndZptWnisAXhOEvpFdL9XJ/2E6
	 L+XwJSFG+eAVj8Ht74s8fqdJPS5NnBNaJSqcKH6VA0Rv5iUlNHae9MFM2EkNStqTCTq35
	 X6IIKc7duxm8iUy4Qe4AnHpKrDKLKdWdrNQ9546aG3yf2zq3ffDN0EUFwRFW2Hdw8CD+D
	 vCFsPcqRWSTKo6MQBqukOCN+1T6QWJkgi+xuzyBz97LIpVFEyYsTDEOhK4ADMHZeWJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797283558;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9L4ui0whmdR0HShcddRHSDDD0Was72OYlSBJ9Vu2vrA=;
	b=f3TpdN6Ndhk/k/mdDDvE2/hvzCUpcoojrf0EMQ+7fNlWa5zBFXfdNB0zJ+XOeZPVZ1WZ
	 KF8se/VcECpFBNzg/DRw0FtZu6zfyqYHEkBGIpqf12ormWVGS1UU1OFdkL5WtwnTQPtGE
	 KOb4WL3mnDVa/sRgd4zuDMPAIF1XTcXEASnTKOIowmkuMgvYDo1aIbwzBFlkkEgFiNjkd
	 Ij+ifUa+SP3khGK6pDjVblwashxnlqie5YmCLiiacaFnqKVs5pNx+JZUtBtkU6anq0Qnk
	 GnRI2CEqzZ98WbgDbrkPzwuiwKyuksepTu0vRNfMejP5qCzKm93BtKyrWcQfNbIdRWw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797283558;
	bh=9L4ui0whmdR0HShcddRHSDDD0Was72OYlSBJ9Vu2vrA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JX8Z1DznCulWdHkYFI0uT7OpWtjmxgf2a/OYKdpH/iESgBK5OJrIfLnTJGLKhgZau
	 Ogv8TwC++3yrk8/1bbqVLgyuFDKp2IWVuNDZ7m5la6tWQdza+4yihh6WF5UM6qJXgi
	 2T9Sh/8VGh+95FNnqLAlbaZ2B7/etIRws0LbSkyMHW+dFYpATH4uXFmOKC1Z2sL6wv
	 31R6uq+5PkwduhhlSj5BqhBPPUutSkxUhoQNZofj9swfGf5CMK96u1BIMJyw7CWG13
	 +cdQsusLjKjNJCuqQMolUk3xcvTk24HEJS5zc98QSVSZnTClfUDQvic/rySHa6pg3/
	 gGBhJpp7T610w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 92E1980D0F;
	Mon, 14 Dec 2026 21:25:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7A9B84AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 21:25:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6C4C14061F
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 21:25:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n6IMMco8osJL for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 21:25:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 66F884061B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22a; helo=mail-oi1-x22a.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=HZYBr4EF
Received: from mail-oi1-x22a.google.com (mail-oi1-x22a.google.com
 [IPv6:2607:f8b0:4864:20::22a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 66F884061B
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 21:25:55 +0000 (UTC)
Received: by mail-oi1-x22a.google.com with SMTP id
 5614622812f47-4b190cdc9feso44206b6e.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 13:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797283554; x=1797888354;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9L4ui0whmdR0HShcddRHSDDD0Was72OYlSBJ9Vu2vrA=;
 b=HZYBr4EFKRcQWZYEoy/htyIMb1N6NIFZCYIdUuCSzL8YKqyLzm7t8/WTay/w6TOMNl
 d1Mube0Dxd0yhCSAuJZ2ffPyz9nvDBdx3nzPCvPiAWw/Kz4eHErAPc/yUw/zg2UwAdRo
 4Sta/o6FSYTAIozDtTzFCaCvBRt04oPt3jTfzENQ5Dgf1OuWneN3EUQX8poPrE0MU25b
 5pRocRZ5O79Y4iAPVq9GPZk/gl64t61mi6DMCbzAY1V9ENtJ3qpZLO5dlNtD6WF1lugG
 xBggD1cZRCspke/zbHzkKthr5n5T9fSgu+Z1/ulQNEUecv6Ucwpxrd0Jds1PC3LiUf3c
 8nlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797283554; x=1797888354;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9L4ui0whmdR0HShcddRHSDDD0Was72OYlSBJ9Vu2vrA=;
 b=H2oHQfxdeI8rB5RGLuCajIgOLuW8+WL/r46p/6u5FWQ+BGFtWrHtdKQQ8rC8DpSNaD
 3Nb9mFbuh7+wZhKogIm7We8dgNx+MFjEeT+A/TKzYM7kT/27a4ra9/43TjHC8HVFKVns
 Ag18KAV9682LlLde4/hraqNPyNWffhEXeUWU1RWs9veHVs+cS8M0ht9hkJNJKswqvYYA
 YSXzDhj3pZwwSlQtuI4rNDCWXB1Bk1sKWW8Zv7ziviMl9klyCXqykDwWNWW2HbHTSUug
 fU87QqjfS8C07g5pJ43VBeEiKE/WF5nVjIKewYJnfD7HBDdRedbQCFBF5elcGKvZ0uDX
 wPYw==
X-Forwarded-Encrypted: i=1;
 AL+hErFnuEes2bVhZHrLFbFNqNYsTdIbJIHtyadkHK1jvxQAygH6hEn3DapoLETccfgYSrK7fXFYtxE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/pk31fkhJWZBmVy/fz6mFTncR2vCv9JgBKvjpNb1ojdfB3dkJD
 BuaZJDIuJQ+UXJS/6xrXCI81xCnNm9NA64J1R9BUUYNUPHwgei/fdEBWe9OyNV4GHKSEyLpsIKa
 S8kJF
X-Gm-Gg: AZFdTZeoDhUtimJWtgjHdpx4jnuUgleP42JFnFTxlp4r23u3K6bHjdPpjr0pOTVqP5O
 /Z5dIgH3m9z031J1KzaeC+x0MGbqiSrKGv3PSEpkVIHKuf76n17b9m8SrAd4jpJRUIQojwgjQ/I
 uKNcuNmMaq7Lj1bUbSU6ByEp3gfYjtEISGbpx0PSmjnNQLdJquTFvcha+hv0h1jQXbyP8+pMK8E
 0omkC82l7EuCtQW9lsdkGu5eTv4ywBXi1dC3LckTplEUvEihElgY6Eu5RrNzzDZqyM+XrjaZUyB
 M30Qbt5SxljIenqJEWyVnr08cGF08H9B+m75t12lx1aC9FQVIEVCmyQR0tpeN67mZcdn+09RR+g
 1t8YU/n3rb16u6ymEYOYUhaVugBAVhVhSo1nKakEmCQJlWygLMQ97t6dHWboAkaKgUeeuQ+xgH4
 qDKyVreFaMxTHuVXXQR2YquNsPL46dZXC3XgH445EAj123GTahiERS1m0KX0MuGBomsI2ltcA0N
 hkfFesCsqMA2uP6NI/WX8YmtOFWX6qaKtDU8pOIc9qPHWN0bLSQm7uvH+vUQ/Z5Vi4FEBj92Srg
 uYj60IU0c1sVWPsd/OZjYabsC3Y4uaH6Iu/lLOwygJxeFVR0BUlKyJaLyA8/G5KyxIKaTfdcqmC
 LX+N3uprhHJL5mJxat1u3HzDyKPcCXlL7yJd7IUGX6XEtwQ==
X-Received: by 2002:a05:6808:1992:b0:4f5:aa1c:d934 with SMTP id
 5614622812f47-5804071ce30mr111322b6e.38.1797283554559; 
 Mon, 14 Dec 2026 13:25:54 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:300e:26ab:7b88:ccd9?
 ([2600:8803:e7e4:500:300e:26ab:7b88:ccd9])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fe713766dsm6901489b6e.10.2026.12.14.13.25.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 13:25:53 -0800 (PST)
Message-ID: <0af03fa1-6f31-48a6-a523-c6da7f30fbfa@baylibre.com>
Date: Mon, 14 Dec 2026 15:25:50 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] drivers: power: pmic: add driver for MediaTek
 PMICs over SPMI
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>,
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Mateusz Kulikowski <mateusz.kulikowski@gmail.com>,
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 Julien Stephan <jstephan@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Michael Srba <Michael.Srba@seznam.cz>, Johan Jonker <jbx6244@gmail.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Joy Zou <joy.zou@nxp.com>
References: <20261210-mt8196-spmi-v2-0-430268fa8342@collabora.com>
 <20261210-mt8196-spmi-v2-2-430268fa8342@collabora.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261210-mt8196-spmi-v2-2-430268fa8342@collabora.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 9:35 AM, Arnaud Ferraris wrote:
> This driver acts mostly as an interface between PMIC/regulator devices
> connected to MediaTek SoCs over SPMI, providing read/write functions to
> those devices.
> 
> It has been successfully tested with the MT6373 and MT6363 PMICs but
> should work just as well with other PMICs as long as the corresponding
> compatible string is added to the driver.
> 
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
> ---
>  drivers/power/pmic/Kconfig    |  7 ++++
>  drivers/power/pmic/Makefile   |  1 +
>  drivers/power/pmic/mtk-spmi.c | 91 +++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 99 insertions(+)
> 
> diff --git a/drivers/power/pmic/Kconfig b/drivers/power/pmic/Kconfig
> index 95687d0bdfd..65df851fbc8 100644
> --- a/drivers/power/pmic/Kconfig
> +++ b/drivers/power/pmic/Kconfig
> @@ -464,6 +464,13 @@ config DM_PMIC_MTK_PWRAP
>  	  on different MediaTek SoCs. The PMIC wrapper is a proprietary
>  	  hardware to connect the PMIC.
>  
> +config DM_PMIC_MTK_SPMI
> +	bool "Enable driver for MediaTek PMIC Support over SPMI"
> +	depends on SPMI
> +	help
> +	  Say yes here to add support for controlling MediaTek PMICs using the
> +	  SPMI bus.
> +
>  endif
>  
>  config PMIC_TPS65217
> diff --git a/drivers/power/pmic/Makefile b/drivers/power/pmic/Makefile
> index da9b810de90..a6a16b90bc6 100644
> --- a/drivers/power/pmic/Makefile
> +++ b/drivers/power/pmic/Makefile
> @@ -42,6 +42,7 @@ obj-$(CONFIG_PMIC_RAA215300) += raa215300.o
>  obj-$(CONFIG_POWER_TPS65218) += pmic_tps65218.o
>  obj-$(CONFIG_$(PHASE_)DM_PMIC_CPCAP) += cpcap.o
>  obj-$(CONFIG_DM_PMIC_MTK_PWRAP) += mtk-pwrap.o
> +obj-$(CONFIG_DM_PMIC_MTK_SPMI) += mtk-spmi.o
>  
>  ifeq ($(CONFIG_$(PHASE_)POWER_LEGACY),y)
>  obj-$(CONFIG_POWER_LTC3676) += pmic_ltc3676.o
> diff --git a/drivers/power/pmic/mtk-spmi.c b/drivers/power/pmic/mtk-spmi.c
> new file mode 100644
> index 00000000000..757efe25dc9
> --- /dev/null
> +++ b/drivers/power/pmic/mtk-spmi.c
> @@ -0,0 +1,91 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * MediaTek generic PMIC driver
> + *
> + * (C) Copyright 2015 Mateusz Kulikowski <mateusz.kulikowski@gmail.com>
> + * (C) Copyright 2026 Collabora Ltd
> + * Author: Arnaud Ferraris <arnaud.ferraris@collabora.com>
> + */
> +#include <dm.h>
> +#include <power/pmic.h>
> +#include <spmi/spmi.h>
> +
> +#define PMIC_PID	0
> +#define REG_MASK	0xFFFF
> +
> +struct pmic_mtk_spmi {
> +	u32 usid; /* Slave ID on SPMI bus */
> +};
> +
> +static int pmic_mtk_spmi_reg_count(struct udevice *dev)
> +{
> +	return 0x1FFF;
> +}
> +
> +static int pmic_mtk_spmi_write(struct udevice *dev, uint reg, const u8 *buff, int len)
> +{
> +	struct pmic_mtk_spmi *priv = dev_get_priv(dev);
> +
> +	if (len != 1)
> +		return -EINVAL;
> +
> +	return spmi_reg_write(dev->parent, priv->usid, PMIC_PID, reg & REG_MASK, *buff);
> +}
> +
> +static int pmic_mtk_spmi_read(struct udevice *dev, uint reg, u8 *buff, int len)
> +{
> +	struct pmic_mtk_spmi *priv = dev_get_priv(dev);
> +	int val;
> +
> +	if (len != 1)
> +		return -EINVAL;
> +
> +	val = spmi_reg_read(dev->parent, priv->usid, PMIC_PID, reg & REG_MASK);
> +	if (val < 0)
> +		return val;
> +
> +	*buff = val;
> +
> +	return 0;
> +}
> +

static const
> +static struct dm_pmic_ops pmic_mtk_spmi_ops = {
> +	.reg_count = pmic_mtk_spmi_reg_count,
> +	.read = pmic_mtk_spmi_read,
> +	.write = pmic_mtk_spmi_write,
> +};
> +
> +static const struct udevice_id pmic_mtk_spmi_ids[] = {
> +	{ .compatible = "mediatek,mt6363" },
> +	{ .compatible = "mediatek,mt6373" },
> +	{ }
> +};
> +
> +static int pmic_mtk_spmi_probe(struct udevice *dev)
> +{
> +	struct pmic_mtk_spmi *priv = dev_get_priv(dev);
> +	int ret;
> +
> +	/*
> +	 * dev_read_addr() can't be used here because the reg property actually
> +	 * contains two discrete values, not a single 64-bit address.
> +	 * The address is the first value.
> +	 */
> +	ret = ofnode_read_u32_index(dev_ofnode(dev), "reg", 0, &priv->usid);
> +	if (ret < 0)
> +		return -EINVAL;

Why not return ret?

> +
> +	debug("usid: %d\n", priv->usid);

How about dev_dbg()?

> +
> +	return 0;
> +}
> +
> +U_BOOT_DRIVER(pmic_mtk_spmi) = {
> +	.name = "pmic-mtk-spmi",
> +	.id = UCLASS_PMIC,
> +	.of_match = pmic_mtk_spmi_ids,
> +	.bind = dm_scan_fdt_dev,
> +	.probe = pmic_mtk_spmi_probe,
> +	.ops = &pmic_mtk_spmi_ops,
> +	.priv_auto = sizeof(struct pmic_mtk_spmi),
> +};
> 

