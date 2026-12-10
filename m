Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDE0606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 07:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w8da8dtH;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=RxiG0mC9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E3E924041A;
	Thu, 10 Dec 2026 07:28:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0HU7Hl5Q7j1n; Thu, 10 Dec 2026 07:28:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AAC374047C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796887725;
	b=S0TRifpvuZk1g5Q/OHwEkF7I4b/Tx8QR8XvlhXyyZ9HPgSiVV9iplMysxhxPhoEINstj
	 lcPj8qAgcp3MtAZG7p0MdSnToq7eMZMl98lR7VqAQJSthhQYuCN7F3xXxfmfzxq6+7+xf
	 hmsQpDQMlSdpY12qEZKYfC71aFV5/U04u5WUhksjGqNa+edQvcj9M2ySnExAW9/xRt62w
	 jlK5nQdbsuMn1PaE4ZR0XJsiYn4H3ToSeMrZ0RROxECZ2pp2UZQSmTR4cvoIUD3A9EurG
	 IZQA5DwVfHNAva+iWfsr34C4ZgpQZkafAd+RHGWoWiqPwX9zfA70OXzJZISIkFQJzVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796887725;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Virus-Scanned:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pL3hr4wwAPIPA3Y4WhvDzBTp7+u347KMh2gprvsQBxY=;
	b=RwZk3EZX1wLlOJ0vRRCZ9fxLbPGeOqmD1Ml96Ifm3NVYw/b/Ju5e523lvT4q913Ulb36
	 +zvFnPPWqvrleD0XKiU2+Yttbk7HhZx/baPJGg5tTvaDrflVGAIb4tOBilGkT4DSeOCuH
	 gzETXppzEcuJxS8Z0Bki0FugQRcpOW37sflEkr34CG/X14s0jzVk3V0078VWuZKqs1KcF
	 1D06fJfmWOwLLZdDLAoYhmbJ9TgGZZ3iRIa/Evd+S2nkqTaq/EZ8G/r9SgdeVcgCN62V2
	 QqtLbfiTeCGOjrhdfRnI1WzZpwZ9v/WXg2yPd9bSItewVBfPETnms912LY37729ja3g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796887725;
	bh=pL3hr4wwAPIPA3Y4WhvDzBTp7+u347KMh2gprvsQBxY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w8da8dtHF5iOH9APipk6bR8NoeFS1qtyJm4VhkNIc/vwiSgW607EyKkoqOETmktDd
	 qdiiLyqyy9QDg4YY1jLMwcsHJdHVDUhE6o9QIa0w0Oqa0ibivc6HcfqkOQW9i6lT2i
	 VaBaIE3C41zj1F6o1WkLCHQMCrbEWRnnmwgFT5tAupckq+Ly5iqsGXKLDzy3d8fDx7
	 7PobFkrObg6Wj1tXyesH2EasYb7HWUgUIgmM8V78a62kQybfas5Rdfd8Sa0lY80dBE
	 rpO6S1UY6GUczzOyIaMY0tyxoobhYCwsTBCdSBxMKhhBw3DJk+uh8OTByR0ag+tMaP
	 AmJKYvEBS5haA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AAC374047C;
	Thu, 10 Dec 2026 07:28:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DD631317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:28:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C2F0440042
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:28:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F7ezIUEX4RbO for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 07:28:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8C66F400FF
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=188.40.3.216
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=188.40.3.216;
 helo=www537.your-server.de; envelope-from=max.merchel@ew.tq-group.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ew.tq-group.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com
 header.a=rsa-sha256 header.s=default2602 header.b=RxiG0mC9
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8C66F400FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=ew.tq-group.com; s=default2602; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID;
 bh=pL3hr4wwAPIPA3Y4WhvDzBTp7+u347KMh2gprvsQBxY=; b=RxiG0mC9pu9KX/o+SW1iDEzNnw
 K35wPdxID+3qi5RIn6Ehprzwb8hDSmxSf0eV2/nXG9NRt/RKFc44KWV+XVBslJRTRw4dm5GoAHbTQ
 wwFqi1JaU023jkaf4p1v76+4r9l/I/XWUU3zAROaga+/iAXOxwrZlAqtyoGOtrVFYOmBQcOxDq2zd
 Bluc9SrBCBUqRCm/ZahzTy72dk8E9tIlLYU8fE81tamxoqjwkXfbFO8XomQDUZOI94XK67sXAopzP
 WLclOLK2S/IHB6H9V/Ob4L/ydayo+aCYCqQgrczvgiP2AgjrX8nmvKxlR2tclhfcHRSEN/XtA/IOU
 D0o+TFqw==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
 by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96.2) (envelope-from <Max.Merchel@ew.tq-group.com>)
 id 1xbYa0-0003fX-0S; Thu, 10 Dec 2026 08:28:39 +0100
