Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24E5606A323
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 13:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YVSAVNJj;
	dkim=pass (2048-bit key, unprotected) header.d=timmermann.space header.i=@timmermann.space header.a=rsa-sha256 header.s=MBO0001 header.b=nAGDZifL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60FBC405BB;
	Sun, 29 Nov 2026 13:13:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ChEXuatuGg7V; Sun, 29 Nov 2026 13:13:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B648B405B4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795958021;
	b=Qmc5IUVZnEmbFugrPgKLOWxcEMBl1DYlfNo4HteQz1TofuHsV+bDM0h/T+8CVP8brt+e
	 fZDUvXFvobvpDz6AqbQg4ddWhMen5GRFpREp3m/IRSnQcZwd7j9xM/sWEe+gmMCoQnldA
	 ZOuYiA5mJLR9j6zhJhulXvo7UM05XrnK+4nEGlhXcPyruI3uQMDPC3/DDG444L5+TYGfA
	 ljTa3luQtjPZRd9+xhACxC8avPtY2jZaCjciTuRcho1hfGtg91TNjdYVqVQ/jzd0lUh+P
	 hcNCLlz8/gDbienKwk4cjmLyUx7dCUd6C0N8+A0Ra95mZlEinFf/QEQL50LmVoXEbRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795958021;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=RlisQTDrmzkTKyEJSfNM3mIYqM1dcpzXkszKgV+JKgM=;
	b=Uh+op7oE071mpiwwKRCuRUWRajM7Kj+0H+MGt1Gr30/y7dfYf2afbooceGIa0UboPklj
	 KruuPdPtxk9kH4zgaF35ViYhdMyp5qQa+hUAtv7EyXVOIcjRw1Twt+25HMc1Bz+1CZ1JI
	 O7OKilR8Wjnv2rEnSrazchZweo+DXdGfKh9MnEDM/l1XBZPOBkkW8DP3L42K+RIba4KzW
	 WJTwkbR4g6O6hfoSu+ZbMFavxDbIUYcX9eplbWnHkFzCf3zstY7ObMdxT2vNIMC0Mhet5
	 +ChhoUtXPG41zNhfFQJrxCtSTR0YkIx9931bAaqPK2aX2CrXd/VehlrkKkYVCf9hO4Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795958021;
	bh=RlisQTDrmzkTKyEJSfNM3mIYqM1dcpzXkszKgV+JKgM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YVSAVNJjWejUBPyVZt/QYGq1u3h9ANuw606XN+CkFEAQho4abXtHcfzByY9NCice3
	 NNyV9slsdAIfP5mhGSzH4+34pzL8QegcNejYQTl/0zQKQbwiSuRcccr63rbk62FSx/
	 VU4a3KCNnQwDG3iyqpQXWarSylq68joIhhcUGGFG/jByOed7zIJmTZtwVG5gK2N9FE
	 8YcGd5J9YkE76JYvGiXlqjFaCPcvPx4k/JZZNXmL9XFVheSRC+2LJOszlKQ3jnTFw7
	 plKfbyUL2pVpjYUP2uVytK2d8fUUSxrhYCPK07/spe1k7/5/YPgEyRhf0nB2YIuCC8
	 pLcl0UdPRodXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B648B405B4;
	Sun, 29 Nov 2026 13:13:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DF5043
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 13:13:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 83A8760609
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 13:13:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yloUjTrKSxCD for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 13:13:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 81ABC60602
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::201"
X-Greylist: delayed 421 seconds by postgrey-1.37 at util1.osuosl.org;
 Sun, 29 Nov 2026 13:13:37 UTC
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=timmermann.space
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=timmermann.space header.i=@timmermann.space
 header.a=rsa-sha256 header.s=MBO0001 header.b=nAGDZifL
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::201; helo=mout-p-201.mailbox.org;
 envelope-from=foss@timmermann.space; receiver=<UNKNOWN> 
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org
 [IPv6:2001:67c:2050:0:465::201])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 81ABC60602
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 13:13:37 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jcnV35t2TzMlYX;
 Sun, 29 Nov 2026 14:06:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timmermann.space;
 s=MBO0001; t=1795957595;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=RlisQTDrmzkTKyEJSfNM3mIYqM1dcpzXkszKgV+JKgM=;
 b=nAGDZifLrmZgkLFK1UeMMq5uU380RtoASHNhr//Isk9/RrJbJt9ZzPpr9Ff1+M0eErsxNe
 GWzBzP37h64FKTxGdOZIee56z0lfmgcdjj16rwb0zom+Pe4n+PTBeBQgZamRrST+z5zg4u
 C93XW8oz3vd69O0jMamTFhxW67RpfdBGiiRGTFbiX4/x6G8COlnZ/RW0Fvgzc11ZB5zlym
 kvKRb9r0u+pjHL52JhBr2tyqerc+Qr+ijnDm65qd6eHUpDiTPb7pRKAJxQxbb4sxifsCo/
 E0GDTXkGgCYNA2nrvtOTMSoNIkOsasHJZepn/KwgjVv0LFNKvuoZk7k/R7CtDQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of foss@timmermann.space designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=foss@timmermann.space
From: Lukas Timmermann <foss@timmermann.space>
Date: Sun, 29 Nov 2026 14:06:29 +0100
Subject: [PATCH 2/2] clk: exynos: Add dm compatible exynos5250 clock driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-exynos5250-clk-v1-2-b5e8a8a46331@timmermann.space>
References: <20261129-exynos5250-clk-v1-0-b5e8a8a46331@timmermann.space>
In-Reply-To: <20261129-exynos5250-clk-v1-0-b5e8a8a46331@timmermann.space>
To: u-boot@lists.u-boot-project.org
Cc: Sam Protsenko <semen.protsenko@linaro.org>, 
 Lukasz Majewski <lukma@denx.de>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Heiko Stuebner <heiko@sntech.de>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Lukas Timmermann <foss@timmermann.space>
X-Mailer: b4 0.15.2
X-Rspamd-Queue-Id: 4jcnV35t2TzMlYX
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This adds a compatible driver for the exynos5250 clock controller.
Normally this would be split into six separate CMUs but upstream
device trees already implement it one unit.

Signed-off-by: Lukas Timmermann <foss@timmermann.space>
---
 MAINTAINERS                         |   5 +
 drivers/clk/exynos/Kconfig          |   7 +
 drivers/clk/exynos/Makefile         |   1 +
 drivers/clk/exynos/clk-exynos5250.c | 757 ++++++++++++++++++++++++++++++++++++
 4 files changed, 770 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index eb4209bdea6..fdb93b2e24f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -565,6 +565,11 @@ F:	drivers/clk/exynos/clk-exynos850.c
 F:	drivers/phy/phy-exynos-usbdrd.c
 F:	drivers/pinctrl/exynos/pinctrl-exynos850.c
 
+ARM SAMSUNG EXYNO5250 SOC
+M:	Lukas Timmermann <foss@timmermann.space>
+S:	Maintained
+F:	drivers/clk/exynos/clk-exynos5250.c
+
 ARM SAMSUNG SOC DRIVERS
 M:	Sam Protsenko <semen.protsenko@linaro.org>
 S:	Maintained
diff --git a/drivers/clk/exynos/Kconfig b/drivers/clk/exynos/Kconfig
index dcecbd51b5b..f1166a32c61 100644
--- a/drivers/clk/exynos/Kconfig
+++ b/drivers/clk/exynos/Kconfig
@@ -8,6 +8,13 @@ config CLK_EXYNOS
 menu "Clock drivers for Exynos SoCs"
 	depends on CLK_EXYNOS
 
