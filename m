Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2689C606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Q4owNJAV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 00C468232C;
	Fri, 18 Dec 2026 14:19:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fTlF6eNpTMOe; Fri, 18 Dec 2026 14:19:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 25E928231C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603567;
	b=cBhq0jRKAFM48pHvCxU2idbpztFE9mVxQPYChU8tc0Kv2S8qXI5gXjh1jBftERRTlrlC
	 qQ0KlvKuIGCBnjjwUnEzA5F/89Vc0ToNRr+dC7PbyNaYVNSgRIrd++7B6ZuRiwov0Yrlo
	 3BNdEu4A6CRgByKwcnZFYB1W+lm7uzQqQlZdWoMTogYiN+ZeT+VhBm/PByJX4++6FHOHe
	 Md+MAouHIHexc1DtW3ujC6uiml/1X+SGU5kQJj/DC6GmAmlU00Zcz0HGxEfe+V4QE/dHh
	 RE+eveUaTM0vAhs9sWKCybn7i1FqlGs52gd37txLuBgh21q6I4LvBoEuZc4EIM5p1ug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603567;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=DYowtl9BMKklcyYMc10vu88MkJP6YGECqN9EKqJoQ/U=;
	b=HcBglNkwnmvgSotkt1dkrGnrh9mxgLIeEGPx1KVtSmx8wCDuP8Oatq3QNU2zwfqOnKUz
	 yUJQc6zkFr8rzauxW1JXjml+cOQkQ6JvkIK2K88ap6+l6wyFto9uQJPepsnXc30r0CWgv
	 cAI8gX7lasxKwvTLaXa2cZR2V5PhP6xsSnhoYEMtgbHmCSTCRMw+/0inSqRqlf0zQTM7W
	 y9e+8EpiLn1lucAcqPl9e9oNZlt0kTsUh8p2WLs0Rx+/YZGYfNxjgM5kwa94AEou4eGZj
	 7W0avBuKRoIqian1QVKuqED9dyfhvEtCFX/DcrkRUsti/rIk6EpKfawZrQ6tzjDl9ug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603567;
	bh=DYowtl9BMKklcyYMc10vu88MkJP6YGECqN9EKqJoQ/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Q4owNJAVDOh6q7RzCK4BHkuzoQz6YaupfslzDc5MjMGowsKJRMJVXuoAyqkb15PzY
	 WvZPkhVsERMhZIiTS1nCMwnuBQvbcktPWogQHBEP7qL0Myro3QKWr1j2uVOLXjOvi1
	 7XzKq1k01JO4FwgzzQlb9ceccVYtE1Y/dOBqc1HUD5Trjk8t6fVLDe2lKGFaRY7itF
	 9sX9hqFUVtjHkKdh8JNJXy9TaXhzuaAZrXiThLjlOB0Y47i70D7LCDAdZfSTaOeFpb
	 Klq628pIMoq+LgErfvtYylNI0dyNXmr4SEm5MvWJew8sJ/uoQIPqOY44td1H3Dcpav
	 eBJPzBQRml/fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 25E928231C;
	Fri, 18 Dec 2026 14:19:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D3D9B25C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BA08A60833
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ph_-Ogo9RRNA for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 05E416071A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 05E416071A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:10 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1L-00ASNf-32;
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
Subject: [PATCH 14/16] arm: dvf99: add an SPL
Date: Fri, 18 Dec 2026 14:28:57 +0100
Message-Id: <20261218132859.1113365-15-john@phrozen.org>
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

The mask ROM loads a first stage of up to 16 KiB to the on-chip RAM
at 0x08000000. It passes a table of ROM functions in r1 and the boot
selector in r2. Add an SPL for that stage.

board_init_f() sets up the regulators, the PLLs, the UART and the SDR
SDRAM. The board supplies the core voltage, the PLL factors and the
SDRAM values in a structure. The SPL framework then loads U-Boot
through one of two load methods: the read function of the mask ROM,
or the XMODEM receiver of the mask ROM. The boot order is flash, then
XMODEM. If the mask ROM started from the UART, the SPL uses XMODEM
only.

The SPL has no driver model, to stay small: the binary of the first
board is 4784 bytes.

The register sequences follow Bootastic, the first stage of the
vendor (GPL-2.0-or-later, DSPG Technologies GmbH). The source has no
release tag; its Makefile names the version "master".

