Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B4D606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 03:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=P/QkvjYG;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=NSxZrWzc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A980940F1C;
	Wed, 16 Dec 2026 03:49:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ebcu8SgXrNMw; Wed, 16 Dec 2026 03:49:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 493E540F11
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797392983;
	b=fiDITIcEm/fz+76zPH0tNr0Y3kB8vuE4uhxt4YiiuN43/1ERGSccL1I3glVuTVfotOmn
	 LCF2z0aAEuK8ZKuRTCfyA9vkenhgEL3LWkuQbnDbQecibYP8wlCDOfXbK9zghebO0YdFZ
	 oQ4JfXWZxHeRBpcbKjkKWvS07Arhs6xqJEoCn6C1VST2n1FTsht3wO4u3/hLGVeNbz4EH
	 cn9+X6qbI4PRN36mQzPIAEy4mYi/UXCMlEmckBlofj7NxpMDKRp2lPFQGTOwwdeOvcIwR
	 sh0U3c1Xl4LZ/dlNH9CeAM7APcRwi4R7NphiVelkZAlNw6qhWIft+2GCUS9IaWAao8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797392983;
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
	bh=YT2IqHGN2SKcOywyqSr496CGdar/uX8ExpW70TJuiWA=;
	b=E7iypkhO/F8AAnpBHbBcZZ95kwXeaMDhNLaBKCjhkb4ugncskLZclMu5jULuL9Khf9JQ
	 wdbdZcEk/xcQlnwEqILTJ/SYuWR4qWhNBv74dehZn5xROuSRVvFH7zif3Pv07reZJpgnj
	 ObuBZ6du4O1QuNjC8NiYIMPCw6uR8MGiRSlZz1AeJCvvCnbXt/FWbERSiL9RjlyeOy4LD
	 sAl0dJLUN9Mqo9AvcNIhYXLnIM9lBTv9af39Bs+Lx2tMLRFCypz2mrhxS5ORMJ8jZhzSa
	 iepWWAaVkhhllEVgd5vDzfabLOlh8J2f5om0yIEiZwfZx+6iKEk9rpY/YP+sk3h88Jg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797392983;
	bh=YT2IqHGN2SKcOywyqSr496CGdar/uX8ExpW70TJuiWA=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P/QkvjYGGSscWgDUNDyWSoACIAeS6PToS8nYubGOq2YZQ7NAwOLDvkavEOafkW2AX
	 9G1CBe1yTl5pjtqI525H8r4Y+RzGYyeucVa+sfCTtMh15EIDE2FC7uS4F+GZf8m+Y8
	 7RYg2pL8GEdQNNdaN4gD8AeGnxBSv4EWEeczeN4gnQ2z6KSJj5trGOm7JBCgpaGzST
	 KIUpzKDPi7cHCVg6GSIrghN4JEq7TNyxavDVN8n68QsuEuPH6o7JmCcSSVInGjJlzB
	 weXBcneRB48JGkdc9VCSlaNvIQW15NeNtUNOO/2SrqD2TsT28DiiobXNUEZdUqUE+l
	 9YfSPmm9ml4yA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 493E540F11;
	Wed, 16 Dec 2026 03:49:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B0A6D7
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2CA3440634
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zV5eKtp2akXm for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 03:49:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6C5A840677
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=d.haller@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=NSxZrWzc
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6C5A840677
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YT2IqHGN2SKcOywyqSr496CGdar/uX8ExpW70TJuiWA=;
 b=NSxZrWzcchzTES80s3gbIOplRFZ5gCWjMa68ylA1Z1zFotCKlgjwN6e2hdkIOFz3lWE//x+aLiwKqbVq7ZWE7xqkzK9BZSjdlH8zbtXQZtDer7F4czigRXBXgMMRaL/MtZTE+oJWt1TCjl51nh/ceAxouuUvfnsF3wSwh5OwTbllPrVwdN8Ul8gacfJEGjA2PFJRL8b54I6kJ0lagZgKo6SUYgaHqCG/BAJ1ysxaaD4NujpDyOtZwJmabL3hdKvDyPFxtN0ESNHE970jM3exQ3bdnpudss8u1nCCzrSyV6mjLz8t9kFaeMwb6g+TvFv7RkS/7tNN7h6YdYcu+fLxTQ==
