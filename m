Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635A8606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ltKznWiF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4083B82350;
	Fri, 18 Dec 2026 14:19:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E6GrKi9wVQSE; Fri, 18 Dec 2026 14:19:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B60AE82373
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603585;
	b=p6DrSegV5kxZ8QgihGNABmShETBy5Auki8ynbIXN2woGb1+Dulv0EjukbjfvB0FtHpSX
	 e5ei2JZZPPOWVQVSgxtmDnGD7IINwjpBfCG4zlTuR9eqGaQIMc805nwX2JcLxG9g1s0HZ
	 B650Mc1cpd/eKd8K65/fgqHeN1G6oTGNxEoFRoRz7nPJcOXTPlVPXkHhLz0SClLOiDyyZ
	 LpiQcgw+Tli7spf376CGKalzDSYkt6xmUbXJDoibv9W/ba6r9r+px+SFvIZWvIUHYCc8S
	 bie4q9vFqFanmmHPEnDQQToSuDKJcM71EwUVLi4Jp7Sc925yl/8P7QUalTmU8lpnWiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603585;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=g8wy1M36iD0lWA8yCWLuYbNmFjaGsDYV59yOHj8Dsbg=;
	b=GJOzx67CKOtlSJVcuRRxoU8JayMKIxjZgyPZrVlPE9wy95IIWBUco3ipeZvsAT4JDu/M
	 tTIGOXpj9llfrd+nQTzTifd5E2aFK9OGhc2t+gMElTF91188EwJZdwMMcheLcXs/TcU8A
	 sDsJ/BLksc39b+rdaPNWL8cjuJ/JWGyWhdrKoTFCx8FlOA4nM1tn0XLl1NiPTRnIqVWMh
	 726vkaWuKbrTLofsQDBH4OGbp44vKcY+mDglyibCZSMzIx9L1u3zZ2wKiMFVf586S1xYy
	 R2GAWen/mH2Nr7j5AtbAEX055VM5NtBFAVJirvxDg7trPrIa/kwgzQ/y7ENwToUsiYw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603585;
	bh=g8wy1M36iD0lWA8yCWLuYbNmFjaGsDYV59yOHj8Dsbg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ltKznWiFCIKVzMXxv0HEuixew3lpdBKsnCKfWqi+jw948LeQcA9LWHA8rnUs1me4q
	 StO9zrFEWbqOgHTEUUTBngabCnZUny1iQNSgShl6tbiAN57lKTy7hhiSnAp96nLduF
	 eSn9RVA/8jbp0JH3YJL5DrucJgd9ObBsa6SU8T7Wow1OC22GkpccziUCkfRZIXfGKL
	 4BUOx+7aBjWLuVUrXfWybosAYG7tQKnbSLiItOudjBhSkGW8jZx22Qbqhi80xFdWpy
	 pQSd/C7nIO6ynzHXTMrQ5m8cY6XsRKaxqj+9mP0sTHti9ILrHi7oN2oUBiAQfYEl4P
	 EdA1GdFlwZB5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B60AE82373;
	Fri, 18 Dec 2026 14:19:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 30C0BD7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 227EB40F8A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 83gZTmJWj6d6 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7822540E53
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7822540E53
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:26 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1D-00ASNf-34;
 Fri, 18 Dec 2026 14:29:08 +0100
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
Subject: [PATCH 03/16] dt-bindings: add the DSP Group DVF99
Date: Fri, 18 Dec 2026 14:28:46 +0100
Message-Id: <20261218132859.1113365-4-john@phrozen.org>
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

Add the clock and the reset ids of the clock management unit of the
DSP Group DVF99, and the bindings of the blocks that U-Boot uses: the
clock management unit, the UART, the pin controller and the QSPI
controller.

No bindings exist for this SoC. The bindings here are the ones that
the U-Boot drivers read.