+config CLK_EXYNOS5250
+	bool "Clock driver for Samsung's Exynos5250 SoC"
+	select CLK_CCF
+	help
+	  This enables common clock driver support for platforms based
+	  on Samsung Exynos5250 SoC.
+
 config CLK_EXYNOS7420
 	bool "Clock driver for Samsung's Exynos7420 SoC"
 	default y
diff --git a/drivers/clk/exynos/Makefile b/drivers/clk/exynos/Makefile
index f5d27d87bd2..66921f8e7b9 100644
--- a/drivers/clk/exynos/Makefile
+++ b/drivers/clk/exynos/Makefile
@@ -8,6 +8,7 @@
 #   Sam Protsenko <semen.protsenko@linaro.org>
 
 obj-$(CONFIG_$(PHASE_)CLK_CCF)	+= clk.o clk-pll.o
+obj-$(CONFIG_CLK_EXYNOS5250)		+= clk-exynos5250.o
 obj-$(CONFIG_CLK_EXYNOS7420)		+= clk-exynos7420.o
 obj-$(CONFIG_CLK_EXYNOS7870)		+= clk-exynos7870.o
 obj-$(CONFIG_CLK_EXYNOS850)		+= clk-exynos850.o
diff --git a/drivers/clk/exynos/clk-exynos5250.c b/drivers/clk/exynos/clk-exynos5250.c
new file mode 100644
index 00000000000..76600f8e7f8
--- /dev/null
+++ b/drivers/clk/exynos/clk-exynos5250.c
@@ -0,0 +1,757 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Exynos5250 combined CMU driver
+ *
+ * Copyright (C) 2026 Lukas Timmermann <foss@timmermann.space>
+ */
+
+#include "clk-pll.h"
+#include "linux/kernel.h"
+#include <dm.h>
+#include <asm/io.h>
+#include <dt-bindings/clock/exynos5250.h>
+#include "clk.h"
+
+/* ----------------------------- CMU_CPU ----------------------------- */
+
+/* Register Offset definitions for CMU_CPU (0x10010000, i.e. +0x0) */
+#define APLL_CON0 0x0100
+#define SRC_CPU 0x0200
+#define DIV_CPU0 0x0500
+
+PNAME(mout_apll_p) = {
+	"xxti",
+	"fout_apll",
+};
+
+PNAME(mout_cpu_p) = {
+	"mout_apll",
+	"mout_mpll",
+};
+
+static const struct samsung_pll_clock cpu_pll_clks[] = {
+	PLL(pll_35xx, CLK_FOUT_APLL, "fout_apll", "xxti", APLL_CON0),
+};
+
+static const struct samsung_mux_clock cpu_mux_clks[] = {
+	MUX_F(CLK_MOUT_APLL, "mout_apll", mout_apll_p, SRC_CPU, 0, 1,
+	      CLK_SET_RATE_PARENT, 0),
+	MUX(0, "mout_cpu", mout_cpu_p, SRC_CPU, 16, 1),
+};
+
+static const struct samsung_div_clock cpu_div_clks[] = {
+	DIV(0, "div_arm", "mout_cpu", DIV_CPU0, 0, 3),
+	DIV(CLK_DIV_ARM2, "div_arm2", "div_arm", DIV_CPU0, 28, 3),
+};
+
+static const struct samsung_clk_group cpu_cmu_clks[] = {
+	/* CMU_CPU_CLKCOMP */
+	{ S_CLK_PLL, cpu_pll_clks, ARRAY_SIZE(cpu_pll_clks) },
+	{ S_CLK_MUX, cpu_mux_clks, ARRAY_SIZE(cpu_mux_clks) },
+	{ S_CLK_DIV, cpu_div_clks, ARRAY_SIZE(cpu_div_clks) },
+};
+
+/* ----------------------------- CMU_CORE ----------------------------- */
+
+/* Register Offset definitions for CMU_CORE (0x10014000, i.e. +0x4000) */
+#define MPLL_CON0 0x4100
+#define SRC_CORE1 0x4204
+
+PNAME(mout_mpll_p) = { "xxti", "mout_mpll_fout" };
+
+static const struct samsung_pll_clock core_pll_clks[] = {
+	PLL(pll_35xx, CLK_FOUT_MPLL, "fout_mpll", "xxti", MPLL_CON0),
+};
+
+static const struct samsung_mux_clock core_mux_clks[] = {
+	MUX(CLK_MOUT_MPLL, "mout_mpll", mout_mpll_p, SRC_CORE1, 8, 1),
+};
+
+static const struct samsung_clk_group core_cmu_clks[] = {
+	/* CMU_CORE_CLKCOMP */
+	{ S_CLK_PLL, core_pll_clks, ARRAY_SIZE(core_pll_clks) },
+	{ S_CLK_MUX, core_mux_clks, ARRAY_SIZE(core_mux_clks) },
+};
+
+/* ----------------------------- CMU_ACP ----------------------------- */
+
+/* Register Offset definitions for CMU_ACP (0x10018000, i.e. +0x8000) */
+#define GATE_IP_ACP 0x8800
+
+static const struct samsung_gate_clock acp_gate_clks[] = {
+	GATE(CLK_SMMU_2D, "smmu_2d", "div_aclk200", GATE_IP_ACP, 7, 0, 0),
+	GATE(CLK_SSS, "sss", "div_aclk266", GATE_IP_ACP, 2, 0, 0),
+};
+
+static const struct samsung_clk_group acp_cmu_clks[] = {
+	/* CMU_ACP_CLKCOMP */
+	{ S_CLK_GATE, acp_gate_clks, ARRAY_SIZE(acp_gate_clks) },
+};
+
+/* ----------------------------- CMU_ISP ----------------------------- */
+
+/* Register Offset definitions for CMU_ISP (0x1001c000, i.e. +0xc000) */
+#define GATE_IP_ISP0 0xc800
+#define GATE_IP_ISP1 0xc804
+
+static const struct samsung_gate_clock isp_gate_clks[] = {
+	GATE(CLK_SMMU_FIMC_ISP, "smmu_fimc_isp", "mout_aclk_266_isp_sub",
+	     GATE_IP_ISP0, 8, 0, 0),
+	GATE(CLK_SMMU_FIMC_DRC, "smmu_fimc_drc", "mout_aclk_266_isp_sub",
+	     GATE_IP_ISP0, 9, 0, 0),
+	GATE(CLK_SMMU_FIMC_FD, "smmu_fimc_fd", "mout_aclk_266_isp_sub",
+	     GATE_IP_ISP0, 10, 0, 0),
+	GATE(CLK_SMMU_FIMC_SCC, "smmu_fimc_scc", "mout_aclk_266_isp_sub",
+	     GATE_IP_ISP0, 11, 0, 0),
+	GATE(CLK_SMMU_FIMC_SCP, "smmu_fimc_scp", "mout_aclk_266_isp_sub",
+	     GATE_IP_ISP0, 12, 0, 0),
+	GATE(CLK_SMMU_FIMC_MCU, "smmu_fimc_mcu", "mout_aclk_400_isp_sub",
+	     GATE_IP_ISP0, 13, 0, 0),
+	GATE(CLK_SMMU_FIMC_ODC, "smmu_fimc_odc", "mout_aclk_266_isp_sub",
+	     GATE_IP_ISP1, 4, 0, 0),
+	GATE(CLK_SMMU_FIMC_DIS0, "smmu_fimc_dis0", "mout_aclk_266_isp_sub",
+	     GATE_IP_ISP1, 5, 0, 0),
+	GATE(CLK_SMMU_FIMC_DIS1, "smmu_fimc_dis1", "mout_aclk_266_isp_sub",
+	     GATE_IP_ISP1, 6, 0, 0),
+	GATE(CLK_SMMU_FIMC_3DNR, "smmu_fimc_3dnr", "mout_aclk_266_isp_sub",
+	     GATE_IP_ISP1, 7, 0, 0),
+
+};
+
+static const struct samsung_clk_group isp_cmu_clks[] = {
+	/* CMU_ISP_CLKCOMP */
+	{ S_CLK_GATE, isp_gate_clks, ARRAY_SIZE(isp_gate_clks) },
+};
+
+/* ----------------------------- CMU_TOP ----------------------------- */
+
+/* Register Offset definitions for CMU_TOP (0x10020000, i.e. +0x10000) */
+#define CPLL_CON0 0x10120
+#define EPLL_CON0 0x10130
+#define VPLL_CON0 0x10140
+#define GPLL_CON0 0x10150
+#define SRC_TOP0 0x10210
+#define SRC_TOP1 0x10214
+#define SRC_TOP2 0x10218
+#define SRC_TOP3 0x1021c
+#define SRC_GSCL 0x10220
+#define SRC_DISP1_0 0x1022c
+#define SRC_MAU 0x10240
+#define SRC_FSYS 0x10244
+#define SRC_GEN 0x10248
+#define SRC_PERIC0 0x10250
+#define SRC_PERIC1 0x10254
+#define SRC_MASK_GSCL 0x10320
+#define SRC_MASK_DISP1_0 0x1032c
+#define SRC_MASK_MAU 0x10334
+#define SRC_MASK_FSYS 0x10340
+#define SRC_MASK_GEN 0x10344
+#define SRC_MASK_PERIC0 0x10350
+#define SRC_MASK_PERIC1 0x10354
+#define DIV_TOP0 0x10510
+#define DIV_TOP1 0x10514
+#define DIV_GSCL 0x10520
+#define DIV_DISP1_0 0x1052c
+#define DIV_GEN 0x1053c
+#define DIV_MAU 0x10544
+#define DIV_FSYS0 0x10548
+#define DIV_FSYS1 0x1054c
+#define DIV_FSYS2 0x10550
+#define DIV_PERIC0 0x10558
+#define DIV_PERIC1 0x1055c
+#define DIV_PERIC2 0x10560
+#define DIV_PERIC3 0x10564
+#define DIV_PERIC4 0x10568
+#define DIV_PERIC5 0x1056c
+#define GATE_IP_GSCL 0x10920
+#define GATE_IP_DISP1 0x10928
+#define GATE_IP_MFC 0x1092c
+#define GATE_IP_G3D 0x10930
+#define GATE_IP_GEN 0x10934
+#define GATE_IP_FSYS 0x10944
+#define GATE_IP_PERIC 0x10950
+#define GATE_IP_PERIS 0x10960
+
+PNAME(mout_gpll_p) = { "xxti", "fout_gpll" };
+PNAME(mout_vpll_p) = { "xxti", "fout_vpll" };
+PNAME(mout_cpll_p) = { "xxti", "fout_cpll" };
+PNAME(mout_epll_p) = { "xxti", "fout_epll" };
+
+PNAME(mout_mpll_user_p) = { "xxti", "mout_mpll" };
+PNAME(mout_bpll_user_p) = { "xxti", "mout_bpll" };
+
+PNAME(mout_aclk166_p) = { "mout_cpll", "mout_mpll_user" };
+PNAME(mout_aclk200_p) = { "mout_mpll_user", "mout_bpll_user" };
+PNAME(mout_aclk300_p) = { "mout_aclk300_disp1_mid", "mout_aclk300_disp1_mid1" };
+PNAME(mout_aclk333_p) = { "mout_cpll", "mout_mpll_user" };
+PNAME(mout_aclk200_sub_p) = { "xxti", "div_aclk200" };
+PNAME(mout_aclk266_sub_p) = { "xxti", "div_aclk266" };
+PNAME(mout_aclk300_sub_p) = { "xxti", "div_aclk300_disp" };
+
+PNAME(mout_aclk300_disp1_mid_p) = { "xxti", "div_aclk200" };
+PNAME(mout_aclk300_disp1_mid1_p) = { "mout_mpll_user", "mout_bpll_user" };
+PNAME(mout_aclk333_sub_p) = { "xxti", "div_aclk333" };
+PNAME(mout_aclk400_isp_p) = { "mout_mpll_user", "mout_bpll_user" };
+PNAME(mout_aclk400_isp_sub_p) = { "xxti", "div_aclk400_isp" };
+PNAME(mout_aclk400_g3d_p) = { "mout_aclk400_g3d_mid", "mout_gpll" };
+PNAME(mout_aclk400_g3d_mid_p) = { "mout_mpll_user", "mout_bpll_user" };
+
+PNAME(mout_hdmi_p) = { "div_hdmi_pixel", "sclk_hdmiphy" };
+PNAME(mout_usb3_p) = { "mout_mpll_user", "mout_cpll" };
+
+PNAME(mout_group1_p) = {
+	"xxti",		 "xxti",	 "sclk_hdmi27m",   "sclk_dptxphy",
+	"sclk_uhostphy", "sclk_hdmiphy", "mout_mpll_user", "mout_epll",
+	"mout_vpll",	 "mout_cpll",	 "none",	   "none",
+	"none",		 "none",	 "none",	   "none"
+};
+
+PNAME(mout_audio0_p) = {
+	"cdclk0",	 "xxti",      "sclk_hdmi27m",	"sclk_dptxphy",
+	"sclk_uhostphy", "xxti",      "mout_mpll_user", "mout_epll",
+	"mout_vpll",	 "mout_cpll", "none",		"none",
+	"none",		 "none",      "none",		"none"
+};
+
+PNAME(mout_audio1_p) = {
+	"cdclk1",	 "xxti",      "sclk_hdmi27m",	"sclk_dptxphy",
+	"sclk_uhostphy", "xxti",      "mout_mpll_user", "mout_epll",
+	"mout_vpll",	 "mout_cpll", "none",		"none",
+	"none",		 "none",      "none",		"none"
+};
+
+PNAME(mout_audio2_p) = {
+	"cdclk2",	 "xxti",      "sclk_hdmi27m",	"sclk_dptxphy",
+	"sclk_uhostphy", "xxti",      "mout_mpll_user", "mout_epll",
+	"mout_vpll",	 "mout_cpll", "none",		"none",
+	"none",		 "none",      "none",		"none"
+};
+
+PNAME(mout_spdif_p) = { "sclk_audio0", "sclk_audio1", "sclk_audio2",
+			"spdif_extclk" };
+
+static const struct samsung_pll_clock top_pll_clks[] = {
+	PLL(pll_35xx, CLK_FOUT_GPLL, "fout_gpll", "xxti", GPLL_CON0),
+	PLL(pll_36xx, CLK_FOUT_VPLL, "fout_vpll", "xxti", VPLL_CON0),
+	PLL(pll_35xx, CLK_FOUT_CPLL, "fout_cpll", "xxti", CPLL_CON0),
+	PLL(pll_36xx, CLK_FOUT_EPLL, "fout_epll", "xxti", EPLL_CON0),
+};
+
+static const struct samsung_mux_clock top_mux_clks[] = {
+	MUX(CLK_MOUT_GPLL, "mout_gpll", mout_gpll_p, SRC_TOP2, 28, 1),
+	MUX(0, "mout_vpll", mout_vpll_p, SRC_TOP2, 16, 1),
+	MUX(0, "mout_cpll", mout_cpll_p, SRC_TOP2, 8, 1),
+	MUX(0, "mout_epll", mout_epll_p, SRC_TOP2, 12, 1),
+
+	MUX(0, "mout_mpll_user", mout_mpll_user_p, SRC_TOP2, 20, 1),
+	MUX(0, "mout_bpll_user", mout_bpll_user_p, SRC_TOP2, 24, 1),
+
+	MUX(0, "mout_aclk166", mout_aclk166_p, SRC_TOP0, 8, 1),
+	MUX(0, "mout_aclk200", mout_aclk200_p, SRC_TOP0, 12, 1),
+	MUX(0, "mout_aclk300_disp1_mid", mout_aclk300_disp1_mid_p, SRC_TOP0, 14,
+	    1),
+	MUX(0, "mout_aclk300_disp1_mid1", mout_aclk300_disp1_mid1_p, SRC_TOP1,
+	    8, 1),
+	MUX(0, "mout_aclk300", mout_aclk300_p, SRC_TOP0, 15, 1),
+	MUX(0, "mout_aclk333", mout_aclk333_p, SRC_TOP0, 16, 1),
+	MUX(0, "mout_aclk400_g3d_mid", mout_aclk400_g3d_mid_p, SRC_TOP0, 20, 1),
+
+	MUX(0, "mout_aclk400_isp", mout_aclk400_isp_p, SRC_TOP1, 24, 1),
+	MUX(0, "mout_aclk400_g3d", mout_aclk400_g3d_p, SRC_TOP1, 28, 1),
+
+	// MUX Group 1
+	MUX(0, "mout_cam_bayer", mout_group1_p, SRC_GSCL, 12, 4),
+	MUX(0, "mout_cam0", mout_group1_p, SRC_GSCL, 16, 4),
+	MUX(0, "mout_cam1", mout_group1_p, SRC_GSCL, 20, 4),
+	MUX(0, "mout_gscl_wa", mout_group1_p, SRC_GSCL, 24, 4),
+	MUX(0, "mout_gscl_wb", mout_group1_p, SRC_GSCL, 28, 4),
+
+	MUX(0, "mout_fimd1", mout_group1_p, SRC_DISP1_0, 0, 4),
+	MUX(0, "mout_mipi1", mout_group1_p, SRC_DISP1_0, 12, 4),
+	MUX(0, "mout_dp", mout_group1_p, SRC_DISP1_0, 16, 4),
+
+	MUX(0, "mout_audio0", mout_audio0_p, SRC_MAU, 0, 4),
+
+	MUX(0, "mout_mmc0", mout_group1_p, SRC_FSYS, 0, 4),
+	MUX(0, "mout_mmc1", mout_group1_p, SRC_FSYS, 4, 4),
+	MUX(0, "mout_mmc2", mout_group1_p, SRC_FSYS, 8, 4),
+	MUX(0, "mout_mmc3", mout_group1_p, SRC_FSYS, 12, 4),
+	MUX(0, "mout_sata", mout_aclk200_p, SRC_FSYS, 24, 1),
+	MUX(0, "mout_usb3", mout_usb3_p, SRC_FSYS, 28, 1),
+
+	MUX(0, "mout_jpeg", mout_group1_p, SRC_GEN, 0, 4),
+
+	MUX(0, "mout_uart0", mout_group1_p, SRC_PERIC0, 0, 4),
+	MUX(0, "mout_uart1", mout_group1_p, SRC_PERIC0, 4, 4),
+	MUX(0, "mout_uart2", mout_group1_p, SRC_PERIC0, 8, 4),
+	MUX(0, "mout_uart3", mout_group1_p, SRC_PERIC0, 12, 4),
+	MUX(0, "mout_pwm", mout_group1_p, SRC_PERIC0, 24, 4),
+
+	MUX(0, "mout_audio1", mout_audio1_p, SRC_PERIC1, 0, 4),
+	MUX(0, "mout_audio2", mout_audio2_p, SRC_PERIC1, 4, 4),
+	MUX(0, "mout_spi0", mout_group1_p, SRC_PERIC1, 16, 4),
+	MUX(0, "mout_spi1", mout_group1_p, SRC_PERIC1, 20, 4),
+	MUX(0, "mout_spi2", mout_group1_p, SRC_PERIC1, 24, 4),
+};
+
+static const struct samsung_div_clock top_div_clks[] = {
+	DIV(0, "div_aclk66_pre", "mout_mpll_user", DIV_TOP1, 24, 3),
+	DIV(0, "div_aclk66", "div_aclk66_pre", DIV_TOP0, 0, 3),
+	DIV(0, "div_aclk166", "mout_aclk166", DIV_TOP0, 8, 3),
+	DIV(0, "div_aclk200", "mout_aclk200", DIV_TOP0, 12, 3),
+	DIV(0, "div_aclk266", "mout_mpll_user", DIV_TOP0, 16, 3),
+	DIV(0, "div_aclk333", "mout_aclk333", DIV_TOP0, 20, 3),
+	DIV(0, "div_aclk400_g3d", "mout_aclk400_g3d", DIV_TOP0, 24, 3),
+	DIV(0, "div_aclk300_disp", "mout_aclk300", DIV_TOP0, 28, 3),
+	DIV(0, "div_aclk400_isp", "mout_aclk400_isp", DIV_TOP1, 20, 3),
+
+	// DIV Group 1
+	DIV(0, "div_cam_bayer", "mout_cam_bayer", DIV_GSCL, 12, 4),
+	DIV(0, "div_cam0", "mout_cam0", DIV_GSCL, 16, 4),
+	DIV(0, "div_cam1", "mout_cam1", DIV_GSCL, 20, 4),
+	DIV(0, "div_gscl_wa", "mout_gscl_wa", DIV_GSCL, 24, 4),
+	DIV(0, "div_gscl_wb", "mout_gscl_wb", DIV_GSCL, 28, 4),
+
+	DIV(0, "div_fimd1", "mout_fimd1", DIV_DISP1_0, 0, 4),
+	DIV(0, "div_mipi1", "mout_mipi1", DIV_DISP1_0, 16, 4),
+	DIV_F(0, "div_mipi1_pre", "div_mipi1", DIV_DISP1_0, 20, 4,
+	      CLK_SET_RATE_PARENT, 0),
+	DIV(0, "div_dp", "mout_dp", DIV_DISP1_0, 24, 4),
+	DIV(CLK_SCLK_PIXEL, "div_hdmi_pixel", "mout_vpll", DIV_DISP1_0, 28, 4),
+
+	DIV(0, "div_jpeg", "mout_jpeg", DIV_GEN, 4, 4),
+
+	DIV(0, "div_audio0", "mout_audio0", DIV_MAU, 0, 4),
+	DIV(0, "div_audio1", "mout_audio1", DIV_PERIC4, 0, 4),
+	DIV(0, "div_audio2", "mout_audio2", DIV_PERIC4, 16, 4),
+
+	DIV(0, "div_sata", "mout_sata", DIV_FSYS0, 20, 4),
+	DIV(0, "div_usb3", "mout_usb3", DIV_FSYS0, 24, 4),
+
+	DIV(0, "div_mmc0", "mout_mmc0", DIV_FSYS1, 0, 4),
+	DIV_F(0, "div_mmc_pre0", "div_mmc0", DIV_FSYS1, 8, 8,
+	      CLK_SET_RATE_PARENT, 0),
+	DIV(0, "div_mmc1", "mout_mmc1", DIV_FSYS1, 16, 4),
+	DIV_F(0, "div_mmc_pre1", "div_mmc1", DIV_FSYS1, 24, 8,
+	      CLK_SET_RATE_PARENT, 0),
+
+	DIV(0, "div_mmc2", "mout_mmc2", DIV_FSYS2, 0, 4),
+	DIV_F(0, "div_mmc_pre2", "div_mmc2", DIV_FSYS2, 8, 8,
+	      CLK_SET_RATE_PARENT, 0),
+	DIV(0, "div_mmc3", "mout_mmc3", DIV_FSYS2, 16, 4),
+	DIV_F(0, "div_mmc_pre3", "div_mmc3", DIV_FSYS2, 24, 8,
+	      CLK_SET_RATE_PARENT, 0),
+
+	DIV(0, "div_uart0", "mout_uart0", DIV_PERIC0, 0, 4),
+	DIV(0, "div_uart1", "mout_uart1", DIV_PERIC0, 4, 4),
+	DIV(0, "div_uart2", "mout_uart2", DIV_PERIC0, 8, 4),
+	DIV(0, "div_uart3", "mout_uart3", DIV_PERIC0, 12, 4),
+
+	DIV(0, "div_spi0", "mout_spi0", DIV_PERIC1, 0, 4),
+	DIV_F(0, "div_spi_pre0", "div_spi0", DIV_PERIC1, 8, 8,
+	      CLK_SET_RATE_PARENT, 0),
+	DIV(0, "div_spi1", "mout_spi1", DIV_PERIC1, 16, 4),
+	DIV_F(0, "div_spi_pre1", "div_spi1", DIV_PERIC1, 24, 8,
+	      CLK_SET_RATE_PARENT, 0),
+
+	DIV(0, "div_spi2", "mout_spi2", DIV_PERIC2, 0, 4),
+	DIV_F(0, "div_spi_pre2", "div_spi2", DIV_PERIC2, 8, 8,
+	      CLK_SET_RATE_PARENT, 0),
+};
+
+static const struct samsung_gate_clock top_early_gate_clks[] = {
+	GATE(CLK_SCLK_AUDIO0, "sclk_audio0", "div_audio0", SRC_MASK_MAU, 0,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_AUDIO1, "sclk_audio1", "div_audio1", SRC_MASK_PERIC1, 0,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_AUDIO2, "sclk_audio2", "div_audio2", SRC_MASK_PERIC1, 4,
+	     CLK_SET_RATE_PARENT, 0),
+};
+
+static const struct samsung_mux_clock top_postdiv_mux_clks[] = {
+	MUX(CLK_MOUT_HDMI, "mout_hdmi", mout_hdmi_p, SRC_DISP1_0, 20, 1),
+	MUX(0, "mout_spdif", mout_spdif_p, SRC_PERIC1, 8, 2),
+	MUX(CLK_MOUT_ACLK200_DISP1_SUB, "mout_aclk200_disp1_sub",
+	    mout_aclk200_sub_p, SRC_TOP3, 4, 1),
+	MUX(CLK_MOUT_ACLK300_DISP1_SUB, "mout_aclk300_disp1_sub",
+	    mout_aclk300_sub_p, SRC_TOP3, 6, 1),
+	MUX(0, "mout_aclk266_gscl_sub", mout_aclk266_sub_p, SRC_TOP3, 8, 1),
+	MUX(0, "mout_aclk_266_isp_sub", mout_aclk266_sub_p, SRC_TOP3, 16, 1),
+	MUX(0, "mout_aclk_400_isp_sub", mout_aclk400_isp_sub_p, SRC_TOP3, 20,
+	    1),
+	MUX(0, "mout_aclk333_sub", mout_aclk333_sub_p, SRC_TOP3, 24, 1),
+};
+
+static const struct samsung_gate_clock top_gate_clks[] = {
+	// GATE Group 1
+	GATE(CLK_SCLK_CAM_BAYER, "sclk_cam_bayer", "div_cam_bayer",
+	     SRC_MASK_GSCL, 12, CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_CAM0, "sclk_cam0", "div_cam0", SRC_MASK_GSCL, 16,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_CAM1, "sclk_cam1", "div_cam1", SRC_MASK_GSCL, 20,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_GSCL_WA, "sclk_gscl_wa", "div_gscl_wa", SRC_MASK_GSCL, 24,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_GSCL_WB, "sclk_gscl_wb", "div_gscl_wb", SRC_MASK_GSCL, 28,
+	     CLK_SET_RATE_PARENT, 0),
+
+	GATE(CLK_SCLK_FIMD1, "sclk_fimd1", "div_fimd1", SRC_MASK_DISP1_0, 0,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_MIPI1, "sclk_mipi1", "div_mipi1", SRC_MASK_DISP1_0, 12,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_DP, "sclk_dp", "div_dp", SRC_MASK_DISP1_0, 16,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_HDMI, "sclk_hdmi", "mout_hdmi", SRC_MASK_DISP1_0, 20, 0,
+	     0),
+
+	GATE(CLK_SCLK_MMC0, "sclk_mmc0", "div_mmc_pre0", SRC_MASK_FSYS, 0,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_MMC1, "sclk_mmc1", "div_mmc_pre1", SRC_MASK_FSYS, 4,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_MMC2, "sclk_mmc2", "div_mmc_pre2", SRC_MASK_FSYS, 8,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_MMC3, "sclk_mmc3", "div_mmc_pre3", SRC_MASK_FSYS, 12,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_SATA, "sclk_sata", "div_sata", SRC_MASK_FSYS, 24,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_USB3, "sclk_usb3", "div_usb3", SRC_MASK_FSYS, 28,
+	     CLK_SET_RATE_PARENT, 0),
+
+	GATE(CLK_SCLK_JPEG, "sclk_jpeg", "div_jpeg", SRC_MASK_GEN, 0,
+	     CLK_SET_RATE_PARENT, 0),
+
+	GATE(CLK_SCLK_UART0, "sclk_uart0", "div_uart0", SRC_MASK_PERIC0, 0,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_UART1, "sclk_uart1", "div_uart1", SRC_MASK_PERIC0, 4,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_UART2, "sclk_uart2", "div_uart2", SRC_MASK_PERIC0, 8,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_UART3, "sclk_uart3", "div_uart3", SRC_MASK_PERIC0, 12,
+	     CLK_SET_RATE_PARENT, 0),
+
+	GATE(CLK_SCLK_SPDIF, "sclk_spdif", "mout_spdif", SRC_MASK_PERIC1, 4, 0,
+	     0),
+	GATE(CLK_SCLK_SPI0, "sclk_spi0", "div_spi_pre0", SRC_MASK_PERIC1, 16,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_SPI1, "sclk_spi1", "div_spi_pre1", SRC_MASK_PERIC1, 20,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_SCLK_SPI2, "sclk_spi2", "div_spi_pre2", SRC_MASK_PERIC1, 24,
+	     CLK_SET_RATE_PARENT, 0),
+
+	GATE(CLK_GSCL0, "gscl0", "mout_aclk266_gscl_sub", GATE_IP_GSCL, 0, 0,
+	     0),
+	GATE(CLK_GSCL1, "gscl1", "mout_aclk266_gscl_sub", GATE_IP_GSCL, 1, 0,
+	     0),
+	GATE(CLK_GSCL2, "gscl2", "mout_aclk266_gscl_sub", GATE_IP_GSCL, 2, 0,
+	     0),
+	GATE(CLK_GSCL3, "gscl3", "mout_aclk266_gscl_sub", GATE_IP_GSCL, 3, 0,
+	     0),
+	GATE(CLK_CAMIF_TOP, "camif_top", "mout_aclk266_gscl_sub", GATE_IP_GSCL,
+	     4, 0, 0),
+	GATE(CLK_GSCL_WA, "gscl_wa", "div_gscl_wa", GATE_IP_GSCL, 5, 0, 0),
+	GATE(CLK_GSCL_WB, "gscl_wb", "div_gscl_wb", GATE_IP_GSCL, 6, 0, 0),
+	GATE(CLK_SMMU_GSCL0, "smmu_gscl0", "mout_aclk266_gscl_sub",
+	     GATE_IP_GSCL, 7, 0, 0),
+	GATE(CLK_SMMU_GSCL1, "smmu_gscl1", "mout_aclk266_gscl_sub",
+	     GATE_IP_GSCL, 8, 0, 0),
+	GATE(CLK_SMMU_GSCL2, "smmu_gscl2", "mout_aclk266_gscl_sub",
+	     GATE_IP_GSCL, 9, 0, 0),
+	GATE(CLK_SMMU_GSCL3, "smmu_gscl3", "mout_aclk266_gscl_sub",
+	     GATE_IP_GSCL, 10, 0, 0),
+	GATE(CLK_SMMU_FIMC_LITE0, "smmu_fimc_lite0", "mout_aclk266_gscl_sub",
+	     GATE_IP_GSCL, 11, 0, 0),
+	GATE(CLK_SMMU_FIMC_LITE1, "smmu_fimc_lite1", "mout_aclk266_gscl_sub",
+	     GATE_IP_GSCL, 12, 0, 0),
+
+	GATE(CLK_MFC, "mfc", "mout_aclk333_sub", GATE_IP_MFC, 0, 0, 0),
+	GATE(CLK_SMMU_MFCR, "smmu_mfcr", "mout_aclk333_sub", GATE_IP_MFC, 1, 0,
+	     0),
+	GATE(CLK_SMMU_MFCL, "smmu_mfcl", "mout_aclk333_sub", GATE_IP_MFC, 2, 0,
+	     0),
+	GATE(CLK_G3D, "g3d", "div_aclk400_g3d", GATE_IP_G3D, 0,
+	     CLK_SET_RATE_PARENT, 0),
+	GATE(CLK_ROTATOR, "rotator", "div_aclk266", GATE_IP_GEN, 1, 0, 0),
+	GATE(CLK_JPEG, "jpeg", "div_aclk166", GATE_IP_GEN, 2, 0, 0),
+	GATE(CLK_MDMA1, "mdma1", "div_aclk266", GATE_IP_GEN, 4, 0, 0),
+	GATE(CLK_SMMU_ROTATOR, "smmu_rotator", "div_aclk266", GATE_IP_GEN, 6, 0,
+	     0),
+	GATE(CLK_SMMU_JPEG, "smmu_jpeg", "div_aclk166", GATE_IP_GEN, 7, 0, 0),
+	GATE(CLK_SMMU_MDMA1, "smmu_mdma1", "div_aclk266", GATE_IP_GEN, 9, 0, 0),
+
+	GATE(CLK_PDMA0, "pdma0", "div_aclk200", GATE_IP_FSYS, 1, 0, 0),
+	GATE(CLK_PDMA1, "pdma1", "div_aclk200", GATE_IP_FSYS, 2, 0, 0),
+	GATE(CLK_SATA, "sata", "div_aclk200", GATE_IP_FSYS, 6, 0, 0),
+	GATE(CLK_USBOTG, "usbotg", "div_aclk200", GATE_IP_FSYS, 7, 0, 0),
+	GATE(CLK_MIPI_HSI, "mipi_hsi", "div_aclk200", GATE_IP_FSYS, 8, 0, 0),
+	GATE(CLK_SDMMC0, "sdmmc0", "div_aclk200", GATE_IP_FSYS, 12, 0, 0),
+	GATE(CLK_SDMMC1, "sdmmc1", "div_aclk200", GATE_IP_FSYS, 13, 0, 0),
+	GATE(CLK_SDMMC2, "sdmmc2", "div_aclk200", GATE_IP_FSYS, 14, 0, 0),
+	GATE(CLK_SDMMC3, "sdmmc3", "div_aclk200", GATE_IP_FSYS, 15, 0, 0),
+	GATE(CLK_SROMC, "sromc", "div_aclk200", GATE_IP_FSYS, 17, 0, 0),
+	GATE(CLK_USB2, "usb2", "div_aclk200", GATE_IP_FSYS, 18, 0, 0),
+	GATE(CLK_USB3, "usb3", "div_aclk200", GATE_IP_FSYS, 19, 0, 0),
+	GATE(CLK_SATA_PHYCTRL, "sata_phyctrl", "div_aclk200", GATE_IP_FSYS, 24,
+	     0, 0),
+	GATE(CLK_SATA_PHYI2C, "sata_phyi2c", "div_aclk200", GATE_IP_FSYS, 25, 0,
+	     0),
+
+	GATE(CLK_UART0, "uart0", "div_aclk66", GATE_IP_PERIC, 0, 0, 0),
+	GATE(CLK_UART1, "uart1", "div_aclk66", GATE_IP_PERIC, 1, 0, 0),
+	GATE(CLK_UART2, "uart2", "div_aclk66", GATE_IP_PERIC, 2, 0, 0),
+	GATE(CLK_UART3, "uart3", "div_aclk66", GATE_IP_PERIC, 3, 0, 0),
+	GATE(CLK_UART4, "uart4", "div_aclk66", GATE_IP_PERIC, 4, 0, 0),
+	GATE(CLK_I2C0, "i2c0", "div_aclk66", GATE_IP_PERIC, 6, 0, 0),
+	GATE(CLK_I2C1, "i2c1", "div_aclk66", GATE_IP_PERIC, 7, 0, 0),
+	GATE(CLK_I2C2, "i2c2", "div_aclk66", GATE_IP_PERIC, 8, 0, 0),
+	GATE(CLK_I2C3, "i2c3", "div_aclk66", GATE_IP_PERIC, 9, 0, 0),
+	GATE(CLK_I2C4, "i2c4", "div_aclk66", GATE_IP_PERIC, 10, 0, 0),
+	GATE(CLK_I2C5, "i2c5", "div_aclk66", GATE_IP_PERIC, 11, 0, 0),
+	GATE(CLK_I2C6, "i2c6", "div_aclk66", GATE_IP_PERIC, 12, 0, 0),
+	GATE(CLK_I2C7, "i2c7", "div_aclk66", GATE_IP_PERIC, 13, 0, 0),
+	GATE(CLK_I2C_HDMI, "i2c_hdmi", "div_aclk66", GATE_IP_PERIC, 14, 0, 0),
+	GATE(CLK_ADC, "adc", "div_aclk66", GATE_IP_PERIC, 15, 0, 0),
+	GATE(CLK_SPI0, "spi0", "div_aclk66", GATE_IP_PERIC, 16, 0, 0),
+	GATE(CLK_SPI1, "spi1", "div_aclk66", GATE_IP_PERIC, 17, 0, 0),
+	GATE(CLK_SPI2, "spi2", "div_aclk66", GATE_IP_PERIC, 18, 0, 0),
+	GATE(CLK_I2S1, "i2s1", "div_aclk66", GATE_IP_PERIC, 20, 0, 0),
+	GATE(CLK_I2S2, "i2s2", "div_aclk66", GATE_IP_PERIC, 21, 0, 0),
+	GATE(CLK_PCM1, "pcm1", "div_aclk66", GATE_IP_PERIC, 22, 0, 0),
+	GATE(CLK_PCM2, "pcm2", "div_aclk66", GATE_IP_PERIC, 23, 0, 0),
+	GATE(CLK_PWM, "pwm", "div_aclk66", GATE_IP_PERIC, 24, 0, 0),
+	GATE(CLK_SPDIF, "spdif", "div_aclk66", GATE_IP_PERIC, 26, 0, 0),
+	GATE(CLK_AC97, "ac97", "div_aclk66", GATE_IP_PERIC, 27, 0, 0),
+	GATE(CLK_HSI2C0, "hsi2c0", "div_aclk66", GATE_IP_PERIC, 28, 0, 0),
+	GATE(CLK_HSI2C1, "hsi2c1", "div_aclk66", GATE_IP_PERIC, 29, 0, 0),
+	GATE(CLK_HSI2C2, "hsi2c2", "div_aclk66", GATE_IP_PERIC, 30, 0, 0),
+	GATE(CLK_HSI2C3, "hsi2c3", "div_aclk66", GATE_IP_PERIC, 31, 0, 0),
+
+	GATE(CLK_CHIPID, "chipid", "div_aclk66", GATE_IP_PERIS, 0, 0, 0),
+	GATE(CLK_SYSREG, "sysreg", "div_aclk66", GATE_IP_PERIS, 1,
+	     CLK_IGNORE_UNUSED, 0),
+	GATE(CLK_PMU, "pmu", "div_aclk66", GATE_IP_PERIS, 2, CLK_IGNORE_UNUSED,
+	     0),
+	GATE(CLK_CMU_TOP, "cmu_top", "div_aclk66", GATE_IP_PERIS, 3,
+	     CLK_IGNORE_UNUSED, 0),
+	GATE(CLK_CMU_CORE, "cmu_core", "div_aclk66", GATE_IP_PERIS, 4,
+	     CLK_IGNORE_UNUSED, 0),
+	GATE(CLK_CMU_MEM, "cmu_mem", "div_aclk66", GATE_IP_PERIS, 5,
+	     CLK_IGNORE_UNUSED, 0),
+	GATE(CLK_TZPC0, "tzpc0", "div_aclk66", GATE_IP_PERIS, 6, 0, 0),
+	GATE(CLK_TZPC1, "tzpc1", "div_aclk66", GATE_IP_PERIS, 7, 0, 0),
+	GATE(CLK_TZPC2, "tzpc2", "div_aclk66", GATE_IP_PERIS, 8, 0, 0),
+	GATE(CLK_TZPC3, "tzpc3", "div_aclk66", GATE_IP_PERIS, 9, 0, 0),
+	GATE(CLK_TZPC4, "tzpc4", "div_aclk66", GATE_IP_PERIS, 10, 0, 0),
+	GATE(CLK_TZPC5, "tzpc5", "div_aclk66", GATE_IP_PERIS, 11, 0, 0),
+	GATE(CLK_TZPC6, "tzpc6", "div_aclk66", GATE_IP_PERIS, 12, 0, 0),
+	GATE(CLK_TZPC7, "tzpc7", "div_aclk66", GATE_IP_PERIS, 13, 0, 0),
+	GATE(CLK_TZPC8, "tzpc8", "div_aclk66", GATE_IP_PERIS, 14, 0, 0),
+	GATE(CLK_TZPC9, "tzpc9", "div_aclk66", GATE_IP_PERIS, 15, 0, 0),
+	GATE(CLK_HDMI_CEC, "hdmi_cec", "div_aclk66", GATE_IP_PERIS, 16, 0, 0),
+	GATE(CLK_MCT, "mct", "div_aclk66", GATE_IP_PERIS, 18, 0, 0),
+	GATE(CLK_WDT, "wdt", "div_aclk66", GATE_IP_PERIS, 19, 0, 0),
+	GATE(CLK_RTC, "rtc", "div_aclk66", GATE_IP_PERIS, 20, 0, 0),
+	GATE(CLK_TMU, "tmu", "div_aclk66", GATE_IP_PERIS, 21, 0, 0),
+};
+
+static const struct samsung_div_clock top_postgate_div_clks[] = {
+	DIV(0, "div_pwm", "mout_pwm", DIV_PERIC3, 0, 4),
+
+	DIV(CLK_DIV_PCM0, "div_pcm0", "sclk_audio0", DIV_MAU, 4, 8),
+	DIV(0, "div_pcm1", "sclk_audio1", DIV_PERIC4, 4, 8),
+	DIV(0, "div_pcm2", "sclk_audio2", DIV_PERIC4, 20, 8),
+
+	DIV(CLK_DIV_I2S1, "div_i2s1", "sclk_audio1", DIV_PERIC5, 0, 6),
+	DIV(CLK_DIV_I2S2, "div_i2s2", "sclk_audio2", DIV_PERIC5, 8, 6),
+
+};
+
+static const struct samsung_mux_clock top_postgate_mux_clks[] = {
+};
+
+static const struct samsung_gate_clock top_late_gate_clks[] = {
+	GATE(CLK_SCLK_PWM, "sclk_pwm", "div_pwm", SRC_MASK_PERIC0, 24,
+	     CLK_SET_RATE_PARENT, 0),
+};
+
+static const struct samsung_clk_group top_cmu_clks[] = {
+	/* CMU_TOP_CLKCOMP */
+	{ S_CLK_PLL, top_pll_clks, ARRAY_SIZE(top_pll_clks) },
+	{ S_CLK_MUX, top_mux_clks, ARRAY_SIZE(top_mux_clks) },
+	{ S_CLK_DIV, top_div_clks, ARRAY_SIZE(top_div_clks) },
+	{ S_CLK_GATE, top_early_gate_clks, ARRAY_SIZE(top_early_gate_clks) },
+	{ S_CLK_MUX, top_postdiv_mux_clks, ARRAY_SIZE(top_postdiv_mux_clks) },
+	{ S_CLK_GATE, top_gate_clks, ARRAY_SIZE(top_gate_clks) },
+	{ S_CLK_MUX, top_postgate_mux_clks, ARRAY_SIZE(top_postgate_mux_clks) },
+	{ S_CLK_DIV, top_postgate_div_clks, ARRAY_SIZE(top_postgate_div_clks) },
+	{ S_CLK_GATE, top_late_gate_clks, ARRAY_SIZE(top_late_gate_clks) },
+};
+
+/* ----------------------------- CMU_CDREX ----------------------------- */
+
+/* Register Offset definitions for CMU_CDREX (0x10030000, i.e. +0x20000) */
+#define BPLL_CON0 0x20110
+#define SRC_CDREX 0x20200
+#define PLL_DIV2_SEL 0x20a24
+
+PNAME(mout_bpll_p) = { "xxti", "fout_bpll" };
+PNAME(mout_mpll_fout_p) = { "fout_mplldiv2", "fout_mpll" };
+PNAME(mout_bpll_fout_p) = { "fout_bplldiv2", "fout_bpll" };
+
+static const struct samsung_pll_clock cdrex_pll_clks[] = {
+	PLL(pll_35xx, CLK_FOUT_BPLL, "fout_bpll", "xxti", BPLL_CON0),
+};
+
+static const struct samsung_mux_clock cdrex_mux_clks[] = {
+	MUX(0, "mout_bpll", mout_bpll_p, SRC_CDREX, 0, 1),
+	MUX(0, "mout_mpll_fout", mout_mpll_fout_p, PLL_DIV2_SEL, 4, 1),
+	MUX(0, "mout_bpll_fout", mout_bpll_fout_p, PLL_DIV2_SEL, 0,
+	    1),
+};
+
+static const struct samsung_fixed_factor_clock cdrex_ffactor_clks[] = {
+	FFACTOR(0, "fout_bplldiv2", "fout_bpll", 1, 2, 0),
+	FFACTOR(0, "fout_mplldiv2", "fout_mpll", 1, 2, 0),
+};
+
+static const struct samsung_clk_group cdrex_cmu_clks[] = {
+	/* CMU_TOP_CLKCOMP */
+	{ S_CLK_PLL, cdrex_pll_clks, ARRAY_SIZE(cdrex_pll_clks) },
+	{ S_CLK_FFACTOR, cdrex_ffactor_clks, ARRAY_SIZE(cdrex_ffactor_clks) },
+	{ S_CLK_MUX, cdrex_mux_clks, ARRAY_SIZE(cdrex_mux_clks) },
+};
+
+/* ------------------------- Single-device registration ------------------------- */
+
+static int exynos5250_clk_of_xlate(struct clk *clk,
+				   struct ofnode_phandle_args *args)
+{
+	if (args->args_count != 1) {
+		debug("Invalid args_count: %d\n", args->args_count);
+		return -EINVAL;
+	}
+
+	clk->id = args->args[0];
+
+	return 0;
+}
+
+static const struct clk_ops exynos5250_clk_ops = {
+	.set_rate = ccf_clk_set_rate,
+	.get_rate = ccf_clk_get_rate,
+	.set_parent = ccf_clk_set_parent,
+	.enable = ccf_clk_enable,
+	.disable = ccf_clk_disable,
+	.of_xlate = exynos5250_clk_of_xlate,
+	.request = samsung_clk_request,
+};
+
+static void exynos5250_register_group(struct udevice *dev, void __iomem *base,
+				      const struct samsung_clk_group *g)
+{
+	unsigned int i;
+
+	switch (g->type) {
+	case S_CLK_PLL:
+		samsung_clk_register_pll(dev, base, 0, g->clk_list, g->nr_clk);
+		break;
+	case S_CLK_MUX: {
+		const struct samsung_mux_clock *l = g->clk_list;
+
+		for (i = 0; i < g->nr_clk; i++) {
+			struct clk *clk = clk_register_mux(dev, l[i].name,
+					l[i].parent_names, l[i].num_parents,
+					l[i].flags, base + l[i].offset,
+					l[i].shift, l[i].width, l[i].mux_flags);
+			clk_dm(l[i].id, clk);
+		}
+		break;
+	}
+	case S_CLK_DIV: {
+		const struct samsung_div_clock *l = g->clk_list;
+
+		for (i = 0; i < g->nr_clk; i++) {
+			struct clk *clk = clk_register_divider(dev, l[i].name,
+					l[i].parent_name, l[i].flags,
+					base + l[i].offset, l[i].shift,
+					l[i].width, l[i].div_flags);
+			clk_dm(l[i].id, clk);
+		}
+		break;
+	}
+	case S_CLK_GATE: {
+		const struct samsung_gate_clock *l = g->clk_list;
+
+		for (i = 0; i < g->nr_clk; i++) {
+			struct clk *clk = clk_register_gate(dev, l[i].name,
+					l[i].parent_name, l[i].flags,
+					base + l[i].offset, l[i].bit_idx,
+					l[i].gate_flags, NULL);
+			clk_dm(l[i].id, clk);
+		}
+		break;
+	}
+	case S_CLK_FFACTOR: {
+		const struct samsung_fixed_factor_clock *l = g->clk_list;
+
+		for (i = 0; i < g->nr_clk; i++) {
+			struct clk *clk = clk_register_fixed_factor(dev, l[i].name,
+					l[i].parent_name, l[i].flags,
+					l[i].mult, l[i].div);
+			clk_dm(l[i].id, clk);
+		}
+		break;
+	}
+	case S_CLK_FRATE: {
+		const struct samsung_fixed_rate_clock *l = g->clk_list;
+
+		for (i = 0; i < g->nr_clk; i++) {
+			struct clk *clk = clk_register_fixed_rate(NULL, l[i].name,
+					l[i].fixed_rate);
+			clk_dm(l[i].id, clk);
+		}
+		break;
+	}
+	}
+}
+
+static void exynos5250_register_groups(struct udevice *dev, void __iomem *base,
+				       const struct samsung_clk_group *groups,
+				       unsigned int nr_groups)
+{
+	unsigned int i;
+
+	for (i = 0; i < nr_groups; i++)
+		exynos5250_register_group(dev, base, &groups[i]);
+}
+
+static int exynos5250_clk_probe(struct udevice *dev)
+{
+	void __iomem *base = dev_read_addr_ptr(dev);
+
+	if (!base)
+		return -EINVAL;
+
+	exynos5250_register_group(dev, base, &core_cmu_clks[0]);	/* PLL: fout_mpll */
+	exynos5250_register_groups(dev, base, cdrex_cmu_clks, ARRAY_SIZE(cdrex_cmu_clks));
+	exynos5250_register_group(dev, base, &core_cmu_clks[1]);	/* MUX: mout_mpll */
+	exynos5250_register_groups(dev, base, cpu_cmu_clks, ARRAY_SIZE(cpu_cmu_clks));
+	exynos5250_register_groups(dev, base, top_cmu_clks, ARRAY_SIZE(top_cmu_clks));
+	exynos5250_register_groups(dev, base, acp_cmu_clks, ARRAY_SIZE(acp_cmu_clks));
+	exynos5250_register_groups(dev, base, isp_cmu_clks, ARRAY_SIZE(isp_cmu_clks));
+
+	return 0;
+}
+
+static const struct udevice_id exynos5250_clk_ids[] = {
+	{ .compatible = "samsung,exynos5250-clock" },
+	{}
+};
+
+U_BOOT_DRIVER(exynos5250_clk) = {
+	.name = "exynos5250-clock",
+	.id = UCLASS_CLK,
+	.of_match = exynos5250_clk_ids,
+	.ops = &exynos5250_clk_ops,
+	.probe = exynos5250_clk_probe,
+	.flags = DM_FLAG_PRE_RELOC,
+};

-- 
2.56.1

