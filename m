Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B64606A32F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZB2Okjfm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Os5xs8fX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0C52181FD0;
	Sat,  5 Dec 2026 15:59:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R0XhzVpd_HFW; Sat,  5 Dec 2026 15:59:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EF06281FC4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486341;
	b=a1YBhV9Ah1Ze4Ovck/1VFuDh26iV+Ll6tv2Kb92uRPTce16t5CsSK2Zvpl4w0PlikeYw
	 P4w5LcyYGW2/doMuD3VJW6NDn8If/gdk5yoDfHlWC9Ezz5wa2NbSFmh2uqgnzKTefdyNa
	 Ou87k7hi5sY2YTMjtUJJTT1WFwXS582Uvf9Jeg0aB9f+Bf9oWw0ZiH6XCcPlpm1Hc1db6
	 ToOhVsPKazHvtb36HT16nLQyG0i2zaVgDkjReeQrCRRkXpeHvyW2N5g6M3bFS7wjze9Mt
	 qB4n0Kz3W4S/+J9KNteSUSLHV/SO9fcvAToEoarSJwWqnvJkHkiPEdiNk6L9W/9kBpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486341;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xa9j+7MA5RUaf4peeMxzEMvkZnXN5SnGV06R57Y2wUc=;
	b=Atu3DxcZdhOBuDY6JB4Gt4G7CWdpjcIFqwHEekRQ9WdLPMUsRN7sf6iCDmgZ02cwSNbw
	 ALVLtiC60UivpsIfhRkpy7vhySnx1ijX3gHZmdKdZJuqfHFnbl5FQG5PQWVe9vCzlCgfi
	 sJExE/de93PtZTaHzMw/WAhsB3C4S/0zj8929lG1M6jcdzBwVGQJ40iUGSHcyTZ5ilXl7
	 C9C9ICtxDBClIFLglMmCPYBepU9OM91zh1mwteng6HXOT1IU/mmF4z2NwhJQz0DOAdLU4
	 ErZUeWLYrGoB1hhA9VC3TZ86LRdIJ82Aw4FBXazeY7ikv1fehAPrR7EL1FNVslDEDgQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Os5xs8fX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486341;
	bh=xa9j+7MA5RUaf4peeMxzEMvkZnXN5SnGV06R57Y2wUc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZB2OkjfmQEpZR9f7szoDRw0WBtlSD8biszc1V4KVycoMVQtIwvgXiB/91DJvLmQPW
	 aKnb3bgit+ePPjsDsdmdUY2oIAPVwpPPZd/9LLZWXOSkV7MQhC4ly5VVzPFYCSsMHi
	 59NLdIWHBVwXoslQgX8Ib8mIk10YtdgEMUjf1OZzxqtxjRV8lhqIkPryQizcD9LWLj
	 3EudZD2ERdwpW6prF58ekGaFiGT/gmSrccUskswxWIsuURoZYaUIjCOCoV+xNVL9MF
	 NxSdPEuBq/5raXrSOAsTPoBdY2EbnjxtFXO65Z0ZKyICSP/R8KxM2u8Dt80zmAiGz7
	 R6DhoapFwdlsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF06281FC4;
	Sat,  5 Dec 2026 15:59:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BF59633E
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:16:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AFAD581221
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:16:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VdulxbPQ15wK for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 15:16:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A22B28121E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62b; helo=mail-pl1-x62b.google.com;
 envelope-from=iuncuim@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Os5xs8fX
