Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A93606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0n04jQAz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LJokxd3x
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0EC2A40C58;
	Thu, 10 Dec 2026 11:14:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hGsYnc3Hm8IE; Thu, 10 Dec 2026 11:14:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0DFDE40C17
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901262;
	b=JF0Ftow4M945Ih7qwnVn9dRIABNue0Q8A0T5UxlEhNL/jpE3wWmtXUwW0znOQ3L+/Bpl
	 TV7TMJ+RcADmRLCZWLc9K1zLE72Xh1uYFs7syaAMM/ZFiuIXspNfGi5qVwY+I4nTq6/HQ
	 5fypUIDbsy9uUWawL/vIZtAlZRzEqxHQoQB/n/t2AvYPVlJx5ebY6reM3XhcYhcgvyltP
	 HdNgFVv0WRRH6/R/0l61UL7Idk9V3LM4D/MaJW2UMyZMy6CM1ORMqIUSuW2IgrpsacrJs
	 pK5x4rbVw+eyYTlmOusN6i10icTFTxh3Us09FjLyR5xanh2RAv3OMso2wLI1KaiLMVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901262;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tP6yP2TlgTNMnJRf9jpsNlQ79/mugdOYIh5ThzASff4=;
	b=I+rJYX8w7oqeC+/88ZH2KJYkxhAu93C4rw6mDQCrAlWTMOexDpmANqsj0dXKw/Z5v5Qm
	 ZgN3bVqgAj9cEGrIyTacAlZZpzEX7gcarUz+JuUvnaHlrI76EhWwR8WVpNBOT7MVZfyys
	 kFsGzs4VWy1d3cpneo9hgQWhD5AhcEt7dLSTNMq+wT6jkmQJ7XYXOQ6c4dDZ3aoKxK4t8
	 MA+rIV6D0+KM5JRyF+yqGKbGukuHiAA/byTVSmaPIav+wSWvOJvvkZvZFWl4Ker0msSBt
	 BJmmuLg5hyyWJ8x4ubcf2UeVI7XduUQubURMs8kjHLwscROhGBAhvXue0jmoi5A+dJA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796901262;
	bh=tP6yP2TlgTNMnJRf9jpsNlQ79/mugdOYIh5ThzASff4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0n04jQAz9e1B+Y430LQW2S00EL7F+S73VGRJTbuicn585SBM3JEAaKU9idr96bnJp
	 cIaglki53MND5c4RHLp/ra/71KNFv4DIY2sa34H/3k5WYmuWDW/WqqSCPpGNcg7xZD
	 96TiVXofJyfvnQDvHsMJ0fEUpBEZwwoud6bA4J7NIBVVIVAXnNb4mXRqHxoLn9x2Jj
	 gtrbzguT/UGnLzwUNTSzq3cZrOcmx/b+N4x5In2KeeliFLXNBzpG+RQJF5wY9hHDTR
	 c4mBS84oXJga9B2pWUSCkLTNOanqwp/PgjhLAQblyUGUfCpmooeTxin2AMThT6D9/R
	 3y9y2aYT6caWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DFDE40C17;
	Thu, 10 Dec 2026 11:14:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8EDA9372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6A26B608BB
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6KyhT0YlBJqi for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:14:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 55A8F605F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LJokxd3x
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 55A8F605F3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:12 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-491971ac844so340684f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 03:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796901251; x=1797506051;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tP6yP2TlgTNMnJRf9jpsNlQ79/mugdOYIh5ThzASff4=;
 b=LJokxd3xYA+00JJCeGRuxWr0Qo0WsN3gUVBcnA1KHN74dXnM9GA2eDNBt1XgDQp20L
 Zyg0kMq11bc209nmv7n5yNdCvujHQxS07Hly1+jl+b6pOwNp0LJa40JCW8t04iwR5OBr
 Z+tdqfiH7kNAbDhy7L09EE24R4E2oWXQQztePq/Yp31/MjxuLMo4EXuXRqquYB/QAOmu
 /3d0j5Jd7vLLv9dK7np4YhEWzvtWp5UbE4Hq0GhNWoOKBUyzaQZppdF7W4jSS7f3zuxM
 faWE6exkqMxZ4WPQb1o0RUGNV1h8AB9tCT52Bzwo0JKqVNUZIeWjil1dVHAB3Ca3ls9h
 +qeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796901251; x=1797506051;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tP6yP2TlgTNMnJRf9jpsNlQ79/mugdOYIh5ThzASff4=;
 b=NTTe9AeQYTkNiwjvFgIRaIFS0L6qKROkhdE2EsOQTwDQtQVy0l24xSBhP2/PjH/cE8
 N6+BZVwzqfwBKBfwaPa2QHLFKW30ZWZgxuC6ACfqRRxvDegSVvFcZEbkvaTGj1THcPkx
 zebiHXa3gJBirggEU+lCPYq/PsHaBfs8tY/bzEkJp07+RXZ9s/C7qfwG9CMSmgbA4IGO
 xAP51L3+1K0yI9nRUc4073U/qA36z7q6VrZ6PX9UrXWJesxGU6hXd9fZvbwbKuLR9rEr
 /llronN+qlWI/B+8ju5REdl64d0D5RKu4y5PWRMPWDsszu1iLISeVdUa7ama0Hnag1d/
 qQZA==
X-Gm-Message-State: AB4q+uGo0IHEpt5SK1RGItfv1p65VuiWGq0w5caKYVQBwVYuXSPxYqRs
 QRwCKiHU3T8TArfb8MdLMlqSm9G+bhgrWzBeq668Vr+degp5bukiZ0n/L51Jby4Owyk=
X-Gm-Gg: AZFdTZejFPbUxA10JFCMn+PzdQfQSFiSWHZ/TwnTNoIERJMb8Mo3sVg0ouPjKEAPzok
 7nK+0PbBISve9Dthuw9w107zGW++qaN7pgNNIWryG26NiQrUeH/mx7tJ7B3KXi88uNzHY+QuzDM
 ftd9GX1XV2KJKspr8l4ULo20rVxgZd8OZ1IszQfetwvO8Fzwb6tVydo0mT1nRIuuaJlwp9L6aSf
 MrKmpol6D+0xvLuE1kcFpVDI/zQOYNpWRK2Gxn9GPw+PIl7vCMVzuQZdzP0b9ThmhxBv6CP1DPy
 Mc3/H+CVjmPPRIj0qDDJLpBx2ZZQNAiDjzMU3pFECZf6E5pIxwEwUEIfgFoRWV4f2aihob7JlRH
 cBNH0mjIdL9uzpGCjQlylH+3/qMGXULXFSd8t2MqLDtaFnDtk1V588UquL27oWejWctsCw0+iDL
 7/Is4IFeyKhfFq0e+jvV3bivetZyKPCTV3/oesrf/3j6PRLPu0UiZoBF9iLryOZC+4LuP1VCSTP
 MCcNWVVuM16huedKVue4fAgwlo/buuQsX3ybQ9burJbCUmqaYQgy7u5c82PHfH9a6fdStjJ+HLv
 vkSNEN5t96FZ4Uxr7GiJn0ShTyElrawFve963X/Y72YsSfqEohY=
X-Received: by 2002:a05:6000:22c7:b0:48e:3ebc:d242 with SMTP id
 ffacd0b85a97d-4e04940bbedmr10499267f8f.37.1796901250740; 
 Thu, 10 Dec 2026 03:14:10 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81365sm12676324f8f.52.2026.12.10.03.14.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:14:10 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Kever Yang <kever.yang@rock-chips.com>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>,
 Simon Glass <sjg@chromium.org>, Fabio Estevam <festevam@gmail.com>,
 Fabio Estevam <festevam@nabladev.com>,
 Elaine Zhang <zhangqing@rock-chips.com>,
 Ye Zhang <ye.zhang@rock-chips.com>, Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Chris Packham <judge.packham@gmail.com>,
 Adam Ford <aford173@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Carlo Caione <ccaione@baylibre.com>, Coia Prant <coiaprant@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [RFC PATCH v4 06/11] clk: rockchip: Add RV1106 clock driver
Date: Thu, 10 Dec 2026 12:13:52 +0100
Message-ID: <156d406b810caa467595c771afc80acf5c2b74b7.1796900951.git.angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796900951.git.angelo.compagnucci@gmail.com>
References: <cover.1796900951.git.angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simon Glass <sjg@chromium.org>

Add the clock driver for the RV1106, based on the driver in the
Rockchip vendor tree, with the vendor-specific clk-dump and MMC
phase-tuning code removed and the driver-model API usage brought up to
date. It uses the clock IDs of the rockchip,rv1106-cru.h binding
merged in Linux.

The RV1103 is a package variant of the RV1106 and shares this driver

Signed-off-by: Simon Glass <sjg@chromium.org>
Co-developed-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v4:
- Use the rockchip,rv1106-cru.h clock binding merged in Linux, from
  dts/upstream, instead of the vendor one

 .../include/asm/arch-rockchip/cru_rv1106.h    |  305 ++++
 drivers/clk/rockchip/Makefile                 |    1 +
 drivers/clk/rockchip/clk_rv1106.c             | 1319 +++++++++++++++++
 3 files changed, 1625 insertions(+)
 create mode 100644 arch/arm/include/asm/arch-rockchip/cru_rv1106.h
 create mode 100644 drivers/clk/rockchip/clk_rv1106.c

