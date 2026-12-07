Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06EC606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wb1sBl7d;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VnvFprv9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7728B408B4;
	Mon,  7 Dec 2026 16:55:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AngfujEYDVIw; Mon,  7 Dec 2026 16:55:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C24C740798
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662547;
	b=qSfTwO/QKHYF8ksAfNSp9aM4x2PRKRKIY/nIOX+p9yN/NNcr3t+MO8QU2whYd4zKQiAK
	 h1mZ3bQmSbStmuACjGKgxRJQpoIBSOfV0VhKjyFu5kuD0dkWSg1yhYFlp/drWYY9dohte
	 66hBa+1nsCGTvbXBJV863frWkqqg8RyYplq17lNmac9HIskDVN9mSWmumje+CeZXveYfS
	 o4+QJhCkCzNx9hJtVHiV5pPPdw/mpPPI0fknAjFfpasmgU3IIsKCxDE1n8qDGUAu4ueqZ
	 /b7S5xb0LySc6j3daeukAK9oGdNz9TBqK9f1NR7OOP8ILUFgA25hzihqt5Kd13YaHbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662547;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SKYvaDEZ8xy12xUEo/VBEDM0bsfHpWwcwnMCxQtSsXM=;
	b=WwgDbg0UOf5qyVQBe+Pi95XQkWRQ0Pkt1/DH3wJtuOL3L93QasnW48ZvZXLyZilag1LO
	 653P2l3Q4TxPIn9/BbqW1zT8aoSQkei80PmO4A2jF3XgbtK4ynaBMYpKGIEbtoXFRDauB
	 5zjPkZAirdhxsrpKRDYz0VgTXG5+IRM4ZLEHQJZmzHAZVKRYGMkcgmOOrTNLTA3IfjdAe
	 DHCe0LhleW4X8H8ZrF/fN9hjgEguF7NdxLfsdx7sbMQTmk02G6M7Vt7n39kKBwI5FcjFm
	 J1hdxYxU9ThFVc7oA7oN3PYTpXeiy5gmU8DC73R52LSMXfvF5bRU6wtadBOLcuMzuYQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662547;
	bh=SKYvaDEZ8xy12xUEo/VBEDM0bsfHpWwcwnMCxQtSsXM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wb1sBl7duy4eLq4FX+qU6zJp6wCpO7P0oTo/R/zX3C0ZPFuLrzgUEuEksHIp0QhxF
	 0gix4T163IYKJ29CtuI5oWy10Ty+YFGpvNSuKwVo1NiqG9jXVlXT69nDgC8hEDtGf+
	 mYhFs0tfFL5hNsyNMx/xx44joLckubmm/3kRoEZYzuLb/HlLaZyEriOvUWU4e5iK7h
	 UV6mn/Th+zjv+Ot3NQhOxmnnYV08oSUjI53F/JWOtE11ZSeLdWI22quYRSUrKOxYjn
	 dVeRr7wL2G1KcUAqCzfvWfTbgK1RzBpZEQ6j+E7jm/hom+OLGRfYUK9hX+TuntS1uI
	 843B1EG4dfZKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C24C740798;
	Mon,  7 Dec 2026 16:55:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E789CB6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D97B1400C1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PUPsvjMOptd4 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CCFCB40085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=VnvFprv9
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CCFCB40085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:43 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so293405e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662542; x=1797267342;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SKYvaDEZ8xy12xUEo/VBEDM0bsfHpWwcwnMCxQtSsXM=;
 b=VnvFprv993LG4e+DzVN7Lv9wMozuZ8e8GiahXD4eQTSKAkt/Hq1jfcv2ySwiCUhDzu
 ffgzhZu3av5lnQslk0rdxDVOc1oMTLiEu0arROMV2uQs0Vxdz2ih1yX0dQ+GhqWGLS66
 1bvA7ph/fsoIeUWwbqjNh53Vc/oH18Crd21Xw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662542; x=1797267342;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SKYvaDEZ8xy12xUEo/VBEDM0bsfHpWwcwnMCxQtSsXM=;
 b=B+XdVbqWOrdSSZi8e+AbaHG2bB8mf7TCPAlheO98C6zkyepnuHRRg0KKYNc6ewy5M8
 3xVYLpcyHJuC1l1aMQb/Z9H8Bh+/4ZfMJvgWiy6ig93nygSgg8HSNTJ0cv8PCLyrLoHg
 Ze1l/GMZWhbHODuWDLS41+7GLDtTwfhI284R2glTCrl7VwnASJQRmGHHGWk/LOoMEFgI
 LN6vq5ixmYSn/7kZU3gpC4S4DJssyka7uth6+RJDZFKsDnu4ibDU6Wftc/s8VX+1NEvk
 ZB8NQpzF3GUHjSZETFvYl3iJ54QlSV16z8ifOn1v8aOqZJwlAS9epK5MjxmLEuCcWwiR
 sNmg==
