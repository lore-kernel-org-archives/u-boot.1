Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1269606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 16:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n8GA5VLZ;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=t9PcPy8P
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 43E3C40DE0;
	Tue, 15 Dec 2026 16:37:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xe1i6eCRCOj4; Tue, 15 Dec 2026 16:37:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1C66D40DDF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797352654;
	b=EUw1+ZuSp9ZdU7/6/Exsvm3W/UBcvZzBqAk8qGwW7SbM9RHVX7hm+uq7WvoD4QHJQend
	 NtmFa8V9AqIgvi3U+CdZkbOwi/5bVni6/iplQZYLsEGsev5FqOu6Wj79mJC47aA3YQLO1
	 YyJE42telkv4WSh1ybSPxA72R4XZR/NRkirQL0TX7NwX+INOaylna8pX0UE2n3CjGjRtL
	 chj0VYfLzkdyqJ/ssoNB9Jv9C4M4k3PRIUz0yNtkoFBfitQe5hfQZ4GNdWTSzeL0C2h9T
	 bL+XqhrA7v3p+9qEQkpHqjCyxOHIaEdyz9nSpU5+JaTUguAUiOTP/TssOsq4pzDk5SQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352654;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tvp9hh4GXKBpB419O8qI3e5/uGuEYid5fq+Xbd8YQ0E=;
	b=DfNUW94ZushZkIpAXkfhY7wkFstBmRIcGqGpzatSHH1qxR42vXH9KiAh0tomvSGolpe0
	 Y4Wn8zjsCqNpGWoPJgRe4bbFpvLNDE6Xq7mkguAaCnNovc0HfyhfhvR/IwMQ7NaWRECgY
	 x9qlCkVFTqglweiH5KG60BrG//hFHGFxpG/hOXlPT4pTgB5DKH4DVJKfoc9OWOjIvcDJ7
	 pBNQgTJtR3ouNB0HZQnKwdVJIxHljl3Eoe6G0biHtUd4jrETpWqcsiBqzrmeloTOXIEYF
	 DHNInjrA7B+eqAorMoybj72BPHMBi+FpwUIBFaA3h6injWpwSd5S38VRllEcoISCD1g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797352654;
	bh=tvp9hh4GXKBpB419O8qI3e5/uGuEYid5fq+Xbd8YQ0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n8GA5VLZwhd2Q6z1TnBE/qN+0QYkISNStteHjY9oNjKNxjhxBr2vaDcTJO8GvbWla
	 yE1JJ/7cM5t2qjuyfRXZhnEEJUGbMaQzgzPTGYQVIyRmh22sn7e7r1xpJamS2WZC1S
	 7x1R8r8cfqL2pyem+Ds+/VJfIQEHx7swZ7VkvBul4Aea3+tF2qXpOhLpdQiD2hsyVa
	 YcWMBn3Lu/IzzgqUdtcRw/r8uCpxsb2KRx7mQBf9fs7QiU2AJtxMYdzq16YUZE73xf
	 2EEr5pv/gb47fYQhS787KRXfwx8AGSl6HIuEO8eAF6FdrZbdbR3OsBE132IGvDNuAC
	 TculdKUGBJ0Cg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1C66D40DDF;
	Tue, 15 Dec 2026 16:37:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 77EC0D7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 698964063C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vycJT3PMeovv for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 16:37:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 10D4E40635
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=t9PcPy8P
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 10D4E40635
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 6EDCD4E419CE;
 Tue, 15 Dec 2026 16:37:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3CE1A60080;
 Tue, 15 Dec 2026 16:37:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4B083103C1D36; Tue, 15 Dec 2026 17:37:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797352649; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=tvp9hh4GXKBpB419O8qI3e5/uGuEYid5fq+Xbd8YQ0E=;
 b=t9PcPy8P30fjpg52fcn4RnQy4FDLtzMg5SctNtuYlG2P3iABh7vG9Yp/QILCGD/lT2Cveu
 nMIg0QzWG+WDgXJvpPu3E9L403pzW3VNec0WiHOHqFB7Dcp8W/M+CsSR7GpFQjgwXKGelB
 T16SIDPWFAB9dLd9bFdE+AEtKSEBRaoq8/yJ9Umrjzfbj20oy0IqzEW0y22JFCJBYemuXC
 sgAvnhQrn4402I+ASYy0pFn2hhJcXyKbZ2gAzOCVOeC/DQPrr+p0W6FNSGSh9CpcpRRzrJ
 qR8teCYzjiuEUKhAQER3cgZ2ydstegfAKYeshuBCIOUpxG3a4sE12oNg4iXapw==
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
Subject: [PATCH v2 3/5] arm: octeontx2: map the CN10K shared firmware region
Date: Tue, 15 Dec 2026 17:37:11 +0100
Message-ID: <20261215163713.517731-4-maxime.chevallier@bootlin.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

