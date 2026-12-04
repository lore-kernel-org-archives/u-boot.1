Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3B2606A333
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 12:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vPmaXwzk;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=UhrxisSQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F09061BBC;
	Fri,  4 Dec 2026 12:21:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PmxWxBnoClhE; Fri,  4 Dec 2026 12:21:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3D68661B32
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796386894;
	b=rq6y6IOcgCKCmwt4JPms2yFkZHmSLXFRkxmqSWhO04NTKhGxbX+Rrp97e8PvAFgh4U4z
	 17yd69ROddKJ4ByTpIl8coqfX0kIopNHRStKUmp4WHYXy9IfDZTaiPbMAnoB0U82UFZXG
	 VTdfm0C8KrDIV/L/9ZqrwnTYUwDJJiNnyVG2ADndFjBIXF49Wj2jmVeVWrmaGIGIZBQhw
	 3x435QYExQPTfM85k6Bw0l3sv+wQPEuL/t2pYofabSTcBVf9VkHvl6nANT5sKl++gvYRY
	 W4udNydpy8dnmb+7cmFBHZulnnpMyZXpj/Dy4dvLPuHOIg0MJhvPcrlRb+gOXLunN4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796386894;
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
	bh=1nW26StQ+2njUQ8UklOhdHQ1hxttNQ0GiuLNGRQ/XI8=;
	b=pNh0aEItkqPenVow8ogAoBCqejRQ7B5EWYlAunDT2elHcChRxY8xqGEeTmn8qoio+nf1
	 4rRqdn+aBp7Ap0hYbPDcR0Pm9SSJZyCJN2gdLU5DPjI9d3BABtTJxZaRoQMMFKacaPO2g
	 l5RDgF84ErzEFOOQJ61qOeF4RkwTSfGBcpCH8T+e0duCiT1GGT9Ue6/iLKZATh3Yas7QN
	 yE821vdb0j8G6EH4DuQE0nyG06Me80aurqeTHVGCsXGxMDFLNHXYfMJJSC16NYGXBExxD
	 HtehoKuYM6JgQJi6ATLhIrljit/8LyhjoPE2e+Hv5OgEnzsfPoZBWX++E2BJoY563pg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796386894;
	bh=1nW26StQ+2njUQ8UklOhdHQ1hxttNQ0GiuLNGRQ/XI8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vPmaXwzkPuxSgknsrKxRedcGADSNiXAkTemg8a8MqIcuDPaGBtnihU4Hsuqgvdhrp
	 g0bzmKGyRQoI4hPpp+t3asn+sg1WABVzy3m6zQDh02Ny5PnXYPngOttUgRaFVpWq+V
	 nhjBrS8TX6480CyYKJKQ7MwLb/RHC2Lym863RTmvXhDzNaJmmAookO3VUANdhbGVQ9
	 s26ZuNW26m0WRIuSEpy4OQKomy1BSS+Ci2YA3dSm/3AXIqEY1a06m5FjHpb0IVIsNa
	 7FxtLYcAZedne1WWi5yMqZrGMxFJX9epw1/xGrYgJEfDWPtQ1aSwgv7ZE3oIwd7TkX
	 5LksW30V+fJ4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D68661B32;
	Fri,  4 Dec 2026 12:21:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A380E9BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:21:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 94D2940E7C
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:21:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hxzrSmYi8RaC for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 12:21:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E0F9340E78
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
 header.s=selector1 header.b=UhrxisSQ
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E0F9340E78
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1nW26StQ+2njUQ8UklOhdHQ1hxttNQ0GiuLNGRQ/XI8=;
 b=UhrxisSQSFHgof5z/37i/MIi7KdNCvxjezWSt12ah8QXrus6qn1ZoREx57xjkSKnOuh/OQGUtVwxsu4zQdQPUnrn4rHOS3hznutTUNkmPYvdbrLKJGaGzYR6d2+vpyHB3um3PVsrITIB+mofkKMMJPos0EvKgnn0+s9sj+m0Eos=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by AM9PR04MB7619.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 4 Dec 2026 12:21:20 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 12:21:20 +0000
Message-ID: <c8d4901a-2f34-46a3-962e-a1088a51311c@cherry.de>
Date: Fri, 4 Dec 2026 13:21:18 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] binman: test: only run OpenSSL engine tests when
 engines are supported
