Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CD1606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 21:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hWHk9AlC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZyKjYNh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE03E809A7;
	Mon, 28 Dec 2026 21:22:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OeQD1WkyYLMc; Mon, 28 Dec 2026 21:22:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1B44280A79
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798492947;
	b=JslehT25tgTTnRpyzg8H3GchPshnGE3KSsXti/a32M21f8bnRSuPyjG+CmuI6G8IZFyL
	 YGPI+tudIUoMd+ypgdivFZEynnM11wFnvqG3b8bgEfwdJPMIt+ms9ebn5I5s4X5Z8aWTv
	 yzlmYIa6nicVZfknMTGQGnKMYKUxxveQhh+O/TjdMVttltLWKkxcK7lymoUZuwR0EByHQ
	 2BI3esUpklxtDoidwc0ITmEPpyxO0GHH0yx7LoqEBcdhNXcK45wfC36nU77ZHrEuxVc0G
	 1BSYFipIo2UTgayONidz2Kc8EoIvQY3knMNCGXImpKCAlI2nsbLkOBl6rMfTcUG+oPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798492947;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6XUUYCf/gxCCk/QV6wX/259YRIfTHCdOPIPXz96cn4Q=;
	b=bxFg4ZEuLXxpcdcH10JNB7kTwH9tlGOwC69EsBCasi/rt68Yb8hoWlIbv5rKCop+8Kjq
	 Y7a5F9v5LYZLRAnbVrR7DTQNusohWFwDlFuQfxg8ybgcMXps1cBund5aoWtfz0nPam3I4
	 Bg3GiAFo9YPPkX+q3fvoz+dS/uhFfHldhktJauaKShcKqkdiL/IgkR5emUYMPv8z7U25Z
	 5KiXSycB51OArDKuEK/AhE7kVyQAbeJyg0VvCOW2pc5IneMkVjN3XU1S1dPcSkuLhawWL
	 cxUpZwyRIEz8glRR5YcGVKhxD6s1zXh6tf55Ce5uvRJNT+lNyUUcupDGcxpCmhpMRCw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798492947;
	bh=6XUUYCf/gxCCk/QV6wX/259YRIfTHCdOPIPXz96cn4Q=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hWHk9AlCM2oBPg6b0YKKsvMWOEdvY8Za7drdHZvLXXDhelHr5G/UDJ+CZvmPZy/J4
	 Ld61gUCmedigKydg4XMZ3TiJzSM94d6zr3FvSImXXLhiCk2GS2CYw/x9fFaihWZo6B
	 y5tQHFClhAmtM0mhaHiFW5Oeu9d9Twe2tKlcSW6B0I8NMttNImzs/ioGMYh8LXUb4W
	 H1D4oLotjwu7Mc2vbu06hvGl+GToGpGWcPgxeBwSD6TmsnQjSCvn83Fv2sCinPcGFZ
	 kzToS8L+/E02vxt5ITO8hyR93KATblA44nclNIAD0/U/zwEl1rekIxuyBYNHTZyG0i
	 wPgOyWwsAR8/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1B44280A79;
	Mon, 28 Dec 2026 21:22:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8FF6743
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 21:18:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8D6C2404E0
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 21:18:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oqdtxCKheRSA for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 21:18:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A6C76404D0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:31::6"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a00:1450:4864:31::6;
 helo=mail-wm2-x06.google.com; envelope-from=alex092lap@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=PZyKjYNh
