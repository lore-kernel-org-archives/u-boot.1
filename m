Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421DC606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 22:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SmStERk9;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=kUB3Iym8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1C0E260B0C;
	Wed,  9 Dec 2026 22:10:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CXJRJ124OPM9; Wed,  9 Dec 2026 22:10:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 368276089A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796854210;
	b=S+a8CLRXPH3yKtg7wKo6Mh/FMoDmuab7Nh44RGcWHzRZxRDfjmlvqLQdJDMkre4mf1sy
	 8v4DitH6pgr5B0l8n43CkHharf3e42GyOvb7KGvx39StFLWue5YhCVErd4ZZMLuiGfxtt
	 dAroc1cj3xWBLR/jAjxJV1VnOrbk+NbQmwdzoQimeOrYVqrldjOxnrvpAdHXakej7+Nie
	 vW7XDv36bpqleWAsn4h+29VKjOPNyXTrc4rLbsLhEkRrl5paMWLq5EAXeY9T6nqgqGWDa
	 NbcGmV7HbPqivbgdK9MhEQcxsoMG0q6J8zmtM5vv+nKWo1qMP+rO0X/3SLCmAoGKPiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796854210;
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
	bh=YLMpjC2k38sJDmiSZnukvnUwPo/x4CBUEbeKB6Bn3Zg=;
	b=WRsg1iAIJtJoUn/VS3bdu+b2v9s8Tnry4ynYABz9Z8rmedSg1itd+NitS70XJ//9KHoW
	 6Ae9Hzm4HTyurL1nTSlsdrkpt0eHaGBmRntl4lYJfJ33AOYMSQ2j27XC31v2e71H/wG93
	 eXqZdSAQH471XCxrWMS1hY7TmPaBXC4zCz5Cw5i48FhQpJzfqmnQGtpog87UgXBnj8e8n
	 073GNnt7z8RcIiclTvlt2+xTp9ybUhuD86Pgn86AUUF6WKdRTfvD6hLr27Lgf0VwW6qvw
	 2S0GExzoPXdrtDBBgKAIjIGoPGFvj/0aM4+Kxsl98z87bYuAHrQS0zK0odEAv8PWNMw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796854210;
	bh=YLMpjC2k38sJDmiSZnukvnUwPo/x4CBUEbeKB6Bn3Zg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SmStERk9oHTzWJ9Pgb6oN2uUMoewRVyrTX5Gkircyt24Zf39A6SDoGlQHichuduHe
	 yQogOgOpVZg9XMsY6Gjljja/H6d7Piz/YMQo2c9+Tf/PZRGxkL4j7wqMjsH8aSOaFE
	 uC+CFBiq6J3mPV6uV7gTt54Wz6jEgRXQckZNomiYfpn+AArcPO0gTqROHa1y0jKKIW
	 FkfWUSSRb/DhnCQtRfkpIlAFBWr1owAbncfkWgYrobaheCawJMf6wM8bQ+CAatedwU
	 nZUuqc08xH2r7Fps2C4Z8TBrCK6Z4uZiMWvAQtaMjI21lZ2zJiiLPjSpxsYSaEfv7A
	 Do3qZ1vafYnYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 368276089A;
	Wed,  9 Dec 2026 22:10:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 620FB426
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:13:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 47E7740731
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:13:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q77N3CIShrUF for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 21:13:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7123D4044F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=kUB3Iym8
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7123D4044F
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YLMpjC2k38sJDmiSZnukvnUwPo/x4CBUEbeKB6Bn3Zg=;
 b=kUB3Iym8EaR+1IdmST7lWn4O7287sbBQeWaeoA2JkkPImAEIg+Yx0vI8hww4ehMR4Y7/UHcSTXpeRV6wJTD+a8oK4JDfMzFVJCqZU7dBOgU3/ud5SnH5ytosrG2LY1BohIh6+oAcv7hyJvmTgw4ZLrK1zebkYkzD7vSKbsmpfbeMI94zHL49W2qtOkkJWMmlxzN+Gl8g2U7MDtLBlXRq9tKrSjHdaNw5+Z7vTR3uPxMkzhWVDr/l/dzf+SLUO0XSUw41PI5oHWISUL4xi4RZXDX3Qw5krZx2+ylERvnz/hWKOGtDgzWmbk2itumiSIfrUIcw7rinG5BOsrK2yGnh+Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by GV1PR08MB7754.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 21:12:56 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:12:56 +0000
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
Subject: [PATCH v4 5/9] spi: spi-mem: Add a no_cs_assertion capability
Date: Thu, 10 Dec 2026 00:12:18 +0300
Message-ID: <20261209211222.3871071-6-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|GV1PR08MB7754:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5af4fe19-9818-430c-9689-b6e60a1ff39f
request-id: 066748bc-3814-433b-8fa9-08df563931f7
X-MS-Office365-Filtering-Correlation-Id: 066748bc-3814-433b-8fa9-08df563931f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|52116014|376014|5023799004|11063799006|56012099006|6133799003|921020|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info: 3h9JgXUUEe++1BaijwqXnCKnfpmOjBdhKty/3R7RYVz6AhSLRZ4sk5KM/0s4XtbTiyy+KGCmEBk3Ku+L1ia+9W5afitYqCJevhB7k9T0qYVeqVw2dEBKWOGOiI/UeGBioulnSNLMv/qeEjeaFBpRe5uMEL8zFWZwU4nJvdqDmgRCQIgnS6oF5/Pia1WClhM4zehGlicKPjPXCmefagejOVBP1gFEXD6QMEgEe3m0gbRhCl1XVVHaf8ehgU0iutND7+efjlceUQjWBRkQXreHl2+oOuIgp1A6yWct18xDPAaC8vJdhkcDr4Sc+2J/jXJcqgr2q5ShZKdCGR6GeqSJ26xcL4DlRRK7kxVtNAsnc2oeuNdPwnElbgzxm/TqIUixn1zSXJwjmEacX5KE8suj1lGbzbwqyVidOhsQaOId1M6VKB3wJANhfrhN/v3HC0HXaIzwBGQtlUka4PgE8rcsYlTXyepBPWWApj9fFumB1CUIt0NC3xJSLDaCMLEmlNZROrpRKhr5sM3Ps+y3+n61KtI/3JDXMn2YgRVYzVnNO4B4Dt9ibmT4pck4Dn5FH4zyW/bvyvnLouQ4NVNlqyDawGcwLxsmWkZu/WsEY4zo2yLdVAoCNxPv3zHSyzfcYPsNX+QQ+Ajf4FB4L60ABltK30AkPuHITV7Sz187ABBWEahfz4W/NK3FFX6z1t4iLttXyzES632xSDJQ54lpX3XiGsQXAoeCqoBT+hXHTsa+4ejJWTlXeZ7OBzYZSymQ3WyA
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(52116014)(376014)(5023799004)(11063799006)(56012099006)(6133799003)(921020)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(38350700014);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?U3IIfJnDBtIZlDHOTlY8GrpWc7m/FmDLWgTewTIo7rFiasilrXQDrTjNRGxq?=
 =?us-ascii?Q?Rf9BPJ/VuQPmCduwSx0yTovH5oFYNXUp9pKxYWcajx97+dNm3rEzf0Q0XLzV?=
 =?us-ascii?Q?HpjQoikbYIX7JraypDoc4VNK0/jIo/yDKjEV2Hxo5b4/ROjU3dpoaiOL1wWm?=
 =?us-ascii?Q?X+mnxGHYz1yINDNn3fA5wznW1anl6MfbPJ+rOAR3v+Jnl7ZaIABhMfijCx/f?=
 =?us-ascii?Q?Y9SKTGilt/aL4FqvWZwC5pwhcz/Em70wK334iFCeDw2d3JccNFbKspUUj+1d?=
 =?us-ascii?Q?pLizEfSKiDURoP9DYVNkkRJeXuvpSJzqN+vW2SJBUaP8u2b1N4UpGuIKGdQJ?=
 =?us-ascii?Q?ougzvwxwqmfBRlFWmfioVWqbqv0potbYhkMMv/vCjPU7ofqf227+iqD8cM96?=
 =?us-ascii?Q?hHDjrmfgnRiKDFEG3jRVcxilU8Ut6MDiBq21tgOfP+Gv61OVC0lfSQUa1EOz?=
 =?us-ascii?Q?rBYTaEPGKXvtoT20GW6PtFS8PZSu4yDdbzGfPKuTzvyRLDgZm4+AFzZ+uSFA?=
 =?us-ascii?Q?eaxVk8PA9r1GFDRE50kzDlPBW4ySj44gVilVs1wgoBFd/JYyZlvIiGc3ksMu?=
 =?us-ascii?Q?5MjFRSs0dEIJc4+0htGRo844YqrhvCktZ4ejTOWAw6IRlUHRUmfXfgwwDf6Y?=
 =?us-ascii?Q?6P2rxEnAsJ36gRhEom7wcSDdlw2GmmWpR5ruECy4661er3Y/feeF+DsRPB3K?=
 =?us-ascii?Q?oYLbq4NXF8ICXBP1JfCvkL9VpikkC9zgv1fEpySTHsl5sUogDkjboilR26O8?=
 =?us-ascii?Q?/ZmP9Yc3c2T3fVepJAO08m1VW2iHaiqht7Y9BtRDz42enXAaOs1xB8L4ZsGl?=
 =?us-ascii?Q?s8LP/ulTkxMq8+WP4vSAcCEJhIQtlTMgxj2DCs7kOxBgXWAUyInwyrccvmBz?=
 =?us-ascii?Q?jib3iRBduyb1lonenmjnzR02blvOgI+GI9BewNwYGL9O1UD2W9YOjrbZFP66?=
 =?us-ascii?Q?GMNRRXO1GmdNhe9/+exFA3O5q+IICoJn4F9g7jRW31wNp+8+mYKqnTfZF6VR?=
 =?us-ascii?Q?pbWh+NKzjZq90GDGoU7nII5GqSOLiHPHDN7qiC3TAln5IXCRm+tNQGvMVFaa?=
 =?us-ascii?Q?wB7H1WVLqjGm9HiVwQ6ovMQiVL//FEHf8pyMvzbmLKOPcVVIpnlOsK/J/gfN?=
 =?us-ascii?Q?m/6PK7FC1t74O77MYT7M1+vjOv/ZbPFgX4AJPkCRSoMGzNyQokh7g71M2ah2?=
 =?us-ascii?Q?ehZt/2br9GIOeYCxe82XEj1dQ+Cc1ojuaaU9ketzJ7oxkNIINTL9kTZXAouE?=
 =?us-ascii?Q?xQxL2cpl91qDndXSx/EbRFdsew+i+Au/WkqjSbD+1ycY/7KiIjjxdWHLhC1b?=
 =?us-ascii?Q?Yc33eRvxa1uD3z0PKgxUuPuokj09UXOeyMJWVhhExe5i5Qj9wbR1KLX2tPAl?=
 =?us-ascii?Q?5+36zpahUzCrgrIiUthMwVnYWvk0ILynfSVR4kSS/UYeLyZ7dIZhpVlRXvw1?=
 =?us-ascii?Q?mtaltx/rqVSE0xEXLaH7VwUAILYLzPrcfL5/JEMbE3q/arPFkNEyBBZ6OLxr?=
 =?us-ascii?Q?tGEauOf36OViVfTEnzw7dLirvnMda3cQyXRO3oY/oDVxW1AQ81fE2e7lQ8YG?=
 =?us-ascii?Q?qyiuEQMEfUd58+ojYpbkJklTvQNeKsaYMWAOxRYIfhYLUBsQ0wdKSgY6zA7v?=
 =?us-ascii?Q?ZVPvQmT6ZwE0b/IUGPmXyRjnX9+RMEZwh+oyFjOfip3QxWEYjOWN0DH++jLa?=
 =?us-ascii?Q?eUPyxNBnMct/rxVCuuILkOSSA2fNGGmiCDwGMJ39crBI6JpP8ZMuWacdoH4j?=
 =?us-ascii?Q?aZfVIpkBA80577nAV5gcu54Iw8/frWo=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 066748bc-3814-433b-8fa9-08df563931f7
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:12:56.4240 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2UgqCXT7JV6CgiPl4uUEw1fqFENGBLr+SFLuJivoajtLWc6gn2+Kox4cjK/NLufGYOqh43LzxxEcydwwu1DKDPBjKUf+Pu6sgONUWTK7nXo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR08MB7754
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

