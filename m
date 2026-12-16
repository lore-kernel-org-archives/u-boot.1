Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B733606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 00:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=f/WZUPS1;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=r0Cm4hPY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 57E0840C87;
	Thu, 17 Dec 2026 00:19:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S9-OZM7mwYKY; Thu, 17 Dec 2026 00:19:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8482B40C5D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797466742;
	b=W5Q5OneAM96vSeql0w7LNWG9eriV0G4sgercox1hZjGzTmDmn+eXQ3ol5RKeXaVvoSqs
	 XCV5naIPzVXBKElMfUpHsMEbNOrFn/TnoY7Z3XRWNENyev6fGQrZnpJkWucAlRnXdFldb
	 r7l5cq45RPyf8ZvPIwAIFnaBUZ116Su3HMKdWsDnmNitBdTEdtU6FPwphB4mTylaE/DF7
	 6V+L/487l0TYA/w9H+J+E5d9VhwwC1qM3pf8ue9LqvGdFMMwloB8Ie6O+X2wLIbBpv/bN
	 45RuszvKVE2Cc3tHrQcIzYAxpQ5jfIgq8R8EQbOVc87vOyKoo6DQ/6o2HNS9PA42BQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466742;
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
	bh=TwcmJ9KxiQAeNJBo8POrSX0rgiVu9XOCPvYLG3zv91U=;
	b=BVNeq1XSqdV27YMTKbj402vrGZ1hYG74R7CH83E4uqB1lpmkkwf8BsyuD7g4phNI2SSY
	 QyUgWXMZ8DxKNfHzfOxTNuX3v7XUiKB2s/GoOHNJf6r8OEWp8Qnrr0CW/KnPVj0OF4zBx
	 6tRxaEokT9eGVABczBqgETuNH8yn3C984b1Eoycwb6/kDMzbf7TaYKLL5oawXtx9tYPYt
	 BwHeA/ukWp9Xmp5ONZN44ykeZlWDHIl0IUc5iNkzPnS4STyBpmoYJd35v1orHcbyp/gqZ
	 xOXveI4+yETQoi+ae14OeBxeUwfd5ER+RQ/HRKBLRj3O0G6gSYDXwflPYkB50mN29mA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797466742;
	bh=TwcmJ9KxiQAeNJBo8POrSX0rgiVu9XOCPvYLG3zv91U=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=f/WZUPS1/BQRYkFIxnO4DlT3lRq3dLc4RpknzqPrZyHnQQX497ogiMoJXJGaZopqs
	 H4RrruJMe2sfHi+TmrsT+zb9GmO1Wxv+vQJ6OuEczZUvtmaRKtMLuKvaNEhKorArW5
	 +jP7yyNDwJ+//qAtoyu4IbWoV5Gn6Zf2OFKIE0XS7L3zbPFLRLT6XpM/VTN3xJ8iuv
	 d0V1LVGrelOx602hLtl0FUs61vjcUlKAmmCeAhKen4NrOOFoTYlvLTaTXjQpMeXHJJ
	 UmeYRNqLiyNmHlrUaMzd611aIc4RajZ0cCnppLuAUXGSVO6EmqRIyTlVduzEH3itNU
	 ziFpbGvQTQSNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8482B40C5D;
	Thu, 17 Dec 2026 00:19:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8AB35111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:48:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7C093810CA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:48:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NhwbJAVxvkIQ for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 23:48:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 71326810C8
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=r0Cm4hPY
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 71326810C8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TwcmJ9KxiQAeNJBo8POrSX0rgiVu9XOCPvYLG3zv91U=;
 b=r0Cm4hPY71WLtnPDzaZh2qJCcSaVa5xFyUlZFDgPaDSHNYDpGCHX1yMxKudsVbWSMzyxrKY7dHqUnBmDXBf8GGF2gqILfbqO0Wtnd8wwc39oGKKYmldM0wcad5rfve9mRsSYygl11ZOKqd5OzItFU7bAJnAxGIP5ekJ3PCrfr4FXA8sbu2zPFm/cheMmXoZDrV7Bvrd/RwpkjpJwRp5VgdDWZkOjFUv/K7FrVr9Wl5QEsn4UtCRy6PZWgs0OAadRtqx1fQ5mcapCwpmPREuOhdj/XwKlyxTi1RL3FDJp38Zse+O4FarsmfbSwHMlHZSdjyJOq0QKtBJp7jL/OlGRvw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by WA4PR08MB623226.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 23:48:07 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 23:48:07 +0000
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
Subject: [PATCH v6 0/9] mtd: spinand: sync with linux-7.4-rc6
Date: Thu, 17 Dec 2026 02:47:33 +0300
Message-ID: <20261216234742.3987624-1-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN3PR01CA0127.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:bf::17) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|WA4PR08MB623226:EE_
X-MS-PublicTrafficType: Email
client-request-id: 057c8241-a4f0-4d5c-94c7-f7eb1d66a456
request-id: cf2bd007-9bb2-4dd1-f1fc-08df5bcf083c
X-MS-Office365-Filtering-Correlation-Id: cf2bd007-9bb2-4dd1-f1fc-08df5bcf083c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|366016|1800799024|23010399003|52116014|11063799006|56012099006|261009221727099003|261009223027099003|261009220027099003|261009221227099003|261009223327099003|6133799003|921020|18002099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: C7rSYHEgjZKFyGbaMlmXAyqtn8NRVglI5C70iezDRKAg0k1v5lLcx3DdWY2/2P0Guc3ajilVDhIvU67ogSegGNSnUjJZDqMZmL/yRlyOYFIMX3CjO3bxpL7+aypv+BrKa9fe7P6B0HU2a0EVtf2/LcG1JbcugmZIZucq391MTn5q7hwJYxyAJbKoAxHyIbAHBlHliTvTQdvTYb74bGhvxIcDi6b/6ZJPGXEYNRsV9CS4iIVxLCUDiOaI2v4H7KisBIxs5aviIXx7zayHqIyKDhzYtK0LokgBV2+CiNXRzbrkGV95Drtp6MkURpagbqNmbMC27YjclYFkPRSGLf6JkpcWzzwrtpSOZf3hRNFQLAym/Fr5cHejJJk+iUgUAh/tfBbj6/Wu4jR0juQKmQYWlCMPCW1JWiPsT46Wejs8nUUk5ge8B3essY3wBa5C5CN3eI/xLmJgJm/qP2/q68mvdS20bVvizcLZIqtUfM1SAtEYLR5DMoNYI7b/U6UHjxeagc4Ibp5dAT3cnfse5I+1JGI91UCGMjh1nvPt57O/3VWfWCEp7XWaCby6lUe54jX0Kd04J/DAq9X0HfDpgzAwSCkl0tz1wh5noUHtOA+2Z31qc9dXbtEdnGJfaUm+w/9lN7x2C5SdEPfgLrSGUFijoKiGeh06R7MaxDmsk/9B6+smaOizx3fyGWhmORkQYeXg/Qs1qoHkVLnY4Fc6qRZxeuPoUGZq2Ikn4f5gyEtPk6U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(52116014)(11063799006)(56012099006)(261009221727099003)(261009223027099003)(261009220027099003)(261009221227099003)(261009223327099003)(6133799003)(921020)(18002099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yJcMl/qBculvB/pv8F1t1lVKyG9w15sD3C9zPw8pYZBI0UgPuKHWkj0c/9P6?=
 =?us-ascii?Q?wkvfo0h1PQcQxHL3SRx/rvMQWP/prES2uOxSYhtlR7+p/QscLqY/hveg7QT1?=
 =?us-ascii?Q?y7SRIaCRW9o2qeDWiXDflW/5CENUkF7rm67WkRpwTnZ9n+anitnCPlB8BwnT?=
 =?us-ascii?Q?0X6iJNoRxF9uxAfRRuYZAaXzGH/xQ9pPWGpvFp3CSd+ZU6PlDGV04oFUFVSt?=
 =?us-ascii?Q?XkDSgLF4UthKKhzoyjX82mHj2bPCwp1NTACwJO2i9PcOCNtPTQFQ1J063B8H?=
 =?us-ascii?Q?sEq0zZ5e8L67ePrfo8xMgWG/SaidPnZw0CmElMpPS+1T5jb701+cyPbo6xuy?=
 =?us-ascii?Q?PQWee+CGHK8itgAWoRcTIXvN3+fHWO42JDklJ1V0grqzcIykluRd5GKScBf+?=
 =?us-ascii?Q?qwlqyH9j1h8C31DWFVZrUauLwuevxDQZCSAj5DrNmcM0NG0scMh0ZB1COu3p?=
 =?us-ascii?Q?EzIhLBcezasgAzRTOzpzS5ORS44GCRkDdZ1aP8TcQAgr78KlR4XS8kBl9Sd8?=
 =?us-ascii?Q?iLilwiwCqKhSuy5DnAhFow1NmhV+f6iu4XHnEIU40U49lA0l1ddK6spqdXpH?=
 =?us-ascii?Q?8wdMD9wHiim+CagVTbK5ZvOVRHoMFvrIOi7B5sAiPSp8AouCxgAr6zB4O7v3?=
 =?us-ascii?Q?mDjlP+VnEcrZbxjPUFfq24GLkeKu2wqS+onGAYnOam5TygUSGIrqGLgQvEmc?=
 =?us-ascii?Q?f20+hiUDhPkdKcPp2PVWkDQ1U4G0tdl7Iu4OVBgx8iksaWfk8wrpnKXQGaO1?=
 =?us-ascii?Q?SrzLgCqf3y9g4YxAswzuBLr+o/opItYrYkIs0yjl7bPZLcs9s3rIigzP2oqf?=
 =?us-ascii?Q?TESofOsf0rZ6syo+A6ESwqo4Us3gF0hK8utKhVzj4/D84SLf5g+zfweWUb4w?=
 =?us-ascii?Q?EQ3r/LeeLwn+DSwZu3TSvXOP2bqSivxAQ5spE+O/vUvezi2exy63B1WTv6QZ?=
 =?us-ascii?Q?NjMyPILGXg1gx6AuZiIUY77rWgGBU0tJ9dKtunZXd72dSxEUooEjrXgxQygn?=
 =?us-ascii?Q?GnksH24QctBVlqZKGfc9iHS9bjbw+c7LT5WeEkRRUoGFbWsdcGEH1vOQTREY?=
 =?us-ascii?Q?yQHeRtnYY1WZIA1SjQAY++dVPbAoE+BiRNI/FzboE0HNOoyEgQ9asZ/Kjr8c?=
 =?us-ascii?Q?gYoxH52lcx+DEj+AQcVcTJmKMI8Qf1KC1rPQrPt2r0lLSLnkLtiHNDorr6zS?=
 =?us-ascii?Q?nslfP5zXvTRLT+a08YCWZKNpbVxv98Pto0bbK5DszrX6vDiYNHPOigRDxijq?=
 =?us-ascii?Q?OlLkNoqhIO8dZVcI15+0eyNt4qut9p2wnOimsCZuLNaezNbSYbfNRHb/+rP3?=
 =?us-ascii?Q?gmPYQjc9xRCdq3+EVg+H5K6FZo1BCNjqQdMUyLmn77o7sdaATHMqyRJsCYuQ?=
 =?us-ascii?Q?6XAbyB2GqKxwgqv+ZJRA8RaEmA6wGWYId832QBaDSyQU1Qzqm8QEQVgT5XCl?=
 =?us-ascii?Q?8Be88DhxktJ6MOnRPYZk0c5iGaLhzz2jF2wC0gAyGJEeyqqeTghxNOJEsKjh?=
 =?us-ascii?Q?AKp5+8cWQgsBpxEi10DYEcO2/aVvxGDAbDTv06jN/SRpLKQcCNQ002+YSL/Z?=
 =?us-ascii?Q?ZJ3EseRypdj8iK1l6bkukyCEE6zyUdWzPu9OZwyLwghyaFkSHcxt6d0js4/A?=
 =?us-ascii?Q?AdHZbNCSaSRsbVF+J10CtZ82Eka2BrDC4uTXiJJd7BslwhaQQIoVGGb8EK7Q?=
 =?us-ascii?Q?PlQSqE0vfqslKcZTgbmKgQKK4bb8y0ZxuUC3mnvJa5qGsq4tSCIxfvAM3pxU?=
 =?us-ascii?Q?9xed3OqU/xZ1PiKuGE4tpJK681NcjWo=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: cf2bd007-9bb2-4dd1-f1fc-08df5bcf083c
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:48:06.9532 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y6utlMjQqPm7uUuYOtLS4QX3eKydlMqReCsEqcIQ450SgxTjjdUwi4jvX7XqN4WWqAvaS7a9zdpSqW2JDG8bkalsqtqluDuwvoC00p+58Xg=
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

Mikhail Kshevetskiy (6):
  spi: spi-mem: add spi-mem caps support
  spi: spi-mem: sync code and behavior with linux
  spi: cadence-qspi: Prevent SPI NAND continuous reads
  mtd: spinand: sync core code with linux-7.4-rc6 release
  mtd: spinand: update flash drivers to match linux-7.4-rc6 release
  mtd: spinand: switch flash to SSDR mode just before OS start

Miquel Raynal (3):
  spi: spi-mem: Transform the read operation template
  spi: spi-mem: Create a secondary read operation
  spi: spi-mem: Add a no_cs_assertion capability

 drivers/mtd/nand/spi/Makefile     |   5 +-
 drivers/mtd/nand/spi/core.c       | 549 +++++++++++++++++++++++++----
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
 23 files changed, 2072 insertions(+), 303 deletions(-)
 create mode 100644 drivers/mtd/nand/spi/dosilicon.c
 create mode 100644 drivers/mtd/nand/spi/heyangtek.c
 create mode 100644 drivers/mtd/nand/spi/issi.c

-- 
2.53.0

