Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A015606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=B7nWUE4t
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4325E8235A;
	Fri, 18 Dec 2026 14:19:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HcM7tceDdHsz; Fri, 18 Dec 2026 14:19:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3047B82335
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603572;
	b=QRB8kihjbDJoA9bgxTotSBMGFSrHmDZG+RZ21UYXkkYZpxjO4+dChz57nJBCpy9keEjq
	 P9c3KSZFAjH1u2nTwzs3Vvgo5gm9noK5K5MdrkNFy+MSplkHUQolwtRaZfqZ5seUFwQQT
	 cEGDaAKJ0zWZYoGL8ii58aZaLgSr/xoEazu0pLOjUyBW8pCYGI54ASwKFYnIO0BfDcPqd
	 XC92FBps6IPFt0Y5QEin3ySJHU1Jf7wia/z0K/x+cdZMQexnMMNOIpwbZRk0fhvZcL+Vn
	 aM54lWS/0aaF9ImqY/GFEozVWY7mNe866Y43BNLbSE++DeK1OqtQq1UplFWJ8ZLIfPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603572;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QyEKP9VRskyDhANLKiGIOEYVuYqg5uiatV1psS9p/nQ=;
	b=SCkB7wlIFCoCSKbo5jSctxqSEKyzwDwMlXZRc3DGdnGbTTOwQar5+jPIXAEuL9oznXLQ
	 ir/kWsq2B4cEv/c/SOrichR7JBUi6dyxwKn/u1+5ZJK1SfseKGtUWF25wg4V1tFV9N9iK
	 zHcXdrg90TLfBg9aMBlIOXF7prDF4x3f+wVkKYv/uz6aoXKWh93KapGTitNAtYKgAypr5
	 nAUKyFBPVBqQYoYJvgr7Nv8jyk3qsayCKdKhm1Ah7EonmWvVK+ZVndd9NufzCg7fC0rY9
	 JKfRuiUmzIJA9Wrt7gvl//Fc9QhKpNEYDSHa9NV+xVIL5zm63BWIp7muaROG+4Z41Jw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603572;
	bh=QyEKP9VRskyDhANLKiGIOEYVuYqg5uiatV1psS9p/nQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B7nWUE4t/g6k/JK7sLSH9sbq3derFs0zDjHkr34aLj+k/EnAE7nkjgWMxkVPfxt/9
	 2lP/ZH3hrPiDSUjjucbN1qzmYm3anWAPldXnFvOFZ0LtVYHxmQ6md2UqwxckBrPury
	 5F5zLpKDSBIgk1K4Rkk1fFFdt5fvZpwVVZ4uukYn2ipRMcfNMo2TPRpgVuOFJfKjy3
	 gBN7aLFuLshniJ/vjj6QbdEobQCjuaRX7HqSfY1QFK3pqBgl0J2tGdz7fs52wXFwZg
	 yyjsnXQzBbq2tvr/DjL7o6rag2JqNam0HXcpelC/c79P/8lMpvmeQ8frNm9SKZ1r15
	 FsrcBde3f1bng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3047B82335;
	Fri, 18 Dec 2026 14:19:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 757DB364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 675C6402F5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qgx1re9RA_AU for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E511F40128
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E511F40128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:16 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1E-00ASNf-2m;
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
Subject: [PATCH 04/16] arm: add the DSP Group DVF99
Date: Fri, 18 Dec 2026 14:28:47 +0100
Message-Id: <20261218132859.1113365-5-john@phrozen.org>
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

The DVF99 is an ARM926EJ-S SoC of DSP Group for IP phones and
analogue telephone adapters. Its mask ROM loads a first stage of at
most 16 KiB from its boot device or from the UART to the on-chip
RAM.

Add the architecture symbol with the options that every DVF99 board
needs, the CPU information and the memory setup from the device
tree.

U-Boot proper skips lowlevel_init(): the SPL sets up the clocks and
the SDRAM. The SPL skips the CP15 setup too, because it calls
functions of the mask ROM and must keep the state that the ROM left.

