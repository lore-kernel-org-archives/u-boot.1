Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F5D606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 11:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lV7vBuqw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E00E0606B8;
	Sat, 19 Dec 2026 11:16:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qdgwIj3_ZSMa; Sat, 19 Dec 2026 11:16:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 77F6E6066F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797678975;
	b=nhLzuICMB8OL8LKnFEBAYO1X8VZMRhPzFUg8CNnRic6hFBCkJ3Uml8tpwKK0NY2aKhj0
	 CTKGf4WSCx3fdtsFa982dw4PU4x+inQ0ZRyGzZmR+WiQwuXsniAUtV01AsJZTamY+3iTx
	 wGkFY1K+K44Jq/hShsFxyJ4K3JRBiv4/WaLMUPXfv3/5pNb/kCsYremnbO+W6pFdxLtYy
	 VlBm5j1cRlEMO7u3Cdls8P0DLMMdLJg1Ke2iaNLGRWnG+XtL1Tj7HRRt03c3rhOvzqKMB
	 pwltTgCoZvKuiN4EG5cpzdxfkM1cWqK6geyke9UV5CBeCokvA8nx3w+qtyBCCgbklOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678975;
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
	bh=Ck5QQ2646Oxly6Cur9H2vN1xRLrDbKbSQE8ZikzQMKE=;
	b=dCkLW6dJSvdwq1xQyvsa7ghInjfa4yOV85I4tHEsHh44pPgmR0DI+tsHWveEarsjO4x3
	 RQebpYLOlCbU2dHysdtvGRSBE8eRstA18eo/GYgCCPi5IK5sGH61Qqqh4/cGO3oBiIWJG
	 nb7t8ClPbXZzfWgNxaCqe1zvtt0PHLfrkeQMhCKkFB0Re3rMDBJoqPrCmcaueXr+ikuum
	 iXqPhMCgXDk17xiG0Ms2QdzSS7bWa2KzDcBw1uLW3G1Jonim9S2cMn0OE94wtADvk+Abl
	 qwO/m5Hb/fXn6rZUko8ujU5kauBBHMtIolezaxRmd2ZpnnFGue+Dyo3BSzbO+fulHkg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797678975;
	bh=Ck5QQ2646Oxly6Cur9H2vN1xRLrDbKbSQE8ZikzQMKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lV7vBuqw2RGOmu9zhKCgTMgrs8GTiGpOLxPzlnVVDj8MS8VPYL4UH15l62hBCSOem
	 Nr4xVhu3Dgjm4TpVDX9RZFYh6Sq+ddF/4iw/WSFYWUX9arLGJHQlEHx4cWQSzU8dWG
	 KhFc2lsNGMArtrfQHRmFPbd41hd9n6un4/jDJYgHANUWDdL2prRQi5itxv3aOH1bxr
	 iiXEcYMWYPS7kT4pN10Kh9bkZVlV8vuK6ZSBmRCj1fP0avC9fQT3CRToLJFD6qPB7b
	 Alz2dTLtyOEBssasitVnG5Em+9MfV0JLAS5Bw3NIJARlSAIthwBpVapbMMX+vYE0xS
	 bCUnJkvCpDxXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 77F6E6066F;
	Sat, 19 Dec 2026 11:16:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C9C4364
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:16:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F2BE58116E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:16:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sg6RKMFs1Dhj for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 11:16:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 73A7B8203B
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
 by smtp1.osuosl.org (Postfix) with ESMTPS id 73A7B8203B
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:16:10 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0760.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:18::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Sat, 19 Dec
 2026 11:16:00 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 11:16:00 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, jorge.ramirez@oss.qualcomm.com, ccaione@baylibre.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 2/3] ufs: Add RPMB key programming, reads and writes
