Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B682606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RA5Ltxn5;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s7EHInEY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5D6BC60711;
	Sat, 19 Dec 2026 09:43:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tYAwUYa2kT19; Sat, 19 Dec 2026 09:43:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6D6B3606B3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673427;
	b=sMCOd3/bZKtlpcz+yXJor6Qyp4oEkpy9U0+4YCZmX5YmbHfktSajgI2mOBrNbVcGZ3tP
	 Fvx9XBhGJPKUJT0MNx2t4SgZbOBGM7B8TkXmsjhZeuM3EA4HH4rz+bnmXf0ScJLczulTF
	 HhlTwS+2VM+EiZyiSzizkgR4SpgrTyj6tPny/VjeNpzxQsF7k1HXGPOvPpPPBpISQ49ai
	 VWgxSB+9PLi5S5fGnHD/C31iScumZV1fe4BljhibDRksSAkHhDP64Inn6GQ5M1XkvqTRm
	 +2QZfwYKdF03mHEDGsTkjaoNfVpBdp/cTu2Qb2N1/UxBOU1Pi3C2xMvcTp62G/RCsnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673427;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=HxX9HIt4bR6kADelckgX6PcJjOZgkgXmy6ufnnQJwOI=;
	b=lNrro/STt4CYFKO2VT5ydWjT/1cZ8o0aroUnH/V7gD6Me/VrdeDAFOuWJtuWfFHoT8z2
	 Zkmvh00aVPV8Nv5dZoT9GYpaDSd+HzcP7W7Q5KIu30jqBWvbEKq7vRbNA5A1KL8F2uYJI
	 MEencxbNjMV1MCEHS9a7jh5cvEkJGg2TiWKVmX7zKfaFtaw7jkEypEuFcrQpfCyZyd1te
	 E+OqTYQjD7Ap9s/Va0BdhvTWGWC1asbzmPfiVxT99qwa4ean4YK5lwl2stsgBvuZx8ubL
	 atpReyrLb1dAr2MD3xICCPWnEx6q6mM7Okhxp8R4YqpeFfU/d8W8PV5RXK5NbcTqWqw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s7EHInEY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673427;
	bh=HxX9HIt4bR6kADelckgX6PcJjOZgkgXmy6ufnnQJwOI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RA5Ltxn5CxCHdsbLTE+b7V+rUhXdDXLw8CeGTQBONTd/RLL3NO/e+3G/MIzsyHnkm
	 jGAP/ljem0elG6at/Rz9TtnDyrYxUaGOSlO5YrLkY67GXql4CScNmGWI4CmBokMbJD
	 oaQ4jz5o78yqLt42bf8W3BFULEEFOfIXrkus//tqjHHlXZ8zIHFdZMDiAJv8wRD3JJ
	 XzSEfC/uCJ+iqXa0ij1m5uWJEACRFrZXJXbMLXpiAQ/s1Idl9PSA6FrruK/ELomI33
	 HioLrMOEzKBIZbOAVDK2FarA2wgejKZG8QhbXqW9cJpFliDWAsxEeZdgiZGGAbypIC
	 e2kPS7ATLaFsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6D6B3606B3;
	Sat, 19 Dec 2026 09:43:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E14371A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DEFF6606BB
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q0xhZ7cP0_NE for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:43:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C6D8A6069E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=s7EHInEY
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C6D8A6069E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:44 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4ef558eee88so23518f8f.0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673423; x=1798278223;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HxX9HIt4bR6kADelckgX6PcJjOZgkgXmy6ufnnQJwOI=;
 b=s7EHInEYyRmxNvsQBJEJ6kDMKp/T0t6qiPdH7ntQWTGkN33wgkNOzKwbguQwDG8sqH
 g8j7WDPwRkZmkJps02N/+j3waFCyObY76PC9a9KhnMKaRg8MA2cxWIfDDL8roHsSq+yt
 8xuJV9x9DXJoRwV7hEOKfW8d0WJhK0u05ek7ci1zY2L6e76UXtnIlDWzo3W9pWj5Olzm
 Ih4u9O8ryDau5qDcxMYvMEtZiY3aCvKSHmXo2ouAw56eGPbD3kr/yZXL2MxKCCl5KDIt
 85E+ODfKsdgTbCpcCO23tX8zuelnznrB7bIHsEMhXZHSW4kqN1ezPWd21jb10Q4oYfkn
 aOGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673423; x=1798278223;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HxX9HIt4bR6kADelckgX6PcJjOZgkgXmy6ufnnQJwOI=;
 b=dqp4D/68taGtG7MMsOgO7cQfEFklYM/Th1EeEAZ/PsjZoo2xUj8+x3MmMVEnZq/2NA
 3GGkRW00vKU99PZfFBHwCVwnUaug8mcm05k1HTfXvbKGFlYspT4fd2Ls44nqj37haZl7
 O2SrT8NyJf+/ikdTejBsyrFA6NROSW7hjoKwPFinUR7AwQA2/AiiEU0XdRn4PiMlLMRC
 7AdZ4ovrloCLs4iUZ6mXKaYnoKSln/1Il08vGKUtT1GsGHlfBul9SFtjbQro38snFSBS
 AiMDMJPprA8GY9nGYTL0qUl8pBY+Lj4IT2mHN/FM8Ms9H1QA9hwx0f2ZVhp73wZTU0lj
 7mcA==
