Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A968D606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=epqapurS;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=nTkr7cT5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7319160D64;
	Thu, 24 Dec 2026 12:10:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fhusd-xZc6Du; Thu, 24 Dec 2026 12:10:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1F35E60D84
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798114247;
	b=eRxI9ijgzNuHlxp77sATJ2eI9xQMj1noTn5bTbem5Hqu1pBhy1R8ob67Ll1GCN/g5nQg
	 jLCOdnL1vmsg60adl8TZ4XpbUXdg1gGqgxP/W0vc6VjUi1oofzMBbcd30Vz752udWSXPq
	 4T2Lz9WtmJw3kD8XglZ8yYe2N2jizuM8ttIBkkRTYAxMiVOlBpnXbmwXCHAQ6+edQyOyS
	 oEejJbH0v3xAbtJOhE2fdTASZ7dUBsV5arrpJV5lHj90qrtWOj3S18JmXBy+Z9nZV4/vy
	 Wi9VSU7o185URIdfwFIqXvIDgACQ0H9SCHe3RvS7qPF2jvRHJQ6eF3gkzgUfId203Jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114247;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9omXtyQ+kqzy9DwogK6AzuV5D9Pvw8LXqxKGI7Kpu04=;
	b=iU3qFs0qvWYqxd3+3zndm/fuHwCavvIOtbilO6QQGKImbVo+Up+w9n0xZzdKfFbeX6D4
	 SO4kdEFFWIjmaVqZCHb864WqZrFNSnMdolgkG8Hyn/1sfL5eKAAiHNaa0vnDdFInJ3/EG
	 6TQ6+n306PKBW/ACHX3rpAnOZ4iKzz6jNY407dwVgAjknuOvQ0wYt9YtIFNVWN8aI+qNm
	 c7U3JhkqvwrN8W5u0WgPOjrUTJ1zbOJez+7iA13HFJYrQp9jhw8OVQGjgMhIL+cP9WFTa
	 zSN6eDYfuKkMz88/FlUnlV0POCZPun1+QuYVerO8fz4Kinb7jALTYkCsQA2pr+GfABA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798114247;
	bh=9omXtyQ+kqzy9DwogK6AzuV5D9Pvw8LXqxKGI7Kpu04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=epqapurSawn/1NNhvgeswi4UMYfSS22sfKAJr8WZfIYlExGTRwHTrzEVDQWY3zHbG
	 Ff/9Plts5b23t0N/sLFzY4XwNKh4miDq8ib2+t1yVTG54r1cTVv/lXj+/0szs+wugc
	 Xr+5NtRupMba3pKoesj9vpfrGRj5ksxJXgd1/kbunnrP/L3TB9Hw1UxLUEtlG4JQ25
	 NMDJXjUMZDHjnYcLQS2yYw2MtwgsXmXshH49grTfffP0I5vFeKEyZq/hjM460YKUqW
	 zg+ezQPuhrU48HX4YWOTEy1ERVctzMjZK53DsAHDBZIZTn5NTvjPIPZ07hjwalOwFN
	 xYQhmPiFtElXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F35E60D84;
	Thu, 24 Dec 2026 12:10:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 285BE389
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 17B104008F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qTjtxFCNX93Q for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:10:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 653004042B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=nTkr7cT5
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 653004042B
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:25 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bdb7bf1054so19611535e9.1
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 04:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1798114223; x=1798719023;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9omXtyQ+kqzy9DwogK6AzuV5D9Pvw8LXqxKGI7Kpu04=;
 b=nTkr7cT53Xycei63te3bqqcyq4b1JvgpNnvC5jSlfhjwdjoJFYkkNlkchqBCgnNd9U
 1lKPptAI9jZRtgbNrQV7Luy/OZhpsc0I46zSWkMN+MuQy1kFERLXtDGCgT8jmen9ZjXp
 AKEVNlTiTIor55DmCKRiqdBlRiXzwPdhtQ2Pd+eyZsls7LJSwmvEvrbF63iMgLQEErir
 XUmcoIH8YXHhpOv1eAvpMJWnk/9aPqowOmRcYdC2S42JUIZcPf2v7elFudfXLNVVKiPs
 7DucqSmUXbI2plzd58VluWIshQejZpDqzvNrY5zNtuVZxQ0yOrnDmSLAy/cEE+xdslyX
 S3NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114223; x=1798719023;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9omXtyQ+kqzy9DwogK6AzuV5D9Pvw8LXqxKGI7Kpu04=;
 b=CHtWrGsvgLYzai01Sz6wzXbLxLiSA4M0+uisoUiy8zpLUBA1t/aIvKQtUl+a3PoSkj
 0AuOw0d+XHpphUspUumbbuqTi2DzX4I3FuEg9b8Umow7xBegQP5mQPoandd93pcwgB3k
 RBjPhQPr8rlMMg7WBQCeTvU/dNeWxJ9RrNWZTL/SVWZeb8LzReRnpl4dwUdIv/CjL3oF
 fmNoWn/hrbktmaUg0KgmgtlzMpUj8QWjPSZAKd3tDNOtUKFxC0RVCuq5oIY2zkZ2Q4WS
 YQ4e+IJjMevRi4vNXKArCuYUt8OvyqmXHc+VN1Tvt3GcBhHdC6t8llyNoZTlQ3+IX4hh
 UQyw==
