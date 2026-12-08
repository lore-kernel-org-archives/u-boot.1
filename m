Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EE8606A689
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 12:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PDy4OIQH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feApEIBC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A15280E25;
	Tue,  8 Dec 2026 12:50:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bRDLuT_AS7BR; Tue,  8 Dec 2026 12:50:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4AA0A80E18
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796734229;
	b=tbMVRml26nWqE2Z4HB4xJdjd/NV4KMiQck0UUBm96iLcJsQRdjMWwkEN9cwCSQpJDuaZ
	 kCycvvPpKiC1KpW5gm7tuqYy+ZsJvAkHm/MMpmTfKgujeWeeou3a0EuDD7KzlcjVqmukk
	 ciky7VyIxfa+LSFCuSpVJBG8ynQrCMr8VWe7Di5bg5cIb6/4UjnXL9Xg5xr0N5RET+MVt
	 h/iI/V/zSvnPIfVtkaYevA9MiVQsUIbgAC59dAKufEq8tlIduRiHKu46DXs7lO5v6Yal+
	 sOz/eBFPsEve/VKzf13Rh9azZu0rh+OyVEgGPkxsueNoHU1p7zRAYUngoha6ZevaWuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796734229;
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
	bh=Z6HsVih4+F1d4Y83pCazof96Lhui2vc8jK5PVWmhK80=;
	b=KmPSH/1DO2PHg+968kuv0CVoDvRL+bjhuUC0oInvGmrpBz2MUOGL/Sh9hazlJJV5auyd
	 rHtqNakhEpFo8WaFCgbpptyx+Dv+eSv4Vv9eaZArZsNTJbDHPETqyy6y+7xxnaubqmfyp
	 fJvQlcn959snTTeX+3Zgr7Z8LUGaekK8mhA09+5bM4CvMzrmP3HxlInT5gyVzGieZ7SP3
	 tEt/mtcXp+GbMKDOKHUztLyAqsgtv28HT/HyV9qQ6uEkqEC/F9Zw33plTUjYPl4klmWUW
	 pnye9UapkI3FUAdA0HLZkiddkuaLS+RGUWgWJeRiS1I82ClZjLDFWMWNSmJtjnePcNA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796734229;
	bh=Z6HsVih4+F1d4Y83pCazof96Lhui2vc8jK5PVWmhK80=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PDy4OIQH048/oFbOeZ7JujeGCghKi1CBmeb8KlM+62rutLNJFtzA4YSA47643gCoa
	 doKyR5vIZNZC+noGq6X+1/5SHLz8lrXBGlUOc4iy7h34oYMvjS+UL0aS8rYUoJqj5X
	 sHyNfALvKvMPs5py+UxUNPBGhW97KyBBDO3q16yuvAGr4SkSmKW04o3np7DCCSPaUW
	 HEwRvx3JpcyPLVBCaQVTaSX/GJf77e5yHYacFO+mhJvCOYWm6zGGtwQYRJ9XTjWuo8
	 Sa+sc677XNUOba1gdFafTJpVLlSYT2784rhluWiJ4o5xPxRSiXyZR76ztd4cQq9s7G
	 vxajzYfCNVmFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4AA0A80E18;
	Tue,  8 Dec 2026 12:50:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B85022BD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AA5E640592
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BmlEZqAVtruw for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:54:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9805D405A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=bhargavdas100@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=feApEIBC
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9805D405A4
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:38 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 4DB28844F6; Tue,  8 Dec 2026 10:54:36 +0100 (CET)
Received: from mail-dl1-x122b.google.com (mail-dl1-x122b.google.com
 [IPv6:2607:f8b0:4864:20::122b])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 130A3847DE
 for <u-boot@lists.denx.de>; Tue,  8 Dec 2026 10:54:29 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=bhargavdas100@gmail.com
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so7109690c88.1
 for <u-boot@lists.denx.de>; Tue, 08 Dec 2026 01:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796723667; x=1797328467; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z6HsVih4+F1d4Y83pCazof96Lhui2vc8jK5PVWmhK80=;
 b=feApEIBChmYejxl1sr/65JTvDLq+cq6+DAV9qIeS4Ea4OsCz0patRkA51LBd4ynhuM
 dAwTlmVYAqlMGc9xNI7RZSeOeI+1Wkr0kKzSdlw/u7iwSWZMiZ391lcQU3iKUy9CQqdU
 kWh21NpwhBsOUA77zRyDi3huW3+gUAtRUw9eIQOyQn4dfouC+p4sSuONRB7pjPXr8TRL
 gDfYe33sYQMKiH8w5CreOElFPSlu9c6ArSuVJPisxbqCXHjonKVTAVxr4/SDyCf/+IcZ
 E1kNcYIThtKKHwNz2X/ajALNobQ/10MACbOtlFkEN0sd5Y2FAjlEEA/zho5YJXB+Hl7H
 1Hhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796723667; x=1797328467;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z6HsVih4+F1d4Y83pCazof96Lhui2vc8jK5PVWmhK80=;
 b=JYnJ7OGQbz1OVGZ2Usf/pLeaGRSHP/T+x+CwbZIefk6TW8JIhHrZvq6Jrd0Galohcx
 Br3f02RkaADIIYhYX+hvRxvzuBHCnBq6GIe0VACQVHu6mi/iVJBMlIbumm39yrZxcFu+
 DY43OgElNV+YN9suP0BC6IGV5SC8J2KvkZAhW7AyKvJ2YghKoG24o0/SYrK1Abx35OWf
 4zdPw+L40fTnMNO1aGoGnaoFDWR+WzNQMBUXK2E37rOOoLVbqWSoV7g0L94PO4BQzD1V
 Xztshfvi7qQdV3AXBdFGytddEt9Wvu55Q4r8TAOJW3IOwrYaaXvxp4ePwUbvEDkXFz+G
 ZMnQ==
