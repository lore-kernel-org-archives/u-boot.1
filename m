Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A23606A325
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 10:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j0O6SolN;
	dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=Dwco1O/f
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA2EB606B8;
	Mon, 30 Nov 2026 10:16:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TM47yRgVHVRr; Mon, 30 Nov 2026 10:16:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3BDF6606EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796033786;
	b=mKh+SxpwCz3tU8iDo+FM1tHZL0DHsNNiS4ebG1stFoM8MaThCO3rTpRXGFBHr+S/N+PV
	 7rWuI8HYkWB6Ym2Eu/dIP1mn45KLR5KrfQLH37ZKdw8gEJdJBtBdPjhO3ES8Cb0psIOui
	 ihMzBpqJ1aA5Wp6HtJEP2Vg8zODLYKOXEK9a6dbZQAm/Z5eMRTwU+g3W1Zmx60360Yv/y
	 46yTPBXJwWCP/vNbaMDmcZMO+pF5jJnLf1Cnrx8AdzzROrts/KggBXKS522IJyQeshurI
	 OiRJyYAtyEVwLr7az4y2LhmaF7h4+Fxyy86zAQBa6uKlL2W3HQ2NYGGta6mDMA6MEuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796033786;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JqolGGq+yXFYC0U/iuhRmIVoAdSdVsg3++RkPhqZEYQ=;
	b=icyEaZjsenO55TUTb6cOVq6KU4dgS1btrG/UxpS4xZlHwgJKflkJ8Z+MW/eYb1+okrz7
	 DVkGxpvegzvmvcKqO5h80Y0/gyZDUtnOoo677IsXpNha/YsxtfbgEXSBiuKb3UgxkrJJ0
	 toEBeXNMxOI8VQycAmDEfwcSzw0e/q+KQCgt/mXOwMgZY0AcS3flZUtv76J3ShYggRHj6
	 F8MGCTvZ9EPsz/i8Z8+xt4sxlKUF08yvUo7fX5Gn2P+UPv252IAfADQpJFYS+w0Xy0T3q
	 ZZjLQKJqlrpAs27UFKVC7QdMqPUfMvvdaw+bPwZ2YdiEMUPyq74QsZiKSKP17RnD/uw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796033786;
	bh=JqolGGq+yXFYC0U/iuhRmIVoAdSdVsg3++RkPhqZEYQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j0O6SolN65/2Xg5KElG0w7uhEIy14FL0d9ZQUqay05sc4+fpuHRqS8mdlQhNRC4cc
	 N9KDY95MbbbbgJ0WpcSs7IbO+5IGOZDE2mdsJu3y1Q4VG2kykpVixU3w28VkfAF5xj
	 nIYnl3jyY4+CL2gNKvFNSziXYZb8nRK3jZ/WhvDqX67ANpxYmkuDEq/Q+XK9XwsBFI
	 wYC0dT1KYPZqBvoIN9GO0gKfbGCJOvUjmF0kxXBLQ3fSulNwnFJxZdsErly9hsw7Uz
	 devD6s7ZMZe9aWn8PXA0dVS/XTnhWoYWYVolTpFPtrDmP0Nq6D2RUeiBV1/oQzmB9x
	 X7P/zmSoEqi5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3BDF6606EB;
	Mon, 30 Nov 2026 10:16:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E860B26D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:16:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CEAD840072
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:16:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sRIP2kfyhMbJ for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 10:16:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 463D040064
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::535"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::535; helo=mail-pg1-x535.google.com;
 envelope-from=advaitd@mechasystems.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=mechasystems.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com
 header.a=rsa-sha256 header.s=google header.b=Dwco1O/f
