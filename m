Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEFD606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NTDmWPa+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4A5782337;
	Fri, 18 Dec 2026 14:19:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ENyVG37lknbl; Fri, 18 Dec 2026 14:19:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 44C8B82329
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603569;
	b=gNccW3YLIFyq74UHy6l0dl/cK8/+FI4B9jw2kABCc22UqS3aSH7jMS2MaLTJQJRmb5v8
	 apMM4/EOQnmZU273Z5m/7kGBFXe+Ml8Q+SjFtYM3tigx87eOLrw+R0vsYPOrPriY1ncO7
	 SqdxF+Nsks+yJQ/48CmERa+DdpKfqaCZKqE69navdZ0DhU2wwh4W/1p7sV21pEgiy7ivr
	 EQuQ9kNCI6U4byUFCtsRsZxuAXLPzC9BvNIt6O1DfVjfvLKKzYUcYj1aWQNrZt1jnXmWt
	 6e0IUV/0Jad2bnd7Yc336STcRLX3VIpr6SGbC63mg6EaLf3OTmk4XEa3BQfALoCZpzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603569;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4bZGFkxsOCILodl3G/4UTm1KMfwLI+dgaXAB15yfoOs=;
	b=V6FDGDwJ1AYajKjq51GWaqF18LfPbVobKu/BJLFAcrJNM4bwmSwBUYn9c+4WKvjzZLZZ
	 99E9AG5Hy7vy4ts9y0bgMhemY1Fx3cYXqBp0lK4lOpcORFNmJkqJIxpURR5p24FmLOE4i
	 tLbXQ6+3xGVP+9589gVJien0buDQO6GjKEmQkKX24obFbaR87svl9SUDbNvf/cE9D1C+y
	 OfiHbtB/poCavhJzueKn0grD+ueS/igFlqWdbSze5xpnaidvQEKvsi4zgGc0M8hqnFUIi
	 eVLnAPoBjAGcrgLj65zQ0tUMD4e1FvWY4l4VffUuprrz7ZapPiKwuxORzP/blRZjngw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603569;
	bh=4bZGFkxsOCILodl3G/4UTm1KMfwLI+dgaXAB15yfoOs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NTDmWPa+iHLohVb1jz2/YTzk4b4/0oZV2FxI7WeRLAG8xZvBMKIQvaInYw8ObRWcK
	 QYDncRzu14oEF65Zb6XsrquacuVhm2W1A6Gvgjvyb+rCF//zH+XeH7/APs2cyWuD15
	 ZGIbIe6kqsWrYDVwSrsVL+hyQ0mPfv0DHrdNXYFB/FqCSLuh43gZnZGlvDuR6hsBq2
	 TwgD8Jxbd60AIh9TCbTJrF37K9ABXxXkeFFy+ukNcZSeMn+RO5f0CoAGFWsk/qKqiF
	 gsk5uGkM/9R38STZnKckkyjAkuSJajWEi2QDmHxt3q6QbQDoFTIqJgnNtfHrqOx9z0
	 64szVxOGHWS/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 44C8B82329;
	Fri, 18 Dec 2026 14:19:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 53CE225C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3AB4D6071A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5WC-1x67LXav for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 34378606F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 34378606F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:11 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1M-00ASNf-2F;
 Fri, 18 Dec 2026 14:29:16 +0100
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
Subject: [PATCH 15/16] board: grandstream: add the HT813
Date: Fri, 18 Dec 2026 14:28:58 +0100
Message-Id: <20261218132859.1113365-16-john@phrozen.org>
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

The Grandstream HT813 is an analogue telephone adapter with a DSP
Group DVF99, 32 MiB of SDR SDRAM, 16 MiB of SPI NOR flash and an
RTL8304MB switch.

Add the device tree, the SPL values of the board (core voltage, PLL
factors, SDRAM geometry) and the default environment. binman writes
the two images that the mask ROM and the SPL load: u-boot-spl-dspg.bin
for flash offset 0 and u-boot-dspg.bin for flash offset 0x20000.

The boot command reads a FIT image from flash offset 0x60000. The
board has 32 MiB of RAM, a U-Boot partition of 256 KiB and no block
device, so standard boot is off.

The partitions "factory" and "nvram" hold data of the vendor firmware
and stay in place.

