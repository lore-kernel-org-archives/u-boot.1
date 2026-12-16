Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE3D606A320
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 00:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eOXxhveX;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=ZqC2GZsW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76EFE41048;
	Thu, 17 Dec 2026 00:19:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YFlzr25USnAh; Thu, 17 Dec 2026 00:19:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 84B1E40C65
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797466765;
	b=pAJyCdNDCXauf/n/ovkQPo4w051uUiUTmH4MrSI6E9lL7Hae+sHvDIqVVPfk31aYXU04
	 a6PunGhL682LfTPcoGv6FWdZ5BLMYcpdbabitiI14Yp8rtiEP5CAfeRUhOqSuLAyelTs8
	 SyjTRHMauvCkn/DTtKPpTxOL7UuzarXFCEgYajIMSlzJFQB/bcwnsy2OIRpkN6geMTYyQ
	 oSJupcUzqiZk3L6/1Kc8NfswjL0TLUviWcho/koAlme2pyKMtMFgE7TkOcEtT0E0ftqXV
	 H+HuVs4is9mWjPVYd+VbyWR2YhKF0nJMt+QDsjFMAEkauZk+KcZP/VnwZX19rsrEh5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466765;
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
	bh=DejYH/5o8dfrxiefwS5nndOH+siJwm3JC5f0i5PRgb4=;
	b=gXaxADnRqYcUGkUcjJSItMcCttGj5FIFVyxmSDZd9VDI0CGUy9qGXn3KP5p8/QzN9jq/
	 DjqLJ36Dvf2IIXDdXyq9ksrjWIaQj6BDP5aQw068xb4YptgvlrO9gTmL1oiD/SvKGKamW
	 PInYsrCRxUBg9qa10AqMYy6sbR2SrNgB0fpR9/NBTJfmiWqed2BlZfSkvycsTVuz5vM0C
	 aJPGyP4xcZh9EBk+sjo9Csqqz4rmyx7vruKz7bkD+JSd4CZqz3GjXYfLxQ/eJFAE4yKSS
	 +6AWcxM+VUjJwSumy/7yacJOEKEEAIVsSgDqPd9njCvsCvP/qFzVs0BHmPN+d/vjLzA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797466765;
	bh=DejYH/5o8dfrxiefwS5nndOH+siJwm3JC5f0i5PRgb4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eOXxhveXMGjIc4koOr/wYQb/F7h0EULWeEfo2iVwwrFdCSX7JsyHVyE1nfOlSAXPa
	 AaofYDr3+DR977td0rqnFTcqr8k2LbKlXz58UoV2aA8NIz80GalE0NZhgDZpcGlzSR
	 l/0cIbQXRHjV9Hv8+EPtuOVAdxqr/DF/6+S3CLl5SkMn4oL1XojATV9ji/0JBLaWXl
	 VriKL0AqtMhOlW+7cool/Q2uWRFjG2damC8Nfl1DUfoWQcQV0GK6gbCiYEcNXNxDjE
	 4Dsie9ucBofwrz+tAnxKspn5ceSzH2kaKCVcFGeaZVRXpq2rXTJnh/vQaRR/meFBxh
	 /G9zzgL8DVj8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 84B1E40C65;
	Thu, 17 Dec 2026 00:19:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9221E2FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:50:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 77D474019A
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:50:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dMLIMC9fZMRk for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 23:50:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BE5D440111
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=ZqC2GZsW
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BE5D440111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DejYH/5o8dfrxiefwS5nndOH+siJwm3JC5f0i5PRgb4=;
 b=ZqC2GZsWVn13717o+fPtmWK+/GNvpA8X5rz84ejaafiPugs9cakDwJ4zcx4EQCO3j5kNKr4/UHVftcRLLrKWyxCbbJrIZ/Khg2ioJNvjJFcnuAIZdR4gKOmJ31TWWz7oUgdXz43g2Xpy7JriPahzKLx+U8kQBAzvSgIFhmKxMZ+0ls13PFg8C9/9pAMcTfnnFZ+ah1XQ3+wYZxiHv3UJDo5HuXkaO0yRE0uw9h3nFre5YyXRtp0uTpTa6ciPr0pf69K2pj63JrOt1lRdAc6DD3jg1V9DyAXRxDV0v4i8ATOEIQaS6ZQgGdYdNNKSSVEjYFMwCQD7G2njmcwkhhcNdQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by DB9PR08MB7746.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 23:50:10 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 23:50:10 +0000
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
Subject: [PATCH v6 9/9] mtd: spinand: switch flash to SSDR mode just before OS
 start
