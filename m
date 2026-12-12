Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EFF606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XTY21bb+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IivflNdv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D387981F8A;
	Sat, 12 Dec 2026 07:03:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8VrlguAXR7ex; Sat, 12 Dec 2026 07:03:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 634F881F82
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058982;
	b=HBcSD5Ki5PD3/9DY0WVRlgciincO5K+vGl6rpC7CXGwkdpk9D1UHRC1iYbLStYm51M14
	 yQ22pijJZgH6PbMVgq7RnLCzbQXi/3l/MTLXZoAKx7GKDxaRE2D1slld5fCQdr9FwuO22
	 aolfizXWKw/kOF1qfVC5EZ3Ti9fJ6Fz2iw+75+icjSnd8MpO1xMV20HMnssUSKknWbvTw
	 unTjjNP6NLdPgonVaSQEBJiBJXpNEobPm1+ZNxohyzZpcvf08gRziyXTos/ncPGSzE737
	 axayimIBRYjB1eQO1WgrfFaPklVinBnNLv0ESoJl4gV8fKhmN287bCkWtYDFJWx8ASQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058982;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=L+bFyrLoFEVao0zKf5wTFulPP2SqtY+uWy6gRcFSOMw=;
	b=TKE1sYa2P6ua10itWkfolIdmIgKV1vpeQhvHuhdoywp/xvdb3IS2dzvd0/vxjQRPg8xV
	 CVGujYBt2cK+l3/HPHnGDa+I7+ygA3JW5RqFRkfnjYkCxS41OU4c+XfRzISK8GJK/Rs5M
	 Qw5910VvuXSwY5ccpPQFidv4M/qPU1X0lulQ1nzUEtrO9BciPz7zvUpWXEIkVLhi0qbnE
	 1nZ/iwiGUlBq2v0HdC872olowFWomDHTKn6rYrFjHZxrAzcM35JdJE/qzFvqkgKJRhKMU
	 eeGooRiXD8z5f/EFh3TnmNZu45R+VyorEKyewiMhBAY03ecvBGzzWY+OCzGXxLoSyWw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058982;
	bh=L+bFyrLoFEVao0zKf5wTFulPP2SqtY+uWy6gRcFSOMw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=XTY21bb+rGTPExo+XBpDr0XazFIld/RE9+I+yJ7GQqJ0+xd0sApj8teljOG+Jh72f
	 YLAb1Z9jk2T/L7vK6h3S721xcr7BC4maJFP3P6DRc2ND9sQGdPFnxQqgiJjjrpG0dk
	 OOUKyN8c5KsR0NYN5vK1X0T+qanWDnvQmWZnX8VwmxZlzpN92gyE1v2CPUdJDWMHmJ
	 0yNf3qHxfIw2ZK2/QYliPcNkZjome9AbV4gJ5DgnJZY0l6lQsFEqXH9i1m+/Sn8nw0
	 eK2u1VoHDhzEGHNqTjqFt4HIE9XCSMigfTjz6eOvkM0M5SpORAIMAeBdrFHrvgT4dd
	 miGj9DMW8ztyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 634F881F82;
	Sat, 12 Dec 2026 07:03:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6DAE4F3
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6013E40C75
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id usEvTa-kNoW9 for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:35:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 708C740C70
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+guptarud.gmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=IivflNdv
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 708C740C70
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 10A47612CD;
 Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 13A1F1F01568;
 Sat, 12 Dec 2026 03:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797046513;
 bh=L+bFyrLoFEVao0zKf5wTFulPP2SqtY+uWy6gRcFSOMw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=IivflNdv5CBBcxd46ENrsT5gcGH1laWc7Kh6VXASQCSfwZJ5s+4lTVJQj1V1VJJuu
 Cx/BHZJFS0XFqzlJAjoU+VSOxFfOBa7VYUmKUebiE+MzLAPms6u+KS/aEyUWdwBFmL
 ESsc4Mim/25sec0ocQwZCn7y6Aj8zkvoTqTqacGA7KSphfopdFSQliIDHdqS0QrIX2
 y1DBkDYJ3KqSTgwl6mGRuz77EAXRYtl4qhx9Ozy8ReHvrCCRxGpAUbBpoxxhig6T/4
 HxMzX8+IVRITMcjXTNA5EscdbDRM9XqvVgrAw31XyxANHdQUpAHQT4S6aQru1BSkEO
 GqqNg3fa5EyvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 93E3D52C4E;
 Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 19:35:16 -0800