To: Quentin Schulz <foss+uboot@0leil.net>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 u-boot@lists.u-boot-project.org
Cc: Eddie Kovsky <ekovsky@redhat.com>,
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
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261203-openssl-no-engine-v1-3-bf7928ad90ac@cherry.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0134.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34a::19) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|AM9PR04MB7619:EE_
X-MS-PublicTrafficType: Email
client-request-id: bad4830c-3b49-4d6f-b864-3d65537f7c48
request-id: 70ee7951-759c-4d22-870d-08df52011a31
X-MS-Office365-Filtering-Correlation-Id: 70ee7951-759c-4d22-870d-08df52011a31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|7416014|10070799003|1800799024|366016|376014|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261021135927099003|261026140227099003|261026121527099003|261022115727099003|261022105027099003|261022075727099003|11063799006|56012099006|4143699003|10067099003|261009223327099003|18002099003|22082099003|261009223027099003|261009221227099003|261009221727099003|261009220027099003|6133799003;
X-Microsoft-Antispam-Message-Info: s/YzDqaaKDlwl83dqo8yt+itBPHu+EEPIRc/T96ZC4JHeR39TzHPS8h9fqw45Vq60IEDi5kf9rKeBKkCQgl8YRKKTAkA8lvFXLLw7EuJeo1peToB0ltWTCJxQnu9gwmEFrsg1d50WRBd4PVWGSqdxjZcNxyPs/Hk1F8wojSYR1gXwRrD+E2H9DwEsHXyIbmE1/JKbPleWMG7UlntCx0b7mB7QauDAkAP6BzxvndxH/8/tSgxEgv4/rRHK6H3pk0aqSZ7WbvZcYvps4WDGCvLTdO9JTA1o/oNugzpnu6WTLlothUqLbUDp9Jo9CohnRdG8FGS5k7vciJNQQw3QQtJQSYj9bt9ezx6BzIZIQYwNv/Y3nruEfXYOLMTeqC5woLodwZ30e3b3W84XyiDlH9POWWJzS/u1y5DQd+FgdCSVBdmrt4wtnR3N9SfAj0/cMxHKhxQCFEGgFLXdrpO8JxeBCn0LqjUJzKwafwE5Em6NJ8ZfP/WHXVXND9zYVgqQsC+jDxjGNVit2tZc6t/W651Y3kVe/xV4SieIOBSAXwvtUsnPBSqGqn3f1kggDj18kkaQ1UmM2opQUYJZLtf7iLhk0KdNGwhlOTgkxAIWDmTu/+Z3epRkxQaRjuBHpwrnEeR+u71sPhOj5y0sS2O2NjFuI+XAY0Ty/2sZ7wsS1xD2aI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(7416014)(10070799003)(1800799024)(366016)(376014)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261021135927099003)(261026140227099003)(261026121527099003)(261022115727099003)(261022105027099003)(261022075727099003)(11063799006)(56012099006)(4143699003)(10067099003)(261009223327099003)(18002099003)(22082099003)(261009223027099003)(261009221227099003)(261009221727099003)(261009220027099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UUpVSEkwbFpmSSt2aHR4bEh5WEhKL3psMWQrUzl0ZkZtNGk5VDhGZEpxWG5y?=
 =?utf-8?B?Y3lPUno3V0ljL0RRQUNYT0JTUVpZcWJ0YjY0eEowdXh1STlaaUxtN1Fxamdz?=
 =?utf-8?B?TklQRXVmZy9WTHI4SGlkZjNQTEtyNmNhbmdPQW5qTTFuQ3JqWi9MelpxMC9s?=
 =?utf-8?B?QWordGcyaGRrOWxpTkp2eTU1Yi83a2FxNXp6aWI4SHBuZ3kxWnJ5bzhTZFAy?=
 =?utf-8?B?ZEJlM2tBdElNQkU4Y0JCRk5LN2lQcnk2QnBqaURrVzJaZm93akIwTXJBTExV?=
 =?utf-8?B?dnJQSXd3bEl4QTlwQ3o0SUtrQnBkV2FjTWdhWEhJVzd5YUZxRllTZ05LODF3?=
 =?utf-8?B?TUwrak5yN1IwcU00MGg0VFVYcjVMNHN4RVdUUlhzOFJqUTdRRWxqcVJEbnBC?=
 =?utf-8?B?TlBCVWtkelZjQjVOblU2L0ZoY2xVVDE5ZXZrRTk0aVZPS2FjSmc0TEd0Z2p1?=
 =?utf-8?B?bkIweGExdVdFcGJ1cnFScndxaElGN2FIb2dhdzdGMDI4YnRiczdqK2VjZ2I1?=
 =?utf-8?B?L2FPdUlPMUljYkNJamV1Ry9HbWwyNDUySjRIcEdjYUNMVjhVYmtCR1VBelpN?=
 =?utf-8?B?Y2tSVzhuWmZ6Lzg5MGRlSDNFTTVxYWJ5amFiVDlCRmpWS0p3eTVSNG9oVk5T?=
 =?utf-8?B?S25NYm4zWHc4TXl5VkFtV29MSUVtZXBiS3lWVldCZVRsWVFXN1ZBbDlrWjNT?=
 =?utf-8?B?SzloR1o4NTZML3dBM1JHRDYyTlFTRzFld0hnY1IwQXVYR1JLUU0xZ2ZSOFJZ?=
 =?utf-8?B?Yms3UXRIU2xhbG96akRDRmVjTTA5VWlWajU5MW01SnlCVG5NeW5qUzc3M3Bo?=
 =?utf-8?B?WnhwYXpSUHZ6SVUveGFXMkE0MjIyenc5clNpblBEbjBiaGx4OHpocVZLNnhK?=
 =?utf-8?B?YkRIVE8vbk93Y1lwMGpjS0NtZCtJRHhIa056OUl1RmpQK0hvcXlMWFdadWxv?=
 =?utf-8?B?RjZLTnh3bHNJVXFpNHlTUDUySTZkTGROTXllQWlHRThBUTNrUS9TUCs3NXdI?=
 =?utf-8?B?bGdDeHJHYVJQQyt3YkttcG5KTnljSU5WUitxU1RLeVhlSW9STkJBQi9welNY?=
 =?utf-8?B?SlJzTWF6NTBWOFFGLzA4NDlTTlBWZjFxMHB0ajZxOFVMVnVqb0JOWmZiQTFv?=
 =?utf-8?B?U1dPS3JYVU1zTjUweTFTNFRucDNoZW1VQlNXWVhjV1FOOWljTWNJd0VTbDhG?=
 =?utf-8?B?SGsvVEp2SG00S1loYm13dDI5bk5pRDZBbVhvNGxkTmRMZ1liVU9DN3pOUHRs?=
 =?utf-8?B?cFhQWWNQSXF5aUJjNUxnbkYwUnk3ZGJTQ012YTB2c2lhNXg4OXFqbTlaamNp?=
 =?utf-8?B?VHV3dUE0RS9tK2szU2lESHpudDhoQkR5VU9YRkhlY0ltcmdsZ295ak9VSncr?=
 =?utf-8?B?UC9vM3VxYmhENUR3OWt5WFNFMUEvUDRwa2VHVXFoZ2p5Y3hXQVRMVFRPUzNX?=
 =?utf-8?B?cExMaVVkMmpvYTRmRFd4bHhBbnZCRzRDUW9mc3A2Y0c1S0JiazhXRllHRThj?=
 =?utf-8?B?RTQ0MU9BUFBnd0c3Q0JRL1lvREk0RG5XWndDd1VuSU5WR2s2UGt1Rm9TQVBT?=
 =?utf-8?B?MnNjSlBualpIRzVSL05ZTk9GWndNNUZkc3pTcnQ4cURtaFdPNFlIK2RpWTRv?=
 =?utf-8?B?YkdMZ1RTdFZna3BSRVgvMUdOTndpUEZFMHI1WmRRYVFUcFI2R3dFaVRlVkxO?=
 =?utf-8?B?TU4zdVBrWkV5RVFrT25ScXQxbDZ5aVJjaFFjM1lsR0ZsZy9tLzJyb1lacDUx?=
 =?utf-8?B?WVBjMHAvcFd0NGl4QzVXR1EzWmZuWlI4dkRIVDhHcDljb3ZwZmEyc0JhQWg1?=
 =?utf-8?B?SXdqeUxSWkpCT013L1V4eU44eUZPMmU4RkVnVnUrVmhLcXJ0VDIyRlRYSlc4?=
 =?utf-8?B?Y1I5MXJQOEowcXNIYnhzM2RCZ3dpTForLzUvd0xVRFhMalR0ak1SWFNIZEtw?=
 =?utf-8?B?amExRmYvN2RJUm1lakZUWGJOVURFYURERmhFZVE4bUVIMlU1VWFCRjBOa2Zl?=
 =?utf-8?B?VWNKdnZ1bzU4S2dHL3ZnanVudnpmSzMzMUZ5Nytucy93YkZ1RkJEeDNKL0Ir?=
 =?utf-8?B?dGlMK1hIeWg4UUZMYm5tTWFYdWFiZUtrUmxnOU1XN1RSU3NNWUlHNjBPcFVO?=
 =?utf-8?B?OSsxS2VsRk9jNDl2RWtTUU9aamY3WmlHWUtaampiS2xTYldCbkpqZUI3bUdh?=
 =?utf-8?B?SzNUZDcvMld3VTIvRFFQcENRWTBWTFB6ekNIVThwVDl4bDIySk4wSFBlSDlW?=
 =?utf-8?B?aHFHV05SNU42eTdNZnRFNlBLNmQvMEFLNisyV3o1dHVhNDgzK2dteTg2YnJl?=
 =?utf-8?B?TmJKU3BadzF0TEtqTGU5T2Q5Y2NDbXptc3libGZITGFHaVVId05iNjlFeTdx?=
 =?utf-8?Q?jLS2D+9ZPKOfNvVVM/6Zn948tGd90GXmGa/Aw4eRpCLCz?=
X-MS-Exchange-AntiSpam-MessageData-1: 4dgy5RdyzMDswtcg3s68S39G444agAxqD9g=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 70ee7951-759c-4d22-870d-08df52011a31
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:21:19.9561 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kn4tpAGYVRryBHdCAjc3ESCbFjG+t1hTQGHF2eY7uyeO2wHzFdtGTYAoL6p9le4uY8tuZ+nUibdqaU2hTHmvSlNg8msAde36sennM2K+tdE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7619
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

On 12/3/26 10:56 AM, Quentin Schulz wrote:
> From: Quentin Schulz <quentin.schulz@cherry.de>
> 
> We have tests making use of OpenSSL engines, and they depend on engines
> being supported by OpenSSL at build time both for compiling our dummy
> OpenSSL engine but also for mkimage to be able to make use of engines
> (via lib/rsa/rsa-sign.c).
> 
> This is an issue because OpenSSL engine support has been deprecated in
> OpenSSL 3.x and is removed in OpenSSL 4.x. This is an even bigger issue
> because Fedora decided starting f41 it'll not ship openssl/engine.h
> anymore by default (one needs to install openssl-devel-engine) so the
> binman test suite will fail when attempting to compile our dummy engine
> or when trying to sign with a PKCS11 OpenSSL engine.
> 
> There's a bit of a dependency issue because *technically* Fedora (41-44)
> still supports engines even though it declares it does not, it just
> discourages you to *build* software with engine support (you need to
> install openssl-devel-engine to work around this). So you *could*
> theoretically use engines for signing FIT images, provided you have a
> lib/rsa/rsa-sign.c (via mkimage) compiled with support for engines.
> Considering we build tools in CI just before running the binman test
> suite and that I'm assuming people will follow this to run the test
> suite (I do), I made the decision to have mkimage and binman come from
> the same U-Boot tree and thus trust what Fedora tells us is possible or
> not by having a small tool follow the same ifdefery we have in
> lib/rsa/rsa-sign.c to gate engine support.
> 
> Note that I know binman tests isn't the right place to test mkimage, but
> the signing infrastructure already exists so I'm abusing it right now
> for that purpose, until we figure out a better way to test signing with
> mkimage (without needing to run the binman test suite).
> 
> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
> ---
>   lib/rsa/rsa-sign.c                           |  1 +
>   tools/binman/ftest.py                        | 30 +++++++++++++++++++++++++++-
>   tools/binman/test/Makefile                   | 13 +++++++++---
>   tools/binman/test/openssl-engine-supported.c | 12 +++++++++++
>   4 files changed, 52 insertions(+), 4 deletions(-)
> 
> diff --git a/lib/rsa/rsa-sign.c b/lib/rsa/rsa-sign.c
> index 82dd161155ee..c64344946ea3 100644
> --- a/lib/rsa/rsa-sign.c
> +++ b/lib/rsa/rsa-sign.c
> @@ -19,6 +19,7 @@
>   #include <openssl/err.h>
>   #include <openssl/ssl.h>
>   #include <openssl/evp.h>
> +// Keep ifdefery in sync with tools/binman/test/openssl-engine-supported.c
>   #if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE) && !defined(OPENSSL_NO_DEPRECATED_3_0)
>   # define OSSL_ENGINE_SUPPORTED
>   # include <openssl/engine.h>
> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
> index 567ffa96b2b4..73551929bc84 100644
> --- a/tools/binman/ftest.py
> +++ b/tools/binman/ftest.py
> @@ -8472,6 +8472,13 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>              OpenSSL Engine"""
>           if not elf.ELF_TOOLS:
>               self.skipTest('Python elftools not available')
> +
> +        ossl_engines_path = TestFunctional._elf_testdir
> +        try:
> +            tools.run(ossl_engines_path + '/openssl-engine-supported')
> +        except ValueError:
> +            self.skipTest('OpenSSL does not support engines')
> +
>           entry_args = {
>               'of-list': 'test-fdt1',
>               'default-dt': 'test-fdt1',
> @@ -8483,7 +8490,6 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>           self._MakeInputFile('dev.crt', data)
>   
>           test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
> -        ossl_engines_path = TestFunctional._elf_testdir
>           # Make OpenSSL find our dummy-rsa-engine engine
>           with unittest.mock.patch.dict('os.environ',
>                                         {'OPENSSL_ENGINES': ossl_engines_path}):
> @@ -8545,6 +8551,17 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>           softhsm2_util = bintool.Bintool.create('softhsm2_util')
>           self._CheckBintool(softhsm2_util)
>   
> +        # Technically, if we get an mkimage from the distro built with engine
> +        # supported, instead of building it ourselves, and there's a pkcs11
> +        # engine package available for that distro, this test should pass and
> +        # not be skipped. This corner case is however difficult to detect so we
> +        # just skip this test for now.
> +        ossl_engines_path = TestFunctional._elf_testdir
> +        try:
> +            tools.run(ossl_engines_path + '/openssl-engine-supported')
> +        except ValueError:
> +            self.skipTest('OpenSSL does not support engines')
> +
>           try:
>               tools.run('openssl', 'engine', 'dynamic', '-c', 'pkcs11')
>           except ValueError:
> @@ -8620,6 +8637,17 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>           softhsm2_util = bintool.Bintool.create('softhsm2_util')
>           self._CheckBintool(softhsm2_util)
>   
> +        # Technically, if we get an mkimage from the distro built with engine
> +        # supported, instead of building it ourselves, and there's a pkcs11
> +        # engine package available for that distro, this test should pass and
> +        # not be skipped. This corner case is however difficult to detect so we
> +        # just skip this test for now.
> +        ossl_engines_path = TestFunctional._elf_testdir
> +        try:
> +            tools.run(ossl_engines_path + '/openssl-engine-supported')
> +        except ValueError:
> +            self.skipTest('OpenSSL does not support engines')
> +
>           try:
>               tools.run('openssl', 'engine', 'dynamic', '-c', 'pkcs11')
>           except ValueError:
> diff --git a/tools/binman/test/Makefile b/tools/binman/test/Makefile
> index 783bb4f62cd0..81a303ad2434 100644
> --- a/tools/binman/test/Makefile
> +++ b/tools/binman/test/Makefile
> @@ -37,7 +37,7 @@ TARGETS = u_boot_ucode_ptr u_boot_no_ucode_ptr bss_data bss_data_zero \
>   	u_boot_binman_syms u_boot_binman_syms.bin u_boot_binman_syms_bad \
>   	u_boot_binman_syms_size u_boot_binman_syms_x86 embed_data \
>   	u_boot_binman_embed u_boot_binman_embed_sm elf_sections \
> -	elf_sections_tee blob_syms.bin dummy-rsa-engine.so
> +	elf_sections_tee blob_syms.bin dummy-rsa-engine.so openssl-engine-supported
>   
>   all: $(TARGETS)
>   
> @@ -89,8 +89,15 @@ elf_sections: elf_sections.c
>   elf_sections_tee: CFLAGS += $(LDS_EFL_SECTIONS_TEE)
>   elf_sections_tee: elf_sections_tee.c
>   
> -dummy-rsa-engine.so: $(SRC)fit/dummy-rsa-engine.c
> -	$(CC) -fPIC -shared -lcrypto -lssl -o $@ $<
> +openssl-engine-supported: $(SRC)openssl-engine-supported.c
> +	$(CC) -fPIC -o $@ $<
> +
> +dummy-rsa-engine.so: $(SRC)fit/dummy-rsa-engine.c openssl-engine-supported
> +	if ./openssl-engine-supported; then			\
> +		$(CC) -fPIC -shared -lcrypto -lssl -o $@ $<;	\
> +	else							\
> +		touch $@;					\
> +	fi
>   

I'm considering ditching this logic here and simply have the whole of 
dummy-rsa-engine.c guarded by an ifdef OSSL_ENGINE_SUPPORTED. 
openssl-engine-supported would then only be used in binman test suite. I 
don't need an openssl-provider-support for provider support as I can 
simply run
openssl list -providers
to detect if providers are supported (I cannot do that with engines, 
because of Fedora 41-44 supporting engines, but not building new engines 
or code making use of engines, without openssl-devel-engine package).
The benefit would be a simpler Makefile and consistency between the 
implementations for the dummy provider and engine.

Cheers,
Quentin
