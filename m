Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BF5606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QAza9JJM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7F48D8238D;
	Fri, 18 Dec 2026 14:19:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SUdnmxbbYIhK; Fri, 18 Dec 2026 14:19:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CBE278233B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603589;
	b=j8SzE87U551B44XpomxL3GoNaxyq91bLc3BGyimSjmNWNab36LII2L0tyShkYAK7zpld
	 VBFrNuOLHdWvA1ggW849/uansTB4752lnF46JQwz8xWD8MHaXUOgLNRP5p0zBPYcbQCkV
	 YK5bR6wi/UdpRrXejura6CjYRxZn1Y9jTTrzDONWgat4ZvwoUggDpv4F2er5ZXrRKkPWz
	 1F3Jl/2R/p2nh92SraFqNiLMf6h3DxvdjS5G5dMzge9pxrynwVpbr4dbxsxuMihSj+5cU
	 Ikx+0LSSgEvVld/NoLIaOpBWuS5ygrjn0c1uc9eIQvG9efoZhY7kAxY6bwKkXmpuwEg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603589;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5Z+7I/94UzBjYKAt2+1rwiUXas1IWA6W4PmOQJ6HJdE=;
	b=FCDeh5jL8XEU0fIxDfxUImh/9FdmCbyD1Od5lCvf2JO/8K9xyCbgxGtCpMjyj3gexNdU
	 9ooQ/660yrl5/3sQtS5qLZs+PLk2t4w8sTxVcwh9ZfhsbLp45DevIu9OifQE5Xngn4+vs
	 RcWcxKf7qTm7djbbC8vua9d0wx5OMd7F1+P3BV4GsZC/sxxWlUQHL1Slj+rYVNuELrBXv
	 1ZMNvxO9qjpaup+uIf+KoJOMFZyOxpAetuHxAYRVxNUUu5bPRzKlCVJ8cU+mgKeKMW0pw
	 qqYlN+LR4NYH5GfViajCHemaeqxq7+HKZUxlyk2yvqwsGqghvhCuTQeqMIo5l4c6vig==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603589;
	bh=5Z+7I/94UzBjYKAt2+1rwiUXas1IWA6W4PmOQJ6HJdE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QAza9JJMFazpWv8OK+zXQrmBktpunAJm+z1VwRG7EkKiCzX7l6yoaPRjU6OLzGWT5
	 U4nJECk5vz1g7O8zSPxWEBQT5BJewaOpJV15xyqrjz95xwmdEP37V+B89nq/n6hDIY
	 gda0LxJezGHeJL2RSwhKfoIgM/aczbVB/D2UIwpLeZ1ZB2BqRDXk9LDxSnEOXZzeFm
	 uLsjpOAp0qlSb8uBu+F2LNk8+EASQFmcHXktMC4i0vi2hJ585U65BRu1iXIJSqlvEk
	 CJjrv7FDYXGQWN6Ef7wXa2Y6U7v1Cx7ssvCvf81CSiECNDoaoifMEk7TdPSE799AOQ
	 pBfSgI4C7pSeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CBE278233B;
	Fri, 18 Dec 2026 14:19:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C9BD475
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 42E4F6071A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ujzVioIaGksK for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DBEF9606F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DBEF9606F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:28 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1F-00ASNf-1p;
 Fri, 18 Dec 2026 14:29:09 +0100
From: John Crispin <john@phrozen.org>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Vignesh R <vigneshr@ti.com>
Cc: Adam Ford <aford173@gmail.com>, Alexey Charkov <alchark@flipper.net>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Andre Przywara <andre.przywara@arm.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Anton Ivanov <anton@binarly.io>, Aristo Chen <aristo.chen@canonical.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Charles Perry <charles.perry@microchip.com>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 David Lechner <dlechner@baylibre.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>,
 Guodong Xu <guodong@riscstar.com>, Heiko Schocher <hs@nabladev.com>,
 Honbo He <hehongbo918@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>, Linus Walleij <linusw@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Marek Vasut <marex@nabladev.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Michal Simek <michal.simek@amd.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Tomas Paukrt <tomaspaukrt@email.cz>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Yixun Lan <dlan@kernel.org>,
 Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: [PATCH 05/16] clk: add a driver for the DSP Group DVF99
