Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE86C606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iGYDjf0r;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=l04wwPhF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 75FD7812A4;
	Thu, 10 Dec 2026 22:23:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YQtFKawK_iA7; Thu, 10 Dec 2026 22:23:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 794CC80F6A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796941385;
	b=bzCs/mwceDRdl0dzYKU8neH1b91nusppV7mSNN7tOZI5JVDd0DKC8HaxIIeHVSPI/A1c
	 2rXUbUyAB6F6zZT6MxPWjI4/LarKTiBLup/KXq5+4NIcklw4eohnNn1/sR59sqdZILmBG
	 8xQ5ORdSegEisjiXxndEIpQle+QhT1PYlBV7X802fOglxYtZrx5U2y3VIUY4wLlE9t+Tr
	 zDG76OX+ZFwKbYDaAdaRxwM9Yjw8FXpkAfbvj0djTsBVrwu4N62wEiX+2VljPU/5z8xL1
	 jh9cs6ZRDJg8GUJ7acR5ZLPNk78MfVIwpasDEwplgvO8JHSm4/M+2q8wgA+b3spSwEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796941385;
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
	bh=tVMupGMRoWnwTmrxbfJCj7dl5vE0nLOfLpW1bQpE0S8=;
	b=dTW9CGmA91WUcHXi/zh20qjKFBFaMPobo0jZ/lCXUsnPbJsTFVFJ3G1Vh93HT14b1GSm
	 mUYZ635hwuxth2qlRZ+Q20I0ERKCrzGJEn7N9MjIrPhN0RIxWzbFGS3oUqo7uKidRy8+8
	 fxPaO68jqoSvSR2HoJbiVXBQ1MfmZZWfQfDv9RDDGW6LHeYTFgn7MrmKcYm3RQU7wy11T
	 lgAxQvifj2vv95A7j1Ay3IinkzcW5XVZsCI6BW7KxKxQkk737cl5OyPdv1RxPNX4zTpa1
	 ynCcLH57QN30IrRJEBCZzchSwsObXlodYUDIs3dTdZQwxZYyzP42RmkHW7w7jxncazQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796941385;
	bh=tVMupGMRoWnwTmrxbfJCj7dl5vE0nLOfLpW1bQpE0S8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iGYDjf0rv56GFdYbdd+9e4iOOCecmlFOswsOIVDMy7cuLRq3pKhDjhXw22g3kK1CR
	 aBGkt+av3ule47L7IleURV0Lnb/xAWh1KfdgePy4eRczXKisoybTm006aF9qFhLlcT
	 1+AR8UIJZsDPv10kzWBrz6UxxDZeB7UmwYUmtj8yhw/CBo8NbNfoxKznxTk/GfaEec
	 Hpyqori4jlfnSq74ljL5XUb6ypfTfe7Oa1bxYnuA9fsdtFcbfIj2jDTSsFyLqAi7gL
	 YT+j08MRST/960r4PW/SsTSEhqQgT0cA3rebC0ifgIu7XD48I8ynhI2LQYumTput04
	 IOZwLLztLX4Sw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 794CC80F6A;
	Thu, 10 Dec 2026 22:23:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CBEF3426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B13F360AFC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bw2O7rkGjWJw for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 20:40:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8D1CD60AE4
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=l04wwPhF
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8D1CD60AE4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tVMupGMRoWnwTmrxbfJCj7dl5vE0nLOfLpW1bQpE0S8=;
 b=l04wwPhF/S+OblaYkI0HMewyvzdbNHTw3p5a7C0+6vHTJfWmsUM9tSm3Wd3CeSFn5OL7EuU0Nb3Oyehu3k5VXzGVbrRLL1qtpLaRxq1qJJR+9o8mJlOVRFyoz4+xR7Xk6LnVaS2ZPFkQWF/EuwujVaeD3XJrF5NnCr/w1e+LDY3RJDQAHB7785j8M5nnA8HOoxOSuo/pcR3D13SZ3vW2EAQXGGarobvyXpqnvErrlk+6s8ViS1qfUHDwtf2DJ/Nmf5TFV9sPW8pDZ7o9qgFqKjN9HuXNnCfFA6Dlr5uvs6f5yyyfhIz9UJkAqmY2wkOMGH0dm1k7lOEwRhxjN7ithA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by FRZPR08MB11928.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 20:40:03 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 20:40:03 +0000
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
Subject: [PATCH v5 1/8] spi: spi-mem: add spi-mem caps support
Date: Thu, 10 Dec 2026 23:39:44 +0300
Message-ID: <20261210203951.1476332-2-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|FRZPR08MB11928:EE_
X-MS-PublicTrafficType: Email
client-request-id: d1391316-3118-4cc6-8ab5-d45ce3cc2049
request-id: 519154d8-6d9f-4fab-ca79-08df56fdc489
X-MS-Office365-Filtering-Correlation-Id: 519154d8-6d9f-4fab-ca79-08df56fdc489
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|52116014|1800799024|366016|23010399003|11063799006|5023799004|56012099006|6133799003|261009221727099003|261009221227099003|261009223327099003|261009220027099003|261009223027099003|921020|18002099003|261022075727099003|22082099003|261021121427099003|261022105027099003|261026140227099003|10067099003|261028144727099003|261102123227099003|261026121527099003|261021123027099003|38350700014|261102130727099003;
X-Microsoft-Antispam-Message-Info: Y6eVVtgqCPUJznFlmEj8QwsAIybEEiTnJOA2NuUGZgtaYaEClECCfFOa71hhpOZWOoI1nJ7WsJ77NqobHy3Bdqhwxa6CDKEqxsp9ubsbuTfRZRjZQrJpoRwYcCsB4jgPLsWcFrchgZPKARzKb1og0ob7aWoB2GK5mcHB0mArdY0V71WkYcNf/1ANPN74jFIgAavYisCmOpH+zuByptorDgvN1bh46I/RNcUThTyZYK0cMoeVd/UP+1t2GdTkKZFGdlkRfyOGcf5kCVt+FeBCuFNQw1NcDzSWVXRKWQvZWAJSTcEX8fXrazkGXWCCIWAL7Cm7x/kwwetwVu/6QFlVGqhTIrc9vZTAOhN1b6dytvjdZ1n18TN0DcpQM3NJn1O8V8VZCgvWQ99CQ7BKapMp/kUsNOmGkKjb88fKh/0AVRuVciicKsePbM4cPjkew3J4IBsWJ8IzbHkV2MSaqr4TowL1OQhlMk2/vMsCAI2iEri0qU9QrHkDOxBbuq/7GpTyUEm4eDnPt+26Qib20l/N91fNY4pAnoOWXeDjoMWuieipDTBn/kfAVEHcIq4UEzyJK34ksLsrjIbrhULChKZvYa16+/SmIHQqlvTYNdrL8WGtLkxJWg8zQXIT6NgqBxsADbGLYK+yFcpg3ptbAcHEuXHSpMkKBi2qfZTm+KkinDfVEXQF7vjeamiGIHzfiz3EGW5bYTwAoUF7SsRT6UA+E22hknMVi33Wy1NlI39ACz2Th8NijI0ybMPrX1/ABttl
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(52116014)(1800799024)(366016)(23010399003)(11063799006)(5023799004)(56012099006)(6133799003)(261009221727099003)(261009221227099003)(261009223327099003)(261009220027099003)(261009223027099003)(921020)(18002099003)(261022075727099003)(22082099003)(261021121427099003)(261022105027099003)(261026140227099003)(10067099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(38350700014)(261102130727099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eRII7aPI9fbSDUw84aSjCn2ZUXc0nIXrQyCP8cN1h2KjesuCKG1RMp9pv2BM?=
 =?us-ascii?Q?MQFr6C9Xs041lQKc5xG+QzTHSrXOjtJKT09/nPq9PZ0/UfW9KWONjlI4TTzK?=
 =?us-ascii?Q?mkFjtAszCsCPFifVTHibdU/8bNq8ASoVyCHm10+wUdZAmNY/11mr0WcNvxXU?=
 =?us-ascii?Q?1x4jw3j/sdjCP4VEbWy7vnnenuG5LVZJ3AFhRqC7kOThubcgRGawlEbZnQuj?=
 =?us-ascii?Q?k4JF73eeRmOlwMrQlyeqdUTgblw70hIZM5P2mO0oGpiicVadvjmv6vl5KfsV?=
 =?us-ascii?Q?qb7m+V/Ur5WOuxuLUXNslWwQ+nfHRh5BGs4NchxGKmZgAq7/g2bsAVG/UGCW?=
 =?us-ascii?Q?ZramuJd17mbOvLtRtzKusX8bI6byW6cZP+YXGpdftXtooyF3kU+iV9gVfkVZ?=
 =?us-ascii?Q?WGhhCu2InuJ3JMOY9spoN5tgZa0hzfvCwhyynzGj1B1F0S/LXe2GhalEFZ32?=
 =?us-ascii?Q?u0TStX7CLrwjzpGoRM1RRH6iWlwjqOrB/8pTNX3PpKYDEGzc6mKQ7eLqx+Ha?=
 =?us-ascii?Q?1ujvebT9ISJbDqSIvxLRV53uBE5jag1RydmwGF6VPUvw2Odfu0XJmJomYtcZ?=
 =?us-ascii?Q?y441A6wAY2zD3clSpoVmgBDXsjESatYhQVVpjeLaKFAl1TmTXZex5IUdnb7D?=
 =?us-ascii?Q?ynskFDu2z1JnLGgQGDDknChqZSPozwhSbDTor8QhxaoUgTRjEIpmpDUjNF95?=
 =?us-ascii?Q?74WNK9sZFJJ+lVPzQiqfxZqxxA8Y6i/PmemgW2zF/WS8KfXrpVhQRsCbtBZR?=
 =?us-ascii?Q?z3opiuUO31sdPesq8fqeV/3QVKzNjmgb9aBN7N+OP9atG6iDFHmFRkDnvH1C?=
 =?us-ascii?Q?RwtsnLDPFN1uzXSZ6c10Dh969Mrm6KUh+ve+xfJBikLZxT6NPIWXN8K0sDu0?=
 =?us-ascii?Q?JNEeBQ6NoOIfcgds6pzmC+88DhkIlpoerCOPko3UlZeNTH7ZQg9qV1krTPQ6?=
 =?us-ascii?Q?66C3m1ITo00dMwqYj4p3R+UuaVx16K7+D31groXDw7dKTjZjrGOmwLaccMzV?=
 =?us-ascii?Q?beGq05RBUnl0yMgnM1SWZOirKrFtwJR5Wk5Lk5Qd5EwpTX0LdjDCphZB/d6S?=
 =?us-ascii?Q?cSKmDtQRqAZJRM4jC9teX1DVQYHlU8yRD6iQSPrAeJp8NGJUiVhJhXe7SkaE?=
 =?us-ascii?Q?Do/UTI2CBKTLC5oMVqinYCSntwrJVhXD6t10+16rcy9OEiSLMnmKoLbBV00V?=
 =?us-ascii?Q?7PL/edCdKE8OYCRf6nUY6+yMahFyAc2PWgNPDWvgg21t6oya1nJAcnYsSVDb?=
 =?us-ascii?Q?9FoLXde3192pzVV3dDWKe9//CHN7/Ed5brMBNZWsG9UD9nIUB823Y74Y40C5?=
 =?us-ascii?Q?r9n2ZhaMdspXbMi2PPTTvGaESpbJVkVH28/ZVuCLhaJK0gY/JK8OxUxAKlbS?=
 =?us-ascii?Q?br1ZtZoh2v4a8+J4mAt0FWFb1c+wFcObRLT523u6uUBVRdW1MR4NY7gBZer9?=
 =?us-ascii?Q?42eCKJWcRb9N6XOBflXDAnEOyylC2Ud/jzRvl2RYIgRnrtIlA5RE0cl1NnUg?=
 =?us-ascii?Q?ihhhMQ0/UoRTjB+TA6VOz+V+TD+Yr7WDvcDtR39zbtQcdRreYVLNNztJjPku?=
 =?us-ascii?Q?qytALQjHw/dUTiseAt5AjGq2QNFsa2XtYFmSCetERFPlK/P/1MKGG/HkiucX?=
 =?us-ascii?Q?hUtz857XitzuGnyD7dhMQog9F8QUVXL6ItXJV8v8gUL5RGiIs30hJvBZ8zPN?=
 =?us-ascii?Q?pd8v35gYFz+IAZ3H5D1cF/a1YdLPdUBp/Js1Whq5FGL5SRubRBb1d1oJV6sU?=
 =?us-ascii?Q?WAm5aLjMvGDzBM+8mNpN40RDjbcXCMk=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 519154d8-6d9f-4fab-ca79-08df56fdc489
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:40:03.5522 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IJpbhV2jjxsW9z9fwHjge48qXXKoUyihyIuVswkEyXHXa+RM9HrNXQcmj4dYxHN2u7ZvUNma1jsOZs9ov59d6ZH0qHG2MQkZLX6BXIZSeBg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRZPR08MB11928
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This makes code more generic. Also it allows check for DTR support
and emit DTR operations only if it supported by the spi controller.

The patch preserves original u-boot behavior introduced in commit
db58dc5438e ("spi: spi-mem: perform odd len check only while writing
data"). Thus u-boot's behavior of spi_mem_default_supports_op()
slightly differ from the corresponding linux function.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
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

