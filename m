Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB310606A32F
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 11:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Xy90OxUr;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=mGN73ldK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A295561628;
	Thu,  3 Dec 2026 11:23:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OhtgYUxORwoq; Thu,  3 Dec 2026 11:23:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 065B3616A6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796297014;
	b=ZRPipSTF2L+7QNcoPB0lMai1dUmAuk3ZoPHevlckKiu5tUbc1SjZr7oKNOVF0n4GLhQC
	 ZqlNsbkSXk83cDIMu7CrpBq3JPzl6/l7WkSM/Ka3MOPOrypHUl1ycCGoBaE08MP8vSYQ+
	 /nH+St3wRKGUQq3mCbDlpmu/AJpFaWRScQDMyfvysb0n/HnOHBfJTNMFL62Ev/DfHG0pA
	 OGOXnWLo/vAEjaNScWNExVxlE2CLhw0oLnSnwjKvz8W66gYCFmskIOpgLVNhiCjT/Haex
	 yTydt/is9X5f9g19c0nvqfajRbyZq/SW1+7V9WizXWG8JGMD0Zubji6iNC1QJdf7hqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796297014;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=ORnOfM6+A2dkf9ONXvL0w2P64Mg/T7kEhUwmSFabddA=;
	b=GDFubHFYsYVINuDdXNRss9W1p5qoQFsZcxmFkF9408+YcHzwx4bxz66gA/UW7URrLo2i
	 eyTdzavJ8JEJDUUdrYBx/BqSC9/2UtMrDLCb+OGou8bpq21KYWeQKkwepwWUTmdkas6+e
	 mlB0xultLQLWivWOyH5Z/xuFY8Glcz4b+L3Y4yu7W7yMdcWWLau7qgM45FL7B06N+pU4O
	 DFDwQXn4yePSNPErJFAa5hMxpWQ1m+Ee683tpkszfF+Uhg5KtdabfzwlRMwhQ7cvOWLlW
	 Ho1TvS1gZNMZufezbZTpm49yjuSoVodle4aJUI2hYEJEXOdxKubX+5VWq7EBmBbOpTQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796297014;
	bh=ORnOfM6+A2dkf9ONXvL0w2P64Mg/T7kEhUwmSFabddA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Xy90OxUrWfVbv8JRYmPxeQPotzJ54X4bwaZ2/U79+4jB9eLVu5JirvX1ZosWcXz3W
	 qmd35/ysTEAeLgfL5ZvDI0uP68ApzLgkK13aywPgT64bZaObbNi2Zat8dunxtmlRNH
	 V+tDp5T0C1hzmDSSvQJKDpi8cabjWRrCAHqUDkJJiBaUyRqvwCjabzdqCczjgfWGwI
	 oOiPoZS7DWCevAiXZIuqE+LO7dwIl8qNZN1DVi1wiO74BWyRBdVEwnZ7PmTYTs/Fhg
	 gehDY4r/POLR2ShLtq0ml6iR5pEVT9tLWr1/ywrSZitsgUE5cNRzWQu8zVHy83zT8N
	 Hu2zmfouzTMBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 065B3616A6;
	Thu,  3 Dec 2026 11:23:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6862C2C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:23:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4B04F400C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:23:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M2IbbZVgmdF4 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 11:23:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 404374008C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=mGN73ldK
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 404374008C
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ORnOfM6+A2dkf9ONXvL0w2P64Mg/T7kEhUwmSFabddA=;
 b=mGN73ldKrdPpuHuUuGyoD5ObnqJATrLh6TJljDBNVbub5LMAkHfCbIrniw+6U1DVsgg2aDFG6uF2d1Uua+aHeWX70DgyV8YREnjQM2kc/aC5QWN9ULmi/gSJHsTWttBmv3zR2zcRq0YD8mH+Jqu4VGQr2X9PFwWavEXGrGBs0Os=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by GV1PR04MB10942.eurprd04.prod.outlook.com (2603:10a6:150:20f::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 11:23:20 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 11:23:19 +0000
Message-ID: <c66409ea-b7c0-47b4-927d-8bb3ce419d92@cherry.de>
Date: Thu, 3 Dec 2026 12:23:16 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] lib: rsa: drop support for engines when OpenSSL
 doesn't support them
To: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Quentin Schulz <foss+uboot@0leil.net>,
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
 <jeremie.dautheribes@bootlin.com>
