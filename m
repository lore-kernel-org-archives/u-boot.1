Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC58606A32C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 08:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H4pwrAIa;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FvuI7UG0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B742405B6;
	Mon, 30 Nov 2026 08:03:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kDQnChbdVEla; Mon, 30 Nov 2026 08:03:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4B9CD405AC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796025824;
	b=A7Gi4xx6ybO6lQ5azTbJWi2npaECxQ9wC0yE0FUpvV1Vfkcl0/WxOOUzbF9j7FFDbJxL
	 xKKHncf4IvNl4ZuXcyjkJQQmpHgmluB5eeDdJiyA4zhNmFJzAmyN5R5ztvPIiybRbuGKK
	 CJHubJ1A0b7bYTIBr4Ud9W+VBYISColUCgo2f8E9EB6UaUzafypgIuHQ/Z2X3Adrqb/1H
	 5bDTpdUmsQ7+LmOyOEIGTiGAihMMJmzBtgTBld8dp+oWBYLuhMkvA6JlTIaKfqph9UAcj
	 ZYUKLupiNg3JVh4KwtZ0ozCKjyl2GdRyMSUX6ZhKbXck52qX8/RQP3xOuWLh6r2ZW2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796025824;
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
	bh=C2Rz/nrtGjz4sAYohl0L/Xmd9TIxoq0zoPMwuqRf4og=;
	b=EuXnFqt4iMhh2tIwFSJ7OmyXEZjSMvd2e4aQo38VmfVLwu105XUf8NfXJyhrBeS6C45q
	 pky9vUKdQHqrk2U9YAnLViYyRQSV5IBlAKOf1sffji1GfKINRcQT8eLJRWGfv2TuCmEKi
	 RtB3ELLumnKnN5jXhhNKrii9J/bBCWipNkPAIRMY9Mpd+WYk8SdWKEfFwGYl0XzSDcA5i
	 qx7UCx7bK7Txi0B3KLMGo4idg9tUv3zzh/Cskph9m7nOWViTyOwxgQw7CtMq4ZiAd4dyS
	 CIcbheS7usTrd/JKrrvHTJlRA9zAtQ/FcAV8ATK+ypxT104BwHLj11g4HP2Z7lWiQTw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796025824;
	bh=C2Rz/nrtGjz4sAYohl0L/Xmd9TIxoq0zoPMwuqRf4og=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H4pwrAIazlOTvUu3F6NSg3ZFmWTwwmZrGHz9D6QszDkdAJyLxFBSxtKgDdxFxXi6Q
	 hBLx/QoDmLng3Q9ruZIKuxHZa740iKDHI3OScx9oV5k14oiqf66p+FHK6WNv65YqU+
	 HiHxbQvfXT4dPEsscX+LeXmAdNJr4p21YeCjkHJOkbJQNmC5YvAcoz+lyV9N4MnB7J
	 g+Utd+N5x+jmP1c0RKUHyGY0+sTR9K8rTl8q2fejTA9W+Gv0reTVklYieXr5nv//CC
	 t5CjxAhQ9xu01miy0FlgVEly8JwL2Jzgh1K+KwsCamGdrwyYuI6faFVcjWlWrborrg
	 X6TP9iLe5wZ9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B9CD405AC;
	Mon, 30 Nov 2026 08:03:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E35BE712
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:03:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C911580849
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:03:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q8ZuVObGP3zP for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 08:03:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7ABC48082F
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c100::f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c100::f;
 helo=bl2pr02cu003.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=FvuI7UG0
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazlp17011000f.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c100::f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7ABC48082F
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C2Rz/nrtGjz4sAYohl0L/Xmd9TIxoq0zoPMwuqRf4og=;
 b=FvuI7UG0CIdYKpduCrSNOsONemZJP6MMnLi3S8LToxWj6R1+ehTqErHAETNcA6N7eJDFcQ+IQIBSZXHmYaFnqmMsA83vCRlbAkDmk6HZlKOorEszaRzO5jnvvdz5nshkkiH0Pso+puwkXiB8xDSu0zlcwOzMtha+DMkoRP0AigE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by MW6PR12MB8960.namprd12.prod.outlook.com (2603:10b6:303:23e::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:03:35 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%3]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 08:03:34 +0000