X-Forwarded-Encrypted: i=1;
 AL+hErH5M/iVCotGWqUFMwxXCBu35rahjXQPKq6PghQtPSEeUNsB9tUe8ZWTG51h4Gf1ST2TQPnSdv8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE1Cj269KOf0rUzmZWI1G7sxyBhOwl+CcFY6C7Gvr36aBTYmtyn
 tGo+h7nyK+tcE0qfs+epsl/xHdwqjh4oU/yLWJOlWyD28AYYOatOPi5LVaYHCi4BJmk=
X-Gm-Gg: AZFdTZfjWTZl6V8BahFzR20yfdU/A9+ByaE4H6ckoFe1tzKVkwa0seMK+3t9RY9gd50
 7WsXsRq5a7UCTRI0Xl6XJxGBtsx7tWfxnuRTtj9clpK4yOx6Ofpo/hfkr3kZSAWyJVVdmGzGLOT
 SVAAAK+9tk2svu7NBLWtyU49OZRebCF71syAuJCKnYZuQ+NLxlm6gVXXrRFzvsBZ4sOhTPLF0LI
 sszaqzQ7QMUdUBcxXtT021pisjOd/JW6skyuNP1KYzIB1CvsnjgzZnrDTTWBB1QZ62JD5yQPJTR
 cSODuANQZCspZRAE2Ak156iJjyUIj7nslpLAOwT9SCskd4oEreuKOkNd2BYw1ScpWVl8S8MO8R/
 ef7vZW3nlA6JUCqLVAP1O/RcNc8MUXReA928uNk+bXcDk6swL8+7D/flwcI72fyHoxCWjrJk03X
 yfcVjPwHrp1v6mv9DZjmUZL8XIWEU0pDsOHnTaF1duZY3nPJ6z3CQfpCx5stWERRn/Gyl1h39ai
 5YfBIAxxUJUEXkEWTuLuzEybNut03L4MS93o/bT9SRX1wgkpwfvz92rWZx8RwuJeDq2f6ryIG23
 vrf0Lnw6h865GyKlMj2bqvklpYPnCS1T2MZQEW7c1lILIxdRgDcUGdCmKPdVhzxJ4a+1INo44rz
 9tpqLaMToc3mnYrfFfrxq/7oVbP17T7tncxhERYl04mJeRPAhEtqv9uYY5IVBXLItBsfCAiB6Ij
 dqvfO561PcGrLsSQACSaNi8JSMmJ6b/vKQttU0i6upwxAKslQ+J0H0rtKiwhIx
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id
 5b1f17b1804b1-4bdd16d74d2mr148246405e9.1.1798114223539; 
 Thu, 24 Dec 2026 04:10:23 -0800 (PST)
Received: from threadripper-fedora-workstation
 (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm15058818f8f.55.2026.12.24.04.10.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:10:23 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com,
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, ehristev@kernel.org,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 13/13] ARM: microchipsw: add EV23X71A board support
Date: Thu, 24 Dec 2026 13:08:36 +0100
Message-ID: <20261224121002.254921-14-robert.marko@sartura.hr>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the EV23X71A reference board code and defconfig for booting
U-Boot under TF-A with the upstream device tree.

