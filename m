Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990EB606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 12:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZpGTFL5d;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrhM7L7v
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 619C660685;
	Tue,  8 Dec 2026 12:50:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3dAGCNrEpKnF; Tue,  8 Dec 2026 12:50:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1B4CE6069D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796734231;
	b=S1iebHLESMh5gF4NsqRLYuFVQ9zmlcdcGfVqv5K5VzG/N+7IGAUtUXALPhjKWnMvpM4R
	 Ih1YrGcYSf8jyrJnr6YXCF27puAYmU8lWDnWBmnXZ0dO1lkddk4Ae+9wy3eYRrIoIHu88
	 uSYODqL13Qq4VT9RhrwL2JEx+QB5AF8tptY5pb/iRf5XrRW1iALh60+X3z478s91T+HH3
	 lD8uOhg/HidPqA/1N27kc+LFFZCA5Y+fQUiFypOm8xElY/wYSxpajtv1cXYe2TmJ4DaGU
	 mN/S4DFjPprQihSKby33PQkVR8WuAs+KxgKXNudGpE3iqW6xU7HIvEsNv+Ry0QTBm5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796734231;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dA0zaAH4fKllq6QP+6lDCezkmU/eXFoS7vHMa7j9R98=;
	b=tMmKAtf3ya0FHB+Fqe0D5zNv6E2V57SMysIAVewBlSds11U120gv6l6sG6acVmfrJ0rU
	 Qcin7MLi7kps9BUEK6QTtQd+xpANST/TWir2dR4IflI+nSw5Od7hfPrLRWjcYzWYrg4w7
	 Y+LX1MXN/u/Yfn7ck1gGc2Oo9ssCsg65QBqxqJliwrjCkvH1PODkLXquxAIzlgxbM0NkF
	 qAYKBoRYBGPZ96f0awTYvjrhKDH8bZYlHm0MQyOAQpumoLqnH70KX5Lc85dA338LGQsul
	 7B+l8a3bjQd+AilL2eB7+9HgZTTslTLY+d8bj0/e9I3oVwYczY/Vb6TEXxzgoub1A3Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796734231;
	bh=dA0zaAH4fKllq6QP+6lDCezkmU/eXFoS7vHMa7j9R98=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZpGTFL5dbcTIWxVrYvK8jRCkNl0usnHwFlqFZ1fwEuz8hAefOucQeLYtBu2C+vX/7
	 rnkn7ALupqntL6syMhlKBcYhqORrYCIoEAhU0twTK/K8oXd+R3PrZRufFK3aUowlop
	 Xc3ne0UR/eRvh6J4ascsK1F8irkVOWpzBnzgbh4esnvmWwlIVsRD8nndM6HPPR4/eZ
	 hySPa1qoCCHWbb7tLnmBpgWx+kGQyuKrEV7hJ0GMG/8GwPUE+2Try0nwN91HUr7u5C
	 TkmoU3ja4+SlsPizVC+iXsMslzR7grsvgPmodKl2Ycy9XgsUFgZvS8IBfSW53fnUNL
	 4nCppNaBiQUbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B4CE6069D;
	Tue,  8 Dec 2026 12:50:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id F1B841C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D711180D5B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tvs-6S5oGO3b for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:54:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8995F80D5A
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=bhargavdas100@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=zrhM7L7v
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8995F80D5A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:41 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id A54EA847D6; Tue,  8 Dec 2026 10:54:39 +0100 (CET)
Received: from mail-dl1-x122e.google.com (mail-dl1-x122e.google.com
 [IPv6:2607:f8b0:4864:20::122e])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 2C80F83108
 for <u-boot@lists.denx.de>; Tue,  8 Dec 2026 10:54:32 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=bhargavdas100@gmail.com