diff --git a/arch/arm/include/asm/arch-rockchip/cru_rv1106.h b/arch/arm/include/asm/arch-rockchip/cru_rv1106.h
new file mode 100644
index 00000000000..8e3ac228c2b
--- /dev/null
+++ b/arch/arm/include/asm/arch-rockchip/cru_rv1106.h
@@ -0,0 +1,305 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (c) 2022 Rockchip Electronics Co. Ltd.
+ * Author: Elaine Zhang <zhangqing@rock-chips.com>
+ */
+
+#ifndef _ASM_ARCH_CRU_RV1106_H
+#define _ASM_ARCH_CRU_RV1106_H
+
+
+#define MHz		1000000
+#define KHz		1000
+#define OSC_HZ		(24 * MHz)
+
+#define APLL_HZ		(816 * MHz)
+#define GPLL_HZ		(1188 * MHz)
+#define CPLL_HZ		(1000 * MHz)
+
+/* RV1106 pll id */
+enum rv1106_pll_id {
+	APLL,
+	DPLL,
+	CPLL,
+	GPLL,
+	PLL_COUNT,
+};
+
+struct rv1106_clk_info {
+	unsigned long id;
+	char *name;
+	bool is_cru;
+};
+
+struct rv1106_clk_priv {
+	struct rv1106_cru *cru;
+	struct rv1106_grf *grf;
+	ulong gpll_hz;
+	ulong cpll_hz;
+	ulong armclk_hz;
+	ulong armclk_enter_hz;
+	ulong armclk_init_hz;
+	bool sync_kernel;
+	bool set_armclk_rate;
+};
+
+struct rv1106_grf_clk_priv {
+	struct rv1106_grf *grf;
+};
+
+struct rv1106_pll {
+	unsigned int con0;
+	unsigned int con1;
+	unsigned int con2;
+	unsigned int con3;
+	unsigned int con4;
+	unsigned int reserved0[3];
+};
+
+struct rv1106_cru {
+	unsigned int reserved0[192];
+	unsigned int pmu_clksel_con[8];
+	unsigned int reserved1[312];
+	unsigned int pmu_clkgate_con[3];
+	unsigned int reserved2[125];
+	unsigned int pmu_softrst_con[3];
+	unsigned int reserved3[15741];
+	struct rv1106_pll pll[4];
+	unsigned int reserved4[128];
+	unsigned int mode;
+	unsigned int reserved5[31];
+	unsigned int clksel_con[34];
+	unsigned int reserved6[286];
+	unsigned int clkgate_con[4];
+	unsigned int reserved7[124];
+	unsigned int softrst_con[3];
+	unsigned int reserved8[125];
+	unsigned int glb_cnt_th;
+	unsigned int glb_rst_st;
+	unsigned int glb_srst_fst;
+	unsigned int glb_srst_snd;
+	unsigned int glb_rst_con;
+	unsigned int con[2];
+	unsigned int sdmmc_con[2];
+	unsigned int emmc_con[2];
+	unsigned int reserved9[1461];
+	unsigned int peri_clksel_con[12];
+	unsigned int reserved10[308];
+	unsigned int peri_clkgate_con[8];
+	unsigned int reserved11[120];
+	unsigned int peri_softrst_con[8];
+	unsigned int reserved12[1592];
+	unsigned int vi_clksel_con[4];
+	unsigned int reserved13[316];
+	unsigned int vi_clkgate_con[3];
+	unsigned int reserved14[125];
+	unsigned int vi_softrst_con[3];
+	unsigned int reserved15[3645];
+	unsigned int core_clksel_con[5];
+	unsigned int reserved16[2043];
+	unsigned int vepu_clksel_con[2];
+	unsigned int reserved17[318];
+	unsigned int vepu_clkgate_con[3];
+	unsigned int reserved18[125];
+	unsigned int vepu_softrst_con[2];
+	unsigned int reserved19[1598];
+	unsigned int vo_clksel_con[4];
+	unsigned int reserved20[316];
+	unsigned int vo_clkgate_con[3];
+	unsigned int reserved21[125];
+	unsigned int vo_softrst_con[4];
+};
+check_member(rv1106_cru, vo_softrst_con[0], 0x1ca00);
+
+struct pll_rate_table {
+	unsigned long rate;
+	unsigned int fbdiv;
+	unsigned int postdiv1;
+	unsigned int refdiv;
+	unsigned int postdiv2;
+	unsigned int dsmpd;
+	unsigned int frac;
+};
+
+#define RV1106_TOPCRU_BASE		0x10000
+#define RV1106_SUBDDRCRU_BASE		0x1F000
+
+#define RV1106_PLL_CON(x)		((x) * 0x4 + RV1106_TOPCRU_BASE)
+#define RV1106_MODE_CON			(0x280 + RV1106_TOPCRU_BASE)
+#define RV1106_SUBDDRMODE_CON		(0x280 + RV1106_SUBDDRCRU_BASE)
+
+enum {
+	/* CRU_PMU_CLK_SEL0_CON */
+	CLK_I2C1_SEL_SHIFT		= 6,
+	CLK_I2C1_SEL_MASK		= 0x3 << CLK_I2C1_SEL_SHIFT,
+	CLK_I2C1_SEL_200M		= 0,
+	CLK_I2C1_SEL_100M,
+	CLK_I2C1_SEL_24M,
+	CLK_I2C1_SEL_32K,
+	HCLK_PMU_SEL_SHIFT		= 4,
+	HCLK_PMU_SEL_MASK		= 0x3 << HCLK_PMU_SEL_SHIFT,
+	HCLK_PMU_SEL_200M		= 0,
+	HCLK_PMU_SEL_100M,
+	HCLK_PMU_SEL_24M,
+	PCLK_PMU_SEL_SHIFT		= 3,
+	PCLK_PMU_SEL_MASK		= 0x1 << PCLK_PMU_SEL_SHIFT,
+	PCLK_PMU_SEL_100M		= 0,
+	PCLK_PMU_SEL_24M,
+
+	/* CRU_CLK_SEL5_CON */
+	CLK_UART_SRC_SEL_SHIFT		= 5,
+	CLK_UART_SRC_SEL_MASK		= 0x1 << CLK_UART_SRC_SEL_SHIFT,
+	CLK_UART_SRC_SEL_GPLL		= 0,
+	CLK_UART_SRC_SEL_CPLL,
+	CLK_UART_SRC_DIV_SHIFT		= 0,
+	CLK_UART_SRC_DIV_MASK		= 0x1f << CLK_UART_SRC_DIV_SHIFT,
+
+	/* CRU_CLK_SEL6_CON */
+	CLK_UART_FRAC_NUMERATOR_SHIFT	= 16,
+	CLK_UART_FRAC_NUMERATOR_MASK	= 0xffff << 16,
+	CLK_UART_FRAC_DENOMINATOR_SHIFT	= 0,
+	CLK_UART_FRAC_DENOMINATOR_MASK	= 0xffff,
+
+	/* CRU_CLK_SEL7_CON */
+	CLK_UART_SEL_SHIFT		= 0,
+	CLK_UART_SEL_MASK		= 0x3 << CLK_UART_SEL_SHIFT,
+	CLK_UART_SEL_SRC		= 0,
+	CLK_UART_SEL_FRAC,
+	CLK_UART_SEL_XIN24M,
+
+	/* CRU_CLK_SEL23_CON */
+	DCLK_VOP_SEL_SHIFT		= 8,
+	DCLK_VOP_SEL_MASK		= 0x1 << DCLK_VOP_SEL_SHIFT,
+	DCLK_VOP_SEL_GPLL		= 0,
+	DCLK_VOP_SEL_CPLL,
+	DCLK_VOP_DIV_SHIFT		= 3,
+	DCLK_VOP_DIV_MASK		= 0x1f << DCLK_VOP_DIV_SHIFT,
+
+	/* CRU_CLK_SEL24_CON */
+	PCLK_TOP_SEL_SHIFT		= 5,
+	PCLK_TOP_SEL_MASK		= 0x3 << PCLK_TOP_SEL_SHIFT,
+	PCLK_TOP_SEL_100M		= 0,
+	PCLK_TOP_SEL_50M,
+	PCLK_TOP_SEL_24M,
+
+	/* CRU_PERI_CLK_SEL1_CON */
+	CLK_I2C3_SEL_SHIFT		= 14,
+	CLK_I2C3_SEL_MASK		= 0x3 << CLK_I2C3_SEL_SHIFT,
+	CLK_I2C2_SEL_SHIFT		= 12,
+	CLK_I2C2_SEL_MASK		= 0x3 << CLK_I2C2_SEL_SHIFT,
+	CLK_I2C0_SEL_SHIFT		= 8,
+	CLK_I2C0_SEL_MASK		= 0x3 << CLK_I2C0_SEL_SHIFT,
+	CLK_I2C0_SEL_200M		= 0,
+	CLK_I2C0_SEL_100M,
+	CLK_I2C0_SEL_50M,
+	CLK_I2C0_SEL_24M,
+	HCLK_PERI_SEL_SHIFT		= 4,
+	HCLK_PERI_SEL_MASK		= 0x3 << HCLK_PERI_SEL_SHIFT,
+	HCLK_PERI_SEL_200M		= 0,
+	HCLK_PERI_SEL_100M,
+	HCLK_PERI_SEL_50M,
+	HCLK_PERI_SEL_24M,
+	ACLK_PERI_SEL_SHIFT		= 2,
+	ACLK_PERI_SEL_MASK		= 0x3 << ACLK_PERI_SEL_SHIFT,
+	ACLK_PERI_SEL_400M		= 0,
+	ACLK_PERI_SEL_200M,
+	ACLK_PERI_SEL_100M,
+	ACLK_PERI_SEL_24M,
+	PCLK_PERI_SEL_SHIFT		= 0,
+	PCLK_PERI_SEL_MASK		= 0x3 << PCLK_PERI_SEL_SHIFT,
+	PCLK_PERI_SEL_100M		= 0,
+	PCLK_PERI_SEL_50M,
+	PCLK_PERI_SEL_24M,
+
+	/* CRU_PERI_CLK_SEL2_CON */
+	CLK_I2C4_SEL_SHIFT		= 0,
+	CLK_I2C4_SEL_MASK		= 0x3 << CLK_I2C4_SEL_SHIFT,
+
+	/* CRU_PERI_CLK_SEL6_CON */
+	CLK_PWM2_SEL_SHIFT		= 11,
+	CLK_PWM2_SEL_MASK		= 0x3 << CLK_PWM2_SEL_SHIFT,
+	CLK_PWM1_SEL_SHIFT		= 9,
+	CLK_PWM1_SEL_MASK		= 0x3 << CLK_PWM1_SEL_SHIFT,
+	CLK_PWM_SEL_100M		= 0,
+	CLK_PWM_SEL_50M,
+	CLK_PWM_SEL_24M,
+	CLK_PKA_CRYPTO_SEL_SHIFT	= 7,
+	CLK_PKA_CRYPTO_SEL_MASK		= 0x3 << CLK_PKA_CRYPTO_SEL_SHIFT,
+	CLK_CORE_CRYPTO_SEL_SHIFT	= 5,
+	CLK_CORE_CRYPTO_SEL_MASK	= 0x3 << CLK_CORE_CRYPTO_SEL_SHIFT,
+	CLK_CRYPTO_SEL_300M		= 0,
+	CLK_CRYPTO_SEL_200M,
+	CLK_CRYPTO_SEL_100M,
+	CLK_CRYPTO_SEL_24M,
+	CLK_SARADC_DIV_SHIFT		= 0,
+	CLK_SARADC_DIV_MASK		= 0x7 << CLK_SARADC_DIV_SHIFT,
+	CLK_SPI1_SEL_SHIFT		= 3,
+	CLK_SPI1_SEL_MASK		= 0x3 << CLK_SPI1_SEL_SHIFT,
+
+	/* CRU_PERI_CLK_SEL7_CON */
+	DCLK_DECOM_SEL_SHIFT		= 14,
+	DCLK_DECOM_SEL_MASK		= 0x3 << DCLK_DECOM_SEL_SHIFT,
+	DCLK_DECOM_SEL_400M		= 0,
+	DCLK_DECOM_SEL_200M,
+	DCLK_DECOM_SEL_100M,
+	DCLK_DECOM_SEL_24M,
+	CLK_SFC_SEL_SHIFT		= 12,
+	CLK_SFC_SEL_MASK		= 0x3 << CLK_SFC_SEL_SHIFT,
+	CLK_SFC_SEL_500M		= 0,
+	CLK_SFC_SEL_300M,
+	CLK_SFC_SEL_200M,
+	CLK_SFC_SEL_24M,
+	CLK_SFC_DIV_SHIFT		= 7,
+	CLK_SFC_DIV_MASK		= 0x1f << CLK_SFC_DIV_SHIFT,
+	CLK_EMMC_SEL_SHIFT		= 6,
+	CLK_EMMC_SEL_MASK		= 0x1 << CLK_EMMC_SEL_SHIFT,
+	CLK_MMC_SEL_400M		= 0,
+	CLK_MMC_SEL_24M,
+	CLK_EMMC_DIV_SHIFT		= 0,
+	CLK_EMMC_DIV_MASK		= 0x3f << CLK_EMMC_DIV_SHIFT,
+
+	/* CRU_PERI_CLK_SEL9_CON */
+	ACLK_BUS_SEL_SHIFT		= 0,
+	ACLK_BUS_SEL_MASK		= 0x3 << ACLK_BUS_SEL_SHIFT,
+	ACLK_BUS_SEL_300M		= 0,
+	ACLK_BUS_SEL_200M,
+	ACLK_BUS_SEL_100M,
+	ACLK_BUS_SEL_24M,
+
+	/* CRU_PERI_CLK_SEL11_CON */
+	CLK_PWM0_SEL_SHIFT		= 0,
+	CLK_PWM0_SEL_MASK		= 0x3 << CLK_PWM0_SEL_SHIFT,
+
+	/* CRU_VEPU_CLK_SEL0_CON */
+	CLK_SPI0_SEL_SHIFT		= 12,
+	CLK_SPI0_SEL_MASK		= 0x3 << CLK_SPI0_SEL_SHIFT,
+	CLK_SPI0_SEL_200M		= 0,
+	CLK_SPI0_SEL_100M,
+	CLK_SPI0_SEL_50M,
+	CLK_SPI0_SEL_24M,
+
+	/* CRU_CORE_CLK_SEL0_CON */
+	CLK_CORE_DIV_SHIFT		= 0,
+	CLK_CORE_DIV_MASK		= 0x1f << CLK_CORE_DIV_SHIFT,
+
+	/* CRU_VI_CLK_SEL1_CON */
+	CLK_SDMMC_SEL_SHIFT		= 14,
+	CLK_SDMMC_SEL_MASK		= 0x1 << CLK_SDMMC_SEL_SHIFT,
+	CLK_SDMMC_DIV_SHIFT		= 8,
+	CLK_SDMMC_DIV_MASK		= 0x3f << CLK_SDMMC_DIV_SHIFT,
+
+	/* CRU_VO_CLK_SEL1_CON */
+	ACLK_VOP_SEL_SHIFT		= 10,
+	ACLK_VOP_SEL_MASK		= 0x3 << ACLK_VOP_SEL_SHIFT,
+	ACLK_VOP_SEL_300M		= 0,
+	ACLK_VOP_SEL_200M,
+	ACLK_VOP_SEL_100M,
+	ACLK_VOP_SEL_24M,
+
+	/* CRU_VO_CLK_SEL3_CON */
+	CLK_TSADC_TSEN_DIV_SHIFT	= 5,
+	CLK_TSADC_TSEN_DIV_MASK		= 0x1F << CLK_TSADC_TSEN_DIV_SHIFT,
+	CLK_TSADC_DIV_SHIFT		= 0,
+	CLK_TSADC_DIV_MASK		= 0x1F << CLK_TSADC_DIV_SHIFT,
+};
+#endif
diff --git a/drivers/clk/rockchip/Makefile b/drivers/clk/rockchip/Makefile
index 07525c36432..a05b29146a8 100644
--- a/drivers/clk/rockchip/Makefile
+++ b/drivers/clk/rockchip/Makefile
@@ -20,5 +20,6 @@ obj-$(CONFIG_ROCKCHIP_RK3528) += clk_rk3528.o
 obj-$(CONFIG_ROCKCHIP_RK3568) += clk_rk3568.o
 obj-$(CONFIG_ROCKCHIP_RK3576) += clk_rk3576.o
 obj-$(CONFIG_ROCKCHIP_RK3588) += clk_rk3588.o
