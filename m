Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC0D606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 03:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JX3d+fSC;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=r2+Wn/a+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 57B2540E51;
	Wed, 16 Dec 2026 03:49:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UVP3iTmiu6ft; Wed, 16 Dec 2026 03:49:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E89AB40EFB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797392981;
	b=JUX1I6EcxIK6PjaVzsEfvYYHyK7RmA3bIjBbufiRK8qcHgorLqhTNvOv5pIdZSBujhrz
	 1gGL1d8nPrD2ZBlFdENLB8gzDZK0IsZ21SOmARdBxQ39VzMb2bLC0Lh64Ix+KGdLlhsXP
	 1m4jXrUG4o/W8R7dH3Cr4fRBpbzNTVPcEN5Q7tjQwZqpOSu6B3ViRSCuOpBxXEuASYtoD
	 DYLPNUgQJW6diKVTxPdgVhH+aNGsiy9IFqAP3UIrwG7DDC1MqWCOTeLyKb5FFrKrGwE1Y
	 nsgAfvuE2NZhiThCT1QfSLEHFRqTRNnXXtlrK1P23JWv4815WRGCVPyGDRk/E63lT+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797392981;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=trU+IxFJxn2WivS4NBswbo3dYZHLm+UTCeah/YqYaSY=;
	b=Psa8fVFKpj3yMaQtGDqEZWw4eLgz4T1Jdyu6+Mp5Eq1xv3EOuf3QVRAxvcn+rJnL1OlU
	 ZFHTp5YZ3R6sH63dV8biAk7KRRYrcaJTLMV4hIZeMBbuGlIU6vST7Vfr7FWiib28mXnOX
	 lq5YU4nTk3iHvPiUJ0fkHetZSdwepjzFc8ysozsT826QnaBgco1k/VirGeHnGFD2BcWM0
	 ZEvqPqfzVJG0SE1iwncj3s/OTTEDaB1NjQUDROjzWqJ9Dyz4+uj0Z2IVTzQNQgYQ97C3p
	 J3JEHegURjaQQfjuaLX9+C909IbJCd9gCFM9xnNDxssattcuvQ6M/m8XkXnE3RsnuXQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797392981;
	bh=trU+IxFJxn2WivS4NBswbo3dYZHLm+UTCeah/YqYaSY=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JX3d+fSCph3jDP2a5qraZKs83jvyW/udRdBt68+JACLBFQUr+3Bnz4D62U/hN6+rd
	 T8PPjE0SSaZSTigs0IcFySZXpN2NUGnb1JA4AGuiEuz/oy1cXC5ZqSBmi6ktr5yqyF
	 Fug3to/mRfsUCxvMGJlvXlwFwJeHiyMqMF0ohIvytoZEjQsQTG7rlT9P6Oe0vM2PT0
	 Elt16nmlvsCPqaNiolqt6WJSYQb/cHmovBm4OKcWBPiuY8neRR+TE56mjbIkQl7Jsv
	 9B2DHrpAzoCBTtqGgErAZ3hAi4C5CMdExL7RUaw9PxQKVGtOkm9GltCZqp8/0H+QNs
	 cKXtzIlL65lYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E89AB40EFB;
	Wed, 16 Dec 2026 03:49:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 11CDE105
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EB55A40681
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mg7DWjyAi4qJ for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 03:49:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BDCB540634
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=d.haller@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=r2+Wn/a+
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BDCB540634
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=trU+IxFJxn2WivS4NBswbo3dYZHLm+UTCeah/YqYaSY=;
 b=r2+Wn/a+53g9zyk6qKl8BIQlRTKlpJFDo0ZlYoZqZxNDSBYaCN2fpbcFCXj8vbKSS83UcSAH9pbJoU9Z1yNR5Bx59tX/CRruC//suzQ4Ncf1XfTF/dHPF+NEsF9RW1HYvZ+SPJ2WgFakWa44kLlMHi2TkrQdl4ZNPNeao/x308W5ewtwyTMgvG5CSMV3aeOBYhWz5g+wSrlib+Cn6ueJMHI06QFtBZ6hk1don2ECCHW2rqDohq3J1aI0OLrBoTADULlcfHapGLCi5SkD1VPXIw31eWlXHdIPWAnIXyEY4d7esxUgVcshUm2g7qny6HIqViEcBmrx+6YnQy7jyosn7A==
