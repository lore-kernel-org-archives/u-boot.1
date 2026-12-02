Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31B1606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TVUT6HWb;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ouJXK/T6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A13A96081F;
	Wed,  2 Dec 2026 10:28:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ifRUqKueQwm7; Wed,  2 Dec 2026 10:28:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A15DC60838
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796207286;
	b=Bh3QKd5ivm7Lrd9taNUV+T5eOZCvEIaZlqAMS7oBJRgfZup5eQlrZ6/1kS4jHyOmbNyA
	 uB0NKiokkKkO1imqLIPEfWsWu4vWqpu0QSsdGqXDYGg0n/l1vD8ieac/EDrNBDCMkGGNU
	 86DfK5r0xjW6B5zXdDkaFbhYLsRARcTps2BDQ1tbJ1sqoFUbz6kMXpO/22AhYUgpa5zX+
	 l908/f779+kvcRq6KDcakQL8hkgV0trb1ZYU1URK76HyCDO40LpCdyyaM0PyIsxesu9Yp
	 l+3V4C5fZIZi2LzvzKoe0XS6XKpKP/B8PyA6NGVDHAz36ngxKX6YZbHI0SitnkC13OA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207286;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ij8qYnguwwUL8rLRwwNfTM1UL/4felrsKgQOfi3SfEk=;
	b=d7AyA3EQRPJi7iHr6wxWiI6zHRnshoS4XD8lrbHpQSavoOg/z6Uo3cFORd6t8CVaw4pK
	 dkcsFkLdAY49yj+rKON26bGdJaDn3uOobPenEqzMNywYCEtL3AK1/EIHY/MDXuEvz3NO7
	 qUbqzd2kEq/8m9NklF3Ca4yskLYK92aOUglSLzcbjv4k8hY3JQObsPonaXgj3n9Go4w37
	 9C2ntjiN5xpHbDzY7PEe3tVctVszABCgrgiU8EL5X7azwSnLaJgS2KEfjZK4/utGDnfnN
	 NBCwJnG4KQvzHlxluWiqvLYc6r1UGbY1IORcx+Ide1tnQ9E8bvmw4J+PR1bwolQ5QNA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796207286;
	bh=ij8qYnguwwUL8rLRwwNfTM1UL/4felrsKgQOfi3SfEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TVUT6HWbO5gj0YwFByV7Uhc/YPut4uMvlOjlt4D3BDfAb792VHtqMNI6QLK1tuMAX
	 1kIAFUTY25p3Vy8M6oh2fwTIhmcZqXXk/9KGf8YEvklCvJ3UN0CxgQanDqfCc63S78
	 W+dfwPfERucuoW/aAj9Fo4z54vaZjGDNVXc5XlRxScPwRMcJ9SpJAbtddIyfknV4ug
	 G3OaQIPwR6J0PGPX8NVtbud+IZdEvXC8W1Wqq/SJwP7mMYXXnGQAoKOL4QYd1fX98N
	 RSTWuFWL29XHzwRx2JwAHDNzNRWZBnhXRKodlHl40AzIdZyPANX12NudfpQN9rCiEL
	 yebMXGIIXFmbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A15DC60838;
	Wed,  2 Dec 2026 10:28:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 05C1531A9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E002B409EB
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lMyAnJLlreJt for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:27:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 54350409EC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=ouJXK/T6
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 54350409EC
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:57 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso157443215e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 02:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207275; x=1796812075;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ij8qYnguwwUL8rLRwwNfTM1UL/4felrsKgQOfi3SfEk=;
 b=ouJXK/T66nT9vcBOjZqsjQbofrK9qvBldtqPs/yp+5iMcq7lbk2AqOXCeZ+cgBQGll
 O+KekE3s4RjCesb3EXiWuo2uiixs+kE3gaOAGfMshrsu/+uc7KogXUD+js+PNiA1O9mU
 IwoHoteYlX/EunuB79tNfUpn+cx7Ow3gK3/IQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207275; x=1796812075;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ij8qYnguwwUL8rLRwwNfTM1UL/4felrsKgQOfi3SfEk=;
 b=s5hOunis2tTN5lehsemx2JKKPxU2wKjld/kztlZHlKMPWLrlResqsiZAs/qmPVsiiN
 v1n+6zlYywstK8SPW2e856QZarn7mAZEgCkEcTUyfEmPQ7pWWYbQRSRjAd7pKmY8pEKq
 M1Av5bCKaRMKCxbRfSRhgeU809/aih1CYhLiRfMp2cD5QkRyQOKzpf9kwkTS49cXfxVu
 /5IDJQwoUbvfuvkIj5AwL7NB6EY/STAuB+jI9ZItwPp0mfCRPL9g+hRyQCno00XuG3NF
 vesaAbi9odNph1kbTu+6wn4qABubg/19faK1ou9B6fGcNHjhknePicAuQh+lF1Go2VSJ
 PpfA==
