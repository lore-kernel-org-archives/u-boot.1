Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF5E606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XIvjm1Od;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=fmK0j1/E
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 296ED86852;
	Thu,  3 Dec 2026 17:20:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ntyJ_oUOp8DN; Thu,  3 Dec 2026 17:20:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0AC8986771
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318412;
	b=feO7dfOkIdK+EUUdf2yfhMpEbIQiaRgCciqdntcllngBSbyXHdy5q3a9WxAqPRCZ/MhY
	 OUOfoymUScAIulPryrZPHC7fmSNoDmeKwvaZPFiA5dSPDGCuc0cPikQrRdL03wcnjffFy
	 329EGwzrLOSJJj54539w2iHWyD+DrXH3t692qLuDC5JUNuufLj0ZGt5pS1u6YbsdKcxSd
	 hmLY1ZwEvoZHdA7LQ6ha51pOuwThJaeiFifMzoB4WaW+oXY39MU3GkL8Xf0jnQbf+GrH/
	 BsqVfLE3MyNEZxjSBa9hq1la49j++p8MTtnL8AxAHukHBc42WM9i39KGD4P8zcEKnCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318412;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+/+zEZzmQX+QYJ8Dxf/JDC2vi3cagsVjhnEKsZqUedI=;
	b=c0dS1IGB1WAvCI54GRSUL5BCDLUR46rFOSdsr3geig3VCAafklOnWirSCHdhsJx3yNkS
	 x6V+Hz3VxmzzCdtKAO9BN4OH/0nC16ja32XxwTQiCbF8VvR/HvOChQ2gBW0JXLyWB8EcD
	 Oh+nymQEXxcbpm9Adnt7GVgfxmVmBRNDC2ZMbww1YjVhV0e5IFQVC18QJmBiNdhSMRQW+
	 QPpoTQrv5XPWEx0M23UDtjSlz563iW9+n8C54uxHszkB+pmrzREYqgRMULGAyb7uov+gU
	 T3FBeqwa3Osxawxg0Bi8FHy2RW1E2JaghZna4AB7WvJuTl7jwfagntIHZKEdJdRg/SA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318412;
	bh=+/+zEZzmQX+QYJ8Dxf/JDC2vi3cagsVjhnEKsZqUedI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XIvjm1OdT1ZDZupeyd1cvGsTruOBl8Hnw9XP7/FbCesWzxNJYrTnlmHcg3Gy710GO
	 Q0RqJ7ReUtU0OK9+UAcYbT8Yx439mGzYzqr0ByTiOZkGnTBEY6sIqPPp5mENkvh7ei
	 KNZMroWuJeHPmpFbNhn8tzdEKCXbDMKI45weUEQG2H0b9LOCvJ8+tcBGZsX5f/55xg
	 iaLGLHqeTB/AXL3ZYLxNqNJkJ1sMZlPOXYJBIRJcmb32IZJBCZICosZA3NFOuf3Fop
	 7994PQ3ta7n/7VKGXqJzfDOexU0mFsCrL/lnVFnbJQPh7GJTHkhKWh1nyGNQhBa5Ar
	 47f/hb3ooDn5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0AC8986771;
	Thu,  3 Dec 2026 17:20:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F36532B0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F0EEF61330
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Et2ipWQ2OpOS for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B3466133C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=fmK0j1/E
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9B3466133C
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:44 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so77975e9.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318382; x=1796923182;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+/+zEZzmQX+QYJ8Dxf/JDC2vi3cagsVjhnEKsZqUedI=;
 b=fmK0j1/EtDJF7zbCqzNkQriOeimidJ2xj/xJDPmljhOcTUAVn8HkqgXlT/k9vUB2tM
 1OhVyKx3gV0FM8kDqJMb3+9eFleFIyDhlTPsdSOq6O0l+fcSY+Y2kZv0vMolNE6LC1c4
 w+gViOGMcE9S9EBDbKWLiLWX+/V2Nh7kQ3rAo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318382; x=1796923182;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+/+zEZzmQX+QYJ8Dxf/JDC2vi3cagsVjhnEKsZqUedI=;
 b=tR38UQWMKbhEBwDcW3KG1ohiIS35QZVhZVhzQGOyUylfR5qd93QA9rQzGjH9AAOaC4
 eWFfHLZLsgiDlaBZbWY9enetkfNFAh0a9JXj6SItjJd3kx1gsZ0TrPDgVYLEIL/rhOkb
 wpDPYYPaZrZl4csIQ/LcfkK+6VqB0wMHqmZ500aVYOT9gonyVAVst9q/q9lBkv6Os7Gc
 QQhO0nzEydaNrNbm8N4Hf2Z/RLF3fJx9uXK+d90ks1axvJowvl0NJF4IPNNYbO+Z/Gmm
 Robq4Aea4iCuEGz2rfXqgwqPU7wM4mIUaHyeFFEhsInopyKD4QSLPT4gRkmiiE8eq9VM
 nj1A==