References: <20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de>
 <20261203-openssl-no-engine-v1-2-bf7928ad90ac@cherry.de>
 <1F099C0B-6009-4097-A619-372F5B8ABF63@gmx.de>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <1F099C0B-6009-4097-A619-372F5B8ABF63@gmx.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0141.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34c::19) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|GV1PR04MB10942:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d8b229e-1051-45aa-5849-08df512fd57e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|366016|10070799003|1800799024|23010399003|5023799004|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|261022115727099003|56012099006|10067099003|261021135927099003|261021121427099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: fhYCSFsoGAiuchbHiZijJh1fLfzFMFZFQYq1lJVGxMnU3xS0+mjLV9CS1SJjk3UK3ePuIWQt8aVp0Py7QPN1E5NvNLF91bjKNCJILtORrHyGeOg5jkBGfQ1nZ8COG2r9gYNNaoWLVvy8lNiM2HtZyTE7u/Ti7Ex/ENIcXV5ggrIGKJdWZP0Th50Z/16dtsxC9Mil2uXgQOBUptPzILzxfW9d0p/ra9jRH2NDdEKTRIYnUbcUkQmvhiBEg5o3/rxVp6r/LYy0BTmNfTwlhF1+1SCpxqerTiW/CtECRVkD/SE2c0mwp/DkPTQitoXOXKV3uNzNc9vQ/uRTq12+2AGuA/JIZvnUh6FTsL7p9RlSj2lDI4h1GOjoxbc8i7GX4JrPqCLSgMk/K66aCuVFDDNTxpCmONzKBrc7AtqzjY8D7fAuTnkJt/hd7ccNBuBBxmi4ngQAYFr3y4nTSbgXov/G77EmS6bRo2Kr02/N3gR1ckprC2d1spdcJiznhahIwa8ce2a+7Ovc42P3lZ+uFFr1IISZeo0MRGyDNUvQ8Ea2YkGuhEmJImQFd1NmrrKCNLeWAESYYt3l4iJGKmh6WqqhIpNM1xM66ZVl4tw6XkGwG2VukjalUbIFSO09ip+9p+rh
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PA3PR04MB11153.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(366016)(10070799003)(1800799024)(23010399003)(5023799004)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261022115727099003)(56012099006)(10067099003)(261021135927099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TEhzVklaMFhmaGcrVFN6bnpOQ3JVQ3BHNjdxVlFPejkxTHdRUHBIYmdlV3Y4?=
 =?utf-8?B?WFM3NUZuQjIwOUJBMGFJUDVzTVMrcnRIZEhmenB0bWdENXZyVWJyL3NyRWwr?=
 =?utf-8?B?TjZnV0xUdis1RTNkRG9FL3FzbWJ3NnhONTZUZUFxeGN6YUs1RThTazE3NVFJ?=
 =?utf-8?B?blY1TDBOc2dWUWNUd0JQVmdaV28zOW9UaVdURldRbjVyRFFSc2srL1M5M0xa?=
 =?utf-8?B?cUxjcGtac1JXdkdnanYyd0h6QldobXJVL2N4VTFlRjdUd3VWU21WUzFqTnpV?=
 =?utf-8?B?ZERoQUFDeHJQTHF4bnkxc0ordlhnb3RsNXdOaEt4U3c1UXg0bm5mVWlSNW92?=
 =?utf-8?B?WFNSRXMzWXB6TFU2b0VZcjFPMnZYRXNLTStpZVRWWXN0NndVc0p0K2JzRjA1?=
 =?utf-8?B?RWhXNEIrbnpERGFnZVpJTVIzM2VaZEFiczIweVNOZXo1NDg3ODdlMU1MVVF0?=
 =?utf-8?B?ekc3TU4rSEQyeTJxZ1NRODF3L29xU3l2eDZNc0JnZUIyQkRGc0NEeHR6bFhK?=
 =?utf-8?B?QmhZQkRYcUttNTF3d2N3R01KTFZqeUFLOEd3OS9sRkdVN3ZLS1paT3R6OWJL?=
 =?utf-8?B?NWtONUZIUExub3RoY0xJR2hCRGdRNTA3dTV6ZndvakZoWlNSUCtEZDIrdlJM?=
 =?utf-8?B?TGs2d0pGbVJaQW9NOGptaVh1MU5sbVJsd0xJV0pxZXVOQWIyMUk1c2JINFR6?=
 =?utf-8?B?eEpWYXBTanNDZVRYSThKeTEwZXM0UmphQW5vT01OV1ZCUUkzdUJ0aHhFNkp1?=
 =?utf-8?B?SmdsWk5ZS1JEd3FqNVlXZDkrdVZWWVBpUWI4bmttQmdTZi9lL08xbUt4eXlZ?=
 =?utf-8?B?TGllcXFRSDlpN2RER0RlcjNtUUc5bVAzbWxkanhKL05OUjllV2JGYjRYWHlp?=
 =?utf-8?B?OWgyR3lWZTJnL3RaSzE5a1NsYUdiMUNTOU9aSi9JNUxYRXdUbHFyWlJ4UmNm?=
 =?utf-8?B?bW5SS0g1U3FBeGR4ZjI0dXFIVHJiWGt5NHpXYUFyR2hCMDdhL01YQ0RPVkJ4?=
 =?utf-8?B?aE5ydHpzaGFxbkRXamlRZklUeGNyTVdqYWF3OTB1emo5a2F5V2tsYUI5dFVX?=
 =?utf-8?B?OXNrd1h4NHovNi81TDMvUXFSZ1B2MFpOcG5lMzdPNXpNL0NGdzFaRFlXZzhW?=
 =?utf-8?B?TS85OXg4QlJVbTJRZGNBNW1yVElHUjRZUFErUExXSDdZYW5KdzJvMDdBai80?=
 =?utf-8?B?THpITzdRSzBCZ08rMm9ualgwREswRGc4SmFsQmE3cS8zNTQvQ1gvVk1nY3ZX?=
 =?utf-8?B?THZia3ZaejdTci9hYml0YjVuS09yS0FmYlhNRENOTEpQSUZuQ0c4aGo5NlRO?=
 =?utf-8?B?a3BrT28zeWV4c1UzbzNqUnRJQnZzSk5vTmpMUyszVlMwbjJOTHk0dlBlSWVU?=
 =?utf-8?B?MncvQk9DdnVNd0ZOT3lTb2Z5RVBuVFRNNFFBaXRmQmlUU0ZJWk0ydWl1dTlt?=
 =?utf-8?B?dFFDMUpmZ0FZZHNWNjZzakNRUEpSNHA2T0lsQ05kRUdESHZQVHZRVy9GOVJh?=
 =?utf-8?B?dEY2SFdkWVdlc1BoaldrQlE1YWNKdlhiRll3TStIcHpCRlpnSUlpbGtpV01D?=
 =?utf-8?B?MWFGaGJuazBIbDNxeU9UT0hCbXVhMHlubGdOMlV4d1MzMFB2ZTJodTJrS0oy?=
 =?utf-8?B?cjNXQU9LUUlXZldpdVlVcVlRT1dPUTJReUFVRUFaQlhVZ2FTdmIweWZ1ZlZF?=
 =?utf-8?B?K2hJZ2oxOFhOWG4wc1I0cnFKa204MjNPNUxUZHgwZm1HNldqcWVScHpEaHFT?=
 =?utf-8?B?RjFCV0xMbUhGQ2FWaTJNTjhmTXF0djRuWmRjUHBnNnZMWmhCY1g2d3NSNHhp?=
 =?utf-8?B?bkJNZjVvRTBEVkdndjVSajJnbTlHRVp1S0NGK09jMC9MeStMSGJobGdvSDNL?=
 =?utf-8?B?eXNhMUp4enpMR0N5Qks0N0t5VVkvN1doZzdYU0ZJTFJVdEJuTG1OOWZIVWl6?=
 =?utf-8?B?UElaVEZpTHV3TTZRR1lOcjZhdFZEM3ArUmRuM0diVCt3YXhadEd6K3hmSHRO?=
 =?utf-8?B?Z056SUxkRTdvMk1WaEk4dGVSTnlQNSsrQ3g3aGs5Q0lYOU9ocmJLeFZPL1NT?=
 =?utf-8?B?STN1aHk1bi90SlpwQ1dtMGh3dHhFNUNFZjZKNm83SFVsOWxiNTNJTUVrTHV3?=
 =?utf-8?B?aFNJNjkvelB0RHk1clovNXp0YWswOUNULzRicVlWU29wQ0d6bW1GOUxCTHVq?=
 =?utf-8?B?K1d1Z2ZUOEJHUlRsTmV2QzdIQllnTlRTOVJnT1FWNFJ0aWtlb0dwcnUzL0hT?=
 =?utf-8?B?amFQclRPZFhPYmRkVTdEVEZBRmFuZTRlUzN1QVdxUTNORkRnTkhPYzR1TUxZ?=
 =?utf-8?B?WWY0VTdValB0WEJUSVMzSmxVdzZZclVyQ3IzbG96NEtqNXUvQVRWVFZGOEpo?=
 =?utf-8?Q?EX6tFQD0Nv+C81bUC04qCmGDHgbDCRnUaakMKX8KJ9JYa?=
X-MS-Exchange-AntiSpam-MessageData-1: WudIgqk7em9AAW+uVciSpztMjn+FPJ631Co=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d8b229e-1051-45aa-5849-08df512fd57e
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:23:19.8802 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tMPc5WxEm6gLGtsYTOPJgvtE6SNwcHsOB5BjaKV/ShYA2fVhk2NBrQU75Xe6fKdkSmAyQXZsA/2Yt6u8duGPLa95PyF1dzzg7N7fiP2zfFc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10942
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heinrich,

On 12/3/26 12:13 PM, Heinrich Schuchardt wrote:
> Am 3. Dezember 2026 10:56:50 MEZ schrieb Quentin Schulz <foss+uboot@0leil.net>:
>> From: Quentin Schulz <quentin.schulz@cherry.de>
>>
>> OpenSSL 4.x has dropped support for OpenSSL engines in favour of
>> providers.
>>
>> Fedora 41 through 44, still on OpenSSL 3.x, have "broken" OpenSSL engine
>> support on purpose[1], by removing /usr/include/openssl/engine.h
>> entirely from the openssl-devel package and moving it into a separate
>> package openssl-devel-engine[2]. The trick though is that OpenSSL
>> libcrypto.so is still built with engine support. So the breakage is only
>> intended for users in the default configuration, when they want to
>> compile an application that uses an engine, or an engine itself. Such is
>> the case of U-Boot (an application (the host signing part) using
>> engines).
>> However, OpenSSL engine packages, such as openssl-pkcs11[3], can still
>> be built on the Fedora infra and made available in the package feed,
>> even when openssl-devel-engine is not installed on the user machine (it
>> is only a build dependency after all). This adds to the confusion when
>> we talk about "OpenSSL without engine support" in general.
>> When the openssl-devel package is installed (but not
>> openssl-devel-engine), /usr/include/openssl/configuration-<arch>.h
>> defines OPENSSL_NO_ENGINE[4] so checking for that constant should be
>> enough on Fedora 41 through 44 to cover the default case, removing
>> support for building anything related to OpenSSL engines. Once
>> openssl-devel-engine is installed, the condition[5] on the absence of
>> the openssl/engine.h header file is unmet, thus OPENSSL_NO_ENGINE is not
>> set by OpenSSL itself and thus it becomes possible to build code with
>> engines on Fedora again (unless you define the constant in your code of
>> course).
>>
>> Now, the user may still want to disable building against deprecated API,
>> which they can do by defining OPENSSL_NO_DEPRECATED_3_0 constant which
>> removes all ENGINE API from the header[6] so we need to handle that case
>> as well.
>>
>> OpenSSL 1.x-based and OpenSSL 3.x-based (without the trick from Fedora,
>> and without OPENSSL_NO_DEPRECATED_3_0/OPENSSL_NO_ENGINE set) distros
>> should not change in behavior (or at best, simply build again, without
>> engine support).
>>
>> When rsa-sign.c is compiled without engine support, requesting an engine
>>from its API will hard fail. This is to avoid silently signing with a
>> local key if one somehow matches the internal name used in the engine
>> (via -k). Using -N when no engine is supported is expected to fail in
>> all cases.
> 
> Is the longterm target to have provider based support for hardware keys?
> 

I would say short term even. I have a local branch with provider support 
(https://git.u-boot-project.org/u-boot/custodians/u-boot-rockchip/-/commits/openssl-providers; 
may become outdated, may be rebased, just use as proof something is in 
the works nothing more). Provider support does not preclude engine 
support as they can co-exist, so there's no worry for backward 
compatibility and we don't need to do a hard switch, so that's good news 
(and it's also nicer for CI as we can test both from the same container 
image, if the given OpenSSL version supports both engines and providers 
(which is the case for our Ubuntu base image)).

I'm rebasing my local branch and cleaning things up, I'm planning to 
have this sent in time for 2027.04.

Cheers,
Quentin
