Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD5A606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 08:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Cgd30iSN;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VecnLS9W
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A4B7405AC;
	Mon, 30 Nov 2026 08:08:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PF-pd8CCdwr1; Mon, 30 Nov 2026 08:08:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4BD87404C0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796026081;
	b=CZzJiHzdR6g42U2m5VU5sK2zhOwB/vfo+1QPXlWzHVZdJhYfyBSbTmcxJd2MNSKzLgbk
	 EW46D8Hr10v7tvBfX7cXXAHoakXiAbgblmD8C4XGj/Ed+ttL/RJdeDrN0NUfLiHi3+UWs
	 AEJrT1KvBMBh/cNykQVQhUc4Qq6Qn+OMTZ8NotdxsbFeFFi4Oj5esR0HPbj4oGzllQSVS
	 OIoikFn3Ix5wx+/sMhoCrwk6t4zPVWALHd+WzQr8MOLUxcKILNl0n7PY0Bv8fn5vkvN96
	 w32n4LwkqGDZJCgpAEaeiDqCzIMsooB6Er8WA8Ks16rn7yF9ADhg3vgNX4hQosDWX7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796026081;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=+aAF7Ve1+neixPML7zwqQmsgl3UCMbUPpVfKq0NC2mw=;
	b=E8mV+LAqhvuK5Oxl72ecfFKPTudidlfQteZaWQLiVwft7CAgXmtIzEYnfpJtq3q6ucOq
	 TrCJybQ07w0a0nu7zII2GN6MFns2MO8NCDO0Ig7SdSNXBFac1sHyclS40x2UowyGjC/jv
	 9CVKJYlZAwI9WwuzZ8pZ6QkIdaFyd9rpa6j0R8GMvPEjmk9TvXxScrWbvGses7ZYvowfw
	 IE2ZzgRgdGcucg0VOikUxqc5O03DKFj2xb9yKzIgeundq9HM5hlCBDjaE0PpEENk1ITCd
	 rLocT5gZmezQjjTVfNQTcf0XEKRK9T1WJF+YTUP8HcEDGfz3IceDxvseGOiKw9p/cqg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VecnLS9W;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796026081;
	bh=+aAF7Ve1+neixPML7zwqQmsgl3UCMbUPpVfKq0NC2mw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Cgd30iSNvEYCLEVim64UJ64rG/9dhrM76UYfMgX2iuDP5rovcLo7cizO4/TyGSR64
	 cN2L19umnQb+p0OzuH6BFSxPipTRAyL6GbPNgJYkKwOnvkSUeEBs5sE6mu0T+S3FPe
	 6XrmqgcyVZ3AYECyaVnaDnGyut1ZdsY3HQ+aOT50qm9v1r/WdJFw8ziGR+Py/+/ZdJ
	 1/hDsA+vNNPKeZQvOThddFYokvQ2U0qso1Q2DCEY0IPIH8I2W7virJLqyYMd262E1L
	 sB5ZJcb0u40usfOwcM00p2mgGJ++yiigQsFQ4nGgdtKzmxj3he64w0Ch3GPesJX8I5
	 pSyw2PS5s4lBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4BD87404C0;
	Mon, 30 Nov 2026 08:08:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A8E88D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:08:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8E9C6404C0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:08:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9whK5UByEMKm for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 08:07:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B01BF40497
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c101::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c101::7;
 helo=bl0pr03cu003.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=VecnLS9W
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazlp170120007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c101::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B01BF40497
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+aAF7Ve1+neixPML7zwqQmsgl3UCMbUPpVfKq0NC2mw=;
 b=VecnLS9WxrlJ/9h8xMiI1K/zqYHmSPQ2Wm0iq+T5gOBAEonpxMphsRSS4TnDvktqJvyms/Ia6fgw4dfZmmRvwUxKngu+WNoWp7i+nV29cc0HvB4mmfCo6jnGznBsVLbiITXv4scD9CES/ltuHFas7uJYHTXa0jD2lDZbLg0eRa4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by MW6PR12MB8960.namprd12.prod.outlook.com (2603:10b6:303:23e::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:07:50 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%3]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 08:07:50 +0000
Message-ID: <1f28d807-0e9b-40d8-980e-5418f4cb043c@amd.com>
Date: Mon, 30 Nov 2026 09:07:45 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] i2c: mux: Inherit bus speed from parent when
 clock-frequency is missing
