Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE203606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cYVR2JgA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXbVeHrg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B092E40CF3;
	Thu, 10 Dec 2026 22:37:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dud6Ef6kP7Qr; Thu, 10 Dec 2026 22:37:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2FA1640CAD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942233;
	b=FuFeP5TzPxdFNKBHgMCHEBiA2zq9VXo6fu6Ez1EW3xnwY8G5fOA/5infilq6JgWmg2uX
	 H0hXmTMXt6e6/tA9OzV+ay7lIv0II0VGnHg8ijFp4Pt8FAPJjk2D9yp659jtqSkAaAT9F
	 kq/bJDBw3EXMqS4OQzO02UetnpNrypXMX2OC4sYgKx2h2hJua4FS0FV+1gAWiY52LEytW
	 ntOlZyq31wa05fIYfKh1Cw/uW/8/xy4hqWCZPgOgPc5cxY6a2M0Qd3WpBFe7+lCEh8yxJ
	 aNbkikzjFNTIFfwm1HcBvII6CCwbMXjMCpOUbTrwGKWeNSrsPmgdNSe4eLH+Vio0G/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942233;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=pCCnX0goxACcKOFKFAl2Bq0B8DbhAXV7hCJWlkawXJY=;
	b=OuLC+1vSjBpTzAsTylkON6Sr//2bNPKWYe2jlKQegH6BFquDKVgo0HveJ8O7dsVs4vmO
	 /ljSYKeGzRcaCD8rLHSJEp4vUq4Xwv5DrfLP+GV6WW6DvTn1z1FAVQSj5s9ar3OefQ6tb
	 gmxoTVGyACbwWzyzDflrtb6f73ZGt/6rJQVbEX3IncywlJJxjqO0Ap/dgyEbUNe98TxQh
	 iq0yuXv4crrtQgJAU4xMn4AJyXsTLG42fKmtRRdinSppnE5MaR2M3lbsKJj1WF0rVUOyD
	 O0P3XGMrABhXGVTXHsTVUjdcAW/PIp7/tFsNU5WLAk9zcC7Yr3M3l3NMdpD/s27krWg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796942233;
	bh=pCCnX0goxACcKOFKFAl2Bq0B8DbhAXV7hCJWlkawXJY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cYVR2JgAI7PJ4MN0+Ae3CPFhNq4ylS6VogDPtmWimIFroBxL4thTxelIbaCBhgZMd
	 9HEPDYq4t3gu/khf+h9TBRvrMTNxOrY7QULQQFYRK+gLByUlHsGxwvjsDokQ951PZ6
	 Onl691io+0bL5mcLGzd4OR8us2t+02T2bUBxk93t+wcf9Ew0Av83et/FHsjEYglBvq
	 5P7/NJ/viCXkN6ygjKpPMq7UsbD9DSdpsx411vx7GhAkNi08aa2DdxZ16SZNf6M+6f
	 rEr+BckS5HJIkMDt64hraVjx6OPz2ChO8LcIa/f7ocvc1ZsGm8SbX8JafATI4PDVEu
	 50tEqHWNwgu7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2FA1640CAD;
	Thu, 10 Dec 2026 22:37:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DC2F8364
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:37:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BF4E740658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:37:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S5rR1JcKcsoM for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 22:37:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 207EE40149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::35; helo=mail-oa1-x35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=wXbVeHrg
Received: from mail-oa1-x35.google.com (mail-oa1-x35.google.com
 [IPv6:2001:4860:4864:20::35])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 207EE40149
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:37:02 +0000 (UTC)
Received: by mail-oa1-x35.google.com with SMTP id
 586e51a60fabf-4cde045b023so149355fac.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942222; x=1797547022;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pCCnX0goxACcKOFKFAl2Bq0B8DbhAXV7hCJWlkawXJY=;
 b=wXbVeHrg2CQftoymm/WebDHLwmXHSrs7t31Zq0tW7ZmO8V9+kHXwJc9/KaJKMYccyd
 5J2N6KVBtkU96Xt15kXzARoa0WJBHmzU+OTNGADw54OzFqz+peJpKFz4lPkzlKYREbSv
 FcqiaY610cnF31aU4+f0sgoQTuc8zOJAIhH1pjqWwM3vMGsZ9RPsHHcuv9okeZdu2SSj
 GWjn5kdHUlG8utHeB7JiiNP+jHd1PzmyFpytGZOKuIdJfVWkk3MpchySjWJZQupOIYI9
 05b2z4ewqnWfy2d/AHuFLnEct93brygQ5vIcMzpz+IPcB/N+1hsOIyTf75zai1h16skA
 rUFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942222; x=1797547022;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pCCnX0goxACcKOFKFAl2Bq0B8DbhAXV7hCJWlkawXJY=;
 b=oHOjHctfb6wVGEC2XQwKpALqZ4kT2Lbb0EvkzArY0MC5sSbMo6tV+tUvsl858IeJ0D
 5i4Keyvp0wKvUXPEsm4ij2tEP/8P8E1dEKj/CX+PYId/ii8239J0mPJTGBzStXC6JBdI
 R+5RzusSCNnAtmjg7Xnq+oe03ztgFX2MbMMScMZV+fPDWlaSNBH0N5TP4CuOqgCSR+Q6
 qoWIu3WI60ABSMX7+T1J8Ha34BU+TRQEb0AJ42e2TAfjxMxiKhVdrdzLSC1J7ZY7rKUi
 fi2L1hb1peOJsNW1VQpCAjt+8XZA54dcBUogpR3Sc8tAUbpP574+pu/Pw6hHbfweS88y
 yPmA==
X-Gm-Message-State: APuU4Z964U56Vhma8MFICPJpLrMVzaD9hK0TtEG+9oyvG+xw9dBnH7SX
 AaruD7xknYRb9H9j24XRYc7VAIktdrpbv/ImfAS9SRycXpKhCe1x03kW
