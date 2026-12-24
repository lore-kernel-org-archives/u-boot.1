Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8647606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 11:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yVCn671/;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OxndK2Ax
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3122A60B4F;
	Thu, 24 Dec 2026 11:58:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UxrfDKwpycYi; Thu, 24 Dec 2026 11:58:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6013560B36
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798113486;
	b=LsfdSvy3wHXg6XLUKXEZIlbCaTgnW5SGiC540LPk/2UCQJqcaSAe9sBiVLkdpQTUFLs7
	 NeJlX/rcsIDH5Hp69w/aLzI/h4G3dYUqSm8DOA4XnnOcVk4Ntf0qil5Dt42TnPfz4jELC
	 xKNGku6dC7fBaBRYxVyEk5F9S7eu/iHMKi56zd+PSkBfpD0tZJUFjF5IfkYg0iQnYGsbK
	 yFayCZXEW3bTP4O5LTl5zK2wQKf+jXAsf/ng3HnkQlGdE0ur/BESwT6UVQRPIafuOMkMN
	 IVoprvMovJc9pb6Qob0ORx9Q2IojQW4aC5WPeYUUz9J9xvsryNcW0nMo2xs4zj7iFhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798113486;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=IcKXJSg7x2QnJ4Je/3JmsoP47bM4tNCt3s8AoEAh9gg=;
	b=EZxFPf1KtYh5UVbJz7Ob7CaMXpNnDEIqpsysW/7GEPpJoOYR3ccLPlmfavw40p6s/Yu9
	 iUW6WxAJNg7Te0zj494MRe9RCygAegutQPpKVzy81+lCdDwLjSYDEwsxRae9Fxcvi43cU
	 twHuww1iJr/U8CvsoLoaLNTfZoN9KltzahKD2FC1+5ql6M35Y0WJ7kL5J6JPakgK58VJY
	 RsNcFdu8brQYxIn7qYAEfbLMN4UDkeQtrEjnWhXwMv5Y+jt2V99SvYimZ+mAbpxvvTaqN
	 tq0Dr3nP+d0STlPz3mAsFhiUeAhIW5A3YojslV4ihU5HWSJbrj9kDdEGEjg+S4PQOZA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OxndK2Ax;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798113486;
	bh=IcKXJSg7x2QnJ4Je/3JmsoP47bM4tNCt3s8AoEAh9gg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yVCn671/6qm+6FZAGJ6XrQT4VjgxMIkba+hj+d/XhzsHHGZfyz1+S84BY4YJDrTk3
	 PShz8BmxwYUcDdHykmwV/n/cu/W9U3f2TRRS2KKgv4QXuaa3xBP9xKTHeo9Ui+Zx3p
	 m6fJnOa69K2NsuhAtbkD06R9Ea6dr46fQhQduju0N0qm6zb27xavdcRSq21QNY2If6
	 CQYQX9N+YIvvwffw3DA72O4u2NB3UTKKjcUxMXSQBksaCOr5yTDS4cqPmPIWqbDmXt
	 Zui12UWNeYb+sTQddPlkQTbyCzEdgkpcsaFkzycXI1Nv+6I+zT6a97w21Nn5b+PhOS
	 i8hNIrwMimD3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6013560B36;
	Thu, 24 Dec 2026 11:58:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9718E6C
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 11:58:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8953260B36
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 11:58:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MymfRCjdYrZt for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 11:58:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 936F6606A2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=OxndK2Ax
Received: from mail-pl1-x62a.google.com (mail-pl1-x62a.google.com
 [IPv6:2607:f8b0:4864:20::62a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 936F6606A2
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 11:58:03 +0000 (UTC)
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f5a104417eso23746745ad.0
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 03:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798113482; x=1798718282;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IcKXJSg7x2QnJ4Je/3JmsoP47bM4tNCt3s8AoEAh9gg=;
 b=OxndK2AxMGFgoY9e9sdOcqmtm/IStl+vx0DcrNJqXaA6FEj7vd7F2JEOhsozhlO0Pt
 WyEvMP6vJzSNmLLlrFVnJkIE1/9ToQxMkVmCdklVHq1eVDn2LaQEJIDeLMAYUPOqBdsS
 okNHYuDbtxEdg7VZQgKHxJGJnJynhqO4iJRBp8wb+KbIYleG4t5AV2xtgXyUjAIu1WCL
 zRWNwSfoL/lQkhE8HE5Qi2ABJ9OKu4Bzv2WrTnNaWctWgSPeDn2o/pHveWQJVRTY38uA
 qJpBqP9mA0kwcOevObCNX1J6J3fZsVyssrTtBYs43JJihdjY6CLDpfmggeiD+/UMLrGN
 OlLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798113482; x=1798718282;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IcKXJSg7x2QnJ4Je/3JmsoP47bM4tNCt3s8AoEAh9gg=;
 b=tX9lFUaMY3CLwVPKIkzw0eCc8Y7fanCntxl9PwvEycMjQ7e2odn8FfPpGdJsaEtHXB
 wSFXu5E5iS3zcr8eW20lArcOvsFv97wxgHTlzpolM4NK8EWZuBerPxLnaOBanblifTBJ
 FkTWxL6FQ6pi6fQQw1jH4rt6OyG+eMlZkDxtzGFU9kUM1hg6tCfjkRIIkEwA5zIu6af5
 dVwKje6XeA0EezGW584JIGM2o/hQqya9KUXbPT2b6SP1MgS5P8o890+K+BSB0FnP1bel
 CV+WhXj6DtspPWAR7ItlHlss6ABKFtUGeqF+nKbicME4+uAWSEGyTSpzwopV5W5FBF4U
 6BDg==
X-Forwarded-Encrypted: i=1;
 AL+hErFxksIZKoAdyuYVIPi9ImBOhHijhuazueU7xbstTYveD77UJx2vQ5Tv2l6sjzLaRtYqZu7EEZc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH1gxxnIsYB3TAeCmWh7H770Luqvdu+6ltXPQC1j+AW8jggtTqb
 oM3+ZQz3vhY7aTGa40yBuXFEdMbBdifO7WCfWG1kJJ2qjf2ojPc0CCDl+VGoA3RuhA==
X-Gm-Gg: AZFdTZfUeRa/7vk8rCIj/ObV6KiH1//li92AjiwqxM1XZkMksZdLWpSc6jvPUnqD9k1
 mdrgh5G+oXSMsSg797FiLmqLFQ0KPKUwphvxOOxeSHQNSiYTf3nvMVWEGbC83LBQadxBJBAJ7dc
 iTvGSOqITETto+QmrNiG165F20lR8hqldLlFtGfOmwq0aqcMqcMeYkrKqjOcUDSO1PdiNo20Ri7
 RenPwIugHZWXjScYuldZrrjnAP4MDWg0RvtELfkzuFLgDv3wAvMyc1AkuOkHuxBul6a+ROZG4OS
 d4eELJnYIUIBhfg4WBj5l+WHtd0qmjEAirq8eOKFA48wOdWw2rhh1ygReavQm00kOKYRut7w8R2
 1bM6UaLMvpdkJbeJKfRAh0NGZZ72Y26d0GzZ0/Jy2UDgQtcVfEkpfl5hQHAGmsduaut3s/03o6C
 G7Qh02hb966h9jbT2+xqSVmbURa3d0CUyXiSNoVFM7SKKDGxk5zDQnGiZkzmczcw7zNf+u6A8Md
 AlmdTZNVKg1c03ysqeLShH+ogDvFdTJGPENBSqQjjW82Y+lFFLmlzJzLl/4FDJMC5GECV5mANYH
 bTpCubGh5SzTcHsUqIqBYphDR3pDFNH2dKkaz39sXew8T4Hf2zySuIzbXeQpuOx4UUUtFFvThSr
 4NXct/YyR/wNxnw1q5ZENKOiTTeZ252Qw/SiBg9I=
X-Received: by 2002:a17:902:ef12:b0:2f0:c1cb:c61d with SMTP id
 d9443c01a7336-2f7659eb464mr63076085ad.33.1798113482397; 
 Thu, 24 Dec 2026 03:58:02 -0800 (PST)
Received: from cantal.lan ([58.136.75.69]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f71c35eb42sm99047465ad.38.2026.12.24.03.57.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 03:58:02 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>
Cc: Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Dinesh Maniyam <dinesh.maniyam@altera.com>, u-boot@lists.u-boot-project.org
Subject: [PATCH 1/2] arm: socfpga: agilex5: Connect the combo PHY to the SD
 controller
Date: Thu, 24 Dec 2026 18:57:53 +0700
Message-ID: <20261224115754.2810223-2-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224115754.2810223-1-jjc@jclark.com>
References: <20261224115754.2810223-1-jjc@jclark.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Agilex 5 the SD/eMMC and NAND controllers share one combo PHY. The
DFISEL register in the System Manager connects it to one of them. U-Boot
defines this register but never writes it, so SPL cannot use an SD card.

On the Terasic DE25-Nano, SPL is stored in QSPI flash and loads U-Boot
proper from an SD card. When SPL is built from this tree, it cannot
access the card, and prints the following messages on the serial console:

  Trying to boot from MMC1
  Card did not respond to voltage select! : -110
  spl: mmc init failed with error: -95

The fault is hidden if only U-Boot proper is from this tree and the SPL
in flash is the board vendor's, because that SPL has already selected SD.

Select the controller in SPL from bit 16 of the peripheral handoff, which
is clear for SD/eMMC and set for NAND. Altera's downstream U-Boot
(branch socfpga_v2026.10) does the same in
commit 5cf6e42dbc3a ("HSD #15018209451: arch: arm: agilex5: Configure DFISEL for SDMMC/NAND").

With this change the card answers and SPL reads the FIT header. Loading
BL31 still fails, which the next patch fixes.

Tested on a DE25-Nano.

Signed-off-by: James Clark <jjc@jclark.com>
---
 .../mach-socfpga/include/mach/handoff_soc64.h |  1 +
 .../include/mach/system_manager_soc64.h       |  1 +
 arch/arm/mach-socfpga/system_manager_soc64.c  | 19 +++++++++++++++++++
 3 files changed, 21 insertions(+)

diff --git a/arch/arm/mach-socfpga/include/mach/handoff_soc64.h b/arch/arm/mach-socfpga/include/mach/handoff_soc64.h
index 0fb43acc98..9595a1b0b2 100644
--- a/arch/arm/mach-socfpga/include/mach/handoff_soc64.h
+++ b/arch/arm/mach-socfpga/include/mach/handoff_soc64.h
@@ -80,6 +80,7 @@
 #if IS_ENABLED(CONFIG_ARCH_SOCFPGA_AGILEX5)
 #define SOC64_HANDOFF_PERI		(SOC64_HANDOFF_BASE + 0x620)
 #define SOC64_HANDOFF_PERI_LEN		1
+#define SOC64_HANDOFF_COMBOPHY_SEL_MASK	BIT(16)
 #define SOC64_HANDOFF_SDRAM		(SOC64_HANDOFF_BASE + 0x634)
 #define SOC64_HANDOFF_SDRAM_LEN		5
 #endif
diff --git a/arch/arm/mach-socfpga/include/mach/system_manager_soc64.h b/arch/arm/mach-socfpga/include/mach/system_manager_soc64.h
index 6e355f0215..bf58440aa1 100644
--- a/arch/arm/mach-socfpga/include/mach/system_manager_soc64.h
+++ b/arch/arm/mach-socfpga/include/mach/system_manager_soc64.h
@@ -18,6 +18,7 @@ void populate_sysmgr_pinmux(void);
 #define SYSMGR_SOC64_MPU_STATUS			0x10
 #define SYSMGR_SOC64_COMBOPHY_DFISEL		0xfc
 #define SYSMGR_SOC64_COMBOPHY_DFISEL_SDMMC	0x1
+#define SYSMGR_SOC64_COMBOPHY_DFISEL_NAND	0x0
 #define SYSMGR_SOC64_NANDGRP_L3MASTER		0x34
 #define SYSMGR_SOC64_USB0_L3MASTER		0x38
 #define SYSMGR_SOC64_USB1_L3MASTER		0x3c
diff --git a/arch/arm/mach-socfpga/system_manager_soc64.c b/arch/arm/mach-socfpga/system_manager_soc64.c
index 2f2ac9330e..f9c080defd 100644
--- a/arch/arm/mach-socfpga/system_manager_soc64.c
+++ b/arch/arm/mach-socfpga/system_manager_soc64.c
@@ -27,6 +27,24 @@ static void sysmgr_config_usb3(void)
 				SET_USB3_MISC_CTRL_REG0_PORT_OVR_CURR_BIT_1);
 	writel(reg_val, socfpga_get_sysmgr_addr() + SYSMGR_SOC64_USB3_MISC_CTRL_REG0);
 }
+
+/*
+ * The SD/eMMC and NAND controllers share one combo PHY. Connect it to the
+ * controller that the handoff selects.
+ */
+static void sysmgr_config_combophy(void)
+{
+	u32 peri;
+
+	if (socfpga_handoff_read((void *)SOC64_HANDOFF_PERI, &peri,
+				 SOC64_HANDOFF_PERI_LEN))
+		return;
+
+	writel(peri & SOC64_HANDOFF_COMBOPHY_SEL_MASK ?
+	       SYSMGR_SOC64_COMBOPHY_DFISEL_NAND :
+	       SYSMGR_SOC64_COMBOPHY_DFISEL_SDMMC,
+	       socfpga_get_sysmgr_addr() + SYSMGR_SOC64_COMBOPHY_DFISEL);
+}
 #endif
 
 /*
@@ -39,6 +57,7 @@ void sysmgr_pinmux_init(void)
 
 #if IS_ENABLED(CONFIG_ARCH_SOCFPGA_AGILEX5)
 	sysmgr_config_usb3();
+	sysmgr_config_combophy();
 #endif
 }
 
-- 
2.56.1