Describe the SDMMC controllers in the LAN969x U-Boot include and
enable the onboard eMMC and QSPI flash in the EV23X71A include.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v3:
- Split the board code, U-Boot device tree includes and defconfig
  out of the v2 LAN969x architecture patch. Keep the upstream
  device tree and leave networking disabled in this series.
- Add SPDX tags to the device tree includes and tidy the board code.

Changes in v2:
- Use the upstream SoC and board device trees. Keep the missing
  SDMMC nodes and the U-Boot board settings in the local includes.
- Fill gd->dram[] using the current DRAM bank interface.
- Enable lwIP, SGPIO and the GPIO I2C mux in the EV23X71A defconfig.
- Enable PHY_SMSC for the upstream LAN8841 driver.

 arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi |  28 ++++++
 arch/arm/dts/lan969x-u-boot.dtsi          |  27 +++++
 arch/arm/mach-microchipsw/Kconfig         |  11 +++
 board/microchip/lan969x/Makefile          |   3 +
 board/microchip/lan969x/lan969x.c         | 114 ++++++++++++++++++++++
 configs/microchip_ev23x71a_defconfig      |  71 ++++++++++++++
 6 files changed, 254 insertions(+)
 create mode 100644 arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi
 create mode 100644 arch/arm/dts/lan969x-u-boot.dtsi
 create mode 100644 board/microchip/lan969x/Makefile
 create mode 100644 board/microchip/lan969x/lan969x.c
 create mode 100644 configs/microchip_ev23x71a_defconfig

diff --git a/arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi b/arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi
new file mode 100644
index 00000000000..6e369ea899e
--- /dev/null
+++ b/arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi
@@ -0,0 +1,28 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+#include "lan969x-u-boot.dtsi"
+
+&qspi0 {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <100000000>;
+		spi-tx-bus-width = <1>;
+		spi-rx-bus-width = <4>;
+		m25p,fast-read;
+	};
+};
+
+&sdmmc0 {
+	pinctrl-0 = <&emmc_sd_pins>;
+	pinctrl-names = "default";
+	bus-width = <8>;
+	mmc-ddr-1_8v;
+	non-removable;
+	no-sd;
+	no-sdio;
+	disable-wp;
+	status = "okay";
+};
diff --git a/arch/arm/dts/lan969x-u-boot.dtsi b/arch/arm/dts/lan969x-u-boot.dtsi
new file mode 100644
index 00000000000..1a8c97d7240
--- /dev/null
+++ b/arch/arm/dts/lan969x-u-boot.dtsi
@@ -0,0 +1,27 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+&axi {
+	sdmmc0: mmc@e0830000 {
+		compatible = "microchip,lan9691-sdhci",
+			     "microchip,sam9x60-sdhci";
+		reg = <0xe0830000 0x300>;
+		interrupts = <GIC_SPI 64 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&fabric_clk>, <&clks GCK_ID_SDMMC0>;
+		clock-names = "hclock", "multclk";
+		assigned-clocks = <&clks GCK_ID_SDMMC0>;
+		assigned-clock-rates = <100000000>;
+		status = "disabled";
+	};
+
+	sdmmc1: mmc@e0838000 {
+		compatible = "microchip,lan9691-sdhci",
+			     "microchip,sam9x60-sdhci";
+		reg = <0xe0838000 0x300>;
+		interrupts = <GIC_SPI 50 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&fabric_clk>, <&clks GCK_ID_SDMMC1>;
+		clock-names = "hclock", "multclk";
+		assigned-clocks = <&clks GCK_ID_SDMMC1>;
+		assigned-clock-rates = <50000000>;
+		status = "disabled";
+	};
+};
diff --git a/arch/arm/mach-microchipsw/Kconfig b/arch/arm/mach-microchipsw/Kconfig
index c759b0cbd7c..27611a8db2b 100644
--- a/arch/arm/mach-microchipsw/Kconfig
+++ b/arch/arm/mach-microchipsw/Kconfig
@@ -25,4 +25,15 @@ config TARGET_LAN969X
 
 endchoice
 
+config SYS_BOARD
+	string "Board name"
+	default "lan969x" if TARGET_LAN969X
+	default ""
+	help
+	  Select the board directory used to build the platform support.
+	  The LAN969x target defaults to the shared LAN969x board code.
+
+config SYS_CONFIG_NAME
+	default "lan969x" if TARGET_LAN969X
+
 endif
