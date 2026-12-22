Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3FE606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pzchO8RY;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=TtfVvwSj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1AAD340675;
	Tue, 22 Dec 2026 19:53:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TvFLLWXzSHYC; Tue, 22 Dec 2026 19:53:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3839440687
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969180;
	b=mXsBU9Oy0V6ieIQt+5hzdXwna5YAH2H3euJVY4HgO1v/+OS6XVjvDruUWnusqD6p39QK
	 gbzO107oPNEo8wLXS4g972BJONt7ow1r+DdLQLbXuT1qhwMIUJPIG6bC1+mfTR3nANo0I
	 ueN831WB+NK6eDbtltXKsv+EhUWDGQYpttzFrnBJSTU9OhxaTOxgV04aDRCK8Sv+5gkZ9
	 ivTVJ0wekKo4ga/8mhhTYmNnTHBmhujiAZjC05gtPsJxa5TMr53l+HTo3JJJJJPvZCYHG
	 DUBMHLtEzloXDhNxoKN9mS+pkqpVsBwOxIiVaO0CE6UAj425gM4YpEPMA8ir9jcLiIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969180;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DGbp879ZAm9D3MpHe/iT/sQe6b8ZtD+H9Ko4inI0eL8=;
	b=iR1Y15rMlpVSSXWZ7tSMvkEDmOqQOOkB2fmTZmGSWCSMKATLW65KZvNJokzyP6OCqxFK
	 oYkaMDLuvM/ePFHqH9mrZbllIu+M36l7x9Gf1f0+DR6oyaMa206k1GFPlCwsPW+lOi2eR
	 anPYIRO3Eyptz/GV3jI46tENwshX+ujFI9gIEMhX66dDavvMpUP0J2+4VFd9g6PiOv8h1
	 TV0r/9hE6FCTOtkGDPTkGu6zyLfGa1KILHIsTyuJrn6P/eGRGPcJK3bUSBSDbTLQDTX4l
	 5oPZ0PvZtX+6S+kbKL+eK1kZOQpD1NXsIt3h2Y3EMynFPQxRQuNz7vp2Se91ocCqzQA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969180;
	bh=DGbp879ZAm9D3MpHe/iT/sQe6b8ZtD+H9Ko4inI0eL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pzchO8RYe/EucTeTRGk+k0Ka5rRFWKZf+iegdZfkBAATBfPjmcUvfWZnTe8/DxB4Q
	 87fveMOuNsm3JEqkrzi9orLhuOqn6o5FHChohqpBPDCZjtralNcsFEWfw1DttVm0a+
	 hdAI/1gJkmpXUDeCU+fBSPJoeQ/8ua+Zl9utg4T/YG/D9XWHofdGy0s6JtsIC7LgSn
	 fKK8kigqn6Jo2N7ZoguKFF+1pU0hJTov/EMmHUAFyJtrO0Lvoes3N6EHCFbXppxx8J
	 tWokZ6ENnwQ7UM28LJbFtOaMRm/fJyjG3HJ6TIu2dOm+j97utc5NyFsRtyjzKYVnYU
	 BNtw/MF6DYmCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3839440687;
	Tue, 22 Dec 2026 19:53:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 807F83F0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 66A70400FF
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 557tCjOXs0Cu for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:52:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 71F1140098
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.161;
 helo=mout-p-103.mailbox.org; envelope-from=marek.vasut+renesas@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=TtfVvwSj
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 71F1140098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:51 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jv5Q738FVzKnQn;
 Tue, 22 Dec 2026 20:52:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969167;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=DGbp879ZAm9D3MpHe/iT/sQe6b8ZtD+H9Ko4inI0eL8=;
 b=TtfVvwSjZ3T3gFyPphSl6UMjeh52hUlowxM9FYuszCuQRSlLU8lir7FqKqWyl6G60dX2zx
 CbCFHUkz/pzoepq7p5DnqwXkmOJncruURRSVbQbqN6D3zev4IJ3zta+vlAiv1mESy9xwvj
 xYhWviQmMqLyRZ2n4Oc+1xK8Zullq1UcpH3YeVaV1nOCyK0MrDsehHnPm2wTHfOfE3VktB
 WNtRvAxFok++d+xm5rVbTo1VSuvdCFbNauEjSk1z9CBT2RAUm4nB6CeXZ/nfpEBUjaY/rf
 GsAdTgZX+reWRioCgJ7T63Li+altuSuc+/MwBskTBGOO0c1ZTd+EOwGJfAVO8g==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Clement Le Goffic <clegoffic@baylibre.com>, Tom Rini <trini@konsulko.com>