Received: from AM8P251CA0008.EURP251.PROD.OUTLOOK.COM (2603:10a6:20b:21b::13)
 by ZR6P195MB976602.EURP195.PROD.OUTLOOK.COM (2603:10a6:910:cf::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 03:49:34 +0000
Received: from AM1PEPF000C1AD7.eurprd02.prod.outlook.com
 (2603:10a6:20b:21b:cafe::77) by AM8P251CA0008.outlook.office365.com
 (2603:10a6:20b:21b::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 03:49:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 AM1PEPF000C1AD7.mail.protection.outlook.com (10.167.242.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:49:33 +0000
Received: from lws-haller-privat.attlocal.net (172.25.39.212) by
 Postix.phytec.de (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 04:49:29 +0100
From: Dominik Haller <d.haller@phytec.de>
To: Dominik Haller <d.haller@phytec.de>, Tom Rini <trini@konsulko.com>
CC: <upstream@lists.phytec.de>, <u-boot@lists.u-boot-project.org>, "Wadim
 Egorov" <w.egorov@phytec.de>
Subject: [PATCH v2 6/6] doc: board: phytec: phycore-am68x: Document runtime
 DDR size selection
Date: Tue, 15 Dec 2026 19:48:56 -0800
Message-ID: <20261216034901.744538-7-d.haller@phytec.de>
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
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD7:EE_|ZR6P195MB976602:EE_
X-MS-Office365-Filtering-Correlation-Id: 62f78666-8bc1-4076-fa5e-08df5b279907
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|261026121527099003|261022105027099003|261026140227099003|261021121427099003|261009223027099003|261028144727099003|261022075727099003|261102123227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: yRnuwDYifK2SXxaJoW7PqqkjytGR+nsDDMAREMvkkdc1A2201vnUcT5FDZ5fDfBnuM2CUyQ1AX8PZPrw4N45Xhd/d+MVcCVUMbHNWMexnKvG1oY0AJCdaZsiCMBaD+A4bvck1fVcWeOPYN7/60rX1p3N5Qb/OEZ/1zOSJQPf7Th/GbCp4Gr6kD23sBSst8KKZmD0SLIPRjQSXLV+2WFpiB95L2h8usZm3e8iCTPUquAkLyJCVNmg77GUJgzPu/cfmIwrvEkQpqzUyCvXuPBFmqH2ZeB5HVowJ6UW8qG18zci42wvryU7O1s9kgH4JEDekrjH1h4LH4s0Z0qdIx+Bhhk4CCkVAhcVClyWPufyGNLs4AMLfSHPu567iad14eY7chIFkCf76LylobBnM13nveJR1Hp3DZS3b68lVsDR/jnksQMjGkTswQ5uGwjI0ijsbG8iKcXIZ3UjEARcXbud165CO7XG0YqUqeHJtMT5Dzw6ZU0hJr9ITUAnpfUH/EYRghTPTx0xNzGBaoWiU+J3caEpaAWSkX2A0DQVkhjJAHz7JWx5XSmOwURwWgVTuJjYJNdLE1iEbBz4+FIO0Hm5uiwxVKxXy8JK4bE/r0CByjwT2ZRxzkYB3dFmNveFqxsXaGwjo6r7sT7bMdcfomb0RX1KJiR14UHIfEhMSQ+xbMxd88ogSt8f0/XW4xX81Dm9
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021121427099003)(261009223027099003)(261028144727099003)(261022075727099003)(261102123227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: IjwQ98SXAf48ZRBDfc8orfknZIhqbiMR4gyLYvqFdovid624nvOs9Srro5MqKauW6OU0OBnlVY0IVMDgk7AlysQjfVQWGA8g8cxNeB2kuOnDVFuTaebyu8436jEYCk/M9A0DtG9VVUHlAkg4G9NrM7SO4Jki5DQjVnpZKdpFcrbJ5gWfU5QHZSasT4iRmiMi+LVwWg4sVd455t0i1w8DY/KV4sz165LRD6NS7zbRxJUpsxhCxZ2NGde9nj9jxe4fG2w0x8LG4kM3MTJSvDtW0ESJOag+HpRDsybexGttK5kEo6ZX9qudfcH6hl0NYE+h+UjFP6qcjrEvF+pFMyL2TNGmKyTe2OL/WS6z4MJh6Zmk2hlVCwi28qOFgYjQTPps8Icg3zMsG2mn2vXVv1wINztfE2O5GLuCPsLPKSRuvUjNYH+lJmO1AhA/6HDsXnUi
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:49:33.8764 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 62f78666-8bc1-4076-fa5e-08df5b279907
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6P195MB976602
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

The phyCORE-AM68x/TDA4x R5 SPL detects the populated DDR size from the
SoM EEPROM and falls back to 2x2 GB if detection fails. For boards without
a populated EEPROM or if no detection is needed, the detection can be
bypassed via CONFIG_PHYCORE_AM68X_RAM_SIZE_FIX and one of the
CONFIG_PHYCORE_AM68X_RAM_SIZE_<size> choices.

Signed-off-by: Dominik Haller <d.haller@phytec.de>
Reviewed-by: Wadim Egorov <w.egorov@phytec.de>
---
 doc/board/phytec/phycore-am68x.rst | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/doc/board/phytec/phycore-am68x.rst b/doc/board/phytec/phycore-am68x.rst
index 974dc53a30a8..5cde07cc7748 100644
--- a/doc/board/phytec/phycore-am68x.rst
+++ b/doc/board/phytec/phycore-am68x.rst
@@ -157,6 +157,21 @@ Boot switches should be changed with power off.
      - 00000010
      - 00001100
 
+DDR RAM Size
+------------
+
+By default, the R5 SPL detects the populated DDR size by reading the SoM
+EEPROM and configures the DDR controllers and the U-Boot device-tree memory
+node accordingly. The phyCORE-AM68x/TDA4x is available with 4 GB (2x2 GB) or
+8 GB (2x4 GB) of LPDDR4. If the EEPROM cannot be read, is invalid or reports an
+unsupported size, the SPL falls back to a 4 GB configuration.
+
+EEPROM-based detection can be bypassed by enabling
+`CONFIG_PHYCORE_AM68X_RAM_SIZE_FIX` in the R5 defconfig and selecting one of:
+
+* `CONFIG_PHYCORE_AM68X_RAM_SIZE_2X2GB`
+* `CONFIG_PHYCORE_AM68X_RAM_SIZE_2X4GB`
+
 .. include:: k3-common.rst
 
 Further Information
-- 
2.43.0

