Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791DD606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 11:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tETmgkbd;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NOY1EtBM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 48F5C608FC;
	Fri, 11 Dec 2026 11:50:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nngJP9aSJJYX; Fri, 11 Dec 2026 11:50:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5628A6083B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796989851;
	b=jSR5+Z1GRY6YOMDefp41NZay//pvkvg+iTBuOiOAT5gWc+Bh4L+3hHbeE5bACQSFhfsG
	 o7ZxRC5yEYPQpjwnPjiz6tNdLISF2l8Nvxjko9USOUH4QRkfkuLh3HwkvOpZ33ZKSKV2b
	 aNzAhGhCUoCYSJLDWqA9G3iGblGMgzXZpbtuYpnWx2Bf2r6dbBDgZnEssQ0x+bV28vFOJ
	 Zp33I4RrM9H10Gdi51LwcC17axTYoZGJ6+myeM09/CSJBWbQpAJDAyt0JMJG/jTfZHCUX
	 O8u/3Amu82uYkc50e3TjkDy6k90j8K/PxF5LFAMrwoPi4CnAD7+V0rs7E04bBAhN8tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796989851;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=TrD9yffOViRiOUqE4S42ssb1E+jkDb9OlM/bZNd4Ew4=;
	b=cBfiAcq9fjmOtpGQtpX+bGpf+xHEdorITtRoPgpj89L3JrmgiMXmIANpHFNRa0PmltFI
	 FYVzQzzHXE3ECHWtvXbCPLTqGCEpSdjRrsR5oUW1xI066C2c8axf9D/EScm6Ec8LiHReV
	 YID4rteSSN4J9PMIbNt30m+VI07sQC773MCnuhtyXs33Cbj/yaLJSh4lP4Gh9jiI4hO3/
	 BNihqeH4VwzTHyPOqgjA5AweSvxW9w/lkMTA9+1nZ+I6VjVquUOk1UO2PoTzd9B+CVl8v
	 RJMvC7gF7KxCWwqMz3AugsP5nCSrlDr88XZRMCyuvZCUPhu5ilsdQ5Io08vdjRzexyQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796989851;
	bh=TrD9yffOViRiOUqE4S42ssb1E+jkDb9OlM/bZNd4Ew4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tETmgkbdZnYt+eb/bsIPsTPJWyCIhM4rnAW4kuca8v95cNgSK+DcmhQlycq5styU7
	 BzLJOxoj/257EW79B/Aa6+9qOkUuYqCIIAfaxR4DwjwoU38BX7mfGCCqQupqhrMQ3w
	 7KhrJtwb5XZvgVXuUqrfwIri/y7qb9tsbHhWyUXQCrCvzU6xA5G+F9Z7uacNdw8GJI
	 P+U+kM0rvEqkhdZPqZEWt4wen0xp5EZY89LWMAYZk6Zx7D3K6D+dVP7vz4hotYcgQu
	 6+pcD05Amohp1telFhQfHNGcvzU64+KfKfaoUUlAzrMQVRMGU4kigNAyyL/zGdOGWr
	 e8716vGcm6ZYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5628A6083B;
	Fri, 11 Dec 2026 11:50:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 33C1F426
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:50:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2531040150
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:50:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IQV7WRZgK2QV for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 11:50:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E13AE400CB
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c111::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c111::5;
 helo=dm1pr04cu001.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=NOY1EtBM
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c111::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E13AE400CB
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TrD9yffOViRiOUqE4S42ssb1E+jkDb9OlM/bZNd4Ew4=;
 b=NOY1EtBMOdUtGKQJVc2wj1oH3+L7gDPI9PZjyWRtMWxhavwk+Dzw/bscWG8Xt0EnZ6Wfd8yU0XjNoshz2WpBbJYTdhxD3aHIelUhcuYa925kOmdoF6y51gL9nAyFozzJNcsNozHW4j/wpdqXZnCopFQbpMHHOEC/VarXtZyV2Uk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by IA1PR12MB8263.namprd12.prod.outlook.com (2603:10b6:208:3f8::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 11:50:42 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 11:50:42 +0000
Message-ID: <972f2975-bdcd-453e-885f-c5862e988ad0@amd.com>
Date: Fri, 11 Dec 2026 12:50:38 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/7] zynq: rsa: fix the boot image verifier
To: Andrea Scian <andrea.scian@dave.eu>,
 Siva Durga Prasad Paladugu <siva.durga.prasad.paladugu@amd.com>,
 u-boot@lists.u-boot-project.org, Love Kumar <love.kumar@amd.com>
