Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2B7606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=asm6PmtN;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=FV0ruKF/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E9441411AC;
	Thu, 17 Dec 2026 13:33:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TtRkLDmmY9AN; Thu, 17 Dec 2026 13:33:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 951C04119C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514406;
	b=XHknJa1aCbfPsEkn2wNEoznUmtPNfB5sQTrR7lLdYIEhWWKqxuSqHGWV31PWfuqeh/D7
	 REQJpODh3DN7jo6Sxb7Nb3EDb9VfzicgDDDhGHizlu4MZ/sodZSYgmFa8b4u6ScHtLEyQ
	 xOSU5miVx3W4tXBn1pnk0UPekJ3ItXP78cH8zOVp2P5qynQV+FOlrUaVpV9g7P2VfDU5s
	 32cRVn7DflK5ED+Qf+VIOEqxTA65LiQPCwxFB8r2wwvzaM8ioFAy4B3kJZncvHc2J5hXK
	 8UQqVVjU6mpv8isYNciCnvb32p7fBZgB7nGJC0aJ0yPCVkgtvbeAmRhnBW05ZFYxsbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514406;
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
	bh=6Mhft3L4rHW1d7qCcdPu+2taU3klkKWgSAeFmOQVmH8=;
	b=FbfxfRrReFYCbyO1zs98L2IJ536sM77xl3iPzy+ZVSX0PgCyb9se2gg3lbDEWnxEfgHR
	 lkHWVWhvw77yB/tFY3FLgAdDf4cvxJDMgkGkRrokc0hzwa6HoSYp6JsDbDEFfEeftiWu3
	 Bu6qKX6xHpIPbJVZIQuZX6fMut+RrmsYK2BAbjQ3KA65jwnr1/pJ5Z6FkDN33QY0vWPoT
	 +WTJRVRZxZabkLCGtgZEyYddjF18lz8Hi+3Q0ZY9OwqLfAlb5xniArlhlaTBy5V4TmpCg
	 QCH148nek6Z0cA419iLNZH5FGv968V6+yy1VyUsH9seoTTpY4MUArEffk1YEqRDQk5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514406;
	bh=6Mhft3L4rHW1d7qCcdPu+2taU3klkKWgSAeFmOQVmH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=asm6PmtNyyKdnUbZqhggni4aEN85YJ/UuY9kSl69T8/Ga6nL06AOR6h0KSO6fgibj
	 N5M3myJwbhqNsELnf8XBGM59utsgFCan/NCWhhU0R90F5Ffnh9shoyBQuf536Eh32o
	 39KlLRJC1oJ9I7EpcQ++g26wRTb5H5NrL7ZiGKphP1i4Zu49yEvbdgxv8/ZwY2rteV
	 lbetMfxWJoEkOb48AifaTb4rFnMBWXiJif2ZQUgGrjlK8yjxWwFdCqd0Yufh286Q2H
	 5GdP9j0nwf/ONs0ezt/Is3x5TUddid13yZjshJH71/VSRM0kLgoLptKIfqwNyOhNVu
	 1quk2d32lU52A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 951C04119C;
	Thu, 17 Dec 2026 13:33:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 49242D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2F99760ED7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ocpmebKwedLZ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:16:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DA46860AE3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=FV0ruKF/
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DA46860AE3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6Mhft3L4rHW1d7qCcdPu+2taU3klkKWgSAeFmOQVmH8=;
 b=FV0ruKF/67aXc2bkupttcgVNTwCF4mbVGlN0RzrJxvdSyyPDtsNBSmKai44zo+aocu56ZG3yK3WHQLuVN/6Kd2DQVRMiHlwZ//O+CGrtmQOR/22lerxgtJ5OIWYAncPHK7pddH9GZgLyj77GNqwse5ZD4Hil7MjS+NF7mHAzGxmDp29hutI7atnumxcZEcEXjRhs4fwecmKatHZ8GkFOb6rkx7OFpNuSrSVjAanehbQz/KQrwkYmHhcczJG1FPJzeETJaLduXVpT1NC43dBazwkX8+d1iAss50Z48Oe63sOBQRwc2GF/ZH4zQKiuq9WCZUN/xIDDYrPyWtVmAjl/Ow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by FRWPR08MB11636.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:16:13 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:16:10 +0000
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
Subject: [PATCH v7 5/9] spi: spi-mem: sync code and behavior with linux
Date: Thu, 17 Dec 2026 13:15:43 +0300
Message-ID: <20261217101547.4063930-6-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|FRWPR08MB11636:EE_
X-MS-PublicTrafficType: Email
client-request-id: f253907a-9566-4c8f-a3df-4ed813f10cc6
request-id: 321dd3f7-00e1-4299-da18-08df5c26c5be
X-MS-Office365-Filtering-Correlation-Id: 321dd3f7-00e1-4299-da18-08df5c26c5be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|52116014|7416014|376014|56012099006|5023799004|11063799006|38350700014|18002099003|22082099003|921020|261026140227099003|261021121427099003|261102130727099003|261009223027099003|261102123227099003|261021123027099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: P1MavWO3V3dZccmrTE95TwqWvVPvlgODX13a5GDCmgKIWxvgbX4oS8PJkuEqfiwDQHI6GbHX8iXjem0I1TT5RgnoTLZgy7BU23U8K1t2vA9K6KTtKhZJwD5ED5EPAngBxNB2LWVhMTGMZoRs1e0EaL6m4wvGSH0x0MmH8TjxwUDR5JXK+//035+Bixm0qJegVmQJhsCWAlSb/gbHHLjj7xVepsiA5qrIadGEMGy/+IO0Hy09paZGntI8/lNOdbBFMrxqslVoFUmSKr4BPyNywjMjlqKoAxgSSJLut3qTnICK9AzYC5ztRWduG2GnlOFoQ4xRsmJwWDcnvSmFr1hNQs+tdZW/KxxMENd8VuCjcsfuVIlRWafNxm+UBLQ+gG05TuCeUR1xI2c+BZENu59GWQU4U05SFeEEbQ2lS7uhP9v3r8gcMVlze79TjlslMPYuaUqlTO4UaHfCcdIY67ZW0+TebGIMqo2GPjdEoT87OKkIoWET2mLR3Ns/DYZnHUWjNz4LQg7eM0LyMF0Fadxjevg/ZSe5qY34U8QMkXq8f5jnHtPnBXWyFHQJTcrqLRzKGhqaxeNlNCrN5TcaslCJ9BeWIA2eZJk7hD08mzQ9aYDjyn0wapPKce1jOilXvTwPtUWvV7caK230jaoVz5u6ZTX59AlGP3ZVvjWfmOdryfSPLZ8jVswJF+df3rJnY+1TH9yNaVMETHROVn5w7mM58bJiRGs7BkQhNTofwCAFY0yLFSbUZazNVKSuE/zZ9d4g
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(7416014)(376014)(56012099006)(5023799004)(11063799006)(38350700014)(18002099003)(22082099003)(921020)(261026140227099003)(261021121427099003)(261102130727099003)(261009223027099003)(261102123227099003)(261021123027099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dhgfiRLlnHRxbMWDKBPeE2nQtfnRv8AaaLTGAr9usWHc4lJ+idFIVnnHpl84?=
 =?us-ascii?Q?a8C7Df92+uqpKLEomDVh4TSxZHFv0eHI90XV87LY36leeshF5wtkmtnWeRkT?=
 =?us-ascii?Q?bhw1IzZhla2kqLoMc8WIqy0zMphEAxPhOMLDAmzcxY3CQYxCQ4IzjAfCmfqc?=
 =?us-ascii?Q?0mudEv/649COK/4eAWPcdNX7yH9EjS/pru7mNeyHjdda7l//CVvAXFbpDq3A?=
 =?us-ascii?Q?m0ZOCQhPn79pmCQU46ZqWGrKclX6RiCqSDqpzCXngdXzQJGx/T5G2lL02lKm?=
 =?us-ascii?Q?pDLsudIQQpXVwwJHuOEuLnFRUJMw6pNWWGqiCepFdHzOn/KBkYzIE/dCeCsG?=
 =?us-ascii?Q?RlwpdDkC4qda+GOX2cGP00h+8QQkQxJDImZ88uvLwiqsjZNIhBAZ3+uILlCJ?=
 =?us-ascii?Q?/WfINrcry+4nSrUlo+obscik5KvoQWmPAmTcIYzVxWXpO8qH0HQmihzojBoE?=
 =?us-ascii?Q?9vNFVw7gp6dpznRiNiB5tezGjf2CBK/NJWGKs8jInvXTQTTD27W7OQsQR0Yv?=
 =?us-ascii?Q?wUa1BYTWJbejQ2ex/dK7EiVfVpt0QKSaioSCycN64x3Y4ZX85oZyfACwZ7MQ?=
 =?us-ascii?Q?bT04bcjaNtB+4jNzpsUwlbRD6lJ+qa8oRmNtM/mQa/xgAwgKcxS3bMsPH1yx?=
 =?us-ascii?Q?KBnom2FOcqYX1tSXmpgzOvjci+vPYvPzsrs9tcg1ivV2GTDoTnurXZxDe8Tu?=
 =?us-ascii?Q?xR8p6Fx9K6U72KfZ2bJ77BT/V/RxZFa4F58LoLolVsm3uRxUV0ZjXO2uZI8U?=
 =?us-ascii?Q?JT5UlYW2YfpKM7ucgW3ieFrzy8hszMP0vtIuEuLbypTL8UJtpqLWZG01PZ7a?=
 =?us-ascii?Q?VMsmkBQ9s9qIRavuQV10D23HY94RUVLKl8Kb2FuFIZWRYUHEXSo/Qai/CtDL?=
 =?us-ascii?Q?Qr0vLCAp+j03/3xT1V9wU5/yl/p3xqmtUx++MZvn15hzdgqDd21UtXCfeSMV?=
 =?us-ascii?Q?WINiWzzCbAPLVDmr5P1+bTl4bvQ+yFQRZTeSmuEQGceG/O1v0odmUe7zoJjm?=
 =?us-ascii?Q?zme3KATXU1tPVO6TXC9ETi/kUXohfnHT4W7yq4q5QljTcB2ZE5TVRqcdaZET?=
 =?us-ascii?Q?Oti6SrgTU3/q6aWlLlLZYd9KwePY5AbOGZWbzV+tfX3wkkezv0jdQr5vfk5j?=
 =?us-ascii?Q?+7Hpuyj+f8dI5KFwODvU+NEMTgBR8ZXGsg7jj6DYeRqsfMAhjvuRYtdZCyfB?=
 =?us-ascii?Q?HpN/d0oZIhdRp4yqoOYw1pj36WX4Nsv0oeXBSiG2BSNT6AEf1YytrhZNNCdu?=
 =?us-ascii?Q?CfO0qTL8ZAyTlp2NdCgEedCTBVKXjaA10udYbR457TiIL/iz8+34VRR18qgC?=
 =?us-ascii?Q?97fqyFwvCt/xZCa/MeEhOw+2mqm0n9rqtIPeOKVnFKojpGXZ03qbmFkyJIK+?=
 =?us-ascii?Q?efi30+RT5p3dQooJA2VouFE/32HqrEvh+G3LSOeXq9SOWqe45brTuxx1JpGL?=
 =?us-ascii?Q?lOfu4UVHzFFB1xikVxKyFz7nvt0afxxGJUkXqUiZ7gQ7bQlSUpPcWMT7kHXJ?=
 =?us-ascii?Q?0jAquaxRO+vstHZxQwIwBe36Z4kj60gKWMT5CNpbxObv32+AQNjRUuhDzdfk?=
 =?us-ascii?Q?jWXo3kIHOUeQdtFG3R6lHN5UrPp4KyEX+MakuWqUDUQdOTqRmNg+0LiAHXzY?=
 =?us-ascii?Q?tORAuhRD2mCo8gPSh5VuPgUGi/4yreR+az2ullj6Rke/5SADblnqgfIDLKKh?=
 =?us-ascii?Q?8arJl4HGHvdeKTs8EEp/JgwEQbkEp57BCmvL8w335I9SG7UGnXYsxDspu9qK?=
 =?us-ascii?Q?8wfhlXmY/bT7cTvcimiHVDnWy21m01s=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 321dd3f7-00e1-4299-da18-08df5c26c5be
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:16:10.8533 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DxBrca4SYr+sDqgaXO6P3qzxI0Tdme7MyONIiaynvckX3Q5spMB1Wdf/KJ++XfY1vIHY0bydbzCKJQSVyf8mrNHhLQnrG2+QhRMG5Mqhxqc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR08MB11636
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Align code and behavior with linux-7.4-rc6 release.

Changes:
 * add comments
 * use the same error codes as used in linux
 * add more checks for spi_mem_op
 * add macros necessary for spinand dtr support
 * remove unused macros

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/spi/spi-mem.c | 65 +++++++++++++++++++++++++++++++++++--------
 include/spi-mem.h     | 26 +++++++++++++++--
 2 files changed, 77 insertions(+), 14 deletions(-)

diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index 527d5e67aa7..b43753bf36b 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -22,8 +22,11 @@
 #include <dm/device_compat.h>
 #include <dm/devres.h>
 #include <linux/bug.h>
+#include <linux/bitops.h>
 #endif
 
+#define SPI_MEM_MAX_BUSWIDTH		8
+
 #ifndef __UBOOT__
 /**
  * spi_controller_dma_map_mem_op_data() - DMA-map the buffer attached to a
@@ -214,6 +217,45 @@ bool spi_mem_default_supports_op(struct spi_slave *slave,
 }
 EXPORT_SYMBOL_GPL(spi_mem_default_supports_op);
 
+static bool spi_mem_buswidth_is_valid(u8 buswidth)
+{
+	if (hweight8(buswidth) > 1 || buswidth > SPI_MEM_MAX_BUSWIDTH)
+		return false;
+
+	return true;
+}
+
+static int spi_mem_check_op(const struct spi_mem_op *op)
+{
+	if (!op->cmd.buswidth || !op->cmd.nbytes)
+		return -EINVAL;
+
+	if ((op->addr.nbytes && !op->addr.buswidth) ||
+	    (op->dummy.nbytes && !op->dummy.buswidth) ||
+	    (op->data.nbytes && !op->data.buswidth))
+		return -EINVAL;
+
+	if (!spi_mem_buswidth_is_valid(op->cmd.buswidth) ||
+	    !spi_mem_buswidth_is_valid(op->addr.buswidth) ||
+	    !spi_mem_buswidth_is_valid(op->dummy.buswidth) ||
+	    !spi_mem_buswidth_is_valid(op->data.buswidth))
+		return -EINVAL;
+
+	return 0;
+}
+
+static bool spi_mem_internal_supports_op(struct spi_slave *slave,
+					 const struct spi_mem_op *op)
+{
+	struct udevice *bus = slave->dev->parent;
+	struct dm_spi_ops *ops = spi_get_ops(bus);
+
+	if (ops->mem_ops && ops->mem_ops->supports_op)
+		return ops->mem_ops->supports_op(slave, op);
+
+	return spi_mem_default_supports_op(slave, op);
+}
+
 /**
  * spi_mem_supports_op() - Check if a memory device and the controller it is
  *			   connected to support a specific memory operation
@@ -232,13 +274,10 @@ EXPORT_SYMBOL_GPL(spi_mem_default_supports_op);
 bool spi_mem_supports_op(struct spi_slave *slave,
 			 const struct spi_mem_op *op)
 {
-	struct udevice *bus = slave->dev->parent;
-	struct dm_spi_ops *ops = spi_get_ops(bus);
-
-	if (ops->mem_ops && ops->mem_ops->supports_op)
-		return ops->mem_ops->supports_op(slave, op);
+	if (spi_mem_check_op(op))
+		return false;
 
-	return spi_mem_default_supports_op(slave, op);
+	return spi_mem_internal_supports_op(slave, op);
 }
 EXPORT_SYMBOL_GPL(spi_mem_supports_op);
 
@@ -266,8 +305,12 @@ int spi_mem_exec_op(struct spi_slave *slave, const struct spi_mem_op *op)
 	int ret;
 	int i;
 
-	if (!spi_mem_supports_op(slave, op))
-		return -ENOTSUPP;
+	ret = spi_mem_check_op(op);
+	if (ret)
+		return ret;
+
+	if (!spi_mem_internal_supports_op(slave, op))
+		return -EOPNOTSUPP;
 
 	ret = spi_claim_bus(slave);
 	if (ret < 0)
@@ -630,7 +673,7 @@ spi_mem_dirmap_create(struct spi_slave *slave,
 	struct udevice *bus = slave->dev->parent;
 	struct dm_spi_ops *ops = spi_get_ops(bus);
 	struct spi_mem_dirmap_desc *desc;
-	int ret = -EOPNOTSUPP;
+	int ret = -ENOTSUPP;
 
 	/* Make sure the number of address cycles is between 1 and 8 bytes. */
 	if (!info->primary_op_tmpl.addr.nbytes || info->primary_op_tmpl.addr.nbytes > 8)
@@ -808,7 +851,7 @@ ssize_t spi_mem_dirmap_read(struct spi_mem_dirmap_desc *desc,
 	else if (ops->mem_ops && ops->mem_ops->dirmap_read)
 		ret = ops->mem_ops->dirmap_read(desc, offs, len, buf);
 	else
-		ret = -EOPNOTSUPP;
+		ret = -ENOTSUPP;
 
 	return ret;
 }
@@ -848,7 +891,7 @@ ssize_t spi_mem_dirmap_write(struct spi_mem_dirmap_desc *desc,
 	else if (ops->mem_ops && ops->mem_ops->dirmap_write)
 		ret = ops->mem_ops->dirmap_write(desc, offs, len, buf);
 	else
-		ret = -EOPNOTSUPP;
+		ret = -ENOTSUPP;
 
 	return ret;
 }
diff --git a/include/spi-mem.h b/include/spi-mem.h
index 7e85327ca48..f4c332fde25 100644
--- a/include/spi-mem.h
+++ b/include/spi-mem.h
@@ -22,10 +22,18 @@ struct udevice;
 		.opcode = __opcode,				\
 	}
 
