Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73EF606A331
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vOFy+pRP;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=R87Rc5P4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 811EC4116D;
	Thu, 17 Dec 2026 13:33:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XkpOKn0qrY-y; Thu, 17 Dec 2026 13:33:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 377B740B06
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514388;
	b=UbXqh03yd4KNhpwfjhwS+t034Eymb4qw0uN7NstFL9Z7npoBxiQ7hb9qq+wAkGu/u5Tu
	 x+61GH0aSAMmnWvxkED9XK2i/aAHre2L0vfn1m1/oi+UhMRzPal/XYbUjaEz7ez7GSdVC
	 mXWYvFPv+xDzKmzf544LukO/fUXUMFNZT+ORA6FU2lx0r1PrOSDkcAIWPUjrHBW0l92gi
	 Isoe+mkmJgdTedT8c4teuB/2BNm2w8CLx0XOxWOaZqErGRNFo9Xityfbxp+GlszLq+/f3
	 erTliJ7nZ5xg7ldV9Jo9nYsFxarctxSPSxXhY2YZYsja8w1YsyWquk2C8CxvP5/iKaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514388;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=WauxZbXYe10wVbhWLxGuyyvclGeshCpb69gZapM8AZk=;
	b=Y9iCcSagATHuUanlQGeJSThg7cyq9SVM63kGYH/qU6wfcvxLPcr4mNoUIWY8l/+4Hys/
	 S7tw3kCNIlAoQoAHCAvP8Iwq8Ikly2HDjIq34FOgt+yM7e47zdhkP8LGW9gAX7kcyYbxC
	 M2yHMN2XZZQm11/qCoAT8wCIkj0p0YAGFGQrGrBDS/rwqREGevbnC2eqsRCfO/bQkbNsx
	 ZlDHuGtiKjhXknQ9hXaXZ8PTDZ17YHPWaCAarWOskL556HwFLl1QHrjHgopTHWHmrgSeZ
	 SSWk3h7+5oZtKtTlpZcm7hWPvNpyzHgBkDt6K1pMIjxlqIhv0kjTHORyMuJ6v6ErYlg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=R87Rc5P4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514388;
	bh=WauxZbXYe10wVbhWLxGuyyvclGeshCpb69gZapM8AZk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vOFy+pRPow/28k1TjBD4zSOe1ix1gM+O+7ncdelLoq02Hy6tGMIDB8cUofzy9BPnu
	 fOgupSpJ0e3y8WMAShhbSr2O2dR44JSU+Viu9nAU7/pBdosO2WMlYOZlHeBjb7l4sy
	 4M+R/y6GCUx0ghzGnjfqRxtibJD/85i3j07rVfSMbm26SO8Vtf5kQXpABO7Z3i8uL5
	 96pEMdu0TA/hb2Ev8+vp56ZUXV6feL7UtfNQ8Sm1roAwA+8/Tct/uQvt4SEGpe69Bs
	 u94WEI8BfA44I2j6tbsrkvs8MfMWeihieGREcM43DaVXBDE7Suk/tjwcGGm2mgjzN0
	 OHnkkHTv/Idwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 377B740B06;
	Thu, 17 Dec 2026 13:33:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D139111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:48:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E6DEE40ADE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:48:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9T0-Ymu6lSab for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 09:48:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3DA0B40AC1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=antonin.godard@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=R87Rc5P4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3DA0B40AC1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:48:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 0A7154E41A04;
 Thu, 17 Dec 2026 09:48:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CE7C4604ED;
 Thu, 17 Dec 2026 09:48:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 98439103C1F92; Thu, 17 Dec 2026 10:48:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797500910; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=WauxZbXYe10wVbhWLxGuyyvclGeshCpb69gZapM8AZk=;
 b=R87Rc5P4ThR9mOaZrHR8/Yz346xn6Cn+w2aRh9AognWsyspHXcWb+aC29+3Yk7C5vCwv/1
 CVI8c5VkM6Idd7S0Uf+9cL3WCEMfJF8u8GhXBrtRuLr+vVnQlSEZhJ1bJmlhDZtuhX914R
 lK7lNwgdf7ae7f/JoLCt7QCoIx4w5oAOvclx52p70NgVOHqqwOaXBp3N8G+qE6xDynSEgx
 JdMTst+04PocNwFxfXyndsrQKKLZLPJMlaKQ2BXD9evlMMzXnwQ2W/lm6xiF/yP7Y9rkwq
 IOlD0v4ahVDIulN+LHCioGrgARafng7WpxqiaISaYl/tnZaZDqK3N0kgSbLg8w==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Thu, 17 Dec 2026 10:48:14 +0100
Subject: [PATCH 2/2] arm: mach-k3: am62px: provide a way to obtain boot
 device for non SPLs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-bootmode-am62p-v1-2-8e128857f49f@bootlin.com>
