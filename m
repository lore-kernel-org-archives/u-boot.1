Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E35606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kM/ccpw7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCS+700C
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4219282117;
	Wed, 16 Dec 2026 14:05:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y4LT_NZ18bA9; Wed, 16 Dec 2026 14:05:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 030D381F57
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797429901;
	b=WW2ilr7SuBVF8WH0+bS4DGAF+ij7G/xfQhzhoXGDwIIFW7BHMC57WnZBqyY+giDvrkQa
	 tAoOvjGenyLctASP4t7YqYLp79QmITvOa4hR/VUI71tROuvd84YlPY2OpJN0w0OZn1QF3
	 QDGTidS5KkLR+2SKOgLVCJJzAb7SQFpLIHZ4lA9+YTs7efjSVDWkS2ODJMCDYkFNXYluq
	 XuwFLf5GdsJJlX4uQzh6ea1QSGuxWLwvq33y0Jx89RWeSlVCJ/1uuf+7j5KvQo17vkN0A
	 YW7ttLr+VhQteirdz+WNC0URt12Nrfpaks92sOHyJ1sNoMrGW2Pu61LoucjyXyRVwmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=plEhffi+6l18E1U5G7J9IfKEUwWi+pC+ndE+FovDwEE=;
	b=U0EMKM2KHeUnlVjvJcfAVqkpuQ88ICmuY3j5V6TjtlbwmUmPmK05gg9csXo47XLLJPN/
	 MzOiSCMS8RmKQb04PRsrKDEA9aOn5VeEKaLNl3KTQWdg6weF6kWvtrzumcNzvCwkcFRYH
	 u09mMEoSZjG/uO4gPm9eiTAuaoNI6CjzaMdrYqEt3r8Z1W6hCKkZp9zNJJiND7xUEKlh3
	 1ETNCdrVWvq5tLU6bj3oqcPntKt2RsS9O7shW1W1F5rFpAwbnUjQPndA0HHU8GnR2DjRK
	 nc4SFndBeVPCzAVAp4b7GSDiOaeA5uFMtCTmvvmUoI8z+9BkvZH5SO1jADaXSKm0TWA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797429901;
	bh=plEhffi+6l18E1U5G7J9IfKEUwWi+pC+ndE+FovDwEE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kM/ccpw7AHTAqWodiE57ovC6hXmFqEz6TiCqXLM5hek6HwxCuYDvoiXfSd/DYLaRH
	 92aml8YphxY8drEi/PHLczwdkaklGZbpPwP5Rspw5jNV6LEB8RsDWoiIQDjfSEqLxL
	 kLE1xME75FUTu0ykVhPmUjsv/s3+18pIbDadiHjlXB4IdsHp9QzJ2yYIyY++au9HBN
	 IiXX8px6rNVmdbIUGlM7PH3811W6L6Y/VSrO8yjAYwl57L9874hK+e6UudxS/rk4Na
	 AEQnKzKs/fbiApD+f7wB+r6ETp9uUAlfaizVvt1Fc+Lb7erseuSIMo5OoSG/Isr6lk
	 AfJ457sYimQNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 030D381F57;
	Wed, 16 Dec 2026 14:05:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 349501A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:04:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1AB9240DC3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:04:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jHYFpLNDLKbj for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:04:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A915940CE4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=RCS+700C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A915940CE4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:04:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5C09062802;
 Wed, 16 Dec 2026 14:04:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 617FC1F0156E;
 Wed, 16 Dec 2026 14:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429895;
 bh=plEhffi+6l18E1U5G7J9IfKEUwWi+pC+ndE+FovDwEE=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=RCS+700CNAcPjlhr9yJrvTDE1yudo5CD+RIP3VRpw1++/q4710+mK4C0NizjBpV2q
 NoaVubmhRV4MIYDgbpYXeZFVgAKsmFMvUbjsDmRx+LpsMZcK8KjrzgaEkHQv+8yF/V
 J9AiCipPRWi5j1ZE4bm/xIuhKXDJxiy5h+H81agIJ5PYaZMy73iU1CkjksBCb2V3XO
 WmQRzZpzQ4GvuMZSmYwo9aXHJoc8W3IzbgJvFDeWXdLKUypHdUVmaomwEOl+RMewAS
 Xfv1RJ93HvPE515NJtLGoxWyaRP7UtmOpcMwctJV4itRnC8Kg38C3m9G9QaZEHf7Kp
 0wz6tY4OIb3Ug==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 1/9] clk: qcom: add GCC clock driver support for
 shikra SoC
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, lukma@nabladev.com, 
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com, 
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de, nikroks@mainlining.org, 
 jbx6244@gmail.com, u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <20261207120226.3658324-2-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
 <20261207120226.3658324-2-aswin.murugan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:34:35 +0530
