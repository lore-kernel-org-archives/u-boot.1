Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B586606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VIdNY9M6;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=wxNbov4K
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5A2338227C;
	Thu, 17 Dec 2026 13:33:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SVB5PBk9D8zd; Thu, 17 Dec 2026 13:33:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BCAF88228D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514391;
	b=iu6//RKKRpbeRAOEn0FVcQSD6LhL/SEcKNh3zlbPLmZc0MNfdVqkyk5GbjSPCtyQ9Fw5
	 emeJDZ0s8ZdNWAQl/64XvznQyOEosktKHvcCwa373AfWqNnSq38wyCJ01uhjgMn9Xp9n+
	 Z0NnxcLj27Tvs3/3jnLYnW0hqDzqVkRbPKPniPp35H10sRVyLZRJgOr3jgoKkUHLfabzF
	 Q/435JVl6Fp2D5WL46xyHv3yDjBmo32FdRRJ24hfh62uWJ8TYxyiLCBniBYh2FBLtRGD/
	 3eXbW6u+dmN0XZr0F0ne5CeRtNbysmzQXjw9yeX9oB69evdr/H/pka1DRxHgEeElANw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514391;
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
	bh=AFFT0cgv8SapJt/vUn40vWvKe9c6Z/7SBszV/VQDno8=;
	b=ifUOl8lyU35nykMYnBmM0hSw6f7pXIs9Cn6ctK7kZXlY2fwtbgvg7p3E5gelLTgMC27V
	 CE+2xqBNf1TFxyA6Ffe4l8GlF5kriZGNThCC7b2XgBVYrZ9mUL+xWT9NnHEvmsLxAY22O
	 QYZWo/EI2nKKx6CUEKaCM+VYY4zze4cMAiIFEnfXMBp/Th3q5rqqD6hCKg+YbSdemhwiP
	 HrCd91gMwYJBdX8RSusZOwD+WeWMz7TpzbfM/IKNmiH78WnEZKAKRR5lqiS6zwRvBoh8r
	 WeW1pU6F3mnSVWjF5wYP+onPByLbF0wUTktWK8KafDkQ2KizOR37IHfogmoSr2HfdiQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=iopsys.eu;
	dkim=pass header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=wxNbov4K;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514391;
	bh=AFFT0cgv8SapJt/vUn40vWvKe9c6Z/7SBszV/VQDno8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VIdNY9M6TY/SwjVyIRMeFm0Vns1g6jriuKoG1gj+9ZUNTOXgWpoRc7WslpcU2Yy87
	 a8Zugtb/bBJp/tvWKQBETbQ30EsaNlhriDze4/axLFaWmEVooQMCjWYfNXsEbdaERI
	 h4EYWHupphD7+xY0TTzGmfxo+5NL9BGzpI3RTN1R/ZumdZb8jNSjGKcexLf4Z6jQxx
	 9foYxk/HWnfnaSR8PiidBFR3IzX9eZRp6246m7hi9CTocnm4B0oKU/0RG0VDgNAKj3
	 YASmFWaBBGHUjZhOcIcarmWbpjngOM0iiEfyJ/6aArmMwbH5vfE9Xec9s0XiqujIR9
	 0y/nRVx8TpGXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BCAF88228D;
	Thu, 17 Dec 2026 13:33:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 97F721836
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 89915820A7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dwiMa6Fgb8uE for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:16:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 58470820B7
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=wxNbov4K
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 58470820B7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AFFT0cgv8SapJt/vUn40vWvKe9c6Z/7SBszV/VQDno8=;
 b=wxNbov4KyxSP9P38yLTL1R500Ynaz38+7WVYk0IRcJ6/8DAydc+GfRFdearIMrwbmC1AR5tW9nzmlKnikm/SJtQMfhr22/aUZN9CaaJRMTaGDScHgIn3qZty3dllbc4FB57ZaX3Y/+Ttzx0rUKmQq3AiRfASpMSrRmqVnk2JKt3i8Diipe8uIXSavwJGr43nIga5HlUU8CnktRAGvKVU4eSbgplNz5YTzE5YPrfO3vigdVwZKw8lHiUYFkS6e32gpoDGtpSkwGHcbG/3QlPRQ+lIaLqSiQ+8L/Xz2fUysvR5dlkx1D2NEQVtiUCHIfkuajYww5HvOpYMonkaT+n+/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by VI3PR08MB432197.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:15:59 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:15:59 +0000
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
 Zunyi Hu <roberhu001@163.com>, Mark Brown <broonie@kernel.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Raymond Mao <raymond.mao@riscstar.com>, Alexander Koch <akoch@initse.com>,
 Yuho Choi <oss.patchbox@gmail.com>, Michal Simek <michal.simek@amd.com>,
 Akshay Belsare <akshay.belsare@amd.com>,
 Padmarao Begari <padmarao.begari@amd.com>, Peng Fan <peng.fan@nxp.com>,
 Cooper Huang <cooper_huang@aspeedtech.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Boon Khai Ng <boon.khai.ng@altera.com>, Cole Munz <Munzzyy1@proton.me>,
 u-boot@lists.u-boot-project.org
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH v7 1/9] spi: spi-mem: add spi-mem caps support
Date: Thu, 17 Dec 2026 13:15:39 +0300
Message-ID: <20261217101547.4063930-2-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217101547.4063930-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261217101547.4063930-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM0P190CA0001.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:208:190::11) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|VI3PR08MB432197:EE_
X-MS-PublicTrafficType: Email
client-request-id: 217bcecb-d29a-411b-8f66-fc859e0e98f9
request-id: 982532e5-cb6c-4cd8-2d48-08df5c26bec9
X-MS-Office365-Filtering-Correlation-Id: 982532e5-cb6c-4cd8-2d48-08df5c26bec9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|7416014|52116014|22082099003|261028144727099003|18002099003|921020|261009220027099003|38350700014|10067099003|261021121427099003|261022075727099003|261022105027099003|261009221727099003|261009221227099003|261021123027099003|261026121527099003|261009223327099003|261026140227099003|261009223027099003|261102123227099003|261102130727099003|5023799004|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: iR6d0rwSj/W7ey5nqAFSAAMixfEAQyJfNYC9UrgTwAfBl5QZ1/ut6bOLkCp53cTKtX8dKClDidaiaTzESksjZSoHXuR8JFNwBUOGMBvvXk5Kn9l36rbTl06cqMnYlOKNb8BGMWzOGBtEUf1SI6HWeBp/EM3OO3JOD/pLpDdivw9CD1iAppB02/BfWcImsEZ1oJZyV04huadvcq6KdeJw7AJHkUBKHrQTeORDI7A2znD0bOJ177ukbxPmtjsjPacgskr1LVQ0yuvYj8XI4cf6qXVc4KgrdIiUShymcI07I4j5UTH+Y8qmTxmJiZzizyZwzWrLsl0egYJ8w3JAlagf7mR6eTRJ4qnTFMlmWPDtHInGCwyxN/gVP0HkwE0m+dj03nw02qcltqTEXuhEUhCQpwuxLU/QSD4rpmhJZjTbumNijXwgc2/pJlCZ70yKoS5sBptWP08SUDBd6PxJ6HaTJU4chyY6WCfx3aJOPo1meLdb8tQfOIk9Fw5Rb2gWvsVyEpHi+yYDnJuK1QW3SP1uzbrgfUwwc1Q6M87C67XwzmzLyN1sCm3kQXj32xV/4rE2TvQAsA+dQ7I6BfEPyxQOji98GOYZmYsYsQyuUaygu/HjTIOonzMBq3A3TCLRMsZrEg6q/KyVzBPXyPC44ud//Qzx26DtUtxNmhDctUzNfm/7ap5DuuHCKJFDeU38l+e4iy0THQqCSOCyA3/XkoHkncoFMvBfNx5l7qIN+Aa57xpJe+DxZp/I6WGfgot+BikQ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(7416014)(52116014)(22082099003)(261028144727099003)(18002099003)(921020)(261009220027099003)(38350700014)(10067099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009221727099003)(261009221227099003)(261021123027099003)(261026121527099003)(261009223327099003)(261026140227099003)(261009223027099003)(261102123227099003)(261102130727099003)(5023799004)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nkD90iy7M1nf7sgPV2ixF/NagiiaKU78rx25YH1rO9Pdk8x4pFYIOiJ4Jlp7?=
 =?us-ascii?Q?PTbRDUUebWx+bdZTKjN6vjtcAseXGDL+Ahvqjn68VOOXplkYO5cxtFz/VbvN?=
 =?us-ascii?Q?kmADdhtkRZJMv/RbIF9KW5p9CU0jfeICJ/4cu8n4PjLnWCJsEYsV+QJsvvf0?=
 =?us-ascii?Q?aN5ujF2vPCfVbXA3Nu3Na9aTjmwbfQleqdxFpyU19OBJBhtGV2uFUQtdd8Kp?=
 =?us-ascii?Q?t97RLYPtSdevc7af2cooz+JLMZVXey1cN+4RXr8KnvIQip6KXm+Vm1HU1xJ/?=
 =?us-ascii?Q?GhZeWKM5HSLWKnDjWGe2BQDzI/mVvX/zay9J4akjk38L4glCFMYR5m5Osu5n?=
 =?us-ascii?Q?q93sQ7IbhWEDprVwTEjcH71Et3ZS7vqbUPY1/dUpz3OPuqFSHgWFUjk3yf4H?=
 =?us-ascii?Q?6W1zmun+52F1ge5U9PIgTA135oH8vAXtdTp8BT8H/XcQVbzpmfdtYuC77FXz?=
 =?us-ascii?Q?f39ynrK5AWyfKw0Sp+olwjPgzi3KvZYh+nYUQBDiLHtUO5eTrkM4pnaQPOhK?=
 =?us-ascii?Q?WyVa87ysJyPNrfaJU0Ie3cr3O80BkecncG8O/Tc95kx036CScqeYP/N3i995?=
 =?us-ascii?Q?VqLodjAA7CZBrNZSiZvAopDDzl4mPMOFGmNBjqpsavpJY9S5nD9A2ZnDCnGT?=
 =?us-ascii?Q?qZQPgcnVsDnoPEzJAIRltb3FJ1+jROKTrVS0CaEQ+F25X2cSnr2uzaP6x1YC?=
 =?us-ascii?Q?5jmwpibf6f/HY3UxEUyCK1mq2NZLHsAcKxEZc6Bx4RBlNl9oZhuR+nzo+OOy?=
 =?us-ascii?Q?f+CC5v6aB5Y7M1VPhRp0hTTBMeLSSdRrK2WG6q3TqR3eBfOMnm3aiCzY7md9?=
 =?us-ascii?Q?fLszI65bqrs7N9ZoT786yxonnG1sWxw5ClyaMZc5vGn7TjcK5D2eMWW2LpAJ?=
 =?us-ascii?Q?px490GCBrzJj/rmikq9aLyaqh4jGnZgso7+xXzvuMti/c0XHVS1OOE+mVqjb?=
 =?us-ascii?Q?nz05Mw/OhGlp7ByV/UcaS0LyCrqUTVZYrzAe6g5lLbGSqicI+kqfQDtg7Q6r?=
 =?us-ascii?Q?8A5NTuPvFhSlVz0AUcpqq8p7YyJVBYeF8kDW4WaHddxzOQ98AGZDmqypx7HZ?=
 =?us-ascii?Q?h164EjtPGv2HnR+gFvT7bx0VzmZPFIUl5QBkga1DBASgkOgULhhcZtWW7bgn?=
 =?us-ascii?Q?Kay4ilgq8CEeNzzd5K06sxXjIp4ydo3cZuHLhh+gXjUFDZKvoP07rq9uDMky?=
 =?us-ascii?Q?NcDBkixQyFSPQ3pzUOIB7JbUOIGrmN7wMG2pqgqC/Xoeh7Oswa1ZOh3YKVpL?=
 =?us-ascii?Q?12dDpo61N48qMZANl8CaddWxnQ7BsPD0TblYlTNA4e+kpNK7zj9GT6xxga77?=
 =?us-ascii?Q?9NlYpomZ3HC3A2aL8ycpgxArNCOooemRKTl1R5JufYfk9TpO8yD4E4p5YhnL?=
 =?us-ascii?Q?W3538llLPDfGzsnDC+JtMHbS0dO4OSvuaG/XwM/s3bPUkY/fSoogWhqce9F6?=
 =?us-ascii?Q?VyJ2PONbrj0Flij3qKdxgo+TXAldS1lIJCbqAemo8I1+ugYFcQTaqQp8tdC1?=
 =?us-ascii?Q?GInqQ3yC0VyytxwOuDw9VJC4eT2f2YQTpe6zAKVYBMS+glocMYaIiFT9X486?=
 =?us-ascii?Q?YRroBjL2sgUETepxLlzHtKD4Z7WsnOVPp6WFEpUcuq34hytMSJPZsxugv+pE?=
 =?us-ascii?Q?iIOrIcDrVrfBn0oCNo8wEGt07zivAG4I7B+NbhGsiWnxbQAL+d9ZMkCabern?=
 =?us-ascii?Q?rI9rgC7HmBpvbElCBBfTw2b1FU9teVQY+g2pFMjOYlI34hyDTkd3I0+zs3tT?=
 =?us-ascii?Q?8sT25MHU/QR1g1GVvp4BiYGtaDEOHZw=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 982532e5-cb6c-4cd8-2d48-08df5c26bec9
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:15:59.0846 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Fs4dukrEb/bca92NJD9KGJh6M/OK//DEyoSLjZJyo03AgVRaPvmMA7Ylfbbqy6HvW986ULVwHUyIxQfKp5gE9wiuEw9cH+T8Hxe6tydWmLI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI3PR08MB432197
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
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

