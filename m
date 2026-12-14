Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1066606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 09:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WbUGWoP4;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=e8puqu9u
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8D7EF40649;
	Mon, 14 Dec 2026 09:41:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VSIsi1uL-coE; Mon, 14 Dec 2026 09:41:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B32FA40642
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797241298;
	b=Y1OKDTuuWs4C4teyhrA/Af3bBQqwB2sGu8uU/GHAob39FthJz6Sr+pMzgqcqb5lSzQIK
	 T8QaLs+la4IiXhuyVjrIexvpUoxGbAObYPzZzxkCfkupad88LzfNOjDa5ZbnSrFbUuldn
	 kk1LFnBS9bOWd/Ry0fJclIH+qZAIwH7plUxeEn5iwUCHDAvJ08jBZPHOZGd6Y/6zkIyXp
	 tw/WF5ylB/GheXblyINa/V24jF/YghypWMswfsXfLIDo4lriSxLjWsjVw8Pi+WguzHXCu
	 C/5fh8tEKxLohztuoEBpMYy1Z0PCSPmgD7Pz4QMAlKACCwXtKar28O9CpAisXZLr8Qg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797241298;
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
	bh=0T43w4kkjfNveXXPYmoaHSvpgkPQrCIPJwi3BxrlN9M=;
	b=C/b+l3joWcihYU3cuPRMFZGoncwJQzrzWwYrWZ34LqdI1mkPna2D67P1B+6X8GSeprrJ
	 auzRxm/yJMnPLtwkSgdbmQPzDReM9UCDPoJd1R/P9Jlz+85yUrnY/RuKrWG/IhqE93ZVV
	 4Xsiwi6WBh8CPL9UvZzmgQCZmllu50NBNIFJSbHePXjLBqBmPiLrQ0XXwH/7F9/SIcrt8
	 09YKtIvqQOX80qxRlexTtdK9HpSxCHwrQ0/LOSlFMSDihxClEij+PhqnmPReyEDvv8mF1
	 MqtVTGXjyn3kQ9czja1JGJ3pgZPE8tRO55s/nIEZzU6rQGYGdRV1mKF/zGn1cfOURZQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797241298;
	bh=0T43w4kkjfNveXXPYmoaHSvpgkPQrCIPJwi3BxrlN9M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WbUGWoP4Pgq6d/DpOEAYas9FaViR1kF/XtScrmYTgR6/Y+pQqncOMmoaT6DuJgDg7
	 fkp/05+WEf+UZYrAWvcAG3wfi2Qbjwoe+zUGgfg45ODfIa2GnasZumlMnsIIMTFknz
	 iZu/+vrjS/67XRj4iccn4BQVo0qOvkMDXKKjj4pdzuzatm5St+IPLZluNtPxSHb8BE
	 KC0MLp73r+bPVdI/PrmhAMeYrNnThkrB+oHt61r+wcxfjlXXbxXWTNdQo184VIg0iS
	 o5FP0/D2IZT8lHZKDEk+iDx5szCr50Al1oVYCYXDPqLx1HId46GH6/VprWOj6BoN63
	 F9Nu8MrMvmbrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B32FA40642;
	Mon, 14 Dec 2026 09:41:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C261778
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:41:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8D2EF40121
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:41:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TQX7hedoKJir for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 09:41:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7A3B44009C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=e8puqu9u
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7A3B44009C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0T43w4kkjfNveXXPYmoaHSvpgkPQrCIPJwi3BxrlN9M=;
 b=e8puqu9u4NGdKXJ5ue/XGxFMmcWFfetjJWj5PV8OlZZbCEFADanGEJXtq2grQaCKjRe4eueM78NC2VnJHG0mRq+ebf/E2M+FQnsm4jOqJ2VAxqPJjGYAQgKkAplW0+/+D3aL7Wq2Qb9+Y4PuNuDKTr9tX/gyolhz4cuwAx+tEMU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by VI0PR04MB909424.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 09:41:28 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 09:41:28 +0000