References: <20261217-bootmode-am62p-v1-0-8e128857f49f@bootlin.com>
In-Reply-To: <20261217-bootmode-am62p-v1-0-8e128857f49f@bootlin.com>
To: Etienne Carriere <etienne.carriere@st.com>, 
 u-boot@lists.u-boot-project.org, op-tee@lists.trustedfirmware.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Bryan Brattlof <bb@ti.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Joakim Bech <joakim.bech@gmail.com>, Jens Wiklander <jenswi@kernel.org>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Markus Schneider-Pargmann <msp@baylibre.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6958;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=IrfbeqFnyQpW6nAVveNXcsqVjUCSfjex69vzX/1NvbU=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrI6/hkoV/wNUvAB239kJDyCR6OdkKahuQe3hX/
 9ppFMlXunOJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayOv4QAKCRDRgEFAKaOo
 NvewEADN1fTTxNmAA9BKmsKxCaICqwGhsU9avw5X+QwwfFatdUgRuV3IN/FqvNLpiTC5KBGd4/A
 aQP2pW5AtuOXaixuxHRcRcAtqLeD8+Gkb5dVaa0noA+1+fyfP5YTlDhbcgd6FX5k3tui14xsnoo
 Oulh82Q6dEUDycsGqAj6E94nH37AXwa3ZXCeFpZuxNr+R1eicMoVsAB61L1y74W8vuCFZXyMLwn
 l6RQpn/qFVA3vRyZBF5FRnXdDB0KBSItdfjyXbqdqT7HF7bZyu+wE29CQbI54PCQwQmTP+RF7O5
 6kmjZBo/Zm821YORESCa9gIoJ1Q6giZ5s6Y2vHDeya9QQ8Y7ImC9KlDnP/CjJX3lLGGPEmqCwKR
 citWv7BU2zPWaWVx6WTm7a8u8K7FFCiR1+HQse+iF27xfU9kF7F6jSVaTfe4NSHa1lSl02tUd9h
 0AOF3XH1CGpfMewQoeHQNndJNad9Bg4RDbcrB157FPRc2QlCPMeSRvT0Zn4mUdCgaqPMSNHyOaP
 7yobfCemgJJnRZ16vIA9mjCDAFfrCNQE+XDFWoFBzjACL01R4vaeIid3UhjQz/fTqVPCdJRuiVA
 1U5Y8D+p7bKxJ697JQDet+BqxcQI79UpQ/Og/cYmSnONgSxfhnSmr+eqCnocQO60hlo9e/GtIYH
 IzazYYDKDN/PJ5w==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Like 5c54452042ce ("arm: mach-k3: am62a7: Provide a way to obtain boot
device for non SPLs"), introduce get_boot_device() to obtain the
bootmode for non SPL builds, so U-Boot on A53 can know the device it is
booting from.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 arch/arm/mach-k3/am62px/Makefile      |   1 +
 arch/arm/mach-k3/am62px/am62p5_init.c |  99 +------------------------------
 arch/arm/mach-k3/am62px/boot.c        | 106 ++++++++++++++++++++++++++++++++++
 3 files changed, 109 insertions(+), 97 deletions(-)

diff --git a/arch/arm/mach-k3/am62px/Makefile b/arch/arm/mach-k3/am62px/Makefile
index 3165435f265..3536032a877 100644
--- a/arch/arm/mach-k3/am62px/Makefile
+++ b/arch/arm/mach-k3/am62px/Makefile
@@ -5,3 +5,4 @@
 
 obj-$(CONFIG_OF_SYSTEM_SETUP) += am62p5_fdt.o
 obj-$(CONFIG_XPL_BUILD) += am62p5_init.o
+obj-y += boot.o
diff --git a/arch/arm/mach-k3/am62px/am62p5_init.c b/arch/arm/mach-k3/am62px/am62p5_init.c
index 9c154a192b4..eae1a61665e 100644
--- a/arch/arm/mach-k3/am62px/am62p5_init.c
+++ b/arch/arm/mach-k3/am62px/am62p5_init.c
@@ -285,106 +285,11 @@ u32 spl_mmc_boot_mode(struct mmc *mmc, const u32 boot_device)
 	}
 }
 