X-Forwarded-Encrypted: i=1;
 AL+hErG/+lAQ2Q0b6UnzCHHmjziO/BwWZ2F2csLOl8PoQhGXLpuW2KxdT2JvO9lcpRf7zbo6lZx5348=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9FTnD/hP0kTIFLO0AuNHgHzCBjzDQrzAWvl+dqnuBbSRsWQr8V
 0qMXaFkb96sYDmCTfelGva2jOtZROrgzc84NGMuJ7FOAkHBEbETFN+YxAmDLpNOp3RY=
X-Gm-Gg: AZFdTZec/iyFbZmrRCUt6/7QrjfnIALaA+RgfTCwTXtpNt3f43FBP3+QFSD1gTBr3P7
 46NV1fCf39Ub7HtfXP2h8KHFy4smAaiqm7KgJM+J3epsPx3PHrvbAyz/v1JDu5+r2y2OK1q830t
 NrlbbTz0HKIZDJ7MDKXJuVrREpXeEbNkC7pkZZb+8OAM67oY1RDAvsH6XMEyS3+X4P0I/IMwUAm
 NqihxG/eDrjKtvhJJuJfptNra4JB8Z7Hu772QOHmOrW9A6nzd7vGukYxrc4Doafitqhi3r2axGO
 ZSoyyH6k3kfIxbtoFFBWZkavwynWdjLdh6AXyqY4cx/hP6vZq64TsipbNcInN5R7MgaRs/KZ2bW
 fURd3BzXushqlTfz9MO2kqPWwdjee+AthH/2cC1LIOuEVhggOlbFKszuPGAau1B4uV3rGgqyvV5
 uNIepVGTrIkOnKqKb3oosZs+KNThf16y1uCXazpFeSJs2uwuYnmz/h/H4ooSQkdTFGkTV6voMNc
 l64kMELqtrrQre0gXSQAc7XbqdnKhQviunY/k2GF7E9uNGY+V1X2xuaxj0Uc/NSJLjLu8KMCutA
 Xo4opJJSB6Ykn6DSAkzbXwYfhhSQN4OpYaRiw2SePN+YJ64QabyOKNw2ewHMXwsw/OXjCM3b0lD
 iO8lYi/5u15RPVBpeffRQI+3iIqQmJ6gEFu0obEFEFku154/4IK0bbfNXEtj4BCg1miFtMlvorW
 m+FGZbW6YBn9UBtGd2CEVOcT8M4A==
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id
 5b1f17b1804b1-4bb8882358dmr865516405e9.31.1796318382533; 
 Thu, 03 Dec 2026 09:19:42 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:42 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 26/29] board: engicam: stm32mp2: add
 MicroGEA-STM32MP257D-RMM board
Date: Thu,  3 Dec 2026 18:18:11 +0100
Message-ID: <20261203171852.62649-27-dario.binacchi@amarulasolutions.com>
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

Add support for the Engicam MicroGEA-STM32MP257D-RMM board, based on
the Engicam MicroGEA-STM32MP257 SoM.

General features:
- STM32MP257D SoC
- 2GB of RAM
- eMMC
- microSD slot
- CAN
- Audio codec (SGTL5000)
- PWM backlight and buzzer
- 5" RGB or 10.1" LVDS display

