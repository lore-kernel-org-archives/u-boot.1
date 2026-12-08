Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F3F606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 12:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=S/WsYDsN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9R1pPYd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E803E80DFF;
	Tue,  8 Dec 2026 12:50:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OgkiuP1rtb7y; Tue,  8 Dec 2026 12:50:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1E9EF80DF6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796734224;
	b=Py9OzCRA484bdJ9tLcg8pupOFVkul86cRZxQW/Hqal7wD8BeG92xSWO8GkW1EVmeCyYt
	 ypJzlL2VtyeffrhTWSS1T5vpWDb8AaS9lmW7d7y9bo+eHoKiXM8JlVwl5Cd5/K3LlcYJt
	 XDEIgoyj0hiMbV8vKlc5Jzx23dOZ6o7xqdwh3aOPpDI//aw9qHUMwCuzpWxKzWcbZI9NA
	 144JBCFmFzW1vriX7HH+byt5lI89CzJXOdtKUZA0bT4DaFttMcC3i7fMwuQ+3rNEAZR0Z
	 ZYBTiO/ugY+osDYLQRZs8macqYaWupmOQtgmd+9K/sF4e4XUIVnrrYE4Aid/N64rYXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796734224;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lMdiwipMNoQm61Ws16ailmtW1vSkoPeqdfIwn1YJmT8=;
	b=oLzR/qEXT6t95iAKSbSB/PyifJ/EPbg9qg7OHi2lfEbNugoRle0SJkdzmlcjNSSw/B+m
	 VbHVv1didQkgPInaUhWJIlQ8t3uLw0TaE1MgrFBJ41LnLHqVdAXe7fseqWML148Cd1BvD
	 US7LAMxZZQIx9dxsMxyhC3lJ/sUwrk9aGC3FpTLmyhUqO98kH3FcdFh6PaQ7Kgxi0LLtJ
	 R+u0RDZKFfAbYYjlbpawDq8oRaE+yx+Z2W0WsYQIO4t4vVRCC0wF28mJdQXw2cFfkV/6F
	 tLBjFWvhuKxMpT0stVX8WDlS3ZryvoFCKXnvxJkGmosE12UDV79yeuHcTlTXC7JLsQg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	spf=fail smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9R1pPYd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796734224;
	bh=lMdiwipMNoQm61Ws16ailmtW1vSkoPeqdfIwn1YJmT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=S/WsYDsNC+E8GewcjCPtHNEtbvyJm75L/5C/bpVzYS0s6uFm7kgBgIkYMp3TpPF4J
	 mtD0JKbQoLkD4CeQmRC4H8yq5w9sKhxpyvkA1YfBWKiocl7Ob3vB7omSHpCkgpbthn
	 78D7A2CaD/0j8+5YncKjHrO/qYKoZj9Nib3WMnwnCdFUofSp6LJ1kruv09eSK1P+XW
	 oe5s/UQCNu2e3wUMioN19L70O6sTwh8cu7KMRMpSMmEm+mux2EhSTeBwzcP40CMCow
	 Tw8xbFnTXxrGiX7/YBRYHx3H8EPIbWDXP8wqFtRi30tLxAEZbddvsqCj1HrktV/8Mf
	 8nmUWwMW2klJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1E9EF80DF6;
	Tue,  8 Dec 2026 12:50:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B9AE12BD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A005280D5A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BgxzOcetOzvN for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:54:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C4CA880D5B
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
 header.a=rsa-sha256 header.s=20260707 header.b=k9R1pPYd
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C4CA880D5B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:30 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 092D883108; Tue,  8 Dec 2026 10:54:28 +0100 (CET)
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com
 [IPv6:2607:f8b0:4864:20::1336])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id C871E83EF9
 for <u-boot@lists.denx.de>; Tue,  8 Dec 2026 10:54:19 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=bhargavdas100@gmail.com
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38190551625so5856734eec.1
 for <u-boot@lists.denx.de>; Tue, 08 Dec 2026 01:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796723658; x=1797328458; darn=lists.denx.de;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lMdiwipMNoQm61Ws16ailmtW1vSkoPeqdfIwn1YJmT8=;
 b=k9R1pPYdjmd6cUe5S2jXZNJc+5c/j5cPtDyDK6C37cznIG4yOPvWUJeBAbPuR5cDXJ
 WYXefAAOferRjz/M0XQywn9v5ZurwhkkK2TAK6fNlKlrsBPv3A2kR55GC5MQy2V8Tykp
 CaKsJzZi8WvNvp9XGTnUXgp2YM3MfZ7kQ0wDUvCDkESpy76FZBFR+1DpcFkJYz2tOAhX
 CoZY5+F5gy0iNBOYspG6Fu0/YpcnAxNZiyM6BVlfLaLj1Z9ulUMJn5+u/+fS+Bk/Mj7e
 iEz6Wmj0AM0Vw7WY/qDFR1OxhAgh/+N/I6r0xdn82I3aLKLlKT9gCbxpBsjhRRgFehpy
 2DCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796723658; x=1797328458;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lMdiwipMNoQm61Ws16ailmtW1vSkoPeqdfIwn1YJmT8=;
 b=jyeD4v8hKcJMXANxkpDwhAuhZtK/GiifVpCb1mm+YJLcpiN9ztGoO9kJSJa6CsN0VP
 /fbH4AyK4rDUqcJxZdWt62/KUgnOx8MnB6x7S7u3mb1fb7FTVj2UJlu78GTnybn6KISW
 85OI4X+znOL9DvYsGUTBOpXtqjrb2Xq6xjJKTtEip24wIe63HK++EYjoWLo2FLXZClLs
 KZFcvEYRrCP8KO3DD76hKknPOL6RI7tswKJWBcjdBXelbyXO94PPUYejFE5VcIvqh/q3
 E4V5u5zvKQ8zods1REjBNZt3uduSDFjSQWTkHyrjmgUK0TtR8fkBpWoRAvrrKvFx28/A
 i9EA==