This makes code more generic. Also it allows check for DTR support
and emit DTR operations only if it supported by the spi controller.

The patch preserves original u-boot behavior introduced in commit
db58dc5438ec ("spi: spi-mem: perform odd len check only while writing
data"). Thus u-boot's behavior of spi_mem_default_supports_op()
slightly differ from the corresponding linux function.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/spi/cadence_qspi.c | 10 +++---
 drivers/spi/nxp_xspi.c     | 12 +++++---
 drivers/spi/spi-mem.c      | 62 +++++++++++++++++++++-----------------
 include/spi-mem.h          | 19 ++++++++++--
 include/spi.h              |  1 +
 5 files changed, 64 insertions(+), 40 deletions(-)

diff --git a/drivers/spi/cadence_qspi.c b/drivers/spi/cadence_qspi.c
index bb8e7004a34..c3be4b1edb2 100644
--- a/drivers/spi/cadence_qspi.c
+++ b/drivers/spi/cadence_qspi.c
@@ -400,10 +400,7 @@ static bool cadence_spi_mem_supports_op(struct spi_slave *slave,
 	if (!(all_true || all_false))
 		return false;
 
-	if (all_true)
-		return spi_mem_dtr_supports_op(slave, op);
-	else
-		return spi_mem_default_supports_op(slave, op);
+	return spi_mem_default_supports_op(slave, op);
 }
 
 static int cadence_spi_of_to_plat(struct udevice *bus)
@@ -472,10 +469,15 @@ static const struct spi_controller_mem_ops cadence_spi_mem_ops = {
 	.supports_op = cadence_spi_mem_supports_op,
 };
 
+static const struct spi_controller_mem_caps cadence_spi_mem_caps = {
+	.dtr = true,
+};
+
 static const struct dm_spi_ops cadence_spi_ops = {
 	.set_speed	= cadence_spi_set_speed,
 	.set_mode	= cadence_spi_set_mode,
 	.mem_ops	= &cadence_spi_mem_ops,
+	.mem_caps	= &cadence_spi_mem_caps,
 	/*
 	 * cs_info is not needed, since we require all chip selects to be
 	 * in the device tree explicitly
diff --git a/drivers/spi/nxp_xspi.c b/drivers/spi/nxp_xspi.c
index 7ba3f00e506..9c70a4a19c1 100644
--- a/drivers/spi/nxp_xspi.c
+++ b/drivers/spi/nxp_xspi.c
@@ -326,10 +326,7 @@ static bool nxp_xspi_supports_op(struct spi_slave *slave,
 	    op->data.nbytes > x->devtype_data->txfifo)
 		return false;
 
-	if (op->cmd.dtr)
-		return spi_mem_dtr_supports_op(slave, op);
-	else
-		return spi_mem_default_supports_op(slave, op);
+	return spi_mem_default_supports_op(slave, op);
 }
 
 static int xspi_update_lut(struct nxp_xspi *x, u32 seq_index, const u32 *lut_base, u32 num_of_seq)
@@ -700,11 +697,16 @@ static const struct spi_controller_mem_ops nxp_xspi_mem_ops = {
 	.exec_op = nxp_xspi_exec_op,
 };
 
+static const struct spi_controller_mem_caps nxp_xspi_mem_caps = {
+	.dtr = true,
+};
+
 static const struct dm_spi_ops nxp_xspi_ops = {
 	.claim_bus	= nxp_xspi_claim_bus,
 	.set_speed	= nxp_xspi_set_speed,
 	.set_mode	= nxp_xspi_set_mode,
-	.mem_ops        = &nxp_xspi_mem_ops,
+	.mem_ops	= &nxp_xspi_mem_ops,
+	.mem_caps	= &nxp_xspi_mem_caps,
 };
 
 static int nxp_xspi_of_to_plat(struct udevice *bus)
diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index 3fd2353af94..b911134bfa9 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -171,38 +171,44 @@ static bool spi_mem_check_buswidth(struct spi_slave *slave,
 	return true;
 }
 
-bool spi_mem_dtr_supports_op(struct spi_slave *slave,
-			     const struct spi_mem_op *op)
-{
-	if (op->cmd.buswidth == 8 && op->cmd.nbytes % 2)
-		return false;
-
-	if (op->addr.nbytes && op->addr.buswidth == 8 && op->addr.nbytes % 2)
-		return false;
-
-	if (op->dummy.nbytes && op->dummy.buswidth == 8 && op->dummy.nbytes % 2)
-		return false;
-
-	/*
-	 * Transactions of odd length do not make sense for 8D-8D-8D mode
-	 * because a byte is transferred in just half a cycle.
-	 */
-	if (op->data.dir != SPI_MEM_NO_DATA && op->data.dir != SPI_MEM_DATA_IN &&
-	    op->data.buswidth == 8 && op->data.nbytes % 2)
-		return false;
-
-	return spi_mem_check_buswidth(slave, op);
-}
-EXPORT_SYMBOL_GPL(spi_mem_dtr_supports_op);
-
 bool spi_mem_default_supports_op(struct spi_slave *slave,
 				 const struct spi_mem_op *op)
 {
-	if (op->cmd.dtr || op->addr.dtr || op->dummy.dtr || op->data.dtr)
-		return false;
+	struct udevice *bus = slave->dev->parent;
+	struct dm_spi_ops *ops = spi_get_ops(bus);
+	bool op_is_dtr =
+		op->cmd.dtr || op->addr.dtr || op->dummy.dtr || op->data.dtr;
+
+	if (op_is_dtr) {
+		if (!spi_mem_controller_is_capable(ops, dtr))
+			return false;
+
+		if (op->data.swap16 && !spi_mem_controller_is_capable(ops, swap16))
+			return false;
+
+		/* Extra 8D-8D-8D limitations */
+		if (op->cmd.dtr && op->cmd.buswidth == 8) {
+			if (op->cmd.nbytes != 2)
+				return false;
+
+			if ((op->addr.nbytes % 2) ||
+			    (op->dummy.nbytes % 2) ||
+			    (op->data.dir != SPI_MEM_DATA_IN &&
+			     op->data.nbytes % 2)) {
+				dev_err(bus,
+					"Even byte numbers not allowed in octal DTR operations\n");
+				return false;
+			}
+		}
+	} else {
+		if (op->cmd.nbytes != 1)
+			return false;
+	}
 
-	if (op->cmd.nbytes != 1)
-		return false;
+	if (op->data.ecc) {
+		if (!spi_mem_controller_is_capable(ops, ecc))
+			return false;
+	}
 
 	return spi_mem_check_buswidth(slave, op);
 }
diff --git a/include/spi-mem.h b/include/spi-mem.h
index 36281a62f77..8c20feebfca 100644
--- a/include/spi-mem.h
+++ b/include/spi-mem.h
@@ -331,6 +331,22 @@ struct spi_controller_mem_ops {
 				u64 offs, size_t len, const void *buf);
 };
 
