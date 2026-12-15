Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7C6606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 10:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FhuC9UlH;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=RJAsymhv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3E35E60868;
	Tue, 15 Dec 2026 10:21:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zK_erFJggKF9; Tue, 15 Dec 2026 10:21:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4B36260897
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797330118;
	b=QN1ry8vo3HtCgYB89ARE0b7dYDiSxKK3TxCf9RnxxRFRWibFcUzbIz3WqAPBVivb55Uz
	 6RJdDU3oMuryvNitvBExd0ISQhx+YGFYVGz5BApTjedUnR/AFsYGUlw8s4nBd1JSC9Q80
	 ZjxWnms7jt59mcN252lWL1Z1C+Uu3sIor4wm6Fgjj/DCXhroJh7Krn8ZWfodqo5NeT1Ca
	 tE9EwFvxR6WnFqlwBr1uvUJ7fakYi3xblstFxXT9IbMJP37HZc6X/+LRqP7BK8TTlLrUa
	 YRuPy4huqxgr+baJjdiN0WyYA/HlNAwgr6M/BZtl63OlyjyBwCJnSWqe47dzeDzWjtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797330118;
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
	bh=Wk7h/h5AjOZCvQYasvLHOkZpMPuCyTOSyCeNwBE/AmI=;
	b=iC1fD1bhnK6kKJ1+6VgkSVBN4FDJBEvAerBaShvC/45F8hrw1xoOWegmyeBc3XCyCxff
	 burVW/PkgSnetKcD2hczgkhL0ITk2W+ylDMNSCj0GpScCJDbfKPdsy69dc9o5nc2qHBdJ
	 oFrtn3kx6hnNR9V0OvMJ9IL0j26ljA5sX9fr7pLGyY8TgpLDoNAwsT8rsl7ON5psqRzJu
	 y01+gVFl57zJan9bIuBB4vpPR8zrwAcAPgdUP+m1SPo9iJ5ye+kR7f98nzNeUtdylkK6I
	 95JXcDOPHG8YljO2SJ+6jU+WDNEbrEjpGFZDnXrhJOi6BEEZ/0o4bh3sVsva6B2l29A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797330118;
	bh=Wk7h/h5AjOZCvQYasvLHOkZpMPuCyTOSyCeNwBE/AmI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FhuC9UlHxmVjfG4x1p/kiUQGid/xckkw8AWG1/ShuC/Clz6aqk/zS8GapOSulyGw2
	 FpARYxJDXkjV3lgB5z0ElOey2RkVTo2B4vDZ2mXScK37hdQoAdqsliVubuta50C6MY
	 zUSxJwTxiIZanL78GqySYsFWEFsmRO5g6McWOxtQtne/YaejFZKS9Nk2c4cC25YNS/
	 Nen/VP0tnVR4AjFzRjX6IaEXqgi/vGpmXW/qar3D69hbIuknEWHgZe/D3VgZ8Tjyaj
	 xkOtwUKrFWOFDVJJVk6ChD6YanhJA7KwgEyuxNtt4QO9g78G0qGvBUH3QT/GTZSjkX
	 8/nTWsaaI8Pfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B36260897;
	Tue, 15 Dec 2026 10:21:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A3B5525C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:21:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 83306406E4
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:21:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id td7aKZC6SPR8 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 10:21:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AEF36406A2
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=RJAsymhv
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AEF36406A2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wk7h/h5AjOZCvQYasvLHOkZpMPuCyTOSyCeNwBE/AmI=;
 b=RJAsymhvRgi24CJBFpb4dbHecOSWb6JDw1Bz+x6Uuu5HhUdn85lSdDyp9FAwVNqxGjqeSX18DCtkS4rixES5/1vzqcnnhN0T/+Yz0omvwRB9ahZRC0JDxMHfNX1u2WgIpDk5DFUSPTxOCI7nnyE319MwUQI/0+hLq6NhhTROS0U=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by PR3PR04MB7273.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 10:21:47 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 10:21:47 +0000
Message-ID: <92318365-f699-46b7-9381-3e3cd40dfbaf@cherry.de>
Date: Tue, 15 Dec 2026 11:21:46 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/7] doc: convert SVG images for LaTeX and texinfo
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
References: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
 <20261214-fix-doc-building-v2-5-6c7ed0f476f6@baylibre.com>
 <16a47ab9-7334-42a1-b81e-9e8ad77908c9@cherry.de>
 <CAEHHSvZnax=KeSex1QEiDsZ_eS5r7ajPJ4CQ85x=U_c+D5pGbw@mail.gmail.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <CAEHHSvZnax=KeSex1QEiDsZ_eS5r7ajPJ4CQ85x=U_c+D5pGbw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1PR06CA0135.eurprd06.prod.outlook.com
 (2603:10a6:803:a0::28) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|PR3PR04MB7273:EE_
