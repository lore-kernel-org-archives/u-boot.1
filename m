Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F06B606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dPLg6n7u;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=Oii0CSGB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1715640AD1;
	Thu, 10 Dec 2026 22:23:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q2KtfE3L8aar; Thu, 10 Dec 2026 22:23:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 58E4C40D79
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796941387;
	b=qAPZtq1Ks9gvZww5Iunlz5qKMcG6SRnHnEM3po1kcmy0gmb+oJ8wEYl0iznN6ph7iQlS
	 rd3tzboSXEcXiFxfZwc1CvYb7crfrK8LDakvugW0p808ERM7GZwqojw55PAQLsxPIwYIC
	 vjJDIct/fCPavVPDTSpky/SUSGufsQT+Uu1t+bpjwX3Kk7LudTXX9ZBnKHW6ZcozT8DLD
	 r5oOHJkdKQ0FGiKQ8kQb7odZsbeHEd6z/E9g1d9iNG6rGbbZjVWuqgn9qEKBsPyz6FPmc
	 7MmQUpgPN01LPkHr8nQYOO6n7N6OTVaZfgWFUNIQeW/8TFGl7qqKQEeBTnHP7f5ck7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796941387;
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
	bh=S6wQCewYFO6Vp4pbx0pdWvvHyvD7OWbIofdVOGuNBhg=;
	b=ni7nCZ42ZumUzZ3YYOby7txcf1csbPntteZC7fefH4z73q8H852C/0BZdOS5HFKOO5pt
	 pMlzqAIjTWhwM/UrtQXF47WQrlG8JTrh21x2eEcC40/5qOhdimcdt+Jw09QNbCsBoD+5d
	 qjwWjJ0oz3uMT7vIugPi0DXzjvObFNgxwemlpQXYSqD8TxAzO2U3zCCrYdTZ84bYCAy6i
	 VIGXNF5GN36Jo+VRXAUcUrmkMFv2TZRlri6gNCUkx7kazw1pOKacOCZ/vNoJJrM9F2XCN
	 baQGbXMIBh8wuHZxr8XnIfPr8OX1hREFiU/N5QQFM/bce4KVmjW67AeMm5+0Ojne7Ew==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=iopsys.eu;
	dkim=pass header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=Oii0CSGB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796941387;
	bh=S6wQCewYFO6Vp4pbx0pdWvvHyvD7OWbIofdVOGuNBhg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dPLg6n7uH6xXl6Bjo6UA4yVHGGfRLkPIrLGTYv/UweD6YM1t0knPi+RYka+VbUq0V
	 6TItTSFHLbqHF6w3J1dO3qapgWdOV4OohhnxDfcST0zEZd03fGN8xzskZf3qseusmR
	 ifXBiRFf3Y3LCjZoERq0s4p1hofZZACeYX5Fju9yhiJYvNyqruInpV+ffKZaC7CRY3
	 DT2oe5RRXovlHy6E1I8NSqsfjME/yhxlgnEuLSP6QRYOA4iCPAUWTzMrEuqPjXMaVr
	 AhQuAyw9GvuOdc5novsfr4O5iircj/9trBycSHQaRuAnTybVxuCr0ouELqYiodvUKO
	 JKAhgGNOD35fA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 58E4C40D79;
	Thu, 10 Dec 2026 22:23:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F0FD5426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E211340CA0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZsYRPuUBqUyK for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 20:40:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D820640A95
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=Oii0CSGB
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D820640A95
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S6wQCewYFO6Vp4pbx0pdWvvHyvD7OWbIofdVOGuNBhg=;
 b=Oii0CSGBOB1zqnBPY8XI5q5qu3Onu5y9nc5oaLo/MPbuEY81YJdP4aZ+59m4tWOikCCPpdktTeETGsH3uCb0pdi7DQvvXVWrh0ReQ4Zof2f8roMXEqAgiDsGpiTj3IAiPtz+rILYTZBubHou8JW/Z2gKtTiKXnIv2fe03FnrSKvDsUk8h7EsyO+vd7Btz7YsSwkVJvoTKZVKxn1DXTyl357d9PMLNq9v+9aKEM5mOj92OUpH0vwQbqmU1Ky2biKw3ExOes/pbmjn21Li5+M9H4JyqkeIxhsvg39xSI4e/4uy1j2/mz8LGCSEcUgAKE7fJb+sv6O6VulAetMEHnfzjQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by AM9PR08MB6132.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 20:40:01 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 20:40:00 +0000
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
Subject: [PATCH v5 0/8] mtd: spinand: sync with linux-7.4-rc6
Date: Thu, 10 Dec 2026 23:39:43 +0300
Message-ID: <20261210203951.1476332-1-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0271.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e6::20) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|AM9PR08MB6132:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2e7b77d3-a626-4842-9a22-b4a157c294ea
request-id: 603e8b93-0a9d-4011-c3d5-08df56fdc2c7
X-MS-Office365-Filtering-Correlation-Id: 603e8b93-0a9d-4011-c3d5-08df56fdc2c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|7416014|52116014|1800799024|376014|11063799006|56012099006|6133799003|921020|18002099003|261009221727099003|261028144727099003|261026121527099003|10067099003|261009223327099003|261021123027099003|261009221227099003|261026140227099003|261009220027099003|261009223027099003|261022105027099003|261102123227099003|261021121427099003|38350700014;
X-Microsoft-Antispam-Message-Info: BWNA/6/0a4vP27mLXHwY5hqr2WEQhP45qHQPzGjTqp0Yyn4RMYnKdfxHA+cbDL9yMGo+qugL69/hI1kRvgbNnOrTXjvYl5afbBzaCBLL5jxyIDC6Em7G0Ah6pHujRTwAWI9ENQKdpC2eSbqqFWuD2UkRrxIH3nKxqmYO7u0hBV1Ma4bbjOy2wbevBJ0GRQoz8aS8u1yyOc/wNb4AArp5z+WjxlL+VmJ1KtrrsY+sGc4131EMbNmJfHRaxOj+j2Qwx9/WZ5DWfkiIjtsgKUJG5pp9yKpucY0jzwYrjtKmi12gmcRxZKaYnffCgeghbkRYPiR4Gx9qo45RaPfA8UxlzJo67CwUn6tu8wcS5SKqvHWwzauD0cm5vGG7dNGCWbAToni0p1Sn+SG1hFCdKiIgCJW0KpMuAU8Kckct2HORWqLixoa24b6BPoGIEEibW6Jy+iuZS3c0kbcH/UWGkCjgZ+EbusmZ8WnTAXEWFYvTGp29AU/MDtfYjB+g7qb9MHI05lsRXY6CrKtCCXKGiLMJCKguvkyP9qDh82lzjHTxojAmeBObKZUMfnXgWnulq41mvIL16b+SevrGIY3wSKRPZBHEQrDoiwH646w4zoitrP4k/05dlL1ixxjHPbtL1Q3h3U+Wst2LZ9ArrtEbH1K1bgI0kJ71rlE8QKMPGA8Om6qC1aq6q/9vBtJFAbd4MNT0CfiB3tT6xuRSUoW62qGvKZO4x+SeEBZLjrs7O3P9xuQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(7416014)(52116014)(1800799024)(376014)(11063799006)(56012099006)(6133799003)(921020)(18002099003)(261009221727099003)(261028144727099003)(261026121527099003)(10067099003)(261009223327099003)(261021123027099003)(261009221227099003)(261026140227099003)(261009220027099003)(261009223027099003)(261022105027099003)(261102123227099003)(261021121427099003)(38350700014);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RZFiotkfvd/IBgeyu9POYk32HQ+Wc5kCysG+A74sIX9bWljwyPMkFxD9JIa/?=
 =?us-ascii?Q?M21s6A+B+hg4D+UMGO8toAt9MC0hWwCc5urJE+6HCPONARnkQmvsV82J8SnA?=
 =?us-ascii?Q?tZg6LW9kRr+tj+gx+SrIh49/x3OIcg5qQCUsDjfaIZnXd2B6O0hwvyGXLU2I?=
 =?us-ascii?Q?Ac5ncxd8PKoGvlHQCPp/4lc+5KNdLJN1fg2lr4sqYN+0v2XbT0Gozpf6vSBI?=
 =?us-ascii?Q?H+G4aIWDe2VEZ2jvI8/qs5fHNjFRBIcAVQVIMZTQ3Bab/NxPj10OQQrJjGCV?=
 =?us-ascii?Q?gD9g8QgMUkLQaZAAZ/d6mUK2uVUJy9J/4zxmrrrldv8PxSvXFeIK5Evkqn/B?=
 =?us-ascii?Q?gPaExT9r4ArAghOvktA9mVVQNltZRsvzcFmRi3xt25pUyaTgRl4IgyL4wYmM?=
 =?us-ascii?Q?Kp5XJcI7jxrifurQUHJ+JynKPEe6RmqXNhk2PAIOK0iZKjLW2QW2P/oEcCez?=
 =?us-ascii?Q?kbLWqmazWxXNnp5lRzYtxmo7Eln1W24SdZUci2+GwLTLqz2QENJftmTCVhNd?=
 =?us-ascii?Q?/EdF85TyvZdFxqpFK5BCPw6mgK4drB9XYuI7eDvYQYbYpmal0YZz5Q/wjHac?=
 =?us-ascii?Q?CYylaz7YrhwwE6KWA6lyOD2lFJyDtgfU5ZNki03abHYd1WpuqdeG3RRtwK7g?=
 =?us-ascii?Q?ihjHWTlAEI0n2No8qrFldGAsyiwF1GXqNeAfAnJ2nCJjK0Ex7wzEsPObCHf0?=
 =?us-ascii?Q?FmvjUVeqlaRJ5xZEle2yPdFm5bZRfq4osuGIvJcNHRLdviyz8yZFjGlMJoSE?=
 =?us-ascii?Q?v2v2dxpw+PJc6B9e4fVYQqGKm/Witab/ipPMz0qnorJ8l+m9fA5zDg+RMfzf?=
 =?us-ascii?Q?J4e1a4LMIm6nSr+D2S6lCl648NLeN8lNBRD+LOWAiXWyB//P4S78KrGt8C3d?=
 =?us-ascii?Q?F56/K2VgyiuKRTSRJLmx4qufz5kMf0B5v3cDOwdaKh/ozHM8JcYFygGbp4kY?=
 =?us-ascii?Q?gXLgn+Y1pKdPufaSkQwIu00eiT0nR/Z6N2MoXorbNJ/T9xsU6yFVI0iMAh6O?=
 =?us-ascii?Q?sY/r6sOAbGOKwn5OSHIavYDeAFSbvcumQsfsXifEpWwmvXV2RmtwVscSLYTr?=
 =?us-ascii?Q?41g1l3MY1AobonpGHF//y32yJaCVMnZA4ccQjNw4rUULZT8NzmxPG1QSUM9D?=
 =?us-ascii?Q?a6yv17Lxz0ICTdm5O19KvfM/ZQpcVgyD1awRldHt6//OlIykppiUvLS+zQIg?=
 =?us-ascii?Q?qQ9oYjxbc3UcwWGY1a/pH53IQ6WB3uFGkP1IcGi8ZOfR9HRD04FsjCVgTwSL?=
 =?us-ascii?Q?M1kxJumY9u6cP1AjjyGiBmUURqakPH/pD37npDqMWPex0Y4Rn+4RlEihp5Ip?=
 =?us-ascii?Q?hZZClSoDZPkxe/eley4shpCsPL4qwsCTidqd6BZg/M1KhGBWrDEDs8JMUT2c?=
 =?us-ascii?Q?3AyR0JupKFmIQPNjGomxseOXBMgshyM/IgtwM+R1JNAdX9bv4jVXM+Qnw2x2?=
 =?us-ascii?Q?oD22bMb4bqeqmPA+DRgdmoq68P+T5tytnWbtjQhQy6YK5l2sD1m6vqU/H/sy?=
 =?us-ascii?Q?J6iR/4xDPG9fvX0pkkp/blWZ2MSuPjF5OGgOjnbXvWpHbolNCD52n0zIGM1t?=
 =?us-ascii?Q?3c4uOOodQVO8dv3aiy/CKw7GIKxZTpJIan0EsrdVLSNRMktM/gYliJjonqvT?=
 =?us-ascii?Q?ID/Xo2IGlN39HfXZSAemKga5Cs88MJE6IaroQr2azaFCuUFH6DqSKw+4Etdg?=
 =?us-ascii?Q?aNrUcu2gBjL5DQdIxbRelZU5dVPOx0fCle3MOvfIQ9JGJC32dSIU4fdrMcrm?=
 =?us-ascii?Q?W3iKAu64iLZHDUQ3qKsgl+//uhKHTMY=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 603e8b93-0a9d-4011-c3d5-08df56fdc2c7
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:40:00.6867 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5kEFeTWBYUhUzdr2u/5DpFkJvKrS2+AUJnCndzy02CDQCNEJ+7F9a/F3gMZPq5dGWTEqcHa+veHjVYANBVdit/oTELL6fHnmxd65x0E6RSA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR08MB6132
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

Mikhail Kshevetskiy (5):
  spi: spi-mem: add spi-mem caps support
  spi: spi-mem: sync code and behavior with linux
  spi: cadence-qspi: Prevent SPI NAND continuous reads
  mtd: spinand: sync core code with linux-7.4-rc6 release
  mtd: spinand: update flash drivers to match linux-7.4-rc6 release

Miquel Raynal (3):
  spi: spi-mem: Transform the read operation template
  spi: spi-mem: Create a secondary read operation
  spi: spi-mem: Add a no_cs_assertion capability

 drivers/mtd/nand/spi/Makefile     |   5 +-
 drivers/mtd/nand/spi/core.c       | 519 ++++++++++++++++++++++++----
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
 23 files changed, 2043 insertions(+), 302 deletions(-)
 create mode 100644 drivers/mtd/nand/spi/dosilicon.c
 create mode 100644 drivers/mtd/nand/spi/heyangtek.c
 create mode 100644 drivers/mtd/nand/spi/issi.c

-- 
2.53.0

