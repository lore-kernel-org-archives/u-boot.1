Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD58606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VzxZfQ41;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=vu1AZ17b
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 898EA60AF4;
	Tue, 22 Dec 2026 19:53:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U53m7JjPfGzn; Tue, 22 Dec 2026 19:53:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7FBFD60ABA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969191;
	b=ITZINJH76zkeTT9+d4B2M/zoPXhOqU3rD++1vkKhVkrPDKYnqK+BId0oxpGEI2u3kyYe
	 arkJz+oWv7aXkDxrZx9oXmdgiaEaf+IHOzzt6iemvobauVHv3uWeHKyiksT832BVoTb/p
	 E7q/7qWpn+gYTChBAJL+0d7HfsTx/ACR+sS6TO9zH+eRIz2zV54IIAptLCPkiVoum6VD2
	 MAeXk+L0cJbbxgLY5TrKFnTnVtA0aepFG9Rrh59VdpHT8l9yWaI6L3EPtuNMsUFdI5ySr
	 zdkfK6HoQjXfDGqmsXz6DGbB/mhcDpmALurmOVsCsnPQGpG6i/DjJADUIWd3Fs9B02w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969191;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vZgj5lmflvAqxsNcC4FH/a/kP0hJr9Qi5SDhnCw8d/o=;
	b=MwQFEDpoxSJorG4FMf4s3HN+FUBjaLqk+Dr0LWlZlgrAtpKRbtaafUvW5HPIS5iLQgBj
	 rLcDjuNsPZ4e18Npk70KRHkvQD0figZQ0oielHo43q0NGXJ3OP1nONMXAKGO1LiLU4EwK
	 kz3+WemScqz+zqfyJXvxNXx5RfZevMKHnKNc6nNF7Q8mQtFSW04ViFBbwYgF1aHCn+HRV
	 foIrqc+UjQPWZDiGagg79pRyIQIB6K4MSnCwjusPXIon5Z1MZKZ9YlRI6PWaSfbY4U1nx
	 7x4roorFLZC/bg9l4fn8EWirqdVLWYsaJlDbP9ZzR4ko/PZHGDmim+42RTAtg9/NknQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969191;
	bh=vZgj5lmflvAqxsNcC4FH/a/kP0hJr9Qi5SDhnCw8d/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VzxZfQ41JK3Lqkox1okXsZMW1/l7LloYX1m4ZO3dRu1pez6SukQIwa2IDdj/hBrV/
	 m4/hYhbwePYhnCAqTe76JYugBhhfXj6S4NWOQbltFk+QY5P7ViQqvIZKda+rz7km3X
	 VNpDVeieKVIFQFWxn4rIWywZe5HXadRsbDeEaGjrREAurnJLCjKZja/0nmBCdDHcKi
	 K/m4ChRrbUga21G71Pq8E2027bjX8fUz3BGnoUwdioMAbgDkGinN1Zqw1nC/cunx8E
	 bB5pRJIwvh5/AP3cCf69XiGfa39ib08BQKAiJRQyrvDR4kY7fRj1RG686IosVM7Z9D
	 Kw4m47JkbhDZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7FBFD60ABA;
	Tue, 22 Dec 2026 19:53:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 288BE75
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1A36D400B8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wq_cl59cFxOP for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:52:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5CE8A40098
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.161;
 helo=mout-p-103.mailbox.org; envelope-from=marek.vasut+renesas@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=vu1AZ17b
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5CE8A40098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:53 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jv5QB5KwkzKp9J;
 Tue, 22 Dec 2026 20:52:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969170;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vZgj5lmflvAqxsNcC4FH/a/kP0hJr9Qi5SDhnCw8d/o=;
 b=vu1AZ17bEyRrDPYKwJncyd+Rkbm2EFqYHYV26aicS/b8tfrRCvlh80cjaXo1Kuq4mqQcgb
 RMVg+IFDezhu/Q53pR+R8xahi5QmkgtZUTyAtwQBoUguP9Y3bs8P6wW4w7WqIDM6I2Hpgc
 sB4DRjrXu3X7k0PqLOn3hluInqkDG4aHlxHeNOVMdX+dX7mPq+7NLNNo02oIAHgblyFlZn
 K+Sqj0mmFMRW4pUZjF+VOc+oWYZ3uEIz+WhjA7Mw3jA3SUyaP78sx/qxNELt4kzr2c3WcS
 E6YqeZdTsUVoG318f01JUcbfHqNVj6X7rAXtgLdNYmKyv6inoEmxWpHp+YVz7g==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Clement Le Goffic <clegoffic@baylibre.com>, Tom Rini <trini@konsulko.com>
Subject: [RFC][PATCH 10/12] env: flash: Deduplicate redundant environment
 switching
Date: Tue, 22 Dec 2026 20:52:21 +0100
Message-ID: <20261222195238.99502-10-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
References: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 77163efa107d684654d
X-MBO-RS-META: xnqkqwn9myjcs8dwmsncijofurjpmjd7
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

Introduce env_flash_switch() function which implements redundant
environment switching, invoke the function from both saveenv and
loadenv implementations. No functional change.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Clement Le Goffic <clegoffic@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 env/flash.c | 37 +++++++++++++++++--------------------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index fad11689e03..d2af1f903d4 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -204,6 +204,20 @@ static int env_flash_init(void)
 }
 #endif
 
+#if defined(CMD_SAVEENV) || defined(LOADENV)
+static void env_flash_switch(void)
+{
+	env_t *etmp = flash_addr;
+	ulong ltmp = end_addr;
+
+	flash_addr = flash_addr_new;
+	flash_addr_new = etmp;
+
+	end_addr = end_addr_new;
+	end_addr_new = ltmp;
+}
+#endif
+
 #ifdef CMD_SAVEENV
 static int env_flash_save(void)
 {
@@ -231,16 +245,7 @@ static int env_flash_save(void)
 
 	puts("done\n");
 
-	{
-		env_t *etmp = flash_addr;
-		ulong ltmp = end_addr;
-
-		flash_addr = flash_addr_new;
-		flash_addr_new = etmp;
-
-		end_addr = end_addr_new;
-		end_addr_new = ltmp;
-	}
+	env_flash_switch();
 
 	return 0;
 }
@@ -249,16 +254,8 @@ static int env_flash_save(void)
 #ifdef LOADENV
 static int env_flash_load(void)
 {
-	if (gd->env_addr != (ulong)&(flash_addr->data)) {
-		env_t *etmp = flash_addr;
-		ulong ltmp = end_addr;
-
-		flash_addr = flash_addr_new;
-		flash_addr_new = etmp;
-
-		end_addr = end_addr_new;
-		end_addr_new = ltmp;
-	}
+	if (gd->env_addr != (ulong)&(flash_addr->data))
+		env_flash_switch();
 
 	if (flash_addr_new->flags != ENV_REDUND_OBSOLETE &&
 	    crc32(0, flash_addr_new->data, ENV_SIZE) == flash_addr_new->crc) {
-- 
2.53.0

