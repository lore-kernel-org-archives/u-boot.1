Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B08606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 19:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nDpBSgdB;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=jXDZ2cBl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B764960D4B;
	Tue, 15 Dec 2026 19:01:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0rpWJ14BG8xP; Tue, 15 Dec 2026 19:01:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ECFBB60AD4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797361303;
	b=HSbqfRkM4zULxjyih31k1Oj00V2ExBGqtvjmV7YtuyBZ5P26lQ39sax3dj1dzQKTjblO
	 jgIAO7Yc928lmlkpgvAW4NgH/wEc2aOJ9wBnkVoNs5Pq/0E8iTVrGGSWb51aFtzcgYQuX
	 heufWiuHiV6xiPNt1S4xnzElY99bOzh4HKgdO4JSxK+W0X+MR6s0wr7T+qh1u9AD1vkQa
	 dHIbNQSiBH2vrToz3KV8cSEAiFIJMVgeYzIgpEw1whoyR9q03nZmbQheIt/kM5T4R3/dQ
	 rwcVdxwFDI5rCe/WgQBJiy/FrcgksEhaXCNi3tHWI/GbLoq7+xffserYUQOuTveKwrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797361303;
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
	bh=UsoJjDAGlHr5UGbVAqS/k5NedzyDjjQfNw4/pRNJyks=;
	b=b5A8K+AW4e12F5ZkTEPUqjap2dgI1D69hKAp45nYUtoIIpMIW3q5I4ZJW1S0fQAH21M5
	 hm8UDva3Fn8LaDoaV1zDyIrD8rFATRg416b+XB70y3Y40KlMIAUzzlMkW/W8cV6mH7riH
	 x15yjLacpZdQZOv43OJjrXU7WU8o7UIlDdPmynb7FSlUw3D8+7ouqDXKCm3I+2KTqt8SE
	 O1WsqvrzpHzJTndRD3S8uNrFCiR/gM6lIy0Fh4qbrWW015+0nQxfDb8xkD/vJNr90zaPM
	 VgM1RFNz0V5oTZn1pPAX7j19yFr7jt84eQBOsDIKCHeEUiCymYctVxSCoQikeqzoMxw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797361303;
	bh=UsoJjDAGlHr5UGbVAqS/k5NedzyDjjQfNw4/pRNJyks=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nDpBSgdBvEmEDrCASIdRU0HwM1Azr1ksBL5PGvq9hetzmxfPCvCGJwWyaiUvhZI6g
	 g57NgMne0n7S7tTX1i9t7MldjogCeFBQuXGdG+s5LsWCMtVhwJAPhtOClef20CTnlx
	 +57YbMvyLIBvzUjuVoEA6siyJUOhNbPBbUUKPXzi1GEpfKOe3G+DnMRAP5URWekMwk
	 wX1BlMKa91w95t3EMrg086qXGrP+3BiJhhXtCx5bxHZUcNdGuePd3261FuePCvf03h
	 38RsAl9ud1k/i5/2n149QDSDiR/zGakcKxEbUiapdRHOY+/DGZE9GDv+R/RhE3lmgZ
	 SZlDToIEjjDNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ECFBB60AD4;
	Tue, 15 Dec 2026 19:01:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F7A3105
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:01:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5533340D56
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:01:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dRAgBuZ2jsO3 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 19:01:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B5B5F40D51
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
 header.s=selector1 header.b=jXDZ2cBl
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B5B5F40D51
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UsoJjDAGlHr5UGbVAqS/k5NedzyDjjQfNw4/pRNJyks=;
 b=jXDZ2cBlA+xFNuHc+nUVET6CIBJoJPNL0p98+9zDyzOUpyWtB+cmOM95+YTAiLj16K4EWLa+2QW5L/a6+E/1lpe9qV8LE273ahqvX13/Rzqb56jqd6CQiIoCVzs31nyF30fKCW547oQzaBuOfjKuycTcVCin+mVwgTlQiE/x5WY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by PAWPR04MB9886.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 19:01:33 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 19:01:33 +0000
