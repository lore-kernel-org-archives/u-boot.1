Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2BE606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 10:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=q5Hu3DgS;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=M8IW+DcE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E8D1581EA2;
	Wed,  9 Dec 2026 10:09:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y-teWRpLXw6n; Wed,  9 Dec 2026 10:09:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AA6FB81E93
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796810987;
	b=ZAMLyYIq23QRO/i56XT97bnkglNRwkIPw23gB0IumMZiNQou5tg0SdnWMiAvaF5625al
	 upMFqKwMXfTYHJ8jb+5Fk0bQI/b63TQ3z3KGQPPQxtfdIMpAOeQDWC2dJjGoyHT6Qi088
	 RWztcm055VoSKR0DIVvG9FxgM5OkWfLnqDNS+CZw5Iw1Umdir3VdjAq8hAIM7GIwEVaP8
	 tNe8PYz73hXqh5rL2MVbOxF+La1rIxNANLmr1/nMBdBp22/Fb1MXFjw+7KzhR+sOlDCpx
	 PrIIg6JFuU+Gfc37ly9iYymyVb+NuD6zzotvj+VC9OOJM9xlD03oWmrTLmPZozovHvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810987;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TjUE4r39ejMHoSR4x93Z8vSbhBfmDaR0OMB2LSOO4Zk=;
	b=G0BxVIjHheG64MuS9uIgbZ6UrE9H98S+Trt+2IpdrrisKj5HYm9silZqlDVHVvGdC1M2
	 ugo7N1605lNfvBQ87LBgKyh54sYTyYUMlcp7oeEx6ZepIJE5oX9G1I7/5NvWJ/9DbugsR
	 TX59/FFBtFPUSHtT6KYHoZS6ede+X6miBIhBh1QNXP0iR9+WxtAgC5wG4oUuT74FohREh
	 ypt9s9iaRd/mkO3EuVGtLkxwFyjH10JCDmbW/3Rngl7e8pNYM08945sod+eRpVZf+QZXy
	 qcPFEpD8CmGiDWUkWRA/GyihiSHk5tjeuDhHu8Rvct1O0u5MLXh5uTA7bKTfNinCoYQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796810987;
	bh=TjUE4r39ejMHoSR4x93Z8vSbhBfmDaR0OMB2LSOO4Zk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q5Hu3DgSczKRrPBGaIgkpF9d7iG+UfH8hXywBJthRueVd89mpJKvcutHQA6WixPZb
	 dIoxlXl+girJkWX4+j3uKY7waPaMVzjXXgci2EXWFJtiEOb46XLsoiYDxhCjqbmm7i
	 TQmwuaLMBvSOAB52HUiBPye6XG6UEztVG0Ujah+j/g8RAxdncTKdQ/l7irC9JXRx8W
	 bdDovja8sqy0JAhU+7TgKkL9Yaoqd3Rz0AqNPlCBmr97/1R/80r22mCSRqU9DFIWPm
	 NLUBti1sjIQQi+eUO3OUuN+vy+PKaaDZ8S3OIRCZL0qDRBZOCwPuBfNbhk//EIznJ2
	 WmUgysVUYftIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA6FB81E93;
	Wed,  9 Dec 2026 10:09:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F33054DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E58AF40411
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EeBCnUJGepBQ for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 10:09:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 941F84040B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=M8IW+DcE
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 941F84040B
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:44 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 78793C08CA4;
 Wed,  9 Dec 2026 10:09:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 72A6D601DE;
 Wed,  9 Dec 2026 10:09:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 249EC11ED08F6; Wed, 09 Dec 2026 11:09:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796810980; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=TjUE4r39ejMHoSR4x93Z8vSbhBfmDaR0OMB2LSOO4Zk=;
 b=M8IW+DcELEyq/0DXhTtA8X5gtCclCSow1ota7pf3d9KSNZmDdBNseADSB9DWcz6rrv9+XW
 9y8U3D1bsKZCi1P6+0A5JF5WOLnQgP1Q6zC5c7aE5ZityagAzElWnJ7IAWDSuF36AvMPl6
 Z80gPFPjkLkQ2MX1Tq5nVOY0SjQ91B581d/Tjc9bu6cO494yXWpZpe5FywVlgvOyEzb5V5
 vCrORILhUvbHZ+hcJr0e5vXtc3ofL0VUsr5Eq6lF+8gQHOhCa16H6fUEY7WhQDLvvYtZCb
 QlaIXtkM7ZxF8aSC6XowIzkmZn6zkZXWFKD+4e6HqWDWHbj2DS4pk0USnknqqw==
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
Subject: [PATCH 1/6] arm: octeontx2: add CN10K SoC support
Date: Wed,  9 Dec 2026 11:09:25 +0100
Message-ID: <20261209100931.71325-2-maxime.chevallier@bootlin.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Marvell Octeon CN10K family includes CN10KA, CN10KB, CNF10KA and
CNF10KB SoCs, based on Neoverse N2 Armv9-a cores.