Received: from mail-pg1-x535.google.com (mail-pg1-x535.google.com
 [IPv6:2607:f8b0:4864:20::535])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 463D040064
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:16:22 +0000 (UTC)
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso5822195a12.0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 02:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mechasystems.com; s=google; t=1796033782; x=1796638582;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JqolGGq+yXFYC0U/iuhRmIVoAdSdVsg3++RkPhqZEYQ=;
 b=Dwco1O/fmwb5KGm+/mJ/5HnKkyRKpPIYshxxO96CSz0bTsZXKfA9kW/O84iIZY1Fni
 /clKF2JL3pd5KU/WN8pziAP3hZD+ycQnKhH7+DZZGeHlL33/K67un30SSGBX2M6GXphw
 Zs0P1br69tB+d98nWWrBXXlrQ7NOnF0LWC5+6MAkwkFXbhaSuV1i0+bwTIIJMHAhvY8d
 tIUYSyQllOQg3I9Q31AvyzXgv+GYKF3MTgvqQaNie6OZQxEig88CgJI8Vx5RpLftZDOC
 lLXOCk0jSFn6bg92C8liyb4ZnUiHPqLiXkkTIKvRJKcjDccSa/RF0BCKaI0idIH4Zr2C
 DQwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033782; x=1796638582;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JqolGGq+yXFYC0U/iuhRmIVoAdSdVsg3++RkPhqZEYQ=;
 b=UkMOtr22mxGtRKtXJgdcvLOed0QX7hSgOSyByt0HzSJ/9vcOycmgQRyH8wwwOYs7Iv
 1XzXJP+XthhCeKBy2swkviH4Tsa9a3cwf5B+z7RnMY69hzqrR5ahq6xEQKq/x0VJvxv7
 d//ZPvN2VOXpA7IiEoK7OuLU4mWeADqnfKC5uPo/mssdRqkdNyJpbVw8U5nz3Vp2CGQ3
 DPnDDTZ0ykEQ33E2SySnuSoVuhYPKp34HxGLUO5ZgItBhEKtblnnx8Mn1UKUKwGohVPb
 zx2TGsBsFFFkzTiduBHx5x6TjdbZi89BNx9EO/eF5qP06dThzObqLRJagdfNOKEebJrt
 z32g==
X-Forwarded-Encrypted: i=1;
 AL+hErHQxxOmLyB67d208Q/Y3UceEGfoev0nlwcu/eRChkW8/u/eWI9yZ3n15cvbHag47VEPgF2YfxM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8TuTaMMmX58W2NydDnlIVRXJzddoarGx1UxbrQhUDX+p84IuAv
 6JYbYkTaaNhkgMTRHQ9GKM6+/0fWLcpTFecXqne/1YCfLQsHyatW6cjMz8xlbDgnoxY=
X-Gm-Gg: AZFdTZdJbpBJEybb/XMIOVxCMmp0sdDow/z7aIJ3kcKA9gchlVu69gzPFeRoYoiA81o
 0sw3OeBRTo7tWpkOGwD8QzFoFL19saO95TKHjsQb+erxFwg6Dr/bZlJMoJRyksJT2VSvEn1+BNJ
 S3Nniy8HN5fLGvvEvZvJ4/1cCytGgtuQ7PAaVH3lSEGiwnloW4WkUFpxvzxVG/T/8g4QrwnKDS0
 EHqoW8zTdSv3fvPNQKAD5wPjBTTjGN+hKuvsESmzN9GUUILVAteSBlN3luv0V4jiX/lUSya15pC
 I57GBiaw+o6QwbDFRbimBiTRhdcDXM4mrwltg1QFfSgcxNoV37PUD1gRC7lKD0tbewOWoZUbCo9
 0QhuTF8qoCqwYZZykv3reqJ8xcXGnyluM7Zw6qwqfXXIkxIknzefGjYp/h9ghb2jKhbgl1/G9NO
 zrPKWgZWqwyLr2rhCIlSNTdPR0946fEJAZtnC5CDKGZPOaAK8dcnpiRkAcFG3vyMExVFy+Zoo+Q
 1CJXPTFHMfCRvXmdxCDLCftZpbRsGME2yV/UY8tvPwdmKQNXOQJbwP9RNvnK+kA3h8jJQx4E+wm
 D3V8+oJfnTk/mybFpikWPS54vchZ
