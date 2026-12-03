Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B12606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fg3TuLwW;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=nSpqLOUt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BFF5486744;
	Thu,  3 Dec 2026 17:19:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 03EoYP1oVcf7; Thu,  3 Dec 2026 17:19:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C384486720
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318388;
	b=sTkoWue0lDvpBykbgwcCGj9DaC0K6AuT4Oe9eWWSg7Gqhxc+KLQQ7j+Z4y4p+E8Zb3ER
	 8RNojJWFjANavSeGF2Xbkv3SoZNm6qH53h1YPflFJo3mBJEUKj6VE9yHDtf+OtjCsS7XU
	 ES1tS5b52VjIN2DaDPwjSK4NvScQONulIVlt5CWppN378Hw5EGQX5cdm+yE/JX5lRkFyx
	 49QJN7n4r5diLxHIx5mgzBIOGGpXlLfiE7UbaDcx5hVXdETFvXX+gs9UchNc42bo2qXzG
	 Yhn0XNwqxJgLnsnY5Ah+CEtUIGeC1PsjfRbttJ4HLAiFp5JfElcrjCt52qJdKNE1W0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318388;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JiGfoos7PUk0bJ6NVUVRXeAOA61vV9a+suVvuN2Xu+g=;
	b=eEjXSx8K8JpSfKI/kWWECOsBdCiod6o9L+bS0+m64BY6vwcxpnJIuDfGQIuImawhN+hW
	 j5GL2Yrktpz5nKXTCPCMC7o2PlacL/uvVX9Sr6NVpPlk0jhRGk8mJcdBXeWjfySKJjCoW
	 A0K2/YefLGRnZyPgbPNw39WbHGxa99ruS8XoBxD5p/hJ+307PIpz2BGaATPedY+7VTTdC
	 qgQNC68DCoKk9ERanTpzLN000GUldKdD1llATMu46ImJjGBssklWhE5NZOSawfBWOvK2t
	 g3yknZ/macVHiu1GCpo/Ms1l9RRokGFZ0aNssH5EYFs7STAWKSfivbBbwlNc4NntjRQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318387;
	bh=JiGfoos7PUk0bJ6NVUVRXeAOA61vV9a+suVvuN2Xu+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fg3TuLwW7fIqBjyiRexing80JRb1j0GBUZM9aOyusEcC3tLlSrqTTXhCVgf9uXlTH
	 JTi0mcO66n1H/krbR9Tl3NKJrKStxKree+PBQM8uAJDrWLTC4HKfTRO1zbht4LHGyI
	 uk+09aKiUeCb3HWvOc42t4OpE2tka2uBi/Gy6HskuYQJuTVG59ISZc/MM94kf4UmNj
	 CUkq1Gz+YjscNQX2clUDXLeccO4vFTD7vkWETKE+kEwCl/9/qCcxko9meX96v9bj81
	 RlhdnHLuchb1+PsYt+nemocIeWtSnggIsJb9rqNE/03zKmRIQkUnN0v8DKhJIxjKzC
	 rdWNlk+r8KvtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C384486720;
	Thu,  3 Dec 2026 17:19:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 81ACD2B0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7410740346
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sf2l0TTbUcKp for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 420E440344
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=nSpqLOUt
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 420E440344
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:29 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so61324f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318367; x=1796923167;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JiGfoos7PUk0bJ6NVUVRXeAOA61vV9a+suVvuN2Xu+g=;
 b=nSpqLOUtRyayjFylAaBBuvtDzyoZ110oy6cNjGPXPXqjKUMLoL0RFB4cqSB+uEksyv
 7M2XePEiiGH2PFxOpmuNe4DxeC04LWvNKUIc4iLMC6KjPtzHnBun14GfHP7XWg1Sucza
 CIIQvCX2WUoKNfxNCIvTQS3fpdnDeVRKOdz+E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318367; x=1796923167;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JiGfoos7PUk0bJ6NVUVRXeAOA61vV9a+suVvuN2Xu+g=;
 b=SlRK9WeqgK0E74jbcWf/Z6dZocUUg9Tl4CAoRo+pFPVjp1stRQqnNJiXZVZm++L6m3
 bBYcNHTOSR22IgS9QCBj8/5w9q0QLXr9c5CPqwuigCDdgjLE9q0nrPD0cRjzD2vqX0Be
 D4MsQrohqiqWBnkE6qiHX8YUea/EsTZwplcqScA0NVNjJn1gygRrope4zEmUq5AIeGpI
 kcgiMD0eHLWt78bNfY3HEN4BNcdrbSaleMIhnE3rljQQnAmdMZ3SguG9OP95OD7UQXsN
 qcU96/ohyLJEvwRzYxv2arQFBVg9d5r7Nwz4+w0dN53tRWTubuI74JcFHTitiEzYzwYF
 dudg==
