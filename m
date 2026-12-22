Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5425F606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xKywJ5e3;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=FN2ILWJZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2EC0540A4D;
	Tue, 22 Dec 2026 19:53:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eORuOHtezIMb; Tue, 22 Dec 2026 19:53:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 50FE1402D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969189;
	b=oWzyKVhYclLWrXJz7O1CWXXYgQONsAe8kUDdIGUCqJWiHCipTp1qHoU4arsM5R67XWsy
	 SEbt/raWXSaqSVS5SNTl52OCdrZTqhsp1oj1yyOSqdxFBfbYsq9rCHLLwx8hFtE5gII5I
	 u+eTLW1K548ZUuZHZYFJrSTRtU5YheFYZNzNsZhUcepuNggmmu7oTQDH+yQ0OuVl8kZCG
	 2D9HIosFjIanjJQnkItPJta4kj8VhKV+OkT7ItyA4hMIgCrs25a60mhxbhRzLE+hJ7wCU
	 VxlrKxFkW8VEVXT5sBYBUKkDiXoo85kokp/s0gyH4iEcgsyx487vPepMNgZ7kGO6MOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969189;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=c96yJOdzr8WAhRfDv3/0dqEGn4JsDF9SQ6OQYE/791A=;
	b=mtH+u5QMTYmV3AFs/XixL+Ex1McfplUqgAPN+IAX+KtWWZhFuTAy3RmHc/uGUpRR/SRg
	 UwnPbvRFeDPk6YRQMXmlkpYwVDt7qHK4K9AqYns4B8xbvw7n9QgEsIxBPKs2vvHB5bwlj
	 aaRuy9a85aF8bA0omPhS6TPQ/G5tA1CkI9Qg6zr6Q1pWK3ESE24LF0l6XDgI5lKeGJeSr
	 NLg6NOYMG5fDJ5cB9Y0lMhyrRZnGQTZsN09iZTite+hoUEB0uN3rqT2mb98pifyNyzlFd
	 vOVTFzESoHk36GZYdxyoFOIsGEB8O564dZuY7yMN8G7kLZUzkRlhdluLzEf2vqNmXXw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969189;
	bh=c96yJOdzr8WAhRfDv3/0dqEGn4JsDF9SQ6OQYE/791A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xKywJ5e3s5yzgbmZt9RuQiCNiM1+ynSEND7usSEnWPa0oNsuwxKtDkQVkWFv4StWV
	 RqyashbhSkhjX0krszRoefqw9NILzWXCGRxdx3Kl1xNJkHsBACkZgKHeXT9qmshhHt
	 KeVVrfIK6uiyrcyw238i4znYNXaldnfYwbCifwvYLsZkgEibCSXuXXaH3Cbe7N/0fK
	 tt5A6kcftZ3KM6Xla/hTfUZx8eRcz7CB4UucYVt7igoAUFpbXrj9lVp9X7eRFn1FYV
	 ce0Fzdg9zoh0RqZMjdszT4ZrTwWw/17/KpXbUuQJmrLaQ/izMqpHX2W10TR285klV1
	 3ncubF6qsrGng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 50FE1402D7;
	Tue, 22 Dec 2026 19:53:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6DACC75
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5390980DCB
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lRhZ3yDCbjrv for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:52:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7642A80AD1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=80.241.56.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.152;
 helo=mout-p-102.mailbox.org; envelope-from=marek.vasut+renesas@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=FN2ILWJZ
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7642A80AD1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:52 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jv5QB0zZBzKr6G;
 Tue, 22 Dec 2026 20:52:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969170;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=c96yJOdzr8WAhRfDv3/0dqEGn4JsDF9SQ6OQYE/791A=;
 b=FN2ILWJZ4WoMfczvJ/yb2/XMlav/IyFz/tb1ihtnWlwCcZ9NQXRFjEPNECEiOUcOKTY6Rz
 z2+paxRVz5w90TIilNLLqpODs+/FzVYtlso0zD7LIxtpN+Vw9s+zf1UKilPXjmRBaQqtya
 SXfUXWMxmJNHdWUdhi/XSS54xD5fADZsxIkKtBDH+Hp7ZNce2ybsKdSVctu0PIH0JADcBF
 hpa3XsUvulhjY5yQn3/nE0oLygc/uMPf7FPFeECCtdEAEpT5X/dFPMe6ujCybJOohX4Ps2
 FhZiQuN5OBkmr6cUIskJFDpUyx5XDaKVnsEVAELiMwLjbrKoeSAnaKRvH+rmcA==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Clement Le Goffic <clegoffic@baylibre.com>, Tom Rini <trini@konsulko.com>
Subject: [RFC][PATCH 09/12] env: flash: Create common env_flash_save_common()
Date: Tue, 22 Dec 2026 20:52:20 +0100
Message-ID: <20261222195238.99502-9-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
References: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: zj8oqfe75q77946wwsiozp5mpn99qqhd
X-MBO-RS-ID: 87d90684b21ce37bb78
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

