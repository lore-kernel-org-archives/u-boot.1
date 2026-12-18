Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4056606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 13:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kyBnVore;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Hu2MOE3R
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 86D7F410B9;
	Fri, 18 Dec 2026 13:49:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LyiRfgDqVeea; Fri, 18 Dec 2026 13:49:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B88E7410A8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797601758;
	b=ZFNYvyN/Y0iRcH7Q1Adfn5pKGNSLxOS8O61I8bFVTUjYPfMjCnuL0x8Ei6/2F07Tuo3C
	 a/gp9VTCrmxpLkbQ2tdEPamcbcTQU4ybhaQTdNcUiOQPR/Ft5eMRJboBLMyYqNIF0ZWCr
	 d2sMa61kjC5G8RCPieuCTaB+1nZtFFQ9O3/qReWIB1y/zS2vnTEtqP+cYmqqt250775oH
	 3JtUVEI5YiojcG6wjZUo4xmgr8VfJ1MsubtT9OSrCBmmCpPfSqecKHA8aj98fvHUPbmXs
	 jcZC12JhfxUVP5Be9RofWNj9Ti8Wh2e8YdUZQkULnm3m9oNqoUjIQj5me6HKZ/j3nRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797601758;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FVPTWyZLZOtlcwMi4XsdgNBPKdMYEgYg8V8g2/mXD8U=;
	b=ImTQWraEamIDuIRtwXuEgYAMkb2duUE3to+H2y369QFX34SKvCopKU7Auew0tSIoEWsd
	 EJvHllAqD/EurA/YmO9dASa+h1noig80xv1K7PQRPlxfkop4et68aDq1Y/3KQCXUoUe1z
	 6Owg4yJ1ydzx/M9Fqx/1k5GBV3bAz+CSqIwWd9iis0xaUNlCtBJkPlMwcxw43TMf8cdJt
	 RjaOrt5gwXQ05abCE0J72KpHnDAOcj5S80w7QNtNypt+GHk7rCDzckPCTQ+azv8rzJWU5
	 1a7iEcSBmxtV6dhbDoqSkcBo1VGbx6orN+yvjdeBYEF0xYbpHsYNh4sj188tKsY/rWg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Hu2MOE3R;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797601758;
	bh=FVPTWyZLZOtlcwMi4XsdgNBPKdMYEgYg8V8g2/mXD8U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kyBnVoreueVzcn7enMTqfcZkU55A31of5EYja5qYZk4e9O65k9XqoEJ73/R+orbt6
	 PVTvRhKtVMvQIfntQfH7gZTkt9ruAylkPhrIUzPtMmR8if97VPYvvXKSxhKqMSvxF2
	 kkicbuWtwtBGIt6LKq9TSZ3yvuRCALrAEeZRgOydGUBBmU2jpLAkzPXtChLawq8iiK
	 063rNVB1LGYTpROuc7JjU1V260Uo8CC0odpdEbqj+7HZVHHIXeJ9g9yPZ23SKvpd6q
	 09W73M3fdI9RvDHXle6dj57Y6InjFR3KTsnl8+XfR31sSn7DdPvlat2/ezDlVYO9HW
	 VZqcWr7RiE+nA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B88E7410A8;
	Fri, 18 Dec 2026 13:49:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 963E1D7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 81DF540FA8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lQClhu5m1JR6 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:49:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A2D0740C6E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=148.251.105.195
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.251.105.195;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=Hu2MOE3R
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A2D0740C6E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797601747;
 bh=/2xrwSuomD+1Kfp2I7OHYfiKmJ4RNKcr2ulFyVVtamc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=Hu2MOE3RmHd4UZ88YGUD0Ycyjl1aCeCPtYfAxuLzNRfnJSO7n+OxvPADoDXuMRGIH
 wlpqE0hniB5+2CoRqVefwzbiaGaNqW+VCZSyL6zPRqG7WSPg19S+7oXZRaA9boZFi4
 DRzlhUHrRQpjyCoLnmYr4N/yJ2L2Z5YaT7qvMQCJI8ZlLDKNslAvix13Zypp8FXEx/
 csWnjunyaTzrWCbUWMXJAc6TcNL4K9eSIgNCYbg/UtBMukd3FpmNtruoSBDGlcBts/
 BJ2rCIZxg0X3e6kSd1QX+ir0yvti2PjcTtSKti+hO+xTSeafP2LWeVYkyZ8BHckKVi
 tqYDOGjMhyWXw==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 120CD17E15E3;
 Fri, 18 Dec 2026 14:49:07 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Fri, 18 Dec 2026 14:48:54 +0100
Subject: [PATCH v2 4/4] clk: mediatek: add support for the MT8196 SoC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mt8196-clk-v2-4-1b17d6d19586@collabora.com>
References: <20261218-mt8196-clk-v2-0-1b17d6d19586@collabora.com>
In-Reply-To: <20261218-mt8196-clk-v2-0-1b17d6d19586@collabora.com>
To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>, 
 "irving.ch.lin" <irving-ch.lin@mediatek.com>, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=74028;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=/2xrwSuomD+1Kfp2I7OHYfiKmJ4RNKcr2ulFyVVtamc=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrJTnPtBHDYmTd6GVNsLpJutFXmR09/1jMMoeyv
 UqQmSb4fFiJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCayU5zwAKCRDT67WWa7mR
 lv6YD/sEsjvq6BT6Sw9Z9uFRwf/N88nhGdN1foaMMIpK16E1GKmtROZawTVqY0G0wHPiCFGBb5F
 NS1UCOPZO3PEcSwYc6KUx0QI74HLmrY9VgY3vBYUZ4GSvlM4RrlulhedKiFhrOpbmD0/7sGmOrH
 OMHewFcvmgH/wWqhQckIpczkYgWW5eI08GItmfcReSRxT2WZIp7jouwmK0Daa91MI/u8VX1xK/5
 8yTKzib4tEIzk5ui3EDDP0FQF6C1dlKVEATmB77SD5tL/XRMpCm8LzG/WiuvWNs3xYg/VSm1lRm
 YJv+Tx0Tz3vRE3qob7JotuhsVh3UMtzD1VDPrhNS9ZRzANWStGA2rwU3fUOrMYzxLFhlt+l4fTw
 n/qURfDGUQbeLHcvzudzos8FxZ5WpTrxD7bcoAjkk9JCgMZVKaB1n4roo4Gt+nvJ+ygELQvA+5i
 21jEvYiGzWMib/qRRk2eGr/mUtrEF2xDjxrqoNToMdP65Cw3h0k94Nyg+HO09/w//f3yjN511Fw
 g48powrssZ0KBS3Vb0GXq9/51O6cusl9pFtEmkWthqrnsAeokc5IkYBdH3K6Y5VmSJ9Hf2jXOFq
 AqB2aGcu3TMpDFzE6w4iUmeZ45mAOvmTkJbuGUffckJHZj275UK5R/J0OGVU8CI3h2vseOqc81w
 aqhJuCGoRRQshkw==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the following clock blocks for MT8196:
