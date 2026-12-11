Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3511F606A684
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 09:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Cn0njrzY;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=lOjbodiu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0094480D07;
	Fri, 11 Dec 2026 09:52:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m3t8jB2YktoI; Fri, 11 Dec 2026 09:52:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4760080D16
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796982748;
	b=NjCi6rzk4ZOe2UJjmrNnMtp1nUaFbqbvr5mWpKKthnT9FuvMGG6pK4j4kI6FUBgRrYeq
	 DqDFuG7vc9YKf5q03sphmkKcYzAYGPh8mTKR9khsTNsd3IMKVSdYwLJXruJAQKi4p240V
	 aRQwIIusauvnOhtIixkB2gEkHh/Q4kfsQO/zGXcUxBG9k7Wy4ARmIN7+L/wE7WqD2UG65
	 X0GFEQzF0l9J7cow4hoPR3m6bZ+zcRPyrhB2UJjF1O6+dhpM8LxgRsGmtY+D7er1sg/LE
	 PqL6lHhCNKwNf8mcCrpbbamVu7zany4AXoLVJPQcVh1RJVy6Z9pQeTxtqztW86RiruQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796982748;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=gnJ5LAjhG9SjF5KMJDOSMYC6XJSJX4GYjVCXCyfFT5A=;
	b=VyBIWEsplbKm6y1kEPh2z8rU39s9Y/halAwl7GWN8Pdab3nqpqYR/U19vWK9/5Xy4l0w
	 lkHCl5cR/H/Pj8xjQKbCEvJJ6uVp10n/MyZFVL10sJqs5/dTm4r/Ja0/pGiyuAAGYzpsM
	 0mWvF9QPEOKokA5yVp3iPwcPerAXx/IsDYE72NrEuY0zoVQd7JDW4GOz3FLBA5Jw2JMDC
	 qXz0IDR2xU7TAClP1TpVZQAzMtb//bVa9PuV453VyP9PLejw90549PHhromk2HOZNTX2j
	 5XzaVzqQjZ0iZjVY5J4gawDn6aUH3nHyWuuzSiS7foKRpceDVYPk8lbHekUO3VPMpoA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796982748;
	bh=gnJ5LAjhG9SjF5KMJDOSMYC6XJSJX4GYjVCXCyfFT5A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Cn0njrzYVFaK6VQ7CzJu1zKaChCzA8PZRdf/Ao7dYgTFbHZvQoSAqg3T52ny11lsc
	 iOO2M64aXLf2FRsBYKbWVSVqHfRuCouQ3WqTb4SOn9PQVYHEgZ8xI+Bmb8+sR1G4KO
	 TGdrN51QnIbj8gfwKw9Z8aIUs3TVs7U/kwHteDuGKY96No4Z/sbfSzw+Rybkr15unw
	 G0zo56jZi77Vkxa761bLhgObqpT+9uePAbjsxVHEXAUkzWcVeKEBOUzjop0AU/ikuU
	 3qj7+uXFBVd7WZ0NdxrDxEJvAI/SMWEv9JWzK8QNHTBh9X4ivdGyCQr7455epC8AVh
	 zZZKrEPtM6VvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4760080D16;
	Fri, 11 Dec 2026 09:52:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 82FE2325
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 09:52:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 738C460612
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 09:52:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZjpsV41z36fz for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 09:52:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2E14B605E6
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=lOjbodiu
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2E14B605E6
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 09:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gnJ5LAjhG9SjF5KMJDOSMYC6XJSJX4GYjVCXCyfFT5A=;
 b=lOjbodiuhayOSbIB2VSjpSTPUy2fpSvElucSpkUNwps0vpqPBOzJU5+jOYkg1F7JE5MRpJES6r1FMAJW55udgTTosSFEXNfk4ITV5w1+6AUreiOBEPkmDzIoX+UjF/rPH1XV51ISSOdJs1tIvT+zK6aSl49RWwn9KU0q6toOodw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by VI2PR04MB10089.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 09:52:11 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:52:09 +0000
