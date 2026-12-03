Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6763606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F+yVlRzP;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=M80FXfOo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9F7C98670F;
	Thu,  3 Dec 2026 17:19:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j5xmou6vygBO; Thu,  3 Dec 2026 17:19:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1FECF866FF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318383;
	b=eBrxZg+B6l2bw3WGh3gVCPlN2XhPcrQl1/wfrJ9tPsYrusYSWW1HBeAowqL8hMoenazY
	 w4nxUyn8tssFkFrtRm/uLziD/9YPfCXvIiro18eZz43TflKWconIy500pSHk0D6nh3F5o
	 gGLuft7QLqgKFbEKr3QjvvfP0qdTqDJt79Lvdew637PKj8K4UDU2tJytvFT5GadD0iYnF
	 hYinWuQPS6nzbjPGJJ1Ftjpn/5QIR5rHPUdLCFbUlp6FA7E+PXrKaXaRb8F/4gjHSVgQR
	 CriFNtsNCw8GSCZ4p33qxJXxuBQf39tiq+bJ26zTnh9zHl3zYvdtfGWbVHB3GaLStkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318383;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+1ivQhzXNbKFFlrPXiOvKDoGA61L3Y5PzuC4NA/YTRw=;
	b=F8HHY4HwxNyV37CRGtXcb9JemqbDckNTeMGVUVSx07BUcgnrvMWLrVtBcUUztV/oIuna
	 Q1DPiyB/Bkzbk85IiZBWqjgsBlQ0xghVps9rAH2wswlMHfI7/S8KZE9mabXwfaN7AN0p6
	 Ne1nHeFJRiZiWgxQgyMyiFxxkQy7xkL8qeWOxgYSTBJBN0M0F9i2NFtu0S8w1/ezKI2+r
	 MJsCRZ02JYcoIQVAbc8OuzeORSOtwpj+u1n7VCYhlCpNhJU9azVQ4uf/8INB6ubiF4pkX
	 YhIR1boGMVy2xAlVqzv4siH4G2hCI4cWVdXacaHOOzCnNVp0UnSaXIPlUV92VXh8vgQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318383;
	bh=+1ivQhzXNbKFFlrPXiOvKDoGA61L3Y5PzuC4NA/YTRw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F+yVlRzPq8NN/jQ5F9OHOdXpZ+y3OX4s5/xW55P1spFX8eEmfY8xd0vIhNF4YJOpN
	 OV135k6zRpyEo0Jodox1204rBNI+TvOJe+eVT8x+2qeqNEABI31TkdWOTif2lWBn8o
	 Nm3S5VLvOoUfFdTb3ezUglRUoF+BpKGEBvSVH/HWAU/XA8pxYHFl/8/3tR+mtkhZdR
	 V3OClUiYQlbGfYy2BK2FsmyRgoUPIyB0gruN1VP5F3ZaHoki4TUPzGuky3ZEq9Zdl8
	 Eyb2i53kbbU6M8T0o9UMVeMd3W/qk4/QiohkwJVNSjkFEq+iAk0bWfocG6RMZD1JQt
	 5NEMIXojzGUJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1FECF866FF;
	Thu,  3 Dec 2026 17:19:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 62DAD2B0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4943061352
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6cQpR0sV6-vv for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C09A861330
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=M80FXfOo
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C09A861330
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:25 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso143425e9.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318364; x=1796923164;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+1ivQhzXNbKFFlrPXiOvKDoGA61L3Y5PzuC4NA/YTRw=;
 b=M80FXfOoZaHKI1FjFG4ROzFmg1pqfobgUYJAj7omAUQLADNkHlNT/EdpQUAKQ3szmT
 ZCZLHy5nrmazXZjTVpgdY1PF4mfbwRzFjyWvm6ccwQMNnF/E2azGZd+Y1sIzikMiBVI0
 CuNWTeNI8RZLLerNap5C6BcbB7yx9s2WY3AUY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318364; x=1796923164;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+1ivQhzXNbKFFlrPXiOvKDoGA61L3Y5PzuC4NA/YTRw=;
 b=PFc8A55LSZUjIjl6tHIurf/D2ilSICJatCGawMvGeSM8EJgw7bECSVBj9MDI+63DAn
 GWuurl+/MlxLG0d1ULDptLxd0v4EozrEnIJMGKsFLKhgxP1E8RI9nKEYuGoRT6kfflFo
 fn28MGGyMnY82lNCdYCsBxInDHvtNIhTdrkdxn1k4zEV7QawW/3Ji0GPwjDhDKrMprSp
 6DdoQrTmygtyzGxypPZkLC3yQUTqhjeC7HIQMDmDcQef+xk+3lNCmhQcBOYacdbtsFw3
 tnmp9OVrNytuOmEoHctk3ag4D8c7sW7Dei1YcODxQf0gdrIK/YFliUieaJucP3Kte80y
 Vy2w==