To: Heiko Schocher <hs@nabladev.com>, u-boot@lists.u-boot-project.org,
 git@amd.com
Cc: Tom Rini <trini@konsulko.com>
References: <0e51dc507acacd4d4bd05c1ffe97f859c6e1f7f3.1795186947.git.michal.simek@amd.com>
 <449b70b4-0ebc-9fb7-ad96-48fd519d3da7@nabladev.com>
 <c4ea1ad6-bc81-e1e9-80c8-eb3e4f0adb44@nabladev.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <c4ea1ad6-bc81-e1e9-80c8-eb3e4f0adb44@nabladev.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ2PR07CA0010.namprd07.prod.outlook.com
 (2603:10b6:a03:505::27) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|MW6PR12MB8960:EE_
X-MS-Office365-Filtering-Correlation-Id: 63f61cf3-019d-45ba-450c-08df4eb906d0
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|11063799006|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: yMm3KqJrHsZ8Vk9PofwK4J14aUd+rXoMZI5svGahvz8ngY/xi+BEbKD/W939Y27K/a5YvfbcQ42F3iteUkqeSKOH0CPCEHK48GrGj5Lmbja/9ypxwEzkfupzqnwU8LjKzUJeoV0NyQ6VRqL4aNWU1daKOWUUNfqiqOZabEN8n9LD7eyWt6MTA5OolF+lZP3envtShB+0Mbn59sRpRQXWgXeQiFY9EtfiRtdS1AxdOjIXjtyiO2sP4qvAliAJif5DGknDD12kVX5PIoulsNdlXU6E8fQBzscQO83gbbBKZ5DfklSIpQkE68cVnglUfDHTN3oDs4DKIX2/BmzQl4pdsKwuJ8pEA9sOi4eJpHo8nDtLbLIQtMe22xR6qxFbxMzNJna6FWqtkp4c/7RvfUHF1haTOklmTLfq5YrU0ygmImzsMeSbW1k81almgVYNzqMvqxRfJgl1lR40Go/IJLEeBCm9ZPAQjgbZmPbz1KI6LZu2tn6GZBt9FbBjLxR/grQo+31C4gS5JF1Wl2GjG9BNTU7y+eEWJySE+1RbMYcYhW2uELM+jKOQiwi5MX9sZEJspbHYCeiDnLxCCp6rofkdXilRVZFzlLn+UAtXLsw0+WSALs6HuQE78/I2ie42PQ0ysNl0rx5PhwX1JvUkL6IJFIFeklOXse6zbd46PaYd+kE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZnBtQk9RcDZNUkQ4eUx2dHplUmNKWElEeFY1aGFMS2lBRloxWU5VeFkxTDcv?=
 =?utf-8?B?ZWs5YnNYNkpOWGwrNW5LTVBxWDQ3WmJjeHN2eFlZdm12VnJPU3ZhZTFYTDdD?=
 =?utf-8?B?YjBvQkt2R01tT3FxWWhRQ2NFQVdQdjhFSFNCbVliNFhDS1pOL1BROEpOS0NK?=
 =?utf-8?B?V1VwckRqRFhGRHVHNnJqaWM4ZVBIVzRDM1EvQlZiSFE4M2NPQmxQU1lwWlNG?=
 =?utf-8?B?K05wSGQ1aEdXVFBMNk1nL0QxS2NjR0hwTWFkOEZpL0dIWXVEOEloNFpRakRI?=
 =?utf-8?B?c3FNMTRGKytncThublEzcDFHbW1FQ3lnU200bFdYVXM3TjE1Z05ld2Rjdkdv?=
 =?utf-8?B?OTVtWFBSeEhpZDRRNUlXcFE3eEhiWnR5VGFQVDBKNTVYOFJ4ejNSNUZNS0cr?=
 =?utf-8?B?RkZkQXFFaUZHQ0wrclBHemhGNXlXSzNjRzhnZXg3QXlsKzZtNHJiR01ZQU5x?=
 =?utf-8?B?K2I5RVhyN0w3VEdkTEt1cjdIcjAxQ2pFdzRhRDNvZk0xL25TNWtlVE1MclZR?=
 =?utf-8?B?aVZIbmVQMVVwaGxHMk5qNEsyL0FQZkJKRVBQTmhQV045bllqVHQ4enlNcDJl?=
 =?utf-8?B?azZ6RXJiU0dVZkJsUHd6MFhuMmFpSXptbUZXVjROSXpqV2RQWnoxM0t6M1Mr?=
 =?utf-8?B?WkZUNVNKSXpQVGlKQkdwa1FHVTI5cXdyL3FMVGt4U1duWWhmR3Rrb216Y2NH?=
 =?utf-8?B?WnhmSHlwVzBEeDIwNHVxaDZES0xXR1VONnV3TmVCUGFWY2hucytjZEk3OERZ?=
 =?utf-8?B?ck1VZ2RZK0xNQ3ZPd2gveGZRUXo3S0JWNUplVjYzL200cEN4ODlZSW1ockgy?=
 =?utf-8?B?NUI3TTA1NmJrMFNlT0FObjg1WnRaL3h0L042cnBmYUF0RDZzbmlUeFEvTklX?=
 =?utf-8?B?c0lXalVUUkNNTFZ3WEt1VFoxWmQ4a1c3MkZzTy9DeERDSU93amxWRnNTelM4?=
 =?utf-8?B?YzkremZVMkVCR0NIS3I1ZEo0cThiK1JqZmpBN0lEMFpZQXM2dmFwTTlQT1Yw?=
 =?utf-8?B?REFkQWF4NXNRS1Ywa2xWOGNxMVViR0EzZWR4M1I3NVBxVUpiTVRSQmhib1dQ?=
 =?utf-8?B?UzFPcmhBQ0ZXS3Jmc0pFQUpKTER3dFcxYjk2T2pxRnpFRFZHV25BeFpBcy92?=
 =?utf-8?B?eHVFcW5MTVR4MjNkNDB5VXA2OXQvR2QwdmNaSEFLSStZRjJBQWlENFdkOEJo?=
 =?utf-8?B?dTRBSUpZZk82VHBNbFBzenpuQ2xJOHRMUDJHMjYyS05iU3ZHenkrTW95c1U1?=
 =?utf-8?B?MEh1bkRpSExmWkU5WjB1ZERLN3FycmQ0VXRpQTBmSmkvc3hwdHM5RUloT0l6?=
 =?utf-8?B?ajNDKzdhN1lXaGxESXY5bkpETEZvVXBpaEZ5eXBrd2xNbWdBSTRlN2xlZWt6?=
 =?utf-8?B?eG93S1VWYmxJcHp4NWFCcmZFcnc0ZkdoOVhvZTY0VEZlblRMMkJvU2xmVXlG?=
 =?utf-8?B?MXQrY2NNZktDVkg2K3gxWWdIOHlMeVZMN1BYUzZMb2N1Y3VXcm1jKzhTTmo5?=
 =?utf-8?B?Y0U5eWlmbURzdStIU0RWTUZacTBHaXY1aTJRYlhyUldIQU1FUlZ4eU1VYTZy?=
 =?utf-8?B?aWt3UUtjazAxOVJWZzd0Y0RSVEdzQkZnckoxNVRoR1R0OGp5dGFid0tOMC9F?=
 =?utf-8?B?YkR4dVpuVko3TWQ2blphYXBVckwwY2hyam5PMlB5c3dsTkVORCtLYjVBNEN1?=
 =?utf-8?B?N3V4OHpvaTRCTlZJaDJKMHdmc0sycEtiZk9wMEMwV0JyWlZjV3pUa29sNDZa?=
 =?utf-8?B?K0svSUZVRkl4MWxlV0V6N2FmK0x3UjRGQnEyTlM2eDR1S2NXQUdkVjl5MjRj?=
 =?utf-8?B?SVlKc3ZGU0tvSENJSGlSN0t0eld4MVR0dGViUGp6enJ6K3NwSFdDa0VEU2M0?=
 =?utf-8?B?VTZXLytDdG12M2JKcTQrM2tpL1RYZ1k4SUpTMUZKNFJPaDJCUGsvOXVGNXlG?=
 =?utf-8?B?bXNrRTBYVGtHMzRwbUhELzRiTHhMOVlMR2w4OXVGNVlzZi8vYysyRjh4RkJY?=
 =?utf-8?B?U3JSeU5LNEdhTGtic3lkanU1cXc1SE5MdjJDbk1XN2MvaGtlL1BjQWo4bFRS?=
 =?utf-8?B?a2hsMnF1QU5pZ291Z0M5ZnJMNkJwS3piUHg3WVFrV0FaUUllc21GcDJHZEtK?=
 =?utf-8?B?cHhxWXBtT2dQTHBsQmNpbG0ybSt5SWgyYUxUWXFKeDhmdCtRMFJpU1JtbGJv?=
 =?utf-8?B?WWRGY0JzeXIvZmdLQTYzVnpJckwzSndLaWNoU0J6UWNVNnBUN0RNQlBmWWFP?=
 =?utf-8?B?alJlZjNlRzVlMmhXR0lQT1N1bUx1RTViZ0R3ZzRGRXBWbE1WS3prcm1xRUwr?=
 =?utf-8?Q?Yt5aGhPusTwQ69hbwf?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63f61cf3-019d-45ba-450c-08df4eb906d0
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:07:50.1131 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9mvsdnbJ/d9yhjXR6Up1mmsx2dTkm8N5pJYGsCwifOZpxFQtIgIyPs39RB+IZbqI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8960
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/26 08:58, Heiko Schocher wrote:
> Hello Michal,
> 
> On 30.11.26 07:10, Heiko Schocher wrote:
>> Hello Michal,
>>
>> On 20.11.26 16:02, Michal Simek wrote:
>>> Every i2c mux channel is a UCLASS_I2C device, so i2c_post_probe() reads
>>> clock-frequency from the channel node. Channel nodes usually do not
>>> describe it and the I2C_SPEED_STANDARD_RATE fallback is propagated via
>>> i2c_mux_bus_set_bus_speed() to the upstream controller. That silently
>>> lowers e.g. 400kHz configured on the controller to 100kHz as soon as
>>> any device behind the mux is probed.
>>>
>>> Keep using clock-frequency when it is present on the channel node but
>>> otherwise take the speed from the upstream bus without reprogramming
>>> the controller. Add get_bus_speed() to the mux bus to report the speed
>>> of the upstream bus which also handles nested muxes.
>>>
>>> Signed-off-by: Michal Simek <michal.simek@amd.com>
>>> ---
>>>
>>>   drivers/i2c/i2c-uclass.c           | 27 ++++++++++++++++++++++-----
>>>   drivers/i2c/muxes/i2c-mux-uclass.c |  9 +++++++++
>>>   2 files changed, 31 insertions(+), 5 deletions(-)
>>
>> Thanks!
>>
>> Reviewed-by: Heiko Schocher <hs@nabladev.com>
> 
> I am sorry, CI run fails with this patch:
> 
> https://dev.azure.com/hs0298/hs/_build/results?buildId=227&view=results
> 
> Reason is:
> 
> sandbox_spl_defconfig segfaults with this patch, test/py's test_spl.py
> caught it on dm_test_of_plat_parent.
> 
> I can reproduce it locally too.
> 
> """
>    make O=scratchdir sandbox_spl_defconfig
>    make O=scratchdir -j$(nproc)
>    cd scratchdir
>    ./spl/u-boot-spl -u -k dm_test_of_plat_parent </dev/null
> 
> U-Boot SPL 2027.01-rc3-g19a665e3efe1 (Nov 30 2026 - 08:46:37 +0100)
> using memory 0x1a400000-0x1e400000 for malloc()
> Test: dm_test_of_plat_parent: of_platdata.c (flat tree)
> Segmentation fault (core dumped)
> """
> 
> Backtrace:
> """
> Program received signal SIGSEGV, Segmentation fault.
> device_get_uclass_id (dev=<optimized out>) at drivers/core/device.c:1099
> #0  device_get_uclass_id (...) at drivers/core/device.c:1099
> #1  i2c_post_probe (dev=0x42dbb0 <..._i2c_at_0>) at drivers/i2c/i2c-uclass.c:746
> #2  uclass_post_probe_device (...) at drivers/core/uclass.c:803
> ...
> #8  dm_test_of_plat_parent (...) at test/dm/of_platdata.c:217
> """
> 
> i2c_post_probe() runs for every i2c bus, not only mux channels, and
> dev_get_parent() can return NULL for a top level bus, which is exactly
> what happens for i2c0 under CONFIG_SPL_OF_PLATDATA. device_get_uclass_id()
> dereferences that NULL pointer right away.
> 
> May you add a local variable:
> 
>          struct udevice *parent = dev_get_parent(dev);
> 
> and check for it ?
> 
>          if (parent && device_get_uclass_id(parent) == UCLASS_I2C_MUX) {
> 
> Thanks!
> 
> (I would queue the updated patch for next... )
Let me take a look at it and send v2.

Thanks,
Michal