X-Forwarded-Encrypted: i=1;
 AL+hErGRjCmeUvBfvJNAftPVrK5wb3gOm0mvO30O/unE7rX717MHoptYtN24DTZtuMQQzrKFVKpyVCU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFqZsJTmVQCYdBxAEliNKOZouwLariUD9xitD1ws3wwB+GigeJs
 fCM3TiN+snC6lGGLuotVF4r682S790YtfKFlmpi4j83bnBUufvAihY90dNS7Me0Q+W4=
X-Gm-Gg: AZFdTZfBQuBoAoR5LddMEhAuMHWwwfGNMg5BKLGFPQpHEnrmS1xAVDPYEi4AfZpZddl
 4MQq6Z5l9nHz36PBNDv7coEGEp/CSszkRnKKJfRhPP+40i5C+x85FLL1S4MQIjumBrtfCvK71iZ
 feUcG3HHo7YnPQ03fBkptqx6F2R3w6fmlJHW72HQTCXNeM4MuuaYUNyEPoxJvx3aG7KLJu6LKu4
 o5TGBd7M/luNEjzZtrLhpDnir33T56NMPZ1bFH64hUA4sPCvSAmcUftIQ0Yfcd4N5Q8H8Xc7QYN
 VEgKcpx4gpOTPH45FPJv/0p78tQWbMwZMnikRrUD7IDhy+CKDe6BeHl/HxwPwxt3Ej7r/G+4rfs
 EQ5QH8TxDRyntDjGtKc9SU1Mxw87oPUdp781lDS17rM6MPN/gK6YY4qmU/NEoZZ1WiuVDU4/qmT
 UZ4KGXjKUmBFUNGT7JR6GXKND1mmA9PYVW4BN6FpzWt2zne9bP1yoKHXFB99WsRS/TG7B91BK33
 T556QXigeIX+NcP3W5Ak0yvZhFxawpcFXZstl04HpgxzEo7LGcG/8Uge7Oj5+ZgN0sDDmUY0AZM
 VV0rtruGGAuVvepdaigeem3TkyL8oWukov6YT0A5JmtymthOSnCIgbLwuFvi3YNobYlDcauYLJs
 VUj2j89WFYwAr8M1xRufW/eH/NLZXKdLe8abcDHFNBW9m5JS2vMrPpmERArGABvyqilUQmbSbah
 db4Mu2WilDbYRgjReQ6oGDK59mzSrhB3moiDwZVUy3aqVDk3qTy40Z43cUn8GlWpS+qtMAsGmb7
 lKMI0ANZkhJPxxKKlIyDLixevv0tGv1IZpQdugYbSZHczbRSiASJWRgoeQ7Hn96g1Q/Vy8VSWGM
 WFw/Xy6epYD37P9cSot0gCPGpQeCTueBCs8fR+ToUX8VBcIOQVLs4vhfBy/XH1wjjcOo1Yu7BPC
 OkyK8ZsnNrUwQ0VZlCeyOEIYB2LoEPRnXy2dnOxx4dWWxOP+1IsQ6KU1r8ON4fIdtmhtWOaq7Z2
 Fm+GF9FMNfzg==
