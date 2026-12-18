Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDA8606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=smhAprgp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 966C782446;
	Fri, 18 Dec 2026 14:20:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xiUv5ma2hFzJ; Fri, 18 Dec 2026 14:19:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CA34882366
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603595;
	b=Uu1D1K5dOBrhw7ObLzbiP0S7ax07LBvOcxqL2sAAuhlbp+FDNAGYZWhNQ5I5Zdj8GM6n
	 +nrOq4cA03RwuhhbUh7XXX3GqVAWKYTrtTwZCIgFJikLmraxHl2IZWCpojhHCVWrydoc+
	 RRFQF74I8gao16ofuz8RcWzYrFVvjjcVHMiQ8ox1pVtEmlSKzLaALIuXuZYMOtGcXQoRi
	 nCVkKg8KY6ATqL7A5bhmKyGeEIQZQMt0anGm4x/3q1XuxW6eqQe96uQnU/Nsa75YBfGf8
	 +aUiDe0lQhw7HWDevO7dE1VbByyn5Fr3K5xgf9asHSh9H8knfAMYOWeHQR+mFVIBt3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603595;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=EDtOl3EpOZHZt7DDx/tfzOfrGJRgbDYK9pRXg8F0XZ4=;
	b=SOv6NdhOpJj4pLIxWeZ0BkzupIzSIl6ElFUuqrH6BS6UrL6JlCpl0peNV/s6p5i6gCWE
	 svgsim16XyNdxNaW5RVKHyG+gqkC7OIpfaqJBUr+bu26BMJQQ7XZRTphQ1QxCmBohwY+4
	 r8342ghZmehUhrCkBof2jE05GNa8dAUe6fjshiDheDPtTFCTLA8SllSXOS2OC+KrzrmRC
	 D7QHvKE8ns3edv3zly1sEcKYNqFHjnoOy4726R9uTWLR/5ARTo2fRFDKmzzsOQB38Rrd5
	 zPE/OdyyFbyU5acar98G9n9OjP0A25KIM5EH05vBGc1ykmB+o43i3xuoWANt36SyPFQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603595;
	bh=EDtOl3EpOZHZt7DDx/tfzOfrGJRgbDYK9pRXg8F0XZ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=smhAprgp9Fme/6AajGRYfSRPyqWOcpcePQ520bOeCJJgU7Mk7GFVRk0yTDuNMYhdq
	 eHKrVq2qRyMitCc46O+krurnb20lzyI+WkVpFoV3bcWG5iHrzdl+1UHi5FNRZGT73S
	 /ZZUy1aBbrsS1tfiVB34UDzM936F6mPz/nBaoZirKfCNRTS9TiVEqGwziVi3cKojV2
	 hyeaHI6xATJDy4Pc0d1vmt7YH5Mk2WeG/zkl3m0zEneUM2Phoey2j6oUTkZAwAlfGB
	 c3gXu/OMl7PzJmf/zkoSHYx/UZTsWwuomfICl0sHy400G3tOhgucvvl66+rGCXWpQQ
	 50Hy+3iHgertA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA34882366;
	Fri, 18 Dec 2026 14:19:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 85996D7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6C256402F5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2BTnnxxS7uOW for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 09A7640128
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 09A7640128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:38 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1I-00ASNf-1D;
 Fri, 18 Dec 2026 14:29:12 +0100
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
Subject: [PATCH 09/16] pinctrl: add a driver for the DSP Group DVF99
Date: Fri, 18 Dec 2026 14:28:52 +0100
Message-Id: <20261218132859.1113365-10-john@phrozen.org>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pin controller of the DVF99 switches each pin between its GPIO
and its peripheral function. Bits in the system configuration block
enable the pads of a peripheral, select between two pin locations and
route the main clock to a pin.

The driver binds a GPIO device to the same node.

The pad bits and the pins without a GPIO function come from pads.c
and gpio.c of the vendor U-Boot (GPL-2.0-or-later, (C) 2012 DSP
Group).

Signed-off-by: John Crispin <john@phrozen.org>
---
 drivers/pinctrl/Kconfig         |   9 +
 drivers/pinctrl/Makefile        |   1 +
 drivers/pinctrl/pinctrl-dvf99.c | 446 ++++++++++++++++++++++++++++++++
 3 files changed, 456 insertions(+)
 create mode 100644 drivers/pinctrl/pinctrl-dvf99.c

