Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF016606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lTibNlRq;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=DQ32GuMi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 940DB41176;
	Thu, 17 Dec 2026 13:33:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2tasHcAeROGs; Thu, 17 Dec 2026 13:33:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 447D14117B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514393;
	b=WUXJBQodyFCv50TijE8EbBJz9okriQ/0+pcsLyiJhy8Q14CDPQl418lCOIgawb3yZx39
	 89M12+qZ/BAouu8kgLXeh8mUQkDlRyqBV9R6arTP1Bf7Ez/WV9L5NDfBG2Za+TXTn6oXO
	 ANLlYB0LpXyzPfPB0lj6zwiD0fA/q6/w8WU+sUwRH912+TGCueL+VRAjrvYfRGyX8M1WV
	 bFzixurzZ/iKDQvKrusm+ZmwIL6GEI46zWenU1LnYvOOHeH+VDbO4fNdjAotajnJlWY9E
	 a5BDUa5SM8sLgHG6Tnl7IzmsLD4ves2Z84Fr/w1lK60x53PugYWppGVAWVmKGeOw6eQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514393;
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
	bh=VaRxXDU8XvTj5xIWPsdGjSVnTan4zrw5Wrkf4GBmG2k=;
	b=A+cuKR2pCdxTLpsvTQ7sDIm0H1wbRwjR2C+eXGW7K+hH7U/c2qfiktxhKC1e2VVG4D26
	 BmJ7NFZeF/pi46B8uYKENH0YrZ8lV/E7By24WGgBkptUjFI+k88mDdOsJE7zAZKcuhCKA
	 YwgosHsj4+twJEn3St14USd9brroP5XMPZcyzynThEMw8XhblG73AIQ1uNSCuUT2ycwGD
	 62RCwMUHDyMytBzgWlGfjo5lJqr+fbpN4NrWltMcjNzhJjfzSs/D0w34Ac+pDe+dh5HNu
	 FYmtbZYntvyQh9wKfbJrSDlcoBlriiriITxig3hBuTHETV+X4yB4MCt/CSYVJXbQRIA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514393;
	bh=VaRxXDU8XvTj5xIWPsdGjSVnTan4zrw5Wrkf4GBmG2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lTibNlRqxoVgeOqv6jfoYX7ZWfra8S+3vKA0ckXi7vCaMBlaHwbms5f0FYrk1Eae0
	 kUviqqfs4zYjdY6jHuEt9Id9FGZsjF96ZA+KgfCuVili8YHaBaM39h8Kz0jjKWEN8s
	 NixoTrkk+xS4bYnxfdT8FhygPqyv0sHj8aiX9Uy+dzd/jH8jrJENSyl7weqg19mH5i
	 az940odGtHu7fKrSnfF3hHgKuSdigzOyfz6Pjo2vXCOICqVUsl1KaILsg3IUxVavG8
	 0LKjUWPzIIXgIS3vPX+ZtKuakeRcLmJtqB7zm8oGdDbxiqFb7ZlD5199QzLFOY17oI
	 2vTkPaMR8hzAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 447D14117B;
	Thu, 17 Dec 2026 13:33:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 63CA7D7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6172360ED7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fmudrmwxwhZL for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:16:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4D9C160AE3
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
 header.s=selector1 header.b=DQ32GuMi
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4D9C160AE3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VaRxXDU8XvTj5xIWPsdGjSVnTan4zrw5Wrkf4GBmG2k=;
 b=DQ32GuMiASiBluszYoEac63zf/EiYIIt3PptbPXZv1AxtwvEIc4W0N3FgshCXxC54ZJK0Fp3NmnS1FNWrvYhY9nx0M7HWbK/l2Fj6ZKOyX/yEplKqeoJMAFpFzMCfvDulfiZkm43OMdTTaFrYfp9iC2w6XZtfEPRhd4tpWABuZOA+ro/9PdfT0+IAlbVQxr1CgZNkdOcqX+fuH3/C+FZol8gNGwp2OqQU7S4DGsDHkEkKSBYCzJFXEa1tfjRIFKdModmC4xngr/jGjHIB6EyvxGVdDOwjIovPS3pAxJ2qZRiPa2zDuW69qfksXKdZGJjvkCopUhsdfSEdU03yX+htg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by GV2PR08MB8392.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:16:06 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:16:06 +0000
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
Subject: [PATCH v7 3/9] spi: spi-mem: Create a secondary read operation
Date: Thu, 17 Dec 2026 13:15:41 +0300
Message-ID: <20261217101547.4063930-4-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|GV2PR08MB8392:EE_
X-MS-PublicTrafficType: Email
client-request-id: b120f826-1d2a-453c-a3b5-809a42db144c
request-id: 656d7389-c584-4043-1310-08df5c26c281
X-MS-Office365-Filtering-Correlation-Id: 656d7389-c584-4043-1310-08df5c26c281
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|52116014|7416014|22082099003|18002099003|921020|261028144727099003|38350700014|10067099003|261021121427099003|261026121527099003|261022075727099003|261009223027099003|261026140227099003|261102123227099003|261022105027099003|6133799003|11063799006|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: mQwJOwpa7GcUfxHSR5sNG1VCfV1PWMYxRGUi1jVDIswNB1HlkH89qyFTLOY9dYsp/6es5Cq10kY1jYL3WnnKnkHKlHQFs57FxkEoHVYyF3cEfVSOd8GXymiLaT4ZVE8YNcQcR0H8Z5ymmeGHdyewysU+8xoh5AVS89d3doDneMOcc5tDHjWGJ6/kgc8f6yZWJDEcvhHZ0Rag34uWMEJj3VKLxUeRuG5AxZzifTAD2pJz+Ma75Qg8k42P5jEbYzm1+V2PolgIOut0P8b50XTa6RWu7JeVBX8HRUTwIHbYZTcftw0kHiVGlK03M44wv786j+2wkOFpE2Su601+tme5kc6QXoZPevvqolB1Zhb6qSbIAJRI7ZN+Rl2V9VCwhHZ7wwPC8aKxhbRPKWXeWWFSkAAFk4Bhd0Lbd7xEjgoAQWjXUWEbSX0t80qmaskQlbv7F/iNtivhsILClnEu19g6HpAPbGXxqhJ/iZoBLoLI/vh9SwMElqPslDH3Id8TFKPIFZqlvDc6QH8f1H3+5BzY7ZtWxdU3XK8hg0qPlTQSswBZjAeLWOPfHOXn0gdcn5uxP91hTs9ArCGvlEcp42HQUax8O2jLxo/9U+1P3ENvqYDhpeVyxpA1fo0zLaBYDqoHs7hEngNhQ0knwK5Al8xMeN/anlH72E4ZS14oYQZ2H7aHA1/swuRt9xXs94vE7O7CUEydJW/40+hjF5sza2tILo7psQaIotDq25CucoWe3sXtKzgQb7udHoJEVDm7UopS
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(52116014)(7416014)(22082099003)(18002099003)(921020)(261028144727099003)(38350700014)(10067099003)(261021121427099003)(261026121527099003)(261022075727099003)(261009223027099003)(261026140227099003)(261102123227099003)(261022105027099003)(6133799003)(11063799006)(5023799004)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VT7Oq/HgIjD8BQJ9zIcW2z1FwS7zWvECASWvCFSaRRRNaP8tHw2k2xxnqX2s?=
 =?us-ascii?Q?i9efRK54lLoIbwaU297EMOpAccysbqMkVPZjiBPx5N8WOqCZdg3DHZBLa+Dp?=
 =?us-ascii?Q?66jOEAFvX84aOC3+q4lVUhtCaDCuuzxr44eKXQFRfjmIIm5nJeOTSn/Oklgs?=
 =?us-ascii?Q?YR5dI6ZUkIk7mXz0vU4gQk0JuHsHmalH5SW++nCiy1Fb2akz4qVx6fkgnGQT?=
 =?us-ascii?Q?rUkcB4ho6UkVP9r3brt8JqGTnYcOsrGmozhSd8WBZRWraDcfBrBtixoEdHEz?=
 =?us-ascii?Q?Le71bE63dQVOB8ZKFicyOYqHkNrIlgHcuFvHO40mED7IvqZqmXafAhyKLeqU?=
 =?us-ascii?Q?ctXBe8c3+v5TXkHNlJY4Gt2evd3cHEy3SkUWjaF/6v2QfOLdfzxYisJx0F8c?=
 =?us-ascii?Q?oo+8EPrHH68/NXVPnb4OPrlo+5S0y8n+JsIZuRwMzugIkMAPm4XWLe4XXCtq?=
 =?us-ascii?Q?Uvedi8eI1GK0NB7IPesvHQetbQmA+YpUzakx525M8srRZ50QmJXUYCK+7da3?=
 =?us-ascii?Q?WyiyFqbtYzwrCjwwbat26CSCt7uvEx9BwilMeIzwvCOxE159gI49yLC5S7u9?=
 =?us-ascii?Q?J1MHKy33jEV9wnrfk48gDEMDO8rzLlbAWG8gmTTlooAyTz/3UndFnumzKCXm?=
 =?us-ascii?Q?KseHUkzZYkurSrWD6K/JpqrR8A8U0rogFUMBP+D/B05CteMqm+VSK51RC4dN?=
 =?us-ascii?Q?DE8KMACjLPPr0giwc3/BvpuTJMEprRxfH1cN/tsmQymsFIzq1a0n8M7V4Dc5?=
 =?us-ascii?Q?Zx1If+5XQ2v7E7i4E1NhL82rgINJFZXpphRp91mdQQ7j/minEBfRiB/hsL5a?=
 =?us-ascii?Q?y/hIGNpwnZLCYvkqGDRvZ2qDuBYOS+WIlZcm0bmwpNrq21O57NomDqWfIC72?=
 =?us-ascii?Q?TOf/I+0WLKavySP1O3J14lwp8kxco/j1vkn4QFwpJQXsdck4YxdedeVcBnIH?=
 =?us-ascii?Q?5ILQ/KyZv6apBcBk3Lnivj1e0KJ9WvrGcR9yF2qOQu4ShPLcOOB6O3Uhi0Z8?=
 =?us-ascii?Q?JC1bzcZuopgen6ccKta3WsMbo1EGCmUoyjjetLUCP2kBq/KfDg8O/SIPjKlH?=
 =?us-ascii?Q?JunqRQ8OhGZnlQvULNasgs5MgCippTP8a8GCM735WhXqBq08JoPQ268G4kcZ?=
 =?us-ascii?Q?9s5HYgX0+ECQkl6/0Fgpi9H77u7nPdJOWGVT0B2FLZZBlYnb6P7ntoH7rjo2?=
 =?us-ascii?Q?m0JqdZyuAOEupGir3BOPtpi8uBFKIPvZi4fG0ZTMkupB4MoMf2aDjVNzCWqD?=
 =?us-ascii?Q?bYm4nDqy0t4/bKVXTM26mqsTBXRbiVEmaJJmq8JGcxWESM95Po9EShcTOBYn?=
 =?us-ascii?Q?fZbSbs/5rOYhC4AYA1B2jjhlb2fwiKMmOPZqgE9V1NCx7+9H150WnzBiTGKY?=
 =?us-ascii?Q?vuO7s2wo5aMZsMzkp2agwkze1YHkjby4JLLHNq3HdP/CUasdAnpsYP4+24XS?=
 =?us-ascii?Q?4ZK0PVqufapCK3wXE4I2Z8bJwHgoOEryehd2ZcpRAvLB4DeXB4NjH+uadyMb?=
 =?us-ascii?Q?t4VvBaxg8cLch1ZjUajTWvLpWg0oZgXC+z4IXIBZgsOxKTdFxdTtQeQ9ctoD?=
 =?us-ascii?Q?htuqFvm0qreGOkkUI6AFC5DRs+fkAz+aDseXnjdkkYixRF7HXHDVisDR5ZSG?=
 =?us-ascii?Q?WewWf0YD2C+vm8u1qcFzPR2t9inP7YrqnbHjqwlA2HPg5x31Opqi3Dzt6uNq?=
 =?us-ascii?Q?5WNkNyP78s7rnOLeA+8qhFQYHi/lYpM6jXcMJz7IFZwBnUyFuhkib/8FxhK2?=
 =?us-ascii?Q?Qk9bdRpyAc5/t+i9rwO4MXkwM4KPHDw=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 656d7389-c584-4043-1310-08df5c26c281
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:16:05.3292 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 70GN003Kq07IRXSQUhM7lX9FwydAKD7hCxh/GVMi7XDi2TaRy2307WWo/dpb9RtEBw97ao+lLQx/1kHQGTdX09TvC9Em1/gfk3JlED1lQfo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB8392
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

