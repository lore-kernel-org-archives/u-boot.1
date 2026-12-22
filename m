Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374C5606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pEoSZfa4;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=qKIJsO2e
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F384140A80;
	Tue, 22 Dec 2026 19:53:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RGeLtTRM12CJ; Tue, 22 Dec 2026 19:53:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 359E4406FB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969193;
	b=W3/AHvU/kAZDDAbArX9BB6wI89nfT3U9SqwPjICoOiKKLVXlw2oZO8TcxS/d2KE7dPl5
	 Jj20WA3NOEpx56RtZTkUBf1fR6NFLsKykLBAAPLJ5OwS2zinC8yZZwZQe5UAwD/bDJfqn
	 HRM2HJiSQqW88dKZwxiQ1g1l6XQqsx9TfjOpVSEVfTZXvvlQ60fUqkShfBNhPiUIt2Sgd
	 aZAz8GgfFfpZVr0Smpj7yLuAfnAvpIyiCdilZvAnLE6mI37D03Rx/z9BPpSRdhuTici+8
	 WGzMIyRJc6WBd8Vh764uYRAKb8RLlr7y7WzGl57wyePK8Bx8vg9s+TSVgk5B1bKOKow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969193;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=quSa/NgTq3SASRQg9TPAsabFF3vIcGS9SqiokTTuzHo=;
	b=UH2vOZW+IH2/b53XYNbzLrl8oZcfDShyG6Jz9otZwp8GK/N27XBv4vmc4eWcIQj6nfRA
	 LgN4D7nHwcwyMEct8Tsvm+OBBX+njkpETUePT28R08G77RpXJDErsJb55X/ruFjjGstTc
	 JXdhJZeurARLQpmdta8MSfLzLQyD0DTCKK8fin9nM1TXLsqHv74KVv74zlBUb1zAQreTY
	 joFE9accDcdKMjZoxRbt43/eT9dvnWuHKBReHMhHaU5AEHlcAfYxKKmocPP44JeklmeOx
	 WAwZ0Mtap02zgOFn4TYiPKLpn2X32TFTwHfN3zcCfqJ1VTOHx+dCJA7BoYukhuFfKFA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969193;
	bh=quSa/NgTq3SASRQg9TPAsabFF3vIcGS9SqiokTTuzHo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pEoSZfa4LuMh6hyTi4ezcIpajd/c7ZzguzlOaXAzorYJgMQVv/9hTvgY115Rgbk59
	 slIHyJH7B0LNpGQwv4IdeyEcbIb4WUm4bY/alGBEq6OOYHBx3aUSx4JONcNAiII2Cx
	 KnV7NyO3DdnBc3i4ICcsstIrOCBxDqHhT8JGpgJ/r2EiSBVNUKjWgk8mSkD1GvpWhN
	 yHaO2u/e/gsaE7Gc5UshhUNCn4nKkBAv8XRpzPSHIn6/TWtTQcIk7t1BSkn2A6c7GO
	 OcROk/2i3baEbia0VvBzT5uWUDySQKuVH8jCDJK0gMZj+PiTPsJBbldH5yODu6OMXa
	 YpMCkvFrAk0LA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 359E4406FB;
	Tue, 22 Dec 2026 19:53:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 05B4735E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EB8BF400FF
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h6bdk5YQ3IYA for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:52:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5305B400B8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::201"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::201; helo=mout-p-201.mailbox.org;
 envelope-from=marek.vasut+renesas@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=qKIJsO2e
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org
 [IPv6:2001:67c:2050:0:465::201])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5305B400B8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:55 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jv5QC6fyrzMlvN;
 Tue, 22 Dec 2026 20:52:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969171;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=quSa/NgTq3SASRQg9TPAsabFF3vIcGS9SqiokTTuzHo=;
 b=qKIJsO2evbz5hfGSVFpeE57mtc9sPAHs2oGn5nr6V1oKr2UjjEGfA9w5KmEM7WkNQvhADi
 nTNBUtN+mZSuwgvN6iZLgvgKhiIhowTDtkOxr8iG6/fjCxeUDf4YqjJefb13ycAPsLu7cR
 cjcn6e/myA4moLo+MMGYiGAngWeToy8kbhhHi2jPKQ+SRip2mcCquQwG0K5HqxhtG2ipP4
 yHkq0pQ/Ujdb9S/Y5FOSEzn8G+/BRtId988+QrfYhbNVCkHdw6lctEV1SZOafWt7odAvza
 A1wisuZABHr6yZ52/HwepvnEg/luV0qPMTMMk1QAtnlZIgu8DtqoKXP+aIU8Fw==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Clement Le Goffic <clegoffic@baylibre.com>, Tom Rini <trini@konsulko.com>
Subject: [RFC][PATCH 12/12] env: flash: Fold global env_ptr into
 env_flash_init()
Date: Tue, 22 Dec 2026 20:52:23 +0100
Message-ID: <20261222195238.99502-12-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
References: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 239fa5a205e38d18828
X-MBO-RS-META: mgm6kibs5o51se8kw1fmk94915wa6zyx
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

The env_flash_init() is the only place which refers to env_ptr,
fold the global env_ptr into the env_flash_init() function. No
functional change.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Clement Le Goffic <clegoffic@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 env/flash.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index dcd60339110..dbb60a805ca 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -43,16 +43,6 @@ DECLARE_GLOBAL_DATA_PTR;
 #define INITENV
 #endif
 
-#if defined(CONFIG_ENV_ADDR_REDUND) && defined(CMD_SAVEENV) || \
-	!defined(CONFIG_ENV_ADDR_REDUND) && defined(INITENV)
-#ifdef ENV_IS_EMBEDDED
-static env_t *env_ptr = &embedded_environment;
-#else /* ! ENV_IS_EMBEDDED */
-
-static env_t *env_ptr = (env_t *)CONFIG_ENV_ADDR;
-#endif /* ENV_IS_EMBEDDED */
-#endif
-
 static int env_flash_save_common(ulong flash_addr_cmn, ulong end_addr_cmn)
 {
 	env_t	env_new;
@@ -295,6 +285,12 @@ static int env_flash_load(void)
 #ifdef INITENV
 static int env_flash_init(void)
 {
+#ifdef ENV_IS_EMBEDDED
+	env_t *env_ptr = &embedded_environment;
+#else /* ! ENV_IS_EMBEDDED */
+	env_t *env_ptr = (env_t *)CONFIG_ENV_ADDR;
+#endif /* ENV_IS_EMBEDDED */
+
 	if (crc32(0, env_ptr->data, ENV_SIZE) == env_ptr->crc) {
 		gd->env_addr	= (ulong)&(env_ptr->data);
 		gd->env_valid	= ENV_VALID;
-- 
2.53.0

