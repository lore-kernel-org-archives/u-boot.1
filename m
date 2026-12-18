Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5BF606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=G5sKGUrF;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=qjyPom+u
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E78068230E;
	Fri, 18 Dec 2026 21:43:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 53Gf3xNp1mhB; Fri, 18 Dec 2026 21:43:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2F43382312
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797630208;
	b=XkiGhTP0duHbKkMep6GfLV+tPqkYVeBaZwWZ3OTinhweaqWROYJl8EI4uDb4IsmUxsr6
	 aNwqmNZtgfaEfK9AbyeUzmBTL51G+t1edRLghjMJa2pPzWom2Fry+jA1Smv1kSwnPUyiD
	 aksOd+0AnGhbFtriB5FRoAxJNOmzQPEjg3ywbwzOEuJ83dTyoeRRUvVsTsEUePVAKhVqm
	 B+N5U1juMxSNvXNljw4ODAUhgmZVJ8QYG0hQMQe6ugjQXqkIOM48pVdjgfvT5A7a5tP6Y
	 8uKnxKASLRdYydd+tewa+Udi4PWa56DkVMPkZT3XLlZ+9HPi3h5hWCCmkUAOPaT4pmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797630208;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=dVmE0jNhi+GgyP2Vvg0uGh52rAoRt/phsFB3FwCM9w0=;
	b=ogCCWv0bAwc3d34aB7v4kSjXzi9TvXiH+KL1ldoRRGlykSqEUET4n+SPal9Ico/wYY+F
	 XtZGa7vHvwJ1J49VGcG0q2sbP4RHMIDA1ewAZ+PGh8wdf6yS26Lwz6wjSMgbojUO+lb+p
	 ojNn5fpGxECviKd5jcB2jOZKPJqpUQEA3pTIp/rUBYVyfODJPR4scTko0uwl35ibX3gXc
	 TJhkDl1ZNWJ/fqyv0cm9FjEvip2M0X0VS8CMcXCRcT53WI16Zv+IboKqXqa2uXnLt3GBf
	 Lep2BLgGBuKXoFsOZJH5mFTuHR3lgbuHWy+1vNu7uX2yOErr4tM9yScdU8oHrla9h2Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797630208;
	bh=dVmE0jNhi+GgyP2Vvg0uGh52rAoRt/phsFB3FwCM9w0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=G5sKGUrFYI5giS7HJJzmZoiiBrpKss2ClX6kZFqMD4VQigxONnzfW8FYM8HfmRaxo
	 ShJcrrTsNs4FwkACVw4d7GdztZ2OZ5qUny0KFggvzg0CUUDfwNzqRnc2mNAWCHSSaN
	 /ReZf27vH17TBlvV+Y1ANvREGAwl9aFRs+BJ9oT2sOkhJvstWW8r92Pkbxb14FZ+1N
	 pA5bQY9VzarYIPftazQ/QIVwzKfdclWsSmkutfptQfvM/hS0uJOSRTGk465OoyIGXq
	 fD6KGCs6kqV+sj+Do3f93+nM81X+3JQiDVvoz8c3lLtgc+pAYVZInLLughTm8ujHES
	 eLwPjejXVJ5Xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2F43382312;
	Fri, 18 Dec 2026 21:43:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 18AFE311
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:43:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F09E340D48
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:43:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DNIfjJ9hdGcE for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:43:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9964C40D3E
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::3;
 helo=ph0pr06cu001.outbound.protection.outlook.com;
 envelope-from=tanmay.kathpalia@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=qjyPom+u
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9964C40D3E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dVmE0jNhi+GgyP2Vvg0uGh52rAoRt/phsFB3FwCM9w0=;
 b=qjyPom+uh8G9X5ILVgybtisG10OSkHQG0uSNtaj+rU3uG3i/aRTC3IUaRy4G3/WgKKqx66zYF0ioIHjuBvtnRDsz5nD5YZec16tKtc/tybxVU/VaTnD1ezphIUQxfRRfq7OEMVJ5PzI2EsECBYEUyXQwMp+CmP/7qh6I0lIlFmqJGxqdscLhCaBAFo96SguDTmcIy1EeVuU1jRfyzu/03U5xzKVGAhyzgVoIzu14e0F8Vgq4OHto5lqCbaJvSbE+NPMOuvvyGn5CKZFV7ER3AvV6UgfwqYDlh/w6b2KJoer6o40hd5rHbRI4Y9u2Sio60qoSbilDjk2b13fxtwa6oQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DM4PR03MB6208.namprd03.prod.outlook.com (2603:10b6:5:39c::19)
 by SJ0PR03MB6455.namprd03.prod.outlook.com (2603:10b6:a03:38d::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 21:43:21 +0000
Received: from DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04]) by DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 21:43:21 +0000
Message-ID: <c68f1cce-885d-4443-abcc-5675d845db43@altera.com>
Date: Sat, 19 Dec 2026 03:13:12 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mmc: spacemit: Advertise CMD23 capability
To: Yixun Lan <dlan@kernel.org>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 u-boot-spacemit@groups.io, u-boot@lists.u-boot-project.org
Cc: E Shattow <e@freeshell.de>, Anand Moon <linux.amoon@gmail.com>,
 Eric Chung <eric.chung@riscstar.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>,
 Dave Klotz <DaveWK225@protonmail.com>
