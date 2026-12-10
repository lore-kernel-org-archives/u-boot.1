Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B922606A33B
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 20:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vdPe57xF;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=gjuUCl0T
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CE4DC60B4A;
	Thu, 10 Dec 2026 20:18:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kWIoj0c3t3Da; Thu, 10 Dec 2026 20:18:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F06AC60B27
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796933890;
	b=T4WAGqBNUjcS4L2IFq3+6bcFIsLz3LS1ZHdlWGQvMhme3zG6y0KPTECJq4Kuu84TkD3J
	 cSPXPAYTc5Xh4GUSS9nMZ7aFX+ElICU0uDHCW/WscpfwdjlynCaA6zUMBQwfmgF8Nv1ZS
	 280srd7G/gCXrhWQBce7WQoVoM+q6Y6hWJlenXP9qroJMQAB/3o323HNY0cncBb0m48uS
	 9B4v/wn18/MvpQo4lf44AL0QyqfoVcdQ2GV0IOvakw8wPhHHsjoFxklRY1OzJD98bUVeW
	 PDXCYuX889BFWDLKtVZr3SXijRabRWVO1/OsmYNL8XgUBfOPyZUjf3HewUDpm9zhL/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796933890;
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
	bh=xcZBK+cIxtCEzljEgKBFV0bSCwxKMCOWfWejjHku40w=;
	b=RcEBfoueOZ3wJP2w65A+Cv9VrcS3MfPaZBkxsBzrnO5sFG5nRtJ+hEvDIZRND3PH8EIV
	 V5TrBgcFn9byhqh/fKcCTvg3RntP07IdzUrKNB1VlZd6HEW+DXNdV4t/3t/X8ewNlu/Sw
	 UAFkxhauElFmgagWGJ3RP2CWsosaERFcWFIFGqtat3yhdFcBoraD2xnvLj+VVi63jYpuF
	 xcvw0mCGNIKBf4PJLdgNJcEOAu2z0blFpr/i2AQrOHBFDw32+aVKCLO8CidlCrUU0OdDe
	 BeQPWYLtsHGC4aNFUuhOWp/W3Jye58mQn4atU5tdhQX0P3w7IjNC3hDH9wDBO/1oHnA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796933890;
	bh=xcZBK+cIxtCEzljEgKBFV0bSCwxKMCOWfWejjHku40w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vdPe57xFU9nzNQPOUWMaNGqaYzwmnXF8D9V1jZS3uSArSpnGu8TgJvXVG72tJoP48
	 V/IrjKNsWz7UZqn6XUSKDQV/d1zVk4ioE4wUGipeDVHJZ87KxIXOwlK+v2B5WbXGiz
	 0JXWAFWGL3UP8YvfZQofu1Wk31obNk1KecixCT6l1rs/IhBmF4STn9CPc/FqrtcBm+
	 ueTKSDH870sl3kMuI9+Ay3XAlwCfn/W368eugf+i7cxbgkIIJXj9CmohU2E7BZw3R7
	 LCP5Ig7mkyL8IPx6BMG7V1qeZb5aaUbJHEcvC8HP1xlvH7sqYRv/N5KbiZmII22lFN
	 eoQJP+UBzsXPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F06AC60B27;
	Thu, 10 Dec 2026 20:18:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 08ADC364
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:18:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EE82140CC2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:18:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eFcDAQ9MyuXg for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 20:18:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6308640CB9
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=gjuUCl0T
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6308640CB9
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xcZBK+cIxtCEzljEgKBFV0bSCwxKMCOWfWejjHku40w=;
 b=gjuUCl0TueE94AE7+Y20TfJrB+Ug5i9luUQqGM+QN9iQEGFB2dC16TvijCMrUJE7SoTj6VIB88r1qpeFVGJSeENCwKFQ0Fd5Dk1mpfhD1IbC8HZ57w4qqm4jukRLCXrXFv/l40MDYf4+XweXkQXO9R0Ax5iz9hBQfWggkB32uV4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by DU2PR04MB9082.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 20:17:55 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 20:17:55 +0000
Message-ID: <080dd976-2655-4740-bb6c-6bc355a1ea7c@cherry.de>
Date: Thu, 10 Dec 2026 21:17:53 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dm: read: Return u32 from dev_read_u32_default()
To: Joshua Yeong <joshua.yeong@starfivetech.com>,
 u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com
