Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FDF606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hN4y72Zg;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ftcVzeXH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6938860AC7;
	Tue, 22 Dec 2026 19:52:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9dcS4S3uvqUO; Tue, 22 Dec 2026 19:52:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 99E19608D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969178;
	b=djFFL3vEYmpquw9y1pjIGLgaHs2IEt5/2S84Unh3FgXp5wDLEyWJx9HVoCEDy1mdL2Ga
	 6V1Dno0V7eTzovzO8kIM+IQ6cYSXAYLxsYBc0FiDQ/4BKksj0kblEJoOW0pbIkzR6dgou
	 DT3V8O5qQWAuQgVT/j/7+4/HbLyke4LwECjnAnDGl+ltg556qix8KWSJ0wNz35Fnbwv56
	 2L1XaDZ7OidHmSqeElyka4wvCAgSB8tkkzluodDq1L69k2Ggh9OCxAFUkkHJPQyyuSqiV
	 KvjnObBtCdjBJuvut5GHIfJjogS2H+OfDi6qsjgUQy3ToUPPwmUBYHDkvN0TbPG35zQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969178;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+u27xl1Mkw2lxDT0j9wuHzz+pVrwWpUxCzqC0R9MhCs=;
	b=adOLoGATOIZRNBLbS4OFxh1QqmYRemBLJVlsqQeC+j7F2KixzU6Spuou66W/ME7jrBHy
	 0quk4xqslHzaeJyM670LUxZSOmbn2nhy7xVUTX9VC6vwXQWIoYiPKauqipze8ERiGnvQy
	 oFAwRgtXzR+VV74uJ9G0xifU51LsSszxCi1NPOzYw81LX25MHL8wkZkidqjBG6dvc3R+Q
	 3MjYCFxxEonqKmrcXjSafnP39GxbgI0xxqiTKIGrYWx0DBfAzuAxhbS2IZ0sREU7oIuDC
	 VKCYdBqgEF3CFSSqRJAR9aOzpyLBomOednyWN84y7IcSkRfbpF/oTCzUdEpDC+nAgHA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969178;
	bh=+u27xl1Mkw2lxDT0j9wuHzz+pVrwWpUxCzqC0R9MhCs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hN4y72Zgiqc6ybJNNoa8fKPmZsHBzSaig3MxQHC8/HBA8Elqb3fj+kv/3MeHStlO9
	 rLcOAbebOGOmvxp+ryfV+az9Tju8yjlcwjCqmtAA9rPQ/RaV9tXDjyigqrbNIPigwa
	 +g5on7X5V/kF5wNmbxAhv3ShOSu92qKR/JMuN/5ByFpsN9VbgjJP/ChXz3kJdSPEfI
	 +FozPcymBWH1TgFeYPI7ZFt2X49oH04/zdSN6S4xO+SkR5uss+7VMnO3av2Bj2KBhF
	 vxQXGzolcp0JbRQEy5R4132gQ2EjlK8Yet2RfBR4Xro8Swi3O1alhxqGNPiSLVYp82
	 EBGIr2zGRpfXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 99E19608D9;
	Tue, 22 Dec 2026 19:52:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 00DBF1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E685680DCB
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w7ma_vjvc1ML for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:52:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BCCCF80AD1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::102"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::102; helo=mout-p-102.mailbox.org;
 envelope-from=marek.vasut+renesas@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=ftcVzeXH
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org
 [IPv6:2001:67c:2050:0:465::102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BCCCF80AD1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:50 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jv5Q64LMRzKw5l;
 Tue, 22 Dec 2026 20:52:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969166;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+u27xl1Mkw2lxDT0j9wuHzz+pVrwWpUxCzqC0R9MhCs=;
 b=ftcVzeXH505+5gy6HQWkrfJOB/T5ZB8/HVlqBE15+qV3WWSOMPPu+tGIrKa4VxjIMbwn0E
 qrw9YoMUN2ALURk2J6iPq3ss58Zvk9WFhyLicMqaeAEl/CN3vAs7u3O4a3VG20eOCbn2wy
 G0Rc9tjL272Hpms6Y/u+d80GPVKiROzm38ToYEDJtchGz33aGofS9zKrr0ZnPV3BBD9yng
 ybMkSM1snP0qHCZz7nKePzPyHQyZ9GWfH3HBSR+xmuELluZeik3Na0fZBOoRlU5hs2JEFn
 6+X2pM2co/vNp76mYcPLFevIgjj7Sd1QKlPSxQDNTEq7b691EO70ceHHT3JNdg==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Clement Le Goffic <clegoffic@baylibre.com>, Tom Rini <trini@konsulko.com>
Subject: [RFC][PATCH 04/12] env: flash: Fold global flash_addr into
 CONFIG_ENV_ADDR_REDUND
Date: Tue, 22 Dec 2026 20:52:15 +0100
Message-ID: <20261222195238.99502-4-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
References: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: b35a216d28b7eb6ec57
X-MBO-RS-META: 7sodohm4us7fx6tzbrjg53h7sed13qn7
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

The global flash_addr variable is only used by redundant environment,
the plain environment code uses CONFIG_ENV_ADDR. value without ever
changing the value. Make global flash_addr available only to redundant
environment code and fold flash_addr value into plain environment code.
Drop various type casts as a result. No functional change.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Clement Le Goffic <clegoffic@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 env/flash.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 7369584660b..53d1934ea23 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -52,9 +52,9 @@ static env_t *env_ptr = &embedded_environment;
 static env_t *env_ptr = (env_t *)CONFIG_ENV_ADDR;
 #endif /* ENV_IS_EMBEDDED */
 #endif
-static __maybe_unused env_t *flash_addr = (env_t *)CONFIG_ENV_ADDR;
 
 #ifdef CONFIG_ENV_ADDR_REDUND
+static __maybe_unused env_t *flash_addr = (env_t *)CONFIG_ENV_ADDR;
 
 /* CONFIG_ENV_ADDR is supposed to be on sector boundary */
 static ulong __maybe_unused end_addr =
@@ -287,6 +287,7 @@ static int env_flash_init(void)
 #ifdef CMD_SAVEENV
 static int env_flash_save(void)
 {
+	ulong flash_addr = CONFIG_ENV_ADDR;
 	const ulong end_addr = CONFIG_ENV_ADDR + CONFIG_ENV_SECT_SIZE - 1;
 	env_t	env_new;
 	int	rc = 1;
@@ -294,7 +295,7 @@ static int env_flash_save(void)
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	ulong	up_data = 0;
 
-	up_data = end_addr + 1 - ((long)flash_addr + CONFIG_ENV_SIZE);
+	up_data = end_addr + 1 - (flash_addr + CONFIG_ENV_SIZE);
 	debug("Data to save 0x%lx\n", up_data);
 	if (up_data) {
 		saved_data = malloc(up_data);
@@ -304,17 +305,17 @@ static int env_flash_save(void)
 			goto done;
 		}
 		memcpy(saved_data,
-			(void *)((long)flash_addr + CONFIG_ENV_SIZE), up_data);
+			(void *)(flash_addr + CONFIG_ENV_SIZE), up_data);
 		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%lx\n",
-			(ulong)flash_addr + CONFIG_ENV_SIZE,
+			flash_addr + CONFIG_ENV_SIZE,
 			up_data,
 			(ulong)saved_data);
 	}
 #endif	/* CONFIG_ENV_SECT_SIZE */
 