Signed-off-by: John Crispin <john@phrozen.org>
---
 arch/arm/mach-dvf99/Kconfig            |  10 +
 arch/arm/mach-dvf99/Makefile           |   5 +-
 arch/arm/mach-dvf99/boot_params.S      |  14 +
 arch/arm/mach-dvf99/include/mach/spl.h |  41 ++
 arch/arm/mach-dvf99/spl.c              | 539 +++++++++++++++++++++++++
 common/spl/Kconfig                     |   2 +
 6 files changed, 610 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/mach-dvf99/boot_params.S
 create mode 100644 arch/arm/mach-dvf99/include/mach/spl.h
 create mode 100644 arch/arm/mach-dvf99/spl.c

diff --git a/arch/arm/mach-dvf99/Kconfig b/arch/arm/mach-dvf99/Kconfig
index c89aa17fadf..20189f01c46 100644
--- a/arch/arm/mach-dvf99/Kconfig
+++ b/arch/arm/mach-dvf99/Kconfig
@@ -6,4 +6,14 @@ config SYS_SOC
 config CUSTOM_SYS_INIT_SP_ADDR
 	default 0x08010000
 
+config DVF99_SPL_LOADER_OFFSET
+	hex "Offset of the U-Boot image on the boot device"
+	depends on SPL
+	default 0x20000
+	help
+	  Offset of the DSPG image header of U-Boot on the boot device. The
+	  SPL reads the header through the mask ROM and loads U-Boot to the
+	  address that the header names. If the image is not valid, the SPL
+	  waits for an image on XMODEM.
+
 endif
diff --git a/arch/arm/mach-dvf99/Makefile b/arch/arm/mach-dvf99/Makefile
index 6c438d0ad7c..40113f0aac4 100644
--- a/arch/arm/mach-dvf99/Makefile
+++ b/arch/arm/mach-dvf99/Makefile
@@ -1,5 +1,8 @@
 # SPDX-License-Identifier: GPL-2.0+
 
-ifndef CONFIG_XPL_BUILD
+ifdef CONFIG_XPL_BUILD
+obj-y += boot_params.o
+obj-y += spl.o
+else
 obj-y += cpu.o
 endif