References: <20261209084007.3181029-1-joshua.yeong@starfivetech.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261209084007.3181029-1-joshua.yeong@starfivetech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0043.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:48::8) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|DU2PR04MB9082:EE_
X-MS-PublicTrafficType: Email
client-request-id: f0105b3b-f503-4fab-b2e0-49006447f308
request-id: c3867ff7-1269-443d-1deb-08df56faacd0
X-MS-Office365-Filtering-Correlation-Id: c3867ff7-1269-443d-1deb-08df56faacd0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|366016|1800799024|23010399003|376014|11063799006|56012099006|6133799003|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: TvOO1G9rTCya4auJ02LuPFH3UgebyJc2aoH42ftrkKpXRBjQ1cAvdSQm9rSH4EAR2wDaM9KpBkMZ7m8XEtnT78j23DCLgy1F/Vw/da+6/+4dcuIHPHxLCNFZ+Z9XgH2AiZcHubfsFJTazQI2jf9M822gRXY8JBVSGkeRH4iD9svrhro91aDKKemHetKU2/FI0bbhxdkjkm0J6wOvhCnJhvvq58cyQ2OHOWs+VarhZThBqrwaaREuD0Y9Ok5mHhoYk9GFMf8t3is7za4vLKjy1K28YF/jA97ntNkFnbkA82geaRk3Nc4pD4ni5S2cgt97ZGQl340iaSdWTV59RANRJvSp+3SazISkjZp82NIgUa9RaG5n9CAqdSPJOwWQr2NEXMgZFLfWLvEssqsPAABrsUBuY1fEzTxWW2K4RbI2/0ih1FmCRjmwkA6ue6xnTMOQ3tXXmEqH2sgvLcih01gmx8qhgnuPf0bvQ1HCotYsDWEvsedD7DtHIldJbW3neDRQYuARFTtu6XvTHPY9Joe4LyqYCvDHonVvNO4Xh9cnnk2gCPEspDirdZzAHmP4LNtMlVMIw/pFywJu1xTQW2qLukWWrw/toiabR+0gT/ac5LU6gMD9QREOgw/McuNKc2AjFw+W0HG5Un37TEKqGKpx1BKMTgZkSSbdm+F2SRXfDlA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(366016)(1800799024)(23010399003)(376014)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V2ZSY3VocldLZDR3Y2ZGKzdVcE9JTUpqMXZxQ0dFYmRCSVVURzBYTGw0RVRE?=
 =?utf-8?B?cWNRbXlWTjJjUVY3WnlXQkJsUEVlTzdVTkFOcldPcWdLUFlZa3JKSXF3VVAv?=
 =?utf-8?B?a08xQWRKZzllSmo4NkNEZmIvVXhuOFdJUlBFSTZCcWhRYmFueWRTRGZ1c2Yx?=
 =?utf-8?B?WEJZbGFWWjR6TG90anRaQVR6em04dUpJM2ZmZTdlY0k0ZFpMTTd2dU9EY2gw?=
 =?utf-8?B?NjRhdHlLbzFPOGY1cXVneWpQSEZFNUZFQ3k2UlVhQXNUNnQ3TUNtcjhVUzU2?=
 =?utf-8?B?ZjFHM01uOUtha3dGYUlNYkNhd1ZDWG1PMEZjTFExSmppMWlwOVUrWEZvdFNr?=
 =?utf-8?B?RVhPRFJTWjYwWVo3WWFQK3FoR3BLdG1yWWhHeWN1WWNCampWeWw4dmNGbjZB?=
 =?utf-8?B?TFFIa0Q2Zk5aM1FXQWJDVG5IUUpjRStsODd1aERwVFlPTS91YnMvRDg2SzdU?=
 =?utf-8?B?K0R3YzlRSExPemV2dGRrTUZxRitmTUh3SHBHcklsdlF6T25HSEM2bjZESlhR?=
 =?utf-8?B?VzNmdFJaTFhUdDIxQ2VEdGMzcXZiZjNPRkJ6MmpSZVlXWm5XZE9vQ2J5ZkZK?=
 =?utf-8?B?akJEd1dDcmRiZVpFQ0tRaFpObkQyaEpudngxU0h6R0U2Slk4L0EzK1FXdjF2?=
 =?utf-8?B?dTdVSEZIS0tEQ0VvRHVjWTIyYWJaUDF5b2Z0OFNlb3FabDZlbFB5NkZuL204?=
 =?utf-8?B?bmhhVVg1N1ZUSjd1QlpiTCt6YlpsdWxSTi90VzZXT29ZZi96dkQraWR6RGs4?=
 =?utf-8?B?OThWcGFQbGEvaHpva0p2eGRoLzUvWXRLdVZCWjJRSlJqNWdrMFVwSDRCSlNJ?=
 =?utf-8?B?dTBneU9JdGxydVh1ZzVadEF1UE1ZQTIyRDVieTFTNkFGTkJRQzl1THFNWEw0?=
 =?utf-8?B?SUZMZXMyMEpnYlpQSnpDS3dkeVk5OTU5d2orZmJ6dzFDM2FQOC8zV1ZHdWVV?=
 =?utf-8?B?S1VJK3dKY0g5ZjBDR1U5YUQvWVV4SlJreThVcnF2SWc0RDNBTWg2QnZaT2NZ?=
 =?utf-8?B?cEZPU2M4TDdMaFFvT1U0ejBQRGZYZ3Bac0liY3N6TWhGRU4rZ0tiYThsTUxY?=
 =?utf-8?B?TkVrRkM1cUh6bW9DUEdSeXlqdndnUElHa3B2LzNsUTRWRThKWWRPZ3NqL1RR?=
 =?utf-8?B?OVA2S2tGYk1iRDJjUHlPTWxZczQ5a1huYmhwTzJ3N2NSTXpMQ21aaktUczdW?=
 =?utf-8?B?VWpubmtkcnNSWFBOM1NjUWJCU0gyMWJGMjZJbCs0MTFTTzBiSEtvTWxLWXFT?=
 =?utf-8?B?NFpsLzkxQS9pamNYT3pvTTNTZkJudC9jYVJNUTMyVDJGNStyanVKNFAyY0Vt?=
 =?utf-8?B?aE5NWWtabDY0T3A5WDJ5MFo5VVM0ZHVNYld1QXdzSEU5WWZPTlo2dFZzMTRt?=
 =?utf-8?B?bFUxMjU2MjJVQnZwYnZLLzZzcjJoelVqekhkYUVZYkptdlpPZ3loaGRCQ251?=
 =?utf-8?B?Zjd2QTY5V01rOVpvUlpMSU02UE9EaW1MbDIxNm1zbGV0RGVRNDdUcjFzcDUr?=
 =?utf-8?B?WWV5YUFyK2RVWXhMZHhDR0R6WUpTQTR5T2o5YVFKaXpxci84Nm45ZFVyV2lI?=
 =?utf-8?B?dThneUZTRjgwb3NWaS9tNmNmT21XcjJxVm1SODZhNThhK2Nsa2pIMzFLTWh2?=
 =?utf-8?B?eDZnbzdlQitVWENRRE1oNXVMSTRmK0ZZbk1mTFhWQklmSzVJR0o3cHJLTDBo?=
 =?utf-8?B?cDRSWU5kL0w0UVpod0xKK2ZMSjI2emE0YVJZN1J6bHc2Nk1WNE1Nemh0ZUxW?=
 =?utf-8?B?c1dsSHhFbTZrdDgvTnZkbW1LUzlKVmpCcjBBTGhBZEVEN3paNlNKQ1FGZTd3?=
 =?utf-8?B?UGI4bFhRL3YzTmdFTEdhQUNSTTd4RDJsZHkzTkptditpbE0yenFyWUx5V1ZZ?=
 =?utf-8?B?SUhDT3k1M1p1czRpZE5DdERUUENJSkRLcnFTbXVnNGoxTTNTVGdrdS9rdlQz?=
 =?utf-8?B?NGltSkFjN3NVZlRpOE4rYXVhT0hGM2RDQzBXY1RaeWh2VjVFWU4rbkErMFg4?=
 =?utf-8?B?cUY0VFhlQ25GWlJqYTdUVjhKOFJLRnpUS2hReEJHZS8vQ3E3dnRFY0xUQXZx?=
 =?utf-8?B?dTYwL0ppL0xwM3l3T2FjSGoya0ZSMjNvUFhPZzhIeFpMci9JYWRsaDJ2Yjlv?=
 =?utf-8?B?RW5jSVQzSWorSXRwZE9UQkxOS3dXNmtiV0tKNGc1NXg2SVhzVTZlZnJSSlJH?=
 =?utf-8?B?NTNBRjBQWG9sZWljeVF3WDI1MXJ4Rmh3ZzlEWHJqSXZCZGR3MzN6NWkzTDZ1?=
 =?utf-8?B?dTFISFRMS09INzVhMFlxNi82TUI0dzVaY0VpNzV5bHJlb2l5ZUZoWmdXaUZJ?=
 =?utf-8?B?cGVCcUU0M3pMeHY0ODM1RjBnSlVvV3BiS0xQejVOTjZmM2ZFQk5QOVdwb0V3?=
 =?utf-8?Q?OECdZG4Lpn37R0ngDJxbfCtp8y2PeN76MoVPSiXHpKL0Z?=
