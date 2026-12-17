Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD785606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 11:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=g7U9p2Oy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF29E60F08;
	Thu, 17 Dec 2026 11:52:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IvMVxT14XdjO; Thu, 17 Dec 2026 11:52:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F13DA60ED2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797508352;
	b=IyLmK9NbiOdbU2LoHjndvFRfPjEWVauZo1mvM/lvgMtF/14xvwedzd9QK/KMs5G+Gc1F
	 NQaO1JAZeNoVHl7CBFNEPSaulc2Xa00JR5EqsmQmSC11a9xproskHk3Oyqs3n5Ytd2RVq
	 CG73LdGRbfLlL0WkGirj2dzi2YhgORpqCvNpHcj5KmwCC41wBHYK2rBnorR2ggKI0AS3C
	 Rtb9YVbaM2ifambXtVDEww0sP7hv3FYR+UmCgg+wbbvh5d4YIt8YHZMtt0CoZPv8LSjIO
	 jTc49rYB6MPom3STVVAX6+IMMoF2xxfMIgjP7y1oOjX1Zy5dHeW1r2jI6YvekYVC+wA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797508352;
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
	bh=D1bGEYsvdaS56J9nVVI6s+3JPwu3ppyMlYKyMdJRgw4=;
	b=MDy0XcMEumxjtfZxVkbXLgb0ZAWRYFvm9vVplAq5NftkKBKS2jWyq/kp9vaDhB80ShKf
	 jVdwTyn09MnzUzuOKfyKmNasVEIz3CiN1P8zDB052o321iX6ZbrMVeNghpspalWkpLlbj
	 uMKANnxY/i3n+bXGve5aRu9LDr8uQl7tZ3DupCV7Nt8Yqk+ToZjYxyPemcEoX1hcWTSed
	 p/m0Ld2O2q/bUsWmxe8Kzt0v0p+hmupti+XV8v2Pa+YOS5S1cuhybzdcn7ylhpG3oAIeM
	 Ins3Nu8q3YRLm5YCDbARaGNvjeiel1RkgB2g3U3iZloTwwDohtAcIYXIirbbXRWMA/g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797508352;
	bh=D1bGEYsvdaS56J9nVVI6s+3JPwu3ppyMlYKyMdJRgw4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g7U9p2Oy+MmNToePyh4ASsqTn+rN9rOZ2UA2ap8Ywklnl/yraAn/6hsunMhtDbQb+
	 XwjSfOMnp1xNakNkVoXZkwqjKDrnVa01AQslDgrAj3fgbo4Dx4J2QJCtbOalp7D+hz
	 /wodsH3fL9/tiT6pN/cma1WTkvNcAzMNxxgZp5f6whyKiaWCqCJLjnBWPEgrox2ODh
	 XVwaFovPlpaSPZhMVTgE3W/n8GMQc1yvbiRM47eQFOjs+QhfLabwiYD6OYE5iRkrl9
	 s46I1MH9ltZ6LRcUHfxGLucdLxd/g5VhVQdlIVlrLJS1tTVlh+eQ1wTWlQl1C5Fr/I
	 Ph3uqI/ltB3+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F13DA60ED2;
	Thu, 17 Dec 2026 11:52:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 21D431836
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:52:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1272D40C62
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:52:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4GOpf8rbuPGL for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 11:52:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AFA424071F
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
 by smtp2.osuosl.org (Postfix) with ESMTPS id AFA424071F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:52:27 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0581.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:13::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 11:52:14 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 11:52:14 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, jerome.forissier@arm.com, Frank.Sae@motor-comm.com,
 pro@denx.de, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 1/3] net: dwc_eth_qos: Fix the FDT_64BIT guard in the
 invalid address message