Pull the data write part of env_flash_save() into a common function
env_flash_save_common() and invoke this function from both redundant
and plain environment code. With both implementations aligned, it is
possible to easily validate and spot that there is little divergence
in the unified code.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Clement Le Goffic <clegoffic@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 env/flash.c | 228 ++++++++++++++++++++--------------------------------
 1 file changed, 89 insertions(+), 139 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 83359d44e57..fad11689e03 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -53,6 +53,90 @@ static env_t *env_ptr = (env_t *)CONFIG_ENV_ADDR;
 #endif /* ENV_IS_EMBEDDED */
 #endif
 
+static int env_flash_save_common(ulong flash_addr_cmn, ulong end_addr_cmn)
+{
+	env_t	env_new;
+	char	*saved_data = NULL;
+	char	new_flag = ENV_REDUND_ACTIVE;
+	int	rc = 1;
+#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
+	ulong	up_data = 0;
+#endif
+
+	rc = env_export(&env_new);
+	if (rc)
+		return rc;
+#ifdef CONFIG_ENV_ADDR_REDUND
+	env_new.flags	= new_flag;
+#endif
+
+#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
+	up_data = end_addr_cmn + 1 - (flash_addr_cmn + CONFIG_ENV_SIZE);
+	debug("Data to save 0x%lx\n", up_data);
+	if (up_data) {
+		saved_data = malloc(up_data);
+		if (saved_data == NULL) {
+			printf("Unable to save the rest of sector (%ld)\n",
+				up_data);
+			return -ENOMEM;
+		}
+		memcpy(saved_data,
+			(void *)(flash_addr_cmn + CONFIG_ENV_SIZE),
+			up_data);
+		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%p\n",
+			flash_addr_cmn + CONFIG_ENV_SIZE,
+			up_data, saved_data);
+	}
+#endif
+
+	debug("Protect off %08lx ... %08lx\n", flash_addr_cmn, end_addr_cmn);
+	rc = flash_sect_protect(0, flash_addr_cmn, end_addr_cmn);
+	if (rc != 0)
+		goto efree;
+
+	puts("Erasing Flash...");
+	debug(" %08lx ... %08lx ...", flash_addr_cmn, end_addr_cmn);
+
+	rc = flash_sect_erase(flash_addr_cmn, end_addr_cmn);
+	if (rc != 0)
+		goto done;
+
+	puts("Writing to Flash... ");
+	debug(" %08lx ... %08lx ...", (ulong)flash_addr_cmn,
+		(ulong)flash_addr_cmn + sizeof(env_new));
+	rc = flash_write((char *)&env_new, flash_addr_cmn,
+			 sizeof(env_new));
+	if (rc != 0)
+		goto perror;
+
+#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
+	if (up_data) { /* restore the rest of sector */
+		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
+			flash_addr_cmn + CONFIG_ENV_SIZE, up_data);
+		if (flash_write(saved_data,
+				flash_addr_cmn + CONFIG_ENV_SIZE,
+				up_data))
+			goto perror;
+	}
+#endif
+	rc = flash_sect_protect(1, flash_addr_cmn, end_addr_cmn);
+	if (rc != 0)
+		goto efree;
+
+	free(saved_data);
+	return 0;
+
+perror:
+	flash_perror(rc);
+done:
+	/* try to re-protect */
+	flash_sect_protect(1, flash_addr_cmn, end_addr_cmn);
+efree:
+	free(saved_data);
+
+	return rc;
+}
+
 #ifdef CONFIG_ENV_ADDR_REDUND
 static __maybe_unused env_t *flash_addr = (env_t *)CONFIG_ENV_ADDR;
 
