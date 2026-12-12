Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F7E606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 19:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CirjNx21;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Eeo/FGPL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 24C38811D1;
	Sat, 12 Dec 2026 19:21:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7MToGT9gG71H; Sat, 12 Dec 2026 19:21:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 63B8C81068
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797103268;
	b=sl1A6r67abSS4h+K/geyT/x3BuuF9Zk7i3zF+tUVs9q0LzEbGxoCQ7lhtnEqAPcJdBC7
	 A3jPSZbgiKvJ+8RbYnmfifQdcTW3aZRPuM3pdIg4OZ8Nv4h+Wtz2YSxKtVZTmclxBgWdM
	 AsL3c5p0EuqYtW6+79KYFLPWX7KgdmfIG5IJeUxX5ljVx87M4uaUB+RqB4jECtrawwn9R
	 pSVaig7EepzuUTeWQAubMrJIw7sQJzIbUJUUCHDJlp71+1OuJp8Uj7nNFACvHRhz9u6Bp
	 4fZzlq4PugVlbRUhQJruRYuonb9caWXq0xklClj7WfSJxfhyV1qSoARKRjoBx3RrQSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797103268;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=603MfDHM6sWIDvOpmrkTxU5G5OA0IZv1iZrTijskVjQ=;
	b=PHiBJphW2bk3nZm44zyrxeVzkFIqb9MNK0X03xldW+xoKicJPn+rqKByOPrYMmXmYVDY
	 EKWNjAUR8MOcC3IMtMMAhW8aGUV8X1zH7v+HFl9Guq/HKrwNpcxgziziOFofF/gV7/NHC
	 tbvuKxEF0nRzUQYZQP0vrJO6hLfTzT6gIzjR0IigoR6p5gdi/GpmR8J0a11mC5b7CjANn
	 1TUSVUZrOu5iMuk35Y1o4AZrw8MlvEG8WY4ibQscKQ9bzYt+Rz8zEFK3iSQR3y2YnzZQG
	 16ykXE+M+IwX0eTBD7imUZ/tGn+C8DHEh7f5xsm32Vkult+oKBPGqzt+gP9CoOVjBRA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797103268;
	bh=603MfDHM6sWIDvOpmrkTxU5G5OA0IZv1iZrTijskVjQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CirjNx21wraR1JdVDfOclg8zfitSddrR8NmdivDSWe6sq4iw0bh+HRXpixULY1SQ1
	 pz2qXQmyWbcmke5TxLOgzWpUid+hfnxLZ2CVKLsMIueDGOMJh/lzxj22n7hPYR0zdq
	 7vsCHzTsp8kbA37CtXTwq4b9XGy+EhDnaHSA/4Xa9rQKyo0Pco65VDF024gZk2Rhwy
	 4l7NHNHzxOTGuHuPElaLM6bmY+OEAihyPJn9liNrNBt57v6/JjlRYjxER6TwKewCI5
	 xazIQXAKh0nvMOY7zMjAn520JmEdhlU5XRgreJ65D4hg2Hu9/44blud81OraeCzCO0
	 tIky+9jHqUUkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 63B8C81068;
	Sat, 12 Dec 2026 19:21:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 986BD364
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 19:21:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 95B644008B
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 19:21:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AaPW-1T7E9x9 for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 19:21:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1F69A4004D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::201"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::201; helo=mout-p-201.mailbox.org;
 envelope-from=marek.vasut+renesas@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=Eeo/FGPL
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org
 [IPv6:2001:67c:2050:0:465::201])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1F69A4004D
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 19:21:03 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jmxB45N1zzMlNH;
 Sat, 12 Dec 2026 20:21:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797103260;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=603MfDHM6sWIDvOpmrkTxU5G5OA0IZv1iZrTijskVjQ=;
 b=Eeo/FGPLaXbjFmucmXEaP+k584C42wEH1Uvb6BPIoMsY+lcOl0mq7Oi1SP+QmJSgZtLspJ
 YH6LFDiBTQReVOzSYqroiAggmr5iWASRykwq1fcGj4H+rPFflZHPmsWktPV7Y1lXJbJX/u
 uS1ns56PqAss/13uoVl/iGAYL1gX5AjTExzlB5cLZeczfdbxgE/KgvFikiuptwwYuLYX5Z
 xw6c6kwokUjf4P8xCpgSLuengfGWDTG7DxdVI2IPFiYVMXQ/NXKq/jLjs4wwa40Yvn03iW
 YEBIapfNFb8TqP3POEoKHhmAZX5v8pTZLWOvQ3IrJ7GFFajcrkUSgVAqE/6/4g==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, Tom Rini <trini@konsulko.com>
Subject: [PATCH] arm64: renesas: Disable SPI NOR on Renesas R-Car Gen3
 Salvator-X(S) and ULCB
Date: Sat, 12 Dec 2026 20:20:47 +0100
Message-ID: <20261212192058.335261-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: 8kcqedhe4brx4wieb9hx3ymu3q5k3syz
X-MBO-RS-ID: 15e0b0516d8b45ed1f0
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

The SPI NOR support is not used on either device, since neither device
enables SPI NOR connected to RPC in their board DTs. In case a customized
device does use SPI NOR, the support can be re-enabled by reverting this
commit.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Nobuhiro Iwamatsu <iwamatsu@nigauri.org>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 configs/rcar3_salvator-x_defconfig | 2 +-
 configs/rcar3_ulcb_defconfig       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/configs/rcar3_salvator-x_defconfig b/configs/rcar3_salvator-x_defconfig
index 57a9ab6a16b..e8827847890 100644
--- a/configs/rcar3_salvator-x_defconfig
+++ b/configs/rcar3_salvator-x_defconfig
@@ -68,7 +68,7 @@ CONFIG_SYS_FLASH_QUIET_TEST=y
 CONFIG_RENESAS_RPC_HF=y
 CONFIG_SYS_MAX_FLASH_SECT=256
 CONFIG_SYS_MAX_FLASH_BANKS_DETECT=y
-CONFIG_SPI_FLASH_SPANSION=y
+# CONFIG_SPI_FLASH is not set
 CONFIG_PHY_MICREL=y
 CONFIG_PHY_MICREL_KSZ90X1=y
 CONFIG_DM_ETH_PHY=y
diff --git a/configs/rcar3_ulcb_defconfig b/configs/rcar3_ulcb_defconfig
index aad83fd639f..748a75a686c 100644
--- a/configs/rcar3_ulcb_defconfig
+++ b/configs/rcar3_ulcb_defconfig
@@ -56,7 +56,7 @@ CONFIG_SYS_FLASH_QUIET_TEST=y
 CONFIG_RENESAS_RPC_HF=y
 CONFIG_SYS_MAX_FLASH_SECT=256
 CONFIG_SYS_MAX_FLASH_BANKS_DETECT=y
-CONFIG_SPI_FLASH_SPANSION=y
+# CONFIG_SPI_FLASH is not set
 CONFIG_PHY_MICREL=y
 CONFIG_PHY_MICREL_KSZ90X1=y
 CONFIG_DM_ETH_PHY=y
-- 
2.53.0