X-Gm-Gg: AZFdTZdXlmmKp0TeTsnC8H0YliDhScKQWxSrMwGgKWV1jfq6kraOGz9p6slVqF8qUvu
 G9oSuuFb7u6JNlD2jekGqD2JjuO1vMoiDD/dguQic6EcseDPlLriS5FYACzeDtAhfiexUUlIuzB
 gv5hgyfobC04aaZ2DQWQg18ISiipRpIIqzaFuBuvMEfjlsUmud+k3XpIzUt05UZQCkL8WPvI/a/
 j8ATyUTXDrgd0Ft+FDHMOMpPsLu/COPR96QuJ0+Vp20k7FzVaCdVPvELz+zLnGnd1yM9sBf1eSq
 pGLBODk3XeDI7UPIpdGJCsuIxMfIGf5nDzajx/KF6fcfrUOoFu7QA3s9JwKlB92FSnBVVEnFoq3
 YlRudbbTuQ/8Pi+6paZFJllg5KkvDtfeQzaSGdwQyqAvXnOeSE2IzjveoEzDsCiMEoXSNIdmzOj
 35S7rlBNny68ha3OexRH3SUzsd0nUrp1rVzPj2uPNJg2h9jhx6swBW9RArQhvg6VS1woFHvtC6n
 37jrxiiukqLSYDBochFJA3NX+qg03zEV0IHEo2g1Hu/L1XS/jrmAs2WQS63sfD/Mso0yk0+kbUB
 YNdExkvmCxSxrTbyBmh3KoRSB74DWOqEUTwXQr+08JUs1ZsiVDJp+aItnRey9j5/noKwdIqeDwU
 e3TqrlLWpVd2uUVGqSI8n2gJV1KUylIAGKfA/g0YnHAt/juFujxK/GmxD+IKIVcnviZQZWIvS2k
 fFW+IUE29eobQ1iBxaTCxWaMJBZBj8U8WqFWDu0d+HKd5DwikrCmftTvgLdCbu3/HBg67BkHckY
 j25
X-Received: by 2002:a05:6808:6509:b0:57f:446f:836d with SMTP id
 5614622812f47-57fc62ee3c8mr857027b6e.27.1796942221740; 
 Thu, 10 Dec 2026 14:37:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fadf54167dsm361260fac.15.2026.12.10.14.37.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:37:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 15:35:08 -0700
Subject: [PATCH v2 9/9] net: phy: add X-Powers AC200/AC300 Ethernet PHY support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-9-8a9d94a39df9@gmail.com>
References: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-0-8a9d94a39df9@gmail.com>
In-Reply-To: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-0-8a9d94a39df9@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Pranav Tilak <pranav.vinaytilak@amd.com>, 
 Sean Anderson <seanga2@gmail.com>, Andre Przywara <andre.przywara@arm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Simon Glass <sjg@chromium.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Loureiro?= <joaofl@gmail.com>, 
 Anshul Dalal <anshuld@ti.com>, kongchen <3305708832@qq.com>, 
 Chris Chen <chris-qj.chen@mediatek.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 "Lucien.Jheng" <lucienzx159@gmail.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Daniel Golle <daniel@makrotopia.org>, Peter Robinson <pbrobinson@gmail.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Lukas Schmid <lukas.schmid@netcube.li>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Heiko Schocher <hs@nabladev.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Port the mainline Linux ACx00 PHY initialization sequences to U-Boot.
Use the same Ethernet PHY package binding for fixed AC200 and AC300
packages and NVMEM-selected variants. Validate the configuration before
touching either control interface, and require a usable input clock.

Keep the link-side tuning shared and the I2C and secondary-MDIO package
controls in separate backends. Preserve the AC300 external-supply reset
sequence, apply the calibration and interface settings, and wake the PHY
before resetting it. Propagate setup failures and unwind partial starts.

Use the factory TX trim directly on AC300. Advancing a factory code of
5 to 8 would program -8 in the signed four-bit field, selecting the
weakest TX setting. Retain the three-step offset on AC200: its measured
100BASE-TX idle span was 3.2% above AC300's factory setting with the
offset, versus 4.8% below without it. If the factory or adjusted trim
is outside 0 through +7, warn and use +7 for either fuse source.

Initialize from the config callback, after U-Boot has assigned the PHY
node and interface. Leave unrelated devices with the same PHY ID on the
generic configuration path. Retain package power across network commands
because the MAC can need the RMII clock before calling PHY startup.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 MAINTAINERS                      |   3 +-
 drivers/net/phy/Kconfig          |  10 +
 drivers/net/phy/Makefile         |   1 +
 drivers/net/phy/xpowers/Makefile |   2 +
 drivers/net/phy/xpowers/ac200.c  | 146 ++++++++++++
 drivers/net/phy/xpowers/ac300.c  | 249 +++++++++++++++++++
 drivers/net/phy/xpowers/acx00.c  | 504 +++++++++++++++++++++++++++++++++++++++
 drivers/net/phy/xpowers/acx00.h  |  41 ++++
 8 files changed, 955 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 69c29dfa273..5385377fd81 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1920,10 +1920,11 @@ F:	include/xen.h
 F:	lib/sscanf.c
 F:	test/lib/sscanf.c
 
-X-POWERS AC200
+X-POWERS AC200/AC300
 M:	James Hilliard <james.hilliard1@gmail.com>
 S:	Maintained
 F:	drivers/misc/xpowers-ac200.c
+F:	drivers/net/phy/xpowers/
 F:	include/xpowers-ac200.h
 
 XTENSA
diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
index 02aeb1db977..c2f6cbcc8eb 100644
--- a/drivers/net/phy/Kconfig
+++ b/drivers/net/phy/Kconfig
@@ -358,6 +358,16 @@ config PHY_VITESSE
 config PHY_XILINX
 	bool "Xilinx Ethernet PHYs support"
 
+config PHY_XPOWERS_ACX00
+	bool "X-Powers AC200/AC300 Ethernet PHY support"
+	depends on PHY_ETHERNET_ID && CLK && DM_REGULATOR && MISC
+	select NVMEM
+	imply XPOWERS_AC200
+	help
+	  Support the Fast Ethernet PHY in AC200 and AC300 companion ICs.
+	  The Linux Ethernet PHY package binding describes the supply, clock
+	  and calibration. AC200 also needs the I2C register provider.
+
 config PHY_XILINX_GMII2RGMII
 	bool "Xilinx GMII to RGMII Ethernet PHYs support"
 	help
diff --git a/drivers/net/phy/Makefile b/drivers/net/phy/Makefile
index bd57fa005b1..effde8f7996 100644
--- a/drivers/net/phy/Makefile
+++ b/drivers/net/phy/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_PHY_TI_GENERIC) += ti_phy_init.o
 obj-$(CONFIG_$(PHASE_)PHY_TI_DP83867) += dp83867.o
 obj-$(CONFIG_PHY_TI_DP83869) += dp83869.o
 obj-$(CONFIG_PHY_XILINX) += xilinx_phy.o
+obj-$(CONFIG_PHY_XPOWERS_ACX00) += xpowers/
 obj-$(CONFIG_PHY_XILINX_GMII2RGMII) += xilinx_gmii2rgmii.o
 obj-$(CONFIG_PHY_XWAY) += intel_xway.o
 obj-$(CONFIG_PHY_ETHERNET_ID) += ethernet_id.o