diff --git a/board/microchip/lan969x/Makefile b/board/microchip/lan969x/Makefile
new file mode 100644
index 00000000000..97e3de097b4
--- /dev/null
+++ b/board/microchip/lan969x/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0+
+
+obj-y	:= lan969x.o
diff --git a/board/microchip/lan969x/lan969x.c b/board/microchip/lan969x/lan969x.c
new file mode 100644
index 00000000000..509b3370592
--- /dev/null
+++ b/board/microchip/lan969x/lan969x.c
@@ -0,0 +1,114 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (C) 2022 Microchip Technology Inc. and its subsidiaries.
+ */
+
+#include <asm/io.h>
+#include <asm/armv8/cpu.h>
+#include <asm/armv8/mmu.h>
+#include <dm/uclass.h>
+#include <dm/uclass-internal.h>
+#include <linux/sizes.h>
+#include <asm/global_data.h>
+#include <env.h>
+#include <env_internal.h>
+
+#include <asm/arch/soc.h>
+
+DECLARE_GLOBAL_DATA_PTR;
+
+static struct mm_region fa_mem_map[] = {
+	{
+		.virt = PHYS_SDRAM_1,
+		.phys = PHYS_SDRAM_1,
+		.size = PHYS_SDRAM_1_SIZE,
+		.attrs = PTE_BLOCK_MEMTYPE(MT_NORMAL) |
+			 PTE_BLOCK_INNER_SHARE
+	}, {
+		.virt = LAN969X_SRAM_BASE,
+		.phys = LAN969X_SRAM_BASE,
+		.size = LAN969X_SRAM_SIZE,
+		.attrs = PTE_BLOCK_MEMTYPE(MT_NORMAL) |
+			 PTE_BLOCK_INNER_SHARE
+	}, {
+		.virt = LAN969X_QSPI0_MMAP,
+		.phys = LAN969X_QSPI0_MMAP,
+		.size = LAN969X_QSPI0_RANGE,
+		.attrs = PTE_BLOCK_MEMTYPE(MT_DEVICE_NGNRNE) |
+			 PTE_BLOCK_NON_SHARE |
+			 PTE_BLOCK_PXN | PTE_BLOCK_UXN
+	}, {
+		.virt = LAN969X_DEV_BASE,
+		.phys = LAN969X_DEV_BASE,
+		.size = LAN969X_DEV_SIZE,
+		.attrs = PTE_BLOCK_MEMTYPE(MT_DEVICE_NGNRNE) |
+			 PTE_BLOCK_NON_SHARE |
+			 PTE_BLOCK_PXN | PTE_BLOCK_UXN
+	}, {
+		.virt = LAN969X_USB_BASE,
+		.phys = LAN969X_USB_BASE,
+		.size = LAN969X_USB_SIZE,
+		.attrs = PTE_BLOCK_MEMTYPE(MT_DEVICE_NGNRNE) |
+			 PTE_BLOCK_NON_SHARE |
+			 PTE_BLOCK_PXN | PTE_BLOCK_UXN
+	}, {
+		/* List terminator */
+		0,
+	}
+};
+
+struct mm_region *mem_map = fa_mem_map;
+
+int dram_init(void)
+{
+	gd->ram_size = tfa_get_dram_size();
+
+	/* Fall-back to compile-time default */
+	if (!gd->ram_size)
+		gd->ram_size = LAN969X_DDR_SIZE_DEF;
+
+	return 0;
+}
+
+static void add_memory_bank(int bankno, phys_addr_t start, phys_size_t size)
+{
+	gd->dram[bankno].start = start;
+	gd->dram[bankno].size = size;
+}
+
+int dram_init_banksize(void)
+{
+	int bankno = 0;
+	phys_addr_t start;
+	phys_size_t size;
+
+	/* Add DDR */
+	add_memory_bank(bankno++, PHYS_SDRAM_1, gd->ram_size);
+
+	/* First the lower half of SRAM */
+	size = tfa_get_sram_info(0, &start);
+	if (size)
+		add_memory_bank(bankno++, start, size);
+
+	/* Upper half of SRAM has 1st 128K reserved for BL31 */
+	size = tfa_get_sram_info(1, &start);
+	if (size)
+		add_memory_bank(bankno++, start, size);
+
+	return 0;
+}
+
+int arch_cpu_init(void)
+{
+	return 0;
+}
+
+int mach_cpu_init(void)
+{
+	return 0;
+}
+
+int board_init(void)
+{
+	return 0;
+}
diff --git a/configs/microchip_ev23x71a_defconfig b/configs/microchip_ev23x71a_defconfig
new file mode 100644
index 00000000000..16113389b46
--- /dev/null
+++ b/configs/microchip_ev23x71a_defconfig
@@ -0,0 +1,71 @@
+CONFIG_ARM=y
+CONFIG_POSITION_INDEPENDENT=y
+# CONFIG_ARM64_SUPPORT_AARCH32 is not set
+CONFIG_ARCH_MICROCHIPSW=y
+CONFIG_TFABOOT=y
+CONFIG_NR_DRAM_BANKS=3
+CONFIG_ENV_OFFSET=0x0
+CONFIG_DEFAULT_DEVICE_TREE="microchip/lan9696-ev23x71a"
+CONFIG_SYS_BOOTM_LEN=0x4000000
+CONFIG_SYS_LOAD_ADDR=0x64000000
+CONFIG_DEBUG_UART_BASE=0xe0040200
+CONFIG_DEBUG_UART_CLOCK=250000000
+CONFIG_DEBUG_UART=y
+# CONFIG_EFI_LOADER is not set
+CONFIG_FIT=y
+CONFIG_FIT_VERBOSE=y
+# CONFIG_LEGACY_IMAGE_FORMAT is not set
+CONFIG_HUSH_PARSER=y
+# CONFIG_HUSH_OLD_PARSER is not set
+CONFIG_HUSH_MODERN_PARSER=y
+CONFIG_CMD_CLK=y
+CONFIG_CMD_GPIO=y
+CONFIG_CMD_I2C=y
+CONFIG_CMD_MMC=y
+CONFIG_CMD_MTD=y
+CONFIG_CMD_PART=y
+CONFIG_CMD_USB=y
+CONFIG_CMD_WDT=y
+CONFIG_NO_NET=y
+CONFIG_EFI_PARTITION=y
+CONFIG_ENV_IS_IN_MMC=y
+CONFIG_ENV_MMC_USE_SW_PARTITION=y
+CONFIG_ENV_MMC_SW_PARTITION="Env"
+CONFIG_MICROCHIP_SGPIO=y
+CONFIG_CLK=y
+CONFIG_CLK_LAN966X=y
+CONFIG_DM_I2C=y
+CONFIG_SYS_I2C_AT91=y
+CONFIG_I2C_MUX=y
+CONFIG_I2C_MUX_GPIO=y
+# CONFIG_INPUT is not set
+CONFIG_LED=y
+CONFIG_LED_GPIO=y
+CONFIG_MISC=y
+CONFIG_MICROCHIP_FLEXCOM=y
+CONFIG_MMC_SDHCI=y
+CONFIG_MMC_SDHCI_ATMEL=y
+CONFIG_MTD=y
+CONFIG_DM_MTD=y
+CONFIG_DM_SPI_FLASH=y
+CONFIG_SPI_FLASH_SFDP_SUPPORT=y
+CONFIG_SPI_FLASH_SST=y
+CONFIG_SPI_FLASH_MTD=y
+CONFIG_PINCTRL=y
+CONFIG_PINCTRL_LAN969X=y
+CONFIG_SERIAL_SEARCH_ALL=y
+CONFIG_DEBUG_UART_ANNOUNCE=y
+CONFIG_DEBUG_UART_SKIP_INIT=y
+CONFIG_ATMEL_USART=y
+CONFIG_SPI=y
+CONFIG_DM_SPI=y
+CONFIG_ATMEL_QSPI=y
+CONFIG_SYSRESET=y
+CONFIG_SYSRESET_GPIO=y
+CONFIG_USB=y
+CONFIG_USB_XHCI_HCD=y
+CONFIG_USB_DWC3=y
+CONFIG_USB_DWC3_GENERIC=y
+CONFIG_DESIGNWARE_WATCHDOG=y
+CONFIG_WDT=y
+CONFIG_REGEX=y
-- 
2.56.1

