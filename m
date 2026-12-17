Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB98606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 11:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dX42h1cO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 98C5A40FAB;
	Thu, 17 Dec 2026 11:52:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7gmPIysrglTw; Thu, 17 Dec 2026 11:52:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CB5BB40FCF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797508356;
	b=RNMBWaG5kL5RFZejjlbebVxXHUOFtlto5mKbmah3JuDVGSwjdVvwoCC1rEFRhdY9gs4j
	 LfWo9k+GcbTWi5AUeH80aiTm7NiephR2Vbrg/yBJW8ofKjLHz0MbQHxyMcyW8izYch9b9
	 V0DMHvNB7cUgikjq6sO7OL1y935NphPnCKFgus88IOABI9jyGzVqwilMDG9Ijztz/JiRn
	 e3Pz0lq+fBijJ6Q/PH5/hl9AyzSFuVePdB0MTqy/+G7BLDn1/DN5i9ZaCKT/uFEMauStB
	 93HVlqaSjRiQ20elJJUDbqPgrAZY+3O+1yiEAx4ZkFLSuUoc9hZvikmcTEQEFqUnq3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797508356;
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
	bh=vZeWXuh+peamS4toHYfiE8fvU0LI/6fBGQGrqVTtjJ4=;
	b=lt1qqo/U7ds/dMEkVzN6RMzlc/wtEwiziXIINk5gEgDill+MJW5rLgGhZbt4130+eOZx
	 UwFdxLbW4Z80RiuFriWxm4Fcmz68lg2Gp5QO+VLs+KPLD37LPxjypi8H+Yqe7H0UCiAgb
	 PFiZMnwVKP/iZ6XXd3vC3+eLcZi+pzoPR4ixJdmGsA6GegikI+F6CpBte7vXVK/Hk46u4
	 MQyP65H0Qa3432i2MtDJMh1igIfetvWVVs7+mDznc1/lP7iBo0HwvBOOey250LpHLRj2M
	 UDq1xChcFAKZk9B/6Dgy5IMymufDLCcWug+N5U0GNFqFbFR9S8U3iIHudLO6A8XML0w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797508356;
	bh=vZeWXuh+peamS4toHYfiE8fvU0LI/6fBGQGrqVTtjJ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dX42h1cO/MC63F+9fu56oaaS2imGiaKkj0AUB3jQeG9CripKXA2104i36xT2eABIT
	 G5cWHmgGYlrcjE9E1yBcdFLkDAxnI1gRSVOmpDOLmTrUOiyiR9unIHAaSjSguEE9/U
	 HXw07jgZAVIIKD68o0Bj6QV5BnzA4XpWrLyMW/bdUobXMcs2hA/fUI1jBuoOVRKVVd
	 pA0p3cTd3dekPEWNAhyoFs6dY8YZU+YM7fnkaauRuhodzJwQ43xLg/MBQXQrRno7+M
	 a6P2CLlQyzptfoy1dmIT7tgJ/nFIAlkXeTK8Xl9XHkaQj9lxWFpimnwOBsCPGgGf5f
	 z6hVgF/ny9v9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CB5BB40FCF;
	Thu, 17 Dec 2026 11:52:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 08E18D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:52:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E28D24071F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:52:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qr-PUgMIUMRG for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 11:52:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4A57840712
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::702"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::702;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on20702.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::702])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4A57840712
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:52:29 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0581.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:13::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 11:52:16 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 11:52:16 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, jerome.forissier@arm.com, Frank.Sae@motor-comm.com,
 pro@denx.de, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 3/3] net: phy: motorcomm: Fail the status parse on an
 unknown YT8531 speed
