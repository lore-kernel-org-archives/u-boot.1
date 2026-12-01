Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A850A606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dFbmmGRv;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ONa78zvM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 841E4608F1;
	Tue,  1 Dec 2026 14:26:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id psdjlLncrsSf; Tue,  1 Dec 2026 14:26:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4A825608FC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135202;
	b=kfWOoPA/RRUaBAGo+yhmBdV3AFXcw7HkK74eMJEqQMBzVB1LuXxCppt1UPlG6siuarBO
	 /Ei0MkCCheNNOKJuYS38wIVSoafi32g7pibGTK/m8WiRb75yNt8GNyPpwbfafAb1GCN4E
	 Hx3zczDj7F2wGCIazrONP/BOmZ0dn3QkK/UPyxbDBxl3UqfFmPe9Qc04Dp7vKV9SB96Gm
	 QXnGpu7VGe1uerFAfNlM8/jlCd2FAu0JaYEIe0jKLknwFIexMuJAEWhVTl/PlsBuAkNTT
	 NGv41uKy27wf7h/VigHjLynZLtNiwMeCjph6TW/bt+ZRFFAQPMR7Rc4rHAEG2QXFPYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135202;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=UrGVcsd6QXTCC6TOOJAZCU3WLbgdXDckIslbhMMoQII=;
	b=hX8D4jwucFbGcqGsxC0Oz9HCQkX7ORoUVUZveIPrC1Vs6la066J5q3o12JABEm6AYWwr
	 05ZRGk7rmZYtCWEHNGDxAa8qDZdaOgXR/APNryQhEkm5sYVtEt+CJ8UPYnSSxchRiaXxd
	 SfGQcKFTWPAsKLjCVScCBO0+3H5IfdAQUqX+ijK5rLKZ5YwP0/Rs/zr/lDPWr6tye7yZT
	 sKy7ZfZvAKE1FZtITLxM1eWj8Vo9NErcnNAuK5F9JoEaUX6IMpJxVLnlq5U6rn9Gv3WMs
	 LGHXYVYuFcuEWNGfmShKyyiJz1eo0oPm0+pw/j/EzVUrJd6DzO9F1E+/o8WBKgVyBmA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796135202;
	bh=UrGVcsd6QXTCC6TOOJAZCU3WLbgdXDckIslbhMMoQII=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dFbmmGRvCMvAYXMXrB2orY6H5VhcP0EBeIOh4kKOGvblC0x2PT9IEG5gjn4hfuTWm
	 taAajl1EXJM4VaIYbZDA5vCra/EtndcIkALVsdq+BSQZT9jXfZ4/bQWD/HiEnGG31R
	 +SQFHQLEa/R4CL997Bg847bcpi45kYbCblsMTFW4hD0cxRaiXbd8oNwNuuRHGGVj8y
	 WbEjFxtqfcrhOJFIDQhQ+uImZyWFrEWhZMjSRpViviGa8isI0C0NnBMbtqoQNvtsIx
	 OdH8A0dkQXhQ6ew8qgNDXixqt2vaxYh2Y6RNl9TXlMQYKFuPcArm426KoqGZX8pFKa
	 o1ExIu3ooNVMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4A825608FC;
	Tue,  1 Dec 2026 14:26:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A570349E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8B2D1406D9
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3foPDmSSuHeu for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:26:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 75B11406D2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::a34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a34; helo=mail-vk1-xa34.google.com;
 envelope-from=hfranco@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=ONa78zvM
