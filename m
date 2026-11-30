Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC75606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 15:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DzgJcegU;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qVt0NEp+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3F75380C3D;
	Mon, 30 Nov 2026 15:14:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vJmtfQeFKFeC; Mon, 30 Nov 2026 15:14:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6028880C04
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796051659;
	b=sUTb+A/jpLRv3Rx0FbxH8myOmqLhmdimoZMYyoyiQucxk4flgQPAhtZDf4aIlZMB+/86
	 DnPwncUxr98ET8YqhmO2Occ4AVmv77nPexBE9Fr2EMj7RGohoilM5tfmurwjdueGTkxvx
	 RDSskCIfVfGCmrOXMw4LggVGBBWX+C/1b9ITW8XrDprdH0mCpfU0oHhJCX99RYo5zEL7X
	 VvWyyNNGadpQdcOQ2vRmMj7MbSOWbmvhZjyKTgEBzgCA3cUZMiilg3We/xSuKYsZwI8mG
	 sKx7Y8hAILaNKc9AL/bwZaZg8k8WB3YteRxQuSYOqXbEiEA9uIiA82JSb7ZPbYgX9uA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796051659;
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
	bh=0juU9qNvjP3V9FEv0oCTcUBr45q0SFnenf0mvywTpCA=;
	b=ncAvHEDBT/IgYUHO0A0WRghPrHmygOJcOLRe3JhYYccklywkWHaBkNs86amgB6dMlO+d
	 FQDjNzVksqNAYViRVyyVv/q5LbZMU625/U4J1eSxrZs/Q9vLKnkg8Ie/HhIW8eOPrvrvC
	 rjTQ/VlTd7ZRllTpDP1VH/aYFkI578e3iuRuQpd10BjApgHsSHSGbpbQd59xZZtlpZifJ
	 kp4JV7YI89PERZ5YNGLec5e/lthLhzVdlZ8fSiYPWp7FXQlhSMnXqYMj+leK/Tx0o9DEa
	 I93wps6hHaS0NjxYybX8JoqaNg53JgzlpR1UgE0nFguL2IXclSaC4n0jFf4Ncp5ykKg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796051659;
	bh=0juU9qNvjP3V9FEv0oCTcUBr45q0SFnenf0mvywTpCA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DzgJcegU2opIJENFmsODEa/2dCJWhRbmNkLeiCM3jX0xunBDvWIXQXzrpg9IQru7s
	 MSlIvOTvj8F/SpROuJ2kf9QC2RCmFffGJiOa8Lx/7bMtxwkJ4pg651Y0ULGRRI5g9e
	 U8t978mTj+ttXeU9PxLDm02J+EiGQFyQyaFBgGzvKrdWnM3mpqWmNEJWeg2o3gfPoc
	 cIl1dLWnTbE02cF9H0gRUeh01+w9VF0crNBCiW1uZ6EF6uZGbvdbJXG9KlGeC6Dacs
	 iUBDW7qqjoQFk+TTFXVSb8OaGkcjBQ1jrd76UnAdB+RIODUHgm8J+6GPf5ndo344wm
	 t79vbEw/nWbyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6028880C04;
	Mon, 30 Nov 2026 15:14:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A8DC33C0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:14:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 99CE34035C
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:14:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n9EQ_wa_dWnY for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 15:14:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 87B3E402A6
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c112::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c112::7;
 helo=cy3pr05cu001.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=qVt0NEp+
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c112::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 87B3E402A6
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0juU9qNvjP3V9FEv0oCTcUBr45q0SFnenf0mvywTpCA=;
 b=qVt0NEp+W/cBJQkDM+y2X6JiLrJKncMKbjD15+Esa2J6g3JfpCObjJXHw0opr0dOb8mq/03QSTFEjk/OIHnwsACmfaIRqd5SS6s/kH9HQsgasTxdrgJ8tOYkaaZULyNr3NRY6ysiY8rl/QofcKpw9yr8xlNVj+6NtFOhU/yjkII=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by MN2PR12MB4237.namprd12.prod.outlook.com (2603:10b6:208:1d6::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 15:14:10 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%3]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 15:14:10 +0000