Date: Thu, 17 Dec 2026 19:51:41 +0800
Message-ID: <20261217115145.398841-2-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2568adf7-3700-41f7-54f3-08df5c3430e9
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|52116014|376014|1800799024|23010399003|56012099006|18002099003|22082099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: r+QOVITgHLP7FiwFYaRpQGjICNBSc7n368xOGS9C1bfKFiPMDB7Tt7HAG5h29I4ZaSexryBDk2mHzRrc9SUa2iQ5x+QogyPBSVlL2mji9p7UKSdc3aPAr/2OANtiayJSKQtC+YDmGr/CiaToXz3boe0dog57d6Fsft8gu9hDUtzvfCGD1Tg9ajeKOulX1hklEE3f63DwNXxykvMFtLxOZWfaBINzXt00WRECk6qGOgeRL4B3CvPANWTl5PRoK0rSQi5XfMWISEvP0TPb/XiAoflp/K/yENQbwGJIKV6r0b+7qAWCfVea8JwkwZoYdkIWcncUAzfl2SOQ+ymPxaLIG0+SeyHuu7/o0GAoflKKlHihMxaW1CKVF5i2qnTUX9hUyhTxAEEJUL2W2FzU0Vz0axWS2guUQPVNppOAD+rAJMdQOPKn68sB9r+LClgr6qFFkTZ2caHGI/PNV3Kwz5jHocSG9Xi5XGtn0MIFWikWsDImlGV1Ung6u1MOEfjaJOrOOj/66aAr57tf84C/GX/yKxTaQPrzcRljYYEKfI2T6BhIDMGSvQIrtgxElW4ddxRs
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(52116014)(376014)(1800799024)(23010399003)(56012099006)(18002099003)(22082099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0UZ0/1A+bE9hf6U4lxHcEnzKC9RmAgJczX6fmlzV+noTg2Qc1ILNQzqCCO8P?=
 =?us-ascii?Q?SmN05kolohKH5HeOgSanPlZN6AE6t8VSNrVFYRbL3gPT6MSJik9h+r8sEv4f?=
 =?us-ascii?Q?HmOiX5XOokApBGTFr384PnIJ0dY9PBIgJuSLqIk2vRvNVeCRJaSB57uXdZz+?=
 =?us-ascii?Q?mNC4NXTZIxBP/zwcw0Utg9ojM8EybhwmQDTOXmjflZYRoQ8Ht+y5EeGWDpCb?=
 =?us-ascii?Q?lubmiGlQ6gEH2kl3Gmq7Hmb2pM0b/5H75Os1wTUeSSXagKNBMVSuzpGDMgny?=
 =?us-ascii?Q?wKByefIaXwwAm0tP5BRc39aJkq0PkNoxNduo7PiKIRSUo0uRGqDjNTnN3t3m?=
 =?us-ascii?Q?SUAzeClbY7G7bwN5kkFdhZdLYLTiDhhphjCrdMjjXnmi5UgnJtQ7VKzLzPaY?=
 =?us-ascii?Q?jn1jqn3PBu3nfPhGNR/Ctj9cW0bJAXKxlRdatjD/nu9fHHTj0P2afyZ9pVP0?=
 =?us-ascii?Q?7Fdn5MqMQglmSOXUPm/3XEHWwG9h9QU1r/LeGNEgmKDmvCppYKwFzjMqXODT?=
 =?us-ascii?Q?BNQlFHMTPKnrtYxx5dWb8X/bkqyGf1NBsZyYj7aVRLkkHUnbCRXUxyFGuwpn?=
 =?us-ascii?Q?PoUQKQwECyCt7TWeKkKdxGHRPrZhZZlw2LUX2crs7Vz1zQ+g7WRI/8AcuX/G?=
 =?us-ascii?Q?jM1G8aMOs5ZUNINb0FidgU6xuWx84rzOshNsJDVL0MehOQyzWhWJTu4qnG/6?=
 =?us-ascii?Q?grXHJ4WwbnmosES1Khr1YNV1R6gIIJ0bx6twgJ1YB5qPmIzFJd9Xa1ba40xQ?=
 =?us-ascii?Q?6W2yRqAJrFN96DBEreAkZ9ZGmTQpUXDvxVBV+lNrtxWrzsxZIouDTgg588LZ?=
 =?us-ascii?Q?h4CebCip1XmZiv/EvVSoJZXeqg5ss+b/Mp0r47S2F6cgM0t8S4HPn0lNYU/r?=
 =?us-ascii?Q?bKLCtENgxiFip9MkMpAIriK/t74Yd69LacP8cpwroJSpzMzBfdKAvnjAVgo6?=
 =?us-ascii?Q?o/+YHQWJWhw+I4RlmLUp/9jr+bFJaa2PDdPDvmDqLahQKbPitxNeZQB7gji0?=
 =?us-ascii?Q?f2q3YZDWUT6IKYretx5acUyT3JTaOYu9MT8sxsXPYinb297EfFpKBJDN7SZs?=
 =?us-ascii?Q?j8rcPbGhpZOVf2gdGZNsXjkizks3hPqVAGfWHwLTH/doH4pHyWixrhXkXf3Y?=
 =?us-ascii?Q?wTEU0C8EvtACox0KHNuaPsmEC4TetYXWifO/pf9LV0zmtKrWqKXioh7VHl1Q?=
 =?us-ascii?Q?FBaYYC80NBR/KqgqaP+eLS0B8D/lgPsyuXu8cou6Ga7Gs8I1tdG7CvOdOUk4?=
 =?us-ascii?Q?6crm673DaGuM3tz1JfEVFCPsmRHZ+3679raqQ9U3uponHwvfmH2DodjA82ww?=
 =?us-ascii?Q?A45uoZ8jJShbYBX2gLw6igOG79SXUQSTyQYzpNjIky5xfS9zNLkUI2S91pFi?=
 =?us-ascii?Q?tIMVwzODzfufOgm3hNfIrOxRf0y0IEqZf1yeNAhmKELtWDoGczqcdwP7Z7jE?=
 =?us-ascii?Q?7w7X28JjH8ObfN6kO6ukFtYX2w63ISXnK1KvGI6qUY0t9A/1Kxdp+a9Gdr16?=
 =?us-ascii?Q?lGjwHy5POCpOSmD2JgD/7f9YsQ87qyKDcSYh474/aDzvrfwXtrjVHSX107mX?=
 =?us-ascii?Q?X4YMcEV1zr/2ecRglgXvD0bxxxRGMTd4n+e870DafxD0x2P34TvEw+NnMhy6?=
 =?us-ascii?Q?ZoYzD0/5L1rwAG185AWrfj+aeYgtnbjIWPMEaaE4KbMlKctwKXeN0tgrvCAt?=
 =?us-ascii?Q?GJXk/eBI9pMmXvYjdErrtExOMbMk4CbqzBBtDheqjf4jYB0WxyDF7Um09TiJ?=
 =?us-ascii?Q?zbclghniVFWKzNQ3DEmtLbL90RFdUx8=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2568adf7-3700-41f7-54f3-08df5c3430e9
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:52:14.0163 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7PVRsMRlVhVIbkvvs/CuowLKUlG6DHwwz16NsyHkgxqhFm0bUMOm71ZIg48D2w2h1MkbUDXzy1zKjFEdyGkHA/I56E0msi293jYddLIcqWY=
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fdt_addr_t is 64 bits wide whenever CONFIG_FDT_64BIT is set, in SPL as
in U-Boot proper. The invalid address message picks its printf format
with CONFIG_IS_ENABLED(FDT_64BIT) instead, which in an SPL build tests
CONFIG_SPL_FDT_64BIT, a symbol that does not exist. An SPL build with
FDT_64BIT and this driver therefore passes the 64-bit address to %x:

  drivers/net/dwc_eth_qos.c:1422:30: warning: format '%x' expects argument of type 'unsigned int', but argument 2 has type 'fdt_addr_t' {aka 'long long unsigned int'} [-Wformat=]

Test CONFIG_FDT_64BIT, the symbol that include/fdtdec.h uses to pick
the type.

Fixes: beabef651139 ("net: dwc_eth_qos: Adapt probe() for PCI devices")
Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
(no changes since v1)

 drivers/net/dwc_eth_qos.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dwc_eth_qos.c b/drivers/net/dwc_eth_qos.c
index e7cf68d011c..35ad0ccbd84 100644
--- a/drivers/net/dwc_eth_qos.c
+++ b/drivers/net/dwc_eth_qos.c
@@ -1416,7 +1416,7 @@ static fdt_addr_t eqos_get_base_addr_common(struct udevice *dev, fdt_addr_t addr
 	struct eqos_priv *eqos = dev_get_priv(dev);
 
 	if (addr == FDT_ADDR_T_NONE) {
-#if CONFIG_IS_ENABLED(FDT_64BIT)
+#if IS_ENABLED(CONFIG_FDT_64BIT)
 		dev_err(dev, "addr=0x%llx is invalid.\n", addr);
 #else
 		dev_err(dev, "addr=0x%x is invalid.\n", addr);
-- 
2.43.0

