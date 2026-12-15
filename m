Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D17606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 11:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=S1cC9wOw;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=bkAv/QF/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE0664047B;
	Tue, 15 Dec 2026 11:18:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EQXMO2DbgtW7; Tue, 15 Dec 2026 11:18:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 19ADC404EC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797333521;
	b=Q4VxHyLrLi82WVAJRuaZIO7oISsZX3YmbdGEPGdaAGQhJEo23x77gud9UALZLSrEpbBK
	 z+BmFSc/0TZZw+A3q2I0aOphwdoRrYYurHYp5cEaRp3hUL6qB9qv7bRK9WtbZJfU78PYt
	 PsD+Yx87DQAcimsd5YhAceASdby0LU8wVMhd0BYfafRd6b0Pkl0YM6spfrO/UOzm+ApXB
	 0zf2+pnp2wGanl8SywSTF/L7xnfy6QF4aM/5glQxsO9DQy5paKqQr+UJIuD1BBt4VIQNw
	 ActUO8q5VPvl42SAMWBkFltQtoEfvfxHCttIVr9SnEtZQKbD7n9n/hUvIlSTXb1/G0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797333521;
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
	bh=oELkaFhIJ2N0CQcUbBJSIC85O1vZdjJcUdvPrtdZoTE=;
	b=Z0WnmjDdGWnrZyuA+9WgidQC0ljK2t/y4NjfilwFE8ZMEOs8vTazPjB6wvXIPWuyrx/L
	 1hIdHO5n1BarE+qDrgTd2089aSW5caQTzL6gNs1H8sPZr0NJs7tLuWdXzvxnfL9VKn3T6
	 3hONeXJzuQP9nInkAChLughkc6JXgAKdGhe6Xbgu7N8D4F5a0qFbhIU6+PwbOlWAAReyg
	 G/n80zbS3GaZPWyabfIxdca+2NvJMkVYmvZ4OreMAA02z2Hwk+rcskcXmQR7mZnPQMny9
	 fPKre/un6IruhonFpQfh/vc/+4FLTP1snnVtdPKqP1+liTNHVz4AvqiHur79jB7eGMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797333521;
	bh=oELkaFhIJ2N0CQcUbBJSIC85O1vZdjJcUdvPrtdZoTE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=S1cC9wOww151RJ6DJcznQPMy61aPaewPZaJLMeUXpg5sg4qWwhlA+BpWGwqWP/m03
	 b1/4Fewu7BrffziwXmAhusv90kYQJMtPhvE1PxJ7ps4G7hJpM9mrIz7CwhGdbeGWGE
	 qG7t84xAmS8ty5wsYG9UHWO8xlgpwXlVmTLX+aWt8EPYL/YvpZgDJOYPjRTWOC8J1z
	 idPUwyna7wAsFW3hM0E6yf0cIxUEq9ahe56O4k5AUNx+/K/MI7BjI4JunlQXiBRciS
	 LDfB/FaAhoBR3n3r7WHJ54ynU8JQQ1iNFK5lA49vPBGD9a39U1GW4FFw40ETWrAc0Z
	 RJ1Ry7HjdaL5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 19ADC404EC;
	Tue, 15 Dec 2026 11:18:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4994125C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:18:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4DBF7608A0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:18:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o-QCMWhMNu5B for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 11:18:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3954F605EC
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=bkAv/QF/
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3954F605EC
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oELkaFhIJ2N0CQcUbBJSIC85O1vZdjJcUdvPrtdZoTE=;
 b=bkAv/QF//Lb5cHfSca602HZ90x3UhVu73uyu3SK8fOeHUBHGFYwJzx8gqar1zTuESssGJj3bsHyu/LFLSg6ozEmmm2+VfAV1b7Wsaj1JK8TV3nGES30jW0ksiC/KohOmWmHUjM3BMC87hzwFhYjucyw64J4nJq6vXMSFfRluEiY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by DU2PR04MB8806.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 11:18:17 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 11:18:17 +0000