-static u32 __get_backup_bootmedia(u32 devstat)
-{
-	u32 bkup_bootmode = (devstat & MAIN_DEVSTAT_BACKUP_BOOTMODE_MASK) >>
-				MAIN_DEVSTAT_BACKUP_BOOTMODE_SHIFT;
-	u32 bkup_bootmode_cfg =
-			(devstat & MAIN_DEVSTAT_BACKUP_BOOTMODE_CFG_MASK) >>
-				MAIN_DEVSTAT_BACKUP_BOOTMODE_CFG_SHIFT;
-
-	switch (bkup_bootmode) {
-	case BACKUP_BOOT_DEVICE_UART:
-		return BOOT_DEVICE_UART;
-
-	case BACKUP_BOOT_DEVICE_USB:
-		return BOOT_DEVICE_USB;
-
-	case BACKUP_BOOT_DEVICE_ETHERNET:
-		return BOOT_DEVICE_ETHERNET;
-
-	case BACKUP_BOOT_DEVICE_MMC:
-		if (bkup_bootmode_cfg)
-			return BOOT_DEVICE_MMC2;
-		return BOOT_DEVICE_MMC1;
-
-	case BACKUP_BOOT_DEVICE_SPI:
-		return BOOT_DEVICE_SPI;
-
-	case BACKUP_BOOT_DEVICE_I2C:
-		return BOOT_DEVICE_I2C;
-
-	case BACKUP_BOOT_DEVICE_DFU:
-		if (bkup_bootmode_cfg & MAIN_DEVSTAT_BACKUP_USB_MODE_MASK)
-			return BOOT_DEVICE_USB;
-		return BOOT_DEVICE_DFU;
-	};
-
-	return BOOT_DEVICE_RAM;
-}
-
-static u32 __get_primary_bootmedia(u32 devstat)
-{
-	u32 bootmode = (devstat & MAIN_DEVSTAT_PRIMARY_BOOTMODE_MASK) >>
-				MAIN_DEVSTAT_PRIMARY_BOOTMODE_SHIFT;
-	u32 bootmode_cfg = (devstat & MAIN_DEVSTAT_PRIMARY_BOOTMODE_CFG_MASK) >>
-				MAIN_DEVSTAT_PRIMARY_BOOTMODE_CFG_SHIFT;
-
-	switch (bootmode) {
-	case BOOT_DEVICE_OSPI:
-		fallthrough;
-	case BOOT_DEVICE_QSPI:
-		fallthrough;
-	case BOOT_DEVICE_XSPI:
-		fallthrough;
-	case BOOT_DEVICE_SPI:
-		return BOOT_DEVICE_SPI;
-
-	case BOOT_DEVICE_ETHERNET_RGMII:
-		fallthrough;
-	case BOOT_DEVICE_ETHERNET_RMII:
-		return BOOT_DEVICE_ETHERNET;
-
-	case BOOT_DEVICE_EMMC:
-		return BOOT_DEVICE_MMC1;
-
-	case BOOT_DEVICE_SPI_NAND:
-		return BOOT_DEVICE_SPINAND;
-
-	case BOOT_DEVICE_MMC:
-		if ((bootmode_cfg & MAIN_DEVSTAT_PRIMARY_MMC_PORT_MASK) >>
-				MAIN_DEVSTAT_PRIMARY_MMC_PORT_SHIFT)
-			return BOOT_DEVICE_MMC2;
-		return BOOT_DEVICE_MMC1;
-
-	case BOOT_DEVICE_DFU:
-		if ((bootmode_cfg & MAIN_DEVSTAT_PRIMARY_USB_MODE_MASK) >>
-		    MAIN_DEVSTAT_PRIMARY_USB_MODE_SHIFT)
-			return BOOT_DEVICE_USB;
-		return BOOT_DEVICE_DFU;
-
-	case BOOT_DEVICE_NOBOOT:
-		return BOOT_DEVICE_RAM;
-	}
-
-	return bootmode;
-}
-
 u32 spl_boot_device(void)
 {
-	u32 devstat = readl(CTRLMMR_MAIN_DEVSTAT);
-	u32 bootmedia;
-
 #if IS_ENABLED(CONFIG_SPL_OS_BOOT_SECURE) && !IS_ENABLED(CONFIG_ARM64)
 	return k3_r5_falcon_bootmode();
+#else
+	return get_boot_device();
 #endif
-
-	if (bootindex == K3_PRIMARY_BOOTMODE)
-		bootmedia = __get_primary_bootmedia(devstat);
-	else
-		bootmedia = __get_backup_bootmedia(devstat);
-
-	debug("am62px_init: %s: devstat = 0x%x bootmedia = 0x%x bootindex = %d\n",
-	      __func__, devstat, bootmedia, bootindex);
-	return bootmedia;
 }
