Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBCB606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IorHmktu;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=o4dq49D5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9709A4070C;
	Tue, 22 Dec 2026 19:53:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kmksaMs_rMLc; Tue, 22 Dec 2026 19:53:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A859B40A4D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969187;
	b=BkZnUXxmhLrX8xsStbz7xd/uioCK91NzghgTuNRwKd9I9eZifUhCDZi+dK1PNTvCX1u1
	 5mfl3RROW7qhXEdRT6hnZu9WIzOcDLYEjgyxCBeLMIK7dZlYAkLLQLOtP2UFmQ3/iAL6J
	 QBzrAKj8FZ0ndtCxEMiTEN9ytgU7+88oUwakeKit4hj0sEmhbv3cI6TsWkze0fSCQKxpc
	 t0qR7OCkUDjOK777qO5QroFovNS2rSG/UERaiDwH7s7+mH9Z/Xf5xv/HzoKM6gYitnWGT
	 tBaMg3acizyXRewO7wqNtIVJJNZPvf8lT8/2xwaJP8bvypRariXwgFEbhtI44+Ki2EA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969187;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3o8r91feDgzh0VuIuzAHUQPLy7I/tSNPEFwm/3TUJyg=;
	b=GNvGIBmKOsMqQprfGtUoiwHUO0lHLQ2nqgjRffF6RVVJMa31CQ9fQHS4MqbKHzh5JnoV
	 h3vb8GWEOb7faF8mzFH8b9UNUYxcG2oeaErrGyBTiZDA53L9x6wZLY35X3LsUrScfwxbj
	 uXPAOjTeMbhuk4Ej4sVo8jKb0izyop2JpH90PjHTo4KU32UIU3clDSBq99GFJwx1DoApJ
	 ZqTZwcLremJEBYEiw2fzO3cO+u1Z+kHpX8NlVE3YSOS7iMfjzdwUu6fM3GV2b/Fgf2fep
	 q1vW15Ic9vQEHJgPe4dKdLQ9oLsOvW+rRKHMKVrKjBIHq1xumc/Q5cJYo+071/YNG1g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969186;
	bh=3o8r91feDgzh0VuIuzAHUQPLy7I/tSNPEFwm/3TUJyg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IorHmktu8etwup2FuxBnDGKxwQZjossAhhJmo41lF/fErZwxSmv/uVzT+7yuNL1e0
	 4hnJcogIb8FBemZbqXJAY84PV/N68rwvedzbQpIzckOEfo/QRB9v1/zQQSHXrGJbRx
	 beQ0kS0JTcloUQg5Oo9vVybs+MhPeu4570eTKvTQoo63g60Q0GAaNlecl7xcqj5XXC
	 gOclwyRRnoJN+RYgbZHrIGP1Ntv51I8t51EXAC0mFV7YNWuBj7ZnGImevOQhUWp2zk
	 3huf4NK41h58e/NiF1Kq4LjusNA8AGgQCUgTmC60627/iQ2WtZ16SDYsgikHtkpFCM
	 BWBrlEWMTUxZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A859B40A4D;
	Tue, 22 Dec 2026 19:53:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F0C675
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0F01C60AB8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Oi5QbniTAZ2U for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:52:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8F0DB605CA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::202"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::202; helo=mout-p-202.mailbox.org;
 envelope-from=marek.vasut+renesas@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=o4dq49D5
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org
 [IPv6:2001:67c:2050:0:465::202])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8F0DB605CA
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:52 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jv5Q932FtzMm8x;
 Tue, 22 Dec 2026 20:52:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969169;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=3o8r91feDgzh0VuIuzAHUQPLy7I/tSNPEFwm/3TUJyg=;
 b=o4dq49D5bbLYjKFBu/C7TjNACR6N3beW6yqO6R2Uj/Ks90fzNI9iBG+uVehvYTRXj6zN5o
 mZBbYmgmyyjoBxxXkBUguG2qQ32u8yhy6ysh4zSJBM3sxsyDp3Af0lDlUwx6QcGVxcX01m
 FDuwi28tVdUugmvHFxudmFsHCy1fMxGNaHtNL+D5otwEtuVI12BL26yDSUQNux9kmaRo9e
 9CK57W4WGj6esg5tuOa6hS1KMGWIQVSQFnMsEr740C6q3G75tz1Clsi9nuPIOKW8WdyChC
 lN+TIKlQEB/fJ26cF/H78o7BBsCh+UwmigqvIs1DjDhBg/3k4mriD5WaKpu1GQ==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Clement Le Goffic <clegoffic@baylibre.com>, Tom Rini <trini@konsulko.com>
Subject: [RFC][PATCH 08/12] env: flash: Fix debug print
Date: Tue, 22 Dec 2026 20:52:19 +0100
Message-ID: <20261222195238.99502-8-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
References: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 29b71d1569f5ef925a4
X-MBO-RS-META: cd681kqt9ya5nyd5hesyar4zrxnbdfak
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

The flash_write() which follows the debug print writes the entire
environment, not only the data. The content has nothing to do with
env_ptr. Fix the debug print.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Clement Le Goffic <clegoffic@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 env/flash.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index edfe987ed52..83359d44e57 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -168,9 +168,8 @@ static int env_flash_save(void)
 		goto done;
 
 	puts("Writing to Flash... ");
-	debug(" %08lx ... %08lx ...",
-		(ulong)&(flash_addr_new->data),
-		sizeof(env_ptr->data) + (ulong)&(flash_addr_new->data));
+	debug(" %08lx ... %08lx ...", (ulong)flash_addr_new,
+		(ulong)flash_addr_new + sizeof(env_new));
 	rc = flash_write((char *)&env_new, (ulong)flash_addr_new,
 			 sizeof(env_new));
 	if (rc != 0)
-- 
2.53.0

