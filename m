Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548ED606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pCumtC3U;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=efVcVlVc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D4B8B4069F;
	Tue, 22 Dec 2026 19:52:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S1q01etmtkcl; Tue, 22 Dec 2026 19:52:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D9DB4406BE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969176;
	b=c97NbPNiFn6lFWsLTuWtbSblaRzp9QIxOdHZMtmTAbTRbQgzbC2pDz2VsuLdAILIPOIN
	 r2L0k7+y90LzujNZbthURVdmKZhAuRw7Uk3BJD2LEQlnneZbD0SD+8SNEnA/F9/yTB4Le
	 8FPDUZyBwUbs+yjp8DthyBxi1SlJAeuVrRFWPf+hT6ehe0NTDHew8ABmXrZ0bhPsjsaTf
	 MJyaux4dv+Fx7fcRRCb8mKeATGMoNiq4OZhfRz3F2jXoL22nii0iQ5s8ZYsjbt7c7S/3A
	 QG2Ic+x5ciLRCu391BoWqBt6pkoE65X58DPKmI2KvDZaDH5x6+cD4+K1Rl+q9LkUREg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969176;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=k+V6fxoQwhnPHk1SVqX/n43zDh2oRQOM3phY5F0x5QQ=;
	b=oJhR/0vYb+fMCsFJepaSdHYQalq//jZ1g4VtzGVyFu4sCorQCBMGNyUOPrnNEp9IjyeF
	 VRntRQCHj4ypaZQUTFC/W9mndEhpWIYFMfXyCtmZZ147xEnSRxWsA1Rp9WNAJ8I2Utu5b
	 jHDYyBoN0SJAG/X66j4EEwGpCLbi454Mn6TyTgPS5kjScH87PdCJXlJiH1dx3sLzkTD2r
	 XMqk28rhtZah2UKyG6Ir4nYK05EtrlVaujfYcAdgqaQcgckcGbquP91PpOi+yD3MXIiyC
	 dn1i/g2gBlZ8cMacacK0cc7g3Mf/tUU9BLibM9LAQ+vHnUcvapz5w0XIQhnOLSYk3EQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=efVcVlVc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969176;
	bh=k+V6fxoQwhnPHk1SVqX/n43zDh2oRQOM3phY5F0x5QQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pCumtC3UKCX1cpUuyeDYr9X3XX8l4pmvLQgFepxNIWgwPnfM1P/5KkI9nTv7lMvZy
	 RwjDbFbaMW2M7dwZUsFHbboNdNPS8bWeaJMBDEE96m5iNSNGKPz4lOW9Kj87mNV3Sp
	 cQbSeBAHYF5XhPLk/gKUONWsSjfMPEghtyYNKJGlJ48pL4G8C8u4fbixn/Te2RF8+I
	 1XpihnZtlJXJBNQfQcRqbQEnbGNEDPr420NRdwEDydlFA6ty5kOoIfNdVfrCYQPiGm
	 BWLLZYyhuFQLBYp1K+u7kguTX3kEl/2xxkrk1lzJJKDYP3mBwWeft41SiiqbsiO2k8
	 u1fzPAh4IyrRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D9DB4406BE;
	Tue, 22 Dec 2026 19:52:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CF84D1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B588B40675
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DSBay8CWMCcG for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:52:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 67DAE40635
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::101"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::101; helo=mout-p-101.mailbox.org;
 envelope-from=marek.vasut+renesas@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=efVcVlVc
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org
 [IPv6:2001:67c:2050:0:465::101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 67DAE40635
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:49 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jv5Q537j9z8vpb;
 Tue, 22 Dec 2026 20:52:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969165;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=k+V6fxoQwhnPHk1SVqX/n43zDh2oRQOM3phY5F0x5QQ=;
 b=efVcVlVcFfXh++AulKoWk4yiq8/uturlAAAqggYJXukXontZ8u0SOxFQ4CQsrX8seQDhVF
 kA9pJWXOLW+/DRPtin1qZ2Rwex+SRTYp5YmR+dWJUAHete28K0QREg0xcaSNrKYe5eEN45
 SNvHrrsQl8Eguzol+gpWC4Vy6gL4THr4/LWsYPFkQG5HoZKTi3130S6QBwLMljN1K4pSjs
 LKA14nwg3K3yUTIeXbWzDFwYT5MMh/ub9Udqf1bqx7eZKxpdHLLAvsuUt6l4fHrdEV2tY0
 XQgGrVyuLn2gBtBVyIlyCVtBIjLm09Kk6Vt6/h5bk+HDlpMqu5CAUI+Z7ROpzg==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Clement Le Goffic <clegoffic@baylibre.com>, Tom Rini <trini@konsulko.com>
Subject: [RFC][PATCH 02/12] env: flash: Merge CONFIG_ENV_ADDR_REDUND parts
Date: Tue, 22 Dec 2026 20:52:13 +0100
Message-ID: <20261222195238.99502-2-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
References: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: yeyk59s89ncjpxdtf7g4rb9ba5g6rwxp
X-MBO-RS-ID: 9c6a691edad30015bef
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

Merge consecutive CONFIG_ENV_ADDR_REDUND parts, no functional change.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Clement Le Goffic <clegoffic@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 env/flash.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index bc5e0e6d2b0..73960f025fa 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -65,9 +65,7 @@ static env_t __maybe_unused *flash_addr_new = (env_t *)CONFIG_ENV_ADDR_REDUND;
 /* CONFIG_ENV_ADDR_REDUND is supposed to be on sector boundary */
 static ulong __maybe_unused end_addr_new =
 		CONFIG_ENV_ADDR_REDUND + CONFIG_ENV_SECT_SIZE - 1;
-#endif /* CONFIG_ENV_ADDR_REDUND */
 
-#ifdef CONFIG_ENV_ADDR_REDUND
 #ifdef INITENV
 static int env_flash_init(void)
 {
-- 
2.53.0

