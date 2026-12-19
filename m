Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE39606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 11:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eXYhzlvK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DB9C440D12;
	Sat, 19 Dec 2026 11:16:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ieSc3yxvZVKL; Sat, 19 Dec 2026 11:16:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D1D8040CDA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797678978;
	b=BR3edHLSfw4cVQ+CHB53Bg68ieS1y9X7Z0WLemAgrWak7k7UzAv2Nc3eu0zOcwaTHtkQ
	 QJGfzMl2ITOhRs85jI4c4kDtb5c6GCUqhTp2QQrmXwCyxu1uC+OPDIAC0nawXY5cjcmXI
	 khg/CxpuxggSiXqxGR/G1PPk6Kz0nOEz0PWOJdUBo8EF4vK3052LfVq4UAcqfMi/3seCT
	 QwBp8/hmSg6aF8OSxdmYYciQk1MWZaoiVWICDjXjfrIfoh2Q28o4z3TUMV2wnS+oebscS
	 lhwhcsf6b4lgGDdOlUbgxA1ErE0BnfHNDC/HJsJmZ6Dyb6VbcAAzsMM1GnjG8Z/w1qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678978;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TjnJ8KqLB574BzQiDL7pEcWNH7YN6J94FuLVB4JWZ6M=;
	b=PpnMdSbr0l2w6QVktYyF4YpOwr5zkM1ScLJYogYvMdIiVdaw7Y5hmOIJpm5+ev6u3lsj
	 8bOCEukCiHtNFpnwuuWf7LrXety7uvyigP78HoboA36bNgduDNqjMseEkIpN6Xoork6ZA
	 hZ8ukJIQbja9tzEGLeKm9h5qYBeIKWgx9ozvkw+EMpmoES8rKL+8u++hRhLAIXiPCs6X4
	 llhC3RTBOkSjPZ+GDf3JbTm2GLKYQtuimRX81HDarikJEPO4W2R05GyIs4cBZaO5+C8PU
	 ys9bZPbYEm1iMiPtIrUdaTV6qwfxt8Ga4c2DYXm36CL+QZpXOGWszZjqFZQ0WGVVLMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797678977;
	bh=TjnJ8KqLB574BzQiDL7pEcWNH7YN6J94FuLVB4JWZ6M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eXYhzlvKE+ULPoHkvdHbguRFkwhKmylDheZSfT/2G5WARl97KrxQTXvLG2jY9n5SG
	 3XGZRjuD2ju+WefTEWeDiCfYQPVHQ/cNvWzjwVRf0yLS9KGpZrLipcvG0dC9cYe9sE
	 oOwYnTOsdGJVU12AGe/fM1rMfoglitselxGq2U+t9yIQ6lEyNAqH+Y/EQqr0JDryV8
	 YYMT0wmsZmdgDyjE+kNOlFbu6Vlt7KXULLr25ro1R3fYQV6rayszRz/9pyL7M+berR
	 pon/GThJ2Jyu6nSnsXZl/titRgLOc00fwus/ScLXbPIBR/jGvz1NJUVd/sdldy4Rjq
	 VSc/zEyD0Vd7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1D8040CDA;
	Sat, 19 Dec 2026 11:16:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 143BC3499
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:16:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 065928203B
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:16:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UZ2UMbU6eFg8 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 11:16:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B405E81E79
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70b;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070b.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B405E81E79
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:16:09 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0760.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:18::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Sat, 19 Dec
 2026 11:15:58 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 11:15:58 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, jorge.ramirez@oss.qualcomm.com, ccaione@baylibre.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 1/3] ufs: Add RPMB region creation and removal