Date: Sat, 19 Dec 2026 19:15:42 +0800
Message-ID: <20261219111543.385744-3-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 4bc15399-806b-44d7-921d-08df5dc17615
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|52116014|376014|1800799024|366016|261022105027099003|6133799003|261021130227099003|261026140227099003|261022115727099003|261026130827099003|261021135927099003|261022075727099003|261021123027099003|261026135527099003|261021121427099003|18002099003|22082099003|3023799007|261022113327099003|261026121527099003|261021133027099003|56012099006|261009223027099003|261102123227099003|38350700014|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: l5bZW/CoolP0Uy9Me4GI+W7CKoXwPtth6zO55l+FHHYbwkfjqdMcOIS+FLnSSFqSzKZzjWdjUP4Dyo60tb+WQcbIYSvERINRuJhpPErE6gSCmyImBfUx5p/JxNy5ri21GmuviPRZ6Z1D53MAbmXIEZ5SzxyBu03NgKz8zu4bFsfgylj0vu2uT8XbaqfiNnRML+khcGPQxGWOg7louWxWRjVLLQ14tlugNF7XKIwP6f82LqYdKDoTslhKNz8F078Ol9OSrtr87e1GcYWtjgxG6skzWEXeyGB3ev3Zoc+8Zf39aDdT9qI0CxUynfGKPK3YPnA8r+ZRE4W84JUZo+djgIItFBAOzEVaWnCK3XZua0Qt46iIRG6UXQUuk1s3eUJSu13bUF7CPGu9CV9JAm67R0wk7QzZjh7MePPUb3+hRa4kilUAogiGsQsz5UKPAoZzLXzXq93m7CnENVz76eM47WkbIUYaGImhR8apZLmCd26orzwYt7k+JF8M01qKh5g+xCdKiLs1Gl61cXjldlyHytMx5yPQ64lNOM0gDrqJjXx+pLyN5SGpflmtrehzd4E8
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(52116014)(376014)(1800799024)(366016)(261022105027099003)(6133799003)(261021130227099003)(261026140227099003)(261022115727099003)(261026130827099003)(261021135927099003)(261022075727099003)(261021123027099003)(261026135527099003)(261021121427099003)(18002099003)(22082099003)(3023799007)(261022113327099003)(261026121527099003)(261021133027099003)(56012099006)(261009223027099003)(261102123227099003)(38350700014)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kR8CyLfbECw4eloCNM7iGpbW7h1gtw2XRGtPEpy+83Jp3Mm3seXMkXh3Bd0u?=
 =?us-ascii?Q?K9ZAYjxbN0kSfbSwYYleDKavAz+U7GBgN0QbUIlufZGUU+9ckO5UVnWxxC0m?=
 =?us-ascii?Q?jaoB30H5o9mS83hrjESfrdxVUijnW8KUx3KBtrXMcdoishZ5y0deK8lB8iVO?=
 =?us-ascii?Q?F/Ymh8VZFBLg9yxXz6G8PP03TFmPOUQ6ZaRs9fxYvKcHwqH0XxwUAVzAXUdV?=
 =?us-ascii?Q?g4WzO0q02yy76kzaBIpK9d9ibiZGuRaBhbur62du8lbi90l0ptpTsRP1DOht?=
 =?us-ascii?Q?Y93ZUJh7uxdUqmOqZsGEor5eAVmZn+ZRzwI0rRWUbOabcmA4ByM4IIqiyJLK?=
 =?us-ascii?Q?MrFGMG6q74LJTjLMvMvm7sx+IHfOmti+QafxdwOoXR4Qre+v61s8M8wT7gJo?=
 =?us-ascii?Q?FHnBg3GvEbV9+g4AKUi3mBma2iL9LG4hg6VDChjTXoG0924uiexd5hM3shrG?=
 =?us-ascii?Q?X2ZEwHvw6vJN/XfKhOR3dLRfC5BIBUDR97w354C5MK4ZAPIiVa2zsIuQbGcE?=
 =?us-ascii?Q?TpfpFxtZ2RnrtqQ4lGP2qqmRHDII3Fymb7WE07LS9tPTNiR4AfI31hGrefgH?=
 =?us-ascii?Q?UEib2NgTjzCowNoa2bCdhCozM8ocHn0Ztq9QOHXRkMUz8Ft/qAUtd2u3Ma4g?=
 =?us-ascii?Q?ASOG8+4gOvSFc3BkB9FvArDyrHOelNMLYTOua5atHT37FA614CfTOhSF9t/+?=
 =?us-ascii?Q?2MXTJvYxblEgPeNrnSu26PNktQhUdGKJMbzWPlbh+tnuvgzASoJfFvvSnTeI?=
 =?us-ascii?Q?F5mlcW85RyXc03jteU+lJNYlENaSq+S3w/7pocknNeAaKv++nk8DqoVl0cYN?=
 =?us-ascii?Q?SIB/RBu4BFzthpXaUTb1/rR+ifSfNjav5K4gtejrojOnBEvnUb496dbElNdZ?=
 =?us-ascii?Q?COqAGw6nXMusO2CWBRxSREwBHuStEyIMAWEINL/j0mySJanYXpzehRkuLEd5?=
 =?us-ascii?Q?ZURMRlsCGzV7EicTBqVWbTbapJJP+oXmlPhPOTQ+OtLiw22upyQeoT2rUPD8?=
 =?us-ascii?Q?TsND3cLTLVfstsWTvwZlEtRa1x5FqFcEWb1CpiNSA2FuUnUhlxX6nI+jQ3dW?=
 =?us-ascii?Q?CB8+HMobsqQg1wp3jyMLYGM4galF+G4LykaTu2UHtGttr+tQ6DoPutl+U/cN?=
 =?us-ascii?Q?L17bxnSguxTz4iO98DcG+YUVdAE5NBqyTNNm8yOcwg75nBFMlHt/76Ub3Dso?=
 =?us-ascii?Q?y7rtZMxcuKlHbOH4I+Zpk/bKgV3p9z+a7YkMiP2x74oSMs64x/vM1MZOSFLj?=
 =?us-ascii?Q?LsEZWKt5o3WJ1gXoYO9eUY1FeGyvBuQYjjHFr01UfkqkpNZomGBWQy0tdeB0?=
 =?us-ascii?Q?9rMznpR+aSlsT8+oW/0pqhMBnqJygGFsW9hLjhvh3v5q45UZTa7uMqTSkdC5?=
 =?us-ascii?Q?HvVGdL6RZOqmgtl+1AtxMrv0W+XSa36ipW+ozcOHZGn+QTcKoHYTNCizPMIB?=
 =?us-ascii?Q?g3/OoQ39Gz4LaKeGV0EiZ3nPQAK+CsvDC4XLFCPMTfxXJvl7F3ydqKKLCtdp?=
 =?us-ascii?Q?EVcHnHOzLYgJhPHxpvF3QeQ28lXsKDypI6iUtvO9VESkGBwBS2pY1u6ygvcV?=
 =?us-ascii?Q?dzQS89Rwy9JttrMkMebEwO68xA5LHQHAjBtl3UH0HY29A8VGnNnPJFswqld2?=
 =?us-ascii?Q?oaczgKaLZv8AdCzS96ncPC+Ru56Xl5gsnpVs8IkIPeYcBNsMw8HPBnRAa6uN?=
 =?us-ascii?Q?wkHhsXen1JCJbtsmKoNICOnDvPECRdYnC7XWECtfWt+gNKY9BZqWPVdWzqAE?=
 =?us-ascii?Q?frumbf5i0DjIgBXpbS/VjOTsbrYq8Rc=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bc15399-806b-44d7-921d-08df5dc17615
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 11:16:00.3141 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cJJk5WECi/wVZGZM9gak9QEZ3YFdAFRAL41yPv69O4RbjjkM7tehpsInJBK7lt1lY89YIQnmTDnxdkeMsQQgFQEClpvvcVWXcTwHMo3ydX0=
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

