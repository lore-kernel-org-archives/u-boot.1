Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A57606A336
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 10:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=m+Iey0oN;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zJhaDDJY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B529481EDD;
	Wed,  9 Dec 2026 10:09:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gFIJCUihgA5L; Wed,  9 Dec 2026 10:09:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5887981EEF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796810997;
	b=JAQTJxIURXchADqRO/T5ouZ9jt5i354oO+DGN75uP3XlGyDv3o0mO3bv0f1JF7+HjH1h
	 ByYmKWZpkk/CIayDKxfYC+XhDzVwH82Cx+pbeluWCeuRX5zP5sJuOICN/UXS/c5V/a6j1
	 6jh9Hj+DI2221uoBeXHjZScudM0gbLqwzzUUxr1dC3vfsMgeXQ8e3PJ2ajnAO2H2x55ex
	 yk6IMBrHHrjE+SX5mYJTzTljOHXxNkgkXFrIZm/NxBQZr90whGHEQSmE8LYvwa5keIRK0
	 /TZ4lkLdbb4kh7j2j7ZjThKuSlvtFCGVJ/vmNL2SAt2zbmYQfOifJWv9JJBGjQJiyzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810997;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rYcMAgPPNYI+hkfZAmiGSrsbAmn3ZIbN1grJa0nQjqI=;
	b=YBtW95hhiRCi539huy8RT0rZcO6XxypW7S3e2QLj0SQwM6HkNRBnePR0mWJNCo3IZInW
	 RTyJmtRelJbTr9DJgeMg4ccc/ORz9MKDr/gwF8ciIJ+2JUvQxV8wKUYmFgMEE7PfJDV7J
	 RdHlhvXl15yJR1cUjonoURsVUD/rllM3M/QecZ2JRXEtpllh1ibjU29GjLYa8KYydtrgP
	 Y2GJ3nF/TJ8TvHxoqbAL3C8nokxW5sHNVfiwb2iXDRmo7hlv6TNvgeJLbiOVCdV/vdQyC
	 2M+0l+1MdcVlTIXobX8S1OU/N8FmoP5XhkQUAd0BXqUwsz9l+4PFHVPHFUFRcmiGTzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796810997;
	bh=rYcMAgPPNYI+hkfZAmiGSrsbAmn3ZIbN1grJa0nQjqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m+Iey0oNumAJEbuR0931AmxZKzLQav1qw9KWxR1JdTy5EkTYs/kqE63SXfv6p0eYA
	 xHlFuAMmMMhQ70SPWn/TM8Lx9gAYUEGrEsx4JylCBiJ5N6SrjsVRzSA150lavwA4X3
	 0tJPfa5/VcQWSaE8c/bv4NkylLIDgXYkjrSaj0LUZQOZHHMzV03Pl05IJNJ85uVFTr
	 GIhCdKyXnzpVTetSPxyOtXPFQJoN6Fhh82ihDS2OSfsPl/2YMCZt9RxIz5ry0sj2M8
	 m0yTQhPmvLFeZqd5vEVHKFm/UhT+AQcv4V9pHepb47oDjbbBlC8MkEV2Rp6uR1VL/r
	 UuKjAtLdhwfRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5887981EEF;
	Wed,  9 Dec 2026 10:09:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 30A114DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 228A760877
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ioZIgxKIkWIZ for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 10:09:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3E58C60860
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=zJhaDDJY
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3E58C60860
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 1466DC08CA3;
 Wed,  9 Dec 2026 10:10:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 102FB601DE;
 Wed,  9 Dec 2026 10:09:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E900A11ED08F6; Wed, 09 Dec 2026 11:09:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796810989; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=rYcMAgPPNYI+hkfZAmiGSrsbAmn3ZIbN1grJa0nQjqI=;
 b=zJhaDDJYMhtYO6OcpDSTgo0e1X/ccrkBu1SPiLlJO0BJp4kpZOlndk3LBtPg/UaCgPyQAh
 3pNpFclCmZOmsXTHz/kWmVC853G0d4gdHixPUrRPzGUwmRp9DbdWquS4SKwBBie6B4ySmG
 9mZd8w9CGyW79wm3Uf2M/XXcIOMr+HzsH3g+hxDXMLvwvXqwI9i8LBM02hGRpIfjk1g/KY
 yzo07p5f8uO3c3SKw1ki514eNRRj4t5IQt4bffg1V1OFQGLpyTm5BpBsmREpsZd396D7S0
 KNkNBedQt4lT7c2Q2czjm28cNHmFOAmvFAlX/yhAK3D0/WE48BjBjlnWUo/qiQ==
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
Subject: [PATCH 5/6] board: octeontx2: support CN10K
Date: Wed,  9 Dec 2026 11:09:29 +0100
Message-ID: <20261209100931.71325-6-maxime.chevallier@bootlin.com>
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