Message-ID: <eb0c23a9-09b8-4cd3-b8c1-50e10532ebb5@cherry.de>
Date: Tue, 15 Dec 2026 20:01:31 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] CI: skip fewer tests
To: Tom Rini <trini@konsulko.com>, Quentin Schulz <foss+uboot@0leil.net>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>
References: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
 <20261215171754.GP3263933@bill-the-cat>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261215171754.GP3263933@bill-the-cat>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR04CA0105.eurprd04.prod.outlook.com
 (2603:10a6:803:64::40) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|PAWPR04MB9886:EE_
X-MS-PublicTrafficType: Email
client-request-id: d75e1922-22d1-4300-9ba3-0c690e3709fc
request-id: 8bb4a710-a15c-44d4-3f14-08df5addd5ae
X-MS-Office365-Filtering-Correlation-Id: 8bb4a710-a15c-44d4-3f14-08df5addd5ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|56012099006|4143699003|22082099003|18002099003|261022115727099003|261028144727099003|261009223027099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: IJAlguzgf5yDKwM2H4ePXHpX3X7Pfi/sW2zK0f8z98XgsjTW839BhH31InCOKR2P8wBs1cmZgHJjcXwaq27avRJCiZfHV8O3feZ13IdP6BinYy3D5canVCW1Wo4KBwYrtPhkBw7q/Qedxis+KOkuRGIsmX3cAVuYZRfED/2HF456/21GZsRtX/y3GWQs8GRag/DaVO7nzfzdnI3nxSd0t3WU5cb2lqUf4n+fJwfQW6yVUS4HLyTpf7crBejhk37nAMMPv8w4/7qjaf0X3WJaOQehabjNXl5Nf20Sl0DhibHfuuxzmGNdhsZwsfy4qRQIQoJuMmyGLWUnmax97erpn2FDWXrQaqksa2vD7e1E8ObfTpS6p4rDXp3aZ69sITPLo7OPefWEzGi1r8A5N8nxMn4kfodiAJ68FhORGVYDFAUmjS4VFjHWAzlMwiKO3nUaguv1J3Marj7wcE/DdgqJYHTbVI3VpGmzxwu60EALqURfKeyuhus0AdtgulfZ4Y/kFfEgFe6JZajfJBjXAQYV3+hyErizxtRpOIH96EjOy9NBW0YKYIw+gfukMbFdtzbAHYVmyhB3jEsak60Ima1EZlftl1LTV3LmxhOThOBvcNsGR/8nm1A0LEz5/QR71TwaCgrZCOj2N8rulqevzJSCJmNbTTq8smSgcduT76hT8bE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261022115727099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dmV2OVVMZ2ZvNjZCNmVPekhDR1F1cDBvSGVpazNBUVRLUTFDTVF5Tk1pazEw?=
 =?utf-8?B?U1RSSjZqbjEzQXpsNXA5dGswR2U0ZC9CQjg0NnVFc2o4YWI5emJVVC9ZeGVq?=
 =?utf-8?B?bWNQN2dBVU4vSFRKNE9ObklBMURDbjRybmh3UmFXK2hpa0Q5ZUdkVGhHRExt?=
 =?utf-8?B?ZWtUSFgwTHNtcSs2MlZoRmttTXY0NWxjQzdneXkweXFRZkJiNTg0OWFkYSt1?=
 =?utf-8?B?RDdpN2g4VzJnNldzNFducHlObmRPWE0ybXNXV3hFVnFkZlVuNzVRYVRkOTEx?=
 =?utf-8?B?MnRUSGJPbnBPdyt3azBtWHlab0JsNzBoRlBvVEMyOEp0WmZFaEdXcXd2Zmtp?=
 =?utf-8?B?QUlPdEpTZ0hEb3IwOWNuMVdzTU03SFBnYjVpSXNERVA0QzFHcU9HeGVZOHJY?=
 =?utf-8?B?ZnV6ZkJXalhtUWFXdjBUYVE3T0g0Z2VkNCtoakxmYXE3MDRUYW1INFhjeWda?=
 =?utf-8?B?YWRRWFR4cGZzRHFSdkgzNVlvUkNtOFZrZDdEYjl2Q0NuOGcvVEJsUkJ0K3VQ?=
 =?utf-8?B?Smc1V1BXaEJXY3BQY2NlTWROYVVhZjk2cmwwOVJ0dVl6UCtVY1dBa2FQeFoz?=
 =?utf-8?B?OFlaOCtuNkp2NWNjbURxdmZ1RDFkS0NlY2dQNmhwMjhhQU1kV0lEdXdiRnd3?=
 =?utf-8?B?eUNYaTE4eEpjUDF2QUwwY0drSndFTk40eFNySm9idXVaTmlmTm1MQTY3OGw0?=
 =?utf-8?B?VlhaRmVucjQvNVFjdEFiM3VVMFlaWmN4QU53VkVHbDkxLy81a0dsTlVLZi9w?=
 =?utf-8?B?bkYvWTZtRktML2RqSUdFdE15WjM3WDJ6K21xN1hkcVYwVzhab3FCVW4xZk05?=
 =?utf-8?B?MitQUUlweFFiMUpjNEx3eXk5TjdQQmhsTnZVdkVmQkFYTnpPMkhCWUI0ZHEz?=
 =?utf-8?B?NkJQeVQvelVSaHlOenEyZjJtT2J0K0VNNDg2cXpjWjYvR3M3b1ZnM2ZLc0Rj?=
 =?utf-8?B?RXA2S0dQOGwwNTNzdG0zYVhocWQ3a2NpWEdGM3N0RVl4TTVYcDEzRUxwQTRH?=
 =?utf-8?B?aVU4c1pwRzhDV01tUUhEbzJhQ1dKL3hiNFBHN21QOWZtM2Y5OGdobTF4WFY0?=
 =?utf-8?B?Q0VIN0xvcnY5VDE4MHFpOHR3bElSV3ZuL3dFdHlwekJ2SzBGRWJXRUZ1Rzdu?=
 =?utf-8?B?djdPbms2STFWOWJrRHNoS3p1MldORXBzcjdBdDVZVEIxWHg2Mm1lNGR2K0NC?=
 =?utf-8?B?UzRod0ppZ012ejh2MTJoYVNKeHQ5SGJWa0MwdFZsNzRpeXE0K0dFTU4rUXA1?=
 =?utf-8?B?ZVZCcDhLd2RVUWRhRjZFbVNJZnpxc1RsdkVjaElaK0FKYnNrbEh1ekxDOWJu?=
 =?utf-8?B?SWkzbVN4NHVqWitKWVorZlgvNVkvc1F0Z1g3YnRKUEdFUDBXSjRzb0Y3eU9S?=
 =?utf-8?B?YnRsZEdDYjdNbyt0K09keXBJWTM2N241UkZ2M29rUlYyK3hkMnJiVHFUdTdR?=
 =?utf-8?B?K3g3WlFKU2NWbHhOTzJ2Zms2ZzhWbjZTZ1gvWkZJczIwc3RWbFovYitrc3ZC?=
 =?utf-8?B?RHhLZXFBQmMxYUdxNjRDVUszOHI4YnFVYVZ1TnN5ZU5KMy9qbFJxZXBkUWU4?=
 =?utf-8?B?aGpqOUs0Y21YRlJWMlNpQ0tJYTB3TFM2dDJIMnFjU2RVb1lSNnE2aS8zM0Q1?=
 =?utf-8?B?SzdhMXJVT3BNTTlPQUYwcGVjejJIYkJ6TGw1NUhtRWx3d3RNZEYrOGRuTTNM?=
 =?utf-8?B?bWRkdlVKaDhJNGx5YjBzaVE2bDhTbkQ4MUFXbEptY2IzcXV4ZVQ3VGdRa2Ux?=
 =?utf-8?B?QU5TdjNLMmhUK3Z4cFJGS3l2a0pXSEM4a08yUkFjVXhMaWZrU3EwaFJoazNL?=
 =?utf-8?B?TG5sbUxVK3BYUFVmMU9VdU5ZazBIZkRQeHJ2MjIrcG96OUZaQ1lzRHJJZXUz?=
 =?utf-8?B?bmFkMVQ4T1haWFR5a2pwMnhzdFUreVNQUHROM0RaNVdxK0RvdkU3aTBLU3VK?=
 =?utf-8?B?RGJ3bkZ6Z1hKQUNqcEszdWwwVEZKQ1BZcXBlRXcwUzl6U00zejhtNlJwNXNO?=
 =?utf-8?B?czZUYVpzd0M4MlJoK3dYTnBjY0FFZ2oybC91SXdaa1FCYlRIQkp3aTFFYXpv?=
 =?utf-8?B?UDZVeXB6WkNKQ2wrZjZPZ0VQc25IdkpzVks1SEJMWE03TGQ5dStlQ2hjSXo4?=
 =?utf-8?B?bW0xMTFhTEN5a2dGUitHay9zMHc2UEZLK3FWT3l6cjNLYi9uUmptT291Z0lh?=
 =?utf-8?B?VHdKUnpnbmh4dUhkSmEzTXc0OEo2bUJBWEs3aDdMNCt5a3EybjV0Kzd2djNz?=
 =?utf-8?B?YVZVWDNhUUdIV29ZM3JQa3hWaUhrYVVURHhZdGE1UEdIM2dBV1JzTytFWnFs?=
 =?utf-8?B?aEFvNS9UVWc0NlJzYmRpSXVJZnVKalFaNlloY1VyUzliRVNXQ2RIZz09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 8bb4a710-a15c-44d4-3f14-08df5addd5ae
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:01:33.0888 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eAAZoMIYcDCOiv0zFs4F0BTUuTJINKTv07BIe0gTNxy+c9yyplhSYZelN9AhNVNuL2E3tWvvAPXCtFs1WV/AhjL75KHT0VgUOgsaqZRD7Yc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9886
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/26 6:17 PM, Tom Rini wrote:
> On Fri, Dec 04, 2026 at 08:12:26PM +0100, Quentin Schulz wrote:
> 
>> Our CI skips a lot of tests, this adds some back that are easy.
>>
>> It's mostly due to missing packages in the container image. Of course,
>> the changes made in this series only apply once we have a new container
>> image published to DockerHub and we update .gitlab-ci.yml to make use of
>> it.
> 
> Thanks for doing the work here. Some of these are a little surprising as
> I thought the squashfs tests were run already and more reliable. In a
> few other cases:
> 