From: Miquel Raynal <miquel.raynal@bootlin.com>

In some situations, direct mappings may need to use different
operation templates.

For instance, when enabling continuous reads, Winbond SPI NANDs no
longer expect address cycles because they would be ignoring them
otherwise. Hence, right after the command opcode, they start counting
dummy cycles, followed by the data cycles as usual.

This breaks the assumptions of "reads from cache" always being done
identically once the best variant has been picked up, across the
lifetime of the system.

In order to support this feature, we must give direct mapping more than
a single operation template to use, in order to switch to using
secondary operations upon request by the upper layer.

Create the concept of optional secondary operation template, which may
or may not be fulfilled by the SPI NAND and SPI NOR cores. If the
underlying SPI controller does not leverage any kind of direct mapping
acceleration, the feature has no impact and can be freely
used. Otherwise, the controller driver needs to opt-in for using this
feature, if supported.

The condition checked to know whether a secondary operation has been
provided or not is to look for a non zero opcode to limit the creation
of extra variables. In practice, the opcode 0x00 exist, but is not
related to any cache related operation.

Acked-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
[Linux commit: 6f96f2fa152518d93ffeedbea781db50aef7f7dc]
Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/spi/spi-mem.c | 17 +++++++++++++++++
 include/spi-mem.h     |  5 +++++
 2 files changed, 22 insertions(+)

diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index 667674c5f01..527d5e67aa7 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -640,6 +640,23 @@ spi_mem_dirmap_create(struct spi_slave *slave,
 	if (info->primary_op_tmpl.data.dir == SPI_MEM_NO_DATA)
 		return ERR_PTR(-EINVAL);
 
+	/* Apply similar constraints to the secondary template */
+	if (info->secondary_op_tmpl.cmd.opcode) {
+		if (!info->secondary_op_tmpl.addr.nbytes ||
+		    info->secondary_op_tmpl.addr.nbytes > 8)
+			return ERR_PTR(-EINVAL);
+
+		if (info->secondary_op_tmpl.data.dir == SPI_MEM_NO_DATA)
+			return ERR_PTR(-EINVAL);
+
+		if (!spi_mem_supports_op(slave, &info->secondary_op_tmpl))
+			return ERR_PTR(-EOPNOTSUPP);
+
+		if (ops->mem_ops && ops->mem_ops->dirmap_create &&
+		    !spi_mem_controller_is_capable(ops, secondary_op_tmpl))
+			return ERR_PTR(-EOPNOTSUPP);
+	}
+
 	desc = kzalloc(sizeof(*desc), GFP_KERNEL);
 	if (!desc)
 		return ERR_PTR(-ENOMEM);
diff --git a/include/spi-mem.h b/include/spi-mem.h
index 81166492da2..08d854b1e52 100644
--- a/include/spi-mem.h
+++ b/include/spi-mem.h
@@ -201,6 +201,8 @@ struct spi_mem_op {
  * struct spi_mem_dirmap_info - Direct mapping information
  * @op_tmpl: operation template that should be used by the direct mapping when
  *	     the memory device is accessed
+ * @secondary_op_tmpl: secondary template, may be used as an alternative to the
+ *                     primary template (decided by the upper layer)
  * @offset: absolute offset this direct mapping is pointing to
  * @length: length in byte of this direct mapping
  *
@@ -213,6 +215,7 @@ struct spi_mem_op {
 struct spi_mem_dirmap_info {
 	struct spi_mem_op *op_tmpl;
 	struct spi_mem_op primary_op_tmpl;
+	struct spi_mem_op secondary_op_tmpl;
 	u64 offset;
 	u64 length;
 };
@@ -338,11 +341,13 @@ struct spi_controller_mem_ops {
  * @ecc: Supports operations with error correction
  * @swap16: Supports swapping bytes on a 16 bit boundary when configured in
  *          Octal DTR
+ * @secondary_op_tmpl: Supports leveraging a secondary memory operation template
  */
 struct spi_controller_mem_caps {
 	bool dtr;
 	bool ecc;
 	bool swap16;
+	bool secondary_op_tmpl;
 };
 
 #define spi_mem_controller_is_capable(spi_ops, cap)	\
-- 
2.53.0