X-Gm-Message-State: APuU4Z9ip489JIFCKq0xg8QJXeMqHWmDbtj+1MNrzmuuqGUk0Q4Jak0r
 cRW6NcrYkV2P47FpO7cfTLYk2n3L9Kf5c2METWyvanoWNxRM8xUwldmwwWk3Zp+x
X-Gm-Gg: AZFdTZeYywl4rfyEQRiUS9+tfBSsEkun9UArXOjXY0lfeX2kgBCcezPuiacGtXyrZIM
 pnMRqwPim8EdvyLg2d2BNrYEnf0KISr8mFYBTh1pFcZ1lyUM+HLrAzd7mxvMcOIVqJX2fAYxqtS
 9qEv0Ei3g5TwtAZ79P38pvEiNqDgc9SAl+RO96wAqipnWWtvRVdJzi/OxnOPoty77lioXcBNc3V
 wukammbvIz8nRiX4FY5ZP40CefYJcylClHhrP070mm7BXIr7pcuxXUfPSzZcPn3YaRMw5g5x5SW
 mHrHITIixCKup9QJkuOr9ujB9rgycd4QcIPi7cpOZv5AXKzte16hBeOtxBnZLDTOgM2jUO/53HL
 Td1pe/5QOvDvlL5620l3Jv6u25qd95xBFQmYWvBBgX9q+kWsH4LLaxZX4GSTakk0+J9QJSl+s8S
 jUL2xiBQKciEEJvIfcadGtjsoAOWWe7cIn30u8FcZcH14E43PGBdOfiA92Ub1LcIJyh9Dm27Wm6
 7nv6ScURbipBZJr4A2nMKpo9j1BpwDgZBiS9vefDh9hwdmoZ9bEu//XFSgFyb5tjNxCQ2h5sTr8
 UN35G09LR8pqDbUQ38teFflMj5L7PAE2OguD4P0oZzHPBg==
X-Received: by 2002:a05:7022:f905:b0:184:992:c9ec with SMTP id
 a92af1059eb24-1b5d726bf91mr12908968c88.38.1796723657648; 
 Tue, 08 Dec 2026 01:54:17 -0800 (PST)
Received: from bhargav-Legion-Y540.. ([49.207.225.166])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646217esm38615854c88.11.2026.12.08.01.54.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 01:54:17 -0800 (PST)
From: Bhargav Das <bhargavdas100@gmail.com>
To: u-boot@lists.denx.de
Cc: trini@konsulko.com, sjg@chromium.org, Bhargav Das <bhargavdas100@gmail.com>
Subject: [PATCH v3 1/5] arm: Add RP2350 architecture support
Date: Tue,  8 Dec 2026 15:23:48 +0530
Message-ID: <20261208095355.99398-2-bhargavdas100@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208095355.99398-1-bhargavdas100@gmail.com>
References: <20261208095355.99398-1-bhargavdas100@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 08 Dec 2026 12:50:14 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add initial U-Boot architecture support for the RP2350 MCU.

RP2350 specs:
- CPU: Dual-core Arm Cortex-M33 or dual-core RISC-V Hazard3 @ 150MHz.
- Memory: 520 KB on-chip SRAM, 4 MB on-board QSPI flash.

Only Arm core support is added here.

The architecture is added under arch/arm/mach-rp2xxx/.

This patch implements early MCU bring-up:
  - XOSC (12MHz crystal) startup
  - PLL_SYS configuration to 150MHz
  - CLK_REF/CLK_SYS/CLK_PERI clock switching
  - UART pinmux and reset initialization helpers

Add RP2350 PICOBIN IMAGE_DEF metadata and retain it in the ARM linker
script for the boot ROM.

Cortex-M33 is an Armv8-M core. Selects CPU_V8M to build with
-march=armv8-m.main while retaining the shared M-profile startup and
exception-handling support. PMSAv8 MPU support can be added separately.

This patch does not add RP2350-specific arch_cpu_init() setup.

Signed-off-by: Bhargav Das <bhargavdas100@gmail.com>
---
Changes in v3:
- Select CPU_V8M, DM, DM_SERIAL and OF_CONTROL.
- Switch clock sources before resetting PLL_SYS and program FBDIV first.
- Add bounded waits for oscillator and PLL readiness.
- Use the common ARM linker script for IMAGE_DEF metadata.
- Replace private early UART setup with debug UART support.

 MAINTAINERS                               |   6 +
 arch/arm/Kconfig                          |  15 +
 arch/arm/Makefile                         |   1 +
 arch/arm/cpu/u-boot.lds                   |   2 +
 arch/arm/include/asm/arch-rp2xxx/rp2350.h | 343 ++++++++++++++++++++++
 arch/arm/mach-rp2xxx/Kconfig              |  10 +
 arch/arm/mach-rp2xxx/Makefile             |   4 +
 arch/arm/mach-rp2xxx/image_def.S          |  23 ++
 arch/arm/mach-rp2xxx/rp2350.c             | 185 ++++++++++++
 9 files changed, 589 insertions(+)
 create mode 100644 arch/arm/include/asm/arch-rp2xxx/rp2350.h
 create mode 100644 arch/arm/mach-rp2xxx/Kconfig
 create mode 100644 arch/arm/mach-rp2xxx/Makefile
 create mode 100644 arch/arm/mach-rp2xxx/image_def.S
 create mode 100644 arch/arm/mach-rp2xxx/rp2350.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0e099ab379b..5340e28a06f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -575,6 +575,12 @@ F:	tools/rkmux.py
 F:	tools/rksd.c
 F:	tools/rkspi.c
 