Subject: [PATCH 10/10] pinephone-pro-rk3399: Enable display, buttons, USB
 gadget and bootmenu
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-ppp-v1-10-5752d3cc0ed1@gmail.com>
References: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
In-Reply-To: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Marek Vasut <marex@nabladev.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, Rudraksha Gupta <guptarud@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797046507; l=4778;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=b0NmXgFAHMQpTpdbkD59IsGzK6kRpKYQFh2k66VSHuY=;
 b=7HinOGm5uRKcYvtTBTBAR1Jb4b+mAL1cIMHpk4yEOBF4chUFADvtdaej3qrbCUYOHyfvPhPL9
 Ze7sivJREmQALCPyNNEtf3ZHYKuq0IAFidNMXRRkVpgmfMMYcDqyN7W
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: guptarud@gmail.com
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rudraksha Gupta <guptarud@gmail.com>

Make U-Boot usable on the phone without a serial console:

- Display: drive the HX8394 MIPI-DSI panel with dw_mipi_dsi_rockchip.
  Use the 12x22 font so bootmenu lines fit the 720 pixel wide screen.
- Buttons: volume up/down and power act as up/down/enter.
- USB: enable the USB-C port in the -u-boot.dtsi
  (rk3399-pinephone-pro.dts does not enable it yet), using only its
  USB 2.0 PHY, for UMS (eMMC, microSD) and DFU (SPI flash).
- Boot menu: replaces the autoboot prompt. It offers booting the first
  OS found, picking from all OSes found, UMS, DFU, reboot and power
  off. CMD_EFICONFIG is disabled so that bootmenu does not add UEFI
  entries for whole disks.
- MaskROM: enable ROCKCHIP_MASKROM_IMAGE so that the defconfig also
  builds u-boot-rockchip-maskrom.bin for "rkdeveloptool db".

Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
 arch/arm/dts/rk3399-pinephone-pro-u-boot.dtsi | 19 +++++++++++++++++++
 configs/pinephone-pro-rk3399_defconfig        | 17 +++++++++++++++++
 include/configs/pinephone-pro-rk3399.h        | 12 ++++++++++--
 3 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/arch/arm/dts/rk3399-pinephone-pro-u-boot.dtsi b/arch/arm/dts/rk3399-pinephone-pro-u-boot.dtsi
index 7438bec4ee6..f2527394d17 100644
--- a/arch/arm/dts/rk3399-pinephone-pro-u-boot.dtsi
+++ b/arch/arm/dts/rk3399-pinephone-pro-u-boot.dtsi
@@ -20,3 +20,22 @@
 		bootph-some-ram;
 	};
 };
+
+&u2phy0 {
+	status = "okay";
+};
+
+&u2phy0_otg {
+	status = "okay";
+};
+
+&usbdrd3_0 {
+	status = "okay";
+};
+
+&usbdrd_dwc3_0 {
+	maximum-speed = "high-speed";
+	phys = <&u2phy0_otg>;
+	phy-names = "usb2-phy";
+	status = "okay";
+};
diff --git a/configs/pinephone-pro-rk3399_defconfig b/configs/pinephone-pro-rk3399_defconfig
index 81bc6d5400d..ba52c2a7ec0 100644
--- a/configs/pinephone-pro-rk3399_defconfig
+++ b/configs/pinephone-pro-rk3399_defconfig
@@ -10,6 +10,7 @@ CONFIG_DEFAULT_DEVICE_TREE="rockchip/rk3399-pinephone-pro"
 CONFIG_DM_RESET=y
 CONFIG_ROCKCHIP_RK3399=y
 CONFIG_ROCKCHIP_SPI_IMAGE=y
+CONFIG_ROCKCHIP_MASKROM_IMAGE=y
 CONFIG_TARGET_PINEPHONE_PRO_RK3399=y
 CONFIG_SYS_LOAD_ADDR=0x800800
 CONFIG_SF_DEFAULT_BUS=1
@@ -19,6 +20,7 @@ CONFIG_SPL_SPI_FLASH_SUPPORT=y
 CONFIG_SPL_SPI=y
 CONFIG_DEBUG_UART=y
 CONFIG_BOOTDELAY=3