As for the Engicam STM32MP1 SoMs, add a dedicated target for the SoM,
so that the carrier boards are handled by the devicetree.

The display can't be detected, so it is selected by the "display"
environment variable, which defaults to the RGB one. The board
registers an extension driver reporting the matching Linux devicetree
overlay, which the extlinux and EFI boot methods apply to the kernel
devicetree.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

---

(no changes since v3)

Changes in v3:
- Add Reviewed-by tag

Changes in v2:
- Simplify the comments

 ...m32mp257d-engicam-microgea-rmm-u-boot.dtsi |  27 +++++
 arch/arm/mach-stm32mp/Kconfig.25x             |  17 +++
 board/engicam/stm32mp2/Kconfig                |  12 ++
 board/engicam/stm32mp2/MAINTAINERS            |   7 ++
 board/engicam/stm32mp2/Makefile               |   7 ++
 board/engicam/stm32mp2/microgea-stm32mp2.env  |   9 ++
 board/engicam/stm32mp2/stm32mp2.c             | 104 +++++++++++++++++
 configs/stm32mp25-microgea-rmm_defconfig      | 105 ++++++++++++++++++
 8 files changed, 288 insertions(+)
 create mode 100644 arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi
 create mode 100644 board/engicam/stm32mp2/Kconfig
 create mode 100644 board/engicam/stm32mp2/MAINTAINERS
 create mode 100644 board/engicam/stm32mp2/Makefile
 create mode 100644 board/engicam/stm32mp2/microgea-stm32mp2.env
 create mode 100644 board/engicam/stm32mp2/stm32mp2.c
 create mode 100644 configs/stm32mp25-microgea-rmm_defconfig

diff --git a/arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi b/arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi
new file mode 100644
index 000000000000..4cc0d47e999d
--- /dev/null
+++ b/arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi
@@ -0,0 +1,27 @@
+// SPDX-License-Identifier: GPL-2.0-or-later OR BSD-3-Clause
+/*
+ * Copyright (C) 2026 Amarula Solutions, Dario Binacchi <dario.binacchi@amarulasolutions.com>
+ * Copyright (C) 2026 Engicam srl
+ */
+
+#include "stm32mp25-u-boot.dtsi"
+
+/ {
+	config {
+		u-boot,mmc-env-partition = "u-boot-env";
+	};
+};
+
+&usart2 {
+	bootph-all;
+};
+
+&usart2_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+	pins2 {
+		bootph-all;
+	};
+};
diff --git a/arch/arm/mach-stm32mp/Kconfig.25x b/arch/arm/mach-stm32mp/Kconfig.25x
index 7d2d8171845b..cfd746b82c2c 100644
--- a/arch/arm/mach-stm32mp/Kconfig.25x
+++ b/arch/arm/mach-stm32mp/Kconfig.25x
@@ -13,6 +13,22 @@ config TARGET_ST_STM32MP25X
 		managed by board/st/stm32mp2
 		The difference between board are managed with devicetree
 
+config TARGET_MICROGEA_STM32MP257
+	bool "Engicam MicroGEA STM32MP257 SOM"
+	select SUPPORT_EXTENSION_SCAN
+	imply BOOTSTAGE
+	imply CMD_BOOTSTAGE
+	help
+		MicroGEA STM32MP257 is a System-on-Module (SoM) from Engicam
+		based on the STM32MP257 SoC, with 2GB of RAM and eMMC.
+
+		The carrier boards supported are managed with devicetree:
+		* MicroGEA STM32MP257D RMM
+
+		The display fitted on the carrier board is described by a
+		devicetree overlay, selected through the "display" environment
+		variable and applied to the kernel devicetree at boot.
+
 endchoice
 
 config TEXT_BASE
@@ -35,6 +51,7 @@ config DEBUG_UART_BASE
 
 endif
 
+source "board/engicam/stm32mp2/Kconfig"
 source "board/st/stm32mp2/Kconfig"
 
 endif
