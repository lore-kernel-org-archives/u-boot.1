Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0D0606A681
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=My9FFP/J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjLFtrgu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 47ED860B5D;
	Thu, 17 Dec 2026 08:49:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TMyp6Z-U9nVF; Thu, 17 Dec 2026 08:49:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6B98B60B6C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497359;
	b=nnZPBpqzclHW3ml0kLGcxR1uxkIstJG7UWoTY+qOCSOMJF+/fL6/41bTlUJqw3Wkcvk8
	 2moeH9HW2P5402S2HxmNhFGzNsDCY+1dLBD6QjOKg7Bht7KWMFGMf+sNkVtv/cEDQASZE
	 g3TBlpwQ0bxLV57UZY3YpABJddiiiEKRaNlt/sKvgAxum6Y0CkXgW2YtfKZ5Ss6PBsMrJ
	 25/K/GVKqtkOQg7f4V/lqk3/TdHD+9l4x7tYdP8NSdDAGBRdSoml4kUMN1LhnrR4twaTz
	 MYYDVH4IDV+gKAuEaroOTLC3flXkkFhvpK58Pg73/myclKk1VluVH4j4cFNraysehRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497359;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=en+/4MnUcRFeYq2uCj4rpJT/Zs6u12a9oZEhB0XptkE=;
	b=gjQpenRxmDtH41vB2FuxMMUhsV1NLDDWvC2g6z+Fc4zPF408W0SQOm36jpCVwE7LXWML
	 YeGE2sWpkF+K69rc9OQaweW4UWOBYEb5AO5XYuxXCqmP395dF/qwFIn91MtWcVKSd/GrB
	 if9L1IC7Bfrw/Hdn8WVlw3TOAAym/czoi0wiwFEehc4Dk1e+17RDohPsngpZIMxpO1/z/
	 4fFNfGEuW51MGT4xSn5VaeNgMsPNFcWYIPr7WwlhSKxkXTdhzQLe41yasFNS4xb7kcett
	 1v3kRCGbqqLMsKimt1nd2uRTF/dZwKkYO/NJCfiqZLUXnwuB40+k2ynMqpjN208+9XA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497359;
	bh=en+/4MnUcRFeYq2uCj4rpJT/Zs6u12a9oZEhB0XptkE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=My9FFP/J7RA/kDMblKA7mHBq8u7w4ke1V4Cq7+zT0UifTzHF/DEoatVuMhRJSZnFn
	 PvaFqAHpgcthsIaPImyrdAeI5wVeinu7hRqpSdNkjS+UEcIq2C0OtIObJo8Ik7+4oP
	 DR1xL/IqaVFb3Q9HkXFV64UvN0CkxmDIyqdQG2iaxB4Cg0v3Gr8cPvk9AM8NvJqNNn
	 G+NAG307kPo+94j209ThgzB5c7RwN5kqaeo8ZNnBQDadQlrzn4GjaCO+79Pfird/7z
	 aDIXBkOcFKCS0JzeAnJhwoXnXTBTgWvy3rXRYlsYWXz3IVhgkdYzp9o64HNmMqvFyV
	 bz6AhaddnpQNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6B98B60B6C;
	Thu, 17 Dec 2026 08:49:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 30D8325C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0A14F40231
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rj62Bg5YZbtT for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:49:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 190DC400BA
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=gjLFtrgu
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 190DC400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AE1D161F5B;
 Thu, 17 Dec 2026 08:49:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AA4F1F00936;
 Thu, 17 Dec 2026 08:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497354;
 bh=en+/4MnUcRFeYq2uCj4rpJT/Zs6u12a9oZEhB0XptkE=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=gjLFtrguM287d1NWSJtSTIW6iHMPvewvGQNzxjzn36oR7wlZ75UxBRHVw4Q5uFW+R
 Sa+g1WFXm1TYfxUc7Yq1maIHWL2WDsqoAxqFzOaRc/Gv6CIxsASw1TTSwbJuL0DMAn
 pzCOdtMA+kRlFTtyTm4W9FY0yoBjvpa3c/8/4a5/myhEwrbi5viyrlzhG0IMDTZROg
 Au3aS2bIGdrsyZ4b34GAaxR9MrWpUQUCgeiqCAeRc5nqy1qQKWYe5Dsd6q4A4eFMaT
 i/DDBfxvgGsYeF8t7BscqNPikLfEJW+HwG/pJ7E3ELQYO620CCK909Tqhgn6uD4kxJ
 NAHFrTD6Vh7sQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/9] clk: qcom: Add SM8350 GCC driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Demeter Barna <me@fromdisposition.org>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>, 
 Erikas Bitovtas <xerikasxx@gmail.com>, Johan Jonker <jbx6244@gmail.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, David Heidelberg <david@ixit.cz>
