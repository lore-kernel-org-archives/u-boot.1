Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31346606B7A8
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Op9ncGJL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DC56360F99;
	Thu, 17 Dec 2026 18:55:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tooDa_OCBakq; Thu, 17 Dec 2026 18:55:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8986760FA0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533743;
	b=bxUZpBklib3Hv/gDeRWzJj3B5LPSzFNzuA2Gfh3bnmm/35aRI9HYFKcvtMqsYRK8huQd
	 SH/VZAQr4qhQxDRiccabuRRHfrOqavUHECCB8+zGtZCZpXHElc/zr+Fry92lhFzh4lij9
	 cOGDdi2/bFuiL8a/K4DPegFZdNHGHZ2zZ1Lz0B5Ym8TqP0PYbFnLT8ubaF4DZIEa/Eh8D
	 bkQE4pvPnOsf2wcaoIR0FwtLbU1PjfBCAO888YZCYvaSpXO3JxGNYWsm1PzgOA9+k4TWn
	 lB5M6wAWCBbg+XYWsTngQ8HsewHnWtr2/jXWowjf/3zdyFVJwRvl0SEf16bd1XHbzRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533743;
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
	bh=Em6jJDw/yhrAihhr2kYtEB9hb7zc3NNEGmr4uLMc69Q=;
	b=AQ85RCBZ96bHyMMl2nuPUFTx1pfm6Z+ipK3gqgxThn9vsSA0VMPVwERA50mY675rOl99
	 w0k+8NDDtRCJyCpKX3nSfT7ZcoJKVdOX2DHWB0KdllJp8qGwTdNXFfWahhHOeG+hEAihI
	 O+cmG6By6X3Ypi13Lwkl4g0uaFh7IaNhEtScAWaMmNTrsmiMFI8K+eQnQSSseMFQaNyiR
	 mB7PHspUcbyzDt7FDT8uWB93g9V05y3klpvVIrXQX7QfOXyZTxYaZayQLahutJSOHNrzm
	 6aNyHLN0/KeI1teUaCWoxsBPBbLNpPUu9y6xP1vYcxPwIeAs3vXCvDB61wW/xav+tWQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533743;
	bh=Em6jJDw/yhrAihhr2kYtEB9hb7zc3NNEGmr4uLMc69Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Op9ncGJLRim2oJVyN44jmfF6aKOv0eRiKUem0QBBBD1vm7/0lQgcD0akBusFWHdpZ
	 GutvDgUTLLX4z9pHqRIVrTnsCd42G7l1xD/GnEEYo+29j9Z7LiuRTIbbcb1GkRERn0
	 bV6VPspyakjOFkuNry1RlQ5t4uyrZewxHmUDfyHiUo60sMibmHIaK6owN2nK9ynVI0
	 ilfaAvf85UxssS2mN2vCi1Zgk4Mf2xSllp9yK/UHGXPRJUJHi7fC4KarNDoP/rwwuB
	 KqmKaDivGOTgbc9fErD3p5KnfDkldEUUd4t0ZbXmNN0RjTXnnfZn9ccdr4hliIrKmO
	 VRm4bMQVP5Z6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8986760FA0;
	Thu, 17 Dec 2026 18:55:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 68DF1C6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 65EBF82231
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pq0R09gsBaZj for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:55:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E5FCD82234
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::705"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::705;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20705.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::705])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E5FCD82234
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:38 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0485.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 18:55:30 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 18:55:30 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 2/3] ufs: Add logical unit write protection
Date: Fri, 18 Dec 2026 02:55:12 +0800
Message-ID: <20261217185513.974253-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217185513.974253-1-joshua.yeong@starfivetech.com>
References: <20261217185513.974253-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0026.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::21) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0485:EE_
X-MS-Office365-Filtering-Correlation-Id: b5606dc4-2901-40be-8eac-08df5c6f525e
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|22082099003|18002099003|38350700014|10067099003|261026140227099003|56012099006|261028144727099003|261026130827099003|261026121527099003|261026135527099003|261102123227099003|261022115727099003|261021130227099003|261022075727099003|261021135927099003|261022105027099003|261022113327099003|261021121427099003|261021133027099003|6133799003|261009223027099003|261021123027099003|3023799007;
X-Microsoft-Antispam-Message-Info: 4HQavK/G/LF0P7DisbA4HoPS0cVnlqT5K/r/0ldH13r3rX6055FJhZpgKCwJJIteVKDUw6D7/lFL9AHu2+DvO0YASYbCoT75pvTuluySHp8LnnvwqGvbqtA6J5ak9orGps2Hc55J7P3lgjiAlgkAZDti7P9WdeA0wEdXp1rKE0jBN0aNR39HSDOEi8D8B17Mn46gHhDTRGv/ST6ATHxAT4G5QCoPZthGsWtCqkymfzyA8wgIai2PgIaPO1icBTjPWJ6knafZt41tDCtI2Y9ShIK7D2ZhZ66mbdB+RbB7lZ7kBMo2T76+4bqffeTkrEJczoGv1eiVbpB181uqGxzrmY1PZ4wlUbEs9mPQLDBtwKsy8xDW2OTRFaXv2IPB6jEMu7iOMqDja316U513FzeM0ZXNPV8gbuIfDVgj+ArqZxFbO4NF+RFjZZlhxlZ0tSzOFnxDCXGXi6jxmxstxSBI0pzmAC0XXZI14VdS1I+vVo7lSbqJOAkTYFtRD8DYivoAOVmRR9jollSLmrafP3XME1f7PEpDoE4/Dn2N42Gpa2RKGKUYn/ZkT4DVuIxqdca0
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(261026140227099003)(56012099006)(261028144727099003)(261026130827099003)(261026121527099003)(261026135527099003)(261102123227099003)(261022115727099003)(261021130227099003)(261022075727099003)(261021135927099003)(261022105027099003)(261022113327099003)(261021121427099003)(261021133027099003)(6133799003)(261009223027099003)(261021123027099003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?h7i4frHsr3mmpruJcQe5g7nB+IWrXPe/Rx6nU9dqdHDnUMHkpa/HYO6uCpF0?=
 =?us-ascii?Q?x7C+KgUIsR7CErSELYASH5mlIFXs+SQrtmdbPXo2tIlEs4RaqUMSWOSprsgx?=
 =?us-ascii?Q?0TAQ9iSDURKi1D+kOIHg6C81No0JjW6INBy3SV8oKRo9X663CJf7WhsdvNA+?=
 =?us-ascii?Q?St6H0h4RPohjUTFfLP6Kr3oVU+G5SGiD8XPXEcdrRrNe2wh9Df4FJ0woBq2s?=
 =?us-ascii?Q?HiCvZusC1N/ZM87ggEqi2TwivYXyknZX/nFO5sJtBn34o3NBJYlp9wM9ri3j?=
 =?us-ascii?Q?/KQ6qdg/G3gyyhH4SvBLbKEErzpjjVqyQYZsQI6F+ysEVI47hq/V/8KzAizB?=
 =?us-ascii?Q?z4JTp95bzAn3N/vbvPonbhw9e/G8H1KTfk3ChonSP9MekXt1rmM140yyBVRC?=
 =?us-ascii?Q?VsEq5D/dKRsM6nyvzGs0jafCfLcPkBOrOJKXJbED+kOEGHZ9aeYc4dt5sLnA?=
 =?us-ascii?Q?mC1CDTYwXB6w1JrLiBzEWHgs8Ty74++vKrZIDGCX7VCdqxoZvTorua/KG33V?=
 =?us-ascii?Q?b3GnARUpLN77s68o27V+uNLu0j41dei1gPyihAjVF/8rZAsGRev6cc/1L3At?=
 =?us-ascii?Q?mvHcJT5uBt6URQW5s6uEk0dT49kDExE6g54Pf7p5ChuhIasl0PF53i60RKyU?=
 =?us-ascii?Q?xS+F5AcnpvPG6W3Gf0gOfiRWCJ+QsjhdvIiOU/2nrokpfm/q4/lGojdJmpiX?=
 =?us-ascii?Q?kcGCMhy/brVwQcQMrbsgW9j1KP3PZGAKswJ03BEdhWKZ5TvfEjH/Q+7jG45P?=
 =?us-ascii?Q?vUXZ1G4ZSKY+ohf11N2K3nN8hOb4+9ylTNiyTzh9a6/Q06T36+wEM7njOz6P?=
 =?us-ascii?Q?ZYmPLhOP1wNiHLTzhC3ainLTxGD0kpXLWMOMrz8ao6iCm/isqiuR9rHVCuZL?=
 =?us-ascii?Q?a7UCdhBOFl57SmhAxCSF2IryI/lsB1Eyfkdm1E54P8lb0D99asYMDxKVVwha?=
 =?us-ascii?Q?m4ZaL033Nzgvy4tje9v677I5+FitxaMp1eNQzfALzjCthxKUyFLi1D4Y8X29?=
 =?us-ascii?Q?L4jODhgUKTue4jktcZqiU8FtVP7iO6OYFx9GAK1OPULcRAwUFz5XwEkbvsax?=
 =?us-ascii?Q?trMsFBlfdAAk8xw0P2EJjn1TwKoh/aW/ZZrCzmXC0/cWiiu74MdJ8mJQB3kK?=
 =?us-ascii?Q?lirCwWpPnVSeL1o8aU3Wt43RTp+HmLZwvrs/rVKxWePOyYFWVnspXjv2MTOq?=
 =?us-ascii?Q?WORjhbzdEIWVcfhqIECGxDl1eAGQqaAqzK0zmL1FtsgSO7rjnOOvlbDtCVgv?=
 =?us-ascii?Q?Rvtj1KrKX7lbr3V/hDxJZKlerosCeDzTIftT9KhWfijG7iWiYHJZLIbgBVCf?=
 =?us-ascii?Q?jgfuEiufimErDiccXX2ZqZ2G8OK28pC49FDXtDPFlEngVxIbdz5hfe475cxM?=
 =?us-ascii?Q?q2i3MVwzVLuqWFPchVZf8XXVUtgWVlIht9bAq7hHJV7lUInQN6CM1es4NSMe?=
 =?us-ascii?Q?yz5CDQmIfYjye1iokWLvV7N869CAtc42okux46H+3ijYjbE6i3mzc4ONXPp0?=
 =?us-ascii?Q?MemXCzGr/MpRtpdC5zdtvCIk+HI+3TbtOWe693D9PhdScWxU3B1oaSCZfkJ0?=
 =?us-ascii?Q?B//p3MQiplSOztJitMw983o7lFbw7q9L1iVzWMWFLs20iU1nRB8xgODKoVRr?=
 =?us-ascii?Q?j+VZQFMv+dTkRT7AcJhEEeqi8FBgY4HeFFofgasGoiWHjeq5l0SOtDQwXKVy?=
 =?us-ascii?Q?JkpLsRgV0SuO8B/sIWsW9FTDcWtZ/NOCZvYhC88y5hA2KlHsjeLhASOp3ZBP?=
 =?us-ascii?Q?RRrTisIqvnzK49Ri4TxD/M54WLvXZtw=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b5606dc4-2901-40be-8eac-08df5c6f525e
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:55:30.4510 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ke59WqgWeNsXle2HiPTYQVe9akNc+xRw8rzUt9LJ686n/hX0HKmDLyE0R7LMno0PBlABMI6tUoSxyYbQ8/GGZVj6kALgB4TTvg62432A1ME=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0485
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A UFS logical unit is write protected either through bLUWriteProtect
in its unit descriptor (power-on or permanent), or through the secure
write protect configuration block, which is written over RPMB and
authenticated with the RPMB key.

Add ufs_write_protect(), which sets or clears the secure write
protection of a logical unit with one of three types: NV (kept across
a power cycle), P (cleared by a power cycle) or NV-AWP (set again by a
power cycle). It reads the write counter of RPMB region 0, then writes
the unit's configuration block signed with the key.

Probe now also reads fPowerOnWPEn, and fails if it cannot.
ufs_list_lus() shows each unit's protection: power-on protection when
bLUWriteProtect is 1 and fPowerOnWPEn is set, permanent protection
when it is 2, and otherwise the secure write protection read back
over RPMB.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/ufs/ufs-uclass.c | 160 ++++++++++++++++++++++++++++++++++++++-
 drivers/ufs/ufs.h        |  24 ++++++
 include/ufs.h            |  16 ++++
 3 files changed, 199 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 0a5ac9f4f13..d686219b317 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -1889,6 +1889,77 @@ static void ufs_rpmb_hmac(u8 *key, u8 *buff, int len, u8 *output)
 	sha256_finish(&ctx, output);
 }
 