X-Received: by 2002:a05:6000:2504:b0:4df:487:a850 with SMTP id
 ffacd0b85a97d-4eef52965c0mr1438026f8f.16.1797673422723; 
 Sat, 19 Dec 2026 01:43:42 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.43.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:43:42 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 14/22] arm: bcm283x: Move the watchdog reset to its own file
Date: Sat, 19 Dec 2026 11:40:59 +0200
Message-ID: <20261219094219.1582403-15-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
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

__reset_cpu() only needs the watchdog registers it is passed. Move it to
arch/arm/mach-bcm283x/reset_cpu.c as bcm283x_reset_cpu(), a name that
cannot clash with other reset_cpu() helpers, together with the timeout
values it uses, and declare it in asm/arch/wdog.h.

The EFI runtime will build arch/arm/mach-bcm283x/reset_cpu.c a second
time, as code which must not call into U-Boot proper.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 arch/arm/mach-bcm283x/Makefile            |  2 +-
 arch/arm/mach-bcm283x/include/mach/wdog.h |  2 ++
 arch/arm/mach-bcm283x/reset.c             | 29 +++-----------------
 arch/arm/mach-bcm283x/reset_cpu.c         | 33 +++++++++++++++++++++++
 4 files changed, 39 insertions(+), 27 deletions(-)
 create mode 100644 arch/arm/mach-bcm283x/reset_cpu.c

diff --git a/arch/arm/mach-bcm283x/Makefile b/arch/arm/mach-bcm283x/Makefile
index 38e320307d9a..1616968774e3 100644
--- a/arch/arm/mach-bcm283x/Makefile
+++ b/arch/arm/mach-bcm283x/Makefile
@@ -3,7 +3,7 @@
 # (C) Copyright 2012 Stephen Warren
 
 obj-$(CONFIG_BCM2835) += lowlevel_init.o
-obj-y	+= init.o reset.o mbox.o msg.o phys2bus.o
+obj-y	+= init.o reset.o reset_cpu.o mbox.o msg.o phys2bus.o
 
 ifeq ($(CONFIG_GENERATE_ACPI_TABLE),y)
 obj-$(CONFIG_BCM2711) += bcm2711_acpi.o
