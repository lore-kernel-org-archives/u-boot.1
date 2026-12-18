Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 709B4606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 17:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OiINimPl;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TL7XU7px
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A0DE82354;
	Fri, 18 Dec 2026 17:50:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WMw6e-9aG2VW; Fri, 18 Dec 2026 17:50:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5B16A822C0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797616218;
	b=JrnSjcrRKUvQAnR6wflzTr5trHPWsgsHLUsHWIPxrKvOKo/J754WpeGVhcS51Yad01J5
	 UjY5rtRhTmzNv4XjO5pBV/6xNHilhVeGsb2rjStOI57QbUG8a6m936pRN9GAspa0Ftvhy
	 G50+7Uwu1sFWuQRqzXVsGmaHpbMYECuyvUh3gDoAeL054OAkutc+48HYqmb6xiS2yiDgI
	 W30KdwDjwkIKglNyDBEnKAzqh59UOb8nV4xCW4gTZgo9S7kWIO2KlumEZglS5qWdabPR0
	 hFupJaYupR4DymWpjrlIsGPj37gjbCYwKwgkFvZCzo6+fvJNSGUNhle/Jw4hvFou6Mw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797616218;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SyteEo6iytxw/PQLP/5XC+fuY4Ydt5hWX6lzexkVe5Y=;
	b=PBvmB+o+iAR/3dGAb80eWOsa+2keCJft8O8NRK2raBrbAOYd54QWPnmqXMJDLA9UR+lF
	 8mQDlpSwZjSWrO6zoGUBlQNLVvtSgPuWii76f+PFxGHf6DLH9EWd2SRBAvaXrjHHFbJnU
	 FivSBME3memlTDTlZLNvunWSBYzkRM5h2jdKOF7XOXm7TnB7z3WBDNDU/Zg+XyjIyf6zj
	 YaoHjbI7+UyqTE5K47nT0XIbT8/3034LU47JD3MAK9eM/kR1cyd5zuV5mg98QEfAuVu4w
	 +bDrvw16BYiJGKLIKGtVNZioqepcbPEJi0ps0VE0TsQIN+vOFZpJDqWfNhd4kW+mDEQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797616218;
	bh=SyteEo6iytxw/PQLP/5XC+fuY4Ydt5hWX6lzexkVe5Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OiINimPlOQFnNIoLvFiE/HJ11AoPmCg6AGR5RHcIMK9W2fPcngA8XxYOuG6HZy6hv
	 Ah7qgf/+LSFEQxWAhS3lkO80JeBVnHfr459hUvaA1UBY14SHAVL9pLKmsrIBZ8XeZn
	 vq6z45qg7KTnaEubMT2ByfjuuAMcxS/ZxB6ff8x046G0hkn4wghmO64XQ2W5TWf21o
	 NVQKocZZThSwJi1rX0aLJ+82JLw+T4Ieqf7+axFAYdLN63jjsvB1nfqT8ulcKtbioh
	 +R1BxwATryy35Nho82HVknM4Xn4+KBkpHDDRUudW644zBRKFjiSC9JEZkqD8S9uwOf
	 G1KkM5/PVAWlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B16A822C0;
	Fri, 18 Dec 2026 17:50:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 62051D7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:50:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4777940128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:50:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YeR7TwqptZgM for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 17:50:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3658E40097
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=marouene.boubakri@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TL7XU7px
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3658E40097
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SyteEo6iytxw/PQLP/5XC+fuY4Ydt5hWX6lzexkVe5Y=;
 b=TL7XU7pxAzmex3hE+5bxJPzQiU14nkHxWUXt7v+u9GhxL95SiUScAVIk7bRnOsY/6Dc36N9fabc1wxQrNw5rQwSIhca93KQEQDENiJczsr1kf7Uzpb60wxROipahjyIzNv0dwhmUF4evdrDKnN2HF/ZszgE6R0oM4MLZji9DEkASSQA251uPafY4+OjQfVnHaNFMPos6GYD76hgvugQPrC+H0XtMYfpLk7b6wjW1KNMwY0uWju3rPZP96LSN1rIlv5y+UJenZcyl3ydn9L7JLIvXDwagju5GPnQY1ZUtLod8CVyVA+msxho/bkBPgKo5bxmkl+lKba0m2EnMfmV07w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13) by AS8PR04MB7544.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 18 Dec 2026 17:50:09 +0000
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930]) by PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 17:50:09 +0000
From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
To: u-boot@lists.u-boot-project.org, Leo Liang <leo.liang@sifive.com>,
 Tim Ouyang <tim609@andestech.com>, Tom Rini <trini@konsulko.com>
Cc: Yao Zi <me@ziyao.cc>, Raymond Mao <raymondmaoca@gmail.com>,
 Conor Dooley <conor@kernel.org>,
 Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Subject: [PATCH v5 1/2] riscv: add OpenHW Group CVA6 APU on Digilent Genesys 2
 board support