Message-Id: <179742987545.2855751.2530946210754799933.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=17549;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=srd9tfQa59PUyNKBSZyIGfLWl8t3WN5/9vi+pBcX6tQ=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZlWLL1x/aMv5K7+n3yn0y6pk3LfmYL3ws6PVFTcWC
 uXyJMSndJSyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBE9uYx/JXefXb1lxoG9T+H
 7rLujF5SzlOzdGeARTPvPT3+96vuVhYxMiwI4reSTQvojOh+3cc86yx38PpITrX9T+6V2pr6uim
 9YQUA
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add initial support for the Global Clock Controller (GCC) on
> Qualcomm Shikra SoC.
> 
> This introduces a new clock driver (clock-shikra.c) implementing
> the required clocks for early boot and peripheral enablement.
> Update Kconfig and Makefile to include the Shikra GCC clock
> driver in the build.
> 
> The driver currently provides basic clock definitions required
> for system initialization.
> 
> Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
>
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index 0d8f5028a4e..2ff0d8c99b3 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -113,6 +113,14 @@ config CLK_QCOM_SDM845
>  	  on the Snapdragon 845 SoC. This driver supports the clocks
>  	  and resets exposed by the GCC hardware block.
>  
> +config CLK_QCOM_SHIKRA
> +	bool "Qualcomm Shikra GCC"
> +	select CLK_QCOM
> +	help
> +	  Say Y here to enable support for the Global Clock Controller
> +	  on the Shikra SoC. This driver supports the clocks
> +	  and resets exposed by the GCC hardware block.
> +
>  config CLK_QCOM_SM6115
>  	bool "Qualcomm SM6115 GCC"
>  	select CLK_QCOM
> diff --git a/drivers/clk/qcom/Makefile b/drivers/clk/qcom/Makefile
> index 73cafc3f938..11d6c85af3f 100644
> --- a/drivers/clk/qcom/Makefile
> +++ b/drivers/clk/qcom/Makefile
> @@ -18,6 +18,7 @@ obj-$(CONFIG_CLK_QCOM_RPMH) += clock-rpmh.o
>  obj-$(CONFIG_CLK_QCOM_SA8775P) += clock-sa8775p.o
>  obj-$(CONFIG_CLK_QCOM_SC7180) += clock-sc7180.o
>  obj-$(CONFIG_CLK_QCOM_SC7280) += clock-sc7280.o
> +obj-$(CONFIG_CLK_QCOM_SHIKRA) += clock-shikra.o
>  obj-$(CONFIG_CLK_QCOM_SM6115) += clock-sm6115.o
>  obj-$(CONFIG_CLK_QCOM_SM6125) += clock-sm6125.o
>  obj-$(CONFIG_CLK_QCOM_SM6350) += clock-sm6350.o
> diff --git a/drivers/clk/qcom/clock-shikra.c b/drivers/clk/qcom/clock-shikra.c
> new file mode 100644
> index 00000000000..92ce86d4951
> --- /dev/null
> +++ b/drivers/clk/qcom/clock-shikra.c
> @@ -0,0 +1,363 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <linux/types.h>
> +#include <clk-uclass.h>
> +#include <dm.h>
> +#include <linux/delay.h>
> +#include <asm/io.h>
> +#include <linux/bug.h>
> +#include <linux/bitops.h>
> +#include <dt-bindings/clock/qcom,shikra-gcc.h>
> +#include "clock-qcom.h"
> +
> +#define GCC_QUPV3_WRAP0_S0_CLK_CMD_RCGR	0x1f148
> +#define GCC_SDCC1_APPS_CLK_CMD_RCGR		0x38028
> +#define GCC_SDCC2_APPS_CLK_CMD_RCGR		0x1e00c
> +#define GCC_USB20_MASTER_CLK_CMD_RCGR		0xb003c
> +#define GCC_USB20_MOCK_UTMI_CLK_CMD_RCGR	0xb0020
> +#define GCC_USB30_PRIM_MASTER_CLK_CMD_RCGR	0x1a01c
> +#define GCC_USB30_PRIM_MOCK_UTMI_CLK_CMD_RCGR	0x1a034
> +#define GCC_USB3_PRIM_PHY_AUX_CLK_CMD_RCGR	0x1a060
> +
> +static const struct pll_vote_clk gpll6_vote_clk = {
> +	.status = 0x6024,

Why the PLL status register here? Linux checks LOCK_DET (BIT(31)) in the PLL mode register
(offset 0x0) in wait_for_pll(), and so does the qcm2290 driver here (.status = 0x6000).
clk_enable_gpll0() polls this without any timeout, so with a wrong register it would just
hang. Ditto for gpll7_vote_clk.

> +	.status_bit = BIT(31),
> +	.ena_vote = 0x79000,
> +	.vote_bit = BIT(6),
> +};
> +
> +static const struct pll_vote_clk gpll7_vote_clk = {
> +	.status = 0x7024,
> +	.status_bit = BIT(31),
> +	.ena_vote = 0x79000,
> +	.vote_bit = BIT(7),
> +};
> +
> +static const struct freq_tbl ftbl_gcc_qupv3_wrap0_s0_clk_src[] = {
> +	F(7372800, CFG_CLK_SRC_GPLL0_AUX2, 1, 384, 15625),
> +	F(14745600, CFG_CLK_SRC_GPLL0_AUX2, 1, 768, 15625),
> +	F(19200000, CFG_CLK_SRC_CXO, 1, 0, 0),
> +	F(29491200, CFG_CLK_SRC_GPLL0_AUX2, 1, 1536, 15625),
> +	F(32000000, CFG_CLK_SRC_GPLL0_AUX2, 1, 8, 75),
> +	F(48000000, CFG_CLK_SRC_GPLL0_AUX2, 1, 4, 25),
> +	F(64000000, CFG_CLK_SRC_GPLL0_AUX2, 1, 16, 75),
> +	F(75000000, CFG_CLK_SRC_GPLL0_AUX2, 4, 0, 0),
> +	F(80000000, CFG_CLK_SRC_GPLL0_AUX2, 1, 4, 15),
> +	F(96000000, CFG_CLK_SRC_GPLL0_AUX2, 1, 8, 25),
> +	F(100000000, CFG_CLK_SRC_GPLL0_AUX2, 3, 0, 0),
> +	F(102400000, CFG_CLK_SRC_GPLL0_AUX2, 1, 128, 375),
> +	F(112000000, CFG_CLK_SRC_GPLL0_AUX2, 1, 28, 75),
> +	F(117964800, CFG_CLK_SRC_GPLL0_AUX2, 1, 6144, 15625),
> +	F(120000000, CFG_CLK_SRC_GPLL0_AUX2, 2.5, 0, 0),
> +	F(128000000, CFG_CLK_SRC_GPLL6, 3, 0, 0),
> +	{ }
> +};
> +
> +static const struct freq_tbl ftbl_gcc_sdcc1_apps_clk_src[] = {
> +	F(144000, CFG_CLK_SRC_CXO, 16, 3, 25),
> +	F(400000, CFG_CLK_SRC_CXO, 12, 1, 4),
> +	F(20000000, CFG_CLK_SRC_GPLL0_AUX2, 5, 1, 3),
> +	F(25000000, CFG_CLK_SRC_GPLL0_AUX2, 6, 1, 2),
> +	F(50000000, CFG_CLK_SRC_GPLL0_AUX2, 6, 0, 0),
> +	F(100000000, CFG_CLK_SRC_GPLL0_AUX2, 3, 0, 0),
> +	F(192000000, CFG_CLK_SRC_GPLL6, 2, 0, 0),
> +	F(384000000, CFG_CLK_SRC_GPLL6, 1, 0, 0),
> +	{ }
> +};
> +
> +static const struct freq_tbl ftbl_gcc_sdcc2_apps_clk_src[] = {
> +	F(400000, CFG_CLK_SRC_CXO, 12, 1, 4),
> +	F(19200000, CFG_CLK_SRC_CXO, 1, 0, 0),
> +	F(25000000, CFG_CLK_SRC_GPLL0_AUX2, 12, 0, 0),
> +	F(50000000, CFG_CLK_SRC_GPLL0_AUX2, 6, 0, 0),
> +	F(100000000, CFG_CLK_SRC_GPLL0_AUX2, 3, 0, 0),
> +	F(202000000, CFG_CLK_SRC_GPLL7, 4, 0, 0),
> +	{ }
> +};
> +
> +static const struct freq_tbl ftbl_gcc_usb20_master_clk_src[] = {
> +	F(60000000, CFG_CLK_SRC_GPLL0_AUX2, 5, 0, 0),
> +	F(120000000, CFG_CLK_SRC_GPLL0, 5, 0, 0),
> +	{ }
> +};
> +
> +static const struct freq_tbl ftbl_gcc_usb30_prim_master_clk_src[] = {
> +	F(66666667, CFG_CLK_SRC_GPLL0_AUX2, 4.5, 0, 0),
> +	F(133333333, CFG_CLK_SRC_GPLL0, 4.5, 0, 0),
> +	F(200000000, CFG_CLK_SRC_GPLL0, 3, 0, 0),
> +	F(240000000, CFG_CLK_SRC_GPLL0, 2.5, 0, 0),
> +	{ }
> +};
> +
> +static ulong shikra_set_rate(struct clk *clk, ulong rate)
> +{
> +	struct msm_clk_priv *priv = dev_get_priv(clk->dev);
> +	const struct freq_tbl *freq;
> +
> +	switch (clk->id) {
> +	case GCC_QUPV3_WRAP0_S0_CLK:
> +		/*
> +		 * ftbl_gcc_qupv3_wrap0_s0_clk_src[]'s last entry is
> +		 * GPLL6-sourced; vote defensively even though this port's
> +		 * only requested rate (debug_uart_clock, 14745600) resolves
> +		 * to the GPLL0-sourced entry.
> +		 */
> +		clk_enable_gpll0(priv->base, &gpll6_vote_clk);
> +		freq = qcom_find_freq(ftbl_gcc_qupv3_wrap0_s0_clk_src, rate);
> +		clk_rcg_set_rate_mnd(priv->base, GCC_QUPV3_WRAP0_S0_CLK_CMD_RCGR,
> +				     freq->pre_div, freq->m, freq->n, freq->src, 16);
> +		return freq->freq;
> +	case GCC_SDCC1_APPS_CLK:
> +		clk_enable_gpll0(priv->base, &gpll6_vote_clk);
> +		freq = qcom_find_freq(ftbl_gcc_sdcc1_apps_clk_src, rate);
> +		clk_rcg_set_rate_mnd(priv->base, GCC_SDCC1_APPS_CLK_CMD_RCGR,
> +				     freq->pre_div, freq->m, freq->n, freq->src, 8);
> +		return freq->freq;
> +	case GCC_SDCC2_APPS_CLK:
> +		clk_enable_gpll0(priv->base, &gpll7_vote_clk);
> +		freq = qcom_find_freq(ftbl_gcc_sdcc2_apps_clk_src, rate);
> +		clk_rcg_set_rate_mnd(priv->base, GCC_SDCC2_APPS_CLK_CMD_RCGR,
> +				     freq->pre_div, freq->m, freq->n, freq->src, 8);
> +		return freq->freq;
> +	case GCC_USB20_MASTER_CLK:
> +		freq = qcom_find_freq(ftbl_gcc_usb20_master_clk_src, rate);
> +		clk_rcg_set_rate_mnd(priv->base, GCC_USB20_MASTER_CLK_CMD_RCGR,
> +				     freq->pre_div, freq->m, freq->n, freq->src, 8);
> +		return freq->freq;
> +	case GCC_USB20_MOCK_UTMI_CLK:
> +		WARN(rate != 19200000,
> +		     "Unexpected rate for USB20_MOCK_UTMI_CLK: %lu\n", rate);
> +		clk_rcg_set_rate(priv->base, GCC_USB20_MOCK_UTMI_CLK_CMD_RCGR,
> +				 0, CFG_CLK_SRC_CXO);
> +		return rate;
> +	case GCC_USB30_PRIM_MASTER_CLK:
> +		freq = qcom_find_freq(ftbl_gcc_usb30_prim_master_clk_src, rate);
> +		clk_rcg_set_rate_mnd(priv->base, GCC_USB30_PRIM_MASTER_CLK_CMD_RCGR,
> +				     freq->pre_div, freq->m, freq->n, freq->src, 8);
> +		clk_rcg_set_rate(priv->base, GCC_USB3_PRIM_PHY_AUX_CLK_CMD_RCGR,
> +				 0, CFG_CLK_SRC_CXO);
> +		return freq->freq;
> +	case GCC_USB30_PRIM_MOCK_UTMI_CLK:
> +		WARN(rate != 19200000,
> +		     "Unexpected rate for USB30_PRIM_MOCK_UTMI_CLK: %lu\n", rate);
> +		clk_rcg_set_rate(priv->base, GCC_USB30_PRIM_MOCK_UTMI_CLK_CMD_RCGR,
> +				 0, CFG_CLK_SRC_CXO);
> +		return rate;
> +	default:
> +		return 0;
> +	}
> +}
> +
> +static const struct gate_clk shikra_clks[] = {
> +	GATE_CLK(GCC_AHB2PHY_CSI_CLK, 0x1d004, BIT(0)),
> +	GATE_CLK_POLLED(GCC_AHB2PHY_USB_CLK, 0x1d008, BIT(0), 0x1d008),
> +	GATE_CLK_POLLED(GCC_BOOT_ROM_AHB_CLK, 0x7900c, BIT(1), 0x23004),
> +	GATE_CLK_POLLED(GCC_CAMSS_AXI_CLK, 0x58044, BIT(0), 0x58044),
> +	GATE_CLK(GCC_CAMSS_CAMNOC_ATB_CLK, 0x5804c, BIT(0)),
> +	GATE_CLK_POLLED(GCC_CAMSS_CAMNOC_DRAGONLINK_ATB_CLK, 0x58060, BIT(0), 0x58060),
> +	GATE_CLK(GCC_CAMSS_CAMNOC_NTS_XO_CLK, 0x58050, BIT(0)),
> +	GATE_CLK_POLLED(GCC_CAMSS_CCI_0_CLK, 0x56018, BIT(0), 0x56018),
> +	GATE_CLK_POLLED(GCC_CAMSS_CPHY_0_CLK, 0x52088, BIT(0), 0x52088),
> +	GATE_CLK_POLLED(GCC_CAMSS_CPHY_1_CLK, 0x5208c, BIT(0), 0x5208c),
> +	GATE_CLK_POLLED(GCC_CAMSS_CSI0PHYTIMER_CLK, 0x45018, BIT(0), 0x45018),
> +	GATE_CLK_POLLED(GCC_CAMSS_CSI1PHYTIMER_CLK, 0x45034, BIT(0), 0x45034),
> +	GATE_CLK_POLLED(GCC_CAMSS_MCLK0_CLK, 0x51018, BIT(0), 0x51018),
> +	GATE_CLK_POLLED(GCC_CAMSS_MCLK1_CLK, 0x51034, BIT(0), 0x51034),
> +	GATE_CLK_POLLED(GCC_CAMSS_MCLK2_CLK, 0x51050, BIT(0), 0x51050),
> +	GATE_CLK_POLLED(GCC_CAMSS_MCLK3_CLK, 0x5106c, BIT(0), 0x5106c),
> +	GATE_CLK_POLLED(GCC_CAMSS_NRT_AXI_CLK, 0x58054, BIT(0), 0x58054),
> +	GATE_CLK_POLLED(GCC_CAMSS_OPE_AHB_CLK, 0x5503c, BIT(0), 0x5503c),
> +	GATE_CLK_POLLED(GCC_CAMSS_OPE_CLK, 0x5501c, BIT(0), 0x5501c),
> +	GATE_CLK_POLLED(GCC_CAMSS_RT_AXI_CLK, 0x5805c, BIT(0), 0x5805c),
> +	GATE_CLK_POLLED(GCC_CAMSS_TFE_0_CLK, 0x5201c, BIT(0), 0x5201c),
> +	GATE_CLK_POLLED(GCC_CAMSS_TFE_0_CPHY_RX_CLK, 0x5207c, BIT(0), 0x5207c),
> +	GATE_CLK_POLLED(GCC_CAMSS_TFE_0_CSID_CLK, 0x520ac, BIT(0), 0x520ac),
> +	GATE_CLK_POLLED(GCC_CAMSS_TFE_1_CLK, 0x5203c, BIT(0), 0x5203c),
> +	GATE_CLK_POLLED(GCC_CAMSS_TFE_1_CPHY_RX_CLK, 0x52080, BIT(0), 0x52080),
> +	GATE_CLK_POLLED(GCC_CAMSS_TFE_1_CSID_CLK, 0x520cc, BIT(0), 0x520cc),
> +	GATE_CLK_POLLED(GCC_CAMSS_TOP_AHB_CLK, 0x58028, BIT(0), 0x58028),
> +	GATE_CLK_POLLED(GCC_CAM_THROTTLE_NRT_CLK, 0x79004, BIT(16), 0x17070),
> +	GATE_CLK_POLLED(GCC_CAM_THROTTLE_RT_CLK, 0x79004, BIT(15), 0x1706c),
> +	GATE_CLK_POLLED(GCC_CFG_NOC_USB2_PRIM_AXI_CLK, 0x111c4, BIT(0), 0x111c4),
> +	GATE_CLK_POLLED(GCC_CFG_NOC_USB3_PRIM_AXI_CLK, 0x1a07c, BIT(0), 0x1a07c),
> +	GATE_CLK(GCC_DDRSS_GPU_AXI_CLK, 0x71000, BIT(0)),
> +	GATE_CLK_POLLED(GCC_DDRSS_MEMNOC_PCIE_SF_CLK, 0x29044, BIT(0), 0x29044),
> +	GATE_CLK(GCC_DISP_GPLL0_DIV_CLK_SRC, 0x79004, BIT(11)),
> +	GATE_CLK_POLLED(GCC_DISP_HF_AXI_CLK, 0x17020, BIT(0), 0x17020),
> +	GATE_CLK_POLLED(GCC_DISP_THROTTLE_CORE_CLK, 0x79004, BIT(13), 0x17064),
> +	GATE_CLK_POLLED(GCC_EMAC0_AHB_CLK, 0xad010, BIT(0), 0xad010),
> +	GATE_CLK_POLLED(GCC_EMAC0_AXI_CLK, 0xad014, BIT(0), 0xad014),
> +	GATE_CLK_POLLED(GCC_EMAC0_AXI_SYS_NOC_CLK, 0x109d4, BIT(0), 0x109d4),
> +	GATE_CLK(GCC_EMAC0_CC_SGMIIPHY_RX_CLK, 0xad044, BIT(0)),
> +	GATE_CLK(GCC_EMAC0_CC_SGMIIPHY_TX_CLK, 0xad03c, BIT(0)),
> +	GATE_CLK_POLLED(GCC_EMAC0_PHY_AUX_CLK, 0xad018, BIT(0), 0xad018),
> +	GATE_CLK_POLLED(GCC_EMAC0_PTP_CLK, 0xad034, BIT(0), 0xad034),
> +	GATE_CLK_POLLED(GCC_EMAC0_RGMII_CLK, 0xad038, BIT(0), 0xad038),
> +	GATE_CLK_POLLED(GCC_EMAC1_AHB_CLK, 0xae010, BIT(0), 0xae010),
> +	GATE_CLK_POLLED(GCC_EMAC1_AXI_CLK, 0xae014, BIT(0), 0xae014),
> +	GATE_CLK_POLLED(GCC_EMAC1_AXI_SYS_NOC_CLK, 0x109f4, BIT(0), 0x109f4),
> +	GATE_CLK(GCC_EMAC1_CC_SGMIIPHY_RX_CLK, 0xae044, BIT(0)),
> +	GATE_CLK(GCC_EMAC1_CC_SGMIIPHY_TX_CLK, 0xae03c, BIT(0)),
> +	GATE_CLK_POLLED(GCC_EMAC1_PHY_AUX_CLK, 0xae018, BIT(0), 0xae018),
> +	GATE_CLK_POLLED(GCC_EMAC1_PTP_CLK, 0xae034, BIT(0), 0xae034),
> +	GATE_CLK_POLLED(GCC_EMAC1_RGMII_CLK, 0xae038, BIT(0), 0xae038),
> +	GATE_CLK_POLLED(GCC_GP1_CLK, 0x4d000, BIT(0), 0x4d000),
> +	GATE_CLK_POLLED(GCC_GP2_CLK, 0x4e000, BIT(0), 0x4e000),
> +	GATE_CLK_POLLED(GCC_GP3_CLK, 0x4f000, BIT(0), 0x4f000),
> +	GATE_CLK(GCC_GPU_GPLL0_CLK_SRC, 0x7900c, BIT(18)),
> +	GATE_CLK(GCC_GPU_GPLL0_DIV_CLK_SRC, 0x7900c, BIT(19)),
> +	GATE_CLK_POLLED(GCC_GPU_MEMNOC_GFX_CLK, 0x3600c, BIT(0), 0x3600c),
> +	GATE_CLK_POLLED(GCC_GPU_SMMU_VOTE_CLK, 0x7d000, BIT(0), 0x7d000),
> +	GATE_CLK_POLLED(GCC_GPU_SNOC_DVM_GFX_CLK, 0x36018, BIT(0), 0x36018),
> +	GATE_CLK_POLLED(GCC_GPU_THROTTLE_CORE_CLK, 0x7900c, BIT(21), 0x36048),
> +	GATE_CLK_POLLED(GCC_MMU_TCU_VOTE_CLK, 0x7d06c, BIT(0), 0x7d06c),
> +	GATE_CLK_POLLED(GCC_PCIE_AUX_CLK, 0x79018, BIT(0), 0xaf044),
> +	GATE_CLK_POLLED(GCC_PCIE_CFG_AHB_CLK, 0x7900c, BIT(27), 0xaf010),
> +	GATE_CLK(GCC_PCIE_CLKREF_EN, 0xb8000, BIT(0)),
> +	GATE_CLK_POLLED(GCC_PCIE_MSTR_AXI_CLK, 0x7900c, BIT(30), 0xaf020),
> +	GATE_CLK(GCC_PCIE_PIPE_CLK, 0x79018, BIT(2)),
> +	GATE_CLK_POLLED(GCC_PCIE_RCHNG_PHY_CLK, 0x7900c, BIT(31), 0xaf040),
> +	GATE_CLK_POLLED(GCC_PCIE_SLEEP_CLK, 0x79018, BIT(1), 0xaf04c),
> +	GATE_CLK_POLLED(GCC_PCIE_SLV_AXI_CLK, 0x7900c, BIT(29), 0xaf018),
> +	GATE_CLK_POLLED(GCC_PCIE_SLV_Q2A_AXI_CLK, 0x7900c, BIT(28), 0xaf014),
> +	GATE_CLK_POLLED(GCC_PCIE_TBU_CLK, 0x79018, BIT(6), 0xaf098),
> +	GATE_CLK_POLLED(GCC_PCIE_THROTTLE_CORE_CLK, 0x79018, BIT(5), 0xaf094),
> +	GATE_CLK_POLLED(GCC_PCIE_THROTTLE_XO_CLK, 0x79018, BIT(4), 0xaf090),
> +	GATE_CLK_POLLED(GCC_PCIE_TILE_AXI_SYS_NOC_CLK, 0x10f2c, BIT(0), 0x10f2c),
> +	GATE_CLK_POLLED(GCC_PDM2_CLK, 0x2000c, BIT(0), 0x2000c),
> +	GATE_CLK_POLLED(GCC_PDM_AHB_CLK, 0x20004, BIT(0), 0x20004),
> +	GATE_CLK_POLLED(GCC_PDM_XO4_CLK, 0x20008, BIT(0), 0x20008),
> +	GATE_CLK_POLLED(GCC_PWM0_XO512_CLK, 0x2002c, BIT(0), 0x2002c),
> +	GATE_CLK_POLLED(GCC_QMIP_CAMERA_NRT_AHB_CLK, 0x79004, BIT(9), 0x17014),
> +	GATE_CLK_POLLED(GCC_QMIP_CAMERA_RT_AHB_CLK, 0x79004, BIT(12), 0x17060),
> +	GATE_CLK_POLLED(GCC_QMIP_DISP_AHB_CLK, 0x79004, BIT(10), 0x17018),
> +	GATE_CLK_POLLED(GCC_QMIP_GPU_CFG_AHB_CLK, 0x7900c, BIT(20), 0x36040),
> +	GATE_CLK_POLLED(GCC_QMIP_PCIE_CFG_AHB_CLK, 0x79018, BIT(3), 0xaf08c),
> +	GATE_CLK_POLLED(GCC_QMIP_VIDEO_VCODEC_AHB_CLK, 0x79004, BIT(8), 0x17010),
> +	GATE_CLK_POLLED(GCC_QUPV3_WRAP0_CORE_2X_CLK, 0x79004, BIT(21), 0x1f014),
> +	GATE_CLK_POLLED(GCC_QUPV3_WRAP0_CORE_CLK, 0x79004, BIT(20), 0x1f00c),
> +	GATE_CLK_POLLED(GCC_QUPV3_WRAP0_S0_CLK, 0x79004, BIT(22), 0x1f144),
> +	GATE_CLK_POLLED(GCC_QUPV3_WRAP0_S1_CLK, 0x79004, BIT(23), 0x1f274),
> +	GATE_CLK_POLLED(GCC_QUPV3_WRAP0_S2_CLK, 0x79004, BIT(24), 0x1f3a4),
> +	GATE_CLK_POLLED(GCC_QUPV3_WRAP0_S3_CLK, 0x79004, BIT(25), 0x1f4d4),
> +	GATE_CLK_POLLED(GCC_QUPV3_WRAP0_S4_CLK, 0x79004, BIT(26), 0x1f604),
> +	GATE_CLK_POLLED(GCC_QUPV3_WRAP0_S5_CLK, 0x79004, BIT(27), 0x1f734),
> +	GATE_CLK_POLLED(GCC_QUPV3_WRAP0_S6_CLK, 0x79004, BIT(28), 0x1f864),
> +	GATE_CLK_POLLED(GCC_QUPV3_WRAP0_S7_CLK, 0x79004, BIT(29), 0x1f994),
> +	GATE_CLK_POLLED(GCC_QUPV3_WRAP0_S8_CLK, 0x79004, BIT(30), 0x1fac4),
> +	GATE_CLK_POLLED(GCC_QUPV3_WRAP0_S9_CLK, 0x79004, BIT(31), 0x1fbf4),
> +	GATE_CLK_POLLED(GCC_QUPV3_WRAP_0_M_AHB_CLK, 0x79004, BIT(18), 0x1f004),
> +	GATE_CLK_POLLED(GCC_QUPV3_WRAP_0_S_AHB_CLK, 0x79004, BIT(19), 0x1f008),
> +	GATE_CLK_POLLED(GCC_SDCC1_AHB_CLK, 0x38008, BIT(0), 0x38008),
> +	GATE_CLK_POLLED(GCC_SDCC1_APPS_CLK, 0x38004, BIT(0), 0x38004),
> +	GATE_CLK_POLLED(GCC_SDCC1_ICE_CORE_CLK, 0x3800c, BIT(0), 0x3800c),
> +	GATE_CLK_POLLED(GCC_SDCC2_AHB_CLK, 0x1e008, BIT(0), 0x1e008),
> +	GATE_CLK_POLLED(GCC_SDCC2_APPS_CLK, 0x1e004, BIT(0), 0x1e004),
> +	GATE_CLK_POLLED(GCC_SYS_NOC_USB2_PRIM_AXI_CLK, 0x10a14, BIT(0), 0x10a14),
> +	GATE_CLK_POLLED(GCC_SYS_NOC_USB3_PRIM_AXI_CLK, 0x1a078, BIT(0), 0x1a078),
> +	GATE_CLK_POLLED(GCC_TSCSS_AHB_CLK, 0xac024, BIT(0), 0xac024),
> +	GATE_CLK_POLLED(GCC_TSCSS_CNTR_CLK, 0xac020, BIT(0), 0xac020),
> +	GATE_CLK_POLLED(GCC_TSCSS_ETU_CLK, 0xac01c, BIT(0), 0xac01c),
> +	GATE_CLK(GCC_UFS_CLKREF_EN, 0x8c000, BIT(0)),
> +	GATE_CLK_POLLED(GCC_USB20_MASTER_CLK, 0xb0010, BIT(0), 0xb0010),
> +	GATE_CLK_POLLED(GCC_USB20_MOCK_UTMI_CLK, 0xb001c, BIT(0), 0xb001c),
> +	GATE_CLK_POLLED(GCC_USB20_SLEEP_CLK, 0xb0018, BIT(0), 0xb0018),
> +	GATE_CLK_POLLED(GCC_USB30_PRIM_MASTER_CLK, 0x1a010, BIT(0), 0x1a010),
> +	GATE_CLK_POLLED(GCC_USB30_PRIM_MOCK_UTMI_CLK, 0x1a018, BIT(0), 0x1a018),
> +	GATE_CLK_POLLED(GCC_USB30_PRIM_SLEEP_CLK, 0x1a014, BIT(0), 0x1a014),
> +	GATE_CLK(GCC_USB3_PRIM_CLKREF_EN, 0x9f000, BIT(0)),
> +	GATE_CLK_POLLED(GCC_USB3_PRIM_PHY_COM_AUX_CLK, 0x1a054, BIT(0), 0x1a054),
> +	GATE_CLK(GCC_USB3_PRIM_PHY_PIPE_CLK, 0x1a058, BIT(0)),
> +	GATE_CLK_POLLED(GCC_VCODEC0_AXI_CLK, 0x6e008, BIT(0), 0x6e008),
> +	GATE_CLK_POLLED(GCC_VENUS_AHB_CLK, 0x6e010, BIT(0), 0x6e010),
> +	GATE_CLK_POLLED(GCC_VENUS_CTL_AXI_CLK, 0x6e004, BIT(0), 0x6e004),
> +	GATE_CLK_POLLED(GCC_VIDEO_AXI0_CLK, 0x1701c, BIT(0), 0x1701c),
> +	GATE_CLK_POLLED(GCC_VIDEO_THROTTLE_CORE_CLK, 0x79004, BIT(14), 0x17068),
> +	GATE_CLK(GCC_VIDEO_VCODEC0_SYS_CLK, 0x6d044, BIT(0)),
> +	GATE_CLK_POLLED(GCC_VIDEO_VENUS_CTL_CLK, 0x6d02c, BIT(0), 0x6d02c),
> +};
> +
> +static int shikra_enable(struct clk *clk)
> +{
> +	struct msm_clk_priv *priv = dev_get_priv(clk->dev);
> +
> +	if (priv->data->num_clks < clk->id) {

This should rather be <= as otherwise the debug print below reads past the shikra_clks[] array.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