Received: from mail-vk1-xa34.google.com (mail-vk1-xa34.google.com
 [IPv6:2607:f8b0:4864:20::a34])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 75B11406D2
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:38 +0000 (UTC)
Received: by mail-vk1-xa34.google.com with SMTP id
 71dfb90a1353d-5ead9f60e26so10390448e0c.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 06:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796135198; x=1796739998;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UrGVcsd6QXTCC6TOOJAZCU3WLbgdXDckIslbhMMoQII=;
 b=ONa78zvMjK6Ajcon6bpeu1nS6QDhn0pF4LbE8fig/LtLfT87nSwTHZnwc/JcfVqUwR
 lToxjUazNGteS0EZysjRF7pej2nf93oBqQGf7/tb1ZpLKYR3LrcwJDR/4x3pFMBZHWNR
 Ql5yTjALzsVNeskEisan1JtadhkOTYXISptYyY9dP3TUdEIjc0dkCIP6BQfOfY+cAH5h
 tEetIGNJKk67jIX8lfPS8mmSpovqB5Il9wTt0ANTWp0Qd5cWRZBeqFheE6scnKQKgqfO
 KwPLJKCKpQEqMhiKB9y99TzF1+eRL5DgED06JPxetoU077ezq/+eJTGv8LyTcVdR0xkE
 il3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135198; x=1796739998;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UrGVcsd6QXTCC6TOOJAZCU3WLbgdXDckIslbhMMoQII=;
 b=sf5IeGOfNGm1ucChSAkPnnaa/GCk/4q4pLaeqYeDFBN/nFbOmYsfvFy3eVWKyszprY
 4kVPQ4mZpxJy4Hq9fY6qoJ339MYFXvi4qUlU3EElZEiH2EqYTaALlvsyRtabOwec1Wg8
 Q3KhH0/KAeC07na0dGNZWsOo3dc3ClxoAsYWXavXRqaRCLWe3VaUtYTgIzTrf4kSFG5S
 8p/q25TRgPFctQyJUqEAZVG57GIrfEshN750qMrcJSAszI15Y/7An2dqelwwlvrU1bjl
 gB94/dtV7TxJE13brD4Qv4eLUpVEIKnG+g3P60knWR/rcrTV5Xq6wif0lrDeua0BLPsb
 LC8w==
X-Gm-Message-State: APuU4Z+k3PIyGxw4XLTc2NgZAzbF2p9vMMXBmaZW18g9475QzpqO0uet
 1huQFTeEPmmQQ93PnzO1BZUSBeFpI54VnfahC37brGyDCgAK7YUBPnEX66ocy2tHjNA=
X-Gm-Gg: AZFdTZdwUALnVRSy1h0F4Gy6TIHoVORX8lMzjcYBMwN5zQJ42jypcNYRpPoJ+kqSkMp
 zuL6l1t5QkkvXjeZxzzKOl/be+kYADe771ZteY6xJw+9NzW+POp7IVJUsSQMcGV8DR2Setdy8I/
 2ypKzDuC23wtvYPnKzR/2CqthFhUbj8QyRh6hpu86yVOCvSbXWCSlPdkfcXnaIwuQDup6xgr5dp
 oJY4eP6WsGjpsRwu1Rt11oefv76QGvOd6V3t7JFxj/ToqGokQtTeCGvlQn4NGXQmeHpb7MrRDHx
 nWR9rvU7z0uUxcXI7154Tqls2V7I71z62MLCUWkMGeObcIidnlEIFYVXT3Joir/HVYiXhvdiM7z
 okhvahbNQ2RedxfotMldY3QbJDWv4hRLF1gjxMJHauLUL6yNjYXzpoLL4XHWgTGIUwP1iONXTdW
 ZurOc/NerCYZqK7G7mOgrRat+qBlI24fGMnb1Fq1X38Osa/roYEb3/oMFZ3+nVzLyarcqkUT6pi
 iGMwrNvSpzpN5qQBYw3guUoSPvYhCKHgVsGAl72qjU2c8Nttytd+UQY+VSos9BdkJh5UEj4AhQ9
 fEMWTjY/ENWA1i0aG687PJyKxPQlth9eBUW9qhS+jjZs5FP/QFJvjXyX9yMlTgo2J/5DTTS9rH2
 uaBotEGwZ23q5IzNZyEmXhfpRhBad75o=
X-Received: by 2002:a05:6122:e183:b0:5e9:5e79:aa5 with SMTP id
 71dfb90a1353d-5ee8af241dbmr17310144e0c.7.1796135197682; 
 Tue, 01 Dec 2026 06:26:37 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
 by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5ee91a4e0cfsm36130359e0c.13.2026.12.01.06.26.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:26:37 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:25:46 -0300
