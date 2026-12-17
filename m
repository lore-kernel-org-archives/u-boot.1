Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89709606A32F
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F+nlEJoK;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=kjW+r1fc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 63070410EA;
	Thu, 17 Dec 2026 13:33:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j7W5VtHtXHQG; Thu, 17 Dec 2026 13:33:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DD95141123
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514390;
	b=nhCYpQ3c8MN4cD8tKV9t0+rMQSl1JRJ/1IcdgrMpZWq6iD2prcgb0uZp8lTFR1YE6FIM
	 0ty4eBxYqI3GFBPE0k9b02Ld++7/u+3Q3IMWzO78FC70QpBhjdw8d/xRptG/sQIHsghA3
	 ujP/0ZBMzEh7WBhO/M07Oi60PNNIVBxvg/GFj9HeK+jbnuJk+gRKEQGDgsLiXHdlTGhD+
	 OS3tEy/lSBJfjRhsgGVD2uDX6olyMCovd3/FMqn8u3yggpJ1nI14A36NQvaFRnx5aV/+1
	 f6RJIOBoL96TZX8GjOtfOxCt9po4lS8kZXpULO5gERZfgB8aL3JKeTKaCOWzw1PUFUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514390;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=3rrfj9issqWV7qkHpLj9PlFWTx+x8P+NPdtOyzf1gic=;
	b=oIQqNceR/nkGkheLVUHiDwozupn038hKcfQI5omHly3r/glfOyQZZHqGqTt/CMcqSvYu
	 Ku6nfS0Zdf5vZg+RF51rDl+23y8D/ETDWUaRM9Dxsqc+VrrDkvsLiXreJ4jP5YJo+0DA+
	 cURMCpXEqwBBYfsBHTG1wbf49G+iy3e8T0DjfpERSacZE3kpkYLbOT3AbV3CesJTUlN3/
	 OIlwca50cYs7VGv/3/9TTXHWI7Ua0DHVpM5t460rl+ZxkGG0VkMbglezIWhkj1bOVmqkk
	 yb68yQWMTKOR2EARnDvbB43h1tcOWaHTvRi38+O7VXwdPVpNP/SPaUX8GHXfWlduy+w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514390;
	bh=3rrfj9issqWV7qkHpLj9PlFWTx+x8P+NPdtOyzf1gic=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=F+nlEJoKDLQzk5v8paAIIRA/X2EHq95vltCtAMfaXL3cMKqmf1a+ALfjJkJQjHwTk
	 dGVsofMg20FYBPkM9HBPzNbxDyOQil3We9xxm1WWoukR5/KUVKlm5L9kqy5JZOc/Ot
	 4MWPDaGPLLAqvg+eas09ZAfcdrIGagQ+fhTf2wRENjeIyHY1LWPtoEiBOsqDuxxiGC
	 ne7Cllek59AhRLNCML+TylU7x4suZAZTc9MMpK2txi7vl02zAK8HgVho08THU1YT8y
	 G2ZWeIB5rc0fG/p78Djad9oBKpY9ze594gvrvYnMvzjO0Wh3ZcI/iFwTTBcFs6FQHH
	 dOzoeenFnnGsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD95141123;
	Thu, 17 Dec 2026 13:33:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 92D96D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 786E882130
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qi_Ki43a7S68 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:16:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 543CA820A7
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=kjW+r1fc
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 543CA820A7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3rrfj9issqWV7qkHpLj9PlFWTx+x8P+NPdtOyzf1gic=;
 b=kjW+r1fcgzubbIr23MretErIeGNCT5Rr9PqMbevF0/4NLutUNN1vqF12T1iOhucNPTzr8bRoftZQixWB1fuwuuxLig28X30oU/wq08PzWHSQ57SASLdBcDCsbk2rYZvlO33QUV30NOT22+rSUOVY2f8XFT3vpfwjnxnkBSiXBVf8SaihibFJNDsQE8MjnBTfkDB3M03dLCGeD5Kv9XvZag4k7tzdxhqnyMWEmmN6IiDEkTKIa+BsjhPFOvdQ6t0zbf9/V2N6QXBscWnlfm5SSd0ZozzqTfd3NWAgy2OFL/vIzBoxBTurwqjz3vpD8JPWnfNzsfc20JSaNJh7R0gtyQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by AM6PPF1421FF598.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:15:56 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:15:56 +0000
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
Subject: [PATCH v7 0/9] mtd: spinand: sync with linux-7.4-rc6
Date: Thu, 17 Dec 2026 13:15:38 +0300
Message-ID: <20261217101547.4063930-1-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM0P190CA0001.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:208:190::11) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|AM6PPF1421FF598:EE_
X-MS-PublicTrafficType: Email
client-request-id: ddf9537e-4b67-48bf-9e9b-fc691d6d4dd7
request-id: 9368b12c-1267-494f-3976-08df5c26bd18
X-MS-Office365-Filtering-Correlation-Id: 9368b12c-1267-494f-3976-08df5c26bd18
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|52116014|1800799024|366016|23010399003|376014|11063799006|56012099006|6133799003|921020|18002099003|261021123027099003|261021121427099003|261028144727099003|261009220027099003|261026140227099003|261022105027099003|261102123227099003|261009223327099003|261026121527099003|261009221227099003|261009221727099003|261009223027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: sXaQtDe7teYhw5S24NwFzqeyzJ4we5TWlXGHAG3j+YQyOR8VoVGmZeBqq5ktW/bqxpNp5rrNdey3fVJniPwcjxeVOrp8sfOj/lzkBgza7RgHNqQylkQVvPSPcIkPb/viGSqneZivqjBOFvyGS7jdk3WbWWSxrnw4vZpNpj7OB8MYA2+kd0NLjlQ31aQA0koI/nKHPPmbaKVKBliASaGXriOwOuw4kJ40jx790/dAHhNNB28gUuIbUqLt5EnPgzm3LkF1nF15EkLtCyVZItiVSMlCHQBwgJZO7ei4rMHfe1/z7d0MSSd987FlkdKFuSb4NIhOB/vMAO5mQ7S7CY2Y83zUAXAVZERsaVrANjMGipPXTArZeEARE3l+Cw/c9c9ktN938ZNZgfksqETXArshaivYOd+c3jOBUB6p0W2BE6+wL78rxm/SwcNxjMV1MKq9m2LTjJgoM9S9LE5fQ4PnRW0xI0jbq59vXlDf4CPbT1enOkBmjqiovK6lNr4FAiL1kavw2hIbK7O9bWEQHetCOwRc5RpBHb4t8CpohHPt1W0GcUm/vaRJ8usJoT4QKUt30GFVexjU4YgEsQCBzU+P5TVpOv954ZoXT38djx+3i6YVR7rDepIyJSGLJnR8DNHGmgd4U5t38KlhvQbsXNFOIdlETFv7udALbrwLqD5piMDVxW+xHYZpI8TvjWYTdhnHE8iZ2mowXuE2e7fVoJiLqkWSlScPynCu82NR1+MOMeo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(52116014)(1800799024)(366016)(23010399003)(376014)(11063799006)(56012099006)(6133799003)(921020)(18002099003)(261021123027099003)(261021121427099003)(261028144727099003)(261009220027099003)(261026140227099003)(261022105027099003)(261102123227099003)(261009223327099003)(261026121527099003)(261009221227099003)(261009221727099003)(261009223027099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VDEvSmdKNg5ovdX/CjUXtGHz5noVEGy1l675+a/Ug5WWyBUQiDPK4AQ9KzIX?=
 =?us-ascii?Q?sVK6K5vdvEnepYqlDNJMAlMSebKq3iDuTSVOZXHEfHpNBNuHX3/WuYW42Tf2?=
 =?us-ascii?Q?NwUDlxmYcurGWGxcyTQys4ZSJceOOzQvBoRa69YhQ8L9FSKAR2N3OLhUmogG?=
 =?us-ascii?Q?Sq89C2FPumsLe4+ZjZA6oQsvpUmuAm88YtKgFFQ8ZBRvLx8Sl6dDt4hqH2br?=
 =?us-ascii?Q?aTRr/iG6SFtGhdRk2AnOHNzRaonstyccLDypWLY916wfe777XWY7RdkpzxVK?=
 =?us-ascii?Q?ntvs0JuKesLjI1gWr1zpPLCQacF5wqvySaQ9U34Ed2ENtOpd9/HMXocc1Vit?=
 =?us-ascii?Q?OSQJMFz3Shfca2jL0vjPGRqTi3NNss+MHw+WdRIgppOhsLP7uKWtIMp6piGi?=
 =?us-ascii?Q?h3geso29TbxAx9lE2/Dv0hdeiOIV0hRqUCqqC5KGw45JPSl8uEZw2ZFrdRgd?=
 =?us-ascii?Q?A9gvpxT4qm2SwTduGV/2HvnwXiqogt5Pf+CXm3qRWs4rmGHmQvfTyVFyKxHy?=
 =?us-ascii?Q?VtZrYu2yA/atqAQ8zzUighzSufsjKoayWUnSqzLyBdf9K5R2ut9qCOhHp9LO?=
 =?us-ascii?Q?NiVaknRr880DsEXS+4pZFTR+ykuQl3qlvRztMVHC9MvWzD6JKLt8AH2PP69K?=
 =?us-ascii?Q?X0NL8ZCnoM/KFRLvxEEaufrEoV7a+5o1ohd2sfHwfUjYwnnaItrr19gAGyCT?=
 =?us-ascii?Q?T+gED5AxUF3P59lmd9T/sUlooEb2VOlk+fkrPSp5kGsnW4HnOqQeVE4FbheG?=
 =?us-ascii?Q?/7woj/ZBweoeNDziydmj1ELT76i1KGGVtkUQXJVyoCkzCwt/0+inf4FyPDSd?=
 =?us-ascii?Q?WfWcn7Qod/U65acyeXahximA8Bbl5JgQAQc7fpdsMXD4lD69Ep6Ee10yRZQP?=
 =?us-ascii?Q?EPlUOHd3M9q+wfSWLNQR1ZSOpm6urSnai9g6/udpMhpSN/DLQz2JftdQKy/y?=
 =?us-ascii?Q?GNblQhUl6cscQRTkGVMMNeTLnW7rBSrhLanfzbmHjgmgNKoA4RLtIXFR/xO/?=
 =?us-ascii?Q?K80jdXEtG845Q2J5b4BaUZ3gPqUYRQ0QZ8v8AmAUrhSgfC7VLlVi1riCg+iL?=
 =?us-ascii?Q?MWzwYE1dFTBkG3GLoQvxxJ089hlajhRLUwtT0bdS7y6wt2BiPuMytkfVDecR?=
 =?us-ascii?Q?Ue+7RYgv/sQakonuP7Zq36avYh3q0PX0axu7jGY9kaips4VfTGVFqDUGRv5V?=
 =?us-ascii?Q?edhAh/xGn03ji0lvlt3H/TdsTgFWAJKtl7HfOWYFWJkRNHeAzUabzy/S+cxM?=
 =?us-ascii?Q?L0B8jtsrb+YqOTiMIAf8o343APHVKLY0ily+6DHcnKPRXVTarKE+YuKCaNa+?=
 =?us-ascii?Q?ZrZrjoYMB/F3BWuFvF4KLMs6HCrnbbSEog19oBtZ9AS5q46H1TbWYcf7nrkK?=
 =?us-ascii?Q?u0UhMYvRurhzzR/MpJI050LaBEETgl8+ltXrwwoG6vDMQ02qJN+TOul80GSw?=
 =?us-ascii?Q?DXJsQmmVY5xV9HAeQaimCqgcZ036XONUOLlDWr73s0SAn4dX9MWParCe1Lvr?=
 =?us-ascii?Q?rvpiBVYhld5C9v+xIL57ssYgU63zRefLPW978NNVTXLC9QFzZkBvWZTARBXT?=
 =?us-ascii?Q?maVra6n7KSpiPo3GpSZmF/82iVG6WrP1N8NIzAZcxJfKKkGa+/1iaaUCNb7g?=
 =?us-ascii?Q?7bKr4GrhF6zEmF43Iptko/ztkhF9lcTyInQweFf7hFMQ5kv7yn39UC+3INZY?=
 =?us-ascii?Q?J9Bp6QB9jJS4+p348ZQNBkd3M4Jw3L3oPv9Mkgzi5YQOYt5a4bMAMr/ca08/?=
 =?us-ascii?Q?H8g4bR5O1IrIY68luT//FiZEayvarn8=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 9368b12c-1267-494f-3976-08df5c26bd18
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:15:56.3632 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nTGkbBFMVl+rASrbKqzF1ALXMSFEOIerK65XF4ZqVTiZ7iIgObIpRbT97teI3ArxbWZlkBeHdV+G93y0z2nyV/lcRGUj+OLunS4JaUwobHk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PPF1421FF598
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch sync spinand & spi-mem code with linux-7.4-rc6. Here is a list of
major changes:
 * spi-mem: capabilities were added, so spi-mem or spinand drivers could check
            spi-controller for support of specific features
 * spinand: continuous mode improvements
 * spinand: octal DTR support
 * spinand: many flashes were supported

Changes v2:
 * remove dtr caps from atmel-quadspi driver
 * fix issues noticed by Frieder Schrempf
 * update patch notes a bit
 * split spinand driver update on 2 parts: core code and fash driver updates

Changes v3:
 * fix behavior of spinand_randomizer_init() to match linux

Changes v4:
 * sync spinand code & drivers with linux-7.4-rc6
 * add 'no_cs_assertion' spi controller capability
 * set no_cs_assertion caps for cadence-qspi controller, so continuous
   reading will be disabled
 * restore possibility of odd len dtr reading

Changes v5:
 * join 1-st and 2-nd patches, change resulting patch description

Changes v6:
 * Switch flash operating in ODTR mode back to SSDR mode just before OS start

Changes v7:
 * reorder patches as suggested by Frieder Schrempf
 * minor code improvements
 * fix grammar in patch description

Mikhail Kshevetskiy (6):
  spi: spi-mem: add spi-mem caps support
  spi: spi-mem: sync code and behavior with linux
  spi: cadence-qspi: Prevent SPI NAND continuous reads
  mtd: spinand: sync core code with linux-7.4-rc6 release
  mtd: spinand: switch flash to SSDR mode just before OS start
  mtd: spinand: update flash drivers to match linux-7.4-rc6 release

Miquel Raynal (3):
  spi: spi-mem: Transform the read operation template
  spi: spi-mem: Create a secondary read operation
  spi: spi-mem: Add a no_cs_assertion capability

 drivers/mtd/nand/spi/Makefile     |   5 +-
 drivers/mtd/nand/spi/core.c       | 548 +++++++++++++++++++++++++----
 drivers/mtd/nand/spi/dosilicon.c  |  93 +++++
 drivers/mtd/nand/spi/esmt.c       |  30 +-
 drivers/mtd/nand/spi/fmsh.c       |  72 ++++
 drivers/mtd/nand/spi/foresee.c    |  34 ++
 drivers/mtd/nand/spi/gigadevice.c | 117 ++++++-
 drivers/mtd/nand/spi/heyangtek.c  | 132 +++++++
 drivers/mtd/nand/spi/issi.c       | 189 ++++++++++
 drivers/mtd/nand/spi/macronix.c   |  87 ++++-
 drivers/mtd/nand/spi/micron.c     |   8 +-
 drivers/mtd/nand/spi/toshiba.c    |   3 +-
 drivers/mtd/nand/spi/winbond.c    | 553 +++++++++++++++++++++++++-----
 drivers/mtd/spi/sf_probe.c        |  22 +-
 drivers/mtd/spi/spi-nor-core.c    |  20 +-
 drivers/spi/airoha_snfi_spi.c     |  10 +-
 drivers/spi/cadence_qspi.c        |  18 +-
 drivers/spi/nxp_xspi.c            |  12 +-
 drivers/spi/spi-aspeed-smc.c      |   8 +-
 drivers/spi/spi-mem.c             | 151 +++++---
 include/linux/mtd/spinand.h       | 203 +++++++++--
 include/spi-mem.h                 |  58 +++-
 include/spi.h                     |   1 +
 23 files changed, 2071 insertions(+), 303 deletions(-)
 create mode 100644 drivers/mtd/nand/spi/dosilicon.c
 create mode 100644 drivers/mtd/nand/spi/heyangtek.c
 create mode 100644 drivers/mtd/nand/spi/issi.c

-- 
2.53.0