In-Reply-To: <20261114-sm8350-support-v1-1-414271f59474@fromdisposition.org>
References: <20261114-sm8350-support-v1-0-414271f59474@fromdisposition.org>
 <20261114-sm8350-support-v1-1-414271f59474@fromdisposition.org>
Date: Thu, 17 Dec 2026 14:19:00 +0530
Message-Id: <179749734085.26825.9065486509986028072.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5766;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=9amd3pjAPp5jbXsRNtGIrDBLbB7Sfp2PyExPXaRIqj4=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVFzHOC15S6eOWxzbhp5ip7L2ZJQWLz4axHq998DZZl
 L9JXvhJRykLgxgXg6yYIkvq12/Ttgn9qw21OsEDM4eVCWQIAxenAExkZwgjw6Pr39KWfO3/e+uK
 Vdj3n011fI+uODl1CCxal7/qfd2/O3sZ/kqc70jyMvHZdTzw/Ar+HxKxAezrOld8rUm7HHfp3XL
 vBlYA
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add a clock driver for the SM8350 SoC, with the clocks, resets and GDSCs
> of the QUP wrappers, UFS, the primary USB controller and SDCC2.
> 
> The data are those of Linux's gcc-sm8350 driver (tag v7.4-rc1).
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
>
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index 0d8f5028a4e..e18d7c1c589 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -160,6 +160,14 @@ config CLK_QCOM_SM8250
>  	  on the Snapdragon SM8250 SoC. This driver supports the clocks
>  	  and resets exposed by the GCC hardware block.
>  
> +config CLK_QCOM_SM8350
> +	bool "Qualcomm SM8350 GCC"
> +	select CLK_QCOM
> +	help
> +	  Say Y here to enable support for the Global Clock Controller
> +	  on the Snapdragon SM8350 SoC. This driver supports the clocks
> +	  and resets exposed by the GCC hardware block.
> +
>  config CLK_QCOM_SM8550
>  	bool "Qualcomm SM8550 GCC"
>  	select CLK_QCOM
> diff --git a/drivers/clk/qcom/Makefile b/drivers/clk/qcom/Makefile
> index 73cafc3f938..53788f13708 100644
> --- a/drivers/clk/qcom/Makefile
> +++ b/drivers/clk/qcom/Makefile
> @@ -24,6 +24,7 @@ obj-$(CONFIG_CLK_QCOM_SM6350) += clock-sm6350.o
>  obj-$(CONFIG_CLK_QCOM_SM7150) += clock-sm7150.o
>  obj-$(CONFIG_CLK_QCOM_SM8150) += clock-sm8150.o
>  obj-$(CONFIG_CLK_QCOM_SM8250) += clock-sm8250.o
> +obj-$(CONFIG_CLK_QCOM_SM8350) += clock-sm8350.o
>  obj-$(CONFIG_CLK_QCOM_SM8550) += clock-sm8550.o
>  obj-$(CONFIG_CLK_QCOM_SM8650) += clock-sm8650.o
>  obj-$(CONFIG_CLK_QCOM_X1E80100) += clock-x1e80100.o
> diff --git a/drivers/clk/qcom/clock-sm8350.c b/drivers/clk/qcom/clock-sm8350.c
> new file mode 100644
> index 00000000000..b643d3347e9
> --- /dev/null
> +++ b/drivers/clk/qcom/clock-sm8350.c
> @@ -0,0 +1,281 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Clock drivers for Qualcomm sm8350
> + *
> + * (C) Copyright 2024 Linaro Ltd.
> + * (C) Copyright 2026 Demeter Barna <me@fromdisposition.org>
> + *
> + * Based on Linux Kernel driver
> + */
> +
> +#include <clk-uclass.h>
> +#include <dm.h>
> +#include <linux/bitops.h>
> +#include <dt-bindings/clock/qcom,gcc-sm8350.h>
> +
> +#include "clock-qcom.h"
> +
> +/* bi_tcxo */
> +#define TCXO_RATE	19200000
> +
> +static const struct freq_tbl ftbl_gcc_qupv3_wrap0_s0_clk_src[] = {
> +	F(7372800, CFG_CLK_SRC_GPLL0_EVEN, 1, 384, 15625),
> +	F(14745600, CFG_CLK_SRC_GPLL0_EVEN, 1, 768, 15625),
> +	F(19200000, CFG_CLK_SRC_CXO, 1, 0, 0),
> +	F(29491200, CFG_CLK_SRC_GPLL0_EVEN, 1, 1536, 15625),
> +	F(32000000, CFG_CLK_SRC_GPLL0_EVEN, 1, 8, 75),
> +	F(48000000, CFG_CLK_SRC_GPLL0_EVEN, 1, 4, 25),
> +	F(64000000, CFG_CLK_SRC_GPLL0_EVEN, 1, 16, 75),
> +	F(75000000, CFG_CLK_SRC_GPLL0_EVEN, 4, 0, 0),
> +	F(80000000, CFG_CLK_SRC_GPLL0_EVEN, 1, 4, 15),
> +	F(96000000, CFG_CLK_SRC_GPLL0_EVEN, 1, 8, 25),
> +	F(100000000, CFG_CLK_SRC_GPLL0, 6, 0, 0),
> +	{ }
> +};
> +
> +static const struct freq_tbl ftbl_gcc_usb30_prim_master_clk_src[] = {
> +	F(66666667, CFG_CLK_SRC_GPLL0_EVEN, 4.5, 0, 0),
> +	F(133333333, CFG_CLK_SRC_GPLL0, 4.5, 0, 0),
> +	F(200000000, CFG_CLK_SRC_GPLL0, 3, 0, 0),
> +	F(240000000, CFG_CLK_SRC_GPLL0, 2.5, 0, 0),
> +	{ }
> +};
> +
> +static const struct freq_tbl ftbl_gcc_ufs_card_ice_core_clk_src[] = {
> +	F(75000000, CFG_CLK_SRC_GPLL0_EVEN, 4, 0, 0),
> +	F(150000000, CFG_CLK_SRC_GPLL0, 4, 0, 0),
> +	F(300000000, CFG_CLK_SRC_GPLL0, 2, 0, 0),
> +	{ }
> +};
> +
> +static const struct freq_tbl ftbl_gcc_sdcc2_apps_clk_src[] = {
> +	F(400000, CFG_CLK_SRC_CXO, 12, 1, 4),
> +	F(25000000, CFG_CLK_SRC_GPLL0_EVEN, 12, 0, 0),
> +	F(50000000, CFG_CLK_SRC_GPLL0_EVEN, 6, 0, 0),
> +	F(100000000, CFG_CLK_SRC_GPLL0_EVEN, 3, 0, 0),
> +	F(202000000, CFG_CLK_SRC_GPLL9, 4, 0, 0),
> +	{ }
> +};
> +
> +static struct pll_vote_clk gpll9_vote_clk = {
> +	.status = 0x1c000,
> +	.status_bit = BIT(31),
> +	.ena_vote = 0x52018,
> +	.vote_bit = BIT(9),
> +};
> +
> +static ulong sm8350_set_rate(struct clk *clk, ulong rate)
> +{
> +	struct msm_clk_priv *priv = dev_get_priv(clk->dev);
> +	const struct freq_tbl *freq;
> +
> +	switch (clk->id) {
> +	case GCC_QUPV3_WRAP0_S3_CLK: /* debug UART */
> +		freq = qcom_find_freq(ftbl_gcc_qupv3_wrap0_s0_clk_src, rate);
> +		clk_rcg_set_rate_mnd(priv->base, 0x173a0,
> +				     freq->pre_div, freq->m, freq->n, freq->src, 16);
> +		return freq->freq;
> +	case GCC_USB30_PRIM_MASTER_CLK:
> +		freq = qcom_find_freq(ftbl_gcc_usb30_prim_master_clk_src, rate);
> +		clk_rcg_set_rate_mnd(priv->base, 0xf020,
> +				     freq->pre_div, freq->m, freq->n, freq->src, 8);
> +		return freq->freq;
> +	case GCC_USB30_PRIM_MOCK_UTMI_CLK:
> +		clk_rcg_set_rate(priv->base, 0xf038, 0, CFG_CLK_SRC_CXO);
> +		return TCXO_RATE;
> +	case GCC_UFS_PHY_UNIPRO_CORE_CLK:
> +		freq = qcom_find_freq(ftbl_gcc_ufs_card_ice_core_clk_src, rate);
> +		clk_rcg_set_rate_mnd(priv->base, 0x77084,
> +				     freq->pre_div, freq->m, freq->n, freq->src, 0);
> +		return freq->freq;
> +	case GCC_SDCC2_APPS_CLK:
> +		/* GPLL9 feeds the highest SDCC2 rate */
> +		clk_enable_gpll0(priv->base, &gpll9_vote_clk);
> +		freq = qcom_find_freq(ftbl_gcc_sdcc2_apps_clk_src, rate);
> +		clk_rcg_set_rate_mnd(priv->base, 0x1400c,
> +				     freq->pre_div, freq->m, freq->n, freq->src, 8);
> +		return freq->freq;
> +	default:
> +		return 0;
> +	}
> +}
> +
> +static const struct gate_clk sm8350_clks[] = {
> +	GATE_CLK(GCC_AGGRE_UFS_PHY_AXI_CLK,          0x770cc, 0x00000001),

Please use GATE_CLK_POLLED() for the branches which have a CBCR halt bit, as done for
the other recent SoCs, and BIT() for the enable masks.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
