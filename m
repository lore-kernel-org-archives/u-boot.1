Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38742606A32D
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cJGbCr03;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=bQgLchk2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3EC4E40AEF;
	Thu,  3 Dec 2026 14:04:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xpIVtmK3A-HW; Thu,  3 Dec 2026 14:04:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0686B40AF9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796306661;
	b=Tu4hNrXY8UQknkagSJy/tRp0kScvWAWdSbwdrlUvtQtExuXhE8kLHsdmuJaJF7B2U+fW
	 MstPG+9tBir1XuF9UP3F32wh0ix+bVb7li3ZA/fIwQX8kbAqoGhIB9Z4q7aUkZStQUkUl
	 yZsyz+VnDVhOtEWraJsWXwUjL0iLHMDIKyk0ucnuNxU1d8i5RStFKIkOHS6y1RWa6wdaf
	 ho60jhEg0jrDaU1CbTKjP6WPD9aqBF9SPyf4xh9kzgUcI0L2GMxkR2TD8/9iGlscoD9qD
	 SCiVzdk4vlq6FxYephxGh18BZb2jSHV4gho3C57znc5Z5BnE4bMMO37/Ae+dGhvHinw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306661;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=MYoQuHE8cP0C76wv4b9+bXu1XloGrkBmkaGp9vlMhGI=;
	b=gzD27ztZweGHXCQSiAScfueeB/vPqJaUs05/WfgrXtYfNv+nP+zKrC/MZIu1TeqVhY1M
	 pnholCV1HTj2d2wsb8oeX0ovOk1dRD/3cLvbVxeqwT2TgbicZ4pmrfNwiuMO+VUvlrJje
	 QWa9OEg90PXBxgnzt2DzsjeEkxdav/FxOcY/vmN2iCSxkB93XYO4z6opG9FRs/uArlYh7
	 HXHHNArEN1zKAk55HRxh87iIEgy2y/n45sZ1CzH8ghUydzf15v3H9s93M8KUJRGnoF8yT
	 o0aZyN0QiLY634Dwysh4G3xuXTwIRiAFRTyWOA19x/eQb4G4xLoetwHS6IZy8n3+l5Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796306661;
	bh=MYoQuHE8cP0C76wv4b9+bXu1XloGrkBmkaGp9vlMhGI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cJGbCr034JMycG9F9NBEeItbRKsyVAUFlWxJLtH6fk6013yO1U8Kmd8LsCsZRzwj6
	 L228+bt4ACcGVLuixz6GmmS3opyuWXbLLPj9WOpaz2hEzMVAM/jfDehf02fy7l3TyP
	 MwYMYw000qSF9EK/3L96cWpXoyPd7G/DtBmZ3hyt+Qq51s1PBVwAgIeZjs5wwaAlzN
	 NpolQtEbYrnjzIaWEJVhcZaf/4uaPBBzF53labMmZkfl8ZKp9q9CNLEpYha0odB0Z2
	 EW4R2YHNHbBMBC4UXqHchMOgkVudSgABOwy4hHBU+JZWNiHJMPGB+QiwKdRllha204
	 X6iVf/TYzuOEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0686B40AF9;
	Thu,  3 Dec 2026 14:04:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 99E773DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8BDBE616D7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UlRI4dvB9V0q for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 14:04:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 86F10615A6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=83.166.143.175
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=83.166.143.175;
 helo=smtp-8faf.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=bQgLchk2
Received: from smtp-8faf.mail.infomaniak.ch (smtp-8faf.mail.infomaniak.ch
 [83.166.143.175])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 86F10615A6
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:15 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgGZj5Wfdz195s;
 Thu,  3 Dec 2026 15:04:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796306653;
 bh=MYoQuHE8cP0C76wv4b9+bXu1XloGrkBmkaGp9vlMhGI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=bQgLchk2FD4raOEjOSaKR37e2AWzhruvN8CQkbQMYGH9sZ59DMHJjUQR/fZPD1lwI
 D+WCQ37Tf/z+LWNllgixsuSW2gKJo/tK9W3hvYlzmu8hB+v5ZMieotVGcC+M4ehZNR
 zy319NCaGcrBd3Gc51aq6KhpXrN2fmI+FtJIaDO4I7o0Mq7xqRvCZcQSd5MOpWqEwj
 AMc88XDTx2tt4FmwL+hGyOaLWTVtR4Ux9Fa754Sftsj3OFJi2Pyhh4LbgnBIZA1XAF
 EkxjUwzpKIiQtVU9Px7X+JEQYJep25dpdg4dc3A6Ac6gHxdw6sFBODkcPPPTScBPjK
 B0BnaTG9QRqMw==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jgGZh48vszfyd; Thu,  3 Dec 2026 15:04:12 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 03 Dec 2026 15:03:42 +0100
Subject: [PATCH 04/10] binman: test: skip testSymbolsCompressed when lz4 is
 not available
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-binman-test-misc-v1-4-eb7dcb980c12@cherry.de>
References: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
In-Reply-To: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
To: u-boot@lists.u-boot-project.org, 
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>
Cc: David Lechner <dlechner@baylibre.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 =?utf-8?q?Konrad_Vit=C3=A9?= <konrad.vite@cherry.de>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>
X-Mailer: b4 0.17-dev
X-Infomaniak-Routing: alpha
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

From: Quentin Schulz <quentin.schulz@cherry.de>

symbols/comp.dts requests lz4 compression so we need to make sure the
tool is available otherwise the test will fail.

Skip the test when lz4 is not available.

Fixes: a96dda1a70af ("binman: Allow image_pos to be None when writing symbols")
Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 9d0deed2f07a..d23b186aa84d 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8109,6 +8109,7 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
 
     def testSymbolsCompressed(self):
         """Test binman complains about symbols from a compressed section"""
+        self._CheckLz4()
         with terminal.capture() as (stdout, stderr):
             self.checkSymbols('symbols/comp.dts', U_BOOT_SPL_DATA, None)
         out = stdout.getvalue()

-- 
2.56.1

