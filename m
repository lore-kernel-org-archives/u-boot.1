Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3059B606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=R6SYb2K2;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=OQJQVwAb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 08A0F40CEB;
	Wed, 16 Dec 2026 12:11:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lIRXh3VOT8Rf; Wed, 16 Dec 2026 12:10:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6254640CC7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797423058;
	b=BuXTlFENjL0Qh1qWtHUePRqHztq+jabXr8eclEsdIzJxxA+s9lQ/TJ+SkdygLTg/j9Ag
	 0/dDA0ONYm6PnWtHLZP+/IVjVBDh2Jicz5XnnaqVSyBHSPG4Uc49l2ClV5KmMWcPxNBkM
	 5jEU1XIndbhbnDtScwF9DhXkv5wR4OmS+rgZT4WdMNRi5TsPq1RfkIlR7xTKiYkaB1R6j
	 mBVGohxV7KSRG7kH5aTGOAGVUqUbAvnlBZ9ROYUist+9FxXrrzlHskwpneofjdfRO+H9/
	 VJxzMfQOxiTJnYr/Lvn3czOiiPCuKFQOsbr5jOKHmOTJ2GEhKHG0JDERKZW98b95ofA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797423058;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8ikzGTRJyJkvPn/kryRv8A+UKweQoHT+6qZZO8oxAHs=;
	b=aqLXgvV+aUSrpW24Mz8Iz1Dnhi8Va4GWEqkFO1ln178jVaL9cXSM171keFOM75PvHsMF
	 /ElvXfbY4/9FRZkCYI+5fqzpAJJurHqJHLRgkU0DWdX9iU2B+Kk3Z2ZR/WKS1bF5Cms/n
	 LWMrfj2gWtrQUJ8sX5QCmw530gYDWjHVQMxD3dbhabBNmtsAfnLN5iMNqb01MbANCGYKC
	 RtQURujXXLpW43Egk/YPjn7c+ef6N/lPDSWFRMrt9GlPuPTwkGUAYSiC6ObZrx/tl6oHY
	 fzMNtXyX0yTNf6HE8LGvzxa7065PltWxxbhiQXqZTgW4uKJiL6WGeAbjTQswLG9phtQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797423058;
	bh=8ikzGTRJyJkvPn/kryRv8A+UKweQoHT+6qZZO8oxAHs=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=R6SYb2K2FgFa7T77evEL3NWAiFJeM+Hqh00i3Yg01WgidBYBUf89qfid5fraBsTAr
	 Y1OZohzFUpOL5Gvuc9muMEADQ0DGNY63pAGqXMpESz8kiDcDKOkU4Ber81LtEYUkLB
	 7flHPXMQGfIk57sGSyFKiaudeGdjk+ZwtYECDVya5YikpatJsYAZ/bvCICvMp0t4b+
	 iPSHr6w0aEnPepJ/DwlKC5ZfncSsU+QnAohHYbsa4u3s7KfS+xxz/0T9un7aPLzDWP
	 RBc+tJ5JQsdyvCS8+ksj9eWIZ9ToI8C+8vszp/2JGZ+up7BFqroNuhWzWv8cSd0WKH
	 bP6j5XcjSwgog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6254640CC7;
	Wed, 16 Dec 2026 12:10:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A358A4AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:10:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 94EAA82092
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:10:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PPGxIbpe6uur for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:10:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C9B7382091
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=OQJQVwAb
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C9B7382091
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:10:51 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=OQJQVwAb/b5tiH4OgrY/v+aAwIXa8doXjD1zgaM6f4etIxfS8nCoEC56Prazod0dhvozE06x5XwMUN8e58AAkn12bBDNBxH+fTwte1NYjko+2nvOeCEq4+kTeFHZ1osYRjrgymOWx3Bvp/UTv4FEzYix+uHlxgkDTacAXerLeJ0=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=8ikzGTRJyJkvPn/kryRv8A+UKweQoHT+6qZZO8oxAHs=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797423038753643.4252779627631;
 Wed, 16 Dec 2026 04:10:38 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Wed, 16 Dec 2026 20:09:43 +0800
Subject: [PATCH] doc: spacemit: fix K1 MMC guide heading hierarchy
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-k1-doc-fix-v1-1-f9d89acf2bc4@pigmoral.tech>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBAF0KsMf+2AE9qAuUrpQpNJHQUtSS2Ce
 PfSdvk270DVYloR6EDRt1VbFwSShhDHfnkoW0IguNZ5ceJ5Fk5r5Gw7x64bNF1zLxePhvAsmm3
 /Zbf733UbJo2v74Dz/AAdzHVibgAAAA==
X-Change-ID: 20261216-k1-doc-fix-c99bed5fa146
To: Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Eric Chung <eric.chung@riscstar.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, Junhui Liu <junhui.liu@pigmoral.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1738;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=KNqZlxN7Gv3UymyDxuACRI0W4MFft8RK6YXSN3OR+M8=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKV6rc90p7pnOs+uaXuiAB3t6u+dGOsEbObmafO1zOOK
 +ecm+3bUcrCIMbFICumyMLlL/7PWofn2xGB1vswc1iZQIYwcHEKwETYUxkZuv9vf76uYEnKMxHH
 jk8WpeKsac/Cy3hmrxA+dOFiyu4Hexl+sxr9tZu62XEJ09rTWr/LAkvkN+xJ8qpbfOFh4lxfrqo
 JTAA=
X-Developer-Key: i=junhui.liu@pigmoral.tech; a=openpgp;
 fpr=15B30CC69C4BF0CC3C08F85A2A90CDC122DF37BF
X-ZohoMailClient: External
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The chapter and guide headings use the same heading markers as the
document title, causing Sphinx to list them as separate entries in the
SpacemiT table of contents.

Change these headings to second-level headings so they appear under
the document title.

Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 doc/board/spacemit/k1-mmc.rst | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/board/spacemit/k1-mmc.rst b/doc/board/spacemit/k1-mmc.rst
index 4f35e836fcf..33c430f5852 100644
--- a/doc/board/spacemit/k1-mmc.rst
+++ b/doc/board/spacemit/k1-mmc.rst
@@ -14,10 +14,10 @@ Tested boards: Banana Pi BPI-F3, MusePi Pro.
 
 
 Chapter 1: eMMC Flash (U-Boot via USB Fastboot)
-===============================================
+-----------------------------------------------
 
 SpacemiT K1 U-Boot Flash Guide
-==============================
+------------------------------
 
 This guide explains how to flash U-Boot on SpacemiT K1 based boards. It covers
 flashing images via USB fastboot.
@@ -172,11 +172,11 @@ Enter the corresponding number to select one.
 
 
 Chapter 2: SD Card Boot
-=======================
+-----------------------
 
 
 SpacemiT K1 Bianbu SD Card Image Flashing and U-Boot Update Guide
-==================================================================
+------------------------------------------------------------------
 
 This guide explains how to prepare a bootable SD card with Bianbu OS for
 SpacemiT K1 based boards and how to replace the U-Boot binary on the SD

---
base-commit: 05ef32987d314efbc811b99c6bf53815cf192727
change-id: 20261216-k1-doc-fix-c99bed5fa146

Best regards,
--  
Junhui Liu <junhui.liu@pigmoral.tech>