Received: by mail-dl1-x122e.google.com with SMTP id
 a92af1059eb24-1b5d5f5a5adso2397257c88.1
 for <u-boot@lists.denx.de>; Tue, 08 Dec 2026 01:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796723670; x=1797328470; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dA0zaAH4fKllq6QP+6lDCezkmU/eXFoS7vHMa7j9R98=;
 b=zrhM7L7vQkglBmeJ4S5Tixt1RLu9+/0HgHQQSwBZYpG5CnGeOuyKKI4Cm3er6zW+ct
 e/TOpa2L4S3V9rYmkNVtH/47CCQ8uR7HM2thdr9jK5x/qcey5+seakTRKj34+4juBfns
 CKmP+SXKDVrnOM/8F+n0P8g84835U1Qj1RNaGp0kkH0SmXrU4qzyqKlCVHKrIGG8OtOY
 DKzmc1YAgAySGip7q83DMAc2Vu9lOIXah9PW/T5eYE91rE2hElirPRWh0k4vfkWKrisp
 ToMRYAZcBRMiy6wECyAsQ2Pyc4DOO5wwtD6drbVSAeXKL/ptMd+JdkZ6rZ9iQ9bDajSR
 p6ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796723670; x=1797328470;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dA0zaAH4fKllq6QP+6lDCezkmU/eXFoS7vHMa7j9R98=;
 b=HNB1sKj34ef0Z9Z0yCeO16ZvwtT93C8z5FVDgbfVCKuKsprpoduvmx9njFcuB7/GoJ
 uzpMionuhQuXor/LKE9YsLBbGjIwdbKAtYA3V+Vb+flfNTKrJKlCQNb+BwQYG2j4n9M5
 1RykrSP0y52S/djYnM1oXLucHZkWtllUTChoZ4zbVOzbbmebRXEwYuUmyVMOSuiEohJK
 J1HhR3Gl06vM7syIIg36itRHOvA1l9//025ZXB9kASB9Wmgfb+wsVrMqAgTNoCmh2IxC
 g1Eqja1A5JGTJV8I414qPzxfosHYCUsIQGIxV+Btv/iCDefqI10DTBZVEH1x4hsYUI0i
 qH8A==
X-Gm-Message-State: APuU4Z/HO4BmKc/XpIIKRs7K+4iUFtjumlbRmBs5tiijjgBdt/NAVWy3
 KQ+9kp5tiXU1p4zhxwM6xUlCj22dw6S/bad2+xZlzRtsCs8hMIksgbCD/VIMdH/8
X-Gm-Gg: AZFdTZdMQbUZdRyhkeRuxFxmIVizp5EW1RJltZUume/Yc4JYCEro6G9gsqILrWXQ1Y0
 j8YvRGBbtmPhxJyhZHapNt1XVt4aG0RTAMlYZuUiY865pfDJ5bGUEpRYg1kqhs2Y8eAgRlxUZ3W
 NEJOwwNx9UzuoVVAYtMvAIuE8ZF8uyXv1dPbMDKBKu8fpom67Ar/a0Pku6yCzRGGwvfHP/wd7ls
 5Zj1BBacSYqoIeG7h46BACpaBTm6gJATXQ72v7PzxSVLUEWkOwNo+dbZ7JsFNj+roprHA5RyeN9
 oVZuqQVKE8CUcDdK3lfBBGBDl09FG9FCREHQ3LYlmn2vBQw+Fj1p1d0c63ZEVueaaUv8PGPrTZF
 QO+ir7r/KrM/sJhUFuL0GGwy5baNZfw1J5OBE/DAF10VGXcfOtT/wRboF/xIKj5LEWxvFPfAvAj
 bJ/g71ps+TejmrGpy4l9oQYkVdsBEGYKgD9v9DS+Kbu6a34e1aoQVd+Hw0qi4aoBQpLFe0k5tBt
 72KRVdK4FyTW7t0Pzya6gjebgdpiKRp8dyrGYIf9L/KhWoxtAfZDuvY61IJUW7gI2nKAHyQfptH
 PT3q8dmxHGlS5W04VxmX7Fkjdx7D1DQIeoRNo0qX5PqKxQ==
X-Received: by 2002:a05:7022:f50e:b0:1b5:c3a5:3f1 with SMTP id
 a92af1059eb24-1b5d7114b39mr16471576c88.38.1796723670170; 
 Tue, 08 Dec 2026 01:54:30 -0800 (PST)
Received: from bhargav-Legion-Y540.. ([49.207.225.166])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646217esm38615854c88.11.2026.12.08.01.54.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 01:54:29 -0800 (PST)
From: Bhargav Das <bhargavdas100@gmail.com>
To: u-boot@lists.denx.de
Cc: trini@konsulko.com, sjg@chromium.org, Bhargav Das <bhargavdas100@gmail.com>
Subject: [PATCH v3 5/5] board: raspberrypi: Add Pico 2 support
Date: Tue,  8 Dec 2026 15:23:52 +0530
Message-ID: <20261208095355.99398-6-bhargavdas100@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208095355.99398-1-bhargavdas100@gmail.com>
References: <20261208095355.99398-1-bhargavdas100@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 08 Dec 2026 12:50:15 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add board support for the Raspberry Pi Pico 2.

Add the board configuration and early initialization, including debug
UART pin setup and SRAM memory setup.