X-Received: by 2002:a05:6a21:8210:b0:3e2:86b6:9be1 with SMTP id
 adf61e73a8af0-4014d4557f4mr35991599637.70.1796033782425; 
 Mon, 30 Nov 2026 02:16:22 -0800 (PST)
Received: from [192.168.1.227] ([2a09:bac1:36e0:1a10::2a7:a0])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cf5bsm17511282b3a.52.2026.11.30.02.16.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:16:22 -0800 (PST)
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Mon, 30 Nov 2026 15:45:29 +0530
Subject: [PATCH 2/3] power: domain: imx8m: add i.MX8MP MIPI PHY1 power domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-imx8mp-mipi-dsi-pd-v1-2-5f4fe604564f@mechasystems.com>
References: <20261130-imx8mp-mipi-dsi-pd-v1-0-5f4fe604564f@mechasystems.com>
In-Reply-To: <20261130-imx8mp-mipi-dsi-pd-v1-0-5f4fe604564f@mechasystems.com>
To: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 Tom Rini <trini@konsulko.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Peng Fan <peng.fan@nxp.com>, Marek Vasut <marex@nabladev.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Advait Dhamorikar <advaitd@mechasystems.com>
X-Mailer: b4 0.14.3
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

The i.MX8MP GPC domain table has no entry for
IMX8MP_POWER_DOMAIN_MIPI_PHY1.

Add the domain using the bit layout from the Linux gpcv2 driver.

Signed-off-by: Advait Dhamorikar <advaitd@mechasystems.com>
---
 drivers/power/domain/imx8m-power-domain.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/power/domain/imx8m-power-domain.c b/drivers/power/domain/imx8m-power-domain.c
index a3ef49aa67c..a3ec00cd7d8 100644
--- a/drivers/power/domain/imx8m-power-domain.c
+++ b/drivers/power/domain/imx8m-power-domain.c
@@ -41,6 +41,7 @@
 #define IMX8MP_USB2_PHY_A53_DOMAIN		BIT(5)
 #define IMX8MP_USB1_PHY_A53_DOMAIN		BIT(4)
 #define IMX8MP_PCIE_PHY_A53_DOMAIN		BIT(3)
+#define IMX8MP_MIPI_PHY1_A53_DOMAIN		BIT(2)
 
 #define IMX8MP_GPC_PU_PGC_SW_PUP_REQ		0x0d8
 #define IMX8MP_GPC_PU_PGC_SW_PDN_REQ		0x0e4
@@ -65,6 +66,7 @@
 #define IMX8MP_USB2_PHY_Pxx_REQ			BIT(3)
 #define IMX8MP_USB1_PHY_Pxx_REQ			BIT(2)
 #define IMX8MP_PCIE_PHY_SW_Pxx_REQ		BIT(1)
+#define IMX8MP_MIPI_PHY1_SW_Pxx_REQ		BIT(0)
 
 #define GPC_M4_PU_PDN_FLG			0x1bc
 
@@ -100,6 +102,7 @@
 
 #define IMX8MN_PGC_OTG1			18
 
+#define IMX8MP_PGC_MIPI1		12
 #define IMX8MP_PGC_PCIE			13
 #define IMX8MP_PGC_USB1			14
 #define IMX8MP_PGC_USB2			15
@@ -272,6 +275,14 @@ static const struct imx_pgc_domain_data imx8mn_pgc_domain_data = {
 
 #ifdef CONFIG_IMX8MP
 static const struct imx_pgc_domain imx8mp_pgc_domains[] = {
+	[IMX8MP_POWER_DOMAIN_MIPI_PHY1] = {
+		.bits = {
+			.pxx = IMX8MP_MIPI_PHY1_SW_Pxx_REQ,
+			.map = IMX8MP_MIPI_PHY1_A53_DOMAIN,
+		},
+		.pgc = BIT(IMX8MP_PGC_MIPI1),
+	},
+
 	[IMX8MP_POWER_DOMAIN_PCIE_PHY] = {
 		.bits = {
 			.pxx = IMX8MP_PCIE_PHY_SW_Pxx_REQ,

-- 
2.56.1