The RPMB transport only serves OP-TEE, which makes the frames itself,
so a board without OP-TEE cannot use the RPMB regions of its UFS
device.

Make the frames in U-Boot and send them with ufs_rpmb_route_frames().
Add ufs_rpmb_set_key(), ufs_rpmb_read() and ufs_rpmb_write(), with
"ufs rpmb key", "ufs rpmb read" and "ufs rpmb write". A key is only
programmed into a region that has none, and a read checks the MAC only
when the key is given. UFS_RPMB now selects SHA256 for the HMAC.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
Changes in v2:
- Add "ufs rpmb key", "read" and "write" to this patch (Neil).
- Send the frames with ufs_rpmb_route_frames(). Drop the SECURITY
  PROTOCOL code, the two opcodes and the wait for the RPMB unit at
  probe.
- Select SHA256 and use sha256_hmac().
- Size region 0 of a UFS 2.x device correctly.
- Check the type of each response, and return an errno.

 cmd/Kconfig            |   3 +-
 cmd/ufs.c              |  94 ++++++++++++++-
 doc/usage/cmd/ufs.rst  |  55 +++++++++
 drivers/ufs/Kconfig    |   6 +-
 drivers/ufs/ufs-rpmb.c | 263 +++++++++++++++++++++++++++++++++++++++++
 include/ufs.h          |  49 ++++++++
 6 files changed, 466 insertions(+), 4 deletions(-)