X-Gm-Message-State: APuU4Z/jfY4wW5OrbeoR5i+Que8dN7pzNdyLhO9NUpFvHYCMbeO4y2lg
 7OXCNZU/LEY+U5M5EkEJYzWvpl0G2kEgPszL+npX5JNx30rQMxmPYxlrdK45R1RG
X-Gm-Gg: AZFdTZdvhxlotbu+faLXZrdvlWy6Zs/Lv0B2aQOGyBa46XzgtcJUZzvdHchwWimpX47
 /600aVuH0z8/s9hmzvdRoa/bUd3t99fajyR+C+rEqMknZ+BNMyl4lVqShPoSNU/APGWtpIKLhFv
 nlimPI3zWqyiUY5768n3IoGo1zMfspJE/r0DZAkzhARSnkct0R/L73B+ezSRY3xelfNk53L4KOr
 T7Q5xKt8Jb/AGClUAZh8i9U4c6MhaXGaRb1i68aY4PYzhrDOZLDazduIyKxRxSg2DXHNmL8DZEM
 gwMQhCBwdLy2SB/GT7AobW2qPVxQQ9xkx3FF55UnzwPIFjx6Csjc6MGj25BAqhusGoz+jxCQ4wq
 iBEiUo09zvYMBJNP+2srHhoAL6aMpeO9Ksv6EonSIz9N/dq6tHxj0Z3hhNDX+V89/bjeNY+evw0
 iaiop7w2waHTVdKzVSOS8flT4A9Ay2UucqBqOB5/sOuhS9++CqF7ItExnGzoK0/2YU9SkdgXRAv
 k4Hfefw2wIAOJr9frAgk626wXUgo5ax4Em9snVxNpUWY7IcXmCJtI6+/RPUX/4X2TqWrE7GR5NR
 KohaRKNk2CtBlvlhNajDRlzwdsqA+6E/Oa2wYQY/1tjGFw==
X-Received: by 2002:a05:701b:281c:b0:1b5:1a41:f3b6 with SMTP id
 a92af1059eb24-1b5d70647c7mr11494382c88.4.1796723667112; 
 Tue, 08 Dec 2026 01:54:27 -0800 (PST)
Received: from bhargav-Legion-Y540.. ([49.207.225.166])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646217esm38615854c88.11.2026.12.08.01.54.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 01:54:26 -0800 (PST)
From: Bhargav Das <bhargavdas100@gmail.com>
To: u-boot@lists.denx.de
Cc: trini@konsulko.com, sjg@chromium.org, Bhargav Das <bhargavdas100@gmail.com>
Subject: [PATCH v3 4/5] arm: dts: Add RP2350 device tree
Date: Tue,  8 Dec 2026 15:23:51 +0530
Message-ID: <20261208095355.99398-5-bhargavdas100@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208095355.99398-1-bhargavdas100@gmail.com>
References: <20261208095355.99398-1-bhargavdas100@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add device tree for the RP2350 MCU (rp2350.dtsi) and the Raspberry Pi
Pico 2 board (rp2350-pico2.dts).

CONFIG_OF_UPSTREAM is not enabled as the device trees are not present in
the linux kernel tree.

