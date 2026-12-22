Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A471606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AB0wE2U6;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=jrUhDAEe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 08040406CA;
	Tue, 22 Dec 2026 19:52:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W8lwKaRCB9mo; Tue, 22 Dec 2026 19:52:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1D51F40661
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969174;
	b=Ve7e0Yh+NQVoOHCGCYCi2duVI/8uxgjp/lRb8M34xfBOvbhTWTbzFNbyIuuzN/2qZ50E
	 FDSKG2i63bRpXrc8hNtGsW5Av5/BEkUbSddaHxSHAhQUzMN4edDUkHke8mgSB7JUsyMk8
	 whq4BKE8BS1Sji8jMF4HCBjswI0QqJivb0o7MEBgB86kPtLMJ3fPDcdBqQZcrcvAHH/SC
	 9Jd2GmYuuW+TmVbSBmcbZhPBMVMFHmJppMA9vHn9ssiUIxDe4d5P5QLEXxjntAy1I8rQb
	 Q1Isv0Zw+rcNQC8P8ms5i7o1hFyfA26Rnhmpzf8iC6SZwtVWKMWr4QgPez/iTOxgOwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969174;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=X5VSLGsZmNs4AsAVxCjFMjuFxonlXa3HZW/1WMxy0Sk=;
	b=ezkyu+96HDH6+5fVXuQxnLCOZtremSlfNZYXE0UD+daLQCLcJu/I+DGndWLVHkdGB0wt
	 bztNQXrIXRcDf2A+lxZLz3ufSHjDK6513qfKXdfQPPArnkxQQQDLTR/JXlqUaeOzlrJcR
	 f3wx2pGi5Q+sYuXiYoUieVT+NjPCgxecM21JZgcd8bDpDXWPbUDEB69C6faNz/nJuvTSr
	 sBOv7sFhM4sTntrdNRbwHknnTqEdR3ZTTbLc67TXcYjGkYY2XOi/TURsi1ymqnDgao2X5
	 /+Zc70qoQMHwKrqQ4Vkra/uexpxy1ArXb4mmSpIqwCRJXnxo57pAOWUsbVoWlD3h1SA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969174;
	bh=X5VSLGsZmNs4AsAVxCjFMjuFxonlXa3HZW/1WMxy0Sk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AB0wE2U6PslGF3cvCxp515SxI70XGtmrF/nCWireQn02c4qQMC2+d6kQYMrPju/yI
	 y31AdTtFANci+s1GySqWj7HZYW/oNUbkN5AtGzBafud9XiTzqQ/AC7Z3YunEJ4i+ET
	 T4XSqxNdw8AZ15u5WP77lBv6pyAdx8ccQqVHX8bTW7PQFtew/qqs6YbDBcUJE/Fice
	 bKT9TXpE33eHH4gP045iLeP3mzOpuet1WmgkbEj61pbjrq1Uk9X+8e4Upvxp4A2qt7
	 YVksEy233IoeTZMr2Tw65qgtcXhha5/0gSZzx46aT+YnwArh0oztH84rchEM2S4OhE
	 K5JBGJ8Q452qw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1D51F40661;
	Tue, 22 Dec 2026 19:52:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DC163F0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F3DC540098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ub5pf1BGSKnP for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:52:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DFB6B400B8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::201"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::201; helo=mout-p-201.mailbox.org;
 envelope-from=marek.vasut+renesas@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=jrUhDAEe
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org
 [IPv6:2001:67c:2050:0:465::201])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DFB6B400B8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:49 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jv5Q60G6XzMlvF;
 Tue, 22 Dec 2026 20:52:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969166;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=X5VSLGsZmNs4AsAVxCjFMjuFxonlXa3HZW/1WMxy0Sk=;
 b=jrUhDAEeOFNsOqoE8D+rLLJkhvXBZ8p3dMDwu4/dbE0G8Sj7hQc7jByFImg6jzyLVHUEyp
 0RuZ3wehVhkQDFOyjyKYoTKDEpJKsVs7nOiEEbbf/E4IwUHncJNCBZWXIqXRI9u8k+ysuc
 +AkbHXKwnDQ9pioRTj5x/nW3w6ZaKAh0SZgEFrJQJvoW60lETRZ9KOtucAO8quhiKw7w74
 q5dA7hSnqexNCjryDoN7hymMiSd3FE+xmZPCMfYYOceC1bCU9vBxYmhUgx548BL5nulclV
 2wpuwYCGKciw5hA2FetxmSh5bRxVIwLtf7ntkAm7R7RsyzTTho0djjUF4gem4Q==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Clement Le Goffic <clegoffic@baylibre.com>, Tom Rini <trini@konsulko.com>
Subject: [RFC][PATCH 03/12] env: flash: Fold global end_addr into
 CONFIG_ENV_ADDR_REDUND
Date: Tue, 22 Dec 2026 20:52:14 +0100
Message-ID: <20261222195238.99502-3-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
References: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: e2370c797774c67ffb5
X-MBO-RS-META: b8iq9nbydnfzseagrztz1hhsj4i8jo6c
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

The global end_addr variable is only used by redundant environment, the
plain environment code uses CONFIG_ENV_ADDR + CONFIG_ENV_SECT_SIZE - 1
value without ever changing the value. Make global end_addr available
only to redundant environment code and fold end_addr value into plain
environment code. No functional change.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Clement Le Goffic <clegoffic@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 env/flash.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 73960f025fa..7369584660b 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -54,12 +54,12 @@ static env_t *env_ptr = (env_t *)CONFIG_ENV_ADDR;
 #endif
 static __maybe_unused env_t *flash_addr = (env_t *)CONFIG_ENV_ADDR;
 
+#ifdef CONFIG_ENV_ADDR_REDUND
+
 /* CONFIG_ENV_ADDR is supposed to be on sector boundary */
 static ulong __maybe_unused end_addr =
 		CONFIG_ENV_ADDR + CONFIG_ENV_SECT_SIZE - 1;
 
-#ifdef CONFIG_ENV_ADDR_REDUND
-
 static env_t __maybe_unused *flash_addr_new = (env_t *)CONFIG_ENV_ADDR_REDUND;
 
 /* CONFIG_ENV_ADDR_REDUND is supposed to be on sector boundary */
@@ -287,6 +287,7 @@ static int env_flash_init(void)
 #ifdef CMD_SAVEENV
 static int env_flash_save(void)
 {
+	const ulong end_addr = CONFIG_ENV_ADDR + CONFIG_ENV_SECT_SIZE - 1;
 	env_t	env_new;
 	int	rc = 1;
 	char	*saved_data = NULL;
-- 
2.53.0