Subject: [PATCH v2 6/9] clk: sophgo: cv1800b: initialize PLLs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-milkv-duo-spl-v2-6-23f9131f7b73@baylibre.com>
References: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
In-Reply-To: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Tom Rini <trini@konsulko.com>, Leo Liang <leo.liang@sifive.com>, 
 Tim Ouyang <tim609@andestech.com>, 
 Kongyang Liu <seashell11234455@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Zhuxu Ran <zhuxu_ran@zohomail.com>, 
 Andrei Lalaev <andrey.lalaev@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Paulo_Gon=C3=A7alves?= <jpaulo.silvagoncalves@gmail.com>
X-Mailer: b4 0.14.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DDR training runs from the XTAL, so the PLLs can be programmed after the
SPL has brought up DRAM. Move the PLL and derived divider setup out of the
SPL and into the CV1800B clock driver, reusing its register definitions,
and run it from the board init in U-Boot proper.

The sequence bypasses all clocks to the XTAL, reprograms the APLL,
DISPPLL, CAM0PLL, CAM1PLL, MIPIMPLL, MPLL and TPLL synthesizers and
their derived dividers, polls the PLL lock status bits, then switches
every clock from the XTAL bypass to its PLL source. It is ported from the
Sophgo FSBL (plat/cv180x/platform.c), https://github.com/sophgo/fsbl.

Suggested-by: Yao Zi <me@ziyao.cc>
Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
 board/sophgo/milkv_duo/board.c   |   9 +++
 drivers/clk/sophgo/clk-cv1800b.c | 127 +++++++++++++++++++++++++++++++++++++++
 include/clk/sophgo-cv1800b.h     |  11 ++++
 3 files changed, 147 insertions(+)

diff --git a/board/sophgo/milkv_duo/board.c b/board/sophgo/milkv_duo/board.c
index 3423f54012e1a6ee8058099c82c1a616695a4f19..f8a6e66bdb83f815b562a2cba27918b0399fcf75 100644
--- a/board/sophgo/milkv_duo/board.c
+++ b/board/sophgo/milkv_duo/board.c
@@ -3,10 +3,19 @@
  * Copyright (c) 2024, Kongyang Liu <seashell11234455@gmail.com>
  */
 