Signed-off-by: John Crispin <john@phrozen.org>
---
 arch/arm/dts/Makefile                         |  2 +
 .../dts/dvf99-grandstream-ht813-u-boot.dtsi   | 51 ++++++++++++
 arch/arm/dts/dvf99-grandstream-ht813.dts      | 80 +++++++++++++++++++
 arch/arm/mach-dvf99/Kconfig                   | 13 +++
 board/grandstream/ht813/Kconfig               | 12 +++
 board/grandstream/ht813/MAINTAINERS           |  8 ++
 board/grandstream/ht813/Makefile              |  7 ++
 board/grandstream/ht813/ht813.c               | 11 +++
 board/grandstream/ht813/ht813.env             |  4 +
 board/grandstream/ht813/spl.c                 | 16 ++++
 configs/grandstream_ht813_defconfig           | 49 ++++++++++++
 include/configs/ht813.h                       | 11 +++
 12 files changed, 264 insertions(+)
 create mode 100644 arch/arm/dts/dvf99-grandstream-ht813-u-boot.dtsi
 create mode 100644 arch/arm/dts/dvf99-grandstream-ht813.dts
 create mode 100644 board/grandstream/ht813/Kconfig
 create mode 100644 board/grandstream/ht813/MAINTAINERS
 create mode 100644 board/grandstream/ht813/Makefile
 create mode 100644 board/grandstream/ht813/ht813.c
 create mode 100644 board/grandstream/ht813/ht813.env
 create mode 100644 board/grandstream/ht813/spl.c
 create mode 100644 configs/grandstream_ht813_defconfig
 create mode 100644 include/configs/ht813.h

diff --git a/arch/arm/dts/Makefile b/arch/arm/dts/Makefile
index 3279c168e74..4925c39fb32 100644
--- a/arch/arm/dts/Makefile
+++ b/arch/arm/dts/Makefile
@@ -1110,6 +1110,8 @@ dtb-$(CONFIG_TARGET_PRESIDIO_ASIC) += ca-presidio-engboard.dtb
 
 dtb-$(CONFIG_TARGET_GXP) += hpe-bmc-dl360gen10.dts
 
+dtb-$(CONFIG_ARCH_DVF99) += dvf99-grandstream-ht813.dtb
+
 dtb-$(CONFIG_TARGET_IMX8MM_CL_IOT_GATE) += imx8mm-cl-iot-gate.dtb \
 					imx8mm-cl-iot-gate-ied.dtbo \
 					imx8mm-cl-iot-gate-ied-adc0.dtbo \