It shares a lot of the init logic with OcteonTX2, based on Neoverse N1,
so it's added in the same machine code as TX2.

However the SoC name doesn't come from MIDR contrary to TX2, it's taken
from the devicetree instead.

Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 arch/arm/include/asm/arch-octeontx2/soc.h | 10 ++++++++++
 arch/arm/mach-octeontx2/Kconfig           |  3 +++
 board/Marvell/octeontx2/soc-utils.c       | 23 +++++++++++++++++++++++
 3 files changed, 36 insertions(+)

diff --git a/arch/arm/include/asm/arch-octeontx2/soc.h b/arch/arm/include/asm/arch-octeontx2/soc.h
index 9cf6628da4b..a406cd24012 100644
--- a/arch/arm/include/asm/arch-octeontx2/soc.h
+++ b/arch/arm/include/asm/arch-octeontx2/soc.h
@@ -13,6 +13,10 @@
 #define CN83XX	0xA3
 #define CN96XX	0xB2
 #define CN95XX	0xB3
+#define CN10KA	0xB9
+#define CNF10KA	0xBA
+#define CNF10KB	0xBC
+#define CN10KB	0xBD
 
 /* Register defines */
 
@@ -26,8 +30,14 @@ enum platform_t {
 	PLATFORM_ASIM = 3,
 };
 
+struct cnxx_soc {
+	const char *compatible;
+	u8 partnum;
+};
+
 int read_platform(void);
 u8 read_partnum(void);
+const struct cnxx_soc *cnxx_soc(void);
 const char *read_board_name(void);
 
 #endif /* __SOC_H */
diff --git a/arch/arm/mach-octeontx2/Kconfig b/arch/arm/mach-octeontx2/Kconfig
index c6a477be7c0..94356149735 100644
--- a/arch/arm/mach-octeontx2/Kconfig
+++ b/arch/arm/mach-octeontx2/Kconfig
@@ -10,6 +10,9 @@ config TARGET_OCTEONTX2_95XX
 config TARGET_OCTEONTX2_96XX
 	bool "Marvell OcteonTX2 CN96XX"
 
+config TARGET_OCTEONTX2_CN10K
+	bool "Marvell CN10K"
+
 endchoice
 
 config SYS_SOC
diff --git a/board/Marvell/octeontx2/soc-utils.c b/board/Marvell/octeontx2/soc-utils.c
index 64eb95f3b40..38d695333c2 100644
--- a/board/Marvell/octeontx2/soc-utils.c
+++ b/board/Marvell/octeontx2/soc-utils.c
@@ -36,8 +36,31 @@ static inline u64 read_midr(void)
 	return result;
 }
 
+static const struct cnxx_soc cnxx_socs[] = {
+	{ .compatible = "marvell,cn10ka", .partnum = CN10KA },
+	{ .compatible = "marvell,cnf10ka", .partnum = CNF10KA },
+	{ .compatible = "marvell,cnf10kb", .partnum = CNF10KB },
+	{ .compatible = "marvell,cn10kb", .partnum = CN10KB },
+};
+
+const struct cnxx_soc *cnxx_soc(void)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cnxx_socs); i++)
+		if (of_machine_is_compatible(cnxx_socs[i].compatible))
+			return &cnxx_socs[i];
+
+	return NULL;
+}
+
 u8 read_partnum(void)
 {
+	const struct cnxx_soc *soc = cnxx_soc();
+
+	if (soc)
+		return soc->partnum;
+
 	return ((read_midr() >> 4) & 0xFF);
 }
 
-- 
2.56.1