Date: Sat, 19 Dec 2026 19:15:41 +0800
Message-ID: <20261219111543.385744-2-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219111543.385744-1-joshua.yeong@starfivetech.com>
References: <20261219111543.385744-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0019.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::22) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0760:EE_
X-MS-Office365-Filtering-Correlation-Id: 95b45618-df04-4eb7-3237-08df5dc17537
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|52116014|376014|1800799024|366016|261022105027099003|6133799003|261026140227099003|261022075727099003|261021123027099003|261021121427099003|18002099003|5023799004|22082099003|3023799007|261026121527099003|56012099006|261009223027099003|261102123227099003|261102130727099003|38350700014|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: KIF+r2xFRoD8xWj8L/K9U0+j3J9U8BXDMGqq/3k8IATKbjqBghceuq9ksIlCFVodsrd22TQyh6ApXDWmcR1EdASzkmR9F4IS2dOgo60k6LE87Jo9HccfDo0/MbxkIKxe7O9AnvfnujBXo2AWXy/ZzVym0i3RZxkoRISLCchF3jEURCWAzXv8Q+bFyCgCJmamoGBk1bqrkRjMw/hsBPRNoSbi3+yHfG+FHXZ+ux7BxSXDzXjMKuLs4jV94tI+L+Z3enfF9XeaA/Naok5Xeb0yLe8rDK72NCanIyw52VK4w7BJyaNT6bovPfmMGKc5Cn5GaMFzUm+L+Qw01OR0Y63RX1e51mQRfcGNPkC7ZTlb68rC5kpQFuvf9t4+mq6XRWBOMOuzYCYqYb00K/BhSu8Pufp84xCN/5T/vn4YVbXWuhLH5hNuP2NQzoenAkO5mUduJBr5ER72ZtyELkEHMV00AxEmmR820vJNiMh+UM+ujnTDiao4+7HuAa2GzVI5TWJH0FTe7e209OxXUk6ubaNcFhpecW6gOe4uo9Cj3MM0n2rp/j5HRFLxmkhxnfUCtJDz
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(52116014)(376014)(1800799024)(366016)(261022105027099003)(6133799003)(261026140227099003)(261022075727099003)(261021123027099003)(261021121427099003)(18002099003)(5023799004)(22082099003)(3023799007)(261026121527099003)(56012099006)(261009223027099003)(261102123227099003)(261102130727099003)(38350700014)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bBpAuXw2bKR722Z+JLUbKgQVcQNHp9I6KCoV/k+hb8xwdw2Ny7TGi5tzWnV6?=
 =?us-ascii?Q?PqSHU4lSsg03teAjUajy+02LzcQgDuffboAGKpsswgp35FodOANTUMwQHa1S?=
 =?us-ascii?Q?rNVdg46ttiP7BfhC8OQfz0Sb7HnnxdXfLl4uaDXnvaHnMbdOUQdi26kEO2mL?=
 =?us-ascii?Q?OAQo8W9mHtGD0tPms0qyv7KljyLhKJjGjbiPlUcdQDqXbcQXgfHqXX9cQDx0?=
 =?us-ascii?Q?aZTMwsGd6blaWLGttVbOfsN5RYqE/vEvABqhnl8ZIgVNcYbfCvj2pg8fLM/O?=
 =?us-ascii?Q?GmuEQE2PGan7TDDjHRavSKEqQChAFmPHLtzEp0nKOBQdam1jjZXvM8nfX7E8?=
 =?us-ascii?Q?/j+WJ3LwKI3t4aQgXGBi8rkVon5DjIardcBMOTmGTmkdtfOjXuHfbwycy5hD?=
 =?us-ascii?Q?HPKz7Hgz5yv2KP6ukFRyP9M2tiwSlCTc1dD6eChW64bVPmatxkgVpoL528e6?=
 =?us-ascii?Q?qaATxpGrmZ0DvjN/fr8MXf8qDY3VexrBBOyIK67JGeomAwfd/JZLfY0tRWZb?=
 =?us-ascii?Q?+Zsz9z/C7WFsJe8UDvVFZv4s/2deJ5nBa6Zykoa3yEZPQYks+B51EI3TnSEU?=
 =?us-ascii?Q?8u88WWK+pXrozXgHIIztRpV08N908v5+L2cBBoenlH6Q+OKdlxo5yBy6sT2a?=
 =?us-ascii?Q?VW9a3LvjJPPZcGR71qJeXjLKtE6PtdwP89sPJnZ+unkWk82Diy3YW99/a3zq?=
 =?us-ascii?Q?oNHUr0C7YWR17qPFd1nCNIdnoniSmZ8A0f8e0MPsUpdASL0ExaR181+5nSDh?=
 =?us-ascii?Q?zzXKI98R1icafrjoSymvSMi4G3ASPRHwKXce4pgvCAljJ6yerUu7ro66fBa1?=
 =?us-ascii?Q?1f/JI0LhRoVgRCAN3/MfROuj2I/BSnefERYfXT7glxQ7WjbEuh2T5PvdjxqH?=
 =?us-ascii?Q?chhPOVEuW6I8jsnJB7Iqr7otnicwinu1yChkXjbI8qI5P1E0qSEB+3pRl6/C?=
 =?us-ascii?Q?/Jh5N86aJfdLcuFK7ZQUw2rdHUn9TeLee654bLX2flAyh171Glbkh9aDe3tf?=
 =?us-ascii?Q?VOSHxKyON96pqvMYwxA6v+hwEJfdngVnJm/4im8VwxHmWXKbl7vMhQvPdr+z?=
 =?us-ascii?Q?rUzsbreHmECTr7ViTpqwY3wZowltmWyjzXdxW/UyoBiq3ybpCZsKzHbHJ2po?=
 =?us-ascii?Q?1N0qWjMeBHK+JWXqXekBCzT1sNItpXQ0SrdqR4NQKk0ks/Lfxu2q+UidsIZD?=
 =?us-ascii?Q?xYWnwAURijr0a7+tIlDb4zWJn+8phuBlhIlRftvC0zbBOPQOgSaGAOhAEEBD?=
 =?us-ascii?Q?76A22kOEkvGsyEm8FPr9hok/mQesn9Pua4S4VI/9d7S5FrflyrA5nJSYlMCF?=
 =?us-ascii?Q?fuqSLa0G98/Qfi/kFBQuCf7e5g5BVk2lGZkmqjXP0CDDW0fMDpnQ/Tjs6bt6?=
 =?us-ascii?Q?PoBy5PFdi453MjO5z10exSLhIPWW2LveG6J8mB3rHhCnL3wYc3M7M4GWyNPD?=
 =?us-ascii?Q?+CjVIrtUi7kAAWeZSAH5iBENWf7l/wOb+ze23E2Ex85uWrQpGeFfVAUDpugh?=
 =?us-ascii?Q?kMD49pi7IX4CR5FygX+8YQmAUEAGdYu7dbZLTEwAlis0PSjlquBn2mCYC64J?=
 =?us-ascii?Q?tJV6wLzySIKLFbx43p1SROuoEHs8yUPtEBegcTj+g6s1fKTr2Tul4rraPChG?=
 =?us-ascii?Q?Y4sHOrXfC1K16Ba5sLLDneoLch+oCH6TMWjjS32TXg7JDIZNSNHdJF2jsL4G?=
 =?us-ascii?Q?mU0cDAEAenzmA7IEtAN6bPcl3/8cxb4J0BGXTxZwIURGfnRSUlyOgd0pvMU4?=
 =?us-ascii?Q?3rXLuFUF93apGDeYlPWRMgDsKQ+81X4=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 95b45618-df04-4eb7-3237-08df5dc17537
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 11:15:58.8390 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L+Z74LHaBQJistbaXRg+4UwshECeumNk81g9ZKIoyJkzhKZ6u1zXBF8VLugGqi//Tf81BP76YbNQ4RTzC2RxdkvMyo2+UstWjRzYprsSS28=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0760
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RPMB regions 1-3 of a UFS 3.0 device are enabled and sized in the
configuration descriptor, and nothing in U-Boot sets them.