X-Gm-Message-State: APuU4Z9r6jBerRZSDaK4kmuBRxmUfIYPNwfZxvnXqjb6TlyDdXotKaJ+
 ZR/43KwpCCGMUlEFUZjUp3oaV7TKBZvDV7hvAKnTNTW76/x2aCFAsrtB2OtSwwqFcl6Hs8wTfHt
 NcZyV
X-Gm-Gg: AZFdTZfdMozhrK8bNOeEjPL74ST0kaSOHyDL3k17H77zEvE5Kvhip5W91cswpXr04mP
 tPGv5NvUZwfrd87GBSsBsxAtxr1FL2SkB6Mn/XIUo6lwbHXaQE8dQJlhOpBZbhi9NFbQy3drSkZ
 oVQlbp/clThBqTHurmSoUUariiXFtGT3JUpr4PxR9KnkZHIh7Br3tiO/LgSTIbOF4eUyNJfZtPE
 EIG9YEXC95Bsz9+hcQcurD6FH/fhVCReayDjtK9T5DNbDNm5IeZO9u06/eyXcEvf6poGKNIqWAl
 a/SfPdGaGbFqym97dsMQR+HmYrHdO0ME3D5d1zpmTS/+n41AKWKM3n1CO22HXgWCluLiELcatVi
 dLrwTDx4w7z/D53UCusKpIoU57TmRrzywKTfg+lcecp0afgY+86YUK1TiXuc1fubT71Jeklc191
 X1rVR0S7iJhcOaxMhwdQfcY6CbRfGWq5qo38xg8gkXvkXLTyLpHhCcINo0L8vDZSxNts+LtGuxR
 kOjTnI2WU8+JIcgJrkz/7KcfPm0EE2GeKrjk1msKASGGQs3NjB/CjJgcln7PENCNCL6Sty7rNPS
 qFio+IXrTcmXEhX1QHQ+zU2uHtr3F0uYb2/S/95FfpzsnI4hP6Xfvdx7TNVaCLL/6BhXlDc2W3K
 TwpwYkqvDs4gyWwuiLksOg5+v+w5l9HrH6KEdkrzxZJlE/SI+QT/TUaXeFuHmzb8ERKUGF6D3bY
 LlN/eUjQaNgL1Miy1FBuuuJYxaFw==
X-Received: by 2002:a05:600c:3f0f:b0:4bb:85d9:156e with SMTP id
 5b1f17b1804b1-4bc06bc113amr1867855e9.11.1796662542015; 
 Mon, 07 Dec 2026 08:55:42 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06aa8ea5sm3017505e9.0.2026.12.07.08.55.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:41 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, linux-amarula@amarulasolutions.com,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Fabio Estevam <festevam@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 1/4] imx8mn_bsh_smm_s2/pro: Enable display on reference
 design
Date: Mon,  7 Dec 2026 17:55:30 +0100
Message-ID: <20261207165536.1403238-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165536.1403238-1-dario.binacchi@amarulasolutions.com>
References: <20261207165536.1403238-1-dario.binacchi@amarulasolutions.com>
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

Enable the drivers and add the U-Boot device tree properties required
by the display of the BSH SMM S2 and S2 PRO boards.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Co-developed-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

Changes in v4:
- Drop the unused bits-per-color property
- Rename the display node to display0