X-Gm-Message-State: APuU4Z+v1Z30eAZTMV2xVOWaMsYdokHpc5o1R6KM3f3lpxOMN0lYdjAJ
 2S5H+kw7ZF2jVfTY2+LAmlpbceI0sruwrBgEkBPcCmrlog5etyXVytBI0wkj4Jaan2H8rxqX7SE
 7oqDl
X-Gm-Gg: AZFdTZfqOFwJS/94q9Z3iw2pKKTAuLCGWNZ05Axq33Dtwg6UOgsKdeoVWz9wZCVyHaO
 guHmbsrP4EcJ1lhUdPeT92Eei8h7sa2LRjeUAOZc3qL8nW1j2DUsUEbAx5BXf2CjGNbYa52syMz
 KdPsPa74noobBM5fKV2pQb0CD6L0YYcsIdkuM4pcyPE8FOOZ7linVCRveUzToliYCEOCvbcmBKe
 pdDm6BPto3wE1pnQdNct/5/VUkLchJzrKSIr/lv2pLWmT61HIuKggttIVF5Rvam6UQVtdvE675D
 OLP0XvekBdrgNghIrV5299EN2P4FdKFoYL6YRJHwA5ytlUfybzQk6kcRvX/tNZ5eWmMOfzle1Wu
 LK2Un34LV3uU8lFMw3ptUjCdGPWmtR7A3ZIw2aWfJJAvg+nnou2ZwUI9vFLUhCuXfcKaKZXKMFe
 EXoM2TiulAeOIUm8IVLCqk3htr4fp6kzD93qV/iV9LF6Ar19wbK6dSUr7J8I8OWXRGNQM9/hl0S
 0er/EIr+HDCgRCDCApjtJTyhMRwTb79sROP/kPiHk3vwBIPzs57Fo3M+Q+8WZetQu5+dBZU3i+p
 hPNGY18G/oUoQ5fAGIygOzlDpMReqLP41J7Ft+6GbrrheFZGyW0uX6zVTtA2tqIm49iOC2bF2dW
 y2sooti3Oiv5xgDoh4q3Y
X-Received: by 2002:a05:600c:a115:b0:4bb:a5e1:7257 with SMTP id
 5b1f17b1804b1-4bba5e19362mr357540715e9.33.1796207275258; 
 Wed, 02 Dec 2026 02:27:55 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm366823865e9.13.2026.12.02.02.27.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:27:54 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Heiko Schocher <hs@nabladev.com>, linux-amarula@amarulasolutions.com,
 Peng Fan <peng.fan@nxp.com>, simon.holesch@bshg.com,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Valeriy.Yatsenko@bshg.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>, michael@amarulasolutions.com,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 David Lechner <dlechner@baylibre.com>, Johan Jonker <jbx6244@gmail.com>,
 Julien Stephan <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v3 19/26] video: Add Synaptics R63353 panel driver
Date: Wed,  2 Dec 2026 11:26:30 +0100
Message-ID: <20261202102716.572884-20-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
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

From: Michael Trimarchi <michael@amarulasolutions.com>

The LS068B3SX02 panel is based on the Synaptics R63353 Controller.
Add a driver for it.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

Changes in v3:
- Set the pixel clock to 63.861 MHz to get a refresh rate of 60 Hz,
  as in the changes submitted for the Linux driver

 drivers/video/Kconfig            |   8 ++
 drivers/video/Makefile           |   1 +
 drivers/video/synaptics-r63353.c | 228 +++++++++++++++++++++++++++++++
 3 files changed, 237 insertions(+)
 create mode 100644 drivers/video/synaptics-r63353.c

diff --git a/drivers/video/Kconfig b/drivers/video/Kconfig
index cc21afbe8ff5..ed0abb23d751 100644
--- a/drivers/video/Kconfig
+++ b/drivers/video/Kconfig
@@ -708,6 +708,14 @@ config VIDEO_LCD_SSD2828_RESET
 	  The reset pin of SSD2828 chip. This takes a string in the format
 	  understood by 'sunxi_name_to_gpio' function, e.g. PH1 for pin 1 of port H.
 
+config VIDEO_LCD_SYNAPTICS_R63353
+	tristate "Synaptics R63353-based DSI LCD panels support"
+	select VIDEO_MIPI_DSI
+	default n
+	help
+	  Say Y if you want to enable support for panels based on the
+	  Synaptics R63353 controller.
+
 config VIDEO_LCD_TDO_TL070WSH30
 	bool "TDO TL070WSH30 DSI LCD panel support"
 	select VIDEO_MIPI_DSI