+static int ufs_rpmb_read_lun_write_protect(struct udevice *scsi_dev, u32 lun,
+					   struct ufs_rpmb_frame *rpmb_frame)
+{
+	int ret = 0;
+	struct scsi_cmd *pccb;
+
+	pccb = kmalloc(sizeof(*pccb), GFP_KERNEL);
+	if (!pccb)
+		return -ENOMEM;
+	memset((uint8_t *)pccb, 0, sizeof(*pccb));
+
+	rpmb_frame->data[0] = lun;
+	rpmb_frame->address = cpu_to_be16(0);
+	rpmb_frame->block_count = cpu_to_be16(1);
+	rpmb_frame->request_response = cpu_to_be16(RPMB_REQ_TYPE_SEC_WP_BLK_CFG_READ);
+	rpmb_frame->write_counter = 0;
+	memset(rpmb_frame->mac_key, 0, 32);
+
+	ufs_rpmb_prepare_security_out(pccb, 0, rpmb_frame, 1);
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+	if (ret)
+		goto out;
+
+	ufs_rpmb_prepare_security_in(pccb, 0, rpmb_frame);
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+out:
+	kfree(pccb);
+	return (ret) ? ret : be16_to_cpu(rpmb_frame->result);
+}
+
+static int ufs_rpmb_config_lun_write_protect(struct udevice *scsi_dev, u32 lun,
+					     bool wpf, u8 wpt, u8 *key_addr,
+					     struct ufs_rpmb_frame *rpmb_frame)
+{
+	int ret = 0;
+	u8 ret_hmac[32];
+	struct scsi_cmd *pccb;
+
+	pccb = kmalloc(sizeof(*pccb), GFP_KERNEL);
+	if (!pccb)
+		return -ENOMEM;
+	memset((uint8_t *)pccb, 0, sizeof(*pccb));
+
+	rpmb_frame->data[0] = lun;
+	rpmb_frame->data[1] = 16;
+	rpmb_frame->data[16] = (wpf & 0x1) | ((wpt & 0x3) << 1);
+	rpmb_frame->address = cpu_to_be16(0);
+	rpmb_frame->block_count = cpu_to_be16(1);
+	rpmb_frame->request_response = cpu_to_be16(RPMB_REQ_TYPE_SEC_WP_BLK_CFG_WRITE);
+
+	ufs_rpmb_hmac(key_addr, rpmb_frame->data, UFS_RPMB_HMAC_DATA_LEN, ret_hmac);
+	memcpy(rpmb_frame->mac_key, ret_hmac, 32);
+
+	ufs_rpmb_prepare_security_out(pccb, 0, rpmb_frame, 1);
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+	if (ret)
+		goto out;
+
+	memset(rpmb_frame, 0, 512);
+	rpmb_frame->request_response = cpu_to_be16(RPMB_REQ_TYPE_RESULT_READ);
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+	if (ret)
+		goto out;
+
+	ufs_rpmb_prepare_security_in(pccb, 0, rpmb_frame);
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+out:
+	kfree(pccb);
+	return (ret) ? ret : be16_to_cpu(rpmb_frame->result);
+}
+
 static int ufs_rpmb_blk_read(struct udevice *scsi_dev, u8 region,
 			     struct ufs_rpmb_frame *rpmb_frame,
 			     u16 lba, u16 blkcnt)