Subject: [RFC][PATCH 05/12] env: flash: Align flash_addr and end_addr variable
 names
Date: Tue, 22 Dec 2026 20:52:16 +0100
Message-ID: <20261222195238.99502-5-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
References: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: 7aoi4te4d7d4ijfggjiu9aej8rj93a4n
X-MBO-RS-ID: 2267509bb6cbd313908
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

Rename flash_addr to flash_addr_new and end_addr to end_addr_new
in plain environment env_flash_save() to align the variable names
with redundant environment variable names. This makes validation
of deduplication easier. No functional change.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Clement Le Goffic <clegoffic@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 env/flash.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 53d1934ea23..2fd6e8463a9 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -287,15 +287,15 @@ static int env_flash_init(void)
 #ifdef CMD_SAVEENV
 static int env_flash_save(void)
 {
-	ulong flash_addr = CONFIG_ENV_ADDR;
-	const ulong end_addr = CONFIG_ENV_ADDR + CONFIG_ENV_SECT_SIZE - 1;
+	ulong flash_addr_new = CONFIG_ENV_ADDR;
+	const ulong end_addr_new = CONFIG_ENV_ADDR + CONFIG_ENV_SECT_SIZE - 1;
 	env_t	env_new;
 	int	rc = 1;
 	char	*saved_data = NULL;
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	ulong	up_data = 0;
 
-	up_data = end_addr + 1 - (flash_addr + CONFIG_ENV_SIZE);
+	up_data = end_addr_new + 1 - (flash_addr_new + CONFIG_ENV_SIZE);
 	debug("Data to save 0x%lx\n", up_data);
 	if (up_data) {
 		saved_data = malloc(up_data);
@@ -305,17 +305,17 @@ static int env_flash_save(void)
 			goto done;
 		}
 		memcpy(saved_data,
-			(void *)(flash_addr + CONFIG_ENV_SIZE), up_data);
+			(void *)(flash_addr_new + CONFIG_ENV_SIZE), up_data);
 		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%lx\n",
-			flash_addr + CONFIG_ENV_SIZE,
+			flash_addr_new + CONFIG_ENV_SIZE,
 			up_data,
 			(ulong)saved_data);
 	}
 #endif	/* CONFIG_ENV_SECT_SIZE */
 
-	debug("Protect off %08lX ... %08lX\n", flash_addr, end_addr);
+	debug("Protect off %08lX ... %08lX\n", flash_addr_new, end_addr_new);
 
-	if (flash_sect_protect(0, flash_addr, end_addr))
+	if (flash_sect_protect(0, flash_addr_new, end_addr_new))
 		goto done;
 
 	rc = env_export(&env_new);
@@ -323,20 +323,20 @@ static int env_flash_save(void)
 		goto done;
 
 	puts("Erasing Flash...");
-	if (flash_sect_erase(flash_addr, end_addr))
+	if (flash_sect_erase(flash_addr_new, end_addr_new))
 		goto done;
 
 	puts("Writing to Flash... ");
-	rc = flash_write((char *)&env_new, flash_addr, CONFIG_ENV_SIZE);
+	rc = flash_write((char *)&env_new, flash_addr_new, CONFIG_ENV_SIZE);
 	if (rc != 0)
 		goto perror;
 
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	if (up_data) {	/* restore the rest of sector */
 		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
-			flash_addr + CONFIG_ENV_SIZE, up_data);
+			flash_addr_new + CONFIG_ENV_SIZE, up_data);
 		if (flash_write(saved_data,
-				flash_addr + CONFIG_ENV_SIZE,
+				flash_addr_new + CONFIG_ENV_SIZE,
 				up_data))
 			goto perror;
 	}
@@ -349,7 +349,7 @@ perror:
 done:
 	free(saved_data);
 	/* try to re-protect */
-	flash_sect_protect(1, flash_addr, end_addr);
+	flash_sect_protect(1, flash_addr_new, end_addr_new);
 	return rc;
 }
 #endif /* CMD_SAVEENV */
-- 
2.53.0