Message-ID: <f30206bf-0a5e-44c4-b7b2-7fdb4ac8c222@cherry.de>
Date: Fri, 11 Dec 2026 10:52:07 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] buildman: read the commit list without patman
To: Guillaume La Roque <glaroque@baylibre.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>,
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Peter Robinson <pbrobinson@gmail.com>
References: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
 <20261210-remove-patman-v1-2-d1be3b14b16d@baylibre.com>
 <0b346179-8a96-49a2-bdd7-0dcd7aec7dc5@cherry.de>
 <eb7864af-638f-4df4-a2a0-82e930ffd697@baylibre.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <eb7864af-638f-4df4-a2a0-82e930ffd697@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1P195CA0030.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:802:5a::19) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|VI2PR04MB10089:EE_
X-MS-PublicTrafficType: Email
client-request-id: 40a8fff7-1738-41b7-a43a-864063866d43
request-id: a470f1ef-3b47-40b1-9eaf-08df576c6bb2
X-MS-Office365-Filtering-Correlation-Id: a470f1ef-3b47-40b1-9eaf-08df576c6bb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|366016|10070799003|23010399003|22082099003|18002099003|261026121527099003|10067099003|261022075727099003|261102123227099003|261021121427099003|4143699003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: lN2uX+ABx/VSrCELPpCPfKl4Lu0UHjw9tGIS5LaL+xjoAAV4GO3yDwUYRcCDthjLRrVLnxq5yGgqIknzH8o5Zaj8soF1ZfqcDpmLp/F9fR0JyVpMcHq+MZ+TUjb/zVw1qAi6bM4uFJ2fBWjNquwmJtsIbCEKsLh/tzyPJkkGzCeZfu1opqKQexhgLoF6oEeqdUkRzIiLCfcWTJhUNV7PuzCIJ5a/9ZX94U87kDW5YSMO0s0IF/pDb2Ezbk8nWUESfMe1phBLARHHeyNNJwCtL1XX5YNiKloQ9tICiktkgN/iTIMjtGrS9elfl+h8HEoTEoCAxJITfaxhIUHBZaqriq8pk1zvOZ7KEiS+O/WZ0YwCK7/5mUmvYgLCpeUHksohU+0sp4C1oLWoolBWQc8D6nISqorxEK92FYvSCBhmTTqsneTdsHYF+O7N6wnQ2ZcHs1RBaovHebK2vaMLUCZ47XjYV2oYTe7l0AJ9Kf6piSqD+qkzqr6HV65zjOhuIUhEWg1v+y/+bLKOp5SYDWuupktR+4hhZ8b94LdKDOYvuOH6h2D8RUX4B3RODNTTwS4vI1LP8og6rnN3GCzcSFkZg4rsPUEBwYdPfcEoJTpibV5gb4bcrpQx1R4AlXXw6O269TPUE5pq89cLH71CS4v3wU6Eb8c9ztaN3P2qVZKV2oA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(366016)(10070799003)(23010399003)(22082099003)(18002099003)(261026121527099003)(10067099003)(261022075727099003)(261102123227099003)(261021121427099003)(4143699003)(11063799006)(56012099006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Mll2dmJ3Y0oyaDBmTThDamZxdU9pb3k1emlnZUtqZ0JWaWxuSVFoNUc0VFNs?=
 =?utf-8?B?cUZGT0sxa3VHMWU2cW0xRzNMQkpXSTZ3eFJtRkxWRUJoOTZsRXVCUC9yZUx6?=
 =?utf-8?B?Uk5iTUgzS3VsNmt4K3E4dVlveXdHMHg2cGRhR203dTEyYlZqM2ZvSmtHdjIw?=
 =?utf-8?B?akxQTGRyZXV3NFpJZ0Y3cDZUSE5Sc2ZyRFcrakZvaU0zQ09yRVNKVUt5STl0?=
 =?utf-8?B?MHRJODJGQ3NQeVdoTnh6TDRXMW4rRDJuKzUxRDgweEFNMklsZEU1Y2ZEMXU5?=
 =?utf-8?B?bDZ4MUIrS2U0ZXVzS0o2TEhkRDl0bTROTW04ZkE3N2RDTDBLNVFKYlRhb3FY?=
 =?utf-8?B?eU9WMGlzSDFmdUNyclhILzV4VkpyeUV5U1Znc0RyaGVyazhJZ0RWSTUzemxF?=
 =?utf-8?B?VjhVWHkwUGlXNW53dzFaeUd4MG5PdW9lblVSVmhBLzByTjNYN0hQY1FXdFNF?=
 =?utf-8?B?UGIwQ21BSG9HUm9BbzZ4RXNPZDFUb0VWZVRycWJKOUpQaUxDZitGVVpSRHFX?=
 =?utf-8?B?RnpHM2VRb3grMzVRUzNSOHF3RE9lckUxVlFyakxYdWJncVZ0YTNDalhyOGdM?=
 =?utf-8?B?cXJJQXdldzlOUExTTDdLWVdnTlkvTm5MY1R1SnNCZFBVWlFZOGVYNEZoWFdH?=
 =?utf-8?B?aGIxSDdKMGdRaGtpRDR1RVhYTXpPWHhJWENFMDJwSXNGazFYUFlKNkc5WFpB?=
 =?utf-8?B?Zm9Ed2R1cU1EdXRlNm45VGRTbEs1alV2MmhOdk9XYnNoalkvY2MwblRTNDJV?=
 =?utf-8?B?eG1OUlQrZ3ZoYzZqQXdCSnM4R1NQWjF3YUhwZXZSTTI1b3R2alFEWTc0S1do?=
 =?utf-8?B?a3o3eXVYS1BVTmpxOG9mdnRjU0xUS3l6U3Ruc0V0RFFXOFAya01HeFlWM0Qy?=
 =?utf-8?B?RGMreHoycmk2MlJKUDFEZmh3cVBsM3VLNVQ2MFg1eXVxdjVNTEFxNEEydW81?=
 =?utf-8?B?S3RpS0NBMzdqRFhGVE1GZVcxdEFYd0psVkNsNVpvM1V1eG56SkxSQmhaa1JO?=
 =?utf-8?B?a2RZdWQyOFpFWll4RlBKb3N3WHVSTnZGYmk5VjVmMWNSUDNKOVNjZ1ZQUkRt?=
 =?utf-8?B?OEdwN0RmZ1MzNG85dmxKczJEVHZvZmNKQUhrWXZLdWM0bGZKUUZPMURmdkNn?=
 =?utf-8?B?ZXpvVURIbkF2WFpvQWEzYWlLZnpqcUdpSEtGbXNuTjFxaDVReEp1VmdOTFph?=
 =?utf-8?B?RVQ3bkpRbGFMaWp0eGk1SUl4eVZuNzZnWnhHeXVHcE9HRm1aWUVVcjdJVHNi?=
 =?utf-8?B?aXFFdHFjQzFBanJFMjlzRkhyMmFDYlo3d2Nnb05uMjhybUIrYXRtdnF2Ly8v?=
 =?utf-8?B?Vnc2bUJmdDRVZC8xZ1BsL01ZcThqdTNtYVprRjZhTVpPVC8ySVdySzhpSGo1?=
 =?utf-8?B?d2hJOEdlMHB1WkZLOEtGOXV1dE9mV2s5Y2NOVFFDaGd4Uk5mcDZIQ0srdkVT?=
 =?utf-8?B?Rjd2MXh2cVE2cUwxaGE2M2orK252R1ZPRld4NWZlLzlzTTdNL2ZMdHhOTGt6?=
 =?utf-8?B?ZVA0d3FTQWFYWmQ1YVN0eDNqM2lPazJUVXJHZ3dvcXVxTkNjM2lYYWpSMDVH?=
 =?utf-8?B?MHh6VEpVaGZrZ3RUNlZXUE5yTWkwbUtLQ3hUYVhwU0JkQXpkZSt1UDgraDhM?=
 =?utf-8?B?cXJYdFYvK1NObzNhU2RCaENxQlpjY2ZaUGlaS2IyMnhSS2hYanZHU3Z4SjZ3?=
 =?utf-8?B?RXJpUndYSThTQjU3UU9jbE5BQzl6Q2U5L01CdWhKNm5jU05GckdOazZiaUQy?=
 =?utf-8?B?ZTNUdjJXN3FZc25GSVVhRjFtWG5OaEwwQTRsQyt5bG1ZbG5pYUtYNmZkSU04?=
 =?utf-8?B?aXZWUmxtOGZSYWtmMElkSmZha28xbkRqcnNPdzhIWUpDSDFDL3Y1LzhIMTN6?=
 =?utf-8?B?NWZwNERjMk9RdnluWFlObDA2NnQzclJNYWZKRWpFemtocG1kS1pvYi9LTkRa?=
 =?utf-8?B?dUY3VUZ1RXg1eWplaExmSVE1Q2E4cEVsbzBYSEpZS1NhSzVUanNkSmlRS2h1?=
 =?utf-8?B?ckhhWHJsaUNlMTY2cWlER2VWdmt5WXJFbjcwZlB6VElVRVlaN0F5eEk4TFdh?=
 =?utf-8?B?eU15Q3I5ZXdDam5XWE5kVm5qK2M2OTVxVTh1UkxDcGZUN1M5MkFaS1d1SVpV?=
 =?utf-8?B?RHBRdXJkYnhDdnZOZEFxckx1VjMxMkdPZE5nUlpQMzd1VVYwUWxFRGd0TDNW?=
 =?utf-8?B?dnVrZndRUUZ1T2dkY2psTmk1dWVDWlphUnBjLzdCN1kvZ2pLaUhZTmFTMHBG?=
 =?utf-8?B?cVNqSlRGay9WOXBjNXFpVkZhM3NhSkVxMDl5YzJ3TWdnZDVTWFJoSk5wMjJE?=
 =?utf-8?B?cm1NMFlNS1V6VVVOdUlHYmVwemhLTE95ZHg1VGxiVzlHbEZmcVoyQ0JESGpt?=
 =?utf-8?Q?txzfrwEwaNC4s6gdq7OH5JihlrpHyLoja6CTvUE+dsUIO?=
X-MS-Exchange-AntiSpam-MessageData-1: Ts5ZoMDE/aU37fgRPOsEvin4tw5AJLRUh4I=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: a470f1ef-3b47-40b1-9eaf-08df576c6bb2
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:52:08.8060 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ba0gyHPLZ5vaG8tcqEweU/y+J1nhFrVGscM5A2rfxlxULl/jMntmYY9sI0RfcpvMF9YKMX5Ue5Jh2fTovrQZ5dMfcAfDqlmbTmSoryVYs1s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10089
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/26 9:13 AM, Guillaume La Roque wrote:
> Hi Quentin,
> 
> Thanks for review.
> 
> Le 10/12/2026 à 21:58, Quentin Schulz a écrit :
>> Hi Guillaume,
>>
>> On 12/10/26 2:40 PM, Guillaume La Roque wrote:
>>> buildman only needs the hash and subject of each commit, but runs
>>> patman's commit parser to get them. Ask git for '%H %s' instead, so
>>> that buildman no longer needs tools/patman or patch-manager.
>>>
>>> Pass --no-show-signature to keep gpg output out of the list when
>>> log.showSignature is set.
>>>
>>
>> question: is there a scenario in which we *want* it?
> If I understand correctly what we had before, no: the idea is just to
> reproduce what patman did (it skipped the header where gpg lines are).
>>
>> Otherwise, simply add it to the default arguments in log_cmd? 
> 
> That would also change the other log_cmd() callers (the commit counting
> helpers in gitutil), so I would prefer to keep that for a separate patch.
> 

That was the reason for my question. If no other log_cmd() need the gpg 
output, then switch the default to specify it. You can add the patch 
adding it to defaults before this one here to make it easier. What do 
you think?
