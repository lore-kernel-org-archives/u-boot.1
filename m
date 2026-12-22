Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDDD606A333
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GUUbfPrl;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=w0/yiKTN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCF7F60AC1;
	Tue, 22 Dec 2026 19:53:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oWnixszjVcTs; Tue, 22 Dec 2026 19:53:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 27ED260AAD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969185;
	b=TKcTwJMJH0ydyv/qtvj94Y+D6COtutTDLpzrrd2sSzgXRLgB2NI0oCNZez6CDESZVdSz
	 zW8CdAyje+2w3f+B5wRjJDp76Gk6tup2WK4VOrzQWAOaZyy1c6G7fwl3V0CG8RcNHcuam
	 +6uZ6MSiuBPNNkTlCPvnHJBqHQWisT+PVtO5a1Q4eC1gh4vfAHy3nuXkwQJfgd7ZrSQBk
	 V9fD2/RK2cjBuI4afYPhyLTu+nJemDTJqutGz9No+ltW+77B+WIDo4yKd3YRsN1fweUgB
	 yDnOH3i2DDavA1nBU3vWjz+E5KY3wzOv84rRSaN/4Pnxa4JGaUcALudQunYSdU9YJlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969185;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ROToykGS07g2qMGYfhsEd+sTJNWDnlZoIoAW3A6wejw=;
	b=qg0hgCiBZrOe7CjpU1DTHhFhnvZ6cHcHhLlNV2DbLQ12c+JT+WFHAvpjyHDE9zA0pwjv
	 oRQ76Nwwrcew3x4AwGCXQ29gK+sN4MdzIDqzATZiT+qZJXqvoAMW5Yc+8LNyq44Fx3RPE
	 kzKh0qsxigR2SXxIw+eXSxfWS/u34l/SIuHo0RXRMbakGa/fbgujd3luU3vmSmirywzNo
	 tPGUkCnysE/DN8Sa/mVQUivyfqhGA4KqfIwBnsJanckH/DOqF31waer+HocSaAh8mpBol
	 Zn39mtLV8PtpH1BPvLJW2qYfjW976IQepwlLtyhR5pCnf8tb3IMD6oBjpqvrclXOBDg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969185;
	bh=ROToykGS07g2qMGYfhsEd+sTJNWDnlZoIoAW3A6wejw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GUUbfPrlwzRGDty9QELZVEHhPgf263WwDvjjNhXeoZbqcL1fHnvzZ9gfOvALkHx2f
	 2/XUYMU6IqF5S7QZOE/keKTcmQc2WLLVoD1rNrH8aFzPT1AlYHPa9B/QJCLTPSxH90
	 Pf9e0DtTBKvg0RRUDBTKnFfSukLpi+r+padZcgk6p8d1x8xDH1h/KkkN+MFBF+8U5P
	 VPDPuIeTrdQYfCm5yEgAoLlfype7uo+DzcjYmuWAFJ5Dz3iFWmomLpHmp4j4T4nOjW
	 WkUQ8ffKbN0Y5/JwZRmJ2YqoZmN8zxw4MN3odeExrZAt6542pp11iVkKeoksea6eEY
	 GCX3zomDgHyQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 27ED260AAD;
	Tue, 22 Dec 2026 19:53:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B15D73F0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A2D8340098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Oyj9Cy5cpPyv for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:52:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E1A95400B8
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.171;
 helo=mout-p-201.mailbox.org; envelope-from=marek.vasut+renesas@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=w0/yiKTN
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E1A95400B8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:51 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jv5Q84MLczMlvk;
 Tue, 22 Dec 2026 20:52:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969168;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ROToykGS07g2qMGYfhsEd+sTJNWDnlZoIoAW3A6wejw=;
 b=w0/yiKTNqgm6YSqfHhNaEPsZxJ013HeK9w1OVd2Bpoarpg6H3cHv84A0agg5151uUQqsJ6
 v0ux3Ft1MwtH4otremURPjPUYP92GtTbs14k7XvOV8D14BY3JqgkPUkCSHFZAHqu+padjB
 7sxBRVjEOFbVMgnNWlwlulSc741Ex7j3ktpTxUmd1kUVLp7iEKEIlMyZHETDMdmwcoKqeD
 SQDhCIHPRkH/Qx7aJi0nYSEi1jFXGSCIADW7vjBPsQHYq+BajI7+uA81IV+qr0dnr2yT7K
 6iD4ZyoMk+dQY+aWn5c67GBGMbKf/Xm/geaj7GHqkJUqojCpnZVraPk2CdeR2w==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Clement Le Goffic <clegoffic@baylibre.com>, Tom Rini <trini@konsulko.com>
