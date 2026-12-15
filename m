Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752E9606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 16:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=g+jigjPJ;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=iOCuR2DS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CB7E440D7F;
	Tue, 15 Dec 2026 16:37:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N5rM7MHUk-Eq; Tue, 15 Dec 2026 16:37:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F2BBB40DBA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797352650;
	b=VrmhUKp3QvscOAexnhWZQkcJaOxCnsXuJkhUDKIH3JWORqWgEALQjUnuVOKWXaJq1FWL
	 w4ZfV1ag0Yp+0ddggQncFnjrXwDl7MbResHimSLgq3EmOvMAhP8GIbt+Xxm7SqBGNiQ+p
	 HJK3MsTF3VglHanO59DHVcaHjPxfW/B97r3VwpPNuDQoC6EuXAOUCk78/zqT8pgvqHlOA
	 AnMA5Z8qvy6+rSqruQLIs/l2eZhyjh1kkywEQcAk5+YNQodB6FEyA6Qb//vhohX4Wn6n6
	 JDuJwSQNFf+BHiao841Btkz6aq7MxGS71668tCGihvd0MSuhcV2RycTpfHMbDYNvCmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352650;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TjUE4r39ejMHoSR4x93Z8vSbhBfmDaR0OMB2LSOO4Zk=;
	b=bCMNuWxV9bYmEnHk7VxaIy5Gud6B+Bi/5a/JFsmURLzI5mnixIChv55DTUpdw0df3Bpb
	 8LGI5vfQqLyK52pthiIknTBqFFMw06TB8eTYp+nli1qoYB9n6Yc+pJ4LLE6wIKR2glMVT
	 1wWmeX4VmAQVCrxRAqAee8tHIBm8up4oxO55moOnfW+38c6dzaqoE/yjkVdYRHSvzA+qZ
	 N6oQVJ45S9pqOSGF+bZskWj+ddC+MqTGSdyYIltsjspwkNO9+AkusyONomxU/97B3/vtV
	 Oi6qOYWhWbDdSnPLMv+9TeKiR8gNNmS8Ibyw9yjIoHTI3Lf8Nv6RXlYZctsSfUYzokQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797352650;
	bh=TjUE4r39ejMHoSR4x93Z8vSbhBfmDaR0OMB2LSOO4Zk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g+jigjPJO/C0rCsByEC7T1nSpCgNP1hjX0VxRuTo+4BOAjRvfS34UIw7LgLM3DQV0
	 Wu2aGbH6IznqXZX2peL03+CO93bj+bIjxFJBCEZv+INX/WV9MicT+5dycfSHQNAp7w
	 isOWi/Tl8zOYe4Hd1M7Ehaiktcmg22iY0uaWAJHNC3P359lLoWi9UqxqJ3fbIQEgkj
	 wKm5RIs/4Nlb0vuTP+aLLDPrxiwmjUOxlZXBbM9++AeLjOjLrGtZq77uRY66STaj3F
	 Zpshmtu5tr8qCCIxTUp5SMlafz253aXdJwcFFiVZnaowuUT+plvXS+FcF4ogTWU8V/
	 PdV4CO2VI4D/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F2BBB40DBA;
	Tue, 15 Dec 2026 16:37:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8EE0B372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 809AC80D43
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tcf7JW3Uo9aj for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 16:37:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2F4DF80C72
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=iOCuR2DS
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2F4DF80C72
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:26 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id DD1F04E41954;
 Tue, 15 Dec 2026 16:37:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A2D7B60080;
 Tue, 15 Dec 2026 16:37:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7EE0A103C1D34; Tue, 15 Dec 2026 17:37:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797352643; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=TjUE4r39ejMHoSR4x93Z8vSbhBfmDaR0OMB2LSOO4Zk=;
 b=iOCuR2DSZqDI4RFg2cHVhcrnGp2G5aoUC9iQuhqz5U4ho3bACfY4YPE5pSedvoWuh/QqeZ
 5T3Uh5Z/HjGeuHuHnRLEyB6SoWGuWxEs5p5xEfQeTR71sgofqtO7tTMJf520swDHbxdWkl
 FdXHj0Kvfs8An9lxVl13CCQr7V19vXX6A+3OAC/2CDaIygnzJ6rDFjSFBNYrdfP1Ygj/nW
 rgrAjHV/W4U1zg/fNsjWNjZG7iWdKH71VZBKG0Hc0jUlvgDalbCgMPd5ZgKxD1dBL2yRPX
 bb4XUhB1M/eRVb+7rtRY7xypnJyZ5CkWHEOkfSEiGBbdUfrVTLkwgVg7hFZcmg==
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
Subject: [PATCH v2 1/5] arm: octeontx2: add CN10K SoC support
Date: Tue, 15 Dec 2026 17:37:09 +0100
Message-ID: <20261215163713.517731-2-maxime.chevallier@bootlin.com>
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