X-Forwarded-Encrypted: i=1;
 AL+hErGm9HvVtxdf2Nw+YX92BT8iEYdr1IQd1ZUKW0RfNJtOW6gHZOCERqZPs0zLDH5gCDURIT3T170=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8Rw1UjMK9EWkQCxS2cNuNDso18BDlL7qVm25dObSWoyAGJN0nF
 ahoNEfSDdvqbtOJRft3U/47Z6hJtkcDckL7tyAlG4P0WYPsaRWc8cLESpAjTfYPPJ/Y=
X-Gm-Gg: AZFdTZeq49RBG0T4MI2K5bnuRZhV26YZkV5yK3bOsE8Vl3qyMEIpDJad7of6AdbMwhC
 A8z8cSOgWVBc7u6BQkb0xGSiIe07AeuvwzbLKMyC5c+ZIcA4iQhP6iluoLVBsA2yllpTVmOgSin
 kmIVOuHwU1uJQnU+BdqC7ZFARCxdRlKIx2NJ0rKkWIKiI+tjol2ndRJl4SIdT7jt6ksuCzFpJX5
 CH0BDjwzpEvq3fPHdCGpHryaQr50QGJt3MKLNy/8I+TOV8kP+nTwfIHPZ55uuqAijtPnqag6tR7
 iLX9zrf974KXznDmfeZTaIR3vbKkssnRXpOpHfah++Qa2rZVjIJQj0FQ3CTR+QjmIwOkdd4h8Mv
 sLyXFLJT6TfymyJF1mFmQaXDCQaXhqd7Dj9v9n9jySKoPARJCAn41khZHc6yoFSuU1Wy3kU6Gdo
 ejdOMVu8LOCfTQSr8WiopaQ8Rv/KSega7h5j0OOm4ipj7v4MUVdWuEA8/3koXSGP2zqWI2EPV1N
 Z3m5+QX7TgeUTcPpTC8sgwcix9/EIjYraPSGC0XygzyKv0muXJisGcabfhSUFisW8NP+/Jo+u8o
 Po7goYgkMdMUGxiaNoqpr/8+COVLNdCCGosP/zQHZeeFEGQ+d3pQJX1vWmzdDd4dF29cFG+g5eb
 svhgkUPWtF5yQU1M4EmfLbFPvmFGwgSxIQa1AGKHgTF6bGsYG9b/z5VX4gsa8R5fqNgoD+KGlDH
 qnEfGGZRAOZnP3H8f0nkGsoXvAgg==
X-Received: by 2002:a05:600c:3ba3:b0:4bb:6118:4c9a with SMTP id
 5b1f17b1804b1-4bb88819940mr1026382415e9.30.1796318363705; 
 Thu, 03 Dec 2026 09:19:23 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:23 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 14/29] arm64: dts: st: support Engicam MicroGEA-STM32MP257
 SoM