diff --git a/board/engicam/stm32mp2/Kconfig b/board/engicam/stm32mp2/Kconfig
new file mode 100644
index 000000000000..a4d590d161f4
--- /dev/null
+++ b/board/engicam/stm32mp2/Kconfig
@@ -0,0 +1,12 @@
+if TARGET_MICROGEA_STM32MP257
+
+config SYS_BOARD
+	default "stm32mp2"
+
+config SYS_VENDOR
+	default "engicam"
+
+config SYS_CONFIG_NAME
+	default "stm32mp25_common"
+
+endif
diff --git a/board/engicam/stm32mp2/MAINTAINERS b/board/engicam/stm32mp2/MAINTAINERS
new file mode 100644
index 000000000000..680b083aca2b
--- /dev/null
+++ b/board/engicam/stm32mp2/MAINTAINERS
@@ -0,0 +1,7 @@
+MicroGEA-STM32MP257D-RMM
+M:	Dario Binacchi <dario.binacchi@amarulasolutions.com>
+M:	Michael Trimarchi <michael@amarulasolutions.com>
+S:	Maintained
+F:	arch/arm/dts/stm32mp257d-engicam-microgea-rmm*
+F:	board/engicam/stm32mp2/
+F:	configs/stm32mp25-microgea-rmm_defconfig
diff --git a/board/engicam/stm32mp2/Makefile b/board/engicam/stm32mp2/Makefile
new file mode 100644
index 000000000000..e86afc9c9e34
--- /dev/null
+++ b/board/engicam/stm32mp2/Makefile
@@ -0,0 +1,7 @@
+# SPDX-License-Identifier: GPL-2.0-or-later OR BSD-3-Clause
+#
+# Copyright (C) 2026 Amarula Solutions, Dario Binacchi <dario.binacchi@amarulasolutions.com>
+# Copyright (C) 2026 Engicam srl
+#
+
+obj-y += stm32mp2.o
diff --git a/board/engicam/stm32mp2/microgea-stm32mp2.env b/board/engicam/stm32mp2/microgea-stm32mp2.env
new file mode 100644
index 000000000000..1f50f68d4972
--- /dev/null
+++ b/board/engicam/stm32mp2/microgea-stm32mp2.env
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later OR BSD-3-Clause */
+/*
+ * Copyright (C) 2026 Amarula Solutions, Dario Binacchi <dario.binacchi@amarulasolutions.com>
+ * Copyright (C) 2026 Engicam srl
+ */
+
+/* Default display of the carrier board */
+display=rk050hr345-ct106a
+extension_overlay_addr=0x90300000
diff --git a/board/engicam/stm32mp2/stm32mp2.c b/board/engicam/stm32mp2/stm32mp2.c
new file mode 100644
index 000000000000..5f3afd877a11
--- /dev/null
+++ b/board/engicam/stm32mp2/stm32mp2.c
@@ -0,0 +1,104 @@
+// SPDX-License-Identifier: GPL-2.0-or-later OR BSD-3-Clause
+/*
+ * Copyright (C) 2026 Amarula Solutions, Dario Binacchi <dario.binacchi@amarulasolutions.com>
+ * Copyright (C) 2026 Engicam srl
+ */
+
+#define LOG_CATEGORY LOGC_BOARD
+
+#include <alist.h>
+#include <config.h>
+#include <env.h>
+#include <extension_board.h>
+#include <log.h>
+#include <dm/ofnode.h>
+#include <linux/string.h>
+
+int checkboard(void)
+{
+	const char *fdt_compat;
+	int fdt_compat_len;
+
+	fdt_compat = ofnode_get_property(ofnode_root(), "compatible",
+					 &fdt_compat_len);
+
+	log_info("Board: stm32mp2 (%s)\n",
+		 fdt_compat && fdt_compat_len ? fdt_compat : "");
+
+	return 0;
+}
+
+static const char *microgea_get_display(void)
+{
+	const char *display = env_get("display");
+
+	if (!display || !*display)
+		display = env_get_default("display");
+
+	return display;
+}
+
+int board_late_init(void)
+{
+	const char *fdt_compat;
+	int fdt_compat_len;
+
+	if (IS_ENABLED(CONFIG_ENV_VARS_UBOOT_RUNTIME_CONFIG)) {
+		fdt_compat = ofnode_get_property(ofnode_root(), "compatible",
+						 &fdt_compat_len);
+		if (fdt_compat && fdt_compat_len)
+			env_set("board_name", fdt_compat);
+	}
+
+	if (!env_get("fdtfile"))
+		env_set("fdtfile", CONFIG_DEFAULT_DEVICE_TREE ".dtb");
+
+	return 0;
+}
+
+/*
+ * The display is described by the Linux devicetree overlay
+ * <fdtfile without .dtb>-overlay-<display>.dtbo
+ */
+static int microgea_extension_board_scan(struct udevice *dev,
+					 struct alist *extension_list)
+{
+	struct extension display = {0};
+	const char *fdtfile, *name;
+	int len, ret;
+
+	name = microgea_get_display();
+	if (!name || !*name)
+		return 0;
+
+	fdtfile = env_get("fdtfile");
+	if (!fdtfile) {
+		log_err("fdtfile not set, cannot select the display overlay\n");
+		return -ENOENT;
+	}
+
+	len = strlen(fdtfile);
+	if (len > 4 && !strcmp(fdtfile + len - 4, ".dtb"))
+		len -= 4;
+
+	ret = snprintf(display.overlay, sizeof(display.overlay),
+		       "%.*s-overlay-%s.dtbo", len, fdtfile, name);
+	if (ret >= sizeof(display.overlay)) {
+		log_err("display overlay name too long\n");
+		return -ENAMETOOLONG;
+	}
+
+	strlcpy(display.name, name, sizeof(display.name));
+	strlcpy(display.owner, "Engicam", sizeof(display.owner));
+	strlcpy(display.other, "Display", sizeof(display.other));
+	if (!alist_add(extension_list, display))
+		return -ENOMEM;
+
+	return 1;
+}
+
+U_BOOT_EXTENSION(microgea_extension, microgea_extension_board_scan);
+
+U_BOOT_DRVINFO(microgea_extension) = {
+	.name = "microgea_extension",
+};
diff --git a/configs/stm32mp25-microgea-rmm_defconfig b/configs/stm32mp25-microgea-rmm_defconfig
new file mode 100644
index 000000000000..34933f1e7e41
--- /dev/null
+++ b/configs/stm32mp25-microgea-rmm_defconfig
@@ -0,0 +1,105 @@
+CONFIG_ARM=y
+CONFIG_ARCH_STM32MP=y
+CONFIG_SYS_MALLOC_F_LEN=0x600000
+CONFIG_ENV_SOURCE_FILE="microgea-stm32mp2"
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x90000000
+CONFIG_ENV_OFFSET=0x900000
+CONFIG_ENV_SECT_SIZE=0x40000
+CONFIG_DEFAULT_DEVICE_TREE="st/stm32mp257d-engicam-microgea-rmm"
+CONFIG_SYS_BOOTM_LEN=0x2000000
+CONFIG_SYS_LOAD_ADDR=0x84000000
+CONFIG_STM32MP25X=y
+CONFIG_DDR_CACHEABLE_SIZE=0x10000000
+CONFIG_CMD_STM32KEY=y
+CONFIG_MFD_STM32_TIMERS=y
+CONFIG_ENV_OFFSET_REDUND=0x940000
+CONFIG_TARGET_MICROGEA_STM32MP257=y
+CONFIG_SYS_MEMTEST_START=0x84000000
+CONFIG_SYS_MEMTEST_END=0x88000000
+CONFIG_API=y
+CONFIG_SYS_MMC_MAX_DEVICE=3
+CONFIG_FIT=y
+CONFIG_DISTRO_DEFAULTS=y
+CONFIG_BOOTDELAY=1
+CONFIG_BOOTCOMMAND="run bootcmd_stm32mp"
+# CONFIG_BOARD_INIT is not set
+CONFIG_SYS_PROMPT="STM32MP> "
+# CONFIG_CMD_BDI is not set
+CONFIG_CMD_BOOTZ=y
+CONFIG_CMD_ADTIMG=y
+# CONFIG_CMD_ELF is not set
+CONFIG_CMD_EXTENSION=y
+CONFIG_CMD_MEMINFO=y
+CONFIG_CMD_MEMTEST=y
+CONFIG_CMD_CLK=y
+CONFIG_CMD_FUSE=y
+CONFIG_CMD_GPIO=y
+CONFIG_CMD_PWM=y
+# CONFIG_CMD_LOADB is not set
+CONFIG_CMD_MMC=y
+CONFIG_CMD_MTD=y
+CONFIG_CMD_CACHE=y
+CONFIG_CMD_TIME=y
+CONFIG_CMD_RNG=y
+CONFIG_CMD_TIMER=y
+CONFIG_CMD_REGULATOR=y
+CONFIG_CMD_LOG=y
+CONFIG_CMD_UBI=y
+CONFIG_OF_LIVE=y
+CONFIG_OF_UPSTREAM_BUILD_VENDOR=y
+CONFIG_OF_UPSTREAM_VENDOR="st"
+CONFIG_ENV_IS_NOWHERE=y
+CONFIG_ENV_IS_IN_MMC=y
+CONFIG_ENV_IS_IN_SPI_FLASH=y
+CONFIG_ENV_IS_IN_UBI=y
+CONFIG_ENV_REDUNDANT=y
+CONFIG_ENV_UBI_PART="UBI"
+CONFIG_ENV_UBI_VOLUME="uboot_config"
+CONFIG_ENV_UBI_VOLUME_REDUND="uboot_config_r"
+CONFIG_ENV_MMC_DEVICE_INDEX=-1
+CONFIG_NO_NET=y
+CONFIG_SYS_64BIT_LBA=y
+CONFIG_BUTTON=y
+CONFIG_BUTTON_GPIO=y
+CONFIG_SCMI_FIRMWARE=y
+CONFIG_GPIO_HOG=y
+CONFIG_DM_I2C=y
+CONFIG_SYS_I2C_STM32F7=y
+CONFIG_LED=y
+CONFIG_LED_BOOT=y
+CONFIG_LED_GPIO=y
+CONFIG_STM32_OMM=y
+CONFIG_SUPPORT_EMMC_BOOT=y
+CONFIG_STM32_SDMMC2=y
+CONFIG_MTD=y
+CONFIG_DM_MTD=y
+CONFIG_USE_SYS_MAX_FLASH_BANKS=y
+CONFIG_MTD_SPI_NAND=y
+CONFIG_DM_SPI_FLASH=y
+CONFIG_SPI_FLASH_SFDP_SUPPORT=y
+CONFIG_SPI_FLASH_SOFT_RESET=y
+CONFIG_SPI_FLASH_MACRONIX=y
+CONFIG_SPI_FLASH_SPANSION=y
+CONFIG_SPI_FLASH_STMICRO=y
+CONFIG_SPI_FLASH_WINBOND=y
+# CONFIG_SPI_FLASH_USE_4K_SECTORS is not set
+CONFIG_SPI_FLASH_MTD=y
+CONFIG_PINCONF=y
+CONFIG_DM_REGULATOR_FIXED=y
+CONFIG_DM_REGULATOR_GPIO=y
+CONFIG_DM_PWM=y
+CONFIG_PWM_STM32=y
+CONFIG_RAM=y
+# CONFIG_STM32MP1_DDR is not set
+CONFIG_DM_RNG=y
+CONFIG_SERIAL_RX_BUFFER=y
+CONFIG_SPI=y
+CONFIG_DM_SPI=y
+CONFIG_STM32_OSPI=y
+CONFIG_STM32_SPI=y
+# CONFIG_OPTEE_TA_AVB is not set
+CONFIG_WDT=y
+CONFIG_WDT_STM32MP=y
+CONFIG_WDT_ARM_SMC=y
+# CONFIG_UBIFS_SILENCE_DEBUG_DUMP is not set
+CONFIG_ERRNO_STR=y
-- 
2.43.0