Signed-off-by: Bhargav Das <bhargavdas100@gmail.com>
---
Changes in v3:
- Use matching dual licenses for the SoC and board device trees.
- Use a fixed-clock provider for the UARTs.
- Add reset references to the timer nodes.
- Mark the enabled timer for pre-relocation binding.

 arch/arm/dts/Makefile         |  1 +
 arch/arm/dts/rp2350-pico2.dts | 30 +++++++++++++++
 arch/arm/dts/rp2350.dtsi      | 69 +++++++++++++++++++++++++++++++++++
 3 files changed, 100 insertions(+)
 create mode 100644 arch/arm/dts/rp2350-pico2.dts
 create mode 100644 arch/arm/dts/rp2350.dtsi

diff --git a/arch/arm/dts/Makefile b/arch/arm/dts/Makefile
index 22f10c8ecc5..0fea6647b03 100644
--- a/arch/arm/dts/Makefile
+++ b/arch/arm/dts/Makefile
@@ -1140,6 +1140,7 @@ dtb-$(CONFIG_TARGET_SC594_SOM_EZKIT) += sc594-som-ezkit.dtb
 dtb-$(CONFIG_TARGET_SC594_SOM_EZLITE) += sc594-som-ezlite.dtb
 dtb-$(CONFIG_TARGET_SC598_SOM_EZKIT) += sc598-som-ezkit.dtb sc598-som-ezkit-sd.dtb
 dtb-$(CONFIG_TARGET_SC598_SOM_EZLITE) += sc598-som-ezlite.dtb
+dtb-$(CONFIG_TARGET_RPI_PICO2) += rp2350-pico2.dtb
 
 ifneq ($(CONFIG_TARGET_IMX8MP_RSB3720A1_4G)$(CONFIG_TARGET_IMX8MP_RSB3720A1_6G),)
 dtb-y += imx8mp-rsb3720-a1.dtb
diff --git a/arch/arm/dts/rp2350-pico2.dts b/arch/arm/dts/rp2350-pico2.dts
new file mode 100644
index 00000000000..95e011a7c91
--- /dev/null
+++ b/arch/arm/dts/rp2350-pico2.dts
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
+/*
+ * Device Tree for Raspberry Pi Pico 2 (RP2350)
+ */
+
+/dts-v1/;
+
+#include "rp2350.dtsi"
+
+/ {
+	model = "Raspberry Pi Pico 2";
+	compatible = "raspberrypi,pico2", "raspberrypi,rp2350";
+
+	aliases {
+		serial0 = &uart1;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+};
+
+&uart1 {
+	status = "okay";
+};
+
+&timer0 {
+	status = "okay";
+	bootph-all;
+};
diff --git a/arch/arm/dts/rp2350.dtsi b/arch/arm/dts/rp2350.dtsi
new file mode 100644
index 00000000000..cc138b2f70a
--- /dev/null
+++ b/arch/arm/dts/rp2350.dtsi
@@ -0,0 +1,69 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
+/*
+ * Device Tree Include file for Raspberry Pi RP2350 SoC
+ */
+
+#include <dt-bindings/reset/rp2350-reset.h>
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	compatible = "raspberrypi,rp2350";
+
+	memory@20000000 {
+		device_type = "memory";
+		reg = <0x20000000 0x00082000>;	/* 520 KB SRAM */
+	};
+
+	clk_peri: clk-peri {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <150000000>;	/* 150 MHz */
+		bootph-all;
+	};
+
+	soc {
+		#address-cells = <1>;
+		#size-cells = <1>;
+		compatible = "simple-bus";
+		ranges;
+
+		uart0: serial@40070000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x40070000 0x1000>;
+			clocks = <&clk_peri>;
+			status = "disabled";
+		};
+
+		uart1: serial@40078000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x40078000 0x1000>;
+			clocks = <&clk_peri>;
+			status = "disabled";
+		};
+
+		rst: reset@40020000 {
+			compatible = "raspberrypi,rp2350-resets";
+			reg = <0x40020000 0x1000>;
+			#reset-cells = <1>;
+			bootph-all;
+		};
+
+		timer0: timer@400b0000 {
+			compatible = "raspberrypi,rp2350-timer";
+			reg = <0x400b0000 0x1000>;
+			resets = <&rst RP2350_RESET_TIMER0>;
+			clock-frequency = <1000000>;	/* 1MHz microsecond tick */
+			status = "disabled";
+		};
+
+		timer1: timer@400b8000 {
+			compatible = "raspberrypi,rp2350-timer";
+			reg = <0x400b8000 0x1000>;
+			resets = <&rst RP2350_RESET_TIMER1>;
+			clock-frequency = <1000000>;	/* 1MHz microsecond tick */
+			status = "disabled";
+		};
+	};
+};
-- 
2.43.0

