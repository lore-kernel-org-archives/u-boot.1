Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC015606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pxdxaC/c;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=aM6R5c1y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7433F40A99;
	Tue, 22 Dec 2026 19:53:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pm2IXDocvOS8; Tue, 22 Dec 2026 19:53:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 473CE40A8F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969195;
	b=Yd5wHg5H71vIXRl/4+tPBwOYONh3QROwIbcoy+Fb8owUQhbOR9pDPUmihoIDKwwLluRr
	 zoSPxR7LZsIyu5wsk19hAqOKH6sM576HFFC5ded8GmgUnCC6/fI0PCaCNguSm+z3aj+9U
	 oSbNpF39QNPpHkNXQk5kuCLtK85Dpi9kkPmtKXw7XnwR9Ni4c4NMaDm/1AskXtaBjRjuH
	 W9WEd57JZ6zpsEj4tFAFOysKQq9oJfz3Eb4kHinDul9hJezzUU1ZEZ+A74V1DJZDa/izV
	 fWFO4Ez6dFsKkHTNA+NkvspDWdTL98bwCbKNZq846vr8Kg8+HjhGwtpYl3/ThmW3qdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969195;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WcoW9Ml/RUcnOYe46E4MN8VTGQma8gOufucMHnlUWnw=;
	b=dsgkh7BbrGmhLOVYkLB39lMQsW8RhvPnu/AdKdpqcRQaDb2rvxCuFlaPu2FqktqiVvzB
	 OjzfmEzthmDnNNZ40zDPKsq9qiVeFvxxPpLevvXbYx2aUIgBLFJvA9f47JJkGSl5QTQOP
	 J+FGOt3/zdi6yfJEJZSlqiD22vlH/fHimuCaRsjXwDDCQjcafBy4gRrW3U2FXt/pQrMeL
	 Dg0gWvY335sJz3JtawTzSLArfKZe2cznkWGuci+d1/1GmFD9YeYVpX1Kf+SRaDi55KY6P
	 sKpUBhbfoCMmS+3dr6BqwKBwmx8TVDqZaHNKgsNVyoCruuYOHhlvYbqJ6X4NQwSuM4w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969195;
	bh=WcoW9Ml/RUcnOYe46E4MN8VTGQma8gOufucMHnlUWnw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pxdxaC/caFGz+CuB9LLLwzy3bNvfIr083zuXkVQNFIHBIZ9L6Wygc07aHZKS6BRK9
	 aH2nm82KsqiXX83/kthu73gRSOxOTXtda+ARaFNPifDmIP2P9e9MEgfVJgBQKUA41O
	 3QtgVQOhCgze+UNDFvIgSUcEam9VK9ZgfCEqPDy0QRlcBxCZtz4Jbs25D1xjhcEho5
	 jo7tBs+ZulK5jECE6sZb+TSPT7sNicJiwSZ2ti8Ikk65J9p5wkvsaYtKSMi0wdiKOH
	 CTJJIFldxSRe6Xu4QN5XhoO4A5K85FveCJ1pnbFQylnJXdUvfvUv7Pys0ePWcZCSql
	 mLRm4hq2Kayyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 473CE40A8F;
	Tue, 22 Dec 2026 19:53:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A39A75
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5B7DA400B8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l_I9dGG3-TDe for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:52:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 44AE740098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::101"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::101; helo=mout-p-101.mailbox.org;
 envelope-from=marek.vasut+renesas@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=aM6R5c1y
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org
 [IPv6:2001:67c:2050:0:465::101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 44AE740098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:54 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jv5QC2rftz8vJ0;
 Tue, 22 Dec 2026 20:52:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969171;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=WcoW9Ml/RUcnOYe46E4MN8VTGQma8gOufucMHnlUWnw=;
 b=aM6R5c1y+5y0AKeyIqlSOcUNSvTkaznWX7yuqrYPtoz89kQPDlCQ7Apabe25Q5X1fHgiDw
 8hUOJ0cxZFfhBBn7eQlDjUkd+mdWnhCLGU+UsKpGhXjrhTPnUlpQs33JfyhNz//+IaR+3n
 3tNg+0uNodSfrD8betO74efWq9+waeXp9dckOJ9cqhBDuMbt62bJpfY8EJDUf03PscQRIx
 CRPYNUFr5156dLZeelryNfAjIZ1GMJJI+YpkiSQpJlM1Ezd8jxYvJif9XcxOpIv/5bhB5k
 pQI+pmg8Fclps6S8s7MTU3FhZwIPICHriiUtWPnyTw5w1RL55vkHn5USXcHLPg==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Clement Le Goffic <clegoffic@baylibre.com>, Tom Rini <trini@konsulko.com>
Subject: [RFC][PATCH 11/12] env: flash: Deduplicate redundant environment flag
 programming
Date: Tue, 22 Dec 2026 20:52:22 +0100
Message-ID: <20261222195238.99502-11-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
References: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 09cb4585a4b7a958ad0
X-MBO-RS-META: rxs7wew18hrma1chm4wwc8zk1tkb8h3k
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

Introduce env_flash_write_flag() function which implements redundant
environment flag programming, invoke the function from both saveenv
and loadenv implementations. No functional change.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Clement Le Goffic <clegoffic@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 env/flash.c | 53 +++++++++++++++++++++++++++--------------------------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index d2af1f903d4..dcd60339110 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -216,12 +216,29 @@ static void env_flash_switch(void)
 	end_addr = end_addr_new;
 	end_addr_new = ltmp;
 }
