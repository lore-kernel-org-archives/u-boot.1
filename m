Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F538606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 12:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=T8PeVfPW;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Y2UINpM3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3365D80C86;
	Sun, 29 Nov 2026 12:20:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JhHPkfZva39l; Sun, 29 Nov 2026 12:20:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 55EAA80BC0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795954835;
	b=jX9dJsUTUYiOiEmJBLoPkMiZ6vGYZdi2oX+qXe9h3WRLkpYID5YeC4kpceYVGEU5HjvM
	 ONDxjHKyhVtdduFAAtRqPJEcswkhVnM54DdyhkBjKLnIicWf/KRmilEyuRIgMWeLnqX0z
	 2mFkHtZodRG0tuJ+lBRpmgUdBTwCeQIxLI+nj7R8sQgHbmis23Dh8gVc2bMj6P5pfKcv3
	 rNgBDuzKlfW7hODM5HblTlpiSK2Fa10vFSEXWHrqnsProw08jBjnlxPa9N9TLRoN19vMl
	 gAp6R2jur3ZkUByEiwnYGU4Bfeb1Go5fB8JK16lwhRBscmpLGDBco8Q46uso9axzSNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795954835;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WPH+dTbFjeZj4zucypgM7DT3YoU7OTone16i7oPhM3g=;
	b=HwSCkOCulnkgUQGQwHPXLK9MgVk3xZkKYN2hSTblk0RyFix9dr5q00FIzKSvv1eVxtii
	 CBYU65ns8AuRhoq8+OGrQjjCG/huUrW9ElwsZltZayk7cYm3m5lATd6ojQ19pvX89ke8u
	 NJaNkp8gSp/KybwpcVeavHw2wRHoQVBvLHrA8OB/6dztCc9gSmDb6rLELgyHM5yBMZEdM
	 XjEboE93Qodc/PAOPQ6dVyTjQC5vJHPhWw+B/8i3i4lGvqc62lKlNjp5OQgii/aOD5+Bl
	 ao62lNKjs+eA7ku9iJ+lwz5yjRbw/bohvoDnkT6A0BSSRBM9kiuBX9ksUNS1kBiKDOg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Y2UINpM3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795954835;
	bh=WPH+dTbFjeZj4zucypgM7DT3YoU7OTone16i7oPhM3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T8PeVfPWhbeEPAqJ0Bd4g5/FLfVT1ZgeenIZyr3zFNdLW3aErxo1nVlB+N2PoLo4R
	 ff+l3gKkje7k8B1jjr7PLp2ZE8AebFAMbAWawvnzuFfrF2dHfkHZca0yK92kxJA3rn
	 503jvyLhQP0NimNJgV3GlNrKD1ex68f6hvtodbRJDdPg8IZxMLYrWiCWd9xHhaGuBk
	 ornSO+8jovHbq8DL0hun1ptJDYf0zrQgbRdA0DIrdQQrA02Oo+my1md4X5/C5ZQc4b
	 C7pipA2FdZKbYbaq2+/MSWuBVMusFXCj9oOP8baLGMHKPEJv/JrXWwWl5SDeTY0LBp
	 us7CGzw7K497Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 55EAA80BC0;
	Sun, 29 Nov 2026 12:20:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5820043
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:20:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3C5CC80B08
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:20:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AfEERxWax1Yc for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 12:20:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1B84D80C3F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=Y2UINpM3
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1B84D80C3F
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:20:29 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4a2153c8525so76942755e9.3
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 04:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1795954828; x=1796559628;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WPH+dTbFjeZj4zucypgM7DT3YoU7OTone16i7oPhM3g=;
 b=Y2UINpM3VzSKuUB0Rr3LS7nMQhy6YjjYZN4nD+JziwG4WeKbOOMpcdMSp/x9GON+c4
 xKp201AFiXULexUHnPBo5UgzN4A8FlQW2Q7BwR9uXBk+k7IUFNL+opo+ybIkzOxDFTW3
 3CqKj2XCU9x567A4GoDBkUISG+uW6B7bM0lYY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795954828; x=1796559628;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WPH+dTbFjeZj4zucypgM7DT3YoU7OTone16i7oPhM3g=;
 b=S1Rpg479aNrqbUS6vEYnmwXWcloaMMujf2KAp9gWE+qm7JYUBttkBfw4uVzls8ImNy
 QrjJeWPaFt4nuLiTEcCL8L6Rr9x2MNvLLGTqDAXwdOjFi+Pq04smfbxl8IQf8XaWmhXO
 t7vnctAIjCCmZLj+KGDlrwnze8gqq5jMviEoT2L6sU53LiTsAdhk0rfSrVFutOEI+7b0
 mvkkPdfJO+EylYK8QB+XQfjXyFFLjfS5Q8OZfokMll7XX1/88yFKUIk5Edj+k0WniAk2
 ljy7rlUL5VEEP1KbTg6k0EIaAOjVtRVV8mPbbEyWtIoZ6bHajQkIAVZa/yNd2D4qAQ5T
 f4Og==