diff --git a/arch/arm/mach-dvf99/boot_params.S b/arch/arm/mach-dvf99/boot_params.S
new file mode 100644
index 00000000000..151ba74b280
--- /dev/null
+++ b/arch/arm/mach-dvf99/boot_params.S
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <linux/linkage.h>
+
+ENTRY(save_boot_params)
+	ldr	r3, =dvf99_rom_params
+	str	r0, [r3]
+	str	r1, [r3, #4]
+	str	r2, [r3, #8]
+	b	save_boot_params_ret
+ENDPROC(save_boot_params)
diff --git a/arch/arm/mach-dvf99/include/mach/spl.h b/arch/arm/mach-dvf99/include/mach/spl.h
new file mode 100644
index 00000000000..281b0a8eb41
--- /dev/null
+++ b/arch/arm/mach-dvf99/include/mach/spl.h
@@ -0,0 +1,41 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#ifndef __MACH_DVF99_SPL_H
+#define __MACH_DVF99_SPL_H
+
+#include <linux/types.h>
+
+#define DVF99_MPMC_CONFIG_256M_16BIT	0x680
+#define DVF99_MPMC_RASCAS_CL3		0x303
+#define DVF99_MPMC_MODE_CL3_BURST2	(0x31 << 12)
+
+struct dvf99_pll_config {
+	u8 prediv;
+	u8 mult;
+	u8 postdiv;
+	u8 band;
+};
+
+struct dvf99_spl_config {
+	u16 vcore_mv;
+	struct dvf99_pll_config pll1;
+	struct dvf99_pll_config pll2;
+	struct dvf99_pll_config pll3;
+	u32 sdram_config;
+	u32 sdram_rascas;
+	u32 sdram_mode;
+};
+
+extern const struct dvf99_spl_config dvf99_spl_config;
+
+/**
+ * dvf99_spl_ahb_rate() - get the rate of the AHB clock that the SPL sets
+ *
+ * Return: rate in Hz
+ */
+ulong dvf99_spl_ahb_rate(void);
+
+#endif
diff --git a/arch/arm/mach-dvf99/spl.c b/arch/arm/mach-dvf99/spl.c
new file mode 100644
index 00000000000..5fe914aac3a
--- /dev/null
+++ b/arch/arm/mach-dvf99/spl.c
@@ -0,0 +1,539 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <dspg_image.h>
+#include <hang.h>
+#include <image.h>
+#include <init.h>
+#include <spl.h>
+#include <stdio.h>
+#include <asm/io.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/compiler.h>
+#include <linux/errno.h>
+#include <linux/sizes.h>
+#include <linux/string.h>
+#include <linux/types.h>
+#include <mach/hardware.h>
+#include <mach/spl.h>
+
+#define GPIO_BANK_SIZE			0x60
+#define GPIO_EN_CLR			0x20
+
+#define GPIO_BANK_B			1
+#define GPIO_BANK_C			2
+#define GPIO_BANK_D			3
+
+#define GPIO_B_SDRAM_PINS		BIT(26)
+#define GPIO_C_SDRAM_PINS		(GENMASK(28, 0) | GENMASK(31, 30))
+#define GPIO_D_SDRAM_PINS		(GENMASK(5, 0) | BIT(8))
+#define GPIO_D_UART1_PINS		GENMASK(21, 20)
+
+#define SYSCFG_GCR2			0x08
+#define SYSCFG_GCR2_MEMBOOT_PAD		BIT(0)
+#define SYSCFG_SPCR1			0x54
+#define SYSCFG_SPCR1_UART1		BIT(26)
+#define SYSCFG_DRAMCTL_CFG0		0x130
+#define SYSCFG_DRAMCTL_SDR_PADS		0x001c031c
+
+#define CMU_PLL1			0x00
+#define CMU_PLL2			0x04
+#define CMU_PLL3			0x08
+#define CMU_PLL_POWER_DOWN		BIT(15)
+#define CMU_PLL_LOCK			BIT(18)
+#define CMU_PLL_PREDIV			GENMASK(4, 0)
+#define CMU_PLL_MULT			GENMASK(11, 5)
+#define CMU_PLL_POSTDIV			GENMASK(13, 12)
+#define CMU_PLL_BAND			BIT(14)
+#define CMU_CPUCLKCTL			0x14
+#define CMU_CPUCLK_AHBDIV		GENMASK(5, 4)
+#define CMU_CPUCLK_ALTSYSSRC		GENMASK(15, 14)
+#define CMU_CPUCLK_AUDSRC		GENMASK(17, 16)
+#define CMU_COMCLKSEL			0x18
+#define CMU_COMCLK_PREDIV		GENMASK(3, 0)
+#define CMU_COMCLK_SRC			GENMASK(11, 10)
+#define CMU_COMCLK_BMPSRC		BIT(14)
+#define CMU_CLKSWCTL			0x1c
+#define CMU_CLKSW_PLL2_PADS		BIT(0)
+#define CMU_CLKSW_SYSCLK_PLL1		BIT(1)
+#define CMU_CLKSW_AUDCLK_PLL3		BIT(2)
+#define CMU_CLKSW_GPUDIV_SYSCLK		BIT(15)
+#define CMU_CLKSW_IFCLK_APUDIV		BIT(16)
+#define CMU_CLKSW_LCDPIX_PLL2		BIT(17)
+#define CMU_CLKSW_CIUDIVSRC		BIT(18)
+#define CMU_CLKSW_TDM1DIVSRC		GENMASK(20, 19)
+#define CMU_CLKSW_TDM2DIVSRC		GENMASK(22, 21)
+#define CMU_CLKSW_ETHRDIV_PLL2		BIT(25)
+#define CMU_CLKSW_QSPIDIVSRC		BIT(26)
+#define CMU_CLKSW_SDDIVSRC		BIT(27)
+#define CMU_CLKSW_TDMDIVSRC_AUDCLK	1
+#define CMU_CLKDIV4			0x2c
+#define CMU_CLKDIV4_USB11DIVSRC		GENMASK(29, 28)
+#define CMU_USB11DIVSRC_PLL4		3
+#define CMU_CLKDIV5			0x30
+#define CMU_CLKDIV5_APUDIV		GENMASK(31, 24)
+#define CMU_APUDIV_33			0x20
+#define CMU_RSTSR			0x48
+#define CMU_RSTSR_MAINCLK_25M		BIT(2)
+#define CMU_MAINCLK_HZ			25000000
+#define CMU_AHB_DIV			3
+#define CMU_SWRST1			0x50
+#define CMU_SWRST2			0x54
+#define CMU_SWCLKEN1			0x58
+#define CMU_SWCLKEN2			0x5c
+#define CMU_TEST			0x68
+#define CMU_TEST_CSS_CLK_EN_BYPASS	BIT(11)
+#define CMU_TEST_CPU_CLK_EN_BYPASS	BIT(12)
+
+#define CMU_BLOCK1_UART1		BIT(6)
+#define CMU_BLOCK1_PMU_CLK		BIT(20)
+#define CMU_BLOCK1_APU_CLK		BIT(26)
+#define CMU_BLOCK1_ETM			BIT(27)
+#define CMU_BLOCK2_TIMER12		BIT(0)
+#define CMU_BLOCK2_PMU_RST		BIT(2)
+#define CMU_BLOCK2_MPMC			BIT(10)
+
+#define UART_CTL			0x00
+#define UART_TX_FIFO_LVL		0x24
+#define UART_SHIFT_OUT_US		100
+
+#define MPMC_CONFIG			0x008
+#define MPMC_DYN_CONTROL		0x020
+#define MPMC_DYN_CONTROL_NOP		0x183
+#define MPMC_DYN_CONTROL_PALL		0x103
+#define MPMC_DYN_CONTROL_MODE		0x083
+#define MPMC_DYN_CONTROL_NORMAL		0x003
+#define MPMC_DYN_REFRESH		0x024
+#define MPMC_DYN_REFRESH_INIT		4
+#define MPMC_DYN_REFRESH_RUN		50
+#define MPMC_DYN_READ_CONFIG		0x028
+#define MPMC_DYN_READ_CMD_DELAYED	0x11
+#define MPMC_DYN_TRP			0x030
+#define MPMC_DYN_TWR			0x044
+#define MPMC_DYN_CONFIG1		0x120
+#define MPMC_DYN_RASCAS1		0x124
+#define MPMC_TIMING_MAX			0xf
+#define MPMC_DYN_TRP_REGS		3
+#define MPMC_DYN_TWR_REGS		7
+#define MPMC_CLOCK_US			100
+#define MPMC_NOP_US			200
+#define MPMC_PALL_US			1000
+#define MPMC_MODE_US			100
+
+#define DAIF_BASECTRL			29
+#define DAIF_BASECTRL_3V3		0x02
+#define DAIF_AFECFG1			15
+#define DAIF_AFECFG1_VREF_VCCA_DIV2	GENMASK(6, 4)
+#define DAIF_RAPU			41
+#define DAIF_RAPU_NEW_VALUE		BIT(15)
+#define DAIF_RAPU_REG			GENMASK(14, 8)
+#define DAIF_RAPU_VALUE			GENMASK(7, 0)
+#define DAIF_WAPU			64
+#define DAIF_MIRRORED_END		64
+#define DAIF_DPUCTL1			91
+#define DAIF_MODE			117
+#define DAIF_MODE_PREV_REPLICA		2
+#define DAIF_PEND			118
+#define DAIF_PENDB0			119
+#define DAIF_VCORE_BASE_MV		1070
+#define DAIF_VCORE_STEP_MV		10
+#define DAIF_VCORE_STEP_US		5000
+#define DAIF_RAPU_US			10
+
+#define DVF99_BOOTSEL_UART		5
+#define DVF99_CLKCHG_SYSCLK		0
+#define DVF99_CLKCHG_PCLK		1
+#define DVF99_XMODEM_ADDR		(CFG_SYS_SDRAM_BASE + SZ_8M)
+#define DVF99_XMODEM_MAX_SIZE		SZ_4M
+#define DVF99_XMODEM_END_US		100000
+
+struct dvf99_rom_calls {
+	int (*bootdev_read)(void *dest, unsigned long offset,
+			    unsigned long size);
+	unsigned long (*crc32)(void *buffer, unsigned long size);
+	void (*clkchg_pre)(int clk, unsigned long freq);
+	void (*clkchg_post)(int clk, unsigned long freq);
+	int (*xmodem_rcv)(void *dest, unsigned long max_size);
+	void (*udelay)(unsigned long usec);
+};
+
+struct dvf99_rom_params {
+	u32 version;
+	const struct dvf99_rom_calls *calls;
+	u32 bootsel;
+};
+
+struct dvf99_rom_params dvf99_rom_params __section(".data");
+
+static const struct dvf99_rom_calls *rom_calls(void)
+{
+	return dvf99_rom_params.calls;
+}
+
+static void cmu_bits_update(u32 reg, u32 clear, u32 set)
+{
+	clrsetbits_le32(DVF99_CMU_BASE + reg, clear, set);
+}
+
+static void uart_flush(void)
+{
+	if (!readl(DVF99_UART1_BASE + UART_CTL))
+		return;
+
+	while (readl(DVF99_UART1_BASE + UART_TX_FIFO_LVL))
+		;
+
+	rom_calls()->udelay(UART_SHIFT_OUT_US);
+}
+
+static void uart_pins_init(void)
+{
+	cmu_bits_update(CMU_SWRST1, CMU_BLOCK1_UART1, 0);
+	cmu_bits_update(CMU_SWCLKEN1, 0, CMU_BLOCK1_UART1);
+
+	setbits_le32(DVF99_SYSCFG_BASE + SYSCFG_SPCR1, SYSCFG_SPCR1_UART1);
+	writel(GPIO_D_UART1_PINS, DVF99_GPIO_BASE +
+	       GPIO_BANK_D * GPIO_BANK_SIZE + GPIO_EN_CLR);
+}
+
+static u16 daif_readw(u32 reg)
+{
+	return readw(DVF99_DAIF_BASE + reg * 4);
+}
+
+static void daif_writew(u32 reg, u16 value)
+{
+	writew(value, DVF99_DAIF_BASE + reg * 4);
+}
+
+static u8 daif_rapu_read(u32 reg)
+{
+	u16 value;
+
+	do {
+		daif_writew(DAIF_RAPU, reg);
+
+		do {
+			value = daif_readw(DAIF_RAPU);
+		} while (!(value & DAIF_RAPU_NEW_VALUE));
+	} while (FIELD_GET(DAIF_RAPU_REG, value) != reg);
+
+	return FIELD_GET(DAIF_RAPU_VALUE, value);
+}
+
+static void daif_wapu_write(u32 reg, u8 value)
+{
+	daif_writew(DAIF_WAPU, reg << 8 | value);
+
+	while (daif_readw(DAIF_PEND))
+		;
+}
+
+static void daif_mirrored_write(u32 reg, u8 value)
+{
+	u32 pend_reg = DAIF_PENDB0 + reg / 16;
+	u16 pend_mask = BIT(reg % 16);
+
+	while (daif_readw(pend_reg) & pend_mask)
+		;
+
+	daif_writew(reg, value);
+
+	while (daif_readw(pend_reg) & pend_mask)
+		;
+}
+
+static void daif_init(void)
+{
+	u32 reg;
+
+	cmu_bits_update(CMU_SWRST2, CMU_BLOCK2_PMU_RST, 0);
+	cmu_bits_update(CMU_SWCLKEN1, 0,
+			CMU_BLOCK1_PMU_CLK | CMU_BLOCK1_APU_CLK);
+
+	daif_writew(DAIF_MODE, DAIF_MODE_PREV_REPLICA);
+
+	for (reg = 0; reg < DAIF_MIRRORED_END; reg++) {
+		u8 value;
+
+		if (reg == DAIF_RAPU)
+			continue;
+
+		value = daif_rapu_read(reg);
+		rom_calls()->udelay(DAIF_RAPU_US);
+		daif_writew(reg, value);
+	}
+
+	daif_writew(DAIF_MODE, 0);
+}
+
+static void regulator_init(void)
+{
+	u8 target = (dvf99_spl_config.vcore_mv - DAIF_VCORE_BASE_MV) /
+		    DAIF_VCORE_STEP_MV;
+	u8 level = daif_rapu_read(DAIF_DPUCTL1);
+
+	while (level < target) {
+		daif_wapu_write(DAIF_DPUCTL1, ++level);
+		rom_calls()->udelay(DAIF_VCORE_STEP_US);
+	}
+
+	daif_mirrored_write(DAIF_BASECTRL, DAIF_BASECTRL_3V3);
+	daif_mirrored_write(DAIF_AFECFG1, daif_readw(DAIF_AFECFG1) |
+			    DAIF_AFECFG1_VREF_VCCA_DIV2);
+}
+
+static ulong pll_rate(const struct dvf99_pll_config *pll)
+{
+	return CMU_MAINCLK_HZ / pll->prediv * pll->mult >> pll->postdiv;
+}
+
+static ulong cpu_rate(void)
+{
+	return pll_rate(&dvf99_spl_config.pll1);
+}
+
+ulong dvf99_spl_ahb_rate(void)
+{
+	return cpu_rate() / CMU_AHB_DIV;
+}
+
+static void pll_start(u32 reg, const struct dvf99_pll_config *pll)
+{
+	u32 value = FIELD_PREP(CMU_PLL_PREDIV, pll->prediv - 1) |
+		    FIELD_PREP(CMU_PLL_MULT, pll->mult - 1) |
+		    FIELD_PREP(CMU_PLL_POSTDIV, pll->postdiv) |
+		    FIELD_PREP(CMU_PLL_BAND, pll->band);
+
+	writel(value | CMU_PLL_POWER_DOWN, DVF99_CMU_BASE + reg);
+	rom_calls()->udelay(1);
+	writel(value, DVF99_CMU_BASE + reg);
+
+	while (!(readl(DVF99_CMU_BASE + reg) & CMU_PLL_LOCK))
+		;
+}
+
+static void pll_init(void)
+{
+	cmu_bits_update(CMU_CPUCLKCTL, CMU_CPUCLK_AHBDIV |
+			CMU_CPUCLK_ALTSYSSRC | CMU_CPUCLK_AUDSRC,
+			FIELD_PREP(CMU_CPUCLK_AHBDIV, CMU_AHB_DIV - 1));
+	cmu_bits_update(CMU_CLKSWCTL, CMU_CLKSW_SYSCLK_PLL1, 0);
+	cmu_bits_update(CMU_COMCLKSEL, CMU_COMCLK_SRC, 0);
+
+	pll_start(CMU_PLL1, &dvf99_spl_config.pll1);
+
+	cmu_bits_update(CMU_CLKSWCTL, 0, CMU_CLKSW_SYSCLK_PLL1);
+	cmu_bits_update(CMU_COMCLKSEL, CMU_COMCLK_PREDIV, CMU_COMCLK_BMPSRC);
+
+	pll_start(CMU_PLL3, &dvf99_spl_config.pll3);
+	pll_start(CMU_PLL2, &dvf99_spl_config.pll2);
+}
+
+static void clock_tree_init(void)
+{
+	cmu_bits_update(CMU_CLKSWCTL,
+			CMU_CLKSW_CIUDIVSRC | CMU_CLKSW_TDM1DIVSRC |
+			CMU_CLKSW_TDM2DIVSRC | CMU_CLKSW_QSPIDIVSRC |
+			CMU_CLKSW_SDDIVSRC,
+			CMU_CLKSW_PLL2_PADS | CMU_CLKSW_AUDCLK_PLL3 |
+			CMU_CLKSW_GPUDIV_SYSCLK | CMU_CLKSW_IFCLK_APUDIV |
+			CMU_CLKSW_LCDPIX_PLL2 | CMU_CLKSW_ETHRDIV_PLL2 |
+			FIELD_PREP(CMU_CLKSW_TDM1DIVSRC,
+				   CMU_CLKSW_TDMDIVSRC_AUDCLK) |
+			FIELD_PREP(CMU_CLKSW_TDM2DIVSRC,
+				   CMU_CLKSW_TDMDIVSRC_AUDCLK));
+	cmu_bits_update(CMU_CLKDIV4, CMU_CLKDIV4_USB11DIVSRC,
+			FIELD_PREP(CMU_CLKDIV4_USB11DIVSRC,
+				   CMU_USB11DIVSRC_PLL4));
+	cmu_bits_update(CMU_CLKDIV5, CMU_CLKDIV5_APUDIV,
+			FIELD_PREP(CMU_CLKDIV5_APUDIV, CMU_APUDIV_33));
+	cmu_bits_update(CMU_TEST, 0, CMU_TEST_CSS_CLK_EN_BYPASS |
+			CMU_TEST_CPU_CLK_EN_BYPASS);
+	cmu_bits_update(CMU_SWRST1, CMU_BLOCK1_ETM, 0);
+	cmu_bits_update(CMU_SWCLKEN1, 0, CMU_BLOCK1_ETM);
+	cmu_bits_update(CMU_SWRST2, CMU_BLOCK2_TIMER12, 0);
+}
+
+static void clock_init(void)
+{
+	const struct dvf99_rom_calls *rom = rom_calls();
+
+	if (!(readl(DVF99_CMU_BASE + CMU_RSTSR) & CMU_RSTSR_MAINCLK_25M)) {
+		puts("main clock is not 25 MHz\n");
+		hang();
+	}
+
+	if (rom->clkchg_pre) {
+		rom->clkchg_pre(DVF99_CLKCHG_PCLK, dvf99_spl_ahb_rate());
+		rom->clkchg_pre(DVF99_CLKCHG_SYSCLK, cpu_rate());
+	}
+
+	pll_init();
+	clock_tree_init();
+
+	if (rom->clkchg_post) {
+		rom->clkchg_post(DVF99_CLKCHG_PCLK, dvf99_spl_ahb_rate());
+		rom->clkchg_post(DVF99_CLKCHG_SYSCLK, cpu_rate());
+	}
+}
+
+static void sdram_pins_init(void)
+{
+	setbits_le32(DVF99_SYSCFG_BASE + SYSCFG_GCR2, SYSCFG_GCR2_MEMBOOT_PAD);
+	writel(SYSCFG_DRAMCTL_SDR_PADS,
+	       DVF99_SYSCFG_BASE + SYSCFG_DRAMCTL_CFG0);
+
+	writel(GPIO_B_SDRAM_PINS, DVF99_GPIO_BASE +
+	       GPIO_BANK_B * GPIO_BANK_SIZE + GPIO_EN_CLR);
+	writel(GPIO_C_SDRAM_PINS, DVF99_GPIO_BASE +
+	       GPIO_BANK_C * GPIO_BANK_SIZE + GPIO_EN_CLR);
+	writel(GPIO_D_SDRAM_PINS, DVF99_GPIO_BASE +
+	       GPIO_BANK_D * GPIO_BANK_SIZE + GPIO_EN_CLR);
+}
+
+static void sdram_init(void)
+{
+	const struct dvf99_rom_calls *rom = rom_calls();
+	u32 reg;
+
+	cmu_bits_update(CMU_SWRST2, CMU_BLOCK2_MPMC, 0);
+	cmu_bits_update(CMU_SWCLKEN2, 0, CMU_BLOCK2_MPMC);
+	rom->udelay(MPMC_CLOCK_US);
+
+	sdram_pins_init();
+
+	writel(0, DVF99_MPMC_BASE + MPMC_CONFIG);
+	writel(MPMC_DYN_READ_CMD_DELAYED,
+	       DVF99_MPMC_BASE + MPMC_DYN_READ_CONFIG);
+
+	writel(MPMC_DYN_CONTROL_NOP, DVF99_MPMC_BASE + MPMC_DYN_CONTROL);
+	rom->udelay(MPMC_NOP_US);
+
+	writel(MPMC_DYN_CONTROL_PALL, DVF99_MPMC_BASE + MPMC_DYN_CONTROL);
+	writel(MPMC_DYN_REFRESH_INIT, DVF99_MPMC_BASE + MPMC_DYN_REFRESH);
+	rom->udelay(MPMC_PALL_US);
+
+	writel(MPMC_DYN_REFRESH_RUN, DVF99_MPMC_BASE + MPMC_DYN_REFRESH);
+	writel(dvf99_spl_config.sdram_rascas,
+	       DVF99_MPMC_BASE + MPMC_DYN_RASCAS1);
+	writel(dvf99_spl_config.sdram_config,
+	       DVF99_MPMC_BASE + MPMC_DYN_CONFIG1);
+
+	for (reg = 0; reg < MPMC_DYN_TRP_REGS; reg++)
+		writel(MPMC_TIMING_MAX,
+		       DVF99_MPMC_BASE + MPMC_DYN_TRP + reg * sizeof(u32));
+	for (reg = 0; reg < MPMC_DYN_TWR_REGS; reg++)
+		writel(MPMC_TIMING_MAX,
+		       DVF99_MPMC_BASE + MPMC_DYN_TWR + reg * sizeof(u32));
+
+	writel(MPMC_DYN_CONTROL_MODE, DVF99_MPMC_BASE + MPMC_DYN_CONTROL);
+	readl(CFG_SYS_SDRAM_BASE + dvf99_spl_config.sdram_mode);
+	rom->udelay(MPMC_MODE_US);
+
+	writel(MPMC_DYN_CONTROL_NORMAL, DVF99_MPMC_BASE + MPMC_DYN_CONTROL);
+}
+
+static bool image_header_valid(struct dspg_image_header *header)
+{
+	u32 crc = rom_calls()->crc32(header, sizeof(*header) -
+				     sizeof(header->crc32));
+
+	return crc == le32_to_cpu(header->crc32) && header->load_size;
+}
+
+static int spl_image_set(struct spl_image_info *spl_image,
+			 const struct dspg_image_header *header)
+{
+	u32 addr = le32_to_cpu(header->load_addr);
+	u32 size = le32_to_cpu(header->load_size);
+
+	if (le32_to_cpu(header->flags) & DSPG_IMAGE_CRC32 &&
+	    rom_calls()->crc32((void *)addr, size) !=
+	    le32_to_cpu(header->load_crc32))
+		return -EBADMSG;
+
+	spl_image->name = "U-Boot";
+	spl_image->os = IH_OS_U_BOOT;
+	spl_image->load_addr = addr;
+	spl_image->entry_point = addr;
+	spl_image->size = size;
+
+	return 0;
+}
+
+static int dvf99_flash_load(struct spl_image_info *spl_image,
+			    struct spl_boot_device *bootdev)
+{
+	static struct dspg_image_header header;
+	const struct dvf99_rom_calls *rom = rom_calls();
+	u32 offset = CONFIG_DVF99_SPL_LOADER_OFFSET;
+
+	if (rom->bootdev_read(&header, offset, sizeof(header)))
+		return -EIO;
+
+	if (!image_header_valid(&header))
+		return -EINVAL;
+
+	if (rom->bootdev_read((void *)le32_to_cpu(header.load_addr),
+			      offset + le32_to_cpu(header.load_offset),
+			      le32_to_cpu(header.load_size)))
+		return -EIO;
+
+	return spl_image_set(spl_image, &header);
+}
+
+SPL_LOAD_IMAGE_METHOD("ROM boot device", 0, BOOT_DEVICE_BOARD,
+		      dvf99_flash_load);
+
+static int dvf99_xmodem_load(struct spl_image_info *spl_image,
+			     struct spl_boot_device *bootdev)
+{
+	struct dspg_image_header *header = (void *)DVF99_XMODEM_ADDR;
+	const struct dvf99_rom_calls *rom = rom_calls();
+
+	puts("send U-Boot with XMODEM\n");
+
+	if (rom->xmodem_rcv(header, DVF99_XMODEM_MAX_SIZE) < 0)
+		return -EIO;
+
+	rom->udelay(DVF99_XMODEM_END_US);
+
+	if (!image_header_valid(header))
+		return -EINVAL;
+
+	memcpy((void *)le32_to_cpu(header->load_addr),
+	       (void *)header + le32_to_cpu(header->load_offset),
+	       le32_to_cpu(header->load_size));
+
+	return spl_image_set(spl_image, header);
+}
+
+SPL_LOAD_IMAGE_METHOD("ROM XMODEM", 0, BOOT_DEVICE_UART, dvf99_xmodem_load);
+
+void board_boot_order(u32 *spl_boot_list)
+{
+	if (dvf99_rom_params.bootsel != DVF99_BOOTSEL_UART)
+		*spl_boot_list++ = BOOT_DEVICE_BOARD;
+
+	*spl_boot_list = BOOT_DEVICE_UART;
+}
+
+void spl_board_prepare_for_boot(void)
+{
+	uart_flush();
+}
+
+void board_init_f(ulong dummy)
+{
+	uart_flush();
+	daif_init();
+	regulator_init();
+	clock_init();
+	uart_pins_init();
+	preloader_console_init();
+	sdram_init();
+}
diff --git a/common/spl/Kconfig b/common/spl/Kconfig
index 21648c09e92..5936de29aee 100644
--- a/common/spl/Kconfig
+++ b/common/spl/Kconfig
@@ -80,6 +80,7 @@ config SPL_MAX_SIZE
 	default 0x27000 if IMX8MM && SPL_TEXT_BASE = 0x7E1000
 	default 0x30000 if ARCH_SC5XX && (SC59X_64 || SC59X)
 	default 0x20000 if ARCH_SC5XX && (SC58X || SC57X)
+	default 0x3d94 if ARCH_DVF99
 	default 0x0
 	help
 	  Maximum size of the SPL image (text, data, rodata, and linker lists
@@ -288,6 +289,7 @@ config SPL_TEXT_BASE
 	default 0x00060 if ARCH_SUNXI
 	default 0xfffc0000 if ARCH_ZYNQMP
 	default 0x20080000 if ARCH_SC5XX
+	default 0x08000000 if ARCH_DVF99
 	default 0x0
 	help
 	  The address in memory that SPL will be running from.
-- 
2.34.1

