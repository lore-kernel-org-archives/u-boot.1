Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4726B606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kEi8I9nz;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=lRdCD20E
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0F7B740A2B;
	Wed,  2 Dec 2026 10:28:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uKbKUbGXEZWU; Wed,  2 Dec 2026 10:28:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D89CB409EF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796207289;
	b=oUA8agv4dsU+z0BeBOH143rMO0pGdV8OBGFR8AEUpQ4F7vAq3CkLa9EyNNxufEZ8Lb1z
	 eCkrAGCz0/oKQ/7OPMs1MbZTBEHhFSXgBS2+D/TgJoVwiXZtT3Zn2KHgC8VupHwsgOGBo
	 wAf7dYHFMwyYu7xR8ZlpGXjrIfHVRRw99IzMgrFkPhf/sZIvx2xYLr0xRRpPxY0Xii5m9
	 VoCOR+If6JszyPGNm8msFhKJOQM8asxJZjnqZCy5pMuu7YiZmOSuhFOVkPeTvDZir5YV3
	 DoYM1TiTaB8LlmMES6a7c7/4fG8ut8CV9Jg8rBfJoChKJWxPwchcs8oyU+GE1soCWAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207289;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0Kg23fZsNawrF6ol6KDaTjJWyhQoHg0xnyXFicwP2Is=;
	b=jAAZF1kq/F6ykU1+tfoCYgMbGm/2Xu7gm6veXXGoibO6A5tL1Wa3fLrR45WJvnqbccLs
	 7z3mWhqyVOnGthTuvohdtrMCXEnDmEwpaKTRNb3u4ctuF3MI8WLZ4DIU1yyVQoolJ8RZ3
	 ha29qmZJVAhdaNcguI0/D3uk76q6HOKyokxdGuBb4lGut+O3hhnjtbb9M6umV71xgyfOD
	 ZRtEXLxcWUeJm6PNYKooQKKEA6ppV95kO89bA/iQyxtzH9dZShvHqcsnfr3v7NhL1Y+jg
	 BTsMhYXML60ztqI/826DVCQSpBTihJZsbWi/AepH28P7sQlc58UqFq6jRUK7pQgXaFQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796207289;
	bh=0Kg23fZsNawrF6ol6KDaTjJWyhQoHg0xnyXFicwP2Is=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kEi8I9nzxeaNjSIBoMo/DODDUPeVlp63U4gNNYwWOWoBW28yO7Z1PZxQFJ3jv36E8
	 dzEvNihte3Q17W7eqF6gElp7wxEXgGlPa5brxyr7o0chUfY5e/2cRq90etSwIw7I1O
	 vJjH178sfAHqKb3n31s8VvZlpSHTGyVjPnNBPYf8q2f2/pXrE/AvO5wXS0tio3DFOj
	 jTBjHLSIz68yso/78kTNX0lD2gvr1eM+sWe51974uUF/vWFlXBayFRziE56S71I+ei
	 H9aA4U4ny+Q7eoZ6XpiAHfXBJQmxgzHM2xXI4qXZqkxYU0KBRAprO1gyA6hPHqEfmt
	 ro7P0LUuw0vhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D89CB409EF;
	Wed,  2 Dec 2026 10:28:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2494E9C7
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:28:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0940240466
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:28:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cbt8QxaPa9YN for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:28:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1226C40179
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=lRdCD20E
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1226C40179
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:58 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so118971775e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 02:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207277; x=1796812077;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0Kg23fZsNawrF6ol6KDaTjJWyhQoHg0xnyXFicwP2Is=;
 b=lRdCD20EB0rXpvTw1NrJEpJzR60CLsG9kZyJpH+1WG5W3t/m1isHXufTgJNvI2LZd7
 E7ij3S+qUSLev1jMaVALH2URgyi2XQTdyJXwbljhA9uX9C+pJaaO2n7GDvDk0E/p16tl
 5yoi/VO4KSlcOo6L463Y0jXLn33yRkaQw30cI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207277; x=1796812077;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0Kg23fZsNawrF6ol6KDaTjJWyhQoHg0xnyXFicwP2Is=;
 b=Jbu0vRZsSymSOHAJytXzaLxXYYvWnk7dRSkYH96yXhlbxaKFZCB/2k7sf7y4qjIWbZ
 NynpOnB2AlfB0KvTJ2WCmIekeQIpg3yJU17p03UHinlVHNnpuzZEg+c6UjJdAM6qM9BJ
 tGekLX54L2KSuGIRiquhXhgtRwv2hdfKxeDeinm8Ea/MOyZzs4+5g1WA49xIHmbECKmu
 bhu5jGK7w6+WxWWcmkuAyoyprOoAlE+b0/zDMzV1mne/FtI0Ehql9UY1my/V0d6d9b/H
 /NbGWM6hKighbc3fqoTXPeTmRe3KUzAqeyKsso0xzcGz3sdUcwQVhj+bDUtnLc/qjh4O
 2UPA==
