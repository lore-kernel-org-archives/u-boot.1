Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F379606A680
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 11:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WqQOc+hB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 09D1160697;
	Sat, 19 Dec 2026 11:16:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0jtz8foUPEQm; Sat, 19 Dec 2026 11:16:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A330E60679
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797678980;
	b=PNmuiYG+A1XUA37RnKSZgXsZ7zymuLH3mcEJoSgBmFpi9XJxZiX9PCJG5mtyhrCh4KE6
	 YunsNsURwEqQZucBU6+jot6b1mrAKQtgRZpDkRIDre4oaE+V/OzGfbXuURFuR89FfQWSD
	 PNq1V5JQEeKHngmw3+4FyXOz6Bsqk5TjBdovFszwCbQnVGgeG3X4+l4YqM6qQGa32agX6
	 jUOVPeeqD/2k9Nxg4k1k0ymA4i6veTQPLVmEDdXUAVv/GSi/zLzpUM221/ArbEmYxn0Uu
	 RQPQ//pu7vbQAsPXAbnZhBSJQ/i0nu4sdO8GzwHU3/R/wI9ivf/3sbRskdna53mWjuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678980;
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
	bh=4wM25BHDP5vngK5BP2jHtbhSZTfxMAX16+1zCRzLk3I=;
	b=DD+IOlr0eWkJYUAjw/INIky5kyAr5Z1baxIiGE0Y5pX/+V5G5heT2LHhwuMUBLX4PgGM
	 4W5baPe12ZJV8XQ/d8Tlme3NXrjVFnVZNy0DvuWaKf7tM1fjx2tVcfeKBqPX2pIzzuNJK
	 9AdiPfkCKzK3xmifMSzEIVWjCcH0W2TrpQ2S9Cg68/DV2B175PVzWzbpLKOl+FaHYlTGZ
	 BJMLvL1BzZCsLURJi6xEHASelxQH7Ep1tle+dlyTnnSwie9d33lmcqOYaapGtaxZW8vLU
	 jrnyk6sz9tw8GmQ8iRkTPnWMv04DgyNvm3202+WOxVyCgHwfrHuAyv/bwhva2GAZ//w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797678980;
	bh=4wM25BHDP5vngK5BP2jHtbhSZTfxMAX16+1zCRzLk3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WqQOc+hBGN/nOYM/foYlD/ixE9tpehLuZ3/by6hdt48dag0SZL6b89U4VPYAkryTq
	 xPdZ+Q4Pt2f2HyL2FCT7aXe+BM5PcmtmyGTsCerllu4yiWEZapmWmJ2PgzbO6gS5I3
	 FzyfkjDIklrqGlZ75gKR0b3jJqiP3h52ehCtySBJfkx1RddeeycOkGestOzo+ewwf+
	 GjckFYMk4TvFUtfqvgMaRl7KsT36sLZFP64b49eGMoSkSxCVPeaZhyGJc0yUHfUCRS
	 ruqqbpbZwzY64URDun1OB4wz0bLNvXIx7Lo0/DwzpppfS8lfsETGmvNQC3VfWglRei
	 W4jplkt01S1pA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A330E60679;
	Sat, 19 Dec 2026 11:16:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 111EE364
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:16:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EB56F8116E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:16:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V-tI5DOTnLrX for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 11:16:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 68EFA821B6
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
 by smtp1.osuosl.org (Postfix) with ESMTPS id 68EFA821B6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:16:11 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0760.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:18::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Sat, 19 Dec
 2026 11:16:01 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 11:16:01 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, jorge.ramirez@oss.qualcomm.com, ccaione@baylibre.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 3/3] ufs: Add secure write protection
