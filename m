Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22415606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SRQFtEfw;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=qVaV/M6B
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0FEDB40756;
	Tue, 22 Dec 2026 19:53:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w0ow3pKLgKbR; Tue, 22 Dec 2026 19:53:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 932A04097B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969183;
	b=c1Bosfx8h5JG+fSIy6OL9UZUPAV967pOW7i4txAXbLorYchNSpc+BrGj9hWUuwHCQYWb
	 Q83KA7YrRExdCttYn97C2SZmvnDv5Vd3JOBcooy/pUvUmOqNe72kK0mkdrnWRAC9/3JR/
	 4oUqhMWJNF8PCoB+wzPzi69g+fJt1JGSZNzO2onGzaik1Mp+yPwqZMkeMNPXPJrGakJAR
	 c+BrVUuGDhUk+tNkBaWEwgzIKAjzxaJI0Ae1DjwaD7DksSaUpZUqKKeUEI/eX/KZsfQKM
	 Dc3N/TppqR1eb5Hd2WhixOiKUO2RiVD6nWt1MiYcWnjYYs/hj5Zgej+cKqUAyILgzNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969183;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qZyd2VVlLNDJygZ8M6tYeyK9m8RP4uRU4GkmE14ebhI=;
	b=aldXcfFQcVMdGANE7XRRo3ukvGi9R+TnUEvLXjG2YPYBGWG8bK9TEhllozEMoozdvHTo
	 z7pK1z2e7NI1u7OxF+Nxb9doIUqwLG2MzO4rd1g4DogY9RuaIMkj5vlOxnTnbg8GopHhU
	 pChE3cdhg4UJi0BF/B/KVTDM/71TFVN4do+mI66xNf2hpT7asjM7NfshjvRDBxIuBy5gj
	 kYCV09H5ZqHXsVvV8UCmrIRUAePdR+dv9mUN0vu6xXgU1VLafHjxUPihvbqNDb8zT4ALD
	 AvpO+c9fe03mQSHtsl6ZzxVoBDbaIi3DWJ6KdpYs5IkklpLJlhb5AiZQ52KsUvy1nPg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969182;
	bh=qZyd2VVlLNDJygZ8M6tYeyK9m8RP4uRU4GkmE14ebhI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SRQFtEfwr5PUWJ4TNDZlxhUHe4ExjrCmWmBH/6HSsR4P/D2HIO1tKba7uERIY279n
	 nRJb3qSLNBgB9ku+wNmIPI4knnASPPzr5FUZOD4B4kiQ7cbIURErPJoLArCbWGOQ8F
	 P3DNd7meCmWYZQ6QFGvgTGk4du/2MhUb/iDWiCw23gEHP6pE0LorTCzCDHtaDgf/74
	 IOYdLJ0O8C6FLoFjNi3rQjCWxoWO6Wxt8pnEceBrIU4wVwBA7jgp7bJen0Bu0WCWbr
	 A98nndCRH0q/Pod7a/HEye1B+m49+vZPTWKE03Es2jyPlPfXAlybke2Cg3Q8Hr3A2T
	 tTxabalMDB52Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 932A04097B;
	Tue, 22 Dec 2026 19:53:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 99ED13F0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7FBC4608A8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EBaJ7BhG9Ubn for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:52:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 539A0605CA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.241.56.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.151;
 helo=mout-p-101.mailbox.org; envelope-from=marek.vasut+renesas@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=qVaV/M6B
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 539A0605CA
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:50 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jv5Q80Njjz8vss;
 Tue, 22 Dec 2026 20:52:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969168;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=qZyd2VVlLNDJygZ8M6tYeyK9m8RP4uRU4GkmE14ebhI=;
 b=qVaV/M6BoM4EockPjd03h01IkZFYtAM3vi1ZhgdnQwbu+9cGbVb77TbUJUpqq6XzyNrb3b
 VKAvaDrbEaHlD7HKfLtDlytFovFBFjc9XTfWO850Xitq5AnLofgm4ALS/wgA5xbFXzdjgT
 kpnid1/l6Hh8ofw4ZWeHD2+BR5uESVHI7hTeKEA2UP2HnhpU2A6mWr3sTws7PDwXRHbZmq
 utCDYpWRkGo5nZgs48GXFIMagsfajYp7ny592oaquYQev7IEU/M9bZ+AqDm12iP/fQluzw
 PHeNveS8T6rMj9FGC45DMbqY5T5e5UobmM+vUBWFw0a9OrSNBlBXEm0XmNnc5A==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Clement Le Goffic <clegoffic@baylibre.com>, Tom Rini <trini@konsulko.com>