Message-ID: <1c755e18-e79b-45f5-9eab-3f0a2d77aba8@amd.com>
Date: Mon, 30 Nov 2026 09:03:29 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm: zynq: Add missing handoff script to XSA flow
To: Brian Sune <briansune@gmail.com>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org
References: <20261112061704.357241-1-briansune@gmail.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <20261112061704.357241-1-briansune@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ2PR07CA0008.namprd07.prod.outlook.com
 (2603:10b6:a03:505::8) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|MW6PR12MB8960:EE_
X-MS-Office365-Filtering-Correlation-Id: f77527ee-b586-4d99-3ef2-08df4eb86ea5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|11063799006|261022105027099003|261021135927099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info: 5m9tE5if/YoxXsKaKAFnbHVMwDFC0GxTnfn/zJv2ITSQmBmdgzIqdYinpKosZSnHq1k+INDnMoO6IiOba8vhhbwfHYNVHiO8AqXXg64XdgzEJ4sfoGkF05BUkaPnUiebUD8wFhFCVW29VU5p7QAzxRTU8wWGtBa9J3oTIThuswrFwnJRqy66yaZzKNejj3yVo5Krjjehkf9ooVFwklsr5LIkcQUcP7TGDQyKwk86HND3YhAHpEcd/Z9sJyXi2c92JindRe+jzf55kEioP1SWo2TYWdj+7qsdoNBPb5R9jHP4nI3f3kzRUQj3UKHEhpmhHO2uyZeMSdmSnZ+8tNoMlRXmf67waUKO1azpvahDZBSq8SrcDY1hkoBH+rr4EN2v+LZTlJfwGletIfnBdY/40kUzw3nTzLpEl5dH+iwNOLBcQbghuDQ/i/fWcNeFRoRfzH67wC+k1IVszmpqvHn5uifrWVGx4+FVcbcNML2clPStvIzYCT9zPJAaQKHjjiUYBl+4fgFseGfc2NzIW45UysjyTmFPw79Os9txM6WLSfMBFFiu3XS9pI0LixhRL9VpmQNMnf25VG7LAX+V/46KHcjtPAovXsfJdwKT65ejMCWRCj7fhyRrKzGjeIyBNxbn
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021135927099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YWI4YjdaYk90aVFHUlpmZWNnNGdnanNNVmtuNHhyV2xoOEhBSE10WGdZUCtm?=
 =?utf-8?B?OVZCNlZzeXNVK3N2aGFtaEp2Si9NVVoreFpJb1RQSjVTbkJLYUF4S1JrdktF?=
 =?utf-8?B?RHhHclRoZ1dWNFUwUmRaU3VNY0JJNFd6Ynkyemdqb1orb1IwWGd0ckdNdW1H?=
 =?utf-8?B?SEN1WFNJVXhLeEZ2R2dKVVNaQ0Njdm9RRVhzK0JaNXNUanc5NVNPNlpYNjY4?=
 =?utf-8?B?aGpaR0R6M0s0WUVycFRiN0hvcHhnaG1GV1J4cml6ZWxtRE1OS2UxK3pydjdq?=
 =?utf-8?B?RVAvUjJDTFAwQm03Tk43V1RyQnE1c3ZFc0xGR2ZUMVFBckNRWkx4akVQRnFT?=
 =?utf-8?B?TUVoSFlyLzREUkxzY3pIOUY5TlhrOU1FZk1IN0JaOGVwc0dNVWEzQWFyTVAw?=
 =?utf-8?B?OWtrc0dweGNrNnhTMjN0b2VzNjJScGwrRk82YUwvQmgzV2U1NDVtV1p5WVNP?=
 =?utf-8?B?dDVSaFgxaUFiU2dtV1pPQmJSRU1Wc0pZQ1cvSk9iamx0dlRabFZHZ2oyK1RW?=
 =?utf-8?B?cVg5TCtLMjN3M0xoOXVaNFNFci9TdGxUT24xRktlMU9LS2FldzVuUzJObWJq?=
 =?utf-8?B?eVZvbG4zMmdMR2wrNUVmdFI3VkNQQWpiVS9UUnRpME03bk9UYkt6eXdmOFJl?=
 =?utf-8?B?U2ZZcDlSNnJVaUFRZWw0S29sOEdkaklyb3UxRHhCb3dzZFhQcXhveEhBNzMx?=
 =?utf-8?B?bXRnZkZxdE9YUFZWL1Fvb3RkWFBzZHpMNWNXNTVEMkp2K1BONmd4NDY3OG1V?=
 =?utf-8?B?aEt5aGd3dXRZdTdnalUvV1ptMnkySjZBaFhQUDlTTW1NRkl6aUxsNnAyNG5R?=
 =?utf-8?B?cTdRVW5hL1Z1MWJsd1d3VHVaa28zZWZnQkZRY3FzUmhza3d2UlFoSFVUakg3?=
 =?utf-8?B?Nkh0NlFIRFVhdmxZd1RsS1dPVGIycThxSEFuY2dMdWo4RkxVQ3JQK0NZd1Nw?=
 =?utf-8?B?VE8vd3lDaWk1ZFRWdkQwdXpHSThqbnh3RDRSK1p6VmNPQ2xLanl6V2R2VnNm?=
 =?utf-8?B?MlN0QlBOR012L0FNc0pGMDRkSkF0V3hwUTE4MzNuZlNBOWRCcVE0anR3V1NP?=
 =?utf-8?B?WlZHdGc3T0NrVnRiZzdHNnlPeEJoVUtkaStpL1F3Z2JHcGM0aWR4OWNDVHZk?=
 =?utf-8?B?WVJTYTJoMGd1WTZpbXQydHYzSkRxZ1dmV1hpRTJPOWdPMDk5NENHMkhsU1NI?=
 =?utf-8?B?ZXh0ZklqMXVrejlDb1NoRks3NEVXQTZRc1NWeDh0ZmMydzBqNU5mZHpKS0pt?=
 =?utf-8?B?cnNXQnlzaGs3ejVHM3RrK0lORVdXdjZ2Slp2dkRJKzZpdmdWN1YzajdVdkJS?=
 =?utf-8?B?L1ZnSklmVnhIMGY3VmZDZXlQZWxzTFhPMHZRYnAvQlVVWU52V1J1MERpMU43?=
 =?utf-8?B?VlpZQW9NeHhnbEtFd2lhdDBTZ1luVVVaTVhBSWhJQklpeW11eDhKN1ZwS0xz?=
 =?utf-8?B?NXFGYmFUMVpoQmxDSERjTW9nb2F1aERCdlFKamdFWDRxZXJTTHVtdnhTZXhv?=
 =?utf-8?B?K3Izd3U3VEpmams3eDIrOGYrMlZDd2lxV0hta29jUUIranZocHRCUllxR3Fr?=
 =?utf-8?B?ei9QZTRoTlA1dFpraDllK1IvSUV0Q0xwSXlmZ1V6dWthVld0QVVmdm9SWFNs?=
 =?utf-8?B?ZEtTMUpyWjNPK3d5YVE5bEJlOUp5WlVYbXhuSkNCWW1pbmRPeTd6T2hneU1j?=
 =?utf-8?B?a0h3dzNhSUdXcFpndmozc2pGeXJzNkdrRFphTWhKTW5xRXlyUEprcHpOelZT?=
 =?utf-8?B?S1Y5NDd6NEJHbElnYTF0bGJPKzFYN1FOT3FKenJ6dm9wOWFDZ0o1TXV1Wmp6?=
 =?utf-8?B?bklBWFRSREJJc1UxbnBUUkx5NWNvVHNtQUtIREtMOEJDNnVqWmNLaVNTZDI3?=
 =?utf-8?B?ZXQxbU92czZzc0l4VCtrdndPakVTdndiUFQwc0FFMWk0Rml2ZEp6ejFlaWhp?=
 =?utf-8?B?RjU2anJ1MVBHTHhwNHVkK1RaQXFtMWN3WWU5L2xSZGU0M2pJNHVVbGlMVzdp?=
 =?utf-8?B?NVdoY3RYbFBNbjRVK0xGMmVjSENRMGJvNVFWTFd6VVdPR2NpL2grQklhVTVw?=
 =?utf-8?B?cklqeFppOVFUa3FMbnlzcEFrYnRnRlJnWXR5UmhneDdIK2lybktieC9PeW9Q?=
 =?utf-8?B?cW85VDZzUVhPc2Nzemtkem1uaUZzSG5KRGRBcEttT3AzcVd2NG0yUi9QWGE5?=
 =?utf-8?B?VEFZZXUveUJLVG5hS2gyTSt0RHU4QVpyejF5eUxJem1Sdm1HOEhGZXZnazJp?=
 =?utf-8?B?YVA3OC9LYU1SaVRPUHp6QUltVnVMZjcyWmZUU3ZtYUdLeFd1c1lxYWdjTk1Z?=
 =?utf-8?B?R2pJaDlDUWFaNENQcTNubEo5SUtEM2NRY05nRkNjNWg3THFxMjBsQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f77527ee-b586-4d99-3ef2-08df4eb86ea5
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:03:34.8098 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3VcZbRCg83a6gnvEY95ugNexkZJKvhBqlO+oEHkZ/4gxv+pXmT0oELbK5krQEOT4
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/12/26 07:17, Brian Sune wrote:
> Adds XSA handoff for ZYNQ core modifications.
> 
> User now can place XSA file next to the board folder where auto
> generated from Vivado build flow.
> 
> Signed-off-by: Brian Sune <briansune@gmail.com>
> 
> Changes for v2:
> - Add HANDOFF_EXEC gate script run or not
> ---
>   arch/arm/mach-zynq/config.mk | 108 +++++++++++++++++++++++++++++++++++
>   1 file changed, 108 insertions(+)
>   create mode 100644 arch/arm/mach-zynq/config.mk
> 
> diff --git a/arch/arm/mach-zynq/config.mk b/arch/arm/mach-zynq/config.mk
> new file mode 100644
> index 00000000000..126369b3792
> --- /dev/null
> +++ b/arch/arm/mach-zynq/config.mk
> @@ -0,0 +1,108 @@
> +# SPDX-License-Identifier: GPL-2.0+
> +#
> +# Brian Sune <briansune@gmail.com>
> +#
> +# HANDOFF_EXEC
> +# ------------
> +# Unset	- skip handoff XSA preparation.
> +# Set	- HANDOFF_EXEC= , skip handoff update operation.
> +#	  HANDOFF_EXEC=0, skip handoff update operation.
> +#	  HANDOFF_EXEC=1, do handoff update operation.
> +#
> +# HANDOFF_PATH
> +# ------------
> +# Unset - Board path where ###.xsa locates and "ps7_init_gpl.c" should be placed.
> +# Set   - Custom path points to "###.xsa" file.
> +#
> +# HANDOFF_KEEP
> +# ------------
> +# Unset	- Clean ps7_init_gpl files.
> +# Set	- HANDOFF_KEEP= , Clean ps7_init_gpl files.
> +#	  HANDOFF_KEEP=0, Clean ps7_init_gpl files.
> +#	  HANDOFF_KEEP=1, Backup header files and rename to "ps7_init_gpl.c.handoff_backup.<timestamp>".
> +#
> +# Version Log
> +# -----------
> +# Date - 2026/11
> +# 1.0.0 - Initial Release XSA handoff for custom boards and existing boards
> +# 1.0.1 - Add HANDOFF_EXEC to gate: immediately escape on HANDOFF_EXEC =/= 1
> +#
> +
> +ifeq ($(CONFIG_ARCH_ZYNQ),y)
> +ifeq ($(HANDOFF_EXEC),1)
> +archprepare: zynq_handoff_prepare
> +endif
> +endif
> +
> +define COMMENT_C_FUNC
> +	FILE_PATH="$(2)"; \
> +	TEXT_MATCH=$$(printf '%s' "$(1)" | sed 's/(/\\(/g'); \
> +	C_FUNC_HEAD=$$(awk "/$$TEXT_MATCH/ {{print NR; exit}}" "$$FILE_PATH"); \
> +	if [ -n "$$C_FUNC_HEAD" ]; then \
> +		C_FUNC_HEAD=$$((C_FUNC_HEAD - 1)); \
> +		C_FUNC_TAIL=$$(awk -v start="$$C_FUNC_HEAD" '/^\}/ {if (NR > start) {print NR; exit}}' "$$FILE_PATH"); \
> +	fi; \
> +	if [ -n "$$C_FUNC_HEAD" ] && [ -n "$$C_FUNC_TAIL" ]; then \
> +		sed -i "$$C_FUNC_HEAD,$$C_FUNC_TAIL s/^/\/\//" "$$FILE_PATH"; \
> +		echo "[INFO] Commented out lines $$C_FUNC_HEAD and $$C_FUNC_TAIL."; \
> +	fi
> +endef
> +
> +zynq_handoff_prepare:
> +	@set -- $$(awk -F'"' ' \
> +		/^CONFIG_SYS_VENDOR=/ {v=$$2} \
> +		/^CONFIG_DEFAULT_DEVICE_TREE=/ {b=$$2} \
> +		END {print v, b}' .config); \
> +		VENDOR=$$1; \
> +		BOARD=$$2; \
> +		if [ -z "$$VENDOR" ] || [ -z "$$BOARD" ]; then \
> +			exit 0; \
> +		fi; \
> +		BOARD_DIR=$(srctree)/board/$$VENDOR/zynq/$$BOARD; \
> +		if [ "$$HANDOFF_PATH" ]; then \
> +			echo "[INFO] Using manually specified handoff folder: $$HANDOFF_PATH"; \
> +		else \
> +			HANDOFF_PATH=$$BOARD_DIR; \
> +			if [ ! -d "$$HANDOFF_PATH" ]; then \
> +				exit 0; \
> +			fi; \
> +			echo "[INFO] Try auto-detected handoff XSA: $$HANDOFF_PATH"; \
> +		fi; \
> +		TEMP_DIR=$$(mktemp -dp "$$BOARD_DIR/"); \
> +		trap 'rm -rf "$$TEMP_DIR"' EXIT; \
> +		XSA_FILE=$$(ls $(srctree)/"$$HANDOFF_PATH"/*.xsa 2>/dev/null | head -n 1); \
> +		if [ -z "$$XSA_FILE" ]; then \
> +			exit 0; \
> +		fi; \
> +		echo "[INFO] XSA: $${XSA_FILE##*/}"; \
> +		unzip -q -o "$$XSA_FILE" ps7_init_gpl.c -d "$$TEMP_DIR/"; \
> +		if [ ! -f "$$TEMP_DIR/ps7_init_gpl.c" ]; then \
> +			echo "[WARM] XSA unzip unsuccessful."; \
> +			exit 0; \
> +		fi; \
> +		if [ "$${HANDOFF_KEEP:-0}" != "0" ]; then \
> +			echo "[INFO] Preserving old GPL files..."; \
> +			TIMESTAMP=$$(date +%Y%m%d_%H%M%S); \
> +			for f in "$$BOARD_DIR"/*.c; do \
> +				[ -e "$$f" ] || continue; \
> +				echo "[INFO] $$f -> $${f%.c}.c.handoff_backup.$$TIMESTAMP"; \
> +				mv "$$f" "$${f%.c}.c.handoff_backup.$$TIMESTAMP"; \
> +			done; \
> +		else \
> +			echo "[INFO] Clean old GPL files..."; \
> +			if ls "$$BOARD_DIR"/*.c >/dev/null 2>&1; then \
> +				rm "$$BOARD_DIR"/*.c; \
> +				echo "[INFO] Removed old GPL file..."; \
> +			fi; \
> +		fi; \
> +		sed -i 's|#include "ps7_init_gpl.h"|#include <asm/arch/ps7_init_gpl.h>|g' "$$TEMP_DIR/ps7_init_gpl.c"; \
> +		echo "[INFO] Masking GPL unused functions..."; \
> +		FUNC_NAME="ps7_config(unsigned"; \
> +		$(call COMMENT_C_FUNC,$$FUNC_NAME,$$TEMP_DIR/ps7_init_gpl.c); \
> +		sed -i 's/^ps7_debug(/ps7_debug(void/g' "$$TEMP_DIR/ps7_init_gpl.c"; \
> +		sed -i 's/^ps7_post_config(/ps7_post_config(void/g' "$$TEMP_DIR/ps7_init_gpl.c"; \
> +		sed -i 's/^ps7_init(/ps7_init(void/g' "$$TEMP_DIR/ps7_init_gpl.c"; \
> +		sed -i "/For delay calculation using global timer/,\$$d" "$$TEMP_DIR/ps7_init_gpl.c"; \
> +		sed -i "/int\nps7_config/,\$$d" "$$TEMP_DIR/ps7_init_gpl.c"; \
> +		mv "$$TEMP_DIR"/*.c "$$BOARD_DIR"; \
> +		echo "[INFO] Moved new GPL file.";


I am not convinced that this is good workflow which should be wired via 
config.mk. XSA is not changing and it is pretty much preparation step. Obviously 
if you develop new board it is changing more but then it settle down.

I think it can be nice script placed to
https://git.u-boot-project.org/u-boot/u-boot-extras/
as your workflow patch which you want to share with others.

I can't see any issue if you want to place ps7 cleanup script only to tools folder.

I also don't have a problem if you update Zynq documentation to describe this 
preparation step better.

Thanks,
Michal