Subject: [RFC][PATCH 07/12] env: flash: Consistently use %x
Date: Tue, 22 Dec 2026 20:52:18 +0100
Message-ID: <20261222195238.99502-7-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
References: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 6971dc25cc36100fd2b
X-MBO-RS-META: 6p5oyzyfu6j4t6rtmryweenkrjtuiecw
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

Use %lx and %08lx consistently, this helps deduplication, but it is
also the more compatible option with reduced printf implementations.
No functional change, except that the printing is now lowercase in
all cases.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Clement Le Goffic <clegoffic@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 env/flash.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 9f872e42cd4..edfe987ed52 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -138,7 +138,7 @@ static int env_flash_save(void)
 
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	up_data = end_addr_new + 1 - ((long)flash_addr_new + CONFIG_ENV_SIZE);
-	debug("Data to save 0x%lX\n", up_data);
+	debug("Data to save 0x%lx\n", up_data);
 	if (up_data) {
 		saved_data = malloc(up_data);
 		if (saved_data == NULL) {
@@ -149,26 +149,26 @@ static int env_flash_save(void)
 		memcpy(saved_data,
 			(void *)((long)flash_addr_new + CONFIG_ENV_SIZE),
 			up_data);
-		debug("Data (start 0x%lX, len 0x%lX) saved at 0x%p\n",
+		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%p\n",
 			(long)flash_addr_new + CONFIG_ENV_SIZE,
 			up_data, saved_data);
 	}
 #endif
 
-	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr_new, end_addr_new);
+	debug("Protect off %08lx ... %08lx\n", (ulong)flash_addr_new, end_addr_new);
 	rc = flash_sect_protect(0, (ulong)flash_addr_new, end_addr_new);
 	if (rc != 0)
 		goto efree;
 
 	puts("Erasing Flash...");
-	debug(" %08lX ... %08lX ...", (ulong)flash_addr_new, end_addr_new);
+	debug(" %08lx ... %08lx ...", (ulong)flash_addr_new, end_addr_new);
 
 	rc = flash_sect_erase((ulong)flash_addr_new, end_addr_new);
 	if (rc != 0)
 		goto done;
 
 	puts("Writing to Flash... ");
-	debug(" %08lX ... %08lX ...",
+	debug(" %08lx ... %08lx ...",
 		(ulong)&(flash_addr_new->data),
 		sizeof(env_ptr->data) + (ulong)&(flash_addr_new->data));
 	rc = flash_write((char *)&env_new, (ulong)flash_addr_new,
@@ -178,7 +178,7 @@ static int env_flash_save(void)
 
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	if (up_data) { /* restore the rest of sector */
-		debug("Restoring the rest of data to 0x%lX len 0x%lX\n",
+		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
 			(long)flash_addr_new + CONFIG_ENV_SIZE, up_data);
 		if (flash_write(saved_data,
 				(long)flash_addr_new + CONFIG_ENV_SIZE,
@@ -193,7 +193,7 @@ static int env_flash_save(void)
 	free(saved_data);
 
 	/* Mark the OLD env copy as old */
-	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr, end_addr);
+	debug("Protect off %08lx ... %08lx\n", (ulong)flash_addr, end_addr);
 	rc = flash_sect_protect(0, (ulong)flash_addr, end_addr);
 	if (rc != 0)
 		return rc;
@@ -330,7 +330,7 @@ static int env_flash_save(void)
 	}
 #endif	/* CONFIG_ENV_SECT_SIZE */
 
-	debug("Protect off %08lX ... %08lX\n", flash_addr_new, end_addr_new);
+	debug("Protect off %08lx ... %08lx\n", flash_addr_new, end_addr_new);
 	rc = flash_sect_protect(0, flash_addr_new, end_addr_new);
 	if (rc != 0)
 		goto efree;
-- 
2.53.0