-	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr, end_addr);
+	debug("Protect off %08lX ... %08lX\n", flash_addr, end_addr);
 
-	if (flash_sect_protect(0, (long)flash_addr, end_addr))
+	if (flash_sect_protect(0, flash_addr, end_addr))
 		goto done;
 
 	rc = env_export(&env_new);
@@ -322,20 +323,20 @@ static int env_flash_save(void)
 		goto done;
 
 	puts("Erasing Flash...");
-	if (flash_sect_erase((long)flash_addr, end_addr))
+	if (flash_sect_erase(flash_addr, end_addr))
 		goto done;
 
 	puts("Writing to Flash... ");
-	rc = flash_write((char *)&env_new, (long)flash_addr, CONFIG_ENV_SIZE);
+	rc = flash_write((char *)&env_new, flash_addr, CONFIG_ENV_SIZE);
 	if (rc != 0)
 		goto perror;
 
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	if (up_data) {	/* restore the rest of sector */
 		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
-			(ulong)flash_addr + CONFIG_ENV_SIZE, up_data);
+			flash_addr + CONFIG_ENV_SIZE, up_data);
 		if (flash_write(saved_data,
-				(long)flash_addr + CONFIG_ENV_SIZE,
+				flash_addr + CONFIG_ENV_SIZE,
 				up_data))
 			goto perror;
 	}
@@ -348,7 +349,7 @@ perror:
 done:
 	free(saved_data);
 	/* try to re-protect */
-	flash_sect_protect(1, (long)flash_addr, end_addr);
+	flash_sect_protect(1, flash_addr, end_addr);
 	return rc;
 }
 #endif /* CMD_SAVEENV */
@@ -356,7 +357,9 @@ done:
 #ifdef LOADENV
 static int env_flash_load(void)
 {
-	return env_import((char *)flash_addr, 1, H_EXTERNAL);
+	const char *flash_addr = (const char *)CONFIG_ENV_ADDR;
+
+	return env_import(flash_addr, 1, H_EXTERNAL);
 }
 #endif /* LOADENV */
 
-- 
2.53.0

