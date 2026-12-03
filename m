Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4398D606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 03:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gXQ+PtC8;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=fLY0p43c
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 72CE4870B8;
	Thu,  3 Dec 2026 03:51:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j4wApKON4T7K; Thu,  3 Dec 2026 03:51:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5003A870B2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796269911;
	b=kuzDm9pqJq1Mu/xhel/Zm4i3+tygZVLovnLkLMnQrN0q7VZd9bdUrTtJPEkCRCVOeDOR
	 3EVQM71sn0gc9F9IlBn4kZi15M7rnfnc+Epn2Pp1tI4de3btYWr63/xS6Y1oVDI231xKh
	 vXo6IqeIP51UT1oSdS/+7sJ5t92cbtxs0v6NBo764K3dSyJBNRz4RrMGBmVlWdCFrgUr9
	 5X08JgWQSpYDapRM/9UKPR1ZXVeMbKD0+b7FYU//peZcVreET8JDF9tudBk0Hyikgfzjr
	 U8gh7MpOyZuDruqPej5Czk32niq8OMQ1uFAyfHTYuPMCHRygb6AonMeP7LxZck7IzzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796269911;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=3m8nxfAyTvrSYUiiqprhRJNXuNi2IIbJKlR7HENavHA=;
	b=B2pUxQ3+jelygeWRumdS8AjjmvFYhdIwgEQ5X+hSLb00CdI/JVcTjIro5DHdGw19j8S9
	 HfSi+cUi2NfTVm2cDyUX/Que0vizu8LefSiu5jZuBA/wKLderW0IReMYtoOpXqZGbOLBM
	 BkMz7ea2v37a805UaldW3HKo2/GXcNS69cOrOssnIosyXNZvRrC8XXww5fvd/P3voa4EU
	 eUm9Vzna2yc1zbFSpGWZ3PIEA1gAMuwUpPrQd9Bba3vRx2bVp+LANM56OOtufCb3a/gGh
	 TrM5vBQGmq0KAe4pCJ35pjjiaDlG7TKS+vqFdyE/dbBfTueXoT40ctxt0k04SivoqFw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796269911;
	bh=3m8nxfAyTvrSYUiiqprhRJNXuNi2IIbJKlR7HENavHA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gXQ+PtC8b1Rk8jFeq2N1qNWlo/y2jGsiBuAAi2ecGsWLwjecZ8pCCFeshKgd0ARjr
	 GokydxpgyX1J9JBoGm6u/2xipLGIrum33AO1ivRIC9hOMfyGeAq8cj+JP+Y4s5eIec
	 IcyvrB3AtwQCgnc9g1uEtDoCkT0e1CIqaDxB+NSkh6R/y8i44e4RwA9J96JkA7ocRi
	 5SBXCB2gLxbvMwwcwzXTh3xogDb7NGHpRQUhXNd67e8cwdC412/NYihnmypUuOpCNJ
	 5A+P9iXfqMy+SBDe78tXzCKkZ0Q295+xWHETAYzTi7POQkwN9o1IuAirQRGMOw9oBG
	 3WGuq/QpghY5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5003A870B2;
	Thu,  3 Dec 2026 03:51:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 004B940D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 03:51:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E627E400DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 03:51:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 17TBroJ0aIYn for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 03:51:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 396114009D
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=w.egorov@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=fLY0p43c
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 396114009D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 03:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3m8nxfAyTvrSYUiiqprhRJNXuNi2IIbJKlR7HENavHA=;
 b=fLY0p43cUtaVWC/K3OZsCvqpzCoVMXkmQim+TW9Vh40rygL/TMnOs1dWdW0oZuhez2rAyAQWMGJ0NLxeYr1ZMxE+Z+xoRZzdhm5m8nQmIVqJ+ZvNZcVxpD96W3eU+ENj9cUvuh65IXWlWxpf3MGp0gsLdoOc1GHebaKEfArq3AB464KoBOwsXXqcRTUsxrclwtF0hSO9vYCO8p451mLGaqNsqR2rSifWLza75gGTB9VTaSSi7U2U/740HTzFgDuSb6DzFjaP89M3nMdc+Omb4RHvwpDQ3KTbDdfyddpFXnj4sI6PbVcCB2or71YqBteTDDzLisudY2vItXIMNa4o2Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=phytec.de;