Received: from AM8P251CA0017.EURP251.PROD.OUTLOOK.COM (2603:10a6:20b:21b::22)
 by DU2P195MB2345.EURP195.PROD.OUTLOOK.COM (2603:10a6:10:498::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 03:49:30 +0000
Received: from AM1PEPF000C1AD7.eurprd02.prod.outlook.com
 (2603:10a6:20b:21b:cafe::6) by AM8P251CA0017.outlook.office365.com
 (2603:10a6:20b:21b::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 03:49:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 AM1PEPF000C1AD7.mail.protection.outlook.com (10.167.242.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:49:28 +0000
Received: from lws-haller-privat.attlocal.net (172.25.39.212) by
 Postix.phytec.de (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 04:49:26 +0100
From: Dominik Haller <d.haller@phytec.de>
To: Manorit Chawdhry <m-chawdhry@ti.com>, Tom Rini <trini@konsulko.com>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>, Dominik Haller
 <d.haller@phytec.de>
CC: <upstream@lists.phytec.de>, <u-boot@lists.u-boot-project.org>, "Wadim
 Egorov" <w.egorov@phytec.de>
Subject: [PATCH v2 5/6] board: phytec: phycore_am68x: Support 8GB LPDDR4
Date: Tue, 15 Dec 2026 19:48:55 -0800
Message-ID: <20261216034901.744538-6-d.haller@phytec.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216034901.744538-1-d.haller@phytec.de>
References: <20261216034901.744538-1-d.haller@phytec.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD7:EE_|DU2P195MB2345:EE_
X-MS-Office365-Filtering-Correlation-Id: a6a912c3-fd81-48a9-a702-08df5b2795c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|5023799004|11063799006|56012099006|6133799003|261009223027099003|22082099003|18002099003|261026121527099003|261026140227099003|261021121427099003|261028144727099003|261021123027099003|261102123227099003|261022075727099003|261022115727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: bdNjsSvxVcDtnpq1Isbvu+X5eb7entBhX/x+w1sY97k20CFe5DcKznAaUmTriC3BoQRgjgCowOVpWrgzRs16m/1syOReJ0JHuItmfrkAxfQ6RUgYWeKuYfExrZNxTYBUAcyVBA3QXetD3sB8NPUShoj4EMTAEwtsi7hHI5hYuHOE3JezdZoIwCXiy3F0UwPcNWmJUFClyp//5GZQEkoAKedvUvhypIT9RSA8uGLOlPYtuu3VuXAqf6kRqNFsws2FnM+Tie5ALGMjvTvoGAvETmHuA9V1DdF1r8vZYF+N6f0u5xqEjh7lD3Guwbc1XAvLhbDSPPt5Glo2H4mcdWX+JzXvNYFt/lzdc87y00OIxL+RbsdtmHhXgnKNX2RSDjYcgLgVse8tNx15cXgNPAg6RS37+vafS7zd9FWhKgVfTwOQV+7V1KfkwSa3yL4su/XYs4OC/VMJIAX5xcVUY+i8eaD32w7ZthvISVfF5S29zXTGVZGzCZpJIYn+VdilXuUhXCUGZ51dCKgWQ9CQis7BOnexSKUgPZH3xW/W81SWGASeJY02wtdrsXb7JD+TP9jl9nsknNmpn8Vyy0hw9rLGwT2SP1gPbqw4n/eBGbgRvDnZ1o9jrBEtEvTVlL8IEFjX9uaJcI2Q4tY43rt/wPdrxQQ+GlEbnsEKfWsHeCseG46rHB/q4vG8X0ymdGuU6pc4fXiWmwoIEp0LRN2fSPtvrA==
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(5023799004)(11063799006)(56012099006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(261021123027099003)(261102123227099003)(261022075727099003)(261022115727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4CB8ASNTJLdkN28raiF8dE6iNd8uFLN59sPGwnKGGv6mc/uBMOw1w4n4nV1wpXwDZreDDRulfHbIW4LuHJAbt5nq2Vyb/bkLVLfVGLinwpf6E13ESSQF+G3BNwMmnspPCZXrTsXl8TfrNMnOM5eJeULtFih2lzqWm1qP5gcDtxkCzoGBFGiAThvpd5QsJ6XGnY4wMweWYZ/m7xrO4xMUPKOFwjGGcWmBEXhC1MGdNYWpdWrGHo73xp6gPpPZCziy4xR1fu83L0bV3e63NhDXLWlmIUt7x2v3RKp8XZWCxAfondAtT5DbsGGsFT1d06344uzjuToiVaG6ZfZIz6AwIr+VWOUcWJiGbRiYB50qXp5EsN1yyuYLW/6SywnKQs06ucjZb2SeE6AdoclCxdMWcnPv5FAtoN9lTpqmj1/Ecw+VIdv5Q5LM1XkIFs2lg3OT
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:49:28.4294 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a6a912c3-fd81-48a9-a702-08df5b2795c8
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2P195MB2345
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

Apply the DDR config delta for the 8GB in 2x4GB configuration option based on
the introspection data in the eeprom. While the byte is at the same
position the mapping is different from the other Phytec K3 SoMs.

Use k3_ddrss_patch to update the DDR config registers and the devicetree nodes.
Add Kconfig options to set the RAM size statically.

Signed-off-by: Dominik Haller <d.haller@phytec.de>
Reviewed-by: Wadim Egorov <w.egorov@phytec.de>
---
 arch/arm/mach-k3/j721s2/Kconfig               |   1 +
 board/phytec/phycore_am68x/Kconfig            |  28 +++
 .../phycore_am68x/phycore-am68x-ddr-data.h    |  78 +++++++++
 board/phytec/phycore_am68x/phycore-am68x.c    | 161 +++++++++++++++++-
 4 files changed, 263 insertions(+), 5 deletions(-)
 create mode 100644 board/phytec/phycore_am68x/phycore-am68x-ddr-data.h

diff --git a/arch/arm/mach-k3/j721s2/Kconfig b/arch/arm/mach-k3/j721s2/Kconfig
index feb76ab19da8..27225bc29154 100644
--- a/arch/arm/mach-k3/j721s2/Kconfig
+++ b/arch/arm/mach-k3/j721s2/Kconfig
@@ -46,6 +46,7 @@ config TARGET_PHYCORE_AM68X_R5
 	select SPL_RAM
 	select K3_DDRSS
 	select BINMAN
+	select PHYTEC_K3_DDR_PATCH
 	imply SYS_K3_SPL_ATF
 
 endchoice
diff --git a/board/phytec/phycore_am68x/Kconfig b/board/phytec/phycore_am68x/Kconfig
index d82cdaf819b9..df800ed7455b 100644
--- a/board/phytec/phycore_am68x/Kconfig
+++ b/board/phytec/phycore_am68x/Kconfig
@@ -39,3 +39,31 @@ source "board/phytec/common/Kconfig"
 source "board/phytec/common/k3/Kconfig"
 
 endif
+
+config PHYCORE_AM68X_RAM_SIZE_FIX
+	bool "Set phyCORE-AM68x RAM size fix instead of detecting"
+	depends on TARGET_PHYCORE_AM68X_R5
+	default n
+	help
+	  The RAM size is automatically detected with the help of
+	  the EEPROM introspection data. Set the RAM size to a fixed value
+	  instead.
+
+choice
+	prompt "phyCORE-AM68x RAM size"
+	depends on PHYCORE_AM68X_RAM_SIZE_FIX
+	default PHYCORE_AM68X_RAM_SIZE_2X2GB
+
+config PHYCORE_AM68X_RAM_SIZE_2X2GB
+	bool "2x2GB RAM"
+	help
+	  Set the RAM size to a fixed 4GB in 2x2GB configuration for
+	  phyCORE-AM68x.
+
+config PHYCORE_AM68X_RAM_SIZE_2X4GB
+	bool "2x4GB RAM"
+	help
+	  Set the RAM size to a fixed 8GB in 2x4GB configuration for
+	  phyCORE-AM68x.
+
+endchoice
diff --git a/board/phytec/phycore_am68x/phycore-am68x-ddr-data.h b/board/phytec/phycore_am68x/phycore-am68x-ddr-data.h
new file mode 100644
index 000000000000..f6be2e1d90d5
--- /dev/null
+++ b/board/phytec/phycore_am68x/phycore-am68x-ddr-data.h
@@ -0,0 +1,78 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+/*
+ * Copyright (C) 2026 PHYTEC Messtechnik GmbH
+ * Author: Dominik Haller <d.haller@phytec.de>
+ *
+ * LPDDR4 deltas for phyCORE-AM68x/TDA4x
+ */
+
+#ifndef PHYCORE_AM68X_DDR_DATA
+#define PHYCORE_AM68X_DDR_DATA
+
+#include "../common/k3/k3_ddrss_patch.h"
+
+#define PHYCORE_AM68X_DDR_FHS_CNT_8GB		5
+#define PHYCORE_AM68X_DDR_INTRLV_SIZE_8GB	9
+
+/* RAM size encoding of the EEPROM introspection data */
+enum {
+	PHYCORE_AM68X_RAM_SIZE_1X512MB = 0,
+	PHYCORE_AM68X_RAM_SIZE_1X1GB = 1,
+	PHYCORE_AM68X_RAM_SIZE_2X512MB = 2,
+	PHYCORE_AM68X_RAM_SIZE_1X2GB = 3,
+	PHYCORE_AM68X_RAM_SIZE_2X1GB = 4,
+	PHYCORE_AM68X_RAM_SIZE_1X4GB = 5,
+	PHYCORE_AM68X_RAM_SIZE_2X2GB = 6,
+	PHYCORE_AM68X_RAM_SIZE_1X8GB = 7,
+	PHYCORE_AM68X_RAM_SIZE_2X4GB = 8,
+	PHYCORE_AM68X_RAM_SIZE_2X8GB = 9,
+};
+
+/*
+ * The J721S2 has up to two LPDDR4 memory controllers holding the same DDR
+ * configuration. The controller registers are identical for both
+ * controllers; only the PI configuration differs (offset 67).
+ */
+static struct ddr_reg phycore_am68x_ddrss_8gb_ctl_regs[] = {
+	{ 267, 0x03030303 },
+	{ 271, 0x1FFF1000 },
+	{ 273, 0x000101FF },
+	{ 278, 0x00030000 },
+	{ 287, 0x04010100 },
+};
+
+static struct ddr_reg phycore_am68x_ddrss0_8gb_pi_regs[] = {
+	{ 14, 0x0800000F },
+	{ 29, 0x0F000000 },
+	{ 45, 0x000F0F00 },
+	{ 55, 0x0F000000 },
+	{ 67, 0x0102020F },
+};
+
+static struct ddr_reg phycore_am68x_ddrss1_8gb_pi_regs[] = {
+	{ 14, 0x0800000F },
+	{ 29, 0x0F000000 },
+	{ 45, 0x000F0F00 },
+	{ 55, 0x0F000000 },
+	{ 67, 0x0002020F },
+};
+
+static struct ddrss __maybe_unused phycore_am68x_ddrss0_8gb = {
+	.ctl_regs = phycore_am68x_ddrss_8gb_ctl_regs,
+	.ctl_regs_num = ARRAY_SIZE(phycore_am68x_ddrss_8gb_ctl_regs),
+	.pi_regs = phycore_am68x_ddrss0_8gb_pi_regs,
+	.pi_regs_num = ARRAY_SIZE(phycore_am68x_ddrss0_8gb_pi_regs),
+	.phy_regs = NULL,
+	.phy_regs_num = 0,
+};
+
+static struct ddrss __maybe_unused phycore_am68x_ddrss1_8gb = {
+	.ctl_regs = phycore_am68x_ddrss_8gb_ctl_regs,
+	.ctl_regs_num = ARRAY_SIZE(phycore_am68x_ddrss_8gb_ctl_regs),
+	.pi_regs = phycore_am68x_ddrss1_8gb_pi_regs,
+	.pi_regs_num = ARRAY_SIZE(phycore_am68x_ddrss1_8gb_pi_regs),
+	.phy_regs = NULL,
+	.phy_regs_num = 0,
+};
+
+#endif /* PHYCORE_AM68X_DDR_DATA */
diff --git a/board/phytec/phycore_am68x/phycore-am68x.c b/board/phytec/phycore_am68x/phycore-am68x.c
index 9b71a4bdc680..c1d7c253a219 100644
--- a/board/phytec/phycore_am68x/phycore-am68x.c
+++ b/board/phytec/phycore_am68x/phycore-am68x.c
@@ -22,9 +22,110 @@
 #include <dm/root.h>
 #include <asm/arch/k3-ddr.h>
 #include <i2c.h>
+#include <linux/sizes.h>
+#include "../common/am6_som_detection.h"
+#include "phycore-am68x-ddr-data.h"
 
 DECLARE_GLOBAL_DATA_PTR;
 
+#define PHYCORE_AM68X_DDR_LOW_SIZE		SZ_2G
+#define PHYCORE_AM68X_DDR_HIGH_BASE		0x880000000ULL
+#define PHYCORE_AM68X_DDR_HIGH_SIZE_4GB		SZ_2G
+#define PHYCORE_AM68X_DDR_HIGH_SIZE_8GB		(SZ_4G + SZ_2G)
+
+#if defined(CONFIG_K3_DDRSS)
+
+static u8 phycore_am68x_ddr_size = PHYCORE_AM68X_RAM_SIZE_2X2GB;
+
+static u8 phycore_am68x_detect_ddr_size(void)
+{
+	struct phytec_eeprom_data data;
+	u8 ddr_size;
+	int ret;
+
+	if (IS_ENABLED(CONFIG_PHYCORE_AM68X_RAM_SIZE_FIX)) {
+		if (IS_ENABLED(CONFIG_PHYCORE_AM68X_RAM_SIZE_2X4GB))
+			return PHYCORE_AM68X_RAM_SIZE_2X4GB;
+		return PHYCORE_AM68X_RAM_SIZE_2X2GB;
+	}
+
+	ret = phytec_eeprom_data_setup(&data, CONFIG_PHYTEC_EEPROM_BUS,
+				       EEPROM_ADDR);
+	if (ret || !data.valid) {
+		printf("WARNING: Could not read DDR size from EEPROM, falling back to 4GB\n");
+		return PHYCORE_AM68X_RAM_SIZE_2X2GB;
+	}
+
+	ddr_size = phytec_get_am6_ddr_size(&data);
+	switch (ddr_size) {
+	case PHYCORE_AM68X_RAM_SIZE_2X2GB:
+	case PHYCORE_AM68X_RAM_SIZE_2X4GB:
+		return ddr_size;
+	default:
+		printf("WARNING: DDR size %u is not supported, falling back to 4GB\n",
+		       ddr_size);
+		return PHYCORE_AM68X_RAM_SIZE_2X2GB;
+	}
+}
+
+static bool phycore_am68x_is_8gb(void)
+{
+	return phycore_am68x_ddr_size == PHYCORE_AM68X_RAM_SIZE_2X4GB;
+}
+
+static void phycore_am68x_init_memory_banks(u64 *start, u64 *size)
+{
+	start[0] = CFG_SYS_SDRAM_BASE;
+	size[0] = PHYCORE_AM68X_DDR_LOW_SIZE;
+	start[1] = PHYCORE_AM68X_DDR_HIGH_BASE;
+	size[1] = phycore_am68x_is_8gb() ? PHYCORE_AM68X_DDR_HIGH_SIZE_8GB
+					 : PHYCORE_AM68X_DDR_HIGH_SIZE_4GB;
+}
+
+static int phycore_am68x_update_ddrss_timings(void *fdt)
+{
+	struct k3_ddrss_msmc_patch msmc = {
+		.intrlv_size = PHYCORE_AM68X_DDR_INTRLV_SIZE_8GB,
+	};
+	struct k3_ddrss_ctrl_patch ctrls[] = {
+		{ "memorycontroller@2990000", &phycore_am68x_ddrss0_8gb,
+		  PHYCORE_AM68X_DDR_FHS_CNT_8GB },
+		{ "memorycontroller@29b0000", &phycore_am68x_ddrss1_8gb,
+		  PHYCORE_AM68X_DDR_FHS_CNT_8GB },
+	};
+
+	/* The 4GB timings are the DTS defaults, nothing to patch */
+	if (!phycore_am68x_is_8gb())
+		return 0;
+
+	return fdt_apply_ddrss_timings_patch(fdt, "/bus@100000/bus@30000000/msmc",
+					     &msmc, ctrls, ARRAY_SIZE(ctrls));
+}
+
+void do_board_detect(void)
+{
+	void *fdt = (void *)gd->fdt_blob;
+	u64 start[CONFIG_NR_DRAM_BANKS];
+	u64 size[CONFIG_NR_DRAM_BANKS];
+	int ret;
+
+	phycore_am68x_ddr_size = phycore_am68x_detect_ddr_size();
+
+	ret = phycore_am68x_update_ddrss_timings(fdt);
+	if (ret) {
+		printf("Failed to apply AM68 DDRSS timings patch %d, falling back to 4GB\n",
+		       ret);
+		phycore_am68x_ddr_size = PHYCORE_AM68X_RAM_SIZE_2X2GB;
+	}
+
+	phycore_am68x_init_memory_banks(start, size);
+
+	ret = fdt_fixup_memory_banks(fdt, start, size, CONFIG_NR_DRAM_BANKS);
+	if (ret)
+		printf("Error fixing up memory node! %d\n", ret);
+}
+#endif /* CONFIG_K3_DDRSS */
+
 phys_addr_t board_get_usable_ram_top(phys_size_t total_size)
 {
 #ifdef CONFIG_PHYS_64BIT
@@ -38,6 +139,16 @@ phys_addr_t board_get_usable_ram_top(phys_size_t total_size)
 
 int dram_init(void)
 {
+#if defined(CONFIG_K3_DDRSS)
+	u64 start[CONFIG_NR_DRAM_BANKS];
+	u64 size[CONFIG_NR_DRAM_BANKS];
+
+	phycore_am68x_init_memory_banks(start, size);
+
+	gd->ram_size = size[0];
+
+	return 0;
+#else
 	s32 ret;
 
 	ret = fdtdec_setup_mem_size_base_lowest();
@@ -45,10 +156,25 @@ int dram_init(void)
 		printf("Error setting up mem size and base. %d\n", ret);
 
 	return ret;
+#endif
 }
 
 int dram_init_banksize(void)
 {
+#if defined(CONFIG_K3_DDRSS)
+	u64 start[CONFIG_NR_DRAM_BANKS];
+	u64 size[CONFIG_NR_DRAM_BANKS];
+
+	memset(gd->dram, 0, sizeof(gd->dram[0]) * CONFIG_NR_DRAM_BANKS);
+
+	phycore_am68x_init_memory_banks(start, size);
+
+	gd->dram[0].start = start[0];
+	gd->dram[0].size = size[0];
+	gd->ram_size = size[0];
+
+	return 0;
+#else
 	s32 ret;
 
 	ret = fdtdec_setup_memory_banksize();
@@ -56,17 +182,42 @@ int dram_init_banksize(void)
 		printf("Error setting up memory banksize. %d\n", ret);
 
 	return ret;
+#endif
 }
 
 #if defined(CONFIG_XPL_BUILD)
 void spl_perform_board_fixups(struct spl_image_info *spl_image)
 {
-	if (IS_ENABLED(CONFIG_K3_DDRSS)) {
-		if (IS_ENABLED(CONFIG_K3_INLINE_ECC))
-			fixup_ddr_driver_for_ecc(spl_image);
-	} else {
-		fixup_memory_node(spl_image);
+	/*
+	 * With inline ECC, fixup_ddr_driver_for_ecc() also fixes up the
+	 * memory node with the ECC reserved region subtracted, based on
+	 * the memory banks of the already patched SPL devicetree.
+	 */
+	if (IS_ENABLED(CONFIG_K3_DDRSS) && IS_ENABLED(CONFIG_K3_INLINE_ECC)) {
+		fixup_ddr_driver_for_ecc(spl_image);
+		return;
 	}
+
+#if defined(CONFIG_K3_DDRSS)
+	{
+		u64 start[CONFIG_NR_DRAM_BANKS];
+		u64 size[CONFIG_NR_DRAM_BANKS];
+		int ret;
+
+		/*
+		 * The R5 SPL runs 32 bit, so gd->dram[] can not hold the
+		 * second DDR bank above 4GB. Compute the banks directly.
+		 */
+		phycore_am68x_init_memory_banks(start, size);
+
+		ret = fdt_fixup_memory_banks(spl_image->fdt_addr, start, size,
+					     CONFIG_NR_DRAM_BANKS);
+		if (ret)
+			printf("Error fixing up memory node! %d\n", ret);
+		return;
+	}
+#endif
+	fixup_memory_node(spl_image);
 }
 #endif
 
-- 
2.43.0

