Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4407D606A31F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xZpT18kp;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=F7AJcly9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 20D836075D;
	Mon,  7 Dec 2026 16:55:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GjnPx7v_P4OX; Mon,  7 Dec 2026 16:55:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 16C186074D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662528;
	b=RFt2yL7LNdYNMBNA9kHBaK43/CAtdndEzFbk6IwBc0kfOlOFWSaAEaEZ8FdAl4IEOvlO
	 G7CQiSlxax9cNal6wEwvGXkgkKW/52TRoYhLnEvrjXEPWqmflU3ilyLOzJUgbgjYULzU8
	 gFoUD7daD3kQ86eYhy4RYBNTnrAJLbDlZoMKIrTksCgcjlFwMlOmixMG9177ZYtIOh4ev
	 d54/lX9OTOxGQZzkGBwJQz2C2bMaOp/vY1fHONL9pWBsDtHl8tYcCfAGh+6MVKcLNeFmw
	 adrWZF7DuhO3j6+tHOoxTlCvAUGeKoFYkdmUnC28omDQD9aMzEcREpz/FM5GlAaSgRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662528;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xPPvQSC5JA9c4I5IeygUXNv/QVuiNILOP4fzmvf0PBA=;
	b=AOznMUUuLpeZsUTFnvknIwMI5ttOxqdTRjwA90ElQTtzwgkfHew56X5jrZXikA5mBbxu
	 59sY1bXHMm333cLd5nMFqeBaP/aYLT5XBkQf0l6zIYaA06JPdvuMcIRbmKkADZSTrGh1S
	 FP3U1AbIOYHNVuGcqqUkLLajFgFDRlmdK+w0akk+Ris/DcBlkIN72ZF73FAtYVa2Z/oad
	 M9giyPAD04E3rH3RtL+NE79O4N28vFBKXuJMJQ/DCpXAvxv9+a0ty7W37FbaDThVejq2j
	 8UIHeQ+6qgDLx0r4NydALSnPsiG74Frqbsx4KwkaF7fHzfdBNwoQo+ZwxgEzRSqzbqQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=F7AJcly9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662528;
	bh=xPPvQSC5JA9c4I5IeygUXNv/QVuiNILOP4fzmvf0PBA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xZpT18kp/qbk6APcYxi7YSYqEDhQ0jFAZMMpiuWrzWVKkTycxsZ0ctelD71a/XnuH
	 1viwwpZy0atzJzKa8qToskJh1ouejA1kBIcWQGbqAWHTSF1TMwap+jQWr39b8VTEDK
	 1CspPQiXHiHipJ0SJYFqjzkhaoRi4K+zUhgU7SiRkcuVIqvFi8dXq+FfPqU4WmS0rl
	 AxT1cGMjfzlhVqjFdgFcNWOj8wphuIEIcvJe3ZHIgkmlTp41vrEVwmyC2JRSc7G71t
	 /afnzqSYs4nD8Gcp4B3/sdXqcqYHcySbPxS4u9nhBSvAcHMUVBFVu9YRguMm84orJf
	 XlMsxREGALTpg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16C186074D;
	Mon,  7 Dec 2026 16:55:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E4D26B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C986760715
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JjEc0JpDrJ7d for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7F3516074E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=F7AJcly9
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7F3516074E
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:22 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so28260855e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662520; x=1797267320;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xPPvQSC5JA9c4I5IeygUXNv/QVuiNILOP4fzmvf0PBA=;
 b=F7AJcly9JUmw+rZGfdaMtKfZbkpO1N0UvxtWifjHXJIZ2aUtdvkquzhleZYDtY/Eoi
 kLjkX75TfKgBFUkemdDCIO9yr49mkAo06JEvZj3+kbsmaa8WiPv2+MHq1Y049OngEoPu
 eFujFYItIV7opCxrm6Dh8kY7xufOs2eyXTCq4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662520; x=1797267320;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xPPvQSC5JA9c4I5IeygUXNv/QVuiNILOP4fzmvf0PBA=;
 b=HSruyjdUhe83FazUOPlZ6BhLZuR+YHbZ7MkNkhMfRTcKrq8fUqpFuE695MQdSnm97a
 n5iaCPYSxw7CucxDGN0GHxyv1ECFaCiAHN8Q6lFEw9JT8sYjR43ZM/kQk/4HOqb22Npi
 xyZ12+SkjxOutnbnDUID4FX8jkwFg7WVoP1ZYVpkI4C8npc5gdZL4aNRanMcrE/1NRKF
 7Yqe4UhwQiG8qYPjIbo3HqKHCW9bm2ZlAJnz6NfZXMW/yglRRnicGYMgs/JDvBYgP0D0
 P7OX/aS0BWWqz9HODT2EIf8kxy9L/sMTELMoG22QETt0ogr2kKyAeJfOqC/PhVjyrsR4
 lLjQ==