Signed-off-by: John Crispin <john@phrozen.org>
---
 MAINTAINERS                                 | 11 ++++
 arch/arm/Kconfig                            | 31 +++++++++++
 arch/arm/Makefile                           |  1 +
 arch/arm/mach-dvf99/Kconfig                 |  9 ++++
 arch/arm/mach-dvf99/Makefile                |  5 ++
 arch/arm/mach-dvf99/cpu.c                   | 58 +++++++++++++++++++++
 arch/arm/mach-dvf99/include/mach/hardware.h | 16 ++++++
 7 files changed, 131 insertions(+)
 create mode 100644 arch/arm/mach-dvf99/Kconfig
 create mode 100644 arch/arm/mach-dvf99/Makefile
 create mode 100644 arch/arm/mach-dvf99/cpu.c
 create mode 100644 arch/arm/mach-dvf99/include/mach/hardware.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 3fc67d4fc6d..e74105c3e6f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -336,6 +336,17 @@ F:	drivers/mmc/ca_dw_mmc.c
 F:	drivers/spi/ca_sflash.c
 F:	drivers/net/phy/ca_phy.c
 
+ARM DSP GROUP DVF99
+M:	John Crispin <john@phrozen.org>
+S:	Maintained
+F:	arch/arm/mach-dvf99/
+F:	doc/device-tree-bindings/*/dspg,*
+F:	drivers/serial/serial_dspg.c
+F:	include/dspg_image.h
+F:	include/dt-bindings/*/dspg,*
+F:	tools/dspgimage.c
+N:	dvf99
+
 ARM FF-A
 M:	Abdellatif El Khlifi <abdellatif.elkhlifi@arm.com>
 S:	Maintained
diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 068f5d35bba..83e970a56d6 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -646,6 +646,35 @@ config ARCH_DAVINCI
 	help
 	  Support for TI's DaVinci platform.
 
+config ARCH_DVF99
+	bool "DSP Group DVF99"
+	select BINMAN
+	select CLK
+	select CPU_ARM926EJS
+	select DM
+	select DM_RESET
+	select DM_SERIAL
+	select OF_CONTROL
+	select SUPPORT_SPL
+	select SYSRESET
+	select TIMER
+	imply CMD_DM
+	imply DSPG_SERIAL
+	imply HAS_CUSTOM_SYS_INIT_SP_ADDR
+	imply PINCTRL
+	imply PINCTRL_DVF99
+	imply SKIP_LOWLEVEL_INIT_ONLY
+	imply SP804_TIMER
+	imply SPL_LIBCOMMON_SUPPORT
+	imply SPL_LIBGENERIC_SUPPORT
+	imply SPL_SERIAL
+	imply SPL_SKIP_LOWLEVEL_INIT
+	imply SYS_THUMB_BUILD
+	help
+	  Support for the DSP Group DVF99 SoCs, a family of ARM926EJ-S
+	  based SoCs for IP phones and analogue telephone adapters. The
+	  mask ROM loads an SPL of at most 16 KiB to the on-chip RAM.
+
 config ARCH_HISTB
 	bool "Hisilicon HiSTB SoCs"
 	select DM
@@ -2379,6 +2408,8 @@ source "arch/arm/mach-bcmstb/Kconfig"
 
 source "arch/arm/mach-davinci/Kconfig"
 
+source "arch/arm/mach-dvf99/Kconfig"
+
 source "arch/arm/mach-exynos/Kconfig"
 
 source "arch/arm/mach-google/Kconfig"
diff --git a/arch/arm/Makefile b/arch/arm/Makefile
index de975fc9368..9d9c0261e74 100644
--- a/arch/arm/Makefile
+++ b/arch/arm/Makefile
@@ -61,6 +61,7 @@ machine-$(CONFIG_ARCH_BCM283X)		+= bcm283x
 machine-$(CONFIG_ARCH_BCMBCA)		+= bcmbca
 machine-$(CONFIG_ARCH_BCMSTB)		+= bcmstb
 machine-$(CONFIG_ARCH_DAVINCI)		+= davinci