* apmixedsys (main PLL's)
* topckgen (needed for basic peripherals)
* vlpckgen (needed for USB controllers)
* imp-iic-wrap-{c,e,n,w} (gates, needed for I2C)
* pericfg-ao (gates, needed for UART and MMC)
* ufs-ao (gates, needed for UFS)

This driver is a simplified version of the corresponding kernel drivers,
in the sense that multiple clock blocks are left unimplemented: those
are primarily meant to control multimedia subsystems (displays, cameras,
codecs), supporting them would therefore add unneeded complexity in the
context of U-boot.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 drivers/clk/mediatek/Makefile     |    1 +
 drivers/clk/mediatek/clk-mt8196.c | 2037 +++++++++++++++++++++++++++++++++++++
 2 files changed, 2038 insertions(+)

diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 00ebb50ae6f..50815ef488c 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -14,6 +14,7 @@ obj-$(CONFIG_TARGET_MT8183) += clk-mt8183.o
 obj-$(CONFIG_TARGET_MT8188) += clk-mt8188.o
 obj-$(CONFIG_TARGET_MT8189) += clk-mt8189.o
 obj-$(CONFIG_TARGET_MT8195) += clk-mt8195.o
+obj-$(CONFIG_TARGET_MT8196) += clk-mt8196.o
 obj-$(CONFIG_TARGET_MT8365) += clk-mt8365.o
 obj-$(CONFIG_TARGET_MT8366) += clk-mt8366.o
 obj-$(CONFIG_TARGET_MT8512) += clk-mt8512.o
diff --git a/drivers/clk/mediatek/clk-mt8196.c b/drivers/clk/mediatek/clk-mt8196.c
new file mode 100644
index 00000000000..a453c98f835
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt8196.c
@@ -0,0 +1,2037 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MediaTek clock driver for MT8196 SoC
+ *
+ * Copyright (C) 2026 Collabora Ltd
+ * Author: Arnaud Ferraris <arnaud.ferraris@collabora.com>
+ */
+
+#include <asm/io.h>
+#include <dm.h>
+#include <dt-bindings/clock/mediatek,mt8196-clock.h>
+#include <linux/bitops.h>
+
+#include "clk-mtk.h"
+
+/*
+ * External fixed clocks fed in from the board or internal oscillators
+ * and fixed dividers.
+ */
+enum {
+	CLK_PAD_CLK32K,
+	CLK_PAD_CLK13M,
+	CLK_PAD_CLK26M,
+	CLK_PAD_CLK104M,
+	CLK_PAD_ULPOSC,
+	CLK_PAD_ULPOSC3,
+};
+
+static const ulong ext_clock_rates[] = {
+	[CLK_PAD_CLK32K] = 32000,
+	[CLK_PAD_CLK13M] = 13 * MHZ,
+	[CLK_PAD_CLK26M] = 26 * MHZ,
+	[CLK_PAD_CLK104M] = 104 * MHZ,
+	[CLK_PAD_ULPOSC] = 520 * MHZ,
+	[CLK_PAD_ULPOSC3] = 26 * MHZ,
+};
+
+/*
+ * APMIXEDSYS clocks
+ */
+
+/* PLL REG */
+#define MAINPLL_CON0	0x250
+#define MAINPLL_CON1	0x254
+#define UNIVPLL_CON0	0x264
+#define UNIVPLL_CON1	0x268
+#define MSDCPLL_CON0	0x278
+#define MSDCPLL_CON1	0x27c
+#define ADSPPLL_CON0	0x28c
+#define ADSPPLL_CON1	0x290
+#define EMIPLL_CON0	0x2a0
+#define EMIPLL_CON1	0x2a4
+#define EMIPLL2_CON0	0x2b4
+#define EMIPLL2_CON1	0x2b8
+#define NET1PLL_CON0	0x2c8
+#define NET1PLL_CON1	0x2cc
+#define SGMIIPLL_CON0	0x2dc
+#define SGMIIPLL_CON1	0x2e0
+
+/* Global SET/CLR REG */
+#define PLLEN_ALL_SET	0x084
+#define PLLEN_ALL_CLR	0x088
+
+#define MT8196_PLL_FMAX		(3800UL * MHZ)
+#define MT8196_PLL_FMIN		(1500UL * MHZ)
+#define MT8196_INTEGER_BITS	8
+
+#define PLL(_id, _reg, _pd_reg, _pd_shift,		\
+	    _pcw_reg, _pcw_shift, _pcwbits,		\
+	    _pll_en_bit) {				\
+		.id = _id,				\
+		.reg = _reg,				\
+		.flags = CLK_PLL_SETCLR,		\
+		.fmax = MT8196_PLL_FMAX,		\
+		.fmin = MT8196_PLL_FMIN,		\
+		.pd_reg = _pd_reg,			\
+		.pd_shift = _pd_shift,			\
+		.pcw_reg = _pcw_reg,			\
+		.pcw_shift = _pcw_shift,		\
+		.pcwbits = _pcwbits,			\
+		.pcwibits = MT8196_INTEGER_BITS,	\
+		.en_set_reg = PLLEN_ALL_SET,		\
+		.en_clr_reg = PLLEN_ALL_CLR,		\
+		.en_mask = BIT(_pll_en_bit),		\
+}
+
+static const struct mtk_pll_data apmixed_plls[] = {
+	PLL(CLK_APMIXED_MAINPLL, MAINPLL_CON0,
+	    MAINPLL_CON1, 24, MAINPLL_CON1, 0, 22, 0),
+	PLL(CLK_APMIXED_UNIVPLL, UNIVPLL_CON0,
+	    UNIVPLL_CON1, 24, UNIVPLL_CON1, 0, 22, 1),
+	PLL(CLK_APMIXED_MSDCPLL, MSDCPLL_CON0,
+	    MSDCPLL_CON1, 24, MSDCPLL_CON1, 0, 22, 2),
+	PLL(CLK_APMIXED_ADSPPLL, ADSPPLL_CON0,
+	    ADSPPLL_CON1, 24, ADSPPLL_CON1, 0, 22, 3),
+	PLL(CLK_APMIXED_EMIPLL, EMIPLL_CON0,
+	    EMIPLL_CON1, 24, EMIPLL_CON1, 0, 22, 4),
+	PLL(CLK_APMIXED_EMIPLL2, EMIPLL2_CON0,
+	    EMIPLL2_CON1, 24, EMIPLL2_CON1, 0, 22, 5),
+	PLL(CLK_APMIXED_NET1PLL, NET1PLL_CON0,
+	    NET1PLL_CON1, 24, NET1PLL_CON1, 0, 22, 6),
+	PLL(CLK_APMIXED_SGMIIPLL, SGMIIPLL_CON0,
+	    SGMIIPLL_CON1, 24, SGMIIPLL_CON1, 0, 22, 7),
+};
+
+static const struct mtk_clk_tree mt8196_apmixed_clk_tree = {
+	.pll_parent = EXT_PARENT(CLK_PAD_CLK26M),
+	.ext_clk_rates = ext_clock_rates,
+	.num_ext_clks = ARRAY_SIZE(ext_clock_rates),
+	.plls = apmixed_plls,
+	.num_plls = ARRAY_SIZE(apmixed_plls),
+	.type = MTK_CLK_TREE_APMIXED,
+};
+
+/*
+ * TOPCKGEN clocks
+ */
+
+/* MUX SEL REG */
+#define CLK_CFG_UPDATE		0x0004
+#define CLK_CFG_UPDATE1		0x0008
+#define CLK_CFG_UPDATE2		0x000c
+#define CLK_CFG_0		0x0010
+#define CLK_CFG_0_SET		0x0014
+#define CLK_CFG_0_CLR		0x0018
+#define CLK_CFG_1		0x0020
+#define CLK_CFG_1_SET		0x0024
+#define CLK_CFG_1_CLR		0x0028
+#define CLK_CFG_2		0x0030
+#define CLK_CFG_2_SET		0x0034
+#define CLK_CFG_2_CLR		0x0038
+#define CLK_CFG_3		0x0040
+#define CLK_CFG_3_SET		0x0044
+#define CLK_CFG_3_CLR		0x0048
+#define CLK_CFG_4		0x0050
+#define CLK_CFG_4_SET		0x0054
+#define CLK_CFG_4_CLR		0x0058
+#define CLK_CFG_5		0x0060
+#define CLK_CFG_5_SET		0x0064
+#define CLK_CFG_5_CLR		0x0068
+#define CLK_CFG_6		0x0070
+#define CLK_CFG_6_SET		0x0074
+#define CLK_CFG_6_CLR		0x0078
+#define CLK_CFG_7		0x0080
+#define CLK_CFG_7_SET		0x0084
+#define CLK_CFG_7_CLR		0x0088
+#define CLK_CFG_8		0x0090
+#define CLK_CFG_8_SET		0x0094
+#define CLK_CFG_8_CLR		0x0098
+#define CLK_CFG_9		0x00a0
+#define CLK_CFG_9_SET		0x00a4
+#define CLK_CFG_9_CLR		0x00a8
+#define CLK_CFG_10		0x00b0
+#define CLK_CFG_10_SET		0x00b4
+#define CLK_CFG_10_CLR		0x00b8
+#define CLK_CFG_11		0x00c0
+#define CLK_CFG_11_SET		0x00c4
+#define CLK_CFG_11_CLR		0x00c8
+#define CLK_CFG_12		0x00d0
+#define CLK_CFG_12_SET		0x00d4
+#define CLK_CFG_12_CLR		0x00d8
+#define CLK_CFG_13		0x00e0
+#define CLK_CFG_13_SET		0x00e4
+#define CLK_CFG_13_CLR		0x00e8
+#define CLK_CFG_14		0x00f0
+#define CLK_CFG_14_SET		0x00f4
+#define CLK_CFG_14_CLR		0x00f8
+#define CLK_CFG_15		0x0100
+#define CLK_CFG_15_SET		0x0104
+#define CLK_CFG_15_CLR		0x0108
+#define CLK_CFG_16		0x0110
+#define CLK_CFG_16_SET		0x0114
+#define CLK_CFG_16_CLR		0x0118
+#define CLK_CFG_17		0x0120
+#define CLK_CFG_17_SET		0x0124
+#define CLK_CFG_17_CLR		0x0128
+#define CLK_CFG_18		0x0130
+#define CLK_CFG_18_SET		0x0134
+#define CLK_CFG_18_CLR		0x0138
+#define CLK_CFG_19		0x0140
+#define CLK_CFG_19_SET		0x0144
+#define CLK_CFG_19_CLR		0x0148
+#define CLK_FENC_STATUS_MON_0	0x0270
+#define CLK_FENC_STATUS_MON_1	0x0274
+#define CLK_FENC_STATUS_MON_2	0x0278
+
+/* MUX SHIFT */
+#define TOP_MUX_AXI_SHIFT			0
+#define TOP_MUX_MEM_SUB_SHIFT			1
+#define TOP_MUX_IO_NOC_SHIFT			2
+#define TOP_MUX_PERI_AXI_SHIFT			3
+#define TOP_MUX_UFS_PEXTP0_AXI_SHIFT		4
+#define TOP_MUX_PEXTP1_USB_AXI_SHIFT		5
+#define TOP_MUX_PERI_FMEM_SUB_SHIFT		6
+#define TOP_MUX_UFS_PEXPT0_MEM_SUB_SHIFT	7
+#define TOP_MUX_PEXTP1_USB_MEM_SUB_SHIFT	8
+#define TOP_MUX_PERI_NOC_SHIFT			9
+#define TOP_MUX_EMI_N_SHIFT			10
+#define TOP_MUX_EMI_S_SHIFT			11
+#define TOP_MUX_AP2CONN_HOST_SHIFT		14
+#define TOP_MUX_ATB_SHIFT			15
+#define TOP_MUX_CIRQ_SHIFT			16
+#define TOP_MUX_PBUS_156M_SHIFT			17
+#define TOP_MUX_EFUSE_SHIFT			20
+#define TOP_MUX_MCU_L3GIC_SHIFT			21
+#define TOP_MUX_MCU_INFRA_SHIFT			22
+#define TOP_MUX_DSP_SHIFT			23
+#define TOP_MUX_MFG_REF_SHIFT			24
+#define TOP_MUX_MFG_EB_SHIFT			26
+#define TOP_MUX_UART_SHIFT			27
+#define TOP_MUX_SPI0_BCLK_SHIFT			28
+#define TOP_MUX_SPI1_BCLK_SHIFT			29
+#define TOP_MUX_SPI2_BCLK_SHIFT			30
+#define TOP_MUX_SPI3_BCLK_SHIFT			0
+#define TOP_MUX_SPI4_BCLK_SHIFT			1
+#define TOP_MUX_SPI5_BCLK_SHIFT			2
+#define TOP_MUX_SPI6_BCLK_SHIFT			3
+#define TOP_MUX_SPI7_BCLK_SHIFT			4
+#define TOP_MUX_MSDC30_1_SHIFT			7
+#define TOP_MUX_MSDC30_2_SHIFT			8
+#define TOP_MUX_DISP_PWM_SHIFT			9
+#define TOP_MUX_USB_TOP_1P_SHIFT		10
+#define TOP_MUX_SSUSB_XHCI_1P_SHIFT		11
+#define TOP_MUX_SSUSB_FMCNT_P1_SHIFT		12
+#define TOP_MUX_I2C_PERI_SHIFT			13
+#define TOP_MUX_I2C_EAST_SHIFT			14
+#define TOP_MUX_I2C_WEST_SHIFT			15
+#define TOP_MUX_I2C_NORTH_SHIFT			16
+#define TOP_MUX_AES_UFSFDE_SHIFT		17
+#define TOP_MUX_UFS_SHIFT			18
+#define TOP_MUX_AUD_1_SHIFT			21
+#define TOP_MUX_AUD_2_SHIFT			22
+#define TOP_MUX_ADSP_SHIFT			23
+#define TOP_MUX_ADSP_UARTHUB_B_SHIFT		24
+#define TOP_MUX_DPMAIF_MAIN_SHIFT		25
+#define TOP_MUX_PWM_SHIFT			26
+#define TOP_MUX_MCUPM_SHIFT			27
+#define TOP_MUX_SFLASH_SHIFT			28
+#define TOP_MUX_IPSEAST_SHIFT			29
+#define TOP_MUX_TL_SHIFT			0
+#define TOP_MUX_TL_P1_SHIFT			1
+#define TOP_MUX_TL_P2_SHIFT			2
+#define TOP_MUX_EMI_INTERFACE_546_SHIFT		3
+#define TOP_MUX_SDF_SHIFT			4
+#define TOP_MUX_UARTHUB_BCLK_SHIFT		5
+#define TOP_MUX_DPSW_CMP_26M_SHIFT		6
+#define TOP_MUX_SMAPCK_SHIFT			7
+#define TOP_MUX_SSR_PKA_SHIFT			8
+#define TOP_MUX_SSR_DMA_SHIFT			9
+#define TOP_MUX_SSR_KDF_SHIFT			10
+#define TOP_MUX_SSR_RNG_SHIFT			11
+#define TOP_MUX_SPU0_SHIFT			12
+#define TOP_MUX_SPU1_SHIFT			13
+#define TOP_MUX_DXCC_SHIFT			14
+
+/* HW Voter REG */
+#define HWV_CG_3_SET	0x0018
+#define HWV_CG_3_CLR	0x001c
+#define HWV_CG_3_DONE	0x2c0c
+#define HWV_CG_4_SET	0x0020
+#define HWV_CG_4_CLR	0x0024
+#define HWV_CG_4_DONE	0x2c10
+#define HWV_CG_5_SET	0x0028
+#define HWV_CG_5_CLR	0x002c
+#define HWV_CG_5_DONE	0x2c14
+#define HWV_CG_6_SET	0x0030
+#define HWV_CG_6_CLR	0x0034
+#define HWV_CG_6_DONE	0x2c18
+#define HWV_CG_7_SET	0x0038
+#define HWV_CG_7_CLR	0x003c
+#define HWV_CG_7_DONE	0x2c1c
+
+#define CLK_TOP_NR_CLK				(CLK_TOP_SFLASH + 1)
+
+static const struct mtk_fixed_factor top_fixed_divs[] = {
+	FACTOR(CLK_TOP_MAINPLL_D3, CLK_APMIXED_MAINPLL, 1, 3, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D4, CLK_APMIXED_MAINPLL, 1, 4, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D4_D2, CLK_APMIXED_MAINPLL, 1, 8, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D4_D4, CLK_APMIXED_MAINPLL, 1, 16, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D4_D8, CLK_APMIXED_MAINPLL, 1, 32, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D5, CLK_APMIXED_MAINPLL, 1, 5, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D5_D2, CLK_APMIXED_MAINPLL, 1, 10, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D5_D4, CLK_APMIXED_MAINPLL, 1, 20, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D5_D8, CLK_APMIXED_MAINPLL, 1, 40, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D6, CLK_APMIXED_MAINPLL, 1, 6, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D6_D2, CLK_APMIXED_MAINPLL, 1, 12, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D7, CLK_APMIXED_MAINPLL, 1, 7, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D7_D2, CLK_APMIXED_MAINPLL, 1, 14, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D7_D4, CLK_APMIXED_MAINPLL, 1, 28, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D7_D8, CLK_APMIXED_MAINPLL, 1, 56, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_MAINPLL_D9, CLK_APMIXED_MAINPLL, 1, 9, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_D4, CLK_APMIXED_UNIVPLL, 1, 4, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_D4_D2, CLK_APMIXED_UNIVPLL, 1, 8, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_D4_D4, CLK_APMIXED_UNIVPLL, 1, 16, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_D4_D8, CLK_APMIXED_UNIVPLL, 1, 32, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_D5, CLK_APMIXED_UNIVPLL, 1, 5, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_D5_D2, CLK_APMIXED_UNIVPLL, 1, 10, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_D5_D4, CLK_APMIXED_UNIVPLL, 1, 20, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_D6, CLK_APMIXED_UNIVPLL, 1, 6, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_D6_D2, CLK_APMIXED_UNIVPLL, 1, 12, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_D6_D4, CLK_APMIXED_UNIVPLL, 1, 24, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_D6_D8, CLK_APMIXED_UNIVPLL, 1, 48, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_D6_D16, CLK_APMIXED_UNIVPLL, 1, 96, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_192M, CLK_APMIXED_UNIVPLL, 1, 13, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_192M_D4, CLK_APMIXED_UNIVPLL, 1, 52, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_192M_D8, CLK_APMIXED_UNIVPLL, 1, 104, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_192M_D16, CLK_APMIXED_UNIVPLL, 1, 208, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_192M_D32, CLK_APMIXED_UNIVPLL, 1, 416, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_UNIVPLL_192M_D10, CLK_APMIXED_UNIVPLL, 1, 130, CLK_PARENT_APMIXED),
+	/*
+	 * Linux also defines "tvdpll1_d2" here, which depends on an
+	 * APMIXEDSYS2 PLL; as this divider and all of the APMIXEDSYS2
+	 * PLL's aren't needed here, drop this entry.
+	 */
+	FACTOR(CLK_TOP_MSDCPLL_D2, CLK_APMIXED_MSDCPLL, 1, 2, CLK_PARENT_APMIXED),
+	FACTOR(CLK_TOP_OSC_D2, CLK_PAD_ULPOSC, 1, 2, CLK_PARENT_EXT),
+	FACTOR(CLK_TOP_OSC_D3, CLK_PAD_ULPOSC, 1, 3, CLK_PARENT_EXT),
+	FACTOR(CLK_TOP_OSC_D4, CLK_PAD_ULPOSC, 1, 4, CLK_PARENT_EXT),
+	FACTOR(CLK_TOP_OSC_D5, CLK_PAD_ULPOSC, 1, 5, CLK_PARENT_EXT),
+	FACTOR(CLK_TOP_OSC_D7, CLK_PAD_ULPOSC, 1, 7, CLK_PARENT_EXT),
+	FACTOR(CLK_TOP_OSC_D8, CLK_PAD_ULPOSC, 1, 8, CLK_PARENT_EXT),
+	FACTOR(CLK_TOP_OSC_D10, CLK_PAD_ULPOSC, 1, 10, CLK_PARENT_EXT),
+	FACTOR(CLK_TOP_OSC_D14, CLK_PAD_ULPOSC, 1, 14, CLK_PARENT_EXT),
+	FACTOR(CLK_TOP_OSC_D20, CLK_PAD_ULPOSC, 1, 20, CLK_PARENT_EXT),
+	FACTOR(CLK_TOP_OSC_D32, CLK_PAD_ULPOSC, 1, 32, CLK_PARENT_EXT),
+	FACTOR(CLK_TOP_OSC_D40, CLK_PAD_ULPOSC, 1, 40, CLK_PARENT_EXT),
+};
+
+static const struct mtk_parent axi_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_OSC_D8),
+	TOP_PARENT(CLK_TOP_OSC_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D2)
+};
+
+static const struct mtk_parent mem_sub_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_OSC_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_OSC_D3),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D5),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D3)
+};
+
+static const struct mtk_parent io_noc_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_OSC_D8),
+	TOP_PARENT(CLK_TOP_OSC_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D9)
+};
+
+static const struct mtk_parent shared_axi_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D8),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D8),
+	TOP_PARENT(CLK_TOP_OSC_D8),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D2)
+};
+
+static const struct mtk_parent shared_sub_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D8),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D4),
+	TOP_PARENT(CLK_TOP_OSC_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D5),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4)
+};
+
+static const struct mtk_parent p_noc_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D8),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D4),
+	TOP_PARENT(CLK_TOP_OSC_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D5),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D3)
+};
+
+static const struct mtk_parent emi_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D8),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	APMIXED_PARENT(CLK_APMIXED_EMIPLL)
+};
+
+static const struct mtk_parent ap2conn_host_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D4)
+};
+
+static const struct mtk_parent atb_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6)
+};
+
+static const struct mtk_parent cirq_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D4)
+};
+
+static const struct mtk_parent pbus_156m_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D2),
+	TOP_PARENT(CLK_TOP_OSC_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7)
+};
+
+static const struct mtk_parent efuse_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20)
+};
+
+static const struct mtk_parent mcu_l3gic_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D8),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D2)
+};
+
+static const struct mtk_parent mcu_infra_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D9),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6)
+};
+
+static const struct mtk_parent dsp_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D5),
+	TOP_PARENT(CLK_TOP_OSC_D4),
+	TOP_PARENT(CLK_TOP_OSC_D3),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D2),
+	TOP_PARENT(CLK_TOP_OSC_D2),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D5),
+	EXT_PARENT(CLK_PAD_ULPOSC),
+};
+
+static const struct mtk_parent mfg_ref_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D2)
+};
+
+static const struct mtk_parent mfg_eb_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D2)
+};
+
+static const struct mtk_parent uart_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D8),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D2)
+};
+
+static const struct mtk_parent spi_b_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D5_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6_D2),
+	TOP_PARENT(CLK_TOP_UNIVPLL_192M),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D2)
+};
+
+static const struct mtk_parent msdc30_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6_D2),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D2),
+	TOP_PARENT(CLK_TOP_MSDCPLL_D2)
+};
+
+static const struct mtk_parent disp_pwm_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D32),
+	TOP_PARENT(CLK_TOP_OSC_D8),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D5_D4),
+	TOP_PARENT(CLK_TOP_OSC_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4)
+};
+
+static const struct mtk_parent usb_1p_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D5_D4)
+};
+
+static const struct mtk_parent usb_fmcnt_p1_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_UNIVPLL_192M_D4)
+};
+
+static const struct mtk_parent i2c_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D8),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D5_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D5_D2)
+};
+
+static const struct mtk_parent aes_ufsfde_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4)
+};
+
+static const struct mtk_parent ufs_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D5)
+};
+
+static const struct mtk_parent aud_1_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	VOID_PARENT /* "vlp_apll1" is missing from this implementation */
+};
+
+static const struct mtk_parent aud_2_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	VOID_PARENT /* "vlp_apll2" is missing from this implementation */
+};
+
+static const struct mtk_parent adsp_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	VOID_PARENT /* "adsppll" is missing from this implementation */
+};
+
+static const struct mtk_parent adsp_uarthub_b_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D2)
+};
+
+static const struct mtk_parent dpmaif_main_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D5_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D5)
+};
+
+static const struct mtk_parent pwm_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D4_D8)
+};
+
+static const struct mtk_parent mcupm_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6_D2),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D2)
+};
+
+static const struct mtk_parent ipseast_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D3)
+};
+
+static const struct mtk_parent tl_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D2)
+};
+
+static const struct mtk_parent md_emi_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4)
+};
+
+static const struct mtk_parent sdf_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D4)
+};
+
+static const struct mtk_parent uarthub_b_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D4),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D2)
+};
+
+static const struct mtk_parent dpsw_cmp_26m_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20)
+};
+
+static const struct mtk_parent smapparents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D8)
+};
+
+static const struct mtk_parent ssr_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5)
+};
+
+static const struct mtk_parent ssr_kdf_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7)
+};
+
+static const struct mtk_parent ssr_rng_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2)
+};
+
+static const struct mtk_parent spu_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5)
+};
+
+static const struct mtk_parent dxcc_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D8),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2)
+};
+
+static const struct mtk_parent sflash_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D8),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D8)
+};
+
+#define MUX_CLR_SET_UPD(_id, _parents, _mux_ofs, _mux_set_ofs, _mux_clr_ofs,	\
+			_shift, _width,	_upd_ofs, _upd)				\
+	MUX_CLR_SET_UPD_FLAGS(_id, _parents, _mux_ofs, _mux_set_ofs,		\
+			      _mux_clr_ofs, _shift, _width, -1, _upd_ofs,	\
+			      _upd, CLK_MUX_SETCLR_UPD)
+
+#define MUX_GATE_CLR_SET_UPD(_id, _parents, _mux_ofs, _mux_set_ofs,		\
+			     _mux_clr_ofs, _shift, _width, _gate, _upd_ofs,	\
+			     _upd)						\
+	MUX_CLR_SET_UPD_FLAGS(_id, _parents, _mux_ofs, _mux_set_ofs,		\
+			      _mux_clr_ofs, _shift, _width, _gate,		\
+			      _upd_ofs, _upd, CLK_MUX_SETCLR_UPD)
+
+#define MUX_GATE_FENC_CLR_SET_UPD(_id, _parents, _mux_ofs, _mux_set_ofs,	\
+				  _mux_clr_ofs, _shift, _width, _gate,		\
+				  _upd_ofs, _upd, _fenc_sta_mon_ofs,		\
+				  _fenc_shift)					\
+	MUX_FENC_CLR_SET_UPD_FLAGS(_id, _parents, _mux_ofs, _mux_set_ofs,	\
+				   _mux_clr_ofs, _shift, _width, _gate,		\
+				   _upd_ofs, _upd, _fenc_sta_mon_ofs,		\
+				   _fenc_shift,					\
+				   CLK_MUX_SETCLR_UPD | CLK_MUX_FENC)
+
+#define MUX_GATE_HWV_FENC_CLR_SET_UPD(_id, _parents, _mux_ofs, _mux_set_ofs,	\
+				      _mux_clr_ofs, _hwv_sta_ofs, _hwv_set_ofs,	\
+				      _hwv_clr_ofs, _shift, _width, _gate,	\
+				      _upd_ofs, _upd, _fenc_ofs, _fenc_shift)	\
+	MUX_HWV_FENC_CLR_SET_UPD_FLAGS(_id, _parents, _mux_ofs, _mux_set_ofs,	\
+				       _mux_clr_ofs, _hwv_sta_ofs, _hwv_set_ofs,\
+				       _hwv_clr_ofs, _shift, _width, _gate,	\
+				       _upd_ofs, _upd, _fenc_ofs, _fenc_shift,	\
+				       CLK_MUX_HWV | CLK_MUX_FENC)
+
+static const struct mtk_composite top_muxes[] = {
+	/* CLK_CFG_0 */
+	MUX_CLR_SET_UPD(CLK_TOP_AXI, axi_parents,
+			CLK_CFG_0, CLK_CFG_0_SET, CLK_CFG_0_CLR,
+			0, 3, CLK_CFG_UPDATE,
+			TOP_MUX_AXI_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_MEM_SUB, mem_sub_parents,
+			CLK_CFG_0, CLK_CFG_0_SET, CLK_CFG_0_CLR,
+			8, 4, CLK_CFG_UPDATE,
+			TOP_MUX_MEM_SUB_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_IO_NOC, io_noc_parents,
+			CLK_CFG_0, CLK_CFG_0_SET, CLK_CFG_0_CLR,
+			16, 3, CLK_CFG_UPDATE,
+			TOP_MUX_IO_NOC_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_P_AXI, shared_axi_parents,
+			CLK_CFG_0, CLK_CFG_0_SET, CLK_CFG_0_CLR,
+			24, 3, CLK_CFG_UPDATE,
+			TOP_MUX_PERI_AXI_SHIFT),
+	/* CLK_CFG_1 */
+	MUX_CLR_SET_UPD(CLK_TOP_UFS_PEXTP0_AXI, shared_axi_parents,
+			CLK_CFG_1, CLK_CFG_1_SET, CLK_CFG_1_CLR,
+			0, 3, CLK_CFG_UPDATE,
+			TOP_MUX_UFS_PEXTP0_AXI_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_PEXTP1_USB_AXI, shared_axi_parents,
+			CLK_CFG_1, CLK_CFG_1_SET, CLK_CFG_1_CLR,
+			8, 3, CLK_CFG_UPDATE,
+			TOP_MUX_PEXTP1_USB_AXI_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_P_FMEM_SUB, shared_sub_parents,
+			CLK_CFG_1, CLK_CFG_1_SET, CLK_CFG_1_CLR,
+			16, 4, CLK_CFG_UPDATE,
+			TOP_MUX_PERI_FMEM_SUB_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_PEXPT0_MEM_SUB, shared_sub_parents,
+			CLK_CFG_1, CLK_CFG_1_SET, CLK_CFG_1_CLR,
+			24, 4, CLK_CFG_UPDATE,
+			TOP_MUX_UFS_PEXPT0_MEM_SUB_SHIFT),
+	/* CLK_CFG_2 */
+	MUX_CLR_SET_UPD(CLK_TOP_PEXTP1_USB_MEM_SUB, shared_sub_parents,
+			CLK_CFG_2, CLK_CFG_2_SET, CLK_CFG_2_CLR,
+			0, 4, CLK_CFG_UPDATE,
+			TOP_MUX_PEXTP1_USB_MEM_SUB_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_P_NOC, p_noc_parents,
+			CLK_CFG_2, CLK_CFG_2_SET, CLK_CFG_2_CLR,
+			8, 4, CLK_CFG_UPDATE,
+			TOP_MUX_PERI_NOC_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_EMI_N, emi_parents,
+			CLK_CFG_2, CLK_CFG_2_SET, CLK_CFG_2_CLR,
+			16, 3, CLK_CFG_UPDATE,
+			TOP_MUX_EMI_N_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_EMI_S, emi_parents,
+			CLK_CFG_2, CLK_CFG_2_SET, CLK_CFG_2_CLR,
+			24, 3, CLK_CFG_UPDATE,
+			TOP_MUX_EMI_S_SHIFT),
+	/* CLK_CFG_3 */
+	MUX_CLR_SET_UPD(CLK_TOP_AP2CONN_HOST, ap2conn_host_parents,
+			CLK_CFG_3, CLK_CFG_3_SET, CLK_CFG_3_CLR,
+			16, 1, CLK_CFG_UPDATE,
+			TOP_MUX_AP2CONN_HOST_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_ATB, atb_parents,
+			CLK_CFG_3, CLK_CFG_3_SET, CLK_CFG_3_CLR,
+			24, 2, CLK_CFG_UPDATE,
+			TOP_MUX_ATB_SHIFT),
+	/* CLK_CFG_4 */
+	MUX_CLR_SET_UPD(CLK_TOP_CIRQ, cirq_parents,
+			CLK_CFG_4, CLK_CFG_4_SET, CLK_CFG_4_CLR,
+			0, 2, CLK_CFG_UPDATE,
+			TOP_MUX_CIRQ_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_PBUS_156M, pbus_156m_parents,
+			CLK_CFG_4, CLK_CFG_4_SET, CLK_CFG_4_CLR,
+			8, 2, CLK_CFG_UPDATE,
+			TOP_MUX_PBUS_156M_SHIFT),
+	/* CLK_CFG_5 */
+	MUX_CLR_SET_UPD(CLK_TOP_EFUSE, efuse_parents,
+			CLK_CFG_5, CLK_CFG_5_SET, CLK_CFG_5_CLR,
+			0, 1, CLK_CFG_UPDATE,
+			TOP_MUX_EFUSE_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_MCL3GIC, mcu_l3gic_parents,
+			CLK_CFG_5, CLK_CFG_5_SET, CLK_CFG_5_CLR,
+			8, 2, CLK_CFG_UPDATE,
+			TOP_MUX_MCU_L3GIC_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_MCINFRA, mcu_infra_parents,
+			CLK_CFG_5, CLK_CFG_5_SET, CLK_CFG_5_CLR,
+			16, 3, CLK_CFG_UPDATE,
+			TOP_MUX_MCU_INFRA_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_DSP, dsp_parents,
+			CLK_CFG_5, CLK_CFG_5_SET, CLK_CFG_5_CLR,
+			24, 3, CLK_CFG_UPDATE,
+			TOP_MUX_DSP_SHIFT),
+	/* CLK_CFG_6 */
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_MFG_REF, mfg_ref_parents,
+				  CLK_CFG_6, CLK_CFG_6_SET, CLK_CFG_6_CLR,
+				  0, 1, 7, CLK_CFG_UPDATE,
+				  TOP_MUX_MFG_REF_SHIFT,
+				  CLK_FENC_STATUS_MON_0, 7),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_MFG_EB, mfg_eb_parents,
+			     CLK_CFG_6, CLK_CFG_6_SET, CLK_CFG_6_CLR,
+			     16, 2, 23, CLK_CFG_UPDATE,
+			     TOP_MUX_MFG_EB_SHIFT),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_TOP_UART, uart_parents,
+				      CLK_CFG_6, CLK_CFG_6_SET, CLK_CFG_6_CLR,
+				      HWV_CG_3_DONE, HWV_CG_3_SET, HWV_CG_3_CLR,
+				      24, 2, 31, CLK_CFG_UPDATE,
+				      TOP_MUX_UART_SHIFT,
+				      CLK_FENC_STATUS_MON_0, 4),
+	/* CLK_CFG_7 */
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_TOP_SPI0_BCLK, spi_b_parents,
+				      CLK_CFG_7, CLK_CFG_7_SET, CLK_CFG_7_CLR,
+				      HWV_CG_4_DONE, HWV_CG_4_SET, HWV_CG_4_CLR,
+				      0, 3, 7, CLK_CFG_UPDATE,
+				      TOP_MUX_SPI0_BCLK_SHIFT,
+				      CLK_FENC_STATUS_MON_0, 3),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_TOP_SPI1_BCLK, spi_b_parents,
+				      CLK_CFG_7, CLK_CFG_7_SET, CLK_CFG_7_CLR,
+				      HWV_CG_4_DONE, HWV_CG_4_SET, HWV_CG_4_CLR,
+				      8, 3, 15, CLK_CFG_UPDATE,
+				      TOP_MUX_SPI1_BCLK_SHIFT,
+				      CLK_FENC_STATUS_MON_0, 2),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_TOP_SPI2_BCLK, spi_b_parents,
+				      CLK_CFG_7, CLK_CFG_7_SET, CLK_CFG_7_CLR,
+				      HWV_CG_4_DONE, HWV_CG_4_SET, HWV_CG_4_CLR,
+				      16, 3, 23, CLK_CFG_UPDATE,
+				      TOP_MUX_SPI2_BCLK_SHIFT,
+				      CLK_FENC_STATUS_MON_0, 1),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_TOP_SPI3_BCLK, spi_b_parents,
+				      CLK_CFG_7, CLK_CFG_7_SET, CLK_CFG_7_CLR,
+				      HWV_CG_4_DONE, HWV_CG_4_SET, HWV_CG_4_CLR,
+				      24, 3, 31, CLK_CFG_UPDATE1,
+				      TOP_MUX_SPI3_BCLK_SHIFT,
+				      CLK_FENC_STATUS_MON_0, 0),
+	/* CLK_CFG_8 */
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_TOP_SPI4_BCLK, spi_b_parents,
+				      CLK_CFG_8, CLK_CFG_8_SET, CLK_CFG_8_CLR,
+				      HWV_CG_5_DONE, HWV_CG_5_SET, HWV_CG_5_CLR,
+				      0, 3, 7, CLK_CFG_UPDATE1,
+				      TOP_MUX_SPI4_BCLK_SHIFT,
+				      CLK_FENC_STATUS_MON_1, 31),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_TOP_SPI5_BCLK, spi_b_parents,
+				      CLK_CFG_8, CLK_CFG_8_SET, CLK_CFG_8_CLR,
+				      HWV_CG_5_DONE, HWV_CG_5_SET, HWV_CG_5_CLR,
+				      8, 3, 15, CLK_CFG_UPDATE1,
+				      TOP_MUX_SPI5_BCLK_SHIFT,
+				      CLK_FENC_STATUS_MON_1, 30),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_TOP_SPI6_BCLK, spi_b_parents,
+				      CLK_CFG_8, CLK_CFG_8_SET, CLK_CFG_8_CLR,
+				      HWV_CG_5_DONE, HWV_CG_5_SET, HWV_CG_5_CLR,
+				      16, 3, 23, CLK_CFG_UPDATE1,
+				      TOP_MUX_SPI6_BCLK_SHIFT,
+				      CLK_FENC_STATUS_MON_1, 29),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_TOP_SPI7_BCLK, spi_b_parents,
+				      CLK_CFG_8, CLK_CFG_8_SET, CLK_CFG_8_CLR,
+				      HWV_CG_5_DONE, HWV_CG_5_SET, HWV_CG_5_CLR,
+				      24, 3, 31, CLK_CFG_UPDATE1,
+				      TOP_MUX_SPI7_BCLK_SHIFT,
+				      CLK_FENC_STATUS_MON_1, 28),
+	/* CLK_CFG_9 */
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_MSDC30_1, msdc30_parents,
+				  CLK_CFG_9, CLK_CFG_9_SET, CLK_CFG_9_CLR,
+				  16, 3, 23, CLK_CFG_UPDATE1,
+				  TOP_MUX_MSDC30_1_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 25),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_MSDC30_2, msdc30_parents,
+				  CLK_CFG_9, CLK_CFG_9_SET, CLK_CFG_9_CLR,
+				  24, 3, 31, CLK_CFG_UPDATE1,
+				  TOP_MUX_MSDC30_2_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 24),
+	/* CLK_CFG_10 */
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_DISP_PWM, disp_pwm_parents,
+				  CLK_CFG_10, CLK_CFG_10_SET, CLK_CFG_10_CLR,
+				  0, 3, 7, CLK_CFG_UPDATE1,
+				  TOP_MUX_DISP_PWM_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 23),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_USB_TOP_1P, usb_1p_parents,
+				  CLK_CFG_10, CLK_CFG_10_SET, CLK_CFG_10_CLR,
+				  8, 1, 15, CLK_CFG_UPDATE1,
+				  TOP_MUX_USB_TOP_1P_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 22),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_USB_XHCI_1P, usb_1p_parents,
+				  CLK_CFG_10, CLK_CFG_10_SET, CLK_CFG_10_CLR,
+				  16, 1, 23, CLK_CFG_UPDATE1,
+				  TOP_MUX_SSUSB_XHCI_1P_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 21),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_USB_FMCNT_P1, usb_fmcnt_p1_parents,
+				  CLK_CFG_10, CLK_CFG_10_SET, CLK_CFG_10_CLR,
+				  24, 1, 31, CLK_CFG_UPDATE1,
+				  TOP_MUX_SSUSB_FMCNT_P1_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 20),
+	/* CLK_CFG_11 */
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_I2C_P, i2c_parents,
+				  CLK_CFG_11, CLK_CFG_11_SET, CLK_CFG_11_CLR,
+				  0, 3, 7, CLK_CFG_UPDATE1,
+				  TOP_MUX_I2C_PERI_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 19),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_I2C_EAST, i2c_parents,
+				  CLK_CFG_11, CLK_CFG_11_SET, CLK_CFG_11_CLR,
+				  8, 3, 15, CLK_CFG_UPDATE1,
+				  TOP_MUX_I2C_EAST_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 18),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_I2C_WEST, i2c_parents,
+				  CLK_CFG_11, CLK_CFG_11_SET, CLK_CFG_11_CLR,
+				  16, 3, 23, CLK_CFG_UPDATE1,
+				  TOP_MUX_I2C_WEST_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 17),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_TOP_I2C_NORTH, i2c_parents,
+				      CLK_CFG_11, CLK_CFG_11_SET, CLK_CFG_11_CLR,
+				      HWV_CG_6_DONE, HWV_CG_6_SET, HWV_CG_6_CLR,
+				      24, 3, 31, CLK_CFG_UPDATE1,
+				      TOP_MUX_I2C_NORTH_SHIFT,
+				      CLK_FENC_STATUS_MON_1, 16),
+	/* CLK_CFG_12 */
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_AES_UFSFDE, aes_ufsfde_parents,
+				  CLK_CFG_12, CLK_CFG_12_SET, CLK_CFG_12_CLR,
+				  0, 3, 7, CLK_CFG_UPDATE1,
+				  TOP_MUX_AES_UFSFDE_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 15),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_UFS, ufs_parents,
+				  CLK_CFG_12, CLK_CFG_12_SET, CLK_CFG_12_CLR,
+				  8, 3, 15, CLK_CFG_UPDATE1,
+				  TOP_MUX_UFS_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 14),
+	/* CLK_CFG_13 */
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_AUD_1, aud_1_parents,
+				  CLK_CFG_13, CLK_CFG_13_SET, CLK_CFG_13_CLR,
+				  0, 1, 7, CLK_CFG_UPDATE1,
+				  TOP_MUX_AUD_1_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 11),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_AUD_2, aud_2_parents,
+				  CLK_CFG_13, CLK_CFG_13_SET, CLK_CFG_13_CLR,
+				  8, 1, 15, CLK_CFG_UPDATE1,
+				  TOP_MUX_AUD_2_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 10),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_ADSP, adsp_parents,
+				  CLK_CFG_13, CLK_CFG_13_SET, CLK_CFG_13_CLR,
+				  16, 1, 23, CLK_CFG_UPDATE1,
+				  TOP_MUX_ADSP_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 9),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_ADSP_UARTHUB_B, adsp_uarthub_b_parents,
+			     CLK_CFG_13, CLK_CFG_13_SET, CLK_CFG_13_CLR,
+			     24, 2, 31, CLK_CFG_UPDATE1,
+			     TOP_MUX_ADSP_UARTHUB_B_SHIFT),
+	/* CLK_CFG_14 */
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_DPMAIF_MAIN, dpmaif_main_parents,
+				  CLK_CFG_14, CLK_CFG_14_SET, CLK_CFG_14_CLR,
+				  0, 4, 7, CLK_CFG_UPDATE1,
+				  TOP_MUX_DPMAIF_MAIN_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 7),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_PWM, pwm_parents,
+				  CLK_CFG_14, CLK_CFG_14_SET, CLK_CFG_14_CLR,
+				  8, 2, 15, CLK_CFG_UPDATE1,
+				  TOP_MUX_PWM_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 6),
+	MUX_CLR_SET_UPD(CLK_TOP_MCUPM, mcupm_parents,
+			CLK_CFG_14, CLK_CFG_14_SET, CLK_CFG_14_CLR,
+			16, 3, CLK_CFG_UPDATE1,
+			TOP_MUX_MCUPM_SHIFT),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_SFLASH, sflash_parents,
+				  CLK_CFG_14, CLK_CFG_14_SET, CLK_CFG_14_CLR,
+				  24, 2, 31, CLK_CFG_UPDATE1,
+				  TOP_MUX_SFLASH_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 4),
+	/* CLK_CFG_15 */
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_IPSEAST, ipseast_parents,
+				  CLK_CFG_15, CLK_CFG_15_SET, CLK_CFG_15_CLR,
+				  0, 3, 7, CLK_CFG_UPDATE1,
+				  TOP_MUX_IPSEAST_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 3),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_TL, tl_parents,
+				  CLK_CFG_15, CLK_CFG_15_SET, CLK_CFG_15_CLR,
+				  16, 2, 23, CLK_CFG_UPDATE2,
+				  TOP_MUX_TL_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 1),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_TL_P1, tl_parents,
+				  CLK_CFG_15, CLK_CFG_15_SET, CLK_CFG_15_CLR,
+				  24, 2, 31, CLK_CFG_UPDATE2,
+				  TOP_MUX_TL_P1_SHIFT,
+				  CLK_FENC_STATUS_MON_1, 0),
+	/* CLK_CFG_16 */
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_TOP_TL_P2, tl_parents,
+				  CLK_CFG_16, CLK_CFG_16_SET, CLK_CFG_16_CLR,
+				  0, 2, 7, CLK_CFG_UPDATE2,
+				  TOP_MUX_TL_P2_SHIFT,
+				  CLK_FENC_STATUS_MON_2, 31),
+	MUX_CLR_SET_UPD(CLK_TOP_EMI_INTERFACE_546, md_emi_parents,
+			CLK_CFG_16, CLK_CFG_16_SET, CLK_CFG_16_CLR,
+			8, 1, CLK_CFG_UPDATE2,
+			TOP_MUX_EMI_INTERFACE_546_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_SDF, sdf_parents,
+			CLK_CFG_16, CLK_CFG_16_SET, CLK_CFG_16_CLR,
+			16, 3, CLK_CFG_UPDATE2,
+			TOP_MUX_SDF_SHIFT),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_TOP_UARTHUB_BCLK, uarthub_b_parents,
+				      CLK_CFG_16, CLK_CFG_16_SET, CLK_CFG_16_CLR,
+				      HWV_CG_7_DONE, HWV_CG_7_SET, HWV_CG_7_CLR,
+				      24, 2, 31, CLK_CFG_UPDATE2,
+				      TOP_MUX_UARTHUB_BCLK_SHIFT,
+				      CLK_FENC_STATUS_MON_2, 28),
+	/* CLK_CFG_17 */
+	MUX_CLR_SET_UPD(CLK_TOP_DPSW_CMP_26M, dpsw_cmp_26m_parents,
+			CLK_CFG_17, CLK_CFG_17_SET, CLK_CFG_17_CLR,
+			0, 1, CLK_CFG_UPDATE2,
+			TOP_MUX_DPSW_CMP_26M_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_SMAP, smapparents,
+			CLK_CFG_17, CLK_CFG_17_SET, CLK_CFG_17_CLR,
+			8, 1, CLK_CFG_UPDATE2,
+			TOP_MUX_SMAPCK_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_SSR_PKA, ssr_parents,
+			CLK_CFG_17, CLK_CFG_17_SET, CLK_CFG_17_CLR,
+			16, 3, CLK_CFG_UPDATE2,
+			TOP_MUX_SSR_PKA_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_SSR_DMA, ssr_parents,
+			CLK_CFG_17, CLK_CFG_17_SET, CLK_CFG_17_CLR,
+			24, 3, CLK_CFG_UPDATE2,
+			TOP_MUX_SSR_DMA_SHIFT),
+	/* CLK_CFG_18 */
+	MUX_CLR_SET_UPD(CLK_TOP_SSR_KDF, ssr_kdf_parents,
+			CLK_CFG_18, CLK_CFG_18_SET, CLK_CFG_18_CLR,
+			0, 2, CLK_CFG_UPDATE2,
+			TOP_MUX_SSR_KDF_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_SSR_RNG, ssr_rng_parents,
+			CLK_CFG_18, CLK_CFG_18_SET, CLK_CFG_18_CLR,
+			8, 2, CLK_CFG_UPDATE2,
+			TOP_MUX_SSR_RNG_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_SPU0, spu_parents,
+			CLK_CFG_18, CLK_CFG_18_SET, CLK_CFG_18_CLR,
+			16, 3, CLK_CFG_UPDATE2,
+			TOP_MUX_SPU0_SHIFT),
+	MUX_CLR_SET_UPD(CLK_TOP_SPU1, spu_parents,
+			CLK_CFG_18, CLK_CFG_18_SET, CLK_CFG_18_CLR,
+			24, 3, CLK_CFG_UPDATE2,
+			TOP_MUX_SPU1_SHIFT),
+	/* CLK_CFG_19 */
+	MUX_CLR_SET_UPD(CLK_TOP_DXCC, dxcc_parents,
+			CLK_CFG_19, CLK_CFG_19_SET, CLK_CFG_19_CLR,
+			0, 2, CLK_CFG_UPDATE2,
+			TOP_MUX_DXCC_SHIFT),
+};
+
+static const int top_id_offs_map[] = {
+	[0 ... CLK_TOP_NR_CLK - 1] = -1,
+	/* Fixed dividers */
+	[CLK_TOP_MAINPLL_D3] = 0,
+	[CLK_TOP_MAINPLL_D4] = 1,
+	[CLK_TOP_MAINPLL_D4_D2] = 2,
+	[CLK_TOP_MAINPLL_D4_D4] = 3,
+	[CLK_TOP_MAINPLL_D4_D8] = 4,
+	[CLK_TOP_MAINPLL_D5] = 5,
+	[CLK_TOP_MAINPLL_D5_D2] = 6,
+	[CLK_TOP_MAINPLL_D5_D4] = 7,
+	[CLK_TOP_MAINPLL_D5_D8] = 8,
+	[CLK_TOP_MAINPLL_D6] = 9,
+	[CLK_TOP_MAINPLL_D6_D2] = 10,
+	[CLK_TOP_MAINPLL_D7] = 11,
+	[CLK_TOP_MAINPLL_D7_D2] = 12,
+	[CLK_TOP_MAINPLL_D7_D4] = 13,
+	[CLK_TOP_MAINPLL_D7_D8] = 14,
+	[CLK_TOP_MAINPLL_D9] = 15,
+	[CLK_TOP_UNIVPLL_D4] = 16,
+	[CLK_TOP_UNIVPLL_D4_D2] = 17,
+	[CLK_TOP_UNIVPLL_D4_D4] = 18,
+	[CLK_TOP_UNIVPLL_D4_D8] = 19,
+	[CLK_TOP_UNIVPLL_D5] = 20,
+	[CLK_TOP_UNIVPLL_D5_D2] = 21,
+	[CLK_TOP_UNIVPLL_D5_D4] = 22,
+	[CLK_TOP_UNIVPLL_D6] = 23,
+	[CLK_TOP_UNIVPLL_D6_D2] = 24,
+	[CLK_TOP_UNIVPLL_D6_D4] = 25,
+	[CLK_TOP_UNIVPLL_D6_D8] = 26,
+	[CLK_TOP_UNIVPLL_D6_D16] = 27,
+	[CLK_TOP_UNIVPLL_192M] = 28,
+	[CLK_TOP_UNIVPLL_192M_D4] = 29,
+	[CLK_TOP_UNIVPLL_192M_D8] = 30,
+	[CLK_TOP_UNIVPLL_192M_D16] = 31,
+	[CLK_TOP_UNIVPLL_192M_D32] = 32,
+	[CLK_TOP_UNIVPLL_192M_D10] = 33,
+	[CLK_TOP_MSDCPLL_D2] = 34,
+	[CLK_TOP_OSC_D2] = 35,
+	[CLK_TOP_OSC_D3] = 36,
+	[CLK_TOP_OSC_D4] = 37,
+	[CLK_TOP_OSC_D5] = 38,
+	[CLK_TOP_OSC_D7] = 39,
+	[CLK_TOP_OSC_D8] = 40,
+	[CLK_TOP_OSC_D10] = 41,
+	[CLK_TOP_OSC_D14] = 42,
+	[CLK_TOP_OSC_D20] = 43,
+	[CLK_TOP_OSC_D32] = 44,
+	[CLK_TOP_OSC_D40] = 45,
+	/* Muxes */
+	[CLK_TOP_AXI] = 46,
+	[CLK_TOP_MEM_SUB] = 47,
+	[CLK_TOP_IO_NOC] = 48,
+	[CLK_TOP_P_AXI] = 49,
+	[CLK_TOP_UFS_PEXTP0_AXI] = 50,
+	[CLK_TOP_PEXTP1_USB_AXI] = 51,
+	[CLK_TOP_P_FMEM_SUB] = 52,
+	[CLK_TOP_PEXPT0_MEM_SUB] = 53,
+	[CLK_TOP_PEXTP1_USB_MEM_SUB] = 54,
+	[CLK_TOP_P_NOC] = 55,
+	[CLK_TOP_EMI_N] = 56,
+	[CLK_TOP_EMI_S] = 57,
+	[CLK_TOP_AP2CONN_HOST] = 58,
+	[CLK_TOP_ATB] = 59,
+	[CLK_TOP_CIRQ] = 60,
+	[CLK_TOP_PBUS_156M] = 61,
+	[CLK_TOP_EFUSE] = 62,
+	[CLK_TOP_MCL3GIC] = 63,
+	[CLK_TOP_MCINFRA] = 64,
+	[CLK_TOP_DSP] = 65,
+	[CLK_TOP_MFG_REF] = 66,
+	[CLK_TOP_MFG_EB] = 67,
+	[CLK_TOP_UART] = 68,
+	[CLK_TOP_SPI0_BCLK] = 69,
+	[CLK_TOP_SPI1_BCLK] = 70,
+	[CLK_TOP_SPI2_BCLK] = 71,
+	[CLK_TOP_SPI3_BCLK] = 72,
+	[CLK_TOP_SPI4_BCLK] = 73,
+	[CLK_TOP_SPI5_BCLK] = 74,
+	[CLK_TOP_SPI6_BCLK] = 75,
+	[CLK_TOP_SPI7_BCLK] = 76,
+	[CLK_TOP_MSDC30_1] = 77,
+	[CLK_TOP_MSDC30_2] = 78,
+	[CLK_TOP_DISP_PWM] = 79,
+	[CLK_TOP_USB_TOP_1P] = 80,
+	[CLK_TOP_USB_XHCI_1P] = 81,
+	[CLK_TOP_USB_FMCNT_P1] = 82,
+	[CLK_TOP_I2C_P] = 83,
+	[CLK_TOP_I2C_EAST] = 84,
+	[CLK_TOP_I2C_WEST] = 85,
+	[CLK_TOP_I2C_NORTH] = 86,
+	[CLK_TOP_AES_UFSFDE] = 87,
+	[CLK_TOP_UFS] = 88,
+	[CLK_TOP_AUD_1] = 89,
+	[CLK_TOP_AUD_2] = 90,
+	[CLK_TOP_ADSP] = 91,
+	[CLK_TOP_ADSP_UARTHUB_B] = 92,
+	[CLK_TOP_DPMAIF_MAIN] = 93,
+	[CLK_TOP_PWM] = 94,
+	[CLK_TOP_MCUPM] = 95,
+	[CLK_TOP_SFLASH] = 96,
+	[CLK_TOP_IPSEAST] = 97,
+	[CLK_TOP_TL] = 98,
+	[CLK_TOP_TL_P1] = 99,
+	[CLK_TOP_TL_P2] = 100,
+	[CLK_TOP_EMI_INTERFACE_546] = 101,
+	[CLK_TOP_SDF] = 102,
+	[CLK_TOP_UARTHUB_BCLK] = 103,
+	[CLK_TOP_DPSW_CMP_26M] = 104,
+	[CLK_TOP_SMAP] = 105,
+	[CLK_TOP_SSR_PKA] = 106,
+	[CLK_TOP_SSR_DMA] = 107,
+	[CLK_TOP_SSR_KDF] = 108,
+	[CLK_TOP_SSR_RNG] = 109,
+	[CLK_TOP_SPU0] = 110,
+	[CLK_TOP_SPU1] = 111,
+	[CLK_TOP_DXCC] = 112,
+};
+
+static const struct mtk_clk_tree mt8196_top_clk_tree = {
+	.ext_clk_rates = ext_clock_rates,
+	.num_ext_clks = ARRAY_SIZE(ext_clock_rates),
+	.id_offs_map = top_id_offs_map,
+	.id_offs_map_size = ARRAY_SIZE(top_id_offs_map),
+	.muxes_offs = top_id_offs_map[CLK_TOP_AXI],
+	.fdivs = top_fixed_divs,
+	.muxes = top_muxes,
+	.num_fdivs = ARRAY_SIZE(top_fixed_divs),
+	.num_muxes = ARRAY_SIZE(top_muxes),
+	.type = MTK_CLK_TREE_TOPCKGEN,
+};
+
+/*
+ * VLPCKGEN clocks
+ */
+
+/* MUX SEL REG */
+#define VLP_CLK_CFG_UPDATE		0x0004
+#define VLP_CLK_CFG_UPDATE1		0x0008
+#define VLP_CLK_CFG_0			0x0010
+#define VLP_CLK_CFG_0_SET		0x0014
+#define VLP_CLK_CFG_0_CLR		0x0018
+#define VLP_CLK_CFG_1			0x0020
+#define VLP_CLK_CFG_1_SET		0x0024
+#define VLP_CLK_CFG_1_CLR		0x0028
+#define VLP_CLK_CFG_2			0x0030
+#define VLP_CLK_CFG_2_SET		0x0034
+#define VLP_CLK_CFG_2_CLR		0x0038
+#define VLP_CLK_CFG_3			0x0040
+#define VLP_CLK_CFG_3_SET		0x0044
+#define VLP_CLK_CFG_3_CLR		0x0048
+#define VLP_CLK_CFG_4			0x0050
+#define VLP_CLK_CFG_4_SET		0x0054
+#define VLP_CLK_CFG_4_CLR		0x0058
+#define VLP_CLK_CFG_5			0x0060
+#define VLP_CLK_CFG_5_SET		0x0064
+#define VLP_CLK_CFG_5_CLR		0x0068
+#define VLP_CLK_CFG_6			0x0070
+#define VLP_CLK_CFG_6_SET		0x0074
+#define VLP_CLK_CFG_6_CLR		0x0078
+#define VLP_CLK_CFG_7			0x0080
+#define VLP_CLK_CFG_7_SET		0x0084
+#define VLP_CLK_CFG_7_CLR		0x0088
+#define VLP_CLK_CFG_8			0x0090
+#define VLP_CLK_CFG_8_SET		0x0094
+#define VLP_CLK_CFG_8_CLR		0x0098
+#define VLP_CLK_CFG_9			0x00a0
+#define VLP_CLK_CFG_9_SET		0x00a4
+#define VLP_CLK_CFG_9_CLR		0x00a8
+#define VLP_CLK_CFG_10			0x00b0
+#define VLP_CLK_CFG_10_SET		0x00b4
+#define VLP_CLK_CFG_10_CLR		0x00b8
+#define VLP_OCIC_FENC_STATUS_MON_0	0x039c
+#define VLP_OCIC_FENC_STATUS_MON_1	0x03a0
+
+/* MUX SHIFT */
+#define TOP_MUX_SCP_SHIFT			0
+#define TOP_MUX_SCP_SPI_SHIFT			1
+#define TOP_MUX_SCP_IIC_SHIFT			2
+#define TOP_MUX_SCP_IIC_HS_SHIFT		3
+#define TOP_MUX_PWRAP_ULPOSC_SHIFT		4
+#define TOP_MUX_SPMI_M_TIA_32K_SHIFT		5
+#define TOP_MUX_APXGPT_26M_B_SHIFT		6
+#define TOP_MUX_DPSW_SHIFT			7
+#define TOP_MUX_DPSW_CENTRAL_SHIFT		8
+#define TOP_MUX_SPMI_M_MST_SHIFT		9
+#define TOP_MUX_DVFSRC_SHIFT			10
+#define TOP_MUX_PWM_VLP_SHIFT			11
+#define TOP_MUX_AXI_VLP_SHIFT			12
+#define TOP_MUX_SYSTIMER_26M_SHIFT		13
+#define TOP_MUX_SSPM_SHIFT			14
+#define TOP_MUX_SRCK_SHIFT			15
+#define TOP_MUX_CAMTG0_SHIFT			16
+#define TOP_MUX_CAMTG1_SHIFT			17
+#define TOP_MUX_CAMTG2_SHIFT			18
+#define TOP_MUX_CAMTG3_SHIFT			19
+#define TOP_MUX_CAMTG4_SHIFT			20
+#define TOP_MUX_CAMTG5_SHIFT			21
+#define TOP_MUX_CAMTG6_SHIFT			22
+#define TOP_MUX_CAMTG7_SHIFT			23
+#define TOP_MUX_SSPM_26M_SHIFT			25
+#define TOP_MUX_ULPOSC_SSPM_SHIFT		26
+#define TOP_MUX_VLP_PBUS_26M_SHIFT		27
+#define TOP_MUX_DEBUG_ERR_FLAG_VLP_26M_SHIFT	28
+#define TOP_MUX_DPMSRDMA_SHIFT			29
+#define TOP_MUX_VLP_PBUS_156M_SHIFT		30
+#define TOP_MUX_SPM_SHIFT			0
+#define TOP_MUX_MMINFRA_VLP_SHIFT		1
+#define TOP_MUX_USB_TOP_SHIFT			2
+#define TOP_MUX_SSUSB_XHCI_SHIFT		3
+#define TOP_MUX_NOC_VLP_SHIFT			4
+#define TOP_MUX_AUDIO_H_SHIFT			5
+#define TOP_MUX_AUD_ENGEN1_SHIFT		6
+#define TOP_MUX_AUD_ENGEN2_SHIFT		7
+#define TOP_MUX_AUD_INTBUS_SHIFT		8
+#define TOP_MUX_SPU_VLP_26M_SHIFT		9
+#define TOP_MUX_SPU0_VLP_SHIFT			10
+#define TOP_MUX_SPU1_VLP_SHIFT			11
+
+/* HW Voter REG */
+#define HWV_CG_9_SET	0x0048
+#define HWV_CG_9_CLR	0x004c
+#define HWV_CG_9_DONE	0x2c24
+#define HWV_CG_10_SET	0x0050
+#define HWV_CG_10_CLR	0x0054
+#define HWV_CG_10_DONE	0x2c28
+
+static const struct mtk_parent vlp_scp_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D3),
+	VOID_PARENT /* "vlp_apll1" is missing from this implementation */
+};
+
+static const struct mtk_parent vlp_scp_spi_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D2)
+};
+
+static const struct mtk_parent vlp_scp_iic_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D2)
+};
+
+static const struct mtk_parent vlp_scp_iic_hs_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7)
+};
+
+static const struct mtk_parent vlp_pwrap_ulposc_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_OSC_D14),
+	TOP_PARENT(CLK_TOP_OSC_D10)
+};
+
+static const struct mtk_parent vlp_spmi_32k_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	EXT_PARENT(CLK_PAD_CLK32K),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_OSC_D14),
+	TOP_PARENT(CLK_TOP_OSC_D10)
+};
+
+static const struct mtk_parent vlp_apxgpt_26m_b_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20)
+};
+
+static const struct mtk_parent vlp_dpsw_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D10),
+	TOP_PARENT(CLK_TOP_OSC_D7),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D4)
+};
+
+static const struct mtk_parent vlp_dpsw_central_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D10),
+	TOP_PARENT(CLK_TOP_OSC_D7),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D4)
+};
+
+static const struct mtk_parent vlp_spmi_m_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_OSC_D14),
+	TOP_PARENT(CLK_TOP_OSC_D10)
+};
+
+static const struct mtk_parent vlp_dvfsrc_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20)
+};
+
+static const struct mtk_parent vlp_pwm_vlp_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	EXT_PARENT(CLK_PAD_CLK32K),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_OSC_D8),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D8)
+};
+
+static const struct mtk_parent vlp_axi_vlp_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D4),
+	TOP_PARENT(CLK_TOP_OSC_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D2)
+};
+
+static const struct mtk_parent vlp_systimer_26m_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20)
+};
+
+static const struct mtk_parent vlp_sspm_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5_D2),
+	TOP_PARENT(CLK_TOP_OSC_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6)
+};
+
+static const struct mtk_parent vlp_srck_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20)
+};
+
+static const struct mtk_parent vlp_camtg0_1_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_UNIVPLL_192M_D32),
+	TOP_PARENT(CLK_TOP_UNIVPLL_192M_D16),
+	EXT_PARENT(CLK_PAD_CLK13M),
+	TOP_PARENT(CLK_TOP_OSC_D40),
+	TOP_PARENT(CLK_TOP_OSC_D32),
+	TOP_PARENT(CLK_TOP_UNIVPLL_192M_D10),
+	TOP_PARENT(CLK_TOP_UNIVPLL_192M_D8),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D16),
+	EXT_PARENT(CLK_PAD_ULPOSC3),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	VOID_PARENT, /* "ck2_tvdpll1_d16" is missing from this implementation */
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D8)
+};
+
+static const struct mtk_parent vlp_camtg2_7_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_UNIVPLL_192M_D32),
+	TOP_PARENT(CLK_TOP_UNIVPLL_192M_D16),
+	EXT_PARENT(CLK_PAD_CLK13M),
+	TOP_PARENT(CLK_TOP_OSC_D40),
+	TOP_PARENT(CLK_TOP_OSC_D32),
+	TOP_PARENT(CLK_TOP_UNIVPLL_192M_D10),
+	TOP_PARENT(CLK_TOP_UNIVPLL_192M_D8),
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D16),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	VOID_PARENT, /* "ck2_tvdpll1_d16" is missing from this implementation */
+	TOP_PARENT(CLK_TOP_UNIVPLL_D6_D8)
+};
+
+static const struct mtk_parent vlp_sspm_26m_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20)
+};
+
+static const struct mtk_parent vlp_ulposc_sspm_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2)
+};
+
+static const struct mtk_parent vlp_vlp_pbus_26m_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20)
+};
+
+static const struct mtk_parent vlp_debug_err_flag_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20)
+};
+
+static const struct mtk_parent vlp_dpmsrdma_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D2)
+};
+
+static const struct mtk_parent vlp_vlp_pbus_156m_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7)
+};
+
+static const struct mtk_parent vlp_spm_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D4)
+};
+
+static const struct mtk_parent vlp_mminfra_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D3)
+};
+
+static const struct mtk_parent vlp_usb_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_MAINPLL_D9)
+};
+
+static const struct mtk_parent vlp_noc_vlp_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_MAINPLL_D9)
+};
+
+static const struct mtk_parent vlp_audio_h_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M), /* "vlp_clk26m" is only a 1:1 fixed factor for "clk26m" */
+	VOID_PARENT, /* "vlp_apll1" is missing from this implementation */
+	VOID_PARENT /* "vlp_apll2" is missing from this implementation */
+};
+
+static const struct mtk_parent vlp_aud_engen1_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M), /* "vlp_clk26m" is only a 1:1 fixed factor for "clk26m" */
+	VOID_PARENT, /* "apll1_d8" is missing from this implementation */
+	VOID_PARENT /* "apll1_d4" is missing from this implementation */
+};
+
+static const struct mtk_parent vlp_aud_engen2_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M), /* "vlp_clk26m" is only a 1:1 fixed factor for "clk26m" */
+	VOID_PARENT, /* "apll2_d8" is missing from this implementation */
+	VOID_PARENT /* "apll2_d4" is missing from this implementation */
+};
+
+static const struct mtk_parent vlp_aud_intbus_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M), /* "vlp_clk26m" is only a 1:1 fixed factor for "clk26m" */
+	TOP_PARENT(CLK_TOP_MAINPLL_D7_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4)
+};
+
+static const struct mtk_parent vlp_spvlp_26m_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20)
+};
+
+static const struct mtk_parent vlp_spu0_vlp_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5)
+};
+
+static const struct mtk_parent vlp_spu1_vlp_parents[] = {
+	EXT_PARENT(CLK_PAD_CLK26M),
+	TOP_PARENT(CLK_TOP_OSC_D20),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D4),
+	TOP_PARENT(CLK_TOP_MAINPLL_D4_D2),
+	TOP_PARENT(CLK_TOP_MAINPLL_D7),
+	TOP_PARENT(CLK_TOP_MAINPLL_D6),
+	TOP_PARENT(CLK_TOP_MAINPLL_D5)
+};
+
+static const struct mtk_composite vlp_muxes[] = {
+	/* VLP_CLK_CFG_0 */
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_VLP_SCP, vlp_scp_parents,
+				  VLP_CLK_CFG_0, VLP_CLK_CFG_0_SET, VLP_CLK_CFG_0_CLR,
+				  0, 3, 7, VLP_CLK_CFG_UPDATE,
+				  TOP_MUX_SCP_SHIFT,
+				  VLP_OCIC_FENC_STATUS_MON_0, 31),
+	MUX_CLR_SET_UPD(CLK_VLP_SCP_SPI, vlp_scp_spi_parents,
+			VLP_CLK_CFG_0, VLP_CLK_CFG_0_SET, VLP_CLK_CFG_0_CLR,
+			8, 2, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_SCP_SPI_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_SCP_IIC, vlp_scp_iic_parents,
+			VLP_CLK_CFG_0, VLP_CLK_CFG_0_SET, VLP_CLK_CFG_0_CLR,
+			16, 2, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_SCP_IIC_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_SCP_IIC_HS, vlp_scp_iic_hs_parents,
+			VLP_CLK_CFG_0, VLP_CLK_CFG_0_SET, VLP_CLK_CFG_0_CLR,
+			24, 3, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_SCP_IIC_HS_SHIFT),
+	/* VLP_CLK_CFG_1 */
+	MUX_CLR_SET_UPD(CLK_VLP_PWRAP_ULPOSC, vlp_pwrap_ulposc_parents,
+			VLP_CLK_CFG_1, VLP_CLK_CFG_1_SET, VLP_CLK_CFG_1_CLR,
+			0, 2, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_PWRAP_ULPOSC_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_SPMI_M_TIA_32K, vlp_spmi_32k_parents,
+			VLP_CLK_CFG_1, VLP_CLK_CFG_1_SET, VLP_CLK_CFG_1_CLR,
+			8, 3, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_SPMI_M_TIA_32K_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_APXGPT_26M_B, vlp_apxgpt_26m_b_parents,
+			VLP_CLK_CFG_1, VLP_CLK_CFG_1_SET, VLP_CLK_CFG_1_CLR,
+			16, 1, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_APXGPT_26M_B_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_DPSW, vlp_dpsw_parents,
+			VLP_CLK_CFG_1, VLP_CLK_CFG_1_SET, VLP_CLK_CFG_1_CLR,
+			24, 2, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_DPSW_SHIFT),
+	/* VLP_CLK_CFG_2 */
+	MUX_CLR_SET_UPD(CLK_VLP_DPSW_CENTRAL, vlp_dpsw_central_parents,
+			VLP_CLK_CFG_2, VLP_CLK_CFG_2_SET, VLP_CLK_CFG_2_CLR,
+			0, 2, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_DPSW_CENTRAL_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_SPMI_M_MST, vlp_spmi_m_parents,
+			VLP_CLK_CFG_2, VLP_CLK_CFG_2_SET, VLP_CLK_CFG_2_CLR,
+			8, 2, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_SPMI_M_MST_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_DVFSRC, vlp_dvfsrc_parents,
+			VLP_CLK_CFG_2, VLP_CLK_CFG_2_SET, VLP_CLK_CFG_2_CLR,
+			16, 1, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_DVFSRC_SHIFT),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_VLP_PWM_VLP, vlp_pwm_vlp_parents,
+				  VLP_CLK_CFG_2, VLP_CLK_CFG_2_SET, VLP_CLK_CFG_2_CLR,
+				  24, 3, 31, VLP_CLK_CFG_UPDATE,
+				  TOP_MUX_PWM_VLP_SHIFT,
+				  VLP_OCIC_FENC_STATUS_MON_0, 20),
+	/* VLP_CLK_CFG_3 */
+	MUX_CLR_SET_UPD(CLK_VLP_AXI_VLP, vlp_axi_vlp_parents,
+			VLP_CLK_CFG_3, VLP_CLK_CFG_3_SET, VLP_CLK_CFG_3_CLR,
+			0, 3, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_AXI_VLP_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_SYSTIMER_26M, vlp_systimer_26m_parents,
+			VLP_CLK_CFG_3, VLP_CLK_CFG_3_SET, VLP_CLK_CFG_3_CLR,
+			8, 1, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_SYSTIMER_26M_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_SSPM, vlp_sspm_parents,
+			VLP_CLK_CFG_3, VLP_CLK_CFG_3_SET, VLP_CLK_CFG_3_CLR,
+			16, 3, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_SSPM_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_SRCK, vlp_srck_parents,
+			VLP_CLK_CFG_3, VLP_CLK_CFG_3_SET, VLP_CLK_CFG_3_CLR,
+			24, 1, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_SRCK_SHIFT),
+	/* VLP_CLK_CFG_4 */
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_VLP_CAMTG0, vlp_camtg0_1_parents,
+				      VLP_CLK_CFG_4, VLP_CLK_CFG_4_SET, VLP_CLK_CFG_4_CLR,
+				      HWV_CG_9_DONE, HWV_CG_9_SET, HWV_CG_9_CLR,
+				      0, 4, 7, VLP_CLK_CFG_UPDATE,
+				      TOP_MUX_CAMTG0_SHIFT,
+				      VLP_OCIC_FENC_STATUS_MON_0, 15),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_VLP_CAMTG1, vlp_camtg0_1_parents,
+				      VLP_CLK_CFG_4, VLP_CLK_CFG_4_SET, VLP_CLK_CFG_4_CLR,
+				      HWV_CG_9_DONE, HWV_CG_9_SET, HWV_CG_9_CLR,
+				      8, 4, 15, VLP_CLK_CFG_UPDATE,
+				      TOP_MUX_CAMTG1_SHIFT,
+				      VLP_OCIC_FENC_STATUS_MON_0, 14),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_VLP_CAMTG2, vlp_camtg2_7_parents,
+				      VLP_CLK_CFG_4, VLP_CLK_CFG_4_SET, VLP_CLK_CFG_4_CLR,
+				      HWV_CG_9_DONE, HWV_CG_9_SET, HWV_CG_9_CLR,
+				      16, 4, 23, VLP_CLK_CFG_UPDATE,
+				      TOP_MUX_CAMTG2_SHIFT,
+				      VLP_OCIC_FENC_STATUS_MON_0, 13),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_VLP_CAMTG3, vlp_camtg2_7_parents,
+				      VLP_CLK_CFG_4, VLP_CLK_CFG_4_SET, VLP_CLK_CFG_4_CLR,
+				      HWV_CG_9_DONE, HWV_CG_9_SET, HWV_CG_9_CLR,
+				      24, 4, 31, VLP_CLK_CFG_UPDATE,
+				      TOP_MUX_CAMTG3_SHIFT,
+				      VLP_OCIC_FENC_STATUS_MON_0, 12),
+	/* VLP_CLK_CFG_5 */
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_VLP_CAMTG4, vlp_camtg2_7_parents,
+				      VLP_CLK_CFG_5, VLP_CLK_CFG_5_SET, VLP_CLK_CFG_5_CLR,
+				      HWV_CG_10_DONE, HWV_CG_10_SET, HWV_CG_10_CLR,
+				      0, 4, 7, VLP_CLK_CFG_UPDATE,
+				      TOP_MUX_CAMTG4_SHIFT,
+				      VLP_OCIC_FENC_STATUS_MON_0, 11),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_VLP_CAMTG5, vlp_camtg2_7_parents,
+				      VLP_CLK_CFG_5, VLP_CLK_CFG_5_SET, VLP_CLK_CFG_5_CLR,
+				      HWV_CG_10_DONE, HWV_CG_10_SET, HWV_CG_10_CLR,
+				      8, 4, 15, VLP_CLK_CFG_UPDATE,
+				      TOP_MUX_CAMTG5_SHIFT,
+				      VLP_OCIC_FENC_STATUS_MON_0, 10),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_VLP_CAMTG6, vlp_camtg2_7_parents,
+				      VLP_CLK_CFG_5, VLP_CLK_CFG_5_SET, VLP_CLK_CFG_5_CLR,
+				      HWV_CG_10_DONE, HWV_CG_10_SET, HWV_CG_10_CLR,
+				      16, 4, 23, VLP_CLK_CFG_UPDATE,
+				      TOP_MUX_CAMTG6_SHIFT,
+				      VLP_OCIC_FENC_STATUS_MON_0, 9),
+	MUX_GATE_HWV_FENC_CLR_SET_UPD(CLK_VLP_CAMTG7, vlp_camtg2_7_parents,
+				      VLP_CLK_CFG_5, VLP_CLK_CFG_5_SET, VLP_CLK_CFG_5_CLR,
+				      HWV_CG_10_DONE, HWV_CG_10_SET, HWV_CG_10_CLR,
+				      24, 4, 31, VLP_CLK_CFG_UPDATE,
+				      TOP_MUX_CAMTG7_SHIFT,
+				      VLP_OCIC_FENC_STATUS_MON_0, 8),
+	/* VLP_CLK_CFG_6 */
+	MUX_CLR_SET_UPD(CLK_VLP_SSPM_26M, vlp_sspm_26m_parents,
+			VLP_CLK_CFG_6, VLP_CLK_CFG_6_SET, VLP_CLK_CFG_6_CLR,
+			8, 1, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_SSPM_26M_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_ULPOSC_SSPM, vlp_ulposc_sspm_parents,
+			VLP_CLK_CFG_6, VLP_CLK_CFG_6_SET, VLP_CLK_CFG_6_CLR,
+			16, 2, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_ULPOSC_SSPM_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_VLP_PBUS_26M, vlp_vlp_pbus_26m_parents,
+			VLP_CLK_CFG_6, VLP_CLK_CFG_6_SET, VLP_CLK_CFG_6_CLR,
+			24, 1, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_VLP_PBUS_26M_SHIFT),
+	/* VLP_CLK_CFG_7 */
+	MUX_CLR_SET_UPD(CLK_VLP_DEBUG_ERR_FLAG, vlp_debug_err_flag_parents,
+			VLP_CLK_CFG_7, VLP_CLK_CFG_7_SET, VLP_CLK_CFG_7_CLR,
+			0, 1, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_DEBUG_ERR_FLAG_VLP_26M_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_DPMSRDMA, vlp_dpmsrdma_parents,
+			VLP_CLK_CFG_7, VLP_CLK_CFG_7_SET, VLP_CLK_CFG_7_CLR,
+			8, 1, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_DPMSRDMA_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_VLP_PBUS_156M, vlp_vlp_pbus_156m_parents,
+			VLP_CLK_CFG_7, VLP_CLK_CFG_7_SET, VLP_CLK_CFG_7_CLR,
+			16, 2, VLP_CLK_CFG_UPDATE,
+			TOP_MUX_VLP_PBUS_156M_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_SPM, vlp_spm_parents,
+			VLP_CLK_CFG_7, VLP_CLK_CFG_7_SET, VLP_CLK_CFG_7_CLR,
+			24, 1, VLP_CLK_CFG_UPDATE1,
+			TOP_MUX_SPM_SHIFT),
+	/* VLP_CLK_CFG_8 */
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_VLP_MMINFRA, vlp_mminfra_parents,
+				  VLP_CLK_CFG_8, VLP_CLK_CFG_8_SET, VLP_CLK_CFG_8_CLR,
+				  0, 2, 7, VLP_CLK_CFG_UPDATE1,
+				  TOP_MUX_MMINFRA_VLP_SHIFT,
+				  VLP_OCIC_FENC_STATUS_MON_1, 31),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_VLP_USB_TOP, vlp_usb_parents,
+				  VLP_CLK_CFG_8, VLP_CLK_CFG_8_SET, VLP_CLK_CFG_8_CLR,
+				  8, 1, 15, VLP_CLK_CFG_UPDATE1,
+				  TOP_MUX_USB_TOP_SHIFT,
+				  VLP_OCIC_FENC_STATUS_MON_1, 30),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_VLP_USB_XHCI, vlp_usb_parents,
+				  VLP_CLK_CFG_8, VLP_CLK_CFG_8_SET, VLP_CLK_CFG_8_CLR,
+				  16, 1, 23, VLP_CLK_CFG_UPDATE1,
+				  TOP_MUX_SSUSB_XHCI_SHIFT,
+				  VLP_OCIC_FENC_STATUS_MON_1, 29),
+	MUX_CLR_SET_UPD(CLK_VLP_NOC_VLP, vlp_noc_vlp_parents,
+			VLP_CLK_CFG_8, VLP_CLK_CFG_8_SET, VLP_CLK_CFG_8_CLR,
+			24, 2, VLP_CLK_CFG_UPDATE1,
+			TOP_MUX_NOC_VLP_SHIFT),
+	/* VLP_CLK_CFG_9 */
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_VLP_AUDIO_H, vlp_audio_h_parents,
+				  VLP_CLK_CFG_9, VLP_CLK_CFG_9_SET, VLP_CLK_CFG_9_CLR,
+				  0, 2, 7, VLP_CLK_CFG_UPDATE1,
+				  TOP_MUX_AUDIO_H_SHIFT,
+				  VLP_OCIC_FENC_STATUS_MON_1, 27),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_VLP_AUD_ENGEN1, vlp_aud_engen1_parents,
+				  VLP_CLK_CFG_9, VLP_CLK_CFG_9_SET, VLP_CLK_CFG_9_CLR,
+				  8, 2, 15, VLP_CLK_CFG_UPDATE1,
+				  TOP_MUX_AUD_ENGEN1_SHIFT,
+				  VLP_OCIC_FENC_STATUS_MON_1, 26),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_VLP_AUD_ENGEN2, vlp_aud_engen2_parents,
+				  VLP_CLK_CFG_9, VLP_CLK_CFG_9_SET, VLP_CLK_CFG_9_CLR,
+				  16, 2, 23, VLP_CLK_CFG_UPDATE1,
+				  TOP_MUX_AUD_ENGEN2_SHIFT,
+				  VLP_OCIC_FENC_STATUS_MON_1, 25),
+	MUX_GATE_FENC_CLR_SET_UPD(CLK_VLP_AUD_INTBUS, vlp_aud_intbus_parents,
+				  VLP_CLK_CFG_9, VLP_CLK_CFG_9_SET, VLP_CLK_CFG_9_CLR,
+				  24, 2, 31, VLP_CLK_CFG_UPDATE1,
+				  TOP_MUX_AUD_INTBUS_SHIFT,
+				  VLP_OCIC_FENC_STATUS_MON_1, 24),
+	/* VLP_CLK_CFG_10 */
+	MUX_CLR_SET_UPD(CLK_VLP_SPVLP_26M, vlp_spvlp_26m_parents,
+			VLP_CLK_CFG_10, VLP_CLK_CFG_10_SET, VLP_CLK_CFG_10_CLR,
+			0, 1, VLP_CLK_CFG_UPDATE1,
+			TOP_MUX_SPU_VLP_26M_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_SPU0_VLP, vlp_spu0_vlp_parents,
+			VLP_CLK_CFG_10, VLP_CLK_CFG_10_SET, VLP_CLK_CFG_10_CLR,
+			8, 3, VLP_CLK_CFG_UPDATE1,
+			TOP_MUX_SPU0_VLP_SHIFT),
+	MUX_CLR_SET_UPD(CLK_VLP_SPU1_VLP, vlp_spu1_vlp_parents,
+			VLP_CLK_CFG_10, VLP_CLK_CFG_10_SET, VLP_CLK_CFG_10_CLR,
+			16, 3, VLP_CLK_CFG_UPDATE1,
+			TOP_MUX_SPU1_VLP_SHIFT),
+};
+
+static const struct mtk_clk_tree mt8196_vlp_clk_tree = {
+	.ext_clk_rates = ext_clock_rates,
+	.num_ext_clks = ARRAY_SIZE(ext_clock_rates),
+	.muxes_offs = CLK_VLP_SCP,
+	.muxes = vlp_muxes,
+	.num_muxes = ARRAY_SIZE(vlp_muxes),
+/* Revisit: to be changed to MTK_CLK_TREE_VLP_CK once implemented */
+	.type = MTK_CLK_TREE_INFRASYS,
+};
+
+/*
+ * PERICFG_AO gates
+ */
+
+static const struct mtk_gate_regs peri_ao0_cg_regs = {
+	.set_ofs = 0x24,
+	.clr_ofs = 0x28,
+	.sta_ofs = 0x10,
+};
+
+static const struct mtk_gate_regs peri_ao1_cg_regs = {
+	.set_ofs = 0x2c,
+	.clr_ofs = 0x30,
+	.sta_ofs = 0x14,
+};
+
+static const struct mtk_gate_regs peri_ao1_hwv_regs = {
+	.set_ofs = 0x8,
+	.clr_ofs = 0xc,
+	.sta_ofs = 0x2c04,
+};
+
+static const struct mtk_gate_regs peri_ao2_cg_regs = {
+	.set_ofs = 0x34,
+	.clr_ofs = 0x38,
+	.sta_ofs = 0x18,
+};
+
+/* All AO0 gates' parents are TOPCKGEN clocks */
+#define GATE_PERI_AO0(_id, _parent, _shift) {			\
+		.id = _id,					\
+		.parent = _parent,				\
+		.regs = &peri_ao0_cg_regs,			\
+		.shift = _shift,				\
+		.flags = CLK_GATE_SETCLR | CLK_PARENT_TOPCKGEN,	\
+	}
+
+/* AO1 gates for which the parent is a TOPCKGEN clock */
+#define GATE_PERI_AO1(_id, _parent, _shift) {			\
+		.id = _id,					\
+		.parent = _parent,				\
+		.regs = &peri_ao1_cg_regs,			\
+		.shift = _shift,				\
+		.flags = CLK_GATE_SETCLR | CLK_PARENT_TOPCKGEN,	\
+	}
+
+/* AO1 gates going through the HW voter */
+#define GATE_HWV_PERI_AO1(_id, _parent, _shift) {		\
+		.id = _id,					\
+		.parent = _parent,				\
+		.regs = &peri_ao1_cg_regs,			\
+		.hwv_regs = &peri_ao1_hwv_regs,			\
+		.shift = _shift,				\
+		.flags = CLK_GATE_HWV | CLK_PARENT_TOPCKGEN,	\
+	}
+
+/* AO1 gates for which the parent is another PERICFG_AO gate */
+#define GATE_PERI_AO1_PAO(_id, _parent, _shift) {		\
+		.id = _id,					\
+		.parent = _parent,				\
+		.regs = &peri_ao1_cg_regs,			\
+		.shift = _shift,				\
+		.flags = CLK_GATE_SETCLR,			\
+	}
+
+/* AO2 gates for which the parent is a TOPCKGEN clock */
+#define GATE_PERI_AO2(_id, _parent, _shift) {			\
+		.id = _id,					\
+		.parent = _parent,				\
+		.regs = &peri_ao2_cg_regs,			\
+		.shift = _shift,				\
+		.flags = CLK_GATE_SETCLR | CLK_PARENT_TOPCKGEN,	\
+	}
+
+/* AO2 gates for which the parent is another PERICFG_AO gate */
+#define GATE_PERI_AO2_PAO(_id, _parent, _shift) {		\
+		.id = _id,					\
+		.parent = _parent,				\
+		.regs = &peri_ao2_cg_regs,			\
+		.shift = _shift,				\
+		.flags = CLK_GATE_SETCLR,			\
+	}
+
+static const struct mtk_gate peri_ao_clks[] = {
+	GATE_PERI_AO0(CLK_PERI_AO_UART0_BCLK, CLK_TOP_UART, 0),
+	GATE_PERI_AO0(CLK_PERI_AO_UART1_BCLK, CLK_TOP_UART, 1),
+	GATE_PERI_AO0(CLK_PERI_AO_UART2_BCLK, CLK_TOP_UART, 2),
+	GATE_PERI_AO0(CLK_PERI_AO_UART3_BCLK, CLK_TOP_UART, 3),
+	GATE_PERI_AO0(CLK_PERI_AO_UART4_BCLK, CLK_TOP_UART, 4),
+	GATE_PERI_AO0(CLK_PERI_AO_UART5_BCLK, CLK_TOP_UART, 5),
+	GATE_PERI_AO0(CLK_PERI_AO_PWM_X16W_HCLK, CLK_TOP_P_AXI, 12),
+	GATE_PERI_AO0(CLK_PERI_AO_PWM_X16W_BCLK, CLK_TOP_PWM, 13),
+	GATE_PERI_AO0(CLK_PERI_AO_PWM_PWM_BCLK0, CLK_TOP_PWM, 14),
+	GATE_PERI_AO0(CLK_PERI_AO_PWM_PWM_BCLK1, CLK_TOP_PWM, 15),
+	GATE_PERI_AO0(CLK_PERI_AO_PWM_PWM_BCLK2, CLK_TOP_PWM, 16),
+	GATE_PERI_AO0(CLK_PERI_AO_PWM_PWM_BCLK3, CLK_TOP_PWM, 17),
+	GATE_HWV_PERI_AO1(CLK_PERI_AO_SPI0_BCLK, CLK_TOP_SPI0_BCLK, 0),
+	GATE_HWV_PERI_AO1(CLK_PERI_AO_SPI1_BCLK, CLK_TOP_SPI1_BCLK, 2),
+	GATE_HWV_PERI_AO1(CLK_PERI_AO_SPI2_BCLK, CLK_TOP_SPI2_BCLK, 3),
+	GATE_HWV_PERI_AO1(CLK_PERI_AO_SPI3_BCLK, CLK_TOP_SPI3_BCLK, 4),
+	GATE_HWV_PERI_AO1(CLK_PERI_AO_SPI4_BCLK, CLK_TOP_SPI4_BCLK, 5),
+	GATE_HWV_PERI_AO1(CLK_PERI_AO_SPI5_BCLK, CLK_TOP_SPI5_BCLK, 6),
+	GATE_HWV_PERI_AO1(CLK_PERI_AO_SPI6_BCLK, CLK_TOP_SPI6_BCLK, 7),
+	GATE_HWV_PERI_AO1(CLK_PERI_AO_SPI7_BCLK, CLK_TOP_SPI7_BCLK, 8),
+	GATE_PERI_AO1(CLK_PERI_AO_AP_DMA_X32W_BCLK, CLK_TOP_P_AXI, 26),
+	GATE_PERI_AO2(CLK_PERI_AO_MSDC1_MSDC_SRC, CLK_TOP_MSDC30_1, 1),
+	GATE_PERI_AO2_PAO(CLK_PERI_AO_MSDC1_HCLK, CLK_PERI_AO_MSDC1_AXI, 2),
+	GATE_PERI_AO2(CLK_PERI_AO_MSDC1_AXI, CLK_TOP_P_AXI, 3),
+	GATE_PERI_AO2_PAO(CLK_PERI_AO_MSDC1_HCLK_WRAP, CLK_PERI_AO_MSDC1_HCLK, 4),
+	GATE_PERI_AO2(CLK_PERI_AO_MSDC2_MSDC_SRC, CLK_TOP_MSDC30_2, 10),
+	GATE_PERI_AO2_PAO(CLK_PERI_AO_MSDC2_HCLK, CLK_PERI_AO_MSDC2_AXI, 11),
+	GATE_PERI_AO2(CLK_PERI_AO_MSDC2_AXI, CLK_TOP_P_AXI, 12),
+	GATE_PERI_AO2_PAO(CLK_PERI_AO_MSDC2_HCLK_WRAP, CLK_PERI_AO_MSDC2_HCLK, 13),
+	GATE_PERI_AO1_PAO(CLK_PERI_AO_FLASHIF_FLASH, CLK_PERI_AO_FLASHIF_27M, 18),
+	GATE_PERI_AO1(CLK_PERI_AO_FLASHIF_27M, CLK_TOP_SFLASH, 19),
+	GATE_PERI_AO1(CLK_PERI_AO_FLASHIF_DRAM, CLK_TOP_P_AXI, 20),
+	GATE_PERI_AO1_PAO(CLK_PERI_AO_FLASHIF_AXI, CLK_PERI_AO_FLASHIF_DRAM, 21),
+	GATE_PERI_AO1(CLK_PERI_AO_FLASHIF_BCLK, CLK_TOP_P_AXI, 22),
+};
+
+MTK_GATE_CLK_TREE(ext_clock_rates, mt8196_peri_ao_clk_tree, peri_ao_clks);
+
+/*
+ * UFS_AO gates
+ */
+
+static const struct mtk_gate_regs ufsao0_cg_regs = {
+	.set_ofs = 0x108,
+	.clr_ofs = 0x10c,
+	.sta_ofs = 0x104,
+};
+
+static const struct mtk_gate_regs ufsao1_cg_regs = {
+	.set_ofs = 0x8,
+	.clr_ofs = 0xc,
+	.sta_ofs = 0x4,
+};
+
+#define GATE_UFSAO0(_id, _parent, _shift) {			\
+		.id = _id,					\
+		.parent = _parent,				\
+		.regs = &ufsao0_cg_regs,			\
+		.shift = _shift,				\
+		.flags = CLK_GATE_SETCLR | CLK_PARENT_TOPCKGEN,	\
+	}
+
+#define GATE_UFSAO1(_id, _parent, _shift) {			\
+		.id = _id,					\
+		.parent = _parent,				\
+		.regs = &ufsao1_cg_regs,			\
+		.shift = _shift,				\
+		.flags = CLK_GATE_SETCLR | CLK_PARENT_EXT,	\
+	}
+
+#define GATE_UFSAO1_TOP(_id, _parent, _shift) {			\
+		.id = _id,					\
+		.parent = _parent,				\
+		.regs = &ufsao1_cg_regs,			\
+		.shift = _shift,				\
+		.flags = CLK_GATE_SETCLR | CLK_PARENT_TOPCKGEN,	\
+	}
+
+static const struct mtk_gate ufs_ao_clks[] = {
+	GATE_UFSAO1(CLK_UFSAO_UNIPRO_TX_SYM, CLK_PAD_CLK26M, 0),
+	GATE_UFSAO1(CLK_UFSAO_UNIPRO_RX_SYM0, CLK_PAD_CLK26M, 1),
+	GATE_UFSAO1(CLK_UFSAO_UNIPRO_RX_SYM1, CLK_PAD_CLK26M, 2),
+	GATE_UFSAO1_TOP(CLK_UFSAO_UNIPRO_SYS, CLK_TOP_UFS, 3),
+	GATE_UFSAO1(CLK_UFSAO_UNIPRO_SAP, CLK_PAD_CLK26M, 4),
+	GATE_UFSAO1(CLK_UFSAO_PHY_SAP, CLK_PAD_CLK26M, 8),
+	GATE_UFSAO0(CLK_UFSAO_UFSHCI_UFS, CLK_TOP_UFS, 0),
+	GATE_UFSAO0(CLK_UFSAO_UFSHCI_AES, CLK_TOP_AES_UFSFDE, 1),
+};
+
+MTK_GATE_CLK_TREE(ext_clock_rates, mt8196_ufs_ao_clk_tree, ufs_ao_clks);
+
+/*
+ * IMP_IIC gates
+ */
+
+static const struct mtk_gate_regs imp_cg_regs = {
+	.set_ofs = 0xe08,
+	.clr_ofs = 0xe04,
+	.sta_ofs = 0xe00,
+};
+
+static const struct mtk_gate_regs imp_hwv_regs = {
+	.set_ofs = 0x0,
+	.clr_ofs = 0x4,
+	.sta_ofs = 0x2c00,
+};
+
+#define GATE_IMP(_id, _parent, _shift) {			\
+		.id = _id,					\
+		.parent = _parent,				\
+		.regs = &imp_cg_regs,				\
+		.shift = _shift,				\
+		.flags = CLK_GATE_SETCLR | CLK_PARENT_TOPCKGEN,	\
+	}
+
+#define GATE_HWV_IMP(_id, _parent, _shift) {			\
+		.id = _id,					\
+		.parent = _parent,				\
+		.regs = &imp_cg_regs,				\
+		.hwv_regs = &imp_hwv_regs,			\
+		.shift = _shift,				\
+		.flags = CLK_GATE_HWV | CLK_PARENT_TOPCKGEN,	\
+	}
+
+static const struct mtk_gate impc_clks[] = {
+	GATE_IMP(CLK_IMPC_I2C11, CLK_TOP_I2C_P, 0),
+	GATE_IMP(CLK_IMPC_I2C12, CLK_TOP_I2C_P, 1),
+	GATE_IMP(CLK_IMPC_I2C13, CLK_TOP_I2C_P, 2),
+	GATE_IMP(CLK_IMPC_I2C14, CLK_TOP_I2C_P, 3),
+};
+
+static const struct mtk_gate impe_clks[] = {
+	GATE_IMP(CLK_IMPE_I2C5, CLK_TOP_I2C_EAST, 0),
+};
+
+static const struct mtk_gate impn_clks[] = {
+	GATE_IMP(CLK_IMPN_I2C1, CLK_TOP_I2C_NORTH, 0),
+	GATE_IMP(CLK_IMPN_I2C2, CLK_TOP_I2C_NORTH, 1),
+	GATE_IMP(CLK_IMPN_I2C4, CLK_TOP_I2C_NORTH, 2),
+	GATE_HWV_IMP(CLK_IMPN_I2C7, CLK_TOP_I2C_NORTH, 3),
+	GATE_IMP(CLK_IMPN_I2C8, CLK_TOP_I2C_NORTH, 4),
+	GATE_IMP(CLK_IMPN_I2C9, CLK_TOP_I2C_NORTH, 5),
+};
+
+static const struct mtk_gate impw_clks[] = {
+	GATE_IMP(CLK_IMPW_I2C0, CLK_TOP_I2C_WEST, 0),
+	GATE_IMP(CLK_IMPW_I2C3, CLK_TOP_I2C_WEST, 1),
+	GATE_IMP(CLK_IMPW_I2C6, CLK_TOP_I2C_WEST, 2),
+	GATE_IMP(CLK_IMPW_I2C10, CLK_TOP_I2C_WEST, 3),
+};
+
+MTK_GATE_CLK_TREE(ext_clock_rates, mt8196_impc_clk_tree, impc_clks);
+MTK_GATE_CLK_TREE(ext_clock_rates, mt8196_impe_clk_tree, impe_clks);
+MTK_GATE_CLK_TREE(ext_clock_rates, mt8196_impn_clk_tree, impn_clks);
+MTK_GATE_CLK_TREE(ext_clock_rates, mt8196_impw_clk_tree, impw_clks);
+
+static const struct udevice_id mt8196_clk_compat[] = {
+	{
+		.compatible = "mediatek,mt8196-apmixedsys",
+		.data = (ulong)&mt8196_apmixed_clk_tree,
+	},
+	{
+		.compatible = "mediatek,mt8196-topckgen",
+		.data = (ulong)&mt8196_top_clk_tree,
+	},
+	{
+		.compatible = "mediatek,mt8196-vlpckgen",
+		.data = (ulong)&mt8196_vlp_clk_tree,
+	},
+	{
+		.compatible = "mediatek,mt8196-imp-iic-wrap-c",
+		.data = (ulong)&mt8196_impc_clk_tree,
+	},
+	{
+		.compatible = "mediatek,mt8196-imp-iic-wrap-e",
+		.data = (ulong)&mt8196_impe_clk_tree,
+	},
+	{
+		.compatible = "mediatek,mt8196-imp-iic-wrap-n",
+		.data = (ulong)&mt8196_impn_clk_tree,
+	},
+	{
+		.compatible = "mediatek,mt8196-imp-iic-wrap-w",
+		.data = (ulong)&mt8196_impw_clk_tree,
+	},
+	{
+		.compatible = "mediatek,mt8196-pericfg-ao",
+		.data = (ulong)&mt8196_peri_ao_clk_tree,
+	},
+	{
+		.compatible = "mediatek,mt8196-ufscfg-ao",
+		.data = (ulong)&mt8196_ufs_ao_clk_tree,
+	},
+	{ }
+};
+
+U_BOOT_DRIVER(mt8196_clk) = {
+	.name = "mt8196-clk",
+	.id = UCLASS_CLK,
+	.of_match = mt8196_clk_compat,
+	.probe = mtk_clk_probe,
+	.priv_auto = sizeof(struct mtk_clk_priv),
+	.ops = &mtk_clk_ops,
+	.flags = DM_FLAG_PRE_RELOC,
+};

-- 
2.53.0

