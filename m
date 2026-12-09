Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BBF606A339
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 10:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FLfV+rFx;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IEmeUHuT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C6AFA81EC6;
	Wed,  9 Dec 2026 10:09:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0O6gUEaYZrDQ; Wed,  9 Dec 2026 10:09:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B093581ED0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796810995;
	b=RWTy05vvcp8T6MolI0yxysICe/itlFgvvkgGqlNOPaiFXL4GiLa/j+2vASgGUmAAHaaD
	 5NCGOTvJ/Ll9FeA2sNsLYP01exs77PVoAJNgHUA0FgG02zkeqB9i5K7HuvXU9sEdaKsRw
	 sInMEBrvWyZw6fjSEDeXOiWWDkMe2R+wYefWQcghOOqyIoWPNDl5Vy4aytJ+EfBExfeI5
	 V4UhQRffWdVWk2egcjTQq3aic5FAyptOnDdrxRDTGRBn470cJZX0CwHmTRoTxWvgcYvfL
	 Exw7vDCThT4Rc7Spvaj4b/h5aTh6K0Ee3Jf9dRkHR3gP33VgOgX8rnNXMbltOFB/Szg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810995;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ROhE3csyIibNGK4WcjAXReJthNQZvFNZB8jTDsQzhd0=;
	b=Fn1CRxrWTrdjiwF8/U4uqbEMPJNv73sGor6lcApS2sp4CI4r9hJvfpAhN2/tycgGvp9j
	 4wu9dm/BwcIWtZmkXKUK7kRNPg/s/7c/XWIsMcYLCuqv6lsYdwiyyCsUKRpTf4ydPAXwe
	 KFMTCElEXXkHztlf5kjkCm6/LYd1BU//Jwi3XJjAVgVTAUESZZaWouZc9NoW/+duCgSjy
	 w7CpX6KLCL32NTcsTWIWdZd8HZ20a8IeoCCqRrQfdrrlzYplp63k/ivhTpTDq8paKkbDP
	 wDdlwDqSzFVQwfB/dX7l4lOkqcFyeNrzcGrXpzMuXQaLL7vGnWLgJUMua0eXOgsCVzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796810995;
	bh=ROhE3csyIibNGK4WcjAXReJthNQZvFNZB8jTDsQzhd0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FLfV+rFx/vzr8wgwq1MnSmQCKu6zXkg00tsn1xt/koAVeqRFb0vKkESj+2lfjPdeZ
	 HbdzYYjvKYh0bVBUFdcJgypewCiLRncTtjYnJJFWUk6EvEVOh4V6jM4Rx/teubdQM0
	 c/OqI7FTEkpkgoQ9QmyuZVWvHV6tBVqbIUeL1PO7dRvEt1DbdLMUCUuPfsEe7Sgt0h
	 JBOs3iEMyh8wBKr1iOifnjusWEoy+zV6lOWRNO5PSP8lUBEa9sdhIS9yUo4gxweBGS
	 dEBGzjR+tmOXjKVyfbiBtvNHDSwITCRZG/qPVxJ3Nx4hNZA3fu1kIdKVjE4CExaf8o
	 BstLMJ34MhynA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B093581ED0;
	Wed,  9 Dec 2026 10:09:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 665EB325
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4CD7D60877
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XZhsdWFtctDt for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 10:09:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F135860860
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=IEmeUHuT
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F135860860
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:49 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 5CA664E41921;
 Wed,  9 Dec 2026 10:09:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2C5E1601DE;
 Wed,  9 Dec 2026 10:09:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4F5DF11ED0946; Wed, 09 Dec 2026 11:09:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796810987; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=ROhE3csyIibNGK4WcjAXReJthNQZvFNZB8jTDsQzhd0=;
 b=IEmeUHuT0lZP63/8ka7Hugm/HU1vhySStj3jrFdqijnt5PhUbnqDLpgUt1UXYNycvV0FmV
 Fco/nNm4Oo/5GSoN/NHS5xxDXatbiLGdMyD3FEeMoK0YCyM3T1ludRyKrhvzaxsnlwBi3J
 Ubo6/0amr9KN8dcG0NZZuBI1ncsJQAfldGFqDo0n8jK5F3nRAjtiBZCe1Y/9r29skRKU+Z
 nCkPDrQ6Kqt6Hn8acgCKyrtj75A95ZtagbMLCFa2L+ld9/LSQTJ5W63dddi5Uwf7l7OegY
 MzfSWVqMd8Je4CvFxFGKU5v5kQ1LhVVIZyPhF2fJZM752DnDT9xQ9UR08SpJ+w==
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
Subject: [PATCH 4/6] arm: octeontx2: map the CN10K DRAM as inner shareable
Date: Wed,  9 Dec 2026 11:09:28 +0100
Message-ID: <20261209100931.71325-5-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209100931.71325-1-maxime.chevallier@bootlin.com>
References: <20261209100931.71325-1-maxime.chevallier@bootlin.com>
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

OcteonTX2 maps its DRAM as non-shareable. On CN10K, devices that do DMA
do not work with that mapping. It doesn't affect OcteonTX2 likely due to
the custom CPU core implementation, so let's only do that for CNxx SoCs.

Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 arch/arm/mach-octeontx2/cpu.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-octeontx2/cpu.c b/arch/arm/mach-octeontx2/cpu.c
index c1ccb292206..654cdab9341 100644
--- a/arch/arm/mach-octeontx2/cpu.c
+++ b/arch/arm/mach-octeontx2/cpu.c
@@ -54,13 +54,17 @@ void mem_map_fill(void)
 {
 	int banks = OTX2_MEM_MAP_USED;
 	u32 dram_start = CONFIG_TEXT_BASE;
+	u64 share = PTE_BLOCK_NON_SHARE;
+
+	if (cnxx_soc())
+		share = PTE_BLOCK_INNER_SHARE;
 
 	for (int i = 0; i < CONFIG_NR_DRAM_BANKS; i++) {
 		otx2_mem_map[banks].virt = dram_start;
 		otx2_mem_map[banks].phys = dram_start;
 		otx2_mem_map[banks].size = gd->ram_size;
 		otx2_mem_map[banks].attrs = PTE_BLOCK_MEMTYPE(MT_NORMAL) |
-					    PTE_BLOCK_NON_SHARE;
+					    share;
 		banks = banks + 1;
 	}
 
-- 
2.56.1