+/**
+ * struct spi_controller_mem_caps - SPI memory controller capabilities
+ * @dtr: Supports DTR operations
+ * @ecc: Supports operations with error correction
+ * @swap16: Supports swapping bytes on a 16 bit boundary when configured in
+ *          Octal DTR
+ */
+struct spi_controller_mem_caps {
+	bool dtr;
+	bool ecc;
+	bool swap16;
+};
+
+#define spi_mem_controller_is_capable(spi_ops, cap)	\
+	((spi_ops)->mem_caps && (spi_ops)->mem_caps->cap)
+
 #ifndef __UBOOT__
 /**
  * struct spi_mem_driver - SPI memory driver
@@ -395,9 +411,6 @@ int spi_mem_adjust_op_size(struct spi_slave *slave, struct spi_mem_op *op);
 u64 spi_mem_calc_op_duration(struct spi_mem_op *op);
 
 bool spi_mem_supports_op(struct spi_slave *slave, const struct spi_mem_op *op);
-bool spi_mem_dtr_supports_op(struct spi_slave *slave,
-			     const struct spi_mem_op *op);
-
 bool spi_mem_default_supports_op(struct spi_slave *slave,
 				 const struct spi_mem_op *op);
 
diff --git a/include/spi.h b/include/spi.h
index f477763bdc6..6697d09e9e3 100644
--- a/include/spi.h
+++ b/include/spi.h
@@ -494,6 +494,7 @@ struct dm_spi_ops {
 	 * has native support for memory like operations.
 	 */
 	const struct spi_controller_mem_ops *mem_ops;
+	const struct spi_controller_mem_caps *mem_caps;
 
 	/**
 	 * Set transfer speed.
-- 
2.53.0