X-MS-Exchange-AntiSpam-MessageData-1: 2qTopCGqw4yI9c8U1NaHrclN7pDZy2KPUFo=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: c3867ff7-1269-443d-1deb-08df56faacd0
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:17:55.2725 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ivyq7M7Pa7tQIlJvNgrTIJjAe8wZMKkA0RLuVpaNmYq6MwShrv+Lc2Ty8i12e/EW6rbftOMDFtnAsn+plpsTQddmmAYI2iENaqqYYS4VY+8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB9082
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

Hi Joshua,

On 12/9/26 9:40 AM, Joshua Yeong wrote:
> [You don't often get email from joshua.yeong@starfivetech.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> Commit b4b66e2f298e ("dm: core: use u32 instead of int for
> dev_read_u32_default") made the out-of-line dev_read_u32_default()
> return u32, but the inline version used when DM_DEV_READ_INLINE is
> enabled, which is the default without OF_LIVE, still returns int.
> 
> A property holding a value with the top bit set then comes back as a
> negative int, so a caller that checks the result for an error sees
> one where there is none, and a caller that stores it in a 64-bit
> type gets it sign-extended.
> 
> Return u32 here too, as dev_read_s32_default() already does for s32.
> 
> Fixes: f11c7ab94d2d ("dm: core: Add device-based 'read' functions to access DT")
> Fixes: b4b66e2f298e ("dm: core: use u32 instead of int for dev_read_u32_default")

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>

Thanks!
Quentin