@@ -123,73 +207,12 @@ static int env_flash_init(void)
 #ifdef CMD_SAVEENV
 static int env_flash_save(void)
 {
-	env_t	env_new;
-	char	*saved_data = NULL;
-	char	flag = ENV_REDUND_OBSOLETE, new_flag = ENV_REDUND_ACTIVE;
-	int	rc = 1;
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	ulong	up_data = 0;
-#endif
+	char flag = ENV_REDUND_OBSOLETE;
+	int rc;
 
-	rc = env_export(&env_new);
+	rc = env_flash_save_common((ulong)flash_addr_new, end_addr_new);
 	if (rc)
 		return rc;
-	env_new.flags	= new_flag;
-
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	up_data = end_addr_new + 1 - ((long)flash_addr_new + CONFIG_ENV_SIZE);
-	debug("Data to save 0x%lx\n", up_data);
-	if (up_data) {
-		saved_data = malloc(up_data);
-		if (saved_data == NULL) {
-			printf("Unable to save the rest of sector (%ld)\n",
-				up_data);
-			return -ENOMEM;
-		}
-		memcpy(saved_data,
-			(void *)((long)flash_addr_new + CONFIG_ENV_SIZE),
-			up_data);
-		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%p\n",
-			(long)flash_addr_new + CONFIG_ENV_SIZE,
-			up_data, saved_data);
-	}
-#endif
-
-	debug("Protect off %08lx ... %08lx\n", (ulong)flash_addr_new, end_addr_new);
-	rc = flash_sect_protect(0, (ulong)flash_addr_new, end_addr_new);
-	if (rc != 0)
-		goto efree;
-
-	puts("Erasing Flash...");
-	debug(" %08lx ... %08lx ...", (ulong)flash_addr_new, end_addr_new);
-
-	rc = flash_sect_erase((ulong)flash_addr_new, end_addr_new);
-	if (rc != 0)
-		goto done;
-
-	puts("Writing to Flash... ");
-	debug(" %08lx ... %08lx ...", (ulong)flash_addr_new,
-		(ulong)flash_addr_new + sizeof(env_new));
-	rc = flash_write((char *)&env_new, (ulong)flash_addr_new,
-			 sizeof(env_new));
-	if (rc != 0)
-		goto perror;
-
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	if (up_data) { /* restore the rest of sector */
-		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
-			(long)flash_addr_new + CONFIG_ENV_SIZE, up_data);
-		if (flash_write(saved_data,
-				(long)flash_addr_new + CONFIG_ENV_SIZE,
-				up_data))
-			goto perror;
-	}
-#endif
-	rc = flash_sect_protect(1, (ulong)flash_addr_new, end_addr_new);
-	if (rc != 0)
-		goto efree;
-
-	free(saved_data);
 
 	/* Mark the OLD env copy as old */
 	debug("Protect off %08lx ... %08lx\n", (ulong)flash_addr, end_addr);
@@ -220,15 +243,6 @@ static int env_flash_save(void)
 	}
 
 	return 0;
-
-perror:
-	flash_perror(rc);
-done:
-	flash_sect_protect(1, (ulong)flash_addr_new, end_addr_new);
-efree:
-	free(saved_data);
-
-	return rc;
 }
 #endif /* CMD_SAVEENV */
 
@@ -299,78 +313,14 @@ static int env_flash_save(void)
 {
 	ulong flash_addr_new = CONFIG_ENV_ADDR;
 	const ulong end_addr_new = CONFIG_ENV_ADDR + CONFIG_ENV_SECT_SIZE - 1;
-	env_t	env_new;
-	int	rc = 1;
-	char	*saved_data = NULL;
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	ulong	up_data = 0;
-#endif
+	int rc;
 
-	rc = env_export(&env_new);
+	rc = env_flash_save_common(flash_addr_new, end_addr_new);
 	if (rc)
 		return rc;
 
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	up_data = end_addr_new + 1 - (flash_addr_new + CONFIG_ENV_SIZE);
-	debug("Data to save 0x%lx\n", up_data);
-	if (up_data) {
-		saved_data = malloc(up_data);
-		if (saved_data == NULL) {
-			printf("Unable to save the rest of sector (%ld)\n",
-				up_data);
-			return -ENOMEM;
-		}
-		memcpy(saved_data,
-			(void *)(flash_addr_new + CONFIG_ENV_SIZE), up_data);
-		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%lx\n",
-			flash_addr_new + CONFIG_ENV_SIZE,
-			up_data,
-			(ulong)saved_data);
-	}
-#endif	/* CONFIG_ENV_SECT_SIZE */
-
-	debug("Protect off %08lx ... %08lx\n", flash_addr_new, end_addr_new);
-	rc = flash_sect_protect(0, flash_addr_new, end_addr_new);
-	if (rc != 0)
-		goto efree;
-
-	puts("Erasing Flash...");
-	rc = flash_sect_erase(flash_addr_new, end_addr_new);
-	if (rc != 0)
-		goto done;
-
-	puts("Writing to Flash... ");
-	rc = flash_write((char *)&env_new, flash_addr_new, CONFIG_ENV_SIZE);
-	if (rc != 0)
-		goto perror;
-
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	if (up_data) {	/* restore the rest of sector */
-		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
-			flash_addr_new + CONFIG_ENV_SIZE, up_data);
-		if (flash_write(saved_data,
-				flash_addr_new + CONFIG_ENV_SIZE,
-				up_data))
-			goto perror;
-	}
-#endif
-	rc = flash_sect_protect(1, flash_addr_new, end_addr_new);
-	if (rc != 0)
-		goto efree;
-
-	free(saved_data);
 	puts("done\n");
 	return 0;
-
-perror:
-	flash_perror(rc);
-done:
-	/* try to re-protect */
-	flash_sect_protect(1, flash_addr_new, end_addr_new);
-efree:
-	free(saved_data);
-
-	return rc;
 }
 #endif /* CMD_SAVEENV */
 
-- 
2.53.0