Probably should ping the people who implemented this and see if they can 
help. I don't like it's flakey, it could mean we access uninitialized 
memory and that changes what the cmd prints for example.

> [snip]
>   
>> == missing defconfig with CMD_LOG enabled
>> test/py/tests/test_log.py::test_log_format SKIPPED
>>
>> Then some others likely due to no board having a proper config set (this
>> is something related to the test environment for boards, haven't looked
>> into it yet, this likely involves u-boot-test-hooks or something):
>>
>> == missing env__bootstage_cmd_file
>> test/py/tests/test_bootstage.py::test_bootstage_stash_and_unstash SKIPPED
> 
> These are ones that we test in the Sage lab, as I can enable them for Pi
> (and in the case of bootstage stuff, configure appropriate memory
> locations).
> 

Ah, was only parsing .gitlab-ci.yml and had forgotten about 
.gitlab-ci-sage-lab.yml. Please ignore the CMD_LOG one then :)

Do you have some hint at where to look for what would define those 
files/variables (speaking of env__bootstage_cmd_file as requested by the 
test suite for example, or anything else really).

>> == suspecting missing env__efi_helloworld_net_http_test_skip
>> test/py/tests/test_efi_loader.py::test_efi_helloworld_net_http SKIPPED
> 
> I thought we did test this in CI on some platforms, but I guess it's
> only Azure we do the hoops for a python-based http server. Mailing list
> archive may explain why it's not in Gitlab? But it's also done in Sage,
> where we also do some other network tests (and a kernel boot test).
> 

I didn't run any of the jobs in sage-lab, so maybe there's fewer tests 
that aren't run. I've started them now, let's see if I can remove some 
from the list.

Cheers,
Quentin
