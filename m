Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5095606A31F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aPsiLC9J;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QbjO1Eoe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B31A36073B;
	Mon,  7 Dec 2026 16:55:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LnMABSqu5lCG; Mon,  7 Dec 2026 16:55:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F1B836073F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662538;
	b=KEcGm0x30P1NbrVrcoF/yxZv+X4Vanl+31QcPj2y0gmAMl16cOp7+RRKijFLD+IrUoMa
	 KKm+NNu4jaypLiMyM3NpgPWS7I3GDM/V2ehOikfEL5hbrRq1O/UJqzzWDjQ07ytCQSchb
	 7TMCOuE9mgK1z4FwR7Y/lgmdLABE+OmD7fEEoFj64GGLzEpmoy00maSk0/C/bSHyeEZNS
	 GDbfZcoIy8P2tzIdLsbbQ6FodPI9+Qh59AvLbXb2VWHevexIJH0jXApUMabHRS6j8d0Oc
	 dtkwqHRTjxaS/4UXzJw/LSLJxmtwo8+21GAi6/nEnyCj6fY1q8V+Ie2qxJMotldMaNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662538;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xrRsfAbbMs7iYJgidOiB35qKJf5bVQ2BRW1r1JJHTjo=;
	b=OdwveAvx8f2pMftzdaUzb3Mfe4O3su3nJl2dFm23q2ykIs6FAZQGFkQCP5ImMqBOnVuz
	 /y9qn7R1w4yuVAUafOlp5nExPUhCpvc9ipYHlLNlSqqJ1GVtx7fyHkvOB9z1H3dmpj5e+
	 UotQGX7Le7nbFs820iR3fvMTqY5Wik3xu19/Zg9hn/9lpWDJWdwpZj+445Rqm41+Ns1+K
	 cqmJgvtSF/+L5+MByoyq3sG3DKvKXGCD+4BbgCCOBYtkPVs5gAd5+x1yR7yaT/vfUExt+
	 ufGgo5dzRipCnysvWbnyqmiXPL0tabbaKoU1mWivseN6L4yrvpUptvuhbiZ188OMTxA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QbjO1Eoe;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662538;
	bh=xrRsfAbbMs7iYJgidOiB35qKJf5bVQ2BRW1r1JJHTjo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aPsiLC9JW825LWNdqOzGvkLGP+CX4pO7ENPDkHPzsVejIqw78lOkigoqRCYM2exBF
	 gg6rMrrl8IrfTI8ZMh90PPwLHOcSreDgl3crpOmSNEzIMyHJtcXWICqEbY+5SWp3w+
	 nHd7QGFggV9bbLnlNbJYptadXN55Au3upNHtoeEFMP8/k/fm1G1ODYjQTE7Znz2qNM
	 T8tU3Wo0rSxrqeuAH8XABhacsWcyrEOH8eOKx4P8BJLReX+9RC1gVZfKGB5GkDYICk
	 dk2SiW6FURYRZr03FT0UFOkDIUpGBEf0eRTeLaZEE/Owzz/0PE4z+D/Z3Ta/uC42lX
	 sP17TF+mtRgYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1B836073F;
	Mon,  7 Dec 2026 16:55:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C1DFB6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4D8146074D
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LD1IAUhrT0L3 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 54C7D6070C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=QbjO1Eoe
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 54C7D6070C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:26 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so2669294f8f.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662524; x=1797267324;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xrRsfAbbMs7iYJgidOiB35qKJf5bVQ2BRW1r1JJHTjo=;
 b=QbjO1EoeVgAvdilieiYnsJIqq45z3RMIHEZrgEPYhKQYBPLjsezs0AL1r7qHgRXX2x
 pY6Imd3XzNCafFKgzEOntb/0pwcgqFKPpMy6z3WqSlXWTu9LtrEKEoQMEyJmse78bD6i
 HNN2Evx4LGzQX6lTss+tTikLll5EO8UDSSnXU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662524; x=1797267324;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xrRsfAbbMs7iYJgidOiB35qKJf5bVQ2BRW1r1JJHTjo=;
 b=QqpzwIRESVlrWbFb4vzrYO55EXXoUXsEnAb2b8cpqhmdrL6Y++MKDM4ofaGUmeWKBb
 X3dCkXenzmYJOc25Jg88g7NkqT6mQLURjqJ+sBzDYUQ8yY4QcZD92ISaXjzH5ElRyZE4
 9ipfsYKnOTTsFLPj+yG4ohbyRHL/CTjeNEj8N0rHKOf+NU5naRpagaf3YiqMJjHulYt2
 F35n3SZGEyxUxMuXQkColZOTpbj3PLTlOBAtfTVUhLB6t+fGoe/hHDMjdhjjNOtNX0k0
 xyzHSh8r7VKaEq+f84gLHbFgptpLyoTj9d3KUXP2wopwxQfRCSG4ToRaQx+yN5Twx8eU
 uX4g==
X-Gm-Message-State: AB4q+uH2rzY/1NRcUIfOdVzuzkfexKqRp+qt8B2m3cZdXz7RiYchNoZ6
 Pa5SSHnGMlo/MBGd0cy3B5llOpPDfepJY/q0KKwgui9O/6MCYYxvun/yqllUBoCDA+mjMj9/chq
 KIkbq