UART1 and TIMER0 are enabled by default. TIMER1 is supported but must
be enabled in the device tree to use it.

Document building and flashing the image, the console configuration,
and an example of chain-loading a Zephyr image.

Signed-off-by: Bhargav Das <bhargavdas100@gmail.com>
---
Changes in v3:
- Keep the target, board Kconfig and defconfig together.
- Use OF_SEPARATE and remove the explicit console index.
- Read SRAM size and banks from the device tree.
- Remove the placeholder serial number and empty board_init().
- Move board-independent initialization into the SoC code.
- Add Pico 2 build, flashing and console documentation.

 arch/arm/Kconfig                          |  2 +-
 arch/arm/include/asm/arch-rp2xxx/rp2350.h |  2 +-
 arch/arm/mach-rp2xxx/rp2350.c             | 11 ++++
 board/raspberrypi/pico2/Kconfig           | 36 ++++++++++++
 board/raspberrypi/pico2/MAINTAINERS       |  7 +++
 board/raspberrypi/pico2/Makefile          |  3 +
 board/raspberrypi/pico2/pico2.c           | 49 ++++++++++++++++
 configs/rpi_pico2_defconfig               | 30 ++++++++++
 doc/board/raspberrypi/pico2.txt           | 71 +++++++++++++++++++++++
 include/configs/rpi_pico2.h               |  8 +++
 10 files changed, 217 insertions(+), 2 deletions(-)
 create mode 100644 board/raspberrypi/pico2/Kconfig
 create mode 100644 board/raspberrypi/pico2/MAINTAINERS
 create mode 100644 board/raspberrypi/pico2/Makefile
 create mode 100644 board/raspberrypi/pico2/pico2.c
 create mode 100644 configs/rpi_pico2_defconfig
 create mode 100644 doc/board/raspberrypi/pico2.txt
 create mode 100644 include/configs/rpi_pico2.h

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index f4e3c8b8988..e57c85c546c 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -2353,7 +2353,6 @@ config SYS_KWD_CONFIG
 	  Path within the source directory to the kwbimage.cfg file to use
 	  when packaging the U-Boot image for use.
 
-
 source "arch/arm/mach-airoha/Kconfig"
 
 source "arch/arm/mach-apple/Kconfig"
@@ -2536,6 +2535,7 @@ source "board/vscom/baltos/Kconfig"
 source "board/phytium/durian/Kconfig"
 source "board/phytium/pomelo/Kconfig"
 source "board/phytium/pe2201/Kconfig"
+source "board/raspberrypi/pico2/Kconfig"
 source "board/xen/xenguest_arm64/Kconfig"
 
 source "arch/arm/Kconfig.debug"
diff --git a/arch/arm/include/asm/arch-rp2xxx/rp2350.h b/arch/arm/include/asm/arch-rp2xxx/rp2350.h
index a97ed48594c..9b9ae10630c 100644
--- a/arch/arm/include/asm/arch-rp2xxx/rp2350.h
+++ b/arch/arm/include/asm/arch-rp2xxx/rp2350.h
@@ -119,7 +119,7 @@ struct rp2350_resets_regs {
 
 #define RP2350_RESETS           ((struct rp2350_resets_regs *)RP2350_RESETS_BASE)
 
-/* Reset bits for peripherals we care about */
+/* Reset bits for peripherals */
 #define RESETS_RESET_UART0      BIT(26)
 #define RESETS_RESET_UART1      BIT(27)
 #define RESETS_RESET_PLL_SYS    BIT(14)
diff --git a/arch/arm/mach-rp2xxx/rp2350.c b/arch/arm/mach-rp2xxx/rp2350.c
index 1f2e8fc8a7c..8412b304082 100644
--- a/arch/arm/mach-rp2xxx/rp2350.c
+++ b/arch/arm/mach-rp2xxx/rp2350.c
@@ -183,3 +183,14 @@ void rp2350_soc_init(void)
 	rp2350_clocks_init();
 #endif
 }
