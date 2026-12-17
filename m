Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1496606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gnTnCpKx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vc3ftmhB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E957B81FD2;
	Thu, 17 Dec 2026 08:03:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rANFE26Ued36; Thu, 17 Dec 2026 08:03:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2470C82064
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494630;
	b=JIjDknHZXSpDzHBoj24qVkyjv3Z+caZTgYjTyeSEKovRIf+igqkavzFrwDZB9aJAit2E
	 JuVaQtWlLRfpXE3CSmmGrsGc1wvrRhR8ct+m9Q8bSuA3fH20qvYUtT/zuZZU6HFRKnYMX
	 VCac2DvJq2kZ6/LhkDY8U1OTJMbUqBHeYZcabmhyFq/1VpbuUZ1VaKUZDoNeranQAkjAH
	 BdjRLpEespXw85vVEV2SaAIJPY/p45zHW6lIIDjT+LSBTPhSPEW72cx21aWXCdgyb7lh3
	 wLyHr2t2MFKFd4aT9FnV3p7Y/c3ZXI7MC11Evv/Ol9K6yA7OzcDlh2WWyZNxWun4hGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494630;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=At2FrPMf0eEEQQl5LgR6F/rCkDIVZm3LiOmjpeIUPt4=;
	b=Cys3wMGdvIIKNN7DS3Xz8OzvrPH4cg9E+KyKwnxWiQTyzPGxT/Uf4JVMKIHFGR2dbhYA
	 8lr3rbDGbk5MGc/itvsrXoPbn0tdgJAHBBFySymtZZPcd7mv5sI+liq/PPKPhnc3MR5sj
	 YMtP18XR/FMRHKnpV8OnTIdMQmEojMfsQufPJmWyH5+YKGJ8EWy/24RCYL3h8Ji1K3TXK
	 84iY1ipVWgIbm0Qj4RVlxCw+V7cuSIyCDd66yYHF31AwLNxsnOl4WpHQx+gYgBXcKurX1
	 GXJxr02Xmp6qaYloQqIwVfJl/fIhXyT8hRFi/gHIa54S2caaTod8DvisDt5LVct0L3g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494630;
	bh=At2FrPMf0eEEQQl5LgR6F/rCkDIVZm3LiOmjpeIUPt4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gnTnCpKxnxcC5Mgq5m6X9Vg0ukiPga8SdHN+xNnnMeA8RvDAmjQDcZLMX34jDYInc
	 3/3KGRZJdw2np1pHzGaC9qMiHp9ZsKsMOSTzX1Q29gARxww5R/MOhmlMqBtjOLg/yM
	 9uvoaAEUb2CaedtzzJ0JoIBhI+hdzQyWlEGZ1tvhx5FoCzNEL+Cz3iVKObq6A7mfwq
	 BoaXP99Rl2A6Qm9omxgQnIYotn9uC4YlnQuJxdbiesCnqnx5Uf+RqrK6qIMPH+K7Fa
	 k4/m3vb4cCNGAATIy0jXBteG3V+tzJf9AYJnROkKY7RClqonx6h1wdw6eQfHojTAKU
	 2XeVbGQPMlC6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2470C82064;
	Thu, 17 Dec 2026 08:03:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 18719111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:03:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 09CFF401C9
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:03:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xOCQMzovd-SQ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:03:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3FDDF400BA
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Vc3ftmhB
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3FDDF400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:03:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A5E7F44DD9;
 Thu, 17 Dec 2026 08:03:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 236AB1F01564;
 Thu, 17 Dec 2026 08:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494626;
 bh=At2FrPMf0eEEQQl5LgR6F/rCkDIVZm3LiOmjpeIUPt4=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=Vc3ftmhBh8yg9s80Ls/VtQDCN6ttVPfOPPUMfGGcG+yIgzl0QprmHRnexvDsHwtsF
 4gm1uvqnLZHs8Ej78cUq56WSFwMvy4tEhOr73/dp5GKMNK//pF0Lr5rLFjGExGF9MJ
 QlrX3/ORpxozGWBiBzYQ4BiZiliOMFHPwIl8F6OdzSw6rrueAkx4miLTNlNIzQV8Fp
 GeCsj4pAeXNgrVNDIR3Q3mTDqj7ScU8lGna2ySIosrJV8N2Pyb24TiA0KLM9IvDPdt
 bASB+sORnOf6Np5mdPrnExDt26IYeiCUaq4GvUY6nlAkBJBY/WVwj0qGuNBVcpDAZ7
 15Ff2qMySyerA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v10 1/3] clk: qcom: Add initial Clock driver for
 ipq9650