Received: from AS4P195MB1456.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:4b3::21)
 by AM9P195MB0934.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:1f1::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 03:51:40 +0000
Received: from AS4P195MB1456.EURP195.PROD.OUTLOOK.COM
 ([fe80::295f:9a59:b66a:621a]) by AS4P195MB1456.EURP195.PROD.OUTLOOK.COM
 ([fe80::295f:9a59:b66a:621a%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 03:51:40 +0000
Message-ID: <34b3b8e2-6c96-4d4c-9c6c-2585e5d77128@phytec.de>
Date: Thu, 3 Dec 2026 11:51:35 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/6] board: phytec: k3: Make k3_ddrss_patch SoC agnostic
To: Dominik Haller <d.haller@phytec.de>, Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, upstream@lists.phytec.de
References: <20261201004644.381033-1-d.haller@phytec.de>
 <20261201004644.381033-2-d.haller@phytec.de>
From: Wadim Egorov <w.egorov@phytec.de>
Content-Language: en-US
In-Reply-To: <20261201004644.381033-2-d.haller@phytec.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO2P123CA0079.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:138::12) To AS4P195MB1456.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:4b3::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS4P195MB1456:EE_|AM9P195MB0934:EE_
X-MS-Office365-Filtering-Correlation-Id: c8c08c32-5fbe-459b-3dc5-08df50f0bcf8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|10067099003|56012099006|261021123027099003|261022105027099003|261022075727099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: B7rKUS+efi/CI0fLjo3WuxSFXnUExZMxK5ZJOIs9yOwwF02LgRE7Bb1w296EiDAaNDn5cpKqPFlmj8DCPerVTlbRKq/uCnrwiH7cYa2doTk83CYoR4PTfLyYi1miSZ2J75hGmd/PFP/Yg8xDGsSHcItwl3dal7z3D9mp+VliX6nFn3C6vhz/Pvz+K7uq27rSdxuroTJ1txRqdjDtN6ocEDq7kOMUNZxZ6CN8A+BvDt3VCVtwDd0XmHCLvvmhypYLu6ypkzgUeUV1ryaacYsjCjBRvwVMcTD8RO242SiR60AWjI/AbJ0Bi/pXtcS1U8uReAHMkNyqBUZRFkOQXF0WpKdBRkrMRv01zJrvBxBm3awEJJRNeJ0wA7Q6f3wa2xOKxDzhok5YvPZFcsQc0K57FmnaGgBRIShoqTylRitUhUxqB1XWA9xf002WqghIOT4kYxK740asyI/6NvZvFGfHIXShHV9aKGff9b62MGjQ4dn9wCgsB94KiPOQuguWe/xGbWZcSo36Bpw+EWUogtwyeuI9LaOojbU3Yo5luYGloYNldrGVSa2VaivYdUWvFl3rJqiH50/W2+iKWOdCJR5Wneoch3SJzu1PUONLr9+lEBxSOpGFgkV266AptCVJirWFt1DDK/bWo4cVV76OXbtNzS8+RdkMcsEHA1wEObN6yOQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AS4P195MB1456.EURP195.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(10067099003)(56012099006)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q0p3NElZQ3RBWjdlc3BsdEhEK1EwaE9nM3hCdlNXZXI3TkhieVhqelRkV0tQ?=
 =?utf-8?B?N1pML3J1Znc1bGlGejJCeWNRRGJZWXc1VTdiS0J0V3psWk9oYjJsZU4wanhz?=
 =?utf-8?B?Vm5jMWtGOUVPaFFnSktXUEpqQzlETE1kUUJ3L1REeUEvdnQ5eE50dlE4YUYw?=
 =?utf-8?B?TE42YVF6MFEwcTRRNmtXV2JwV1A5TXYxSUZnaVZKMFM1VFZkUm1JTkprN3or?=
 =?utf-8?B?SlZCZmNOS2NNbWRHWWtjQ09iSWJpYkxzbFp1UTFjR0NJRVM3Ykt0NWowZ0p5?=
 =?utf-8?B?Y1ByR2RacVFVK0tuVExZYzIzTGxMMjdZaitmckJWVmR6UlEveVBCTnN4MFJi?=
 =?utf-8?B?M2lYSVI3eWljVHAxNEV2YngwcExnSlQzMGN1UDhWYU1nbkVROFRsdXFPdXFk?=
 =?utf-8?B?Rll4THJEZWFvTm5GVHlDK2NVdytjcDB3eGdNZ05iNnJqNXV4R3F2WSt5QWlK?=
 =?utf-8?B?TUF5T2RjSy9NL0h1dGFpaGxuNnV3R1hSNzJMcXhnRDlVaGhBWVllT2lRTWow?=
 =?utf-8?B?WXdNVkN5MVpReStlcWdzZU9VSWJJbCs5NVpvSzIxVytxRnVLQWlDQWdCSnRj?=
 =?utf-8?B?UlM1VnVacEtNbDE4Wnhicjd5dkhaQjhnd2s2YUlrMlNOamVNcE9EaG1GQmJN?=
 =?utf-8?B?Ulh3QVJnU3ZOajdDTTE5c0Y2SnJjM1VTWjZUZVFNMGtDQWd2YUxCdG4vdG9o?=
 =?utf-8?B?SlZSaDlUbTQ0K3ZMaHhpUjNYaGlaUDh3SytGQkEycHcwU0phMGtPalZXOVNF?=
 =?utf-8?B?TjRCaDFVRW9VMFNYTVpyendnQlkvSElyZEJ2VHp4TmhyZnRsWUpGRFh4a2FY?=
 =?utf-8?B?ZlVzWHNpYWorNHFqZG5iZUQ0NytnR0ZVcGN4VHpZcStFNDZpMGVKRjU1bjcr?=
 =?utf-8?B?SG90QXlLdk5BYnZLYVNPWmRqM1RIcmJBeU92NEZHMEZvQTFEajJWNU9vcWxm?=
 =?utf-8?B?WStYMkpPeUxDWk1yQ0FmRWd0VjRQS1VZS3ZtRU42NWpoWE9odW1hUUdUZnNh?=
 =?utf-8?B?Rms5V1k5RmE3UHZqK29JMEhZdmdPZ2lhTkMxY0NBN0l5MWNiVUd1bXZKbVN6?=
 =?utf-8?B?VkdmajdBeHVYYXVma2xBNHZ5MzI0UytMZ29mQ3Bra3RjamEzRnM5dDVBSjJy?=
 =?utf-8?B?UkFaU0p4ejUyTnlRWHBIZUhEMjMrQ0RVVlUvNEViSEZTc2xqOVo3cUJISjFQ?=
 =?utf-8?B?NURRdzZFM3dPMCs3bXNqeE12UUhHTDNlMzZQSkRURWxObFdwUmNmUTIwMmF4?=
 =?utf-8?B?RFRoMldFSS9MYWg1WGVhMDNrcHZIeGNXQUxSc0lqZk1CdnY4Z3RRMW1PMkhG?=
 =?utf-8?B?QnZBb1gxNGVMZGFkeEE3TVZDcW5vSk01NUxJVVpZNHM0ZUIrRTJxYXB3NnZn?=
 =?utf-8?B?YlVweWtXRExNRm0ySWkzSHhQSlQxRDQzVlVCc2srbkdwZTFtUzVkaC92QnFw?=
 =?utf-8?B?WUdNd0NHVHRVVjRyZjZBYnpFYlBTb2V3dHltUWJ1OW4yWnZwN2tzSGF1QjFo?=
 =?utf-8?B?cEVYckpKeno1MjdCYitYaUc5dzcrOWNRWFlOZk9DY21nZjIzSUlwN0o5UVpY?=
 =?utf-8?B?bGNRQ0VRbU5YdWVVa0pyQ2RZQXZheTYvTncwaFV1Y0VKU3hRcW5PYjBZRzZ6?=
 =?utf-8?B?aVQwOWdWYTRkYm9uUlg5QkFFK0VRZjZ2QVZVaWU1UUFMR1BvOFRQNTM0VnpC?=
 =?utf-8?B?UFFXQTEzOVQrYWVIbE1PR1FidEhOOEp2eGc2bzRkRGpsR0ZmZjU2eCtmLzJQ?=
 =?utf-8?B?aFlSRk1hWGxHcWJKYTJxZFV3Vy83OHdxRXJNMEpVelovQWxKYzRKU1JLbXY0?=
 =?utf-8?B?WC8xNTd1WkNqaUFiNVRQQjBrNlNjVlMzaFlhanBBWWs3Y3lzRTZYUTN4ekpt?=
 =?utf-8?B?ZVVNb1FaVkhNbDArbkt1TDBEY1FtbWdqSGFHOGFVcDI0Y0xieVpTY3paVEp3?=
 =?utf-8?B?S0V2dVdXWXo5UzEzTzZGa2Jyc0laSWp2dXZvU2xzV21ucC9Fc0NrSVVmNEd1?=
 =?utf-8?B?cndxOVp0Q3hBZVl1Mnd4RDZnR01xa2VLUFR6L3NyVVExWklQZTN6dnlvd1c4?=
 =?utf-8?B?bzZ1MW9SWWpncnVDZUtNbFNvR0p4ZEUwazBCNjhuTWdvT1RtN1FBQmlmbFFx?=
 =?utf-8?B?c1VTWXREUDluVURiWmY1OXpVQzlRYldYNEI3UFBzRGhDcmZqZ2hwaGdiWTdZ?=
 =?utf-8?B?SkZOcU4vS1VZS0FmWU1VcjUzc0h6ODc2TEE2VzNnTDZPZmtUN0VKVkdyWmdV?=
 =?utf-8?B?YnBoUVV1dkhtUHBaZDBsLzlIeW9rSHJYYVZKNEJKa1NkSVgrWGlHV1FnbGpj?=
 =?utf-8?B?R3p4UVZTbUlhZzk2QzVseE4vclpHNi82Z21KTWZCbVN2M0xZVHJQUT09?=
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-Network-Message-Id: c8c08c32-5fbe-459b-3dc5-08df50f0bcf8
X-MS-Exchange-CrossTenant-AuthSource: AS4P195MB1456.EURP195.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:51:40.3922 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wOhLZLDDUJX4KeTzbe1Vx2TXZa5Sd4zBS5Zv2TrvQNOMetBCmM/LAB3CXkoqu98FynQpM2fgifUSI1GsbN8Hlg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9P195MB0934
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
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey Dominik,

