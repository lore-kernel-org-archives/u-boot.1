Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C54D606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 21:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v/Ka4zJv;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=RA5OGTPZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 577A7864E3;
	Thu,  3 Dec 2026 21:24:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FnglSrp0pmcQ; Thu,  3 Dec 2026 21:24:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 234148649A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796333079;
	b=DkPCzFn/EmhPUamk89i7IryH2QipgrSytwiK9ubsWA1uefR6tdoXh6nI4TEDWT8NwZrx
	 qLNrRHVaU3MFkCBVNB5Z6iUN54RnuDJgOUhULxJw2BtaY5yKfEPkmSXaFgpIyjdlmSpDq
	 bvDoKMoU1UYhPOe524dnQSZeyRHOnT4tp/Nc0Nw7OpPJjcOG6ovk2SlgfqAv5GEqDI63V
	 deoJLihxJPSVEJcZYgWFUCY7vaeLox3j8cUx4lJawBF0TOLbllGB++YDek4mUfR8cUB2I
	 vxbFFQo4afXqBSmf31Y3Zr+fCGYgqlp0Qn62Is1vu9scHamYvn00CGGNmg2l3vFPoGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796333079;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=TYz5XO9VE9yTFqs4W7NHUXx9T3+nrTr8WPpzz7F9thU=;
	b=J3x37KodMlddon9FcFxQ6rw8ZK6u8Q0b1tzD5a82fa4885oyEFtOR519USaX7mJmYwuC
	 WLSsjzEsJpVDEDpEFVdXbXwA+OjxX//IcplO8QnESwcEJ+KqHW4RHbBTZ1QeajEVULyPW
	 QG1aEISpEtQ6g871RThsIp/AOSxUV1lMTVWVxS4gbFoy4DL9J1+ysm9xkqt0lWnFuuTrr
	 ORloQWeg7j3bTNdrSzhxOs6qiKnbocXTxHFJnWZmKB6GyJUFOPA12DoqG2XdkL6iRBPvN
	 hmOJ/+/s1+/FvAR5pJsk4apxaTrotNb9jKftPk5XBeV0nkYzBiDkibX1slT/BXvTQug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796333079;
	bh=TYz5XO9VE9yTFqs4W7NHUXx9T3+nrTr8WPpzz7F9thU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=v/Ka4zJvuQ1O2Toj2tl5KI8QOPD9p1NHA5TgmlbLCktIKxP1fCho72IldC+Afb89N
	 7jMy75aKy88b5ZWN6UhHwNOSuUtDaaakZHfpWVJIlHRU0I9ENr34e6MtyG/U2OoUhb
	 GYPy1Gvpn0SYw57243Ha3q68VNawUbRFWbR1reciA76y6QlduNzCO1kGcMUdKVC1NH
	 okrQQ8gK6a6S4O/EsfuB1MKrwmfA/rh5A/GpOUslK3GhhUvBGIGXHsi4/xvxgQWA0t
	 ysdLim9ujiTH95c0Bu1x45gbThl1Wxwv1ayhF5OJTF9FRVDDSrGVUkmPcm81jKy4Y5
	 nQDeRQkEeRT8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 234148649A;
	Thu,  3 Dec 2026 21:24:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F3CCA39B
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:24:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E5EB8616FB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:24:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YtC7Zjm-O-iy for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 21:24:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3294460E63
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=RA5OGTPZ
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3294460E63
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:24:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TYz5XO9VE9yTFqs4W7NHUXx9T3+nrTr8WPpzz7F9thU=;
 b=RA5OGTPZLMxO5gaIx9bmhIAqbYg3nSp53AS+akfAVG4FEopIT3R5ivfRLYV189JBJS+rn/Pyp5SdNGI+vaWfc/Q3atzYefiM9k07wm0sWxIEbU4mgZjT98Dwd1ypzcuT2TA+ZiGk7hfdYuWXCgiiyV3wgpWEqCl2tazhat46Cks=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by GVXPR04MB11689.eurprd04.prod.outlook.com (2603:10a6:150:2e5::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 21:24:29 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 21:24:28 +0000
Message-ID: <6413d7a0-345b-4b6b-aaf6-4c3b9a427957@cherry.de>
Date: Thu, 3 Dec 2026 22:24:26 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] binman: test: only run OpenSSL engine tests when
 engines are supported