X-Gm-Message-State: APuU4Z/94LE/pkFJiqjOp0LuzyiRN7etRzFkcoKFHMICdns77495VQKQ
 A21jizUnDc3+0NASpzPKYXqeLHD+plww6RxPG57cj55w9jw+++XuFwmIt9+I/33IHe/c6J3AysI
 PBmgx
X-Gm-Gg: AZFdTZejs3VG8Kk/eZ2NBkBhbBwhH0Pd3gUovOFxGpJtojFlCfLBpMlBjnoarJauECR
 M35iCt6RpfylYkt4XvVBX4niEYzC5l5LCDIPxjaNgRp7aN+LV8cMmMsKd7JfSpjZOigfZcTmOEJ
 t657sHcq5H1sf67blHhfKYpbtz+X/a0KJno+akfRPIlNktJlwoQ1IM79ByS/PPosOD3RgyHNi3s
 wRYmfH50cT7GeT60h3Z49h6apAgXvBmXv4/jlVj++eupHQ5yALeSBETnNijCDGmv1KrGHWD1Fwu
 dup9hLMRrJgjiaq3lvPChF0JcsBn06y0LWBYiqFOsSeWUybjWUOwIeBeykICBwpjTGyu+KEm/Wm
 e1vIam48mJvgvSPY/H7xFytQh61M4AoW4kW+Y780MIbi0pmmMsCF+lKmmqrqSuZvyW024YZ/hfj
 Ij3CyzUOVaqPBTCf1ydzbKxmo4/0mRPZ6X7+v1+wKkm84E8nL8/qxkMfYKQFy55TJeU5S5uhqk2
 7n0oONUV6aJTDho5xlsRcEZ0AQdgB6a3j2fJBnfY2Y+je+QSqjwd+NdRmVa4xUddBzEM6pzbhy3
 qI/pK/54JibDUBU7ir9xlrBRizryxGn0Gy1C+3VFCjGqtnGgzks+sqFKtJCixrpAsUlDoojbRbo
 bpoF5CGw7XwrkYc4Kgj/r8Xe/GhmIpgF3Srv1lFl7UnC8JfGOKkMfZBuT/sQgKbZ4jckNd2jOwE
 9yq+gSoZLrlfXHzbEr5ae1VixqjI8=
X-Received: by 2002:a05:600c:4f4d:b0:4a5:e6fd:65e5 with SMTP id
 5b1f17b1804b1-4bbeb8f5d66mr263335315e9.31.1796662520408; 
 Mon, 07 Dec 2026 08:55:20 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dbf82ff3adsm4717316f8f.19.2026.12.07.08.55.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:20 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, Fabio Estevam <festevam@gmail.com>,
 linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 David Lechner <dlechner@baylibre.com>, Johan Jonker <jbx6244@gmail.com>,
 Julien Stephan <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 09/12] video: Add Synaptics R63353 panel driver
Date: Mon,  7 Dec 2026 17:54:56 +0100
Message-ID: <20261207165503.1402830-10-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165503.1402830-1-dario.binacchi@amarulasolutions.com>
References: <20261207165503.1402830-1-dario.binacchi@amarulasolutions.com>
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

From: Michael Trimarchi <michael@amarulasolutions.com>

The LS068B3SX02 panel is based on the Synaptics R63353 Controller.
Add a driver for it.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

Changes in v4:
- Use the reset delays of the Linux driver
- Drop the redundant exit sleep mode command from the init sequence
- Change the Kconfig option from tristate to bool

Changes in v3:
- Set the pixel clock to 63.861 MHz to get a refresh rate of 60 Hz,
  as in the changes submitted for the Linux driver

 drivers/video/Kconfig            |   7 +
 drivers/video/Makefile           |   1 +
 drivers/video/synaptics-r63353.c | 226 +++++++++++++++++++++++++++++++
 3 files changed, 234 insertions(+)
 create mode 100644 drivers/video/synaptics-r63353.c

diff --git a/drivers/video/Kconfig b/drivers/video/Kconfig
index cc21afbe8ff5..73a6611cb5b2 100644
--- a/drivers/video/Kconfig
+++ b/drivers/video/Kconfig
@@ -708,6 +708,13 @@ config VIDEO_LCD_SSD2828_RESET
 	  The reset pin of SSD2828 chip. This takes a string in the format
 	  understood by 'sunxi_name_to_gpio' function, e.g. PH1 for pin 1 of port H.
 
+config VIDEO_LCD_SYNAPTICS_R63353
+	bool "Synaptics R63353-based DSI LCD panels support"
+	select VIDEO_MIPI_DSI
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
index 000000000000..619949de3ecd
--- /dev/null
+++ b/drivers/video/synaptics-r63353.c
@@ -0,0 +1,226 @@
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
+	mdelay(300);
+	dm_gpio_set_value(&priv->reset_gpio, 1);
+	mdelay(25);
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