X-MS-PublicTrafficType: Email
client-request-id: 865f6895-7dbb-4fe1-a066-b37866ed553d
request-id: 2d48163b-820a-4ab8-5d59-08df5a95398f
X-MS-Office365-Filtering-Correlation-Id: 2d48163b-820a-4ab8-5d59-08df5a95398f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|5023799004|11063799006|56012099006|4143699003|3023799007|4133799003|22082099003|18002099003|261026121527099003|261026140227099003|261026135527099003|261022113327099003|261022105027099003|261021121427099003|261021130227099003|261022115727099003|261021135927099003|261026130827099003|261021133027099003|261028144727099003|261022075727099003|261021123027099003|261102123227099003|261009223027099003|261009223327099003|261009221727099003|261009220027099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info: m2SodU/HxYJjusg+pKnMDNHvPbWAI2lL4tUIQ/wsDGw1RXPZW7oZaxn9cm+s/xxuKQtQO0C5hIKT+M9c3P03IgRaNUpkBDCBxD1iMtoLvTdICZzK6Jv05SbyIM1t/tZO55z8Nz8fX3vlvTTua6VPdPnykMEMPVD12U4xky48fCiw448ITGoHX08pUnIaHz/7vwkDMHq1pHMp5Vzq790xRkTbv6FcxwLBghuRxo8AqFC0kzFDwzmZNoulW9WMp3+RMUJLbCtEQ/p7H74AYdDvzSBZRHuqcp6UtVtgCKMycmDk3SSWQ8g0P5TaYQS8nNHVElOdCnnYg4yA5V+gDrekg2imcEXRe3xrabOjGWV4kVzwJJLeU2/57w+IpwxGtyOIYEonr/P4H61xmvSIYEyqhCQVwA0rKAYEz4nBjP5MuqhSZ060LngSsvwtB+jgWVGmXJTF5IuxUvy1xB/g4RzO9KWLRMMSONHfOKb9/j8+2TLk9ZYti7fDMHtpNNohnL4KSBM0Rx9zBIENsGeOyHk3lBSS24JTqZxXBVfDZhSAZ0W5rwpbTrILdElPcvc7o1dbucWWy4fBJSI0UMQtfB4wh2XQMFwvd+wafkOOzUCawCXG07gFgN+apSmKm7AeRZceEsw5uCTzo5prihKe06JJzt8VTxkN4KS7qoItPnrDuhc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(5023799004)(11063799006)(56012099006)(4143699003)(3023799007)(4133799003)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261026135527099003)(261022113327099003)(261022105027099003)(261021121427099003)(261021130227099003)(261022115727099003)(261021135927099003)(261026130827099003)(261021133027099003)(261028144727099003)(261022075727099003)(261021123027099003)(261102123227099003)(261009223027099003)(261009223327099003)(261009221727099003)(261009220027099003)(261009221227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SDdMM2hEZ0V5b3doYTRMRTF1dzhjTkhxY2lveGNGSmFyZ3NMS2pvOTgvTXpz?=
 =?utf-8?B?YkpTb3RJSW55WERibUNyNk9uNnJMRHRudlhESk9sNFRvUzZSanMwUER4bFpj?=
 =?utf-8?B?eWZXdmcvZ2U0eDBtaUEyaWR1anMzblVKemRlZE4xcTJPS2taZHoyeTJROGlV?=
 =?utf-8?B?aUgzeGI2NEZ2Z0sydnAzNXJEL1BETDdBNElqb3hlOXhrcE04ZDdEa3ZEdEN4?=
 =?utf-8?B?cUtUR0I2anBXTXBZUWVXbE5aSTZ3TzR3TmM5Q2dxU2tmSUUwckIvRHdvbytw?=
 =?utf-8?B?Z0lKdDZrT0J3SDhqbFRrMGJhMVdWaXJZZlV0UmNmQlJtVGRobVpHZDN6dmVV?=
 =?utf-8?B?Z29DcDBRNnRlTXdTUE5ZTW9yOTI0ZFZwVDAzODV3Q2xQT2Nqelloc0dXNzdW?=
 =?utf-8?B?NzkrdFV0bHVQd1JOWTg1QVpmdDFVdDVBemdsRDJ4RlFKNTVUT0ZPQWxDN1Zw?=
 =?utf-8?B?ekkzSzZiMVMzNWdHTkt2K1ZNNjJ2WmZhQ0ZqemIyWU1CblA3dUthWDVLdXpY?=
 =?utf-8?B?a3pGVzRsNXJydGdQbkFnV29SWDI3MEh1cGJaK3ZTZENGeWd0TEEwQm9RTVhu?=
 =?utf-8?B?MS9TR3hYNFNLM3N6WUJVZ3JUUmVNVXFtb0VmU2N2ZU51UndmaDBvaUhVYk81?=
 =?utf-8?B?RnlzTlNrZVZ6NjdpcmU4cE5MRzE2MzBDQWJ6RjhqdnBNMHUzV0NnSU5SRmtk?=
 =?utf-8?B?RWNkcjdHMS9CTE5zWUhWVGZ2N21UMkNuamRSZC9GR3hhYnlJRXpEczJyZGJD?=
 =?utf-8?B?MzlXbnNkY2htVVVYZllSOFhVc1FwYVBkRDQrbjBpQXJkL2w0K3NZS2I4MlFX?=
 =?utf-8?B?Um52ME5uWHJHb29TellhUzJ0bXRvemdqbDlmRFRoL1FuelpGY0haN2gxSUNr?=
 =?utf-8?B?Zm5Id29YcGVFUXkrcVVCR3R2SVhXdG40b3J5RGtyaTgySXU0Z2NxVHlwcWFt?=
 =?utf-8?B?LzlhREpUMGdvNitBdmdESFNZQlQwSEFjMmp0SWd2d2JsdUVyNUZVSE5NcDlz?=
 =?utf-8?B?ODdVdVNBOWpsTmdJRUwrMjVpWmFpRlhkUUlzeU0xTHRHWmRkV3J5ZW11REgr?=
 =?utf-8?B?OFpnTTcrbDdoU2lMcEx3YXBNZjlEWEkwWDNySGF0d2VuaUJqTWpJM1V2dkRC?=
 =?utf-8?B?MjZ1MERvTllnWHpmU3V5Yk1vc2NJeUR6dnU3bnRDemM4YWUyZFIwSURxZXJC?=
 =?utf-8?B?UW1seTgya1dFaEFoNUhDb1VxQUhpdlJjR2N3NjdqUVpYakRPaGNHcllhTjNo?=
 =?utf-8?B?NmNuRzBtNkUrZnBkVVIyaFErOEYvNm9obkNxbGFLSEY1UXZYN0MrY2JueEpy?=
 =?utf-8?B?RlpsRlZBcGloajcrbGRMbFVXT3pNaFlUcEpkOGdGSzFTMS9kRDhZMUhEWnRU?=
 =?utf-8?B?NDh5VU82bzFmNWw0ZXBBZjNlMk1WN3gzeXZLNVkrb3RFdGJUOUZTRk1pYkV2?=
 =?utf-8?B?MWtkZThmVWNobG44d2prZ2xQb0RNdThETnUwWTZuZ1BkUFI4QndMRHFqdVZN?=
 =?utf-8?B?ZENIMUE0NjZSZDFiNjU4S3RWT3BFaW9vMTZTZW9vMHh2RUM5UXpZRVZFQ3Z0?=
 =?utf-8?B?MC9pRFdscXpTRjYrOUxxQXIrd0NSazd3bkExb2V4UDNtUWJIUDNBUlIydEFM?=
 =?utf-8?B?M1Z2SUhBWFVGZG1WSTE3MVVNS3hjajlDYWZPRHRQTG5pYkcvQWlldE9IRUFG?=
 =?utf-8?B?WXlJM1FoVFJtUWM5alJoRVhmK3lZa1BGMm5HbkRBS1ltcWNocm5ITnRneElk?=
 =?utf-8?B?TnlyZGwxZUpwMzdhWEZMSjVvNEtjSkpsMjFla3paMkh3b0hCZFZHVzRkdWIy?=
 =?utf-8?B?bXZsOWZNYlpkL1ozbS9FcVRhOEFoQ2k5WjkwaS9VMjRSUEJyRGZjeHRJZG5p?=
 =?utf-8?B?aVpHa1h1WVRqOUwzWmY3c2NBS1FjYmJVMHlvd2szRkRhcDJZWXUweDlXRmlK?=
 =?utf-8?B?dEd1VERwNmJsRjhNTktEUndCcG4xQTBhb1Y2aUhrYkNMZTlzTC9zK2FxNjc2?=
 =?utf-8?B?N1R0eklMRGxFS2NGQUlWTkRXSmVLWTVxQnJTb1V1cXJNYUd3UTZZbStjSVY5?=
 =?utf-8?B?QmF4NU9DWUJvSGd4R2lrS2hueFkyODJUdnk0VmlxRHhvQnNYd1JPM1hGd2wz?=
 =?utf-8?B?Y05UcWUwNGpkRlNSRnZzdEozRk5GL3pNQnZZQWsyUjByK1o2cUNLa1hKK1Mw?=
 =?utf-8?B?RFBSRXpoVnR3R0NpSHFPWXVBM3dhbFFFTkNPc1JCLzVUaGwxU1dhU3JJaVpW?=
 =?utf-8?B?N3FhOUJKMzNIam95bHprdUc5MzFrZW9KNHhDTG0zdWU4emQ0Ri9neVpUTkY5?=
 =?utf-8?B?aGZaQ0toVnk5T21wWm14YzN3dGQyV25pSlRzSEVqdXloUHo5MFFtUT09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d48163b-820a-4ab8-5d59-08df5a95398f
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:21:47.4971 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QwavppwYHsivuwWchk6okm6uzUwIwngCGKdID7I5ln9LTp7jRW49Sbp6SUSCOJyofWzHAwhl7VameW81HBz2DnzDNgQGvglbPriDzjai7hQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7273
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 12/15/26 10:24 AM, Julien Stephan wrote:
> Le lun. 14 déc. 2026 à 17:09, Quentin Schulz
> <quentin.schulz@cherry.de> a écrit :
>>
>> Hi Julien,
>>
>> On 12/14/26 5:04 PM, Julien Stephan wrote:
>>> LaTeX cannot include SVG files, and kfigure only converts the images
>>> of its own kernel-figure and kernel-image directives. Many pages use
>>> plain image directives with SVG files, so pdfdocs fails with:
>>>
>>>     ! LaTeX Error: Cannot determine size of graphic in
>>>     boot_diagram_am62.svg (no BoundingBox).
>>>
>>> The texinfo output has the same problem, making texi2pdf fail on the
>>> logo:
>>>
>>>     u-boot.texi:10089: Could not find image file
>>>     u-boot-figures/u-boot_logo_with_text for pdf.
>>>
>>> Enable the sphinx.ext.imgconverter extension, which converts such
>>> images using ImageMagick (already listed as a documentation
>>> dependency) for builders not supporting SVG. The HTML output is not
>>> affected.
>>>
>>> Also list inkscape in the documentation dependencies, needed by
>>> ImageMagick to convert SVG images unless it is built with librsvg.
>>>
>>
>> In yocto-docs, we use sphinxcontrib.rsvgconverter instead (it needs to
>> be >=2.0.0 and I highly suggest using >=2.1.0 instead, due to
>> https://github.com/missinglinkelectronics/sphinxcontrib-svg2pdfconverter/pull/34).
>> This allows to depend on rsvg-convert only, which is provided by
>> librsvg2-bin. From our image, you go from 133MiB added with inkscape
>> (with --no-install-recommends, otherwise 178MiB) to 7MiB. Can you test
>> with that instead please?
>>
> 
> Hi Quentin,
> Awesome, thank you for the hint! It indeed works [1].
> I'll update this series and the series updating the Dockerfile.
> 
> Do we also want to add make pdfdocs in the CI to catch such build regression?
> 

It depends on how long it takes to run, but I'm guessing yes. At the 
same time, if we (or anyone else) aren't publishing this PDF, not sure 
it's an absolute requirement. I'm also not sure if/why we need the 
latexdocs target at all, sphinx-build is capable of doing it on its own 
when requesting a PDF output, c.f. yocto-docs.
We specify the PDFLATEX equivalent from U-Boot via latex_engine in 
conf.py, and then simply call sphinx-build -M latexpdf on it. You may 
need to increase buf_size and pass -silent to LATEXMKOPTS. Not a 
required change to be made to your series, just some sort of JFYI.

Also, cmd_sphinx has -j$(nproc) *and* -j auto. The latter supersedes the 
former, so we can remove the former. Same, only JFYI.

Cheers,
Quentin