+machine-$(CONFIG_ARCH_DVF99)		+= dvf99
 machine-$(CONFIG_ARCH_EXYNOS)		+= exynos
 machine-$(CONFIG_ARCH_GXP)		+= hpe
 machine-$(CONFIG_ARCH_HIGHBANK)		+= highbank
diff --git a/arch/arm/mach-dvf99/Kconfig b/arch/arm/mach-dvf99/Kconfig
new file mode 100644
index 00000000000..c89aa17fadf
--- /dev/null
+++ b/arch/arm/mach-dvf99/Kconfig
@@ -0,0 +1,9 @@
+if ARCH_DVF99
+
+config SYS_SOC
+	default "dvf99"
+
+config CUSTOM_SYS_INIT_SP_ADDR
+	default 0x08010000
+
+endif
diff --git a/arch/arm/mach-dvf99/Makefile b/arch/arm/mach-dvf99/Makefile
new file mode 100644
index 00000000000..6c438d0ad7c
--- /dev/null
+++ b/arch/arm/mach-dvf99/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0+
+
+ifndef CONFIG_XPL_BUILD
+obj-y += cpu.o
+endif
diff --git a/arch/arm/mach-dvf99/cpu.c b/arch/arm/mach-dvf99/cpu.c
new file mode 100644
index 00000000000..858f6964f8f
--- /dev/null
+++ b/arch/arm/mach-dvf99/cpu.c
@@ -0,0 +1,58 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <clk.h>
+#include <cpu_func.h>
+#include <dm.h>
+#include <fdtdec.h>
+#include <init.h>
+#include <stdio.h>
+#include <asm/io.h>
+#include <mach/hardware.h>
+
+#include <dt-bindings/clock/dspg,dvf99-cmu.h>
+
+#define DVF99_SYSCFG_CHIP_ID	0x1c
+#define DVF99_SYSCFG_CHIP_REV	0x20
+#define DVF99_CHIP_ID_SHIFT	8
+
+#define HZ_PER_MHZ		1000000
+
+static ulong dvf99_clk_rate(struct udevice *cmu, unsigned long id)
+{
+	struct clk clk = { .dev = cmu, .id = id };
+
+	return clk_get_rate(&clk);
+}
+
+int print_cpuinfo(void)
+{
+	struct udevice *cmu;
+
+	printf("CPU:   DSP Group DVF%x rev %u",
+	       readl(DVF99_SYSCFG_BASE + DVF99_SYSCFG_CHIP_ID) >>
+	       DVF99_CHIP_ID_SHIFT,
+	       readl(DVF99_SYSCFG_BASE + DVF99_SYSCFG_CHIP_REV));
+
+	if (!uclass_get_device_by_driver(UCLASS_CLK, DM_DRIVER_GET(dvf99_cmu),
+					 &cmu))
+		printf(", %lu MHz, AHB %lu MHz",
+		       dvf99_clk_rate(cmu, DVF99_CLK_HOSTCPU) / HZ_PER_MHZ,
+		       dvf99_clk_rate(cmu, DVF99_CLK_AHB) / HZ_PER_MHZ);
+
+	puts("\n");
+
+	return 0;
+}
+
+int dram_init(void)
+{
+	return fdtdec_setup_mem_size_base();
+}
+
+int dram_init_banksize(void)
+{
+	return fdtdec_setup_memory_banksize();
+}
diff --git a/arch/arm/mach-dvf99/include/mach/hardware.h b/arch/arm/mach-dvf99/include/mach/hardware.h
new file mode 100644
index 00000000000..ef5c324d63c
--- /dev/null
+++ b/arch/arm/mach-dvf99/include/mach/hardware.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#ifndef __MACH_DVF99_HARDWARE_H
+#define __MACH_DVF99_HARDWARE_H
+
+#define DVF99_MPMC_BASE			0x01000000
+#define DVF99_GPIO_BASE			0x05000000
+#define DVF99_SYSCFG_BASE		0x05200000
+#define DVF99_CMU_BASE			0x05300000
+#define DVF99_UART1_BASE		0x05a00000
+#define DVF99_DAIF_BASE			0x06300000
+
+#endif
-- 
2.34.1