diff --git a/arch/arm/mach-k3/am62px/boot.c b/arch/arm/mach-k3/am62px/boot.c
new file mode 100644
index 00000000000..645f36760e7
--- /dev/null
+++ b/arch/arm/mach-k3/am62px/boot.c
@@ -0,0 +1,106 @@
+// SPDX-License-Identifier: GPL-2.0+
+#include <asm/io.h>
+#include <asm/arch/hardware.h>
+#include <asm/arch/am62p_spl.h>
+
+static u32 __get_backup_bootmedia(u32 devstat)
+{
+	u32 bkup_bootmode = (devstat & MAIN_DEVSTAT_BACKUP_BOOTMODE_MASK) >>
+				MAIN_DEVSTAT_BACKUP_BOOTMODE_SHIFT;
+	u32 bkup_bootmode_cfg =
+			(devstat & MAIN_DEVSTAT_BACKUP_BOOTMODE_CFG_MASK) >>
+				MAIN_DEVSTAT_BACKUP_BOOTMODE_CFG_SHIFT;
+
+	switch (bkup_bootmode) {
+	case BACKUP_BOOT_DEVICE_UART:
+		return BOOT_DEVICE_UART;
+
+	case BACKUP_BOOT_DEVICE_USB:
+		return BOOT_DEVICE_USB;
+
+	case BACKUP_BOOT_DEVICE_ETHERNET:
+		return BOOT_DEVICE_ETHERNET;
+
+	case BACKUP_BOOT_DEVICE_MMC:
+		if (bkup_bootmode_cfg)
+			return BOOT_DEVICE_MMC2;
+		return BOOT_DEVICE_MMC1;
+
+	case BACKUP_BOOT_DEVICE_SPI:
+		return BOOT_DEVICE_SPI;
+
+	case BACKUP_BOOT_DEVICE_I2C:
+		return BOOT_DEVICE_I2C;
+
+	case BACKUP_BOOT_DEVICE_DFU:
+		if (bkup_bootmode_cfg & MAIN_DEVSTAT_BACKUP_USB_MODE_MASK)
+			return BOOT_DEVICE_USB;
+		return BOOT_DEVICE_DFU;
+	};
+
+	return BOOT_DEVICE_RAM;
+}
+
+static u32 __get_primary_bootmedia(u32 devstat)
+{
+	u32 bootmode = (devstat & MAIN_DEVSTAT_PRIMARY_BOOTMODE_MASK) >>
+				MAIN_DEVSTAT_PRIMARY_BOOTMODE_SHIFT;
+	u32 bootmode_cfg = (devstat & MAIN_DEVSTAT_PRIMARY_BOOTMODE_CFG_MASK) >>
+				MAIN_DEVSTAT_PRIMARY_BOOTMODE_CFG_SHIFT;
+
+	switch (bootmode) {
+	case BOOT_DEVICE_OSPI:
+		fallthrough;
+	case BOOT_DEVICE_QSPI:
+		fallthrough;
+	case BOOT_DEVICE_XSPI:
+		fallthrough;
+	case BOOT_DEVICE_SPI:
+		return BOOT_DEVICE_SPI;
+
+	case BOOT_DEVICE_ETHERNET_RGMII:
+		fallthrough;
+	case BOOT_DEVICE_ETHERNET_RMII:
+		return BOOT_DEVICE_ETHERNET;
+
+	case BOOT_DEVICE_EMMC:
+		return BOOT_DEVICE_MMC1;
+
+	case BOOT_DEVICE_SPI_NAND:
+		return BOOT_DEVICE_SPINAND;
+
+	case BOOT_DEVICE_MMC:
+		if ((bootmode_cfg & MAIN_DEVSTAT_PRIMARY_MMC_PORT_MASK) >>
+				MAIN_DEVSTAT_PRIMARY_MMC_PORT_SHIFT)
+			return BOOT_DEVICE_MMC2;
+		return BOOT_DEVICE_MMC1;
+
+	case BOOT_DEVICE_DFU:
+		if ((bootmode_cfg & MAIN_DEVSTAT_PRIMARY_USB_MODE_MASK) >>
+		    MAIN_DEVSTAT_PRIMARY_USB_MODE_SHIFT)
+			return BOOT_DEVICE_USB;
+		return BOOT_DEVICE_DFU;
+
+	case BOOT_DEVICE_NOBOOT:
+		return BOOT_DEVICE_RAM;
+	}
+
+	return bootmode;
+}
+
+u32 get_boot_device(void)
+{
+	u32 devstat = readl(CTRLMMR_MAIN_DEVSTAT);
+	u32 bootmode = *(u32 *)(K3_BOOT_PARAM_TABLE_INDEX_OCRAM);
+	u32 bootmedia;
+
+	if (bootmode == K3_PRIMARY_BOOTMODE)
+		bootmedia = __get_primary_bootmedia(devstat);
+	else
+		bootmedia = __get_backup_bootmedia(devstat);
+
+	debug("%s: devstat = 0x%x bootmedia = 0x%x bootmode = %d\n",
+	      __func__, devstat, bootmedia, bootmode);
+
+	return bootmedia;
+}

-- 
2.56.0