From: Miquel Raynal <miquel.raynal@bootlin.com>

Some controllers are 'smart', and that's a problem.

For instance, the Cadence quadspi controller is capable of deasserting
the CS automatically whenever a too long period of time without any data
to transfer elapses.

This 'feature' combined with a loaded interconnect with arbitration, a
"long" transfer may be split into smaller DMA transfers. In this case
the controller may allow itself to deassert the CS between chunks.

Deasserting the CS stops any ongoing continuous read. Reasserting it
later to continue the reading will only result in the host getting
garbage.

In this case, the host controller driver has no control over the CS
state, so we cannot reliably enable continuous reads. Flag this
limitation through a spi-mem controller capability.

The inversion in the flag name (starting with 'no_') is voluntary, in
order to avoid the need to set this flag in all controller drivers. Only
the broken controllers shall set this bit, the default being that the
controller masters its CS fully.

Reviewed-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
[Linux commit: 38fbe4b3f66e5b8e2f2ab8e7ca3d912e1e935fe2]
Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 include/spi-mem.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/spi-mem.h b/include/spi-mem.h
index 08d854b1e52..7e85327ca48 100644
--- a/include/spi-mem.h
+++ b/include/spi-mem.h
@@ -342,12 +342,17 @@ struct spi_controller_mem_ops {
  * @swap16: Supports swapping bytes on a 16 bit boundary when configured in
  *          Octal DTR
  * @secondary_op_tmpl: Supports leveraging a secondary memory operation template
+ * @no_cs_assertion: The controller may automatically deassert the CS if there
+ *                   is a pause in the transfer (eg. internal bus contention or
+ *                   DMA arbitration on an interconnect). Features such as NAND
+ *                   continuous reads shall not be leveraged.
  */
 struct spi_controller_mem_caps {
 	bool dtr;
 	bool ecc;
 	bool swap16;
 	bool secondary_op_tmpl;
+	bool no_cs_assertion;
 };
 
 #define spi_mem_controller_is_capable(spi_ops, cap)	\
-- 
2.53.0