diff --git a/cmd/Kconfig b/cmd/Kconfig
index aa1be2d1212..3a318a3ed93 100644
--- a/cmd/Kconfig
+++ b/cmd/Kconfig
@@ -1830,7 +1830,8 @@ config CMD_UFS_RPMB
 	select UFS_RPMB
 	help
 	  This adds the rpmb subcommands to the ufs command. They create and
-	  remove the RPMB regions of a UFS device.
+	  remove the RPMB regions of a UFS device, program the authentication
+	  key of a region, and read and write its blocks.
 
 config CMD_USB
 	bool "usb"
diff --git a/cmd/ufs.c b/cmd/ufs.c
index 08f3093d4f8..e7bc24ea159 100644
--- a/cmd/ufs.c
+++ b/cmd/ufs.c
@@ -6,7 +6,9 @@
  *
  */
 #include <command.h>
+#include <console.h>
 #include <dm.h>
+#include <mapmem.h>
 #include <ufs.h>
 #include <vsprintf.h>
 #include <linux/string.h>
@@ -106,10 +108,24 @@ static int do_ufs_remove(int argc, char *const argv[])
 	return CMD_RET_SUCCESS;
 }
 
+static int confirm_key_prog(void)
+{
+	puts("Warning: Programming authentication key can be done only once !\n"
+	     "         Use this command only if you are sure of what you are doing,\n"
+	     "Really perform the key programming? <y/N> ");
+	if (confirm_yesno())
+		return 1;
+
+	puts("Authentication key programming aborted\n");
+	return 0;
+}
+
 static int do_ufs_rpmb(int argc, char *const argv[])
 {
+	const u8 *key = NULL;
 	struct udevice *dev;
 	ulong region, size;
+	int ret;
 
 	if (argc < 4)
 		return CMD_RET_USAGE;
@@ -163,6 +179,77 @@ static int do_ufs_rpmb(int argc, char *const argv[])
 		return CMD_RET_SUCCESS;
 	}
 