The DRAM size SMC on CN10K does not count the initial 16 MiB secure
region below U-Boot, let's add it on CN10K.

Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 arch/arm/include/asm/arch-octeontx2/soc.h |  1 +
 board/Marvell/octeontx2/Kconfig           |  2 +-
 board/Marvell/octeontx2/board.c           |  4 ++++
 board/Marvell/octeontx2/soc-utils.c       | 13 +++++++++----
 4 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/arch/arm/include/asm/arch-octeontx2/soc.h b/arch/arm/include/asm/arch-octeontx2/soc.h
index a406cd24012..e7fe08c82ec 100644
--- a/arch/arm/include/asm/arch-octeontx2/soc.h
+++ b/arch/arm/include/asm/arch-octeontx2/soc.h
@@ -33,6 +33,7 @@ enum platform_t {
 struct cnxx_soc {
 	const char *compatible;
 	u8 partnum;
+	u64 secure_size;
 };
 
 int read_platform(void);
diff --git a/board/Marvell/octeontx2/Kconfig b/board/Marvell/octeontx2/Kconfig
index 8664b3e3e50..085e7646a33 100644
--- a/board/Marvell/octeontx2/Kconfig
+++ b/board/Marvell/octeontx2/Kconfig
@@ -1,4 +1,4 @@
-if TARGET_OCTEONTX2_95XX || TARGET_OCTEONTX2_96XX
+if TARGET_OCTEONTX2_95XX || TARGET_OCTEONTX2_96XX || TARGET_OCTEONTX2_CN10K
 
 config SYS_VENDOR
 	default	"Marvell"
diff --git a/board/Marvell/octeontx2/board.c b/board/Marvell/octeontx2/board.c
index 1bea5a60513..23154671cb3 100644
--- a/board/Marvell/octeontx2/board.c
+++ b/board/Marvell/octeontx2/board.c
@@ -100,7 +100,11 @@ int timer_init(void)
 
 int dram_init(void)
 {
+	const struct cnxx_soc *soc = cnxx_soc();
+
 	gd->ram_size = smc_dram_size(0);
+	if (soc)
+		gd->ram_size += soc->secure_size;
 	gd->ram_size -= CFG_SYS_SDRAM_BASE;
 
 	mem_map_fill();
diff --git a/board/Marvell/octeontx2/soc-utils.c b/board/Marvell/octeontx2/soc-utils.c
index 38d695333c2..cf98b5bd3bb 100644
--- a/board/Marvell/octeontx2/soc-utils.c
+++ b/board/Marvell/octeontx2/soc-utils.c
@@ -10,6 +10,7 @@
 #include <errno.h>
 #include <asm/io.h>
 #include <linux/compiler.h>
+#include <linux/sizes.h>
 #include <asm/arch/soc.h>
 #include <asm/arch/board.h>
 #include <dm/util.h>
@@ -37,10 +38,14 @@ static inline u64 read_midr(void)
 }
 
 static const struct cnxx_soc cnxx_socs[] = {
-	{ .compatible = "marvell,cn10ka", .partnum = CN10KA },
-	{ .compatible = "marvell,cnf10ka", .partnum = CNF10KA },
-	{ .compatible = "marvell,cnf10kb", .partnum = CNF10KB },
-	{ .compatible = "marvell,cn10kb", .partnum = CN10KB },
+	{ .compatible = "marvell,cn10ka", .partnum = CN10KA,
+	  .secure_size = SZ_16M },
+	{ .compatible = "marvell,cnf10ka", .partnum = CNF10KA,
+	  .secure_size = SZ_16M },
+	{ .compatible = "marvell,cnf10kb", .partnum = CNF10KB,
+	  .secure_size = SZ_16M },
+	{ .compatible = "marvell,cn10kb", .partnum = CN10KB,
+	  .secure_size = SZ_16M },
 };
 
 const struct cnxx_soc *cnxx_soc(void)
-- 
2.56.1