Cc: Tom Rini <trini@konsulko.com>
References: <20261119-b4-zynq-rsa-v1-0-62ed5f983d1e@dave.eu>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <20261119-b4-zynq-rsa-v1-0-62ed5f983d1e@dave.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY3PR10CA0023.namprd10.prod.outlook.com
 (2603:10b6:a03:255::28) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|IA1PR12MB8263:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f24db55-e503-4388-98ee-08df577cfbeb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261021121427099003|261009223027099003|261021123027099003|22082099003|18002099003|56012099006|261022115727099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: K/AHa8nufZ+2qZhhymRIkdOMpY/bVxUYDCM0PpUYT1rdApWSAnfpBoExTP6WWNOJjiL0TWTsAE4Zmy7y1n4k7ogzCxSg7BHzX5VJIgZ4bWozbMftCaopLHjD+swUk2Akz0rmLcB4HHYSYcnUefNpk4+o4IFtpaysFuPq0Lfin78LIzUMdxYnk3fl/JQm/YrGGyAZdOyFVSh7MdFDTAB6mFfsWnWmdcAM4GarH4/lqChZhTjlyIIZlG2bXmrCQvwUz6VdNLb/Y2ywzinyVjVXYCegLsDR4k6dqgY/4Fjj00P5oIdPRAsGU6ca2JfzcC8FPd3kgk0PWLHUadPAzeGgrkpT3zVR5/XPLtD7ceMaj9rkY2EMZuzdB4MSHfaL1Hi5ZRRVVgaG1X2GNNW5evTNZ12VWe+r7nCR2H5cBrvq3jVq/shtGuRVrOXwqGe0nnIVdrTwZaijeTgbk6zTl2PBgJTBNIy3Tn4B7GVlnxjXdK6j4aPlucWwftDbgn0vvA/uvvUwzoZ0jUiuow+skAWUoUyYANBUuiMP/xrimZsZ4u/zzbQA54jvm4d5+XgwRqHfRn4HkDtI6QAtXOfcVdQAo7THK5FQJX/525JLc/LicFmi6vSkOSFKPrGjSA58HbrcmBSZRUSHCKAZ0l1UY6H61PIWkyQcvdKL1uCkhyjFnQ8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261021121427099003)(261009223027099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261022115727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?KzU0K1J3eFhPSU5oYnlBY1NweWZHSkRQM3V5THl0djhYbER2UjVyNFVtWFZB?=
 =?utf-8?B?WDhjZGxmYVB6ak9odTZpTXJrUVhVbEpzZ1E4U2N6WldOSWltVE5OZ29UQzYr?=
 =?utf-8?B?ODhtaEZEMjRnajNReXZPNUNONVdhb1RQZktlS2hZanVEaTFrUERnVnpHVVUy?=
 =?utf-8?B?Z3BMekFjNUpPMXNXeGFkT3dHbXIrZnlsZ1UrUjVFa0Vld2pDQzczcW5oYlVm?=
 =?utf-8?B?TkRKa2xoTm5DczVZcFlRZFR2dVR1RXVJOVpMYW90bFMrUVp5aWU3Z1p4R0s1?=
 =?utf-8?B?aFhPN3Fjb3NTRVNGdENoMnp3MFJCMGtzNzRvNXlEYTZ3bUs0Slhvc3ROaGsz?=
 =?utf-8?B?bzc4bkNvaWsyQStFTEpHSkU3aHlQWkJZak9waVZ2WUp1LzRLZjFuSUNLZk9G?=
 =?utf-8?B?S20vNlNiZlpzcDZJMlVNMTVBYm5nczhFTnM5STI5d3RZbGpZeUV1RE1vUkxR?=
 =?utf-8?B?NjVHWnVkSmlnUmd4eEFnNUZHMmljS2VFT2tzSWY4TEx1dHA1cWMvdW5wMHNj?=
 =?utf-8?B?dTN5djNUVVlMMnV5a25kQ1NkQzV3b09NK3d0anpCdk5tNUhFWnE5dTJsZFd2?=
 =?utf-8?B?K1R4WWY4T0ZaNWtrNjhoSVhYV25LU2NpYWt3aUJZTkVNQVNJWk4vcFpXbDVq?=
 =?utf-8?B?azRVRnpGam1URkF3ZGJDYld2MUMzTE1FQUMvSThwTUk3QmhSRHI4Q0NLOEJO?=
 =?utf-8?B?WHEvcHdxWng0V3h5WW1SNnVXTmR0czI3VFNEd05uSmdobXdxRVNqdWtFbS9T?=
 =?utf-8?B?dlZzbGJRdXRSb2YyeDlWSW1RQzlJcHBMVXlCV05pc055WmNGaGVQUEFZdThQ?=
 =?utf-8?B?N3J0THd5Q1BWajhMMHNPRTBmVDdPR1FkeHczVlZvaFF0YTZuWlhGaUFLcDI5?=
 =?utf-8?B?ZCtHRzUrYzVMSmhuQUkwMXVMbVVWTTZSd0pwNTVHMldjVUVVb0hPNjJENi9I?=
 =?utf-8?B?V3hONXlER0JzY252Y0pOVjhybERLM3oyWks5N0UrekxzLzQ1ak9CTGZJb2xz?=
 =?utf-8?B?WlU3RkhERi9QS0djVktNcHRVelAxYjVXaE9EODZqeHFWZmRWOGdKT0VUenh0?=
 =?utf-8?B?WGg2aFFmTHlPZmxHZjNVS1BHRFZmL1B4b092SVZuT1ZNTVlrRVo4R01qMUJt?=
 =?utf-8?B?c1FmZzlabi9aa3B3S0w4OGtmeTVUU1VnV3JXL0FDREFrVCtNb3BBL2R5SFhR?=
 =?utf-8?B?R3F6TTdDUjlKV0RLajFhTWtvZTltSXZSR096eUVEM0dGRlJjRytXaS9rQ0p4?=
 =?utf-8?B?RzVUT1hSRXkvOVVwOVpGd3lybmVCTFFmR0wyL0VCRnl0ZnJ5WmhPczZLWGpm?=
 =?utf-8?B?K0dMclh6NnVvNjRGVWRITkkrOGhRUExSejdPYjdOQjM2VWlpTFF4OUFLYWs5?=
 =?utf-8?B?MUhFY0lWL1YrTkFUTWZNSlZpaWlNSTJIWUtycjAvak9JZWdpR2doVEpMaGNB?=
 =?utf-8?B?U3prZVZMaEYwcC9RUmUwVzQ4bStLU1JtV0M4UjJ1UE5NNTZ4MWhBUnI2ZENw?=
 =?utf-8?B?UnNnRTRFYWZIdU1BeUxuRGk3NCs3U1kvTkltZUZUTVYzdCt4d0t5aHZQd1Bh?=
 =?utf-8?B?ZTQydnRjNmIrY2xxd3JLWTI4WlVwWUVhd1FiMjIyS2lscUQydjlDUzJGT0lQ?=
 =?utf-8?B?Tm92TlZabGdiQzRROEEva2pRU3I4bWhxTjJMNllsUVBFSGQrMFpTV2JnQ3Zu?=
 =?utf-8?B?NENFb1VJSmJTWlZqaDJWNDBLMEVUbDZjWkRsUXVoSUVOVkQ5OVJNb0R1dkxR?=
 =?utf-8?B?ejJ0V2RZVlFwK0ZhV2MvL3VpRWxNVU5GTWUvV2kzUGl5NTJhaG40Q25qdU1a?=
 =?utf-8?B?QWJZRWV6WTNFOEpyN1l0RUlqZVRSUmN5UjJXKzRXWWVnT2llc0J6azJpRnR0?=
 =?utf-8?B?MER2L3ZRUzRkZ3NXcFM0ak5URGpvNnFMRWNKUW1TU3hzZmwvc0tYUjdiSDFr?=
 =?utf-8?B?NnJUWFhhUjBoekZhUmlpbHpLMUJFYWhaTHdtMGRkY2hJU0tiYzlIblZ1QVFm?=
 =?utf-8?B?ZFBmWE42bGlRMHNRTW1QRm1mS0lJZXczUEtZQ0dGelpXMFEyb24rMlVEZlRN?=
 =?utf-8?B?SEtkdFVzb29xR25ad1hBREJUOXorUHQzQjVOa2ROYTBpQllER3RoT2xMVEg0?=
 =?utf-8?B?Q3ZvTElMalB1TzRNWVFuMVFMUGl3WHhnNjBvQzZIdkFLWlo0SHdHTTZzOFF6?=
 =?utf-8?B?NWZ5dG1EZWVZb3czR2JESi90bHJaUzh5NE5PQkVHcTU2WnMyWnBPQjZyTUZJ?=
 =?utf-8?B?UzFuN2duQjBCUEt6aER0eWh1NEFxMStCMGRLMytEZFhoeitCTkdmTkJuQUJo?=
 =?utf-8?B?K25BYThNNWxKWTVXZTdWbEorUnp6UWRadjRuNVFNc0xselV4YlhYUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f24db55-e503-4388-98ee-08df577cfbeb
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 11:50:42.5107 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bYFq9jnJf/OR86p65JBo4mmIgXSAjrrTnnW0e6gzJsqts6k3LHedhVR9Ua57vL9j
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8263
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Love,

On 11/19/26 16:15, Andrea Scian wrote:
> The zynq rsa command authenticates a Xilinx boot image against the
> Primary Public Key of the FSBL that the BootROM authenticated. On a
> Zynq-7000 with RSA_EN burned it is meant to accept only images signed
> with the device's own key. It accepts others, in several independent
> ways. One patch per defect:
> 
> 1. The SPK is verified with the PPK carried by the image itself, so any
>     key pair passes. Confirmed on hardware.
> 2. The PPK lookup in OCM is placed by the image's fsbl_len, unbounded:
>     it can be pointed into DDR, at the image, bypassing 1.
> 3. A partition with only an MD5 checksum is accepted next to signed ones.
> 4. The encrypted and checksum flags carry over from one partition to the
>     next.
> 5. The load-address check uses && for ||: any address above the start
>     of DDR passes, OCM included.
> 6. Partitions are copied before they are authenticated, and the copy can
>     land on U-Boot's own memory.
> 7. Success is returned when no partition was authenticated at all.
> 
> 1 and 2 together restore the trust anchor; 3 to 7 are independent.
> All are in the code since it was added in 2018 (37e3a36a5475).
> 
> Not addressed here:
> 
> - The anchor is the FSBL's certificate as it sits in OCM when the
>    command runs. 2 keeps the lookup inside OCM but fsbl_len still picks
>    the offset. Comparing the PPK with the eFUSE PPK hash would be a
>    stronger anchor, but U-Boot has no driver for the Zynq-7000 PS eFUSE
>    controller.
> - Partitions are still copied to their load address before they are
>    authenticated, and are left there if authentication fails. With 5
>    and 6 the copy can no longer reach memory U-Boot uses; a caller must
>    still check the return value before using the data.
> 
> Tested on an XC7Z020 with RSA_EN, the PPK hash and an AES key burned.
> The tested build was the series on v2027.01-rc2-137-g2f83ef8a7dd,
> together with local patches that do not touch the verifier (one of them
> adds a read-only command to the same file). Since then the series was
> rebased onto the current tree and patch 1 gained an alignment attribute;
> the object code of cmds.c is unchanged. A device-signed image boots;
> each of the following is rejected with a distinct error and a non-zero
> return, where the pre-series code accepted or mis-handled it: an image
> signed with a foreign key (1); an fsbl_len pointing out of OCM, and one
> crafted to wrap onto the image's own public key (2); a partition
> carrying only an MD5 checksum beside signed ones (4); an image with no
> uboot-owned partition (7); and a signed partition whose load address
> falls inside U-Boot's own reserved memory (5, 6).
> 
> These were reported privately to Tom and Michal first, who asked for
> them to go to the list directly.
> 
> Signed-off-by: Andrea Scian <andrea.scian@dave.eu>
> ---
> Andrea Scian (7):
>        zynq: rsa: verify the SPK against the PPK from OCM
>        zynq: rsa: keep the PPK lookup inside OCM
>        zynq: rsa: reject partitions that are not signed
>        zynq: rsa: reset the partition flags for each partition
>        zynq: rsa: fix the load-address bounds check
>        zynq: rsa: do not copy a partition over reserved memory
>        zynq: rsa: fail if no partition was authenticated
> 
>   board/xilinx/zynq/cmds.c | 156 +++++++++++++++++++++++++++++++++--------------
>   1 file changed, 111 insertions(+), 45 deletions(-)
> ---
Can you please test it?
M
