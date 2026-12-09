Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E1C606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 22:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=U03CLMaf;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=plOtSrDE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF52F60A5B;
	Wed,  9 Dec 2026 22:10:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GVU6QiM3pgD2; Wed,  9 Dec 2026 22:10:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2185260AF5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796854205;
	b=DSSvz973DWW5JZbnqtsYLjN5wZHHkr4GMlKUqyyp68rh6bsIOqaERKsVQw9a/zUPWaEs
	 uDuItIVeXFsiDyfLUntO+koo675GojdQx9V1XswQ3P1W9K7jjI6phQo6xI0u7cz12/972
	 BLnntpjNsjoCGolJIbq9sqeAg+62e9jFuFy5LPhQM5C1egjMir4TiaSBi+iSrWNvfqVNK
	 BDFG0n8/s9gkpusnyJTh9lj1lKPZEHaDe5yj/fMTvH0rByRFYexGOXlxqUUSIJqJy6I24
	 pwJHbkRwd+U3Vx52aDap0a6HrZF1Wc+K0gDM2Ab5Y3ttTuXEWCVkHU75m8Fg8H1roGA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796854205;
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
	b=J94Q95xZOJpam/vJfV6JU270D9hOGFJHRTQiIkjptuRfY0gg+CX/mRyUrEDMTW2Szh5L
	 CwXl8EQLLytGl4vYDZEYY7goARmpWUsD1VZvQFPclaMba33MKHYH9b3liG9UKh2oKq0j0
	 maQBaQKGQH6wnXn5NkdLCozb3U9aX2eY8PyTj+59RLbIlpW2ottBm1qSA0V2V4vlZJrGA
	 HyBBi9E7dc4mQfmW+xDaVScm4/rcoKor/XO396urCJMnmxmjmk6akL6ZUYEkb4LiWlHe9
	 GzlDjM7Pygyg0YcsbomFRoW6oQbM4g455CfkwnrMGr88dXeiAxxH3qEyKIrcS4ZeO+w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=iopsys.eu;
	dkim=pass header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=plOtSrDE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796854205;
	bh=S4CtGi7u6VoNkPvQUr9seU/jbbqUGmOuDUbwaiIYb8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=U03CLMafi60/yCKrDXQ2laN7fNM0/DbObW8oLDzcbSNz+NuMFDljhisiwLILCMBJJ
	 O/aKfW/6QLpCb9ALl0Rcb7p5mxJ8vykKn1QVuhyvXyJg60ModAAjQA0CiENyiNLs5m
	 uAzWcQK5xpWZBysc6yYq+DFvPlQ/nU1AwEmgbAPxzyuFQvcrymWaoQTaf3/jqp6W7k
	 wl0BO0bY2wAcFGhQL3GxyH8wUn1l3cxhqonIAEu4I4t2Ns1pWEiIrKeVVmJVJXmApd
	 2dRM1nq+S8UbnZrDCTKIvj4GZ+rAsx0mfYG9UnuLP2u8uK0k1LYGRzZJlhZix+q+TC
	 DrQ0FESgipatg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2185260AF5;
	Wed,  9 Dec 2026 22:10:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 04229317
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:12:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 01F7660685
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:12:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bPj9tlDwGy1v for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 21:12:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 699FC6065A
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=plOtSrDE
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 699FC6065A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S4CtGi7u6VoNkPvQUr9seU/jbbqUGmOuDUbwaiIYb8s=;
 b=plOtSrDEHaXtxAssHT0RX2acz7n1a112LdbclEtcvA0udnb/Ym/lH7d/JE72dKAAhDZPhAaW8ah5C24Ry/aAHCrFPhK4+mjIot/187IgYBBaFYwGVUe2CTvizVGFAJJhbcSi/6qVPLHByWnRulq54jXqXjSsjCuJRchQXpcCh3JE+qAF7gwzhcYCVXiRKKq1Pt9z8d/vYW7Ne0HUML0f3IT52PZjjgTVTs/EddIT50ut2sZCbmUFEUhXtIJykLBZIiZX087PXB+QADLHTZk2lH3Nx16E1+nR9YKT5sSrXxGKPhzTwe0tYnN2Vn0Hr+oB9iTt0XSw9wA4d7oXxINjLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by AS8PR08MB6438.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 21:12:47 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:12:47 +0000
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
Subject: [PATCH v4 3/9] spi: spi-mem: Transform the read operation template
Date: Thu, 10 Dec 2026 00:12:16 +0300
Message-ID: <20261209211222.3871071-4-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|AS8PR08MB6438:EE_
X-MS-PublicTrafficType: Email
client-request-id: 13c8ebce-e765-4c92-bce0-b2683b33fd5e
request-id: 39037aea-8342-4070-7044-08df56392c6b
X-MS-Office365-Filtering-Correlation-Id: 39037aea-8342-4070-7044-08df56392c6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|23010399003|366016|52116014|1800799024|11063799006|261009221227099003|261021123027099003|261021130227099003|261009223027099003|261021133027099003|261021135927099003|261021121427099003|3023799007|18002099003|921020|22082099003|56012099006|261102130727099003|261102123227099003|261026135527099003|261022105027099003|261026130827099003|261022113327099003|261022115727099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: lUDuigUqe3R1coxbLY+T/B1pR5r4yNhJPRcxKBk4sqvh1TzTwcaAQFj9W5nYCy7Q1CTXKvefOmh7qQdatiC44QB9pSZO5XtedvnK7h8zNz1tpiV0Go+OprNAhpFwHxvxCHsPhd1O1FgPWTO1OEPSf06pQYxBDKx8rxnMQ93fw7S4mS3ZFbR54DxoVcqlsF+j9obwe8Ob/5wvKSviYg3AF5GoK+zVUEbd/E5aLgM8vCIUWUIXrdLR9gJxr2DnBDchzdt8ce9iO9AX/eP1B7p2GLy5yt4fbKxX/ZAHExmRys0XPFXHh+zynvznNhWDVGxVrEFyD6ES+TIZZB5XwddsmZvxtmdaKujqX34ULqGs9FZD2I6Hi5sHKpjEu5J3BBQr6wTksqXgJrFPeawcUS1m74R8ueFlr2Mw9INmCk77g40ivnT/0Rf6LSLtkwGTy6skmuDH04vumYae3ZnNK5y+Ow37dk7+Msv6zWdL54pr3BY3s/EUwi1XaHdUzvPtPzqKa6rrCk+C3uN/DP6tnTQ9Vw35Wdf4ZVE2IsgmCI0m3MiaDNND+Qbg6VwUrpi4/jGU3zyd2xi6JxaYJzmP/6XUIc/MIzZ+sCg4HXsn10L2dkXgRSzttVTMY7AlXuAol6YlezoKHjnrZdI21v8Hl+B3KY5EDHZwpEqQj8ymdtBYNiHIFyaijrzUjmrbEpX/H5bhLKYbVSQs1C93eCgArmDTpTrfzd+gbZYWMKBO8gKBWeY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(23010399003)(366016)(52116014)(1800799024)(11063799006)(261009221227099003)(261021123027099003)(261021130227099003)(261009223027099003)(261021133027099003)(261021135927099003)(261021121427099003)(3023799007)(18002099003)(921020)(22082099003)(56012099006)(261102130727099003)(261102123227099003)(261026135527099003)(261022105027099003)(261026130827099003)(261022113327099003)(261022115727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?i7RsEBRihfsn1PCPle2+QikjWsfE4opD4KWmAPKwxov8lq7RtYdOaQfZ/hDY?=
 =?us-ascii?Q?PxjOrTMfHHpaUsNLvGjr44OfzUrxHrO6e/zDkrvSDdLIA4KUF/YcDOLbMOE+?=
 =?us-ascii?Q?9Uf0piJNF46MxjpcHDrGHUzj6X/kn5Y1T+rn+N8Dd7lE5oVMNh1LUhnf54bd?=
 =?us-ascii?Q?SNFgeT7T4WAxK0YJ3jXDlRykXtGlJc3YnbXKrIFevhUgIiLfC2h/a8VMknpt?=
 =?us-ascii?Q?/n/yJacIdkFpNUOF0roG9tK9P3BZv2U1RZgLTDJ0/IRUrGYo0qWMMIkJ8ZTV?=
 =?us-ascii?Q?eul0IzBTAmUOJ0O19dks7vzQuaERmfdKhhmO5sQCDvK0xrdOcTyHGdLcDMGi?=
 =?us-ascii?Q?tT0BRcLIcTlUOZmBsRRI7Bg4pUO8/3WojO4Lj3PxQiA+6Uo9edggnYxcoYc1?=
 =?us-ascii?Q?9n3fW3UuQrodKKoJ2cQSWp5zAT8PQyW3ADhGgxhACs80pUP0RQkGqeGwR96a?=
 =?us-ascii?Q?O7RU9EwY6fqPbai8qJ2/niVd3x+zicZ+Jj0LSjTNVDIfO4QdGMvjlWe+aNth?=
 =?us-ascii?Q?HEcoYiewQB9qOqKcjI7Tg1t5BqiNR1D8NNjWCKXfkNcS6PSyAqeynrREsT88?=
 =?us-ascii?Q?U1b+ctVjnYegqcrJmJR11vU5vVP5G5bDmD3QqyhyCUnGgcrLgYx3y1EXDf7B?=
 =?us-ascii?Q?7xJAQ3bzoZ+vbPebLh+sV6Md8F6P8qJdl7Ci0wMMJr9JB9hHaAkn2PMu1xAA?=
 =?us-ascii?Q?gLQhXA4cdjuK2MnRwmxcyMyY7Fu2BlXWAHN09NpLsyUVeLqvuq6nt/QJKc8R?=
 =?us-ascii?Q?TEjGsoYsoVb2IR6d6cLjBkzIxANOvhNWwCBBhv1rArYeIiP1Bx47NOaG1mHD?=
 =?us-ascii?Q?1NsgX7PVQ6qAlgQLZP47+TASEeeyCHsg82wzIq282iZYIerQam7Jmny0wD+l?=
 =?us-ascii?Q?FaSsv1ZGalS85oZBtbtB/maNystbsynqJ3H2xpXrL1VJfq65XdQLtX1ul8iZ?=
 =?us-ascii?Q?DhOlEoO442/Z9wUaNqDhb0G2eXXE+TaYrjpztT+oW3Ftk9qAA6oDmUb/zK32?=
 =?us-ascii?Q?knCk/cKs5qdQVaQ3oAizH2qg6qCZaocimvpeyu17GDN4YkUQdu6RZ7kFJ5nA?=
 =?us-ascii?Q?w62TctgW/OfZ5GBFjMC4Ld5YotJUCN40f6ehspt9bYWuAfk7xJopPoREYPFV?=
 =?us-ascii?Q?XYENaNDLvQmIuXkIob0C+BnIl7ri0qIIvi145rLMy53g8YYyXjyso6j2vQY3?=
 =?us-ascii?Q?EUf6H9kBOAvmwmw/CHwil2XPxH8/RHoe+0kY3DuC2/zqi2J+Z2P8oNI9dLoL?=
 =?us-ascii?Q?V8snzmZwfbJIC4yKKYqGe3zyMZ098/g/4l0tFcHb15UgNBtIcjQ52NL1PjLl?=
 =?us-ascii?Q?ybAsrBPyPwW+E41JqIy7q2/4YJUQ8/JESqurRgp8qXpqanCxcTLJZeLYnVJw?=
 =?us-ascii?Q?U+rw89wneVbXriDAbvNDB1+402mOlLZkdxTyGZjHFjUc3Je16SkOm7A9yNTW?=
 =?us-ascii?Q?GoqKcM1Ktyd619yHTlkoD01nwsKsuqAjE0TENa7mONPhhhNCI5RcI7n7KRsi?=
 =?us-ascii?Q?b0yhXRACRG0x5nxyzI73eIz560dgr8IrRwv48Vbbe6foID40LOqmkSHCfd3k?=
 =?us-ascii?Q?/K4J/OcqbnKKWFKDPo7Oj11mSaF4bjW8IuQL6rkphBSgGEqYfz1swOtDs2Ta?=
 =?us-ascii?Q?k5bpeDi40yOtaNspbiZV/OHqFSglYYmaRVngFbZ1ypsN1AtqDNy5ws81/k/g?=
 =?us-ascii?Q?Yc1w1t3Pbzp2HwgSj4dpgfCIro8utfUhsiJ7lDpQWup8BQMWpop49wcpZD8v?=
 =?us-ascii?Q?ZtZbino7ZG2zITsaaIUZUhZ5KhodHLw=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 39037aea-8342-4070-7044-08df56392c6b
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:12:47.1273 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NFE7IDwNfdoa4Y/zFm3VvzsSdjRPkNeVQ9f33bn90J9z9xBlQhgRU9X4w1PhtEu3bwrRCu0Dee3qAB1egNpwvgxf3ss8MvQzLMTmh8Rxi2U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB6438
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