+obj-$(CONFIG_ROCKCHIP_RV1106) += clk_rv1106.o
 obj-$(CONFIG_ROCKCHIP_RV1108) += clk_rv1108.o
 obj-$(CONFIG_ROCKCHIP_RV1126) += clk_rv1126.o
diff --git a/drivers/clk/rockchip/clk_rv1106.c b/drivers/clk/rockchip/clk_rv1106.c
new file mode 100644
index 00000000000..61d51e49dd0
--- /dev/null
+++ b/drivers/clk/rockchip/clk_rv1106.c
@@ -0,0 +1,1319 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2021 Rockchip Electronics Co., Ltd
+ * Author: Elaine Zhang <zhangqing@rock-chips.com>
+ */
+
+#include <bitfield.h>
+#include <clk.h>
+#include <clk-uclass.h>
+#include <dm.h>
+#include <errno.h>
+#include <log.h>
+#include <malloc.h>
+#include <syscon.h>
+#include <asm/arch-rockchip/clock.h>
+#include <asm/arch-rockchip/cru_rv1106.h>
+#include <asm/arch-rockchip/hardware.h>
+#include <asm/global_data.h>
+#include <asm/io.h>
+#include <dm/device-internal.h>
+#include <dm/lists.h>
+#include <dt-bindings/clock/rockchip,rv1106-cru.h>
+
+DECLARE_GLOBAL_DATA_PTR;
+
+#define DIV_TO_RATE(input_rate, div)	((input_rate) / ((div) + 1))
+
+static struct rockchip_pll_rate_table rv1106_pll_rates[] = {
+	/* _mhz, _refdiv, _fbdiv, _postdiv1, _postdiv2, _dsmpd, _frac */
+	RK3036_PLL_RATE(1188000000, 1, 99, 2, 1, 1, 0),
+	RK3036_PLL_RATE(1104000000, 1, 92, 2, 1, 1, 0),
+	RK3036_PLL_RATE(1008000000, 1, 84, 2, 1, 1, 0),
+	RK3036_PLL_RATE(1000000000, 3, 250, 2, 1, 1, 0),
+	RK3036_PLL_RATE(816000000, 1, 68, 2, 1, 1, 0),
+	RK3036_PLL_RATE(600000000, 1, 100, 4, 1, 1, 0),
+	RK3036_PLL_RATE(594000000, 1, 99, 4, 1, 1, 0),
+	{ /* sentinel */ },
+};
+
+static struct rockchip_pll_clock rv1106_pll_clks[] = {
+	[APLL] = PLL(pll_rk3328, PLL_APLL, RV1106_PLL_CON(0),
+		     RV1106_MODE_CON, 0, 10, 0, rv1106_pll_rates),
+	[DPLL] = PLL(pll_rk3328, PLL_DPLL, RV1106_PLL_CON(16),
+		     RV1106_SUBDDRMODE_CON, 0, 10, 0, NULL),
+	[CPLL] = PLL(pll_rk3328, PLL_CPLL, RV1106_PLL_CON(8),
+		     RV1106_MODE_CON, 2, 10, 0, rv1106_pll_rates),
+	[GPLL] = PLL(pll_rk3328, PLL_GPLL, RV1106_PLL_CON(24),
+		     RV1106_MODE_CON, 4, 10, 0, rv1106_pll_rates),
+};
+
+static ulong rv1106_peri_get_clk(struct rv1106_clk_priv *priv, ulong clk_id)
+{
+	struct rv1106_cru *cru = priv->cru;
+	u32 con, sel, rate;
+
+	switch (clk_id) {
+	case ACLK_PERI_ROOT:
+		con = readl(&cru->peri_clksel_con[1]);
+		sel = (con & ACLK_PERI_SEL_MASK) >> ACLK_PERI_SEL_SHIFT;
+		if (sel == ACLK_PERI_SEL_400M)
+			rate = 400 * MHz;
+		else if (sel == ACLK_PERI_SEL_200M)
+			rate = 200 * MHz;
+		else if (sel == ACLK_PERI_SEL_100M)
+			rate = 100 * MHz;
+		else
+			rate = OSC_HZ;
+		break;
+	case HCLK_PERI_ROOT:
+		con = readl(&cru->peri_clksel_con[1]);
+		sel = (con & HCLK_PERI_SEL_MASK) >> HCLK_PERI_SEL_SHIFT;
+		if (sel == HCLK_PERI_SEL_200M)
+			rate = 200 * MHz;
+		else if (sel == HCLK_PERI_SEL_100M)
+			rate = 100 * MHz;
+		else if (sel == HCLK_PERI_SEL_50M)
+			rate = 50 * MHz;
+		else
+			rate = OSC_HZ;
+		break;
+	case PCLK_PERI_ROOT:
+		con = readl(&cru->peri_clksel_con[1]);
+		sel = (con & PCLK_PERI_SEL_MASK) >> PCLK_PERI_SEL_SHIFT;
+		if (sel == PCLK_PERI_SEL_100M)
+			rate = 100 * MHz;
+		else if (sel == PCLK_PERI_SEL_50M)
+			rate = 50 * MHz;
+		else
+			rate = OSC_HZ;
+		break;
+	case ACLK_BUS_ROOT:
+		con = readl(&cru->peri_clksel_con[9]);
+		sel = (con & ACLK_BUS_SEL_MASK) >> ACLK_BUS_SEL_SHIFT;
+		if (sel == ACLK_BUS_SEL_300M)
+			rate = 300 * MHz;
+		else if (sel == ACLK_BUS_SEL_200M)
+			rate = 200 * MHz;
+		else if (sel == ACLK_BUS_SEL_100M)
+			rate = 100 * MHz;
+		else
+			rate = OSC_HZ;
+		break;
+	case PCLK_TOP_ROOT:
+		con = readl(&cru->clksel_con[24]);
+		sel = (con & PCLK_TOP_SEL_MASK) >> PCLK_TOP_SEL_SHIFT;
+		if (sel == PCLK_TOP_SEL_100M)
+			rate = 100 * MHz;
+		else if (sel == PCLK_TOP_SEL_50M)
+			rate = 50 * MHz;
+		else
+			rate = OSC_HZ;
+		break;
+	case PCLK_PMU_ROOT:
+		con = readl(&cru->pmu_clksel_con[0]);
+		sel = (con & PCLK_PMU_SEL_MASK) >> PCLK_PMU_SEL_SHIFT;
+		if (sel == PCLK_PMU_SEL_100M)
+			rate = 100 * MHz;
+		else
+			rate = OSC_HZ;
+		break;
+	case HCLK_PMU_ROOT:
+		con = readl(&cru->pmu_clksel_con[0]);
+		sel = (con & HCLK_PMU_SEL_MASK) >> HCLK_PMU_SEL_SHIFT;
+		if (sel == HCLK_PMU_SEL_200M)
+			rate = 200 * MHz;
+		else if (sel == HCLK_PMU_SEL_100M)
+			rate = 100 * MHz;
+		else
+			rate = OSC_HZ;
+		break;
+	default:
+		return -ENOENT;
+	}
+
+	return rate;
+}
+
+static ulong rv1106_peri_set_clk(struct rv1106_clk_priv *priv,
+				 ulong clk_id, ulong rate)
+{
+	struct rv1106_cru *cru = priv->cru;
+	int src_clk;
+
+	switch (clk_id) {
+	case ACLK_PERI_ROOT:
+		if (rate >= 396 * MHz)
+			src_clk = ACLK_PERI_SEL_400M;
+		else if (rate >= 198 * MHz)
+			src_clk = ACLK_PERI_SEL_200M;
+		else if (rate >= 99 * MHz)
+			src_clk = ACLK_PERI_SEL_100M;
+		else
+			src_clk = ACLK_PERI_SEL_24M;
+		rk_clrsetreg(&cru->peri_clksel_con[1],
+			     ACLK_PERI_SEL_MASK,
+			     src_clk << ACLK_PERI_SEL_SHIFT);
+		break;
+	case HCLK_PERI_ROOT:
+		if (rate >= 198 * MHz)
+			src_clk = HCLK_PERI_SEL_200M;
+		else if (rate >= 99 * MHz)
+			src_clk = HCLK_PERI_SEL_100M;
+		else if (rate >= 48 * MHz)
+			src_clk = HCLK_PERI_SEL_50M;
+		else
+			src_clk = HCLK_PERI_SEL_24M;
+		rk_clrsetreg(&cru->peri_clksel_con[1],
+			     HCLK_PERI_SEL_MASK,
+			     src_clk << HCLK_PERI_SEL_SHIFT);
+		break;
+	case PCLK_PERI_ROOT:
+		if (rate >= 99 * MHz)
+			src_clk = PCLK_PERI_SEL_100M;
+		else if (rate >= 48 * MHz)
+			src_clk = PCLK_PERI_SEL_50M;
+		else
+			src_clk = PCLK_PERI_SEL_24M;
+		rk_clrsetreg(&cru->peri_clksel_con[1],
+			     PCLK_PERI_SEL_MASK,
+			     src_clk << PCLK_PERI_SEL_SHIFT);
+		break;
+	case ACLK_BUS_ROOT:
+		if (rate >= 297 * MHz)
+			src_clk = ACLK_BUS_SEL_300M;
+		else if (rate >= 198 * MHz)
+			src_clk = ACLK_BUS_SEL_200M;
+		else if (rate >= 99 * MHz)
+			src_clk = ACLK_BUS_SEL_100M;
+		else
+			src_clk = ACLK_BUS_SEL_24M;
+		rk_clrsetreg(&cru->peri_clksel_con[9],
+			     ACLK_BUS_SEL_MASK,
+			     src_clk << ACLK_BUS_SEL_SHIFT);
+		break;
+	case PCLK_TOP_ROOT:
+		if (rate >= 99 * MHz)
+			src_clk = PCLK_TOP_SEL_100M;
+		else if (rate >= 48 * MHz)
+			src_clk = PCLK_TOP_SEL_50M;
+		else
+			src_clk = PCLK_TOP_SEL_24M;
+		rk_clrsetreg(&cru->clksel_con[24],
+			     PCLK_TOP_SEL_MASK,
+			     src_clk << PCLK_TOP_SEL_SHIFT);
+		break;
+	case PCLK_PMU_ROOT:
+		if (rate >= 99 * MHz)
+			src_clk = PCLK_PMU_SEL_100M;
+		else
+			src_clk = PCLK_PMU_SEL_24M;
+		rk_clrsetreg(&cru->pmu_clksel_con[0],
+			     PCLK_PMU_SEL_MASK,
+			     src_clk << PCLK_PMU_SEL_SHIFT);
+		break;
+	case HCLK_PMU_ROOT:
+		if (rate >= 198 * MHz)
+			src_clk = HCLK_PMU_SEL_200M;
+		else if (rate >= 99 * MHz)
+			src_clk = HCLK_PMU_SEL_100M;
+		else
+			src_clk = HCLK_PMU_SEL_24M;
+		rk_clrsetreg(&cru->pmu_clksel_con[0],
+			     HCLK_PMU_SEL_MASK,
+			     src_clk << HCLK_PMU_SEL_SHIFT);
+		break;
+	default:
+		printf("do not support this permid freq\n");
+		return -EINVAL;
+	}
+
+	return rv1106_peri_get_clk(priv, clk_id);
+}
+
+static ulong rv1106_i2c_get_clk(struct rv1106_clk_priv *priv, ulong clk_id)
+{
+	struct rv1106_cru *cru = priv->cru;
+	u32 sel, con;
+	ulong rate;
+
+	switch (clk_id) {
+	case CLK_I2C1:
+		con = readl(&cru->pmu_clksel_con[0]);
+		sel = (con & CLK_I2C1_SEL_MASK) >> CLK_I2C1_SEL_SHIFT;
+		if (sel == CLK_I2C1_SEL_200M)
+			rate = 200 * MHz;
+		else if (sel == CLK_I2C1_SEL_100M)
+			rate = 100 * MHz;
+		else if (sel == CLK_I2C1_SEL_24M)
+			rate = OSC_HZ;
+		else
+			rate = 32768;
+		return rate;
+	case CLK_I2C0:
+		con = readl(&cru->peri_clksel_con[1]);
+		sel = (con & CLK_I2C0_SEL_MASK) >> CLK_I2C0_SEL_SHIFT;
+		break;
+	case CLK_I2C2:
+		con = readl(&cru->peri_clksel_con[1]);
+		sel = (con & CLK_I2C2_SEL_MASK) >> CLK_I2C2_SEL_SHIFT;
+		break;
+	case CLK_I2C3:
+		con = readl(&cru->peri_clksel_con[1]);
+		sel = (con & CLK_I2C3_SEL_MASK) >> CLK_I2C3_SEL_SHIFT;
+		break;
+	case CLK_I2C4:
+		con = readl(&cru->peri_clksel_con[2]);
+		sel = (con & CLK_I2C4_SEL_MASK) >> CLK_I2C4_SEL_SHIFT;
+		break;
+	default:
+		return -ENOENT;
+	}
+
+	if (sel == CLK_I2C0_SEL_200M)
+		rate = 200 * MHz;
+	else if (sel == CLK_I2C0_SEL_100M)
+		rate = 100 * MHz;
+	else if (sel == CLK_I2C0_SEL_50M)
+		rate = 50 * MHz;
+	else
+		rate = OSC_HZ;
+
+	return rate;
+}
+
+static ulong rv1106_crypto_get_clk(struct rv1106_clk_priv *priv, ulong clk_id)
+{
+	struct rv1106_cru *cru = priv->cru;
+	u32 sel, con;
+
+	switch (clk_id) {
+	case CLK_CORE_CRYPTO:
+		con = readl(&cru->peri_clksel_con[6]);
+		sel = (con & CLK_CORE_CRYPTO_SEL_MASK) >>
+		      CLK_CORE_CRYPTO_SEL_SHIFT;
+		break;
+	case CLK_PKA_CRYPTO:
+		con = readl(&cru->peri_clksel_con[6]);
+		sel = (con & CLK_PKA_CRYPTO_SEL_MASK) >>
+		      CLK_PKA_CRYPTO_SEL_SHIFT;
+		break;
+	default:
+		return -ENOENT;
+	}
+	switch (sel) {
+	case CLK_CRYPTO_SEL_300M:
+		return 300 * MHz;
+	case CLK_CRYPTO_SEL_200M:
+		return 200 * MHz;
+	case CLK_CRYPTO_SEL_100M:
+		return 100 * MHz;
+	case CLK_CRYPTO_SEL_24M:
+		return OSC_HZ;
+	default:
+		return -ENOENT;
+	}
+}
+
+static ulong rv1106_crypto_set_clk(struct rv1106_clk_priv *priv,
+				   ulong clk_id, ulong rate)
+{
+	struct rv1106_cru *cru = priv->cru;
+	u32 sel;
+
+	if (rate >= 297 * MHz)
+		sel = CLK_CRYPTO_SEL_300M;
+	else if (rate >= 198 * MHz)
+		sel = CLK_CRYPTO_SEL_200M;
+	else if (rate >= 99 * MHz)
+		sel = CLK_CRYPTO_SEL_100M;
+	else
+		sel = CLK_CRYPTO_SEL_24M;
+
+	switch (clk_id) {
+	case CLK_CORE_CRYPTO:
+		rk_clrsetreg(&cru->peri_clksel_con[6],
+			     CLK_CORE_CRYPTO_SEL_MASK,
+			     sel << CLK_CORE_CRYPTO_SEL_SHIFT);
+		break;
+	case CLK_PKA_CRYPTO:
+		rk_clrsetreg(&cru->peri_clksel_con[6],
+			     CLK_PKA_CRYPTO_SEL_MASK,
+			     sel << CLK_PKA_CRYPTO_SEL_SHIFT);
+		break;
+	default:
+		return -ENOENT;
+	}
+	return rv1106_crypto_get_clk(priv, clk_id);
+}
+
+static ulong rv1106_mmc_get_clk(struct rv1106_clk_priv *priv, ulong clk_id)
+{
+	struct rv1106_cru *cru = priv->cru;
+	u32 div, sel, con, prate;
+
+	switch (clk_id) {
+	case CCLK_SRC_SDMMC:
+	case HCLK_SDMMC:
+		con = readl(&cru->vi_clksel_con[1]);
+		sel = (con & CLK_SDMMC_SEL_MASK) >>
+		      CLK_SDMMC_SEL_SHIFT;
+		div = (con & CLK_SDMMC_DIV_MASK) >>
+		      CLK_SDMMC_DIV_SHIFT;
+		if (sel == CLK_MMC_SEL_400M)
+			prate = 400 * MHz;
+		else
+			prate = OSC_HZ;
+		return DIV_TO_RATE(prate, div);
+	case CCLK_SRC_EMMC:
+	case HCLK_EMMC:
+		con = readl(&cru->peri_clksel_con[7]);
+		sel = (con & CLK_EMMC_SEL_MASK) >>
+		      CLK_EMMC_SEL_SHIFT;
+		div = (con & CLK_EMMC_DIV_MASK) >>
+		      CLK_EMMC_DIV_SHIFT;
+		if (sel)
+			prate = OSC_HZ;
+		else
+			prate = 400 * MHz;
+		return DIV_TO_RATE(prate, div);
+	case SCLK_SFC:
+	case HCLK_SFC:
+		con = readl(&cru->peri_clksel_con[7]);
+		sel = (con & CLK_SFC_SEL_MASK) >>
+		      CLK_SFC_SEL_SHIFT;
+		div = (con & CLK_SFC_DIV_MASK) >>
+		      CLK_SFC_DIV_SHIFT;
+		if (sel == CLK_SFC_SEL_500M)
+			prate = 500 * MHz;
+		else if (sel == CLK_SFC_SEL_300M)
+			prate = 300 * MHz;
+		else if (sel == CLK_SFC_SEL_200M)
+			prate = 200 * MHz;
+		else
+			prate = OSC_HZ;
+		return DIV_TO_RATE(prate, div);
+	default:
+		return -ENOENT;
+	}
+}
+
+static ulong rv1106_mmc_set_clk(struct rv1106_clk_priv *priv,
+				ulong clk_id, ulong rate)
+{
+	struct rv1106_cru *cru = priv->cru;
+	u32 sel, src_clk_div;
+	ulong prate = 0;
+
+	if ((OSC_HZ % rate) == 0) {
+		sel = CLK_MMC_SEL_24M;
+		prate = OSC_HZ;
+	} else {
+		sel = CLK_MMC_SEL_400M;
+		prate = 400 * MHz;
+	}
+	src_clk_div = DIV_ROUND_UP(prate, rate);
+
+	switch (clk_id) {
+	case CCLK_SRC_SDMMC:
+	case HCLK_SDMMC:
+		if ((OSC_HZ % rate) == 0) {
+			sel = CLK_MMC_SEL_24M;
+			prate = OSC_HZ;
+		} else {
+			sel = CLK_MMC_SEL_400M;
+			prate = 400 * MHz;
+		}
+		src_clk_div = DIV_ROUND_UP(prate, rate);
+		rk_clrsetreg(&cru->vi_clksel_con[1],
+			     CLK_SDMMC_SEL_MASK |
+			     CLK_SDMMC_DIV_MASK,
+			     (sel << CLK_SDMMC_SEL_SHIFT) |
+			     ((src_clk_div - 1) <<
+			      CLK_SDMMC_DIV_SHIFT));
+		break;
+	case CCLK_SRC_EMMC:
+	case HCLK_EMMC:
+		if ((OSC_HZ % rate) == 0) {
+			sel = CLK_MMC_SEL_24M;
+			prate = OSC_HZ;
+		} else {
+			sel = CLK_MMC_SEL_400M;
+			prate = 400 * MHz;
+		}
+		src_clk_div = DIV_ROUND_UP(prate, rate);
+		rk_clrsetreg(&cru->peri_clksel_con[7],
+			     CLK_EMMC_SEL_MASK |
+			     CLK_EMMC_DIV_MASK,
+			     (sel << CLK_EMMC_SEL_SHIFT) |
+			     ((src_clk_div - 1) <<
+			      CLK_EMMC_DIV_SHIFT));
+		break;
+	case SCLK_SFC:
+	case HCLK_SFC:
+		if ((OSC_HZ % rate) == 0) {
+			sel = CLK_SFC_SEL_24M;
+			prate = OSC_HZ;
+		} else if ((500 * MHz % rate) == 0) {
+			sel = CLK_SFC_SEL_500M;
+			prate = 500 * MHz;
+		} else if ((300 * MHz % rate) == 0) {
+			sel = CLK_SFC_SEL_300M;
+			prate = 300 * MHz;
+		} else {
+			sel = CLK_SFC_SEL_200M;
+			prate = 200 * MHz;
+		}
+		src_clk_div = DIV_ROUND_UP(prate, rate);
+		rk_clrsetreg(&cru->peri_clksel_con[7],
+			     CLK_SFC_SEL_MASK |
+			     CLK_SFC_DIV_MASK,
+			     (sel << CLK_SFC_SEL_SHIFT) |
+			     ((src_clk_div - 1) <<
+			      CLK_SFC_DIV_SHIFT));
+		break;
+	default:
+		return -ENOENT;
+	}
+	return rv1106_mmc_get_clk(priv, clk_id);
+}
+
+static ulong rv1106_i2c_set_clk(struct rv1106_clk_priv *priv, ulong clk_id,
+				ulong rate)
+{
+	struct rv1106_cru *cru = priv->cru;
+	int src_clk;
+
+	if (rate >= 198 * MHz)
+		src_clk = CLK_I2C0_SEL_200M;
+	else if (rate >= 99 * MHz)
+		src_clk = CLK_I2C0_SEL_100M;
+	else if (rate >= 48 * MHz)
+		src_clk = CLK_I2C0_SEL_50M;
+	else
+		src_clk = CLK_I2C0_SEL_24M;
+
+	switch (clk_id) {
+	case CLK_I2C1:
+		if (rate >= 198 * MHz)
+			src_clk = CLK_I2C1_SEL_200M;
+		else if (rate >= 99 * MHz)
+			src_clk = CLK_I2C1_SEL_100M;
+		else if (rate >= 24 * MHz)
+			src_clk = CLK_I2C1_SEL_24M;
+		else
+			src_clk = CLK_I2C1_SEL_32K;
+		rk_clrsetreg(&cru->clksel_con[71], CLK_I2C1_SEL_MASK,
+			     src_clk << CLK_I2C1_SEL_SHIFT);
+		return rv1106_i2c_get_clk(priv, clk_id);
+	case CLK_I2C0:
+		rk_clrsetreg(&cru->peri_clksel_con[1], CLK_I2C0_SEL_MASK,
+			     src_clk << CLK_I2C0_SEL_SHIFT);
+		break;
+	case CLK_I2C2:
+		rk_clrsetreg(&cru->peri_clksel_con[1], CLK_I2C2_SEL_MASK,
+			     src_clk << CLK_I2C2_SEL_SHIFT);
+		break;
+	case CLK_I2C3:
+		rk_clrsetreg(&cru->peri_clksel_con[1], CLK_I2C3_SEL_MASK,
+			     src_clk << CLK_I2C3_SEL_SHIFT);
+		break;
+	case CLK_I2C4:
+		rk_clrsetreg(&cru->peri_clksel_con[2], CLK_I2C4_SEL_MASK,
+			     src_clk << CLK_I2C4_SEL_SHIFT);
+		break;
+	default:
+		return -ENOENT;
+	}
+
+	return rv1106_i2c_get_clk(priv, clk_id);
+}
+
+static ulong rv1106_spi_get_clk(struct rv1106_clk_priv *priv, ulong clk_id)
+{
+	struct rv1106_cru *cru = priv->cru;
+	u32 sel, con, rate;
+
+	switch (clk_id) {
+	case CLK_SPI0:
+		con = readl(&cru->vepu_clksel_con[0]);
+		sel = (con & CLK_SPI0_SEL_MASK) >> CLK_SPI0_SEL_SHIFT;
+		break;
+	case CLK_SPI1:
+		con = readl(&cru->peri_clksel_con[6]);
+		sel = (con & CLK_SPI1_SEL_MASK) >> CLK_SPI1_SEL_SHIFT;
+		break;
+	default:
+		return -ENOENT;
+	}
+	if (sel == CLK_SPI0_SEL_200M)
+		rate = 200 * MHz;
+	else if (sel == CLK_SPI0_SEL_100M)
+		rate = 100 * MHz;
+	else if (sel == CLK_SPI0_SEL_50M)
+		rate = 50 * MHz;
+	else
+		rate = OSC_HZ;
+
+	return rate;
+}
+
+static ulong rv1106_spi_set_clk(struct rv1106_clk_priv *priv,
+				ulong clk_id, ulong rate)
+{
+	struct rv1106_cru *cru = priv->cru;
+	int src_clk;
+
+	if (rate >= 198 * MHz)
+		src_clk = CLK_SPI0_SEL_200M;
+	else if (rate >= 99 * MHz)
+		src_clk = CLK_SPI0_SEL_100M;
+	else if (rate >= 48 * MHz)
+		src_clk = CLK_SPI0_SEL_50M;
+	else
+		src_clk = CLK_SPI0_SEL_24M;
+
+	switch (clk_id) {
+	case CLK_SPI0:
+		rk_clrsetreg(&cru->vepu_clksel_con[0], CLK_SPI0_SEL_MASK,
+			     src_clk << CLK_SPI0_SEL_SHIFT);
+		break;
+	case CLK_SPI1:
+		rk_clrsetreg(&cru->peri_clksel_con[6], CLK_SPI1_SEL_MASK,
+			     src_clk << CLK_SPI1_SEL_SHIFT);
+		break;
+	default:
+		return -ENOENT;
+	}
+
+	return rv1106_spi_get_clk(priv, clk_id);
+}
+
+static ulong rv1106_pwm_get_clk(struct rv1106_clk_priv *priv, ulong clk_id)
+{
+	struct rv1106_cru *cru = priv->cru;
+	u32 sel, con;
+
+	switch (clk_id) {
+	case CLK_PWM0_PERI:
+		con = readl(&cru->peri_clksel_con[11]);
+		sel = (con & CLK_PWM0_SEL_MASK) >> CLK_PWM0_SEL_SHIFT;
+		break;
+	case CLK_PWM1_PERI:
+		con = readl(&cru->peri_clksel_con[6]);
+		sel = (con & CLK_PWM1_SEL_MASK) >> CLK_PWM1_SEL_SHIFT;
+		break;
+	case CLK_PWM2_PERI:
+		con = readl(&cru->peri_clksel_con[6]);
+		sel = (con & CLK_PWM2_SEL_MASK) >> CLK_PWM2_SEL_SHIFT;
+		break;
+	default:
+		return -ENOENT;
+	}
+
+	switch (sel) {
+	case CLK_PWM_SEL_100M:
+		return 100 * MHz;
+	case CLK_PWM_SEL_50M:
+		return 100 * MHz;
+	case CLK_PWM_SEL_24M:
+		return OSC_HZ;
+	default:
+		return -ENOENT;
+	}
+}
+
+static ulong rv1106_pwm_set_clk(struct rv1106_clk_priv *priv,
+				ulong clk_id, ulong rate)
+{
+	struct rv1106_cru *cru = priv->cru;
+	int src_clk;
+
+	if (rate >= 99 * MHz)
+		src_clk = CLK_PWM_SEL_100M;
+	else if (rate >= 48 * MHz)
+		src_clk = CLK_PWM_SEL_50M;
+	else
+		src_clk = CLK_PWM_SEL_24M;
+
+	switch (clk_id) {
+	case CLK_PWM0_PERI:
+		rk_clrsetreg(&cru->peri_clksel_con[11],
+			     CLK_PWM0_SEL_MASK,
+			     src_clk << CLK_PWM0_SEL_SHIFT);
+		break;
+	case CLK_PWM1_PERI:
+		rk_clrsetreg(&cru->peri_clksel_con[6],
+			     CLK_PWM1_SEL_MASK,
+			     src_clk << CLK_PWM1_SEL_SHIFT);
+		break;
+	case CLK_PWM2_PERI:
+		rk_clrsetreg(&cru->peri_clksel_con[6],
+			     CLK_PWM2_SEL_MASK,
+			     src_clk << CLK_PWM2_SEL_SHIFT);
+		break;
+	default:
+		return -ENOENT;
+	}
+
+	return rv1106_pwm_get_clk(priv, clk_id);
+}
+
+static ulong rv1106_adc_get_clk(struct rv1106_clk_priv *priv, ulong clk_id)
+{
+	struct rv1106_cru *cru = priv->cru;
+	u32 div, con;
+
+	switch (clk_id) {
+	case CLK_SARADC:
+		con = readl(&cru->peri_clksel_con[6]);
+		div = (con & CLK_SARADC_DIV_MASK) >>
+		      CLK_SARADC_DIV_SHIFT;
+		return DIV_TO_RATE(OSC_HZ, div);
+	case CLK_TSADC_TSEN:
+		con = readl(&cru->vo_clksel_con[3]);
+		div = (con & CLK_TSADC_TSEN_DIV_MASK) >>
+		      CLK_TSADC_TSEN_DIV_SHIFT;
+		return DIV_TO_RATE(OSC_HZ, div);
+	case CLK_TSADC:
+		con = readl(&cru->vo_clksel_con[3]);
+		div = (con & CLK_TSADC_DIV_MASK) >> CLK_TSADC_DIV_SHIFT;
+		return DIV_TO_RATE(OSC_HZ, div);
+	default:
+		return -ENOENT;
+	}
+}
+
+static ulong rv1106_adc_set_clk(struct rv1106_clk_priv *priv,
+				ulong clk_id, ulong rate)
+{
+	struct rv1106_cru *cru = priv->cru;
+	int src_clk_div;
+
+	src_clk_div = DIV_ROUND_UP(OSC_HZ, rate);
+
+	switch (clk_id) {
+	case CLK_SARADC:
+		assert(src_clk_div - 1 <= 7);
+		rk_clrsetreg(&cru->peri_clksel_con[6],
+			     CLK_SARADC_DIV_MASK,
+			     (src_clk_div - 1) <<
+			     CLK_SARADC_DIV_SHIFT);
+		break;
+	case CLK_TSADC_TSEN:
+		assert(src_clk_div - 1 <= 128);
+		rk_clrsetreg(&cru->vo_clksel_con[3],
+			     CLK_TSADC_TSEN_DIV_MASK,
+			     (src_clk_div - 1) <<
+			     CLK_TSADC_TSEN_DIV_SHIFT);
+		break;
+	case CLK_TSADC:
+		assert(src_clk_div - 1 <= 128);
+		rk_clrsetreg(&cru->vo_clksel_con[3],
+			     CLK_TSADC_DIV_MASK,
+			     (src_clk_div - 1) <<
+			     CLK_TSADC_DIV_SHIFT);
+		break;
+	default:
+		return -ENOENT;
+	}
+	return rv1106_adc_get_clk(priv, clk_id);
+}
+
+/*
+ *
+ * rational_best_approximation(31415, 10000,
+ *		(1 << 8) - 1, (1 << 5) - 1, &n, &d);
+ *
+ * you may look at given_numerator as a fixed point number,
+ * with the fractional part size described in given_denominator.
+ *
+ * for theoretical background, see:
+ * http://en.wikipedia.org/wiki/Continued_fraction
+ */
+static void rational_best_approximation(unsigned long given_numerator,
+					unsigned long given_denominator,
+					unsigned long max_numerator,
+					unsigned long max_denominator,
+					unsigned long *best_numerator,
+					unsigned long *best_denominator)
+{
+	unsigned long n, d, n0, d0, n1, d1;
+
+	n = given_numerator;
+	d = given_denominator;
+	n0 = 0;
+	d1 = 0;
+	n1 = 1;
+	d0 = 1;
+	for (;;) {
+		unsigned long t, a;
+
+		if (n1 > max_numerator || d1 > max_denominator) {
+			n1 = n0;
+			d1 = d0;
+			break;
+		}
+		if (d == 0)
+			break;
+		t = d;
+		a = n / d;
+		d = n % d;
+		n = t;
+		t = n0 + a * n1;
+		n0 = n1;
+		n1 = t;
+		t = d0 + a * d1;
+		d0 = d1;
+		d1 = t;
+	}
+	*best_numerator = n1;
+	*best_denominator = d1;
+}
+
+static ulong rv1106_uart_get_rate(struct rv1106_clk_priv *priv, ulong clk_id)
+{
+	struct rv1106_cru *cru = priv->cru;
+	u32 reg, con, fracdiv, div, src, p_src, p_rate;
+	unsigned long m, n;
+
+	switch (clk_id) {
+	case SCLK_UART0:
+		reg = 5;
+		break;
+	case SCLK_UART1:
+		reg = 7;
+		break;
+	case SCLK_UART2:
+		reg = 9;
+		break;
+	case SCLK_UART3:
+		reg = 11;
+		break;
+	case SCLK_UART4:
+		reg = 13;
+		break;
+	case SCLK_UART5:
+		reg = 15;
+		break;
+	default:
+		return -ENOENT;
+	}
+	con = readl(&cru->clksel_con[reg + 2]);
+	src = (con & CLK_UART_SEL_MASK) >> CLK_UART_SEL_SHIFT;
+	con = readl(&cru->clksel_con[reg]);
+	div = (con & CLK_UART_SRC_DIV_MASK) >> CLK_UART_SRC_DIV_SHIFT;
+	p_src = (con & CLK_UART_SRC_SEL_MASK) >> CLK_UART_SRC_SEL_SHIFT;
+	if (p_src == CLK_UART_SRC_SEL_GPLL)
+		p_rate = priv->gpll_hz;
+	else if (p_src == CLK_UART_SRC_SEL_CPLL)
+		p_rate = priv->cpll_hz;
+	else
+		p_rate = 480000000;
+	if (src == CLK_UART_SEL_SRC) {
+		return DIV_TO_RATE(p_rate, div);
+	} else if (src == CLK_UART_SEL_FRAC) {
+		fracdiv = readl(&cru->clksel_con[reg + 1]);
+		n = fracdiv & CLK_UART_FRAC_NUMERATOR_MASK;
+		n >>= CLK_UART_FRAC_NUMERATOR_SHIFT;
+		m = fracdiv & CLK_UART_FRAC_DENOMINATOR_MASK;
+		m >>= CLK_UART_FRAC_DENOMINATOR_SHIFT;
+		return DIV_TO_RATE(p_rate, div) * n / m;
+	} else {
+		return OSC_HZ;
+	}
+}
+
+static ulong rv1106_uart_set_rate(struct rv1106_clk_priv *priv,
+				  ulong clk_id, ulong rate)
+{
+	struct rv1106_cru *cru = priv->cru;
+	u32 reg, clk_src, uart_src, div;
+	unsigned long m = 0, n = 0, val;
+
+	if (priv->gpll_hz % rate == 0) {
+		clk_src = CLK_UART_SRC_SEL_GPLL;
+		uart_src = CLK_UART_SEL_SRC;
+		div = DIV_ROUND_UP(priv->gpll_hz, rate);
+	} else if (priv->cpll_hz % rate == 0) {
+		clk_src = CLK_UART_SRC_SEL_CPLL;
+		uart_src = CLK_UART_SEL_SRC;
+		div = DIV_ROUND_UP(priv->gpll_hz, rate);
+	} else if (rate == OSC_HZ) {
+		clk_src = CLK_UART_SRC_SEL_GPLL;
+		uart_src = CLK_UART_SEL_XIN24M;
+		div = 2;
+	} else {
+		clk_src = CLK_UART_SRC_SEL_GPLL;
+		uart_src = CLK_UART_SEL_FRAC;
+		div = 2;
+		rational_best_approximation(rate, priv->gpll_hz / div,
+					    GENMASK(16 - 1, 0),
+					    GENMASK(16 - 1, 0),
+					    &m, &n);
+	}
+
+	switch (clk_id) {
+	case SCLK_UART0:
+		reg = 5;
+		break;
+	case SCLK_UART1:
+		reg = 7;
+		break;
+	case SCLK_UART2:
+		reg = 9;
+		break;
+	case SCLK_UART3:
+		reg = 11;
+		break;
+	case SCLK_UART4:
+		reg = 13;
+		break;
+	case SCLK_UART5:
+		reg = 15;
+		break;
+	default:
+		return -ENOENT;
+	}
+	rk_clrsetreg(&cru->clksel_con[reg],
+		     CLK_UART_SRC_SEL_MASK |
+		     CLK_UART_SRC_DIV_MASK,
+		     (clk_src << CLK_UART_SRC_SEL_SHIFT) |
+		     ((div - 1) << CLK_UART_SRC_DIV_SHIFT));
+	rk_clrsetreg(&cru->clksel_con[reg + 2],
+		     CLK_UART_SEL_MASK,
+		     uart_src << CLK_UART_SEL_SHIFT);
+	if (m && n) {
+		val = m << CLK_UART_FRAC_NUMERATOR_SHIFT | n;
+		writel(val, &cru->clksel_con[reg + 1]);
+	}
+
+	return rv1106_uart_get_rate(priv, clk_id);
+}
+
+static ulong rv1106_vop_get_clk(struct rv1106_clk_priv *priv, ulong clk_id)
+{
+	struct rv1106_cru *cru = priv->cru;
+	u32 div, sel, con;
+
+	switch (clk_id) {
+	case ACLK_VOP_ROOT:
+	case ACLK_VOP:
+		con = readl(&cru->vo_clksel_con[1]);
+		sel = (con & ACLK_VOP_SEL_MASK) >> ACLK_VOP_SEL_SHIFT;
+		if (sel == ACLK_VOP_SEL_300M)
+			return 300 * MHz;
+		else if (sel == ACLK_VOP_SEL_200M)
+			return 200 * MHz;
+		else if (sel == ACLK_VOP_SEL_100M)
+			return 100 * MHz;
+		else
+			return  OSC_HZ;
+	case DCLK_VOP_SRC:
+	case DCLK_VOP:
+		con = readl(&cru->clksel_con[23]);
+		sel = (con & DCLK_VOP_SEL_MASK) >> DCLK_VOP_SEL_SHIFT;
+		div = (con & DCLK_VOP_DIV_MASK) >> DCLK_VOP_DIV_SHIFT;
+		if (sel == DCLK_VOP_SEL_GPLL)
+			return DIV_TO_RATE(priv->gpll_hz, div);
+		else
+			return DIV_TO_RATE(priv->cpll_hz, div);
+	default:
+		return -ENOENT;
+	}
+}
+
+static ulong rv1106_vop_set_clk(struct rv1106_clk_priv *priv,
+				ulong clk_id, ulong rate)
+{
+	struct rv1106_cru *cru = priv->cru;
+	int div, sel;
+
+	switch (clk_id) {
+	case ACLK_VOP_ROOT:
+	case ACLK_VOP:
+		if (rate >= 297 * MHz)
+			sel = ACLK_VOP_SEL_300M;
+		else if (rate >= 198 * MHz)
+			sel = ACLK_VOP_SEL_200M;
+		else if (rate >= 99 * MHz)
+			sel = ACLK_VOP_SEL_100M;
+		else
+			sel = ACLK_VOP_SEL_24M;
+		rk_clrsetreg(&cru->vo_clksel_con[1],
+			     ACLK_VOP_SEL_MASK,
+			     sel << ACLK_VOP_SEL_SHIFT);
+		break;
+	case DCLK_VOP_SRC:
+	case DCLK_VOP:
+		if ((priv->cpll_hz % rate) == 0) {
+			sel = DCLK_VOP_SEL_CPLL;
+			div = DIV_ROUND_UP(priv->cpll_hz, rate);
+		} else {
+			sel = DCLK_VOP_SEL_GPLL;
+			div = DIV_ROUND_UP(priv->gpll_hz, rate);
+		}
+		rk_clrsetreg(&cru->clksel_con[23],
+			     DCLK_VOP_SEL_MASK |
+			     DCLK_VOP_DIV_MASK,
+			     sel << DCLK_VOP_SEL_SHIFT |
+			     (div - 1) << DCLK_VOP_DIV_SHIFT);
+		break;
+	default:
+		return -ENOENT;
+	}
+
+	return rv1106_vop_get_clk(priv, clk_id);
+}
+
+static ulong rv1106_decom_get_clk(struct rv1106_clk_priv *priv)
+{
+	struct rv1106_cru *cru = priv->cru;
+	u32 sel, con, prate;
+
+	con = readl(&cru->peri_clksel_con[7]);
+	sel = (con & DCLK_DECOM_SEL_MASK) >>
+	      DCLK_DECOM_SEL_SHIFT;
+	if (sel == DCLK_DECOM_SEL_400M)
+		prate = 400 * MHz;
+	else if (sel == DCLK_DECOM_SEL_200M)
+		prate = 200 * MHz;
+	else if (sel == DCLK_DECOM_SEL_100M)
+		prate = 100 * MHz;
+	else
+		prate = OSC_HZ;
+	return prate;
+}
+
+static ulong rv1106_decom_set_clk(struct rv1106_clk_priv *priv, ulong rate)
+{
+	struct rv1106_cru *cru = priv->cru;
+	u32 sel;
+
+	if (rate >= 396 * MHz)
+		sel = DCLK_DECOM_SEL_400M;
+	else if (rate >= 198 * MHz)
+		sel = DCLK_DECOM_SEL_200M;
+	else if (rate >= 99 * MHz)
+		sel = DCLK_DECOM_SEL_100M;
+	else
+		sel = DCLK_DECOM_SEL_24M;
+	rk_clrsetreg(&cru->peri_clksel_con[7], DCLK_DECOM_SEL_MASK,
+		     (sel << DCLK_DECOM_SEL_SHIFT));
+
+	return rv1106_decom_get_clk(priv);
+}
+
+static ulong rv1106_clk_get_rate(struct clk *clk)
+{
+	struct rv1106_clk_priv *priv = dev_get_priv(clk->dev);
+	ulong rate = 0;
+
+	if (!priv->gpll_hz) {
+		printf("%s gpll=%lu\n", __func__, priv->gpll_hz);
+		return -ENOENT;
+	}
+
+	switch (clk->id) {
+	case PLL_APLL:
+		rate = rockchip_pll_get_rate(&rv1106_pll_clks[APLL], priv->cru,
+					     APLL);
+		break;
+	case PLL_DPLL:
+		rate = rockchip_pll_get_rate(&rv1106_pll_clks[DPLL], priv->cru,
+					     DPLL);
+		break;
+	case PLL_CPLL:
+		rate = rockchip_pll_get_rate(&rv1106_pll_clks[CPLL], priv->cru,
+					     CPLL);
+		break;
+	case PLL_GPLL:
+		rate = rockchip_pll_get_rate(&rv1106_pll_clks[GPLL], priv->cru,
+					     GPLL);
+		break;
+	case ACLK_PERI_ROOT:
+	case HCLK_PERI_ROOT:
+	case PCLK_PERI_ROOT:
+	case ACLK_BUS_ROOT:
+	case PCLK_TOP_ROOT:
+	case PCLK_PMU_ROOT:
+	case HCLK_PMU_ROOT:
+		rate = rv1106_peri_get_clk(priv, clk->id);
+		break;
+	case CLK_CORE_CRYPTO:
+	case CLK_PKA_CRYPTO:
+	case ACLK_CRYPTO:
+		rate = rv1106_crypto_get_clk(priv, clk->id);
+		break;
+	case CCLK_SRC_SDMMC:
+	case CCLK_SRC_EMMC:
+	case SCLK_SFC:
+	case HCLK_SDMMC:
+	case HCLK_EMMC:
+	case HCLK_SFC:
+		rate = rv1106_mmc_get_clk(priv, clk->id);
+		break;
+	case CLK_I2C0:
+	case CLK_I2C1:
+	case CLK_I2C2:
+	case CLK_I2C3:
+	case CLK_I2C4:
+		rate = rv1106_i2c_get_clk(priv, clk->id);
+		break;
+	case CLK_SPI0:
+	case CLK_SPI1:
+		rate = rv1106_spi_get_clk(priv, clk->id);
+		break;
+	case CLK_PWM0_PERI:
+	case CLK_PWM1_PERI:
+	case CLK_PWM2_PERI:
+		rate = rv1106_pwm_get_clk(priv, clk->id);
+		break;
+	case CLK_SARADC:
+	case CLK_TSADC_TSEN:
+	case CLK_TSADC:
+		rate = rv1106_adc_get_clk(priv, clk->id);
+		break;
+	case SCLK_UART0:
+	case SCLK_UART1:
+	case SCLK_UART2:
+	case SCLK_UART3:
+	case SCLK_UART4:
+	case SCLK_UART5:
+		rate = rv1106_uart_get_rate(priv, clk->id);
+		break;
+	case DCLK_VOP_SRC:
+	case DCLK_VOP:
+	case ACLK_VOP_ROOT:
+	case ACLK_VOP:
+		rate = rv1106_vop_get_clk(priv, clk->id);
+		break;
+	case DCLK_DECOM:
+		rate = rv1106_decom_get_clk(priv);
+		break;
+	case TCLK_WDT_NS:
+		rate = OSC_HZ;
+		break;
+	default:
+		return -ENOENT;
+	}
+
+	return rate;
+};
+
+static ulong rv1106_clk_set_rate(struct clk *clk, ulong rate)
+{
+	struct rv1106_clk_priv *priv = dev_get_priv(clk->dev);
+	ulong ret = 0;
+
+	if (!priv->gpll_hz) {
+		printf("%s gpll=%lu\n", __func__, priv->gpll_hz);
+		return -ENOENT;
+	}
+
+	switch (clk->id) {
+	case PLL_APLL:
+		ret = rockchip_pll_set_rate(&rv1106_pll_clks[APLL], priv->cru,
+					    APLL, rate);
+		break;
+	case PLL_CPLL:
+		ret = rockchip_pll_set_rate(&rv1106_pll_clks[CPLL], priv->cru,
+					    CPLL, rate);
+		break;
+	case PLL_GPLL:
+		ret = rockchip_pll_set_rate(&rv1106_pll_clks[GPLL], priv->cru,
+					    GPLL, rate);
+		break;
+	case ACLK_PERI_ROOT:
+	case HCLK_PERI_ROOT:
+	case PCLK_PERI_ROOT:
+	case ACLK_BUS_ROOT:
+	case PCLK_TOP_ROOT:
+	case PCLK_PMU_ROOT:
+	case HCLK_PMU_ROOT:
+		ret = rv1106_peri_set_clk(priv, clk->id, rate);
+		break;
+	case CLK_CORE_CRYPTO:
+	case CLK_PKA_CRYPTO:
+	case ACLK_CRYPTO:
+		ret = rv1106_crypto_set_clk(priv, clk->id, rate);
+		break;
+	case CCLK_SRC_SDMMC:
+	case CCLK_SRC_EMMC:
+	case SCLK_SFC:
+	case HCLK_SDMMC:
+	case HCLK_EMMC:
+	case HCLK_SFC:
+		ret = rv1106_mmc_set_clk(priv, clk->id, rate);
+		break;
+	case CLK_I2C0:
+	case CLK_I2C1:
+	case CLK_I2C2:
+	case CLK_I2C3:
+	case CLK_I2C4:
+		ret = rv1106_i2c_set_clk(priv, clk->id, rate);
+		break;
+	case CLK_SPI0:
+	case CLK_SPI1:
+		ret = rv1106_spi_set_clk(priv, clk->id, rate);
+		break;
+	case CLK_PWM0_PERI:
+	case CLK_PWM1_PERI:
+	case CLK_PWM2_PERI:
+		ret = rv1106_pwm_set_clk(priv, clk->id, rate);
+		break;
+	case CLK_SARADC:
+	case CLK_TSADC_TSEN:
+	case CLK_TSADC:
+		ret = rv1106_adc_set_clk(priv, clk->id, rate);
+		break;
+	case SCLK_UART0:
+	case SCLK_UART1:
+	case SCLK_UART2:
+	case SCLK_UART3:
+	case SCLK_UART4:
+	case SCLK_UART5:
+		ret = rv1106_uart_set_rate(priv, clk->id, rate);
+		break;
+	case DCLK_VOP_SRC:
+	case DCLK_VOP:
+	case ACLK_VOP_ROOT:
+	case ACLK_VOP:
+		rate = rv1106_vop_set_clk(priv, clk->id, rate);
+		break;
+	case DCLK_DECOM:
+		rate = rv1106_decom_set_clk(priv, rate);
+		break;
+	default:
+		return -ENOENT;
+	}
+
+	return ret;
+};
+
+static int rv1106_clk_set_parent(struct clk *clk, struct clk *parent)
+{
+	switch (clk->id) {
+	default:
+		return -ENOENT;
+	}
+
+	return 0;
+}
+
+static struct clk_ops rv1106_clk_ops = {
+	.get_rate = rv1106_clk_get_rate,
+	.set_rate = rv1106_clk_set_rate,
+#if CONFIG_IS_ENABLED(OF_CONTROL) && !CONFIG_IS_ENABLED(OF_PLATDATA)
+	.set_parent = rv1106_clk_set_parent,
+#endif
+};
+
+static void rv1106_clk_init(struct rv1106_clk_priv *priv)
+{
+	int ret;
+
+	priv->sync_kernel = false;
+	if (!priv->armclk_enter_hz) {
+		priv->armclk_enter_hz =
+			rockchip_pll_get_rate(&rv1106_pll_clks[APLL],
+					      priv->cru, APLL);
+		priv->armclk_init_hz = priv->armclk_enter_hz;
+	}
+
+	if (priv->armclk_init_hz != APLL_HZ) {
+			ret = rockchip_pll_set_rate(&rv1106_pll_clks[APLL], priv->cru,
+						    APLL, APLL_HZ);
+		if (!ret)
+			priv->armclk_init_hz = APLL_HZ;
+	}
+
+	if (priv->cpll_hz != CPLL_HZ) {
+		ret = rockchip_pll_set_rate(&rv1106_pll_clks[CPLL], priv->cru,
+					    CPLL, CPLL_HZ);
+		if (!ret)
+			priv->cpll_hz = CPLL_HZ;
+	}
+
+	if (priv->gpll_hz != GPLL_HZ) {
+		ret = rockchip_pll_set_rate(&rv1106_pll_clks[GPLL], priv->cru,
+					    GPLL, GPLL_HZ);
+		if (!ret)
+			priv->gpll_hz = GPLL_HZ;
+	}
+}
+
+static int rv1106_clk_probe(struct udevice *dev)
+{
+	struct rv1106_clk_priv *priv = dev_get_priv(dev);
+	int ret;
+
+	rv1106_clk_init(priv);
+
+	/* Process 'assigned-{clocks/clock-parents/clock-rates}' properties */
+	ret = clk_set_defaults(dev, 1);
+	if (ret)
+		debug("%s clk_set_defaults failed %d\n", __func__, ret);
+	else
+		priv->sync_kernel = true;
+	rk_clrsetreg(&priv->cru->core_clksel_con[0],
+		     CLK_CORE_DIV_MASK,
+		     0 << CLK_CORE_DIV_SHIFT);
+
+	return 0;
+}
+
+static int rv1106_clk_of_to_plat(struct udevice *dev)
+{
+	struct rv1106_clk_priv *priv = dev_get_priv(dev);
+
+	priv->cru = dev_read_addr_ptr(dev);
+
+	return 0;
+}
+
+static int rv1106_clk_bind(struct udevice *dev)
+{
+	struct udevice *sys_child;
+	struct sysreset_reg *priv;
+	int ret;
+
+	/* The sysreset driver does not have a device node, so bind it here */
+	ret = device_bind_driver(dev, "rockchip_sysreset", "sysreset",
+				 &sys_child);
+	if (ret) {
+		debug("Warning: No sysreset driver: ret=%d\n", ret);
+	} else {
+		priv = malloc(sizeof(struct sysreset_reg));
+		priv->glb_srst_fst_value = offsetof(struct rv1106_cru,
+						    glb_srst_fst);
+		priv->glb_srst_snd_value = offsetof(struct rv1106_cru,
+						    glb_srst_snd);
+		dev_set_priv(sys_child, priv);
+	}
+
+#if CONFIG_IS_ENABLED(RESET_ROCKCHIP)
+	ret = offsetof(struct rv1106_cru, pmu_softrst_con[0]);
+	ret = rockchip_reset_bind(dev, ret, 15);
+	if (ret)
+		debug("Warning: software reset driver bind failed\n");
+#endif
+
+	return 0;
+}
+
+static const struct udevice_id rv1106_clk_ids[] = {
+	{ .compatible = "rockchip,rv1106-cru" },
+	{ }
+};
+
+U_BOOT_DRIVER(rockchip_rv1106_cru) = {
+	.name		= "rockchip_rv1106_cru",
+	.id		= UCLASS_CLK,
+	.of_match	= rv1106_clk_ids,
+	.priv_auto	= sizeof(struct rv1106_clk_priv),
+	.of_to_plat	= rv1106_clk_of_to_plat,
+	.ops		= &rv1106_clk_ops,
+	.bind		= rv1106_clk_bind,
+	.probe		= rv1106_clk_probe,
+};
-- 
2.53.0