diff --git a/drivers/video/Makefile b/drivers/video/Makefile
index 6e6d1ba29cdb..2955e76bb02e 100644
--- a/drivers/video/Makefile
+++ b/drivers/video/Makefile
@@ -77,6 +77,7 @@ obj-$(CONFIG_VIDEO_LCD_SAMSUNG_LTL106HL02) += samsung-ltl106hl02.o
 obj-$(CONFIG_VIDEO_LCD_SHARP_LQ079L1SX01) += sharp-lq079l1sx01.o
 obj-$(CONFIG_VIDEO_LCD_SHARP_LQ101R1SX01) += sharp-lq101r1sx01.o
 obj-$(CONFIG_VIDEO_LCD_SSD2828) += ssd2828.o
+obj-$(CONFIG_VIDEO_LCD_SYNAPTICS_R63353) += synaptics-r63353.o
 obj-$(CONFIG_VIDEO_LCD_TDO_TL070WSH30) += tdo-tl070wsh30.o
 obj-$(CONFIG_VIDEO_LCD_SONY_L4F00430T01) += sony-l4f00430t01.o
 obj-$(CONFIG_VIDEO_LCD_SAMSUNG_S6E63M0) += samsung-s6e63m0.o
diff --git a/drivers/video/synaptics-r63353.c b/drivers/video/synaptics-r63353.c
new file mode 100644
index 000000000000..0ed46192705e
--- /dev/null
+++ b/drivers/video/synaptics-r63353.c
@@ -0,0 +1,228 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Synaptics R63353 Controller driver
+ *
+ * Copyright (C) 2020 BSH Hausgerate GmbH
+ */
+
+#include <backlight.h>
+#include <dm.h>
+#include <dm/device_compat.h>
+#include <mipi_dsi.h>
+#include <panel.h>
+#include <asm/gpio.h>
+#include <linux/delay.h>
+#include <power/regulator.h>
+
+#define R63353_INSTR(...) { \
+		.len = ARRAY_SIZE(((u8[]) {__VA_ARGS__})), \
+		.data = (const u8 *)&(const u8 []){__VA_ARGS__} \
+	}
+
+struct r63353_instr {
+	size_t len;
+	const u8 * const data;
+};
+
+static const struct r63353_instr init_sequence[] = {
+	R63353_INSTR(0x51, 0xff),
+	R63353_INSTR(0x53, 0x0c),
+	R63353_INSTR(0x55, 0x00),
+	R63353_INSTR(0x84, 0x00),
+	R63353_INSTR(0x29),
+	R63353_INSTR(0x11),
+};
+
+struct r63353_panel_priv {
+	struct udevice *dvdd;
+	struct udevice *avdd;
+	struct udevice *backlight;
+	struct gpio_desc reset_gpio;
+};
+
+static const struct display_timing default_timing = {
+	.pixelclock.typ		= 63861000,
+	.hactive.typ		= 640,
+	.hfront_porch.typ	= 35,
+	.hsync_len.typ		= 2,
+	.hback_porch.typ	= 150,
+	.vactive.typ		= 1280,
+	.vfront_porch.typ	= 2,
+	.vsync_len.typ		= 4,
+	.vback_porch.typ	= 1,
+	.flags = DISPLAY_FLAGS_DE_LOW,
+};
+
+static int r63353_panel_enable_backlight(struct udevice *dev)
+{
+	struct r63353_panel_priv *priv = dev_get_priv(dev);
+	struct mipi_dsi_panel_plat *plat = dev_get_plat(dev);
+	struct mipi_dsi_device *dsi = plat->device;
+	int i, ret;
+
+	ret = mipi_dsi_attach(dsi);
+	if (ret < 0)
+		return ret;
+
+	ret = mipi_dsi_dcs_soft_reset(dsi);
+	if (ret < 0) {
+		dev_err(dev, "Failed to do Software Reset (%d)\n", ret);
+		goto fail;
+	}
+
+	mdelay(20);
+
+	ret = mipi_dsi_dcs_enter_sleep_mode(dsi);
+	if (ret < 0) {
+		dev_err(dev, "Failed to enter sleep mode (%d)\n", ret);
+		goto fail;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(init_sequence); i++) {
+		const struct r63353_instr *instr = &init_sequence[i];
+
+		ret = mipi_dsi_dcs_write_buffer(dsi, instr->data, instr->len);
+		if (ret < 0)
+			goto fail;
+	}
+
+	mdelay(120);
+
+	ret = mipi_dsi_dcs_exit_sleep_mode(dsi);
+	if (ret < 0) {
+		dev_err(dev, "Failed to exit sleep mode (%d)\n", ret);
+		goto fail;
+	}
+
+	mdelay(10);
+
+	/* This call starts sending the data on the display (LINUX LOGO) */
+	ret = mipi_dsi_dcs_set_display_on(dsi);
+	if (ret < 0) {
+		dev_err(dev, "Failed to set display ON (%d)\n", ret);
+		goto fail;
+	}
+
+	ret = backlight_enable(priv->backlight);
+	if (ret)
+		return ret;
+
+	return 0;
+
+fail:
+	dm_gpio_set_value(&priv->reset_gpio, 0);
+
+	return ret;
+}
+
+static int r63353_panel_get_display_timing(struct udevice *dev,
+					   struct display_timing *timing)
+{
+	struct mipi_dsi_panel_plat *plat = dev_get_plat(dev);
+	struct mipi_dsi_device *device = plat->device;
+
+	memcpy(timing, &default_timing, sizeof(*timing));
+
+	/* fill characteristics of DSI data link */
+	if (device) {
+		device->lanes = plat->lanes;
+		device->format = plat->format;
+		device->mode_flags = plat->mode_flags;
+	}
+
+	return 0;
+}
+
+static int r63353_panel_of_to_plat(struct udevice *dev)
+{
+	struct r63353_panel_priv *priv = dev_get_priv(dev);
+	int ret;
+
+	ret = device_get_supply_regulator(dev, "dvdd-supply", &priv->dvdd);
+	if (ret) {
+		dev_err(dev, "failed to get power dvdd supply\n");
+		return ret;
+	}
+
+	ret = device_get_supply_regulator(dev, "avdd-supply", &priv->avdd);
+	if (ret) {
+		dev_err(dev, "failed to get power avdd supply\n");
+		return ret;
+	}
+
+	ret = gpio_request_by_name(dev, "reset-gpios", 0, &priv->reset_gpio,
+				   GPIOD_IS_OUT);
+	if (ret) {
+		dev_err(dev, "failed to get RESET GPIO\n");
+		return ret;
+	}
+
+	return 0;
+}
+
+static int r63353_panel_probe(struct udevice *dev)
+{
+	struct r63353_panel_priv *priv = dev_get_priv(dev);
+	struct mipi_dsi_panel_plat *plat = dev_get_plat(dev);
+	int ret;
+
+	ret = regulator_set_enable(priv->avdd, true);
+	if (ret) {
+		dev_err(dev, "Failed to enable avdd regulator (%d)\n", ret);
+		return ret;
+	}
+
+	mdelay(25);
+
+	ret = regulator_set_enable(priv->dvdd, true);
+	if (ret) {
+		dev_err(dev, "Failed to enable dvdd regulator (%d)\n", ret);
+		regulator_set_enable(priv->avdd, false);
+		return ret;
+	}
+
+	dm_gpio_set_value(&priv->reset_gpio, 0);
+	mdelay(10);
+	dm_gpio_set_value(&priv->reset_gpio, 1);
+	mdelay(120);
+
+	/* fill characteristics of DSI data link */
+	plat->lanes = 2;
+	plat->format = MIPI_DSI_FMT_RGB888;
+	plat->mode_flags = MIPI_DSI_MODE_VIDEO_HSE | MIPI_DSI_MODE_VIDEO |
+		MIPI_DSI_CLOCK_NON_CONTINUOUS | MIPI_DSI_MODE_LPM |
+		MIPI_DSI_MODE_VIDEO_SYNC_PULSE | MIPI_DSI_MODE_EOT_PACKET;
+
+	ret = uclass_get_device_by_phandle(UCLASS_PANEL_BACKLIGHT, dev,
+					   "backlight", &priv->backlight);
+	if (ret) {
+		dev_err(dev, "%s: Warning: cannot get backlight: ret=%d\n",
+			__func__, ret);
+		if (ret != -ENOENT)
+			return ret;
+	}
+
+	return 0;
+}
+
+static const struct panel_ops r63353_panel_ops = {
+	.enable_backlight = r63353_panel_enable_backlight,
+	.get_display_timing = r63353_panel_get_display_timing,
+};
+
+static const struct udevice_id r63353_panel_ids[] = {
+	{ .compatible = "syna,r63353" },
+	{ .compatible = "sharp,ls068b3sx02" },
+	{ } /* sentinel */
+};
+
+U_BOOT_DRIVER(r63353_panel) = {
+	.name = "r63353_panel",
+	.id = UCLASS_PANEL,
+	.of_match = r63353_panel_ids,
+	.ops = &r63353_panel_ops,
+	.of_to_plat = r63353_panel_of_to_plat,
+	.probe = r63353_panel_probe,
+	.plat_auto = sizeof(struct mipi_dsi_panel_plat),
+	.priv_auto = sizeof(struct r63353_panel_priv),
+};
-- 
2.43.0

