Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C7A606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 00:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F+jUNC9O;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=NQXTqVbs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 68B4340FE4;
	Thu, 17 Dec 2026 00:19:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gRNVFRkWA5QP; Thu, 17 Dec 2026 00:19:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5D3E640FE7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797466752;
	b=Kv/1s4GKfygerv7puo4vIIl5czVz3GXSB8WsC7rIWC1ny2F26NMtnj4d6HHiQYMhdPzg
	 B9VoQIq2d91ShSIqbv+koHCZVJ70glzWUxOmMC0aSxk6/EmJl3cKo3UEjr5aI3EGw51mo
	 Nf3GPrbajdQwWBvpynUjV67ObBzG5R11GEXH85XceEMQ9eHcp3kE5shJD1fHzlrinslKy
	 uT31Ne8bzsF0U5g2QrJ1QmSGUSa1hA06OZM/HAk0pwXKN5f0FdNL0fCLdo4TZGJlD5Vqk
	 S8ZoAgGL0eoZHH4kvNebN1jOpNbMDeibcsvS0mQNoInUafR3yuNGaNcaYCHgtYwX0ig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466752;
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
	b=UKlFAHlK1IeEdVs5BoXRVvW/LIXdu9RzIPEceD9IhBLGAj4gLFK566yHzx4u17p5x47h
	 kwYrH5uyEF0SJIHJCEffXi/w5H2nN1SBNEaMFW+1851hdtdiGOEhr+VNHJSNRre0Gy5LX
	 1OVXF43/DDHWwv6/w9knHFzUPzx1VdME4uz3kqjBBsxYzXwgRLnNRcTJZ3aOEaZZs1nAM
	 w+M4ZI4usTy6bXdHgvNMRv71m9pUbbgiuE/fwzSVFpsykKD8zo3YeC1CNSd7nikWX2afI
	 X9Re3Pjx2TIS84y5HAoM4eyCtLwaoNXro0b3y6SSdbN2jrCGSrOmq1+MyfvtBTPDrPg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=iopsys.eu;
	dkim=pass header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=NQXTqVbs;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797466752;
	bh=6Mhft3L4rHW1d7qCcdPu+2taU3klkKWgSAeFmOQVmH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F+jUNC9OHCmP9b/iwezaucS4nb5NUQ0Y7k4qVcs3yApdhYBZFOJioAuCRHRgsb9tr
	 lEpmIo3LtET5NYp7bdwMdDiOcMudIXoCzNdkw0ZJlNULGV9xGMjeSytBrB5hEiIAga
	 s0lx1KLfqUkGx0sy+EfqDPLuta73o0rwi25mv15mWFqGwXFxdsWBNzeBxiJrPgWDtt
	 UHIEvrlUhjRYe/FEcNYVvC/hqNdN6/b98uZrjH+BHA6hqIUQbQ7HF4Hww8ag9Pn7xw
	 jIJRckDC62TPYpRJOTHOvwYg6ycOkKcRJ+5ZlBnbmotCuok/HwjQyuB4PGZzfo+Xyw
	 jSD12S19AVtrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5D3E640FE7;
	Thu, 17 Dec 2026 00:19:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F2F7A1836
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:49:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D8F8940C41
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:49:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U8eYQ9qZfOAs for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 23:49:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3159640C39
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=NQXTqVbs
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3159640C39
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6Mhft3L4rHW1d7qCcdPu+2taU3klkKWgSAeFmOQVmH8=;
 b=NQXTqVbs4Ifuib/UCkz208V5npoB+LC2yGNSn1XiOrETq1V0rg/So3fUSzbToRmZBrm/MHWGJeDuY17b1WAdZ7vvGuR09U3n2wJoiPgzPz3frnv6F/udLR0AF5Q293vZFgJ+VgOeHjeqROPkFTph/j8ZlUmDIaNIgchPT2JqOxlEdP40XrHSjloLN8qj3Y9Chx6Lqkrm6dTWgUVL6eWPtILjYz4LdOps8H5Dym4mbIB0NVqLgY4DdoQuvSmZOOcB5xOgWrBEGlM6EltwgyEx/UaZVlUM4yLGNMj8qdB5i/YUdQCMHKEHCz/xhSBmXXCbVZFTjpLorGvMntbwI3l/tw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by WA4PR08MB623226.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 23:49:15 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 23:49:14 +0000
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
Subject: [PATCH v6 5/9] spi: spi-mem: sync code and behavior with linux
Date: Thu, 17 Dec 2026 02:47:38 +0300
Message-ID: <20261216234742.3987624-6-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|WA4PR08MB623226:EE_
X-MS-PublicTrafficType: Email
client-request-id: b5029b61-00b1-4b89-a54d-1ca3b9508ed4
request-id: 8f54bad4-9ed1-4ded-910e-08df5bcf30db
X-MS-Office365-Filtering-Correlation-Id: 8f54bad4-9ed1-4ded-910e-08df5bcf30db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|366016|1800799024|23010399003|52116014|5023799004|11063799006|56012099006|261009223027099003|921020|22082099003|18002099003|261026140227099003|261102123227099003|261102130727099003|261022075727099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: HDaQSS/RGLMirwWsE+IiDIHeAAHrrjiL2Rmn0z4tkeuLjv71Ed9KPuXGvlsj5cx4nErfbg1myFZ6l2MVEC72MeBGBGDYNEF3SaF6zxR/iMbftDSKNJoFvdLnY98iRo5v+i48roFG0PGqiMKZlGryFkOIX/G/BRcQIyTg3udKcZuXfVqD6NyfZr86YtkcHnQDLREyUw8DMalZVgUgB5RjZD0CJ/1ftUJNlPQZttaBXrtfh/EpolPSK51tYU8AccutF0b6iuQjs1P7je1DdELHQVj9nUryeCw0U7EQmRVPquof9xNOnEaixlsLUOwM8v1MlQsnxpkxatcBWF9cP5BJVIvisAdYgP5TmGzeypqLd9S5P3TTbBL5u81Z6X8Y+LuoLye5y9XXVOgyqHELdbdV1Q1uMUnOCVeWMrf7Ccw/vL8wjWRdguOwL0E+IPuFxbXZsxt0QNwEYO6pMagrIax0/6qB4VX3+wo+OyEj7voIPwtvrd6Ah3CSQaSJB7REH7lktq/mTNr5odMtw1iE+ySz8r6h/hcGUkme23xLGu1NTYnSc6jhgZykQblyJlVkZwbE4eJd152WKGfi9RVIwoOOp2hCOe/FY/13Q3n7PPrEwRVDAcSZvSMSVzB567tSjdQPsANIVSF+llUsznqC/J8hSARKzZOzwn2in9z+GAio3iVcMM+lypC8z1epZDLQtJ4bTbyH36gdBHXq8SUw/95xXQOKx3/k2uu7JJHQPt8lEhU4pvEUkSK+lXLORPY2jjWZ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(52116014)(5023799004)(11063799006)(56012099006)(261009223027099003)(921020)(22082099003)(18002099003)(261026140227099003)(261102123227099003)(261102130727099003)(261022075727099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?U1BwOaj6ymIJEv7WE9Yj6BIXG7Y+w5u8wCrtWbnJZJ3IL8oUhgV7poeoOBgS?=
 =?us-ascii?Q?NUOGKXzJmiS9KEXdUZrJer/Vd7qryPDZkg1BxV5PjgFS4+FVx1Ax+0/MBqiy?=
 =?us-ascii?Q?DzmTAkn2BE6qKt6J3wOcCzSdXyihQQeKNagnd7Ku34VYOu9NSvrmBmyV9E6u?=
 =?us-ascii?Q?2YcqD2c+VZqT2XJk0TDCqIG65pfAKrOlkASLeLgS7inXjcdT9xZebaM5pt66?=
 =?us-ascii?Q?rr8JF2bFOouZQfSGdo+/J2tke8fwAzKjB/J1hm4NP3VOqo6a15m2RbM2o2QY?=
 =?us-ascii?Q?yO67MxCs23IuEDddjeU1UaaGOHuFVYuLFvt2JUwGMdwL8yizfgtm3XsU+q0t?=
 =?us-ascii?Q?uOXQSF1aRfRjFoAw/IGyU7/QBFMgeQJGw9lBeNjsO6STh+13pfAPwOQwtPMy?=
 =?us-ascii?Q?aQe42FH/ZverovpnD3xx3rW5oELrMeWT8yyx01th+mlxhMmn6iIIBF6EKH7f?=
 =?us-ascii?Q?AZnTM03mVbetX3zGLtO+7PV5aRQtfljtkyGaofP7g1XElgnt0gnXQyO+2WaD?=
 =?us-ascii?Q?jZGnHGUWzTk20vfqEsxbyZr7N948ki6HAqR7C8zTawF9bAcVD8iHE2p4FYwH?=
 =?us-ascii?Q?fRrMkr2YtyRjJ1T9hQCgkchCFTY22YspicJt3Ik8PkzmKpur4jLE2ze8fzHx?=
 =?us-ascii?Q?UaHm5+hr5Bsaq09Ofa1hi+PdPbtbA6+MTBTIPdb11oQWF534WU/Yzb+WazDG?=
 =?us-ascii?Q?Aof4jG6mRkELw/ZJvYz7AlS+PmumeL8SeALNnH49676aFt0su4k/95fXBqby?=
 =?us-ascii?Q?ycSpstE8UdAgTLKFjsKw8h9oa/+ajfNotW12yuOkeXdMjT+sD3yAxmZEu+3J?=
 =?us-ascii?Q?LnqFpp4bxXqfOmO2niKInD4wRKYqypugNwo49LQsbYLnfNzB/6vtq8Si5jjL?=
 =?us-ascii?Q?CerVNdcWty3cs3kWgrHs8MQd8xRw1ICMmKyIoJN92r1KAc+WggNVCwfV2a2j?=
 =?us-ascii?Q?JQb+v8UfAg4VyWRWcTXRfjprOnAMzvRNTw1yuWy2IARD87U3lpkJJUutYFbL?=
 =?us-ascii?Q?Ho+ZQIImL/+WArZ77lLhjvRX5Uo5Jd7lzxN0CrmWOqhHeDNMk4kvabRAxUFG?=
 =?us-ascii?Q?ZML8+dex9NjWU9hiGJ9432hfqFHBHGuzq5361cNT39vh74b0kXzD/AkGA3rH?=
 =?us-ascii?Q?cGo8UdaFzjJm7RoQJx8uD74xAgZ8p7tlM0HBt84jqAZlm9VVio/Yhq3IC55o?=
 =?us-ascii?Q?hkamidkbtWvcqd5wh+bTLi+UqVh7Qm9ObyLzo9AGi8TWZdbSt+g+mB7JStNF?=
 =?us-ascii?Q?yvXptRJG+j5vKgE0WIf27+GTGSAWxUtQGIO8ZQcPTtPiA20qix6TIfrNUPvn?=
 =?us-ascii?Q?sRUA1A2QY6N374+fWrCZBpcWTYIq0+kYaebXLUuacTBDvF6+VCVj9+NQrxt0?=
 =?us-ascii?Q?3PKauXi5Q4ZDhzwx6tiVpyllAc/2y+HQ1CXd17WNE453O3++AQDvmKNuVTWB?=
 =?us-ascii?Q?2BGL/Hnl5Rbjv8+dluONqULiG0pOS+ngoOktKI8jdGMF/DQz2dJuI9D50RSR?=
 =?us-ascii?Q?0lgsN/CCMO/hqZk2qDPqY35CI37dOOWiARiNgaS8TQWyFAXq2SJM3vFtDwYD?=
 =?us-ascii?Q?o3b96kehWg+hl8SuQrjG3OZ6WLk8CWCBwYYJgYWID0Ar7DMfN5TgIb+SxJLj?=
 =?us-ascii?Q?VxkXkM+TltgXMQvzmgXQS1q2Q7HNOLtvRL4VarNi54VYBfxwNkfyIVBG6B70?=
 =?us-ascii?Q?dUX2G6wMFHyBt0yZf5yInn4i+Pw2NIHhEIvy7ekvAteWmYNO+wGX6D8cCiQp?=
 =?us-ascii?Q?J7Z6f43GuwYr/DIEWARpCMskWAIspVg=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f54bad4-9ed1-4ded-910e-08df5bcf30db
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:49:14.9048 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kTo7Jvz33VY3m1MyFd2ebrrpskHL8Y5oGpVyoYGZLXrT1XWMp0mxN3xA5aCT5BN+1m1MFVzpJAJ+xzBUbcPRTgn14jsrafRh9+joVptrRmU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR08MB623226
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