-#define SPI_MEM_DTR_OP_CMD(__opcode, __buswidth)		\
+#define SPI_MEM_DTR_OP_RPT_CMD(__opcode, __buswidth)		\
 	{							\
-		.nbytes = 1,					\
-		.opcode = __opcode,				\
+		.nbytes = 2,					\
+		.opcode = __opcode | __opcode << 8,		\
+		.buswidth = __buswidth,				\
+		.dtr = true,					\
+	}
+
+#define SPI_MEM_DTR_OP_PACKED_CMD(__opcode, __addr, __buswidth)	\
+	{							\
+		.nbytes = 2,					\
+		.opcode = __opcode << 8 | __addr,		\
 		.buswidth = __buswidth,				\
 		.dtr = true,					\
 	}
@@ -45,6 +53,14 @@ struct udevice;
 		.dtr = true,					\
 	}
 
+#define SPI_MEM_DTR_OP_RPT_ADDR(__val, __buswidth)		\
+	{							\
+		.nbytes = 2,					\
+		.val = __val | __val << 8,			\
+		.buswidth = __buswidth,				\
+		.dtr = true,					\
+	}
+
 #define SPI_MEM_OP_NO_ADDR	{ }
 
 #define SPI_MEM_OP_DUMMY(__nbytes, __buswidth)			\