Changes in v3:
- Set the video PLL rate to the pixel clock of the panel

Changes in v2:
- Drop the dsi-host node
- Add commit message

 .../dts/imx8mn-bsh-smm-s2-u-boot-common.dtsi    | 17 +++++++++++++++++
 configs/imx8mn_bsh_smm_s2_defconfig             | 15 +++++++++++++++
 configs/imx8mn_bsh_smm_s2pro_defconfig          | 15 +++++++++++++++
 3 files changed, 47 insertions(+)

diff --git a/arch/arm/dts/imx8mn-bsh-smm-s2-u-boot-common.dtsi b/arch/arm/dts/imx8mn-bsh-smm-s2-u-boot-common.dtsi
index 19b0d8977539..eca358e70dfd 100644
--- a/arch/arm/dts/imx8mn-bsh-smm-s2-u-boot-common.dtsi
+++ b/arch/arm/dts/imx8mn-bsh-smm-s2-u-boot-common.dtsi
@@ -6,6 +6,12 @@
 
 #include "imx8mn-u-boot.dtsi"
 
+/ {
+	aliases {
+		display0 = &lcdif;
+	};
+};
+
 &{/soc@0/bus@30800000/i2c@30a20000/pmic@4b} {
 	bootph-pre-ram;
 };
@@ -30,6 +36,17 @@
 	bootph-pre-ram;
 };
 
+&lcdif {
+	assigned-clocks = <&clk IMX8MN_VIDEO_PLL1>;
+	assigned-clock-rates = <63861000>;
+	display = <&display0>;
+
+	/* panel is r8g8b8 */
+	display0: display0 {
+		bits-per-pixel = <24>;
+	};
+};
+
 &pinctrl_i2c1 {
 	bootph-pre-ram;
 };
diff --git a/configs/imx8mn_bsh_smm_s2_defconfig b/configs/imx8mn_bsh_smm_s2_defconfig
index 3c585e8b0541..f63948806ed0 100644
--- a/configs/imx8mn_bsh_smm_s2_defconfig
+++ b/configs/imx8mn_bsh_smm_s2_defconfig
@@ -55,6 +55,7 @@ CONFIG_SYS_PROMPT="> "
 CONFIG_CMD_FUSE=y
 CONFIG_CMD_USB=y
 CONFIG_CMD_USB_MASS_STORAGE=y
+CONFIG_CMD_BMP=y
 CONFIG_CMD_MTDPARTS=y
 CONFIG_MTDIDS_DEFAULT="nand0=gpmi-nand"
 CONFIG_MTDPARTS_DEFAULT="gpmi-nand:64m(nandboot),16m(nandfit),32m(nandkernel),1m(nanddtb),8m(nandtee),-(nandrootfs)"
@@ -72,6 +73,8 @@ CONFIG_FASTBOOT_BUF_ADDR=0x40480000
 CONFIG_FASTBOOT_BUF_SIZE=0x20000000
 CONFIG_FASTBOOT_FLASH=y
 CONFIG_FASTBOOT_UUU_SUPPORT=y
+CONFIG_DM_GPIO_LOOKUP_LABEL=y
+CONFIG_SPL_DM_GPIO_LOOKUP_LABEL=y
 CONFIG_MXC_GPIO=y
 CONFIG_DM_I2C=y
 # CONFIG_MMC is not set
@@ -92,12 +95,17 @@ CONFIG_PHY_NXP_TJA11XX=y
 CONFIG_PINCTRL=y
 CONFIG_SPL_PINCTRL=y
 CONFIG_PINCTRL_IMX8M=y
+CONFIG_POWER_DOMAIN=y
+CONFIG_IMX8M_POWER_DOMAIN=y
+CONFIG_IMX8M_BLK_CTRL=y
 CONFIG_DM_PMIC=y
 CONFIG_DM_PMIC_BD71837=y
 CONFIG_SPL_DM_PMIC_BD71837=y
 CONFIG_DM_REGULATOR=y
 CONFIG_DM_REGULATOR_FIXED=y
 CONFIG_DM_REGULATOR_GPIO=y