Add ufs_rpmb_create_region() and ufs_rpmb_remove_region(), with "ufs
rpmb create" and "ufs rpmb remove" behind a new CMD_UFS_RPMB, and show
the regions in "ufs list". ufshcd_write_desc() is exported for them.

ufs-rpmb.c was only built for OP-TEE. Build it with a hidden UFS_RPMB
symbol that SUPPORT_UFS_RPMB and CMD_UFS_RPMB select.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
Changes in v2:
- Add "ufs rpmb create" and "ufs rpmb remove" to this patch (Neil).
- Move the code to ufs-rpmb.c and use its region sizes.
- Read nothing at probe.
- Leave bDescrAccessEn and bConfDescContinue as they are.
- Allow resizing a region, and take the room from region 0 instead of
  assuming an RPMB unit of 16 MiB.
- Refuse region 0 in the functions too.

 cmd/Kconfig              |   8 +++
 cmd/ufs.c                |  68 ++++++++++++++++++++
 doc/usage/cmd/ufs.rst    |  57 +++++++++++++++--
 drivers/ufs/Kconfig      |  10 ++-
 drivers/ufs/Makefile     |   2 +-
 drivers/ufs/ufs-rpmb.c   | 135 +++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufs-uclass.c |  10 ++-
 drivers/ufs/ufs.h        |   5 ++
 include/ufs.h            |  33 +++++++++-
 9 files changed, 316 insertions(+), 12 deletions(-)

