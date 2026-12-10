Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65EC8606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YoVctaoA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2B70A40C39;
	Thu, 10 Dec 2026 11:32:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fMgSEaeBDFTp; Thu, 10 Dec 2026 11:32:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2DEEA40BFD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902365;
	b=fkWOerzSdk7tEAj5q4D5LooEPGw5FVhWkjVvHuprPXY8Pufnx6NJ1dZ2t6vEhwMl/j06
	 fO36flVS1f2HE9bUqNpgXRHBYR3L88e3ed/KKetSrIVxgSolG54NSKAA6y9U3EL3yk+VB
	 zqtV+KfkoxbZ/2oezTB+vPmmpSTsJrWxSfaWn4ah7lPwy7gElsL9FIVQPoqDRExBqmCNW
	 mRRowdAke5A2hiBJsMGB4SkL0JG/KqeaOWN/dMplYDA3wPKWPeUiGsn9Rj+/Aejqwl8gi
	 NjD4mbu2PBu1q+G/C5TRvRq+j/5D0G8RQYkoh90uBD4cE8t5p2cWTBwdDA5f3LkdVYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902365;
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
	bh=4quB3m0BjLyLavmHZKhIwQrVfVYAXg4I9F+kwnSAFyo=;
	b=bOOH6Wq2CdQznw6hEXJpdSIPQzH1FofNTq3wolPNE7NJe3LhDGtWgO3Jt8l/7cT3sj8i
	 bLSmRCoANG6S/2bXcDhWf2BAjxaxAPMhQYl2ovP//Woh63RmDRYf4RDw8/6jv8eXU/L9H
	 aRU1QlYbZmp0S7ADPIgQ78geqU8n1jNiCQd1FHtrPQom6uwyLiGhLpFfNRicKvkkx9JVp
	 XmrhCPzP3+Y4CWkh3C3y5XJOLLYiYrqkI6uUM/mVv5JmlSM8lhjbMFDwf+8tAa7Laaar4
	 ai1SUxd777dMiMNhFVqEj43cV6b7Dlev/zQtKNl8s8RkVWYttJFe2LqBRAWCCgkyWww==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902365;
	bh=4quB3m0BjLyLavmHZKhIwQrVfVYAXg4I9F+kwnSAFyo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YoVctaoADr/2ld+BUMgA8j46dw3qQCi2CsMwLzWX3JnMABreui8NwqEIriTHQbAs0
	 jmFCCXo0g03MJAEUN1iILVpDrudEMcBdOXDo2Nw1W/F7GAevpmwuLxwYzN1YM5U83K
	 04edruLdh73wj1e2tDHHZFsaH9LV3smlXJC+diWecOOaRVXW5bgRdEzh69Jzj7C3iq
	 Ta0JxUQ0i14JiR1f8Mj/BDjWD6rjMOMB1J46Cq52l6H5NOrflA1uLxeZDL+sbsNMBo
	 X8b9bpXRT65nLe/jQfVDpAQV/t/h22TUqveVAeaRs85BtLzGWUib6/eBOwLSINCFMQ
	 ABFJWFlbt04Ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2DEEA40BFD;
	Thu, 10 Dec 2026 11:32:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F368111
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 11334608C2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nl-PfLAN5lHX for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:32:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 584E8608BB
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70c;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070c.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 584E8608BB
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:42 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::18) by BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:32:31 +0000
Received: from BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 ([fe80::a601:a500:51c7:4491]) by
 BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn ([fe80::a601:a500:51c7:4491%5])
 with mapi id 15.21.0639.012; Thu, 10 Dec 2026 11:32:30 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, vigneshr@ti.com, takahiro.kuwano@infineon.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 4/5] mtd: spi-nor: Mark the Winbond w25q01nw-im as lockable
