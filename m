Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0473E606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 10:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xEX16WCO;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sQ4KVvAe
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8199281E98;
	Wed,  9 Dec 2026 10:09:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J3Nyx7uQypPr; Wed,  9 Dec 2026 10:09:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7E9E481E95
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796810992;
	b=XwsP0tXjXpoO6/LcWsh3VSYa1hMdvZfX+W1WvbntBCphwCmbJCUr69rTB2TmxwdPaFQ2
	 2PSRIewQL/Ln8zkzFI9XMzOXpTl2WbmFs3lbAT/mpHOxV8YcQzI5p2t5sUEeBXgVclbv8
	 3LiY5aPiPPcaCzPKvY4zPEBQhLKQMeOPRrk7xcSqLK4mg7QePgAEnZdWGdcEsh95wl4vS
	 Rw0Y7NsiyJ/IWlD2bW3eki3EmPA4sIAbf+QjsEusaphOjdT2VXA0Z/YNVGHyvPw/gpWKh
	 FC3OV4WpLuR0tZhsPWNzj95fHjYuFft3t+d1ZoI2o2X+AtzbHgqJG6VSMm2FAXF2k4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810992;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tvp9hh4GXKBpB419O8qI3e5/uGuEYid5fq+Xbd8YQ0E=;
	b=B/nRAEFynaBvanytXCEZKZSu3y+ESp+Xcu8NO2aI7KsZD8t4OWlNVmmewRjAOXje+xJA
	 XReRFfWZinD+q9DOE6a9MYFGqRuExPAEPswPqIV8S/Qf6B2o3PywOy9fpCLvZwRj7k/Ab
	 zP76zw44I46pMGtNSYGyQUdzPjzE6fePPEQrtezFPxKpzqmI2A5NdmuzoF75Z9ZDo4l1S
	 n5WN8pqz8AOrKviDCzu+PERaJfUA/xySldG1Dre8We7Y3meXkhr1xWn4/aKLo7zLtPxQZ
	 iFLD8azcToyqvyRgoShWzoz7dacz9i+phM41xW6XOOOJSPNORO1IeovA4XJ+ULgJsNw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796810992;
	bh=tvp9hh4GXKBpB419O8qI3e5/uGuEYid5fq+Xbd8YQ0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xEX16WCOMfnCin5a3zhEwCQkJhe45cVX6AV60FnqyJPvbqeqHdYbZ60poeeNJBwgP
	 zlSpPnJLJmDAH2XgkrfOrRmgLvXwkHF+ERyv2m/WmfvFcM8wfo4BxoyocBcKlusqgd
	 hoRTmkVVxWneefoz1SD3n69a/sib3PVgOG/xQXfKZW27e/Y/F2IFdhDn1DeDNtv5iG
	 bLVu+nkIzN1plmWGI/wz3SmRPvstyDzsCiPPc01lo4ohVQ1zHPmK0GlDwrG/vAVwxQ
	 1vWZugmXWla6Ht7AylmMELVONSvpfbuOcCWncoEPzlWJC83TbX4qykiIAP7mtQB3bN
	 NvqSaTcuabdHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7E9E481E95;
	Wed,  9 Dec 2026 10:09:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FFC21C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 45A3F400EA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tLY1jbA8t1Im for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 10:09:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7207F40076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=sQ4KVvAe
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7207F40076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:48 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 19C33C08CA7;
 Wed,  9 Dec 2026 10:10:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0D101601DE;
 Wed,  9 Dec 2026 10:09:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3CE5911ED0954; Wed, 09 Dec 2026 11:09:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796810984; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=tvp9hh4GXKBpB419O8qI3e5/uGuEYid5fq+Xbd8YQ0E=;
 b=sQ4KVvAeF7q8yPHpllf7fZZySkEFCsWFTgi2jOEAIE2WIobUvbulo0NxcMVXvX7Zos1hlY
 Mtcw/W0li4oVOIGD5ea/kyLRqEdPQVpISablWMcDtPHG+glruZGrNNSMauMmsTXEIxRKpj
 iLClLk+WncjvAZfaOTSagEOEM6lbtOxtk25oI6juPGqUEUfdhj4qr/pEUDAXewo7c/LOpG
 xOPRnlNrWZ2nP0RGEi4tXMZZ9LwN6ep7KOjuvLxrvNRiOdOcV8J7JKKeWzCaiunuCAglGf
 eRK+uwjPwgsQWnrLBP1gzkeV2b6irK03Szst/6rs93/pmSVeYHFbqIALjbcYtg==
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
Subject: [PATCH 3/6] arm: octeontx2: map the CN10K shared firmware region
Date: Wed,  9 Dec 2026 11:09:27 +0100
Message-ID: <20261209100931.71325-4-maxime.chevallier@bootlin.com>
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

On CN10K, there's a 48M region below u-boot that contains shared memory
with TF-A, as well as some EFI variables. Let's map it.

It's safe to bump the OTX2_MEM_MAP_MAX for other octeonTX2 as it just adds
an empty entry, considered as a guard so not mapped.

Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 arch/arm/mach-octeontx2/cpu.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-octeontx2/cpu.c b/arch/arm/mach-octeontx2/cpu.c
index 5f7163a81c4..c1ccb292206 100644
--- a/arch/arm/mach-octeontx2/cpu.c
+++ b/arch/arm/mach-octeontx2/cpu.c
@@ -9,13 +9,16 @@
 #include <asm/global_data.h>
 #include <asm/io.h>
 #include <asm/arch/board.h>
+#include <asm/arch/soc.h>
 
 DECLARE_GLOBAL_DATA_PTR;
 
 #define OTX2_MEM_MAP_USED 4
 
+#define CN10K_SHFW_SIZE	0x3000000UL
+
 /* +1 is end of list which needs to be empty */
-#define OTX2_MEM_MAP_MAX (OTX2_MEM_MAP_USED + CONFIG_NR_DRAM_BANKS + 1)
+#define OTX2_MEM_MAP_MAX (OTX2_MEM_MAP_USED + CONFIG_NR_DRAM_BANKS + 2)
 
 static struct mm_region otx2_mem_map[OTX2_MEM_MAP_MAX] = {
 	{
@@ -60,6 +63,14 @@ void mem_map_fill(void)
 					    PTE_BLOCK_NON_SHARE;
 		banks = banks + 1;
 	}
+
+	if (cnxx_soc()) {
+		otx2_mem_map[banks].virt = dram_start - CN10K_SHFW_SIZE;
+		otx2_mem_map[banks].phys = dram_start - CN10K_SHFW_SIZE;
+		otx2_mem_map[banks].size = CN10K_SHFW_SIZE;
+		otx2_mem_map[banks].attrs = PTE_BLOCK_MEMTYPE(MT_NORMAL) |
+					    PTE_BLOCK_INNER_SHARE;
+	}
 }
 
 u64 get_page_table_size(void)
-- 
2.56.1