@@ -116,11 +132,13 @@ enum spi_mem_data_dir {
 
 /**
  * struct spi_mem_op - describes a SPI memory operation
+ * @cmd: the complete command
  * @cmd.nbytes: number of opcode bytes (only 1 or 2 are valid). The opcode is
  *		sent MSB-first.
  * @cmd.buswidth: number of IO lines used to transmit the command
  * @cmd.opcode: operation opcode
  * @cmd.dtr: whether the command opcode should be sent in DTR mode or not
+ * @addr: the address attributes
  * @addr.nbytes: number of address bytes to send. Can be zero if the operation
  *		 does not need to send an address
  * @addr.buswidth: number of IO lines used to transmit the address cycles
@@ -129,10 +147,12 @@ enum spi_mem_data_dir {
  *	      Note that only @addr.nbytes are taken into account in this
  *	      address value, so users should make sure the value fits in the
  *	      assigned number of bytes.
+ * @dummy: data for dummy operation
  * @dummy.nbytes: number of dummy bytes to send after an opcode or address. Can
  *		  be zero if the operation does not require dummy bytes
  * @dummy.buswidth: number of IO lanes used to transmit the dummy bytes
  * @dummy.dtr: whether the dummy bytes should be sent in DTR mode or not
+ * @data: the data attributes
  * @data.buswidth: number of IO lanes used to send/receive the data
  * @data.dtr: whether the data should be sent in DTR mode or not
  * @data.ecc: whether error correction is required or not
-- 
2.53.0