diff --git a/arch/arm/dts/dvf99-grandstream-ht813-u-boot.dtsi b/arch/arm/dts/dvf99-grandstream-ht813-u-boot.dtsi
new file mode 100644
index 00000000000..0940a8841fb
--- /dev/null
+++ b/arch/arm/dts/dvf99-grandstream-ht813-u-boot.dtsi
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <linux/stringify.h>
+
+/ {
+	binman {
+		multiple-images;
+
+		spl {
+			filename = "u-boot-spl-dspg.bin";
+
+			mkimage {
+				args = "-T", "dspgimage";
+
+				u-boot-spl {
+				};
+			};
+		};
+
+		u-boot {
+			filename = "u-boot-dspg.bin";
+
+			mkimage {
+				args = "-T", "dspgimage",
+				       "-a", __stringify(CONFIG_TEXT_BASE);
+
+				u-boot {
+				};
+			};
+		};
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&cmu {
+	bootph-all;
+};
+
+&timer {
+	bootph-all;
+};
+
+&uart1 {
+	bootph-all;
+};
diff --git a/arch/arm/dts/dvf99-grandstream-ht813.dts b/arch/arm/dts/dvf99-grandstream-ht813.dts
new file mode 100644
index 00000000000..5b27155c78a
--- /dev/null
+++ b/arch/arm/dts/dvf99-grandstream-ht813.dts
@@ -0,0 +1,80 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+/dts-v1/;
+
+#include "dvf99.dtsi"
+
+/ {
+	model = "Grandstream HT813";
+	compatible = "grandstream,ht813", "dspg,dvf99";
+
+	aliases {
+		serial0 = &uart1;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@c8000000 {
+		device_type = "memory";
+		reg = <0xc8000000 0x02000000>;
+	};
+};
+
+&uart1 {
+	status = "okay";
+};
+
+&qspi {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <50000000>;
+
+		partitions {
+			compatible = "fixed-partitions";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			partition@0 {
+				label = "spl";
+				reg = <0x000000 0x004000>;
+				read-only;
+			};
+
+			partition@4000 {
+				label = "factory";
+				reg = <0x004000 0x00c000>;
+				read-only;
+			};
+
+			partition@10000 {
+				label = "nvram";
+				reg = <0x010000 0x010000>;
+				read-only;
+			};
+
+			partition@20000 {
+				label = "u-boot";
+				reg = <0x020000 0x040000>;
+				read-only;
+			};
+
+			partition@60000 {
+				label = "firmware";
+				reg = <0x060000 0xf5e000>;
+			};
+
+			partition@fbe000 {
+				label = "u-boot-env";
+				reg = <0xfbe000 0x002000>;
+			};
+		};
+	};
+};
diff --git a/arch/arm/mach-dvf99/Kconfig b/arch/arm/mach-dvf99/Kconfig
index 20189f01c46..9f9b63036ed 100644
--- a/arch/arm/mach-dvf99/Kconfig
+++ b/arch/arm/mach-dvf99/Kconfig
@@ -1,5 +1,16 @@
 if ARCH_DVF99
 
+choice
+	prompt "DVF99 board select"
+
+config TARGET_GRANDSTREAM_HT813
+	bool "Grandstream HT813"
+	help
+	  Analogue telephone adapter with one FXS port, one FXO port,
+	  32 MiB of SDRAM, 16 MiB of SPI NOR flash and an RTL8304MB switch.
+
+endchoice
+
 config SYS_SOC
 	default "dvf99"
 
@@ -16,4 +27,6 @@ config DVF99_SPL_LOADER_OFFSET
 	  address that the header names. If the image is not valid, the SPL
 	  waits for an image on XMODEM.
 
+source "board/grandstream/ht813/Kconfig"
+
 endif
diff --git a/board/grandstream/ht813/Kconfig b/board/grandstream/ht813/Kconfig
new file mode 100644
index 00000000000..5935bae86ab
--- /dev/null
+++ b/board/grandstream/ht813/Kconfig
@@ -0,0 +1,12 @@
+if TARGET_GRANDSTREAM_HT813
+
+config SYS_BOARD
+	default "ht813"
+
+config SYS_VENDOR
+	default "grandstream"
+
+config SYS_CONFIG_NAME
+	default "ht813"
+
+endif
diff --git a/board/grandstream/ht813/MAINTAINERS b/board/grandstream/ht813/MAINTAINERS
new file mode 100644
index 00000000000..86109c472f7
--- /dev/null
+++ b/board/grandstream/ht813/MAINTAINERS
@@ -0,0 +1,8 @@
+GRANDSTREAM HT813
+M:	John Crispin <john@phrozen.org>
+S:	Maintained
+F:	arch/arm/dts/dvf99-grandstream-ht813*
+F:	board/grandstream/ht813/
+F:	configs/grandstream_ht813_defconfig
+F:	doc/board/grandstream/
+F:	include/configs/ht813.h
diff --git a/board/grandstream/ht813/Makefile b/board/grandstream/ht813/Makefile
new file mode 100644
index 00000000000..50644f85c89
--- /dev/null
+++ b/board/grandstream/ht813/Makefile
@@ -0,0 +1,7 @@
+# SPDX-License-Identifier: GPL-2.0+
+
+ifdef CONFIG_XPL_BUILD
+obj-y += spl.o
+else
+obj-y += ht813.o
+endif
diff --git a/board/grandstream/ht813/ht813.c b/board/grandstream/ht813/ht813.c
new file mode 100644
index 00000000000..fbf4f674069
--- /dev/null
+++ b/board/grandstream/ht813/ht813.c
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <init.h>
+
+int board_init(void)
+{
+	return 0;
+}
diff --git a/board/grandstream/ht813/ht813.env b/board/grandstream/ht813/ht813.env
new file mode 100644
index 00000000000..abbfe2ea8b8
--- /dev/null
+++ b/board/grandstream/ht813/ht813.env
@@ -0,0 +1,4 @@
+firmware_offset=0x60000
+boot_flash=sf probe && sf read ${loadaddr} ${firmware_offset} 0x40 &&
+	fdt addr ${loadaddr} && fdt header get fitsize totalsize &&
+	sf read ${loadaddr} ${firmware_offset} ${fitsize} && bootm ${loadaddr}
diff --git a/board/grandstream/ht813/spl.c b/board/grandstream/ht813/spl.c
new file mode 100644
index 00000000000..6ca27496e38
--- /dev/null
+++ b/board/grandstream/ht813/spl.c
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <mach/spl.h>
+
+const struct dvf99_spl_config dvf99_spl_config = {
+	.vcore_mv = 1200,
+	.pll1 = { .prediv = 1, .mult = 16 },
+	.pll2 = { .prediv = 1, .mult = 20, .postdiv = 1 },
+	.pll3 = { .prediv = 2, .mult = 73, .postdiv = 1, .band = 1 },
+	.sdram_config = DVF99_MPMC_CONFIG_256M_16BIT,
+	.sdram_rascas = DVF99_MPMC_RASCAS_CL3,
+	.sdram_mode = DVF99_MPMC_MODE_CL3_BURST2,
+};
diff --git a/configs/grandstream_ht813_defconfig b/configs/grandstream_ht813_defconfig
new file mode 100644
index 00000000000..63bbccb43fe
--- /dev/null
+++ b/configs/grandstream_ht813_defconfig
@@ -0,0 +1,49 @@
+CONFIG_ARM=y
+CONFIG_ARCH_DVF99=y
+CONFIG_TEXT_BASE=0xc8400000
+CONFIG_SYS_MALLOC_LEN=0x200000
+CONFIG_NR_DRAM_BANKS=1
+CONFIG_ENV_SIZE=0x2000
+CONFIG_ENV_OFFSET=0xfbe000
+CONFIG_ENV_SECT_SIZE=0x1000
+CONFIG_DM_GPIO=y
+CONFIG_DEFAULT_DEVICE_TREE="dvf99-grandstream-ht813"
+CONFIG_SYS_LOAD_ADDR=0xc9000000
+CONFIG_SPL=y
+CONFIG_LTO=y
+CONFIG_STACK_SIZE=0x100000
+CONFIG_FIT=y
+CONFIG_BOOTDELAY=3
+CONFIG_USE_BOOTCOMMAND=y
+CONFIG_BOOTCOMMAND="run boot_flash"
+CONFIG_SPL_NO_BSS_LIMIT=y
+# CONFIG_SPL_SEPARATE_BSS is not set
+CONFIG_HUSH_PARSER=y
+CONFIG_SYS_PROMPT="HT813 # "
+# CONFIG_BOOTM_PLAN9 is not set
+# CONFIG_BOOTM_RTEMS is not set
+# CONFIG_BOOTM_VXWORKS is not set
+# CONFIG_CMD_ELF is not set
+# CONFIG_CMD_XIMG is not set
+# CONFIG_CMD_EXPORTENV is not set
+# CONFIG_CMD_IMPORTENV is not set
+# CONFIG_CMD_EDITENV is not set
+CONFIG_CMD_CLK=y
+CONFIG_CMD_GPIO=y
+# CONFIG_CMD_LOADB is not set
+# CONFIG_CMD_LOADS is not set
+CONFIG_CMD_MTD=y
+# CONFIG_CMD_PINMUX is not set
+# CONFIG_CMD_SOURCE is not set
+# CONFIG_CMD_SETEXPR is not set
+CONFIG_ENV_IS_IN_SPI_FLASH=y
+CONFIG_NO_NET=y
+# CONFIG_MMC is not set
+CONFIG_MTD=y
+CONFIG_DM_MTD=y
+CONFIG_DM_SPI_FLASH=y
+CONFIG_SPI_FLASH_EON=y
+CONFIG_SPI_FLASH_MTD=y
+CONFIG_SPI=y
+CONFIG_DM_SPI=y
+CONFIG_DVF99_QSPI=y
diff --git a/include/configs/ht813.h b/include/configs/ht813.h
new file mode 100644
index 00000000000..5ed3464e7a7
--- /dev/null
+++ b/include/configs/ht813.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#ifndef __CONFIG_HT813_H
+#define __CONFIG_HT813_H
+
+#define CFG_SYS_SDRAM_BASE	0xc8000000
+
+#endif
-- 
2.34.1

