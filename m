Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74B4606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Rz2MDWWS;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=IFGFUYPO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 766C760D5E;
	Thu, 24 Dec 2026 12:10:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nz5E3FZXLNRT; Thu, 24 Dec 2026 12:10:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3BE1D60C1D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798114243;
	b=d9pVYUne18uklvgOToA/46x6I+6MH6NJ8Jp6UOCa6Sbbb3WZA4lnnjhqfb8ZZgO+Ikz3
	 QZ+nV+ZR9gAP4KoTIpwdw+fZMpaA2wVi+KgAAzBOKwyD5FtxrrJvBqvqt68IsP/iE9ZCk
	 BVCMjRU0DGkgu3un1rWtOXehwsfA2bCIn1JULqm23FoxvowJa21CAqV8bEGtPAUGlD3ix
	 EFhxEKw7NQkA5R77CncOEQJZGFRSlg8h1v8vWlvR2bP1FiSJe+1/PZHtZUQvdZvIOFNIp
	 9Ihit6VDu/jKZSC9wby+ZOCNuUnQ75pIf1g5uFiNioR8m2Sgx6pbLYpQyLAC3GF9/fA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114243;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=oTdzwvtdKGKDPvb7cz7ZwmN9bM/kU+9TjqXB2rQgCT0=;
	b=NPVCnhzMBMwTc6nhwBj4TStCkFtoC5Crx+2wy/OVxMQxFIwdAq4pJ8Zbs8zB2bxE3ooz
	 L2wqEtrlv7iHX0PNXEmGAi6etiiocHyaxKnbU+nRIqj5LSHDeXzpXbbUxl0XYuaaemy4E
	 W3LwsMH2IYNSEdmM74uBZB8TjWMxx2E9WZsLYEpMBXo6cghq8S+zwbKEP0fWNU4fL8GCE
	 ab2nJEUf3BUZ8jJPfamECoNEM9JudABqnSgwnm54vQEYGmwX4sN4o9Rwbt6UaWlutmHNw
	 pTMT02XgcaZMh1KIWZi35GK/AW30s5pHWttifNk6ftp69k6adxO9SW8T0Sof+GCuESA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798114243;
	bh=oTdzwvtdKGKDPvb7cz7ZwmN9bM/kU+9TjqXB2rQgCT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rz2MDWWSIUcGyfpD4BZG3eltS0GG7NZwfMtS2GFMTV2dUECIUg8lGBeR8j9OmwOVy
	 3Sp/ej+kep1mQu+BkfOOgfMAHR9bPovUPa2RY6daKso5R4//UFKAe3NdGFhiYRvUjT
	 dwfyCDH/YUaRDfXJ1q2CFDBhSwiN9t45TRfXWjXXr+oegWS8CG9871JoEF2380k1Jz
	 PHiz84owSk/SaMKXuYRnR+AUc3qBGGleSrEDGhbhocNqohkRVEZrvFUOxqUFqqSiPs
	 aiiZqv8otwap1US4zjkgHMAGGajkoZDoF/S/2ai06okOQ9ntAADKjcUGgiAf4HQyXt
	 XQ9RM3AZUjnTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3BE1D60C1D;
	Thu, 24 Dec 2026 12:10:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 05F73BEC
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DD553811A4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2ImJG7bEQQqm for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:10:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9776581208
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=IFGFUYPO
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9776581208
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:24 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4ed62c3bb67so1708072f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 04:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1798114223; x=1798719023;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oTdzwvtdKGKDPvb7cz7ZwmN9bM/kU+9TjqXB2rQgCT0=;
 b=IFGFUYPOy6CdbWGUcBHJCLJG0ua+WyOQAhPPamHuP4rtdLp26Lau/l1vYXeeZZSAEO
 2g0H35eATWSyqOoussAienyDSJ1Zvhaioquv7X2yQ+mxHpXvwgvuMDGg0zHSLlyLDZlN
 Y6lN4qFKP6PmIncVmXJsWzRHRFUYpCArxOf8gi7vUL9+e90Y0U50h9tshgdl4oLtAclJ
 5qcU2UMbbS/DhCInv5bQ/xAsEkzX0QCx1DRRqh5afgdoOUQJ7484v2QPSFOxO8c86NI7
 BD6qe8+OF3JipuM3oyhV4TgXFB9p96TyI4WTUm9tD2JV+N+pFUV4spPfetANRMNJuzvI
 0H8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114223; x=1798719023;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oTdzwvtdKGKDPvb7cz7ZwmN9bM/kU+9TjqXB2rQgCT0=;
 b=MRhybzh+TEGU52H8g/VfYw5p4BROBi/y/33PuP4Tjt4hZRpWx4m/cD9+0/iLYKjcFd
 z5p4MHOHOWect+fep/CyePrkGw0BvM0JBLz4i8rwq7PuHeAWY+F02XoNDH5tPxZjR8W4
 Pbme9sBSztI8cUUw8wI+ecTsTsPlq/vcQ91EK2lk/X1h+kk7yxrV+fatMbkLd+3TjvBW
 kGvSOaqqPQtQSjopvy+gkKQa8XKaMQ5DYkbpcxYxZhCEhWUXLHJJRoJ00N8SUVxTZ2ml
 D3WF+Sx94lM+VfqWb1+VkhYPvpkKoWg7p5pjShR/+VIC9dHE/2otTG4prtNDBOqnIAlT
 ULJA==