diff --git a/cmd/Kconfig b/cmd/Kconfig
index ff90a87024c..aa1be2d1212 100644
--- a/cmd/Kconfig
+++ b/cmd/Kconfig
@@ -1824,6 +1824,14 @@ config CMD_UFS
 	  "This provides commands to initialise and configure universal flash
 	  subsystem devices"
 
+config CMD_UFS_RPMB
+	bool "ufs rpmb - RPMB subcommands of the ufs command"
+	depends on CMD_UFS
+	select UFS_RPMB
+	help
+	  This adds the rpmb subcommands to the ufs command. They create and
+	  remove the RPMB regions of a UFS device.
+
 config CMD_USB
 	bool "usb"
 	depends on USB_HOST
diff --git a/cmd/ufs.c b/cmd/ufs.c
index 209c1387d04..08f3093d4f8 100644
--- a/cmd/ufs.c
+++ b/cmd/ufs.c
@@ -106,6 +106,66 @@ static int do_ufs_remove(int argc, char *const argv[])
 	return CMD_RET_SUCCESS;
 }
 
+static int do_ufs_rpmb(int argc, char *const argv[])
+{
+	struct udevice *dev;
+	ulong region, size;
+
+	if (argc < 4)
+		return CMD_RET_USAGE;
+
+	region = dectoul(argv[3], NULL);
+
+	if (!strcmp(argv[2], "create")) {
+		if (argc != 5)
+			return CMD_RET_USAGE;
+
+		size = dectoul(argv[4], NULL);
+
+		if (region < 1 || region > 3) {
+			printf("Region should be between 1 and 3\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (!size) {
+			printf("Size cannot be 0!\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (ufs_get_dev(&dev))
+			return CMD_RET_FAILURE;
+
+		if (ufs_rpmb_create_region(dev, region, size)) {
+			printf("RPMB region create failure\n");
+			return CMD_RET_FAILURE;
+		}
+
+		return CMD_RET_SUCCESS;
+	}
+
+	if (!strcmp(argv[2], "remove")) {
+		if (argc != 4)
+			return CMD_RET_USAGE;
+
+		if (region < 1 || region > 3) {
+			printf("Region should be between 1 and 3\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (ufs_get_dev(&dev))
+			return CMD_RET_FAILURE;
+
+		if (ufs_rpmb_remove_region(dev, region)) {
+			printf("RPMB region remove failure\n");
+			return CMD_RET_FAILURE;
+		}
+
+		return CMD_RET_SUCCESS;
+	}
+
+	return CMD_RET_USAGE;
+}
+
 static int do_ufs(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
 	int dev, ret;
@@ -132,6 +192,9 @@ static int do_ufs(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 
 		if (!strcmp(argv[1], "remove"))
 			return do_ufs_remove(argc, argv);
+
+		if (IS_ENABLED(CONFIG_CMD_UFS_RPMB) && !strcmp(argv[1], "rpmb"))
+			return do_ufs_rpmb(argc, argv);
 	}
 
 	return CMD_RET_USAGE;
@@ -146,4 +209,9 @@ U_BOOT_CMD(ufs, 5, 0, do_ufs,
 	   "    <boot> is 0: not bootable, 1: boot LU A, 2: boot LU B\n"
 	   "ufs remove <lun> - remove a logical unit\n"
 	   "create and remove can reset the data of every logical unit\n"
+#ifdef CONFIG_CMD_UFS_RPMB
+	   "ufs rpmb create <region> <size> - create or resize RPMB region 1-3\n"
+	   "    <size> is in units of 128 KiB\n"
+	   "ufs rpmb remove <region> - remove RPMB region 1-3\n"
+#endif
 );
diff --git a/doc/usage/cmd/ufs.rst b/doc/usage/cmd/ufs.rst
index 741a1fcef0e..588aeae562a 100644
--- a/doc/usage/cmd/ufs.rst
+++ b/doc/usage/cmd/ufs.rst
@@ -15,15 +15,17 @@ Synopsis
     ufs list
     ufs create <lun> <size> <boot>
     ufs remove <lun>
+    ufs rpmb create <region> <size>
+    ufs rpmb remove <region>
 
 Description
 -----------
 
 The ufs command initializes UFS host controllers and configures the logical
-units of a UFS device.
+units and the RPMB regions of a UFS device.
 
-The list, create and remove subcommands act on the first UFS device, which
-they initialize if that has not been done yet.
+All subcommands but init act on the first UFS device, which they initialize
+if that has not been done yet.
 
 ufs init
 ~~~~~~~~
@@ -36,8 +38,9 @@ ufs list
 ~~~~~~~~
 
 Print each enabled logical unit with its size and whether it is boot logical
-unit A or B. Then print the capacity that no logical unit uses, and the size
-of an allocation unit.
+unit A or B, and each RPMB region with its size if the rpmb subcommands are
+built. Then print the capacity that no logical unit uses, and the size of an
+allocation unit.
 
 ufs create
 ~~~~~~~~~~
@@ -74,6 +77,31 @@ They fail once the device has locked that descriptor.
 
 The SCSI devices are not updated: run ``scsi scan`` after either subcommand.
 
+ufs rpmb create
+~~~~~~~~~~~~~~~
+
+Enable an RPMB region, or change the size of an enabled one. The device has
+to conform to UFS 3.0 or later.
+
+region
+    RPMB region, 1 to 3. Region 0 always exists, and has what the other
+    regions leave of the RPMB unit.
+
+size
+    size of the region in units of 128 KiB, decimal
+
+ufs rpmb remove
+~~~~~~~~~~~~~~~
+
+Disable an RPMB region. Its size goes back to region 0.
+
+region
+    RPMB region, 1 to 3
+
+ufs rpmb create and ufs rpmb remove rewrite the configuration descriptor as
+well. The device can reset the data of every RPMB region when it takes the
+new layout.
+
 Example
 -------
 
@@ -110,10 +138,27 @@ boot logical unit A, and remove it again:
     => ufs remove 1
     => scsi scan
 
+Create RPMB region 3 with one unit of 128 KiB:
+
+.. code-block::
+
+    => ufs rpmb create 3 1
+    RPMB region 3 created successfully (0.12 MB)
+    => ufs list
+    LUN  | Size (MB) | Attributes
+    -----------------------------
+    00   |      256  |
+    RPMB |     15.87 | Region 0
+    RPMB |      0.12 | Region 3
+    -----------------------------
+    UFS unused size (exclude RPMB): 60792 MB
+    Allocation unit: 4 MiB
+
 Configuration
 -------------
 
-The ufs command is only available if CONFIG_CMD_UFS=y.
+The ufs command is only available if CONFIG_CMD_UFS=y, and its rpmb
+subcommands if CONFIG_CMD_UFS_RPMB=y.
 
 Return value
 ------------
diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
index f174ca0841d..03a258c3f6c 100644
--- a/drivers/ufs/Kconfig
+++ b/drivers/ufs/Kconfig
@@ -92,10 +92,18 @@ config UFS_TI_J721E
 	  This selects the glue layer driver for Cadence controller
 	  present on TI's J721E devices.
 
+config UFS_RPMB
+	bool
+	select BLAKE2
+	help
+	  RPMB (Replay Protected Memory Block) support for UFS devices: the
+	  transport of RPMB frames over SCSI SECURITY PROTOCOL IN/OUT, and
+	  the configuration of the RPMB regions.
+
 config SUPPORT_UFS_RPMB
 	bool "Enable UFS RPMB (Replay Protected Memory Block) support"
 	depends on UFS && OPTEE && !SUPPORT_EMMC_RPMB
-	select BLAKE2
+	select UFS_RPMB
 	help
 	  Route OP-TEE RPMB requests to the UFS RPMB Well-Known LUN using
 	  SCSI SECURITY PROTOCOL IN/OUT commands. Required for OP-TEE secure
diff --git a/drivers/ufs/Makefile b/drivers/ufs/Makefile
index d60440ca119..91d7b834af2 100644
--- a/drivers/ufs/Makefile
+++ b/drivers/ufs/Makefile
@@ -13,4 +13,4 @@ obj-$(CONFIG_UFS_RENESAS) += ufs-renesas.o
 obj-$(CONFIG_UFS_RENESAS_GEN5) += ufs-renesas-rcar-gen5.o
 obj-$(CONFIG_UFS_ROCKCHIP) += ufs-rockchip.o
 obj-$(CONFIG_UFS_TI_J721E) += ti-j721e-ufs.o
-obj-$(CONFIG_SUPPORT_UFS_RPMB) += ufs-rpmb.o
+obj-$(CONFIG_UFS_RPMB) += ufs-rpmb.o
diff --git a/drivers/ufs/ufs-rpmb.c b/drivers/ufs/ufs-rpmb.c
index d9d35a06439..9543e66e315 100644
--- a/drivers/ufs/ufs-rpmb.c
+++ b/drivers/ufs/ufs-rpmb.c
@@ -8,6 +8,8 @@
 #include <vsprintf.h>
 #include <asm/cache.h>
 #include <asm/unaligned.h>
+#include <dm/device_compat.h>
+#include <linux/bitops.h>
 #include <linux/errno.h>
 #include <linux/string.h>
 #include <u-boot/blake2.h>
@@ -41,6 +43,9 @@
 #define UFS_RPMB_LEGACY_SPEC_VER		0x0220
 #define UFS_RPMB_REGION_UNIT_SHIFT		17
 
+#define CONF_DESC_RPMB_REGION_EN		0x0C
+#define CONF_DESC_RPMB_REGION1_SIZE		0x0D
+
 static u8 ufs_rpmb_sense_key(const struct scsi_cmd *pccb)
 {
 	const u8 *sense = pccb->sense_buf;
@@ -365,3 +370,133 @@ int ufs_rpmb_get_region_info(struct udevice *scsi_dev, unsigned int region,
 
 	return 1;
 }
+
+static int ufs_rpmb_get_region_sizes(struct ufs_hba *hba, u16 *spec_ver,
+				     u8 sizes[UFS_RPMB_NUM_REGIONS])
+{
+	u8 dev_desc[QUERY_DESC_DEVICE_DEF_SIZE] = { };
+	int ret;
+
+	ret = ufshcd_read_desc_param(hba, QUERY_DESC_IDN_DEVICE, 0, 0,
+				     dev_desc, sizeof(dev_desc));
+	if (ret)
+		return ufs_query_errno(ret);
+
+	*spec_ver = get_unaligned_be16(dev_desc + DEVICE_DESC_PARAM_SPEC_VER);
+
+	ret = ufs_rpmb_read_region_sizes(hba, *spec_ver, sizes);
+
+	return ufs_query_errno(ret);
+}
+
+/* A region size is in units of 128 KiB: give it in hundredths of a MB */
+static unsigned int ufs_rpmb_size_mb100(unsigned int size)
+{
+	return (size << (UFS_RPMB_REGION_UNIT_SHIFT - 10)) * 100 / 1024;
+}
+
+int ufs_rpmb_list_regions(struct ufs_hba *hba)
+{
+	u8 sizes[UFS_RPMB_NUM_REGIONS];
+	unsigned int region, mb;
+	u16 spec_ver;
+	int ret;
+
+	ret = ufs_rpmb_get_region_sizes(hba, &spec_ver, sizes);
+	if (ret)
+		return ret;
+
+	for (region = 0; region < UFS_RPMB_NUM_REGIONS; region++) {
+		/* Region 0 always exists */
+		if (region && !sizes[region])
+			continue;
+
+		mb = ufs_rpmb_size_mb100(sizes[region]);
+		printf("RPMB | %6u.%02u | Region %u\n", mb / 100, mb % 100,
+		       region);
+	}
+
+	return 0;
+}
+
+/*
+ * Regions 1-3 are set in configuration descriptor 0. Region 0 is what they
+ * leave of the RPMB unit, so a region can grow by what region 0 has.
+ */
+static int ufs_rpmb_set_region(struct udevice *ufs_dev, unsigned int region,
+			       unsigned int size)
+{
+	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+	u8 sizes[UFS_RPMB_NUM_REGIONS];
+	u8 desc[QUERY_DESC_MAX_SIZE];
+	unsigned int room;
+	u16 spec_ver;
+	int ret;
+
+	if (!region || region >= UFS_RPMB_NUM_REGIONS || size > U8_MAX)
+		return -EINVAL;
+
+	ret = ufs_rpmb_get_region_sizes(hba, &spec_ver, sizes);
+	if (ret)
+		return ret;
+
+	/* Up to UFS 2.2 the RPMB unit is a single region */
+	if (spec_ver <= UFS_RPMB_LEGACY_SPEC_VER)
+		return -EOPNOTSUPP;
+
+	room = sizes[0] + sizes[region];
+	if (size > room) {
+		dev_err(hba->dev, "RPMB region %u: %u units asked for, %u available\n",
+			region, size, room);
+		return -ENOSPC;
+	}
+
+	ret = ufshcd_read_desc_param(hba, QUERY_DESC_IDN_CONFIGURATION, 0, 0,
+				     desc, hba->desc_size.conf_desc);
+	if (ret)
+		return ufs_query_errno(ret);
+
+	if (size)
+		desc[CONF_DESC_RPMB_REGION_EN] |= BIT(region);
+	else
+		desc[CONF_DESC_RPMB_REGION_EN] &= ~BIT(region);
+	desc[CONF_DESC_RPMB_REGION1_SIZE + region - 1] = size;
+
+	ret = ufshcd_write_desc(hba, QUERY_DESC_IDN_CONFIGURATION, 0, desc,
+				hba->desc_size.conf_desc);
+
+	return ufs_query_errno(ret);
+}
+
+int ufs_rpmb_create_region(struct udevice *ufs_dev, unsigned int region,
+			   unsigned int size)
+{
+	unsigned int mb;
+	int ret;
+
+	if (!size)
+		return -EINVAL;
+
+	ret = ufs_rpmb_set_region(ufs_dev, region, size);
+	if (ret)
+		return ret;
+
+	mb = ufs_rpmb_size_mb100(size);
+	printf("RPMB region %u created successfully (%u.%02u MB)\n", region,
+	       mb / 100, mb % 100);
+
+	return 0;
+}
+
+int ufs_rpmb_remove_region(struct udevice *ufs_dev, unsigned int region)
+{
+	int ret;
+
+	ret = ufs_rpmb_set_region(ufs_dev, region, 0);
+	if (ret)
+		return ret;
+
+	printf("RPMB region %u removed successfully\n", region);
+
+	return 0;
+}
diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 65f3ee3acb9..fc5db48f3f7 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -1534,8 +1534,8 @@ out:
  *
  * A descriptor can only be written whole.
  */
-static int ufshcd_write_desc(struct ufs_hba *hba, enum desc_idn desc_id,
-			     int desc_index, u8 *buf, int size)
+int ufshcd_write_desc(struct ufs_hba *hba, enum desc_idn desc_id,
+		      int desc_index, u8 *buf, int size)
 {
 	int ret;
 
@@ -2254,6 +2254,12 @@ int ufs_list_lus(struct udevice *ufs_dev)
 		unused -= min(unused, size);
 	}
 
+	if (IS_ENABLED(CONFIG_UFS_RPMB)) {
+		ret = ufs_rpmb_list_regions(hba);
+		if (ret)
+			return ret;
+	}
+
 	printf("-----------------------------\n");
 	printf("UFS unused size (exclude RPMB): %llu MB\n", unused >> 20);
 	printf("Allocation unit: ");
diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
index 698a7f38871..9d421f65e79 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -886,6 +886,11 @@ int ufshcd_read_desc_param(struct ufs_hba *hba, enum desc_idn desc_id,
 			   int desc_index, u8 param_offset, u8 *param_read_buf,
 			   u8 param_size);
 
+int ufshcd_write_desc(struct ufs_hba *hba, enum desc_idn desc_id,
+		      int desc_index, u8 *buf, int size);
+
+int ufs_rpmb_list_regions(struct ufs_hba *hba);
+
 /* The query functions return an errno or the response code of the device */
 static inline int ufs_query_errno(int ret)
 {
diff --git a/include/ufs.h b/include/ufs.h
index 132a1d44932..5493c181e92 100644
--- a/include/ufs.h
+++ b/include/ufs.h
@@ -26,8 +26,8 @@ int ufs_probe_dev(int index);
  * @ufs_dev: UFS device, probed
  *
  * Prints each enabled logical unit with its size and whether it is boot
- * logical unit A or B, then the capacity that no logical unit uses and the
- * size of an allocation unit.
+ * logical unit A or B, then the RPMB regions if RPMB support is built, the
+ * capacity that no logical unit uses and the size of an allocation unit.
  *
  * Return: 0 if OK, -ve on error
  */
@@ -77,4 +77,33 @@ int ufs_rpmb_route_frames(struct udevice *scsi_dev, unsigned int region,
 int ufs_rpmb_get_region_info(struct udevice *scsi_dev, unsigned int region,
 			     u8 *size_mult, u8 *rel_wr, u8 *cid);
 
+/**
+ * ufs_rpmb_create_region() - create or resize an RPMB region of a UFS device
+ *
+ * @ufs_dev: UFS device, probed
+ * @region: RPMB region, 1 to 3. Region 0 always exists and has what the
+ *	    other regions leave of the RPMB unit
+ * @size: size in units of 128 KiB
+ *
+ * Enables the region by rewriting the configuration descriptor. Needs a
+ * device of UFS 3.0 or later.
+ *
+ * Return: 0 if OK, -ve on error
+ */
+int ufs_rpmb_create_region(struct udevice *ufs_dev, unsigned int region,
+			   unsigned int size);
+
+/**
+ * ufs_rpmb_remove_region() - remove an RPMB region of a UFS device
+ *
+ * @ufs_dev: UFS device, probed
+ * @region: RPMB region, 1 to 3
+ *
+ * Disables the region by rewriting the configuration descriptor. Its size
+ * goes back to region 0.
+ *
+ * Return: 0 if OK, -ve on error
+ */
+int ufs_rpmb_remove_region(struct udevice *ufs_dev, unsigned int region);
+
 #endif
-- 
2.43.0