X-Forwarded-Encrypted: i=1;
 AL+hErGUlj5XH+NlvejlWEJ/7ZHwqvV1xhPb2FCPz8Ii5pN0SkS/lsig2xqBjTMBzwa+ntvlaq7Ndk8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z863EJlJdqJv/dpbmJix7nWr77LA0eT/LPgyKrOAgH+5wOBwmIK
 6X466tZ6YbMt4O84t4g0UEh+D0wosITFfRB92vUcjizna81XeTglwCwNr1CKJa3AXs8=
X-Gm-Gg: AZFdTZdofjLaS9z3vZ4KQa/adSBXxKXVogHsriew+7YMoS4S63tNxErvFNY12d8La7E
 4SMUPW7J3svFeil40vpdfUu31iJGHYVnhF6vdbseRRapdhCM1/F11CoKg7CG3jvAHnEcIvsz5EJ
 1Aw+mwG3yOoJSH0vpc7hJkhrYVaL2fS3WsNyTdirA0LE2P4zi/1GJHO49cfzdDH2vzk4c5k48Cf
 JfNN9vU+/0TZHTXy9286+1N8BPCHGylKR4SKQKYoIfX4/bmzjL/05DOI4mPYH86YX1aPBA0i132
 aOevkHRqaz0ViIe8REYC6cjdV0x8xDBZEIBEagyrMJTeahgQnjRjiAFLWStB86xt6xEmqJO2cfr
 vaCH3/5dELfq9/cjoYxwlz/XE9z9pAw2yFOY4qmzsdeO1MBgnHcSARgZG+bdT6zfKiUnl/BTnqo
 6J8r/np66fNUeDGpvt/Bp5N3PC13X6uzOTTGud4s7IyDRBAP57a4ZVsR1Elm7wAD1vhQjqsOnCW
 9OumUhOICQIExXx72d45fX8Z+SaAWkd+zamc6JzKj4Dc9kvDL9TLLghTG8wTtwbDDgLQ01PKyXb
 4v3zqeANgUyzOmPbeaNmaNi2WvjtIcKQkMSO5VLu95jswFgZVJDP9yKhHBaV2qjJlMievorvI/D
 dXG23Jssm1J4bzmcW8WwIK3D7snBiqs0FIwrJ/uGFWArqTddxpo9ffgCBvkSE4/O3YtMzUPNI7m
 w1w6yhHHk4LO3JUmo1hdsRAWJxWYJ+4KgK61o6POZi04AZjsE=
X-Received: by 2002:a05:6000:2c13:b0:498:7be6:8d69 with SMTP id
 ffacd0b85a97d-4abad6a1754mr85094309f8f.6.1796318367167; 
 Thu, 03 Dec 2026 09:19:27 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:26 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 16/29] arm64: dts: st: move Engicam
 MicroGEA-STM32MP257D-RMM display to an overlay
Date: Thu,  3 Dec 2026 18:18:01 +0100
Message-ID: <20261203171852.62649-17-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The board is fitted with different displays depending on the product
variant. Keep in the board dts only what is common to all variants and
move the RK050HR345-CT106A RGB panel and its touchscreen to an overlay.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Link: https://lore.kernel.org/r/20260923155333.610134-2-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: c82d6c52a2514b0a5a7968b6fed8ff212b80e5e1 ]

(cherry picked from commit 8fbbd1cc0edb754a6653ec4af418e02887cb3bdb)
---

(no changes since v1)

 ...icrogea-rmm-overlay-rk050hr345-ct106a.dtso | 68 +++++++++++++++++++
 .../st/stm32mp257d-engicam-microgea-rmm.dts   | 46 +------------
 2 files changed, 69 insertions(+), 45 deletions(-)
 create mode 100644 dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-rk050hr345-ct106a.dtso

