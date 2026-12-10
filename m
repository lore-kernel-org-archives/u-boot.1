Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EDE606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 02:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H9dw/RvU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxaU3mUS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A210840BD3;
	Thu, 10 Dec 2026 02:06:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gTNFaRwU3_8G; Thu, 10 Dec 2026 02:06:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C526240BE0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796868378;
	b=P+ykuK+ogAAWAzQEvp6WErYxSsCGgXa5Dr5lIs8konW/5WhSvh42xd1W8HNcfkZa8wXc
	 eO5uTXKpPpk4gaZgT7XtcQXrTRvSxAaEcScBC+9AHcQgXEdvYNBcn9okBRmolQqv/k7pK
	 oVG/swH6DKfo/2Oc/9CrHYNgmeve3ZBMNgAJnnhafjLSnQbT21jo7Pz07UYYinloGs5C+
	 qdpEkqfO6YjE1eMcfGImjaoVKDX6H2KrpiastblZXtTaSeSiaR9tx7TpFgv66jADc9bwG
	 1to5IMdNsd+QI5FI9a76m9vUYtdWOsdDEnPteI1lKw3TYTFGqLMWcjzVBc1TFwCjjBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796868378;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AY4/aVN//qYfnw3bWDP9caIRr8cmXJMuKNWASee003w=;
	b=GZvdWXOzI7+OUVIuVquDGARpCokeak2uB9gjVHgChykuQfK6baIbUk57UqatYgUiDjoM
	 JDixUyZoqkQ/Cy+cb4q7xBuT1cBD+LfksuT/6BG0cPckuRfeWk+OhkVad7CnzX/yn7mB0
	 5AP+RhRU5GaLIMdcWXY6dZ8nR7A090+7LgidAUIbNQ8gKaE1mbDXvpWucC/96kq60aJo0
	 5P0UhY/fKRX/VugvscW/LMZU8KuIqXtXBrji60tCIQ4tFKpklB+p+8mxRWLnqNGaoAw6H
	 WiF7p00e2UnO+FjfElvUyRbIrnoiy/vKCQEGrxD15Sma/GnGum0E7Jnc1AjbzbFVsSQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796868378;
	bh=AY4/aVN//qYfnw3bWDP9caIRr8cmXJMuKNWASee003w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H9dw/RvUr+hj/0eXqhyqDDKLSIiZI5cCAtoTMVMgClWZI3NhGFtwU1HJnRCN2LnWn
	 QEg3SDy3x7ceOugYM0wBTWfdVnMrKF4S3Q2GxMwpufsUPRWipn8vvVE1LVNIy4sVkv
	 Lm5dGDUZu82ZZwLYGt5Ll11gvJBTpJDiiMC/kmiSdhpySVb/ykJuYp8Bc00OYsibIi
	 wJX0P/Yd+pZ2GvMDwr9fnQ7qcB8p2NQ9FurD+DgDbjMLsEV0+911NQmRkeLN8spnHQ
	 hlOdX/xLuZgfgc0e/h8Fxd+5NlE2MTz/CaPX92Q/NxXE5IN4hehKcNWZAbEmZkjqzr
	 ye90t2EHmJgcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C526240BE0;
	Thu, 10 Dec 2026 02:06:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D70F025E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:00:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BCECC83D4A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:00:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8v4cAF-mbD7C for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 02:00:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CED5783D15
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=pmazzini@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=mxaU3mUS
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CED5783D15
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:00:44 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bc0b273d2dso11749905e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 18:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796868043; x=1797472843;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AY4/aVN//qYfnw3bWDP9caIRr8cmXJMuKNWASee003w=;
 b=mxaU3mUS5LjzR9scLqnmVoldRdi1yAOYIaYu19pcGARTAJdu+Cvpi7m4jN2vXjJj26
 O1oAhKImJA5HXIuYMt9CKHYhWkd+T2kfKOJx3Ti0VboVP+OgbFSIVSmIbKXvR9rKwbUx
 m2BXAioAgjx+O1r72TdnyHc3bQzWLBVGYi37fzyXiWvQZlRi09V12pxnwFz0+qe2ip8t
 fDxRskTbxwkDhhunFvMSHXzi5SCJ0nSvxfMCWgDkpxgOZsMwXrV5IggAtzcU1TazksV3
 JTcyr00FThOPjO4xNRpLL/saJjAs/hxe/XaxAn+GhxR3gLS6BP4UnPPVIKklA+xipKNh
 mrjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796868043; x=1797472843;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AY4/aVN//qYfnw3bWDP9caIRr8cmXJMuKNWASee003w=;
 b=qkkHwv1RMksZx5tHgu3BfuALn+eyeXyAEE9Wupv6Qs/64zNTgGdH0di/Iuvwewp9TN
 Ghx0bxc0nPXw6KiL6UQvez3m9yoLn6x/F7rLo1689z8E3tnL4a5JCpMz+yyjbLPnwy2s
 p6lZz+kp9ZSxh9bDPMYvWiioDJF/h1//OcWWDqhecaw0RyTM5RWKAbCedZUHKTrtuinz
 iDkrmUrCqSDUNN07K7zRNTKDKoRFX8qeaw/JXWKqDOwWpW5c4yD4gC1YvT+VuUlzb+VT
 EunTafWE7eqKU/Ej4gY/KPmvxLECGkvJBdjWxk0brZDjpMCPh+b95jbttWRQRIoSPNRg
 YvOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEO5n6x87GxtmFzdCwBALkJWLbaIobHNUt5TKAGsY2slc6+h8+8b1XOBj4QY1iHzVYD2oPTnDQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z92lH/af6xbuuC6z8qpGnE9VY+0AF1HgmmIkmBLsZkaU03/t/Ao
 Al5gyJYKG/peybImoN/iZR4IKeq2U7cWRhgnz6qPlJS7l4etNUOEhfp5