X-Forwarded-Encrypted: i=1;
 AL+hErGRvjBjlgtFt2FGmrrUjSmgkY4uurFeTFb5iq6LV98FYLH+oC4OUjyS4XTTN+Q1vPhFG97uubI=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/ZZ/45MZsZnKF7BqKI1br+yRVqKvVUC1ZTQNBcY8gNy2kPJDQy
 3Gk5S+7IZuWsPXXbhb9eyxD3oS0/m19I7M9LeR/g2gbUZyjDClnOKsMnZt2yh5AXDj1EQrgT7RE
 R+Nt3
X-Gm-Gg: AZFdTZf9uStsOP0MpE+AmrGV2yo4zvvOxDlzrN37IiQq01DUVu04qmfNJ8acEwNlS4A
 INJkhBT9zuz6tUpp+b1SqvBb8A4KhIekjX9FejQrzispmivcwzXK7QKkjD3grKi9RoofS8vsqDi
 S1R3dXrIPm6oumaGN2VtO+wcX0hfqaZTePs4J0A1d5TAwUx3WqQ3f61yRIkpma8cFZpRc+anKoP
 tPngwYoMn87pFAWTVd/hKCEqTmJuZt4S7iAxb7zRlVKlbj09XuvPCvbUjxrn6g/1NjNjsWwZZ9d
 SimGPfRyRPUcjKh5H69LbdG+s7a0puciUioLYdV49YbImJS5NhlfFG26COBzhcjCVcQgftpw7GM
 RPc8iTY54gwVuDr4N74dU0kSrfBW3S9TXyl5VOnCjdQZLQEskv1FDbwOiCRTBtAMkjD3hY/FUlU
 FHcRKVWDNW8GerytigeF5bZ5H/PXN0MaqAXVa2GbI29xP81kDOEMisW2G+Gv7DkP5WYhunnoyfu
 doPo+TKoPM/zSAoOVCqu3/aiHhHwmokQU/bfTR8INWMw+SZkb5cfTxUem8Ei+fVQvOavx2iWMRX
 R8I9H6AHY7pm+QrLCI9JOphfwvkYqDpC8k9W68IL+JErhUx91JIcwZ8CQvAcrC/EqDiIaajzYlR
 CHMuGDd7GC89DcZ1pDJqW4niuYUwRn5qLe0nDd2MZptqLOjmxloQzBH1NW+g5xPBQ/GfW/QynS5
 Dk6lKFBIcb5qMqaBw8W6u+0ayibA==
X-Received: by 2002:a05:600c:46d0:b0:4bb:8711:fee8 with SMTP id
 5b1f17b1804b1-4bb8881894amr610002215e9.20.1795954827940; 
 Sun, 29 Nov 2026 04:20:27 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fe48sm53213586f8f.23.2026.11.29.04.20.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 04:20:26 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Fabio Estevam <festevam@gmail.com>,
	Stefano Babic <sbabic@nabladev.com>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Manoj Sai <abbaraju.manojsai@amarulasolutions.com>,
 Matteo Lisi <matteo.lisi@engicam.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Subject: [PATCH next 4/4] board: engicam: imx8mp: support i.Core MX8M Plus FE
 C.TOUCH 2.0 board