To: Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Quentin Schulz <foss+uboot@0leil.net>
Cc: Philippe Reynes <philippe.reynes@softathome.com>,
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>,
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>,
 Enric Balletbo i Serra <eballetb@redhat.com>,
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Marek Vasut
 <marex@nabladev.com>,
 =?UTF-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>
References: <20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de>
 <20261203-openssl-no-engine-v1-3-bf7928ad90ac@cherry.de>
 <CAC928HYC9Z-s0ExOk91jcux3NskMz=3FRcLUezo0gJMtYVwtzQ@mail.gmail.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <CAC928HYC9Z-s0ExOk91jcux3NskMz=3FRcLUezo0gJMtYVwtzQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI4PEPF000001CE.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::84f) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|GVXPR04MB11689:EE_
X-MS-Office365-Filtering-Correlation-Id: 40fddc17-5d9c-41a1-0a9d-08df5183d018
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|10070799003|23010399003|366016|11063799006|4143699003|6133799003|261009221727099003|261009221227099003|261009223027099003|261009220027099003|261009223327099003|22082099003|18002099003|56012099006|10067099003|261022075727099003|261021121427099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261021135927099003|261021123027099003|261022105027099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: aBKQA1JjGX1mAMRzRxdJRjPDBSRhkPpw+FIuZgC7wvhxGNvg/cOAX/39bwEGVx3Cm8r04iSwK67KRdxHsRop8PSCpRllHJ3RxUWd7Gy4UQVlgIdAba89khDtK2kXS5RlYk+1v3qK9xqS4mNPV7oxbHiWhsXtXrui1oaeEcxLCbts9+Dd7DRu66SeEgaNX/imqZUNt7oFqpK2qZt0M3a7W8yeg88S2xi9eZtZv7UjL62p5xya8+aGPMW9fHImQB7ArrZptX5X2d2xmjGNS+Ux/uZIuTQeflYjSLD1BeKFGd2LeEeRagRZfg9KMhMi0XHoFxBUbbynckLmoWaqYDZcuK8MSTflrbkfifMyauKDti966LaI+JdMc3TFqVNayrpY9ig48NXINJX+Mwd5xDx+7k0C9BPJYSoWqc26K7YfIzAPzi7FTkny4gkrc0g25ztu748TkwwApzzPhYvxyo5SttIJCSXjK755MQJHHpnpJapNM91+Ou0ZRnEv2gmDb4qttvzzu+oXY+JoC23+VhM2h4KeK5ta2s8hs8/+gq76GOZjgFLEC7o8JJUqXqZ6wpjTrwOUzONmeAEZ3cY8lrAMyN6aEIVrK7VfSUaKusX4mu9YD5F9+Ag3tOJhpCl+MJnIIsHLAy9UYlVECXtWYpJ8AlT/MsC70I+LGzdK7gVt7VU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PA3PR04MB11153.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(23010399003)(366016)(11063799006)(4143699003)(6133799003)(261009221727099003)(261009221227099003)(261009223027099003)(261009220027099003)(261009223327099003)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021123027099003)(261022105027099003)(261022115727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VjFodFdkSnNuZEN1eStZM1o0N2ViVkpKZGI3eS9hM283Q1Q1YXNNR3h5czgr?=
 =?utf-8?B?OVZLUHRpOFVYYVFhZVhzOG85NzY2SHVRTkdWYWluYmlsZ1NNOENMSDRYR29q?=
 =?utf-8?B?Vmx0Q1pab2xVeTlUaURSM09OV2hUUEdVZU1mQnN3dDV0VUxKV3Y0WmRFQ3BC?=
 =?utf-8?B?QzMxa0pTYXg2NDhoZXE5dVFFdWxzbFB3N1VEM3ExTnBYK0lGMFNsUlpVV1RV?=
 =?utf-8?B?UmpDNm9TckU4K0lqVFJvNEFNT3BzOXErYTVVN3NmSlh5QVdybjlMKzlTUTlr?=
 =?utf-8?B?SlJzTHVQWDFIWTlvTkRLaE54VDV0ZXNodHJMV2ZyWVVFWXRYTW81bENab3B6?=
 =?utf-8?B?YitUQzV2RFB4eCtGMmV4NmZLOHhZcmVKcmZJZDBCYXc2cUw5R2xzWVMwSDB4?=
 =?utf-8?B?ODRqbHhjZSs4Zlk5ay9WWlhPVnVqZE4yKzEwZHI4Vjhwd240YUFUYUthdlhS?=
 =?utf-8?B?MnlKUUJXRHROV1hoRWd1QWg4ZVFkTmkyOUZCcUZ5d2VOSEhOWHR6WmM4TERp?=
 =?utf-8?B?R2pOU0xTeHoyRlZTcVpHaG5lY3o0SmJWZ3d4bzlaZkJiRE5qb1pUeGVVS2k0?=
 =?utf-8?B?UUIxY3RWbjFkMFNQRmJ4QTdBMm1JRG04SmRYZXFNcWNuL045YUQxQlFWVFlj?=
 =?utf-8?B?T3MzY1RtTjdyQml2a3N1WFVEZWlEQlcrWWY5YmZxTEU5ZnFzK1hXS2dEWDBx?=
 =?utf-8?B?N3RQRU1hN1hiTy9KR1FKQjZ5ZTAvdTRTcnMrRTFwaXUwL0pJZEVTbU9wSWtw?=
 =?utf-8?B?T1BtM2F0RFJNeEd0MU0ybjVySGRwMjdGcVIyaXNBQThuWjhldHhjTUtIOGpY?=
 =?utf-8?B?VXpiZVk2SjNsYlNnVVBCYW8zNHJjQkk0Y2V5RHhHdnFKcVBZUk4vK0xmb2ww?=
 =?utf-8?B?MEFPSUh5cEdMaEJGUnV4RDQ1ZVBjd0RjRzdQYjZZaEdCeWRqV0IrVFF0N3hK?=
 =?utf-8?B?US9OZmNrNWNoVGZYUWhLK0FwV0pjQTVFQlJHb2t6REsyTUttOTJ2amVudTA2?=
 =?utf-8?B?MTlMTDhpcUZvekdDK3dUcXFwQWptYlpURjBTa2ViVVhkbDRiQXI1RXZzeW0w?=
 =?utf-8?B?dTBqMWc2dXg3ZTFRVDAydlNUMy9IS3EvM3RURHEzR0tNdnk0MDZwREI5WjFQ?=
 =?utf-8?B?Qk5ldDErNXZTNVF2Rk9OTHFTWG9Cb2V3U1FZSU9nOXRQS2p0OXJnZVJrZEQr?=
 =?utf-8?B?cmxSYllmZDUxSDFZK0kyRkxkWW84SnN3RDdEZ3ZZQUZEcXRmVHNGKzVOL2gy?=
 =?utf-8?B?V3ZPelY5MlNsWkdkTlhWU0pFZGNVdElWQ01MN0s4U0xFYVFDWEdrSEJ1YWJi?=
 =?utf-8?B?RVE2TXlWcGZZQzNub0pjeDV4UXduRTdYd09GWEN2VnJpMEJXN0M1ODg0VmMr?=
 =?utf-8?B?NXJ6eWN5aGZocU5IK3RBOWRHaVpqbXZUUEJRZis1ZG9mVjFVUkpwWUNScy92?=
 =?utf-8?B?azB5KzdjdWhXYWpYVUluVlU3czVicE4yaXJWaURQN1llVXllWTdQQmVkQXJ6?=
 =?utf-8?B?SUw0T1djaWVCcFBrMi95YW1UMWZueGF0WkluUys0bUxSRHZ2aXptSGJCcHFZ?=
 =?utf-8?B?RlpnUzNEaUZ6Y21ISFBLcXA2OVpERUV5QWM3VTIwWjFvMGIvNlY3K05qd1oy?=
 =?utf-8?B?Nmd0VWNzRVVWZ0ZEcW5CWUx1amRKaUJVOFZjRnpWakxRSDRuc1ZZWXM3YXNW?=
 =?utf-8?B?aVF3U1cvd1hTNldRVkhsQXhVTVJxaGcySlNzYThhYVIxUWVMRng3eWtyNzdM?=
 =?utf-8?B?dFdpSEJjbzhXK2V6RVZDL0JWeUNFc1N0dk5HZlR3bjVpbXZwRmhzL0FPRlVI?=
 =?utf-8?B?WHhDdDlCMUJOQzV4ZjRhVUtIRUhrYU5LSnpOV0FQN2djZkFaZzZ1NE5kZmhv?=
 =?utf-8?B?c25ZbWdiQWthbVNUbnpBaGxUMHpHem9UTDRGekFBeUwwZlBRRU5KUC9zTE9h?=
 =?utf-8?B?QkRmeUNZLzBJaTlkaTZVN1NyZ3BLZlpQcThxU2ZyWTFGcHpUVDVDYW1TYjRW?=
 =?utf-8?B?YVJaTnBYWTNXbXdpTGRtWTRYYTlsQ1VPL216eVcwNlN3UlNDbk5idDBFR1NP?=
 =?utf-8?B?M3ZJSGVib3kyNGFkZldGd2hUS3JiQTR6cHUvd2k3WFQraC9JK0xIbHN5c2FZ?=
 =?utf-8?B?UEJxWXU1dHBZNmpsWGRuNkZzOU9FbHdzS2w4VEx0Nm41NVJsK1dnVDM4V0Qw?=
 =?utf-8?B?am93R2xIVEZXeXVYVWt3Z05zb1Y4K2EyWWRBWGRIR05CZWVzNzVpM1ZhSlVN?=
 =?utf-8?B?c05sM3VjRklrMFRBTEo1cHFPVGhoS2RGaktzOEV4cGRWeXpjSklNUUFndHZa?=
 =?utf-8?B?azBNRUtYUUJxWVR0eUY5ZTdTMVFuVEUvN1RjbFlXRVpvNHl2b2o0OTNlVHQ0?=
 =?utf-8?Q?iEuDb2sTRZ5fJbgQeEWfw1dWJGOGB7lCOp7ZAKDvzAuvH?=
X-MS-Exchange-AntiSpam-MessageData-1: 1G4aVjy4i4ntNkEzqD86wz+SU4HUbWqYHMM=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 40fddc17-5d9c-41a1-0a9d-08df5183d018
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:24:28.5857 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Yibv9rNFg/vuzZO4sGrsy8MBQs/qbFcjKUR915d5DqvRxHiyduKlgHoGgh1u4ZSb5NJiMAyFgH5RLbiIwT2DhYBvaEhaHrXobWE/opg+yMo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB11689
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Massimo,

On 12/3/26 6:10 PM, Massimo Pegorer wrote:
> Hi Quentin,
> 
> Il giorno gio 3 dic 2026 alle ore 10:57 Quentin Schulz ha scritto:
>> From: Quentin Schulz <quentin.schulz@cherry.de>
>>
>> We have tests making use of OpenSSL engines, and they depend on engines
>> being supported by OpenSSL at build time both for compiling our dummy
>> OpenSSL engine but also for mkimage to be able to make use of engines
>> (via lib/rsa/rsa-sign.c).
>>
>> This is an issue because OpenSSL engine support has been deprecated in
>> OpenSSL 3.x and is removed in OpenSSL 4.x. This is an even bigger issue
>> because Fedora decided starting f41 it'll not ship openssl/engine.h
>> anymore by default (one needs to install openssl-devel-engine) so the
>> binman test suite will fail when attempting to compile our dummy engine
>> or when trying to sign with a PKCS11 OpenSSL engine.
>>
>> There's a bit of a dependency issue because *technically* Fedora (41-44)
>> still supports engines even though it declares it does not, it just
>> discourages you to *build* software with engine support (you need to
>> install openssl-devel-engine to work around this). So you *could*
>> theoretically use engines for signing FIT images, provided you have a
>> lib/rsa/rsa-sign.c (via mkimage) compiled with support for engines.
>> Considering we build tools in CI just before running the binman test
>> suite and that I'm assuming people will follow this to run the test
>> suite (I do), I made the decision to have mkimage and binman come from
>> the same U-Boot tree and thus trust what Fedora tells us is possible or
>> not by having a small tool follow the same ifdefery we have in
>> lib/rsa/rsa-sign.c to gate engine support.
>>
>> Note that I know binman tests isn't the right place to test mkimage, but
>> the signing infrastructure already exists so I'm abusing it right now
>> for that purpose, until we figure out a better way to test signing with
>> mkimage (without needing to run the binman test suite).
>>
>> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
>> ---
>>   lib/rsa/rsa-sign.c                           |  1 +
>>   tools/binman/ftest.py                        | 30 +++++++++++++++++++++++++++-
>>   tools/binman/test/Makefile                   | 13 +++++++++---
>>   tools/binman/test/openssl-engine-supported.c | 12 +++++++++++
>>   4 files changed, 52 insertions(+), 4 deletions(-)
>>
>> diff --git a/lib/rsa/rsa-sign.c b/lib/rsa/rsa-sign.c
>> index 82dd161155ee..c64344946ea3 100644
>> --- a/lib/rsa/rsa-sign.c
>> +++ b/lib/rsa/rsa-sign.c
>> @@ -19,6 +19,7 @@
>>   #include <openssl/err.h>
>>   #include <openssl/ssl.h>
>>   #include <openssl/evp.h>
>> +// Keep ifdefery in sync with tools/binman/test/openssl-engine-supported.c
>>   #if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE) && !defined(OPENSSL_NO_DEPRECATED_3_0)
>>   # define OSSL_ENGINE_SUPPORTED
>>   # include <openssl/engine.h>
>> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
>> index 567ffa96b2b4..73551929bc84 100644
>> --- a/tools/binman/ftest.py
>> +++ b/tools/binman/ftest.py
>> @@ -8472,6 +8472,13 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>>              OpenSSL Engine"""
>>           if not elf.ELF_TOOLS:
>>               self.skipTest('Python elftools not available')
>> +
>> +        ossl_engines_path = TestFunctional._elf_testdir
>> +        try:
>> +            tools.run(ossl_engines_path + '/openssl-engine-supported')
>> +        except ValueError:
>> +            self.skipTest('OpenSSL does not support engines')
>> +
>>           entry_args = {
>>               'of-list': 'test-fdt1',
>>               'default-dt': 'test-fdt1',
>> @@ -8483,7 +8490,6 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>>           self._MakeInputFile('dev.crt', data)
>>
>>           test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
>> -        ossl_engines_path = TestFunctional._elf_testdir
>>           # Make OpenSSL find our dummy-rsa-engine engine
>>           with unittest.mock.patch.dict('os.environ',
>>                                         {'OPENSSL_ENGINES': ossl_engines_path}):
>> @@ -8545,6 +8551,17 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>>           softhsm2_util = bintool.Bintool.create('softhsm2_util')
>>           self._CheckBintool(softhsm2_util)
>>
>> +        # Technically, if we get an mkimage from the distro built with engine
>> +        # supported, instead of building it ourselves, and there's a pkcs11
>> +        # engine package available for that distro, this test should pass and
>> +        # not be skipped. This corner case is however difficult to detect so we
>> +        # just skip this test for now.
>> +        ossl_engines_path = TestFunctional._elf_testdir
>> +        try:
>> +            tools.run(ossl_engines_path + '/openssl-engine-supported')
>> +        except ValueError:
>> +            self.skipTest('OpenSSL does not support engines')
>> +
>>           try:
>>               tools.run('openssl', 'engine', 'dynamic', '-c', 'pkcs11')
>>           except ValueError:
>> @@ -8620,6 +8637,17 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>>           softhsm2_util = bintool.Bintool.create('softhsm2_util')
>>           self._CheckBintool(softhsm2_util)
>>
>> +        # Technically, if we get an mkimage from the distro built with engine
>> +        # supported, instead of building it ourselves, and there's a pkcs11
>> +        # engine package available for that distro, this test should pass and
>> +        # not be skipped. This corner case is however difficult to detect so we
>> +        # just skip this test for now.
>> +        ossl_engines_path = TestFunctional._elf_testdir
>> +        try:
>> +            tools.run(ossl_engines_path + '/openssl-engine-supported')
>> +        except ValueError:
>> +            self.skipTest('OpenSSL does not support engines')
>> +
>>           try:
>>               tools.run('openssl', 'engine', 'dynamic', '-c', 'pkcs11')
>>           except ValueError:
>> diff --git a/tools/binman/test/Makefile b/tools/binman/test/Makefile
>> index 783bb4f62cd0..81a303ad2434 100644
>> --- a/tools/binman/test/Makefile
>> +++ b/tools/binman/test/Makefile
>> @@ -37,7 +37,7 @@ TARGETS = u_boot_ucode_ptr u_boot_no_ucode_ptr bss_data bss_data_zero \
>>          u_boot_binman_syms u_boot_binman_syms.bin u_boot_binman_syms_bad \
>>          u_boot_binman_syms_size u_boot_binman_syms_x86 embed_data \
>>          u_boot_binman_embed u_boot_binman_embed_sm elf_sections \
>> -       elf_sections_tee blob_syms.bin dummy-rsa-engine.so
>> +       elf_sections_tee blob_syms.bin dummy-rsa-engine.so openssl-engine-supported
>>
>>   all: $(TARGETS)
>>
>> @@ -89,8 +89,15 @@ elf_sections: elf_sections.c
>>   elf_sections_tee: CFLAGS += $(LDS_EFL_SECTIONS_TEE)
>>   elf_sections_tee: elf_sections_tee.c
>>
>> -dummy-rsa-engine.so: $(SRC)fit/dummy-rsa-engine.c
>> -       $(CC) -fPIC -shared -lcrypto -lssl -o $@ $<
>> +openssl-engine-supported: $(SRC)openssl-engine-supported.c
>> +       $(CC) -fPIC -o $@ $<
>> +
>> +dummy-rsa-engine.so: $(SRC)fit/dummy-rsa-engine.c openssl-engine-supported
>> +       if ./openssl-engine-supported; then                     \
>> +               $(CC) -fPIC -shared -lcrypto -lssl -o $@ $<;    \
>> +       else                                                    \
>> +               touch $@;                                       \
>> +       fi
>>
>>   clean:
>>          rm -f $(TARGETS)
>> diff --git a/tools/binman/test/openssl-engine-supported.c b/tools/binman/test/openssl-engine-supported.c
>> new file mode 100644
>> index 000000000000..08527ca9cf88
>> --- /dev/null
>> +++ b/tools/binman/test/openssl-engine-supported.c
>> @@ -0,0 +1,12 @@
>> +// SPDX-License-Identifier: GPL-2.0+
>> +#include <openssl/opensslconf.h>
>> +
>> +int main(void)
>> +{
>> +// Keep ifdefery in sync with lib/rsa/rsa-sign.c
> 
> Is it possible for a binman test source file to include a U-Boot header file?

It's just C code in a single git repo, so yes.

> Or is it avoided by any design rule? If possible, I would move the definition
> of OSSL_ENGINE_SUPPORTED and related ifdeffery into a new dedicated header file
> to be included by both rsa-sign.c and openssl-engine-supported.c as well, to
> assure what the comment states.
> 

Yeah, that seems smarter to me indeed. I've quickly tested with:

diff --git a/include/u-boot/openssl-engine.h 
b/include/u-boot/openssl-engine.h
new file mode 100644
index 000000000000..87f8a68549f3
--- /dev/null
+++ b/include/u-boot/openssl-engine.h
@@ -0,0 +1,7 @@
+// SPDX-License-Identifier: GPL-2.0+
+#include <openssl/opensslconf.h>
+
+#if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE) 
&& !defined(OPENSSL_NO_DEPRECATED_3_0)
+# define OSSL_ENGINE_SUPPORTED
+# include <openssl/engine.h>
+#endif
diff --git a/lib/rsa/rsa-sign.c b/lib/rsa/rsa-sign.c
index c64344946ea3..6556fd9d7893 100644
--- a/lib/rsa/rsa-sign.c
+++ b/lib/rsa/rsa-sign.c
@@ -19,11 +19,7 @@
  #include <openssl/err.h>
  #include <openssl/ssl.h>
  #include <openssl/evp.h>
-// Keep ifdefery in sync with tools/binman/test/openssl-engine-supported.c
-#if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE) 
&& !defined(OPENSSL_NO_DEPRECATED_3_0)
-# define OSSL_ENGINE_SUPPORTED
-# include <openssl/engine.h>
-#endif
+#include "../../include/u-boot/openssl-engine.h"

  static int rsa_err(const char *msg)
  {
diff --git a/tools/binman/test/openssl-engine-supported.c 
b/tools/binman/test/openssl-engine-supported.c
index 08527ca9cf88..5be677fdead9 100644
--- a/tools/binman/test/openssl-engine-supported.c
+++ b/tools/binman/test/openssl-engine-supported.c
@@ -1,10 +1,9 @@
  // SPDX-License-Identifier: GPL-2.0+
-#include <openssl/opensslconf.h>
+#include "../../../include/u-boot/openssl-engine.h"

  int main(void)
  {
-// Keep ifdefery in sync with lib/rsa/rsa-sign.c
-#if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE) 
&& !defined(OPENSSL_NO_DEPRECATED_3_0)
+#ifdef OSSL_ENGINE_SUPPORTED
  	return 0;
  #else
  	return 1;

and it seems the tests still happily pass. I'll go with that for v2, 
thanks for the suggestion.

Cheers,
Quentin
