Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CE1606A6A5
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 06:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NpJbMm2h;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NbnieFgR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 44FCE4057B;
	Mon, 30 Nov 2026 06:33:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F8BWhM8fvUVN; Mon, 30 Nov 2026 06:33:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 56A834056C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796020407;
	b=c7x+XYMeaKN5VsBpFAIN5sgdPvmMuvfVD45o50RLZv6/E0NijQlY+Ixmpy4trAaqWRv5
	 mLAzEAOFeS/X2TUzdm0HeiCkfsgDkXiTKM+Ry2awTo+iROVcx4VK+f0T11Wk0F1wEljTx
	 pEpUsAC3j/ZmSXjEhlee21KknvQGckTBkZfnZzWcnXqSitApF8hAWFnkZMyzkSU4Kby6V
	 bqvtZWfd6rXhfEO4hP1jui6YA5fzYtsWq2vAK8MOPM6q+hEpHl/X9VksFIzkv/q4MuZLP
	 lasqijCzEfI420eliMpjN7OpxF3PMxzaJaxamGN7QXRyS2xppLbMI8+MowNiVnY74hA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796020407;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BHiWNcgmS++M8Qt2B4imUosWdXseYwZvIxAf2t/HhKU=;
	b=CRfB1NE4KBDMc2756xq0fZbgtJIOhSWtiTzpmyPdDDd+Xi6I0xC42p3L3r+t83k1Q4IO
	 a2XWtL1yMKi899WmgJ0fPOLTlzAWtESWNMwHlllfS2TYRC/eY/N0f/w3rnPQ3fUPWwHHk
	 txzUUqKFqzeIW58U2on5a9orKiHQsm8ndp2KgQCbQm+r9j+zCcKH71/usM2bQl1PcMq61
	 qXmsnYd7xy50a6fodWCQdtf25TpJqCKgjkvcPyNfkLRWM9GmueBKjiVr3ojz5XQSmy636
	 Kh4hrfa3Llnt4ZlrIfQH0uOCmlIKj8SIzWQi3/VBc/lLHocWNXnq51sfZ5ESx2gWh6g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NbnieFgR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796020407;
	bh=BHiWNcgmS++M8Qt2B4imUosWdXseYwZvIxAf2t/HhKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NpJbMm2hASOZQfgO79RV5h9Vq11tf7oba7Q5MO7Pe3d3z2ZogFOD1YPt6l+ihvM9E
	 Y9wq8uuG5GOfUqObYFo0v2d/XGKA/5M+lb5mt8WpDAg6juyEZKA8VDWjokdvtLMqgl
	 qtHw66LZ6luGNmr06f+YEeQNvtwXI151IzrR5uo9lnMLFUwScJA7K9qlHn+JUEVgIO
	 JWM8os7fOMJrvLhrt5ok1ixapEm3PUYhwg1AtGgpbMbDDHFPnmHYBBFrqWLG7wan0L
	 2fRvH7BdNGS2p9x/gmbUpFLuNfHsQoiTab3yGmbXDWO3WtL+8bp5rwLWBDkC5v2vzS
	 DIy9PM1flo9RA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 56A834056C;
	Mon, 30 Nov 2026 06:33:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E57712BD
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:33:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D70214056C
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:33:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lx3Vtq2saO0c for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:33:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8AB944056B
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NbnieFgR
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8AB944056B
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BHiWNcgmS++M8Qt2B4imUosWdXseYwZvIxAf2t/HhKU=;
 b=NbnieFgRj1daXbpIypye0a2rBx8Gsiavq0PeCHnD0phb+8cCGbW9ymC1QihkWgnUImeu9VWJiM1xp6omP4hb5aNmCc144u+qEl3ZX+2eeyruAQNmzkpFMO1IijxgabNZ+f/cHyqjWyETTLswT1DbUuHI+W68qbadQmrOXCswazWq3SGch2DQ6lpcP2qY+1jBekHFxw414Yd4aQJ2aNOhJvhNMu1/39o7xxowlpcY1ZbZ4yLtZCNCeAJKlVdOLhlOaE62ZMOSV9KogKoZUwODs82+ip/ATZ5b13vss7uI0S7WKvnz4Mn2GXDZCqovHi2F60XiJDlsi8BqUAYCmEFuNA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by PAWPR04MB9960.eurprd04.prod.outlook.com (2603:10a6:102:38b::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 06:33:18 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:33:18 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 u-boot@lists.u-boot-project.org,
 Guillaume La Roque <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Petr Hodina <petr.hodina@protonmail.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>,
 Mingtian Li <limingtian@email.szu.edu.cn>,
 Mateusz Furdyna <mateusz.furdyna@nokia.com>,
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>,
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>,
 Julien Masson <jmasson@baylibre.com>
Subject: Re: [PATCH v2 00/11] net: lwip: serve Fastboot over UDP and TCP
Date: Mon, 30 Nov 2026 14:30:08 +0800
Message-ID: <20261130063009.110517-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261128-submit-lwip-fastboot-v1-v2-0-2cac7858b38f@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR02CA0014.apcprd02.prod.outlook.com
 (2603:1096:4:295::6) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|PAWPR04MB9960:EE_
X-MS-Office365-Filtering-Correlation-Id: e539114b-6b93-4c70-a3b6-08df4eabd244
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|19092799006|366016|376014|7416014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261021135927099003|261022115727099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: RSlNMA/51rCXUHsAwOpsTjgaQQRuzhkU2QtwYxs1T1TMQJSwo6tozg4DDJyYA8lx3J1zZAZf8HmciRcQXxjq+2gz1bH5nq8L8ysH3U97c2AvA01NnYI36j3Md7TXAFO9xAhqoEwfnxeSF19zWJHVG2IIGuG1rnDXEvnH2Kmy2WhS24t90Eff4bZdtP2+wKaNOXFYVN7BvZ2tPl5U/misoFLKnsemmT7QgZUhpDoz9X8DOLXSXMRbw7qZvadf//Rj8BIy6/kQIV1BQxD77l02KgTfXLKI75iJYa5dpJBvRYaCRE6Nra5inXmAfM9ohEwOgp6sziMqH7HfPbdjlGgZNswnB473BTxKEPzhro1B9RESlP1AOhHcUhpwOkOwCaj2KF6nWnE8gwl6c3cFZDzg/uJo2RJ0Qr7VDNO60n/e7924QTZuxtbTr5c7DYFa7mlvzuMvzrOQxW8fvWHbFXQoBuMxuaxbzOvdSAHNHVctMrdvqN5b/zN1DRnhnXi+MrO6NqujXjqDIBHmXy5BQBiZAsyLQrQEmcdDhpj1SFn4+N8TuuOv93rO74b3tPrygBi6LQE0n3sWjAV6mzT272PTw390mD2GI/OV0NMQFOeYFnZJx5LAEEc7hKJEdRqerGHR
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM8PR04MB7874.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(19092799006)(366016)(376014)(7416014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022115727099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WMzWpxmVTnwwEOcnDseKBSAI/7Kgwcva7CnnByza+po9A/1OUXK5helK6C3B?=
 =?us-ascii?Q?icEZ/eBivjYwb5ypCgbRn49Sc674VEzzSupL2PpMJpTHtbILmlxnN9+WElG7?=
 =?us-ascii?Q?ESL94W9hGT4U+QsGYoeJJ4S9USmo2EbGCNq5FMF0ND5taoZmfSsyW25pFtn8?=
 =?us-ascii?Q?ZbG0pfgQPQo9K7nU6FedpRIlpaUoV9t11zRVLQghgkhs28S5u1f3m6HQFFFH?=
 =?us-ascii?Q?U7PrS0pco06m1lQE0t0FXUBXGtyXvbYZu+EqOJv7QE281uGPZTa7Txe/tNz/?=
 =?us-ascii?Q?hYdVlo0ONbz9CEG6aPGRMZgKw0MddcPqroHFrOPUVAM9j8W53QDSNN1rVvk7?=
 =?us-ascii?Q?tyLBLZxOYue0ujwitIB9kUyY+WaunxEaOsUSDCzowc6d+irsA6A99z3vLf8c?=
 =?us-ascii?Q?GOAh+gkgSBc9MZjdIAiEefSDyTeCJZr1mkTHXZaXAZwutAQQq2KfUZYvGSHS?=
 =?us-ascii?Q?+RhDYsVgusPW9idUvbc4Su4b875oT1Zo+8RhnQnxS8o4aoXt4+9jfMGvJGIN?=
 =?us-ascii?Q?eX5ckPAbyHiZR4V2/VVIjOVl6ub2Sxer/Qzskjwq0lGixbNrvg9TYWMXF/87?=
 =?us-ascii?Q?l5e4/Lwa0Tav/cGVLdoMCDrAvwBtUisK7uynTapB2Z7m4OGi4cYWNGc5kKRw?=
 =?us-ascii?Q?M6vVqnclU8yqNkXE+Fon8Naq6yPiRU8CHN34E+Zriq0qOi35l+z5YAp6PpSe?=
 =?us-ascii?Q?ozSjxLKmUry9WVUsie4huOngySu7O5VplJMcaAVbQWqKOKzrS4Gtf5wVAm8g?=
 =?us-ascii?Q?jXWCujuPR/spwrpqYNdh2uXIXYJsbBUy9Tj33m3pgzyl7zsPxVP5nkD8F/Qq?=
 =?us-ascii?Q?O6BvJefi4Rx0cO9jgKQBKO25YlHvOkr/ChUpPBE0x5vDF2YzdDx+LqFiu9Qb?=
 =?us-ascii?Q?HK5BY0+uiqBY3xBzqai/jN1keQruoKMSLSFh3QvpJtULpIQvSJ7Bc/EUWmVk?=
 =?us-ascii?Q?nt/ba5eK1WcCYfx2kyZpIuEHuCw0SzGwV2crXNzgGIwWzl0CzAO0vynzPotJ?=
 =?us-ascii?Q?xBGE2m1EBprYskMZkifzGtMvs1Zezc7aPT8FDDU/o3HL20EigGgy6U9JCICO?=
 =?us-ascii?Q?QD8F5CTHuaGGQkZSFuEsn0bHgGMK5k6CGEbO+GDS70wcQiA41MIC3d8eDl6A?=
 =?us-ascii?Q?9jgLJlVGrS3Q054FDfcM/M8iYbECmZvWvOrKkhMFI9XjdYlt+a0+8f2V6qv4?=
 =?us-ascii?Q?zChBT7MXXrpO8iIiGUQVyCqfAaYU9OmE1XEHMv7gxaHOpyMvk918xODtkUvj?=
 =?us-ascii?Q?6sQj2PG3ORpVQ5zdn2rVjtIIEr3GdiKg9NQIfHIT7G7wYpJcfSo0iMFqRsrS?=
 =?us-ascii?Q?a66uHXw7FAkIuN9hYtwiDJsJFXwZYEvtCcrxmHMKESPlRwc5yXADjT9IR70J?=
 =?us-ascii?Q?jI58BNtb+ZsolLXCcztE2d+Wnby8Efelazyo+NN0zj7XKyg+uzCO2cXXCHQW?=
 =?us-ascii?Q?ltYyXTrT3Crjt7owoFF0cMSV/RMP9/Y8Z37r2YC6MOp9M5mozzsCUD6mdwFn?=
 =?us-ascii?Q?xSJUh0y3IFuesHs+WXLPTC30YXDJadnsLWwmGJ3OxM6TRIhFDFX295ygWMY5?=
 =?us-ascii?Q?CX+ONYnj6ndsiZlrTpUU8GxoOhVSsFqsqvZvEfXNxtP0CrOkmsCv+55m1sWz?=
 =?us-ascii?Q?0iLvbVJmtl9HdyPoUDoWh23zMCGWBFRS7AGyzXEJgg7lAEnlRCMVjlLlS+0J?=
 =?us-ascii?Q?AgttljYB3hWSJPD/VU0y1bBiHFdWM/1pND86EUCx+eqWQER23Ar7Kelt2it0?=
 =?us-ascii?Q?+BwF4aHnEKppbWUbbjRKaHc6FhOWfARaZ2bykHVWpKATvWlpKnvr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e539114b-6b93-4c70-a3b6-08df4eabd244
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:33:18.5508 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oFLJBiNVkqp5Y4oc3Z8wB4rsDWNEQMK1BzrBqZ3xWA2Ky/Xz8iuoequiom2r2IwmG8B68o+cvFpEB2AQsypg8KAWADWWS3iIQf+LqDyIJ1bVGDmQckPd1U+vAzalClI2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9960
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 23:54:31 -0700 James Hilliard <james.hilliard1@gmail.com> wrote:

> Allow hosts to use Fastboot over Ethernet on U-Boot builds that use
> lwIP. The UDP server shares the legacy protocol handler so both stacks
> negotiate a session and give the host one response per sequenced request.
> The TCP server handles length-prefixed frames across segment boundaries.

Nice!

How could we test this? Do we need some changes in Host side?

Thanks
Peng

> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
> Changes in v2:
> - Extract the UDP handler without changing legacy behavior, then fix Query
>   retries, Init negotiation and sequenced reads in separate patches.
> - Invalidate an interrupted download so a new session cannot boot or
>   flash a partial image. Preserve board boot commands that do not need
>   a download.
> - Keep the UDP sequence available for an Init retried after a running
>   command. Preserve Error replies to unknown packet IDs.
> - Wire each transport into the fastboot command in the patch that adds
>   it, document the transport interfaces and share the TCP port definition.
> - Start IPv6 when each lwIP listener opens, without delaying IPv4.
> - Add sandbox tests for UDP retransmission, TCP framing and listener
>   startup.
> - Link to v1: https://patch.msgid.link/20261123-submit-lwip-fastboot-v1-v1-0-34c1eff8b1f0@gmail.com
> 
> ---
> James Hilliard (11):
>       net: fastboot: separate the UDP protocol from the network stack
>       net: fastboot: pass complete UDP packets to transport
>       net: fastboot: preserve UDP reply cache across Query
>       fastboot: reject boot and flash after an interrupted download
>       net: fastboot: negotiate the UDP packet size on Init
>       net: fastboot: reply once per sequenced UDP request
>       test: dm: exercise Fastboot UDP sequencing and retries
>       net: lwip: let UDP senders avoid neighbor queues
>       net: lwip: add UDP Fastboot server
>       net: lwip: add TCP Fastboot server
>       test: dm: exercise Fastboot TCP framing and lwIP listener startup
> 
>  MAINTAINERS                           |   6 +
>  cmd/fastboot.c                        |  16 +-
>  drivers/fastboot/Kconfig              |   8 +-
>  drivers/fastboot/fb_command.c         |  72 ++++---
>  drivers/fastboot/fb_common.c          |   1 +
>  include/fastboot.h                    |  26 +++
>  include/net/fastboot_tcp.h            |  12 +-
>  include/net/fastboot_udp.h            |  49 ++++-
>  lib/lwip/lwip/src/core/ipv4/etharp.c  |   4 +
>  lib/lwip/lwip/src/core/ipv6/nd6.c     |   4 +
>  lib/lwip/lwip/src/core/udp.c          |   3 +
>  lib/lwip/lwip/src/include/lwip/pbuf.h |   2 +
>  net/Makefile                          |   1 +
>  net/fastboot-udp-common.c             | 329 ++++++++++++++++++++++++++++
>  net/fastboot_tcp.c                    |   2 -
>  net/fastboot_udp.c                    | 303 +++-----------------------
>  net/lwip/Makefile                     |   2 +
>  net/lwip/fastboot-lwip.h              |  21 ++
>  net/lwip/fastboot_tcp.c               | 370 ++++++++++++++++++++++++++++++++
>  net/lwip/fastboot_udp.c               | 120 +++++++++++
>  net/net.c                             |   3 +
>  test/dm/Makefile                      |   4 +
>  test/dm/fastboot.c                    |  68 ++++++
>  test/dm/fastboot_tcp.c                | 180 ++++++++++++++++
>  test/dm/fastboot_udp.c                | 388 ++++++++++++++++++++++++++++++++++
>  test/dm/lwip_ipv6.c                   | 128 +++++++++++
>  26 files changed, 1812 insertions(+), 310 deletions(-)
> ---
> base-commit: d778970a189b977c14f93961d7009f404d895b5b
> base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-net.git for-next
> change-id: 20261123-submit-lwip-fastboot-v1-17d16b7bb919
> 
> Best regards,
> --  
> James Hilliard <james.hilliard1@gmail.com>

Sent using hkml (https://github.com/sjp38/hackermail)