X-Forwarded-Encrypted: i=1;
 AL+hErE7JFuxxwtD5APye9GCm/6y73rW0G7NJTG5y2NxlYe/Avugb05LjE9L7wlz0I4c8o1GY/cvuFA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE5tvSVmsuD+7fQqgCz0qU+DYD+49mx16rt2myXgvH3CGSBXm9d
 CPRBy9Tj1phUZZW/o9UVErKs9kIuEcVOr9nnT9SsEt9KznhGOMkQW4BzW65gRddr4qs=
X-Gm-Gg: AZFdTZcGqLixHLrhhFVucpZ0dqIDYmYEXpwVIIwoo2up2R7b9MY6lNZlQKDUws0coA3
 g559CJs3l2/9fMYrNLvEr7kio+bFnwgjdpZEN4qpNxHjCOW4BBD7nVJeXUAW+sQAPIh7gZZBzD7
 WyPVitlk8wERIzW9xwJKa/bFA90v6qKetVYLYFj3yQvVE2CenWyMiAeJXCjSI00mQH1LtB5eAUL
 bBUJB2GhTu0MXfIpDtXqdxMspbQEWO+Z14dpWMgtf6grhjI9SwdPewHj/XWre/LK/JSJPbUg1Rg
 KLnXTXDIdxinIZdfSWRIQsv6eXMb9k5RFw3Ur0Ab2WKwMJ4THbHTPoJF9G6AnrF9GoR8LDZiuV8
 fe6QcvjLnanp3QcYB3i2NTaUDYVBCtIsuNSkyppIxXrgSRDttzHG+Pz8LseEEo7N4f7oA6HpFDV
 5h4FDnJfkQKUYxoC3juJlkXXtrbpqg9S27/jERNws29/y4x5YsJbB2hHXZs9WaOpUtoL7ZdBn/p
 rxxeU6qj9oOITv7XXO149XIi7kSbsuyv5pGpJQZUXoLkOakl7WqgVHlMKef1UiO18gYQqgA0dnE
 M9jhkuN0orL5TW72Zkn8/RayreTkNARGTWfru9AxtplqEzbsyInddFXw2T7PB2Vk6DAifu2hIpg
 35m9YO49BELSuTGspjnQZcpapZN6cu8toTTylpMgjE7DzYUfL/cGx1VU8etVkwBhFAKGro4qnTG
 HlMTilaAbwI7kThDX1EWChNX8dHM4OBYBytOvhNu6dIzXBG9O6FHUcx3QGAoNhpQ634QF1eGJcV
 +W1lcTEQA==
X-Received: by 2002:a05:6000:26c1:b0:4ac:84c:70df with SMTP id
 ffacd0b85a97d-4effe7c3938mr14127558f8f.45.1798114222575; 
 Thu, 24 Dec 2026 04:10:22 -0800 (PST)
Received: from threadripper-fedora-workstation
 (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm15058818f8f.55.2026.12.24.04.10.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:10:22 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com,
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, ehristev@kernel.org,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 12/13] ARM: add Microchip LAN969x support
Date: Thu, 24 Dec 2026 13:08:35 +0100
Message-ID: <20261224121002.254921-13-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224121002.254921-1-robert.marko@sartura.hr>
References: <20261224121002.254921-1-robert.marko@sartura.hr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the ARM64 machine support and configuration header for the
Cortex-A53 based LAN969x switch SoCs. Enable TF-A boot support and
imply OF_UPSTREAM to use the upstream device tree by default.

Provide an empty mach/clk.h for shared Atmel drivers that use the
generic clock API on LAN969x.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v3:
- Capitalize ARM in the subject and keep this patch focused on SoC
  support. Move board code, DT includes and defconfig to patch 13.
