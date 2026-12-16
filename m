Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9EF606A320
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 00:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ofGWkWnU;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=XchTop1k
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B55F41049;
	Thu, 17 Dec 2026 00:19:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ixa_7hU5M7Ox; Thu, 17 Dec 2026 00:19:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6AD3C41008
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797466755;
	b=AePjfqxWuwyVn/S99BktffHpXgBcwBzdaF0pJJ7YTKWQnTs9Kn7wjyvrfyEiNCurc+ny
	 L2WjX/uy2NaGqzozlxAkA4i5AD+4T5tVIpCOol3evH6Od4eSTLFWlfG9UXXMez2Ss3wFO
	 IBxg2a5PSkLzexS4UqaXskyiq0zdlliqP3yFUogRpKfiYHD4XtIu9szq0Z3lHx67l0UXx
	 VHZBqICbbGfl0XfnxTPy43OnuN8DcTdH67w2bdfb5+TQGTE5DOecbeVeo85n4jIBH9+hr
	 YuCDiFhmV01KrYwVL2Z23mFXCqbJ8YSbSaWCjb3jtFSu4DagSX0XhfL5quRAVl6t+bA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466755;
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
	bh=/BTT/j6mn2X3QUa0XQH+8OlFNsj4n11qSw1ij8wJ4i4=;
	b=P23DCKt9/MZ2nBLIq8o3VPnDozfeuIUjimf6EMT7oyS6N5z7G2c4GE83EGj7Jwzv86mE
	 S4fs9fqZRzD6amlhCJCbja7Y6rtPTt/B0TxTXJ5vjOOf+eGLGbLL66mcS/uRGgcZFGo4+
	 GOWDNdiYfjKh1moOoUZCgZ5/PCJUx99GMoaUmYkr9cUH2bjzxSWLd5UQf4CyQiIDT3s/w
	 1d7DwL8wkxRB59NiZG1Tevmp5bUAVMX26Ltn9hPlwFCBq72k8YfdQn2JgqzeQqnzTiUur
	 LWXYEhsUasrry36q6Xa8RuB1+2QodIayDh6jWSAqrWBgiZsEHfqbZwotO7b9jLtBaYQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797466755;
	bh=/BTT/j6mn2X3QUa0XQH+8OlFNsj4n11qSw1ij8wJ4i4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ofGWkWnUVxV/OuYQ4b3UMGDuL1u5lmvAxDxkd1Jvwb7FrZmi9dRRBmeIcfVYDOZuX
	 sLY9ig77i6u2rf/OGD4ZzEZNK7Mb6qvj0BM4RqyXC2reJy9aQ+9yafxHlqCTARMnCJ
	 Vlr6cJOaWSRi66NJjabHyxug89EGmpZZoRN1U5X7U3W92TAvvDyjQSpMPnHIWUBN8o
	 XvjiXSBIufqJfLyd3FPdYl5iIrlEJ2pYK9UO0gRYNYV4TW3K+WRM5GbZ+YqFpS8t81
	 8ZF1MJ5vru17BWF3tiIK9u/aNtpOadml6i6w0mnPj9I03IbTOpyoLELlhgdQUP5Vmc
	 scQ72PVHZVfOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6AD3C41008;
	Thu, 17 Dec 2026 00:19:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A0193111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:49:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8619A606A8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:49:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aBEESfzRgmUc for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 23:49:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B136360671
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=XchTop1k
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B136360671
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/BTT/j6mn2X3QUa0XQH+8OlFNsj4n11qSw1ij8wJ4i4=;
 b=XchTop1kT1QlH+fnJ9vYwfyjUEWWfgJ/9gEmQclmrU0rZybPGXXbYLBl0G76KvT5X0UnbSnwHYm2LrpXRofe9nDEg03GESSm7MDTwlKVoZwjsk8NDUgXOPpTEffUMsitNY4xvafeDBvu5THxxQ9yrYvbEljbR6Ri/zPuM1a5Xv38wKn/Rr2jX0ZE/fdFccDW7oYKDw7UpV1TaQLKFqJElzO1kf4FpJMCQ9acfhjWpuwjcnytczPtZnQbHRT4bRBybRhIU7ZsJ65C6dCyLG4Yj/18aFq4GjB4HPSmXoW+apmPzu0QXzmeFWxHfe8EEDKskgI/aOqR24eBlSgz1B/jxA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by VE1PR08MB5615.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 23:49:28 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 23:49:28 +0000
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
Subject: [PATCH v6 6/9] spi: cadence-qspi: Prevent SPI NAND continuous reads
Date: Thu, 17 Dec 2026 02:47:39 +0300
Message-ID: <20261216234742.3987624-7-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|VE1PR08MB5615:EE_
X-MS-PublicTrafficType: Email
client-request-id: 86db6adc-d37b-46ce-8df6-f6137b2ed74e
request-id: 95cf0f7b-0483-44c7-0dc5-08df5bcf38f0
X-MS-Office365-Filtering-Correlation-Id: 95cf0f7b-0483-44c7-0dc5-08df5bcf38f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|52116014|7416014|366016|376014|5023799004|56012099006|11063799006|6133799003|921020|18002099003|22082099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003|261009223327099003|261009223027099003|261009221227099003|261009221727099003|38350700014|261009220027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: jQgXdNYGUOxeNCmt6ekRc+oGdHyLTFJDqBGZz5arMNw0brciuDTDyoIrKdwxSRnXLjDqy6HdhpBSfT1B96ND+uPUPQ1BKd3D2VpFIyActFIwpbitAiq3pF8nTe79wrT6+Bm+oWhVE0EqgY4RntdkfWSrmS0UsTuhnKRUtmh7ZWIE7IQ3BlT/Pt+KFEo6oThFB+iq34H+Hx5QNBwnM51+6ICsv99021gt4ybTXp0trhuDVsW1VASUx92ae/YJJ3K66bWPWN3LmNjLaSt92ePMflTqciomm8m3PYN6c592ii21jEG3Gvnd9DRUXjyOcvEWH+D3jVP2qCKtP0GQ69ojVl3e2JsvN0rlg+Cg8whAAOEQrHfYDPxEI3zuH8hKvPg5ubBiMdlOL/qB5LpagmVaX/JOuQlsV3579yILC6Ly5b9IUWDk/W3y/bdGfsXbQ2OSGWv6DNlIebh8wnYxor8yrH4AYBoiuQsU+lXOcKELtY16sAOBvFL148zYu418yyK1FAeztYWf8cRH6mxEcywNA4vZzBePya/v3Nyb0iZcyoA0EmOC6K+CPVSnYwo7zkoRYa2mfIaLwVZQ5S/tiqEI12fCFJSuQgNMMHi+vF4ss4XEEBlj8jUsoSJhTvrSQiM4yOigK73m0RRrwVZnGuaEq1D3W61exgKF5VnsMKsZlkhurqCxBquCEs01fbSFq27agkY5Dc+eUmjVaxfiz8opIfhz5wcnSGInzW4N6oZfUdXT4wHoiv5I45whnUlMKH17
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(52116014)(7416014)(366016)(376014)(5023799004)(56012099006)(11063799006)(6133799003)(921020)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223327099003)(261009223027099003)(261009221227099003)(261009221727099003)(38350700014)(261009220027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FVsEuscbAm7ZTkUpXPESWeONnBxAaMUKF3tUnIWlQjau6ayTuiLmjYwr2rrA?=
 =?us-ascii?Q?ITU3SRRPCii7kqrDiZVYcGAuy4/FQpwuzmpAckmcWcV3jnJlQ5AfJB7oRZJH?=
 =?us-ascii?Q?lbcSBr8k7H7fZAgRvCT4j3wNGxrKOxUpkYmiZfjstHbRUt0KcyaYlb3io5Go?=
 =?us-ascii?Q?DlBwHx30fyCsTiqiEtjLTMyUwG/D4/XHV+KShfvq8Od1G0magvbrFKciB1/J?=
 =?us-ascii?Q?+vSrK7LAJ31MSiSSqUVCDLZ81aI5OLpwfvvGo0Ddw4QJISA0C/dM+Exl7rQv?=
 =?us-ascii?Q?Y2u9PGiMAdRdMBCaC/T+kEXeQ8vbYwV1muK9QvbffybU0xgIpSM243gP4+7L?=
 =?us-ascii?Q?6BgM/1vIlumrYpocI5pB4BxYL5iBXp+1sl/jG66Schz1CjdOVIZMaswSzoRs?=
 =?us-ascii?Q?wvD03alzBGziYmZBJoNAJg9nlrJd5ylzSsDQ6LitTn/ZyhtZSLJNd5FoEvHP?=
 =?us-ascii?Q?06ZQUB/Svb4a3oB0ClwHTzsAGtbICyoUrezfp++TEzEbZr7G/+mMegYW6VvW?=
 =?us-ascii?Q?G9n+xNA79AA4diKldDiNCkl/4J46EMCJSZpE1fHu2BvUbVU0BxdLtxAMKa4w?=
 =?us-ascii?Q?kP6FE84Vq4TOTCqhcgp1WBNNEOpv9T6RxDM2U5rjnPS3D3P0ixPdR1pQN7pF?=
 =?us-ascii?Q?ytusZo09snYnswHPEMql9xqhW7moT2JNorY3RT8XtPgppqrmwxpSoofJs3OG?=
 =?us-ascii?Q?P5P+zFV6lpMH5dLdazzl6nbo8SJeibcOI3ulxkhFw1oGIpqCoF74PTKuNhTU?=
 =?us-ascii?Q?Np4ED42zD7TL0nDEwc9YdeCp+H1CTY52MORhlJddkyq/yCVZlhTLQxhEsle8?=
 =?us-ascii?Q?zPpfzMqmnWHeaOKPaohs13BT3d+oikbILBrdBilRiumoGKghMaG2PV4+Uh0j?=
 =?us-ascii?Q?dQ5qB0v+ZMm0FZBbNFVP61F1i2k6sC1cBm2CcgFo6KEhJY4U6Lb3lltUGmPe?=
 =?us-ascii?Q?c46+SHduL/bc81hTegwxVVoNKwd6b0Wb9zIQHT0nVEomoiPBLHb/YkQ19DwJ?=
 =?us-ascii?Q?ydPqVn4j9WIu+KHoezTeoTkNQYyzE2ttsz/i9dHtw8IM9vw2WEAGnNDNX3n4?=
 =?us-ascii?Q?5OvfhJ5/gGtDA73iNQuvUyypxqamMi/YmIygYOHLuXaj0Hgr1OB5qJYzr9RI?=
 =?us-ascii?Q?M0ooPa0Qvxe7UPf2LQCeu8JsUhdXFwjHXlnW6kk9Ib4jhwK4NboOiULSFLah?=
 =?us-ascii?Q?4yWaouVsKUb+XyySqIdpXb9iHiL0Uh/z9H0GcocCxZwKVdh5NUL2SfLo41+h?=
 =?us-ascii?Q?bxez56sG+3OO3c22RE9v99EjM0n5eYqEHVy0PkcEt0ucZeTOLSkF6dNvbBbU?=
 =?us-ascii?Q?cuvXkT7aFaKC4FARluaJ/iwC39Zb9RPw1ifwD/xjCw5KH6flLS8LKoy13rMr?=
 =?us-ascii?Q?BOnoZUT0XM6AFbYsRFlK37HfTzCUjGG17f1PZtXVVRcj3vQwGXzZjsYabBSK?=
 =?us-ascii?Q?d/kocjW/QrlseHjYrRvgxl0htTeTIAzdogNOM0QSrOxfNpTc+HDXX6Ffsqtp?=
 =?us-ascii?Q?LRV186Dh1Uz+NuGulC7O0WSAx0vRXnI9xTUsgi+2E/2F5H9PC5QUdDLkrf3b?=
 =?us-ascii?Q?DMMQyKf2PLPluerfZ95NPD/RpNoOr6SC0wyS3bRRQf3keWd26rHDtN2w9YVy?=
 =?us-ascii?Q?nYKymJTagVJhLB8bSN/UsombsJYUFz9R7BMknKT0Jp3k3O6DeJ0+6xYuBqLn?=
 =?us-ascii?Q?iBhRGszMDsXAcaMWpkM53kc7FdvcNpy9v/AZWP5Ic14WrmCgmmbCQY03fl6F?=
 =?us-ascii?Q?+bsUYS73V9sU2h3t9I+1JJ2xkmo2/m4=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 95cf0f7b-0483-44c7-0dc5-08df5bcf38f0
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:49:28.4671 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SbMnuW7ostOuzhIkTRqeTJsmGNjNdCFEWfrbJh4hX4YEkyQrdW6HajPW2MsUI4/x8jVg5LvQ+fg6s3k5AoLoxH+3x8txK3Ijex1HcdRTv04=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR08MB5615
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TI AM62Ax errata i2351, entitled "OSPI: Direct Access Controller (DAC)
does not support Continuous Read mode with NAND Flash", explains that
the CS can be deasserted almost at any time during a transfer (basically
there is an interconnect arbitration every 1023 byte). This is an
expected internal behaviour of the controller, but this leads to
spurious CS deasserts. These are totally forbidden during SPI NAND
continuous read transfers, because they indicate an end of transfer and
the continuous read is then stopped on the flash side.

This patch will disable continuous read transfers for all cadence-qspi
controllers for safety reasons.

Based on linux commit 3716c71d1c7783c6d731092403eb9f44c2a3a995
("spi: cadence-qspi: Prevent SPI NAND continuous reads")

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/spi/cadence_qspi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/spi/cadence_qspi.c b/drivers/spi/cadence_qspi.c
index c3be4b1edb2..02e67ccf73c 100644
--- a/drivers/spi/cadence_qspi.c
+++ b/drivers/spi/cadence_qspi.c
@@ -471,6 +471,14 @@ static const struct spi_controller_mem_ops cadence_spi_mem_ops = {
 
 static const struct spi_controller_mem_caps cadence_spi_mem_caps = {
 	.dtr = true,
+	/*
+	 * Some cadence quadspi controller is capable of deasserting
+	 * the CS automatically whenever a too long period of time
+	 * without any data to transfer elapses.
+	 *
+	 * Thus, set 'no_cs_assertion' to true for safety.
+	 */
+	.no_cs_assertion = true,
 };
 
 static const struct dm_spi_ops cadence_spi_ops = {
-- 
2.53.0