Date: Sun, 29 Nov 2026 13:19:41 +0100
Message-ID: <20261129122015.2496161-5-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129122015.2496161-1-dario.binacchi@amarulasolutions.com>
References: <20261129122015.2496161-1-dario.binacchi@amarulasolutions.com>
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

Add support for the Engicam i.Core MX8M Plus Fast Ethernet C.TOUCH 2.0
board, based on the i.Core MX8M Plus Fast Ethernet SoM with 1GB of
LPDDR4.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 .../imx8mp-icore-mx8mp-fe-ctouch2-u-boot.dtsi | 125 ++++++++++++++++++
 board/engicam/imx8mp/MAINTAINERS              |   8 ++
 .../imx8mp-icore-mx8mp-fe-ctouch2_defconfig   | 106 +++++++++++++++
 3 files changed, 239 insertions(+)
 create mode 100644 arch/arm/dts/imx8mp-icore-mx8mp-fe-ctouch2-u-boot.dtsi
 create mode 100644 configs/imx8mp-icore-mx8mp-fe-ctouch2_defconfig

diff --git a/arch/arm/dts/imx8mp-icore-mx8mp-fe-ctouch2-u-boot.dtsi b/arch/arm/dts/imx8mp-icore-mx8mp-fe-ctouch2-u-boot.dtsi
new file mode 100644
index 000000000000..4c5b4ceb16c0
--- /dev/null
+++ b/arch/arm/dts/imx8mp-icore-mx8mp-fe-ctouch2-u-boot.dtsi
@@ -0,0 +1,125 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright 2019 NXP
+ * Copyright (C) 2026 Amarula Solutions, Dario Binacchi <dario.binacchi@amarulasolutions.com>
+ */
+
+#include "imx8mp-u-boot.dtsi"
+
+/ {
+	wdt-reboot {
+		compatible = "wdt-reboot";
+		wdt = <&wdog1>;
+		bootph-pre-ram;
+	};
+};
+
+&reg_usdhc2_vmmc {
+	bootph-pre-ram;
+	u-boot,off-on-delay-us = <20000>;
+};
+
+&pca9450 {
+	bootph-all;
+};
+
+&pinctrl_i2c1 {
+	bootph-all;
+};
+
+&pinctrl_pmic {
+	bootph-all;
+};
+
+&pinctrl_uart2 {
+	bootph-pre-ram;
+};
+
+&pinctrl_usdhc2_gpio {
+	bootph-pre-ram;
+};
+
+&pinctrl_usdhc2 {
+	bootph-pre-ram;
+};
+
+&pinctrl_usdhc3 {
+	bootph-pre-ram;
+};
+
+&pinctrl_wdog {
+	bootph-pre-ram;
+};
+
+&gpio1 {
+	bootph-pre-ram;
+};
+
+&gpio2 {
+	bootph-pre-ram;
+};
+
+&gpio3 {
+	bootph-pre-ram;
+};
+
+&gpio4 {
+	bootph-pre-ram;
+};
+
+&gpio5 {
+	bootph-pre-ram;
+};
+
+&uart2 {
+	bootph-pre-ram;
+};
+
+&i2c1 {
+	bootph-all;
+};
+
+&i2c2 {
+	bootph-pre-ram;
+};
+
+&i2c3 {
+	bootph-pre-ram;
+};
+
+&i2c4 {
+	bootph-pre-ram;
+};
+
+&i2c5 {
+	bootph-pre-ram;
+};
+
+&i2c6 {
+	bootph-pre-ram;
+};
+
+&usdhc1 {
+	bootph-pre-ram;
+};
+
+&usdhc2 {
+	bootph-pre-ram;
+	sd-uhs-sdr104;
+	sd-uhs-ddr50;
+	no-1-8-v;
+};
+
+&usdhc3 {
+	bootph-pre-ram;
+	mmc-hs400-1_8v;
+	mmc-hs400-enhanced-strobe;
+};
+
+&wdog1 {
+	bootph-pre-ram;
+};
+
+&{/soc@0/bus@30800000/i2c@30a20000/pmic@25/regulators} {
+	bootph-all;
+};
diff --git a/board/engicam/imx8mp/MAINTAINERS b/board/engicam/imx8mp/MAINTAINERS
index c86f9bc9154f..39cdd4c364dd 100644
--- a/board/engicam/imx8mp/MAINTAINERS
+++ b/board/engicam/imx8mp/MAINTAINERS
@@ -6,3 +6,11 @@ F:	board/engicam/imx8mp
 F:	board/engicam/common
 F:	include/configs/imx8mp_icore_mx8mp.h
 F:	configs/imx8mp-icore-mx8mp-edimm2.2_defconfig