Received: from mail-pl1-x62b.google.com (mail-pl1-x62b.google.com
 [IPv6:2607:f8b0:4864:20::62b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A22B28121E
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:16:23 +0000 (UTC)
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f05bc71e01so12748035ad.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 07:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796483783; x=1797088583;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xa9j+7MA5RUaf4peeMxzEMvkZnXN5SnGV06R57Y2wUc=;
 b=Os5xs8fXWGRonuRvXjVR92Do1i6oDoFoQWYoj26B6ERBhU7B9/HnhtoGqE+340ObSv
 rG0iJ21n1Dtvmip598SjOg/ZFD+D+IlgKfUyJHej0ErkNcHL/PQGFh9934J9h4gUArhj
 W6W6jRQoWkM1HSatF4xTPaV+8f1qdw6L9B5LJfBnLKQCAA9rP1EgzxBBDYM+h4O2sGsi
 bVr4KMSMPAYLsFY7fyvKdXNptldqSiFE67hkLPDsbNPZCOnJ7oqRNRl7eeHBbEhi6xMt
 uF34xbBopxvVY/AyVTTFsL6cQp+XzMbydL9CutDKpMLZJJwK/daAYeY6gL3xO7lfZe9Z
 lBpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796483783; x=1797088583;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xa9j+7MA5RUaf4peeMxzEMvkZnXN5SnGV06R57Y2wUc=;
 b=Yl0OzEQjEmsMQDMRtJ4pXjxIfjt7F1mWGb5iUn+5T4i5ORSjoSvdfpBCVBxlo//oyv
 SIhpoRS3qznQ/S7Nm+vWi0OnTjLYPIh+rg9JKMJcCinzE0KterjJpQVQYgY+KE/w9j+i
 WoU6f29Eo7GObBCzq22kuES97xbiLf/vZlXm952Ddix7KpVKdkG/aYkKANAP64llLtIW
 WD6RXJts39X6dLL9VV7glH644oW+UTqjeLaAtI3GC9t3SVwCjjZbf1Z1lwQz5F6EgZRc
 WhSxQmF+f7YP7mImzMwDeiFBdbHdlPZOZaKl5Fk4rdFLlCUeMof9gAyGUfHkNFnKLm99
 2v1Q==
X-Gm-Message-State: AB4q+uHValoRbaEvbgO329uJNxPhzkU7mtpHGa25PFyQPZX+LF+DaCls
 8w45Q83KHKz/8NQAB9S7Krh9ui6xi4c3Cx4LqOUZ6gvtK7vf5u8Nt73amCrxURjP
X-Gm-Gg: AZFdTZfyVDMqknMBZwFv3bJHE29DAyv/fQvE/Cp8+rjSOYGBKzBiMIKa6lg8X363d7V
 DQETUP/LYIRwob16jSllAxc55eOvpljgZdRVPCCX/mHjA78q8f8qMnrAwu9J9PhQbbW3c65hXeU
 NLeuRRRQcmB7RYPQqXYPASrm0lWDo9MbllIdlp3BOUG73MEtUl1aAifAxuA6UH7ZqOAcJ3SRvhK
 Z3gS0jyPYjtHewvvro6D9D2cygxnpVLl19WGnZWbWXxlz0XAK8XQPwfDrCUcFI0Clcu70UFF+GP
 3mSxM5VckcZu7epT2FYM7vbD8esZAAAk4K7gdYiepRFI2Bv8Tqj80M/kyeGW21azqny97TPBaw/
 7gxEhUXNQbRtYUzlt5MCiTbl5GLFX3lrd4KaAIekD6wNbyQppfVp7nkiep96UOVy9s0tEA0hn2s
 oGk6J4CCBByrXLd7/pActnI4CfyWzmLmKQGCGX0W2zgrugseS+wI3faoyKwlcKcfBj0IFVzqHGE
 PEJ9Ythi7O+5LUxY4wLBSzUVxgVT9myygKA85R2ZMdbV/xCgTtjalua8xfQobCLUKEacAj6
X-Received: by 2002:a17:902:f706:b0:2ef:dc42:10a9 with SMTP id
 d9443c01a7336-2f1b9ffd187mr52400865ad.7.1796483782530; 
 Sat, 05 Dec 2026 07:16:22 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b7963001sm27110625ad.62.2026.12.05.07.16.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 07:16:22 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Andre Przywara <andre.przywara@arm.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Hans de Goede <hdegoede@redhat.com>
Subject: [PATCH 3/5] arm64: dts: allwinner: add Teclast P85T
Date: Sat,  5 Dec 2026 23:15:26 +0800
Message-ID: <92a51121e27cbc6df26c82c4c741a2e29e8a57bc.1796482286.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796482286.git.iuncuim@gmail.com>
References: <cover.1796482286.git.iuncuim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:28 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a device tree for the Teclast P85T tablet, based on the A523
SoC. The board has 4 GiB LPDDR3, 64 GiB eMMC, an 8-inch 1280x800
panel, WiFi/BT, touchscreen, accelerometer and AXP717/AXP323 PMICs.

The I2C0/I2C1 pin groups are kept in the board DTS until the
corresponding SoC dtsi changes are merged.

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 arch/arm/dts/Makefile                     |   2 +
 arch/arm/dts/sun55i-a523-teclast-p85t.dts | 410 ++++++++++++++++++++++
 2 files changed, 412 insertions(+)
 create mode 100644 arch/arm/dts/sun55i-a523-teclast-p85t.dts

diff --git a/arch/arm/dts/Makefile b/arch/arm/dts/Makefile
index 22f10c8ecc5..36966d78f3f 100644
--- a/arch/arm/dts/Makefile
+++ b/arch/arm/dts/Makefile
@@ -657,6 +657,8 @@ dtb-$(CONFIG_MACH_SUN50I) += \
 	sun50i-a64-pinetab.dtb \
 	sun50i-a64-sopine-baseboard.dtb \
 	sun50i-a64-teres-i.dtb
+dtb-$(CONFIG_MACH_SUN55I_A523) += \
+	sun55i-a523-teclast-p85t.dtb
 dtb-$(CONFIG_MACH_SUN9I) += \
 	sun9i-a80-cx-a99.dtb
 
diff --git a/arch/arm/dts/sun55i-a523-teclast-p85t.dts b/arch/arm/dts/sun55i-a523-teclast-p85t.dts
new file mode 100644
index 00000000000..98950bb4fa8
--- /dev/null
+++ b/arch/arm/dts/sun55i-a523-teclast-p85t.dts
@@ -0,0 +1,410 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
+/*
+ * Copyright (C) 2026 Mikhail Kalashnikov <iuncuim@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "sun55i-a523.dtsi"
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+/ {
+	model = "Teclast P85T";
+	compatible = "teclast,p85t", "allwinner,sun55i-a523";
+	chassis-type = "tablet";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	battery: battery {
+		compatible = "simple-battery";
+		constant-charge-current-max-microamp = <800000>;
+		voltage-max-design-microvolt = <4400000>;
+		charge-full-design-microamp-hours = <5000000>;
+		energy-full-design-microwatt-hours = <19250000>;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	ext_osc32k: ext-osc32k-clk {
+		#clock-cells = <0>;
+		compatible = "fixed-clock";
+		clock-frequency = <32768>;
+		clock-output-names = "ext_osc32k";
+	};
+
+	wifi_pwrseq: pwrseq {
+		compatible = "mmc-pwrseq-simple";
+		reset-gpios = <&r_pio 1 1 GPIO_ACTIVE_LOW>; /* PM1 */
+		post-power-on-delay-ms = <200>;
+	};
+
+	reg_vcc5v: vcc5v {
+		/* board wide 5V supply from the USB-C connector */
+		compatible = "regulator-fixed";
+		regulator-name = "vcc-5v";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		regulator-always-on;
+	};
+
+	reg_vmmc1: vmmc1 {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc-wifi";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		vin-supply = <&reg_aldo3>;
+		gpios = <&r_pio 0 7 GPIO_ACTIVE_HIGH>;	/* PL7 */
+		enable-active-high;
+	};
+};
+
+&gpu {
+	mali-supply = <&reg_dcdc2>;
+	status = "okay";
+};
+
+&i2c0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&i2c0_pins>;
+	clock-frequency = <400000>;
+	status = "okay";
+
+	touchscreen@40 {
+		compatible = "silead,gsl1680";
+		reg = <0x40>;
+		interrupt-parent = <&pio>;
+		interrupts = <7 9 IRQ_TYPE_EDGE_FALLING>; /* PH9 */
+		power-gpios = <&pio 7 10 GPIO_ACTIVE_HIGH>; /* PH10 */
+		firmware-name = "gsl1680-teclast-p85t.fw";
+		touchscreen-size-x = <1792>;
+		touchscreen-size-y = <1152>;
+		touchscreen-inverted-y;
+		touchscreen-swapped-x-y;
+		silead,max-fingers = <5>;
+		avdd-supply = <&reg_cldo2>;
+	};
+};
+
+&i2c1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&i2c1_pins>;
+	status = "okay";
+
+	accelerometer@26 {
+		compatible = "miramems,da280";
+		reg = <0x26>;
+		interrupt-parent = <&pio>;
+		interrupts = <7 11 IRQ_TYPE_LEVEL_LOW>; /* PH11 */
+	};
+};
+
+&mmc0 {
+	vmmc-supply = <&reg_cldo3>;
+	cd-gpios = <&pio 5 6 (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>; /* PF6 */
+	bus-width = <4>;
+	status = "okay";
+};
+
+&mmc1 {
+	vmmc-supply = <&reg_vmmc1>;
+	vqmmc-supply = <&reg_bldo1>;
+	mmc-pwrseq = <&wifi_pwrseq>;
+	bus-width = <4>;
+	non-removable;
+	status = "okay";
+
+	wifi@1 {
+		reg = <1>;
+		interrupt-parent = <&r_pio>;
+		interrupts = <1 0 IRQ_TYPE_LEVEL_LOW>; /* PM0 */
+		interrupt-names = "host-wake";
+	};
+};
+
+&mmc2 {
+	vmmc-supply = <&reg_cldo3>;
+	vqmmc-supply = <&reg_cldo1>;
+	bus-width = <8>;
+	non-removable;
+	cap-mmc-hw-reset;
+	mmc-ddr-1_8v;
+	mmc-hs200-1_8v;
+	status = "okay";
+};
+
+&mmc2_pins {
+	drive-strength = <40>;
+};
+
+&pio {
+	vcc-pb-supply = <&reg_cldo3>;
+	vcc-pc-supply = <&reg_cldo1>;
+	vcc-pf-supply = <&reg_cldo3>;
+	vcc-pg-supply = <&reg_bldo1>;
+	vcc-ph-supply = <&reg_cldo3>;
+
+	i2c0_pins: i2c0-pins {
+		pins = "PH0", "PH1";
+		function = "i2c0";
+	};
+
+	i2c1_pins: i2c1-pins {
+		pins = "PH2", "PH3";
+		function = "i2c1";
+	};
+};
+
+&i2c0_pins {
+	drive-strength = <10>;
+	bias-pull-up;
+};
+
+&i2c1_pins {
+	drive-strength = <10>;
+	bias-pull-up;
+};
+
+&r_i2c0 {
+	status = "okay";
+
+	axp717: pmic@34 {
+		compatible = "x-powers,axp717";
+		reg = <0x34>;
+		interrupt-controller;
+		#interrupt-cells = <1>;
+		interrupts-extended = <&nmi_intc 0 IRQ_TYPE_LEVEL_LOW>;
+		vin1-supply = <&reg_vcc5v>;
+		vin2-supply = <&reg_vcc5v>;
+		vin3-supply = <&reg_vcc5v>;
+		vin4-supply = <&reg_vcc5v>;
+		aldoin-supply = <&reg_vcc5v>;
+		bldoin-supply = <&reg_vcc5v>;
+		cldoin-supply = <&reg_vcc5v>;
+
+		adc {
+			compatible = "x-powers,axp717-adc";
+			#io-channel-cells = <1>;
+		};
+
+		battery-power {
+			compatible = "x-powers,axp717-battery-power-supply";
+			monitored-battery = <&battery>;
+		};
+
+		regulators {
+			/* Supplies the "little" cluster (1.4 GHz cores) */
+			reg_dcdc1: dcdc1 {
+				regulator-always-on;
+				regulator-min-microvolt = <900000>;
+				regulator-max-microvolt = <1160000>;
+				regulator-name = "vdd-cpul";
+			};
+
+			reg_dcdc2: dcdc2 {
+				regulator-always-on;
+				regulator-min-microvolt = <920000>;
+				regulator-max-microvolt = <920000>;
+				regulator-name = "vdd-gpu-sys";
+			};
+
+			reg_dcdc3: dcdc3 {
+				regulator-always-on;
+				regulator-min-microvolt = <1260000>;
+				regulator-max-microvolt = <1260000>;
+				regulator-name = "vdd-dram";
+			};
+
+			reg_aldo1: aldo1 {
+				/* camera sensor AVDD */
+				regulator-min-microvolt = <2800000>;
+				regulator-max-microvolt = <2800000>;
+				regulator-name = "avdd-csi";
+			};
+
+			reg_aldo2: aldo2 {
+				/* camera sensor IOVDD */
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "iovdd-csi";
+			};
+
+			reg_aldo3: aldo3 {
+				/*
+				 * supplies the I2C pins for this PMIC
+				 * and the WiFi module
+				 */
+				regulator-always-on;
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-name = "vcc-pl-pm";
+			};
+
+			reg_aldo4: aldo4 {
+				regulator-always-on;
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "vcc-pll-dxco-avcc";
+			};
+
+			reg_bldo1: bldo1 {
+				/* WiFi module 1.8V */
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "vcc-wifi-1v8";
+			};
+
+			reg_bldo2: bldo2 {
+				regulator-always-on;
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "vcc-dram-1v8";
+			};
+
+			reg_bldo3: bldo3 {
+				/* camera sensor DVDD/cameravdd */
+				regulator-min-microvolt = <2800000>;
+				regulator-max-microvolt = <2800000>;
+				regulator-name = "vcc-csi";
+			};
+
+			reg_bldo4: bldo4 {
+				/* camera sensor DVDD */
+				regulator-min-microvolt = <1200000>;
+				regulator-max-microvolt = <1200000>;
+				regulator-name = "dvdd-csi";
+			};
+
+			reg_cldo1: cldo1 {
+				/* codec CPVIN, SD/eMMC 1.8V IO */
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "vcc-codec-mmc";
+			};
+
+			reg_cldo2: cldo2 {
+				/* touch panel supply */
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-name = "vcc-ctp";
+			};
+
+			reg_cldo3: cldo3 {
+				/* SD/eMMC VMMC, codec VDD, UART0, g-sensor */
+				regulator-always-on;
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-name = "vcc-io-mmc";
+			};
+
+			reg_cldo4: cldo4 {
+				/* LCD panel supply */
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-name = "vcc-lcd";
+			};
+
+			reg_cpusldo: cpusldo {
+				/* supplies the management core */
+				regulator-always-on;
+				regulator-min-microvolt = <900000>;
+				regulator-max-microvolt = <900000>;
+				regulator-name = "vdd-cpus";
+			};
+		};
+
+		usb-power {
+			compatible = "x-powers,axp717-usb-power-supply";
+			input-current-limit-microamp = <1750000>;
+		};
+	};
+
+	axp323: pmic@36 {
+		compatible = "x-powers,axp323";
+		reg = <0x36>;
+		#interrupt-cells = <1>;
+		interrupt-controller;
+		vin1-supply = <&reg_vcc5v>;
+		vin2-supply = <&reg_vcc5v>;
+		vin3-supply = <&reg_vcc5v>;
+
+		regulators {
+			aldo1 {
+				/* not connected */
+			};
+
+			dldo1 {
+				/* not connected */
+			};
+
+			/* Supplies the "big" cluster (1.8 GHz cores) */
+			reg_dcdc1_323: dcdc1 {
+				regulator-always-on;
+				regulator-min-microvolt = <900000>;
+				regulator-max-microvolt = <1160000>;
+				regulator-name = "vdd-cpub";
+			};
+
+			/* DCDC2 is polyphased with DCDC1 */
+
+			/* Some RISC-V management core related voltage */
+			reg_dcdc3_323: dcdc3 {
+				regulator-always-on;
+				regulator-min-microvolt = <900000>;
+				regulator-max-microvolt = <900000>;
+				regulator-name = "vdd-dnr";
+			};
+		};
+	};
+};
+
+&r_pio {
+/*
+ * Specifying the supply would create a circular dependency.
+ *
+ *	vcc-pl-supply = <&reg_aldo3>;
+ */
+	vcc-pm-supply = <&reg_aldo3>;
+};
+
+&rtc {
+	clocks = <&r_ccu CLK_BUS_R_RTC>, <&osc24M>,
+		 <&r_ccu CLK_R_AHB>, <&ext_osc32k>;
+	clock-names = "bus", "hosc", "ahb", "ext-osc32k";
+	assigned-clocks = <&rtc CLK_OSC32K>;
+	assigned-clock-rates = <32768>;
+};
+
+&uart0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart0_pb_pins>;
+	status = "okay";
+};
+
+&uart1 {
+	/* Bluetooth HCI, 4-wire with RTS/CTS */
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart1_pins>, <&uart1_rts_cts_pins>;
+	uart-has-rtscts;
+	status = "okay";
+};
+
+&usb_otg {
+	/*
+	 * The USB-C port is the primary power supply; VBUS control is not
+	 * wired in mainline (AXP717 has no drivevbus), so the port can only
+	 * act as a USB device powered from the host side.
+	 */
+	dr_mode = "peripheral";
+	status = "okay";
+};
+
+&usbphy {
+	usb0_vbus_det-gpios = <&pio 7 13 GPIO_ACTIVE_HIGH>;	/* PH13 */
+	status = "okay";
+};
-- 
2.56.1