Message-ID: <472c3ce9-94e3-4d04-bc30-646e34ea38e9@amd.com>
Date: Mon, 30 Nov 2026 16:13:59 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm: zynq: Add missing handoff script to XSA flow
To: Sune Brian <briansune@gmail.com>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
References: <20261112061704.357241-1-briansune@gmail.com>
 <1c755e18-e79b-45f5-9eab-3f0a2d77aba8@amd.com>
 <CAN7C2SD1-32KmrHouwF-aSspvgomCnynB4hnuUHsVZx_VT+_Pw@mail.gmail.com>
 <d5622a2c-959b-444d-bc05-6c8713716bdf@amd.com>
 <CAN7C2SDjuDsN5Y1SuMPq1oKvgu24jih6A0DtBTu2wRA+QdWwKw@mail.gmail.com>
 <55ce4d1e-d0cf-478e-bde1-90e3a17592e8@amd.com>
 <CAN7C2SCYnNK82fp9wk0sQpPip63EgOLiVVju9pE2sWkhN3ps+A@mail.gmail.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <CAN7C2SCYnNK82fp9wk0sQpPip63EgOLiVVju9pE2sWkhN3ps+A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1P190CA0009.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:802:2b::22) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|MN2PR12MB4237:EE_
X-MS-Office365-Filtering-Correlation-Id: 3fd23ee5-2029-498f-eafc-08df4ef49594
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022113327099003|261022105027099003|261021121427099003|261021135927099003|261102123227099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: pwG3pjhTGPPjitqLwiSDtH//tfdozyfJWka+/+sESLe4OaGcvMK8BH7VYdrITq+U+SgWWViqXn0FdDvKGGFiI2e6FhHAIVXyh/TCnLKHtxKdd3fqlGeXWOoadCnrdiznoRK0DCUjo8O6APA/k7yOE0QVwj0UUh4xy7qutZp7jnmwNKzfYDSCVpPB6SsErvu85lNPmifxjwuI1RpwSNExDmpx9dqYIMi7OBqeFRGDuKwtqteIre7Sk7LilYv1Tyh162P5+XeNbRonHRzQXjky8s4Ss0kkdiQ41Jf/Da9jQFbHbvKXMbOehvnE1ZAJoUbojLNALEfGwAWR7mVG2i2dDjMCDC8nPJE84PQ0sWzJzePdb3SwqnhBL1eF6eshLmGObSZo+zVqKZ8cH5ADloey/T+h/EfyE1NrU6qakGF8WngC5Mtt5ac9AUDJwOXOBWWTly22NDd5fAEQ5vUpme/BUb+RRX+FNAKzs/ijvtdMKnbhNp3yu6UfAeF8x/FofFRckJMcRYe7Ci63pUvIYvKHmpWrbMul2gwuC54LZuOo4Ub7zrYS6/6F1DDwLJe0gfSrYLoYCBOWv4U7X9QXAvSFESJak2AryB1GcRxj9dwo9m2Gtp5geIMTQH1neQq3o9UQN70i3RxaRTxmfzet8JZjn6nSyP0j55z7HDXSWR6tudw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261021135927099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SDJucmxjb3JicTRtc0hWQ0Jiam1yb0VWV05kVHlSMkJXbjB6WTRLcWF3RHNs?=
 =?utf-8?B?bmdHTFhKdjNBSzNuL1NkazB5ZjVQb3cxVVRiVW5JUHhYMjUyUFhGOU0xL3JO?=
 =?utf-8?B?WlBiaW45ckNXTlFLM1kwcmtDYjNIR3RPZFc0WG1UUWZ1UkxLTDNKMk95dlJR?=
 =?utf-8?B?VGFqZjN5eEFPSVQwRXBjazNvdFhOR0J1eGJyaDdzYW9LbWNJU3l4R0lSOURi?=
 =?utf-8?B?a0FrMUhNMWp1Y1dLVmc0VXZtZVpudlQ2VTZ2Z1hBZFczQ1NsUXFyMkZzWmRH?=
 =?utf-8?B?RklBYkxIL3htSGRoVnJKcXJvK3RzYmVCSlB2RHdQa3RvTC9uM2xaK01HNzBM?=
 =?utf-8?B?V0FmWXJ5TFpNc0ZIZEI2eE5CcU9LcHoyMVQ0YVg5dXA5TkJUc0RkYW5XRkx4?=
 =?utf-8?B?ejVsUURNaU52SVRyL1VBWm5qSGluRjV3ZWF4RFkyeVhiV1piaTJqRWVCV2VH?=
 =?utf-8?B?WmJKb2M0QzNXa1E3d3llakZVd2t5ZUkxaHkrODdPNVBxTVFyb3o1MGJYejVh?=
 =?utf-8?B?T3lXS2xyZzV3bTBOdlBkYUNXVkRNdHo0Y0p5RXNpZmNkMVkzeUI0S2hZTUI0?=
 =?utf-8?B?TG00dTYxaU4yRXFxczh3dmRvay94UGk3MzZrNXZGQUgzQjVOWHhBRTNNSW9T?=
 =?utf-8?B?UlJmRXVSamcrb1R0cmsrdXdEaEgySUQzNzJUZEl4cjMzOXlhMXl4Nm9OZ1pS?=
 =?utf-8?B?T0JaY2RldWZCdHR2NU44T1Ewa25oTlJuTDJxUTJLUUU4WE1kOTJlUWxKUlRh?=
 =?utf-8?B?WGtzTklvYVJtdXB0ZDRIRzEwZndmRzZaelp3Q2lWdndzYlprcUd3SzBWWUtI?=
 =?utf-8?B?czM0TnNway9VV1VRM1VNbk1BRjVRMVpzZ2g0Y2FYa0J2djdaWXNGNUFsQ3BF?=
 =?utf-8?B?Tks2dGk3RmlkWndUSjJtMERtMXlRUG55MXRKeHk4cjlJeUZjc0ZwakNmbDBG?=
 =?utf-8?B?TFJjYU5BQUs0WHpCN08rdWE1OXdRazJkYTg4V01YdDJEd25CRlhoRTRtVXJl?=
 =?utf-8?B?NTF3Q1RxMThpM3hXbGU0R0hoT0s0Vkt2UEwwZkdqZS9sUjZRWkovdCt2OHhv?=
 =?utf-8?B?VjNCZGpqMTdQUjVDR1M0TWJiYnV2OXhhRHZHd1doaklITlV6WmVQMVJMMFg0?=
 =?utf-8?B?cE4vUTRDaGdvNWQ5Q3BRVGdPWHVYWmdaWGwybVZJMXZoSGd4WXhsS0xubnQ0?=
 =?utf-8?B?enYyN1JUbjlPNEZDKys0eUhHamd2UFdoWU15TEpIUHI3c0xrbmxvcmVwblpM?=
 =?utf-8?B?djN3VEE1d1lYSWYvTTVtRzEyOFlsektCTVZ1bVZiUmVDTmJLZTNDTVhxOFJG?=
 =?utf-8?B?Uko0VkdnMWEvYkhJS2w3YWpFZmFKNjEyaXNoTVhFekJUbjBqWlptK0F4Unpy?=
 =?utf-8?B?Z2N6Y0lJT2VSYmEybVhwbDZwdXhXeE9xU0p1MGtFWVJwL3Q3dnR2T2hlbGtD?=
 =?utf-8?B?UTNJaVB1ZjVtZk9rV1d6RlNGdndQU3hIcHZGSFZKOVZ2NDVmcnhOWFRza0pq?=
 =?utf-8?B?MGRibFBPdXVSVmlVeWZzdDlER2RrSEplR2FMb0dzM3dxMDk3V0RzcDk2LzNw?=
 =?utf-8?B?UGJ4OTBIS0h3dlpIRlZMejNLUVN4SFAzQ25YWmg4WndneU1HZmNVYXc4VHV0?=
 =?utf-8?B?Y29WemgvOUFETGVaV3VnVWVFNjhMMjBKTGdVY1kvOHhHd3JzVVgwNGREREth?=
 =?utf-8?B?MUI3VkxiY01jOUFMUnRXT0taRkJ4TUZuTUxSZ3NYcGNSOWZ2d211Y3B0NGhJ?=
 =?utf-8?B?Vk5CVklsQUI0U3JlZ0kyVjFvNk96OTI2YkowSzFvZFdiSlVyZjk0RCtjd1Qy?=
 =?utf-8?B?cHpqWWphY2pUc1A2RzB1eDlVb3Q1eUtHOSttMlU3L3hnOExZS3JSdGJsYWND?=
 =?utf-8?B?UUl3bTdlMmZyT3VYYkdUbVg1M09XRmsyWERvcW9FVkU0am5kYmZ3VzJ4NlFD?=
 =?utf-8?B?QjhvZXZRdW1ubHEvdlpYN1BBRStseVpZT0RJK3R0VWszVER4Y1p1ZG5QS3ln?=
 =?utf-8?B?ZHd0VnBpcHkxRHJjMjB3Z2hzalVVS1NKelo3NHR5VGNaQUp3OHZ0cGM3TkxM?=
 =?utf-8?B?bkNtTG9JYU9qTW9qQVFneE1RZEloZkhLWHlwTzAwODNodlBBQmdlZDRsbEpR?=
 =?utf-8?B?RFZFTEJLQVJzSWJpaEZ1b0V3L1R1TERUTDVrZlk1SllQY3Ewbk5hU2lrV08w?=
 =?utf-8?B?SlNUbzI3YnNPaWJ4bVZYeXNtTnBETmc0QkVGRjBUdkZZSXlDaTUzWGNvYnFr?=
 =?utf-8?B?S2hKMnp6Z2ZtaHNBY1RXby9lMG8wTndIeG5iOGRleFVpNnFLVDd1aVFMNTFW?=
 =?utf-8?B?NXpyNHpzUDVaTFZTem4zenR0UmxMak9TSzBUUW5IdHUyWWcvU0ZoUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fd23ee5-2029-498f-eafc-08df4ef49594
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:14:10.0605 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: efiRfdeCvV/od3N3rScO34ElH91uUmh+UXmBm0Q61OjzW4g9ZeGu/mXDnUtBpuc9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4237
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>> Meantime the default setup can be a template for guidance but
>>> customization is still a priority and config.mk is what's built for.
>>>
>>> I think my comments concluded here and if it is still not what the
>>> maintainer feels it should be I am willing to turn this down and pass
>>> on.
>>> Where the patch history aka mailing will be kept and further-wise it
>>> can be reference or reuse somehow.
>> Extracting two files from zip and copying to expected folder is only one step.
>> (And coding style of that files is horrible too).
>> You likely need also different DT, bitstream handling, etc.
> 