diff --git a/drivers/net/phy/xpowers/Makefile b/drivers/net/phy/xpowers/Makefile
new file mode 100644
index 00000000000..605ab2bb392
--- /dev/null
+++ b/drivers/net/phy/xpowers/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-y += acx00.o ac200.o ac300.o
diff --git a/drivers/net/phy/xpowers/ac200.c b/drivers/net/phy/xpowers/ac200.c
new file mode 100644
index 00000000000..dcaaaec67f5
--- /dev/null
+++ b/drivers/net/phy/xpowers/ac200.c
@@ -0,0 +1,146 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * X-Powers AC200 Ethernet PHY package control
+ *
+ * Copyright (C) 2019 Jernej Skrabec <jernej.skrabec@gmail.com>
+ * Copyright (c) 2022 Arm Ltd. (Andre Przywara <andre.przywara@arm.com>)
+ * Copyright (C) 2026 James Hilliard <james.hilliard1@gmail.com>
+ */
+
+#include <dm.h>
+#include <linux/bitfield.h>
+#include <linux/err.h>
+#include <xpowers-ac200.h>
+
+#include "acx00.h"
+
+#define AC200_EPHY_BPS_EFFUSE_OFFSET		3
+#define AC200_EPHY_CLK_RATE_24_MHZ		24000000
+#define AC200_EPHY_CLK_RATE_27_MHZ		27000000
+
+#define AC200_SYS_EPHY_CTL0_REG			0x0014
+#define AC200_EPHY_RESET_DEASSERT		BIT(0)
+#define AC200_EPHY_SYSCLK_ENABLE			BIT(1)
+#define AC200_SYS_EPHY_CTL1_REG			0x0016
+#define AC200_EPHY_MII_IO_ENABLE			BIT(0)
+#define AC200_EFUSE_EPHY_REG			0x8004
+#define AC200_EPHY_CTL_REG			0x6000
+#define AC200_EPHY_SHUTDOWN			BIT(0)
+#define AC200_EPHY_CLK_SEL_24_MHZ		BIT(2)
+#define AC200_EPHY_PHY_ADDR_MASK			GENMASK(8, 4)
+#define AC200_EPHY_RMII_SEL			BIT(11)
+#define AC200_EPHY_BPS_EFFUSE_MASK		GENMASK(15, 12)
+
+static u16 ac200_ephy_config(const struct acx00_ephy_priv *priv)
+{
+	return priv->control_config |
+		(priv->phydev->interface == PHY_INTERFACE_MODE_RMII ?
+		 AC200_EPHY_RMII_SEL : 0) |
+		FIELD_PREP(AC200_EPHY_PHY_ADDR_MASK, priv->phydev->addr);
+}
+
+int ac200_ephy_power_on(struct acx00_ephy_priv *priv)
+{
+	u16 config;
+	int ret;
+
+	if (priv->phydev->addr > FIELD_MAX(AC200_EPHY_PHY_ADDR_MASK))
+		return -EINVAL;
+	if (priv->powered)
+		return 0;
+
+	config = ac200_ephy_config(priv);
+	/* Make a failed partial start run the complete shutdown sequence. */
+	priv->powered = true;
+
+	ret = ac200_write(priv->control, AC200_SYS_EPHY_CTL0_REG, 0);
+	if (ret)
+		return ret;
+
+	ret = ac200_write(priv->control, AC200_SYS_EPHY_CTL1_REG,
+			  AC200_EPHY_MII_IO_ENABLE);
+	if (ret)
+		return ret;
+
+	ret = ac200_write(priv->control, AC200_EPHY_CTL_REG,
+			  config | AC200_EPHY_SHUTDOWN);
+	if (ret)
+		return ret;
+
+	ret = ac200_write(priv->control, AC200_SYS_EPHY_CTL0_REG,
+			  AC200_EPHY_RESET_DEASSERT |
+			  AC200_EPHY_SYSCLK_ENABLE);
+	if (ret)
+		return ret;
+
+	return ac200_write(priv->control, AC200_EPHY_CTL_REG, config);
+}
+
+int ac200_ephy_power_off(struct acx00_ephy_priv *priv)
+{
+	int err;
+	int ret;
+
+	if (!priv->powered)
+		return 0;
+
+	ret = ac200_write(priv->control, AC200_EPHY_CTL_REG,
+			  ac200_ephy_config(priv) | AC200_EPHY_SHUTDOWN);
+	err = ac200_write(priv->control, AC200_SYS_EPHY_CTL1_REG, 0);
+	if (!ret)
+		ret = err;
+	err = ac200_write(priv->control, AC200_SYS_EPHY_CTL0_REG, 0);
+	if (!ret)
+		ret = err;
+
+	priv->powered = false;
+
+	return ret;
+}
+
+int ac200_ephy_init(struct acx00_ephy_priv *priv, ofnode package,
+		    bool has_configuration, u16 fuse)
+{
+	struct ofnode_phandle_args args;
+	ulong clock_rate;
+	s8 code;
+	int ret;
+
+	ret = ofnode_parse_phandle_with_args(package, "x-powers,ac200", NULL,
+					     0, 0, &args);
+	if (ret)
+		return ret;
+
+	if (!ofnode_device_is_compatible(args.node, "x-powers,ac200"))
+		return -EINVAL;
+
+	ret = uclass_get_device_by_ofnode(UCLASS_MISC, args.node,
+					  &priv->control);
+	if (ret)
+		return ret;
+
+	if (!has_configuration) {
+		ret = ac200_read(priv->control, AC200_EFUSE_EPHY_REG, &fuse);
+		if (ret)
+			return ret;
+	}
+
+	clock_rate = ac200_get_clock_rate(priv->control);
+	if (IS_ERR_VALUE(clock_rate))
+		return (long)clock_rate;
+	switch (clock_rate) {
+	case AC200_EPHY_CLK_RATE_24_MHZ:
+		priv->control_config = AC200_EPHY_CLK_SEL_24_MHZ;
+		break;
+	case AC200_EPHY_CLK_RATE_27_MHZ:
+		priv->control_config = 0;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	code = acx00_ephy_tx_trim(priv->phydev, fuse, AC200_EPHY_BPS_EFFUSE_OFFSET);
+	priv->control_config |= FIELD_PREP(AC200_EPHY_BPS_EFFUSE_MASK, code);
+
+	return 0;
+}
diff --git a/drivers/net/phy/xpowers/ac300.c b/drivers/net/phy/xpowers/ac300.c
new file mode 100644
index 00000000000..8d0a009d766
--- /dev/null
+++ b/drivers/net/phy/xpowers/ac300.c
@@ -0,0 +1,249 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * X-Powers AC300 Ethernet PHY package control
+ *
+ * Copyright (C) 2019 Jernej Skrabec <jernej.skrabec@gmail.com>
+ * Copyright (c) 2022 Arm Ltd. (Andre Przywara <andre.przywara@arm.com>)
+ * Copyright (C) 2026 James Hilliard <james.hilliard1@gmail.com>
+ */
+
+#include <clk.h>
+#include <linux/bitfield.h>
+#include <linux/delay.h>
+#include <linux/err.h>
+
+#include "acx00.h"
+
+#define AC300_EPHY_CONTROL_ADDR_OFFSET		16
+#define AC300_EPHY_CLK_RATE_24_MHZ		24000000
+#define AC300_EPHY_CLK_RATE_25_MHZ		25000000
+#define AC300_EPHY_CLK_RATE_27_MHZ		27000000
+#define AC300_SYS_CONTROL_REG			0x00
+#define AC300_PACKAGE_STATUS_MASK		GENMASK(11, 8)
+#define AC300_EPHY_CLK_SEL_MASK			GENMASK(7, 6)
+#define AC300_EPHY_CLK_SEL_25_MHZ		0
+#define AC300_EPHY_CLK_SEL_27_MHZ		1
+#define AC300_EPHY_CLK_SEL_24_MHZ		2
+#define AC300_EFUSE_CLK_ENABLE			BIT(5)
+#define AC300_EPHY_REG_CLK_ENABLE		BIT(4)
+#define AC300_CLKIN_GATING_ENABLE		BIT(2)
+#define AC300_EPHY_RESET_DEASSERT		BIT(1)
+#define AC300_CHIP_RESET_DEASSERT		BIT(0)
+#define AC300_PACKAGE_POR_INTERNAL_DLDO		BIT(3)
+#define AC300_PACKAGE_PHY_ADDR_MASK		GENMASK(2, 0)
+#define AC300_SYS_BIAS1_REG			0x02
+#define AC300_INTERNAL_DLDO_ENABLE		BIT(15)
+#define AC300_SYS_IO_REG			0x05
+#define AC300_MDIO_DRV_MASK			GENMASK(15, 14)
+#define AC300_MII_DRV_MASK			GENMASK(11, 10)
+#define AC300_IO_DRV_LEVEL_2			2
+#define AC300_CLKIN_PAD_ENABLE			BIT(4)
+#define AC300_EPHY_MII_IO_ENABLE			BIT(0)
+#define AC300_EPHY_CONFIG_REG			0x06
+#define AC300_EPHY_BGS_EFFUSE_MASK		GENMASK(15, 12)
+#define AC300_EPHY_RMII_SEL			BIT(11)
+#define AC300_EPHY_SHUTDOWN			BIT(0)
+
+#define AC300_SYS_CONTROL_ENABLE_BITS \
+	(AC300_EFUSE_CLK_ENABLE | AC300_EPHY_REG_CLK_ENABLE | \
+	 AC300_CLKIN_GATING_ENABLE | AC300_EPHY_RESET_DEASSERT | \
+	 AC300_CHIP_RESET_DEASSERT)
+
+#define AC300_SYS_IO_VALUE \
+	(FIELD_PREP(AC300_MDIO_DRV_MASK, AC300_IO_DRV_LEVEL_2) | \
+	 FIELD_PREP(AC300_MII_DRV_MASK, AC300_IO_DRV_LEVEL_2) | \
+	 AC300_CLKIN_PAD_ENABLE | AC300_EPHY_MII_IO_ENABLE)
+
+static int ac300_ephy_read(struct acx00_ephy_priv *priv, int reg)
+{
+	return priv->phydev->bus->read(priv->phydev->bus,
+				       priv->phydev->addr +
+				       AC300_EPHY_CONTROL_ADDR_OFFSET,
+				       MDIO_DEVAD_NONE, reg);
+}
+
+static int ac300_ephy_write(struct acx00_ephy_priv *priv, int reg, u16 value)
+{
+	return priv->phydev->bus->write(priv->phydev->bus,
+					priv->phydev->addr +
+					AC300_EPHY_CONTROL_ADDR_OFFSET,
+					MDIO_DEVAD_NONE, reg, value);
+}
+
+static int ac300_ephy_modify(struct acx00_ephy_priv *priv, int reg,
+			     u16 mask, u16 set)
+{
+	int value;
+
+	value = ac300_ephy_read(priv, reg);
+	if (value < 0)
+		return value;
+
+	return ac300_ephy_write(priv, reg,
+				(value & ~mask) | (set & mask));
+}
+
+static u16 ac300_ephy_config(const struct acx00_ephy_priv *priv)
+{
+	return priv->control_config |
+		(priv->phydev->interface == PHY_INTERFACE_MODE_RMII ?
+		 AC300_EPHY_RMII_SEL : 0);
+}
+
+static u16 ac300_ephy_reset_value(const struct acx00_ephy_priv *priv)
+{
+	return !priv->ac300_package_known || !priv->ac300_internal_dldo ?
+		AC300_CHIP_RESET_DEASSERT : 0;
+}
+
+int ac300_ephy_power_off(struct acx00_ephy_priv *priv)
+{
+	int clk_ret = 0;
+	int err;
+	int ret = 0;
+
+	if (priv->powered) {
+		ret = ac300_ephy_write(priv, AC300_EPHY_CONFIG_REG,
+				       ac300_ephy_config(priv) |
+				       AC300_EPHY_SHUTDOWN);
+		err = ac300_ephy_write(priv, AC300_SYS_IO_REG, 0);
+		if (!ret)
+			ret = err;
+		err = ac300_ephy_write(priv, AC300_SYS_CONTROL_REG,
+				       ac300_ephy_reset_value(priv));
+		if (!ret)
+			ret = err;
+
+		priv->powered = false;
+	}
+
+	if (priv->clk_enabled) {
+		clk_ret = clk_disable(&priv->clk);
+		if (!clk_ret)
+			priv->clk_enabled = false;
+	}
+
+	return ret ? ret : clk_ret;
+}
+
+int ac300_ephy_power_on(struct acx00_ephy_priv *priv)
+{
+	u8 package_status;
+	int sys_control;
+	int ret;
+
+	if (priv->powered)
+		return 0;
+	if (!priv->clk_enabled) {
+		ret = clk_enable(&priv->clk);
+		if (ret)
+			return ret;
+		priv->clk_enabled = true;
+	}
+
+	priv->powered = true;
+	ret = ac300_ephy_write(priv, AC300_SYS_CONTROL_REG,
+			       ac300_ephy_reset_value(priv));
+	if (ret)
+		goto err_power_off;
+
+	ret = ac300_ephy_write(priv, AC300_SYS_CONTROL_REG,
+			       AC300_EPHY_RESET_DEASSERT |
+			       AC300_CHIP_RESET_DEASSERT);
+	if (ret)
+		goto err_power_off;
+
+	ret = ac300_ephy_write(priv, AC300_SYS_CONTROL_REG,
+			       priv->ac300_sys_control);
+	if (ret)
+		goto err_power_off;
+
+	sys_control = ac300_ephy_read(priv, AC300_SYS_CONTROL_REG);
+	if (sys_control < 0) {
+		ret = sys_control;
+		goto err_power_off;
+	}
+
+	package_status = FIELD_GET(AC300_PACKAGE_STATUS_MASK, sys_control);
+	if ((~package_status & AC300_PACKAGE_PHY_ADDR_MASK) !=
+	    priv->phydev->addr) {
+		ret = -EINVAL;
+		goto err_power_off;
+	}
+
+	priv->ac300_internal_dldo =
+		package_status & AC300_PACKAGE_POR_INTERNAL_DLDO;
+	priv->ac300_package_known = true;
+	ret = ac300_ephy_modify(priv, AC300_SYS_BIAS1_REG,
+				AC300_INTERNAL_DLDO_ENABLE,
+				priv->ac300_internal_dldo ?
+				AC300_INTERNAL_DLDO_ENABLE : 0);
+	if (ret)
+		goto err_power_off;
+
+	ret = ac300_ephy_write(priv, AC300_SYS_IO_REG, AC300_SYS_IO_VALUE);
+	if (ret)
+		goto err_power_off;
+
+	mdelay(10);
+	ret = ac300_ephy_write(priv, AC300_EPHY_CONFIG_REG,
+			       ac300_ephy_config(priv) | AC300_EPHY_SHUTDOWN);
+	if (ret)
+		goto err_power_off;
+
+	mdelay(10);
+	ret = ac300_ephy_write(priv, AC300_EPHY_CONFIG_REG,
+			       ac300_ephy_config(priv));
+	if (ret)
+		goto err_power_off;
+
+	return 0;
+
+err_power_off:
+	ac300_ephy_power_off(priv);
+
+	return ret;
+}
+
+int ac300_ephy_init(struct acx00_ephy_priv *priv, ofnode package,
+		    u16 fuse)
+{
+	ulong clock_rate;
+	s8 code;
+	int ret;
+
+	if (priv->phydev->addr > FIELD_MAX(AC300_PACKAGE_PHY_ADDR_MASK))
+		return -EINVAL;
+
+	ret = clk_get_by_index_nodev(package, 0, &priv->clk);
+	if (ret)
+		return ret;
+	clock_rate = clk_get_rate(&priv->clk);
+	if (IS_ERR_VALUE(clock_rate))
+		return (long)clock_rate;
+	switch (clock_rate) {
+	case AC300_EPHY_CLK_RATE_24_MHZ:
+		priv->ac300_sys_control =
+			FIELD_PREP(AC300_EPHY_CLK_SEL_MASK,
+				   AC300_EPHY_CLK_SEL_24_MHZ);
+		break;
+	case AC300_EPHY_CLK_RATE_25_MHZ:
+		priv->ac300_sys_control =
+			FIELD_PREP(AC300_EPHY_CLK_SEL_MASK,
+				   AC300_EPHY_CLK_SEL_25_MHZ);
+		break;
+	case AC300_EPHY_CLK_RATE_27_MHZ:
+		priv->ac300_sys_control =
+			FIELD_PREP(AC300_EPHY_CLK_SEL_MASK,
+				   AC300_EPHY_CLK_SEL_27_MHZ);
+		break;
+	default:
+		return -EINVAL;
+	}
+	priv->ac300_sys_control |= AC300_SYS_CONTROL_ENABLE_BITS;
+
+	code = acx00_ephy_tx_trim(priv->phydev, fuse, 0);
+	priv->control_config = FIELD_PREP(AC300_EPHY_BGS_EFFUSE_MASK, code);
+
+	return 0;
+}
diff --git a/drivers/net/phy/xpowers/acx00.c b/drivers/net/phy/xpowers/acx00.c
new file mode 100644
index 00000000000..7dd9071a95c
--- /dev/null
+++ b/drivers/net/phy/xpowers/acx00.c
@@ -0,0 +1,504 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * X-Powers AC200/AC300 Ethernet PHY driver
+ *
+ * Copyright (C) 2019 Jernej Skrabec <jernej.skrabec@gmail.com>
+ * Copyright (c) 2022 Arm Ltd. (Andre Przywara <andre.przywara@arm.com>)
+ * Copyright (C) 2026 James Hilliard <james.hilliard1@gmail.com>
+ */
+
+#include <dm.h>
+#include <log.h>
+#include <malloc.h>
+#include <nvmem.h>
+#include <phy.h>
+#include <power/regulator.h>
+#include <linux/bitfield.h>
+#include <linux/delay.h>
+
+#include "acx00.h"
+
+#define ACX00_EPHY_ID				0x00441400
+
+#define ACX00_EPHY_CONFIG_CALIBRATION_MASK	GENMASK(3, 0)
+#define ACX00_EPHY_CONFIG_VARIANT_AC300		BIT(8)
+#define ACX00_EPHY_CONFIG_CALIBRATION_LOW	BIT(9)
+
+#define ACX00_EPHY_TX_TRIM_MAX			7
+
+#define ACX00_PAGE_SELECT_REG			0x1f
+#define ACX00_PAGE_SELECT_MASK			GENMASK(12, 8)
+#define ACX00_PAGE_0				0
+#define ACX00_PAGE_1				1
+#define ACX00_PAGE_2				2
+#define ACX00_PAGE_6				6
+#define ACX00_PAGE_8				8
+
+#define ACX00_PAGE0_GLOBAL_CONFIG_REG		0x13
+#define ACX00_PAGE0_XMII_RX_CLOCK_INVERT	BIT(12)
+#define ACX00_PAGE0_MDI_MODE_MASK		GENMASK(1, 0)
+#define ACX00_PAGE0_MDI_MODE_AUTO		2
+
+#define ACX00_PAGE1_APS_CONTROL_REG		0x12
+#define ACX00_PAGE1_APS_DISABLED_4S_VALUE	0x4824
+#define ACX00_PAGE1_UAPS_CONTROL_REG		0x13
+#define ACX00_PAGE1_UAPS_ENABLE			BIT(15)
+#define ACX00_PAGE1_INTELLIGENT_EEE_CONTROL_REG	0x17
+#define ACX00_PAGE1_INTELLIGENT_EEE_ENABLE	BIT(3)
+
+#define ACX00_PAGE2_TX_DATA_CONTROL_REG		0x18
+#define ACX00_PAGE2_10BT_FIR_SELECT_MASK		GENMASK(14, 12)
+
+#define ACX00_PAGE6_ADC_CONTROL_REG		0x10
+#define ACX00_PAGE6_ADC_CONTROL_LOW_CAL_VALUE	0x5523
+#define ACX00_PAGE6_AFE_RX_CONTROL_REG		0x13
+#define ACX00_PAGE6_AFE_RX_CONTROL_VALUE		0xf000
+#define ACX00_PAGE6_AFE_EQ_RX_DETECT_CONTROL_REG	0x14
+#define AC200_PAGE6_AFE_EQ_RX_DETECT_VALUE	0x708f
+#define AC300_PAGE6_AFE_EQ_RX_DETECT_VALUE	0x708b
+#define ACX00_PAGE6_AFE_EQ_RX_DETECT_LOW_CAL_VALUE 0x7809
+#define ACX00_PAGE6_TX_LEVEL_REG			0x15
+#define ACX00_PAGE6_TX_LEVEL_DEFAULT_VALUE	0x1530
+#define ACX00_PAGE6_TX_LEVEL_LOW_CAL_VALUE	0x3533
+
+#define ACX00_PAGE8_AFE_CONTROL_REG		0x18
+#define ACX00_PAGE8_AFE_CONTROL_VALUE		0x00bc
+#define ACX00_PAGE8_AUTO_CAL_CONTROL_REG		0x1d
+#define ACX00_PAGE8_AUTO_CAL_LOW_VALUE		0x0844
+
+s8 acx00_ephy_tx_trim(struct phy_device *phydev, u16 fuse, u8 offset)
+{
+	u8 code = FIELD_GET(ACX00_EPHY_CONFIG_CALIBRATION_MASK, fuse);
+	s8 factory = code & BIT(3) ? code - 16 : code;
+
+	/*
+	 * The four-bit two's complement trim wraps from maximum TX amplitude
+	 * at +7 to minimum at -8. An offset can also hide a negative factory
+	 * trim, so check the factory value as well as the sum.
+	 */
+	if (factory >= 0 && factory + offset <= ACX00_EPHY_TX_TRIM_MAX)
+		return factory + offset;
+
+	log_warning("%s:%d: TX trim fuse %#x (%d), adjusted %d; using +%d\n",
+		    phydev->bus->name, phydev->addr, code, factory,
+		    factory + offset, ACX00_EPHY_TX_TRIM_MAX);
+	return ACX00_EPHY_TX_TRIM_MAX;
+}
+
+static int acx00_ephy_read_page(struct phy_device *phydev)
+{
+	int ret;
+
+	ret = phy_read(phydev, MDIO_DEVAD_NONE, ACX00_PAGE_SELECT_REG);
+	if (ret < 0)
+		return ret;
+
+	return FIELD_GET(ACX00_PAGE_SELECT_MASK, ret);
+}
+
+static int acx00_ephy_write_page(struct phy_device *phydev, int page)
+{
+	return phy_write(phydev, MDIO_DEVAD_NONE, ACX00_PAGE_SELECT_REG,
+			 FIELD_PREP(ACX00_PAGE_SELECT_MASK, page));
+}
+
+static int acx00_ephy_modify_paged(struct phy_device *phydev, int page,
+				   int reg, u16 mask, u16 set)
+{
+	int oldpage;
+	int ret;
+
+	oldpage = phy_select_page(phydev, page);
+	if (oldpage < 0)
+		return phy_restore_page(phydev, oldpage, 0);
+
+	ret = phy_modify(phydev, MDIO_DEVAD_NONE, reg, mask, set);
+
+	return phy_restore_page(phydev, oldpage, ret);
+}
+
+static int acx00_ephy_read_configuration(ofnode package, u16 *configuration,
+					 bool *present, size_t min_len)
+{
+	struct nvmem_cell cell;
+	u8 buf[sizeof(*configuration)] = {};
+	int ret;
+
+	*present = ofnode_stringlist_search(package, "nvmem-cell-names",
+					    "configuration") >= 0;
+	if (!*present) {
+		*configuration = 0;
+		return 0;
+	}
+
+	ret = nvmem_cell_get_by_name_nodev(package, "configuration", &cell);
+	if (ret)
+		return ret;
+	if (cell.size < min_len || cell.size > sizeof(buf))
+		return cell.size > sizeof(buf) ? -ERANGE : -EINVAL;
+
+	ret = nvmem_cell_read(&cell, buf, cell.size);
+	if (ret)
+		return ret;
+
+	*configuration = buf[0];
+	if (cell.size == sizeof(buf))
+		*configuration |= (u16)buf[1] << 8;
+
+	return 0;
+}
+
+static int acx00_ephy_select_variant(ofnode package,
+				     enum acx00_variant *variant,
+				     u16 *configuration, bool *present)
+{
+	bool selectable;
+	bool fixed_ac300;
+	int ret;
+
+	selectable = ofnode_device_is_compatible(package,
+						 "x-powers,acx00-ephy-package");
+	fixed_ac300 = ofnode_device_is_compatible(package,
+						  "x-powers,ac300-ephy-package");
+	if (!selectable && !fixed_ac300 &&
+	    !ofnode_device_is_compatible(package,
+					 "x-powers,ac200-ephy-package"))
+		return -ENODEV;
+
+	ret = acx00_ephy_read_configuration(package, configuration, present,
+					    selectable || fixed_ac300 ? 2 : 1);
+	if (ret)
+		return ret;
+	if ((selectable || fixed_ac300) && !*present)
+		return -EINVAL;
+
+	if (selectable)
+		*variant = *configuration & ACX00_EPHY_CONFIG_VARIANT_AC300 ?
+			ACX00_VARIANT_AC300 : ACX00_VARIANT_AC200;
+	else
+		*variant = fixed_ac300 ? ACX00_VARIANT_AC300 :
+			ACX00_VARIANT_AC200;
+
+	if (!selectable && *present &&
+	    !!(*configuration & ACX00_EPHY_CONFIG_VARIANT_AC300) !=
+	    (*variant == ACX00_VARIANT_AC300))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int acx00_ephy_get_regulator(ofnode package, struct udevice **vcc)
+{
+	struct ofnode_phandle_args args;
+	int ret;
+
+	ret = ofnode_parse_phandle_with_args(package, "vcc-supply", NULL, 0,
+					     0, &args);
+	if (ret)
+		return ret;
+
+	return uclass_get_device_by_ofnode(UCLASS_REGULATOR, args.node, vcc);
+}
+
+static int acx00_ephy_power_off(struct acx00_ephy_priv *priv)
+{
+	int supply_ret = 0;
+	int ret;
+
+	if (priv->variant == ACX00_VARIANT_AC300)
+		ret = ac300_ephy_power_off(priv);
+	else
+		ret = ac200_ephy_power_off(priv);
+
+	if (priv->supply_enabled) {
+		supply_ret = regulator_set_enable_if_allowed(priv->vcc, false);
+		if (!supply_ret)
+			priv->supply_enabled = false;
+	}
+
+	return ret ? ret : supply_ret;
+}
+
+static int acx00_ephy_power_on(struct acx00_ephy_priv *priv)
+{
+	int ret;
+
+	if (!priv->supply_enabled) {
+		ret = regulator_set_enable_if_allowed(priv->vcc, true);
+		if (ret)
+			return ret;
+		priv->supply_enabled = true;
+		mdelay(10);
+	}
+
+	if (priv->variant == ACX00_VARIANT_AC300)
+		ret = ac300_ephy_power_on(priv);
+	else
+		ret = ac200_ephy_power_on(priv);
+	if (ret)
+		acx00_ephy_power_off(priv);
+
+	return ret;
+}
+
+static int acx00_ephy_vendor_config(struct acx00_ephy_priv *priv)
+{
+	struct phy_device *phydev = priv->phydev;
+	u16 afe_eq_rx_detect;
+	u16 tx_level;
+	u16 global_config;
+	int oldpage;
+	int ret = 0;
+
+	afe_eq_rx_detect = priv->variant == ACX00_VARIANT_AC300 ?
+		AC300_PAGE6_AFE_EQ_RX_DETECT_VALUE :
+		AC200_PAGE6_AFE_EQ_RX_DETECT_VALUE;
+	tx_level = ACX00_PAGE6_TX_LEVEL_DEFAULT_VALUE;
+	global_config = FIELD_PREP(ACX00_PAGE0_MDI_MODE_MASK,
+				   ACX00_PAGE0_MDI_MODE_AUTO);
+	if (priv->xmii_rx_clock_inverted)
+		global_config |= ACX00_PAGE0_XMII_RX_CLOCK_INVERT;
+
+	ret = acx00_ephy_modify_paged(phydev, ACX00_PAGE_0,
+				      ACX00_PAGE0_GLOBAL_CONFIG_REG,
+				      ACX00_PAGE0_XMII_RX_CLOCK_INVERT |
+				      ACX00_PAGE0_MDI_MODE_MASK,
+				      global_config);
+	if (ret)
+		return ret;
+
+	if (priv->variant == ACX00_VARIANT_AC300 &&
+	    priv->use_low_calibration_tuning) {
+		afe_eq_rx_detect =
+			ACX00_PAGE6_AFE_EQ_RX_DETECT_LOW_CAL_VALUE;
+		tx_level = ACX00_PAGE6_TX_LEVEL_LOW_CAL_VALUE;
+	}
+
+	oldpage = phy_select_page(phydev, ACX00_PAGE_1);
+	if (oldpage < 0)
+		goto out_restore_page;
+
+	ret = phy_write(phydev, MDIO_DEVAD_NONE,
+			ACX00_PAGE1_APS_CONTROL_REG,
+			ACX00_PAGE1_APS_DISABLED_4S_VALUE);
+	if (ret)
+		goto out_restore_page;
+	ret = phy_modify(phydev, MDIO_DEVAD_NONE,
+			 ACX00_PAGE1_UAPS_CONTROL_REG,
+			 ACX00_PAGE1_UAPS_ENABLE, 0);
+	if (ret)
+		goto out_restore_page;
+	ret = phy_modify(phydev, MDIO_DEVAD_NONE,
+			 ACX00_PAGE1_INTELLIGENT_EEE_CONTROL_REG,
+			 ACX00_PAGE1_INTELLIGENT_EEE_ENABLE, 0);
+	if (ret)
+		goto out_restore_page;
+
+	ret = acx00_ephy_write_page(phydev, ACX00_PAGE_2);
+	if (ret)
+		goto out_restore_page;
+	ret = phy_modify(phydev, MDIO_DEVAD_NONE,
+			 ACX00_PAGE2_TX_DATA_CONTROL_REG,
+			 ACX00_PAGE2_10BT_FIR_SELECT_MASK, 0);
+	if (ret)
+		goto out_restore_page;
+
+	ret = acx00_ephy_write_page(phydev, ACX00_PAGE_6);
+	if (ret)
+		goto out_restore_page;
+	ret = phy_write(phydev, MDIO_DEVAD_NONE,
+			ACX00_PAGE6_AFE_EQ_RX_DETECT_CONTROL_REG,
+			afe_eq_rx_detect);
+	if (ret)
+		goto out_restore_page;
+	ret = phy_write(phydev, MDIO_DEVAD_NONE,
+			ACX00_PAGE6_AFE_RX_CONTROL_REG,
+			ACX00_PAGE6_AFE_RX_CONTROL_VALUE);
+	if (ret)
+		goto out_restore_page;
+	if (priv->variant == ACX00_VARIANT_AC300 &&
+	    priv->use_low_calibration_tuning) {
+		ret = phy_write(phydev, MDIO_DEVAD_NONE,
+				ACX00_PAGE6_ADC_CONTROL_REG,
+				ACX00_PAGE6_ADC_CONTROL_LOW_CAL_VALUE);
+		if (ret)
+			goto out_restore_page;
+	}
+	ret = phy_write(phydev, MDIO_DEVAD_NONE,
+			ACX00_PAGE6_TX_LEVEL_REG, tx_level);
+	if (ret)
+		goto out_restore_page;
+
+	ret = acx00_ephy_write_page(phydev, ACX00_PAGE_8);
+	if (ret)
+		goto out_restore_page;
+	if (priv->variant == ACX00_VARIANT_AC300 &&
+	    priv->use_low_calibration_tuning) {
+		ret = phy_write(phydev, MDIO_DEVAD_NONE,
+				ACX00_PAGE8_AUTO_CAL_CONTROL_REG,
+				ACX00_PAGE8_AUTO_CAL_LOW_VALUE);
+		if (ret)
+			goto out_restore_page;
+	}
+	ret = phy_write(phydev, MDIO_DEVAD_NONE,
+			ACX00_PAGE8_AFE_CONTROL_REG,
+			ACX00_PAGE8_AFE_CONTROL_VALUE);
+
+out_restore_page:
+	return phy_restore_page(phydev, oldpage, ret);
+}
+
+static int acx00_ephy_full_config(struct acx00_ephy_priv *priv)
+{
+	int ret;
+
+	ret = acx00_ephy_power_on(priv);
+	if (ret)
+		return ret;
+
+	/* Reset can be acknowledged in power-down without restarting the PHY. */
+	ret = phy_modify(priv->phydev, MDIO_DEVAD_NONE, MII_BMCR, BMCR_PDOWN, 0);
+	if (ret)
+		goto err_power_off;
+
+	ret = phy_reset(priv->phydev);
+	if (ret)
+		goto err_power_off;
+
+	ret = acx00_ephy_vendor_config(priv);
+	if (ret)
+		goto err_power_off;
+
+	ret = genphy_config_aneg(priv->phydev);
+	if (ret)
+		goto err_power_off;
+
+	return 0;
+
+err_power_off:
+	acx00_ephy_power_off(priv);
+
+	return ret;
+}
+
+static int acx00_ephy_init_package(struct phy_device *phydev,
+				   struct acx00_ephy_priv *priv)
+{
+	ofnode package;
+	bool has_configuration;
+	u16 configuration;
+	u32 base_addr;
+	int ret;
+
+	package = ofnode_get_parent(phydev->node);
+	if (!ofnode_valid(package))
+		return -EINVAL;
+
+	ret = ofnode_read_u32(package, "reg", &base_addr);
+	if (ret || base_addr != phydev->addr)
+		return -EINVAL;
+
+	ret = acx00_ephy_select_variant(package, &priv->variant,
+					&configuration,
+					&has_configuration);
+	if (ret)
+		return ret;
+
+	ret = acx00_ephy_get_regulator(package, &priv->vcc);
+	if (ret)
+		return ret;
+
+	priv->use_low_calibration_tuning =
+		priv->variant == ACX00_VARIANT_AC300 &&
+		configuration & ACX00_EPHY_CONFIG_CALIBRATION_LOW;
+	priv->xmii_rx_clock_inverted =
+		ofnode_read_bool(package, "x-powers,xmii-rx-clock-inverted");
+
+	if (priv->variant == ACX00_VARIANT_AC300)
+		return ac300_ephy_init(priv, package, configuration);
+
+	return ac200_ephy_init(priv, package, has_configuration, configuration);
+}
+
+static int acx00_ephy_config(struct phy_device *phydev)
+{
+	struct acx00_ephy_priv *priv;
+	ofnode package;
+	int ret;
+
+	if (!ofnode_valid(phydev->node))
+		return genphy_config(phydev);
+	package = ofnode_get_parent(phydev->node);
+	if (!ofnode_valid(package) ||
+	    (!ofnode_device_is_compatible(package,
+					 "x-powers,ac200-ephy-package") &&
+	     !ofnode_device_is_compatible(package,
+					  "x-powers,ac300-ephy-package") &&
+	     !ofnode_device_is_compatible(package,
+					  "x-powers,acx00-ephy-package")))
+		return genphy_config(phydev);
+
+	if (phydev->interface != PHY_INTERFACE_MODE_MII &&
+	    phydev->interface != PHY_INTERFACE_MODE_RMII)
+		return -EINVAL;
+
+	if (phydev->priv) {
+		/* Apply a newly selected MII/RMII interface before resetting. */
+		ret = acx00_ephy_power_off(phydev->priv);
+		if (ret)
+			return ret;
+		return acx00_ephy_full_config(phydev->priv);
+	}
+
+	priv = calloc(1, sizeof(*priv));
+	if (!priv)
+		return -ENOMEM;
+	priv->phydev = phydev;
+
+	ret = acx00_ephy_init_package(phydev, priv);
+	if (ret)
+		goto err_free;
+
+	phydev->priv = priv;
+	ret = acx00_ephy_full_config(priv);
+	if (ret)
+		goto err_free;
+
+	return 0;
+
+err_free:
+	phydev->priv = NULL;
+	free(priv);
+
+	return ret;
+}
+
+static int acx00_ephy_startup(struct phy_device *phydev)
+{
+	struct acx00_ephy_priv *priv = phydev->priv;
+	int ret;
+
+	if (!priv)
+		return genphy_startup(phydev);
+
+	if (!priv->powered) {
+		ret = acx00_ephy_full_config(priv);
+		if (ret)
+			return ret;
+	}
+
+	return genphy_startup(phydev);
+}
+
+U_BOOT_PHY_DRIVER(xpowers_acx00) = {
+	.name = "X-Powers AC200/AC300 EPHY",
+	.uid = ACX00_EPHY_ID,
+	.mask = 0xfffffff0,
+	.features = PHY_BASIC_FEATURES,
+	.config = acx00_ephy_config,
+	.startup = acx00_ephy_startup,
+	/* The MAC may need the PHY's RMII clock before its next startup call. */
+	.shutdown = genphy_shutdown,
+	.read_page = acx00_ephy_read_page,
+	.write_page = acx00_ephy_write_page,
+};
diff --git a/drivers/net/phy/xpowers/acx00.h b/drivers/net/phy/xpowers/acx00.h
new file mode 100644
index 00000000000..e1c706cb386
--- /dev/null
+++ b/drivers/net/phy/xpowers/acx00.h
@@ -0,0 +1,41 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __XPOWERS_EPHY_H
+#define __XPOWERS_EPHY_H
+
+#include <clk.h>
+#include <dm/ofnode.h>
+#include <phy.h>
+
+enum acx00_variant {
+	ACX00_VARIANT_AC200,
+	ACX00_VARIANT_AC300,
+};
+
+struct acx00_ephy_priv {
+	struct phy_device *phydev;
+	struct udevice *control;
+	struct udevice *vcc;
+	struct clk clk;
+	enum acx00_variant variant;
+	u16 control_config;
+	u16 ac300_sys_control;
+	bool use_low_calibration_tuning;
+	bool xmii_rx_clock_inverted;
+	bool clk_enabled;
+	bool ac300_package_known;
+	bool ac300_internal_dldo;
+	bool supply_enabled;
+	bool powered;
+};
+
+s8 acx00_ephy_tx_trim(struct phy_device *phydev, u16 fuse, u8 offset);
+int ac200_ephy_power_on(struct acx00_ephy_priv *priv);
+int ac200_ephy_power_off(struct acx00_ephy_priv *priv);
+int ac300_ephy_power_on(struct acx00_ephy_priv *priv);
+int ac300_ephy_power_off(struct acx00_ephy_priv *priv);
+int ac200_ephy_init(struct acx00_ephy_priv *priv, ofnode package,
+		    bool has_configuration, u16 fuse);
+int ac300_ephy_init(struct acx00_ephy_priv *priv, ofnode package,
+		    u16 fuse);
+
+#endif

-- 
2.53.0