Date: Sat, 19 Dec 2026 19:15:43 +0800
Message-ID: <20261219111543.385744-4-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 69082d31-5a82-4ee5-6683-08df5dc176fa
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|52116014|376014|1800799024|366016|261022105027099003|6133799003|261026140227099003|261022075727099003|261021123027099003|261021121427099003|18002099003|22082099003|3023799007|261026121527099003|56012099006|261009223027099003|261102123227099003|38350700014|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: WVyJpmIqZL+0inVt6bFtodyGjXFb8skOiAte/OPTua8u6a65pZcrGEW4Xk+ZHLhI87m/0L0UWDDjATe9TPGvaJHmoG4X1KqV+3V1MvKLNCRyKbLYWxkSWg+shrQLkiutyyfDZ5tOvjJXaXxHKlftd4Myxn0o3HNwwL+XwaIHMN9/I4mQ3KehiL8y1ZIiDwQgwr/ZcefkeGYZia0VYx0JB3079uNBAflebYjRKXE7XSkZp3ACY343hzq9Iwd4aL7OrQjPvkg6wIgo4ax3mMcoCHxLHI6L/qBvk3Mv9o23pDOFqHWml75znFWfC698fH8SJLG5FKre1k79h27r174QG22jtBdAbwjL2LRnN9mpxD/wOafB2k3VU/Qu3FjKFeOnPaeGGRVsXcjtPBhZIZdMzNpxqyWakkqFs05W5ctt6O+ZEhcoV5rYnafwF56s8P4J7/sDtgNYRnzCrFEgF+KBfefTFUPMSMCt3va22YIYjJMxlR/rYqk8t5ZAZ7s53J9JOfhH7Ibv3NIcHjEntgeXDA2Yh2WUdolf7W5EDruGNdbTrY+BYH0ZxZL+qCjC/NJR
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(52116014)(376014)(1800799024)(366016)(261022105027099003)(6133799003)(261026140227099003)(261022075727099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(3023799007)(261026121527099003)(56012099006)(261009223027099003)(261102123227099003)(38350700014)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XXtaa0pjyGhXvGQQ1NCIq9VDqndKqlQvwWgxjSuxlxBHAcBhut8UzCbU5I03?=
 =?us-ascii?Q?LR5xKS0/0+jFP7tzMw/YybwCcweVgZCcBV0iiGxqfkPoyFJK8YQw2VD0YfBg?=
 =?us-ascii?Q?Lfu1CNlUg3WfjwC1F8Jh1SnHad477i+MvNS3FIH1a9nviUC/pDqr3pJJZUMD?=
 =?us-ascii?Q?g6LQoayf9403mrrj4qfseo1cwHkF36Y+a1V2F0uW4/E+G456jFCVMH4S/PrW?=
 =?us-ascii?Q?8/VzAC5bDfG6JlvQsMZggFQdpCcLOEJcasHcfyq5G6A35j1tNjuHaiTf7+dx?=
 =?us-ascii?Q?bK2dWxFO6qUjAV1Y/63rAOAEMwTZpdBWTk6Fkk/KgSLirZzHAOsqNnV42Bca?=
 =?us-ascii?Q?4NK6aYDFFPG+hu7n6TsK14L5dLChWefwsZgCluVPiPZQe5mJJNqdJeWuPHs2?=
 =?us-ascii?Q?gFDF1yRKHor7+O0c7yAIDWvgA9+sE9jEs3+vxCtRF9Fc2wMMlKWdKn+Wb3ew?=
 =?us-ascii?Q?fmrUYllbWWEK5GanIFz6Ywtc8w9YGcgDiNME2ZqzZedj0g3/MBXjC0tv5QY9?=
 =?us-ascii?Q?En/YhGsp/Yon4HRjYrBAMDIqySM0fHwhjvxviow4wuQ52wUQtIjb7qD59M10?=
 =?us-ascii?Q?bTn7EtA5NN1z14i89SueTPn7JGbPjec5kZ/2FMp4yZQs1Zq4sSmJPsGCYZF7?=
 =?us-ascii?Q?CoxC4KUxt8WhCTpBFSjAgdHAvpHeLsRveF2l4LQaoQNlgj76GcGmYxhO98ep?=
 =?us-ascii?Q?dyBuHJTSfCm+udmoHLy9QMAPHYzZMgJ52WqCiZ/DQH34iJaOSG7pIUUfd7bJ?=
 =?us-ascii?Q?Xnimk0uj8cmlzC5W312r3LUpeQ832tysljPzrv5Akvaf3IZ0XilztZMbfRM0?=
 =?us-ascii?Q?W4kbgCZKz5qqJTz23AfurkHmsrZKzG2gcC4khrVfqQLRd8pd1Te6JIJOE9A3?=
 =?us-ascii?Q?60iE3J0oHffBSGyPUeb0ZPBw73qya4K4cgnmweAPv8wAVOvJVOHTyX31RBUp?=
 =?us-ascii?Q?ujpwOAxDY17N8Uai930l1QhzZDqiLfQOzbseexPfvHscWGcCOz9GQz1915Tg?=
 =?us-ascii?Q?VojFIASvl1puchL5vs0eke5y4GBg0hmrkPBjVRkKsXrFR2tyopPU7qOoPSO2?=
 =?us-ascii?Q?QKTflDyOcxaFg/242PpeGU9q6+7HReU+mVeMhxQXwyUfvvOc1jp7mHRZcIZW?=
 =?us-ascii?Q?YjH9XZbGwBacgJTow70U81XzOHqdlPdK/fkEZapOPBYtm2p6LEXQsmp1rmSL?=
 =?us-ascii?Q?HfPh/OOZTqshIfAzo2ZSCIJqlqL8NMIajhZ+Yd8mzg9XPGu2x+jqdlauraxT?=
 =?us-ascii?Q?0l2bAl9bu6/+e5ndvrDSbamKliqqKw+ZxCnWwEH5Vnyt8Q6/h2EByWGU0RZ3?=
 =?us-ascii?Q?1UQeyWzw8ojX7ENj48oTS667BG3s3OjwbBk7PIiguW1Ry5hHq9kBVGFl8y/A?=
 =?us-ascii?Q?gFU8xWH/K3YJU5SoNum1jB7AZYUrlutDIPyy3GDQYITEikI+wvFpNgqy3kAl?=
 =?us-ascii?Q?qKGj9o9u1zjTx1WwWNAjyh18yTM6XOHvY/gCHfZBriiuL8o/TV7AsGX/n98j?=
 =?us-ascii?Q?JdNyVsbd/nkegj1TvqzigY6eSFzIQZT8EDjp6eb41ibO144rIEpwkPs+nNRc?=
 =?us-ascii?Q?hN8MZ85W3qH8nn3r3+U09V3OZAN5OaCbJ3N8OQEb9hzQXrRXBdW8F7rSot+d?=
 =?us-ascii?Q?VJQ2zZFWl0YgGBT6+BWepGKILf9g6xPOXpci2t5bo2qHY8zIov/h3tTOvfBe?=
 =?us-ascii?Q?t1WjqCZUwpB/0P/D9wH1MoRB0Bw2Si+QtTdRsHvfc1Xm8M2KxwbgW0mL6Pd1?=
 =?us-ascii?Q?4EKrwei11x3q3sBbLBZjUbeG0Ut9BOM=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69082d31-5a82-4ee5-6683-08df5dc176fa
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 11:16:01.7992 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +1i4QW/dksSsxoQYimtQksdI1GGCanfm0XLgaOyaKR3nmVGWZHpP+cfwVNYcsM2v2vEpvFQnWfMb+nOQMmspq6qxC91qjTPjaptzIMCPtIg=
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A UFS 3.0 device can write protect a logical unit through its secure
write protect configuration block, which is accessed over RPMB with
the key of RPMB region 0.

Add ufs_rpmb_set_secure_wp() and "ufs wp", which set or clear the
protection of a whole logical unit, and teach ufs_rpmb_route_frames()
the two request types. "ufs list" now shows how each logical unit is
write protected.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
Changes in v2:
- Add "ufs wp" to this patch (Neil).
- Read the write protect flags when listing, not at probe, and show
  permanent protection only when fPermanentWPEn is set.
- Check the logical unit number and the type.

 cmd/Kconfig              |  4 +-
 cmd/ufs.c                | 48 +++++++++++++++++++++
 doc/usage/cmd/ufs.rst    | 39 ++++++++++++++---
 drivers/ufs/Kconfig      |  5 ++-
 drivers/ufs/ufs-rpmb.c   | 92 ++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufs-uclass.c | 46 +++++++++++++++++++-
 drivers/ufs/ufs.h        | 10 +++++
 include/ufs.h            | 27 ++++++++++--
 8 files changed, 257 insertions(+), 14 deletions(-)

diff --git a/cmd/Kconfig b/cmd/Kconfig
index 3a318a3ed93..93b51f2daba 100644
--- a/cmd/Kconfig
+++ b/cmd/Kconfig
@@ -1831,7 +1831,9 @@ config CMD_UFS_RPMB
 	help
 	  This adds the rpmb subcommands to the ufs command. They create and
 	  remove the RPMB regions of a UFS device, program the authentication
-	  key of a region, and read and write its blocks.
+	  key of a region, and read and write its blocks. It also adds the wp
+	  subcommand, which sets the secure write protection of a logical
+	  unit, written over RPMB.
 
 config CMD_USB
 	bool "usb"
diff --git a/cmd/ufs.c b/cmd/ufs.c
index e7bc24ea159..97ec5850cbd 100644
--- a/cmd/ufs.c
+++ b/cmd/ufs.c
@@ -253,6 +253,45 @@ static int do_ufs_rpmb(int argc, char *const argv[])
 	return CMD_RET_USAGE;
 }
 
