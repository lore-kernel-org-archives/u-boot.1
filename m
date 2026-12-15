Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64584606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SyK4S6CQ;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=L9WBvnJX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 236F34057B;
	Tue, 15 Dec 2026 14:49:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hhwO41Vhv9X8; Tue, 15 Dec 2026 14:49:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2C7DA40531
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797346151;
	b=AAlgItt1D2Y836B3x5mQh2Pqx7MJcRAdSpxMFmOfaJr3Cq3YcYaDXzYEhJQWnh5pj+tL
	 Q913oOmcdgrB6FKwpKbzFDoK+zS+D5+a+rx+TITAH75hYLcWB7hqL/XgSzDNyf/GeuTSM
	 45nZNhZFo6YQLRUfkNQML51BBFl5cfl7xUysbdos4NYW+XzbnREoG9GQUplI+rL1drzO6
	 sUqjBYtW7BN4i1l0df+p5bVzCtFOJElv/GRL/tqaSOlCL9DG49qg7KlHvfDtxJyuVO985
	 aSspWz5/8pm700Axbzkbt/tLHU9SPDKrNhvcZty3nOR/lJ1b4eo8pk7AD/P6te+KKVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797346151;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zUWegFW732VaRpcP4juClVtnKyvO9lRRQOAx6lkG5tc=;
	b=i/LsdH8XT1wrBrs9MlKPAPq/NX8QU6OGlvPgNR9nDqmL657lOSGKzoRk+qlfR0j6ZpNm
	 zwFoK2mmevk2YC1A5YxO7zeXYBLQ6vgaHTlPo8sTqK12rb6t4kJLB3GAntGPRD40uQ+45
	 uVojk5hCcjbHHyUlY/Hzchg3PLDAWja33LENxD1JcxER3wJsUxjZ2PWtjTCxY0TluL1Te
	 YlDsXkLnfWksYZjtpg3MoKmQ1ipeZiARcwoBku5RgYKXamrCe/K8ft6fR8+KZYqSiZHvO
	 rMaNyiEzyEIGvHcR8/Q6zAK69txXXyFT4lCl9EtQ7+TR1OGE2FJu1xiab1yU+70ngrA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797346151;
	bh=zUWegFW732VaRpcP4juClVtnKyvO9lRRQOAx6lkG5tc=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SyK4S6CQNcS40ox7Fyoz6LmgYWADg4LF82DLsefb64pVj+R3MfE6F0YfibGWuo9Iv
	 c1wN1dg9RovAMV4BKq68i6zkmOymHvPC8jrr83ZSQMM+xjiOJ7fuFgfoBOM0MqvEYO
	 cIOpiRJB1Wb3WJWgK1T8lZ5B00Yix0mTtBqSWzrGzj668pDid9f61jc1Rbx6TOMtkr
	 jUeXAveGQIpym443NdjzPUiJ+35WE2209br6Ax0fs4xsBKjdkJy6Zm4ngj3x7U7Mrt
	 4UwH91tQpaVAKybMr27i3PENjRygmvQA0f5Y58ULGiZVc5Trkzr9y8ofLk/8KIrb9u
	 8lx2plFMHEvgw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C7DA40531;
	Tue, 15 Dec 2026 14:49:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 06183372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:49:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EBB078100D
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:49:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dydYA6uj4kqE for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:49:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 976DD80F85
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=L9WBvnJX
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 976DD80F85
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zUWegFW732VaRpcP4juClVtnKyvO9lRRQOAx6lkG5tc=;
 b=L9WBvnJXZLkUHznPwSK9+S2vQDanAfg24POlOpB/ak+0lirrPrVncpE2gwe/qui1RXA5gN9qxVi57G374AbQQeBeyEBEzlFRcT/0HZi1uiS37RAHaO5K//sRQGjpKfW6rX1Agni33qOWa0zi5uvVhBcH8u7XBhAr1kxVL8PL2+M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by DBBPR04MB7817.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 14:49:03 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 14:49:03 +0000
Message-ID: <db5d67c4-6ae1-4f22-b434-0638613eb327@cherry.de>
Date: Tue, 15 Dec 2026 15:49:02 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] test/py, buildman: Update filelock package version
To: David Lechner <dlechner@baylibre.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
References: <20261210153013.2975022-1-trini@konsulko.com>
 <b2ffedea-8113-4736-8fc8-b0b5548a87ce@baylibre.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <b2ffedea-8113-4736-8fc8-b0b5548a87ce@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR0102CA0019.eurprd01.prod.exchangelabs.com
 (2603:10a6:802::32) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|DBBPR04MB7817:EE_