Subject: [RFC][PATCH 06/12] env: flash: Reorder saveenv implementation
Date: Tue, 22 Dec 2026 20:52:17 +0100
Message-ID: <20261222195238.99502-6-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
References: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: 3k461ce5p9ujg9d6q8j8jdtas5g5m5un
X-MBO-RS-ID: 65de0aeaac5f3ccab0f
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reorder the setenv implementation such, that the core of the
implementation can be shared between redundant and plain
environment implementation. This does change behavior of the
code.

In case of the redundant implementation of saveenv, the flash
protection handling is moved closer to the flash operations. That
is, flash is no longer unprotected at the very beginning, but the
flash is unprotected only when it is erased and written, and then
it is protected again. This change is applied to both parts of the
environment update, the first part which writes new environment
copy, and the second part which updates the old environment flag.
The old environment flag is only ever set if new environment copy
and the rest of the sector is successfully written into the flash.
The error handling is reordered to match.

In case of plain environment implementation, the code is reordered
to match the redundant implementation, except for the flag update.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Clement Le Goffic <clegoffic@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 env/flash.c | 93 ++++++++++++++++++++++++++++++++---------------------
 1 file changed, 57 insertions(+), 36 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 2fd6e8463a9..9f872e42cd4 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -131,17 +131,6 @@ static int env_flash_save(void)
 	ulong	up_data = 0;
 #endif
 
-	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr, end_addr);
-
-	if (flash_sect_protect(0, (ulong)flash_addr, end_addr))
-		goto done;
-
-	debug("Protect off %08lX ... %08lX\n",
-		(ulong)flash_addr_new, end_addr_new);
-
-	if (flash_sect_protect(0, (ulong)flash_addr_new, end_addr_new))
-		goto done;
-
 	rc = env_export(&env_new);
 	if (rc)
 		return rc;
@@ -155,7 +144,7 @@ static int env_flash_save(void)
 		if (saved_data == NULL) {
 			printf("Unable to save the rest of sector (%ld)\n",
 				up_data);
-			goto done;
+			return -ENOMEM;
 		}
 		memcpy(saved_data,
 			(void *)((long)flash_addr_new + CONFIG_ENV_SIZE),
@@ -165,10 +154,17 @@ static int env_flash_save(void)
 			up_data, saved_data);
 	}
 #endif
+
+	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr_new, end_addr_new);
+	rc = flash_sect_protect(0, (ulong)flash_addr_new, end_addr_new);
+	if (rc != 0)
+		goto efree;
+
 	puts("Erasing Flash...");
 	debug(" %08lX ... %08lX ...", (ulong)flash_addr_new, end_addr_new);
 
-	if (flash_sect_erase((ulong)flash_addr_new, end_addr_new))
+	rc = flash_sect_erase((ulong)flash_addr_new, end_addr_new);
+	if (rc != 0)
 		goto done;
 
 	puts("Writing to Flash... ");
@@ -177,12 +173,7 @@ static int env_flash_save(void)
 		sizeof(env_ptr->data) + (ulong)&(flash_addr_new->data));
 	rc = flash_write((char *)&env_new, (ulong)flash_addr_new,
 			 sizeof(env_new));
