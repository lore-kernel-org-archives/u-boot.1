Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A34606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 21:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=m4MQ8CdY;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jXOivfI3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4AE7A80D07;
	Mon, 14 Dec 2026 21:28:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9kG6ljUkpVqO; Mon, 14 Dec 2026 21:28:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D831580A76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797283698;
	b=hDFhTgmwWJD8nzPBIVt9a+3tPeP2R9nT3sAy32oPxMjk44rLY/xe5w1ezACUE5xvIJ9H
	 MbIC8WBk17cjXXUkdHIelsXhF5TDGSldMX7NplZVxwDVVZ2cA5uf6Tw1cCFGmGRki/s99
	 9rE0Ij4NYx1aJmmCQp4RnqQzmdWTXMvxFnokU5jRZXwY6thS3LImochyu2HSnX5fa2YaA
	 qqsd9tuCRQKrF+K0/N6/I5j3lBRf7llXtnYBes0DYefO64aqe87QX5AuU8Rl6DAq9CxWd
	 zFf/f1b2d+JeskMkOCXx5B3w2tDaskJbRyg6IKEJiig2SeLA1OAR7Qqq4nI6baQsy+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797283698;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dNMXnhxSXHdRlUoYsLmE6DLsRKjvjCh/X6YPa9GhtOU=;
	b=Qx7IYaTASF+jiSTzPPci3bEvyXbwm0HM+DLiZ5ldoMx+wTSqXuTjsiYdV3tBOQu8Jx8O
	 e3EQg8+ROrVPPZEhUFinnal/fPCAqX1Ue1jfAH9WSV/jPYIFkWJ1QgVijFf6l8optLV4J
	 0g72qsWRVFgo5WfHImZOrztTioSrR7OC1WotS0CFdxcRHn2XVXJNRVBD0xB3l5Gu7WxmS
	 FGVdIsH+GxabqtGHhmWn0QdgC5CN0wvmufksrqMJQGjWwh64g95WHdCts2rK1MqeYKvQv
	 cuviwbVuvobiTC2VheicyZGBTASrqFFXdCkBHX6egwn+OWybdJF7k9VreNyeZpFmLAA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797283698;
	bh=dNMXnhxSXHdRlUoYsLmE6DLsRKjvjCh/X6YPa9GhtOU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m4MQ8CdYiLT1e2ay2SMPopkmdAYeVvDZPJDJJ4cE1NSQfYOwqZL4V5YG03JTP5unQ
	 Tg+h01p1yioBae4L8S3WdFiz9ZpasZ88UzqXk/1gtJETg78z9ojm93nlXJ0Vs7g2YF
	 Ds4vdn54n0/ZHHmLFjUX+zjWyO7YCmzC2kt6b3sJCopAtbhfVrlGOGdrm4BKei3udk
	 729lUftJMHtN2xV9kuP58xdoiHyemgef9Qs5BDKe43/4wi2pJVXtM67r5xMM7I6RNy
	 P3B7/x3QDxMG9MFznBPQ87qiMH/DslB4Xz1DolF4iUw/sGnTIP98qCtZ3W6DB/Q+Go
	 i/4OZR9jj1AjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D831580A76;
	Mon, 14 Dec 2026 21:28:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6EDF2D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 21:28:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 611F6608BE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 21:28:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UIsga8w_WqrB for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 21:28:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1DEFB60656
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2d; helo=mail-oa1-x2d.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=jXOivfI3
Received: from mail-oa1-x2d.google.com (mail-oa1-x2d.google.com
 [IPv6:2001:4860:4864:20::2d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1DEFB60656
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 21:28:14 +0000 (UTC)
Received: by mail-oa1-x2d.google.com with SMTP id
 586e51a60fabf-49429181ce9so2174112fac.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 13:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797283694; x=1797888494;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dNMXnhxSXHdRlUoYsLmE6DLsRKjvjCh/X6YPa9GhtOU=;
 b=jXOivfI36/7wkjKtUoBiDuPwmgOqOiJBKqSbMRDTuXBp7Zz8XN6vBrIO35vauHrVkm
 qB/lmMlNDB/u2P/KeIFD+GvicDB9Cx9ONskse9NVUupLhJNkCTrDfk3e9bisBmj5hSw+
 DoqWfQ8I5DCafugfLbfDe/NYyTZxuq8gTUlM/9DZW54pw0mrAGNG4cVz+aQ+biK681op
 z+7ukqj6vT368Lp0EDvPVf5ecdrIleo6b77ZUm8c50IeMwHoMSVHF+3WC6vHXhRqQTQw
 Ib2xtOd8GzHEIgA0uZOu9/qaEGChi0KikvplyhlWUTK2xAbQgYVXgVjxrzx25EXjCSJA
 AGUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797283694; x=1797888494;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dNMXnhxSXHdRlUoYsLmE6DLsRKjvjCh/X6YPa9GhtOU=;
 b=G6gj9EVW5WGdM3I7xBCTvUqUEUCu9r+uYHFTO/DGvzWJWabP9sIJjk36xbO5kw4ehy
 LmkEBHAkUgZkyN7Mh0vdid+Ons8E/ZjRJ62ZbeECO3EtrL8klGnkrnIK6ylrNZNQREra
 +K3PNBStgGLOXxHKEWgtNbNuSylP2Oj4XiIYjsu0EEhqDaMZIc4jvjIwZmAzX81UFvcZ
 qCSBmx6A6avhAvhHiI5cLejdAYs+I5PdlEe+YfDEtSN+D76yF8TKqg45+ogOnjjkc3hR
 aK3GXOf/v8uspBA/LZiIbgIxYPa5Bcu5rLKkJg2fr1dPaMaGLJR9Vgc4n7yMG45V4y7V
 QFpw==
X-Forwarded-Encrypted: i=1;
 AL+hErERPxOPFg7fWJKtzvbGMB6DoqheUeg0K71cunB9kyivWptLg8zgd4hW6K9eRM9y82a12n+hJ3I=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/1NeoBddQLuxe2UV4SuvU0//ksvF+EaebbzKGdoknR8OwXOdSf
 ermIPhqPNdKNQo/cIb9m7GfEkhQ9SCxrVcQ6q8/3vH5OYm/ttMYfY35swjav7FF3Ae4=
X-Gm-Gg: AZFdTZcGtrbCdzBRJeKG8JMsYzG7FOAh2P0KE/NKsy73iouShFjokNd3wcV2pMUXJou
 p4kCF1ZVdSJ4EwsUJqubh2HqUKDUMC+kr8SgRbleABBs8BAT6fFglgKr/MiZsQiLpaQhw+rvbbO
 h0G31NB7ipy2PS09NI2rqFB3oMZKmIaWMYLrzemtiNTZlyZ97yuiWeLKExVEP4fS92h9bgPmcxP
 SU1nI4AbdeoiMxbtX673J0A6AyFChehv/RCl1siUKT/p8tphZJhGElMqlbSGfnNgNy8ioR/c+Hm
 AK9CPfwzBCYyy6qCuRPJJF8KZyx/XLdWRCn8zzmWoUNQQ0nZR4ctWxSInkW5fo2idoXGJAH8luJ
 nSCY+lwXmAT4K+HPhWpTHHD1tcZ9JGueT8UN6kpyD9UXeI6XhRQK8wX7SQu3qkSCwZX3u8FW0Ch
 jnQxOcRvbrcg52fxgsCJEyJc4WAQRers+mc01zMu6PW+5AEXocvtkz5sbZrWZz4RiZY084OOCWo
 8ABXtCxI1NeBhnhBpOI2zTJCSuCvk53ImpjePUTZZnwOdKTYU/aCfBz2gSt+Xlm1UWLIM0U2yG9
 2KpPLn0NuUIt5U0NYMH26A+rDqzJKukDHz9ocfR8THgrbLGgqQgNz2L9IOMdsfzUUTd/PNvkFAz
 DSJeAI7BfOnT/iann5+NWxBW/
X-Received: by 2002:a05:6870:829f:b0:503:f0f5:fd12 with SMTP id
 586e51a60fabf-50660c4a5a5mr150463fac.21.1797283693756; 
 Mon, 14 Dec 2026 13:28:13 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:300e:26ab:7b88:ccd9?
 ([2600:8803:e7e4:500:300e:26ab:7b88:ccd9])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-50672e1aff7sm75077fac.10.2026.12.14.13.28.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 13:28:13 -0800 (PST)
Message-ID: <bbc96d0f-9877-488e-ab91-f8191e3a1681@baylibre.com>
Date: Mon, 14 Dec 2026 15:28:12 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] drivers: spmi: add driver for MediaTek's SPMI PMIF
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
 <20261210-mt8196-spmi-v2-1-430268fa8342@collabora.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261210-mt8196-spmi-v2-1-430268fa8342@collabora.com>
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 9:35 AM, Arnaud Ferraris wrote:
> This driver (ported from the Linux kernel) implements 1-byte wide read
> and write operations for the SPMI-PMIF bus found on MediaTek SoCs. It
> currently supports MT8195 and MT8196.

It looks like there are some differences between this and the Linux driver.
If these differences are intentional, we should say why here.

For example, Linux has 84c72fc05f73 ("spmi: mtk-pmif: Add workaround for
FSM lockup/error in read operation") [1]. Do we need that in U-Boot?

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=84c72fc05f73

> 
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
> ---
>  drivers/spmi/Kconfig         |   7 +
>  drivers/spmi/Makefile        |   1 +
>  drivers/spmi/spmi-mtk-pmif.c | 309 +++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 317 insertions(+)
> 
> diff --git a/drivers/spmi/Kconfig b/drivers/spmi/Kconfig
> index f8972371150..cab82e83c24 100644
> --- a/drivers/spmi/Kconfig
> +++ b/drivers/spmi/Kconfig
> @@ -27,6 +27,13 @@ config SPL_SPMI_MSM
>  	  Support SPMI bus implementation found on Qualcomm Snapdragon SoCs
>  	  in SPL.
>  
> +config SPMI_MTK_PMIF
> +	bool "Support MediaTek SPMI-PMIF bus"
> +	depends on SPMI
> +	help
> +	  Support SPMI bus implementation found on MediaTek SoCs. This
> +	  driver currently support the MT8195 and MT8196 SoCs.

supports

making it a bullet list makes it easy to add more targets in the future if
that is a possibility.

> +
>  config SPMI_SANDBOX
>  	bool "Support for Sandbox SPMI bus"
>  	depends on SPMI
> diff --git a/drivers/spmi/Makefile b/drivers/spmi/Makefile
> index 8cb93c820e0..016a8e6b734 100644
> --- a/drivers/spmi/Makefile
> +++ b/drivers/spmi/Makefile
> @@ -4,4 +4,5 @@
>  
>  obj-$(CONFIG_$(PHASE_)SPMI)  += spmi-uclass.o
>  obj-$(CONFIG_$(PHASE_)SPMI_MSM) += spmi-msm.o
> +obj-$(CONFIG_SPMI_MTK_PMIF) += spmi-mtk-pmif.o
>  obj-$(CONFIG_SPMI_SANDBOX) += spmi-sandbox.o
> diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
> new file mode 100644
> index 00000000000..603efd8ee86
> --- /dev/null
> +++ b/drivers/spmi/spmi-mtk-pmif.c
> @@ -0,0 +1,309 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2021 MediaTek Inc.
> + * Copyright (c) 2025-2026 Collabora Ltd
> + * Authors: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> + *          Arnaud Ferraris <arnaud.ferraris@collabora.com>
> + */
> +
> +#include <asm/io.h>
> +#include <clk.h>
> +#include <dm.h>
> +#include <dm/device_compat.h>
> +#include <dm/device-internal.h>
> +#include <linux/iopoll.h>
> +#include <spmi/spmi.h>

missing <linux/bitops.h> for BIT() and <linux/errno.h> for EINVAL.

> +
> +#define SWINF_IDLE		0x00
> +#define SWINF_WFVLDCLR		0x06
> +#define GET_SWINF(x)		(((x) >> 1) & 0x7)
> +
> +#define PMIF_CMD_EXT_REG_LONG	3
> +
> +#define PMIF_DELAY_US		2
> +#define PMIF_TIMEOUT_US		(10 * 1000)
> +
> +#define PMIF_CHAN_OFFSET	0x5
> +
> +struct ch_reg {
> +	u32 ch_sta;
> +	u32 wdata;
> +	u32 rdata;
> +	u32 ch_send;
> +	u32 ch_rdy;
> +};
> +
> +struct pmif_data {
> +	const u32 *regs;
> +	u32 soc_chan;

> +	u8 spmi_ver;
> +	u32 num_spmi_buses;

I don't see where these 2 fields are used. Can we drop them?

> +};
> +
> +struct pmif_bus {
> +	void __iomem *base;
> +	struct ch_reg chan;
> +	const struct pmif_data *data;
> +	struct clk_bulk clks;
> +};
> +
> +enum pmif_regs {
> +	PMIF_SWINF_0_STA,
> +	PMIF_SWINF_0_WDATA_31_0,
> +	PMIF_SWINF_0_RDATA_31_0,
> +	PMIF_SWINF_0_ACC,
> +	PMIF_SWINF_0_VLD_CLR,
> +	PMIF_SWINF_1_STA,
> +	PMIF_SWINF_1_WDATA_31_0,
> +	PMIF_SWINF_1_RDATA_31_0,
> +	PMIF_SWINF_1_ACC,
> +	PMIF_SWINF_1_VLD_CLR,
> +	PMIF_SWINF_2_STA,
> +	PMIF_SWINF_2_WDATA_31_0,
> +	PMIF_SWINF_2_RDATA_31_0,
> +	PMIF_SWINF_2_ACC,
> +	PMIF_SWINF_2_VLD_CLR,
> +	PMIF_SWINF_3_STA,
> +	PMIF_SWINF_3_WDATA_31_0,
> +	PMIF_SWINF_3_RDATA_31_0,
> +	PMIF_SWINF_3_ACC,
> +	PMIF_SWINF_3_VLD_CLR,};

missing newline for closing brace

> +
> +static const u32 mt8195_regs[] = {
> +	[PMIF_SWINF_0_ACC] = 0x0800,
> +	[PMIF_SWINF_0_WDATA_31_0] = 0x0804,
> +	[PMIF_SWINF_0_RDATA_31_0] = 0x0814,
> +	[PMIF_SWINF_0_VLD_CLR] = 0x0824,
> +	[PMIF_SWINF_0_STA] = 0x0828,
> +	[PMIF_SWINF_1_ACC] = 0x0840,
> +	[PMIF_SWINF_1_WDATA_31_0] = 0x0844,
> +	[PMIF_SWINF_1_RDATA_31_0] = 0x0854,
> +	[PMIF_SWINF_1_VLD_CLR] = 0x0864,
> +	[PMIF_SWINF_1_STA] = 0x0868,
> +	[PMIF_SWINF_2_ACC] = 0x0880,
> +	[PMIF_SWINF_2_WDATA_31_0] = 0x0884,
> +	[PMIF_SWINF_2_RDATA_31_0] = 0x0894,
> +	[PMIF_SWINF_2_VLD_CLR] = 0x08A4,
> +	[PMIF_SWINF_2_STA] = 0x08A8,
> +	[PMIF_SWINF_3_ACC] = 0x08C0,
> +	[PMIF_SWINF_3_WDATA_31_0] = 0x08C4,
> +	[PMIF_SWINF_3_RDATA_31_0] = 0x08D4,
> +	[PMIF_SWINF_3_VLD_CLR] = 0x08E4,
> +	[PMIF_SWINF_3_STA] = 0x08E8,
> +};
> +
> +static u32 pmif_readl(struct pmif_bus *pbus, enum pmif_regs reg)
> +{
> +	return readl(pbus->base + pbus->data->regs[reg]);
> +}
> +
> +static void pmif_writel(struct pmif_bus *pbus, u32 val, enum pmif_regs reg)
> +{
> +	writel(val, pbus->base + pbus->data->regs[reg]);
> +}
> +
> +static bool pmif_is_fsm_vldclr(struct pmif_bus *pbus)
> +{
> +	u32 reg_rdata = pmif_readl(pbus, pbus->chan.ch_sta);
> +
> +	return GET_SWINF(reg_rdata) == SWINF_WFVLDCLR;
> +}
> +
> +static int mtk_spmi_bus_read(struct udevice *dev, int sid, int pid, int reg)
> +{
> +	struct pmif_bus *pbus = dev_get_priv(dev);
> +	struct ch_reg *inf_reg;
> +	int ret, data;
> +	u32 cmd;
> +
> +	/* Check for argument validation. */
> +	if (sid & ~0xf) {
> +		dev_err(dev, "exceed the max slv id\n");
> +		return -EINVAL;
> +	}
> +
> +	/* Wait for Software Interface FSM state to be IDLE. */
> +	inf_reg = &pbus->chan;
> +	ret = readl_poll_sleep_timeout(pbus->base + pbus->data->regs[inf_reg->ch_sta],
> +				       data, GET_SWINF(data) == SWINF_IDLE,
> +				       PMIF_DELAY_US, PMIF_TIMEOUT_US);
> +	if (ret < 0) {
> +		/* set channel ready if the data has transferred */
> +		if (pmif_is_fsm_vldclr(pbus))
> +			pmif_writel(pbus, 1, inf_reg->ch_rdy);
> +		dev_err(dev, "failed to wait for SWINF_IDLE\n");
> +		return ret;
> +	}
> +
> +	/* Send the command. */
> +	cmd = (PMIF_CMD_EXT_REG_LONG << 30) | (sid << 24) | reg;
> +	pmif_writel(pbus, cmd, inf_reg->ch_send);
> +
> +	/*
> +	 * Wait for Software Interface FSM state to be WFVLDCLR,
> +	 * read the data and clear the valid flag.
> +	 */
> +	ret = readl_poll_sleep_timeout(pbus->base + pbus->data->regs[inf_reg->ch_sta],
> +				       data, GET_SWINF(data) == SWINF_WFVLDCLR,
> +				       PMIF_DELAY_US, PMIF_TIMEOUT_US);
> +	if (ret < 0) {
> +		dev_err(dev, "failed to wait for SWINF_WFVLDCLR\n");
> +		return ret;
> +	}
> +
> +	data = (int)(pmif_readl(pbus, inf_reg->rdata) & 0xff);
> +	pmif_writel(pbus, 1, inf_reg->ch_rdy);
> +
> +	return data;
> +}
> +
> +static int mtk_spmi_bus_write(struct udevice *dev, int sid, int pid, int reg, u8 val)
> +{
> +	struct pmif_bus *pbus = dev_get_priv(dev);
> +	struct ch_reg *inf_reg;
> +	int ret;
> +	u32 data, cmd;
> +
> +	/* Check for argument validation. */
> +	if (unlikely(sid & ~0xf)) {
> +		dev_err(dev, "exceed the max slv id\n");
> +		return -EINVAL;
> +	}

Should we check reg as well?

> +
> +	/* Wait for Software Interface FSM state to be IDLE. */
> +	inf_reg = &pbus->chan;
> +	ret = readl_poll_sleep_timeout(pbus->base + pbus->data->regs[inf_reg->ch_sta],
> +				       data, GET_SWINF(data) == SWINF_IDLE,
> +				       PMIF_DELAY_US, PMIF_TIMEOUT_US);
> +	if (ret < 0) {
> +		/* set channel ready if the data has transferred */
> +		if (pmif_is_fsm_vldclr(pbus))
> +			pmif_writel(pbus, 1, inf_reg->ch_rdy);
> +		dev_err(dev, "failed to wait for SWINF_IDLE\n");
> +		return ret;
> +	}
> +
> +	pmif_writel(pbus, (u32)val, inf_reg->wdata);
> +
> +	/* Send the command. */
> +	cmd = (PMIF_CMD_EXT_REG_LONG << 30) | BIT(29) | (sid << 24) | reg;
> +	pmif_writel(pbus, cmd, inf_reg->ch_send);
> +
> +	return 0;
> +}
> +
> +static const struct pmif_data mt8195_pmif_data = {
> +	.regs = mt8195_regs,
> +	.soc_chan = 2,
> +};
> +
> +static const struct pmif_data mt8196_pmif_data = {
> +	.regs = mt8195_regs,
> +	.soc_chan = 2,
> +	.spmi_ver = 2,
> +	.num_spmi_buses = 2,
> +};
> +
> +static int mtk_spmi_bus_probe(struct udevice *dev)
> +{
> +	struct pmif_data *drv_data = (struct pmif_data *)dev_get_driver_data(dev);
> +	struct pmif_bus *pbus = dev_get_priv(dev);
> +	u32 chan_offset;
> +	int ret;
> +
> +	pbus->data = drv_data;
> +	chan_offset = PMIF_CHAN_OFFSET * pbus->data->soc_chan;
> +	pbus->chan.ch_sta = PMIF_SWINF_0_STA + chan_offset;
> +	pbus->chan.wdata = PMIF_SWINF_0_WDATA_31_0 + chan_offset;
> +	pbus->chan.rdata = PMIF_SWINF_0_RDATA_31_0 + chan_offset;
> +	pbus->chan.ch_send = PMIF_SWINF_0_ACC + chan_offset;
> +	pbus->chan.ch_rdy = PMIF_SWINF_0_VLD_CLR + chan_offset;
> +
> +	pbus->base = devfdt_remap_addr_name(dev, "pmif");

I think usually we use dev_remap_addr_name() for this rather than assuming
flat tree.

> +	if (!pbus->base) {
> +		dev_err(dev, "Failed to map PMIF address\n");
> +		return -EINVAL;
> +	}
> +
> +	ret = clk_get_bulk(dev, &pbus->clks);
> +	if (ret < 0) {
> +		dev_err(dev, "Failed to get clocks\n");
> +		return ret;
> +	}
> +
> +	ret = clk_enable_bulk(&pbus->clks);
> +	if (ret) {
> +		dev_err(dev, "Failed to enable clocks\n");
> +		return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static const struct udevice_id mtk_spmi_bus_match_table[] = {
> +	{
> +		.compatible = "mediatek,mt8195-spmi",
> +		.data = (unsigned long)&mt8195_pmif_data,
> +	}, {
> +		/* sentinel */
> +	},
> +};
> +

static const
> +struct dm_spmi_ops mtk_spmi_bus_ops = {
> +	.read = mtk_spmi_bus_read,
> +	.write = mtk_spmi_bus_write,
> +};
> +
> +U_BOOT_DRIVER(mtk_spmi_bus) = {
> +	.name = "mtk-spmi-bus",
> +	.id = UCLASS_SPMI,
> +	.ops = &mtk_spmi_bus_ops,
> +	.probe = mtk_spmi_bus_probe,
> +	.of_match = mtk_spmi_bus_match_table,
> +	.priv_auto = sizeof(struct pmif_bus),
> +};
> +
> +/*
> + * Note: This driver doesn't implement nor make use of any feature of the SPMI
> + * arbiter. Instead it only processes the arbiter node in order to bind the
> + * child busses to the relevant driver.
> + */
> +static int mtk_spmi_arb_bind(struct udevice *dev)
> +{
> +	struct pmif_data *drv_data = (struct pmif_data *)dev_get_driver_data(dev);
> +	struct driver *drv = DM_DRIVER_GET(mtk_spmi_bus);
> +	ofnode child, node = dev_ofnode(dev);
> +	int ret;
> +
> +	ofnode_for_each_subnode(child, node) {
> +		if (!ofnode_name_eq(child, "spmi"))
> +			continue;

Should we also have this check?

		if (!ofnode_is_enabled(child))
			continue;

> +
> +		/* Bind the subnode to the mtk-spmi-bus driver */
> +		ret = device_bind_with_driver_data(dev, drv, ofnode_get_name(child),
> +						   (ulong)drv_data, child, NULL);
> +		if (ret) {
> +			dev_err(dev, "Error binding '%s' to driver '%s': %d\n",
> +				ofnode_get_name(child), drv->name, ret);
> +			return ret;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +static const struct udevice_id mtk_spmi_arb_match_table[] = {
> +	{
> +		.compatible = "mediatek,mt8196-spmi",
> +		.data = (unsigned long)&mt8196_pmif_data,
> +	}, {
> +		/* sentinel */
> +	},
> +};
> +
> +U_BOOT_DRIVER(mtk_spmi_arb) = {
> +	.name = "mtk-spmi-arb",
> +	.id = UCLASS_SPMI,

This is the arbiter, it doesn't provide SPMI function. Perhaps UCLASS_NOP
is better here?

> +	.bind = mtk_spmi_arb_bind,
> +	.of_match = mtk_spmi_arb_match_table,
> +};
> 