Date: Thu,  3 Dec 2026 18:17:59 +0100
Message-ID: <20261203171852.62649-15-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Support Engicam MicroGEA-STM32MP257 SoM with:

 - 8 GB eMMC Flash
 - 2 GB LPDDR4 DRAM

The SoM also provides an Ethernet MAC, but Ethernet support is not
enabled at this stage due to a known silicon limitation documented in
[1].

This corresponds to section 2.21.2 ("ETH1 RMII mode could have CRC
errors"), where CRC errors may occur in ETH1 RMII direct mode when
directly connected to I/Os.

The workaround requires use of the Ethernet switch (ETHSW), which
introduces additional DT bindings and topology complexity. This is
intended to be addressed in a separate patch series.

[1] https://www.st.com/resource/en/errata_sheet/es0598-stm32mp23xx25xx-device-errata-stmicroelectronics.pdf

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Link: https://lore.kernel.org/r/20260820091652.43541-15-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: c5ce8d7bcc787c8aa4896629c14fe7b837c78ec6 ]

(cherry picked from commit 64dbd1de4f75d254211eae12b8ed6318d2e830e4)
---

(no changes since v1)

 .../arm64/st/stm32mp257-engicam-microgea.dtsi | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 dts/upstream/src/arm64/st/stm32mp257-engicam-microgea.dtsi

diff --git a/dts/upstream/src/arm64/st/stm32mp257-engicam-microgea.dtsi b/dts/upstream/src/arm64/st/stm32mp257-engicam-microgea.dtsi
new file mode 100644
index 000000000000..5b4287e86def
--- /dev/null
+++ b/dts/upstream/src/arm64/st/stm32mp257-engicam-microgea.dtsi
@@ -0,0 +1,63 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Amarula Solutions, Dario Binacchi <dario.binacchi@amarulasolutions.com>
+ * Copyright (C) 2026 Engicam srl
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/regulator/st,stm32mp25-regulator.h>
+#include "stm32mp257.dtsi"
+#include "stm32mp25-pinctrl.dtsi"
+#include "stm32mp25xxai-pinctrl.dtsi"
+
+/ {
+	model = "Engicam MicroGEA STM32MP257 SoM";
+	compatible = "engicam,microgea-stm32mp257", "st,stm32mp257";
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x0 0x80000000>;
+	};
+};
+
+&scmi_regu {
+	scmi_vddio1: regulator@0 {
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+	};
+	scmi_vddcore: regulator@b {
+		reg = <VOLTD_SCMI_STPMIC2_BUCK2>;
+		regulator-name = "vddcore";
+	};
+	scmi_v1v8: regulator@e {
+		reg = <VOLTD_SCMI_STPMIC2_BUCK5>;
+		regulator-name = "v1v8";
+	};
+	scmi_v3v3: regulator@10 {
+		reg = <VOLTD_SCMI_STPMIC2_BUCK7>;
+		regulator-name = "v3v3";
+	};
+	scmi_vdd3v3_usb: regulator@14 {
+		reg = <VOLTD_SCMI_STPMIC2_LDO4>;
+		regulator-name = "vdd3v3_usb";
+	};
+};
+
+/* eMMC */
+&sdmmc2 {
+	pinctrl-names = "default", "opendrain", "sleep";
+	pinctrl-0 = <&sdmmc2_b4_pins_a &sdmmc2_d47_pins_a>;
+	pinctrl-1 = <&sdmmc2_b4_od_pins_a &sdmmc2_d47_pins_a>;
+	pinctrl-2 = <&sdmmc2_b4_sleep_pins_a &sdmmc2_d47_sleep_pins_a>;
+	non-removable;
+	no-sd;
+	no-sdio;
+	st,neg-edge;
+	bus-width = <8>;
+	vmmc-supply = <&scmi_v3v3>;
+	vqmmc-supply = <&scmi_vddio2>;
+	mmc-ddr-1_8v;
+	mmc-hs200-1_8v;
+	status = "okay";
+};
-- 
2.43.0