@@ -2481,6 +2552,18 @@ static int ufshcd_complete_dev_init(struct ufs_hba *hba)
 			"%s fDeviceInit was not cleared by the device\n",
 			__func__);
 
+	bool response = 1;
+
+	err = ufshcd_query_flag(hba, UPIU_QUERY_OPCODE_READ_FLAG,
+				QUERY_FLAG_IDN_PWR_ON_WPE, &response);
+	if (err) {
+		dev_err(hba->dev,
+			"%s reading fPowerOnWPEn flag failed with error %d\n",
+			__func__, err);
+		goto out;
+	}
+	hba->power_on_wp_en = response;
+
 out:
 	return err;
 }
@@ -2502,13 +2585,25 @@ void ufs_list_lus(struct udevice *ufs_dev)
 	u8 idx;
 	size_t buff_len;
 	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+	struct ufs_rpmb_frame *frame_buffer;
+	struct udevice *scsi_dev;
 	u64 unused_size_mb;
 
+	device_find_first_child(ufs_dev, &scsi_dev);
+	if (!scsi_dev)
+		return;
+
+	frame_buffer = kmalloc(sizeof(*frame_buffer), GFP_KERNEL);
+	if (!frame_buffer)
+		return;
+
 	buff_len = max_t(size_t, hba->desc_size.unit_desc,
 			 QUERY_DESC_MAX_SIZE + 1);
 	desc_buf = kmalloc(buff_len, GFP_KERNEL);