Message-ID: <86259d8c-21e0-4c97-a221-3fbc6578e3b6@cherry.de>
Date: Tue, 15 Dec 2026 12:18:16 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/7] u_boot_pylib: gitutil: add a format argument to
 log_cmd()
To: Guillaume La Roque <glaroque@baylibre.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>,
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Peter Robinson <pbrobinson@gmail.com>
References: <20261214-remove-patman-v2-0-6b57f86e3c0f@baylibre.com>
 <20261214-remove-patman-v2-2-6b57f86e3c0f@baylibre.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261214-remove-patman-v2-2-6b57f86e3c0f@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIVP296CA0034.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:356::10) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|DU2PR04MB8806:EE_
X-MS-PublicTrafficType: Email
client-request-id: eae5e41a-74c2-4511-8321-bf899609bc10
request-id: 91f3d42b-6483-4b2d-34b9-08df5a9d1e55
X-MS-Office365-Filtering-Correlation-Id: 91f3d42b-6483-4b2d-34b9-08df5a9d1e55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|261021123027099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 0mGu7D0nIivYQbNOPGFqLROUrYnGJDoOli0Ly6txJchBfv0KzVgFla3bD+Wbq9QBZbOVwrBnM2QH23oZR2jtIWKPgU1MEccfTFdwLEycUn2SrkhYCZWTgW6nCdH+061AaHUWMj2aHZlFIB8Fx1OQZI9S7xiSRBG2D4prQi1vh8c+amiAgi8mT3DMwVilQlqSma0eGpcAP+QyXVEusOVOsj5r/Qw2ZVUOI/YmINgKRiM09irqduF80wdNDj3wzV6yrLZc9v0SLmZgXyytx4MHcQjC0xB7IaqcSLBlFUhfP0wmSH7n5CY72ZmlSjLFRWoC97RH0D0IiHUlOsz0zYVUFOQXAejzBSH32EaTsp7+0scu/Pl/Jel56q9qZS4uoUtP6GcKNApMnrZAE384Po/3HcIjUUf4lC1AzhHDwiVSxJAi8N1KuyH4ZLMBlAKsHRpIQ1WcetjhZBCDcmxhvY2jrXGFBmaxilKz2KNWXaG4ho/0pbayPBCToZSaM5qkywlUvnAm7z6lHwe55ggjWhkPO+Sm76Rl/ckQivaohYB8DeVvI/B6w3Z/13f++0ovJePyP0AmeMfK90SJl9Zot60NglgEKZBZs9IbYCKGgRUAeU0wzdKV948q/7qictcrI1uR4qOKWqdajGE7nUzrinoEKTqoVIjJhxzqpJPEmpLRvcs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261021123027099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eVhrYTExdGhDM2srWHRIK2k2TUo0SGp4Tk4vY0R3VVNZRmxJc25GQlRwNXEr?=
 =?utf-8?B?aDE1alBYQTUxQ0R4a3BOZHZpWm5IVUZKWFBtVzBtY210bitKdHdYbE9zOEtu?=
 =?utf-8?B?cCswVEtsam9icGt2Ly83RG9XU0M2ZzM1V3ZBcFFyeGxGNTBNTkgxWlZZVHRM?=
 =?utf-8?B?UkJuWW9pZ0tjTVJMeXEvemFlMWF1a3pwUmJQcDAwZXYzSUZCWTVkRFVzNGRn?=
 =?utf-8?B?UWFIaW1BdFJoRDVxRGFVbGF3RnlFeCtpYzUxdHpNcXpVTndpU3lqRzBWbjUy?=
 =?utf-8?B?dkVPL3hrRHdWVzhVUnIvOXBRd0RnY2NXejlHODhIS1orWGdxUmVNUlRNeVVY?=
 =?utf-8?B?aTZPdkd4UVhuRUs2OWJoZStXSVVCZW5CeTlnM3ROSnBJcyt0WjFJblpXV3hI?=
 =?utf-8?B?b0tNc2RnNWFuVDExc1Q4TlJXTS9OZWYwamxvYVArRytLTkhDenljVGgyRXhu?=
 =?utf-8?B?NGc1VHFzZ2RuZEx1MmlXYWxMZUxBWVZiNjduVWxZcWROM3ZPN2VtdEFhZnE5?=
 =?utf-8?B?dENCRTJLRjhRUkU5UXBEd3doVGtOV1A0Vk9YYzVVNjlJeUZqVFhYb1FlNVdj?=
 =?utf-8?B?OUw2czFPN3BETi9MeXVhemp3b01uK2NKQVNhbHlOcElEejBheUVmNGlxdkZt?=
 =?utf-8?B?b2hTRzJOUEhvMDd3NjNQRkxZcXVkUU1aa1MrVElRbDN2a0VCczhuTjZQTnBI?=
 =?utf-8?B?S0JGeUFacmd6VFkyOWt4OWFMakhtanRrRkxsN05ZQTM4akVsUXFUaXBYNTEw?=
 =?utf-8?B?SUFiQ2hTL0xERjJHMnIzSXRnNzlxRW4xelk3V0YwYU8xVVQvaG5WZmJEREVm?=
 =?utf-8?B?U244MmdjWWtrYlN6b2xjWGkrOG1KSElzd3liUm93TzZGTzUwNUc4dlpmMXYw?=
 =?utf-8?B?ZHpGRmZTVkxyOHF4dkp3TFBsMzVZTS9jckVWS016aTZLQndOVHQ5b3FkbGdC?=
 =?utf-8?B?eGZwVVlmSTk5NVFhYTRyNWlvMnFlelRLS2MyTFBHTFFSZk1vdFJqLys4RVB6?=
 =?utf-8?B?ZmFUWmMvZ1UyQW81Q25oUDhuTEJGT3lKQ3dSdEJCTDNHN3RiUkFDNmd1SkFW?=
 =?utf-8?B?YmNDeUNoZnl0R0FMSDh0UHpRaHhOenNqMWJ1VEU1WlZoMmt1RWtTYTlJRWZz?=
 =?utf-8?B?b3lwY2djcUxFYmZzNjFaUDVxZmsyYlBSVmU4OUdhZnNXWEwyRlQ2anRQUUV5?=
 =?utf-8?B?NGFWbHZzVTQ4ZkY2cUMxYm15SnpIRWp3VzdpQ3FBTytBdXFZTy85Rzc5SFRh?=
 =?utf-8?B?Nm1Vd2x5MzZTdURNaGdKQlgrRTU3QndpK2ZBbXE4VGQxYUpuNUk1MDZRS3JH?=
 =?utf-8?B?WUE0dURxQzgxYzViS0Q5aHFnTFpMSGI0V2xHZjREcUhZb3IxMlNPOXZ2Mjhp?=
 =?utf-8?B?aHVOQWFqaDd5WW1XVWtScEFXYVRtU0VNQlFQSEx3WFlneFJtQ0RLbHZRQ3Q1?=
 =?utf-8?B?QnVkZDRCMVYvYzRMamxqTHFLSCttM09rNi9DSHFQMlo2QmFQMURpUzRBTGg3?=
 =?utf-8?B?RlM0YjhGOFZnZjVXL1FGaXJtQlFXRXduV2ErQ3FFYzNkaCt2UElDZ3B0bG9V?=
 =?utf-8?B?dFlmaWI1QXIyTG9URGdRTHg5eUd6T0phUW9jVnUra0cxZG1KR0ZhMTV0bXI4?=
 =?utf-8?B?YzEzc3locmdaRE9vR3pLcHo5ck5qVFErMUVkc2I2cFBrbmhkbWZ4dmdtVUVC?=
 =?utf-8?B?Q2preE5HY05wUm5vN25Oa0tjQWhCYUNPdzRoWlY4K0pWNkxqalg0elJtekJs?=
 =?utf-8?B?REsxaVUrNlZYeW1MSUx3M2pCekJUK2Q0UDZOZ1gzUzhZaFdXQnFuV1pFejZ4?=
 =?utf-8?B?cDlLVHNyUUVDUzdKQ3N1TDE4RGtRWHArSzd4Ukp4eXhJTnI0YUM2VlNJb0Jq?=
 =?utf-8?B?SjNZQmRsS2F2TFBGend1WWhxeGs5a3lDeWZRVnoxNlBPaldpQ25wK1MvNVVZ?=
 =?utf-8?B?K1B3c2I1ZDFSaHdWQUh0NURycS9pRlQxMVdvL0FPSzNWK3Z0Vnhja0g5MjBP?=
 =?utf-8?B?c2ZmU2dSVHpLQ21mMEpSOGFmaUNnWmZJY01PVWhmQ2srNXc1clk4ajQrZEtJ?=
 =?utf-8?B?QzRmZVJFWE12Z2pmRTlXKzh1V0xWNEswNDh1U3hlOG5FaXp6aitiR3RicTU0?=
 =?utf-8?B?T3R5NlhaRi93a29iK2F5a2hMeW9WbHZVZm9MSk82Z1hNOHhUSlJCSlF1b2F6?=
 =?utf-8?B?TFJwSkZ1RHpKdzF1MUhlWVF6UWVXblVMeTJOaHdzYWpMUlZjd0ZaZjBoY01D?=
 =?utf-8?B?RTRPKzVSTlpNczA4MHZCYjN6WXEvVjVlUlZaQUxtN08vYkRCYStMVHBJMUNu?=
 =?utf-8?B?aTFHR2tVQ09ZdDR1aVFrYm5rNUZTUEhadnZ4TUFWVjIvT2wwWWtCQT09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 91f3d42b-6483-4b2d-34b9-08df5a9d1e55
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:18:17.6475 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GhgSfpw2ux46xsPliCPlQMtaQpzcLTBRB4XwoPD9OdlfDuP8pdq6WjQgBrwaH5TBROD8TJlIOCu32H7hLQj3svEaFKuB9tjT0KeYL671+I4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8806
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guillaume,