First of all. You sent me private email off mailing list and I have spent my 
time to reply to it. After it you reply to this email and CC public mailing list.


> I would like to correct this DT itself is board based + user config
> requirement under u-boot phase.
> Which means it requires a template and under the prepare phase users
> manually configurations.
> This phase user may also have predefined USB or other i2c SPI devices
> that require manually configuring.
> So there is no possible automation in these bases !
> Meantime if early bitstream configuration is required boot.scr would
> also be required under the u-boot phase not SPL.
> So as such the bitstream handoff also requires the user to place under
> FAT which all these are not placed under the u-boot trunk but a
> partition media.
> As such your arguments have failed completely.
> xxx.bit ->FAT / NOR FLASH
> boot.scr ->FAT / NOR FLASH or even without boot.scr but env
> Both boot.bin and u-boot.img as well must be packed by user or a tool
> in u-boot yet this still requests the user to define the media sd
> card.
> When coming to QSPI-Flash this even requires an on board transfer /
> programmer to bridge which even not what u-boot should handle.

I am reading it as you agree that there is more configuration required to setup 
things properly.

> At the end u-boot only requires 1 file from XSA to set up the proper
> system like DDR2/DDR3 osc freq. BUSs etc

And device-tree.

> I am terribly sorry to hear that the flexibility is not available to
> all u-boot users on ZYNQ 7000.

If you think that users should be aware what they should be doing please update 
documentation.

If you want to have all in one solution use distributions/tools like EDF, 
Buildroot or whatever else you like. This thread is about the ps7_init file, so 
you clearly understand how to configure SPL. Two files from the XSA are needed 
to make it work. If documentation is missing something, feel free to send a 
patch to improve it.

> I am also 100% not convinced how generic it is possible on current
> "ps7_init_gpl.c" when dual MMC or ULPI or ETH is restricted on limited
> MIO when different setup for ZYNQ7000 series.
> However I am still okay that maintainer biases =]
> While it is well known, maintainers had the highest rights to pass or
> hold patches and sometime it may not require any reasoning =]
Please keep the discussion technical and avoid sarcasm. doc/CONTRIBUTE.rst asks 
for respectful exchanges.

Thanks,
Michal