+ARM RP2XXX SOC SUPPORT
+M:	Bhargav Das <bhargavdas100@gmail.com>
+S:	Maintained
+F:	arch/arm/include/asm/arch-rp2xxx/
+F:	arch/arm/mach-rp2xxx/
+
 ARM SAMSUNG
 M:	Minkyu Kang <mk7.kang@samsung.com>
 S:	Maintained
diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 93a0c663043..f4e3c8b8988 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -2081,6 +2081,18 @@ config ARCH_STM32
 	select DM_SERIAL
 	imply CMD_DM
 
+config ARCH_RP2XXX
+	bool "Raspberry Pi RP2xxx SoCs"
+	select CPU_V8M
+	select DM
+	select DM_SERIAL
+	select OF_CONTROL
+	imply CMD_DM
+	help
+	  Support for Raspberry Pi RP2xxx SoC family.
+	  This includes boards like the Raspberry Pi Pico 2
+	  and other RP2xxx based boards.
+
 config ARCH_STI
 	bool "Support STMicroelectronics SoCs"
 	select CPU_V7A
@@ -2341,6 +2353,7 @@ config SYS_KWD_CONFIG
 	  Path within the source directory to the kwbimage.cfg file to use
 	  when packaging the U-Boot image for use.
 
+
 source "arch/arm/mach-airoha/Kconfig"
 
 source "arch/arm/mach-apple/Kconfig"
@@ -2423,6 +2436,8 @@ source "arch/arm/mach-mmp/Kconfig"
 
 source "arch/arm/mach-qemu/Kconfig"
 
+source "arch/arm/mach-rp2xxx/Kconfig"
+
 source "arch/arm/mach-rockchip/Kconfig"
 
 source "arch/arm/mach-s5pc1xx/Kconfig"
diff --git a/arch/arm/Makefile b/arch/arm/Makefile
index de975fc9368..41175b267bc 100644
--- a/arch/arm/Makefile
+++ b/arch/arm/Makefile
@@ -79,6 +79,7 @@ machine-$(CONFIG_ARCH_NPCM)             += npcm
 machine-$(CONFIG_ARCH_OMAP2PLUS)	+= omap2
 machine-$(CONFIG_ARCH_OWL)		+= owl
 machine-$(CONFIG_ARCH_RENESAS)		+= renesas
+machine-$(CONFIG_ARCH_RP2XXX)		+= rp2xxx
 machine-$(CONFIG_ARCH_ROCKCHIP)		+= rockchip
 machine-$(CONFIG_ARCH_S5PC1XX)		+= s5pc1xx
 machine-$(CONFIG_ARCH_SC5XX)		+= sc5xx
diff --git a/arch/arm/cpu/u-boot.lds b/arch/arm/cpu/u-boot.lds
index 98b0306f3b2..93e5ae7046e 100644
--- a/arch/arm/cpu/u-boot.lds
+++ b/arch/arm/cpu/u-boot.lds
@@ -39,6 +39,8 @@ SECTIONS
 	.text :
 	{
 		*(.vectors)
+		/* Boot ROM image metadata, e.g. the RP2350 IMAGE_DEF block */
+		KEEP(*(.image_def))
 		CPUDIR/start.o (.text*)
 	}
 