diff --git a/drivers/pinctrl/Kconfig b/drivers/pinctrl/Kconfig
index 1a8a0ea79e6..79f3f832787 100644
--- a/drivers/pinctrl/Kconfig
+++ b/drivers/pinctrl/Kconfig
@@ -225,6 +225,15 @@ config PINCTRL_AT91PIO4
 	  This option is to enable the AT91 pinctrl driver for AT91 PIO4
 	  controller which is available on SAMA5D2 SoC.
 
+config PINCTRL_DVF99
+	bool "DSP Group DVF99 pin control and GPIO driver"
+	depends on PINMUX && DM_GPIO
+	select REGMAP
+	select SYSCON
+	help
+	  Support the pin multiplexer and the GPIO banks of the DSP Group
+	  DVF99 SoCs.
+
 config PINCTRL_INTEL
 	bool "Standard Intel pin-control and pin-mux driver"
 	depends on X86
diff --git a/drivers/pinctrl/Makefile b/drivers/pinctrl/Makefile
index 23219626e39..f6ec9fdbf1d 100644
--- a/drivers/pinctrl/Makefile
+++ b/drivers/pinctrl/Makefile
@@ -19,6 +19,7 @@ obj-$(CONFIG_PINCTRL_AIROHA)		+= airoha/
 obj-$(CONFIG_PINCTRL_APPLE)		+= pinctrl-apple.o
 obj-$(CONFIG_PINCTRL_AT91)		+= pinctrl-at91.o
 obj-$(CONFIG_PINCTRL_AT91PIO4)		+= pinctrl-at91-pio4.o
+obj-$(CONFIG_PINCTRL_DVF99)		+= pinctrl-dvf99.o
 obj-$(CONFIG_PINCTRL_EXYNOS)		+= exynos/
 obj-$(CONFIG_PINCTRL_INTEL)		+= intel/
 obj-$(CONFIG_PINCTRL_K210)		+= pinctrl-k210.o