Date: Thu, 17 Dec 2026 19:51:43 +0800
Message-ID: <20261217115145.398841-4-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217115145.398841-1-joshua.yeong@starfivetech.com>
References: <20261217115145.398841-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0015.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::24) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0581:EE_
X-MS-Office365-Filtering-Correlation-Id: fed5b9ed-0f2b-4f25-1944-08df5c343298
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|52116014|376014|1800799024|23010399003|56012099006|18002099003|22082099003|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261009223027099003|38350700014|261022105027099003|10067099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: /bqx/vzfSuKTXp5l852VDEDWl4OBb8HBoa23EaflaZvaWjihrVBuwiv4BiTf7YOoJYBmAyYaQSP6AzNMwQgfyoc/AygbTCPmyKLH5aIYUiJ9aVyi78IJQpdKuY+451tw5JhXbqYk2atOGYtmo2i02d3yOMBjBekhLhH4G7BPJzBd3KlrHYgGxElYUqG18ryUubi4hn3aD4z8WRU2YNm27WBRLncEuVx2XzbqX64PydRYVO1Bby4HHXBrHt7hVMhvYJt3Auj/Z89t2Ry2tEwOgJBFXkZl6uFEk37kU7HUt1GKLqWQ0BLUvZMu3w2n/9GIoHfNHH5vbrtjA7PmF0dZDtLD8yiP+z6rrz728SmeU7h5MIQJYi8/zsJVHcdbnN+lxhWUfD5UP/TF+CoPPC/3Hxp2Eme5pRy3kSR5QKBSD8TqSbq2KlHs890Bnb/uG1JjnWYJPgTv5ZystPnoi8xfu9AXp0N6uP7ouXaKGk1j5CRKLe7nkMDVtoiX32XTI4/XaWY1Sg/R/EA200Iwr/CHzzCrzGYFRs5K9tYwpdlcpdwlDBgk4edx3PEbjcfiHjhT
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(52116014)(376014)(1800799024)(23010399003)(56012099006)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(38350700014)(261022105027099003)(10067099003)(261026140227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HXY1UgsUgvAnmmGjrC/6kOcnNJ3D0TtFn1mYxI2/q6CzI0ARp0CDx6LEq60Q?=
 =?us-ascii?Q?GTZawZCJ6hDW10x1/TXeiyo1q3/+bujpTIdzKZ6VGf8cUay6AIAKRWP6wCxM?=
 =?us-ascii?Q?gbhqTIKbgv/KXxCw20oLpkWHtO5cMLD2fGFolYKIkTdG/viaWuMIDBpZlrZh?=
 =?us-ascii?Q?CfIgz1/PBSNnMN5mIKfE4n407rnPyVEDcJUCcbdq/uIKndXRYf0R0JyXwtun?=
 =?us-ascii?Q?xquZZGdSIAUDMnmJ3DW9a9LBCAuIEeDi/ua8n03D2OAHIJQn61opxRIIuQdG?=
 =?us-ascii?Q?ETZisIEgsYkdc99JHe3ycr7SqFk6qafcQB9IbwKRusYhvSiX+utOdt6Kfl4d?=
 =?us-ascii?Q?83XIcOKgfgw+Ar+bNnmqH6cAIsrs5AqMMaF2qxaG70yAAyWMn00Yj4QpbhJ9?=
 =?us-ascii?Q?2jq1CpMq8Ip5IdoB/NVGvk74+XFmTt+KlaZt7M3W92vnqqCxvjR5PNYQgaP4?=
 =?us-ascii?Q?t7ojzi5CzIVTWiwTE8N+/DzPsVafdljWuJx+jKrVL7PVfng6vRw6aQoGTHEP?=
 =?us-ascii?Q?BHqe4RXLRs3SlJBzxmb1rM486KNZkTAqCWFCGah7/1tMnn72iDFKt03lwwJP?=
 =?us-ascii?Q?JW8PQM8wld2C8Zi1B07vJTpVdBjATdrt7cwhWW5SBw+wbZIrXK78bYeyx+jB?=
 =?us-ascii?Q?rQ2G05zQttw/kYY2UNJT6y/SkPceeVRL6e7qpDFvVofa/C4KRkca3nBhID5l?=
 =?us-ascii?Q?JXTVxMjKrKi6uAPtSAeen+0zmSThTCSni2M53LpKGoVC6soCDal9zyjzarLA?=
 =?us-ascii?Q?L2OHo7vJF0IrQn8LUpJNX0WIcc3h0x82r3m0VkoOQaReQSqXzsUo8Mo/cqg5?=
 =?us-ascii?Q?gDOJ8OIuzlzmAmF7YGahUYzYplV+4Z/uP2OIXWm5eVVdi9hH/PufN2Q10jGm?=
 =?us-ascii?Q?oOT/u8uC+Pm0F0fpKKHp4s1Ua+SVwJLxJOM9kfWx6DFS4ewmoD6lbv8mLmrB?=
 =?us-ascii?Q?vcCOK6rtSpa/yV48So9/GbIczWAwsarxhrT77FhGGKNF7soITKlvWdJsgQZQ?=
 =?us-ascii?Q?Vnxn/p4SjvMtoNpI/B597r/Qc3ulWTwcz/lsUquBKbK5pyRu8YdxbkwS8CjF?=
 =?us-ascii?Q?yyjlCgpl8UyaskPRNYGr9VMttbIKOXWILBZUvVXlLLmkivaJ3Q6S4ALuIo+6?=
 =?us-ascii?Q?IlRtbcY6y7wodMIaAISfZUtVtnKoyZU/F0S/q9i0qOr7DKoK1/k/s3fh/IvA?=
 =?us-ascii?Q?gw6ELG6txpljvTk1j8skKNX5XAqsK42yDv1gBB0SObx0J9RaCtm6Q/7vRtPq?=
 =?us-ascii?Q?RxNnlQnx8r3uBRlRbteXeGJb2g2ls3fwId2q6VaFOT3QXuiC7yYtmpYhLUQX?=
 =?us-ascii?Q?1SjkAdOnq6H1V8nGxcIvxUHA6tyKd1Velo5PNLf2DwGhOdyqPf/QDZRFidZr?=
 =?us-ascii?Q?5KFxssLz/0xkoUpuHi+F3QiDYVGwKJlLdvdsfBHFrp/SzipCfmFiHCySUR1d?=
 =?us-ascii?Q?4JzCj4NR5oWVSR6E3n+zSqFgiNEMZKRaWeYDRhisHO+tVWTK4IBRqws1RKIf?=
 =?us-ascii?Q?qGiF8RbD8lMaAHprCKmuT8KLiDDkTjtplFxtk44Y4ZkAO/B71B7kCmRQzc8g?=
 =?us-ascii?Q?+6qiQxcwvQXIKCrxmzJuHB37BDmN5ZFu/Y7Q4gq2cH7xYdiH8NMjYGXYEDxG?=
 =?us-ascii?Q?OyDEcuxmRYDFZZ20sZUUvGFyifqqr/Isw2oJ3QDXtS0/kGW48ubnj+PSrFum?=
 =?us-ascii?Q?7W+T9V2VAcvertQQ5LrsqRctAROMFV2Cq0vtE3hAq4AkiNh6hL8s1edeLdkX?=
 =?us-ascii?Q?zEPm5X3MjUYoOf6vkWlqBWY51gB2wgU=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fed5b9ed-0f2b-4f25-1944-08df5c343298
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:52:16.8403 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MngaxRcCm3LYNLFh2zW3fun3urAAImCCXq8VRCkPzKj1IZdG64SE+J1/5BjL5FUw6caX+b9f5B0uwgpezdi+Z9mp6Z05s+3yhSIwoP+u6Dk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0581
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

Commit a1211a5f6bf6 ("net: phy: motorcomm: Optimize phy speed mask to
be compatible to YT8821") widened the speed mask to bit 9 and turned
the default case of yt8531_parse_status() into an explicit 10M case.
A status that matches none of the cases, such as the all-ones word read
from a PHY that does not answer, now leaves the speed uninitialised.

Return -EINVAL for it instead; the callers already treat a failed
parse as a failed startup.

Fixes: a1211a5f6bf6 ("net: phy: motorcomm: Optimize phy speed mask to be compatible to YT8821")
Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
(no changes since v1)

 drivers/net/phy/motorcomm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/phy/motorcomm.c b/drivers/net/phy/motorcomm.c
index 2ed47965864..80e6f82edaa 100644
--- a/drivers/net/phy/motorcomm.c
+++ b/drivers/net/phy/motorcomm.c
@@ -410,6 +410,8 @@ static int yt8531_parse_status(struct phy_device *phydev)
 	case YTPHY_SPEED_10M:
 		speed = SPEED_10;
 		break;
+	default:
+		return -EINVAL;
 	}
 
 	phydev->speed = speed;
-- 
2.43.0

