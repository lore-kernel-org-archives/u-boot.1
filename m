Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8441E606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 11:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jCHfZrGe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B23260674;
	Sat, 19 Dec 2026 11:16:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id adzrwVSRl_mI; Sat, 19 Dec 2026 11:16:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1D3CA60661
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797678974;
	b=GkdPy1Ry0bn/4FF9o97KE6rsFH/j7jm2BONawmlcM7RFQ7gXAfTLDDyDRwcMfXWBCmRE
	 Wt8mx7vqo7WFdJoqFLf5zxzhCfag9VNVb/mwrLATVAezBgixUdKdsFV6I6XcbzbpK+TYx
	 9PYlwqmfFmqFmQvoRUGPIkQHPW5QF1yNZukSAVpUJDnuciDmwys4eKt/9Q7+DAMDSiJW7
	 JItFqThP7iEjLxp2qAwEiYVtD5zRiMAvuFBzEktw320h4rUuytJ1usXojCGFC0MgEByrg
	 R3SxXOSn0Xo2RQLA7eBIJgus+5rpn3Hz6gZj/HGfUJQMhEPHL5frfaB/4QPmQSpggzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678974;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=0kHIF2lMVbCSh6h2rNfZFRmsTadQ8fSaE2ytrSSX/Ac=;
	b=g2wkF/WaiarY7q5EfEG5WNgAO4Mas71WTsBnUnaXk9sin1tVj1LLRiKxQRshquIVWzCo
	 XP4zEyEqIfBrqY5DTV/v7EGXe40uNrvArL4FYcmNFRU4I5G/uvHHLBgxrF+01osws2sG2
	 G0PpUMvgTWYQ+ngPPSyRs2t3NHsvbHVeDQXhb7BUrVprhU6IwGcBgEi3Nqw5f8qf5A50g
	 sFUbdNm3Ll3g7M6xh7KpTkPjXJKATndxqdm7D07k1wtUSiL/Ra0dHEk8iFXJPR6z5I4Rt
	 41qTgP72X1CAczvaj9HSzflvoEcj6W71AVvUcxw+EgMUYZb5UrlTn2lf60BVmPn5rOA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797678974;
	bh=0kHIF2lMVbCSh6h2rNfZFRmsTadQ8fSaE2ytrSSX/Ac=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jCHfZrGeS2M8UOpat7ZzvoWe6nvfef10ItMUXNNU2FD4KKNaMU37dYUc/ATF5KtiL
	 Q7xUiesAfDBPbrHNqs+q9qBANgeoTZHxLu1NT0H0xJUfCySGv7OIsVC/Fhbd189Evd
	 f/Xce2VN/DojFEUkzH6wjdaNSyTY/zw5lZRk+/gC3+UafOUkZhSa65A5D+ZiAwAns/
	 MbDz4JRYSros8Vx775pDx4GQyTx5SiOt/OUyO/ogZ34GAw/7FANaeKdrA/jyn/Sgwd
	 MkjxyZ8IsknOA2VLMJPvmvTG9ZfD/m6+myJs9JqC+GgDY2te1h5jmh8FmFiakexboV
	 m1C+mktIuQpNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D3CA60661;
	Sat, 19 Dec 2026 11:16:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A1BB12A8
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:16:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 935198224C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:16:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r0JrqLenm2wR for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 11:16:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F42008116E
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
 by smtp1.osuosl.org (Postfix) with ESMTPS id F42008116E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:16:07 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0760.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:18::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Sat, 19 Dec
 2026 11:15:57 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 11:15:57 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, jorge.ramirez@oss.qualcomm.com, ccaione@baylibre.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 0/3] ufs: RPMB, write protection and the ufs subcommands