- Add an empty mach/clk.h for shared Atmel drivers in place of
  the v2 SDHCI and I2C conditional include patches.
- Expand Kconfig help and clean up declarations and SPDX tags.

Changes in v2:
- Make ARCH_MICROCHIPSW selectable now that there is a LAN969x target.

 arch/arm/Kconfig                             |   2 +
 arch/arm/Makefile                            |   1 +
 arch/arm/mach-microchipsw/Kconfig            |  28 ++++
 arch/arm/mach-microchipsw/Makefile           |   3 +
 arch/arm/mach-microchipsw/include/mach/clk.h |   0
 arch/arm/mach-microchipsw/include/mach/soc.h |  28 ++++
 arch/arm/mach-microchipsw/lan969x/Makefile   |   3 +
 arch/arm/mach-microchipsw/lan969x/soc.c      | 138 +++++++++++++++++++
 include/configs/lan969x.h                    |  35 +++++
 9 files changed, 238 insertions(+)
 create mode 100644 arch/arm/mach-microchipsw/Kconfig
 create mode 100644 arch/arm/mach-microchipsw/Makefile
 create mode 100644 arch/arm/mach-microchipsw/include/mach/clk.h
 create mode 100644 arch/arm/mach-microchipsw/include/mach/soc.h
 create mode 100644 arch/arm/mach-microchipsw/lan969x/Makefile
 create mode 100644 arch/arm/mach-microchipsw/lan969x/soc.c
 create mode 100644 include/configs/lan969x.h

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 1c3d67fccad..d5616bf2987 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -2480,6 +2480,8 @@ source "arch/arm/mach-nexell/Kconfig"
 
 source "arch/arm/mach-npcm/Kconfig"
 
+source "arch/arm/mach-microchipsw/Kconfig"
+
 source "board/armltd/total_compute/Kconfig"
 source "board/armltd/corstone1000/Kconfig"
 source "board/bosch/shc/Kconfig"
diff --git a/arch/arm/Makefile b/arch/arm/Makefile
index de975fc9368..b5439c64f89 100644
--- a/arch/arm/Makefile
+++ b/arch/arm/Makefile
@@ -72,6 +72,7 @@ machine-$(CONFIG_ARCH_KIRKWOOD)		+= kirkwood
 machine-$(CONFIG_ARCH_LPC32XX)		+= lpc32xx
 machine-$(CONFIG_ARCH_MEDIATEK)		+= mediatek
 machine-$(CONFIG_ARCH_MESON)		+= meson
+machine-$(CONFIG_ARCH_MICROCHIPSW)	+= microchipsw
 machine-$(CONFIG_ARCH_MMP)		+= mmp
 machine-$(CONFIG_ARCH_MVEBU)		+= mvebu
 machine-$(CONFIG_ARCH_NEXELL)		+= nexell