Date: Fri, 18 Dec 2026 14:28:48 +0100
Message-Id: <20261218132859.1113365-6-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218132859.1113365-1-john@phrozen.org>
References: <20261218132859.1113365-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 14:19:24 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The clock management unit of the DVF99 holds the PLLs, the clock
gates, the reset lines of the peripherals and the software reset of
the system. Add the clock driver. It binds the reset controller and
the sysreset device of the unit to the same node, if their drivers
are enabled.

The driver reads the rates of the system clocks, of the AHB
peripherals and of the QSPI, SD/MMC and LCD clocks. It can set the
rate of the QSPI clock.

The RMII clock id sets up the 50 MHz reference clock that the SoC
drives to the PHY, with its dividers, its source switches and its
gates.

Signed-off-by: John Crispin <john@phrozen.org>
---
 drivers/clk/Kconfig     |   9 +
 drivers/clk/Makefile    |   1 +
 drivers/clk/clk-dvf99.c | 437 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 447 insertions(+)
 create mode 100644 drivers/clk/clk-dvf99.c

diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
index 4d3f5005d2e..a0293aa4e91 100644
--- a/drivers/clk/Kconfig
+++ b/drivers/clk/Kconfig
@@ -144,6 +144,15 @@ config CLK_CDCE9XX
 	  Enable the clock synthesizer driver for CDCE913/925/937/949
 	  series of chips.
 
+config CLK_DVF99
+	bool "Clock driver for DSP Group DVF99"
+	depends on CLK
+	default ARCH_DVF99
+	help
+	  Enable this to support the clocks of the clock management unit of
+	  the DSP Group DVF99 SoCs. The driver also binds the reset and the
+	  system reset drivers of the unit, if they are enabled.
+
 config CLK_ICS8N3QV01
 	bool "Enable ICS8N3QV01 VCXO driver"
 	depends on CLK
diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
index 9e19e6f6d84..8bdc65f38e1 100644
--- a/drivers/clk/Makefile
+++ b/drivers/clk/Makefile
@@ -35,6 +35,7 @@ obj-$(CONFIG_CLK_AT91) += at91/
 obj-$(CONFIG_CLK_BCM6345) += clk_bcm6345.o
 obj-$(CONFIG_CLK_BOSTON) += clk_boston.o
 obj-$(CONFIG_CLK_CDCE9XX) += clk-cdce9xx.o
+obj-$(CONFIG_CLK_DVF99) += clk-dvf99.o
 obj-$(CONFIG_CLK_EXYNOS) += exynos/
 obj-$(CONFIG_CLK_HSDK) += clk-hsdk-cgu.o
 obj-$(CONFIG_CLK_K210) += clk_k210.o