diff --git a/drivers/pinctrl/pinctrl-dvf99.c b/drivers/pinctrl/pinctrl-dvf99.c
new file mode 100644
index 00000000000..2622b969030
--- /dev/null
+++ b/drivers/pinctrl/pinctrl-dvf99.c
@@ -0,0 +1,446 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2012 DSPG Technologies GmbH
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <dm.h>
+#include <errno.h>
+#include <regmap.h>
+#include <syscon.h>
+#include <asm/gpio.h>
+#include <asm/io.h>
+#include <dm/lists.h>
+#include <dm/pinctrl.h>
+#include <linux/bitops.h>
+#include <linux/err.h>
+#include <linux/kernel.h>
+#include <linux/types.h>
+#include <vsprintf.h>
+
+#define DVF99_GPIO_DATA		0x00
+#define DVF99_GPIO_DATA_SET	0x04
+#define DVF99_GPIO_DATA_CLR	0x08
+#define DVF99_GPIO_DIR		0x0c
+#define DVF99_GPIO_DIR_OUT	0x10
+#define DVF99_GPIO_DIR_IN	0x14
+#define DVF99_GPIO_EN		0x18
+#define DVF99_GPIO_EN_SET	0x1c
+#define DVF99_GPIO_EN_CLR	0x20
+
+#define DVF99_GPIO_BANK_STRIDE	0x60
+#define DVF99_GPIO_BANKS	5
+#define DVF99_GPIO_PER_BANK	32
+#define DVF99_GPIO_NUM		(DVF99_GPIO_BANKS * DVF99_GPIO_PER_BANK)
+
+#define DVF99_SYSCFG_GCR1	0x04
+#define DVF99_SYSCFG_SPCR1	0x54
+#define DVF99_SYSCFG_SPCR2	0x58
+
+#define DVF99_GCR1_MAIN_CLK_OUT	BIT(1)
+
+#define DVF99_PAD_NONE		-1
+#define DVF99_SPCR_BITS		32
+#define DVF99_SPCR2_BIT(n)	(DVF99_SPCR_BITS + (n))
+#define DVF99_PIN_NAME_LEN	sizeof("AGPIO31")
+
+#define PIN_A(n)		(0 * DVF99_GPIO_PER_BANK + (n))
+#define PIN_B(n)		(1 * DVF99_GPIO_PER_BANK + (n))
+#define PIN_D(n)		(3 * DVF99_GPIO_PER_BANK + (n))
+#define PIN_E(n)		(4 * DVF99_GPIO_PER_BANK + (n))
+
+enum dvf99_function {
+	DVF99_FUNCTION_GPIO,
+	DVF99_FUNCTION_UART1,
+	DVF99_FUNCTION_UART2,
+	DVF99_FUNCTION_SPI1,
+	DVF99_FUNCTION_SPI2,
+	DVF99_FUNCTION_I2C1,
+	DVF99_FUNCTION_I2C2,
+	DVF99_FUNCTION_NAND,
+	DVF99_FUNCTION_ETH,
+	DVF99_FUNCTION_CLK_OUT,
+	DVF99_FUNCTION_USB,
+};
+
+struct dvf99_group {
+	const char *name;
+	const u8 *pins;
+	u8 npins;
+	u8 func;
+	s8 pad_bit;
+	s8 loc_bit;
+	bool loc;
+	u32 gcr1;
+};
+
+struct dvf99_pinctrl_priv {
+	void __iomem *base;
+	struct regmap *syscfg;
+};
+
+static const u32 dvf99_invalid_pins[DVF99_GPIO_BANKS] = {
+	0xc3f0c000, 0x780080f0, 0x00000000, 0x38000000, 0x00000000,
+};
+
+static const u8 dvf99_uart1_pins[] = { PIN_D(20), PIN_D(21) };
+static const u8 dvf99_uart2_pins[] = { PIN_E(16), PIN_E(17) };
+static const u8 dvf99_uart2_alt_pins[] = { PIN_A(28), PIN_A(29) };
+static const u8 dvf99_spi1_pins[] = { PIN_B(8), PIN_B(9), PIN_B(12) };
+static const u8 dvf99_spi1_cs0_pins[] = { PIN_B(10) };
+static const u8 dvf99_spi2_pins[] = { PIN_B(13), PIN_B(14), PIN_B(16) };
+static const u8 dvf99_i2c1_pins[] = { PIN_A(16), PIN_A(17) };
+static const u8 dvf99_i2c2_pins[] = { PIN_E(30), PIN_E(31) };
+static const u8 dvf99_nand_pins[] = {
+	PIN_A(0), PIN_A(1), PIN_A(2), PIN_A(3), PIN_A(4), PIN_A(5), PIN_A(6),
+	PIN_A(7), PIN_A(8), PIN_A(9), PIN_A(10), PIN_A(11), PIN_A(12), PIN_A(13),
+};
+
+static const u8 dvf99_rgmii_pins[] = {
+	PIN_E(0), PIN_E(1), PIN_E(2), PIN_E(3), PIN_E(4), PIN_E(5), PIN_E(7),
+	PIN_E(11), PIN_E(12), PIN_E(13), PIN_E(14), PIN_E(15),
+};
+
+static const u8 dvf99_rmii_pins[] = {
+	PIN_E(0), PIN_E(1), PIN_E(2), PIN_E(3), PIN_E(4), PIN_E(5), PIN_E(7),
+};
+
+static const u8 dvf99_mdio_pins[] = { PIN_E(8), PIN_E(9) };
+static const u8 dvf99_main_clk_out_pins[] = { PIN_B(31) };
+static const u8 dvf99_usb_vbus_pins[] = { PIN_D(26) };
+
+#define DVF99_GROUP(_name, _pins, _func, _pad)				\
+	{								\
+		.name = _name,						\
+		.pins = _pins,						\
+		.npins = ARRAY_SIZE(_pins),				\
+		.func = _func,						\
+		.pad_bit = _pad,					\
+		.loc_bit = DVF99_PAD_NONE,				\
+	}
+
+#define DVF99_GROUP_LOC(_name, _pins, _func, _pad, _loc_bit, _loc)	\
+	{								\
+		.name = _name,						\
+		.pins = _pins,						\
+		.npins = ARRAY_SIZE(_pins),				\
+		.func = _func,						\
+		.pad_bit = _pad,					\
+		.loc_bit = _loc_bit,					\
+		.loc = _loc,						\
+	}
+
+#define DVF99_GROUP_GCR1(_name, _pins, _func, _gcr1)			\
+	{								\
+		.name = _name,						\
+		.pins = _pins,						\
+		.npins = ARRAY_SIZE(_pins),				\
+		.func = _func,						\
+		.pad_bit = DVF99_PAD_NONE,				\
+		.loc_bit = DVF99_PAD_NONE,				\
+		.gcr1 = _gcr1,						\
+	}
+
+static const struct dvf99_group dvf99_groups[] = {
+	DVF99_GROUP("uart1", dvf99_uart1_pins, DVF99_FUNCTION_UART1, 26),
+	DVF99_GROUP_LOC("uart2", dvf99_uart2_pins, DVF99_FUNCTION_UART2,
+			25, 24, false),
+	DVF99_GROUP_LOC("uart2_alt", dvf99_uart2_alt_pins,
+			DVF99_FUNCTION_UART2, 25, 24, true),
+	DVF99_GROUP("spi1", dvf99_spi1_pins, DVF99_FUNCTION_SPI1, 20),
+	DVF99_GROUP("spi1_cs0", dvf99_spi1_cs0_pins, DVF99_FUNCTION_SPI1, 20),
+	DVF99_GROUP("spi2", dvf99_spi2_pins, DVF99_FUNCTION_SPI2, 19),
+	DVF99_GROUP("i2c1", dvf99_i2c1_pins, DVF99_FUNCTION_I2C1, 17),
+	DVF99_GROUP("i2c2", dvf99_i2c2_pins, DVF99_FUNCTION_I2C2, 16),
+	DVF99_GROUP("nand", dvf99_nand_pins, DVF99_FUNCTION_NAND, 27),
+	DVF99_GROUP("rgmii", dvf99_rgmii_pins, DVF99_FUNCTION_ETH, 14),
+	DVF99_GROUP("rmii", dvf99_rmii_pins, DVF99_FUNCTION_ETH, 14),
+	DVF99_GROUP("mdio", dvf99_mdio_pins, DVF99_FUNCTION_ETH, 14),
+	DVF99_GROUP_GCR1("main_clk_out", dvf99_main_clk_out_pins,
+			 DVF99_FUNCTION_CLK_OUT, DVF99_GCR1_MAIN_CLK_OUT),
+	DVF99_GROUP("usb_vbus", dvf99_usb_vbus_pins, DVF99_FUNCTION_USB,
+		    DVF99_SPCR2_BIT(5)),
+};
+
+static const char * const dvf99_functions[] = {
+	[DVF99_FUNCTION_GPIO] = "gpio",
+	[DVF99_FUNCTION_UART1] = "uart1",
+	[DVF99_FUNCTION_UART2] = "uart2",
+	[DVF99_FUNCTION_SPI1] = "spi1",
+	[DVF99_FUNCTION_SPI2] = "spi2",
+	[DVF99_FUNCTION_I2C1] = "i2c1",
+	[DVF99_FUNCTION_I2C2] = "i2c2",
+	[DVF99_FUNCTION_NAND] = "nand",
+	[DVF99_FUNCTION_ETH] = "eth",
+	[DVF99_FUNCTION_CLK_OUT] = "clk_out",
+	[DVF99_FUNCTION_USB] = "usb",
+};
+
+static void __iomem *dvf99_pin_reg(struct dvf99_pinctrl_priv *priv,
+				   unsigned int pin, unsigned int reg)
+{
+	return priv->base +
+	       (pin / DVF99_GPIO_PER_BANK) * DVF99_GPIO_BANK_STRIDE + reg;
+}
+
+static u32 dvf99_pin_bit(unsigned int pin)
+{
+	return BIT(pin % DVF99_GPIO_PER_BANK);
+}
+
+static bool dvf99_pin_test(struct dvf99_pinctrl_priv *priv, unsigned int pin,
+			   unsigned int reg)
+{
+	return readl(dvf99_pin_reg(priv, pin, reg)) & dvf99_pin_bit(pin);
+}
+
+static void dvf99_pin_write(struct dvf99_pinctrl_priv *priv, unsigned int pin,
+			    unsigned int reg)
+{
+	writel(dvf99_pin_bit(pin), dvf99_pin_reg(priv, pin, reg));
+}
+
+static bool dvf99_pin_valid(unsigned int pin)
+{
+	return pin < DVF99_GPIO_NUM &&
+	       !(dvf99_invalid_pins[pin / DVF99_GPIO_PER_BANK] &
+		 dvf99_pin_bit(pin));
+}
+
+static int dvf99_syscfg_bit_set(struct dvf99_pinctrl_priv *priv, int bit,
+				bool on)
+{
+	unsigned int reg = bit < DVF99_SPCR_BITS ? DVF99_SYSCFG_SPCR1 :
+						   DVF99_SYSCFG_SPCR2;
+	u32 mask = BIT(bit % DVF99_SPCR_BITS);
+
+	return regmap_update_bits(priv->syscfg, reg, mask, on ? mask : 0);
+}
+
+static int dvf99_get_pins_count(struct udevice *dev)
+{
+	return DVF99_GPIO_NUM;
+}
+
+static const char *dvf99_get_pin_name(struct udevice *dev,
+				      unsigned int selector)
+{
+	static char name[DVF99_PIN_NAME_LEN];
+
+	snprintf(name, sizeof(name), "%cGPIO%u",
+		 'A' + selector / DVF99_GPIO_PER_BANK,
+		 selector % DVF99_GPIO_PER_BANK);
+
+	return name;
+}
+
+static int dvf99_get_pin_muxing(struct udevice *dev, unsigned int selector,
+				char *buf, int size)
+{
+	struct dvf99_pinctrl_priv *priv = dev_get_priv(dev);
+
+	snprintf(buf, size, "%s",
+		 dvf99_pin_test(priv, selector, DVF99_GPIO_EN) ? "gpio" :
+								 "function");
+
+	return 0;
+}
+
+static int dvf99_get_groups_count(struct udevice *dev)
+{
+	return ARRAY_SIZE(dvf99_groups);
+}
+
+static const char *dvf99_get_group_name(struct udevice *dev,
+					unsigned int selector)
+{
+	return dvf99_groups[selector].name;
+}
+
+static int dvf99_get_functions_count(struct udevice *dev)
+{
+	return ARRAY_SIZE(dvf99_functions);
+}
+
+static const char *dvf99_get_function_name(struct udevice *dev,
+					   unsigned int selector)
+{
+	return dvf99_functions[selector];
+}
+
+static int dvf99_pinmux_group_set(struct udevice *dev, unsigned int group,
+				  unsigned int func)
+{
+	struct dvf99_pinctrl_priv *priv = dev_get_priv(dev);
+	const struct dvf99_group *g = &dvf99_groups[group];
+	unsigned int reg = func == DVF99_FUNCTION_GPIO ? DVF99_GPIO_EN_SET :
+							 DVF99_GPIO_EN_CLR;
+	unsigned int i;
+	int ret;
+
+	if (func != DVF99_FUNCTION_GPIO && func != g->func)
+		return -EINVAL;
+
+	for (i = 0; i < g->npins; i++)
+		dvf99_pin_write(priv, g->pins[i], reg);
+
+	if (func == DVF99_FUNCTION_GPIO)
+		return 0;
+
+	if (g->gcr1) {
+		ret = regmap_update_bits(priv->syscfg, DVF99_SYSCFG_GCR1,
+					 g->gcr1, g->gcr1);
+		if (ret)
+			return ret;
+	}
+
+	if (g->loc_bit != DVF99_PAD_NONE) {
+		ret = dvf99_syscfg_bit_set(priv, g->loc_bit, g->loc);
+		if (ret)
+			return ret;
+	}
+
+	if (g->pad_bit == DVF99_PAD_NONE)
+		return 0;
+
+	return dvf99_syscfg_bit_set(priv, g->pad_bit, true);
+}
+
+static const struct pinctrl_ops dvf99_pinctrl_ops = {
+	.get_pins_count = dvf99_get_pins_count,
+	.get_pin_name = dvf99_get_pin_name,
+	.get_pin_muxing = dvf99_get_pin_muxing,
+	.get_groups_count = dvf99_get_groups_count,
+	.get_group_name = dvf99_get_group_name,
+	.get_functions_count = dvf99_get_functions_count,
+	.get_function_name = dvf99_get_function_name,
+	.pinmux_group_set = dvf99_pinmux_group_set,
+	.set_state = pinctrl_generic_set_state,
+};
+
+static int dvf99_pinctrl_bind(struct udevice *dev)
+{
+	if (!dev_read_bool(dev, "gpio-controller"))
+		return 0;
+
+	return device_bind_driver_to_node(dev, "dvf99_gpio", "gpio",
+					  dev_ofnode(dev), NULL);
+}
+
+static int dvf99_pinctrl_probe(struct udevice *dev)
+{
+	struct dvf99_pinctrl_priv *priv = dev_get_priv(dev);
+
+	priv->base = dev_read_addr_ptr(dev);
+	if (!priv->base)
+		return -EINVAL;
+
+	priv->syscfg = syscon_regmap_lookup_by_phandle(dev, "dspg,syscfg");
+
+	return PTR_ERR_OR_ZERO(priv->syscfg);
+}
+
+static const struct udevice_id dvf99_pinctrl_ids[] = {
+	{ .compatible = "dspg,dvf99-pinctrl" },
+	{ }
+};
+
+U_BOOT_DRIVER(dvf99_pinctrl) = {
+	.name = "dvf99_pinctrl",
+	.id = UCLASS_PINCTRL,
+	.of_match = dvf99_pinctrl_ids,
+	.bind = dvf99_pinctrl_bind,
+	.probe = dvf99_pinctrl_probe,
+	.priv_auto = sizeof(struct dvf99_pinctrl_priv),
+	.ops = &dvf99_pinctrl_ops,
+};
+
+static int dvf99_gpio_request(struct udevice *dev, unsigned int offset,
+			      const char *label)
+{
+	struct dvf99_pinctrl_priv *priv = dev_get_priv(dev_get_parent(dev));
+
+	if (!dvf99_pin_valid(offset))
+		return -EINVAL;
+
+	dvf99_pin_write(priv, offset, DVF99_GPIO_EN_SET);
+
+	return 0;
+}
+
+static int dvf99_gpio_direction_input(struct udevice *dev, unsigned int offset)
+{
+	struct dvf99_pinctrl_priv *priv = dev_get_priv(dev_get_parent(dev));
+
+	dvf99_pin_write(priv, offset, DVF99_GPIO_DIR_IN);
+
+	return 0;
+}
+
+static int dvf99_gpio_set_value(struct udevice *dev, unsigned int offset,
+				int value)
+{
+	struct dvf99_pinctrl_priv *priv = dev_get_priv(dev_get_parent(dev));
+
+	dvf99_pin_write(priv, offset,
+			value ? DVF99_GPIO_DATA_SET : DVF99_GPIO_DATA_CLR);
+
+	return 0;
+}
+
+static int dvf99_gpio_direction_output(struct udevice *dev,
+				       unsigned int offset, int value)
+{
+	struct dvf99_pinctrl_priv *priv = dev_get_priv(dev_get_parent(dev));
+
+	dvf99_gpio_set_value(dev, offset, value);
+	dvf99_pin_write(priv, offset, DVF99_GPIO_DIR_OUT);
+
+	return 0;
+}
+
+static int dvf99_gpio_get_value(struct udevice *dev, unsigned int offset)
+{
+	struct dvf99_pinctrl_priv *priv = dev_get_priv(dev_get_parent(dev));
+
+	return dvf99_pin_test(priv, offset, DVF99_GPIO_DATA);
+}
+
+static int dvf99_gpio_get_function(struct udevice *dev, unsigned int offset)
+{
+	struct dvf99_pinctrl_priv *priv = dev_get_priv(dev_get_parent(dev));
+
+	if (!dvf99_pin_test(priv, offset, DVF99_GPIO_EN))
+		return GPIOF_FUNC;
+
+	if (dvf99_pin_test(priv, offset, DVF99_GPIO_DIR))
+		return GPIOF_INPUT;
+
+	return GPIOF_OUTPUT;
+}
+
+static const struct dm_gpio_ops dvf99_gpio_ops = {
+	.request = dvf99_gpio_request,
+	.direction_input = dvf99_gpio_direction_input,
+	.direction_output = dvf99_gpio_direction_output,
+	.get_value = dvf99_gpio_get_value,
+	.set_value = dvf99_gpio_set_value,
+	.get_function = dvf99_gpio_get_function,
+};
+
+static int dvf99_gpio_probe(struct udevice *dev)
+{
+	struct gpio_dev_priv *uc_priv = dev_get_uclass_priv(dev);
+
+	uc_priv->bank_name = "gpio";
+	uc_priv->gpio_count = DVF99_GPIO_NUM;
+
+	return 0;
+}
+
+U_BOOT_DRIVER(dvf99_gpio) = {
+	.name = "dvf99_gpio",
+	.id = UCLASS_GPIO,
+	.probe = dvf99_gpio_probe,
+	.ops = &dvf99_gpio_ops,
+};
-- 
2.34.1