+CONFIG_AUTOBOOT_MENU_SHOW=y
 CONFIG_USE_PREBOOT=y
 CONFIG_DEFAULT_FDT_FILE="rockchip/rk3399-pinephone-pro.dtb"
 CONFIG_DISPLAY_BOARDINFO_LATE=y
@@ -29,12 +31,17 @@ CONFIG_SYS_SPI_U_BOOT_OFFS=0xE0000
 CONFIG_SPL_ATF_NO_PLATFORM_PARAM=y
 CONFIG_TPL=y
 CONFIG_CMD_BOOTZ=y
+CONFIG_CMD_BOOTMENU=y
+CONFIG_CMD_DFU=y
 CONFIG_CMD_GPIO=y
 CONFIG_CMD_GPT=y
 CONFIG_CMD_I2C=y
 CONFIG_CMD_MMC=y
+CONFIG_CMD_POWEROFF=y
 CONFIG_CMD_USB=y
+CONFIG_CMD_USB_MASS_STORAGE=y
 # CONFIG_CMD_SETEXPR is not set
+# CONFIG_CMD_EFICONFIG is not set
 CONFIG_CMD_TIME=y
 CONFIG_CMD_PMIC=y
 CONFIG_CMD_REGULATOR=y
@@ -42,8 +49,12 @@ CONFIG_SPL_OF_CONTROL=y
 CONFIG_OF_SPL_REMOVE_PROPS="clock-names interrupt-parent assigned-clocks assigned-clock-rates assigned-clock-parents"
 CONFIG_ENV_IS_IN_SPI_FLASH=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
+CONFIG_BUTTON_REMAP_PHONE_KEYS=y
+CONFIG_BUTTON_ADC=y
+CONFIG_DFU_SF=y
 CONFIG_ROCKCHIP_GPIO=y
 CONFIG_SYS_I2C_ROCKCHIP=y
+CONFIG_BUTTON_KEYBOARD=y
 CONFIG_LED=y
 CONFIG_LED_GPIO=y
 CONFIG_MMC_DW=y
@@ -80,8 +91,14 @@ CONFIG_SYS_USB_EVENT_POLL_VIA_INT_QUEUE=y
 CONFIG_USB_HOST_ETHER=y
 CONFIG_USB_ETHER_ASIX=y
 CONFIG_USB_ETHER_RTL8152=y
+CONFIG_USB_GADGET=y
 CONFIG_VIDEO=y
+# CONFIG_VIDEO_FONT_8X16 is not set
+CONFIG_VIDEO_FONT_SUN12X22=y
+CONFIG_VIDEO_LCD_HIMAX_HX8394=y
 CONFIG_DISPLAY=y
 CONFIG_VIDEO_ROCKCHIP=y
 CONFIG_DISPLAY_ROCKCHIP_EDP=y
+CONFIG_DISPLAY_ROCKCHIP_DW_MIPI=y
+CONFIG_VIDEO_BRIDGE=y
 CONFIG_ERRNO_STR=y
diff --git a/include/configs/pinephone-pro-rk3399.h b/include/configs/pinephone-pro-rk3399.h
index 9cd44473439..ba448de63fc 100644
--- a/include/configs/pinephone-pro-rk3399.h
+++ b/include/configs/pinephone-pro-rk3399.h
@@ -8,9 +8,17 @@
 #define __PINEPHONE_PRO_RK3399_H
 
 #define ROCKCHIP_DEVICE_SETTINGS \
-		"stdin=serial,usbkbd\0" \
+		"stdin=serial,usbkbd,button-kbd\0" \
 		"stdout=serial,vidconsole\0" \
-		"stderr=serial,vidconsole\0"
+		"stderr=serial,vidconsole\0" \
+		"dfu_alt_info=sf 1:0=spi-nor raw 0 0x1000000\0" \
+		"bootmenu_0=Boot OS (auto)=bootflow scan -b; bootmenu -1\0" \
+		"bootmenu_1=Select OS=bootflow scan -mbt; bootmenu -1\0" \
+		"bootmenu_2=USB Mass Storage (eMMC)=ums 0 mmc 0\0" \
+		"bootmenu_3=USB Mass Storage (microSD)=ums 0 mmc 1\0" \
+		"bootmenu_4=Flash SPI-NOR (DFU)=dfu 0\0" \
+		"bootmenu_5=Reboot=reset\0" \
+		"bootmenu_6=Power off=poweroff\0"
 
 #include <configs/rk3399_common.h>
 

-- 
2.56.1


