Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0867606A320
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 00:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n+9DnmU2;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=WU5Pqkjk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B177140F60;
	Thu, 17 Dec 2026 00:19:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ma8Z6Wao559B; Thu, 17 Dec 2026 00:19:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BD2CA40FD4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797466750;
	b=ZxzFmP5TlpZxBB4CUG7Gb876CHv5YGRLsBVhQJW2CdExALujabxIQcmFcZoMvMJFb862
	 AjMswSEfIE8+tWxBODLVO9wWYqHnZKOYT93YzGn0raKvP72MB1zqq5CcSpZi3nlvbSnMH
	 exVsRzMOSV4+4VfW/QVyv4W8NETMBU/gTOiHlT+PesOLelF5WXpwj+EwVxE1oxNn2ci49
	 Z/9HyT3HP19zSVosPyriaWATvhLTLZGGx9KUbYRwSDF8uikkz6m7GNXGr9sXBQ2hhEifG
	 ZpQp98DpLZoqGDw1pwxvJ0p63QqkX2nE6dWcWIX76lYIZ4FW5Fd4DCHU66X23FssF9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466750;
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
	bh=pK5aVgfpG6XXq+/PJ5GFPWmHg/kz91tfUVvI6gTmzSg=;
	b=A9fGbhZLu49QpH9ToYYDCwz8nF0XMhRHf4JBVIfxm28jGuaixxwBbSjYhynTDYnb5Uvb
	 QQqALB7D96ga6OBBFpfP4wM/rmnL7fIgjURs45dANlDuqmOvy0/pFXC4DLsoAcb1eMqyG
	 82P0LMxzteRySYaL0qwzilE3d11F7LHOEslOIpLdqy8YfYEZ2FF/WZAlbu+hQyaQs/vfB
	 nbRjhZZeQcM5WAwhqAFOiTKI6Oao+ZkZn/XRcojMkeiANo0nOsXoGfmY/rXz8UhS7h6Dg
	 NwMgwjza9tNoCqoDez3rPb/TbH+MwWz/YICeZeWN2Cq/b8Z5XLbcCMdA1BVKGtTm4VQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797466750;
	bh=pK5aVgfpG6XXq+/PJ5GFPWmHg/kz91tfUVvI6gTmzSg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n+9DnmU22PvRfGDoR61YvgjdBw6pAjTVJgG8VUcW2XpdtamqfY2ABfzPGVmN4WUcJ
	 1tM5ZtaMMYpPWL4pFPF8V9IM9kk09T31CrFEhg3BJuQMqXDrlbkpa5cPNvCixUeOlk
	 ZCB0Ou4xOAxRX34EiRXmNaFSPphIlNoKjfDFSt2Q5/AtM6w75NHHAHtKQRWo00zBmr
	 S65T+bP0kSvE0SIfzfULXkOPj5ewSeanJj0DcJ1maeprKE+KEB1Ia+o/CMUHPnv9cV
	 q0Ja4S1DPae49jQegQJ4adu59+XFQs6zzCUjpmYxokPb0GP1TkV9qMrPalML1ffwNS
	 HzN4VJnqYEYGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BD2CA40FD4;
	Thu, 17 Dec 2026 00:19:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 281AA1836
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:49:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0E2E0606A8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:49:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ir4yZeC226bE for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 23:49:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0BF9260671
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=WU5Pqkjk
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0BF9260671
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:49:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pK5aVgfpG6XXq+/PJ5GFPWmHg/kz91tfUVvI6gTmzSg=;
 b=WU5Pqkjkaf162gXxJhpO80nVuxiBbYdlkdpVCKxDrGVwYrs5fuX5YqNXQi8lAqMvaGq6xJh/jpBGmf32P8CxrnGSvTdjf7K3grZn8yDCSlH+uvzKxqbLdiZT6lUxbydVhyn0mHmIA4O5/hydvVe+bZ9gc9gWGycIcVcyFUyuRI32mk9tkqpob8NePg2Un5R7ms8+tDDqMfs2gqe+fefLY+HEy22WQnR3smjwtozqkhWQo3cWvhRjlVVvS+2Dl/vnSqhIKtcCecAF3vQiYAUeaN2YUEm9h51GQslhaxwTt1Tkd78Kp3ZH/WfeZ1ZDaVL8yZ2hIMwowHGqW55awvgkbA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by MRWPR08MB11758.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 23:49:01 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 23:49:01 +0000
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
Subject: [PATCH v6 4/9] spi: spi-mem: Add a no_cs_assertion capability
Date: Thu, 17 Dec 2026 02:47:37 +0300
Message-ID: <20261216234742.3987624-5-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|MRWPR08MB11758:EE_
X-MS-PublicTrafficType: Email
client-request-id: eacbec9e-6ec5-4874-afc9-a8c589303a1f
request-id: 5f48bf2e-2600-45c5-20fa-08df5bcf28e6
X-MS-Office365-Filtering-Correlation-Id: 5f48bf2e-2600-45c5-20fa-08df5bcf28e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|52116014|1800799024|376014|366016|23010399003|22082099003|38350700014|18002099003|921020|10067099003|261009223027099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|6133799003|5023799004|11063799006|261021121427099003;
X-Microsoft-Antispam-Message-Info: 21RCayKKE5KFAg+SaCf+ovbKesAHD/qY+ilCayefA+eDrl32CXTdyXJlVixYn3YVq0WqANtVWpmry5xseZy12Fcwxb1iRWYM9ihuNNyzAGvFB+uz3fVJ/fRJ9daT/78pK/vFpdaFGgIb17GzNY3Gd855IJJbkYUXjVv2kMaTtR6hIYPicw55dDcB3c+zyuZnIm9FnJwwnBLoTozHbPCxqu0gMpEGaQYFuEEe7uoV9lVjWK3Nhp8C3E8dJewZMnN4yzifyLUGUb4HVkoyEWYpIKDm/JfBO/HroC+Iaj1uVl28BKiamBMNSY+x5KnSlgFkGlk37Dsmy7xoeftGovO8P0q/ZMAh9/qzmwGvxMoIjxEqv6yMBBl1csbyeheQ3sIB7VrSvONE6pC8M4VTbBjkJrJGN4x4w1hM3joloi3cGOYgb9pXaX/8H68lnq0s+NBiDfKbdubURoqZGUVfeRFUrSBhVWb0bb9nB0gcFgePnMdqzIpRrkQau3cJFG99NjLeH8nXU0ITL8qCzN0SRCeZ81+m3jN+GKSfUuLt55QEHrElmkSIoDItb4gGJVwuUwFgqCFrazq4LznE00LU3ucPwJbmfOVFE5ySSnSwRoybkQ8px3srL8GM+86S4xbiywWy7HrzZY7soVDy6u0XjdQAedxepUhwV2MyRcmNoUCQvQw5q2LOsVJAV3mJlxNOXGdVJotNs6yoNRUk0QJ01C3qRZfPv0UXEM+52Nl1/giof0P6wxzIejKV5Dx6C75Zfh/C
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(52116014)(1800799024)(376014)(366016)(23010399003)(22082099003)(38350700014)(18002099003)(921020)(10067099003)(261009223027099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(6133799003)(5023799004)(11063799006)(261021121427099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9jB4kZmUGlsd3OWaa/1/uPEPYFc2LoLHgSOaUwZfd/9qfEP0yQSbttHyn9/a?=
 =?us-ascii?Q?5GTkoK5nm9CZWek3JMgR7Ywbcr5eZB5TaLBexgnlHcfBC74yVdp0L6rJsyfb?=
 =?us-ascii?Q?+8cUjt1fYpA1mfU8dEmYQHchA1c0bp4avn5ZOQc61fKzxnizeszifatFT22L?=
 =?us-ascii?Q?vUoufE0Bw0QQaju1F+FskQJKXoZ0yh7Sm3PXF/oKakk+uTKQSpIKxKMpdrT7?=
 =?us-ascii?Q?bYy8658SP1+3wuZRC93v4avtjXBTSznZ1gGavEI/gjvBt98ZWAlPK1qcen8q?=
 =?us-ascii?Q?apI41qPNDKV+EIFaO/TA1NBDxktm5d9dxtBkGrpdmga7UsD8WkhmhjE0dK4y?=
 =?us-ascii?Q?hkIfJa8lA7in1O9re5KJlwIyPOVlRdsWhsmqRtjvIcrWJIKn+MMbRZ5VyASA?=
 =?us-ascii?Q?eAn2FYQQMRxTk877dtIf0bqiSQ4qPa9SHy/mez7rrGzJVKCXEFK5WGoO631o?=
 =?us-ascii?Q?h9EDixshczQbKTisgVvCFxFGR9oGEQKRpbPjqm911DVTSs70AYsnK3q14qUp?=
 =?us-ascii?Q?LmEQviKg4fBrRzTRAE4KRFu4udK01PfktBDS0fscDn/LkbQq5pwQqPj8oWlf?=
 =?us-ascii?Q?kNPYORMoIFM+C0sOt5nZdWvwkqKW2cr760YYXZ8J2pL8Wgm6uC7Me2TMVlp7?=
 =?us-ascii?Q?mMx/8P3WHNRAuiXy/VaXYa7PrAmVsIcw9T/I2NFbKNs2pgmsTMFEmSMI3oU+?=
 =?us-ascii?Q?6BNZZNkZk0RAPbY6eMKazCjGqnziNrOjwZbQo54sZ8Ik4Hnr0D6MzNjWkIX/?=
 =?us-ascii?Q?4QMsu6LbpCnaeK3DR5/v6Bspp+L+gBLFa4BPm/xdj8yDd2622Sd0NifD0Zwi?=
 =?us-ascii?Q?sHmnf+G1CL319pABcm3RwEMJquOZVv+LyAIp3kgAY4ci4ewN3Suy8X7VS6Zl?=
 =?us-ascii?Q?r1P140mLKuRxZ8nowzQ/nk+f0+y6AD0L/SdX0hly5cBgJyqWfJLnqufyExpG?=
 =?us-ascii?Q?LYTobLK2mZhDu2ByCS30YXhtZUfRuCWpA2DTUbJkz4pd/k+/jJY86B9Az81T?=
 =?us-ascii?Q?CXRaVUUZvWdezvq+vtRZQlePnOZGKRJhJ0YjOepqoDfMU3IMtngb6ozNoFAk?=
 =?us-ascii?Q?2CltGC6BJA+wZK0wckywrDiivWw5htAVPDQdBZ1/GMWXgK/VTKSlebTB12IX?=
 =?us-ascii?Q?r7stdSjN+F4HcIlP/Nfjvi3fx8PuBz6aqBWgJl5wK9RXN2FUlkPpWFpGeV5D?=
 =?us-ascii?Q?76+ndt3khcyQLyAutp6HxZZe3Exev8E8pqjOsPmW7olpfb6jGaztX12df9WC?=
 =?us-ascii?Q?/nIQILPj0G/zLuhd1wFOWxDiSgf13C3GjXMTIoM/UO3xcD/Q+/8KV01L0h+W?=
 =?us-ascii?Q?cxwKAxx9423s2IlKyyTcA1ITOHDexntZLP7+qPh2JEJ7hs/Eyas6CWOUBKTE?=
 =?us-ascii?Q?gW1Tp/OCR/Zt6nh10PZvXlO7fLcBWstge3/FW6IdroTj+TTgwopPs3ISse2H?=
 =?us-ascii?Q?h7U3lFEZZNf7lSX/fHvUkxro+Va9U4ePRbN27M4Vl2x9gQOoeXBGn4BczgSJ?=
 =?us-ascii?Q?iDhkvA0TmQYZ/dobSZ+rqOXCkuRrokKwG1VWba3/eg+U1B0xiv+ITBHtm/Bb?=
 =?us-ascii?Q?uDC1DTRgNVSq/MvhgGL/vBauzy31v0pHtr9hoiqL58/9pn+lz2awYklazoZQ?=
 =?us-ascii?Q?k+hUx4Yd6ysOF+5zATD/EVs59rCMQJdp4GJth9GKbzF3VYYd8Wn0pab89msd?=
 =?us-ascii?Q?fNa45vZTuParDyYiRaxxwCTejHrftCxjsuvVxfFQNeIqY75UBdbPzQyX7P+D?=
 =?us-ascii?Q?F4t5Ddk8eIG9AJTrYRJR+LvHzQq7kzo=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f48bf2e-2600-45c5-20fa-08df5bcf28e6
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:49:01.3459 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IYav8b3xjYX1hsKum33eAnBbIHEmWqSqcwMgzgtrbMmUQSCvyGrALbEnsEBwmZ4SqPZxabv+TxUxhZqTPnbTB6OI7Um88OAzAZjJPymeN0Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR08MB11758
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
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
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

