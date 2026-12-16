Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EFA606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 00:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NkBiDyAe;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=pOWh35bG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6DDCE40F63;
	Thu, 17 Dec 2026 00:19:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MtchDyZqyVy6; Thu, 17 Dec 2026 00:19:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2904F40F91
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797466746;
	b=l5kYCVLSYce04TXoewF7LLpLTk/0sXJfq5KZZn9DUKmPXOTXfZjYKeFTteeLE6+9cbqA
	 l8+OH755WbyJIi4VNaz1ov/tu+Wv7A+31Mo9Dl00Ux7PK0Q8fE10VirSYeiKl9/LodX8b
	 Ar8z8VprsEzSqB9gzLjUgssMU0iN1uRQ2IfelzDkTSvx0h488THD5QVB8oNlH4a3l1GCf
	 hCwmhXEGrapESCnjUv5dyI8yGghSDTEJSkf1LoPxMM5iMTKy8h2+g/cPR7iOoWkVU1aLp
	 HdumjcmVNGBJXNPNLh0dGdiGwj6nSRlmZ+P+JpkTlJMBEnNsikq7t8asq6dDSPZ3iww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466746;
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
	bh=S4CtGi7u6VoNkPvQUr9seU/jbbqUGmOuDUbwaiIYb8s=;
	b=J3s6VHAW4c7+ubxUCrv9HZnmYWZPhk9UfsL7ptsyEWH0tJp0Qu+Iep4GpucpQMew1Z6F
	 PMJ4E6cR+BsY1iFF9MGWJ+X3MTDKR4z+q+BttfehD3pzRkT3AZ2m2E1Fn/h1+ORcDDbmu
	 zfdllLpNUEHf+ETHQ2TwtY9CBb3NUr8zLcM5+AxSYt8jdA8totvuTzX22c95XHhKiMSqC
	 4dH6HplKJpzn5SugcKmhXKdpRZ2B5ltLUdRp5kV8R6B6p8onMHjbAxynE21FmKjYTJw+Y
	 0xmd1zp1uXU/8mYnAOZshG6Orhc91teGcOpZm48/g1HKlxR4277Pqw8TPfC75GpllvA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797466746;
	bh=S4CtGi7u6VoNkPvQUr9seU/jbbqUGmOuDUbwaiIYb8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NkBiDyAeGqi2w+Q0pFQygaG77Fl2o3HV6lVfVXaGQ9TJxw2zzaUv2mkzHGhXn0BQy
	 zyQqcEmqmRSDvVkOPqt8GSk3JvEsHUhxU5P5VdP7/JfL9sj4A5mFOKzr5EdzuEIjeD
	 TwwrTQLft4M5zKvlTBuzp5J3FPTelkmXYx0paSIKpnfwZN5x6Rc/wP7LHBzZNSY84v
	 5bWYmr4ByeeJADO3+XKoZorpnVdvYMXpusesz0DxDrNpSWJVKrkglX3WROLHq5KBqM
	 j36AnU6Nh3xKQ9K3o6CzHSTSQxTGPlJxh1C4CjvR1eQ1deAIbM+m33gF6WRcvl6jZy
	 1dh/f5YeOQjqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2904F40F91;
	Thu, 17 Dec 2026 00:19:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6D6A625C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:48:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5F0FB820D6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:48:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7oH4_fu2YEC9 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 23:48:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7282C810CA
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=pOWh35bG
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7282C810CA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S4CtGi7u6VoNkPvQUr9seU/jbbqUGmOuDUbwaiIYb8s=;
 b=pOWh35bGgvBkKAsm0kXFQpGmLt9X8HTifcnLSaucpmfOsaDrbkUeT05Nag4HqIT+41K/rBB6PpjcJcitR9eVevVX7KkApcrDfg1pH4moSrTlCTZYcS0MsV1HSfAQjpqw5QxmSHW2SJfi2TcGFtw4UhOAAApEVZ5KOsmJyrbmYMoz+VNUJ62zPpVqFe2hrsTGjk7jCHSoo2Z3S+80bridDHmWKtQO1/5chORdGqp3Zf2YO1Xi2PXGlGGJ7SJ8wAIY8x2yvNSugm8znE/8FGP6j6kUaknfvFaawCX60tAqTKiF+G+MnruByqKannHs5JtyUBjEquCCS2F0q/WotiyWSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by VI0PR08MB11294.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 23:48:34 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 23:48:34 +0000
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
Subject: [PATCH v6 2/9] spi: spi-mem: Transform the read operation template
Date: Thu, 17 Dec 2026 02:47:35 +0300
Message-ID: <20261216234742.3987624-3-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|VI0PR08MB11294:EE_
X-MS-PublicTrafficType: Email
client-request-id: d16752a4-7c78-4df7-9ad7-5ef884280c54
request-id: d8b6f052-2726-4b49-fca0-08df5bcf1893
X-MS-Office365-Filtering-Correlation-Id: d8b6f052-2726-4b49-fca0-08df5bcf1893
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|52116014|7416014|376014|23010399003|56012099006|11063799006|3023799007|38350700014|18002099003|921020|22082099003|261102123227099003|261026130827099003|261026121527099003|261026135527099003|261028144727099003|261009223027099003|261009221227099003|261021123027099003|261022075727099003|261021135927099003|261021121427099003|261022115727099003|261022105027099003|261022113327099003|261021133027099003|261102130727099003|261026140227099003|10067099003|261021130227099003;
X-Microsoft-Antispam-Message-Info: IT6ybdO0OoHXQAqmMDITgX5iL8el9zta+Yv4dQgWOCTLHaM9Lh+MInbruFmJar2Jj+96ZfVnfGrdLPGjtXXenn/X2QT50YaZPIdp7hjZmmoGZ2vpPZN0HQ3t2vWojOKmweeSzVPRgIjzB2MkB6oCO7l2kU6dOm1fb4MmmFM4aIEr8MaXHFIVcr7nshSx97xCM4B5dJW0w89sxWSnVTIdye00cDt9dRuogiyuI3QD7ab9hUIjDdiIBUBu/3s552ma91K4GYdknuiYcmM2Byo/apngqj9zP1pBrSU0WRw68/JjPUbLjwo9Pqj7uQxQe7YkIXd65mbg9QvbMznRFd2Pz5dgeDbWXjMKhmFNlr0qav/yTnQUpV78P7wiJEe/u0oBLv9hfhc5rXa7Z6lpEIVKKyohf9bdqBmfVsuj9lDOu09WsrS3bhICl41PrfZes62Efo67v7MIJGWScGYTL8TU1EJmuRQk5fIA8RXHY+JZb4nuGCbmCvfXgdvUCRiQB9GQNmki1MQ6qJZ1EFFK7B02Yeoe/XrQKryS2q15wAwoP9owumjjZWwGQHjK3bLcZMW43/XiuSkxtc/RiL+eU7MLVEsjfOsSlmgh88GIfmpOKD3N5kZwkgkZPDQ1N3EOTMZKUuljTFJfgAG2Sdz9XJL7yIuFeps0c9SiR0tV3IlA/dEK5fkMLukJVW6qrTp2K9G4MchGd+F8soZHpdwcsxZjJmz96snHmaQk6x1wS4fGc2M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(52116014)(7416014)(376014)(23010399003)(56012099006)(11063799006)(3023799007)(38350700014)(18002099003)(921020)(22082099003)(261102123227099003)(261026130827099003)(261026121527099003)(261026135527099003)(261028144727099003)(261009223027099003)(261009221227099003)(261021123027099003)(261022075727099003)(261021135927099003)(261021121427099003)(261022115727099003)(261022105027099003)(261022113327099003)(261021133027099003)(261102130727099003)(261026140227099003)(10067099003)(261021130227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FazugOeyd5uYMXYUGgQWQdStF9E6s58C0KweSXEwL9fz9XVHDoH0KmsG2c1I?=
 =?us-ascii?Q?uSYVu+BLdjmDfBti4wQKLIOq9Zul9ghdeoQqukmxJhv2TF6AswOeCmfPp9hv?=
 =?us-ascii?Q?ioEOLF/Y1kC6Ugw/VWg9X70NPZWgbqXXmzC2WfsLrEIuJEDT7BZ6I/gGbBE3?=
 =?us-ascii?Q?sVGUe0tPWTQbXo/JA4yGRbBU3PjPxOS7TOh8ocwjH8P7b+WvSCpJyeqvy6Oh?=
 =?us-ascii?Q?I7vzfv6CbxPWbVLGiVpa5mbtlKhoJ3D+mcp9I3AhpBsjnpyxGYrMQ1K1d+D+?=
 =?us-ascii?Q?KAjOcmXHgyI5QXxyPJFFtkWF67PjCC4WMO9kvArVfZwdyWC2GL1FWM0GOxcs?=
 =?us-ascii?Q?1Yl5gmecbM8e7xj3tF0FpRSUfBl9fZn3muQTrFCXWYtgG6wW8XiqTXmGEluk?=
 =?us-ascii?Q?QOqECJ/NzOqAGAmIZwy6ZMACR8GJh6aB8UHUbMFvDRIjRV5CxaDmJvqkRb+Y?=
 =?us-ascii?Q?29lGt66COHINHQB3/gLIB10Nnpm0AWf9rZI5BGhhUwK90HGL0d0NRg0xjo1e?=
 =?us-ascii?Q?7nTGLl0oZ35tkzXget3OchJssaCntzbddqE/GKJPE1paVgyKEHYtX7zmv6ei?=
 =?us-ascii?Q?w5W+UjQ09nOuexwjxqbyNHneOeFIb/37P+eZ7PnmPTU8QOT2Er/JjGVP10uO?=
 =?us-ascii?Q?FMTWVjMs2F6IkNPetIs6lIBDiMAHtMIGTCkPCdaWN8BM1QIfsl0c5Ap/yuqT?=
 =?us-ascii?Q?V7JCIARqSiKd6RwErJ0Qjln6wuubvbGHluwE450AX2jRpBowLPbymHE8tQ9p?=
 =?us-ascii?Q?vqhe6rwO22J10F9Ba3Yq/Fh4HOBxVqiWszLLAgDvDWslsQc4UPhL3eFdEPYb?=
 =?us-ascii?Q?mon5inXuC0/oqjcZi1rMhSqZzaj71LIuP+n8PiWaYx7zfLx8ZrCFgR4Nn8UH?=
 =?us-ascii?Q?EUvq6b6LBE+zO8rXR5u7/AjAitk+Q1tQlndG7j0nDezwQz9JuLXThsgLJINf?=
 =?us-ascii?Q?BkURXABdPq27t5X6OlfYKKDWofedKy7bhctkSWrQhbtMMSXkDVC2WdR1S93W?=
 =?us-ascii?Q?H9Zw4rgy2e2qGYxRFJ6p0BFA/6XF2+2E7EpApYeVrEv5+HOewB6MPaS88+yp?=
 =?us-ascii?Q?bDwVPDvazuN+tiLxsGhnDzsPJNGCRu7paS8j7PBJfsrXD9tyMl18AiduAX4A?=
 =?us-ascii?Q?qs6k+/m39unEgCal0ecfdrUClyZpCI9t9s/LWmyU53UydA0p0ujPP66g3LZY?=
 =?us-ascii?Q?RAK0LrMMUC7++NserU9B87GYQ/WiKKeLfeZKkrlkeLlApana1ZxZvtmXkUJx?=
 =?us-ascii?Q?cdBEOLdp3TRIhXlNz3jBhD/7ThzjjtEvVQhPlpjzO4dnXPk1j4C9bqCBFMkt?=
 =?us-ascii?Q?y0SODcX3OMwKykh0nXAPVWdtn1UW7btnUCq2pLZ171kPGnyYJWAaY5G+iOoV?=
 =?us-ascii?Q?ZCiRsPFc6FpZ9XSJm4LKZvo9DPDkWsOxFns7fp5uOoF2hlbZdGqZVXf/kclG?=
 =?us-ascii?Q?+eY4hh/KEPcCWCdrm9Cq8N/hzIGiLI/sQn7OvBSQLHbXj4WoRC7Ml/Myea4a?=
 =?us-ascii?Q?PlnIBpcvIjDhsvtOgF+9/DJdM4vJKch+xyYotdks3cysonSZnJBOFj/TysQ5?=
 =?us-ascii?Q?C4KZkGxH6N2OTxETpVlqjN/+74gAoBB+Ttt37gIg9SG+9lhgZBdPUGXM5cWu?=
 =?us-ascii?Q?NBnlyhyDT0XXhN+KxkpIWM0dG6lsbAv9ghVZJyDCJeDhP3kvWFkjQE5MbgaN?=
 =?us-ascii?Q?oX6wmyUzX/oR0IRwKw+RLcB0UJYAHWavE58IbprykRy90Ao9PQBYUyE9FpT2?=
 =?us-ascii?Q?bLd/B313rB8UkgTvaE5VyuLPqeeRzD0=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: d8b6f052-2726-4b49-fca0-08df5bcf1893
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:48:34.1922 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WWWG8E/0T6ilECguJoStVoVMcqEJCsYCorJjm9yAV3opr2RTp377H4tGiK1uIUIY/2hI1x8ktMi2gh9B2JP+MEZ8VggCdXfglrnw+4oalI8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR08MB11294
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

From: Miquel Raynal <miquel.raynal@bootlin.com>

As of now, we only use a single operation template when creating SPI
memory direct mappings. With the idea to extend this possibility to 2,
rename the template to reflect that we are currently setting the
"primary" operation, and create a pointer in the same structure to point
to it.

From a user point of view, the op_tmpl name remains but becomes a
pointer, leading to minor changes in both the SPI NAND and SPI NOR
cores.

There is no functional change.

Acked-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
[Linux commit: 39d0ea33123ffe0214217b529830ad91574c8757]
Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/mtd/nand/spi/core.c    |  4 ++--
 drivers/mtd/spi/sf_probe.c     | 22 ++++++++++++----------
 drivers/mtd/spi/spi-nor-core.c | 20 ++++++++++++--------
 drivers/spi/airoha_snfi_spi.c  | 10 +++++-----
 drivers/spi/spi-aspeed-smc.c   |  8 ++++----
 drivers/spi/spi-mem.c          | 15 ++++++++-------
 include/spi-mem.h              |  3 ++-
 7 files changed, 45 insertions(+), 37 deletions(-)

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index fb8ca0a787d..14a8703d34f 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -1174,14 +1174,14 @@ static int spinand_create_dirmap(struct spinand_device *spinand,
 	info.offset = plane << fls(nand->memorg.pagesize);
 
 	info.length = nanddev_page_size(nand) + nanddev_per_page_oobsize(nand);
-	info.op_tmpl = *spinand->op_templates.update_cache;
+	info.primary_op_tmpl = *spinand->op_templates.update_cache;
 	desc = spi_mem_dirmap_create(spinand->slave, &info);
 	if (IS_ERR(desc))
 		return PTR_ERR(desc);
 
 	spinand->dirmaps[plane].wdesc = desc;
 
-	info.op_tmpl = *spinand->op_templates.read_cache;
+	info.primary_op_tmpl = *spinand->op_templates.read_cache;
 	desc = spinand_create_rdesc(spinand, &info);
 	if (IS_ERR(desc)) {
 		spi_mem_dirmap_destroy(spinand->dirmaps[plane].wdesc);
diff --git a/drivers/mtd/spi/sf_probe.c b/drivers/mtd/spi/sf_probe.c
index dee03662d45..0d01753b884 100644
--- a/drivers/mtd/spi/sf_probe.c
+++ b/drivers/mtd/spi/sf_probe.c
@@ -21,14 +21,15 @@
 static int spi_nor_create_read_dirmap(struct spi_nor *nor)
 {
 	struct spi_mem_dirmap_info info = {
-		.op_tmpl = SPI_MEM_OP(SPI_MEM_OP_CMD(nor->read_opcode, 0),
-				      SPI_MEM_OP_ADDR(nor->addr_width, 0, 0),
-				      SPI_MEM_OP_DUMMY(nor->read_dummy, 0),
-				      SPI_MEM_OP_DATA_IN(0, NULL, 0)),
+		.op_tmpl = &info.primary_op_tmpl,
+		.primary_op_tmpl = SPI_MEM_OP(SPI_MEM_OP_CMD(nor->read_opcode, 0),
+					      SPI_MEM_OP_ADDR(nor->addr_width, 0, 0),
+					      SPI_MEM_OP_DUMMY(nor->read_dummy, 0),
+					      SPI_MEM_OP_DATA_IN(0, NULL, 0)),
 		.offset = 0,
 		.length = nor->mtd.size,
 	};
-	struct spi_mem_op *op = &info.op_tmpl;
+	struct spi_mem_op *op = info.op_tmpl;
 
 	/* get transfer protocols. */
 	spi_nor_setup_op(nor, op, nor->read_proto);
@@ -49,14 +50,15 @@ static int spi_nor_create_read_dirmap(struct spi_nor *nor)
 static int spi_nor_create_write_dirmap(struct spi_nor *nor)
 {
 	struct spi_mem_dirmap_info info = {
-		.op_tmpl = SPI_MEM_OP(SPI_MEM_OP_CMD(nor->program_opcode, 0),
-				      SPI_MEM_OP_ADDR(nor->addr_width, 0, 0),
-				      SPI_MEM_OP_NO_DUMMY,
-				      SPI_MEM_OP_DATA_OUT(0, NULL, 0)),
+		.op_tmpl = &info.primary_op_tmpl,
+		.primary_op_tmpl = SPI_MEM_OP(SPI_MEM_OP_CMD(nor->program_opcode, 0),
+					      SPI_MEM_OP_ADDR(nor->addr_width, 0, 0),
+					      SPI_MEM_OP_NO_DUMMY,
+					      SPI_MEM_OP_DATA_OUT(0, NULL, 0)),
 		.offset = 0,
 		.length = nor->mtd.size,
 	};
-	struct spi_mem_op *op = &info.op_tmpl;
+	struct spi_mem_op *op = info.op_tmpl;
 
 	/* get transfer protocols. */
 	spi_nor_setup_op(nor, op, nor->write_proto);
diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
index 7bc889c9629..d568b19058f 100644
--- a/drivers/mtd/spi/spi-nor-core.c
+++ b/drivers/mtd/spi/spi-nor-core.c
@@ -401,15 +401,15 @@ static ssize_t spi_nor_read_data(struct spi_nor *nor, loff_t from, size_t len,
 		op.data.nbytes = remaining < UINT_MAX ? remaining : UINT_MAX;
 
 		if (CONFIG_IS_ENABLED(SPI_DIRMAP) && nor->dirmap.rdesc) {
-			/*
-			 * Record current operation information which may be used
-			 * when the address or data length exceeds address mapping.
-			 */
-			memcpy(&nor->dirmap.rdesc->info.op_tmpl, &op,
-			       sizeof(struct spi_mem_op));
+			struct spi_mem_op *tmp;
+
+			/* temporary use another dirmap template */
+			tmp = nor->dirmap.rdesc->info.op_tmpl;
+			nor->dirmap.rdesc->info.op_tmpl = &op;
 			ret = spi_mem_dirmap_read(nor->dirmap.rdesc,
 						  op.addr.val, op.data.nbytes,
 						  op.data.buf.in);
+			nor->dirmap.rdesc->info.op_tmpl = tmp;
 			if (ret < 0)
 				return ret;
 			op.data.nbytes = ret;
@@ -447,10 +447,14 @@ static ssize_t spi_nor_write_data(struct spi_nor *nor, loff_t to, size_t len,
 	spi_nor_setup_op(nor, &op, nor->write_proto);
 
 	if (CONFIG_IS_ENABLED(SPI_DIRMAP) && nor->dirmap.wdesc) {
-		memcpy(&nor->dirmap.wdesc->info.op_tmpl, &op,
-		       sizeof(struct spi_mem_op));
+		struct spi_mem_op *tmp;
+
+		/* temporary use another dirmap template */
+		tmp = nor->dirmap.wdesc->info.op_tmpl;
+		nor->dirmap.wdesc->info.op_tmpl = &op;
 		op.data.nbytes = spi_mem_dirmap_write(nor->dirmap.wdesc, op.addr.val,
 						      op.data.nbytes, op.data.buf.out);
+		nor->dirmap.wdesc->info.op_tmpl = tmp;
 	} else {
 		ret = spi_mem_adjust_op_size(nor->spi, &op);
 		if (ret)
diff --git a/drivers/spi/airoha_snfi_spi.c b/drivers/spi/airoha_snfi_spi.c
index 769ec956793..30feaca25e6 100644
--- a/drivers/spi/airoha_snfi_spi.c
+++ b/drivers/spi/airoha_snfi_spi.c
@@ -545,7 +545,7 @@ static int airoha_snand_dirmap_create(struct spi_mem_dirmap_desc *desc)
 	if (desc->info.length > SPI_NAND_CACHE_SIZE)
 		return -E2BIG;
 
-	if (!airoha_snand_supports_op(desc->slave, &desc->info.op_tmpl))
+	if (!airoha_snand_supports_op(desc->slave, desc->info.op_tmpl))
 		return -EOPNOTSUPP;
 
 	return 0;
@@ -565,7 +565,7 @@ static ssize_t airoha_snand_dirmap_read(struct spi_mem_dirmap_desc *desc,
 
 	if (!priv->dma) {
 		/* simplified version of spi_mem_no_dirmap_read() */
-		struct spi_mem_op op = desc->info.op_tmpl;
+		struct spi_mem_op op = *desc->info.op_tmpl;
 
 		op.addr.val = desc->info.offset + offs;
 		op.data.buf.in = buf;
@@ -584,7 +584,7 @@ static ssize_t airoha_snand_dirmap_read(struct spi_mem_dirmap_desc *desc,
 	 * DUALIO and QUADIO opcodes are not supported by the spi controller,
 	 * replace them with supported opcodes.
 	 */
-	opcode = desc->info.op_tmpl.cmd.opcode;
+	opcode = desc->info.op_tmpl->cmd.opcode;
 	switch (opcode) {
 	case SPI_NAND_OP_READ_FROM_CACHE_SINGLE:
 	case SPI_NAND_OP_READ_FROM_CACHE_SINGLE_FAST:
@@ -767,7 +767,7 @@ static ssize_t airoha_snand_dirmap_write(struct spi_mem_dirmap_desc *desc,
 
 	if (!priv->dma) {
 		/* simplified version of spi_mem_no_dirmap_write() */
-		struct spi_mem_op op = desc->info.op_tmpl;
+		struct spi_mem_op op = *desc->info.op_tmpl;
 
 		op.addr.val = desc->info.offset + offs;
 		op.data.buf.out = buf;
@@ -782,7 +782,7 @@ static ssize_t airoha_snand_dirmap_write(struct spi_mem_dirmap_desc *desc,
 	/* minimum oob size is 64 */
 	bytes = round_up(offs + len, 64);
 
-	opcode = desc->info.op_tmpl.cmd.opcode;
+	opcode = desc->info.op_tmpl->cmd.opcode;
 	switch (opcode) {
 	case SPI_NAND_OP_PROGRAM_LOAD_SINGLE:
 	case SPI_NAND_OP_PROGRAM_LOAD_RAMDOM_SINGLE:
diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index fb773c44fec..b6f3bd0685b 100644
--- a/drivers/spi/spi-aspeed-smc.c
+++ b/drivers/spi/spi-aspeed-smc.c
@@ -982,13 +982,13 @@ static int aspeed_spi_dirmap_create(struct spi_mem_dirmap_desc *desc)
 	struct aspeed_spi_priv *priv = dev_get_priv(bus);
 	struct dm_spi_slave_plat *slave_plat = dev_get_parent_plat(dev);
 	const struct aspeed_spi_info *info = priv->info;
-	struct spi_mem_op op_tmpl = desc->info.op_tmpl;
+	struct spi_mem_op op_tmpl = *desc->info.op_tmpl;
 	u32 i;
 	u32 cs = slave_plat->cs[0];
 	u32 cmd_io_conf;
 	uintptr_t ce_ctrl_reg;
 
-	if (desc->info.op_tmpl.data.dir == SPI_MEM_DATA_OUT) {
+	if (desc->info.op_tmpl->data.dir == SPI_MEM_DATA_OUT) {
 		/*
 		 * dirmap_write is not supported currently due to a HW
 		 * limitation for command write mode: The written data
@@ -1058,12 +1058,12 @@ static ssize_t aspeed_spi_dirmap_read(struct spi_mem_dirmap_desc *desc,
 	int ret;
 
 	dev_dbg(dev, "read op:0x%x, addr:0x%llx, len:0x%zx\n",
-		desc->info.op_tmpl.cmd.opcode, offs, len);
+		desc->info.op_tmpl->cmd.opcode, offs, len);
 
 	if (priv->flashes[cs].ahb_decoded_sz < offs + len ||
 	    (offs % 4) != 0) {
 		ret = aspeed_spi_exec_op_user_mode(desc->slave,
-						   &desc->info.op_tmpl);
+						   desc->info.op_tmpl);
 		if (ret != 0)
 			return 0;
 	} else {
diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index b911134bfa9..667674c5f01 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -573,7 +573,7 @@ EXPORT_SYMBOL_GPL(spi_mem_calc_op_duration);
 static ssize_t spi_mem_no_dirmap_read(struct spi_mem_dirmap_desc *desc,
 				      u64 offs, size_t len, void *buf)
 {
-	struct spi_mem_op op = desc->info.op_tmpl;
+	struct spi_mem_op op = *desc->info.op_tmpl;
 	int ret;
 
 	op.addr.val = desc->info.offset + offs;
@@ -593,7 +593,7 @@ static ssize_t spi_mem_no_dirmap_read(struct spi_mem_dirmap_desc *desc,
 static ssize_t spi_mem_no_dirmap_write(struct spi_mem_dirmap_desc *desc,
 				       u64 offs, size_t len, const void *buf)
 {
-	struct spi_mem_op op = desc->info.op_tmpl;
+	struct spi_mem_op op = *desc->info.op_tmpl;
 	int ret;
 
 	op.addr.val = desc->info.offset + offs;
@@ -633,11 +633,11 @@ spi_mem_dirmap_create(struct spi_slave *slave,
 	int ret = -EOPNOTSUPP;
 
 	/* Make sure the number of address cycles is between 1 and 8 bytes. */
-	if (!info->op_tmpl.addr.nbytes || info->op_tmpl.addr.nbytes > 8)
+	if (!info->primary_op_tmpl.addr.nbytes || info->primary_op_tmpl.addr.nbytes > 8)
 		return ERR_PTR(-EINVAL);
 
 	/* data.dir should either be SPI_MEM_DATA_IN or SPI_MEM_DATA_OUT. */
-	if (info->op_tmpl.data.dir == SPI_MEM_NO_DATA)
+	if (info->primary_op_tmpl.data.dir == SPI_MEM_NO_DATA)
 		return ERR_PTR(-EINVAL);
 
 	desc = kzalloc(sizeof(*desc), GFP_KERNEL);
@@ -646,12 +646,13 @@ spi_mem_dirmap_create(struct spi_slave *slave,
 
 	desc->slave = slave;
 	desc->info = *info;
+	desc->info.op_tmpl = &desc->info.primary_op_tmpl;
 	if (ops->mem_ops && ops->mem_ops->dirmap_create)
 		ret = ops->mem_ops->dirmap_create(desc);
 
 	if (ret) {
 		desc->nodirmap = true;
-		if (!spi_mem_supports_op(desc->slave, &desc->info.op_tmpl))
+		if (!spi_mem_supports_op(desc->slave, &desc->info.primary_op_tmpl))
 			ret = -EOPNOTSUPP;
 		else
 			ret = 0;
@@ -779,7 +780,7 @@ ssize_t spi_mem_dirmap_read(struct spi_mem_dirmap_desc *desc,
 	struct dm_spi_ops *ops = spi_get_ops(bus);
 	ssize_t ret;
 
-	if (desc->info.op_tmpl.data.dir != SPI_MEM_DATA_IN)
+	if (desc->info.op_tmpl->data.dir != SPI_MEM_DATA_IN)
 		return -EINVAL;
 
 	if (!len)
@@ -819,7 +820,7 @@ ssize_t spi_mem_dirmap_write(struct spi_mem_dirmap_desc *desc,
 	struct dm_spi_ops *ops = spi_get_ops(bus);
 	ssize_t ret;
 
-	if (desc->info.op_tmpl.data.dir != SPI_MEM_DATA_OUT)
+	if (desc->info.op_tmpl->data.dir != SPI_MEM_DATA_OUT)
 		return -EINVAL;
 
 	if (!len)
diff --git a/include/spi-mem.h b/include/spi-mem.h
index 8c20feebfca..81166492da2 100644
--- a/include/spi-mem.h
+++ b/include/spi-mem.h
@@ -211,7 +211,8 @@ struct spi_mem_op {
  * direction is directly encoded in the ->op_tmpl.data.dir field.
  */
 struct spi_mem_dirmap_info {
-	struct spi_mem_op op_tmpl;
+	struct spi_mem_op *op_tmpl;
+	struct spi_mem_op primary_op_tmpl;
 	u64 offset;
 	u64 length;
 };
-- 
2.53.0