X-MS-PublicTrafficType: Email
client-request-id: dbedf941-352a-4cf5-8de7-40aa5fbeb74e
request-id: 9d251b6c-f099-4258-4b08-08df5aba8f95
X-MS-Office365-Filtering-Correlation-Id: 9d251b6c-f099-4258-4b08-08df5aba8f95
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|56012099006|11063799006|4143699003|18002099003|22082099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: qTPlt6mrtWJPm33BBje6k8hGlB0Wx7epkPOqRNNOX/7b3yD52Bkq3aQNVu77wTKhwskZfaVavc++F5Yb4FpImi4ZoFZK3+nTa6J8QQt1lzTtJ0kVquFHXWxuJFU7QBFT0OSudIn0WsVTnJ+rR8T2y63fZ1GghfNAj3fVWinlh7Ze8O3RdA6bvlA7du0+Cxt2Zoe23C5t4LU4Q7RRSyEjjCGyUqZG2WBjxgFzB6A89xBTBkcmxUbG3rwbuAsGP6QbHwFj+c5Ho08ErHxEPtiTiwQFWmfB+mf6VlmYie7gJRTJ7ChpCCfJaBtHP5uuLhlrww5azUO65H6nXl0D4fdVwqB7lWMQBHy7rrH5pqjAQOxFQ6nxXNNAbjTz0i77Z/hSuylJPpnC48KLLSrm0ViKyCrbDctVYeENlqOXifAzpQIMANyKsd7QcVv1S1rkyC7xMyNDGrAZFsmIXLUuve4QJKURB++aKHPIHDGry/HnJYG/dyvROjioE0m3190COMkhczeaI3lMrEpO9zEPyazUQ5X/81tdqVIN0c2pp8fmSOPJedywkQxXxH6nQNwaaRGYLMlAgzwUH8usYPs/wAGbrjhKlsVBjVUpxFASAVE/Jx8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFRRQjRzRUJqTFozYTZuUmF5WnF3QnVZR1VVK2pwR1phVHZ1Z2JSODYxOEVv?=
 =?utf-8?B?UTREMzJWUW5WKzRBRmJncU5vcUNWVktEVEh4dElNemxzSjZiaUxkVDBFc2ZL?=
 =?utf-8?B?Y0RZS3QwTkJ4dU1INjlCditja2d1aUZhbDVmUU1vN0RYWmRxcGRwQVViVG45?=
 =?utf-8?B?eU5manJnZXRWVHlKaFhoU0pWZjN1a1lJZHhNb2JWZkQrdGpqU3NaSUp4UFNV?=
 =?utf-8?B?UFcwZUlNRDZ6R1lKeUsvZzNCUmNQaERqV3lKbFh5ckNMUlBHN0VLb0FOZTE1?=
 =?utf-8?B?SUE5R1Zmc3JJKzFNTGJ4RHpQMW0rclN2ZW83S2J6dzkycFFGT0hFWEFyckox?=
 =?utf-8?B?di9TSTdrN0RlcHRuWGVBUVNrdmh3d2czandNN1gyRVNVTWNYTHoyMlRuV1I1?=
 =?utf-8?B?WlNycnR2R1grWGRoMGtFWmN1TmYzM2NzZU1EbVNTNk5DSlFlUzJraGtFVU9J?=
 =?utf-8?B?ZDdlL21xT0pYbHBYdmZXd2NxVVROd3I2WldRSjZsQjhCV2pHRnRvOVlnZGlk?=
 =?utf-8?B?ZkpGODVOTndLcytXVi8waVVHYlUvT2NFckRiSlBNeGkzQzRLcFptT3hiZ2Nm?=
 =?utf-8?B?SW5maExtK01IWE5xaU04MzkxNGsySStSNFBYVXFFcWQ5SmdQWEUrcFhQL3o5?=
 =?utf-8?B?Njh4Rkp2WXBLZkdEYXRNT1d0RThra05TODFhK2kra1RzblhnSXRMajhDN3kw?=
 =?utf-8?B?WlpmdmNKRWNIMjRHNEsrMHowL1dFdWJMNjlUWTZBWjd5OHJFM1I1SExwVmhn?=
 =?utf-8?B?ZzlUdjlYZlE4WjgrMm9saEFMNEM3cDgvRUdONDZSbTJaeWZGQXRLMnZVQWhC?=
 =?utf-8?B?TnFNVnZRWFRUaG9udzh1OUdPTGEydFlSY2IwZjZqa2FKczNWbndEUnZWV2JK?=
 =?utf-8?B?YWpRSmlTbUQyeXpFRWdONlRyRW00emRIdEpBeU9TQVRvcmpWNkVubU5UZHNR?=
 =?utf-8?B?bjY2TEZvWmtBaTZMMG9EbCtMUXpYWHNlcTZjWURIM3o3VzhaWDduZGJtdFpL?=
 =?utf-8?B?TWo1ZWF2UmtTZ3FBby9ZWnJFMEtGeGQwaGJTL0JFQktWajkwVHl6cWIzK05s?=
 =?utf-8?B?QlZUWVJ3bWNabXN6bnY1bWk4TG9RMk9WcnZpZXVsU21lNmJEN1ZvcS90WHA1?=
 =?utf-8?B?b3pUblN6VTkzNHV6Sm04ejdPclRWOS9QMCtwSG9Ebll4V2JHNkR4U0hGWTgy?=
 =?utf-8?B?c1JOKy9yS3VBcUxna2pDandROXFHcXNBa0FCT2dzWHFCcWIweUNLa1FFYndp?=
 =?utf-8?B?TTlOTVBubVc3eU9YMklqTVdFbDZuYjdJMDZJT2VXMkxpeXRRL2pwQ2FyNlFK?=
 =?utf-8?B?eGhmMDVtaThnZWxlSklpWkprZHVMOWpSa0pVQlIvbUZGTHVJZWpCNkttVkJS?=
 =?utf-8?B?WnVDQ3F3ZXdTakxaNFRUUW16RTVQeVBSYnpLaXdLdVFUeklFdnFpZU9yL2kr?=
 =?utf-8?B?T3BSUzc3Tm1NUHo5OVZ4a2hmRk9KcDRVZFlVbXMxS0FOWnpta2YvV2NRRE5U?=
 =?utf-8?B?SHUxMmRWM3NsUmFrd0YrOVozUWpCSnc3QU5sYVprYXRBKzBlOWh2MHk2N013?=
 =?utf-8?B?ZmRBZm41ZjA0MTd6QmFIazZWdjRNNWRUNkdFTWt1ZVhVdEkvbTJFNXF5RGtH?=
 =?utf-8?B?ejNCOXZFcGxFUWNVVHB0ZWt1V0RtN1JscGJRTVRNR1Z1WjJ2TFdWeitkVy9L?=
 =?utf-8?B?M1YwaGJNZE1Sc1lqcTJ0aE8yVXF0UVdWYmdJS3N3ZjRKQURkMHhid3FNSU9z?=
 =?utf-8?B?OS9kSEFsMStCL0R1M21wWHI0Wm9xa0MvbzhrRWhUYTlJUlZsZlBUOHZuYVJv?=
 =?utf-8?B?YmxYWEcxYWVUV3hEa0JiK3k3RVBqZWZLeFJrZzlCZzQ1TGp3WUxSYnpaTTI0?=
 =?utf-8?B?cDZnRUx3TER5QlozbkEvNU14M2JIMndqNUREWmZWOEx3ZWl6aWhPSEZXR2pp?=
 =?utf-8?B?ZHRXcUNJeDc1ekRibjdGMmZaMVZ3SVFTMlg2MXBFSGVPaVdxbHpXOXpoWDFQ?=
 =?utf-8?B?SVRrNVF4aEdIdHZHZGFYenVRNGx0ZjI4THRQOEt3SHFYaVFmWDUrQ0ZXZExp?=
 =?utf-8?B?dmdzL3pPVmpOckFyMytsK0ZtOE04em9wNG5Pek5qeHhobDJqUnB3K2ZxWHQ3?=
 =?utf-8?B?T0xzSW5YSHRnbWh3NExFTG5pSmk1aTZWMG4rbzBsSmh5ejB1L1lKZVVYbGc1?=
 =?utf-8?B?cjcyU3BCNDFoTFV3c0tHL3VBZXV5M2thNnlQaW93aWNLZlk2djhKZmpqR0hG?=
 =?utf-8?B?MVR3Y3IrY0dVMUFzSUZVUTR3OWxkYVAvVEtGcGF0Rnp4REhDV1pVYTAzOW5u?=
 =?utf-8?B?VDZuamxEaGNZTVBCTHNVQlJLUjB2VWxZbVRacXB6RWtaTmwvZmxadz09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d251b6c-f099-4258-4b08-08df5aba8f95
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:49:03.2032 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jqroOSEI9MUe/bSYwWf6Nl0k12XY4V5+ZIqTriNbW7ziA49jdJtMDSRANjw+O+zgA8vamTENxe1CerFsIRAgi6RnSfKNxkfew6tgsO1dyPY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7817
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On 12/15/26 3:40 PM, David Lechner wrote:
> On 12/10/26 9:30 AM, Tom Rini wrote:
>> The GitHub dependabot tool has reported 10 moderate and 50 low priority
>> vulnerabilities with this package. Update to the latest version as the
>> package once again.
>>
>> Reported-by: GitHub dependabot
>> Signed-off-by: Tom Rini <trini@konsulko.com>
>> ---
>> I do wonder, if for the few places we use filelock here, if there's not
>> some python standard functionality we could use instead.
> 
> I had a look at this. In one place, we might be able to reorder things so
> it isn't needed. For the buildman parallelization though, we need it for
> cross-platform support. If we don't care about running buildman on Windows
> we could use fcntl from the standard library.
> 

For buildman, we can simply remove the code entirely. The logic is 
broken and is only applicable for people running binman multiple times 
from different processes, which the introducing commit (5d679f801d05 
("buildman: Add a way to limit the number of buildmans")) says it's 
mostly for CI. We use containers and cgroups to limit the number of CPU 
threads so this is not useful (and probably doesn't work as it would 
require being able to detect processes running in other containers, 
which I would hope doesn't work).

https://libera.catirclogs.org/u-boot/2026-12-10 for the discussion we 
had last week (and I didn't follow-up on it, nor do I plan to right now, 
so patches welcome).

Cheers,
Quentin