+	if (!strcmp(argv[2], "read") || !strcmp(argv[2], "write")) {
+		bool write = !strcmp(argv[2], "write");
+		ulong addr, blk, cnt;
+		void *buf;
+
+		/* The key is optional for a read and required for a write */
+		if (argc != 8 && (write || argc != 7))
+			return CMD_RET_USAGE;
+
+		addr = hextoul(argv[4], NULL);
+		blk = dectoul(argv[5], NULL);
+		cnt = dectoul(argv[6], NULL);
+		if (argc == 8)
+			key = (const u8 *)hextoul(argv[7], NULL);
+
+		if (region > 3) {
+			printf("Region should be between 0 and 3\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (!cnt) {
+			printf("Count cannot be 0!\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (ufs_get_dev(&dev))
+			return CMD_RET_FAILURE;
+
+		buf = map_sysmem(addr, cnt * 256);
+		if (write)
+			ret = ufs_rpmb_write(dev, region, buf, blk, cnt, key);
+		else
+			ret = ufs_rpmb_read(dev, region, buf, blk, cnt, key);
+		unmap_sysmem(buf);
+
+		return ret ? CMD_RET_FAILURE : CMD_RET_SUCCESS;
+	}
+
+	if (!strcmp(argv[2], "key")) {
+		if (argc != 5)
+			return CMD_RET_USAGE;
+
+		key = (const u8 *)hextoul(argv[4], NULL);
+
+		if (region > 3) {
+			printf("Region should be between 0 and 3\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (ufs_get_dev(&dev))
+			return CMD_RET_FAILURE;
+
+		if (!confirm_key_prog())
+			return CMD_RET_FAILURE;
+
+		ret = ufs_rpmb_set_key(dev, region, key);
+		if (ret == -EEXIST) {
+			printf("RPMB region %lu already has a key\n", region);
+			return CMD_RET_FAILURE;
+		}
+		if (ret) {
+			printf("RPMB region %lu key programming failed\n",
+			       region);
+			return CMD_RET_FAILURE;
+		}
+
+		printf("RPMB Region %lu key programmed successfully!\n", region);
+
+		return CMD_RET_SUCCESS;
+	}
+
 	return CMD_RET_USAGE;
 }
 
@@ -200,7 +287,7 @@ static int do_ufs(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 	return CMD_RET_USAGE;
 }
 
-U_BOOT_CMD(ufs, 5, 0, do_ufs,
+U_BOOT_CMD(ufs, 8, 0, do_ufs,
 	   "UFS sub-system",
 	   "init [dev] - init UFS subsystem\n"
 	   "ufs list - list the logical units\n"
@@ -213,5 +300,10 @@ U_BOOT_CMD(ufs, 5, 0, do_ufs,
 	   "ufs rpmb create <region> <size> - create or resize RPMB region 1-3\n"
 	   "    <size> is in units of 128 KiB\n"
 	   "ufs rpmb remove <region> - remove RPMB region 1-3\n"
+	   "ufs rpmb key <region> <key addr> - program the key of RPMB region 0-3\n"
+	   "ufs rpmb read <region> <addr> <blk#> <cnt> [<key addr>] - read blocks\n"
+	   "ufs rpmb write <region> <addr> <blk#> <cnt> <key addr> - write blocks\n"
+	   "    addresses are hex; <blk#> and <cnt> are decimal, in 256-byte blocks\n"
+	   "    the key is 32 bytes; a read checks the MAC only if it has the key\n"
 #endif
 );
diff --git a/doc/usage/cmd/ufs.rst b/doc/usage/cmd/ufs.rst
index 588aeae562a..5050170d78b 100644
--- a/doc/usage/cmd/ufs.rst
+++ b/doc/usage/cmd/ufs.rst
@@ -17,6 +17,9 @@ Synopsis
     ufs remove <lun>
     ufs rpmb create <region> <size>
     ufs rpmb remove <region>
+    ufs rpmb key <region> <key addr>
+    ufs rpmb read <region> <addr> <blk#> <cnt> [<key addr>]
+    ufs rpmb write <region> <addr> <blk#> <cnt> <key addr>
 
 Description
 -----------
@@ -102,6 +105,48 @@ ufs rpmb create and ufs rpmb remove rewrite the configuration descriptor as
 well. The device can reset the data of every RPMB region when it takes the
 new layout.
 
+ufs rpmb key
+~~~~~~~~~~~~
+
+Program the authentication key of an RPMB region. This can be done only
+once for a region, so the subcommand asks for confirmation. It fails if the
+region already has a key. A region keeps its key when it is removed and
+created again.
+
+region
+    RPMB region, 0 to 3
+
+key addr
+    address of the 32-byte key, hexadecimal
+
+ufs rpmb read
+~~~~~~~~~~~~~
+
+Read blocks of an RPMB region to memory. The region needs to have a key, but
+the device answers a read without being given it. If *key addr* is given,
+the MAC of each block is checked; otherwise the data is not authenticated.
+
+region
+    RPMB region, 0 to 3
+
+addr
+    address to read to, hexadecimal
+
+blk#
+    first block, decimal. An RPMB block has 256 bytes.
+
+cnt
+    number of blocks, decimal
+
+key addr
+    address of the 32-byte key of the region, hexadecimal
+
+ufs rpmb write
+~~~~~~~~~~~~~~
+
+Write blocks of an RPMB region from memory. The arguments are those of
+ufs rpmb read, and the key is required.
+
 Example
 -------
 
@@ -154,6 +199,16 @@ Create RPMB region 3 with one unit of 128 KiB:
     UFS unused size (exclude RPMB): 60792 MB
     Allocation unit: 4 MiB
 
+Write two blocks to RPMB region 3 and read them back, with the key of the
+region at 0x64100000:
+
+.. code-block::
+
+    => ufs rpmb write 3 0x64000000 0 2 0x64100000
+    => ufs rpmb read 3 0x66000000 0 2 0x64100000
+    => cmp.b 0x64000000 0x66000000 0x200
+    Total of 512 byte(s) were the same
+
 Configuration
 -------------
 
diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
index 03a258c3f6c..128176dabb2 100644
--- a/drivers/ufs/Kconfig
+++ b/drivers/ufs/Kconfig
@@ -95,10 +95,12 @@ config UFS_TI_J721E
 config UFS_RPMB
 	bool
 	select BLAKE2
+	select SHA256
 	help
 	  RPMB (Replay Protected Memory Block) support for UFS devices: the
-	  transport of RPMB frames over SCSI SECURITY PROTOCOL IN/OUT, and
-	  the configuration of the RPMB regions.
+	  transport of RPMB frames over SCSI SECURITY PROTOCOL IN/OUT, the
+	  configuration of the RPMB regions, and authenticated access to
+	  them with a key that U-Boot is given.
 
 config SUPPORT_UFS_RPMB
 	bool "Enable UFS RPMB (Replay Protected Memory Block) support"
diff --git a/drivers/ufs/ufs-rpmb.c b/drivers/ufs/ufs-rpmb.c
index 9543e66e315..822863b8e77 100644
--- a/drivers/ufs/ufs-rpmb.c
+++ b/drivers/ufs/ufs-rpmb.c
@@ -1,8 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0+
+#include <cyclic.h>
 #include <dm.h>
 #include <hexdump.h>
 #include <log.h>
 #include <malloc.h>
+#include <memalign.h>
 #include <scsi.h>
 #include <ufs.h>
 #include <vsprintf.h>
@@ -13,6 +15,7 @@
 #include <linux/errno.h>
 #include <linux/string.h>
 #include <u-boot/blake2.h>
+#include <u-boot/sha256.h>
 #include "ufs.h"
 
 #define RPMB_REQ_KEY		1
@@ -46,6 +49,28 @@
 #define CONF_DESC_RPMB_REGION_EN		0x0C
 #define CONF_DESC_RPMB_REGION1_SIZE		0x0D
 
+#define RPMB_RES_OK			0
+#define RPMB_RES_NO_AUTH_KEY		7
+
+#define RPMB_KEY_SIZE			32
+#define RPMB_BLOCK_SIZE			256
+
+/* An RPMB frame. The MAC covers everything from the data on. */
+struct ufs_rpmb_frame {
+	u8 stuff[196];
+	u8 mac[RPMB_KEY_SIZE];
+	u8 data[RPMB_BLOCK_SIZE];
+	u8 nonce[16];
+	__be32 write_counter;
+	__be16 address;
+	__be16 block_count;
+	__be16 result;
+	__be16 request;
+};
+
+#define RPMB_MAC_LEN	(sizeof(struct ufs_rpmb_frame) - \
+			 offsetof(struct ufs_rpmb_frame, data))
+
 static u8 ufs_rpmb_sense_key(const struct scsi_cmd *pccb)
 {
 	const u8 *sense = pccb->sense_buf;
@@ -500,3 +525,241 @@ int ufs_rpmb_remove_region(struct udevice *ufs_dev, unsigned int region)
 
 	return 0;
 }
+
+/*
+ * Send a request and take its response in the same frame. Returns 0 with the
+ * result that the device gives, where 0 is success, or -ve if the exchange
+ * fails.
+ */
+static int ufs_rpmb_request(struct udevice *scsi_dev, unsigned int region,
+			    struct ufs_rpmb_frame *frame, u16 *result)
+{
+	u16 request = be16_to_cpu(frame->request);
+	int ret;
+
+	*result = 0;
+
+	ret = ufs_rpmb_route_frames(scsi_dev, region, frame, sizeof(*frame),
+				    frame, sizeof(*frame));
+	if (ret)
+		return ret;
+
+	/* A response has the type of its request in the high byte */
+	if (be16_to_cpu(frame->request) != request << 8)
+		return -EPROTO;
+
+	*result = be16_to_cpu(frame->result);
+
+	return 0;
+}
+
+/* What ufs_rpmb_request() returned and the device's result, as an errno */
+static int ufs_rpmb_status(struct udevice *ufs_dev, int ret, u16 result)
+{
+	if (ret)
+		return ret;
+
+	if (result == RPMB_RES_NO_AUTH_KEY) {
+		dev_err(ufs_dev, "Please perform RPMB key programming first\n");
+		return -ENOKEY;
+	}
+
+	return result ? -EIO : 0;
+}
+
+/* Check that the blocks are in the region, and get the SCSI device */
+static int ufs_rpmb_get_dev(struct udevice *ufs_dev, unsigned int region,
+			    u32 blk, u32 cnt, struct udevice **scsi_devp)
+{
+	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+	u8 sizes[UFS_RPMB_NUM_REGIONS];
+	u16 spec_ver;
+	u32 blocks;
+	int ret;
+
+	if (region >= UFS_RPMB_NUM_REGIONS)
+		return -EINVAL;
+
+	ret = ufs_rpmb_get_region_sizes(hba, &spec_ver, sizes);
+	if (ret)
+		return ret;
+
+	if (!sizes[region]) {
+		dev_err(ufs_dev, "RPMB region %u is not enabled\n", region);
+		return -ENODEV;
+	}
+
+	/* The address of a block in a frame has 16 bits */
+	blocks = min_t(u32, U16_MAX + 1,
+		       (sizes[region] << UFS_RPMB_REGION_UNIT_SHIFT) /
+		       RPMB_BLOCK_SIZE);
+	if (!cnt || blk >= blocks || cnt > blocks - blk) {
+		dev_err(ufs_dev, "Requested read/write area overbound\n");
+		return -EINVAL;
+	}
+
+	return device_get_child(ufs_dev, 0, scsi_devp);
+}
+
+int ufs_rpmb_read(struct udevice *ufs_dev, unsigned int region, void *addr,
+		  u32 blk, u32 cnt, const u8 *key)
+{
+	ALLOC_CACHE_ALIGN_BUFFER(struct ufs_rpmb_frame, frame, 1);
+	struct udevice *scsi_dev;
+	u8 mac[RPMB_KEY_SIZE];
+	u16 result;
+	int ret;
+
+	ret = ufs_rpmb_get_dev(ufs_dev, region, blk, cnt, &scsi_dev);
+	if (ret)
+		return ret;
+
+	for (; cnt; cnt--, blk++, addr += RPMB_BLOCK_SIZE) {
+		schedule();
+
+		memset(frame, 0, sizeof(*frame));
+		frame->address = cpu_to_be16(blk);
+		frame->block_count = cpu_to_be16(1);
+		frame->request = cpu_to_be16(RPMB_REQ_READ_DATA);
+
+		ret = ufs_rpmb_request(scsi_dev, region, frame, &result);
+		ret = ufs_rpmb_status(ufs_dev, ret, result);
+		if (ret) {
+			if (ret != -ENOKEY)
+				dev_err(ufs_dev, "RPMB read of block #%u failed %d\n",
+					blk, result ? result : ret);
+			return ret;
+		}
+
+		if (key) {
+			sha256_hmac(key, RPMB_KEY_SIZE, frame->data,
+				    RPMB_MAC_LEN, mac);
+			if (memcmp(mac, frame->mac, sizeof(mac))) {
+				dev_err(ufs_dev, "MAC error on block #%u\n",
+					blk);
+				return -EBADMSG;
+			}
+		}
+
+		memcpy(addr, frame->data, RPMB_BLOCK_SIZE);
+	}
+
+	return 0;
+}
+
+static int ufs_rpmb_counter_request(struct udevice *scsi_dev,
+				    unsigned int region,
+				    struct ufs_rpmb_frame *frame, u16 *result)
+{
+	memset(frame, 0, sizeof(*frame));
+	frame->request = cpu_to_be16(RPMB_REQ_WCOUNTER);
+
+	return ufs_rpmb_request(scsi_dev, region, frame, result);
+}
+
+/* Get the write counter that the next write to a region has to carry */
+static int ufs_rpmb_get_counter(struct udevice *ufs_dev,
+				struct udevice *scsi_dev, unsigned int region,
+				struct ufs_rpmb_frame *frame, __be32 *counter)
+{
+	u16 result;
+	int ret;
+
+	ret = ufs_rpmb_counter_request(scsi_dev, region, frame, &result);
+	ret = ufs_rpmb_status(ufs_dev, ret, result);
+	if (ret) {
+		if (ret != -ENOKEY)
+			dev_err(ufs_dev, "RPMB write counter read failed %d\n",
+				result ? result : ret);
+		return ret;
+	}
+
+	*counter = frame->write_counter;
+
+	return 0;
+}
+
+int ufs_rpmb_write(struct udevice *ufs_dev, unsigned int region,
+		   const void *addr, u32 blk, u32 cnt, const u8 *key)
+{
+	ALLOC_CACHE_ALIGN_BUFFER(struct ufs_rpmb_frame, frame, 1);
+	struct udevice *scsi_dev;
+	__be32 counter;
+	u16 result;
+	int ret;
+
+	if (!key)
+		return -EINVAL;
+
+	ret = ufs_rpmb_get_dev(ufs_dev, region, blk, cnt, &scsi_dev);
+	if (ret)
+		return ret;
+
+	ret = ufs_rpmb_get_counter(ufs_dev, scsi_dev, region, frame, &counter);
+	if (ret)
+		return ret;
+
+	for (; cnt; cnt--, blk++, addr += RPMB_BLOCK_SIZE) {
+		schedule();
+
+		memset(frame, 0, sizeof(*frame));
+		memcpy(frame->data, addr, RPMB_BLOCK_SIZE);
+		frame->write_counter = counter;
+		frame->address = cpu_to_be16(blk);
+		frame->block_count = cpu_to_be16(1);
+		frame->request = cpu_to_be16(RPMB_REQ_WRITE_DATA);
+		sha256_hmac(key, RPMB_KEY_SIZE, frame->data, RPMB_MAC_LEN,
+			    frame->mac);
+
+		ret = ufs_rpmb_request(scsi_dev, region, frame, &result);
+		ret = ufs_rpmb_status(ufs_dev, ret, result);
+		if (ret) {
+			dev_err(ufs_dev, "RPMB write of block #%u failed %d\n",
+				blk, result ? result : ret);
+			return ret;
+		}
+
+		/* The response has the counter for the next write */
+		counter = frame->write_counter;
+	}
+
+	return 0;
+}
+
+int ufs_rpmb_set_key(struct udevice *ufs_dev, unsigned int region,
+		     const u8 *key)
+{
+	ALLOC_CACHE_ALIGN_BUFFER(struct ufs_rpmb_frame, frame, 1);
+	struct udevice *scsi_dev;
+	u16 result;
+	int ret;
+
+	ret = ufs_rpmb_get_dev(ufs_dev, region, 0, 1, &scsi_dev);
+	if (ret)
+		return ret;
+
+	/* Only a region without a key answers that it has none */
+	ret = ufs_rpmb_counter_request(scsi_dev, region, frame, &result);
+	if (ret)
+		return ret;
+	if (result == RPMB_RES_OK)
+		return -EEXIST;
+	if (result != RPMB_RES_NO_AUTH_KEY) {
+		dev_err(ufs_dev, "RPMB write counter read failed %d\n", result);
+		return -EIO;
+	}
+
+	memset(frame, 0, sizeof(*frame));
+	memcpy(frame->mac, key, RPMB_KEY_SIZE);
+	frame->request = cpu_to_be16(RPMB_REQ_KEY);
+
+	ret = ufs_rpmb_request(scsi_dev, region, frame, &result);
+	if (ret)
+		return ret;
+	if (result) {
+		dev_err(ufs_dev, "RPMB key programming failed %d\n", result);
+		return -EIO;
+	}
+
+	return 0;
+}
diff --git a/include/ufs.h b/include/ufs.h
index 5493c181e92..b478bb2af52 100644
--- a/include/ufs.h
+++ b/include/ufs.h
@@ -106,4 +106,53 @@ int ufs_rpmb_create_region(struct udevice *ufs_dev, unsigned int region,
  */
 int ufs_rpmb_remove_region(struct udevice *ufs_dev, unsigned int region);
 
+/**
+ * ufs_rpmb_read() - read blocks of an RPMB region of a UFS device
+ *
+ * @ufs_dev: UFS device, probed
+ * @region: RPMB region, 0 to 3
+ * @addr: where to put the data
+ * @blk: first block, of 256 bytes
+ * @cnt: number of blocks
+ * @key: authentication key of the region, 32 bytes, or NULL
+ *
+ * The device answers a read without being given the key. With @key the MAC
+ * of each block is checked; without it the data is not authenticated.
+ *
+ * Return: 0 if OK, -ENOKEY if the region has no key, -EBADMSG if a MAC does
+ * not match, other -ve on error
+ */
+int ufs_rpmb_read(struct udevice *ufs_dev, unsigned int region, void *addr,
+		  u32 blk, u32 cnt, const u8 *key);
+
+/**
+ * ufs_rpmb_write() - write blocks of an RPMB region of a UFS device
+ *
+ * @ufs_dev: UFS device, probed
+ * @region: RPMB region, 0 to 3
+ * @addr: the data to write
+ * @blk: first block, of 256 bytes
+ * @cnt: number of blocks
+ * @key: authentication key of the region, 32 bytes
+ *
+ * Return: 0 if OK, -ENOKEY if the region has no key, other -ve on error
+ */
+int ufs_rpmb_write(struct udevice *ufs_dev, unsigned int region,
+		   const void *addr, u32 blk, u32 cnt, const u8 *key);
+
+/**
+ * ufs_rpmb_set_key() - program the key of an RPMB region of a UFS device
+ *
+ * @ufs_dev: UFS device, probed
+ * @region: RPMB region, 0 to 3
+ * @key: authentication key, 32 bytes
+ *
+ * A key can be programmed only once.
+ *
+ * Return: 0 if OK, -EEXIST if the region already has a key, other -ve on
+ * error
+ */
+int ufs_rpmb_set_key(struct udevice *ufs_dev, unsigned int region,
+		     const u8 *key);
+
 #endif
-- 
2.43.0