Date: Thu, 10 Dec 2026 19:32:02 +0800
Message-ID: <20261210113203.2109221-5-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210113203.2109221-1-joshua.yeong@starfivetech.com>
References: <20261210113203.2109221-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SH0PR01CA0008.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:5::20) To BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJSPR01MB0531:EE_|BJSPR01MB0577:EE_
X-MS-Office365-Filtering-Correlation-Id: d41c6489-1ff7-4cf4-162c-08df56b1468d
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|52116014|22082099003|18002099003|38350700014|261021123027099003|261022075727099003|261021121427099003|261102123227099003|10067099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: KGMKnEk7mYW0GAnGApwBIE+TgGRn+Aeu1fyqW02N5tjceC+qCdlk9mbE3m4vz8dmMPJTjinKoDjfXOg3wNeEaZ8VoJrCtJN77Djd8tY+doZXhOjQB/9V0HrFkMXDQ+e04yYN0SeqLwqKElJQoYqN/v6JgDMKrJi3HbYMMzZrE4XBh7WyUD2JRn5pQbUfuSPbKKSQg33zOoMwQzDgYqBJQl5vYnwQ/I528LLhOmNOPgwW+Tz08wEOzgB7i+D3L6EeptErduqLaWoEOtWT+fqP0iwVnc4DZvptqIbyGzHJFwMtfz+aY4sBkYD8DqcP/cRTb12JyGcpexHqpSteZhTQfb9Txw/yVYMY40/ezX51u1gTP1yt/uWvZXNfBIqeSYACXILDNY9g+hHpeA2qHPMGtsEha2AYjg5d4iHMxb6boKNz1q6qV6VCEuL+m9ZdyvbVvX3eA7jr2qW/ufd/DWKFeaf+dAbtD5F2lxpS3KTiYnQ0zrJe4116CfR14EhD8vx5czPsXY5w6K3hvnVd7Ph9ZcqtSocAHXoCA2xoOzEduv5K/J9/RKMVkpi2JM8RUBoH
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(52116014)(22082099003)(18002099003)(38350700014)(261021123027099003)(261022075727099003)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oq5dArjmSaNVcquADMTqozfHylRu5ls39vssfYBg/cOMJOsnXzGGxxCQxe09?=
 =?us-ascii?Q?PXUClXCt4vkYlM1HgBHH1h4H1cF97/rK5s/tcek6tblMIWEjcz4Y5SRWV5wp?=
 =?us-ascii?Q?iCKpe5m/0SmUpLgb5L2mBeu9XlgAetnViLFA17qVDmnOSXfoDLiucWgNmf8V?=
 =?us-ascii?Q?1gU/ouy+TgXDGwUBjUVZGoxvwnI/AvRhIwTtYP7CQPRHkrgzOqUJVmK3BBG/?=
 =?us-ascii?Q?FJRjnjBzuXP9Lq2dBHSiUNAX7i+LmDgQdVKfJnKNnMew68yaoiDTQInjdWpa?=
 =?us-ascii?Q?Ra86FHKw1tGoGnqgPusyfJwwNemQ4EbQ7p+06Trt38LEcxScLgJmBFwSSez4?=
 =?us-ascii?Q?2C45SjFP5vpw2E3oJtIyGYjxrXftcqzWMd/v6XEiFJu4fBkZlqU/JVUb19jn?=
 =?us-ascii?Q?QNAVzYR7RoB9Afu9XysKGfaBLgVgXi0Dg9htWhXcQf8HV+Gk9MqwNFuyY2Qo?=
 =?us-ascii?Q?UUAOO7bhGU75m/quO/oCz5Y5peXLGWAcytygolLQVp3o1GnmxoGeNYSpIaTS?=
 =?us-ascii?Q?InnjhdPMWBmip3y6VbowXrOVfH3GAkEMXYU8ZBnPcxpm98IaqQt6SbmTCPF5?=
 =?us-ascii?Q?yqnWSyM4zBVnqpS/85XQXhUERjeG6CSW3SAkLJjDbYk3ddyfS/cFwVzxO6T3?=
 =?us-ascii?Q?uqUozBVPzDAUCt+821PDnHw0FT+GejYdbg+KULI0gHNcZ/VPYRhJqVIYC2Mb?=
 =?us-ascii?Q?0RW143CG9HDlnzS6k1a918KGs12yB64mNhpFiBwDRDTP/09VSjoqdLPMWTai?=
 =?us-ascii?Q?rhaVOlpvwoD8TQ5fLIlCm30rPgzgJ8lcH96udk2lDA+pdVqMWj7Okls2sajL?=
 =?us-ascii?Q?BvNyaWnvIlmqT3GSiMTdjtvrWwZtYrN8wVYvIcBTJSKXLxONQkBwATAjxdkI?=
 =?us-ascii?Q?Jc+DLXEVIWnIaft6I4x6fYXzVE9f5UxCxcWiBJALfSa1RSqv+QsWfixJP20p?=
 =?us-ascii?Q?5hv3iODBtFfeDrHkOR2xGnTc1PnhTLsLrnN6YO1rCjXtY/kqQ0yvVUObe3Ov?=
 =?us-ascii?Q?T0mbo/qQKVqvU8i8Ps7PwFdKvahPe8TdLpUudYx5E1qdkBvvMAf298dvDD+3?=
 =?us-ascii?Q?7WYT2RBeir+cxQCs2Ob3sczPelHH7YQOXaT2iAJNbmKCPHlR1/xnNHOG3O1U?=
 =?us-ascii?Q?xGmFoil0ImIUQmYNF1JaZFBxf2xH+cGHGWiknBZboUydTrysZpIzkqS0hMUg?=
 =?us-ascii?Q?ZGXLfII1ydU0berLvmDeVkrU783CpBD5Vz0RmzGWfZd7VOOR15mQJMyVSclL?=
 =?us-ascii?Q?OmQ+eHQv9thYo4zILn5/tac7BTZotBGyVKNmsArLU6QcKAUBFAvITmZfgMEq?=
 =?us-ascii?Q?7IxcPFSGCCrXGzFJzmgr66c2RfjVW6rBJA2ZMjnMkB4GxUEHUTBCd0YS36ax?=
 =?us-ascii?Q?JwbZX/u1mA7gF8xrHrkZGGbLx7pd5zubzqDJnOCRxo0eUttPbF7KU+zhdtbr?=
 =?us-ascii?Q?XkWGp2vDQwaZXofvuXd2WrXuEuOmCfEGAjwAso4/i2xuNyiwoqjXvr7Rykcn?=
 =?us-ascii?Q?JFh6lrVDTT9jotyLgs+4CcbfkZ4eMJXHuUWrBFVyAxCsrxDEJM17J9PsYZRu?=
 =?us-ascii?Q?zicBB6kE+DgobZa1GL6vUAsdRTonPk8Tr5g5kH5PVvvKLktJyXU3rmO+dff0?=
 =?us-ascii?Q?JOqayTvbHn0fVJiWhapZM41bj+HlaYWMSgEeGGAlTE46iumS2kDzJM9kheu+?=
 =?us-ascii?Q?3wRWYLQIXjMBCwERWIxCQ4eLqHrjadWNaUtCyoEUdj4DRbcl/JrcSwUBvVfW?=
 =?us-ascii?Q?341aO0oXIWb5GI+lmaOwi0rgLe9tW4c=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d41c6489-1ff7-4cf4-162c-08df56b1468d
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:32:30.5693 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A0EEYlB1VeeQg606TnRePHd8n8hqInlyOhCXj9KrdOiGaEfmq0hBTAYu6eU1bYVufMwuMzeS5ec8FB2sh/Wakmu/GCjNpwq2ZPl4D/zhTaE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0577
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