diff --git a/drivers/clk/clk-dvf99.c b/drivers/clk/clk-dvf99.c
new file mode 100644
index 00000000000..feac474faaf
--- /dev/null
+++ b/drivers/clk/clk-dvf99.c
@@ -0,0 +1,437 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <clk-uclass.h>
+#include <div64.h>
+#include <dm.h>
+#include <errno.h>
+#include <asm/io.h>
+#include <dm/lists.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/err.h>
+#include <linux/kernel.h>
+
+#include <dt-bindings/clock/dspg,dvf99-cmu.h>
+
+#define CMU_PLL1CONTROL		0x00
+#define CMU_PLL2CONTROL		0x04
+#define CMU_CPUCLKCNTRL		0x14
+#define CMU_CLKSWCNTRL		0x1c
+#define CMU_CLKDIVCNTRL1	0x20
+#define CMU_CLKDIVCNTRL2	0x24
+#define CMU_CLKDIVCNTRL3	0x28
+#define CMU_RSTSR		0x48
+#define CMU_SWCLKENR1		0x58
+
+#define CMU_RSTSR_MAINCLK_DECT	BIT(1)
+#define CMU_RSTSR_OSC_25M	BIT(2)
+
+#define CMU_PLL_PREDIV		GENMASK(4, 0)
+#define CMU_PLL_MULT		GENMASK(11, 5)
+#define CMU_PLL_POSTDIV		GENMASK(13, 12)
+#define CMU_PLL_REF		GENMASK(20, 19)
+
+#define CMU_CPUCLK_HOSTCPU_DIV	GENMASK(3, 0)
+#define CMU_CPUCLK_AHB_DIV	GENMASK(5, 4)
+#define CMU_CPUCLK_ALTSYS	GENMASK(15, 14)
+
+#define CMU_CLKSW_SYSCLK_PLL1	BIT(1)
+#define CMU_CLKSW_LCDC_PLL2	BIT(17)
+#define CMU_CLKSW_ETH_TX_SEL	BIT(23)
+#define CMU_CLKSW_ETH_RX_SEL	BIT(24)
+#define CMU_CLKSW_ETHDIV_PLL2	BIT(25)
+#define CMU_CLKSW_QSPI_PLL2	BIT(26)
+#define CMU_CLKSW_SDMMC_PLL2	BIT(27)
+#define CMU_CLKSW_ETH_RX_PAD_IN	BIT(28)
+#define CMU_CLKSW_ETH_TX_PAD_IN	BIT(29)
+#define CMU_CLKSW_ETH_TX_PAD_SRC	GENMASK(31, 30)
+
+#define CMU_CLKDIV1_LCDC	GENMASK(15, 8)
+#define CMU_CLKDIV1_ETH_EXT	BIT(23)
+#define CMU_CLKDIV1_SDMMC	GENMASK(31, 24)
+#define CMU_CLKDIV2_ETHINTDIV	GENMASK(5, 0)
+#define CMU_CLKDIV2_ETHDIV	GENMASK(23, 20)
+#define CMU_CLKDIV3_QSPI	GENMASK(15, 8)
+
+#define CMU_GATE_RMII_IF		5
+#define CMU_GATE_QSPI		11
+#define CMU_GATE_SDMMC		13
+#define CMU_GATE_LCDC		21
+#define CMU_GATE_ETHDIV		48
+#define CMU_GATE_ETHINTDIV	49
+#define CMU_GATES_PER_REG	32
+
+#define CMU_ETHDIV_MAX		16
+#define CMU_RMII_REF_RATE	50000000
+#define CMU_RMII_100M_RATE	25000000
+
+#define CMU_DIV_MAX		256
+
+#define DVF99_CLK_NUM		(DVF99_CLK_RMII + 1)
+
+#define DVF99_OSC_DECT_RATE	13824000
+#define DVF99_OSC_12M_RATE	12000000
+#define DVF99_OSC_MAIN_25M	25000000
+#define DVF99_OSC_MAIN_50M	50000000
+
+enum {
+	DVF99_ROOT_MAINCLK,
+	DVF99_ROOT_OSC_DECT,
+	DVF99_ROOT_OSC_12M,
+};
+
+struct dvf99_gate {
+	u8 bit;
+	u8 parent;
+	bool valid;
+};
+
+struct dvf99_cmu_priv {
+	void __iomem *base;
+};
+
+#define DVF99_GATE(_id, _parent, _bit) \
+	[_id] = { .bit = _bit, .parent = _parent, .valid = true }
+
+static const struct dvf99_gate dvf99_gates[DVF99_CLK_NUM] = {
+	DVF99_GATE(DVF99_CLK_GDMAC, DVF99_CLK_AHB, 0),
+	DVF99_GATE(DVF99_CLK_ETHMAC, DVF99_CLK_AHB, 3),
+	DVF99_GATE(DVF99_CLK_UART1, DVF99_CLK_AHB, 6),
+	DVF99_GATE(DVF99_CLK_UART2, DVF99_CLK_AHB, 7),
+	DVF99_GATE(DVF99_CLK_NFC, DVF99_CLK_AHB, 14),
+	DVF99_GATE(DVF99_CLK_USB20_MAC, DVF99_CLK_OSC_12M, 16),
+	DVF99_GATE(DVF99_CLK_USB20_PHY, DVF99_CLK_OSC_12M, 17),
+	DVF99_GATE(DVF99_CLK_PMU, DVF99_CLK_AHB, 20),
+	DVF99_GATE(DVF99_CLK_SEC, DVF99_CLK_AHB, 22),
+	DVF99_GATE(DVF99_CLK_RFAPU, DVF99_CLK_AHB, 25),
+	DVF99_GATE(DVF99_CLK_TIMER1, DVF99_CLK_AHB, 32),
+	DVF99_GATE(DVF99_CLK_TIMER2, DVF99_CLK_AHB, 33),
+	DVF99_GATE(DVF99_CLK_TIMER3, DVF99_CLK_AHB, 34),
+	DVF99_GATE(DVF99_CLK_TIMER4, DVF99_CLK_AHB, 35),
+	DVF99_GATE(DVF99_CLK_I2C1, DVF99_CLK_AHB, 36),
+	DVF99_GATE(DVF99_CLK_I2C2, DVF99_CLK_AHB, 37),
+	DVF99_GATE(DVF99_CLK_SPI1, DVF99_CLK_AHB, 38),
+};
+
+static const u8 dvf99_ahb_div[] = { 3, 2, 3, 4 };
+
+static ulong dvf99_osc_main_rate(struct dvf99_cmu_priv *priv)
+{
+	return readl(priv->base + CMU_RSTSR) & CMU_RSTSR_OSC_25M ?
+	       DVF99_OSC_MAIN_25M : DVF99_OSC_MAIN_50M;
+}
+
+static ulong dvf99_mainclk_rate(struct dvf99_cmu_priv *priv)
+{
+	if (readl(priv->base + CMU_RSTSR) & CMU_RSTSR_MAINCLK_DECT)
+		return DVF99_OSC_DECT_RATE;
+
+	return dvf99_osc_main_rate(priv);
+}
+
+static ulong dvf99_root_rate(struct dvf99_cmu_priv *priv, u32 sel)
+{
+	switch (sel) {
+	case DVF99_ROOT_OSC_DECT:
+		return DVF99_OSC_DECT_RATE;
+	case DVF99_ROOT_OSC_12M:
+		return DVF99_OSC_12M_RATE;
+	default:
+		return dvf99_mainclk_rate(priv);
+	}
+}
+
+static ulong dvf99_pll_rate(u32 val, ulong ref)
+{
+	u64 rate = (u64)ref * (FIELD_GET(CMU_PLL_MULT, val) + 1);
+
+	do_div(rate, FIELD_GET(CMU_PLL_PREDIV, val) + 1);
+
+	return rate >> FIELD_GET(CMU_PLL_POSTDIV, val);
+}
+
+static ulong dvf99_pll1_rate(struct dvf99_cmu_priv *priv)
+{
+	u32 val = readl(priv->base + CMU_PLL1CONTROL);
+
+	return dvf99_pll_rate(val,
+			      dvf99_root_rate(priv, FIELD_GET(CMU_PLL_REF, val)));
+}
+
+static ulong dvf99_pll2_rate(struct dvf99_cmu_priv *priv)
+{
+	return dvf99_pll_rate(readl(priv->base + CMU_PLL2CONTROL),
+			      dvf99_mainclk_rate(priv));
+}
+
+static ulong dvf99_sysclk_rate(struct dvf99_cmu_priv *priv)
+{
+	u32 cpuclk = readl(priv->base + CMU_CPUCLKCNTRL);
+
+	if (readl(priv->base + CMU_CLKSWCNTRL) & CMU_CLKSW_SYSCLK_PLL1)
+		return dvf99_pll1_rate(priv);
+
+	return dvf99_root_rate(priv, FIELD_GET(CMU_CPUCLK_ALTSYS, cpuclk));
+}
+
+static ulong dvf99_hostcpu_rate(struct dvf99_cmu_priv *priv)
+{
+	u32 cpuclk = readl(priv->base + CMU_CPUCLKCNTRL);
+
+	return dvf99_sysclk_rate(priv) /
+	       (FIELD_GET(CMU_CPUCLK_HOSTCPU_DIV, cpuclk) + 1);
+}
+
+static ulong dvf99_ahb_rate(struct dvf99_cmu_priv *priv)
+{
+	u32 cpuclk = readl(priv->base + CMU_CPUCLKCNTRL);
+
+	return dvf99_hostcpu_rate(priv) /
+	       dvf99_ahb_div[FIELD_GET(CMU_CPUCLK_AHB_DIV, cpuclk)];
+}
+
+static ulong dvf99_fast_parent_rate(struct dvf99_cmu_priv *priv, u32 pll2_sel)
+{
+	if (readl(priv->base + CMU_CLKSWCNTRL) & pll2_sel)
+		return dvf99_pll2_rate(priv);
+
+	return dvf99_sysclk_rate(priv);
+}
+
+static ulong dvf99_rate(struct dvf99_cmu_priv *priv, unsigned long id)
+{
+	u32 div;
+
+	switch (id) {
+	case DVF99_CLK_OSC_MAIN:
+		return dvf99_osc_main_rate(priv);
+	case DVF99_CLK_OSC_12M:
+		return DVF99_OSC_12M_RATE;
+	case DVF99_CLK_OSC_DECT:
+		return DVF99_OSC_DECT_RATE;
+	case DVF99_CLK_MAINCLK:
+		return dvf99_mainclk_rate(priv);
+	case DVF99_CLK_PLL1:
+		return dvf99_pll1_rate(priv);
+	case DVF99_CLK_PLL2:
+		return dvf99_pll2_rate(priv);
+	case DVF99_CLK_SYSCLK:
+		return dvf99_sysclk_rate(priv);
+	case DVF99_CLK_HOSTCPU:
+		return dvf99_hostcpu_rate(priv);
+	case DVF99_CLK_AHB:
+		return dvf99_ahb_rate(priv);
+	case DVF99_CLK_RMII:
+		return CMU_RMII_REF_RATE;
+	case DVF99_CLK_QSPI:
+		div = FIELD_GET(CMU_CLKDIV3_QSPI,
+				readl(priv->base + CMU_CLKDIVCNTRL3));
+		return dvf99_fast_parent_rate(priv, CMU_CLKSW_QSPI_PLL2) /
+		       (div + 1);
+	case DVF99_CLK_SDMMC:
+		div = FIELD_GET(CMU_CLKDIV1_SDMMC,
+				readl(priv->base + CMU_CLKDIVCNTRL1));
+		return dvf99_fast_parent_rate(priv, CMU_CLKSW_SDMMC_PLL2) /
+		       (div + 1);
+	case DVF99_CLK_LCDC:
+		div = FIELD_GET(CMU_CLKDIV1_LCDC,
+				readl(priv->base + CMU_CLKDIVCNTRL1));
+		return dvf99_fast_parent_rate(priv, CMU_CLKSW_LCDC_PLL2) /
+		       (div + 1);
+	}
+
+	if (id < DVF99_CLK_NUM && dvf99_gates[id].valid)
+		return dvf99_rate(priv, dvf99_gates[id].parent);
+
+	return -ENOENT;
+}
+
+static ulong dvf99_clk_get_rate(struct clk *clk)
+{
+	return dvf99_rate(dev_get_priv(clk->dev), clk->id);
+}
+
+static ulong dvf99_clk_set_rate(struct clk *clk, ulong rate)
+{
+	struct dvf99_cmu_priv *priv = dev_get_priv(clk->dev);
+	ulong parent;
+	u32 div, val;
+
+	if (clk->id != DVF99_CLK_QSPI)
+		return -ENOSYS;
+
+	if (!rate)
+		return -EINVAL;
+
+	parent = dvf99_fast_parent_rate(priv, CMU_CLKSW_QSPI_PLL2);
+	div = clamp(DIV_ROUND_UP(parent, rate), 1UL, (ulong)CMU_DIV_MAX);
+
+	val = readl(priv->base + CMU_CLKDIVCNTRL3) & ~CMU_CLKDIV3_QSPI;
+	writel(val | FIELD_PREP(CMU_CLKDIV3_QSPI, div - 1),
+	       priv->base + CMU_CLKDIVCNTRL3);
+
+	return parent / div;
+}
+
+static void dvf99_gate_set(struct dvf99_cmu_priv *priv, unsigned int bit,
+			   bool on)
+{
+	void __iomem *reg = priv->base + CMU_SWCLKENR1 +
+			    bit / CMU_GATES_PER_REG * sizeof(u32);
+	u32 mask = BIT(bit % CMU_GATES_PER_REG);
+
+	if (on)
+		setbits_le32(reg, mask);
+	else
+		clrbits_le32(reg, mask);
+}
+
+static int dvf99_ethdiv_set(struct dvf99_cmu_priv *priv, u32 pll2_sel)
+{
+	ulong parent = pll2_sel ? dvf99_pll2_rate(priv) :
+				  dvf99_sysclk_rate(priv);
+	u32 div = parent / CMU_RMII_REF_RATE;
+
+	if (!div || div > CMU_ETHDIV_MAX || parent % CMU_RMII_REF_RATE)
+		return -EINVAL;
+
+	clrsetbits_le32(priv->base + CMU_CLKSWCNTRL, CMU_CLKSW_ETHDIV_PLL2,
+			pll2_sel);
+	clrsetbits_le32(priv->base + CMU_CLKDIVCNTRL2, CMU_CLKDIV2_ETHDIV,
+			FIELD_PREP(CMU_CLKDIV2_ETHDIV, div - 1));
+
+	return 0;
+}
+
+static int dvf99_rmii_enable(struct dvf99_cmu_priv *priv)
+{
+	int ret;
+
+	ret = dvf99_ethdiv_set(priv, CMU_CLKSW_ETHDIV_PLL2);
+	if (ret)
+		ret = dvf99_ethdiv_set(priv, 0);
+	if (ret)
+		return ret;
+
+	clrbits_le32(priv->base + CMU_CLKDIVCNTRL1, CMU_CLKDIV1_ETH_EXT);
+	dvf99_gate_set(priv, CMU_GATE_ETHDIV, true);
+
+	clrsetbits_le32(priv->base + CMU_CLKSWCNTRL,
+			CMU_CLKSW_ETH_TX_PAD_SRC | CMU_CLKSW_ETH_TX_PAD_IN,
+			CMU_CLKSW_ETH_TX_SEL | CMU_CLKSW_ETH_RX_SEL |
+			CMU_CLKSW_ETH_RX_PAD_IN);
+
+	dvf99_gate_set(priv, CMU_GATE_ETHINTDIV, true);
+
+	clrsetbits_le32(priv->base + CMU_CLKDIVCNTRL2, CMU_CLKDIV2_ETHINTDIV,
+			FIELD_PREP(CMU_CLKDIV2_ETHINTDIV,
+				   CMU_RMII_REF_RATE / CMU_RMII_100M_RATE - 1));
+
+	dvf99_gate_set(priv, CMU_GATE_RMII_IF, true);
+
+	return 0;
+}
+
+static int dvf99_gate_bit(unsigned long id)
+{
+	switch (id) {
+	case DVF99_CLK_QSPI:
+		return CMU_GATE_QSPI;
+	case DVF99_CLK_SDMMC:
+		return CMU_GATE_SDMMC;
+	case DVF99_CLK_LCDC:
+		return CMU_GATE_LCDC;
+	}
+
+	if (id < DVF99_CLK_NUM && dvf99_gates[id].valid)
+		return dvf99_gates[id].bit;
+
+	return -ENOENT;
+}
+
+static int dvf99_clk_gate(struct clk *clk, bool on)
+{
+	struct dvf99_cmu_priv *priv = dev_get_priv(clk->dev);
+	int bit = dvf99_gate_bit(clk->id);
+
+	if (clk->id == DVF99_CLK_RMII && on)
+		return dvf99_rmii_enable(priv);
+
+	if (clk->id == DVF99_CLK_RMII)
+		bit = CMU_GATE_RMII_IF;
+
+	if (bit < 0)
+		return IS_ERR_VALUE(dvf99_rate(priv, clk->id)) ? -ENOENT : 0;
+
+	dvf99_gate_set(priv, bit, on);
+
+	return 0;
+}
+
+static int dvf99_clk_enable(struct clk *clk)
+{
+	return dvf99_clk_gate(clk, true);
+}
+
+static int dvf99_clk_disable(struct clk *clk)
+{
+	return dvf99_clk_gate(clk, false);
+}
+
+static const struct clk_ops dvf99_clk_ops = {
+	.get_rate = dvf99_clk_get_rate,
+	.set_rate = dvf99_clk_set_rate,
+	.enable = dvf99_clk_enable,
+	.disable = dvf99_clk_disable,
+};
+
+static int dvf99_cmu_bind(struct udevice *dev)
+{
+	int ret;
+
+	if (CONFIG_IS_ENABLED(RESET_DVF99)) {
+		ret = device_bind_driver_to_node(dev, "dvf99_reset", "reset",
+						 dev_ofnode(dev), NULL);
+		if (ret)
+			return ret;
+	}
+
+	if (CONFIG_IS_ENABLED(SYSRESET_DVF99)) {
+		ret = device_bind_driver_to_node(dev, "dvf99_sysreset",
+						 "sysreset", dev_ofnode(dev),
+						 NULL);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int dvf99_cmu_probe(struct udevice *dev)
+{
+	struct dvf99_cmu_priv *priv = dev_get_priv(dev);
+
+	priv->base = dev_read_addr_ptr(dev);
+	if (!priv->base)
+		return -EINVAL;
+
+	return 0;
+}
+
+static const struct udevice_id dvf99_cmu_ids[] = {
+	{ .compatible = "dspg,dvf99-cmu" },
+	{ }
+};
+
+U_BOOT_DRIVER(dvf99_cmu) = {
+	.name = "dvf99_cmu",
+	.id = UCLASS_CLK,
+	.of_match = dvf99_cmu_ids,
+	.bind = dvf99_cmu_bind,
+	.probe = dvf99_cmu_probe,
+	.priv_auto = sizeof(struct dvf99_cmu_priv),
+	.ops = &dvf99_clk_ops,
+};
-- 
2.34.1