Received: from localhost ([127.0.0.1])
 by sslproxy03.your-server.de with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <Max.Merchel@ew.tq-group.com>)
 id 1xbYZy-000I03-2t; Thu, 10 Dec 2026 08:28:38 +0100
From: Max Merchel <Max.Merchel@ew.tq-group.com>
Date: Thu, 10 Dec 2026 08:28:36 +0100
Subject: [PATCH 1/3] boards: tqma6_mba6: Check environment configuration
 before returning values
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-tqma6-uuu-v1-1-6b6d2fa2a91d@ew.tq-group.com>
References: <20261210-tqma6-uuu-v1-0-6b6d2fa2a91d@ew.tq-group.com>
In-Reply-To: <20261210-tqma6-uuu-v1-0-6b6d2fa2a91d@ew.tq-group.com>
To: u-boot@lists.u-boot-project.org, u-boot@ew.tq-group.com
Cc: Tom Rini <trini@konsulko.com>, Paul Gerber <Paul.Gerber@tq-group.com>, 
 Markus Niebel <Markus.Niebel@ew.tq-group.com>, 
 Max Merchel <max.merchel@ew.tq-group.com>, 
 Alexander Feilke <alexander.feilke@ew.tq-group.com>, 
 Max Merchel <Max.Merchel@ew.tq-group.com>
X-Mailer: b4 0.14.3
X-Virus-Scanned: Clear (ClamAV 1.4.7/28206/Wed Dec  9 07:24:59 2026)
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

Check whether the corresponding environment configuration is enabled before
returning a value that is only available with that configuration.

Signed-off-by: Max Merchel <Max.Merchel@ew.tq-group.com>
---
 board/tq/tqma6/tqma6_mba6.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/board/tq/tqma6/tqma6_mba6.c b/board/tq/tqma6/tqma6_mba6.c
index 136c75b6dc8..f600c1e3882 100644
--- a/board/tq/tqma6/tqma6_mba6.c
+++ b/board/tq/tqma6/tqma6_mba6.c
@@ -111,12 +111,19 @@ enum env_location env_get_location(enum env_operation op, int prio)
 	u32 bmode = imx6_src_get_boot_mode();
 	u8 imx6_bmode = (bmode & IMX6_BMODE_MASK) >> IMX6_BMODE_SHIFT;
 
+	if (prio) {
+		if (IS_ENABLED(CONFIG_ENV_IS_NOWHERE))
+			return ENVL_NOWHERE;
+		else
+			return ENVL_UNKNOWN;
+	}
+
 	switch (imx6_bmode) {
 	case IMX6_BMODE_SD:
 	case IMX6_BMODE_ESD:
 	case IMX6_BMODE_MMC:
 	case IMX6_BMODE_EMMC:
-		if (prio == 0)
+		if (IS_ENABLED(CONFIG_ENV_IS_IN_MMC))
 			return ENVL_MMC;
 		break;
 	case IMX6_BMODE_SERIAL_ROM:
@@ -127,20 +134,19 @@ enum env_location env_get_location(enum env_operation op, int prio)
 		case IMX6_BMODE_ECSPI3:
 		case IMX6_BMODE_ECSPI4:
 		case IMX6_BMODE_ECSPI5:
-			if (prio == 0)
+			if (IS_ENABLED(CONFIG_ENV_IS_IN_SPI_FLASH))
 				return ENVL_SPI_FLASH;
 			break;
 		default:
-			if (prio == 0)
-				return ENVL_NOWHERE;
 			break;
 		}
 	default:
-		if (prio == 0)
-			return ENVL_NOWHERE;
 		break;
 	}
 
+	if (IS_ENABLED(CONFIG_ENV_IS_NOWHERE))
+		return ENVL_NOWHERE;
+
 	return ENVL_UNKNOWN;
 }
 

-- 
2.53.0