+CONFIG_DM_PWM=y
+CONFIG_PWM_IMX=y
 CONFIG_DM_SERIAL=y
 CONFIG_MXC_UART=y
 CONFIG_SYSRESET=y
@@ -110,5 +118,12 @@ CONFIG_USB_GADGET_MANUFACTURER="FSL"
 CONFIG_USB_GADGET_VENDOR_NUM=0x0525
 CONFIG_USB_GADGET_PRODUCT_NUM=0xa4a5
 CONFIG_CI_UDC=y
+CONFIG_VIDEO=y
+CONFIG_VIDEO_LCD_SYNAPTICS_R63353=y
+CONFIG_VIDEO_BRIDGE_SAMSUNG_DSIM=y
+CONFIG_VIDEO_MXS=y
+CONFIG_BMP_16BPP=y
+CONFIG_BMP_24BPP=y
+CONFIG_BMP_32BPP=y
 CONFIG_IMX_WATCHDOG=y
 # CONFIG_FAT_WRITE is not set
diff --git a/configs/imx8mn_bsh_smm_s2pro_defconfig b/configs/imx8mn_bsh_smm_s2pro_defconfig
index b924f6fefaa4..713121eda886 100644
--- a/configs/imx8mn_bsh_smm_s2pro_defconfig
+++ b/configs/imx8mn_bsh_smm_s2pro_defconfig
@@ -52,6 +52,7 @@ CONFIG_CMD_FUSE=y
 CONFIG_CMD_MMC=y
 CONFIG_CMD_USB=y
 CONFIG_CMD_USB_MASS_STORAGE=y
+CONFIG_CMD_BMP=y
 CONFIG_OF_CONTROL=y
 CONFIG_SPL_OF_CONTROL=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
@@ -66,6 +67,8 @@ CONFIG_FASTBOOT_BUF_SIZE=0x20000000
 CONFIG_FASTBOOT_FLASH=y
 CONFIG_FASTBOOT_UUU_SUPPORT=y
 CONFIG_FASTBOOT_FLASH_MMC_DEV=0
+CONFIG_DM_GPIO_LOOKUP_LABEL=y
+CONFIG_SPL_DM_GPIO_LOOKUP_LABEL=y
 CONFIG_MXC_GPIO=y
 CONFIG_DM_I2C=y
 CONFIG_SUPPORT_EMMC_BOOT=y
@@ -81,12 +84,17 @@ CONFIG_PHY_NXP_TJA11XX=y
 CONFIG_PINCTRL=y
 CONFIG_SPL_PINCTRL=y
 CONFIG_PINCTRL_IMX8M=y
+CONFIG_POWER_DOMAIN=y
+CONFIG_IMX8M_POWER_DOMAIN=y
+CONFIG_IMX8M_BLK_CTRL=y
 CONFIG_DM_PMIC=y
 CONFIG_DM_PMIC_BD71837=y
 CONFIG_SPL_DM_PMIC_BD71837=y
 CONFIG_DM_REGULATOR=y
 CONFIG_DM_REGULATOR_FIXED=y
 CONFIG_DM_REGULATOR_GPIO=y
+CONFIG_DM_PWM=y
+CONFIG_PWM_IMX=y
 CONFIG_DM_SERIAL=y
 CONFIG_MXC_UART=y
 CONFIG_SYSRESET=y
@@ -99,5 +107,12 @@ CONFIG_USB_GADGET_MANUFACTURER="FSL"
 CONFIG_USB_GADGET_VENDOR_NUM=0x0525
 CONFIG_USB_GADGET_PRODUCT_NUM=0xa4a5
 CONFIG_CI_UDC=y
+CONFIG_VIDEO=y
+CONFIG_VIDEO_LCD_SYNAPTICS_R63353=y
+CONFIG_VIDEO_BRIDGE_SAMSUNG_DSIM=y
+CONFIG_VIDEO_MXS=y
+CONFIG_BMP_16BPP=y
+CONFIG_BMP_24BPP=y
+CONFIG_BMP_32BPP=y
 CONFIG_IMX_WATCHDOG=y
 # CONFIG_FAT_WRITE is not set
-- 
2.43.0