Add SPI_NOR_HAS_LOCK and SPI_NOR_HAS_TB to the w25q01nw-im, like the
w25q512nw parts above it, so that sf protect works on it. Wrap the
entry like its neighbours.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/mtd/spi/winbond.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/spi/winbond.c b/drivers/mtd/spi/winbond.c
index d1030959b2c..19aed307273 100644
--- a/drivers/mtd/spi/winbond.c
+++ b/drivers/mtd/spi/winbond.c
@@ -136,7 +136,11 @@ static const struct flash_info winbond_nor_parts[] = {
 	{ INFO("w25h01nw-am", 0xefa021, 0, 64 * 1024, 2048, SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ) },
 	{ INFO("w25h02nw-am", 0xefa022, 0, 64 * 1024, 4096, SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ) },
 	{ INFO("w25q01nw-iq", 0xef6021, 0, 64 * 1024, 2048, SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ) },
-	{ INFO("w25q01nw-im", 0xef8021, 0, 64 * 1024, 2048, SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ) },
+	{
+		INFO("w25q01nw-im", 0xef8021, 0, 64 * 1024, 2048,
+			SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+			SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB)
+	},
 	{ INFO("w25q02nw-im", 0xef8022, 0, 64 * 1024, 4096, SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ) },
 	{ INFO("w77q51nw", 0xef8a1a, 0, 64 * 1024, 1024, SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ | SPI_NOR_4B_OPCODES) },
 };
-- 
2.43.0