Message-ID: <8e5b98a4-0f13-4b98-b301-56b7509f01b6@cherry.de>
Date: Mon, 14 Dec 2026 10:41:26 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] rsa: define OPENSSL_ENGINE_STUBS
To: elle@weathered-steel.dev, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
References: <20261214-openssl-engine-stubs-v1-1-9592484ebf1d@weathered-steel.dev>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261214-openssl-engine-stubs-v1-1-9592484ebf1d@weathered-steel.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1P190CA0031.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:802:2b::44) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|VI0PR04MB909424:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5d9eb200-5880-4c19-a3fc-bfbbe5d946af
request-id: 76282a4a-91be-4d98-99eb-08df59c66d04
X-MS-Office365-Filtering-Correlation-Id: 76282a4a-91be-4d98-99eb-08df59c66d04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022075727099003|261021135927099003|261022115727099003|261022105027099003|261021123027099003|261021121427099003|261021130227099003|261026121527099003|261026130827099003|261026140227099003|261022113327099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info: k72y4IokpA/7prvFWsx9J0kiTTfynqzPLbBErl5LMXusgE+VAoVo3a5a3kzrtaCaKI9VFMhrZZ5UsmeLAsDhoa4y6GMvSZUOuBx/toudUSc24CgCi5HQ5+4KQ90cM9f10xCME3QXw+2HXDeBVgUA/y9mmtR2+mE+Jl6qvdox5/xPOKmoWEC7dpLKBe/3pQigEsiZ/9iebfd2PX+26IF+u2hw0WxXf86QUx5WXFOXR1iXSuR82RBg9cJyqhooRBGeBjQRVt9lS8uu4VRquQ01GgI8Xt75eXe+l8ZL9NyeVavviiEInc9oe5wUnOlpQsNUSUeunSJD6znM00hQOfj0KKystUV/Kzuw+6T8HJ/WybusyTamqaVzi7hMDN3SRgTakvat00qJ6B7ABVWcIHfwxt1XsmDQSs5t52qLWlzoQYfLGOLONfNLlAzS8jankDq2bEGI81Uxrqm1s/QOyozttKkskpoAKOVWgMGB7SI4ma0t+YQdMYQebgDX/siCr8PTRFNxbYeR6OSc6FzoZSzkaMlPdJ/dT2UklQh4C8n3p667vJXtXhG3OjX+N/hZMsQjRqT+RD77xBhlhyEX+EMe4WLfgpHVQH99TH1DdK7Wko7viIFIRtyWw9150lMpIIoY
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021135927099003)(261022115727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261021130227099003)(261026121527099003)(261026130827099003)(261026140227099003)(261022113327099003)(6133799003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dzQreDNkTWNMZ2MxZ28rR3pyWTZFTFlaQWJKUkFpV3A0aVhEZkdtemFOc0Ev?=
 =?utf-8?B?dEFsak8vT0hKYXRqb0V5b28vMWVRN0NiNktPT3V5Q3c1TTJjc3pFbXZaMXN4?=
 =?utf-8?B?RHk1QzZIb3dvME5LdmpBTnVXUGRqV3NQZTRNSzE1UkJwSmNMUnlsc1E0Vk5E?=
 =?utf-8?B?Y2JtMTl1aVRMaGNyN1V5eEljVzFzWWc3aUVPeVkvaWFEeitGZ29WWUdIc01U?=
 =?utf-8?B?NGdVdUY4Uzl6azhCc2lDWitVcUZISjdDdHVxTmhTZ3pYWElIL3lKMXpFTjdr?=
 =?utf-8?B?b1gvbUpnZHF3MWROM3F0dVJySXVGWkRNZzlwSnF4M3lneU5RemVQbVlxOHdm?=
 =?utf-8?B?bUdVMTdKSXk1bHk3aTZmdU1oYVpwUWNELzhzdldQbndiMzdvSTY0T0dVOXZO?=
 =?utf-8?B?MUkweHFFcVUvU1BQb3UwSmVnYlFUNTJjcllsNmVjK29tZkpWSDRpQ3cyZ1Q2?=
 =?utf-8?B?QnZjWkFCSW1uVTR6bkpNY016WThzV0M2MzdBcmc4Y1g5UURiZm1GSXorSkFO?=
 =?utf-8?B?dWQ4TXFTVm5FZE5xTDMvN2NaRlF6UDdmTWRlalN3N3M0VG11V1pRbjE2M1BG?=
 =?utf-8?B?WkxWNjBrdS9WT2o0K1ZrRmlEUHhRWEx5bFAyMDdLMVFDTHFmSTBGVjRKQkhE?=
 =?utf-8?B?YmF3QVROZFNUVy93ZGpyN20vK3lhZFJXdENKQmI2Ylp4eUxlY0dXNk5MVzJY?=
 =?utf-8?B?RjByVXI0azI4dkF4MFhWK0RTSGZ3ZVRsczVSdnFtdEtVRmtYMzREN2tobitr?=
 =?utf-8?B?dUg0dmlkQjg1cG5HS2ZjOVFoWUh2b245YjJTaS90Z05tQzlUdi9OVFVJZjBO?=
 =?utf-8?B?Smd2ci9xYkJRYVRmVnlYc2Ezc0U1ZjZVdktMeXhrYllyekJpU0xFU082WXFT?=
 =?utf-8?B?M29OZ2lYVHMxQ1htc2pkR01mTzFqZU1ISC9Ddkd5ZGlmS1RYM3hxN1VycU92?=
 =?utf-8?B?WWlFZ1VCR2JWeDk2dmN6THh6UkRvRDRYTDgvT0xPTC9obnhON2tSTWhMZFZs?=
 =?utf-8?B?UFhnZTE1RTB5TzlmSURmbE5Vc1RnaXNHOHJoNEpIbXNmTTZpcXBQSDZNRHRn?=
 =?utf-8?B?dUQxWllxaW82aDlKajQrbUZvWjZYTU9COGhWWE8yN1QrWGlPZHY4SEJuR2Y1?=
 =?utf-8?B?OVhYR1BtTGZ3SkhMc1hvVDZwSExYODlsamNDK1VtWkFTYVlGS25BeTF2K0dW?=
 =?utf-8?B?RG1lUFU0dzBJQWhlanNjK1pMODF4QzI4MlVzMGxodUlQMkVFWUUvWFY0TlFT?=
 =?utf-8?B?U3FERTFIQTVGTmx4b2NHdFVKak9QTko4dFRGZlJoa0xJZ2JnS1Q2VmNMOVF4?=
 =?utf-8?B?TEFmL242T0ZxUThaSmo5NWh5Tyt6UG9GbmsreVVGWTdxOWJBeVpZREpYa21N?=
 =?utf-8?B?TjlETExlY2pGcUpqR0cyVWgvTEEzdDFyc05lRkQyejhTN01GYW4vSldMVDRJ?=
 =?utf-8?B?d3g1ekkvbHMyTzZRQmRlREhZR01JTnJTOGtPSlY3TVl3WEp6YlIvK2pxeG44?=
 =?utf-8?B?dHdyZFUyakNWclVELytiT1BsZzlLeXlLVnRwd1lGQTRsZ1E0d2QwYjgyRjBr?=
 =?utf-8?B?KzVMS3h1UnV1R2Z1MkVOWWh5MlgvLzJoeENJVjlLeHZydmxEUUFjWEIvWm9K?=
 =?utf-8?B?YjVkTXFPMy83bTJUSk1NWUJJTVMwaUtXcVRFQkkySk9mSUo0ZXU5bjVRNVlh?=
 =?utf-8?B?cWNLYmNCT201M3hGYnBWWWdEUHJqbWdkdUN1K0doa28xazVoMEpoNzdyZ2dK?=
 =?utf-8?B?enpUREJ6SHhLZGM1V0E4V3hzMHltNDNCN0dIYjViL1pSYzBhUjJ3Tm9YY3I0?=
 =?utf-8?B?cnRqQVFNVnNtVSsvc3lxT0c1SWd5NTlCemFzclU3SVRZdHg1MnB1Snh0Ty9p?=
 =?utf-8?B?bmRJemZOK0kxcGJ6SjlEUFkvd0s3VFlDOHFDQnRZeHF0a0VXNVVTVkR1QWI5?=
 =?utf-8?B?Z05MRWVjY1hQYUdxZGdiTU1lOWkvWVVzbzFIKzg3NjFwYnZXU3VCRXJlUitn?=
 =?utf-8?B?bmhpc3RUekJhM1cyS2ZCRjVqSjVYM0MyMmpLcmRJc1FkNGlFMFVhbUlGdlV2?=
 =?utf-8?B?V0I2Q2ZiUWxMbTlvYkVIc0VLM1RrTDlSbjM3REtxZktDNEM5SUlkVkJXcFIw?=
 =?utf-8?B?ZkZrVHd5RjBZVHFFOWxGY0NFNVAwTk9MbHVBdG1GM1hnZ0t5NG5DQjJlamEy?=
 =?utf-8?B?UUJKdGR4RHF3Vmp5ZCt0c1htRnRWUGNKS0hGVnpNSnJzb3EzV0pSWjVVUE93?=
 =?utf-8?B?emJZSkRNSy96NGZnaVNQMTRNclU3RU1MZnJMK3lFc2dRZDVkL1B1N1hUV25O?=
 =?utf-8?B?ZlBaYk41OE9SbkNwR01peE4rS0RzbkttYWVJRCtUQjZ2Ymx6Q0REZz09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 76282a4a-91be-4d98-99eb-08df59c66d04
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:41:27.9784 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mGbBjHhuuWlCzz6kCF8DEjPGD2AUwQWWXcACU8kzGloqQ2QNp3i8KuYnEXWjNKdA5jhzTxGOavt/hv2CYStZBKSBaOHMxeuvQSPhDGB2MqY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB909424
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Elle,

On 12/14/26 5:38 AM, Elle Rhumsaa via B4 Relay wrote:
> [You don't often get email from devnull+elle.weathered-steel.dev@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> From: Elle Rhumsaa <elle@weathered-steel.dev>
> 
> Defines the `OPENSSL_ENGINE_STUBS` macro to provide stubs for the
> deprecated OpenSSL Engine APIs.
> 

This constant only exists on OpenSSL 4.x, which doesn't support engines. 
The proper fix is to remove engine support where it's not supported. Can 
you give 
https://lore.kernel.org/u-boot/20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de 
a try instead please? And report if it doesn't work for you.

Cheers,
Quentin