Date: Thu, 17 Dec 2026 02:47:42 +0300
Message-ID: <20261216234742.3987624-10-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216234742.3987624-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261216234742.3987624-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN3PR01CA0127.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:bf::17) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|DB9PR08MB7746:EE_
X-MS-PublicTrafficType: Email
client-request-id: ec59579f-cdb0-4e0c-b169-88e2d1c11595
request-id: 3880286f-7577-4e6a-21fb-08df5bcf51df
X-MS-Office365-Filtering-Correlation-Id: 3880286f-7577-4e6a-21fb-08df5bcf51df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|52116014|7416014|376014|56012099006|11063799006|6133799003|921020|18002099003|22082099003|261009223027099003|261022105027099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 6QRFJxxHL7lvGhWSoPlMk4VqsObgTpfyEScG5pFveef8Ds32BW0tBQuP2CwPxfTUKCKbPw3YQC4mLyEOPJuSiFdLCoeHB2Ee/NIzbQ2QNASbkCbqXEpW7ojsODwgZ0M/NpdToZ+phK8iNPYff9e/7ghzwVGPjXNRLGXINZoclULPBKHZdxdtbADMvXkghjmY+etdb/CLIKkXAJRkILdNOFOsYQyf4UwGfF8kB2N3XFKC5kE0jYlYzvGjMl8ZPSKn9uYw8w9PzWi8MNyeXzEOQPOxdOB1NyucSzUz2GcyLvZgZ+UBjQvc5mA7L0DLJmCIr/HG2GxKbeLwqzYCNi5wINRfg4WJstD0xhU4R5mehUovJhOpeCWKmOlpc7XEhYmGbP+hUu78Sg4+esq+TVAbrl1Fn5MCWl+B6LrkXQjeU4gW8OvggmfySOSDQDL1LXvbPLCOn4R8G8Wvuat0Ncl1vNC4EROuz9uaudnzqywYoQ3hrpqCei60cfNTGqP69O5o41zcIA4JWnS/i2db7XG42U8CrwEDlyMB4CdQw1YaZZLVsh7+bffEpnM1DCwZuF0ODRYQ+iHVp9Cn9HPfsoRXn6vMY1reCzJrmIZUKG5rLJi3GQt+Lc6ah+AZ8pHsi4WYF4MDOS7stAPsm/gkYF/WUZFgmvzCYqeUNGhK55HDW7D4DHxh9sGG59idA1n4u6PD1WbYhS//scoxR+we3FutLsDia1L4oXE7ANfYemyzE0M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(7416014)(376014)(56012099006)(11063799006)(6133799003)(921020)(18002099003)(22082099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?udwo7JYJVH1oDfgM5j0mtaHq9ydmlZlt4GZZJOwRcTjO3lOOuaKJL2wwP/pu?=
 =?us-ascii?Q?j1QYOSZ29aVWgqb2XInwbIUOkLMNKoa+1K8VNBHh6JnN8IYd/l26LV6QyCyJ?=
 =?us-ascii?Q?bk0wh8kKPT6pky6CC3UWvjPyMcdOIr6E6rIMkMBroYMtRwD+vne9j2lkGYZ2?=
 =?us-ascii?Q?20juBqUBsLFVM7DNg4+atdL3fgXnd0TXjTJORnD9WVaIGI6ueUaV3fitgLpE?=
 =?us-ascii?Q?pkBQwhUUdOyaPeLxOFaPX1yeoX6QE7toZv7UHVDeBhrPxqT8bDirJoiMdY5+?=
 =?us-ascii?Q?7iAyV4LtARLye9NVeN71MA4DaWDG4t//6PVergfybpjnxhkZTZboPFl+WcDC?=
 =?us-ascii?Q?FY1YdlhtXNLM/RYsSRHmyWSXQFnqV8aKG6lYjjn6sGSiYacLbz/LxQiDZTQJ?=
 =?us-ascii?Q?w3PfUL4DFlfBUlcXeG1pJlDDZEWRX/lQ9BtzwwL3UUN0ImdTblxVRmVGA6W7?=
 =?us-ascii?Q?L/vehJcuvLOPku92rxq4BqWz1gmQlrAI7nd2tuK8LIbcIoVhukIGfgr1CO7q?=
 =?us-ascii?Q?DzK5YHyXfypSnUkr6W6euovr13SnpKeZZ6IUK4/N32337emsHE8Iaq3WszJt?=
 =?us-ascii?Q?Tfhbb7vBkx3kISYzyHhHj90L7TbmH4w8KfeTSAXlyG5D1jdw1X65O6f/ShRg?=
 =?us-ascii?Q?wdA1dsb1AuoNzMy8VNa/jogneLjG/2KvE3FXpnuB1rXCZZCYPlklT1U46fUo?=
 =?us-ascii?Q?RPG8+yUG6bIhf0YaGN/5zJ5VDjjzcQ2lTGizAQsm2aXzZ8DFY5wAlpYDPD0m?=
 =?us-ascii?Q?F1qkMwortz8PJqLQUUOvZyCjrtAo8mBILAwDHba8X4c6v64hjNHWi50E0/N2?=
 =?us-ascii?Q?GB1CNOMqKZjouLVth+9xBI4naK91SLVFmHu/rX4ILLbw96YNU+295lpN4+MU?=
 =?us-ascii?Q?5M8Y9dg82oiuACPFMZKrwb3UzVm1p9BUF7ytPQ1tgdpWbAKVjAq/6nN0gMJM?=
 =?us-ascii?Q?L/g1HUVFVNZaT5jsl4plnfuu195S3QW0WPzW/eRILCiVkz6rjeIzcVjLe4/n?=
 =?us-ascii?Q?2q4tW1ej3DqQ2Mn6W+thuRDdZXfP0KqMjY+2BPMb/yQf0xV0ozSEhBa2GsAT?=
 =?us-ascii?Q?+d19prH3NfPbXs19YYx1G95BaFKE4jnJ6xMdKO/CK2fKMr4IcM8anSqGzvbL?=
 =?us-ascii?Q?jjHM68sbNchUs07atNBRLQrND2enYr/EPcsADulwTUiQH+XHeg8rfS0oK0bD?=
 =?us-ascii?Q?cOA75ZwI3ZQnaWkJoXzzJm1RA7LJ9Qupmi6M9qv9OprnLe4v0oa6Vs4chDx3?=
 =?us-ascii?Q?UWiUL+1fji3g9D35vUDqcmQPPHGfnfjtkasvCVGoYbctu39V529U1n8ffvJx?=
 =?us-ascii?Q?zG2YVUDgsfpMUxhjgQehGKjIYSK9cUkmZCy0pbUm4IQToKrH2ZrfFNpAJDm9?=
 =?us-ascii?Q?EZA6tLVogSxOUrz0HLAYCymY/7eHTK1G8+vP8tyMza4Ru3AnluGjHTCw96/X?=
 =?us-ascii?Q?BQWH9wCGKRXzBwF2+lwQ6nnCqfq3BIyN5A33/qEC3w9QhMeWnE7hUlpgVRh4?=
 =?us-ascii?Q?u/8aVRzNTV74zZf/XRb2g4b7Xr/kW7M132SgWi4tFLk3Eik/L41tEFwPCWl+?=
 =?us-ascii?Q?bSg2ARveOlBoT9vD5oAFSKWCqzrFDPSKtOaIwbB7MOlbeKgkHQ8JlaxRQClY?=
 =?us-ascii?Q?YM7HcP+jfYwEH+jR8TM8Q/h1dHoLwAtUUwdTYhXaQvTuq0ylR5ozLXYb2Pfc?=
 =?us-ascii?Q?Elnf9NYPsERrLIF97F3iEskkfndRemNJJhlPB1ELYJHKGtMHYQdceQh9RizG?=
 =?us-ascii?Q?3rQAMOOSnIDNnZ4O2cfzmiMC/usR3iY=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 3880286f-7577-4e6a-21fb-08df5bcf51df
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:50:10.2942 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oBVVYCi/Mrw3e+Two8LH4n6WUeldtW61isRyy7py5lTiMk8IuMR2jHZril8BkxqqUS/g/+1PY/192waiJzg5qOhhA+/fVi8kladzrucA96k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB7746
X-Mailman-Approved-At: Thu, 17 Dec 2026 00:19:00 +0000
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