diff --git a/arch/arm/mach-microchipsw/Kconfig b/arch/arm/mach-microchipsw/Kconfig
new file mode 100644
index 00000000000..c759b0cbd7c
--- /dev/null
+++ b/arch/arm/mach-microchipsw/Kconfig
@@ -0,0 +1,28 @@
+if ARCH_MICROCHIPSW
+
+config SYS_SOC
+	default "microchipsw"
+
+config SYS_VENDOR
+	default "microchip"
+
+choice
+	prompt "Microchip switch SoC select"
+	help
+	  Select the Microchip Ethernet switch SoC family supported by
+	  this U-Boot build.
+
+config TARGET_LAN969X
+	bool "Microchip LAN969x SoC"
+	select ARM64
+	select ARCH_SUPPORT_TFABOOT
+	select DM_SERIAL
+	select DM_GPIO
+	imply OF_UPSTREAM
+	help
+	  Enable support for the Cortex-A53 based Microchip LAN969x
+	  switch SoCs.
+
+endchoice
+
+endif
diff --git a/arch/arm/mach-microchipsw/Makefile b/arch/arm/mach-microchipsw/Makefile
new file mode 100644
index 00000000000..39eca321705
--- /dev/null
+++ b/arch/arm/mach-microchipsw/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0+
+
+obj-$(CONFIG_TARGET_LAN969X) += lan969x/
diff --git a/arch/arm/mach-microchipsw/include/mach/clk.h b/arch/arm/mach-microchipsw/include/mach/clk.h
new file mode 100644
index 00000000000..e69de29bb2d
diff --git a/arch/arm/mach-microchipsw/include/mach/soc.h b/arch/arm/mach-microchipsw/include/mach/soc.h
new file mode 100644
index 00000000000..8ea55a75032
--- /dev/null
+++ b/arch/arm/mach-microchipsw/include/mach/soc.h
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/*
+ * Copyright (C) 2023 Microchip Technology Inc. and its subsidiaries.
+ */
+
+#ifndef _MICROCHIPSW_SOC_H_
+#define _MICROCHIPSW_SOC_H_
+
+#if defined(CONFIG_TARGET_LAN969X)
+#include <asm/types.h>
+
+enum lan969x_boot_source {
+	BOOT_SOURCE_EMMC = 0,
+	BOOT_SOURCE_QSPI,
+	BOOT_SOURCE_SDMMC,
+	BOOT_SOURCE_NONE
+};
+
+phys_size_t tfa_get_dram_size(void);
+
+enum lan969x_boot_source tfa_get_boot_source(void);
+
+int tfa_get_board_number(void);
+
+phys_size_t tfa_get_sram_info(int ix, phys_addr_t *start);
+
+#endif /* CONFIG_TARGET_LAN969X */
+#endif /* _LAN969X_SOC_H_ */
diff --git a/arch/arm/mach-microchipsw/lan969x/Makefile b/arch/arm/mach-microchipsw/lan969x/Makefile
new file mode 100644
index 00000000000..efa5153a3b7
--- /dev/null
+++ b/arch/arm/mach-microchipsw/lan969x/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0+
+
+obj-y = soc.o
diff --git a/arch/arm/mach-microchipsw/lan969x/soc.c b/arch/arm/mach-microchipsw/lan969x/soc.c
new file mode 100644
index 00000000000..48451f45785
--- /dev/null
+++ b/arch/arm/mach-microchipsw/lan969x/soc.c
@@ -0,0 +1,138 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+#include <asm/io.h>
+#include <dm/uclass.h>
+#include <linux/arm-smccc.h>
+#include <linux/bitfield.h>
+
+#include <asm/arch/soc.h>
+
+#define CPU_RESET_PROT_STAT	0xe00c0088
+#define SYS_RST_PROT_VCORE_M	BIT(5)
+
+#define GCB_CHIP_ID		0xe2010000
+#define PART_ID_M		GENMASK(27, 12)
+
+#define GCB_SOFT_RST		0xe201000c
+#define CHIP_SOFT_RST_M		BIT(0)
+
+#define SIP_SVC_UID		0x8200ff01
+#define SIP_SVC_VERSION		0x8200ff02
+#define SIP_SVC_GET_BOOTSRC	0x8200ff09
+#define SIP_SVC_GET_DDR_SIZE	0x8200ff0a
+#define SIP_SVC_GET_BOARD_NO	0x8200ff0b
+#define SIP_SVC_SRAM_INFO	0x8200ff0d
+
+enum lan969x_part_id {
+	LAN9691VAO = 0x9691,  /* lan969x-40-VAO */
+	LAN9692VAO = 0x9692,  /* lan969x-65-VAO */
+	LAN9693VAO = 0x9693,  /* lan969x-100-VAO */
+	LAN9694	   = 0x9694,  /* lan969x-40 */
+	LAN9694TSN = 0x9695,  /* lan969x-40-TSN */
+	LAN9694RED = 0x969A,  /* lan969x-40-RED */
+	LAN9696    = 0x9696,  /* lan969x-60 */
+	LAN9696TSN = 0x9697,  /* lan969x-60-TSN */
+	LAN9696RED = 0x969B,  /* lan969x-60-RED */
+	LAN9698    = 0x9698,  /* lan969x-100 */
+	LAN9698TSN = 0x9699,  /* lan969x-100-TSN */
+	LAN9698RED = 0x969C,  /* lan969x-100-RED */
+};
+
+enum lan969x_boot_source tfa_get_boot_source(void)
+{
+	struct arm_smccc_res res;
+
+	arm_smccc_smc(SIP_SVC_GET_BOOTSRC, -1, 0, 0, 0, 0, 0, 0, &res);
+	if (res.a0)
+		return BOOT_SOURCE_NONE;
+
+	return (enum lan969x_boot_source)res.a1;
+}
+
+phys_size_t tfa_get_dram_size(void)
+{
+	struct arm_smccc_res res;
+
+	arm_smccc_smc(SIP_SVC_GET_DDR_SIZE, -1, 0, 0, 0, 0, 0, 0, &res);
+	if (res.a0)
+		return 0;
+
+	return res.a1;
+}
+
+int tfa_get_board_number(void)
+{
+	struct arm_smccc_res res;
+
+	arm_smccc_smc(SIP_SVC_GET_BOARD_NO, -1, 0, 0, 0, 0, 0, 0, &res);
+	if (res.a0)
+		return 0;
+
+	return res.a1;
+}
+
+phys_size_t tfa_get_sram_info(int ix, phys_addr_t *start)
+{
+	struct arm_smccc_res res;
+
+	arm_smccc_smc(SIP_SVC_VERSION, 0, 0, 0, 0, 0, 0, 0, &res);
+	if (res.a0 == 0 && res.a1 <= 1) {
+		/* SRAM info supported > 0.1 */
+		return 0;
+	}
+
+	arm_smccc_smc(SIP_SVC_SRAM_INFO, ix, 0, 0, 0, 0, 0, 0, &res);
+	if (res.a0) {
+		/* No SRAM segment 'ix' */
+		return 0;
+	}
+
+	/* Have SRAM segment */
+	*start = res.a1;
+	return res.a2;
+}
+
+__weak void reset_cpu(void)
+{
+	clrbits_le32(CPU_RESET_PROT_STAT, SYS_RST_PROT_VCORE_M);
+	setbits_le32(GCB_SOFT_RST, CHIP_SOFT_RST_M);
+}
+
+static char *part_id_string(u32 chip_id_reg)
+{
+	switch (FIELD_GET(PART_ID_M, chip_id_reg)) {
+	case LAN9691VAO:
+		return "LAN9691VAO";
+	case LAN9692VAO:
+		return "LAN9692VAO";
+	case LAN9693VAO:
+		return "LAN9693VAO";
+	case LAN9694:
+		return "LAN9694";
+	case LAN9694TSN:
+		return "LAN9694TSN";
+	case LAN9694RED:
+		return "LAN9694RED";
+	case LAN9696:
+		return "LAN9696";
+	case LAN9696TSN:
+		return "LAN9696TSN";
+	case LAN9696RED:
+		return "LAN9696RED";
+	case LAN9698:
+		return "LAN9698";
+	case LAN9698TSN:
+		return "LAN9698TSN";
+	case LAN9698RED:
+		return "LAN9698RED";
+	default:
+		return "Unknown ID";
+	}
+}
+
+int print_cpuinfo(void)
+{
+	printf("CPU:   %s\n", part_id_string(readl(GCB_CHIP_ID)));
+
+	return 0;
+}
diff --git a/include/configs/lan969x.h b/include/configs/lan969x.h
new file mode 100644
index 00000000000..f1cf0589045
--- /dev/null
+++ b/include/configs/lan969x.h
@@ -0,0 +1,35 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/*
+ * Copyright (C) 2022 Microchip Technology Inc. and its subsidiaries.
+ */
+
+#ifndef __LAN969X_CONFIG_H
+#define __LAN969X_CONFIG_H
+
+#include <linux/sizes.h>
+
+/* LAN969X defines */
+#define LAN969X_QSPI0_MMAP      UL(0x20000000)
+#define LAN969X_QSPI0_RANGE     SZ_256M
+#define LAN969X_SRAM_BASE       UL(0x00100000)
+#define LAN969X_SRAM_SIZE       SZ_2M
+#define LAN969X_DDR_BASE        UL(0x60000000)
+#define LAN969X_DDR_SIZE_DEF    (SZ_1G - (SZ_1G / 8)) /* ECC enabled cost 1/8th capacity */
+#define LAN969X_DDR_SIZE_MAX    SZ_2G
+
+#define LAN969X_DEV_BASE	UL(0xE0000000)
+#define LAN969X_DEV_SIZE	UL(0x10000000)
+
+#define LAN969X_USB_BASE	0x300000
+#define LAN969X_USB_SIZE	0x80000
+
+#define PHYS_SDRAM_1		LAN969X_DDR_BASE
+#define PHYS_SDRAM_1_SIZE	LAN969X_DDR_SIZE_MAX /* Used for MMU table - only */
+
+#define CFG_SYS_SDRAM_BASE      LAN969X_DDR_BASE
+#define CFG_SYS_INIT_RAM_ADDR	(LAN969X_DDR_BASE + SZ_64M)
+#define CFG_SYS_INIT_RAM_SIZE	SZ_32K
+
+#define CFG_SYS_BOOTMAPSZ	SZ_64M	/* Initial map for Linux*/
+
+#endif	/* __LAN969X_CONFIG_H */
-- 
2.56.1