+
+/*
+ * This would be same for all boards using RP2350 SoC.
+ * Hence, we can keep it here in SoC specific file.
+ */
+int board_early_init_f(void)
+{
+	rp2350_soc_init();
+
+	return 0;
+}
diff --git a/board/raspberrypi/pico2/Kconfig b/board/raspberrypi/pico2/Kconfig
new file mode 100644
index 00000000000..39f67ee914b
--- /dev/null
+++ b/board/raspberrypi/pico2/Kconfig
@@ -0,0 +1,36 @@
+config TARGET_RPI_PICO2
+	bool "Raspberry Pi Pico 2"
+	depends on ARCH_RP2XXX
+	select RP2350
+	select DEBUG_UART_BOARD_INIT if DEBUG_UART
+	help
+	  Select this for Raspberry Pi Pico 2 board support.
+	  This allows U-Boot to boot on the ARM core.
+
+if TARGET_RPI_PICO2
+
+config SYS_SOC
+	default "rp2xxx"
+
+config SYS_BOARD
+	default "pico2"
+
+config SYS_VENDOR
+	default "raspberrypi"
+
+config SYS_CONFIG_NAME
+	default "rpi_pico2"
+
+config RP2350_DEBUG_UART_TX_GPIO
+	int "Debug UART TX GPIO"
+	default 4
+	help
+	  GPIO pin routed to the debug UART TX signal.
+
+config RP2350_DEBUG_UART_RX_GPIO
+	int "Debug UART RX GPIO"
+	default 5
+	help
+	  GPIO pin routed to the debug UART RX signal.
+
+endif
diff --git a/board/raspberrypi/pico2/MAINTAINERS b/board/raspberrypi/pico2/MAINTAINERS
new file mode 100644
index 00000000000..73d4210f746
--- /dev/null
+++ b/board/raspberrypi/pico2/MAINTAINERS
@@ -0,0 +1,7 @@
+RPI PICO2 BOARD
+M:	Bhargav Das <bhargavdas100@gmail.com>
+S:	Maintained
+F:	arch/arm/dts/rp2350*
+F:	board/raspberrypi/pico2/
+F:	configs/rpi_pico2_defconfig
+F:	include/configs/rpi_pico2.h
diff --git a/board/raspberrypi/pico2/Makefile b/board/raspberrypi/pico2/Makefile
new file mode 100644
index 00000000000..a2929172d0a
--- /dev/null
+++ b/board/raspberrypi/pico2/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0+
+
+obj-y	+= pico2.o
diff --git a/board/raspberrypi/pico2/pico2.c b/board/raspberrypi/pico2/pico2.c
new file mode 100644
index 00000000000..8a057541992
--- /dev/null
+++ b/board/raspberrypi/pico2/pico2.c
@@ -0,0 +1,49 @@
+// SPDX-License-Identifier: GPL-2.0+
+#include <debug_uart.h>
+#include <env.h>
+#include <init.h>
+#include <asm/global_data.h>
+#include <asm/arch/rp2350.h>
+
+DECLARE_GLOBAL_DATA_PTR;
+
+#ifdef CONFIG_DEBUG_UART_BOARD_INIT
+void board_debug_uart_init(void)
+{
+	u32 uart_reset;
+
+#if CONFIG_DEBUG_UART_BASE == RP2350_UART0_BASE
+	uart_reset = RESETS_RESET_UART0;
+#elif CONFIG_DEBUG_UART_BASE == RP2350_UART1_BASE
+	uart_reset = RESETS_RESET_UART1;
+#else
+#error "CONFIG_DEBUG_UART_BASE must select RP2350 UART0 or UART1"
+#endif
+
+	rp2350_clocks_init();
+	rp2350_uart_pinmux_init(uart_reset, CONFIG_RP2350_DEBUG_UART_TX_GPIO,
+				CONFIG_RP2350_DEBUG_UART_RX_GPIO);
+}
+#endif
+
+/*
+ * dram_init() - Report SRAM size to U-Boot
+ *
+ * RP2350 has 520KB of on-chip SRAM. There is no external DRAM.
+ * U-Boot's "DRAM" in this context is the on-chip SRAM.
+ * This is used to place stack, heap, and loaded images correctly.
+ */
+int dram_init(void)
+{
+	return fdtdec_setup_mem_size_base();
+}
+
+/*
+ * dram_init_banksize() - Set up memory bank info
+ *
+ * Single contiguous SRAM bank on RP2350.
+ */
+int dram_init_banksize(void)
+{
+	return fdtdec_setup_memory_banksize();
+}
diff --git a/configs/rpi_pico2_defconfig b/configs/rpi_pico2_defconfig
new file mode 100644
index 00000000000..dde36c45547
--- /dev/null
+++ b/configs/rpi_pico2_defconfig
@@ -0,0 +1,30 @@
+CONFIG_ARM=y
+CONFIG_SYS_ICACHE_OFF=y
+CONFIG_SYS_DCACHE_OFF=y
+CONFIG_ARCH_RP2XXX=y
+CONFIG_TEXT_BASE=0x10000000
+CONFIG_SYS_MALLOC_LEN=0x8000
+CONFIG_NR_DRAM_BANKS=1
+CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x20082000
+CONFIG_ENV_SIZE=0x1000
+CONFIG_DEFAULT_DEVICE_TREE="rp2350-pico2"
+CONFIG_DM_RESET=y
+CONFIG_SYS_LOAD_ADDR=0x20010000
+CONFIG_DEBUG_UART_BASE=0x40078000
+CONFIG_DEBUG_UART_CLOCK=150000000
+CONFIG_TARGET_RPI_PICO2=y
+CONFIG_DEBUG_UART=y
+CONFIG_BOARD_EARLY_INIT_F=y
+# CONFIG_BOARD_INIT is not set
+CONFIG_HUSH_PARSER=y
+CONFIG_SYS_PROMPT="RP2350> "
+CONFIG_CMD_TIMER=y
+CONFIG_NO_NET=y
+CONFIG_CLK=y
+CONFIG_RESET_RP2350=y
+CONFIG_DEBUG_UART_PL011=y
+CONFIG_PL01X_SERIAL=y
+CONFIG_SYSRESET=y
+CONFIG_TIMER=y
+CONFIG_RP2350_TIMER=y
diff --git a/doc/board/raspberrypi/pico2.txt b/doc/board/raspberrypi/pico2.txt
new file mode 100644
index 00000000000..436bb295189
--- /dev/null
+++ b/doc/board/raspberrypi/pico2.txt
@@ -0,0 +1,71 @@
+Raspberry Pi Pico 2
+===================
+
+The Raspberry Pi Pico 2 is based on the RP2350 SoC. This U-Boot target runs
+on the ARM Cortex-M33 core, uses the on-chip 520 KiB SRAM, and executes from
+the XIP flash window at 0x10000000. The board has no external DRAM.
+
+Build
+-----
+
+Configure and build U-Boot with the ARM bare-metal toolchain:
+
+    make rpi_pico2_defconfig
+    make CROSS_COMPILE=arm-none-eabi-
+
+The build produces u-boot.bin. The image is linked for XIP at 0x10000000 and
+includes the RP2350 IMAGE_DEF metadata required by the boot ROM.
+
+Flashing
+--------
+
+Install `picotool` on the host. Put the Pico 2 into BOOTSEL mode by holding
+BOOTSEL while connecting it over USB, then convert and load the image:
+
+    picotool uf2 convert u-boot.bin u-boot.uf2 --family rp2350-arm-s \
+        --offset 0x10000000
+    picotool load u-boot.uf2 -v -x
+
+The ``-x`` option executes U-Boot after loading it.
+
+Zephyr chain-loading example
+---------------------------
+
+This port has been used to run a downstream Zephyr image directly from the
+U-Boot shell. Configure Zephyr's console for UART1 (GPIO 4 TX and GPIO 5 RX),
+and link the Zephyr image for XIP at 0x10040000 so it does not overlap U-Boot
+at 0x10000000.
+
+Load the Zephyr UF2 to flash with picotool:
+
+    picotool load build/zephyr/zephyr.uf2 -v
+
+At the U-Boot prompt, inspect the first two words of the Zephyr vector table.
+The first word is the initial stack pointer; the second is the reset handler
+address. Start the application at that reset handler, not at the image base:
+
+    RP2350> md.l 0x10040000 2
+    10040000: 20002f00 10045fd1                    ./. ._..
+    RP2350> go 10045fd1
+    ## Starting application at 0x10045FD1 ...
+
+    uart:~$
+    uart:~$ version
+    Zephyr version 4.4.99
+
+
+Console
+-------
+
+The default console is UART1 at 115200 baud, using GPIO 4 for TX and GPIO 5
+for RX. The default U-Boot prompt is "RP2350> ".
+
+Current configuration
+---------------------
+
+The board initialization starts the 12 MHz crystal oscillator, configures the
+system PLL for a 150 MHz system clock, and initializes the UART pins. The
+default device tree enables UART1 and timer 0. U-Boot uses one timer as its
+global time source; the chosen timer can be set with the "tick-timer"
+property under /chosen. To select timer 1, enable its device tree node and set
+"tick-timer = <&timer1>;" under /chosen.
diff --git a/include/configs/rpi_pico2.h b/include/configs/rpi_pico2.h
new file mode 100644
index 00000000000..c64cf21bbb4
--- /dev/null
+++ b/include/configs/rpi_pico2.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+
+#ifndef _RPI_PICO2_H_
+#define _RPI_PICO2_H_
+
+#include <asm/arch/rp2350.h>
+
+#endif /* _RPI_PICO2_H_ */
-- 
2.43.0