+static int do_ufs_wp(int argc, char *const argv[])
+{
+	ulong lun, enable, type;
+	struct udevice *dev;
+	const u8 *key;
+
+	/*
+	 * No default type: 0 is the one that a power cycle does not clear,
+	 * which a missing argument must not select
+	 */
+	if (argc != 6)
+		return CMD_RET_USAGE;
+
+	lun = dectoul(argv[2], NULL);
+	enable = dectoul(argv[3], NULL);
+	key = (const u8 *)hextoul(argv[4], NULL);
+	type = dectoul(argv[5], NULL);
+
+	if (lun > U8_MAX) {
+		printf("LUN %lu out of range\n", lun);
+		return CMD_RET_FAILURE;
+	}
+
+	if (type > 2) {
+		printf("Type should be 0, 1 or 2\n");
+		return CMD_RET_FAILURE;
+	}
+
+	if (ufs_get_dev(&dev))
+		return CMD_RET_FAILURE;
+
+	if (ufs_rpmb_set_secure_wp(dev, lun, enable, type, key))
+		return CMD_RET_FAILURE;
+
+	printf("Config LUN %lu Write Protect successfully\n", lun);
+
+	return CMD_RET_SUCCESS;
+}
+
 static int do_ufs(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
 	int dev, ret;
@@ -282,6 +321,9 @@ static int do_ufs(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 
 		if (IS_ENABLED(CONFIG_CMD_UFS_RPMB) && !strcmp(argv[1], "rpmb"))
 			return do_ufs_rpmb(argc, argv);
+
+		if (IS_ENABLED(CONFIG_CMD_UFS_RPMB) && !strcmp(argv[1], "wp"))
+			return do_ufs_wp(argc, argv);
 	}
 
 	return CMD_RET_USAGE;
@@ -305,5 +347,11 @@ U_BOOT_CMD(ufs, 8, 0, do_ufs,
 	   "ufs rpmb write <region> <addr> <blk#> <cnt> <key addr> - write blocks\n"
 	   "    addresses are hex; <blk#> and <cnt> are decimal, in 256-byte blocks\n"
 	   "    the key is 32 bytes; a read checks the MAC only if it has the key\n"
+	   "ufs wp <lun> <en> <key addr> <type> - set secure write protection\n"
+	   "    <en> is 1 to protect the logical unit, 0 to clear its protection\n"
+	   "    <type> is 0: NV, kept across a power cycle or hardware reset\n"
+	   "              1: P, cleared by a power cycle or hardware reset\n"
+	   "              2: NV-AWP, set again by a power cycle or hardware reset\n"
+	   "    the key is that of RPMB region 0\n"
 #endif
 );
diff --git a/doc/usage/cmd/ufs.rst b/doc/usage/cmd/ufs.rst
index 5050170d78b..64d31d7434e 100644
--- a/doc/usage/cmd/ufs.rst
+++ b/doc/usage/cmd/ufs.rst
@@ -20,12 +20,13 @@ Synopsis
     ufs rpmb key <region> <key addr>
     ufs rpmb read <region> <addr> <blk#> <cnt> [<key addr>]
     ufs rpmb write <region> <addr> <blk#> <cnt> <key addr>
+    ufs wp <lun> <en> <key addr> <type>
 
 Description
 -----------
 
 The ufs command initializes UFS host controllers and configures the logical
-units and the RPMB regions of a UFS device.
+units, the RPMB regions and the secure write protection of a UFS device.
 
 All subcommands but init act on the first UFS device, which they initialize
 if that has not been done yet.
@@ -40,10 +41,16 @@ attached to it, or all UFS host controllers if *dev* is not given. Run
 ufs list
 ~~~~~~~~
 
-Print each enabled logical unit with its size and whether it is boot logical
-unit A or B, and each RPMB region with its size if the rpmb subcommands are
-built. Then print the capacity that no logical unit uses, and the size of an
-allocation unit.
+Print each enabled logical unit with its size, whether it is boot logical
+unit A or B and how it is write protected, and each RPMB region with its
+size if the rpmb subcommands are built. Then print the capacity that no
+logical unit uses, and the size of an allocation unit.
+
+A logical unit is shown as write protected if its unit descriptor protects
+it until the next power cycle (Power ON) or for good (Permanent) and the
+device flag for that protection is set, or if it has secure write
+protection. The latter is read over RPMB, and is not shown as long as RPMB
+region 0 has no key.
 
 ufs create
 ~~~~~~~~~~
@@ -147,6 +154,26 @@ ufs rpmb write
 Write blocks of an RPMB region from memory. The arguments are those of
 ufs rpmb read, and the key is required.
 
+ufs wp
+~~~~~~
+
+Set or clear the secure write protection of a whole logical unit. It is
+written over RPMB, signed with the key of RPMB region 0.
+
+lun
+    logical unit number
+
+en
+    1 to protect the logical unit, 0 to clear its protection
+
+key addr
+    address of the 32-byte key of RPMB region 0, hexadecimal
+
+type
+    0 for NV, which is kept across a power cycle or hardware reset;
+    1 for P, which a power cycle or hardware reset clears;
+    2 for NV-AWP, which a power cycle or hardware reset sets again
+
 Example
 -------
 
@@ -212,7 +239,7 @@ region at 0x64100000:
 Configuration
 -------------
 
-The ufs command is only available if CONFIG_CMD_UFS=y, and its rpmb
+The ufs command is only available if CONFIG_CMD_UFS=y, and its rpmb and wp
 subcommands if CONFIG_CMD_UFS_RPMB=y.
 
 Return value
diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
index 128176dabb2..9c15c638078 100644
--- a/drivers/ufs/Kconfig
+++ b/drivers/ufs/Kconfig
@@ -99,8 +99,9 @@ config UFS_RPMB
 	help
 	  RPMB (Replay Protected Memory Block) support for UFS devices: the
 	  transport of RPMB frames over SCSI SECURITY PROTOCOL IN/OUT, the
-	  configuration of the RPMB regions, and authenticated access to
-	  them with a key that U-Boot is given.
+	  configuration of the RPMB regions, authenticated access to them
+	  with a key that U-Boot is given, and the secure write protection
+	  of logical units.
 
 config SUPPORT_UFS_RPMB
 	bool "Enable UFS RPMB (Replay Protected Memory Block) support"
diff --git a/drivers/ufs/ufs-rpmb.c b/drivers/ufs/ufs-rpmb.c
index 822863b8e77..ab5c2fc12e5 100644
--- a/drivers/ufs/ufs-rpmb.c
+++ b/drivers/ufs/ufs-rpmb.c
@@ -11,6 +11,7 @@
 #include <asm/cache.h>
 #include <asm/unaligned.h>
 #include <dm/device_compat.h>
+#include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/errno.h>
 #include <linux/string.h>
@@ -23,6 +24,8 @@
 #define RPMB_REQ_WRITE_DATA	3
 #define RPMB_REQ_READ_DATA	4
 #define RPMB_REQ_STATUS		5
+#define RPMB_REQ_SEC_WP_WRITE	6
+#define RPMB_REQ_SEC_WP_READ	7
 
 #define RPMB_FRAME_SIZE		512
 #define RPMB_FRAME_REQ_OFFSET	510
@@ -71,6 +74,24 @@ struct ufs_rpmb_frame {
 #define RPMB_MAC_LEN	(sizeof(struct ufs_rpmb_frame) - \
 			 offsetof(struct ufs_rpmb_frame, data))
 
+/*
+ * The secure write protect configuration block of a logical unit, in the
+ * data of a frame: the logical unit, the length of the entries and, from
+ * byte 16, up to four entries of 16 bytes. Only the first entry is used,
+ * with a block address and a block count of 0, which the device takes as
+ * the whole logical unit.
+ */
+#define SEC_WP_LUN			0
+#define SEC_WP_DATA_LEN			1
+#define SEC_WP_ENTRY			16
+#define SEC_WP_ENTRY_LEN		16
+#define SEC_WP_ENTRY_WPF		BIT(0)
+#define SEC_WP_ENTRY_WPT		GENMASK(2, 1)
+#define SEC_WP_TYPE_MAX			2
+
+/* The configuration blocks are reached through RPMB region 0, with its key */
+#define SEC_WP_REGION			0
+
 static u8 ufs_rpmb_sense_key(const struct scsi_cmd *pccb)
 {
 	const u8 *sense = pccb->sense_buf;
@@ -194,6 +215,7 @@ int ufs_rpmb_route_frames(struct udevice *scsi_dev, unsigned int region,
 
 	switch (request) {
 	case RPMB_REQ_KEY:
+	case RPMB_REQ_SEC_WP_WRITE:
 	case RPMB_REQ_WRITE_DATA: {
 		u8 status_frame[RPMB_FRAME_SIZE];
 
@@ -214,6 +236,7 @@ int ufs_rpmb_route_frames(struct udevice *scsi_dev, unsigned int region,
 		return ufs_rpmb_recv(scsi_dev, region, rsp, 1);
 	}
 	case RPMB_REQ_WCOUNTER:
+	case RPMB_REQ_SEC_WP_READ:
 	case RPMB_REQ_READ_DATA:
 		ret = ufs_rpmb_send(scsi_dev, region, req, 1);
 		if (ret)
@@ -763,3 +786,72 @@ int ufs_rpmb_set_key(struct udevice *ufs_dev, unsigned int region,
 
 	return 0;
 }
+
+int ufs_rpmb_get_secure_wp(struct udevice *ufs_dev, unsigned int lun,
+			   bool *enabled, unsigned int *type)
+{
+	ALLOC_CACHE_ALIGN_BUFFER(struct ufs_rpmb_frame, frame, 1);
+	struct udevice *scsi_dev;
+	u16 result;
+	int ret;
+
+	ret = device_get_child(ufs_dev, 0, &scsi_dev);
+	if (ret)
+		return ret;
+
+	memset(frame, 0, sizeof(*frame));
+	frame->data[SEC_WP_LUN] = lun;
+	frame->block_count = cpu_to_be16(1);
+	frame->request = cpu_to_be16(RPMB_REQ_SEC_WP_READ);
+
+	ret = ufs_rpmb_request(scsi_dev, SEC_WP_REGION, frame, &result);
+	if (ret)
+		return ret;
+	if (result)
+		return result == RPMB_RES_NO_AUTH_KEY ? -ENOKEY : -EIO;
+
+	*enabled = frame->data[SEC_WP_ENTRY] & SEC_WP_ENTRY_WPF;
+	*type = FIELD_GET(SEC_WP_ENTRY_WPT, frame->data[SEC_WP_ENTRY]);
+
+	return 0;
+}
+
+int ufs_rpmb_set_secure_wp(struct udevice *ufs_dev, unsigned int lun,
+			   bool enable, unsigned int type, const u8 *key)
+{
+	ALLOC_CACHE_ALIGN_BUFFER(struct ufs_rpmb_frame, frame, 1);
+	struct udevice *scsi_dev;
+	__be32 counter;
+	u16 result;
+	int ret;
+
+	if (lun > U8_MAX || type > SEC_WP_TYPE_MAX || !key)
+		return -EINVAL;
+
+	ret = device_get_child(ufs_dev, 0, &scsi_dev);
+	if (ret)
+		return ret;
+
+	ret = ufs_rpmb_get_counter(ufs_dev, scsi_dev, SEC_WP_REGION, frame,
+				   &counter);
+	if (ret)
+		return ret;
+
+	memset(frame, 0, sizeof(*frame));
+	frame->data[SEC_WP_LUN] = lun;
+	frame->data[SEC_WP_DATA_LEN] = SEC_WP_ENTRY_LEN;
+	frame->data[SEC_WP_ENTRY] = FIELD_PREP(SEC_WP_ENTRY_WPT, type) |
+				    (enable ? SEC_WP_ENTRY_WPF : 0);
+	frame->write_counter = counter;
+	frame->block_count = cpu_to_be16(1);
+	frame->request = cpu_to_be16(RPMB_REQ_SEC_WP_WRITE);
+	sha256_hmac(key, RPMB_KEY_SIZE, frame->data, RPMB_MAC_LEN, frame->mac);
+
+	ret = ufs_rpmb_request(scsi_dev, SEC_WP_REGION, frame, &result);
+	ret = ufs_rpmb_status(ufs_dev, ret, result);
+	if (ret)
+		dev_err(ufs_dev, "Config LUN %u Write Protect failed %d\n",
+			lun, result ? result : ret);
+
+	return ret;
+}
diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index fc5db48f3f7..dfbe6167ec2 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -2207,9 +2207,36 @@ static int ufs_read_geometry(struct ufs_hba *hba, struct ufs_geometry *geo)
 	return 0;
 }
 
+/*
+ * A logical unit is write protected through bLUWriteProtect of its unit
+ * descriptor, which acts only while the flag for that kind of protection is
+ * set, or else through its secure write protect configuration block.
+ */
+static void ufs_print_lu_wp(struct udevice *ufs_dev, unsigned int lun, u8 wp,
+			    bool power_on_wp_en, bool perm_wp_en,
+			    const char *sep)
+{
+	static const char * const sec_wp[] = {
+		"NV-type", "P-type", "NV-AWP-type"
+	};
+	unsigned int type;
+	bool enabled;
+
+	if (wp == UFS_LU_POWER_ON_WP && power_on_wp_en) {
+		printf("%sWrite Protect[Power ON]", sep);
+	} else if (wp == UFS_LU_PERM_WP && perm_wp_en) {
+		printf("%sWrite Protect[Permanent]", sep);
+	} else if (wp == UFS_LU_NO_WP && IS_ENABLED(CONFIG_UFS_RPMB) &&
+		   !ufs_rpmb_get_secure_wp(ufs_dev, lun, &enabled, &type) &&
+		   enabled && type < ARRAY_SIZE(sec_wp)) {
+		printf("%sSecure Write Protect[%s]", sep, sec_wp[type]);
+	}
+}
+
 int ufs_list_lus(struct udevice *ufs_dev)
 {
 	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+	bool power_on_wp_en, perm_wp_en;
 	struct ufs_geometry geo;
 	unsigned int lun;
 	u64 unused;
@@ -2219,6 +2246,16 @@ int ufs_list_lus(struct udevice *ufs_dev)
 	if (ret)
 		return ret;
 
+	ret = ufshcd_query_flag_retry(hba, UPIU_QUERY_OPCODE_READ_FLAG,
+				      QUERY_FLAG_IDN_PWR_ON_WPE,
+				      &power_on_wp_en);
+	if (!ret)
+		ret = ufshcd_query_flag_retry(hba, UPIU_QUERY_OPCODE_READ_FLAG,
+					      QUERY_FLAG_IDN_PERMANENT_WPE,
+					      &perm_wp_en);
+	if (ret)
+		return ufs_query_errno(ret);
+
 	unused = geo.raw_capacity;
 
 	printf("LUN  | Size (MB) | Attributes\n");
@@ -2226,6 +2263,7 @@ int ufs_list_lus(struct udevice *ufs_dev)
 
 	for (lun = 0; lun < geo.max_luns; lun++) {
 		u8 desc[QUERY_DESC_UNIT_DEF_SIZE] = { };
+		const char *sep = " ";
 		u8 blk_shift;
 		u64 size;
 
@@ -2246,9 +2284,13 @@ int ufs_list_lus(struct udevice *ufs_dev)
 		       << blk_shift;
 
 		printf("%02u   | %8llu  |", lun, size >> 20);
-		if (desc[UNIT_DESC_PARAM_BOOT_LUN_ID])
-			printf(" Boot LU %c",
+		if (desc[UNIT_DESC_PARAM_BOOT_LUN_ID]) {
+			printf("%sBoot LU %c", sep,
 			       desc[UNIT_DESC_PARAM_BOOT_LUN_ID] == 1 ? 'A' : 'B');
+			sep = ", ";
+		}
+		ufs_print_lu_wp(ufs_dev, lun, desc[UNIT_DESC_PARAM_LU_WR_PROTECT],
+				power_on_wp_en, perm_wp_en, sep);
 		printf("\n");
 
 		unused -= min(unused, size);
diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
index 9d421f65e79..2bf3e4a9398 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -420,6 +420,13 @@ enum unit_desc_param {
 	UNIT_DESC_PARAM_LARGE_UNIT_SIZE_M1	= 0x22,
 };
 
+/* bLUWriteProtect of a unit descriptor */
+enum ufs_lu_wp_type {
+	UFS_LU_NO_WP		= 0x00,
+	UFS_LU_POWER_ON_WP	= 0x01,
+	UFS_LU_PERM_WP		= 0x02,
+};
+
 /* Geometry descriptor parameters offsets in bytes */
 enum geometry_desc_param {
 	GEOMETRY_DESC_PARAM_LEN			= 0x0,
@@ -891,6 +898,9 @@ int ufshcd_write_desc(struct ufs_hba *hba, enum desc_idn desc_id,
 
 int ufs_rpmb_list_regions(struct ufs_hba *hba);
 
+int ufs_rpmb_get_secure_wp(struct udevice *ufs_dev, unsigned int lun,
+			   bool *enabled, unsigned int *type);
+
 /* The query functions return an errno or the response code of the device */
 static inline int ufs_query_errno(int ret)
 {
diff --git a/include/ufs.h b/include/ufs.h
index b478bb2af52..df4508a9e62 100644
--- a/include/ufs.h
+++ b/include/ufs.h
@@ -25,9 +25,10 @@ int ufs_probe_dev(int index);
  *
  * @ufs_dev: UFS device, probed
  *
- * Prints each enabled logical unit with its size and whether it is boot
- * logical unit A or B, then the RPMB regions if RPMB support is built, the
- * capacity that no logical unit uses and the size of an allocation unit.
+ * Prints each enabled logical unit with its size, whether it is boot logical
+ * unit A or B and how it is write protected, then the RPMB regions if RPMB
+ * support is built, the capacity that no logical unit uses and the size of
+ * an allocation unit.
  *
  * Return: 0 if OK, -ve on error
  */
@@ -155,4 +156,24 @@ int ufs_rpmb_write(struct udevice *ufs_dev, unsigned int region,
 int ufs_rpmb_set_key(struct udevice *ufs_dev, unsigned int region,
 		     const u8 *key);
 
+/**
+ * ufs_rpmb_set_secure_wp() - set or clear the secure write protection of a
+ * logical unit of a UFS device
+ *
+ * @ufs_dev: UFS device, probed
+ * @lun: logical unit number
+ * @enable: true to protect the whole logical unit, false to clear its
+ *	    protection
+ * @type: 0 for NV, which is kept across power cycles and hardware resets;
+ *	  1 for P, which they clear; 2 for NV-AWP, which they set again
+ * @key: authentication key of RPMB region 0, 32 bytes
+ *
+ * Writes the secure write protect configuration block of the logical unit
+ * over RPMB.
+ *
+ * Return: 0 if OK, -ENOKEY if RPMB region 0 has no key, other -ve on error
+ */
+int ufs_rpmb_set_secure_wp(struct udevice *ufs_dev, unsigned int lun,
+			   bool enable, unsigned int type, const u8 *key);
+
 #endif
-- 
2.43.0