X-Gm-Gg: AZFdTZcOzywTfC1MfbXooZvqu75iz1K5YwdJaiFpj+iTQwDoBbkiCGqxRm6VROkp0Id
 MtNhHQdK3XRxUc53pgaI/JY7FwsnVicnjlIqogxeSeGWJMwYqzd7YDpEKBVwWxaRHP/i/lBNaxY
 bRYkmhNKEOzkWNbvi9RSu9sK7vipOYnSxtmTfSFF/VATlcI05Z3DGi55IfBv2E5n/Y3GN23vQDJ
 VnNPUxZOjoNLCUeCJMxZqdM4rwgT3IzXj3yTdvnfMVbSQuWEdi6vIpNRqj8OxpCfzZ+hsvpzOTf
 nlWKUNCNdA5b2XCan0+lkuDTxb6wJcauM2pUmvB4TJK78o69xNTxbUh8LO+g+9fRkfLBPWW3Y0A
 /CyLMYTTsgf0CA4/ptQBiyMr13WLdk82+yjQcktYdgP338nwgfhf8TooFpVEI2cvtyqMwm6NIeI
 Fw5Q9Y8U57sXxTChKnulMs2ZqFYoMEtdHt3x9GorIq/uXXlqCX842Q6daWCC3E5mifc9HxV428M
 7ZF8biIGfi3taUlkU5fp/Im4gyWYibSQDMjoUbvroX/BhTSF9bnu2jGOh2zpIJX+GYdeoIxpAY3
 WreN+fcxpqc95WaOenHvDFR13KF4mH/mUlOv7ce7OHHIVQy9dxgz5w==
X-Received: by 2002:a05:600c:6385:b0:4bb:6c5e:b006 with SMTP id
 5b1f17b1804b1-4bc0ece5bcbmr72392445e9.3.1796868042909; 
 Wed, 09 Dec 2026 18:00:42 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e167be0598sm3994172f8f.3.2026.12.09.18.00.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 18:00:40 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Lukasz Majewski <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, Pablo Mazzini <pmazzini@gmail.com>
Subject: [PATCH 3/3] phy: rockchip-inno-usb2: Add support for RK3128
Date: Thu, 10 Dec 2026 02:00:09 +0000
Message-ID: <20261210020009.323501-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210020009.323501-1-pmazzini@gmail.com>
References: <20261210020009.323501-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 02:05:56 +0000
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

Add the RK3128 USB2 PHY configuration, with the register layout used by
the Linux driver.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 drivers/phy/rockchip/phy-rockchip-inno-usb2.c | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-inno-usb2.c b/drivers/phy/rockchip/phy-rockchip-inno-usb2.c
index f80b2789333..0159dd6ab58 100644
--- a/drivers/phy/rockchip/phy-rockchip-inno-usb2.c
+++ b/drivers/phy/rockchip/phy-rockchip-inno-usb2.c
@@ -361,6 +361,22 @@ bind_fail:
 	return ret;
 }
 
+static const struct rockchip_usb2phy_cfg rk3128_phy_cfgs[] = {
+	{
+		.reg = 0x17c,
+		.clkout_ctl	= { 0x0190, 15, 15, 1, 0 },
+		.port_cfgs	= {
+			[USB2PHY_PORT_OTG] = {
+				.phy_sus	= { 0x017c, 8, 0, 0, 0x1d1 },
+			},
+			[USB2PHY_PORT_HOST] = {
+				.phy_sus	= { 0x0194, 8, 0, 0, 0x1d1 },
+			}
+		},
+	},
+	{ /* sentinel */ }
+};
+
 static const struct rockchip_usb2phy_cfg rk3308_phy_cfgs[] = {
 	{
 		.reg = 0x100,
@@ -544,6 +560,10 @@ static const struct rockchip_usb2phy_cfg rk3588_phy_cfgs[] = {
 };
 
 static const struct udevice_id rockchip_usb2phy_ids[] = {
+	{
+		.compatible = "rockchip,rk3128-usb2phy",
+		.data = (ulong)&rk3128_phy_cfgs,
+	},
 	{
 		.compatible = "rockchip,rk3308-usb2phy",
 		.data = (ulong)&rk3308_phy_cfgs,
-- 
2.53.1

