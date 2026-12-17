Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E104C606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 03:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ytHTuVCN;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QeFjE8IB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B07B840DD7;
	Thu, 17 Dec 2026 03:29:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 91Ee0QHRjWdE; Thu, 17 Dec 2026 03:29:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D7D9340DDF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797478173;
	b=BP8ZryYIBPsqfOGUnypLfdnjkYHrbsfp2yVCqrC4PGNyO/N0WR69fpksvCdK67I4VRwJ
	 h7xYxtEukTBN5INoJq9BHK2+c7llnquQNRwa2PAuo7ZkB2NHiuuDum7695/T83j6AjrYd
	 EeusNC+t39BKcMA1plclrwRy38iuLwvAQI7337qwa7Xp5oMc4KRZB86EFQf3M2glYAxO0
	 PxzsrDJA90WYBRBWuz2uexaOgFuZY+cl9ePsjoRGW8T8SUxgNYGoJ36/BWsZCIFsxxMP4
	 Tm2Qc8uNyXEoCCHi2zk6C7bTfH9ZYqwy2Pqs//PSrHxJlzqyA99R4ZUjMdZp+wyQ34w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797478173;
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
	bh=wCMz5gMkQu7UqKV/S8oORZIJFbeLSKGAsMTT4Dtj89w=;
	b=GOOZMkoExTeN11zfWlkv/BnP+WP5PnlWxAFAojsFNYUY6T48BEq/gt/3fUrjpGE5t49c
	 D0qjUFMsMl6BgWQPHHEA2o//VTZAR/h9yMZm130sqro2MHDKZN3Ko9tjbdPEBKyJOTfb8
	 Mnud83oaCIAqrLX5l49Evqj4wpSzTYdiutEXEZJjhaKq3ihXqpqaxKFK32k3ksmifTBIz
	 76l57c47zjyw+91rAtVHdEq3ULs8v1qRKYVCp0j1C09E+d3Sk9BXi7gC/hqTwm89fuEMp
	 WuCUZYuUXVi+P8cMeDHMhJBytZRPxUxtkto4mNWEXaEy0x2JAVFHwkXMwOK3OH15z6Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QeFjE8IB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797478173;
	bh=wCMz5gMkQu7UqKV/S8oORZIJFbeLSKGAsMTT4Dtj89w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ytHTuVCN+sxeb8CEAk2+hbPEFiQ2Ed71Ww3apnFW3IPfAtNQverSDg7yw417c/jv0
	 bm7B1vL1v49GKCq3ZQ2V5BZzWyFN4PUufWBWxPs0RsawsyOs2Ce8FY9iEdWTL8cyCk
	 43ztWzkv8+ECI8CCP7slIY4k10GpaHMaivI9uHCdyZITzAsK+oT1WvnAmIfOMbRtAV
	 emRgmmh6X/Ogq9z1mtx5GetE0qLTYc1Bkis+FnU60LcDmTZ4SQWv3qZtFrhl5mNiv9
	 csuViNrI29P6Xk6q1u7wwFsMx5VgLewh9JSmrV8i5nLmz0mlRfvi4VIkxVgODY8Mj/
	 f3g7d9mOHdA5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7D9340DDF;
	Thu, 17 Dec 2026 03:29:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6673625C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:29:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 57F7840DDF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:29:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l2-2_zglr2p8 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 03:29:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6853740DD7
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c112::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c112::7;
 helo=cy3pr05cu001.outbound.protection.outlook.com;
 envelope-from=love.kumar@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=QeFjE8IB
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c112::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6853740DD7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wCMz5gMkQu7UqKV/S8oORZIJFbeLSKGAsMTT4Dtj89w=;
 b=QeFjE8IBjLxam+542jIetu1ajKY/bYya2gESM3nLA7oOGS9KWcN5tFFZnzHBNbcWCz+OYoyK7I3/yOptxR+qVU4X6CxvNzXCNEZYXms9p5yW73pnCwSy0IusMsQRMvHDbG6mtJo6GXYXj7A/P0KKd14qNqH9SYM+35DXffLf9tg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB434898.namprd12.prod.outlook.com (2603:10b6:8:47e::22)
 by PH0PR12MB999087.namprd12.prod.outlook.com (2603:10b6:510:38f::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 03:29:24 +0000
Received: from DS5PR12MB434898.namprd12.prod.outlook.com
 ([fe80::a2b4:c80f:65bd:1412]) by DS5PR12MB434898.namprd12.prod.outlook.com
 ([fe80::a2b4:c80f:65bd:1412%3]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 03:29:24 +0000
Message-ID: <8907eb06-076e-43ef-891c-8a48d2721e87@amd.com>
Date: Thu, 17 Dec 2026 08:58:34 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/7] zynq: rsa: fix the boot image verifier
To: Michal Simek <michal.simek@amd.com>, Andrea Scian <andrea.scian@dave.eu>, 
 Siva Durga Prasad Paladugu <siva.durga.prasad.paladugu@amd.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
References: <20261119-b4-zynq-rsa-v1-0-62ed5f983d1e@dave.eu>
 <972f2975-bdcd-453e-885f-c5862e988ad0@amd.com>
Content-Language: en-US
From: Love Kumar <love.kumar@amd.com>
In-Reply-To: <972f2975-bdcd-453e-885f-c5862e988ad0@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PNYP287CA0081.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:25c::10) To DS5PR12MB434898.namprd12.prod.outlook.com
 (2603:10b6:8:47e::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB434898:EE_|PH0PR12MB999087:EE_
X-MS-Office365-Filtering-Correlation-Id: fd0f1c6e-dd2b-4ef6-6bbe-08df5bedf250
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|10067099003|261009223027099003|261102123227099003|261021123027099003|261026140227099003|261022115727099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261026121527099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: rPgVPmEnPWLT9g+Vk5ZT7kZI4lQWajNLFJHzdvrcv+WsOLD5zRb2WTogTjC32+2njoJ9wcuIJgcUF16ZPpL0J15XH4oL4D2J8uTMs8OEUfQDlX2JGnxG5ddkJUxzjlmCR++Tv9vb6pINJk5oVp7qU3rMQDFp+HLCJrAJJz7AhItrswIAd0DfF4MXmAOjQ3UXEjMh57VcKd8In0r5tZ4HzWOqArE7Yq4E35i6PV1SHndXvDeff93SbSa+NZxobx6mAj3Frl7tAaxD1rp8TGnbXYY+VnjAb1crbVfqDpBOk19byjpJlNW7LCI5aBAs/7wmriFgNTQEAocbEP1NMnq9wde6XkccNqDU6z4+NwqSXukO6YzON1Dkk3CtV60QIgjN1XgCmAZKclpclKfnkkwTNo4inJZtrUGpoBXOAhvbz3vVGcirTAJ+bGnQT8a8v28HbNdt8lmvHM5A86dEaFMLcEB6RjJTb535Unr0jPPes4Jm0JlfC21uxXxNXXXNyhqH2/3roBbyJ48QN4VaEND73we2Fjg+IcVjZUbileBLWTWMjmVf1SM1INitOz4jWu6rzHRg59hA7qL4sduPMui/igG5lHgfBYFbTDT8vxdEgtFjl5rnUxMOfkiI/SvR695PmElDd4UjkdftClqCbxyVimVsJBpQXPvyFl6M9fxSKIE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB434898.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022115727099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026121527099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MVUyd0MvYnVkQjJNdmgzbUUwdFhVN2puN2R1Wk9XUGZEMHFWVDRtcEtocmRU?=
 =?utf-8?B?ZXBkN3RnbmYvOERVRnRUWnkrOUhYMjdJSFJGWHNJVGpRV0R6ZVo2ZEpMQzJv?=
 =?utf-8?B?b24xNVV6TzM3TDc4MndJTU9QQWxzZ0FnWlZnUjVPdVI0SWwxalFrSjdPT1FH?=
 =?utf-8?B?RUNqTExic1NVc0dqRXY0MUZ1Sk1MeXFLQkFsSmQrejhOWWs5NVNqNGZPYmpl?=
 =?utf-8?B?dnExbmhzZzBZRVJkdWd5WFJ1UE9vTmFpUzNDd1pwU3ZWeGFCS2hVemt5RStO?=
 =?utf-8?B?VkxCZTJ1QzJpUzZnakVMUUNRSGRJYkhmZHJESG5wR0dyK1FwcTRJRXg3bk93?=
 =?utf-8?B?RlQ1R1lVakFhSUo0Q21IZWFabzdscTZEVU5LbEQwNGRVQWErQXY5N3VNZkdT?=
 =?utf-8?B?U2xKSXdQRWprU3VMUVVjVGx4dUkzSXQ2MDRoaGIrdmtObmxOZXVUOHEvYmJo?=
 =?utf-8?B?Y2xyVlhDTmswQ1JETHhDSFZvTkRPZVRkbEFMS2Q1RkdXeGNzRGxPU1BEaHJW?=
 =?utf-8?B?UllmV2Y4TjFjbEZPYjdxQ3k0Y1U5L1V3dEdaeFdSUFQ3OWZiOWJiNUhDYkJM?=
 =?utf-8?B?ODE4Q2loNHhaKzlzWUx1bExNNW90NG1JTXVEZjZ0UTNtZkdXTG5QUlYzbkU5?=
 =?utf-8?B?K1pJaVBvWlYvQ29sN01kaHZXbGhXT3o1ZGI3K2JGd3JKcVlIb3FPb2crRThC?=
 =?utf-8?B?b042Z0ZZZTBqUFRQVmNKWGJjNUJVbHIyVXUxMW90WHpLTFZHU21mNXNZVWov?=
 =?utf-8?B?YkN2QjFLTDZyTXdUWXdYT0MrcjRKcEdZUEZmOXRnaG1VUkQram5RRCt4TDhE?=
 =?utf-8?B?UkRtaVhRRHlJbXFnSDJ0MmhMNDFLVlhYQzJWMTVLWnMxZk5FQ2IvVmpmZWN5?=
 =?utf-8?B?QnFkMXp3c0hCWnZpanBiR1ZVNHlnZU9OMGhNdS9FTkM1K3B1MEQxaG9MQzZY?=
 =?utf-8?B?TlZRYytIcHBNOVJKVDJNWHpia1RmcU05VDVFc2hOeDRCcDQ1b3V6blVZQnFZ?=
 =?utf-8?B?M08vMkdOSHpqd2VtYWtHNXF5V2hCTXVYaVNVWG1SNXFmb0dSeVFtYkl2YUJx?=
 =?utf-8?B?U0FZMU5XTWJPZ1NkRzN4Tm5yQUVDZXB3WTFtSW1GOU1HeDFDQnJmQVh2c0xF?=
 =?utf-8?B?WTlzSjM3amt0NlpkQ2Z4YjRpOFU1NmxBcXREVUFQcTJzOGsvcGJIT1FQVVZF?=
 =?utf-8?B?b1BjWlZUOGcvekJQZTBvVjR4L3ZuTE4yT0pCU1Q1WmJjQ014WklqL1c3L29v?=
 =?utf-8?B?RG1ZU1d0ZTgwc0tlMVdEdnNiQkgyem4yTjZMMWtkU3lmdjF5QU9YbW0wN1Js?=
 =?utf-8?B?OVNBYlo4MUdzd1ZES1RhZFB5YVd3dUo5eTFDTU8wZzVScGt1T2k4eFRpQ2Rs?=
 =?utf-8?B?VGR6Zks0OWZZZ2RNV05HMzJLc2hrSGY5VStJZ2Q4WEZGc3VZQnVaMEc3VVFl?=
 =?utf-8?B?RG5xNnYzTno2bUdTcFJoNWRWUjJ3NDBoZEdmMWxVTjJidEZxcmlZdFVXQnRT?=
 =?utf-8?B?UURXNnBVYVpjNGp4eXgxai9WNGtWSUt0dFRIcUM2NWUxeDN1MEtzNno5Z2Ni?=
 =?utf-8?B?MzNvV3NIZTZESFNocFZqTWVLMmhmTkZteGNtenRNRnFnS2ZOaGZ2OFFnQjcv?=
 =?utf-8?B?VlJLRG5nMWNUZXVXL2IwOW5qSVEyOWd2bnpOM21zRXZIcUhCSzQ2a1pGM29G?=
 =?utf-8?B?bHozME9MNUlheGhJeXJmYlNjNTE5UkNjV0pMZmxoUTNPZ3lRWTVNRVBZN1Qx?=
 =?utf-8?B?TjJrT1NtOUVlbHZNaFZaUTlCK0ZYZkRLYWErWVJidUFYL1hRdlNDalh1TFlo?=
 =?utf-8?B?OUZnbVBlMlZUNHRzV2l5Sk9hY1ZmalpLdXFMcWcxTHJOdXNQN2IzZWhqVkNG?=
 =?utf-8?B?TUZVWmtib20yMlNmWmVCUDdnTHY0SmJHdDBuMk0wajdsZ1hiSWdTZUxpeDIr?=
 =?utf-8?B?NnRrOGNFZDVidjRSeUtaYnh2aDRPQzJHNnJ0empSSGMyNjBsR1FiZ040ak5K?=
 =?utf-8?B?ZHo5REdtM3RmZzM5RWV3cldoQWJBeHlYTnhSc3FYWGRlQmIwQnN4eXhJQW9r?=
 =?utf-8?B?YmtOMlpESitSR1B3cmZiekxkdHhka05vNmlzcVRwT2tHUkF2TVBYRVp6aGN6?=
 =?utf-8?B?MW1JT0hXRkJOVGNncTBpS1p2dWZQOXI1QVFPUEhYVUpUYkZySkZ0MTJZL1dG?=
 =?utf-8?B?MS9jM1VVSi9NaTB1bWovam94VmtFb3I5b2tKRFBueDYyL1F6blNSN0lXamlv?=
 =?utf-8?B?QWRETWc4eGlHMFhtQ1BkUFhpOWtZNC85Z0dKdHFkazlyUjkyZG43cVM3V0xv?=
 =?utf-8?Q?ornuEu71JnHjYUetC0?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd0f1c6e-dd2b-4ef6-6bbe-08df5bedf250
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB434898.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:29:24.1626 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZiIWU+Cy7+vl27OaZJq6sHC33PnMjpxpVcTKd8yAcW2AcmpI1urWmCPN9ODdICRa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB999087
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michal,

On 12/11/26 5:20 PM, Michal Simek wrote:
> Hi Love,
> 
> On 11/19/26 16:15, Andrea Scian wrote:
>> The zynq rsa command authenticates a Xilinx boot image against the
>> Primary Public Key of the FSBL that the BootROM authenticated. On a
>> Zynq-7000 with RSA_EN burned it is meant to accept only images signed
>> with the device's own key. It accepts others, in several independent
>> ways. One patch per defect:
>>
>> 1. The SPK is verified with the PPK carried by the image itself, so any
>>     key pair passes. Confirmed on hardware.
>> 2. The PPK lookup in OCM is placed by the image's fsbl_len, unbounded:
>>     it can be pointed into DDR, at the image, bypassing 1.
>> 3. A partition with only an MD5 checksum is accepted next to signed ones.
>> 4. The encrypted and checksum flags carry over from one partition to the
>>     next.
>> 5. The load-address check uses && for ||: any address above the start
>>     of DDR passes, OCM included.
>> 6. Partitions are copied before they are authenticated, and the copy can
>>     land on U-Boot's own memory.
>> 7. Success is returned when no partition was authenticated at all.
>>
>> 1 and 2 together restore the trust anchor; 3 to 7 are independent.
>> All are in the code since it was added in 2018 (37e3a36a5475).
>>
>> Not addressed here:
>>
>> - The anchor is the FSBL's certificate as it sits in OCM when the
>>    command runs. 2 keeps the lookup inside OCM but fsbl_len still picks
>>    the offset. Comparing the PPK with the eFUSE PPK hash would be a
>>    stronger anchor, but U-Boot has no driver for the Zynq-7000 PS eFUSE
>>    controller.
>> - Partitions are still copied to their load address before they are
>>    authenticated, and are left there if authentication fails. With 5
>>    and 6 the copy can no longer reach memory U-Boot uses; a caller must
>>    still check the return value before using the data.
>>
>> Tested on an XC7Z020 with RSA_EN, the PPK hash and an AES key burned.
>> The tested build was the series on v2027.01-rc2-137-g2f83ef8a7dd,
>> together with local patches that do not touch the verifier (one of them
>> adds a read-only command to the same file). Since then the series was
>> rebased onto the current tree and patch 1 gained an alignment attribute;
>> the object code of cmds.c is unchanged. A device-signed image boots;
>> each of the following is rejected with a distinct error and a non-zero
>> return, where the pre-series code accepted or mis-handled it: an image
>> signed with a foreign key (1); an fsbl_len pointing out of OCM, and one
>> crafted to wrap onto the image's own public key (2); a partition
>> carrying only an MD5 checksum beside signed ones (4); an image with no
>> uboot-owned partition (7); and a signed partition whose load address
>> falls inside U-Boot's own reserved memory (5, 6).
>>
>> These were reported privately to Tom and Michal first, who asked for
>> them to go to the list directly.
>>
>> Signed-off-by: Andrea Scian <andrea.scian@dave.eu>
>> ---
>> Andrea Scian (7):
>>        zynq: rsa: verify the SPK against the PPK from OCM
>>        zynq: rsa: keep the PPK lookup inside OCM
>>        zynq: rsa: reject partitions that are not signed
>>        zynq: rsa: reset the partition flags for each partition
>>        zynq: rsa: fix the load-address bounds check
>>        zynq: rsa: do not copy a partition over reserved memory
>>        zynq: rsa: fail if no partition was authenticated
>>
>>   board/xilinx/zynq/cmds.c | 156 ++++++++++++++++++++++++++++++++ 
>> +--------------
>>   1 file changed, 111 insertions(+), 45 deletions(-)
>> ---
> Can you please test it?
> M

Tested on Zynq-7000 boards, no issue observed.

Tested-by: Love Kumar <love.kumar@amd.com>

Regards,
Love Kumar