Date: Sat, 19 Dec 2026 19:15:40 +0800
Message-ID: <20261219111543.385744-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0019.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::22) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0760:EE_
X-MS-Office365-Filtering-Correlation-Id: a8f8ed93-4b2c-4497-e6b7-08df5dc17440
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|52116014|376014|1800799024|366016|6133799003|261022075727099003|261021123027099003|261021121427099003|18002099003|5023799004|3023799007|261026121527099003|56012099006|261009223027099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: H8HpcDWp8ObMlQOj/l/S7xJLALMCP6ycBs9i0sTdkHzNmpyEZPXI7mHOJ20WMVliwf7ytxwM/KsuPLymoJEQkZD7xgRCfTw6MW4/XNFj+eCra7lJHdByoDLEuDe3RVdLOFnebvPBEJfS5cciAYMgyaauqmQ2DFG6+wHOPV72A5aKSSzt06T+DNjYhvxDw2y6aie0dz9ako+eVSMVsxW1kUNuFEEUT19ATTGTaDkeTZUWnGiseVaMDvPp8QmfklPLSqBVBzc8kZNQgmzpAfrSqxM2lMYSjdiJ3pm51myOkeIcsnzLOm4qjVZ2Ak8+BAK0RK3fQB9lRwf5nQteHuAf+Mcqy0Bwkax845OIvh91appuwBMIPCpm7e9IaPwar/O1ZIabG87NnYgxwSTfl5hO24eLv0KEDr7CTGI7UMwC647KPWwKKdoJgjWdreig5fG3TkwageNIW7NFhBb8rU109zz2eqsThNoRImVwbiwoA9NZ9pH/EEPQkt7KXM6d+/zLsIFhfK8NzzI0+ZXFvNiMIEF16f/0CBaaLFtDX0jIeWX/UX1t7mSb6UnTYMpYNjoH
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(52116014)(376014)(1800799024)(366016)(6133799003)(261022075727099003)(261021123027099003)(261021121427099003)(18002099003)(5023799004)(3023799007)(261026121527099003)(56012099006)(261009223027099003)(261102123227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1b1lcGEWy9oQ1xEYUvj1TDUgs8gi2ubHsFiWP+maO4pxH6SiGwO0uSuU/OpQ?=
 =?us-ascii?Q?Pb0vXgefmyslqtIoEBxTVFEjf6Ysijo7wNVVBh+SIAZGCI0lB/+oqZCuKtI+?=
 =?us-ascii?Q?SziZItaEp+nuafbkMSB9KUXimXeLw1ZrkSAPjGN0YQ/QZQwoxri3uwSCpt8b?=
 =?us-ascii?Q?KYGOeZFmUJV9/fAkAAADZnkNZP8jse1YVfQ8FCG+XtL0qoWuAKhb7tumYhfi?=
 =?us-ascii?Q?QPUi5qxRp06Ps/ToDFQnc/k0iNahCMXbZY4RA3qNyosB5Q1LGjN2Sy1LCEKH?=
 =?us-ascii?Q?tXoeIDVAkJQ6HgP+1tDntdcn91qPhZkWfCmNE+FyTN3S5dhkxUGnNeAWjF9a?=
 =?us-ascii?Q?Fvn/BCfEU3GUxdTzIaCaOikN5KM/rP873QjlEzeynrXgWzfTBug1oImkSLRg?=
 =?us-ascii?Q?zPckkxXGjcwAORcRf55wmqkz41qH8jvkT7vqzgeTClBcFLSUHJkwYcPZFveG?=
 =?us-ascii?Q?ziIkPMXgetjRIzEwAV3mzL9YKCbXed8TbCFnKO8ki2ZbQFrJQzVnFmAFQ13P?=
 =?us-ascii?Q?fDNVkTp1M18biN3fsI3ZscjcFuOUHcWtzCJnosVp4oauxz++70QWVHCQsbNT?=
 =?us-ascii?Q?EJJDkHP71boGQmt2Ir6SwwNWri9wDM9CEYy/kfzpvSkhE48qvQ882KZ0z+qK?=
 =?us-ascii?Q?GbgJSnkt9GLf2v0azJRxHvaftpAa7s8Ph6EtNhwnUZg+07/YYnsKh8KgQJ7Q?=
 =?us-ascii?Q?G7UCmS9MYvAXEkuidwjZLDCx61tpzI2qQvlX2Qkxak60WfxKpd2/+/VN4ndF?=
 =?us-ascii?Q?FCvKEzp9QMquQ47sQ+GP2b7fKm9IECWSjJaoQ7XkVvEiL2pB2YTSZx3sXTKw?=
 =?us-ascii?Q?Vg9Jt9AEUTJlh3bTVGXwgzJ9Z2shXTg19V+A4XcYWVqP4L8okpBqBpAkoGbn?=
 =?us-ascii?Q?naGGroDu6FPdi0xcegsPsDFllwnoD6lY6W3aNv5aBM7GDR5/J/8VcTbdV833?=
 =?us-ascii?Q?oRgGNPCA2F+hOxCvYaRZczpWTZ1GlM3bRvpbwQK028h2adpO33hZ1pynst1I?=
 =?us-ascii?Q?3Xr26Ik4GaH6pHOWyDsPzlSI6vm5IGWuvfd9QL4olZsEP0n1AzRH25CFVgq2?=
 =?us-ascii?Q?rNsOLZnYULyqMGfyScI1LYE82mOFBp56JJeJKDHdKMbRw7QgzBMvpNqXEJej?=
 =?us-ascii?Q?0gUinxTmuuAkK90Jqebntp/jv7Zof3r5aUMelO5NKZVxzl7x3BViHTowOeFl?=
 =?us-ascii?Q?7gAxlQ9EozvfgMWr79GoFozkucsdxMNptAAGgH18iuWNd23Nh9jhEBJ7gVvf?=
 =?us-ascii?Q?m6nDd02rJHWZTSgA11LIfIPklYcmFZQhJXQlyW0Vj9x8EC+RTVQAlCSYhsbR?=
 =?us-ascii?Q?W2wR8imI24M8K2qoSEpHIz6o7fU2TOXR1K+5bjkn2EMFjHzJYwwipdSBp+Ox?=
 =?us-ascii?Q?yPyzG+3gSl+DKlQTFZYRIVsNxvWOvs6UPqfG/V+uDmVPBg8HtLHA/xTOMIBY?=
 =?us-ascii?Q?vq5uQzmCVXVU7onrOxroxPAOOuXo9C6o4uiYtjWYVO46TPVaLg5EK39sQE1L?=
 =?us-ascii?Q?oG0Fox5EBHVuv1HR8KVZUOtjJwZyhyIDJV9Eo4i/GnOoRgZBUN2UYH+HVRpv?=
 =?us-ascii?Q?s7yXG+TmCCHgggkvQ+TkJvDUH6NEPCgxwmooomLkwUoMHHtNCfSo8tZE/jTp?=
 =?us-ascii?Q?aLYo7COnUXRWlALE7LYPpcw0NSYDxoVMn4wVDRhENWG7QOQWAyv6ghn0Khp+?=
 =?us-ascii?Q?WB9TrCRurFTU4cXMtKa8RRxYPplmBUXSXaay/+FAJmzTAtHsu9OqbgrWYe8L?=
 =?us-ascii?Q?bd/qOtShZCXyAjpYwMHHIikgMJVfYVA=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a8f8ed93-4b2c-4497-e6b7-08df5dc17440
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 11:15:57.3579 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kaMehXwPnckgq4kXfqTvbnFx6Rf6zEz1uiCizymAti6T3OkdqSlFQCPaXQzk6pGy4Sc4z3GEKPMHWsx197Ym/7wcYKKP3Cv9el+Wjy9J0Ms=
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add "ufs rpmb" and "ufs wp", so that a board without OP-TEE can use
the RPMB regions of its UFS device and write protect its logical
units. They use the RPMB transport of ufs-rpmb.c.

Depends on v2 of "ufs: Descriptor writes and logical unit
configuration":
https://lore.kernel.org/u-boot/20261219110611.384904-1-joshua.yeong@starfivetech.com/

Tested on a UFS 3.1 device, except key programming and a successful
"ufs wp": its RPMB region 0 has no key, and a key cannot be removed.

Changes in v2:
- Use the RPMB transport of ufs-rpmb.c and drop what duplicated it.
- Add each subcommand with the functions it uses (Neil). The logical
  unit subcommands moved to the series above.
- Read nothing at probe.
- Add CMD_UFS_RPMB.
- Fix the bugs listed in each patch.

v1: https://lore.kernel.org/u-boot/20261217185513.974253-1-joshua.yeong@starfivetech.com/

Joshua Yeong (3):
  ufs: Add RPMB region creation and removal
  ufs: Add RPMB key programming, reads and writes
  ufs: Add secure write protection

 cmd/Kconfig              |  11 +
 cmd/ufs.c                | 210 ++++++++++++++++-
 doc/usage/cmd/ufs.rst    | 141 ++++++++++-
 drivers/ufs/Kconfig      |  13 +-
 drivers/ufs/Makefile     |   2 +-
 drivers/ufs/ufs-rpmb.c   | 490 +++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufs-uclass.c |  56 ++++-
 drivers/ufs/ufs.h        |  15 ++
 include/ufs.h            | 105 ++++++++-
 9 files changed, 1026 insertions(+), 17 deletions(-)

-- 
2.43.0