+#include <clk/sophgo-cv1800b.h>
+
 #include "../common/ethernet.h"
 
 int board_init(void)
 {
+	if (IS_ENABLED(CONFIG_TARGET_MILKV_DUO)) {
+		int ret = cv1800b_clk_init();
+
+		if (ret)
+			printf("Failed to initialize the PLLs: %d\n", ret);
+	}
+
 	if (IS_ENABLED(CONFIG_NET_LEGACY))
 		cv1800b_ephy_init();
 
diff --git a/drivers/clk/sophgo/clk-cv1800b.c b/drivers/clk/sophgo/clk-cv1800b.c
index 2270a076ce2db93b0560289a06f2e04c5774610c..956e345deee59918c7aadb749980f2c57fcc4b19 100644
--- a/drivers/clk/sophgo/clk-cv1800b.c
+++ b/drivers/clk/sophgo/clk-cv1800b.c
@@ -4,14 +4,141 @@
  */
 
 #include <clk-uclass.h>
+#include <clk/sophgo-cv1800b.h>
 #include <dm.h>
+#include <log.h>
 #include <linux/clk-provider.h>
+#include <linux/iopoll.h>
 
 #include "clk-common.h"
 #include "clk-cv1800b.h"
 #include "clk-ip.h"
 #include "clk-pll.h"
 
+/*
+ * Divider register: [20:16] divider factor, [9:8] clock source, [3] take the
+ * divider factor from the register, [0] de-assert the divider reset.
+ */
+#define CLK_DIV(div, src)		(((div) << 16) | ((src) << 8) | BIT(3) | BIT(0))
+
+#define PLL_G2_CTRL_PD			0x00011111
+/* The lock status is reported in the upper half of the status register */
+#define PLL_G2_LOCK_MASK		GENMASK(20, 16)
+#define PLL_G6_LOCK_MASK		GENMASK(18, 16)
+#define PLL_LOCK_TIMEOUT_US		100000
+
+/* APLL, DISPPLL, CAM0PLL and CAM1PLL synthesizers and dividers */
+static const u32 cv1800b_pll_syn_set[] = {
+	614440960,	/* 98.304 MHz */
+	610080582,	/* 99 MHz */
+	610080582,	/* 99 MHz */
+	615164587,	/* 98.18181818 MHz */
+};
+
+static const u32 cv1800b_pll_csr[] = {
+	0x00128201,	/* * 9 / 2 = 442.368 MHz */
+	0x00188101,	/* * 12 / 1 = 1188 MHz */
+	0x00308201,	/* * 24 / 2 = 1188 MHz */
+	0x00168101,	/* * 11 / 1 = 1080 MHz */
+};
+
+struct cv1800b_clk_div_init {
+	u16 off;
+	u32 val;
+};
+
+static const struct cv1800b_clk_div_init cv1800b_clk_divs[] = {
+	{ REG_DIV_CLK_C906_0_0, CLK_DIV(1, 3) },	/* clk_c906_0 = MPLL(850) / 1 */
+	{ REG_DIV_CLK_C906_1_0, CLK_DIV(2, 2) },	/* clk_c906_1 = DISPPLL(1188) / 2 */
+	{ REG_DIV_CLK_TPU, CLK_DIV(3, 3) },		/* clk_tpu = FPLL(1500) / 3 */
+	{ REG_DIV_CLK_CPU_AXI0, CLK_DIV(3, 0) },	/* clk_cpu_axi0 = FPLL(1500) / 3 */
+	{ REG_DIV_CLK_EMMC, CLK_DIV(4, 0) },		/* clk_emmc = FPLL(1500) / 4 */
+	{ REG_DIV_CLK_SPI_NAND, CLK_DIV(8, 0) },	/* clk_spi_nand = FPLL(1500) / 8 */
+	{ REG_DIV_CLK_SDMA_AUD0, CLK_DIV(18, 0) },	/* clk_sdma_aud0 = APLL(442.368) / 18 */
+	{ REG_DIV_CLK_PWM_SRC_0, CLK_DIV(15, 0) },	/* clk_pwm_src = FPLL(1500) / 15 */
+	{ REG_DIV_CLK_CAM0_200, CLK_DIV(1, 0) },	/* clk_cam0_200 = XTAL(25) / 1 */
+	{ REG_DIV_CLK_AXI_VIP, CLK_DIV(3, 0) },		/* clk_axi_vip = MIPIPLL(900) / 3 */
+	{ REG_DIV_CLK_SRC_VIP_SYS_2, CLK_DIV(2, 2) },	/* clk_src_vip_sys_2 = DISPPLL(1188) / 2 */
+	{ REG_DIV_CLK_SRC_VIP_SYS_4, CLK_DIV(3, 2) },	/* clk_src_vip_sys_4 = DISPPLL(1188) / 3 */
+	{ REG_DIV_CLK_AXI_VIDEO_CODEC, CLK_DIV(3, 1) },	/* clk_axi_video_codec = MIPIPLL(900) / 3 */
+	{ REG_DIV_CLK_VC_SRC0, CLK_DIV(4, 3) },		/* clk_vc_src0 = FPLL(1500) / 4 */
+	{ REG_DIV_CLK_SRC_VIP_SYS_0, CLK_DIV(6, 2) },	/* clk_src_vip_sys_0 = DISPPLL(1188) / 6 */
+	{ REG_DIV_CLK_SRC_VIP_SYS_1, CLK_DIV(6, 2) },	/* clk_src_vip_sys_1 = DISPPLL(1188) / 6 */
+	{ REG_DIV_CLK_AXI4, CLK_DIV(5, 0) },		/* clk_axi4 = FPLL(1500) / 5 */
+	{ REG_DIV_CLK_RTCSYS_SRC_0, CLK_DIV(5, 0) },	/* clk_src_rtc_sys_0 = FPLL(1500) / 5 */
+};
+
+/*
+ * Program the PLLs and their derived dividers to the rates used by the
+ * Sophgo FSBL, and switch the C906 off the XTAL bypass.
+ */
+int cv1800b_clk_init(void)
+{
+	struct udevice *dev;
+	void __iomem *base;
+	u32 val;
+	int i, ret;
+
+	ret = uclass_get_device_by_driver(UCLASS_CLK, DM_DRIVER_GET(sophgo_clk),
+					  &dev);
+	if (ret)
+		return ret;
+
+	base = dev_read_addr_ptr(dev);
+	if (!base)
+		return -EINVAL;
+
+	/* Run everything from the XTAL while the PLLs are reprogrammed */
+	writel(0xffffffff, base + REG_CLK_BYP_0);
+	writel(0x0000003f, base + REG_CLK_BYP_1);
+
+	/* MIPIMPLL = 900 MHz */
+	writel(0x05488101, base + REG_MIPIMPLL_CSR);
+
+	writel(0x3f, base + REG_PLL_G2_SSC_SYN_CTRL);
+	for (i = 0; i < ARRAY_SIZE(cv1800b_pll_csr); i++) {
+		writel(cv1800b_pll_syn_set[i],
+		       base + REG_A0PLL_SSC_SYN_SET + 0x10 * i);
+		clrsetbits_le32(base + REG_A0PLL_SSC_SYN_CTRL + 0x10 * i,
+				BIT(4), BIT(0));
+		writel(cv1800b_pll_csr[i], base + REG_A0PLL_CSR + 4 * i);
+	}
+
+	/* Power up the PLLs */
+	clrbits_le32(base + REG_PLL_G2_CTRL, PLL_G2_CTRL_PD);
+
+	/* MPLL = TPLL = 850 MHz */
+	writel(0x00448101, base + REG_MPLL_CSR);
+	writel(0x00448101, base + REG_TPLL_CSR);
+
+	for (i = 0; i < ARRAY_SIZE(cv1800b_clk_divs); i++)
+		writel(cv1800b_clk_divs[i].val,
+		       base + cv1800b_clk_divs[i].off);
+
+	clrbits_le32(base + REG_MIPIMPLL_CLK_CSR, BIT(2));
+	clrbits_le32(base + REG_CAM0PLL_CLK_CSR, BIT(2) | BIT(1));
+
+	/* Wait for the PLLs to lock */
+	if (readl_poll_timeout(base + REG_PLL_G2_STATUS, val,
+			       (val & PLL_G2_LOCK_MASK) == PLL_G2_LOCK_MASK,
+			       PLL_LOCK_TIMEOUT_US))
+		log_warning("cv1800b: PLL group 2 failed to lock\n");
+	if (readl_poll_timeout(base + REG_PLL_G6_STATUS, val,
+			       (val & PLL_G6_LOCK_MASK) == PLL_G6_LOCK_MASK,
+			       PLL_LOCK_TIMEOUT_US))
+		log_warning("cv1800b: PLL group 6 failed to lock\n");
+
+	/*
+	 * C906 clocks from the *_0 dividers, then switch every clock from the
+	 * XTAL to its PLL source.
+	 */
+	writel(BIT(24) | BIT(23), base + REG_CLK_SEL_0);
+	writel(0, base + REG_CLK_BYP_0);
+	writel(0, base + REG_CLK_BYP_1);
+
+	return 0;
+}
+
 static const char *const clk_cam_parents[] = {
 	"clk_cam0pll",
 	"clk_cam0pll_d2",
diff --git a/include/clk/sophgo-cv1800b.h b/include/clk/sophgo-cv1800b.h
new file mode 100644
index 0000000000000000000000000000000000000000..1d63a3a0e57d6f7931a13a98b4191f07e8ea2813
--- /dev/null
+++ b/include/clk/sophgo-cv1800b.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (c) 2026, Hiago De Franco <hfranco@baylibre.com>
+ */
+
+#ifndef __CLK_SOPHGO_CV1800B_H
+#define __CLK_SOPHGO_CV1800B_H
+
+int cv1800b_clk_init(void);
+
+#endif /* __CLK_SOPHGO_CV1800B_H */

-- 
2.47.3