+
+i.Core-MX8M-Plus-FE-CTOUCH2.0
+M:	Dario Binacchi <dario.binacchi@amarulasolutions.com>
+S:	Maintained
+F:	arch/arm/dts/imx8mp-icore-mx8mp-ctouch2.dtsi
+F:	arch/arm/dts/imx8mp-icore-mx8mp-fe*
+F:	arch/arm/dts/imx8mp-icore-mx8mp.dtsi
+F:	configs/imx8mp-icore-mx8mp-fe-ctouch2_defconfig
diff --git a/configs/imx8mp-icore-mx8mp-fe-ctouch2_defconfig b/configs/imx8mp-icore-mx8mp-fe-ctouch2_defconfig
new file mode 100644
index 000000000000..c291ef83bd0f
--- /dev/null
+++ b/configs/imx8mp-icore-mx8mp-fe-ctouch2_defconfig
@@ -0,0 +1,106 @@
+CONFIG_ARM=y
+CONFIG_ARCH_IMX8M=y
+CONFIG_TEXT_BASE=0x40200000
+CONFIG_SYS_MALLOC_LEN=0x2000000
+CONFIG_SPL_GPIO=y
+CONFIG_SPL_LIBCOMMON_SUPPORT=y
+CONFIG_ENV_SIZE=0x1000
+CONFIG_ENV_OFFSET=0x400000
+CONFIG_DM_GPIO=y
+CONFIG_DEFAULT_DEVICE_TREE="imx8mp-icore-mx8mp-fe-ctouch2"
+CONFIG_TARGET_IMX8MP_ICORE_MX8MP=y
+CONFIG_IMX8MP_ICORE_MX8MP_1GB_LPDDR4=y
+CONFIG_SYS_MONITOR_LEN=524288
+CONFIG_SPL_MMC=y
+CONFIG_SPL_SERIAL=y
+CONFIG_SPL_DRIVERS_MISC=y
+CONFIG_SPL_STACK=0x960000
+CONFIG_SPL_TEXT_BASE=0x920000
+CONFIG_SPL_HAS_BSS_LINKER_SECTION=y
+CONFIG_SPL_BSS_START_ADDR=0x98fc00
+CONFIG_SPL_BSS_MAX_SIZE=0x400
+CONFIG_SYS_BOOTM_LEN=0x2000000
+CONFIG_SYS_LOAD_ADDR=0x40480000
+# CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
+CONFIG_SPL_HAVE_INIT_STACK=y
+CONFIG_SPL=y
+CONFIG_SPL_IMX_ROMAPI_LOADADDR=0x48000000
+CONFIG_FIT=y
+CONFIG_FIT_EXTERNAL_OFFSET=0x3000
+CONFIG_SPL_LOAD_FIT=y
+CONFIG_DISTRO_DEFAULTS=y
+CONFIG_OF_SYSTEM_SETUP=y
+CONFIG_DEFAULT_FDT_FILE="imx8mp-icore-mx8mp-fe-ctouch2.dtb"
+CONFIG_SYS_CBSIZE=2048
+CONFIG_SYS_PBSIZE=2074
+CONFIG_BOARD_LATE_INIT=y
+CONFIG_SPL_MAX_SIZE=0x26000
+CONFIG_SPL_BOARD_INIT=y
+CONFIG_SPL_BOOTROM_SUPPORT=y
+CONFIG_SPL_SYS_MALLOC_SIMPLE=y
+CONFIG_SPL_SYS_MALLOC=y
+CONFIG_SPL_HAS_CUSTOM_MALLOC_START=y
+CONFIG_SPL_CUSTOM_SYS_MALLOC_ADDR=0x42200000
+CONFIG_SPL_SYS_MALLOC_SIZE=0x80000
+CONFIG_SPL_SYS_MMCSD_RAW_MODE=y
+CONFIG_SYS_MMCSD_RAW_MODE_U_BOOT_SECTOR=0x300
+CONFIG_SPL_I2C=y
+CONFIG_SPL_POWER=y
+CONFIG_SPL_WATCHDOG=y
+CONFIG_SYS_PROMPT="u-boot=> "
+# CONFIG_CMD_EXPORTENV is not set
+# CONFIG_CMD_IMPORTENV is not set
+# CONFIG_CMD_CRC32 is not set
+CONFIG_CMD_CLK=y
+CONFIG_CMD_FUSE=y
+CONFIG_CMD_GPIO=y
+CONFIG_CMD_I2C=y
+CONFIG_CMD_MMC=y
+CONFIG_CMD_CACHE=y
+CONFIG_CMD_REGULATOR=y
+CONFIG_CMD_EXT4_WRITE=y
+CONFIG_OF_CONTROL=y
+CONFIG_SPL_OF_CONTROL=y
+# CONFIG_OF_UPSTREAM is not set
+CONFIG_ENV_OVERWRITE=y
+CONFIG_ENV_IS_IN_MMC=y
+CONFIG_ENV_RELOC_GD_ENV_ADDR=y
+CONFIG_ENV_MMC_DEVICE_INDEX=1
+CONFIG_ENV_VARS_UBOOT_RUNTIME_CONFIG=y
+CONFIG_USE_ETHPRIME=y
+CONFIG_ETHPRIME="eth1"
+CONFIG_NET_RANDOM_ETHADDR=y
+CONFIG_SPL_DM=y
+CONFIG_CLK_COMPOSITE_CCF=y
+CONFIG_CLK_IMX8MP=y
+CONFIG_MXC_GPIO=y
+CONFIG_DM_PCA953X=y
+CONFIG_DM_I2C=y
+CONFIG_SUPPORT_EMMC_BOOT=y
+CONFIG_MMC_IO_VOLTAGE=y
+CONFIG_MMC_UHS_SUPPORT=y
+CONFIG_MMC_HS400_ES_SUPPORT=y
+CONFIG_MMC_HS400_SUPPORT=y
+CONFIG_FSL_USDHC=y
+CONFIG_DWC_ETH_QOS=y
+CONFIG_DWC_ETH_QOS_IMX=y
+CONFIG_MII=y
+CONFIG_PHY_ANEG_TIMEOUT=20000
+CONFIG_PHY_SMSC=y
+CONFIG_PINCTRL=y
+CONFIG_SPL_PINCTRL=y
+CONFIG_PINCTRL_IMX8M=y
+CONFIG_DM_PMIC=y
+CONFIG_DM_PMIC_PCA9450=y
+CONFIG_SPL_DM_PMIC_PCA9450=y
+CONFIG_DM_REGULATOR=y
+CONFIG_DM_REGULATOR_PCA9450=y
+CONFIG_DM_REGULATOR_FIXED=y
+CONFIG_DM_REGULATOR_GPIO=y
+CONFIG_DM_SERIAL=y
+CONFIG_MXC_UART=y
+CONFIG_SYSRESET=y
+CONFIG_SPL_SYSRESET=y
+CONFIG_SYSRESET_PSCI=y
+CONFIG_SYSRESET_WATCHDOG=y
+CONFIG_IMX_WATCHDOG=y
-- 
2.43.0