Received: from mail-wm2-x06.google.com (mail-wm2-x06.google.com
 [IPv6:2a00:1450:4864:31::6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A6C76404D0
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 21:18:51 +0000 (UTC)
Received: by mail-wm2-x06.google.com with SMTP id
 5b1f17b1804b1-4bdb5f7068aso12748475e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 13:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798492730; x=1799097530;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6XUUYCf/gxCCk/QV6wX/259YRIfTHCdOPIPXz96cn4Q=;
 b=PZyKjYNhGDwoxT1MiK0bQBqINfW/qhzomEJSgaH7hrtiNUyakYpN/gf6g56p8QraFL
 8gmgXdeGqPuBknp7QunHix5btNjb8QMobtFRftrDyY+P6Cd5wCeqlUgl6bhuiDfzFIpl
 wxiRWLg/d2rJZ+ua/OGSDoTWQ6GgeY/KP2fBkr8xzS/ZyVsG4Q19JOGGmyj7iBo0ZwT2
 r0KtsuXYmvk2p8H3kRw25CmvE98hXVcayTYmSshkblmQvBpl8lRukZzx2XWUsozqmJh+
 7nXb+ucrGy9OcDmA3vFtfYZEWDP+RilzWcivrGjJD+r4MeozaOz1RDaWA34LHJwNzX65
 mQUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798492730; x=1799097530;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6XUUYCf/gxCCk/QV6wX/259YRIfTHCdOPIPXz96cn4Q=;
 b=XoIy2JOuEASAznTzgqERiwsYCC0P3GmmcXWi/x66zLLOkwMkiv0wZejrR4vlN2W01l
 N9Pm1OvETayEKQb8pKZ5ljMKoogiHABr3KITqfEday+3mbtDjnRzYlqtzCRrRug8i22r
 IfpfODUidTQDCGbOtt0zPrnp7wEVG7q2PkPLJz0HVLNvXcJF+KYi5QX8nqYctw3lWgHh
 EsM6RYka4Ol6cZjQiMHehp5ZCaqAir/j8o/w5RFu+qFD8GZev1r+VVSpOIwTtXuN0OTW
 DOamohto3Ub3/E+U2DOvhjm/DPXEELA6L3SaZ54jEIbzBKZZLI1alRSI14Wl1npTjY3o
 QHbA==
X-Gm-Message-State: AB4q+uEVzRMRyZTnP2Tp4AG9dVlWOpj9WUkxCDwNnB4m8pAyrq0RpvQL
 9wRtVRhEbw12+wry1mkYhit8zWxVQ+MSIcTl9CHnPIhsnafr29manP0v3ugPS9XC4YcVDw==
X-Gm-Gg: AZFdTZd2l2yWv87u/HaxkdFjTDX258ZZDzHEgihQYvHs439eUo5A3XubssAXANYtVVJ
 qFPZ1/5Ijz4fQEMkBLcULLXrxgh+xxvw6aPJqX7H/X0PeHfBY6SkcgZoI05+o77jSsvImjERZzW
 5Y1gCcMMaskLEap92hBgl6XjhvZHNoBD5ZimxxIjvL8tZ45GDpGdYhqZytN2AA1l/mGkZe+ov6J
 oaqaOdKOAwTKKUmh0oCgC7itybOav5s1JsNES0vWYjgn5Au823rRGEYgR7kWwifiKF+SsyazgHF
 EN2SLjdZfWO3/tgKaV8FctXC/K+vFch9m2V+J2NMrVw8bvQrksPrszezaj4qO3xuxLSJv6TtZzl
 jdu4FrMZgYaSsTuRB39RmfEZSniK4u8zbRslOcJWp6CJ8sWiwikRX2mDzm0odrE/bcYJ8qdu41n
 QfD2Mgc7fiH6zlPCCNFiQyy44/RYbdtGUi5diDTjIpT9pC+QyqcKT0kWZvpxWe2NdV/b0b3sejF
 Itm8xey/eQnMyiuezCJXgYunraqgKRhwiT6AIJbo7ZDxw134mVbFWVu+vKm0dXIv6RKjQsx1jsm
 kq3YJHK/AETdDYOcwD8rxKBAnzhfIYNNqqFCqiKgvX9FYGz9AdFtW/ayefwVAkXyRwjwXPB8Uti
 LPF0PeiGoyY+WTy3uUh1DoOAWOCRioxHzF/NwhBQcq45X7fzuXvWtoXs=
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id
 5b1f17b1804b1-4bdcf8beb35mr337901175e9.10.1798492730047; 
 Mon, 28 Dec 2026 13:18:50 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm44520904f8f.33.2026.12.28.13.18.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 13:18:49 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: jerome.forissier@arm.com, trini@konsulko.com,
 Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH] net: phy: wake up a PHY that was left powered down
Date: Mon, 28 Dec 2026 23:18:46 +0200
Message-ID: <20261228211846.468086-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 28 Dec 2026 21:22:26 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linux sets BMCR_PDOWN when it suspends a PHY or closes the interface, and
the bit can survive a restart. genphy_config_aneg() only restarts the
autonegotiation when the advertisement has changed, or when it was off or
the PHY was isolated. A powered down PHY stays off, and the link times out:

  Waiting for PHY auto negotiation to complete... TIMEOUT !

Treat BMCR_PDOWN like BMCR_ISOLATE and clear it.

Tested on an Orange Pi 4 Pro (YT8531) with the interface closed in Linux
before the restart.

Found and fixed with an AI coding assistant (Claude).

Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 drivers/net/phy/phy.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index cb4fba93..20e037f0 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -162,8 +162,8 @@ int genphy_restart_aneg(struct phy_device *phydev)
 
 	ctl |= (BMCR_ANENABLE | BMCR_ANRESTART);
 
-	/* Don't isolate the PHY if we're negotiating */
-	ctl &= ~(BMCR_ISOLATE);
+	/* Don't isolate or power down the PHY if we're negotiating */
+	ctl &= ~(BMCR_ISOLATE | BMCR_PDOWN);
 
 	ctl = phy_write(phydev, MDIO_DEVAD_NONE, MII_BMCR, ctl);
 
@@ -193,14 +193,16 @@ int genphy_config_aneg(struct phy_device *phydev)
 	if (result == 0) {
 		/*
 		 * Advertisment hasn't changed, but maybe aneg was never on to
-		 * begin with?  Or maybe phy was isolated?
+		 * begin with?  Or maybe phy was isolated, or the previous
+		 * system has left it powered down?
 		 */
 		int ctl = phy_read(phydev, MDIO_DEVAD_NONE, MII_BMCR);
 
 		if (ctl < 0)
 			return ctl;
 
-		if (!(ctl & BMCR_ANENABLE) || (ctl & BMCR_ISOLATE))
+		if (!(ctl & BMCR_ANENABLE) ||
+		    (ctl & (BMCR_ISOLATE | BMCR_PDOWN)))
 			result = 1; /* do restart aneg */
 	}
 

base-commit: 76e22b74997a8346a8b63cb51d92fb73041d01a3
-- 
2.56.1