X-Gm-Message-State: APuU4Z/76P2ZlO5yux6rSEQnJaP2Jl9VfnSfWKB3sWT7+Fg9+SgZwNa0
 WArfGBtSMrOCJFP/Tbj83CRA6LuBwlsVQKx5NVEw+mh7ljsve5ZswogAKx+7oZgPWzRU0Z5OTSp
 DlvL7
X-Gm-Gg: AZFdTZdjT6pMTMsCIPwpVQcYpbsjRQmjGEqiTW/C6B4UqhSpjY6MI3mS/sZcI9l0kqw
 bjQVncXsLVwKAwJY8MC95+ZkrCv3SuJQfNTQEGlz/iG0ZJnR/l8nu969PjQI+mN4QwyvYA+/jp8
 zItVJ1y9be974FWCRfKDrEjiqiYsThAAO5+E7Dye1d/J8n2RVXLQMtgywY6U+tK5d03dxkPM2sc
 eqjtCsHzlrb7maXe0GjsSy///8xlXAPlPNY1I9T57rZIHmUiuRL9I7e1UYI/nB74ovZJm6HggMw
 JkA7sBqGZg/AgGu7KaAbIgafq2q1CYk+4lCcdnvbX55gXCf1PQRvOaTPG0ZVKbGdzM8MY7neO4C
 nJYLyEoSiIEYGeLdZ+UVT8SmXol2gmYOzHQngUMnkHlTWC6kgWdugfwyGHGombe9a28TAyri6W+
 D3OOEkr/tqthDyPxs1i48kzsHolkXDICrtOUKSvlt2MVTNRrNXZnsWVzfevTAdawv98rzGkMwuD
 hzWc03/RoHsGAP06HHmeTHhOyWzPUiknUwa8/bLXKT9FcWV+l4S33gkX77cFW/jSL0JY0cSOuAf
 RrH8UZ64wSe0TEior65BzaIz5CK6AVPfK31yOaEsBebkKGfHw/LxIfuHlqyPfnqtvWIAZM1WbiI
 W7r/zIJr4b2VPoO87TRNE2A==
X-Received: by 2002:a05:600c:64c9:b0:4bb:679a:86ee with SMTP id
 5b1f17b1804b1-4bb88938dbemr772364145e9.29.1796207277043; 
 Wed, 02 Dec 2026 02:27:57 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm366823865e9.13.2026.12.02.02.27.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:27:56 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Heiko Schocher <hs@nabladev.com>, linux-amarula@amarulasolutions.com,
 Peng Fan <peng.fan@nxp.com>, simon.holesch@bshg.com,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Valeriy.Yatsenko@bshg.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>, michael@amarulasolutions.com,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Fabio Estevam <festevam@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v3 20/26] imx8mn_bsh_smm_s2/pro: Enable display on reference
 design
Date: Wed,  2 Dec 2026 11:26:31 +0100
Message-ID: <20261202102716.572884-21-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

Enable the drivers and add the U-Boot device tree properties required
by the display of the BSH SMM S2 and S2 PRO boards.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Co-developed-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

Changes in v3:
- Set the video PLL rate to the pixel clock of the panel

Changes in v2:
- Drop the dsi-host node
- Add commit message

 .../dts/imx8mn-bsh-smm-s2-u-boot-common.dtsi   | 18 ++++++++++++++++++
 configs/imx8mn_bsh_smm_s2_defconfig            | 15 +++++++++++++++
 configs/imx8mn_bsh_smm_s2pro_defconfig         | 15 +++++++++++++++
 3 files changed, 48 insertions(+)

diff --git a/arch/arm/dts/imx8mn-bsh-smm-s2-u-boot-common.dtsi b/arch/arm/dts/imx8mn-bsh-smm-s2-u-boot-common.dtsi
index 19b0d8977539..3dd3af60888f 100644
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
@@ -30,6 +36,18 @@
 	bootph-pre-ram;
 };
 
+&lcdif {
+	assigned-clocks = <&clk IMX8MN_VIDEO_PLL1>;
+	assigned-clock-rates = <63861000>;
+	display = <&display0>;
+
+	/* panel is r8g8b8 */
+	display0: display@0 {
+		bits-per-pixel = <24>;
+		bits-per-color = <8>;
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

