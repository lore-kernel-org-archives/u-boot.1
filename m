Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840B0606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 16:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Qve6HRmx;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IAxhMqyR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54D4C60C2C;
	Tue, 15 Dec 2026 16:37:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FA3V236rAs9s; Tue, 15 Dec 2026 16:37:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9AFC660D5C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797352652;
	b=Mp8HSl1E7BJ/WDGfV+D8+lRAz0Id2Cp+f7Yv6T4doyTU7lB3ty4CWdt4Vn2zJzg3h/Ie
	 4lqNWzm5REtmBu0GFI6AqfnX2mK6qV0SR3t59b7kdYHHwcEoFepFWD9uj+dZhpd247pa0
	 XLZcqSP2OFWDa11x0/5/usFSF7EHYLcSmfQDS35Sxt1wttl+rhlXbMJqGOTZAPBiWd+7d
	 Iu8IpMxE5d/REuqVKt172Fs39SjoXfp5R7Y0ghKvYTZNlTYD/CDnVjRu2u8AMVSYUIRuz
	 hPDDKNN+17lyG2qEKUqDL5U9Pa8ZoKLWK4NvJWHXX5lp/Nkd4+iLLAU0tuqCx85DGZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352652;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=RKlcpCAbni30OAyDfbF+5bqaqAi79/hM8tLY7nohmy0=;
	b=UuUd1GCpWjcgdsal8bItPsAjG5X9pa7XBBW8kB8vHRjrxiN238wF2lPeKufIxKIEtnVh
	 wLTxM3OlBV2mpgl0k2RgGjNDmemAv1PRj8ZwXukxuVD4jkbJMeXip2g3C4bYXrPCjvsHp
	 +8et8VRZjwxjCV8b3ccq2n9pLeP73tH4fZMz6u0sEbEv4z6FugJFFfx96EH++ANzI5Gl9
	 JrAyjBiHy5a94sWoJTFG/tX79jZLmYzM+QfZk9sbfZ3T7lXulvYrVrRh+/ffCs32SVZyR
	 WXbnC2iJc5tlQrXW8QKk7cDVs1IGXsMGcxTT6YcsxiRFYs7FRxIbm2yS0y33Xmm6nnw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797352652;
	bh=RKlcpCAbni30OAyDfbF+5bqaqAi79/hM8tLY7nohmy0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Qve6HRmxa+A0z5p3LW3iJIy0TpaZfcvSoCp20LCZYCXBM9HA5OfAOuEduWsDy9k++
	 3uLuGkYAfiuI1M1TfxA26F6sYS8it6PcSyZMmT6+oRK4haE201O8Rso9LTJ8Q9OOgd
	 Y3BQ5J81PEikh9Ne/FOMR5Mqvstv45xurkNA3ljMGpA0NDpywSckH5VER/xiUhddow
	 75umlXN+/dLCPz8P/F6N6C8j9plIj1kJb7s1KBhN/cPKhWpGzeFlSDhY7Tr50la2nK
	 xI2hvNzZ6Qlx2ghd+n4Hl1RyOOCpHEJhbcfxHQOXVps1N0wNCr1M2fNtZhvEE3Fs6W
	 y48lVYl910eog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9AFC660D5C;
	Tue, 15 Dec 2026 16:37:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 602E213C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4ABA640DC9
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n3-LHi9SuNx8 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 16:37:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5E08D40DBE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=IAxhMqyR
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5E08D40DBE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:29 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 9D4B2C07282;
 Tue, 15 Dec 2026 16:37:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DB0BB60080;
 Tue, 15 Dec 2026 16:37:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9EB49103C1D33; Tue, 15 Dec 2026 17:37:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797352646; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=RKlcpCAbni30OAyDfbF+5bqaqAi79/hM8tLY7nohmy0=;
 b=IAxhMqyR5FkenUyNZStKOwX1Yjrx9CGS89iVv/fNET82jwUDX8of2pQmhKu2e2WwOTroNo
 U41gcvmfe0nNIqpyysYg1Q9A3saYE5oL8ohT+C82WdhF4X8PlH3+vF7XM35wptbkYCRNH2
 MLVI/IOyTd6VFGGWkwBilrW62uhOp5yFy1VqrCylrq72sFFM4y9X+TjUwXInaDhuTDd5hJ
 Mqk+N/9awYYzqPse+aOEVACzk/vqSv7l94F5Xt8YnRarER6u2tR0ybRfdp8kq7QtNrXkNR
 13IsveGotz2A+CCFKSg4fNfa1eMIRlmWIChA0/8EDbG8x2egNswk1iIhWBPdMA==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Aaron Williams <awilliams@marvell.com>, u-boot@lists.u-boot-project.org,
 Naveen Mamindlapalli <naveenm@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Bharat Bhushan <bbhushan2@marvell.com>, sgoutham@marvell.com,
 George Cherian <gcherian@marvell.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Stefan Roese <stefan.roese@mailbox.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Paul Cercueil <paul.cercueil@bootlin.com>, thomas.richard@bootlin.com,
 gregory.clement@bootlin.com
Subject: [PATCH v2 2/5] arm: octeontx2: Allow using the sysreset reset_cpu()
 implementation
Date: Tue, 15 Dec 2026 17:37:10 +0100
Message-ID: <20261215163713.517731-3-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215163713.517731-1-maxime.chevallier@bootlin.com>
References: <20261215163713.517731-1-maxime.chevallier@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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

CN10K resets through a PSCI call, for which the SYSRESET_PSCI provides
an implementation. Allow selecting CONFIG_SYSRESET_PSCI by guarding the
existing empty reset_cpu() implementation only for when SYSRESET isn't
enabled.

Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 arch/arm/mach-octeontx2/cpu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/mach-octeontx2/cpu.c b/arch/arm/mach-octeontx2/cpu.c
index 0a44af71a40..5f7163a81c4 100644
--- a/arch/arm/mach-octeontx2/cpu.c
+++ b/arch/arm/mach-octeontx2/cpu.c
@@ -67,6 +67,8 @@ u64 get_page_table_size(void)
 	return 0x80000;
 }
 
+#if !CONFIG_IS_ENABLED(SYSRESET)
 void reset_cpu(void)
 {
 }
+#endif
-- 
2.56.1

