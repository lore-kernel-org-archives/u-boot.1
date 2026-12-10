Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6B6606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 12:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Mk1X3nld;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=Yrsejy4Z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 01B25605AC;
	Thu, 10 Dec 2026 12:58:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u5iw44PPli7v; Thu, 10 Dec 2026 12:58:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4F67160684
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796907485;
	b=VdxUGm2BpY88v3xwyURRA287o+YsXPDkrNM4XKRY4UBoZsuYcgJQ+KpZYI2FD+DHucQ3
	 NdLBdD9tm/V2i1erc/mgI1o3ry0YRhIuFbrdGCC0fzXmNzuYhvA+YsycdoC3orx1sJ/hu
	 R/qQc1l8sFKnLH4ZI9pIxE2siFxnidown3uMpMr2xCQrGsVVikwAxlGybPcjU07fLUUxx
	 x5oNrSRqIWRvJlfCL5MUlx1CpjWtdlN0BSr4Czs9zqE5SJyx1tbwrcnaCiNS+FZ9MlFu1
	 TpqWJqA3K7HxpEIyjkYFS+hwbgKbYCIYRoYAG+6cTeFQoI+z0/h16PG+si++jWX5utA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796907485;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Virus-Scanned:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5vETV181ke7KUE/3mvv9kAhSBGycDqKZyDehvO4pa2Q=;
	b=o3HN4zLd8uZHPCkgNMrANNXE6cAmmPybzSyiG34cYqdy3Dex39YIFCeF4wPls+JkjoLg
	 +z4CFILFidb22FlBu9e2rfMdTPwh5Rgajs/sCut69uRbxJn9S8EjqO9xzzAFS26U9CtxC
	 Uj04TzY4rjSv+pWRifEIf3tvwZFZ+XHByrIjN38FcHxkturdIcZUWhdxU7mEEjR2Y0H5s
	 vqg2x3XmoKfQPXT8c4D/4vnsma0evPVZzhUHj6joaAJWNrahpBZKcdIKX9WDYVmnk/C+E
	 XH+F9iKIHNlMqPWsKBEI/vtl7GGyL7PIwzgMnrkLa2HV6pYKBnUGzkpzDXzlneYSlWA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=Yrsejy4Z;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796907485;
	bh=5vETV181ke7KUE/3mvv9kAhSBGycDqKZyDehvO4pa2Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Mk1X3nldhmYKt+8zHixOus9PzzYPRiYMb71lbI/m5QqIxvaXAlPbZnkRFhvhyoqUS
	 IwWoCQq3BjW6RUxmIx5E1cTeEZmbvhpyk5EOhWgREUgECak4obhwWrepRENv9nt3KA
	 CRSrkLwZXaV1/ZIwkJP9+3xMtIuLHUNNTT2DwNGMeIJZVnMulkDWtE8FEd41JFniGz
	 qDGsn6l1NMGk7q0Vn5HjfTh7dVonctDJ+Bu7w8vlKZWB885OPrZWNEyqqMMpnBkqeG
	 GBcxufx190pUoa44WtFb/04cOf+WWh5DlE6OwFzfVz/X8LvwMlv7ELadOjj5OgiYjg
	 83gactv0Li3HQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F67160684;
	Thu, 10 Dec 2026 12:58:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8473F778
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:58:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 66FFA60697
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:58:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id evAybiCmlin0 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 12:58:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3E6C1605D3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=188.40.3.216
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=188.40.3.216;
 helo=www537.your-server.de; envelope-from=max.merchel@ew.tq-group.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ew.tq-group.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com
 header.a=rsa-sha256 header.s=default2602 header.b=Yrsejy4Z
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3E6C1605D3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=ew.tq-group.com; s=default2602; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID;
 bh=5vETV181ke7KUE/3mvv9kAhSBGycDqKZyDehvO4pa2Q=; b=Yrsejy4ZlwJEDOcPfvdePSugk4
 7TNko+XtJD3U7CLhbNWCrf9g7Nja0Ts1fvsPe1Xr2SNEXQXkBpmlYtR9dMORPUU5v9tr/BuSeB5Fl
 +XtVzpRN5UgOwJqf5Aztl/wb5wII6YcwgmfaYSCu1WreFA02q7MyLMXy2jTRQsEPYEFa8nZrplegQ
 jfuUCom3FUsHRgew83tHxltCJoXvyrLoqGxcEjpcicnRJZ2Rqb2f76M53fDhaYCY3TPBqooDncY/+
 Ly8g8LFhew1KzesqJyD7c9fcHIir9Gc9eUJi5J222R8htJbn1mk2So1p8iY4cuPtVBqMX02u/kExt
 Gj+j4sxA==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
 by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96.2) (envelope-from <Max.Merchel@ew.tq-group.com>)
 id 1xbdig-000Gvk-0d; Thu, 10 Dec 2026 13:57:57 +0100
Received: from localhost ([127.0.0.1])
 by sslproxy03.your-server.de with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <Max.Merchel@ew.tq-group.com>)
 id 1xbdie-000O7g-2n; Thu, 10 Dec 2026 13:57:56 +0100
From: Max Merchel <Max.Merchel@ew.tq-group.com>
Date: Thu, 10 Dec 2026 13:57:47 +0100
Subject: [PATCH v2 1/3] boards: tqma6_mba6: Check environment configuration
 before returning values
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-tqma6-uuu-v2-1-611aaa9820cc@ew.tq-group.com>
References: <20261210-tqma6-uuu-v2-0-611aaa9820cc@ew.tq-group.com>
In-Reply-To: <20261210-tqma6-uuu-v2-0-611aaa9820cc@ew.tq-group.com>
To: u-boot@lists.u-boot-project.org, u-boot@ew.tq-group.com
Cc: Tom Rini <trini@konsulko.com>, Paul Gerber <Paul.Gerber@tq-group.com>, 
 Markus Niebel <Markus.Niebel@ew.tq-group.com>, 
 Max Merchel <max.merchel@ew.tq-group.com>, 
 Alexander Feilke <alexander.feilke@ew.tq-group.com>, 
 Max Merchel <Max.Merchel@ew.tq-group.com>
X-Mailer: b4 0.14.3
X-Virus-Scanned: Clear (ClamAV 1.4.7/28207/Thu Dec 10 07:26:00 2026)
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
Changes in v2:
    - Fix SPL hang during boot from MMC/SPI.
---
 board/tq/tqma6/tqma6_mba6.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/board/tq/tqma6/tqma6_mba6.c b/board/tq/tqma6/tqma6_mba6.c
index 136c75b6dc8..482fc91d8f7 100644
--- a/board/tq/tqma6/tqma6_mba6.c
+++ b/board/tq/tqma6/tqma6_mba6.c
@@ -111,12 +111,15 @@ enum env_location env_get_location(enum env_operation op, int prio)
 	u32 bmode = imx6_src_get_boot_mode();
 	u8 imx6_bmode = (bmode & IMX6_BMODE_MASK) >> IMX6_BMODE_SHIFT;
 
+	if (prio)
+		return ENVL_UNKNOWN;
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
@@ -127,20 +130,19 @@ enum env_location env_get_location(enum env_operation op, int prio)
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