X-Gm-Gg: AZFdTZdmFjPhfSQs+H+8i4Q+B6aqIhM/Zth7AwuoqxDiD4vAs+N8srm7vkBpVJfhfC5
 Dh4MK2kcMUzxsbcFB0UKtT/0/vyVpvuYxB2nRSrVbr62odMHhNVwfeKTRSDMzXaW/FD0Ar9yHI3
 5EGG2m+v+84xBjk8pgtpIt8zg2NGN4FBoClhNtuLqI4GJFULd42s5vRXJyRXZSlhibvjMcMzSvM
 5d7B60WTRriJ6Ti+iofJ9QMmIF3XifpuCRNiZp+3GOCRW/UaMjcYWuzYXzSLsV4Ax8rABz2xEgp
 EFxBPVfM8pZguaJjoHW8TV9ZKXt3bQtkjOw8NMzHyaAU7LakcFY/+izc55MJoBIf+W110k4Wsez
 eJvs5qenc9QkPfLQhb5utWTotkxeEGKNZBImMGbHKqsnUxt50CO34Q/6hgL6CgJLaow+0/dwwmQ
 quUftG+G2JSS47cC+MYY7jYeDjM52/fdJrn7xz+3Tm/mZykda4d22kOTaMeHQIY0QX1aoKywbED
 PnE3Vrk1x8+ts9RsSM64aY+7g3yqkYHr3J8tRE3cGPPGT5Mt54mckQpRU1YMIfsq+iJbTDS09gd
 /zMRsOR5wfIbdVRaMPgAvexIilnbtdbcr0S3all+RcAsR0wILhZMG3G4gVQL6Xy696Jep4gch9E
 KpvUZSurU1sd1LFbqHsRaW6dkhprza62bG2qXPg5BAaEtLO41gTZytnE9qLfHJYnG5aOPTcI07P
 prX7vHQ0g9A/QwA4gmb5bz+L0P8g==
X-Received: by 2002:a05:6000:27ce:b0:48e:2bdc:5e5e with SMTP id
 ffacd0b85a97d-4d1ea4b344cmr16902764f8f.29.1796662524457; 
 Mon, 07 Dec 2026 08:55:24 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dbf82ff3adsm4717316f8f.19.2026.12.07.08.55.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:23 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, Fabio Estevam <festevam@gmail.com>,
 linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Minkyu Kang <mk7.kang@samsung.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 12/12] video: bridge: samsung: support simple frame-buffer
Date: Mon,  7 Dec 2026 17:54:59 +0100
Message-ID: <20261207165503.1402830-13-dario.binacchi@amarulasolutions.com>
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

If you want to pass the frame-buffer to the kernel, the video output is
initialized by U-Boot, and kept by the kernel. The patch does not turn
off the power domains or disable the peripheral if you want to support
such feature.

Co-developed-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/video/bridge/samsung-dsi-host.c | 9 +++++++++
 drivers/video/bridge/samsung-dsim.c     | 3 +++
 2 files changed, 12 insertions(+)

diff --git a/drivers/video/bridge/samsung-dsi-host.c b/drivers/video/bridge/samsung-dsi-host.c
index 7e72e617711e..b5e91f419589 100644
--- a/drivers/video/bridge/samsung-dsi-host.c
+++ b/drivers/video/bridge/samsung-dsi-host.c
@@ -1288,6 +1288,7 @@ static void samsung_dsi_set_standby(struct samsung_dsi *dsim, bool standby)
 	samsung_dsim_write(dsim, DSIM_MDRESOL_REG, mdresol);
 }
 
+#if (!IS_ENABLED(CONFIG_VIDEO_DT_SIMPLEFB))
 static void samsung_dsi_disable_clock(struct samsung_dsi *dsim)
 {
 	u32 reg;
@@ -1301,6 +1302,7 @@ static void samsung_dsi_disable_clock(struct samsung_dsi *dsim)
 	reg &= ~DSIM_PLL_EN;
 	samsung_dsim_write(dsim, DSIM_PLLCTRL_REG, reg);
 }
+#endif
 
 static inline struct samsung_dsi *host_to_dsi(struct mipi_dsi_host *host)
 {
@@ -1525,6 +1527,12 @@ static int samsung_dsi_enable(struct udevice *dev)
 	return 0;
 }
 
+#if IS_ENABLED(CONFIG_VIDEO_DT_SIMPLEFB)
+static int samsung_dsi_disable(struct udevice *dev)
+{
+	return 0;
+}
+#else
 static int samsung_dsi_disable(struct udevice *dev)
 {
 	u32 intsrc;
@@ -1542,6 +1550,7 @@ static int samsung_dsi_disable(struct udevice *dev)
 
 	return 0;
 }
+#endif
 
 struct dsi_host_ops samsung_dsi_ops = {
 	.init = samsung_dsi_init,
diff --git a/drivers/video/bridge/samsung-dsim.c b/drivers/video/bridge/samsung-dsim.c
index 5a366fa976c5..531303617989 100644
--- a/drivers/video/bridge/samsung-dsim.c
+++ b/drivers/video/bridge/samsung-dsim.c
@@ -158,5 +158,8 @@ U_BOOT_DRIVER(samsung_dsim) = {
 	.remove				= samsung_dsim_remove,
 	.probe				= samsung_dsim_probe,
 	.ops				= &samsung_dsim_ops,
+#if IS_ENABLED(CONFIG_VIDEO_DT_SIMPLEFB)
+	.flags				= DM_FLAG_LEAVE_PD_ON,
+#endif
 	.priv_auto		= sizeof(struct samsung_dsim_priv),
 };
-- 
2.43.0