References: <20261213-05-spacemit-sdhci-misc-fix-v1-0-2b5a5cf58389@kernel.org>
 <20261213-05-spacemit-sdhci-misc-fix-v1-2-2b5a5cf58389@kernel.org>
Content-Language: en-US
From: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
In-Reply-To: <20261213-05-spacemit-sdhci-misc-fix-v1-2-2b5a5cf58389@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4PR01CA0046.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:279::7) To DM4PR03MB6208.namprd03.prod.outlook.com
 (2603:10b6:5:39c::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR03MB6208:EE_|SJ0PR03MB6455:EE_
X-MS-Office365-Filtering-Correlation-Id: c913b231-92d6-4e79-7967-08df5d4fef62
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|23010399003|366016|1800799024|56012099006|4143699003|11063799006|55112099003|22082099003|18002099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: CMsG9QUnIuAfqQ6BgYdkpqQDncaqHcSfhqrNsiiOCRrqu6JcWfgl1+9YytWi3UavvhEb1PS4RcBP2MV6W61twXovmg9DYnosrM1RuSXH0igsFrHqC460NwD7DbZbXR62c3anXgCMXDWWWpOLpdVKvvrXu9Z12K0Hc/hUd0sFrunjA8a1tSCsU4oBt6Du8Bw2PWVM+Fh3RCeQxw2jZWiuLk/t47oKrDkjnw5zrFW9/hlsXQuWj+vw5E0KIdF/7YtCes2CZWhOgXv9VzR0V/+4WrPvy3FFZr4kuK6GHjNEtPlFD88lFoO/OSoGBGVhRgnJIXvXgv5ABgtF47CJOsTVc9x5lQjH7ujb+ZcJizFh1okCY7S0uJDQdgX+Wnz3kpPfAi5k7oTQtZeBWTaCpBvfEQwTs4mL2n1oCqvkE1ENBe1XAZMeYBdFLfz1hY016xNBqwRlJDY7c/9ZoLQ91LPMgcdLRCtxn4qFBUXSJfz8jz/v3T1WgaaAwRxvo94zg/VwN+wsQvl7DiDa4E2fRNZ4Qi6Y9vcawzzWnwmqAV3ZGEl227EKNfw4m1K93XlEoPpTw4ntts93qPZWFCmHfMhmMG6vjkeOJtnIHyuhCQuHI4MTjNs7xa9uVVkHtv6hFV+BDvbz1Rb6g8P/tkSaB8MXkO6dmy2/g5i01RVSzy7V7A4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR03MB6208.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(56012099006)(4143699003)(11063799006)(55112099003)(22082099003)(18002099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TVovcDg1UEgxVXFEeG5QWXN6eHAydUg5b1dCbFp1YmtJWXNkQjZtOWpSakhD?=
 =?utf-8?B?T29GWWRkb2lGMitSWEVMN20wQWtFR0xVdkVLUkxrZm5hdlZPNmhDWVFSbC93?=
 =?utf-8?B?eWZabTJqQ1k5dmE1bUpOS2FubjRoTFN2K2R5SzVxamdzemJ1OEVCR3BnQkxE?=
 =?utf-8?B?bXphSElsYS9KV1U2ajJPK3BET0kzZzZseVFoYWJlV0NYVDJqSCtkeHBUMUlP?=
 =?utf-8?B?aGJnT2tNZEhMWWxiTlMvUU9JUTN1aS9yMTBBL1RxNE5XcDBOQUk5TDI1V3hm?=
 =?utf-8?B?RCtsQlRLMlNKVFJDMFBQYXRGQ2dacFA4Y1NDaktKcE1XNzJOSU52L3dhTHBx?=
 =?utf-8?B?K0FGWFhzb3JtNE5lRkh3T2VPUCt5eEpnbWp5b0pxSm1FM2FMc2xmY2dHelNP?=
 =?utf-8?B?TEdFYzMwNldiekdkUmkvbVVWZ0djUWFBQ0pGU2ZDaWdwakFyN05Ld1RVYXIv?=
 =?utf-8?B?S0dsS3h2aXVjeVhIc0gzbnZ1My94bXRWQUMxMGcrdTBHL0ZWUjdOdnJMWUgr?=
 =?utf-8?B?bXAycmNjdGgyaDhYbkQ5T29jblVCeFhnSUpoQzA4WkIwd3UyeG5JRnVLUHRt?=
 =?utf-8?B?WC9hbVN5ejJNTGZNbFV6bDRYNW9DSUZQcnpOOTNqWm5jRFJ0WFNRRkljem1y?=
 =?utf-8?B?ZXVHcDI5bXVVYTRNb3hxNGtYOG1XNTQyL1R5OHdSZG11SlpXTzFvaEM2Q2ZG?=
 =?utf-8?B?Y2ZXemFwbmNsYjJ6N0orQzI2cktjWkxGaTIyWFZQeE52Q3Nwd01VNDdrT1Zx?=
 =?utf-8?B?ZVFWT3E2eStqMk5yZTJTWktOSVg0V0FyTk1wMURtUnRtU1NJQkFrSGtDQWRC?=
 =?utf-8?B?TlhwSnJ0ZGxXTm1ydmNtZXBQZ2x6bTRUWERZcyt6bDRqMUtlVEhwUmM2UVFq?=
 =?utf-8?B?WTg0aWg2REQ2b2hFY2Qwb2MxalZWdnplYlIzaisrMWdDeDlhc0FKemVtM1Bp?=
 =?utf-8?B?N2R1R2ViWExQSE5NTXJQMVYxTzRTcXIrRjhZUkUxQ1BZempGb3RRWlQxM1Ex?=
 =?utf-8?B?RmpORGhyb2h3S1NtdmlnemJCUFV1UnhneU5QRnB0U042TGVpVVVVQ094Z25E?=
 =?utf-8?B?RVdEODVyUS84Y2FYUVYzYXpRaTRCOFI2aFlONnZqK0JCNU9hUTl6S0s1QXJO?=
 =?utf-8?B?MlJNd2NxUlI5S2VxcnpJMWswUnRPL2VPem15d0VPQ3g4ZEFRcDZiVTBIUk14?=
 =?utf-8?B?N0RaNkVMTXkzNEVjT1AvY2VMNGVNMjIxa2lBYlVRV0JIN1ZHd0JOamYvbWxl?=
 =?utf-8?B?QTVMZVowaTNKZ1FKMHp6ZDM4bW1QR1F0Q0srZzJsNGlySFRDaUowa3lXUWFv?=
 =?utf-8?B?bmNIWUdUT04vQnNPTE1MU0lpYk53RWNzN3dxeE1RLzJUcEo0SzZQcXVMM3gy?=
 =?utf-8?B?OFRLRHRGT3J1WlVQYkdsdGJoYUFoLzQwVGgzTExWSGQ3bDE2UmJzYVFYbm1z?=
 =?utf-8?B?d2IxeDdQUzRjZTlWQk5ObURHTXhJSU9PMXl1Smw4UE5pcUY1UERjYllKbFhs?=
 =?utf-8?B?aFRBdEFBbTJ0b3dNbUJxcGJiUFZ6U1oyc2NlTTh5RFJ0RnJEQndhdlNTS2ts?=
 =?utf-8?B?OEFVa2ZsV2JWRElxNVVpVUZKVFI0MHRNbHNuNFYxc2g3c3l0c0RBblo5dmJt?=
 =?utf-8?B?ekprcTF1bmlGWlNnK1UyTURneEFGVDRCYVZ4Y3lZZEx4MGE1bDRwN0FiR0lj?=
 =?utf-8?B?M2I4ak92WnZRQjlCZFJvVHNTaGF2Y1YydFV3MDdMVndyQU92My9zVFVMdlR3?=
 =?utf-8?B?VVBqbkkzMkE0SlJ5MWF6UllVVTY0YnNGaXRPQVp4bWJ1Ykt2YXZzS1NiUjcw?=
 =?utf-8?B?T1dHREQxdjZ3MlQ0V1JDYUxOQ3VQNTl2cU5MQU5EUm1aMkYyblB5cnhuNmJR?=
 =?utf-8?B?TEhrZ3JKSnh1emwvVUlzQ0dmN3haTXpISXRKWkRoVzVCRTNkWGRWbW1uQU1V?=
 =?utf-8?B?V3QwZ3V4a1NGWTFMWVllTGhFcUk3ZitMWVdYdXZCbEliaEJZYXJZZjNUYVNT?=
 =?utf-8?B?WjVWcTRwLzNMMmNoTnBOeHFxemd4MVBRamRVaUxNZy93eW5sbzFURnZJdUhZ?=
 =?utf-8?B?SFMrL1NtVW41Z3grajZEVFUxdDU2RXFDWlFTRUsvL0wrbmw3VDh5MENzTzdy?=
 =?utf-8?B?VUVlYkZXTFNNQWtLNnZhd0xaZngwV1FuTXplTUN3SG5NTkNIVkFhcHZBaEZT?=
 =?utf-8?B?K0hhdUlvTHBJWGkrYmh6NXFDUjRvYXNOWU1jZ0FJZzJoMFBhSFJCQmQ5TDRH?=
 =?utf-8?B?WlBSdndxbkV4bDVaQzRLWm11OTNHQ0R6WGtPbVUxWWRrK3k0Nk5BVnFKZmdp?=
 =?utf-8?B?VEJWelFTWlE2MzYyR0JZcklhb09MR3Jyd1UzQXVpOEhDUVE2WUlFcUlUMU94?=
 =?utf-8?Q?8a9vZgabhMk8K+JA=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c913b231-92d6-4e79-7967-08df5d4fef62
X-MS-Exchange-CrossTenant-AuthSource: DM4PR03MB6208.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:43:21.6489 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0NCPP8xAhpaTQC6F6PwbOFnMcx6XXmx7d2iTkhnG44XczIwBPwInUU8HCVhp9R2ElX7GTveReAO8jdF2Ob4+ps55Hv2+8yy3RPqBvkBtSBg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6455
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 13-12-2026 12:21, Yixun Lan wrote:
> Advertise MMC CMD23(SET_BLOCK_COUNT) capability, so a multi-block
> transfer can be performed using this command instead of a separate
> CMD12. CMD23 will tell the card how many blocks to transfer before
> the data phase starts, so the card stops automatically once the
> transfer complete. Compare with using CMD12, The downside it does
> not always guarantee the completion of data transfer, as the
> underlying device might be interrupted while data is being processed.

This sentence is inaccurate. CMD12 doesn't affect whether a transfer 
completes.
It ends an open-ended multi-block transfer. CMD23 lets the card stop 
itself after
the set block count.


>
> MMC core will clear this capability for device which don't support
> this command, and fallback to use the CMD12 path.
>
> Signed-off-by: Yixun Lan <dlan@kernel.org>

With the commit message fixed:

Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>