-	if (!desc_buf)
+	if (!desc_buf) {
+		kfree(frame_buffer);
 		return;
+	}
 
 	unused_size_mb = hba->total_raw_dev_cap / (1024 * 1024);
 
@@ -2539,6 +2634,36 @@ void ufs_list_lus(struct udevice *ufs_dev)
 							? "A" : "B");
 			}
 
+			if ((desc_buf[UNIT_DESC_LU_WRITE_PROTECT] == 1 &&
+			     hba->power_on_wp_en) ||
+			    desc_buf[UNIT_DESC_LU_WRITE_PROTECT] == 2) {
+				if (attr_len > 0)
+					attr_len += snprintf(attr_buf + attr_len,
+							sizeof(attr_buf) - attr_len, ", ");
+				attr_len += snprintf(attr_buf + attr_len, sizeof(attr_buf)
+							- attr_len, "Write Protect[%s]",
+							(desc_buf[UNIT_DESC_LU_WRITE_PROTECT] == 1)
+							? "Power ON" : "Permanent");
+			} else if (desc_buf[UNIT_DESC_LU_WRITE_PROTECT] == 0) {
+				/* Secure Write Protect */
+				memset((uint8_t *)frame_buffer, 0, sizeof(*frame_buffer));
+				if (!ufs_rpmb_read_lun_write_protect(scsi_dev, idx,
+								     frame_buffer) &&
+				    (frame_buffer->data[16] & 0x1)) {
+					u8 wpt = (frame_buffer->data[16] >> 1) & 0x3;
+
+					if (attr_len > 0)
+						attr_len += snprintf(attr_buf + attr_len,
+								     sizeof(attr_buf) - attr_len,
+								     ", ");
+					attr_len += snprintf(attr_buf + attr_len,
+							     sizeof(attr_buf) - attr_len,
+							     "Secure Write Protect[%s]",
+							     (wpt == 2) ? "NV-AWP-type" :
+							     (wpt == 1) ? "P-type" : "NV-type");
+				}
+			}
+
 			if (attr_len > 0)
 				printf("%s", attr_buf);
 
