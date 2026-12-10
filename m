Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C2D606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ayqXWu/k;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=Jn5EYVlC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D58E440D88;
	Thu, 10 Dec 2026 22:23:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ckBiu42f0D3n; Thu, 10 Dec 2026 22:23:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9BB1C40D7B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796941395;
	b=sJfndhVPDl6i6s4dYhrmMQKY5X6eEN4u1hI2eM27632i024L5pJ9v7l3CvU1Zwb97zKN
	 myghMMX7pwqkN/onudi4iIuwZGyuOf8VemuWyiWgXhyc3vgK85fh0X/quBO39bSdb15aa
	 u+e6u8aomavkFuQOYi4AVev6L3oG9xr2v8AYnBjMMinFrdmWnmLEZ3dd+7L6pXWPAQAZt
	 Vx8Z4peu5TdgYunghzMAGFE+U2Qs5yKqtyEuqdYmm+BBjKKjFdfjH+tyzazlgZl/Dtn0y
	 hwYXPi1pTXwzRXVs2agu9wNowlC5q7AZmXLLYGM/AtWIqK78XHqZyMWRezYGYlbFx4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796941395;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=pK5aVgfpG6XXq+/PJ5GFPWmHg/kz91tfUVvI6gTmzSg=;
	b=dR6S/KUsK3Jcm3jYAupaN39aferj2SLuG+4Q6M7tq/y+7Px/g1hcIGmyzYfvInK4qO00
	 yQRzD+gcy9BffdxxdHgU99yMvc9QIwTV3MujB3ncJi27NhtXmC6aCmu15L2qQ7LQmsEM0
	 U1xVXF6PY/fz+B65T5CfNQWgbShHWqx4TVWVwZnRlPCBKGnUco8WGFDgNvCR1xq1kq/Bt
	 l+XY0PbxYTqLqayq5NSmV6TDA+tYX1flyuNhPD6U4S0laoK56R4vSLg9WHCgLe8yfZQ67
	 iKfcQZyueFzc/ilbXmN/KCpF1kZ4LLguLIwnoodtgAWFer6Z27MeYSxQiYd/GEemItQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796941394;
	bh=pK5aVgfpG6XXq+/PJ5GFPWmHg/kz91tfUVvI6gTmzSg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ayqXWu/kyto4Kha6yYLHbZC79yIWlRBQHpunEexHZsTMDUY/4XEuMeqX+YmBBzYQ4
	 szI7UVghFP933cZ+LOeqEtTky+3geufaA+dDlMu6UdaiCGynKOOthryLAZ8MxBObCZ
	 M6LIWKakrmiwcCqNkr2kNKkWpKvuewyTYqvv8ckxhVOHOv/vfueTLri3Ed64ROhBYG
	 NCjYx7I14cyroWugZeXOag+u708rfJg6o+3oWJbOiFTSWGtIpntGIGm1UreIAl0xi8
	 pqzrmUKLKBYJpylph0FDiEcPUA4SyAKvofqh6ifLx3RSQU3SpFaRI3zwTL1elpIHLH
	 hThnvfpUZ16dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9BB1C40D7B;
	Thu, 10 Dec 2026 22:23:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F0222372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E242D401FE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ygBhe27e2Wec for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 20:40:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 54879401FD
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=Jn5EYVlC
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 54879401FD
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pK5aVgfpG6XXq+/PJ5GFPWmHg/kz91tfUVvI6gTmzSg=;
 b=Jn5EYVlCXBAMpftMMOSpNdQsF/VS+a9GcOmZFcW6KG0DYCg+6upRrqxXycH/Ed+xEwDAfcn3uhf2QZ/3D7EaQjxWvZQDPqLKUo0oOm7w1aCFPqzbwHdsu73nLzMoNd4D0GKI3Z7ioU5vhE7NLxCI2MNB1vxkdHP6cGNUnAW58wV6Xzp50cF2+9tPR92JdVbFU6fuU4wgmPnqJXpebsy/houziJ7GFW6Wn0/9XpVDZH44jwBl04dWCp4wTIf+zNCzkJzR+LnHqPOpyZ3DFKYacpFHK8LiYCtrofTt5xqri8FkOFGD+3HOuHHL39Zc2BHvaTbAS7dZYqbQPUuzafqN4A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by DB9PR08MB9657.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 20:40:12 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 20:40:12 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Christian Marangi <ansuelsmth@gmail.com>,
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
 Daniel Golle <daniel@makrotopia.org>, Aleksei Sviridkin <f@lex.la>,
 Zunyi Hu <roberhu001@163.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Yuho Choi <oss.patchbox@gmail.com>, Alexander Koch <akoch@initse.com>,
 Michal Simek <michal.simek@amd.com>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Akshay Belsare <akshay.belsare@amd.com>, Peng Fan <peng.fan@nxp.com>,
 Cooper Huang <cooper_huang@aspeedtech.com>,
 Mark Brown <broonie@kernel.org>, Quentin Schulz <quentin.schulz@cherry.de>,
 Cole Munz <Munzzyy1@proton.me>, Boon Khai Ng <boon.khai.ng@altera.com>,
 u-boot@lists.u-boot-project.org
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH v5 4/8] spi: spi-mem: Add a no_cs_assertion capability
Date: Thu, 10 Dec 2026 23:39:47 +0300
Message-ID: <20261210203951.1476332-5-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210203951.1476332-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261210203951.1476332-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0271.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e6::20) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|DB9PR08MB9657:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9233a49a-0a8a-4732-9720-0d5ea9f937d4
request-id: bf7b1771-2b4e-4043-a345-08df56fdc9cf
X-MS-Office365-Filtering-Correlation-Id: bf7b1771-2b4e-4043-a345-08df56fdc9cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|7416014|376014|1800799024|23010399003|366016|22082099003|38350700014|921020|261022075727099003|261028144727099003|261022105027099003|261102123227099003|261021121427099003|261009223027099003|10067099003|261026140227099003|18002099003|11063799006|56012099006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: JCop6Kd5KBd34a0hqC1ev1hyvJaP9yV7wiVV5/xc6gUZk8i0Cy/mPKW/b4tPB1HmQySCHQjLG6ZkcW93GRwcrjNZQGUHPt5vxzc5i/NcRY1cedKdHDnzuRuV3PCoAJKorwf1SP64k3McLo71TTbAwLxc+pEIY0Cf4B9HEAIksJzkYdPfQ8GVXED5Koko5BYQUZBZURFOFyU+RRGrGe9rPwIIV55OoCZjBxU28WWAX0xzs8fUaqg6NZQZJcy/kyPGJnrpy2USTFEOStK/OtOPAAHsL5K7EYMkIBCwWCzyueVSiNsVNR1cxfQ9rQdY2D97efQgwIzIX4Ngl065lQ/6MivRIyNyns0/EMUceK18d1FRK5xNdU6Kds9AkaaEZRdjVWIClDcJAOEtFMS6TSs+6r5dnpZQSjuQU1ZS78Xd+nPMEZVoF47fupNS4SAd1lGR42A9SWvZlRDFFXrbfxI+2f+Km1vWWJsyd6R/sI4/su3k9e9myM/gvU3/6BAAl6qXKa6GDnMHGAIlQfsPYz3BeSnnRRCZp7WzER8Sat22qy+IEbPXHjlYKMOM+J2PUP5PDhWnpYFfGLnKgTm/uvmFWtK2nUp3FkMw42KtKPgDpSXWFHjl5LVpZHxlpSLWEjQqXvIGksJQY/R4Cik2ItUoRE/v30LMdgWjNubECUCzz8wbp7yBvIIBdwM5tGmwvq05liUSEfKLuIWaS0oq+NwXKwGMgvovaI65pQ4/4LJwDlPa0CCsgDf+u2Z8mZJvpHN0
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(7416014)(376014)(1800799024)(23010399003)(366016)(22082099003)(38350700014)(921020)(261022075727099003)(261028144727099003)(261022105027099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003)(261026140227099003)(18002099003)(11063799006)(56012099006)(5023799004)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Xt2HmEUDt8u7T4W71DAl9HG/plOuR2st75t7sKi6b7VwYKw2MEEuv67N+Uoi?=
 =?us-ascii?Q?2dFNEORFk0kGMvXxIAjGZZ3l57Adw+I8+1AzYcLlRMeeGasTn1Q7AsFwwk+b?=
 =?us-ascii?Q?2ZjGHxs3jqVo3V427YM4zJCRiSKCiysBqNetkQp8eryj3huzaYFQol8wzFCY?=
 =?us-ascii?Q?LXvlcCxkldav06JJcz8FssDbIlJBUTi1yMnCK9Eq/hzlpXHCuzK8l38WeCeG?=
 =?us-ascii?Q?LsoTJOjCyLm6Fbs8vt6jFebsXOcYpcHrkmVT7FDHH1Fm/bhA9gged4CoVGya?=
 =?us-ascii?Q?bOoSIBH0/brPfFLMfzikuJSAabW0bgjH2gz94Mh1vq3V1+Dr/4yLUz4/9yEM?=
 =?us-ascii?Q?JR7xowsDmg4cpPxw/F7DfM6Q412OmIyuVGRovWRcJRJZWAExlnZGpUU7Izud?=
 =?us-ascii?Q?i6UoqPNlNBfRoMj4Gf2ukVO+gDwiRLuihknD8fWd6egNYBbcoUKIrY1+3ijc?=
 =?us-ascii?Q?2zu9dcCfeLbqRUvj8eTHhiRVOBEgJ+7nncQyV/lnXLhcd5F9V5YBg8sC5enw?=
 =?us-ascii?Q?8EwywUYyNzcgilc4MJfCmfkCiSNdMJPeaO+vPz4thfxz9eCwz/OFeCV1xEGf?=
 =?us-ascii?Q?N6cF+S6gVsWBhcTo7Rjh8SFk+8/lEPv6D8+Bvgwrph8WV4n/IVLyCiKM1P7L?=
 =?us-ascii?Q?USx/cK0SfAVOpQplqlh6KhAHYOgA+X/5o2c7AiVrUcfiT5zprjfkS2rWT2WK?=
 =?us-ascii?Q?YSS9bPPZi2sAvHT6P6g5gbWtXoHxdBpf4zE4AzrSJKKLgIl5wwgl1KeK48tl?=
 =?us-ascii?Q?e1Rqgk27B6mLqAzmbX8x8o7hqooLzhoAcfbxi/lVuO4LUnwUxFXKmUltE0FS?=
 =?us-ascii?Q?0V4nINbvLSufbkC8pJ1+tvg9yMSQxAZc0BXIvIzxxCxocILkYkoV5JLRedYE?=
 =?us-ascii?Q?mQm2AD3AnCP8tD0IivrzI0/vHRU9O8AuW3ilAT0QmM21KZ2WA3Y1REBWRQA2?=
 =?us-ascii?Q?OGAGgT/f4vEl/d4wSLiJ39aJLMx1YlUvDrNqIA4UqzCS9ifby3v/LEglTtNK?=
 =?us-ascii?Q?6VzJGa1NvCgdECNJi2QF0yOEhjqHOeZT72UEzTzxa1oyzmaQXlLd2JhKkrkW?=
 =?us-ascii?Q?Jkpv6orNgG50noRDIntSfhwDwjq14XYYPdJWPWD0xxj+z0GWi5YTHSvrBFD/?=
 =?us-ascii?Q?Zw4P5MpP8vOng3fbkr3BZbY0MZjoosGwFsL+axAaReSqZ3I7YVzlx9dDkDX2?=
 =?us-ascii?Q?PBHaHxNU673FapA/O70/zCOdD1KNLTkx4jFNVMN+9lfLsFPyN04JlZq7Oqw4?=
 =?us-ascii?Q?4C+yqNuG/2geAvu5k7SnIhMdJKsZrd8/mJhmndrZiQfcu+Cpzyp/ryGHdQ8O?=
 =?us-ascii?Q?fxbNF+M23EcyT4CEqTVyVPEO/ilJweF+Ojydowqf34kusQbKCFyiAIIyJyGf?=
 =?us-ascii?Q?rx8tMpsVL0i0GllpWs3UqrEJDLw8Idi0oySh5d4PAu8mlovBd0f7vSzRWby/?=
 =?us-ascii?Q?TBV808hWuvteGkk/ACvU5KkBIh5qGDX1XSypucaXVNrJwb3EmpYZLMwFH3s1?=
 =?us-ascii?Q?RppGEYrsycwQEMlworsbWVT3K4d/2l6Hy6yZZj7E0wVI3nhHXgY2hYSTzhro?=
 =?us-ascii?Q?xgjoCmKlxIm8B5rW2GcHS4yaepycHZVSY2YxgHeWU4Rl2pj/IZhEDwEJ+MM6?=
 =?us-ascii?Q?CfFh1MCRNaXApLPC4vG7Rulsf9yeZVW6s7sln2Aattz9cCti5apyIQkfgd3u?=
 =?us-ascii?Q?uDrKratCJEpvkl4s/s1uHnK3CJObU2IluaPxqeRh/VflDm6cdA/XFenVqbK4?=
 =?us-ascii?Q?MauHhGSsbBKziXoE+cGd+GZX8sgAmBA=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: bf7b1771-2b4e-4043-a345-08df56fdc9cf
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:40:12.4295 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I/3hm1ORntjlkfMwOR2sJAE+sbAqzbL3rSPQkLzp6g8kKitc2pt1JzKqxFNOkd9JuKEIuQoP+uTvtU20cjwRPGroecOwh7CRwAtJY/6AgWc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB9657
X-Mailman-Approved-At: Thu, 10 Dec 2026 22:23:01 +0000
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Miquel Raynal <miquel.raynal@bootlin.com>

