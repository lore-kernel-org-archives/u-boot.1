Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77367606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dHD/gpsD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 53E07827C9;
	Fri, 18 Dec 2026 21:31:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PkdhWJESDwsx; Fri, 18 Dec 2026 21:31:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7C6E2827A5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797629469;
	b=BpHgEANDAXdkTpFFkOh3K+oTABlaiVlAkpEekejUZ7Q2aaTLHnJxaF/yUXc9ePEir/6l
	 MV6MtSnavJ/5M3GTRA3PdIkWk2BPW1GSRHDEB2oW/uEDiXqeuAVMCtmrP3tSknYbN+YwL
	 Js/cHtm5H2CSaj/107v1mQUwAplHtISC4yHSrHRwFN4oML+VlgDd5EC3gRKWBz33QVttY
	 LOjZErFD9ayTt6/uRMqcTRTvETYnZoDy6YLlYjRvWaMHCRw/kD8Xit48SePG9rx/ilU5j
	 9ElyTn96eV9MXz5ZMIr9/l7FCSMjmqqoVJiz/A5Zd16ClU49kGZ7pI1PF18R164B8wQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797629469;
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
	bh=Gn6OjW8vQxRRcjTkglE0lf0wpPLowIM53A/G/qz3jos=;
	b=DRfG6JTnqdEC1UFLrCRiuecCBW7h5AblKKCBMwER/pphWlP2uG3gjqEE3B8aYuoxnczw
	 DDosdXt2NEes9up+e8ZD3m8vKEJoZ4QwRqKkoZAVucipB/3xynfmffKsjpJkflyej13Fd
	 av9HD8sAsabR7EQJpHwD2TOB0+ixvSLfjOv424JC4YkTCB31GINbUD+o12QMC9IKhzIRI
	 T4zyOPCglnGnNcTgKJGpaq1vu8btk/G25+lIK4GutFaGhvn9YZ66hRcQ6XlaqyMZIKl1J
	 2S+O0/LLUN30wpW9O00fmwUtkaws8C3+zSw2IzzlaiOm9o92emf52nyi6xqFm4/fLuQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797629469;
	bh=Gn6OjW8vQxRRcjTkglE0lf0wpPLowIM53A/G/qz3jos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dHD/gpsDDwY0pZ/icRLSx9DkIfxI7Fmj113zW8Bu6IObU3ITmDhL0hW2HHl9MJgdD
	 CkkLvNEndMvwVuaj8wQjm7O4PGX99D/5iAHZr7TIO/0jemV036xbfyhMuSuYs4Od6M
	 sx0iGnn8exB+8X/3BCIh+7uFPwkgqMK3PoYhRVkcKvsDQB6vObHaMzmk1exU4XI6c1
	 H8p29x8TMyG+u3m5i5rPcGQWeaKZuqbugkMwUtsQMrrAJm/pcezipoQkzlEDf0vKoa
	 raCiJ5HfJfTX9fhXKM48841ybIKnMNOtPV4h338fWXaQl9nNqZ30MJk+JstpTEv5FK
	 ij0SSCLdGbqzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7C6E2827A5;
	Fri, 18 Dec 2026 21:31:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A67FF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:31:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EB9E582786
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:31:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eVLlIvDnD5w3 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:31:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8E884826D6
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::72c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::72c;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2072c.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::72c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8E884826D6
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:31:02 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0838.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 21:30:57 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 21:30:57 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 4/4] pinctrl: starfive: Add the JHB100 ADC and eMMC domains
Date: Sat, 19 Dec 2026 05:30:34 +0800
Message-ID: <20261218213034.3992554-5-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218213034.3992554-1-joshua.yeong@starfivetech.com>
References: <20261218213034.3992554-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0020.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::9) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0838:EE_
X-MS-Office365-Filtering-Correlation-Id: 2be42484-a416-4676-9059-08df5d4e3432
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|22082099003|261026121527099003|38350700014|10067099003|56012099006|261021123027099003|261022113327099003|261028144727099003|261026130827099003|261021133027099003|261021130227099003|261026140227099003|261022105027099003|261026135527099003|261021135927099003|261102123227099003|261022115727099003|261021121427099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: m/dMtWc8FZwsXBpenUADHVz7Y33cX8YNXz0UwarfpG3QF7zYBGmgxLFhG3BFfIhfny1k+C+Va059AnAICBjoo8aFszxyh3wqYtUVXOsvWKCpdc6CMk5u7xTS9io4PaLHuFQFZmZFgTZqgfMa8nFgX/rVynms4+7gOG8Y2mxQxFXYjDG6d6v4rWTjdMGw1Wi+7LvSxEqe7GWbig5MdRcA5bg1My5zspGUHmycbdUu/jprWWAtMT2y6SilFRjm+XUppd2zGr+r8aZRQChdyNhEa5zJPaonTYedk9nEQddHYFROr47zCWPaSkD0KddkIsi8R09cFuuB4Db3+toGwgswWmf+HL4Bke8N7mFKz3ZlBzUFKfe+ZJIEEcmap/bIn3HqeKFVdPR7MZM/ZPucaAdVGAsCKWFRtZJBQM/GrDxR6IBijvTykiPlx1piTRtsJ1M2lBFrjrAfoI2M8vyZLbiYig8BcNmkWuFUvi8fduKKjsNgYkeR+hpSRSkZ0JCQOrkDApFB3ctVreaPlNXgzj256CwqxuzOYRXg7NeJwIAdWxgKtogC3gz6xc9ruqLREoVN
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(22082099003)(261026121527099003)(38350700014)(10067099003)(56012099006)(261021123027099003)(261022113327099003)(261028144727099003)(261026130827099003)(261021133027099003)(261021130227099003)(261026140227099003)(261022105027099003)(261026135527099003)(261021135927099003)(261102123227099003)(261022115727099003)(261021121427099003)(261022075727099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QBZrNWIDBafsilBgiIzX6m08zEO/cjxsL1luRET68MYORfrnx5DNkheFpI3T?=
 =?us-ascii?Q?X7fbiDa5MCK+h0lMf8Sj32u4y9oo97v96dxJRPJj8GFIgrfctErAFhhqDCrQ?=
 =?us-ascii?Q?wSz9nwydDNrEirwixRGOrK80wx+4c9fQX1QzY+lIFcPV03Z/Qe4Xd/1CUm6D?=
 =?us-ascii?Q?3imHr6fH+bQ8bQ8krGu9x8SJY7C487ZUfBM0E/4STBykeX/G95kywFKl7hEt?=
 =?us-ascii?Q?3YmxPmo6TH6zIczv1JySoobsQ0M+FCYzVjT1NXFhBl96bQjrk7meYRB0qkSt?=
 =?us-ascii?Q?xmirLXKC1HyrON9+byrx3uC9/Q9s67XKqMK3uuDfafGVfEdXe4OqevutxfjP?=
 =?us-ascii?Q?mmxragXu2MLji6Wi3YBUDzk61Wcd0yy/09asB97veAJZNqgqpjYQtfyfKTMH?=
 =?us-ascii?Q?V+B1KOXnDoREdaVRvw01L4g3xNlKtLNQd+8nyXWsFx3/J3pQqhm5EoVk/eiT?=
 =?us-ascii?Q?Njfbvmd/xACnjH/3Apca2AOyNCKx/nrUAp1oE4bYlg6yPqJb0c+wWuU2NpXo?=
 =?us-ascii?Q?SCpCvDM//gAB3HsmUzik372mddIP3cRK/PTZNVgqPrAk/MJNRYbnQmrjeaZG?=
 =?us-ascii?Q?pUypc6LHYe8m8g5LKc3RwveNaaD24CRrkdg7+aUHVkP8kKWHfAzvz1tPoN++?=
 =?us-ascii?Q?nnhrsv091WwnLkAG33uw4DkF6ux0s5jDR9g6FOqUTlXWbUJRPDA11co1ktwJ?=
 =?us-ascii?Q?gu3GTF1t+IsVe92p6RXp4LwHKjpZiq9wzdRVDiW8Gi2B219u9njEV7w4e8Mj?=
 =?us-ascii?Q?mfjMfa2TzBvrtdgMq9TBmnwL8T0GVOITYV74PdykcbG89E9Jur4d/CZ8x3fr?=
 =?us-ascii?Q?fQflt530NX/rn+IqPrHzibAlutokvkWfEOINFh+r51QpYGyz+fxfXfvGMhev?=
 =?us-ascii?Q?Bt2dqJrB92h7ElnLLoB7EIMg3rPpnYn4cfnRei8JpPHeBA5kD7oeMgPs3NhQ?=
 =?us-ascii?Q?EH3BDr0huNPBoICikW82l0Vc2rpyjPLiuaY6fMlI8VEB6QiORqBk4O4DtVA6?=
 =?us-ascii?Q?deGdwE6woyjd4/WJO+FP+A/gInae09ym1kFz6+r5sOCNI6WDl5JQYoy9/tID?=
 =?us-ascii?Q?1Oix7ggbllR/H5Tlxob+vJVwBHCA/5TuUbUK4gj08j6e/MPUUY4iPbCD6N5J?=
 =?us-ascii?Q?OmJVin+aopym04SKGXywFSp3nKIhK7X4xinJkguH/RU2pSkYS3BUJbJLAQ+u?=
 =?us-ascii?Q?NuDYaE4UE0Sk30FehIsCr/sLzG3lP5ZPxUbv1jegt73CLzFYaqvnsE5VFPEI?=
 =?us-ascii?Q?UlewCy9s6iotRK8f2TuB9R2O3xuZTloeLm0NrzJxwqpjgJGt5whDNWw3d2mr?=
 =?us-ascii?Q?xhB9RzNz3Q866+U48KPYWRolhQUlTnPNHiwmTIofzvqxNOV2ORq2yOb33bcB?=
 =?us-ascii?Q?SIBnvRUw6CBqvs7zPgXZ55snyuXL8HwHPPCvfmz2Cep5D8z4bk1TC+Gy01YF?=
 =?us-ascii?Q?ey+oB2xJxOHPbMwNr6hSaST0fjBv1T95qoFEf/9whjiDR7jn6AeR9cfHxpPo?=
 =?us-ascii?Q?Tcs9EZaCil40pHC9Wen6IuRJ1cejtmz0uYUQPJkZAOLCqXmqOycvZ1Lhzrf0?=
 =?us-ascii?Q?ur3oVzQFI0p1TFgmxvtpWB6JPnbsdqIf7ZxB5dUGKkgAnd4jQLVsaq85mnJf?=
 =?us-ascii?Q?3vwLzaahYRvi713+YQoozeiKkwBGXhOhDqppfZPZ2GDqsfG1KpINzDH7FZjS?=
 =?us-ascii?Q?W1Ad/jIQTd/Hnje10zqtlR7F6AeOVG49+xqrntHDOixwOf27f/9gCFoX1ybr?=
 =?us-ascii?Q?l/i5alOb5S8UUp0ODktqUyfG10Rfw2g=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2be42484-a416-4676-9059-08df5d4e3432
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:30:57.6547 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y0rZhfbGAsP9udPnjP2eUbbyivjMgpVlXWdThLJQ6lkoLIHdIhkxgnuAlVLf1fvcLbJdRfIeeO1LJIvfGnoNIh56ZBynH1QuleWQRNqGZ5U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0838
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

Add the pin tables of the two JHB100 ADC domains and of the eMMC
domain. The eMMC domain is also built for SPL; the ADC domains are only
built for U-Boot proper.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/pinctrl/starfive/Makefile             |   3 +
 .../starfive/pinctrl-starfive-jhb100-adc0.c   | 111 ++++++++++++++++++
 .../starfive/pinctrl-starfive-jhb100-adc1.c   | 111 ++++++++++++++++++
 .../starfive/pinctrl-starfive-jhb100-emmc.c   | 109 +++++++++++++++++
 4 files changed, 334 insertions(+)
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-adc0.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-adc1.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-emmc.c

diff --git a/drivers/pinctrl/starfive/Makefile b/drivers/pinctrl/starfive/Makefile
index cf89384450b..491a1a49c65 100644
--- a/drivers/pinctrl/starfive/Makefile
+++ b/drivers/pinctrl/starfive/Makefile
@@ -8,10 +8,13 @@ obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-bmcperiph0.o
 obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-bmcperiph1.o
 obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-sys0.o
 obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-sys2.o
+obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-emmc.o
 ifndef CONFIG_SPL_BUILD
 obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-bmcperiph2.o
 obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-bmcperiph2-pok.o
 obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-bmcperiph3.o
 obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-sys0h.o
 obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-sys1.o
+obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-adc0.o
+obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-adc1.o
 endif
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-adc0.c b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-adc0.c
new file mode 100644
index 00000000000..7534a0023be
--- /dev/null
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-adc0.c
@@ -0,0 +1,111 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Pinctrl / GPIO driver for StarFive JHB100 SoC ADC0 controller
+ *
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <dm/device_compat.h>
+#include <dm/read.h>
+#include <linux/io.h>
+
+#include "pinctrl-starfive-jhb100.h"
+
+#define JHB100_ADC0_NGPIO		8
+#define JHB100_ADC0_PADCFG_BASE		0x00
+
+/* registers */
+#define JHB100_ADC0_GPIO_O_SEL		0x020
+#define JHB100_ADC0_GPIO_OEN_SEL	0x024
+#define JHB100_ADC0_GPIOIN		0x028
+#define JHB100_ADC0_FUNC_SEL		0x02c
+
+#define JHB100_ADC0_GPIOEN0		0x030
+#define JHB100_ADC0_GPIOIS0		0x034
+#define JHB100_ADC0_GPIOIC0		0x038
+#define JHB100_ADC0_GPIOIE0		0x03c
+#define JHB100_ADC0_GPIOIHL0		0x040
+#define JHB100_ADC0_GPIOIBE0		0x044
+#define JHB100_ADC0_GPIOIEV0		0x048
+#define JHB100_ADC0_GPIOIRTE		0x04c
+
+static const struct jhb100_gpio_func_sel
+	jhb100_adc0_func_sel[8] = {
+	[0]	= { 0x2c,	0,	3 },
+	[1]	= { 0x2c,	2,	3 },
+	[2]	= { 0x2c,	4,	3 },
+	[3]	= { 0x2c,	6,	3 },
+	[4]	= { 0x2c,	8,	3 },
+	[5]	= { 0x2c,	10,	3 },
+	[6]	= { 0x2c,	12,	3 },
+	[7]	= { 0x2c,	14,	3 },
+};
+
+static void jhb100_adc0_init_hw(struct udevice *dev)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+
+	/* mask all GPIO interrupts */
+	writel(0U, priv->base + JHB100_ADC0_GPIOEN0);
+	/* clear all interrupts */
+	writel(0U, priv->base + JHB100_ADC0_GPIOIC0);
+}
+
+static int jhb100_adc0_get_padcfg_base(struct udevice *dev, u32 pin)
+{
+	if (pin < JHB100_ADC0_NGPIO)
+		return JHB100_ADC0_PADCFG_BASE;
+	puts("Not a valid adc0 pin number!\n");
+	return -1;
+}
+
+static const struct jhb100_pinctrl_soc_info jhb100_adc0_pinctrl_info = {
+	.npins				= ARRAY_SIZE(jhb100_adc0_func_sel),
+	.ngpios				= JHB100_ADC0_NGPIO,
+	.name				= "ADC0_GPIO",
+	.gpio_o_sel_reg_base		= JHB100_ADC0_GPIO_O_SEL,
+	.gpio_o_sel_mask		= GENMASK(0, 0),
+	.gpio_oen_sel_reg_base		= JHB100_ADC0_GPIO_OEN_SEL,
+	.gpio_oen_sel_mask		= GENMASK(0, 0),
+	.gpio_func_sel_reg_base		= JHB100_ADC0_FUNC_SEL,
+	.gpio_func_sel_mask		= GENMASK(1, 0),
+	.gpioin_reg_base		= JHB100_ADC0_GPIOIN,
+	.func_sel			= jhb100_adc0_func_sel,
+	.gpio_init_hw			= jhb100_adc0_init_hw,
+	.get_padcfg_base		= jhb100_adc0_get_padcfg_base,
+	.debouce_width_mask		= GENMASK(31, 15),
+	.is_vga_adc_pad			= true,
+};
+
+static int jhb100_adc0_pinctrl_probe(struct udevice *dev)
+{
+	struct jhb100_pinctrl_soc_info *info =
+		(struct jhb100_pinctrl_soc_info *)dev_get_driver_data(dev);
+	int ret;
+
+	ret = starfive_pinctrl_enable_clk_reset(dev);
+	if (ret)
+		return ret;
+
+	return starfive_pinctrl_probe(dev, info);
+}
+
+static const struct udevice_id jhb100_adc0_pinctrl_ids[] = {
+	{
+		.compatible = "starfive,jhb100-adc0-pinctrl",
+		.data = (ulong)&jhb100_adc0_pinctrl_info,
+	},
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(jhb100_adc0_pinctrl) = {
+	.name		= "starfive-jhb100-sys-pinctrl-adc0",
+	.id		= UCLASS_PINCTRL,
+	.of_match	= jhb100_adc0_pinctrl_ids,
+	.priv_auto	= sizeof(struct starfive_pinctrl_priv),
+	.ops		= &starfive_pinctrl_ops,
+	.probe		= jhb100_adc0_pinctrl_probe,
+	.bind		= starfive_pinctrl_bind,
+};
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-adc1.c b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-adc1.c
new file mode 100644
index 00000000000..fc70b3da66d
--- /dev/null
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-adc1.c
@@ -0,0 +1,111 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Pinctrl / GPIO driver for StarFive JHB100 SoC ADC1 controller
+ *
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <dm/device_compat.h>
+#include <dm/read.h>
+#include <linux/io.h>
+
+#include "pinctrl-starfive-jhb100.h"
+
+#define JHB100_ADC1_NGPIO		8
+#define JHB100_ADC1_PADCFG_BASE		0x00
+
+/* registers */
+#define JHB100_ADC1_GPIO_O_SEL		0x020
+#define JHB100_ADC1_GPIO_OEN_SEL	0x024
+#define JHB100_ADC1_GPIOIN		0x028
+#define JHB100_ADC1_FUNC_SEL		0x02c
+
+#define JHB100_ADC1_GPIOEN0		0x030
+#define JHB100_ADC1_GPIOIS0		0x034
+#define JHB100_ADC1_GPIOIC0		0x038
+#define JHB100_ADC1_GPIOIE0		0x03c
+#define JHB100_ADC1_GPIOIHL0		0x040
+#define JHB100_ADC1_GPIOIBE0		0x044
+#define JHB100_ADC1_GPIOIEV0		0x048
+#define JHB100_ADC1_GPIOIRTE		0x04c
+
+static const struct jhb100_gpio_func_sel
+	jhb100_adc1_func_sel[8] = {
+	[0]	= { 0x2c,	0,	3 },
+	[1]	= { 0x2c,	2,	3 },
+	[2]	= { 0x2c,	4,	3 },
+	[3]	= { 0x2c,	6,	3 },
+	[4]	= { 0x2c,	8,	3 },
+	[5]	= { 0x2c,	10,	3 },
+	[6]	= { 0x2c,	12,	3 },
+	[7]	= { 0x2c,	14,	3 },
+};
+
+static void jhb100_adc1_init_hw(struct udevice *dev)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+
+	/* mask all GPIO interrupts */
+	writel(0U, priv->base + JHB100_ADC1_GPIOEN0);
+	/* clear all interrupts */
+	writel(0U, priv->base + JHB100_ADC1_GPIOIC0);
+}
+
+static int jhb100_adc1_get_padcfg_base(struct udevice *dev, u32 pin)
+{
+	if (pin < JHB100_ADC1_NGPIO)
+		return JHB100_ADC1_PADCFG_BASE;
+	puts("Not a valid adc1 pin number!\n");
+	return -1;
+}
+
+static const struct jhb100_pinctrl_soc_info jhb100_adc1_pinctrl_info = {
+	.npins				= ARRAY_SIZE(jhb100_adc1_func_sel),
+	.ngpios				= JHB100_ADC1_NGPIO,
+	.name				= "ADC1_GPIO",
+	.gpio_o_sel_reg_base		= JHB100_ADC1_GPIO_O_SEL,
+	.gpio_o_sel_mask		= GENMASK(0, 0),
+	.gpio_oen_sel_reg_base		= JHB100_ADC1_GPIO_OEN_SEL,
+	.gpio_oen_sel_mask		= GENMASK(0, 0),
+	.gpio_func_sel_reg_base		= JHB100_ADC1_FUNC_SEL,
+	.gpio_func_sel_mask		= GENMASK(1, 0),
+	.gpioin_reg_base		= JHB100_ADC1_GPIOIN,
+	.func_sel			= jhb100_adc1_func_sel,
+	.gpio_init_hw			= jhb100_adc1_init_hw,
+	.get_padcfg_base		= jhb100_adc1_get_padcfg_base,
+	.debouce_width_mask		= GENMASK(31, 15),
+	.is_vga_adc_pad			= true,
+};
+
+static int jhb100_adc1_pinctrl_probe(struct udevice *dev)
+{
+	struct jhb100_pinctrl_soc_info *info =
+		(struct jhb100_pinctrl_soc_info *)dev_get_driver_data(dev);
+	int ret;
+
+	ret = starfive_pinctrl_enable_clk_reset(dev);
+	if (ret)
+		return ret;
+
+	return starfive_pinctrl_probe(dev, info);
+}
+
+static const struct udevice_id jhb100_adc1_pinctrl_ids[] = {
+	{
+		.compatible = "starfive,jhb100-adc1-pinctrl",
+		.data = (ulong)&jhb100_adc1_pinctrl_info,
+	},
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(jhb100_adc1_pinctrl) = {
+	.name		= "starfive-jhb100-sys-pinctrl-adc1",
+	.id		= UCLASS_PINCTRL,
+	.of_match	= jhb100_adc1_pinctrl_ids,
+	.priv_auto	= sizeof(struct starfive_pinctrl_priv),
+	.ops		= &starfive_pinctrl_ops,
+	.probe		= jhb100_adc1_pinctrl_probe,
+	.bind		= starfive_pinctrl_bind,
+};
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-emmc.c b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-emmc.c
new file mode 100644
index 00000000000..b5886b91eb8
--- /dev/null
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-emmc.c
@@ -0,0 +1,109 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Pinctrl / GPIO driver for StarFive JHB100 SoC eMMC controller
+ *
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <dm/device_compat.h>
+#include <dm/read.h>
+#include <linux/io.h>
+
+#include "pinctrl-starfive-jhb100.h"
+
+#define JHB100_EMMC_NGPIO		12
+#define JHB100_EMMC_PADCFG_BASE		0x00
+
+/* registers */
+#define JHB100_EMMC_GPIO_O_SEL		0x030
+#define JHB100_EMMC_GPIO_OEN_SEL	0x034
+#define JHB100_EMMC_GPIOIN		0x038
+#define JHB100_EMMC_FUNC_SEL		0x03c
+
+#define JHB100_EMMC_GPIOEN0		0x040
+#define JHB100_EMMC_GPIOIS0		0x044
+#define JHB100_EMMC_GPIOIC0		0x048
+#define JHB100_EMMC_GPIOIE0		0x04c
+#define JHB100_EMMC_GPIOIHL0		0x050
+#define JHB100_EMMC_GPIOIBE0		0x054
+#define JHB100_EMMC_GPIOIEV0		0x058
+
+static const struct jhb100_gpio_func_sel
+	jhb100_emmc_func_sel[12] = {
+	[0]	= { 0x3c,	0,	1 },
+	[1]	= { 0x3c,	2,	1 },
+	[2]	= { 0x3c,	4,	1 },
+	[3]	= { 0x3c,	6,	1 },
+	[4]	= { 0x3c,	8,	1 },
+	[5]	= { 0x3c,	10,	1 },
+	[6]	= { 0x3c,	12,	1 },
+	[7]	= { 0x3c,	14,	1 },
+	[8]	= { 0x3c,	16,	1 },
+	[9]	= { 0x3c,	18,	1 },
+	[10]	= { 0x3c,	20,	1 },
+	[11]	= { 0x3c,	22,	1 },
+};
+
+static void jhb100_emmc_init_hw(struct udevice *dev)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+
+	/* mask all GPIO interrupts */
+	writel(0U, priv->base + JHB100_EMMC_GPIOEN0);
+	/* clear all interrupts */
+	writel(0U, priv->base + JHB100_EMMC_GPIOIC0);
+}
+
+static int jhb100_emmc_get_padcfg_base(struct udevice *dev, u32 pin)
+{
+	if (pin < JHB100_EMMC_NGPIO)
+		return JHB100_EMMC_PADCFG_BASE;
+	puts("Not a valid eMMC pin number!\n");
+	return -1;
+}
+
+static const struct jhb100_pinctrl_soc_info jhb100_emmc_pinctrl_info = {
+	.npins				= ARRAY_SIZE(jhb100_emmc_func_sel),
+	.ngpios				= JHB100_EMMC_NGPIO,
+	.name				= "EMMC_GPIO",
+	.gpio_o_sel_reg_base		= JHB100_EMMC_GPIO_O_SEL,
+	.gpio_o_sel_mask		= GENMASK(0, 0),
+	.gpio_oen_sel_reg_base		= JHB100_EMMC_GPIO_OEN_SEL,
+	.gpio_oen_sel_mask		= GENMASK(0, 0),
+	.gpio_func_sel_reg_base		= JHB100_EMMC_FUNC_SEL,
+	.gpio_func_sel_mask		= GENMASK(1, 0),
+	.gpioin_reg_base		= JHB100_EMMC_GPIOIN,
+	.func_sel			= jhb100_emmc_func_sel,
+	.gpio_init_hw			= jhb100_emmc_init_hw,
+	.get_padcfg_base		= jhb100_emmc_get_padcfg_base,
+	.is_emmc_pad			= true,
+	.debouce_width_mask		= GENMASK(16, 0),
+};
+
+static int jhb100_emmc_pinctrl_probe(struct udevice *dev)
+{
+	struct jhb100_pinctrl_soc_info *info =
+		(struct jhb100_pinctrl_soc_info *)dev_get_driver_data(dev);
+
+	return starfive_pinctrl_probe(dev, info);
+}
+
+static const struct udevice_id jhb100_emmc_pinctrl_ids[] = {
+	{
+		.compatible = "starfive,jhb100-emmc-pinctrl",
+		.data = (ulong)&jhb100_emmc_pinctrl_info,
+	},
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(jhb100_emmc_pinctrl) = {
+	.name		= "starfive-jhb100-sys-pinctrl-emmc",
+	.id		= UCLASS_PINCTRL,
+	.of_match	= jhb100_emmc_pinctrl_ids,
+	.priv_auto	= sizeof(struct starfive_pinctrl_priv),
+	.ops		= &starfive_pinctrl_ops,
+	.probe		= jhb100_emmc_pinctrl_probe,
+	.bind		= starfive_pinctrl_bind,
+};
-- 
2.43.0