diff --git a/arch/arm/mach-bcm283x/include/mach/wdog.h b/arch/arm/mach-bcm283x/include/mach/wdog.h
index b95056067493..3e802a9641db 100644
--- a/arch/arm/mach-bcm283x/include/mach/wdog.h
+++ b/arch/arm/mach-bcm283x/include/mach/wdog.h
@@ -24,4 +24,6 @@ struct bcm2835_wdog_regs {
 
 #define BCM2835_WDOG_WDOG_TIMEOUT_MASK		0x0000ffff
 
+void bcm283x_reset_cpu(struct bcm2835_wdog_regs *wdog_regs, ulong ticks);
+
 #endif
diff --git a/arch/arm/mach-bcm283x/reset.c b/arch/arm/mach-bcm283x/reset.c
index 1dc7ce50d1d3..452dcb21b277 100644
--- a/arch/arm/mach-bcm283x/reset.c
+++ b/arch/arm/mach-bcm283x/reset.c
@@ -13,8 +13,6 @@
 #include <asm/arch/wdog.h>
 #include <efi_loader.h>
 
-#define RESET_TIMEOUT 10
-
 /*
  * The Raspberry Pi firmware uses the RSTS register to know which partiton
  * to boot from. The partiton value is spread into bits 0, 2, 4, 6, 8, 10.
@@ -22,35 +20,14 @@
  */
 #define BCM2835_WDOG_RSTS_RASPBERRYPI_HALT	0x555
 
-/* max ticks timeout */
-#define BCM2835_WDOG_MAX_TIMEOUT	0x000fffff
-
 __efi_runtime_data struct bcm2835_wdog_regs *wdog_regs;
 
-static void __efi_runtime
-__reset_cpu(struct bcm2835_wdog_regs *wdog_regs, ulong ticks)
-{
-	uint32_t rstc, timeout;
-
-	if (ticks == 0)
-		timeout = RESET_TIMEOUT;
-	else
-		timeout = ticks & BCM2835_WDOG_MAX_TIMEOUT;
-
-	rstc = readl(&wdog_regs->rstc);
-	rstc &= ~BCM2835_WDOG_RSTC_WRCFG_MASK;
-	rstc |= BCM2835_WDOG_RSTC_WRCFG_FULL_RESET;
-
-	writel(BCM2835_WDOG_PASSWORD | timeout, &wdog_regs->wdog);
-	writel(BCM2835_WDOG_PASSWORD | rstc, &wdog_regs->rstc);
-}
-
 void reset_cpu(void)
 {
 	struct bcm2835_wdog_regs *regs =
 		(struct bcm2835_wdog_regs *)BCM2835_WDOG_PHYSADDR;
 
-	__reset_cpu(regs, 0);
+	bcm283x_reset_cpu(regs, 0);
 }
 
 #ifdef CONFIG_EFI_LOADER
@@ -65,7 +42,7 @@ void __efi_runtime EFIAPI efi_reset_system(
 	if (reset_type == EFI_RESET_COLD ||
 	    reset_type == EFI_RESET_WARM ||
 	    reset_type == EFI_RESET_PLATFORM_SPECIFIC) {
-		__reset_cpu(wdog_regs, 0);
+		bcm283x_reset_cpu(wdog_regs, 0);
 	} else if (reset_type == EFI_RESET_SHUTDOWN) {
 		/*
 		 * We set the watchdog hard reset bit here to distinguish this reset
@@ -76,7 +53,7 @@ void __efi_runtime EFIAPI efi_reset_system(
 		val |= BCM2835_WDOG_PASSWORD;
 		val |= BCM2835_WDOG_RSTS_RASPBERRYPI_HALT;
 		writel(val, &wdog_regs->rsts);
-		__reset_cpu(wdog_regs, 0);
+		bcm283x_reset_cpu(wdog_regs, 0);
 	}
 
 	while (1) { }
diff --git a/arch/arm/mach-bcm283x/reset_cpu.c b/arch/arm/mach-bcm283x/reset_cpu.c
new file mode 100644
index 000000000000..9c1e19d103eb
--- /dev/null
+++ b/arch/arm/mach-bcm283x/reset_cpu.c
@@ -0,0 +1,33 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Watchdog reset of BCM283x SoCs, used by reset_cpu() and the EFI runtime
+ *
+ * (C) Copyright 2012 Stephen Warren
+ */
+
+#include <efi_loader.h>
+#include <asm/io.h>
+#include <asm/arch/wdog.h>
+
+#define RESET_TIMEOUT 10
+
+/* max ticks timeout */
+#define BCM2835_WDOG_MAX_TIMEOUT	0x000fffff
+
+void __efi_runtime bcm283x_reset_cpu(struct bcm2835_wdog_regs *wdog_regs,
+				       ulong ticks)
+{
+	uint32_t rstc, timeout;
+
+	if (ticks == 0)
+		timeout = RESET_TIMEOUT;
+	else
+		timeout = ticks & BCM2835_WDOG_MAX_TIMEOUT;
+
+	rstc = readl(&wdog_regs->rstc);
+	rstc &= ~BCM2835_WDOG_RSTC_WRCFG_MASK;
+	rstc |= BCM2835_WDOG_RSTC_WRCFG_FULL_RESET;
+
+	writel(BCM2835_WDOG_PASSWORD | timeout, &wdog_regs->wdog);
+	writel(BCM2835_WDOG_PASSWORD | rstc, &wdog_regs->rstc);
+}
-- 
2.53.0