Some controllers are 'smart', and that's a problem.

For instance, the Cadence quadspi controller is capable of deasserting
the CS automatically whenever a too long period of time without any data
to transfer elapses.

This 'feature' combined with a loaded interconnect with arbitration, a
"long" transfer may be split into smaller DMA transfers. In this case
the controller may allow itself to deassert the CS between chunks.

Deasserting the CS stops any ongoing continuous read. Reasserting it
later to continue the reading will only result in the host getting
garbage.

In this case, the host controller driver has no control over the CS
state, so we cannot reliably enable continuous reads. Flag this
limitation through a spi-mem controller capability.

The inversion in the flag name (starting with 'no_') is voluntary, in
order to avoid the need to set this flag in all controller drivers. Only
the broken controllers shall set this bit, the default being that the
controller masters its CS fully.

Reviewed-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
[Linux commit: 38fbe4b3f66e5b8e2f2ab8e7ca3d912e1e935fe2]
Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 include/spi-mem.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/spi-mem.h b/include/spi-mem.h
index 08d854b1e52..7e85327ca48 100644
--- a/include/spi-mem.h
+++ b/include/spi-mem.h
@@ -342,12 +342,17 @@ struct spi_controller_mem_ops {
  * @swap16: Supports swapping bytes on a 16 bit boundary when configured in
  *          Octal DTR
  * @secondary_op_tmpl: Supports leveraging a secondary memory operation template
+ * @no_cs_assertion: The controller may automatically deassert the CS if there
+ *                   is a pause in the transfer (eg. internal bus contention or
+ *                   DMA arbitration on an interconnect). Features such as NAND
+ *                   continuous reads shall not be leveraged.
  */
 struct spi_controller_mem_caps {
 	bool dtr;
 	bool ecc;
 	bool swap16;
 	bool secondary_op_tmpl;
+	bool no_cs_assertion;
 };
 
 #define spi_mem_controller_is_capable(spi_ops, cap)	\
-- 
2.53.0