Date: Fri, 18 Dec 2026 19:04:07 +0100
Message-Id: <20261218180408.1050541-2-marouene.boubakri@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218180408.1050541-1-marouene.boubakri@oss.nxp.com>
References: <20261218180408.1050541-1-marouene.boubakri@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0036.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::23) To PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11203:EE_|AS8PR04MB7544:EE_
X-MS-PublicTrafficType: Email
client-request-id: 48dfbf03-e525-4729-9f34-8f9afa4ee776
request-id: cf9b13e3-bf3f-4036-9c07-08df5d2f5bc5
X-MS-Office365-Filtering-Correlation-Id: cf9b13e3-bf3f-4036-9c07-08df5d2f5bc5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|19092799006|376014|5023799004|56012099006|11063799006|261009223027099003|6133799003|3023799007|22082099003|18002099003|261022115727099003|261022105027099003|261102124527099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: ETqBOqgmxXp7LKC4FPyrSucaVmJAm3X7VCzahQckPmKdVsq/BESGH3jvn2UwZHu96tTAHQTlvmJ5oKmt+LHTIm2VrpFTXzWznC+vKk/wSU/PzEeBytUf3+PuP4+7IECh4uPwxT1Jrd9IrEoCKWuZBFahCj9DJ0trd56agX8IZYgqa4UDK67/MpxdDvOY6Ag1yO4sRLxUpCbzaL5zBYMrF3Cs0LFb4lYvJ8NcSegmY5ur3iHqCDE+bfgHj3oP4Q77a2m/sa0tPJ3ZFUsKCqAGqYG2JbmEgYaEHU/XP6En2I8a9GWow6SKacq919KlSTKLCvIDfbjvugGu5dHQvEUQQC5i0TwVYWGwsDrYoKwrdKmIXzNNxJwhs1xsqAIbd2eLBOtM2zVCpG6IHhRCUVbD2OmGFgAHSkv4gasSvc99jQmVEJSkFHDupOOBsofjMGvMQ3rtWdg6eqgC/c5KJDDbiO6eOg4VNyy31J10veJEsWBWd7jcCSREV497JBsRuwAmr779hGc/K8vqYNKSfwbhdOfPODbK9Y6uR+baW1aopNUmGv1b9ffGk0jNbRli4o9JLM4nCWmx5XKKGpH87APORiJPZRyFQN/QnvQ83nezYNTke58Sk/06P7WibZai/XZU/zPXqtbqOAOFslQGYSqaPGBty3GEssSUEea9CLKLbhI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(5023799004)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261022115727099003)(261022105027099003)(261102124527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6KttflghFE55T+wrU4TpsmTbSrXwiXQygIKEzY0oLxiMmZd3hAX5n9SVhXbu?=
 =?us-ascii?Q?G8vvfYAmSU1cmAI8gNqyLLYPtJ78asoJWMBaI86Mx57h4HAnskc/hWCXcVl1?=
 =?us-ascii?Q?/AsV9NmVmjdrbcW1rmg/h2E6iPagCV91Wd1kY81iAFRSAzaxBZbhGfh8qTlC?=
 =?us-ascii?Q?wZJNwt22K3sK1u6wPA31YD/ZVH9x/y38OtCHYLu7pZJMlARKi49o9y4ZOW/b?=
 =?us-ascii?Q?7spDewNVXJfRWOJnc9lRpIQY3vm1xIJSaJ8A4UwXK4ll0Q5q03bTlKbf4ndX?=
 =?us-ascii?Q?HID5iphTTgzw4sTekLYnIG/4h39iQmZ8RiE2WZoz7xb3OVaL6dIamer4q+m/?=
 =?us-ascii?Q?XPsobDV42gGk+5IzClNO/KOC+Xh7UHuSJ3x9JnyCHaN9zEq2YdF31mfZhutC?=
 =?us-ascii?Q?7nlEBsJf+BhpmLBaP9iPI8LT56AtyyLKGSzb6qGU/FfkI+w5PCA23WupSBF8?=
 =?us-ascii?Q?nKFcSifZOf/0vor1Bw3ckTQadZLqZN13pTwikgyXF6bZ2/YYheBxNHXn3Q0B?=
 =?us-ascii?Q?PuNF7ZybQaPXmhr89ReRn6qLKxCJ/1TYLH1ZEMJD6KbjlIPysxpF8SJukF0F?=
 =?us-ascii?Q?1QqQ/nUUBMSwpzZMPzvlwvGfuqjGY2cEkB5NA31e5QnDAZQxoA8aQePTozRE?=
 =?us-ascii?Q?enSnYmGsJeEjeBCn1umAzonwxcslUM+GKa4hWwOiwBorISZ3mebhE+SC1YXK?=
 =?us-ascii?Q?kSo8YC6GvgyKyH6z7ozz7Cuh6E+GlZAMx5dVzHLKLZ3Ja02tz8K60/tL279q?=
 =?us-ascii?Q?C46OWYzNJGqko+gZ/BwTrys27YNo2QKEJOzrgr7e6GajmHhf0A6oBFIb0uSg?=
 =?us-ascii?Q?c4MtqWMK0DyuEPJUBsfg7ZSU23edE2ugKO1cf6b2RdbNZBmAZ/ZpNW6nV9iV?=
 =?us-ascii?Q?Sw/KR/HDRs9nBQXZvhTk43Qi9tvbvIghtsVILSsPEoiNvCE3I/961dgdJ7gd?=
 =?us-ascii?Q?4i/MVjhWmemQqR5rQC8GypxxOMEbvQdC/5BPTwfZH6zQMRbdkoJ2H60OPXkw?=
 =?us-ascii?Q?JUVoh2pN5F9DTAHy9tT/ouy6AQFFDnW1qKigzhRn35E8SvwnOWru4K8m4rIh?=
 =?us-ascii?Q?20svwPrk6zaxjR1DviC52nF9lfNna+lCYeURYffHo5fXYD55pWIqMDfXVOHw?=
 =?us-ascii?Q?uqzKe8Pjt+OMevzQ6xN3/M/6nwCBawAFIgkJkyYjZL3cqgk7cnoZzjxoBPaD?=
 =?us-ascii?Q?gFsgzdk35oOEJu8qmge1XckhEGLhgUAZOLmm5Pp/pxwfD07497QAwn1U+OIQ?=
 =?us-ascii?Q?BLaxvo3qNMpID4QpMTcc4Z97PZDD4H9UQiCmfmOIeF/mCLkD0WicVI1UP8ny?=
 =?us-ascii?Q?0cgZs08cINXM4YdqrlIsfIWPZZOulledMDtuTPTJ7n6JFByPKq3ZUjeJU8Mn?=
 =?us-ascii?Q?yadYka1FGfTVq07gMqJslq9nSbnZPw3C7mITF61DGV/wc/GS9eZknn/udJl0?=
 =?us-ascii?Q?7gOnsSvAtWjA8oZe60OICcGqTGFqDyi59jA33V/fXJQovSLVSADenrSEONgB?=
 =?us-ascii?Q?cmwNKC/5KE2aVRFWoQEYcYMutFKjBL2AWf1Bqmcehlo+CokvR06RI1TpTrQd?=
 =?us-ascii?Q?1GJExpT2uChBwU+Ry6A9jYpksSstbX10HO90c/Zvt42n3aeihZJfJ0O8yhag?=
 =?us-ascii?Q?k4jPn2X9Z3M8Yi3oGZDn5JU1CgvlVpG2wwLSPZufw92IzqGJaYrW+jnyxAba?=
 =?us-ascii?Q?fIQazUZUbAqb0LiGGqqYD1FBTJaXXPW5uxwMdIi4rw6rYQldF3Q3hXAJJUoi?=
 =?us-ascii?Q?AJx8Zjno0g86toMvwBDvRniXQHqhOs+JyEZA398WK7eIxA/9PKTvQmZ9PNJr?=
X-MS-Exchange-AntiSpam-MessageData-1: ZYw1BOnWvKgShA==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf9b13e3-bf3f-4036-9c07-08df5d2f5bc5
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11203.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:50:09.6684 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BgeS/eZAygn+xyp6hNDeEdwDGiyN8wNCVoVWamFKoxmMugcY0stlynRw1G0/B/Xesh/Gzy46BE1WhlrlRNQlhGCHfVKiNa/fUJL8XboObRPDT61HrdaEeMv0Ocnt3StV++w8RopMq4qR2bqmTgwMFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7544
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CVA6 APU is the FPGA SoC built around the OpenHW Group CVA6 core in
the CVA6 repository (corev_apu/fpga, release v5.3.0). It targets the
Digilent Genesys 2 board and provides a CLINT, a PLIC, a 16550 UART, a
Xilinx SPI controller connected to the SD card slot, a Xilinx GPIO
block for the LEDs and a lowRISC Ethernet controller.

Describe the SoC in cva6-genesys2.dtsi, shared by the two configurations
of the core that the FPGA platform builds, and add a board device tree
for each of them:

  - cv64a6: rv64imafdc with the B, Zcb, Zicond and Zkn extensions,
    Sv39, 1 GiB of DDR3
  - cv32a6: rv32ima, Sv32, 128 MiB of DDR3

The ISA extensions follow the core configurations of CVA6 v5.3.0 and
match the Linux device trees for the board.

The root compatible string "eth,ariane-bare-dev" and the "riscv,clint0"
and "riscv,plic0" fallbacks are the ones the OpenSBI generic platform
matches to recognize this SoC, so they are kept behind the compatible
strings used by the Linux device trees for the board.

Add the CVA6 CPU support in arch/riscv/cpu/cva6: the core has 16-byte
cache lines, the DDR controller is set up by the FPGA design and the
memory layout comes from the device tree. Add the board support and two
defconfigs for each core, following the pattern of the QEMU and
OpenPiton boards.

The boot ROM parses the GPT of the SD card, copies the first partition
to 0x80000000 and jumps to it.

The *_spl_defconfig variants put the U-Boot SPL there and follow the
standard RISC-V boot flow:

  Boot ROM -> U-Boot SPL (M-mode) -> OpenSBI -> U-Boot (S-mode)

The SPL loads u-boot.itb from the FAT file system on the second
partition. The FIT image is generated by binman from
cva6-genesys2-u-boot.dtsi and carries OpenSBI fw_dynamic (0x80100000),
U-Boot proper (0x80400000) and the device tree. The SPL BSS and malloc
pool live at 0x81000000, out of the way of the images loaded from the
FIT. The CVA6 is single hart, so SMP support is disabled in the SPL.

The plain *_defconfig variants build U-Boot proper alone, to be embedded
in OpenSBI fw_payload placed in the first partition. U-Boot then runs
from 0x80200000 (cv64a6) or 0x80400000 (cv32a6) and takes the device
tree handed over by OpenSBI.

Signed-off-by: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Reviewed-by: Raymond Mao <raymondmaoca@gmail.com>
---

Notes:
    Changes in v5:
    - Rebase on u-boot/next
    - Disable EFI_LOADER in the four defconfigs. EFI boot is not used on
      this board and standard boot tried the EFI boot manager, which failed,
      before extlinux. This is the only change to the patch since v4
    - Add Raymond's Reviewed-by, given on v4
    
    Changes in v4:
    - Rebase on u-boot/next
    - Drop riscv,max-priority from the PLIC node: nothing reads it in
      U-Boot or OpenSBI and the Linux device tree does not have it (Raymond)
    - Drop the board_fit_config_name_match() override, so that the common
      code selects the default configuration of the FIT (Raymond)
    - Drop CMD_BOOTZ from the cv32a6 defconfigs, bootz_setup() is not
      implemented for RISC-V (Raymond)
    
    Changes in v3:
    - Rebase on u-boot/next
    - Enable BOOTSTD_DEFAULTS in the four defconfigs. v2 defined no default
      boot command, so U-Boot proper stopped at its prompt; it now runs
      "bootflow scan" and boots through extlinux by itself
    
    Changes in v2:
    - Rebase on u-boot/next
    - Sync the device trees with v2 of the Linux series: version the board
      compatibles after the CVA6 release the bitstream is built from
      (openhwgroup,cv{32,64}a6-genesys2-v5.3.0, openhwgroup,cva6-apu-v5.3.0),
      replace clock-frequency in the cpu node by a clocks property and
      document that the 50 MHz clock is the output of an MMCM without a
      register interface

 arch/riscv/Kconfig                            |   5 +
 arch/riscv/cpu/cva6/Kconfig                   |  21 +++
 arch/riscv/cpu/cva6/Makefile                  |   5 +
 arch/riscv/cpu/cva6/dram.c                    |  20 +++
 arch/riscv/dts/Makefile                       |   1 +
 arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi    |   6 +
 arch/riscv/dts/cv32a6-genesys2.dts            |  30 ++++
 arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi    |   6 +
 arch/riscv/dts/cv64a6-genesys2.dts            |  32 ++++
 arch/riscv/dts/cva6-genesys2-u-boot.dtsi      |  47 +++++
 arch/riscv/dts/cva6-genesys2.dtsi             | 168 ++++++++++++++++++
 board/openhwgroup/cva6_genesys2/Kconfig       |  60 +++++++
 board/openhwgroup/cva6_genesys2/MAINTAINERS   |  12 ++
 board/openhwgroup/cva6_genesys2/Makefile      |   5 +
 .../openhwgroup/cva6_genesys2/cva6_genesys2.c |  16 ++
 configs/openhwgroup_cv32a6_genesys2_defconfig |  19 ++
 .../openhwgroup_cv32a6_genesys2_spl_defconfig |  25 +++
 configs/openhwgroup_cv64a6_genesys2_defconfig |  18 ++
 .../openhwgroup_cv64a6_genesys2_spl_defconfig |  24 +++
 include/configs/openhwgroup_cva6_genesys2.h   |  25 +++
 20 files changed, 545 insertions(+)
 create mode 100644 arch/riscv/cpu/cva6/Kconfig
 create mode 100644 arch/riscv/cpu/cva6/Makefile
 create mode 100644 arch/riscv/cpu/cva6/dram.c
 create mode 100644 arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cv32a6-genesys2.dts
 create mode 100644 arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cv64a6-genesys2.dts
 create mode 100644 arch/riscv/dts/cva6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cva6-genesys2.dtsi
 create mode 100644 board/openhwgroup/cva6_genesys2/Kconfig
 create mode 100644 board/openhwgroup/cva6_genesys2/MAINTAINERS
 create mode 100644 board/openhwgroup/cva6_genesys2/Makefile
 create mode 100644 board/openhwgroup/cva6_genesys2/cva6_genesys2.c
 create mode 100644 configs/openhwgroup_cv32a6_genesys2_defconfig
 create mode 100644 configs/openhwgroup_cv32a6_genesys2_spl_defconfig
 create mode 100644 configs/openhwgroup_cv64a6_genesys2_defconfig
 create mode 100644 configs/openhwgroup_cv64a6_genesys2_spl_defconfig
 create mode 100644 include/configs/openhwgroup_cva6_genesys2.h

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5a83db9b7a8..ae9cdbd8621 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -40,6 +40,9 @@ config TARGET_MILKV_DUO
 config TARGET_MILKV_DUO_256M
 	bool "Support Milk-V Duo 256M Board"
 
+config TARGET_OPENHWGROUP_CVA6_GENESYS2
+	bool "Support OpenHW Group CVA6 APU on Digilent Genesys 2"
+
 config TARGET_OPENPITON_RISCV64
 	bool "Support RISC-V cores on OpenPiton SoC"
 
@@ -128,6 +131,7 @@ source "board/beagle/beaglev_fire/Kconfig"
 source "board/canaan/k230_canmv/Kconfig"
 source "board/emulation/qemu-riscv/Kconfig"
 source "board/microchip/mpfs_generic/Kconfig"
+source "board/openhwgroup/cva6_genesys2/Kconfig"
 source "board/openpiton/riscv64/Kconfig"
 source "board/sifive/unleashed/Kconfig"
 source "board/sifive/unmatched/Kconfig"
@@ -144,6 +148,7 @@ source "board/xilinx/mbv/Kconfig"
 # platform-specific options below
 source "arch/riscv/cpu/andes/Kconfig"
 source "arch/riscv/cpu/cv1800b/Kconfig"
+source "arch/riscv/cpu/cva6/Kconfig"
 source "arch/riscv/cpu/fu540/Kconfig"
 source "arch/riscv/cpu/fu740/Kconfig"
 source "arch/riscv/cpu/ast2700/Kconfig"
diff --git a/arch/riscv/cpu/cva6/Kconfig b/arch/riscv/cpu/cva6/Kconfig
new file mode 100644
index 00000000000..0a999a55f40
--- /dev/null
+++ b/arch/riscv/cpu/cva6/Kconfig
@@ -0,0 +1,21 @@
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Copyright 2026 NXP
+
+config OPENHWGROUP_CVA6
+	bool
+	select ARCH_EARLY_INIT_R
+	select BINMAN if SPL
+	select SYS_CACHE_SHIFT_4
+	imply CPU
+	imply CPU_RISCV
+	imply RISCV_TIMER if (RISCV_SMODE || SPL_RISCV_SMODE)
+	imply SPL_RISCV_ACLINT if SPL_RISCV_MMODE
+	imply CMD_CPU
+	imply SPL_CPU
+	imply SPL_OPENSBI
+	imply SPL_LOAD_FIT
+	help
+	  OpenHW Group CVA6 application class RISC-V core, as integrated in
+	  the CVA6 APU FPGA platform. The instruction and data caches use
+	  128-bit (16-byte) lines.
diff --git a/arch/riscv/cpu/cva6/Makefile b/arch/riscv/cpu/cva6/Makefile
new file mode 100644
index 00000000000..745306276ba
--- /dev/null
+++ b/arch/riscv/cpu/cva6/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Copyright 2026 NXP
+
+obj-y += dram.o
diff --git a/arch/riscv/cpu/cva6/dram.c b/arch/riscv/cpu/cva6/dram.c
new file mode 100644
index 00000000000..8a0bc132cc0
--- /dev/null
+++ b/arch/riscv/cpu/cva6/dram.c
@@ -0,0 +1,20 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright 2026 NXP
+ *
+ * The DDR controller of the CVA6 APU is set up by the FPGA design, the
+ * memory layout is taken from the device tree.
+ */
+
+#include <fdtdec.h>
+#include <init.h>
+
+int dram_init(void)
+{
+	return fdtdec_setup_mem_size_base();
+}
+
+int dram_init_banksize(void)
+{
+	return fdtdec_setup_memory_banksize();
+}
diff --git a/arch/riscv/dts/Makefile b/arch/riscv/dts/Makefile
index d06e82c649d..ec36de98661 100644
--- a/arch/riscv/dts/Makefile
+++ b/arch/riscv/dts/Makefile
@@ -4,6 +4,7 @@ dtb-$(CONFIG_TARGET_ANDES_AE350) += ae350_32.dtb ae350_64.dtb
 dtb-$(CONFIG_TARGET_ANDES_VOYAGER) += qilai-voyager.dtb
 dtb-$(CONFIG_TARGET_K230_CANMV) += k230-canmv.dtb
 dtb-$(CONFIG_TARGET_QEMU_VIRT) += qemu-virt32.dtb qemu-virt64.dtb
+dtb-$(CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2) += cv32a6-genesys2.dtb cv64a6-genesys2.dtb
 dtb-$(CONFIG_TARGET_OPENPITON_RISCV64) += openpiton-riscv64.dtb
 dtb-$(CONFIG_TARGET_SIPEED_MAIX) += k210-maix-bit.dtb
 dtb-$(CONFIG_TARGET_XILINX_MBV) += xilinx-mbv32.dtb
diff --git a/arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi b/arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi
new file mode 100644
index 00000000000..0ec9ec3c8a1
--- /dev/null
+++ b/arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi
@@ -0,0 +1,6 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright 2026 NXP
+ */
+
+#include "cva6-genesys2-u-boot.dtsi"
diff --git a/arch/riscv/dts/cv32a6-genesys2.dts b/arch/riscv/dts/cv32a6-genesys2.dts
new file mode 100644
index 00000000000..3f6e80bd1d4
--- /dev/null
+++ b/arch/riscv/dts/cv32a6-genesys2.dts
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright 2026 NXP
+ *
+ * OpenHW Group CVA6 APU, 32-bit core (cv32a6), on the Digilent Genesys 2.
+ */
+
+/dts-v1/;
+
+#include "cva6-genesys2.dtsi"
+
+/ {
+	model = "OpenHW Group CVA6 cv32a6 on Digilent Genesys 2";
+	compatible = "openhwgroup,cv32a6-genesys2-v5.3.0",
+		     "openhwgroup,cva6-apu-v5.3.0", "eth,ariane-bare-dev";
+
+	memory@80000000 {
+		device_type = "memory";
+		/* 128 MiB of DDR3, as configured for this core by the FPGA build */
+		reg = <0x0 0x80000000 0x0 0x8000000>;
+	};
+};
+
+&cpu0 {
+	compatible = "openhwgroup,cv32a6", "riscv";
+	riscv,isa-base = "rv32i";
+	riscv,isa-extensions = "i", "m", "a", "zicntr", "zicsr", "zifencei",
+			       "zihpm";
+	mmu-type = "riscv,sv32";
+};
diff --git a/arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi b/arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi
new file mode 100644
index 00000000000..0ec9ec3c8a1
--- /dev/null
+++ b/arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi
@@ -0,0 +1,6 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright 2026 NXP
+ */
+
+#include "cva6-genesys2-u-boot.dtsi"
diff --git a/arch/riscv/dts/cv64a6-genesys2.dts b/arch/riscv/dts/cv64a6-genesys2.dts
new file mode 100644
index 00000000000..d2a534274fd
--- /dev/null
+++ b/arch/riscv/dts/cv64a6-genesys2.dts
@@ -0,0 +1,32 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright 2026 NXP
+ *
+ * OpenHW Group CVA6 APU, 64-bit core (cv64a6), on the Digilent Genesys 2.
+ */
+
+/dts-v1/;
+
+#include "cva6-genesys2.dtsi"
+
+/ {
+	model = "OpenHW Group CVA6 cv64a6 on Digilent Genesys 2";
+	compatible = "openhwgroup,cv64a6-genesys2-v5.3.0",
+		     "openhwgroup,cva6-apu-v5.3.0", "eth,ariane-bare-dev";
+
+	memory@80000000 {
+		device_type = "memory";
+		/* 1 GiB of DDR3, as configured for this core by the FPGA build */
+		reg = <0x0 0x80000000 0x0 0x40000000>;
+	};
+};
+
+&cpu0 {
+	compatible = "openhwgroup,cv64a6", "riscv";
+	riscv,isa-base = "rv64i";
+	riscv,isa-extensions = "i", "m", "a", "f", "d", "c", "b", "zba",
+			       "zbb", "zbc", "zbkb", "zbkc", "zbkx", "zbs",
+			       "zca", "zcb", "zcd", "zicntr", "zicond", "zicsr",
+			       "zifencei", "zihpm", "zknd", "zkne", "zknh";
+	mmu-type = "riscv,sv39";
+};
diff --git a/arch/riscv/dts/cva6-genesys2-u-boot.dtsi b/arch/riscv/dts/cva6-genesys2-u-boot.dtsi
new file mode 100644
index 00000000000..be2f1226c2d
--- /dev/null
+++ b/arch/riscv/dts/cva6-genesys2-u-boot.dtsi
@@ -0,0 +1,47 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright 2026 NXP
+ *
+ * U-Boot specific additions for the CVA6 APU on the Digilent Genesys 2:
+ * the nodes needed by the SPL and the binman description of u-boot.itb.
+ */
+
+#include <config.h>
+
+#ifdef CONFIG_SPL
+#include "binman.dtsi"
+#endif
+
+/ {
+	cpus {
+		bootph-all;
+
+		cpu0: cpu@0 {
+			bootph-all;
+		};
+	};
+
+	memory@80000000 {
+		bootph-all;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&clint {
+	bootph-all;
+};
+
+&uart0 {
+	bootph-all;
+};
+
+&spi0 {
+	bootph-all;
+};
+
+&mmc0 {
+	bootph-all;
+};
diff --git a/arch/riscv/dts/cva6-genesys2.dtsi b/arch/riscv/dts/cva6-genesys2.dtsi
new file mode 100644
index 00000000000..10b924bc48c
--- /dev/null
+++ b/arch/riscv/dts/cva6-genesys2.dtsi
@@ -0,0 +1,168 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright 2026 NXP
+ *
+ * OpenHW Group CVA6 APU on the Digilent Genesys 2 FPGA board.
+ *
+ * The SoC description is shared between the 32-bit (cv32a6) and the
+ * 64-bit (cv64a6) configurations of the CVA6 core. The core specific
+ * properties and the memory size are set in the board .dts files.
+ *
+ * The root compatible string "eth,ariane-bare-dev" and the CLINT and
+ * PLIC fallback compatible strings are the ones matched by the OpenSBI
+ * generic platform to recognize this SoC.
+ */
+
+/ {
+	#address-cells = <2>;
+	#size-cells = <2>;
+
+	aliases {
+		serial0 = &uart0;
+		spi0 = &spi0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+		/* The CLINT mtime counter runs at half the core clock */
+		timebase-frequency = <25000000>;
+
+		cpu0: cpu@0 {
+			device_type = "cpu";
+			reg = <0>;
+			status = "okay";
+			clocks = <&clk50>;
+			tlb-split;
+
+			cpu0_intc: interrupt-controller {
+				#interrupt-cells = <1>;
+				interrupt-controller;
+				compatible = "riscv,cpu-intc";
+			};
+		};
+	};
+
+	/*
+	 * Core and peripheral clock. It is an output of an MMCM that the
+	 * bitstream configures for 50 MHz and that has no register interface.
+	 */
+	clk50: clock-50mhz {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <50000000>;
+		clock-output-names = "clk50";
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led-0 {
+			gpios = <&gpio0 1 0>;
+			linux,default-trigger = "heartbeat";
+		};
+	};
+
+	soc {
+		#address-cells = <2>;
+		#size-cells = <2>;
+		compatible = "simple-bus";
+		ranges;
+
+		clint: clint@2000000 {
+			compatible = "openhwgroup,cva6-clint", "sifive,clint0",
+				     "riscv,clint0";
+			reg = <0x0 0x2000000 0x0 0xc0000>;
+			interrupts-extended = <&cpu0_intc 3>, <&cpu0_intc 7>;
+		};
+
+		plic: interrupt-controller@c000000 {
+			compatible = "openhwgroup,cva6-plic", "sifive,plic-1.0.0",
+				     "riscv,plic0";
+			reg = <0x0 0xc000000 0x0 0x4000000>;
+			#address-cells = <0>;
+			#interrupt-cells = <1>;
+			interrupt-controller;
+			interrupts-extended = <&cpu0_intc 11>, <&cpu0_intc 9>;
+			riscv,ndev = <30>;
+		};
+
+		uart0: serial@10000000 {
+			compatible = "ns16550a";
+			reg = <0x0 0x10000000 0x0 0x1000>;
+			clock-frequency = <50000000>;
+			current-speed = <115200>;
+			interrupt-parent = <&plic>;
+			interrupts = <1>;
+			/* Registers are 32-bit wide and 32-bit aligned */
+			reg-shift = <2>;
+			reg-io-width = <4>;
+		};
+
+		timer@18000000 {
+			compatible = "pulp,apb_timer";
+			reg = <0x0 0x18000000 0x0 0x1000>;
+			interrupt-parent = <&plic>;
+			interrupts = <4>, <5>, <6>, <7>;
+		};
+
+		spi0: spi@20000000 {
+			compatible = "xlnx,xps-spi-2.00.a";
+			reg = <0x0 0x20000000 0x0 0x1000>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			interrupt-parent = <&plic>;
+			interrupts = <2>;
+			xlnx,num-ss-bits = <1>;
+			xlnx,num-transfer-bits = <8>;
+
+			mmc0: mmc@0 {
+				compatible = "mmc-spi-slot";
+				reg = <0>;
+				spi-max-frequency = <12500000>;
+				voltage-ranges = <3300 3300>;
+				disable-wp;
+			};
+		};
+
+		ethernet@30000000 {
+			compatible = "lowrisc-eth";
+			reg = <0x0 0x30000000 0x0 0x8000>;
+			interrupt-parent = <&plic>;
+			interrupts = <3>;
+			phy-handle = <&phy0>;
+
+			mdio {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				/* Realtek RTL8211E-VL */
+				phy0: ethernet-phy@0 {
+					reg = <0>;
+				};
+			};
+		};
+
+		gpio0: gpio@40000000 {
+			compatible = "xlnx,xps-gpio-1.00.a";
+			reg = <0x0 0x40000000 0x0 0x10000>;
+			clocks = <&clk50>;
+			#gpio-cells = <2>;
+			gpio-controller;
+			xlnx,all-inputs = <0>;
+			xlnx,all-inputs-2 = <0>;
+			xlnx,dout-default = <0>;
+			xlnx,dout-default-2 = <0>;
+			xlnx,gpio-width = <8>;
+			xlnx,gpio2-width = <8>;
+			xlnx,interrupt-present = <0>;
+			xlnx,is-dual = <1>;
+			xlnx,tri-default = <0xffffffff>;
+			xlnx,tri-default-2 = <0xffffffff>;
+		};
+	};
+};
diff --git a/board/openhwgroup/cva6_genesys2/Kconfig b/board/openhwgroup/cva6_genesys2/Kconfig
new file mode 100644
index 00000000000..5e49cad56d6
--- /dev/null
+++ b/board/openhwgroup/cva6_genesys2/Kconfig
@@ -0,0 +1,60 @@
+if TARGET_OPENHWGROUP_CVA6_GENESYS2
+
+config SYS_BOARD
+	default "cva6_genesys2"
+
+config SYS_VENDOR
+	default "openhwgroup"
+
+config SYS_CPU
+	default "cva6"
+
+config SYS_CONFIG_NAME
+	default "openhwgroup_cva6_genesys2"
+
+config TEXT_BASE
+	default 0x80400000 if SPL
+	default 0x80000000 if !RISCV_SMODE
+	default 0x80200000 if RISCV_SMODE && ARCH_RV64I
+	default 0x80400000 if RISCV_SMODE && ARCH_RV32I
+
+config SPL_TEXT_BASE
+	default 0x80000000
+
+config SPL_OPENSBI_LOAD_ADDR
+	hex
+	default 0x80100000
+
+config BOARD_SPECIFIC_OPTIONS # dummy
+	def_bool y
+	select OPENHWGROUP_CVA6
+	select SUPPORT_SPL
+	imply SPL_CPU_RISCV
+	imply SYS_NS16550
+	imply DM_GPIO
+	imply XILINX_GPIO
+	imply SPI
+	imply DM_SPI
+	imply XILINX_SPI
+	imply MMC
+	imply DM_MMC
+	imply MMC_SPI
+	imply SPL_SPI
+	imply SPL_DM_SPI
+	imply SPL_DM_MMC
+	imply SPL_MMC
+	imply SPL_FS_FAT
+	imply SPL_LIBDISK_SUPPORT
+	imply SPL_EFI_PARTITION
+	imply SPL_SYS_MALLOC
+	imply CMD_MMC
+	imply CMD_FAT
+	imply CMD_EXT4
+	imply CMD_FS_GENERIC
+	imply CMD_GPT
+	imply CMD_PART
+	imply DOS_PARTITION
+	imply EFI_PARTITION
+	imply PARTITION_TYPE_GUID if EFI_PARTITION
+
+endif
diff --git a/board/openhwgroup/cva6_genesys2/MAINTAINERS b/board/openhwgroup/cva6_genesys2/MAINTAINERS
new file mode 100644
index 00000000000..2f6eddd63a5
--- /dev/null
+++ b/board/openhwgroup/cva6_genesys2/MAINTAINERS
@@ -0,0 +1,12 @@
+OPENHW GROUP CVA6 GENESYS 2 BOARD
+M:	Marouene Boubakri <marouene.boubakri@oss.nxp.com>
+S:	Maintained
+F:	arch/riscv/cpu/cva6/
+F:	arch/riscv/dts/cv32a6-genesys2*
+F:	arch/riscv/dts/cv64a6-genesys2*
+F:	arch/riscv/dts/cva6-genesys2*
+F:	board/openhwgroup/cva6_genesys2/
+F:	configs/openhwgroup_cv32a6_genesys2*
+F:	configs/openhwgroup_cv64a6_genesys2*
+F:	doc/board/openhwgroup/
+F:	include/configs/openhwgroup_cva6_genesys2.h
diff --git a/board/openhwgroup/cva6_genesys2/Makefile b/board/openhwgroup/cva6_genesys2/Makefile
new file mode 100644
index 00000000000..bbeee483181
--- /dev/null
+++ b/board/openhwgroup/cva6_genesys2/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Copyright 2026 NXP
+
+obj-y	+= cva6_genesys2.o
diff --git a/board/openhwgroup/cva6_genesys2/cva6_genesys2.c b/board/openhwgroup/cva6_genesys2/cva6_genesys2.c
new file mode 100644
index 00000000000..70ed9377154
--- /dev/null
+++ b/board/openhwgroup/cva6_genesys2/cva6_genesys2.c
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright 2026 NXP
+ *
+ * OpenHW Group CVA6 APU on the Digilent Genesys 2 FPGA board.
+ */
+
+#include <spl.h>
+
+#ifdef CONFIG_SPL
+u32 spl_boot_device(void)
+{
+	/* The boot ROM only loads the SPL from the SD card */
+	return BOOT_DEVICE_MMC1;
+}
+#endif
diff --git a/configs/openhwgroup_cv32a6_genesys2_defconfig b/configs/openhwgroup_cv32a6_genesys2_defconfig
new file mode 100644
index 00000000000..6e97941a7a1
--- /dev/null
+++ b/configs/openhwgroup_cv32a6_genesys2_defconfig
@@ -0,0 +1,19 @@
+CONFIG_RISCV=y
+CONFIG_SYS_MALLOC_LEN=0x800000
+CONFIG_NR_DRAM_BANKS=1
+CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x80400000
+CONFIG_DEFAULT_DEVICE_TREE="cv32a6-genesys2"
+CONFIG_SYS_BOOTM_LEN=0x4000000
+CONFIG_SYS_LOAD_ADDR=0x84000000
+CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2=y
+CONFIG_RISCV_SMODE=y
+# CONFIG_RISCV_ISA_C is not set
+# CONFIG_RISCV_ISA_F is not set
+# CONFIG_EFI_LOADER is not set
+CONFIG_FIT=y
+CONFIG_BOOTSTD_DEFAULTS=y
+CONFIG_DISPLAY_CPUINFO=y
+CONFIG_DISPLAY_BOARDINFO=y
+# CONFIG_BOARD_INIT is not set
+CONFIG_OF_BOARD=y
diff --git a/configs/openhwgroup_cv32a6_genesys2_spl_defconfig b/configs/openhwgroup_cv32a6_genesys2_spl_defconfig
new file mode 100644
index 00000000000..3cfec154e73
--- /dev/null
+++ b/configs/openhwgroup_cv32a6_genesys2_spl_defconfig
@@ -0,0 +1,25 @@
+CONFIG_RISCV=y
+CONFIG_SYS_MALLOC_LEN=0x800000
+CONFIG_NR_DRAM_BANKS=1
+CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x80400000
+CONFIG_DEFAULT_DEVICE_TREE="cv32a6-genesys2"
+CONFIG_SPL_BSS_START_ADDR=0x81000000
+CONFIG_SPL_BSS_MAX_SIZE=0x10000
+CONFIG_SYS_BOOTM_LEN=0x4000000
+CONFIG_SYS_LOAD_ADDR=0x84000000
+CONFIG_SPL=y
+CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2=y
+CONFIG_RISCV_SMODE=y
+# CONFIG_RISCV_ISA_C is not set
+# CONFIG_RISCV_ISA_F is not set
+# CONFIG_SPL_SMP is not set
+# CONFIG_EFI_LOADER is not set
+CONFIG_FIT=y
+CONFIG_BOOTSTD_DEFAULTS=y
+CONFIG_DISPLAY_CPUINFO=y
+CONFIG_DISPLAY_BOARDINFO=y
+# CONFIG_BOARD_INIT is not set
+CONFIG_SPL_MAX_SIZE=0x80000
+CONFIG_SPL_SYS_MALLOC_SIZE=0x200000
+CONFIG_SYS_MMCSD_FS_BOOT_PARTITION=2
diff --git a/configs/openhwgroup_cv64a6_genesys2_defconfig b/configs/openhwgroup_cv64a6_genesys2_defconfig
new file mode 100644
index 00000000000..f217cc2482d
--- /dev/null
+++ b/configs/openhwgroup_cv64a6_genesys2_defconfig
@@ -0,0 +1,18 @@
+CONFIG_RISCV=y
+CONFIG_SYS_MALLOC_LEN=0x800000
+CONFIG_NR_DRAM_BANKS=1
+CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x80200000
+CONFIG_DEFAULT_DEVICE_TREE="cv64a6-genesys2"
+CONFIG_SYS_BOOTM_LEN=0x4000000
+CONFIG_SYS_LOAD_ADDR=0x84000000
+CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2=y
+CONFIG_ARCH_RV64I=y
+CONFIG_RISCV_SMODE=y
+# CONFIG_EFI_LOADER is not set
+CONFIG_FIT=y
+CONFIG_BOOTSTD_DEFAULTS=y
+CONFIG_DISPLAY_CPUINFO=y
+CONFIG_DISPLAY_BOARDINFO=y
+# CONFIG_BOARD_INIT is not set
+CONFIG_OF_BOARD=y
diff --git a/configs/openhwgroup_cv64a6_genesys2_spl_defconfig b/configs/openhwgroup_cv64a6_genesys2_spl_defconfig
new file mode 100644
index 00000000000..bc1e6bb5b57
--- /dev/null
+++ b/configs/openhwgroup_cv64a6_genesys2_spl_defconfig
@@ -0,0 +1,24 @@
+CONFIG_RISCV=y
+CONFIG_SYS_MALLOC_LEN=0x800000
+CONFIG_NR_DRAM_BANKS=1
+CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x80400000
+CONFIG_DEFAULT_DEVICE_TREE="cv64a6-genesys2"
+CONFIG_SPL_BSS_START_ADDR=0x81000000
+CONFIG_SPL_BSS_MAX_SIZE=0x10000
+CONFIG_SYS_BOOTM_LEN=0x4000000
+CONFIG_SYS_LOAD_ADDR=0x84000000
+CONFIG_SPL=y
+CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2=y
+CONFIG_ARCH_RV64I=y
+CONFIG_RISCV_SMODE=y
+# CONFIG_SPL_SMP is not set
+# CONFIG_EFI_LOADER is not set
+CONFIG_FIT=y
+CONFIG_BOOTSTD_DEFAULTS=y
+CONFIG_DISPLAY_CPUINFO=y
+CONFIG_DISPLAY_BOARDINFO=y
+# CONFIG_BOARD_INIT is not set
+CONFIG_SPL_MAX_SIZE=0x80000
+CONFIG_SPL_SYS_MALLOC_SIZE=0x200000
+CONFIG_SYS_MMCSD_FS_BOOT_PARTITION=2
diff --git a/include/configs/openhwgroup_cva6_genesys2.h b/include/configs/openhwgroup_cva6_genesys2.h
new file mode 100644
index 00000000000..cbeda7ee906
--- /dev/null
+++ b/include/configs/openhwgroup_cva6_genesys2.h
@@ -0,0 +1,25 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/*
+ * Copyright 2026 NXP
+ *
+ * OpenHW Group CVA6 APU on the Digilent Genesys 2 FPGA board.
+ */
+
+#ifndef __OPENHWGROUP_CVA6_GENESYS2_H
+#define __OPENHWGROUP_CVA6_GENESYS2_H
+
+#include <linux/sizes.h>
+
+#define CFG_SYS_SDRAM_BASE		0x80000000
+
+/* Environment options */
+#define CFG_EXTRA_ENV_SETTINGS \
+	"kernel_addr_r=0x84000000\0" \
+	"kernel_comp_addr_r=0x88000000\0" \
+	"kernel_comp_size=0x4000000\0" \
+	"fdt_addr_r=0x8c000000\0" \
+	"scriptaddr=0x8c100000\0" \
+	"pxefile_addr_r=0x8c200000\0" \
+	"ramdisk_addr_r=0x8c300000\0"
+
+#endif /* __OPENHWGROUP_CVA6_GENESYS2_H */
-- 
2.43.0