@@ -2579,6 +2704,7 @@ void ufs_list_lus(struct udevice *ufs_dev)
 	       (unsigned long long)unused_size_mb);
 
 	kfree(desc_buf);
+	kfree(frame_buffer);
 }
 
 /*
@@ -2999,6 +3125,38 @@ out:
 	return ret;
 }
 
+int ufs_write_protect(struct udevice *ufs_dev, u32 lun, bool write_en, u8 type, u8 *key_addr)
+{
+	struct ufs_rpmb_frame *frame_buffer;
+	struct udevice *scsi_dev;
+	int ret;
+
+	device_find_first_child(ufs_dev, &scsi_dev);
+	if (!scsi_dev)
+		return -ENODEV;
+
+	frame_buffer = kmalloc(sizeof(*frame_buffer), GFP_KERNEL);
+	if (!frame_buffer)
+		return -ENOMEM;
+
+	memset((uint8_t *)frame_buffer, 0, sizeof(*frame_buffer));
+	ret = ufs_rpmb_read_counter(scsi_dev, 0, frame_buffer, &frame_buffer->write_counter);
+	if (ret) {
+		dev_err(ufs_dev, "Read RPMB counter failed %d\n", ret);
+		goto out;
+	}
+
+	ret = ufs_rpmb_config_lun_write_protect(scsi_dev, lun, write_en, type, key_addr,
+						frame_buffer);
+	if (ret)
+		dev_err(ufs_dev, "Config LUN %d Write Protect failed %d\n", lun, ret);
+	else
+		printf("Config LUN %d Write Protect successfully\n", lun);
+out:
+	kfree(frame_buffer);
+	return ret;
+}
+
 static int ufs_start(struct ufs_hba *hba)
 {
 	struct ufs_dev_desc card = {0};
diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
index 0a2cac8e64f..03df60f5e1a 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -453,6 +453,27 @@ enum ufs_geometry_desc_offsets {
 	UFS_GEOMETRY_OPTIMAL_LOGICAL_BLOCK_SIZE		= 0x44
 };
 
+/* Unit descriptor parameters offsets in bytes */
+enum unit_desc_param {
+	UNIT_DESC_LENGTH			= 0x00,
+	UNIT_DESC_DESCRIPTOR_IDN		= 0x01,
+	UNIT_DESC_UNIT_INDEX			= 0x02,
+	UNIT_DESC_LU_ENABLE			= 0x03,
+	UNIT_DESC_BOOT_LUN_ID			= 0x04,
+	UNIT_DESC_LU_WRITE_PROTECT		= 0x05,
+	UNIT_DESC_LU_QUEUE_DEPTH		= 0x06,
+	UNIT_DESC_PSA_SENSITIVE			= 0x07,
+	UNIT_DESC_MEMORY_TYPE			= 0x08,
+	UNIT_DESC_DATA_RELIABILITY		= 0x09,
+	UNIT_DESC_LOGICAL_BLOCK_SIZE		= 0x0A,
+	UNIT_DESC_LOGICAL_BLOCK_COUNT		= 0x0B,
+	UNIT_DESC_ERASE_BLOCK_SIZE		= 0x13,
+	UNIT_DESC_PROVISIONING_TYPE		= 0x17,
+	UNIT_DESC_PHY_MEM_RESOURCE_COUNT	= 0x18,
+	UNIT_DESC_CONTEXT_CAPABILITIES		= 0x20,
+	UNIT_DESC_LARGE_UNIT_GRAN_M1		= 0x22,
+};
+
 /* RPMB unit descriptor parameters offsets in bytes */
 enum rpmb_unit_desc_param {
 	RPMB_DESC_LENGTH			= 0x00,
@@ -811,6 +832,9 @@ struct ufs_hba {
 	u8 rpmb_region_1_size;
 	u8 rpmb_region_2_size;
 	u8 rpmb_region_3_size;
+
+	/* Write Protection */
+	u8 power_on_wp_en;
 };
 
 /* RPMB Operation Result Response */
diff --git a/include/ufs.h b/include/ufs.h
index 4baefa6d35f..055dda1aebf 100644
--- a/include/ufs.h
+++ b/include/ufs.h
@@ -135,4 +135,20 @@ int ufs_rpmb_write(struct udevice *ufs_dev, u8 region, void *addr, u32 lba,
  */
 int ufs_write_rpmb_key(struct udevice *ufs_dev, u8 region, u8 *key_addr);
 
+/**
+ * ufs_write_protect() - Enable/Disable Write Protect on Logical Unit (LU) on a UFS device
+ *
+ * @ufs_dev: Pointer to the UFS device
+ * @lun:     Logical Unit Number to set write protect
+ * @write_en:  true to enable write protect, false to disable
+ * @type:    Write protect type (0: NV-Type, 1: P-Type, 2: NV-AWP-Type)
+ * @key_addr: Pointer to the RPMB authentication key
+ *
+ * This function enable or disable write protection to LUN on the specified
+ * UFS device with the given argument.
+ *
+ * Return: 0 on success, -ve on error
+ */
+int ufs_write_protect(struct udevice *ufs_dev, u32 lun, bool write_en, u8 type, u8 *key_addr);
+
 #endif
-- 
2.43.0