On 12/1/26 8:46 AM, Dominik Haller wrote:
> k3_ddrss_patch is somewhat hard coded to support the phycore_am62x which
> is using the ti,am64-ddrss memory controller.
> 
> Add the following changes to support the j721s2 dual ddr-controller:
> 
> - Instead of using static defines for the registers take the property count
>   from the actual devicetree node and return -EINVAL in case the register
>   is out of range
> - Pass the controller node from board code instead of hard coding it here
> - Ignore the msmc properties for single memory controller SoCs
> 
> Update the call for the phycore_am62x accordingly.
> 
> Signed-off-by: Dominik Haller <d.haller@phytec.de>
> ---
>  board/phytec/common/k3/k3_ddrss_patch.c    | 135 +++++++++++++++------
>  board/phytec/common/k3/k3_ddrss_patch.h    |  56 ++++++++-
>  board/phytec/phycore_am62x/phycore-am62x.c |   8 +-
>  3 files changed, 157 insertions(+), 42 deletions(-)
> 
> diff --git a/board/phytec/common/k3/k3_ddrss_patch.c b/board/phytec/common/k3/k3_ddrss_patch.c
> index 5afe5a20c7f3..8370a93c19c6 100644
> --- a/board/phytec/common/k3/k3_ddrss_patch.c
> +++ b/board/phytec/common/k3/k3_ddrss_patch.c
> @@ -9,12 +9,6 @@
>  #include <fdt_support.h>
>  #include <linux/errno.h>
>  
> -#ifdef CONFIG_K3_AM64_DDRSS
> -#define LPDDR4_INTR_CTL_REG_COUNT (423U)
> -#define LPDDR4_INTR_PHY_INDEP_REG_COUNT (345U)
> -#define LPDDR4_INTR_PHY_REG_COUNT (1406U)
> -#endif
> -
>  static int fdt_setprop_inplace_idx_u32(void *fdt, int nodeoffset,
>  				       const char *name, uint32_t idx, u32 val)
>  {
> @@ -25,45 +19,106 @@ static int fdt_setprop_inplace_idx_u32(void *fdt, int nodeoffset,
>  						   sizeof(val));
>  }
>  
> -int fdt_apply_ddrss_timings_patch(void *fdt, struct ddrss *ddrss)
> +/*
> + * Patch a ti,*-data register array property of one DDR controller node
> + * with the given delta.
> + *
> + * Return: 0 on success, -ENOENT if the property is missing, -EINVAL if a
> + * register offset is out of range or a libfdt error code otherwise.
> + */
> +static int fdt_patch_reg_array(void *fdt, int nodeoffset, const char *name,
> +			       const struct ddr_reg *regs, u32 num)
> +{
> +	u32 count, i;
> +	int len, ret;
> +
> +	/* Nothing to patch */
> +	if (!regs || !num)
> +		return 0;
> +
> +	if (!fdt_getprop(fdt, nodeoffset, name, &len))
> +		return -ENOENT;
> +
> +	count = len / sizeof(u32);
> +	for (i = 0; i < num; i++) {
> +		if (regs[i].off >= count)
> +			return -EINVAL;
> +
> +		ret = fdt_setprop_inplace_idx_u32(fdt, nodeoffset, name,
> +						  regs[i].off, regs[i].val);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static int fdt_apply_ddrss_controller_patch(void *fdt, int root_offset,
> +					    const struct k3_ddrss_ctrl_patch *ctrl)
>  {
> -	int i, j;
> +	int ctrl_offset = root_offset;
>  	int ret;
> -	int mem_offset;
>  
> -	mem_offset = fdt_path_offset(fdt, "/memorycontroller@f300000");
> -	if (mem_offset < 0)
> +	if (ctrl->name && *ctrl->name) {
> +		ctrl_offset = fdt_subnode_offset(fdt, root_offset, ctrl->name);
> +		if (ctrl_offset < 0)
> +			return -ENODEV;
> +	}
> +
> +	if (ctrl->ddrss) {
> +		ret = fdt_patch_reg_array(fdt, ctrl_offset, "ti,ctl-data",
> +					  ctrl->ddrss->ctl_regs,
> +					  ctrl->ddrss->ctl_regs_num);
> +		if (ret)
> +			return ret;
> +
> +		ret = fdt_patch_reg_array(fdt, ctrl_offset, "ti,pi-data",
> +					  ctrl->ddrss->pi_regs,
> +					  ctrl->ddrss->pi_regs_num);
> +		if (ret)
> +			return ret;
> +
> +		ret = fdt_patch_reg_array(fdt, ctrl_offset, "ti,phy-data",
> +					  ctrl->ddrss->phy_regs,
> +					  ctrl->ddrss->phy_regs_num);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	/* ti,ddr-fhs-cnt is a per-controller property */
> +	if (ctrl->fhs_cnt >= 0)
> +		return fdt_setprop_inplace_u32(fdt, ctrl_offset, "ti,ddr-fhs-cnt",
> +					       ctrl->fhs_cnt);
> +
> +	return 0;
> +}
> +
> +int fdt_apply_ddrss_timings_patch(void *fdt, const char *node_path,
> +				  const struct k3_ddrss_msmc_patch *msmc,
> +				  const struct k3_ddrss_ctrl_patch *ctrls,
> +				  int num_ctrls)
> +{
> +	int root_offset;
> +	int ret;
> +	int i;
> +
> +	root_offset = fdt_path_offset(fdt, node_path);
> +	if (root_offset < 0)
>  		return -ENODEV;
>  
> -	for (i = 0; i < LPDDR4_INTR_CTL_REG_COUNT; i++)
> -		for (j = 0; j < ddrss->ctl_regs_num; j++)
> -			if (i == ddrss->ctl_regs[j].off) {
> -				ret = fdt_setprop_inplace_idx_u32(fdt,
> -						mem_offset, "ti,ctl-data", i,
> -						ddrss->ctl_regs[j].val);
> -				if (ret)
> -					return ret;
> -			}
> -
> -	for (i = 0; i < LPDDR4_INTR_PHY_INDEP_REG_COUNT; i++)
> -		for (j = 0; j < ddrss->pi_regs_num; j++)
> -			if (i == ddrss->pi_regs[j].off) {
> -				ret = fdt_setprop_inplace_idx_u32(fdt,
> -						mem_offset, "ti,pi-data", i,
> -						ddrss->pi_regs[j].val);
> -				if (ret)
> -					return ret;
> -			}
> -
> -	for (i = 0; i < LPDDR4_INTR_PHY_REG_COUNT; i++)
> -		for (j = 0; j < ddrss->phy_regs_num; j++)
> -			if (i == ddrss->phy_regs[j].off) {
> -				ret = fdt_setprop_inplace_idx_u32(fdt,
> -						mem_offset, "ti,phy-data", i,
> -						ddrss->phy_regs[j].val);
> -				if (ret)
> -					return ret;
> -			}
> +	if (msmc && msmc->intrlv_size >= 0) {
> +		ret = fdt_setprop_inplace_u32(fdt, root_offset, "intrlv-size",
> +					      msmc->intrlv_size);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	for (i = 0; i < num_ctrls; i++) {
> +		ret = fdt_apply_ddrss_controller_patch(fdt, root_offset,
> +						       &ctrls[i]);
> +		if (ret)
> +			return ret;
> +	}
>  
>  	return 0;
>  }
> diff --git a/board/phytec/common/k3/k3_ddrss_patch.h b/board/phytec/common/k3/k3_ddrss_patch.h
> index 0a47c85116af..c90425bf1037 100644
> --- a/board/phytec/common/k3/k3_ddrss_patch.h
> +++ b/board/phytec/common/k3/k3_ddrss_patch.h
> @@ -23,6 +23,60 @@ struct ddrss {
>  	u32 phy_regs_num;
>  };
>  
> -int fdt_apply_ddrss_timings_patch(void *fdt, struct ddrss *ddrss);
> +/**
> + * struct k3_ddrss_ctrl_patch - Timing delta for one DDR memory controller
> + *
> + * @name:	Name of the controller subnode below the node passed to
> + *		fdt_apply_ddrss_timings_patch(). NULL or an empty string
> + *		patches that node itself, covering SoCs with a single flat
> + *		DDR controller node (e.g. AM62x, memorycontroller@f300000).
> + * @ddrss:	Register deltas for ti,ctl-data, ti,pi-data and ti,phy-data.
> + *		NULL leaves the register arrays untouched.
> + * @fhs_cnt:	New value for ti,ddr-fhs-cnt. A negative value leaves the
> + *		property untouched.
> + */
> +struct k3_ddrss_ctrl_patch {
> +	const char *name;
> +	struct ddrss *ddrss;
> +	s32 fhs_cnt;
> +};
> +
> +/**
> + * struct k3_ddrss_msmc_patch - Timing delta for the MSMC node
> + *
> + * Only used on SoCs with multiple DDR controllers below an MSMC node
> + * (e.g. J721S2).
> + *
> + * @intrlv_size:	New value for intrlv-size. A negative value leaves the
> + *			property untouched.
> + */
> +struct k3_ddrss_msmc_patch {
> +	s32 intrlv_size;
> +};
> +
> +/**
> + * fdt_apply_ddrss_timings_patch() - Patch DDR timings in the devicetree
> + *
> + * Apply register and property deltas to the DDR controller node(s) prior to
> + * probing the DDRSS driver. The properties are patched in place, so their
> + * sizes must not change.
> + *
> + * @fdt:	Pointer to the devicetree blob
> + * @node_path:	Path of the DDR controller node (single controller SoCs) or
> + *		of the parent node holding the controller subnodes (e.g. the
> + *		MSMC node on J721S2)
> + * @msmc:	Delta for the parent node, may be NULL
> + * @ctrls:	Array of per-controller deltas
> + * @num_ctrls:	Number of entries in @ctrls
> + *
> + * Return: 0 on success, -ENODEV if @node_path or a controller subnode is
> + * not found, -ENOENT if a ti,*-data property is missing, -EINVAL if a
> + * register offset exceeds the size of its property or a libfdt error code
> + * otherwise.
> + */
> +int fdt_apply_ddrss_timings_patch(void *fdt, const char *node_path,
> +				  const struct k3_ddrss_msmc_patch *msmc,
> +				  const struct k3_ddrss_ctrl_patch *ctrls,
> +				  int num_ctrls);
>  
>  #endif /* K3_DDRSS_PATCH */
> diff --git a/board/phytec/phycore_am62x/phycore-am62x.c b/board/phytec/phycore_am62x/phycore-am62x.c
> index 376379767cfc..5c556b33bf44 100644
> --- a/board/phytec/phycore_am62x/phycore-am62x.c
> +++ b/board/phytec/phycore_am62x/phycore-am62x.c
> @@ -143,6 +143,10 @@ int update_ddrss_timings(void)
>  	int ret;
>  	u8 ram_size;
>  	struct ddrss *ddr_patch = NULL;

I think we could drop ddr_patch and use ctrl.ddrss instead. 

> +	struct k3_ddrss_ctrl_patch ctrl = {
> +		.name = NULL,

Also the NULL set here is not needed.

> +		.fhs_cnt = -1,

This is the only value we need to init since 0 is a valid value in fdt_apply_ddrss_controller_patch()

With that changed, for this series

Reviewed-by: Wadim Egorov <w.egorov@phytec.de>

Regards,
Wadim

> +	};
>  	void *fdt = (void *)gd->fdt_blob;
>  
>  	ram_size = phytec_get_am62_ddr_size_default();
> @@ -166,7 +170,9 @@ int update_ddrss_timings(void)
>  
>  	debug("Applying DDRSS timings patch for ram_size %d\n", ram_size);
>  
> -	ret = fdt_apply_ddrss_timings_patch(fdt, ddr_patch);
> +	ctrl.ddrss = ddr_patch;
> +	ret = fdt_apply_ddrss_timings_patch(fdt, "/memorycontroller@f300000",
> +					    NULL, &ctrl, 1);
>  	if (ret < 0) {
>  		printf("Failed to apply ddrs timings patch %d\n", ret);
>  		return ret;