diff --git a/arch/arm/include/asm/arch-rp2xxx/rp2350.h b/arch/arm/include/asm/arch-rp2xxx/rp2350.h
new file mode 100644
index 00000000000..db8bd66ec7c
--- /dev/null
+++ b/arch/arm/include/asm/arch-rp2xxx/rp2350.h
@@ -0,0 +1,343 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+
+#ifndef _MACH_RP2350_H_
+#define _MACH_RP2350_H_
+
+/*
+ * RP2350 Memory Map from RP2350 Datasheet. Datasheet sections are
+ * mentioned against the respective ranges.
+ *
+ * 0x00000000 - 0x00007fff  Boot ROM (32KB), sec 3.8.2.2
+ * 0x10000000 - 0x11FFFFFF  XIP QSPI interface range (up to 32MB), sec 2.2.2.
+ * 0x20000000 - 0x20081FFF  SRAM (520KB), sec 4.2.
+ * 0x40000000               APB Peripherals base, sec 2.2.4.
+ * 0x50000000               AHB Peripherals base, sec 2.2.5.
+ * 0xD0000000               Core-local peripherals (SIO) base, sec 2.2.6.
+ * 0xE0000000               Cortex-M33 Private Peripheral Bus, sec 2.2.7.
+ */
+
+/* Flash XIP base - U-Boot should start from here */
+#define RP2350_FLASH_XIP_BASE           0x10000000
+#define RP2350_FLASH_XIP_SIZE           (32 * 1024 * 1024)  /* 32MB, override in board files */
+
+/* SRAM - 520KB across 10 banks */
+#define RP2350_SRAM_BASE                0x20000000
+#define RP2350_SRAM_SIZE                (520 * 1024) /* 520KB */
+
+#define RP2350_SRAM_TOP                 (RP2350_SRAM_BASE + RP2350_SRAM_SIZE)
+
+/*
+ * APB Peripheral Base Addresses
+ */
+#define RP2350_APB_BASE				0x40000000
+#define RP2350_SYSINFO_BASE			0x40000000
+#define RP2350_SYSCFG_BASE			0x40008000
+#define RP2350_CLOCKS_BASE			0x40010000
+#define RP2350_PSM_BASE				0x40018000
+#define RP2350_RESETS_BASE			0x40020000
+#define RP2350_IO_BANK0_BASE			0x40028000
+#define RP2350_IO_QSPI_BASE			0x40030000
+#define RP2350_PADS_BANK0_BASE			0x40038000
+#define RP2350_PADS_QSPI_BASE			0x40040000
+#define RP2350_XOSC_BASE			0x40048000
+#define RP2350_PLL_SYS_BASE			0x40050000
+#define RP2350_PLL_USB_BASE			0x40058000
+#define RP2350_ACCESSCTRL_BASE			0x40060000
+#define RP2350_BUSCTRL_BASE			0x40068000
+#define RP2350_UART0_BASE			0x40070000
+#define RP2350_UART1_BASE			0x40078000
+#define RP2350_SPI0_BASE			0x40080000
+#define RP2350_SPI1_BASE			0x40088000
+#define RP2350_I2C0_BASE			0x40090000
+#define RP2350_I2C1_BASE			0x40098000
+#define RP2350_ADC_BASE				0x400a0000
+#define RP2350_PWM_BASE				0x400a8000
+#define RP2350_TIMER0_BASE			0x400b0000
+#define RP2350_TIMER1_BASE			0x400b8000
+#define RP2350_HSTX_CTRL_BASE			0x400c0000
+#define RP2350_XIP_CTRL_BASE			0x400c8000
+#define RP2350_XIP_QMI_BASE			0x400d0000
+#define RP2350_WATCHDOG_BASE			0x400d8000
+#define RP2350_BOOTRAM_BASE			0x400e0000
+#define RP2350_ROSC_BASE			0x400e8000
+#define RP2350_TRNG_BASE			0x400f0000
+#define RP2350_SHA256_BASE			0x400f8000
+#define RP2350_POWMAN_BASE			0x40100000
+#define RP2350_TICKS_BASE			0x40108000
+#define RP2350_OTP_BASE				0x40120000
+#define RP2350_OTP_DATA_BASE			0x40130000
+#define RP2350_OTP_DATA_RAW_BASE		0x40134000
+#define RP2350_OTP_DATA_GUARDED_BASE		0x40138000
+#define RP2350_OTP_DATA_RAW_GUARDED_BASE	0x4013c000
+#define RP2350_CORESIGHT_PERIPH_BASE		0x40140000
+#define RP2350_CORESIGHT_ROMTABLE_BASE		0x40140000
+#define RP2350_CORESIGHT_AHB_AP_CORE0_BASE	0x40142000
+#define RP2350_CORESIGHT_AHB_AP_CORE1_BASE	0x40144000
+#define RP2350_CORESIGHT_TIMESTAMP_GEN_BASE	0x40146000
+#define RP2350_CORESIGHT_ATB_FUNNEL_BASE	0x40147000
+#define RP2350_CORESIGHT_TPIU_BASE		0x40148000
+#define RP2350_CORESIGHT_CTI_BASE		0x40149000
+#define RP2350_CORESIGHT_APB_AP_RISCV_BASE	0x4014a000
+#define RP2350_GLITCH_DETECTOR_BASE		0x40158000
+#define RP2350_TBMAN_BASE			0x40160000
+
+/*
+ * AHB Peripheral Base Addresses
+ */
+#define RP2350_AHB_BASE			0x50000000
+#define RP2350_DMA_BASE			0x50000000
+#define RP2350_USBCTRL_BASE		0x50100000
+#define RP2350_USBCTRL_DPRAM_BASE	0x50100000
+#define RP2350_USBCTRL_REGS_BASE	0x50110000
+#define RP2350_PIO0_BASE		0x50200000
+#define RP2350_PIO1_BASE		0x50300000
+#define RP2350_PIO2_BASE		0x50400000
+#define RP2350_XIP_AUX_BASE		0x50500000
+#define RP2350_HSTX_FIFO_BASE		0x50600000
+#define RP2350_CORESIGHT_TRACE_BASE	0x50700000
+
+/* SIO (Core-local peripherals) Base Address */
+#define RP2350_SIO_BASE			0xd0000000
+#define RP2350_SIO_NONSEC_BASE		0xd0020000
+
+/* One universal macro to handle every single block and offset */
+#define RP2350_REG(base, offset)        ((base) + (offset))
+
+#ifndef __ASSEMBLY__
+
+#include <linux/types.h>
+
+/*
+ * RESETS peripheral register map
+ * Used to hold peripherals in reset and release them
+ */
+struct rp2350_resets_regs {
+	u32 reset;              /* 0x00 - Reset control */
+	u32 wdsel;              /* 0x04 - Watchdog select */
+	u32 reset_done;         /* 0x08 - Reset done status */
+};
+
+#define RP2350_RESETS           ((struct rp2350_resets_regs *)RP2350_RESETS_BASE)
+
+/* Reset bits for peripherals we care about */
+#define RESETS_RESET_UART0      BIT(26)
+#define RESETS_RESET_UART1      BIT(27)
+#define RESETS_RESET_PLL_SYS    BIT(14)
+#define RESETS_RESET_PLL_USB    BIT(15)
+
+/*
+ * XOSC (Crystal Oscillator) register map
+ * RP2350 uses a 12MHz crystal
+ */
+struct rp2350_xosc_regs {
+	u32 ctrl;               /* 0x00 - Crystal oscillator control */
+	u32 status;             /* 0x04 - Crystal oscillator status */
+	u32 dormant;            /* 0x08 - Dormant control */
+	u32 startup;            /* 0x0C - Startup delay */
+	u32 count;              /* 0x10 - Counter */
+};
+
+#define RP2350_XOSC             ((struct rp2350_xosc_regs *)RP2350_XOSC_BASE)
+
+#define XOSC_CTRL_ENABLE                0xFAB000  /* Magic enable value, disable is 0xD1E */
+#define XOSC_CTRL_FREQ_RANGE_1_15MHZ    0xAA0
+#define XOSC_STATUS_STABLE              BIT(31)
+#define XOSC_STARTUP_DELAY              47  /* ~1ms at 12MHz, ref sec 8.2.4. */
+
+/*
+ * PLL register map
+ * Both PLL_SYS and PLL_USB use same layout
+ */
+struct rp2350_pll_regs {
+	u32 cs;                 /* 0x00 - Control and status */
+	u32 pwr;                /* 0x04 - Power control */
+	u32 fbdiv_int;          /* 0x08 - Feedback divisor integer */
+	u32 prim;               /* 0x0C - Post divisors */
+};
+
+#define RP2350_PLL_SYS          ((struct rp2350_pll_regs *)RP2350_PLL_SYS_BASE)
+#define RP2350_PLL_USB          ((struct rp2350_pll_regs *)RP2350_PLL_USB_BASE)
+
+/* PLL CS register bits */
+#define PLL_CS_LOCK             BIT(31)
+#define PLL_CS_BYPASS           BIT(8)
+#define PLL_CS_REFDIV_SHIFT     0
+#define PLL_CS_REFDIV_MASK      0x3F
+
+/* PLL PWR register bits */
+#define PLL_PWR_PD              BIT(0)   /* Main power down */
+#define PLL_PWR_DSMPD           BIT(2)   /* DSM power down */
+#define PLL_PWR_POSTDIVPD       BIT(3)   /* Post divider power down */
+#define PLL_PWR_VCOPD           BIT(5)   /* VCO power down */
+
+/* PLL PRIM register */
+#define PLL_PRIM_POSTDIV1_SHIFT 16
+#define PLL_PRIM_POSTDIV2_SHIFT 12
+
+/*
+ * CLOCKS register map
+ * Complete layout for the RP2350 CLOCKS block as defined in the datasheet.
+ * Each clock source has CTRL/DIV/SELECTED registers;
+ * As mentioned in Datasheet section 8.1.7 List of registers
+ */
+struct rp2350_clocks_regs {
+	u32 clk_gpout0_ctrl;        /* 0x00 */
+	u32 clk_gpout0_div;         /* 0x04 */
+	u32 clk_gpout0_selected;    /* 0x08 */
+	u32 clk_gpout1_ctrl;        /* 0x0C */
+	u32 clk_gpout1_div;         /* 0x10 */
+	u32 clk_gpout1_selected;    /* 0x14 */
+	u32 clk_gpout2_ctrl;        /* 0x18 */
+	u32 clk_gpout2_div;         /* 0x1C */
+	u32 clk_gpout2_selected;    /* 0x20 */
+	u32 clk_gpout3_ctrl;        /* 0x24 */
+	u32 clk_gpout3_div;         /* 0x28 */
+	u32 clk_gpout3_selected;    /* 0x2C */
+	u32 clk_ref_ctrl;           /* 0x30 */
+	u32 clk_ref_div;            /* 0x34 */
+	u32 clk_ref_selected;       /* 0x38 */
+	u32 clk_sys_ctrl;           /* 0x3C */
+	u32 clk_sys_div;            /* 0x40 */
+	u32 clk_sys_selected;       /* 0x44 */
+	u32 clk_peri_ctrl;          /* 0x48 */
+	u32 clk_peri_div;           /* 0x4C */
+	u32 clk_peri_selected;      /* 0x50 */
+	u32 clk_hstx_ctrl;          /* 0x54 */
+	u32 clk_hstx_div;           /* 0x58 */
+	u32 clk_hstx_selected;      /* 0x5C */
+	u32 clk_usb_ctrl;           /* 0x60 */
+	u32 clk_usb_div;            /* 0x64 */
+	u32 clk_usb_selected;       /* 0x68 */
+	u32 clk_adc_ctrl;           /* 0x6C */
+	u32 clk_adc_div;            /* 0x70 */
+	u32 clk_adc_selected;       /* 0x74 */
+	u32 dftclk_xosc_ctrl;       /* 0x78 */
+	u32 dftclk_rosc_ctrl;       /* 0x7C */
+	u32 dftclk_lposc_ctrl;      /* 0x80 */
+	u32 clk_sys_resus_ctrl;     /* 0x84 */
+	u32 clk_sys_resus_status;   /* 0x88 */
+	u32 fc0_ref_khz;            /* 0x8C */
+	u32 fc0_min_khz;            /* 0x90 */
+	u32 fc0_max_khz;            /* 0x94 */
+	u32 fc0_delay;              /* 0x98 */
+	u32 fc0_interval;           /* 0x9C */
+	u32 fc0_src;                /* 0xA0 */
+	u32 fc0_status;             /* 0xA4 */
+	u32 fc0_result;             /* 0xA8 */
+	u32 wake_en0;               /* 0xAC */
+	u32 wake_en1;               /* 0xB0 */
+	u32 sleep_en0;              /* 0xB4 */
+	u32 sleep_en1;              /* 0xB8 */
+	u32 enabled0;               /* 0xBC */
+	u32 enabled1;               /* 0xC0 */
+	u32 intr;                   /* 0xC4 */
+	u32 inte;                   /* 0xC8 */
+	u32 intf;                   /* 0xCC */
+	u32 ints;                   /* 0xD0 */
+};
+
+#define RP2350_CLOCKS           ((struct rp2350_clocks_regs *)RP2350_CLOCKS_BASE)
+
+/* Clock source selections */
+#define CLK_CTRL_SRC_SHIFT      0
+#define CLK_CTRL_SRC_MASK       (0x3 << CLK_CTRL_SRC_SHIFT)
+#define CLK_CTRL_AUXSRC_SHIFT   5
+#define CLK_CTRL_AUXSRC_MASK    (0x7 << CLK_CTRL_AUXSRC_SHIFT)
+#define CLK_PERI_CTRL_ENABLE    BIT(11)
+
+#define CLK_REF_SRC_XOSC        0x2
+#define CLK_REF_SELECTED_XOSC   BIT(CLK_REF_SRC_XOSC)
+#define CLK_SYS_SRC_PLL_SYS     0x0
+#define CLK_PERI_SRC_CLK_SYS    0x0
+#define CLK_SYS_SRC_CLK_REF     0x0
+#define CLK_SYS_SRC_AUX         0x1
+#define CLK_SYS_SELECTED_CLK_REF BIT(CLK_SYS_SRC_CLK_REF)
+#define CLK_SYS_SELECTED_AUX    BIT(CLK_SYS_SRC_AUX)
+
+/*
+ * UART register map (PL011 compatible)
+ * This is standard ARM PL011 - same as used in many ARM SoCs
+ */
+struct rp2350_uart_regs {
+	u32 dr;                 /* 0x00 - Data register */
+	u32 rsr;                /* 0x04 - Receive status / error clear */
+	u32 reserved0[4];
+	u32 fr;                 /* 0x18 - Flag register */
+	u32 reserved1;
+	u32 ilpr;               /* 0x20 - IrDA low-power counter */
+	u32 ibrd;               /* 0x24 - Integer baud rate divisor */
+	u32 fbrd;               /* 0x28 - Fractional baud rate divisor */
+	u32 lcr_h;              /* 0x2C - Line control */
+	u32 cr;                 /* 0x30 - Control */
+	u32 ifls;               /* 0x34 - Interrupt FIFO level select */
+	u32 imsc;               /* 0x38 - Interrupt mask set/clear */
+	u32 ris;                /* 0x3C - Raw interrupt status */
+	u32 mis;                /* 0x40 - Masked interrupt status */
+	u32 icr;                /* 0x44 - Interrupt clear */
+	u32 dmacr;              /* 0x48 - DMA control */
+};
+
+#define RP2350_UART0            ((struct rp2350_uart_regs *)RP2350_UART0_BASE)
+#define RP2350_UART1            ((struct rp2350_uart_regs *)RP2350_UART1_BASE)
+
+/* UART Flag register bits */
+#define UART_FR_TXFF            BIT(5)   /* TX FIFO full */
+#define UART_FR_RXFE            BIT(4)   /* RX FIFO empty */
+#define UART_FR_BUSY            BIT(3)   /* UART busy */
+#define UART_FR_TXFE            BIT(7)   /* TX FIFO empty */
+
+/* UART Line Control bits */
+#define UART_LCR_H_WLEN_8       (0x3 << 5)  /* 8 bit word length */
+#define UART_LCR_H_FEN          BIT(4)      /* FIFO enable */
+
+/* UART Control bits */
+#define UART_CR_UARTEN          BIT(0)   /* UART enable */
+#define UART_CR_TXE             BIT(8)   /* TX enable */
+#define UART_CR_RXE             BIT(9)   /* RX enable */
+
+#define RP2350_IO_BANK0_GPIO_CTRL(n)    RP2350_REG(RP2350_IO_BANK0_BASE,  0x04 + (n) * 0x08)
+#define RP2350_PADS_BANK0_GPIO(n)       RP2350_REG(RP2350_PADS_BANK0_BASE, 0x04 + (n) * 0x04)
+
+/* GPIO function selections */
+#define RP2350_GPIO_FUNC_UART		2
+#define RP2350_PAD_IE			BIT(6)
+#define RP2350_PAD_OD			BIT(7)
+#define RP2350_PAD_ISO			BIT(8)
+#define RESETS_RESET_IO_BANK0		BIT(6)
+#define RESETS_RESET_PADS_BANK0		BIT(9)
+
+/*
+ * System clock frequency after PLL init
+ * RP2350 default: 12MHz XOSC -> PLL -> 150MHz system clock
+ *
+ * PLL config for 150MHz:
+ * Same as SDK
+ *   REFDIV=1, FBDIV=125, POSTDIV1=5, POSTDIV2=2
+ *   VCO = 12MHz * 125 = 1500MHz
+ *   SYS = 1500MHz / 5 / 2 = 150MHz
+ */
+#define RP2350_XOSC_HZ          12000000
+#define RP2350_SYS_CLK_HZ       150000000
+#define RP2350_PERI_CLK_HZ      RP2350_SYS_CLK_HZ
+
+/*
+ * Atomic register access
+ * RP2350 (like RP2040) provides atomic set/clear/xor aliases
+ * for all peripheral registers via address offsets
+ */
+#define RP2350_ATOMIC_XOR_OFFSET        0x1000
+#define RP2350_ATOMIC_SET_OFFSET        0x2000
+#define RP2350_ATOMIC_CLR_OFFSET        0x3000
+
+#define rp2350_reg_set(addr, val) \
+	writel(val, (void *)((unsigned long)(addr) + RP2350_ATOMIC_SET_OFFSET))
+#define rp2350_reg_clr(addr, val) \
+	writel(val, (void *)((unsigned long)(addr) + RP2350_ATOMIC_CLR_OFFSET))
+
+void rp2350_soc_init(void);
+void rp2350_clocks_init(void);
+void rp2350_uart_pinmux_init(u32 uart_reset, u32 tx_gpio, u32 rx_gpio);
+
+#endif /* ! __ASSEMBLY__ */
+
+#endif /* _MACH_RP2350_H_ */
diff --git a/arch/arm/mach-rp2xxx/Kconfig b/arch/arm/mach-rp2xxx/Kconfig
new file mode 100644
index 00000000000..150eb6ad718
--- /dev/null
+++ b/arch/arm/mach-rp2xxx/Kconfig
@@ -0,0 +1,10 @@
+if ARCH_RP2XXX
+
+config RP2350
+	bool "RP2350 SoC"
+	help
+	  Raspberry Pi RP2350 SoC.
+	  Dual-core ARM Cortex-M33 with TrustZone,
+	  520KB SRAM, supports up to 32MB XIP QSPI flash.
+
+endif # ARCH_RP2XXX
diff --git a/arch/arm/mach-rp2xxx/Makefile b/arch/arm/mach-rp2xxx/Makefile
new file mode 100644
index 00000000000..7da1928d6bb
--- /dev/null
+++ b/arch/arm/mach-rp2xxx/Makefile
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0+
+
+obj-y	+= rp2350.o
+obj-y   += image_def.o
diff --git a/arch/arm/mach-rp2xxx/image_def.S b/arch/arm/mach-rp2xxx/image_def.S
new file mode 100644
index 00000000000..7854d94f6ea
--- /dev/null
+++ b/arch/arm/mach-rp2xxx/image_def.S
@@ -0,0 +1,23 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/* RP2350 PICOBIN metadata block - placed after the stored vector table */
+
+	.section .image_def, "a"
+	.align 4
+	.global rp2350_image_def
+
+rp2350_image_def:
+	.word 0xffffded3	/* PICOBIN_BLOCK_MARKER_START */
+
+	/* IMAGE_TYPE: EXE | Secure | Arm | RP2350. */
+	.byte 0x42
+	.byte 0x01
+	.hword 0x1021
+
+rp2350_image_def_end_items:
+	.byte 0xff		/* PICOBIN_BLOCK_ITEM_2BS_LAST */
+	.hword (rp2350_image_def_end - rp2350_image_def - 16) / 4
+	.byte 0x00
+
+	.word 0x00000000	/* Relative pointer to next block: self-loop */
+	.word 0xab123579	/* PICOBIN_BLOCK_MARKER_END */
+rp2350_image_def_end:
diff --git a/arch/arm/mach-rp2xxx/rp2350.c b/arch/arm/mach-rp2xxx/rp2350.c
new file mode 100644
index 00000000000..1f2e8fc8a7c
--- /dev/null
+++ b/arch/arm/mach-rp2xxx/rp2350.c
@@ -0,0 +1,185 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+#include <init.h>
+#include <hang.h>
+#include <asm/io.h>
+#include <asm/arch/rp2350.h>
+
+#define WAIT_LOOPS		1000000U
+
+static void rp2350_wait_for_mask_set(u32 *prop, u32 mask)
+{
+	unsigned int loops = WAIT_LOOPS;
+
+	while (loops--) {
+		if ((readl(prop) & mask) == mask)
+			return;
+	}
+	/* something is very wrong */
+	hang();
+}
+
+int print_cpuinfo(void)
+{
+	printf("CPU:   Raspberry Pi RP2350\n");
+	return 0;
+}
+
+/*
+ * rp2350_xosc_init() - Start the 12MHz crystal oscillator
+ *
+ * The XOSC must be stable before we can configure the PLLs.
+ * RP2350 uses a 12MHz crystal on XIN/XOUT pins.
+ */
+static void rp2350_xosc_init(void)
+{
+	struct rp2350_xosc_regs *xosc = RP2350_XOSC;
+
+	/* Set frequency range (1-15MHz) and startup delay (~1ms) */
+	writel(XOSC_CTRL_FREQ_RANGE_1_15MHZ, &xosc->ctrl);
+	writel(XOSC_STARTUP_DELAY, &xosc->startup);
+
+	/* Enable the oscillator */
+	writel(XOSC_CTRL_FREQ_RANGE_1_15MHZ | XOSC_CTRL_ENABLE, &xosc->ctrl);
+
+	/* Wait for XOSC to become stable */
+	rp2350_wait_for_mask_set(&xosc->status, XOSC_STATUS_STABLE);
+}
+
+/*
+ * rp2350_pll_sys_init() - Configure PLL_SYS for 150MHz
+ *
+ * Target: 150MHz system clock
+ * XOSC = 12MHz
+ * VCO  = 12MHz * 125 = 1500MHz  (FBDIV=125, REFDIV=1)
+ * SYS  = 1500MHz / 5 / 2 = 150MHz (POSTDIV1=5, POSTDIV2=2)
+ */
+static void rp2350_pll_sys_init(void)
+{
+	struct rp2350_pll_regs *pll = RP2350_PLL_SYS;
+	struct rp2350_resets_regs *resets = RP2350_RESETS;
+	struct rp2350_clocks_regs *clocks = RP2350_CLOCKS;
+
+	/* Move CLK_REF to XOSC. */
+	clrsetbits_le32(&clocks->clk_ref_ctrl, CLK_CTRL_SRC_MASK,
+			CLK_REF_SRC_XOSC << CLK_CTRL_SRC_SHIFT);
+	rp2350_wait_for_mask_set(&clocks->clk_ref_selected, CLK_REF_SELECTED_XOSC);
+
+	/* Select CLK_REF */
+	clrsetbits_le32(&clocks->clk_sys_ctrl, CLK_CTRL_SRC_MASK,
+			CLK_SYS_SRC_CLK_REF << CLK_CTRL_SRC_SHIFT);
+	rp2350_wait_for_mask_set(&clocks->clk_sys_selected, CLK_SYS_SELECTED_CLK_REF);
+
+	/* Reset PLL */
+	rp2350_reg_set(&resets->reset, RESETS_RESET_PLL_SYS);
+	rp2350_reg_clr(&resets->reset, RESETS_RESET_PLL_SYS);
+	rp2350_wait_for_mask_set(&resets->reset_done, RESETS_RESET_PLL_SYS);
+
+	/* Configure: REFDIV=1 */
+	writel(1, &pll->cs);
+
+	/* VCO = 12 * 125 = 1500MHz */
+	writel(125, &pll->fbdiv_int);
+
+	/* Power up only VCO; keep post dividers powered down */
+	writel(PLL_PWR_POSTDIVPD | PLL_PWR_DSMPD, &pll->pwr);
+
+	/* Wait for VCO lock */
+	rp2350_wait_for_mask_set(&pll->cs, PLL_CS_LOCK);
+
+	/* Set post dividers: POSTDIV1=5, POSTDIV2=2 -> 150MHz */
+	writel((5 << PLL_PRIM_POSTDIV1_SHIFT) | (2 << PLL_PRIM_POSTDIV2_SHIFT),
+	       &pll->prim);
+
+	/* Power up post dividers except DSM */
+	writel(PLL_PWR_DSMPD, &pll->pwr);
+}
+
+/*
+ * rp2350_clock_init() - Switch system clock to PLL_SYS (150MHz)
+ *
+ * After PLL is locked:
+ *   1. Switch CLK_SYS to PLL_SYS
+ *   2. Enable CLK_PERI from CLK_SYS (for UART etc)
+ */
+static void rp2350_clock_init(void)
+{
+	struct rp2350_clocks_regs *clocks = RP2350_CLOCKS;
+
+	/*
+	 * CLK_SYS → PLL_SYS
+	 */
+	/* Set AUXSRC to PLL_SYS, leaving SRC unchanged. */
+	clrsetbits_le32(&clocks->clk_sys_ctrl, CLK_CTRL_AUXSRC_MASK,
+			CLK_SYS_SRC_PLL_SYS << CLK_CTRL_AUXSRC_SHIFT);
+
+	/* Switch the glitchless mux to aux. */
+	clrsetbits_le32(&clocks->clk_sys_ctrl, CLK_CTRL_SRC_MASK,
+			CLK_SYS_SRC_AUX << CLK_CTRL_SRC_SHIFT);
+
+	/* Wait for CLK_SYS to settle on the aux source. */
+	rp2350_wait_for_mask_set(&clocks->clk_sys_selected, CLK_SYS_SELECTED_AUX);
+
+	/* CLK_PERI → CLK_SYS (150MHz) */
+	writel(CLK_PERI_CTRL_ENABLE |
+	       (CLK_PERI_SRC_CLK_SYS << CLK_CTRL_AUXSRC_SHIFT),
+	       &clocks->clk_peri_ctrl);
+}
+
+void rp2350_clocks_init(void)
+{
+	/* Start XOSC before configuring PLL_SYS. */
+	rp2350_xosc_init();
+	rp2350_pll_sys_init();
+	rp2350_clock_init();
+}
+
+void rp2350_uart_pinmux_init(u32 uart_reset, u32 tx_gpio, u32 rx_gpio)
+{
+	struct rp2350_resets_regs *resets = RP2350_RESETS;
+	u32 pad;
+
+	rp2350_reg_clr(&resets->reset,
+		       RESETS_RESET_IO_BANK0 | RESETS_RESET_PADS_BANK0);
+	rp2350_wait_for_mask_set(&resets->reset_done, RESETS_RESET_IO_BANK0
+				 | RESETS_RESET_PADS_BANK0);
+
+	/*
+	 * Match SDK gpio_set_function() behavior for UART pins.
+	 */
+	pad = readl((void *)RP2350_PADS_BANK0_GPIO(tx_gpio));
+	pad &= ~(RP2350_PAD_OD | RP2350_PAD_ISO);
+	pad |= RP2350_PAD_IE;
+	writel(pad, (void *)RP2350_PADS_BANK0_GPIO(tx_gpio));
+
+	pad = readl((void *)RP2350_PADS_BANK0_GPIO(rx_gpio));
+	pad &= ~(RP2350_PAD_OD | RP2350_PAD_ISO);
+	pad |= RP2350_PAD_IE;
+	writel(pad, (void *)RP2350_PADS_BANK0_GPIO(rx_gpio));
+
+	writel(RP2350_GPIO_FUNC_UART,
+	       (void *)RP2350_IO_BANK0_GPIO_CTRL(tx_gpio));
+	writel(RP2350_GPIO_FUNC_UART,
+	       (void *)RP2350_IO_BANK0_GPIO_CTRL(rx_gpio));
+
+	rp2350_reg_set(&resets->reset, uart_reset);
+	rp2350_reg_clr(&resets->reset, uart_reset);
+	rp2350_wait_for_mask_set(&resets->reset_done, uart_reset);
+}
+
+/*
+ * rp2350_soc_init() - Full SoC initialization sequence
+ *
+ * Called from board_init_f() early path.
+ * Order matters:
+ *   1. XOSC  - stable reference clock
+ *   2. PLL   - multiply up to 150MHz
+ *   3. Clocks - switch system to PLL
+ *   4. UART  - console ready
+ */
+void rp2350_soc_init(void)
+{
+#ifndef CONFIG_DEBUG_UART_BOARD_INIT
+	rp2350_clocks_init();
+#endif
+}
-- 
2.43.0