Signed-off-by: John Crispin <john@phrozen.org>
---
 .../clock/dspg,dvf99-cmu.txt                  | 28 +++++++++
 .../pinctrl/dspg,dvf99-pinctrl.txt            | 59 ++++++++++++++++++
 .../serial/dspg,dvf99-uart.txt                | 15 +++++
 .../spi/dspg,dvf99-qspi.txt                   | 36 +++++++++++
 include/dt-bindings/clock/dspg,dvf99-cmu.h    | 60 +++++++++++++++++++
 include/dt-bindings/reset/dspg,dvf99-cmu.h    | 52 ++++++++++++++++
 6 files changed, 250 insertions(+)
 create mode 100644 doc/device-tree-bindings/clock/dspg,dvf99-cmu.txt
 create mode 100644 doc/device-tree-bindings/pinctrl/dspg,dvf99-pinctrl.txt
 create mode 100644 doc/device-tree-bindings/serial/dspg,dvf99-uart.txt
 create mode 100644 doc/device-tree-bindings/spi/dspg,dvf99-qspi.txt
 create mode 100644 include/dt-bindings/clock/dspg,dvf99-cmu.h
 create mode 100644 include/dt-bindings/reset/dspg,dvf99-cmu.h

diff --git a/doc/device-tree-bindings/clock/dspg,dvf99-cmu.txt b/doc/device-tree-bindings/clock/dspg,dvf99-cmu.txt
new file mode 100644
index 00000000000..131e4047d9a
--- /dev/null
+++ b/doc/device-tree-bindings/clock/dspg,dvf99-cmu.txt
@@ -0,0 +1,28 @@
+DSP Group DVF99 clock management unit
+
+The clock management unit (CMU) holds the PLLs, the clock dividers, the
+clock gates and the reset lines of the peripherals. It can also restart
+the system.
+
+Required properties:
+- compatible: must be "dspg,dvf99-cmu"
+- reg: address and length of the register block
+- #clock-cells: must be 1. The cell is a clock id from
+  include/dt-bindings/clock/dspg,dvf99-cmu.h
+- #reset-cells: must be 1. The cell is a reset id from
+  include/dt-bindings/reset/dspg,dvf99-cmu.h
+
+Example:
+
+	cmu: clock-controller@5300000 {
+		compatible = "dspg,dvf99-cmu";
+		reg = <0x05300000 0x100>;
+		#clock-cells = <1>;
+		#reset-cells = <1>;
+	};
+
+	uart1: serial@5a00000 {
+		compatible = "dspg,dvf99-uart";
+		reg = <0x05a00000 0x200>;
+		clocks = <&cmu DVF99_CLK_UART1>;
+	};
diff --git a/doc/device-tree-bindings/pinctrl/dspg,dvf99-pinctrl.txt b/doc/device-tree-bindings/pinctrl/dspg,dvf99-pinctrl.txt
new file mode 100644
index 00000000000..ada4759479e
--- /dev/null
+++ b/doc/device-tree-bindings/pinctrl/dspg,dvf99-pinctrl.txt
@@ -0,0 +1,59 @@
+DSP Group DVF99 pin controller and GPIO
+
+The block holds five GPIO banks, A to E, of 32 pins each. Each pin is
+either a GPIO or the pin of a peripheral. The system configuration block
+of the SoC enables the pads of a peripheral and selects between two pin
+locations where a peripheral has them.
+
+Required properties:
+- compatible: must be "dspg,dvf99-pinctrl"
+- reg: address and length of the register block
+- dspg,syscfg: phandle of the system configuration block, a node with
+  compatible = "dspg,dvf99-syscfg", "syscon"
+
+Optional properties:
+- gpio-controller: the node is a GPIO controller
+- #gpio-cells: must be 2. The first cell is the pin number, 0 to 159,
+  with bank A at 0, bank B at 32 and so on. The second cell holds the
+  flags from include/dt-bindings/gpio/gpio.h
+
+Pin configuration nodes are children of the controller. They use the
+generic pin multiplexing properties of
+dts/upstream/Bindings/pinctrl/pinmux-node.yaml:
+
+- function: one of "gpio", "uart1", "uart2", "spi1", "spi2", "i2c1",
+  "i2c2", "nand", "eth", "clk_out", "usb"
+- groups: one or more of the groups of the function
+
+Function	Groups
+gpio		every group
+uart1		uart1
+uart2		uart2, uart2_alt
+spi1		spi1, spi1_cs0
+spi2		spi2
+i2c1		i2c1
+i2c2		i2c2
+nand		nand
+eth		rgmii, rmii, mdio
+clk_out		main_clk_out
+usb		usb_vbus
+
+Example:
+
+	syscfg: syscon@5200000 {
+		compatible = "dspg,dvf99-syscfg", "syscon";
+		reg = <0x05200000 0x300>;
+	};
+
+	pinctrl: pinctrl@5000000 {
+		compatible = "dspg,dvf99-pinctrl";
+		reg = <0x05000000 0x2b0>;
+		dspg,syscfg = <&syscfg>;
+		gpio-controller;
+		#gpio-cells = <2>;
+
+		uart2_pins: uart2-pins {
+			function = "uart2";
+			groups = "uart2";
+		};
+	};
diff --git a/doc/device-tree-bindings/serial/dspg,dvf99-uart.txt b/doc/device-tree-bindings/serial/dspg,dvf99-uart.txt
new file mode 100644
index 00000000000..e3677cb8b1f
--- /dev/null
+++ b/doc/device-tree-bindings/serial/dspg,dvf99-uart.txt
@@ -0,0 +1,15 @@
+DSP Group DVF99 UART
+
+Required properties:
+- compatible: must be "dspg,dvf99-uart"
+- reg: address and length of the register block
+- clocks: the clock of the UART. The driver derives the baud rate from
+  its rate.
+
+Example:
+
+	uart1: serial@5a00000 {
+		compatible = "dspg,dvf99-uart";
+		reg = <0x05a00000 0x200>;
+		clocks = <&cmu DVF99_CLK_UART1>;
+	};
diff --git a/doc/device-tree-bindings/spi/dspg,dvf99-qspi.txt b/doc/device-tree-bindings/spi/dspg,dvf99-qspi.txt
new file mode 100644
index 00000000000..7f1a989f2ed
--- /dev/null
+++ b/doc/device-tree-bindings/spi/dspg,dvf99-qspi.txt
@@ -0,0 +1,36 @@
+DSP Group DVF99 QSPI controller
+
+The controller connects up to two SPI NOR flash chips. Each chip select
+has a memory window that maps the flash.
+
+Required properties:
+- compatible: must be "dspg,dvf99-qspi"
+- reg: address and length of the register block and of the memory window
+  of each chip select
+- reg-names: must be "qspi", "cs0", "cs1"
+- clocks: the clock of the controller
+- resets: the reset line of the controller
+- #address-cells: must be 1
+- #size-cells: must be 0
+
+The flash chips are children of the controller, as
+dts/upstream/Bindings/spi/spi-controller.yaml describes.
+
+Example:
+
+	qspi: spi@5500000 {
+		compatible = "dspg,dvf99-qspi";
+		reg = <0x05500000 0x800>, <0x80000000 0x10000000>,
+		      <0xa0000000 0x10000000>;
+		reg-names = "qspi", "cs0", "cs1";
+		clocks = <&cmu DVF99_CLK_QSPI>;
+		resets = <&cmu DVF99_RST_QSPI>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		flash@0 {
+			compatible = "jedec,spi-nor";
+			reg = <0>;
+			spi-max-frequency = <50000000>;
+		};
+	};
diff --git a/include/dt-bindings/clock/dspg,dvf99-cmu.h b/include/dt-bindings/clock/dspg,dvf99-cmu.h
new file mode 100644
index 00000000000..558f755476a
--- /dev/null
+++ b/include/dt-bindings/clock/dspg,dvf99-cmu.h
@@ -0,0 +1,60 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#ifndef _DT_BINDINGS_CLOCK_DSPG_DVF99_CMU_H
+#define _DT_BINDINGS_CLOCK_DSPG_DVF99_CMU_H
+
+#define DVF99_CLK_OSC_MAIN	0
+#define DVF99_CLK_OSC_12M	1
+#define DVF99_CLK_OSC_DECT	2
+#define DVF99_CLK_MAINCLK	3
+#define DVF99_CLK_PLL1		4
+#define DVF99_CLK_SYSCLK	5
+#define DVF99_CLK_HOSTCPU	6
+#define DVF99_CLK_AHB		7
+#define DVF99_CLK_GDMAC		8
+#define DVF99_CLK_ETHMAC	9
+#define DVF99_CLK_UART1		10
+#define DVF99_CLK_UART2		11
+#define DVF99_CLK_NFC		12
+#define DVF99_CLK_TIMER1	13
+#define DVF99_CLK_TIMER2	14
+#define DVF99_CLK_TIMER3	15
+#define DVF99_CLK_TIMER4	16
+#define DVF99_CLK_I2C1		17
+#define DVF99_CLK_I2C2		18
+#define DVF99_CLK_SPI1		19
+#define DVF99_CLK_USB20_PHY	20
+#define DVF99_CLK_USB20_MAC	21
+#define DVF99_CLK_PMU		22
+#define DVF99_CLK_SEC		23
+#define DVF99_CLK_PLL2		24
+#define DVF99_CLK_LCDC		25
+#define DVF99_CLK_RFAPU		26
+#define DVF99_CLK_APU		27
+#define DVF99_CLK_SDMMC		28
+#define DVF99_CLK_CSS		29
+#define DVF99_CLK_CSS_ARM	30
+#define DVF99_CLK_CSS_ETM	31
+#define DVF99_CLK_CSS_AHB	32
+#define DVF99_CLK_QSPI		33
+#define DVF99_CLK_SLOWCLK	34
+#define DVF99_CLK_AUDCLK	35
+#define DVF99_CLK_PLL3		36
+#define DVF99_CLK_CSS_ADPCM	37
+#define DVF99_CLK_BMP		38
+#define DVF99_CLK_CSS_DRT	39
+#define DVF99_CLK_CSS_TIMER1	40
+#define DVF99_CLK_CSS_TIMER2	41
+#define DVF99_CLK_CSS_GDMAC	42
+#define DVF99_CLK_DCLASS	43
+#define DVF99_CLK_TDM1		44
+#define DVF99_CLK_TDM2		45
+#define DVF99_CLK_RTC		46
+#define DVF99_CLK_SPI2		47
+
+#define DVF99_CLK_RMII		48
+
+#endif
diff --git a/include/dt-bindings/reset/dspg,dvf99-cmu.h b/include/dt-bindings/reset/dspg,dvf99-cmu.h
new file mode 100644
index 00000000000..3f2724fc980
--- /dev/null
+++ b/include/dt-bindings/reset/dspg,dvf99-cmu.h
@@ -0,0 +1,52 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#ifndef _DT_BINDINGS_RESET_DSPG_DVF99_CMU_H
+#define _DT_BINDINGS_RESET_DSPG_DVF99_CMU_H
+
+#define DVF99_RST_GDMAC			0
+#define DVF99_RST_CSS_ARM9		1
+#define DVF99_RST_RTC			2
+#define DVF99_RST_ETHMAC		3
+#define DVF99_RST_SECURE		4
+#define DVF99_RST_UART1			6
+#define DVF99_RST_UART2			7
+#define DVF99_RST_TDM1			9
+#define DVF99_RST_TDM2			10
+#define DVF99_RST_QSPI			11
+#define DVF99_RST_SDC			13
+#define DVF99_RST_NFC			14
+#define DVF99_RST_CSS_DCLASS		18
+#define DVF99_RST_CIU			19
+#define DVF99_RST_LCDC			21
+#define DVF99_RST_SEC			22
+#define DVF99_RST_CSS			23
+#define DVF99_RST_GPU			24
+#define DVF99_RST_MCU_ETM		27
+#define DVF99_RST_CSS_DRT		28
+#define DVF99_RST_CSS_ADPCM		29
+#define DVF99_RST_CSS_BMP		30
+#define DVF99_RST_CSS_ETM		31
+#define DVF99_RST_TIMER1_2		32
+#define DVF99_RST_TIMER3_4		33
+#define DVF99_RST_PMU			34
+#define DVF99_RST_COM_RFAPU		35
+#define DVF99_RST_I2C1			36
+#define DVF99_RST_I2C2			37
+#define DVF99_RST_SPI1			38
+#define DVF99_RST_SPI2			39
+#define DVF99_RST_SLVMII		40
+#define DVF99_RST_USB11			41
+#define DVF99_RST_MPMC_CLK		42
+#define DVF99_RST_DRAM_CTL		44
+#define DVF99_RST_CSS_TIMERS		45
+#define DVF99_RST_CSS_GDMAC		47
+#define DVF99_RST_CCU0			52
+#define DVF99_RST_USB20_MAC_RST		54
+#define DVF99_RST_USB20_MAC_PHYIF	55
+#define DVF99_RST_USB20_PHY_POR		57
+#define DVF99_RST_CORESIGHT		62
+
+#endif
-- 
2.34.1