Some flashes (ex: Winbond W35N01JW) may switches to ODTR mode.

On initialization, OS spinand driver expects flash devices
operating in SSDR mode. Thus devices operating in ODTR mode
will not be detected.

To fix this issue, the flash must be switched back to SSDR mode
before OS starts.

Thanks to Frieder Schrempf for pointing to the issue.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 drivers/mtd/nand/spi/core.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index cf49edf15e9..54e997e63df 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -2140,7 +2140,32 @@ module_spi_mem_driver(spinand_drv);
 MODULE_DESCRIPTION("SPI NAND framework");
 MODULE_AUTHOR("Peter Pan<peterpandong@micron.com>");
 MODULE_LICENSE("GPL v2");
-#endif /* __UBOOT__ */
+
+#else
+
+static int spinand_remove(struct udevice *dev)
+{
+	struct spinand_device *spinand = dev_get_priv(dev);
+	int ret;
+
+	/*
+	 * spinand OS driver expects flash operating in SSDR mode,
+	 * so we need return flash to SSDR mode just before OS start.
+	 */
+	if (spinand->bus_iface == ODTR) {
+		ret = spinand->configure_chip(spinand, SSDR);
+		if (ret) {
+			dev_err(spinand->slave->dev,
+				"failed to switch flash to SSDR mode\n");
+			return ret;
+		}
+
+		spinand->op_templates = &spinand->ssdr_op_templates;
+		spinand->bus_iface = SSDR;
+	}
+
+	return 0;
+}
 
 static const struct udevice_id spinand_ids[] = {
 	{ .compatible = "spi-nand" },
@@ -2153,6 +2178,9 @@ U_BOOT_DRIVER(spinand) = {
 	.of_match = spinand_ids,
 	.priv_auto	= sizeof(struct spinand_device),
 	.probe = spinand_probe,
+	.remove = spinand_remove,
 	.bind = spinand_bind,
 	.plat_auto = sizeof(struct spinand_plat),
+	.flags  = DM_FLAG_OS_PREPARE,
 };
+#endif /* __UBOOT__ */
-- 
2.53.0

