Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18AB606A684
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ids7fFDU;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eYxVJH9z
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2BB580F34;
	Wed,  2 Dec 2026 10:45:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 111IPZhAKq5z; Wed,  2 Dec 2026 10:45:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EE03480EFD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796208343;
	b=MbPP+/HCq1EgCMPsc1+a7iJCxHX1URMsGOvop5amiZj9R8eGP106VwVtoyJUcIsVYF89
	 2w3qE3KMLQYJCryy2Y0tSzkCy4hSMET4Z7vGSAag2IP6sNDsvEdCXBVG0O30tGnztffl3
	 Rw13OMqxOP+7KND/2DA1j4tH0lhtxywnSNW5i0F1zj3Es8zwfi8m4ZfEv7Wje6adjQW38
	 cs49RXzbeFaniPseNJpUt2p4/RrYFH5PxzIffsIsmsroGGnRHrtp7oMDSHKYgTFx3svP5
	 zNTKX81gIwsCh3WUK5OnGVelLT0QAvix2XQbkCaI43+vBY3QeH8IN5PR7i6rAebT0vA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796208343;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=B2cLJrqZs0+rAZ5rCwGpzB2pwCxNEM5Nhd6agl0MR08=;
	b=pCR55vncFgSeRp3LbYaXnRNwd8UD0ZuxRn8OKtFVMkwItYG4sd3YpoqGdS91KgttwUzm
	 PzQnTkRr+4KBt2KL71brpAYiCoYk3frqZgXVoJZeysTdacT3u9S4/fni7m+qQoyS/Gdld
	 gskzW3qGzGqj6LkXiWH0ftelJGpCasUFWY3AfP2p+/9Qo2FQ+BEsRuUtuYHThGrPzeN/l
	 Gl8LaOdlT42edwgGEGJLb2M376bes3mrPQJwiSEVtjZNp23E/eHJZz1DYZ84FJY/40ly8
	 hAbEX4T6YFpyhhjws4j+jul95MUeaPPYV00N2LOJEl6pqRCVUmhdSyOc5a4V77PV9xw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eYxVJH9z;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796208343;
	bh=B2cLJrqZs0+rAZ5rCwGpzB2pwCxNEM5Nhd6agl0MR08=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ids7fFDUXG0BFwpgbOMDXlq1E2EN6fCM7IP2IgwE/KK2NtYram7zvmxAIDotmF1AH
	 wl6BumjCiUZGX7vHD9Pf5FgJDpNrLcF37boFXUSJrT3w39Z4CAqVTMoSpBHeklx3wY
	 t/jvX8U7GSNQgi1EhYEgvZ6hkQ1jFbIPCwmEgMPRdZIsWlRrDkoOFawAQo5r2P2eAZ
	 LSi5wwa1/Ik+tajSBbqyprwToGcPWckY47JeSOYloeVys+jYTnAamOXkipcjVgrs/H
	 neLhEFEq+X1rShn4W4/KJbanPcw1oFYCDC3GozDdTKyF+ntJYCbW9cStPJLvyH1nDU
	 xXOayi53Y8Rxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EE03480EFD;
	Wed,  2 Dec 2026 10:45:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id ACE094C2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:45:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9346380EFD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:45:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nw5_EQvnv7ky for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:45:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A1C2B80E68
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=alice.guo@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eYxVJH9z
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A1C2B80E68
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B2cLJrqZs0+rAZ5rCwGpzB2pwCxNEM5Nhd6agl0MR08=;
 b=eYxVJH9zEVyB9rK2Fhbj3s1U/AUGjZnIxnGBwwVXAeubhEmobuB+2oL4dKw0FzW4pE1KBKFi8oA7kdN5br3eVzNylaTKww+h9CVWAW4rAejmN33P24T8ZKRn52toBLR4TO7RxpGwcy/sne2QislYXyZ6WKR5mqQP3glQCsRJfSTmb/Rf3uiBpaLweZ3kjsk6d9H+yILroP/Pas5Tx0XeFY/7euboNCHwazawdpQ0xsJ57KE4vNn3D9vHhw7U8qSNQJCKT0bqySb21Xx74ELGZwJxNKSCrqLxlDL4wr5czc3djkBviJjHoVBP4E8w4z/hjOVf4gqr9zRUdhM6vxHwPg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM9PR04MB8114.eurprd04.prod.outlook.com (2603:10a6:20b:3b7::22)
 by AS5PR04MB9893.eurprd04.prod.outlook.com (2603:10a6:20b:653::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:45:36 +0000
Received: from AM9PR04MB8114.eurprd04.prod.outlook.com
 ([fe80::cab0:e4b0:6be:b1d1]) by AM9PR04MB8114.eurprd04.prod.outlook.com
 ([fe80::cab0:e4b0:6be:b1d1%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:45:36 +0000
From: alice.guo@oss.nxp.com
Date: Wed, 02 Dec 2026 18:50:34 +0800
Subject: [PATCH v3 1/3] power: pf9453: define configuration value macros
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-91qsb-v1-1-6b43e4a1821c@nxp.com>
References: <20261202-91qsb-v1-0-6b43e4a1821c@nxp.com>
In-Reply-To: <20261202-91qsb-v1-0-6b43e4a1821c@nxp.com>
To: u-boot@lists.u-boot-project.org, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Cc: Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Tom Rini <trini@konsulko.com>, Ye Li <ye.li@nxp.com>, 
 Joy Zou <joy.zou@nxp.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 Joseph Guo <qijian.guo@nxp.com>, Johan Jonker <jbx6244@gmail.com>, 
 Vincent Jardin <vjardin@free.fr>, Alice Guo <alice.guo@nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SG2P153CA0022.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::9)
 To AM9PR04MB8114.eurprd04.prod.outlook.com
 (2603:10a6:20b:3b7::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM9PR04MB8114:EE_|AS5PR04MB9893:EE_
X-MS-Office365-Filtering-Correlation-Id: 62396d57-ff81-4b4b-2c02-08df506165f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003|41080700001;
X-Microsoft-Antispam-Message-Info: FzvvMJFG6UqA+70a+Uc6gUwGNO56IAJD4iUvA5M4qtCB8QWfe1wAbhG3VQRSCweW3Mk89CUV4ei0v5jdCwC3HunW2WZvg/R3UxOzJmbv6TqhechEaBr9A20f/b+RFGlybqp6IBXswld/EX8bbGqEco/O9hveq1VDTD14tddquZaLzYHejuwcomLd+0OmzDd446aYclTHbI6r//hSo1FaVEEY4pG3oOa+54sMcBJZSl+L72QTsEbwUkGFhJWsUX6MosmDquLC9OVwan85bLE9RlxS7pLTYIyWrUlwzkOYkFNGU5j+wnn6LrBJIriE5JsHI6Zindl7gxO51NQaI8UIRehtnmMgPwQi/KRH4dMwK+EytqgBwf86BMCpTk+yd3dhNLXN0AJZMOTszmjQYNOo4inHd6odztcMn9nHqgj++4iTXzo9MAyiX9wTxAw3up5dLkaWi1MiAWucQQxWgh9+DFumf6Mx+y4/OiJZMADD/jtPCrVZoQgecV7fZVCMqNaMdAXiSZyy6RmL1wwXDyJXr/kj9JQWP34W/RfWLLsVdeXC73gccPimUQulBsb37th50z4ZlRCvgWYIN8KdfrexWuz2zr2M5LmakLJ/X/GGISi4WlrWLS4SGtb4iNx5I7mIgS7RyxcmlkPyVXyrulOM4Q8xyCuAtDJ1GRPj3T1653F/ijpnrhstZNTVZyLf2kGC5Liwql25UTmmvv1/BwXpyw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM9PR04MB8114.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bFBYRkFqTkUzRDJwbHdEZCtGNWJpNllhSWF3NTFkckZjYXBNOFVWZTJmMnZa?=
 =?utf-8?B?c05vR1oxYnVtYXNuQ3psSllWRi8vb3BzUWZvb2Vld3ZielhBSU9VMzdnRlB5?=
 =?utf-8?B?Vy85OVJqSVJOdFZMSUJ6VjVSeVcxLytobE4wbDlYWDBvVjdJYXZtb3BKZWZs?=
 =?utf-8?B?U3U2bUdndXQzOXgwekFscHR2MVJNSnlYcVRFSDFDc215cGYvZjVWN1o2V044?=
 =?utf-8?B?bUg3T2FjRTF6MTJNZGNUZDQxck81Z3N5OSs0aVpNbWJqV3RiT0Nkd2FyMjF1?=
 =?utf-8?B?eFJYYUcrTElOd2J3TmdwWEtXWU9VS28zdlZtSUIxeHJNeWlzS0FIRE5WdDJu?=
 =?utf-8?B?OU8zTlpPTHJ5Z1RnZ0VMWVFPNFRpdFZzbzNmZkVFVDJWNThpYWxodmVUT0Y4?=
 =?utf-8?B?T3VuV3oxLzVhVHN5YUZxbHRYcitadEUrTWFId2k1aUtKR08yMmtkdGFXdEwx?=
 =?utf-8?B?OGFqcEcvRklFS2JSY3o1KzlIdXhqVWJSWmVUMThEZFNncTVPM1ViTHBpeFFi?=
 =?utf-8?B?YkFKWWF1Rm1RUWcyY0NSdkdmTEYwNnV3Y25UVlBBZktpdU81OVh2bndUbnFh?=
 =?utf-8?B?aXNSN1VsYXlndDg5c0tvaTF4SHZnRDRnMW9IN0d2RzZndkdYTVFVM09LZkZx?=
 =?utf-8?B?dnZxbE03UCtNRWY4aCthTkhOMmRHRk1oYW1DSC9xMXdTVWM5NFhNNXlzQU5R?=
 =?utf-8?B?cGVVR2doZm5lR0hGM0trdHU1QkxtQ3kvMWFqRHB3citVVHU4dVN5Yjd2QUNz?=
 =?utf-8?B?R1laWUFJWWtyUmx5aU1uRmxvdGdKelZtSDY4aS93dDhKU0VPaVI1dEw0MkR4?=
 =?utf-8?B?L2JoK2FNdGZnNTJPTlJaUVdzZFB4NTdoaHBFT0dwaWNoeVM5UnhSSXhBRG1H?=
 =?utf-8?B?R245c2h3QzJoSEh1TmRNV0tzbWZ4NVpMb21GcWN5eU9pYUxhWEcwU2RuVllJ?=
 =?utf-8?B?SWtBVEtyRk54UWxGRllwdk5RR1ZRQXMxREFHZ2QrbE9VclB0Rzg2clNjMjlV?=
 =?utf-8?B?K0pncGNDcC9hUkEyZHZKd1N3Z043SXZOSDJwbjlSQXp6ZkZIZktlSnVOUkZz?=
 =?utf-8?B?a003YkVYejBMRGt5MlhCcEZhNDB5UVk3Y1ltSm5ManQ5b0RQTTZnV2g1Mmsx?=
 =?utf-8?B?S3A4cG5GVlloTGFUSlExR1dkZXhjYXYzNzJ5UU1mei8rTi82UHpxSTErVTFw?=
 =?utf-8?B?cnZPSkpWSVQ1eFIxWWN1cTF5dWxwbFJUdE1iVEM4TUxpOWFDWllRMnlwdzRJ?=
 =?utf-8?B?dDlwMVNVVlJRbUUwTmgrdVA1V2tWSFgzSzd1dVNOekNMdlpEOGNxR09qd2pL?=
 =?utf-8?B?NVVTRFpGalZkbWdDdXIvdjhnTzRtR2lka2hiVFFLWEd1SEhaN3FsZU1oRUZB?=
 =?utf-8?B?OFlJZkR1UEdIMUgvMmpqZlRESlplNUlWQWIxakdFOHZRcDAxd2oyWHYydTNC?=
 =?utf-8?B?QjY1VDVyd3JtUzd3Q1VqN29sc2FQUjVmU3hUQmRuNjhDbGIxeTFqZ2F6NWRE?=
 =?utf-8?B?RFQrWHQzZDlZa1BOT05GZmJCdW92V2ZwQlBOZDFoL1lVcEd0OTRSVUJvTXND?=
 =?utf-8?B?Rng0VDdJZEdtT2srem5lelFVTC94T3F2VG1KaEVOamlqWURMejdUQ3duaGk1?=
 =?utf-8?B?T0x6L0t4Z3dzNHpiaTdES01rN1hjbVhOR0JqSXJ4U3NuaGhtYW81a05VWVRI?=
 =?utf-8?B?bEZDVjJkZzc0K01ZT1hDRC9DR0lvczNmeXZjSUhtaUxJNlJZd09pZitSalBk?=
 =?utf-8?B?UUhrSU5NYTkxVmxEYzdiSlVYWUprZlBrNkdDeTA5dEFxZkNJdEQ2Q0gwVDRG?=
 =?utf-8?B?VExGNFZqdjFKczhwUDVCUWdzM3BmQm9yb2FsbzJJVGRYMVZ4WTM3QnVuT3Rh?=
 =?utf-8?B?eUtSQjh6N3lMMmxsSjZBa0FLK3I5Q0tVQ1U2VlYxdjFzMkp0TXVHRWNkc3A3?=
 =?utf-8?B?cmxIT1pVM05ERmpnOVhNUTdDaUJGTTNLSDJqZlRiUDB1djZJWnBSWTNpNkNx?=
 =?utf-8?B?dVltaEs0NnpieWlmVkh1ZkdxN2k4WnovT2VBaHd5OGlxTzZiaS9lNm0rU2xM?=
 =?utf-8?B?bWVDRkdvR3ZEVldzdm1Rd1MzSGJWN3pxZ01iWnJKMGVxaUNYZHRqcnA4TXhZ?=
 =?utf-8?B?OU9GeHdJanNSc2JxY1ZYQ2hJbVpIdDNCczJnOHBjTlZiM2E4TnA5V0lEK3pa?=
 =?utf-8?B?VGtqZS9xaXRRRFRTQ1NWVHJvMDNBenZkM2hNcWZtVDhkOWVWT2laRzNRbVdL?=
 =?utf-8?B?YVpoMEFiRjdLSDBoOHBjU3NHT1gwM0FXbVBNZll4eTMrUGV4TER4WVJiNjVq?=
 =?utf-8?B?WkNVT1Fjdy9NbUlkaVMwaStpSUMrZ2ZqR0ZZL3JPQk9DTWJUTzZKc3ZlRkNw?=
 =?utf-8?Q?qlFfcvmTY6Nxr3dW0l8IILn5XbPWIFgpu59fL?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62396d57-ff81-4b4b-2c02-08df506165f3
X-MS-Exchange-CrossTenant-AuthSource: AM9PR04MB8114.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:45:36.4992 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 61UpmjYSWCv8vrUvt7phTyyFo40a/LvowE+HuSbj8yCeIWFftYlmtlHX8raS5/WKVnZXn8Sl7coig6v6i9RaZ/TFmeV7E0Dcoe7fib4RgpGl6DbOIaN6HpArtmXpkWIX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR04MB9893
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alice Guo <alice.guo@nxp.com>

Define configuration value macros for PF9453. These macros can be used
when configuring PF9453 and help improve code readability.

Signed-off-by: Alice Guo <alice.guo@nxp.com>
---
 include/power/pf9453.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/power/pf9453.h b/include/power/pf9453.h
index f33b839cde0..436798a495e 100644
--- a/include/power/pf9453.h
+++ b/include/power/pf9453.h
@@ -64,8 +64,16 @@ enum {
 #define PF9453_LDO2_MASK		0x3f
 #define PF9453_LDOSNVS_MASK		0x7f
 
+#define PF9453_RESETKEY_TIMER_MASK     0x1c
+
 #define PF9453_PMIC_RESET_WDOG_B_CFG_MASK		0xc0
 #define PF9453_PMIC_RESET_WDOG_B_CFG_WARM		0x40
 #define PF9453_PMIC_RESET_WDOG_B_CFG_COLD		0x80
 
+#define PF9453_BUCK1OUT_1100MV		0x14
+#define PF9453_BUCK2OUT_800MV		0x10
+#define PF9453_BUCK2OUT_850MV		0x14
+#define PF9453_BUCK2OUT_900MV		0x18
+#define PF9453_BUCK2OUT_STBY_650MV	0x04
+
 #endif

-- 
2.34.1