From: Sumit Garg <sumit.garg@kernel.org>
To: Badhrinath S <badhrinath.s@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>, Johan Jonker <jbx6244@gmail.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 Erikas Bitovtas <xerikasxx@gmail.com>
In-Reply-To: <20261207-ipq9650-v8-v10-1-29f1e63cb1d7@oss.qualcomm.com>
References: <20261207-ipq9650-v8-v10-0-29f1e63cb1d7@oss.qualcomm.com>
 <20261207-ipq9650-v8-v10-1-29f1e63cb1d7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:33:36 +0530
Message-Id: <179749461690.26825.1439795552152847797.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5653;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=M5FURnXJDBmRtpc6/Fy1xfkTVWoInX9bLE0nkBqUZzY=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVp0fHLJau9ZXWZzHdMiX0x3f5b2WhEafu2C3QlWXfw
 7OXs1S9o5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACYiqs7wV7Ik1jPL9++XSfeX
 /eNf4Rc79f8u7yo2iSvrLrGraUxXesPIcPF+Qc4ku27TLW9jw87eKVhVLMO/QVtz5zPOewETHBe
 w8wIA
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

> Add initial set of clocks and resets for enabling U-Boot on ipq9650
> based RDP platforms.
> 
> Signed-off-by: Badhrinath S <badhrinath.s@oss.qualcomm.com>
> Reviewed-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
>
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index 0d8f5028a4e..1198e57f81c 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -47,6 +47,14 @@ config CLK_QCOM_IPQ9574
>  	  on the Snapdragon IPQ9574 SoC. This driver supports the clocks
>  	  and resets exposed by the GCC hardware block.
>  
> +config CLK_QCOM_IPQ9650
> +	bool "Qualcomm IPQ9650 GCC"
> +	select CLK_QCOM
> +	help
> +	  Say Y here to enable support for the Global Clock Controller
> +	  on the Qualcomm IPQ9650 SoC. This driver supports the clocks
> +	  and resets exposed by the GCC hardware block.
> +
>  config CLK_QCOM_MILOS
>  	bool "Qualcomm Milos GCC"
>  	select CLK_QCOM
> diff --git a/drivers/clk/qcom/Makefile b/drivers/clk/qcom/Makefile
> index 73cafc3f938..30929a76abf 100644
> --- a/drivers/clk/qcom/Makefile
> +++ b/drivers/clk/qcom/Makefile
> @@ -9,6 +9,7 @@ obj-$(CONFIG_CLK_QCOM_APQ8096) += clock-apq8096.o
>  obj-$(CONFIG_CLK_QCOM_IPQ4019) += clock-ipq4019.o
>  obj-$(CONFIG_CLK_QCOM_IPQ5424) += clock-ipq5424.o
>  obj-$(CONFIG_CLK_QCOM_IPQ9574) += clock-ipq9574.o
> +obj-$(CONFIG_CLK_QCOM_IPQ9650) += clock-ipq9650.o
>  obj-$(CONFIG_CLK_QCOM_MILOS) += clock-milos.o
>  obj-$(CONFIG_CLK_QCOM_QCM2290) += clock-qcm2290.o
>  obj-$(CONFIG_CLK_QCOM_QCS404) += clock-qcs404.o
> diff --git a/drivers/clk/qcom/clock-ipq9650.c b/drivers/clk/qcom/clock-ipq9650.c
> new file mode 100644
> index 00000000000..cccc750b9f9
> --- /dev/null
> +++ b/drivers/clk/qcom/clock-ipq9650.c
> @@ -0,0 +1,150 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Clock driver for Qualcomm IPQ9650
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <dt-bindings/clock/qcom,ipq9650-gcc.h>
> +#include <dt-bindings/reset/qcom,ipq9650-gcc.h>
> +
> +#include <clk.h>
> +#include <log.h>
> +#include <asm/io.h>
> +#include <dm/device.h>
> +#include <dm/read.h>
> +#include <linux/bitops.h>
> +
> +#include "clock-qcom.h"
> +
> +#define GCC_IM_SLEEP_CBCR	0x34020
> +
> +#define P_XO			CFG_CLK_SRC_CXO
> +#define P_GPLL0			CFG_CLK_SRC_GPLL0
> +#define P_GPLL2			CFG_CLK_SRC_GPLL2
> +#define P_GPLL0_OUT_MAIN_DIV	(4 << 8)
> +
> +static const struct freq_tbl ftbl_qupv3_wrap_se[] = {
> +	F(960000,    P_XO,                 10, 2, 5),
> +	F(3686636,   P_GPLL0_OUT_MAIN_DIV,  1, 2, 217),
> +	F(4800000,   P_XO,                  5, 0, 0),
> +	F(7373272,   P_GPLL0_OUT_MAIN_DIV,  1, 4, 217),
> +	F(9600000,   P_XO,                  2.5, 0, 0),
> +	F(14746544,  P_GPLL0_OUT_MAIN_DIV,  1, 8, 217),
> +	F(16000000,  P_GPLL0,              10, 1, 5),
> +	F(24000000,  P_XO,                  1, 0, 0),
> +	F(25000000,  P_GPLL0,              16, 1, 2),
> +	F(32000000,  P_GPLL0,               1, 1, 25),
> +	F(40000000,  P_GPLL0,               1, 1, 20),
> +	F(46400000,  P_GPLL0,               2, 29, 250),
> +	F(48000000,  P_GPLL0,               1, 3, 50),
> +	F(50000000,  P_GPLL0,              16, 0, 0),
> +	F(51200000,  P_GPLL0,               1, 8, 125),
> +	F(56000000,  P_GPLL0,               1, 7, 100),
> +	F(58986175,  P_GPLL0,               1, 16, 217),
> +	F(60000000,  P_GPLL0,               1, 3, 40),
> +	F(64000000,  P_GPLL0,              12.5, 0, 0),
> +	{ }
> +};
> +
> +static const struct freq_tbl ftbl_sdcc1_apps[] = {
> +	F(144000,    P_XO,    16,  12, 125),
> +	F(400000,    P_XO,    12,  1, 5),
> +	F(24000000,  P_GPLL2, 12,  1, 2),
> +	F(48000000,  P_GPLL2, 12,  0, 0),
> +	F(96000000,  P_GPLL2, 6,   0, 0),
> +	F(177777778, P_GPLL0, 4.5, 0, 0),
> +	F(192000000, P_GPLL2, 3,   0, 0),
> +	F(200000000, P_GPLL0, 4,   0, 0),
> +	{ }
> +};
> +
> +static ulong ipq9650_rcg_set_rate_mnd(const struct msm_clk_priv *priv, u32 cmd_rcgr,
> +				      const struct freq_tbl *ftbl, ulong rate,
> +				      u8 mnd_width)
> +{
> +	const struct freq_tbl *freq = qcom_find_freq(ftbl, rate);
> +
> +	clk_rcg_set_rate_mnd(priv->base, cmd_rcgr, freq->pre_div, freq->m,
> +			     freq->n, freq->src, mnd_width);
> +
> +	return freq->freq;
> +}
> +
> +static ulong ipq9650_set_rate(struct clk *clk, ulong rate)
> +{
> +	const struct msm_clk_priv *priv = dev_get_priv(clk->dev);
> +
> +	switch (clk->id) {
> +	case GCC_QUPV3_WRAP_SE6_CLK:
> +		return ipq9650_rcg_set_rate_mnd(priv, 0x04004, ftbl_qupv3_wrap_se,
> +					       rate, 8);
> +	case GCC_SDCC1_APPS_CLK:
> +		return ipq9650_rcg_set_rate_mnd(priv, 0x33004, ftbl_sdcc1_apps,
> +					       rate, 8);
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static int ipq_gate_clk_enable(struct clk *clk)
> +{
> +	const struct msm_clk_priv *priv = dev_get_priv(clk->dev);
> +
> +	if (clk->id >= priv->data->num_clks || !priv->data->clks[clk->id].reg) {
> +		log_debug("gcc: clock %lu not modelled, left as is\n", clk->id);
> +		return 0;
> +	}
> +
> +	return qcom_gate_clk_en(priv, clk->id);
> +}
> +
> +static const struct gate_clk ipq9650_clks[] = {
> +	GATE_CLK_POLLED(GCC_SDCC1_AHB_CLK, 0x3303c, BIT(0), 0x3303c),
> +	GATE_CLK_POLLED(GCC_SDCC1_APPS_CLK, 0x3302c, BIT(0), 0x33004),

The CBCR to poll here is the branch register itself (0x3302c as per Linux halt_reg),
0x33004 is rather the RCG command register. Ditto for GCC_QUPV3_WRAP_SE6_CLK below,
which should poll 0x4018 instead of 0x04004.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