-	if (rc)
-		goto perror;
-
-	rc = flash_write(&flag, (ulong)&(flash_addr->flags),
-			 sizeof(flash_addr->flags));
-	if (rc)
+	if (rc != 0)
 		goto perror;
 
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
@@ -195,6 +186,27 @@ static int env_flash_save(void)
 			goto perror;
 	}
 #endif
+	rc = flash_sect_protect(1, (ulong)flash_addr_new, end_addr_new);
+	if (rc != 0)
+		goto efree;
+
+	free(saved_data);
+
+	/* Mark the OLD env copy as old */
+	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr, end_addr);
+	rc = flash_sect_protect(0, (ulong)flash_addr, end_addr);
+	if (rc != 0)
+		return rc;
+
+	rc = flash_write(&flag, (ulong)&(flash_addr->flags),
+			 sizeof(flash_addr->flags));
+
+	/* try to re-protect */
+	flash_sect_protect(1, (ulong)flash_addr, end_addr);
+
+	if (rc != 0)
+		return rc;
+
 	puts("done\n");
 
 	{
@@ -208,15 +220,14 @@ static int env_flash_save(void)
 		end_addr_new = ltmp;
 	}
 
-	rc = 0;
-	goto done;
+	return 0;
+
 perror:
 	flash_perror(rc);
 done:
-	free(saved_data);
-	/* try to re-protect */
-	flash_sect_protect(1, (ulong)flash_addr, end_addr);
 	flash_sect_protect(1, (ulong)flash_addr_new, end_addr_new);
+efree:
+	free(saved_data);
 
 	return rc;
 }
@@ -294,7 +305,13 @@ static int env_flash_save(void)
 	char	*saved_data = NULL;
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	ulong	up_data = 0;
+#endif
+
+	rc = env_export(&env_new);
+	if (rc)
+		return rc;
 
+#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	up_data = end_addr_new + 1 - (flash_addr_new + CONFIG_ENV_SIZE);
 	debug("Data to save 0x%lx\n", up_data);
 	if (up_data) {
@@ -302,7 +319,7 @@ static int env_flash_save(void)
 		if (saved_data == NULL) {
 			printf("Unable to save the rest of sector (%ld)\n",
 				up_data);
-			goto done;
+			return -ENOMEM;
 		}
 		memcpy(saved_data,
 			(void *)(flash_addr_new + CONFIG_ENV_SIZE), up_data);
@@ -314,16 +331,13 @@ static int env_flash_save(void)
 #endif	/* CONFIG_ENV_SECT_SIZE */
 
 	debug("Protect off %08lX ... %08lX\n", flash_addr_new, end_addr_new);
-
-	if (flash_sect_protect(0, flash_addr_new, end_addr_new))
-		goto done;
-
-	rc = env_export(&env_new);
-	if (rc)
-		goto done;
+	rc = flash_sect_protect(0, flash_addr_new, end_addr_new);
+	if (rc != 0)
+		goto efree;
 
 	puts("Erasing Flash...");
-	if (flash_sect_erase(flash_addr_new, end_addr_new))
+	rc = flash_sect_erase(flash_addr_new, end_addr_new);
+	if (rc != 0)
 		goto done;
 
 	puts("Writing to Flash... ");
@@ -341,15 +355,22 @@ static int env_flash_save(void)
 			goto perror;
 	}
 #endif
+	rc = flash_sect_protect(1, flash_addr_new, end_addr_new);
+	if (rc != 0)
+		goto efree;
+
+	free(saved_data);
 	puts("done\n");
-	rc = 0;
-	goto done;
+	return 0;
+
 perror:
 	flash_perror(rc);
 done:
-	free(saved_data);
 	/* try to re-protect */
 	flash_sect_protect(1, flash_addr_new, end_addr_new);
+efree:
+	free(saved_data);
+
 	return rc;
 }
 #endif /* CMD_SAVEENV */
-- 
2.53.0

