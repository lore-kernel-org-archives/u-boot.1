Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3247C606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 22:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tF1V7hXk;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=va4fXWYZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 026B160B24;
	Wed,  9 Dec 2026 22:10:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JzsHFwruL6mS; Wed,  9 Dec 2026 22:10:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4278960B0E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796854212;
	b=QgsVN2GnXKj3Brq52cPCvCWlSAdRfjl3JZ1TTMwt3q4YXiunrfbJh4PUSu8D1fH+6jAZ
	 WMj9qcOlUzynNkuo9fRZgOgisWa2FoFf1pX8PN4QxouZwBbp0yRYKxivXGFNrkHuj5Z3M
	 hlLgrKdJjdfwK4OCu7vf8pQQgnvaoMmI19gX93R79APiWoe8nOLkM3O3MFniDLWGqw0ah
	 fOueuQv23TI3qG4ykol6EnYImBQXW8m9JvOzXl/19g/JmtwbvpbD+Ax93gkF4crco4JZn
	 4At77RUGDhkoxybQwu4jUc4Z+mWMiTntreLCNwMn2Jb0XNSyYrApXc6BZzoBfLWyCNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796854212;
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
	b=DRZvN6WZqxNsqtqSdTxJ3rV4+hvQXcAWdRJ/hxvdp6JULEznnErUEIxpzWvKBjlPB7i3
	 Kke9k2bwWKXm1P9/cMlHVToztJ1DZayB4L2OJss0kYfk69ecCoMeRfCSnEDUMS7YW9DTG
	 I31ZdUiUb7Tu5cpNKrl2DciOVeTtG8xCa7PT++oUFw4rVnCkqR7y7c5oVLh3UHZPt+3Tu
	 Cuy8P1TGef+Q3WIcAUz35380V4gvmNCiUuT+8RmfJxYuHRTmsaYmbdmJpRRjKuIdLU1LK
	 umiEv2X5aaccM5VpBoD7p05QCNVNUSf3asfM909KLZLu5ZkH5Sk4rykz438RHpQLRFw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796854212;
	bh=6Mhft3L4rHW1d7qCcdPu+2taU3klkKWgSAeFmOQVmH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tF1V7hXkx4iDeMzNTNGPoBX0+flJrnmfFW7K/HSIewfpzk5igWewHFIbI1xhpG4tO
	 zYrnHBe9QVDFqf4D3urjQ5VZ1aJ03i3bzEagGEUcpJSPehH4Eqj/tfK4Tez46on/oJ
	 irj1DIqGmNHLFjBeDfZA1ECJp3XM4rh9Cp0tCfrhGCKsnDE21etz38jV3yvTa2paJC
	 KowWOV/p6JPupluLNIcspCQcV3YLUExmRTPNn5XpVnd21HXZJLOktERnj7/IxE4t0r
	 rwvllU8KYZ43H1S/vOJtve+nqXx5++DsnMkTiNfigWvCxhLqpq0BLjesowUzF2SlKg
	 Y2pO9fNdW1Faw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4278960B0E;
	Wed,  9 Dec 2026 22:10:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C55A47A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:13:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5C53640262
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:13:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id slyw--eEX_WK for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 21:13:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3C8EA40C1F
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=va4fXWYZ
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3C8EA40C1F
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:13:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6Mhft3L4rHW1d7qCcdPu+2taU3klkKWgSAeFmOQVmH8=;
 b=va4fXWYZtyx8BLHL66/V6YjlIAR9sYA3sSVJOq5DSp0ZzZZXiSY6TiBzKTabp/QdEwjMJvuQFB4koBZbyEsNvCH83yfIQPnw5lLa+A+4+wiY3kh+phPKlpb8A3EOEAK4z1GwEYd52WuDkwB8MZHNwY4x086hg+riRLxfzzsXu74c62YtnMlTDYaTv9ukoo9Tskt3bh4eSMidxY3L6uYizXkuV6NDj/5zlF1oEOk9zePB7GLULu9MvZOq2Ta3nIAgBb+6P+OIQ+ctDxbec3ye8/00AnUOKxxMjQ9eC3obzerU0NeFQncPxH1j46n+ozDR5Her8zJNa/HvahkrhelY/w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by MI9PR08MB600098.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 21:13:02 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:13:01 +0000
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
Subject: [PATCH v4 6/9] spi: spi-mem: sync code and behavior with linux
Date: Thu, 10 Dec 2026 00:12:19 +0300
Message-ID: <20261209211222.3871071-7-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209211222.3871071-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261209211222.3871071-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: GVZP280CA0057.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:271::11) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|MI9PR08MB600098:EE_
X-MS-PublicTrafficType: Email
client-request-id: 77cbe2ad-2cfd-46c4-a1ed-6060de21dd08
request-id: a29e9d9f-9266-4b8a-1c06-08df5639352b
X-MS-Office365-Filtering-Correlation-Id: a29e9d9f-9266-4b8a-1c06-08df5639352b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|7416014|376014|1800799024|366016|23010399003|22082099003|38350700014|921020|10067099003|261021123027099003|261021121427099003|261026140227099003|261102130727099003|261009223027099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|18002099003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: MoDbEQu0su6zrUxjxNHLR6I7q5h7fW0HCvP709AisQybQTTWswGts6WtvsIgIpJhNTr/YgQInHEJodliEqoDWs8HZnXL1NbXLVPIz/18fjMPvmKO9poczgyw43rgxkzewngmmx3wGdKzHxhBznEHfqEoJ7HgEadeL8XDIMXvCDB1SfSWX28l9JDMdSnQbwAa44lP/x52UjmFdXgEz6ojt/xM0uepYuuUwH13YMsicUs8H6FooruZugfEIG4HSnfvQ/EEr9hah+fruwd+G+ykwVeNqzcH1+TpL049WrbYvePKNKN3HqtMiD5HQinw6FVPtXiWg0Gp5ksgkWkXfvZwOjw1ZhpsEEGIUNO3/71nL21nCOK6vkZUURnOiFt0P3F78zF2PgwbQBX8EmBCFpr6O1g6aasNp2PMjusrWzNz38Ewcx97ks3LxDKrtRNvDHxhnlwY9tnWICX2x8TqnU1mxJGzburvjbk918q2aVMXzEh+6FTcYRMq0s9kQ6jUtzG8SpiNNv9Ez7kMrVB9zTMx6o8rVud6RzGUTif4Y1vlr3/1nmEANCmgfrVkJ36dndQs2mbp1w9ZX6s4M1pQKfWfIrg13DkDdk4w7pvb+Yc2SHgE2wzpRGFDE1tj0AYMKM1LxApliKvHlbLliqWAGQl+UTP2AwecsvyoQy4/LCQkQlfmeEBjSkZtmO9UE4Pqvvio75r+S+yELm9byUw6wiZt5Kxp7gZ8NXQJn9j8VWE02DDND5jYoPZCPB1Ea7Ypgiv+
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(38350700014)(921020)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102130727099003)(261009223027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(18002099003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?//KczqlyJrX2slL6wSY8GrrB/ZA826caVJd3uLEanZPzLJ9hJkkrY18XgVCG?=
 =?us-ascii?Q?8DXPoWyywKvbkK3Pk4KrKuFL6IZFmbR0LgI8DdTK5D7py+EgJRRouvKJgFLT?=
 =?us-ascii?Q?v+QR6JZp8f+5do2y17+6xTfyjFe29h6nXbFoAgtBHUItDS2pUwFNCraqG0om?=
 =?us-ascii?Q?+4WFq6OWNOl28miSb/AQ18bWE2CLwBvwPHs50H6I46SWsS880mskEREyvQzW?=
 =?us-ascii?Q?R92Khy7YsLVcUdJ4N3iD18PJGd/jkd3QMP34QJOFRsVH2cxb8BLHVe+/azlR?=
 =?us-ascii?Q?X6IsW1nIObrCA0xV23GmR9CbvwZgiauqOEtyKVfBKc2xe+xRQxHruMtlrJDq?=
 =?us-ascii?Q?CwNF1Lrn0+Q/IMSq0+sY/s6pVha4IeS/4vOcbmxu/au8svjw8GpbDCnigNH/?=
 =?us-ascii?Q?GDpeU3qzcLgHZQkO4jXob0BSvGd7ecb88Zsx9oykm7Zq7BgqiEwq74NTxLj2?=
 =?us-ascii?Q?8MuuxdQj/ufXmX8mcJBoiBei9Q+/mkS4Xwb+k1jEnRzoefgUE47T1+10/xhH?=
 =?us-ascii?Q?Gfi6P7m+r/6KZHDE/1UwrWLIAMuJhuSUHiMWVbUrqimhSRQ17gdAkK8SybwP?=
 =?us-ascii?Q?EQLhmSkjgidTsGgVfyLNN1KM3kJqc4TdnoJI/kcYeu8xMKr+uJxyP/zCrPBF?=
 =?us-ascii?Q?oQdYTJZTwUMEhmMQ7PhWVGLW1n0x4IdijUOllSvafF9l9TRxQcLb45FtR49L?=
 =?us-ascii?Q?AdgePYr+xx+1aGeNX0YTyB1cjSFarGX5qBmRlUeCsvz8M5Fqb0eYm1t9DB3l?=
 =?us-ascii?Q?MCZqjUP/DIn7ApwFEfyfDxjmUKxKXD/3xnxyWidcf9jgTDT9SM88bSVYVUok?=
 =?us-ascii?Q?Uln7pLW7J/x15LJ/v9g2wIZJ1+xd4YeuSflrDOQ+dBEl9/ndWpPNIJiIHpnr?=
 =?us-ascii?Q?Y+EgmH8CF5q+rhXQKst1tiwatqOFV7z+kuedRM4xc314DHnDE4yG/TJiYGDN?=
 =?us-ascii?Q?SgtZjnoDcyR4ZJaxTGHRwSqAYEE4gdJJyV3ARSHwKj0Ql+HDdATrP8WYqdmw?=
 =?us-ascii?Q?agqEViS9Tk57d3xOkqLeFEsSgdBDiteX4+nislzOIT2W0jrOTXu+z63YcYVH?=
 =?us-ascii?Q?by+ATM0MfWaLWeM14NJPyYZdVAq8/EitxOtweL0wY6AluKJgycSw7SWzhctU?=
 =?us-ascii?Q?RtRc36FqLXy9Fojs2/mc4s7Ss5dtZ4dzQJixKC8Uwss1eCJ8Hq4o57YleyPi?=
 =?us-ascii?Q?QfxjSGG8AoJqGsXotBFDTddcjD1B5tpPmLLeh2yOBo6hENI1JKrjm1TMeSTm?=
 =?us-ascii?Q?cWUapPbNCOz976QRNTmOUnUj0WdWWGJwIiUXYwbKoL43NVMzzYf7RFa3oVda?=
 =?us-ascii?Q?NBrXx/cXV/JlZto6/F5VNpBz2nuNpY9hJKb6Tqzd5ZJ3k4Y/K/kvdHEbef82?=
 =?us-ascii?Q?nYeahJhh3ts+6Hvn8A98dCvxWlVWSW+Pm1vdUr+kG+UZE8XPh5kGLUR11qLi?=
 =?us-ascii?Q?5YJeMnnQ6fq5IccNEzCwoer4yZ9r15/q6DVwwZcDkzfTzeWS/HO2+iWp2BE2?=
 =?us-ascii?Q?+Tk2gXsP8iNl3dh65GREHeCasrJkisbWPwhKMPpynKtnxGmqzICPE1w+HIqf?=
 =?us-ascii?Q?tlJlktGE8PHa1RSjxUTQXjOwj6or1yylybiB6U5ZpA5Scm9ywWqiwRkYHZgp?=
 =?us-ascii?Q?kExJU/0VCYuoC73uRHk9b4mm/Ab2oIrH6ymjzHHLF6Vk7F6NohS6kTbJnrD5?=
 =?us-ascii?Q?7orbeNWkmAJXMlNicXp2f73agpkotz3e9bTfsm0LWgMp3H9mNOyBoEt1qViz?=
 =?us-ascii?Q?YkACbGnW3h2/pwIbZP2iqSDQevvu5ts=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: a29e9d9f-9266-4b8a-1c06-08df5639352b
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:13:01.7265 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: acBZf70uZdfbgHYbmn7Nwz7U+2zz5oDO1C78QWLJqLazfhVBJu/1FftBkkw2b2OSHyHb0eBhdaE4wAl4McYrKp9DtcrcktU8bTm/LtFYGUk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR08MB600098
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

