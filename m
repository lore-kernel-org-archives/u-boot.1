Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD40606A325
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 22:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mv0miqNY;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=yhkphfLS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 86AE460898;
	Wed,  9 Dec 2026 22:09:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QEk_lRDNn0YQ; Wed,  9 Dec 2026 22:09:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 39BED6089E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796854198;
	b=hC4PikeoZajdOFdtT6IynlNAcrUCYR0L0I7WGr202DrDaBKgAYWidrIcf54iaEP4hVLW
	 eru5CMWnyo1kp/1G6NuI+nYHwzwqH1t/8XlRSJQ5c5rwsQQejN+Ag0FniXG1FrDdoXLyy
	 CXvkncbb5eXRRO6jTN0EmM8LrHWMZr1p5n5WTVOuVnV7WoONHs8aLN0I+aiaWcNxqtMrm
	 8NJ3SncD8Ygpj+W/vdJGCwgT2GrG6rTyaMW6NqqAtkW9UgWiDg4iznxNpkETADDbDHdqC
	 Zzc6n8p4KHdDwIe88hTp1cdWDso7E4tf33086/Zf4PUWiCMDIATTQlh2BCRomevWjYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796854198;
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
	bh=juVEpXYbuM7O85aBc8jzsFC7Ua0DvU2e/cugcMpccWg=;
	b=dMeJyWIINnOUJU1KyOOhSO/SHyio0x1Hwdvn90qA69R8CPxA9VaFMs0uxsj0/funx1xM
	 zBXPaKsNBEj2UKUzwQuDdnMtW3QLOTiGOr+AOgkZqTDvIBIt24a4izD+4T8Zw6yEQBPjO
	 4G3aWiYOVypAduEYVuvV2vh0UBySN2h4jXzZLtFcJhDm8oOnDUVwbH9MiGo9zen9v7c0U
	 71Xrmpm76To5DZsgiSQckxlDK7epg3CRsbG6ZZLGm+BmRwPxbHCgDnhAubB0N+STyhDOI
	 jI7jMT365of+eIdmLMT/xto15FiEtgOQICLgc9ie/mIz5r59+nZEOfxsjDLgkGdwCVg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796854198;
	bh=juVEpXYbuM7O85aBc8jzsFC7Ua0DvU2e/cugcMpccWg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=mv0miqNYg7iiUwR2zVRVpSvLG/zXodRj1hWP5eHIC0MHyKiyAP158UHdaL7U2Zewv
	 GnwW3PX+xHsJNPSijmI41KMMGi23pO2YjbMhAAGRtlrg0olmkrUWrdvkqvqsZRTrjb
	 fdb+oU9R2aGWeyV0dHOykr2d89P3SO2gLlrOoyp6U9PQRz75mlqm0TWuTGe95uYg/e
	 Mz4avS/KSvJMUTnThFTI4O+7OST+vyelS1Swx1+iKktt0Fdo5UhZ4TUF9RQtTyT42W
	 BdIdYiLv6tH7bd63DAW11HqVwBTYoHJ5aZtIEqjRn8Mnxi83DM0xpYvQjUmWEAhgUK
	 FuTruiFd//VaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39BED6089E;
	Wed,  9 Dec 2026 22:09:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 508F6372
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:12:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 413B540724
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:12:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ooUv9ONn1f20 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 21:12:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C6DE5405D0
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=yhkphfLS
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C6DE5405D0
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=juVEpXYbuM7O85aBc8jzsFC7Ua0DvU2e/cugcMpccWg=;
 b=yhkphfLSu7nxor7OYshf5GGtEIpABV5/STZ3LgEki6O2bGJbsuMZkU6OVyI2jcOp26qjs+aEGuBsAfAYsKAUwX38tpxZty4i43ljo+yhXqQ00nMNGLmOWf8IXsSHpihoDX3hMPkH5//yY9ej9TIUIFlBvYFOY/Xc20+C8HbGU14npIJ/8mJNdFuoh7P18vCBkHpAOtVicxgZ4FYszD+V+Ku8RCYxIEQSA4Yg+8DZ+bY3KsM4xCqydjUR48r8fwn5UIk9deS6WgDCe9VTR+u3tfehIySKsaR/HMcpw6aJpZ3f8TXAiRR+Z6r3GBaA/K9HhyJv98dFmPU4eQEacUnagQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by VI6PPFF61F25F2C.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 21:12:34 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:12:34 +0000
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
Subject: [PATCH v4 0/9] mtd: spinand: sync with linux-7.4-rc6
Date: Thu, 10 Dec 2026 00:12:13 +0300
Message-ID: <20261209211222.3871071-1-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: GVZP280CA0057.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:271::11) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|VI6PPFF61F25F2C:EE_
X-MS-PublicTrafficType: Email
client-request-id: 11736c35-36f1-45bd-a874-021ed7aebb53
request-id: 552febc3-5bf3-41bb-0076-08df5639251a
X-MS-Office365-Filtering-Correlation-Id: 552febc3-5bf3-41bb-0076-08df5639251a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|7416014|52116014|376014|1800799024|23010399003|921020|261009221227099003|38350700014|56012099006|261022105027099003|10067099003|261028144727099003|261026121527099003|261009223327099003|261009221727099003|261021123027099003|261009223027099003|261009220027099003|261102123227099003|261026140227099003|261021121427099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: zxp4RNMgPoCcMXoITNGQ5MQyrDzGLPbINGcBvQ8qwwrMmNcZLuqFh08SciLRyrx1SLmlD3X8MVl+u/CTscREnF0SE7B9Re8eoZbwEGRK3Paf/J3m6wOIpNmiHfmi5SnJwkty55QqSEPXwDHJp8fPULpvLabXyWkNiJSFkZIrm25NhmE8N9ULavMLKwrAObenAHjySV1NZv2N86WVbJibrS8kQOiaZoGr1ggRiM/EuJmugevJAiHyX9z310hZJ1g5f2WCOx9FbM6Hi8NUXQ79TPRXYLyRPBqzUqhKipOfGJmU9hY5Tnb/UGkLKw5CXGkTKpOW8VPYJX6FAuNd+aS9n84BrxnlIBRdhS9w9Zyx21o4LlwlxCicBC+qceHWQf/UdCXOsjjj+kik06K3ajjKqJry9w7qsU3RBM4OyEL2zOyK8cm5mChuAFLEDcDzhQNK/lUeKmIm2Vk6cqBcokOJZzvSRkLnhv4U6P+wA1BzPwWkG59p2tCtOhTaoTRVuz9K0mGXGLMiqeh6HyA0skxt5dhP1Yy/wzBNGtdjpsYLsfpAJTGiEc8DSEDI5qaI+GaQVMwc8uaEJOsVApajpBWzgiJ4YH6urCnHzAsw3UuifJ5jeNhTS03e4dsMpGElfL6E/pbikBaZ1Ljm64lGxcYPtcJ9INTVpGBFpAAwdn4Ysha2mI2TlTJibaaiybBZb7dx8FOO1VH6oTbmZSCmwIkRpd7TzsJPPsAGLCMh/LUPjWM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(7416014)(52116014)(376014)(1800799024)(23010399003)(921020)(261009221227099003)(38350700014)(56012099006)(261022105027099003)(10067099003)(261028144727099003)(261026121527099003)(261009223327099003)(261009221727099003)(261021123027099003)(261009223027099003)(261009220027099003)(261102123227099003)(261026140227099003)(261021121427099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dRELKzdOBZNLcOuryPKalsNfNJ9WHazZD5ZYkXxFSiwSGcgOmRqL4iSx7XP3?=
 =?us-ascii?Q?yTtKeA/lZM93dhOB7BNEZB6322HM5tEhm11dqt0RQLALYmcP2fea4hzyKEes?=
 =?us-ascii?Q?fFmPECHs+7zK1ZBfndxHeRuwQUPVGIPc7YahiDyVcK/bo4agu4pf3WmqFt3U?=
 =?us-ascii?Q?Y87FvqmyoQYjDP8f5vhvu1gea+DGtSPKQUiLKzEtRHkHfC6MtDaYw19FXrqG?=
 =?us-ascii?Q?c92y3gz7T/T+kzso8B1DW9neHqatwMsMM2O1gg+DO7/nAKcp7fK+9AaCDkVK?=
 =?us-ascii?Q?WMlwFqn1OCmpEuHelWclUxUlHW3+gNBU5eGvSkzEsPExz6oBjtBxWUPbS2zi?=
 =?us-ascii?Q?AvgQSwn6qXH8ZrFc5rMP55R7dbgNky5HLpMX1COcwj0IEVWBU/JBzC8bLLSp?=
 =?us-ascii?Q?LQXYCwTUDZYfcAHBzpCI6bBtd6YvPASEIKx/Jf+jLdxJTlriDevG/IUk9lvo?=
 =?us-ascii?Q?mD4GoGEzMuxD97OuESO74wX/mQ+zeRvZ+ru20b12ppD4Y+AqBTi8orgMAWqg?=
 =?us-ascii?Q?AMM7Y2QowxTgXfytsvybWPWwRRb/Hinlek+NSCPb6t6C4Mqfap4dNUIWpoIN?=
 =?us-ascii?Q?uegSs8sCD6PQviA/+G64MJDT0xT57Fvydq110GBfyp6mx8kzcvzJYXqlVo0l?=
 =?us-ascii?Q?4kuU4nRouwSZO7DDGOR4bpaQMP6DT24nZ0/ap/h520UJO/6jcNocjshtlAl9?=
 =?us-ascii?Q?GDtlGuztFnS9q/v4Y5Ms6Yp2T/cfTHe+y9oTH8kuRlrXEKdqlUbx3mD501RW?=
 =?us-ascii?Q?3cLUkovWHzGssa+PQrTdC2EE0uTm4h/R0Y6ZlVpU9+HL6hJTuavPqceli/Om?=
 =?us-ascii?Q?66Nqy/OFzdN9HzxSH2Z6r6E5HnxP3yEdthT6fsaopYssC9MrZx1APJArsvGU?=
 =?us-ascii?Q?Vdxo06PHIL9P9eM5uJh1JS5at5BfZhqakYm+U0J/Zz96EdGNz3KxPn1qq2Tw?=
 =?us-ascii?Q?1tQBdmzoPY8QXYpURCT3133T+n7kJ1CR/sY1SWzRIUPrxh7Bo4JTKszr+/Vo?=
 =?us-ascii?Q?oh1YUk99LcZ4lMX8MpMrjhWkriFGspFjfGG8sd5O3Y3M1iF7Aja9pEJk9IC5?=
 =?us-ascii?Q?EVt6QeOZ5/lAHOFs1NXx+aCnNOmghJ9B1waJtzYDj9b8vVbr12pTEJNz04YJ?=
 =?us-ascii?Q?n+FY7vddHS1xg5deTcupwXg/TxwLOZ/CAQrlnYvOjPWGTpE2Tc110gs+CCml?=
 =?us-ascii?Q?zVn6Mc3fkDuNz8oC+sPRyl5GH+j9iH4ar3MD4ZBP2aAyllAu3ZiXLdGGjSXo?=
 =?us-ascii?Q?ACjbEp8GpmiKm8x60QrGJ+kVY5SLmm1Jk2HOL8K+HHuvJ9CMcVuEpZDElkfT?=
 =?us-ascii?Q?Hk6WCbEo4o2jocyDwib+cCFuH48MTty9O17e9cR7rsPof+3RebnrgJW6R4cO?=
 =?us-ascii?Q?zFTrioZnnvybwQMvSTO8t/kSq7C82TCHpsU9BEU1GAqJtGZwPitAHxEHQr1D?=
 =?us-ascii?Q?8rRwTmphGZTger7SrD13iHfevc2ADG14No0UAJD/GBX028GsKh3letTiwjWH?=
 =?us-ascii?Q?BLLhSN4B7MwfZ42L1KClUI4NIneEYCetdWaV7Bo9c7RpHIsY83wJLoqFzVy7?=
 =?us-ascii?Q?cXTqpsVufBcV2zcl3uGCxKg2og80yGRXFCSGH9r+fq/PV1iJPiPZ8e2vP3kY?=
 =?us-ascii?Q?l4f42Z7eT0rfNN+PEFmcO3mFbSiyhmUS5fahf4M2EXlzYhhZm/34b2lcZDuP?=
 =?us-ascii?Q?AvdGkBjqGHikqVyuKmEQl9CxNc/mGbw/sPHbZquxrythRJeG6Jx0l+VsyVQs?=
 =?us-ascii?Q?qZpU5RNHz3ObQ73oQI+1/m5tIpEzkms=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 552febc3-5bf3-41bb-0076-08df5639251a
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:12:34.7616 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wPtYc0imsqbbf+b7fPt2Tik5DhqnCQssGDwf3oibwn30zVWECxqu91qzvSzr4enzkB8OhNIYfkKxcY+uEp6wjr4ScrkgnSoro5ip3nyJD8o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI6PPFF61F25F2C
X-Mailman-Approved-At: Wed, 09 Dec 2026 22:09:54 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

Mikhail Kshevetskiy (6):
  spi: spi-mem: add spi-mem caps support
  spi: spi-mem: allow odd len data for dtr reading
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