On 12/14/26 8:48 PM, Guillaume La Roque wrote:
> Let callers ask git for a custom format instead of adding --format to
> the returned command themselves.
> 
> Suggested-by: Quentin Schulz <quentin.schulz@cherry.de>
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   tools/u_boot_pylib/gitutil.py | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/u_boot_pylib/gitutil.py b/tools/u_boot_pylib/gitutil.py
> index 80a41adfdcac..1035d081c3ab 100644
> --- a/tools/u_boot_pylib/gitutil.py
> +++ b/tools/u_boot_pylib/gitutil.py
> @@ -15,7 +15,7 @@ USE_NO_DECORATE = True
>   
>   
>   def log_cmd(commit_range, git_dir=None, oneline=False, reverse=False,
> -            count=None, decorate=False):
> +            count=None, decorate=False, fmt=None):
>       """Create a command to perform a 'git log'
>   
>       Args:
> @@ -25,6 +25,8 @@ def log_cmd(commit_range, git_dir=None, oneline=False, reverse=False,
>           reverse (bool): True to reverse the log (--reverse)
>           count (int or None): Number of commits to list, or None for no limit
>           decorate (bool): True to use --decorate
> +        fmt (str or None): Format to use for each commit (--format), None
> +            for the default
>   
>       Return:
>           List containing command and arguments to run
> @@ -43,6 +45,8 @@ def log_cmd(commit_range, git_dir=None, oneline=False, reverse=False,
>           cmd.append('--reverse')
>       if count is not None:
>           cmd.append(f'-n{count}')
> +    if fmt:
> +        cmd.append(f'--format={fmt}')

question: do we need escaping here in some cases?

I'm wondering what would happen if we had e.g.

fmt="%H ' %s"
fmt="%H '' --full-diff"

I think it's fine as we don't use shell=True for subprocess.Popen(), but 
maybe double check (maybe even with a test?)?

Cheers,
Quentin