diff --git a/dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-rk050hr345-ct106a.dtso b/dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-rk050hr345-ct106a.dtso
new file mode 100644
index 000000000000..f89641bdb23b
--- /dev/null
+++ b/dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-rk050hr345-ct106a.dtso
@@ -0,0 +1,68 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Amarula Solutions, Dario Binacchi <dario.binacchi@amarulasolutions.com>
+ * Copyright (C) 2026 Engicam srl
+ *
+ * Rocktech RK050HR345-CT106A 5" 480x854 RGB panel with EDT FT5306
+ * I2C touchscreen controller.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+&i2c1 {
+	pinctrl-names = "default", "sleep";
+	pinctrl-0 = <&i2c1_pins_a>;
+	pinctrl-1 = <&i2c1_sleep_pins_a>;
+	i2c-scl-rising-time-ns = <185>;
+	i2c-scl-falling-time-ns = <20>;
+	#address-cells = <1>;
+	#size-cells = <0>;
+	status = "okay";
+
+	touchscreen@38 {
+		compatible = "edt,edt-ft5306";
+		reg = <0x38>;
+		interrupt-parent = <&gpiob>;
+		interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
+		reset-gpios = <&gpiod 1 GPIO_ACTIVE_LOW>;
+		touchscreen-size-x = <480>;
+		touchscreen-size-y = <854>;
+	};
+};
+
+&ltdc {
+	pinctrl-names = "default", "sleep";
+	pinctrl-0 = <&ltdc_pins_a>;
+	pinctrl-1 = <&ltdc_sleep_pins_a>;
+	status = "okay";
+
+	port {
+		ltdc_out: endpoint {
+			remote-endpoint = <&panel_in>;
+		};
+	};
+};
+
+&spi1 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	display@0 {
+		compatible = "rocktech,rk050hr345-ct106a", "ilitek,ili9806e";
+		reg = <0>;
+		vdd-supply = <&reg_3v3>;
+		spi-max-frequency = <10000000>;
+		reset-gpios = <&gpiob 6 GPIO_ACTIVE_LOW>;
+		backlight = <&backlight>;
+
+		port {
+			panel_in: endpoint {
+				remote-endpoint = <&ltdc_out>;
+			};
+		};
+	};
+};
diff --git a/dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm.dts b/dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm.dts
index f5af0913bf1b..faedddc2c914 100644
--- a/dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm.dts
+++ b/dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm.dts
@@ -116,25 +116,9 @@
 };
 
 &i2c1 {
-	pinctrl-names = "default", "sleep";
-	pinctrl-0 = <&i2c1_pins_a>;
-	pinctrl-1 = <&i2c1_sleep_pins_a>;
-	i2c-scl-rising-time-ns = <185>;
-	i2c-scl-falling-time-ns = <20>;
-	status = "okay";
-	/* spare dmas for other usage */
+	/* dt overlays don't support /delete-property/ */
 	/delete-property/dmas;
 	/delete-property/dma-names;
-
-	touchscreen@38 {
-		compatible = "edt,edt-ft5306";
-		reg = <0x38>;
-		interrupt-parent = <&gpiob>;
-		interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
-		reset-gpios = <&gpiod 1 GPIO_ACTIVE_LOW>;
-		touchscreen-size-x = <480>;
-		touchscreen-size-y = <854>;
-	};
 };
 
 &i2c2 {
@@ -179,19 +163,6 @@
 	};
 };
 
-&ltdc {
-	pinctrl-names = "default", "sleep";
-	pinctrl-0 = <&ltdc_pins_a>;
-	pinctrl-1 = <&ltdc_sleep_pins_a>;
-	status = "okay";
-
-	port {
-		ltdc_out: endpoint {
-			remote-endpoint = <&panel_in>;
-		};
-	};
-};
-
 &m_can1 {
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&m_can1_pins_a>;
@@ -259,21 +230,6 @@
 	#size-cells = <0>;
 	cs-gpios = <&gpioh 8 GPIO_ACTIVE_LOW>, <&gpioh 3 GPIO_ACTIVE_HIGH>;
 	status = "okay";
-
-	display: display@0 {
-		compatible = "rocktech,rk050hr345-ct106a", "ilitek,ili9806e";
-		reg = <0>;
-		vdd-supply = <&reg_3v3>;
-		spi-max-frequency = <10000000>;
-		reset-gpios = <&gpiob 6 GPIO_ACTIVE_LOW>;
-		backlight = <&backlight>;
-
-		port {
-			panel_in: endpoint {
-				remote-endpoint = <&ltdc_out>;
-			};
-		};
-	};
 };
 
 &timers2 {
-- 
2.43.0