+
+static int env_flash_write_flag(env_t *flash_addr_cmn, ulong end_addr_cmn, char flag)
+{
+	int rc;
+
+	debug("Protect off %08lx ... %08lx\n", (ulong)flash_addr_cmn, end_addr_cmn);
+	rc = flash_sect_protect(0, (ulong)flash_addr_cmn, end_addr_cmn);
+	if (rc != 0)
+		return rc;
+
+	rc = flash_write(&flag, (ulong)&(flash_addr_cmn->flags),
+			 sizeof(flash_addr_cmn->flags));
+
+	/* try to re-protect */
+	flash_sect_protect(1, (ulong)flash_addr_cmn, end_addr_cmn);
+
+	return rc;
+}
 #endif
 
 #ifdef CMD_SAVEENV
 static int env_flash_save(void)
 {
-	char flag = ENV_REDUND_OBSOLETE;
 	int rc;
 
 	rc = env_flash_save_common((ulong)flash_addr_new, end_addr_new);
@@ -229,17 +246,7 @@ static int env_flash_save(void)
 		return rc;
 
 	/* Mark the OLD env copy as old */
-	debug("Protect off %08lx ... %08lx\n", (ulong)flash_addr, end_addr);
-	rc = flash_sect_protect(0, (ulong)flash_addr, end_addr);
-	if (rc != 0)
-		return rc;
-
-	rc = flash_write(&flag, (ulong)&(flash_addr->flags),
-			 sizeof(flash_addr->flags));
-
-	/* try to re-protect */
-	flash_sect_protect(1, (ulong)flash_addr, end_addr);
-
+	rc = env_flash_write_flag(flash_addr, end_addr, ENV_REDUND_OBSOLETE);
 	if (rc != 0)
 		return rc;
 
@@ -254,31 +261,25 @@ static int env_flash_save(void)
 #ifdef LOADENV
 static int env_flash_load(void)
 {
+	int rc;
+
 	if (gd->env_addr != (ulong)&(flash_addr->data))
 		env_flash_switch();
 
 	if (flash_addr_new->flags != ENV_REDUND_OBSOLETE &&
 	    crc32(0, flash_addr_new->data, ENV_SIZE) == flash_addr_new->crc) {
-		char flag = ENV_REDUND_OBSOLETE;
-
+		rc = env_flash_write_flag(flash_addr_new, end_addr_new, ENV_REDUND_OBSOLETE);
+		if (rc != 0)
+			return rc;
 		gd->env_valid = ENV_REDUND;
-		flash_sect_protect(0, (ulong)flash_addr_new, end_addr_new);
-		flash_write(&flag,
-			    (ulong)&(flash_addr_new->flags),
-			    sizeof(flash_addr_new->flags));
-		flash_sect_protect(1, (ulong)flash_addr_new, end_addr_new);
 	}
 
 	if (flash_addr->flags != ENV_REDUND_ACTIVE &&
 	    (flash_addr->flags & ENV_REDUND_ACTIVE) == ENV_REDUND_ACTIVE) {
-		char flag = ENV_REDUND_ACTIVE;
-
+		rc = env_flash_write_flag(flash_addr, end_addr, ENV_REDUND_ACTIVE);
+		if (rc != 0)
+			return rc;
 		gd->env_valid = ENV_REDUND;
-		flash_sect_protect(0, (ulong)flash_addr, end_addr);
-		flash_write(&flag,
-			    (ulong)&(flash_addr->flags),
-			    sizeof(flash_addr->flags));
-		flash_sect_protect(1, (ulong)flash_addr, end_addr);
 	}
 
 	if (gd->env_valid == ENV_REDUND)
-- 
2.53.0

