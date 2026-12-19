Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478FC606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TJXsYLCR;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=soFImzGS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A431440CF4;
	Sat, 19 Dec 2026 14:36:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Uq2YuddbtGrW; Sat, 19 Dec 2026 14:36:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E004040CD0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797691015;
	b=o4YIvAHTSKa6kQeHt0Ct4FKHSSfuYe9zrlGLect2xQVJn38psGxYC6mlxjOJHO1IXW/s
	 fknkoi6/hGYNkgpDJHhI8GwlCbvjy9rReyAk1Kbi8xhPh+KivqsPGYoKWzqpjWWMMZzm+
	 5XoP0/HSDy4AWrFulMymbic17n1r9EkBQLqYdZ9EAodygFQ82mBLxb5OvYm44SvPbzc0+
	 eKd2RsxU0pBI6w0tqy6v+A6JEVY8RRu2EzSAyH3ZuD6ait2+U/oOWLtEozRuU7gQo9842
	 8cmPx7msbEER22aJk6bREPVcU8tbjMu1JvtVZW/pFSBB+90Uka89ZStmz6IRK+hXvVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691015;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	bh=gL53Qh184eQnPjolalQozW9RB6whkfLH0zT4Q8CewD8=;
	b=pVMkx9BtPtL86HZ84HFmONIJ60TF076rMORH2foNuGjtY4iDVXj0WuZBE1DwP5eHkHWU
	 ctqBt61xi0xcldyaQ/7pXayR6GbZCyJ5bBa3pJKto8QpLaazy8koNNtnI9yXFli8DUJzE
	 9SDfCcP+IePPWAIhk0WyDLecsiqnv4fNMZpPTtNmstpO1fur0VY+DvB+tZRT+Y/8MJc4d
	 wmun6AWy3Zdt5tJU/fR2ljFZHi9tYbvH+4nb/DJ8ZfCABjUrSAJjQIDQ6yK3fK+M5bacw
	 jdND1bADGS7b+XQmf7T1Mzmh983G2zjRRkIlShdWBCUgpxPfFE48o3ct/RwTyv78X0A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=soFImzGS;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797691015;
	bh=gL53Qh184eQnPjolalQozW9RB6whkfLH0zT4Q8CewD8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TJXsYLCRa64KvZP/fCD3ZU8LUYtdw5QKDsmui+cmgaVmAr0yaC4vZHqcDU2HMBBNt
	 sS3Vjy14nTLBOJPLMY6NCFFOTrY0/cYMuEjBNgdm7ghhO6OxhnllDI6MUbXLsnKRTQ
	 5s/3vFRek8q7bTBhPA2Nzmqx/N0ggRg38PzSBvUa92vwRMZd2VjswFdvIy6mz58l64
	 vORB8Jlca/+hjemvChAewtyrqZ5UCUZyyEO7iAFRsgKZnUypYUkP9lrfK6SIfltxc6
	 8CN0YFytD1VVRup/ADVtW3mxCm5GoVMc3aXxWz6NoRq4WeTEGSMtXdkvd9KSqUWYio
	 E1LgS41PnxCzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E004040CD0;
	Sat, 19 Dec 2026 14:36:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 136176C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:36:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ED4D840CD0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:36:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iaHArmX5mggU for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 14:36:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C71F640CC8
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c001::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c001::5;
 helo=byapr05cu005.outbound.protection.outlook.com;
 envelope-from=tanmay.kathpalia@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=soFImzGS
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c001::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C71F640CC8
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gL53Qh184eQnPjolalQozW9RB6whkfLH0zT4Q8CewD8=;
 b=soFImzGS7S3wr+2TItHX0NQA+amKYfLLqjAIVC7EaWOy+hmJUgOwOPIsMti9evHWf6of1yj4mtxcSb0fxeVKtXtG4k12+tajzIu6etoD5r46XjZzZW+nabfdOh5grQ3bzHl4hcuW0AYFrANRTN7eOFRURBfyx6Fx5CEiLMc3o6OTmLnCYUOKP76tnBCs7WkyWzc7+6KuFbQThoasOy/zxK6TxwsXBAIqPhpnnKTEVWOoGGSuwIFmskqcvul1mTZGK2HWTNSoMf93ecQiPShd+tOshau2Ms5uVrDyDVyQ2P23b3b/nSYJHqJX7MaRoncXRCRDwJ6Yt/COl2bp492/JQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DM4PR03MB6208.namprd03.prod.outlook.com (2603:10b6:5:39c::19)
 by SA1PR03MB989268.namprd03.prod.outlook.com (2603:10b6:806:4f2::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sat, 19 Dec
 2026 14:36:50 +0000
Received: from DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04]) by DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04%3]) with mapi id 15.21.0731.005; Sat, 19 Dec 2026
 14:36:50 +0000
Message-ID: <71eff508-3907-44b9-a0fe-038da6ce220c@altera.com>
Date: Sat, 19 Dec 2026 20:06:40 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mmc: spacemit: Advertise CMD23 capability
To: Yixun Lan <dlan@kernel.org>
Cc: Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org, E Shattow <e@freeshell.de>,
 Anand Moon <linux.amoon@gmail.com>, Eric Chung <eric.chung@riscstar.com>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tom Rini <trini@konsulko.com>, Dave Klotz <DaveWK225@protonmail.com>
References: <20261213-05-spacemit-sdhci-misc-fix-v1-0-2b5a5cf58389@kernel.org>
 <20261213-05-spacemit-sdhci-misc-fix-v1-2-2b5a5cf58389@kernel.org>
 <c68f1cce-885d-4443-abcc-5675d845db43@altera.com>
 <20261218231520-GKA343682@kernel.org>
Content-Language: en-US
From: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
In-Reply-To: <20261218231520-GKA343682@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4P287CA0103.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:276::9) To DM4PR03MB6208.namprd03.prod.outlook.com
 (2603:10b6:5:39c::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR03MB6208:EE_|SA1PR03MB989268:EE_
X-MS-Office365-Filtering-Correlation-Id: 35e7499a-e9bf-44a2-87f9-08df5ddd8430
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|7416014|56012099006|11063799006|4143699003|55112099003|18002099003|22082099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3eL2Pk5+3722pDhsrnRaWMwyHfT6R0MZHXiiRMYf3JnDCSaAXVrHc5ScYTiihsgUE0C9iFZVejAfV86QX/MDp7/VEOszPEUKQ5EdNzc6tpdD/MaXH4FpkCAAy5LXuLFldL5HAxtMV+uaV3gT+M7zm5s3wVnJwIilsC+nAhH75D7zVZ53GQTNtFse5G1hAvaSo2n8TBvPtGFBS+qAp5fI2aE3NqFO4PXXT9lgvlBDA+nml2n7NIZi1h9h2utVDvLZAWtZ4su25SDLqq+QnFRVmJ04qfsiusSNf0fg95GL/I29jnXElhJW2mfS62L2pu2vO4NWUDArcIllRiEbm3Uv+y3u78S+1xdj8mCT4uWxUqa4b4c53qMZIpvNXLBa8U/MAZv3I2H8qkU/y9RP1ra1swREN7Ln8jOVjek7tEzmSnrUkPlt7YlIdUmaZ2tsu+Ve+7PuW/UDcBjUaPo5b9PgFT1BO8RphiCv++hbepHFQ4gg1PMmL3LtbATIJ2Zg37qKUT+deXYyUtSAgT2tWit19ienj/GYTVc8a1O7dC1cCMceSF6cGqhyN6Lw3S0DBrcuyuDhwryiFrTdTAqvloZ94zpLt27xgmJITfVbATFyIKJToawrXZ3ZbC8jono79dGlZoK8lFgrOBKvo3gZ64SMuKKBz95HZr4av/5alkIJ7Qc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR03MB6208.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(7416014)(56012099006)(11063799006)(4143699003)(55112099003)(18002099003)(22082099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eUJvdG1jMXFXTlgrRVhGSlpscWxUVnZqblYyVDdWa2RUeWg0SEhsVVY4U0xL?=
 =?utf-8?B?bmViUFVVVTdVdVVNRlZKVkMxMFdySGtSNnFLZHVKVDYzdm91dHYycnhxdTJH?=
 =?utf-8?B?NmZhY2FaMlNtNGZydVdWT3JsSEE5Yjg0K2x6VXdNSUFhNlZLR1d3ckxLcWE5?=
 =?utf-8?B?bWZubkcrbnhvYmFua0U1aHpPdDIvWGtuVHUxeEtRbnhlRWtGL2IrUEk2cSta?=
 =?utf-8?B?QW9rL2Nhc1VnMTQwTHVSdkNmb1NUT3JOV1Y1dGFwOE51eHZvM3Bwa2xMK2ZG?=
 =?utf-8?B?bWtlR2tBTXA2Q3NEeW5kT0pnUmZDUFBVRTkrcjVCZWNyeXNldE41bjdPdzla?=
 =?utf-8?B?cHFOTzJvdHFRbjdXOUVFVFVGVnFMcE1VVy9IYi9nc1JuSnhvejF1ekdQZHNr?=
 =?utf-8?B?K2NjK1RFekQraGJzKys5Rm5zZkFGY21DS0hvSXVERmV2UDRDOThaV2ROaTYy?=
 =?utf-8?B?eVgyVUFiLzVPdDRobU85Z2VOaWhWaGRpYkZUaFJwSDEra09lRE85clJQTXBB?=
 =?utf-8?B?emRCV1FtQjhTdmc2Wk1kU3pXTUJ5NkpoSWtvSXBteHAyamJiUXAveGpWZmNT?=
 =?utf-8?B?UmU1UnBCMEJjOXhFaTFFbFFQZHFsUnlPVjlNZ0tGNU05OGx6NnFrUnp1b1BP?=
 =?utf-8?B?cUNjWVhpZTIvZE41bFJ5WkRLazRiNkc5Q0ZQOURNN2I0Q01wc1Z0aS9TOWE2?=
 =?utf-8?B?eURTSWtIN2tWaVpscTQ0SjBORzQxa3ZsNUJzNVRhVnVnZGhwcDc1YlI3MzZV?=
 =?utf-8?B?aStycTNGRk4yU3N0UjhWN2dHZ05qK1pVRndsN1lpck9ZWkNUdFlNMnRySExm?=
 =?utf-8?B?d1pBUXZ4bVpCYndZaENMd2ViWTFoN3lTUk5CanhmTUJLcDRFMHB5bGxnMFRU?=
 =?utf-8?B?RWREM29RS3hRM0I2emhLZjVISzlCTFpYYlRHT0ZHTVdlYjA1OTJBdXljL0dW?=
 =?utf-8?B?c0V6bER5NS80VTdlUkgzM1ljT0ZSSjVqRjlwQVcrclFDR2hoYytZSGtLeUlz?=
 =?utf-8?B?RnJvcEZwOElWS2s1ZnpNVjFmem1NRVZEN0lqKzcva3M5YkI1TGs0d0NqZVJU?=
 =?utf-8?B?YjhFclNkbkliQndnR1pDb1hINTlxWmdJbGo1V0xTMGNrR1dxQUw3SkptUitT?=
 =?utf-8?B?UWFMVjVxdHkvMTdVTG9JSTl2Y1NvTWFTVisxQXlxaDVuREpNNUZtNUhkMFE1?=
 =?utf-8?B?cHZocDdySzVIWEIydmttYlpLa0dEWjZVNGM0Z3ZMaUNJK0pwbFMrNENiaXZo?=
 =?utf-8?B?MTNRcDdzVzdvaWVmejFYM0RlMmVuUXhYWXNKS1E0cEEyRzdmV2tJcXIvbVJT?=
 =?utf-8?B?Rm9JZkMxNzdMU3B3MkF6MVJNZEw1dWxnL25GTW9UT2M0bnJXNzh2VG5nci9G?=
 =?utf-8?B?bC9tMjZxR1lmTUdHU1dPOHlNQ241RzBnVDJmdngrZmJqbUREeHFtTk4rdy9C?=
 =?utf-8?B?U0F0bEQ3bTJyaWtmSlVzbmo3Z0xFYXJGQkY1TzlJN0dWWmRRRzlXQWdoRDIy?=
 =?utf-8?B?cWhXS1NGRytGa1hZNjhLMFU2UGN4OTR2eTJJeDRMTlBOdUhCV2Z3ZEZua0JK?=
 =?utf-8?B?emdYY2ZBaWtPZDdqeFB2RGhJREg2S0EzSEZlMmNieUkwVjF4QXhJdnhmL3Ax?=
 =?utf-8?B?ZUdFS01tWGg1MGJObUVJcU9HcDBIQ3Fub3I3TkcwWjc2QWpWdnBlZ2UyVVNL?=
 =?utf-8?B?UmNsUWpaMWFxQlkyb09lUXdHdGxLNm9qenFxSG9HRVJzVERZcG03YVU3Nlc2?=
 =?utf-8?B?UmxKV3lzTk1SalJ4QnJFVEJqTHRHQ2RKQklRV2tkb1JySlNxTkI4Qk1GeVRO?=
 =?utf-8?B?djlua25MZkNJa1h5SDhaT1ZvT3IvcnNnc210ckx1QjJjUDRrQkYrNFh6b1pi?=
 =?utf-8?B?d2ZUUEZrZDQyWXR5aVNSdm1rd3FCOXE0ZE9PT0dySWZ1QVRmMkNGZnlydTdV?=
 =?utf-8?B?Tk5GQVNhdFRpck9GN0E5VXdkNkdyZWJVTjZUdHZlV3BVMWE0ZDQxdE5uSU5y?=
 =?utf-8?B?aWlNSzVXRnl5LzZ5SXgrdmxSVE9QaTBnbE9rU3RQWjZCTXYwZmpiaTJRRXJH?=
 =?utf-8?B?UkhWRUdBd3ZadDNCVUZJWjlublhFUjgrQ3RtZ0lDWXJSRGFjOUF0aVpDZlB1?=
 =?utf-8?B?NU1sYTZGNTZHSEZ4T1FGaWtCREFhbnNFWkR1c0ZmTm1nVnp3RXJscDBXS0pN?=
 =?utf-8?B?SUlNSHEvRmQ4VFBPWTdET1dWRUtsd2dTekdSWVRXWFdMb296UWVpSjhuUklv?=
 =?utf-8?B?bTgyZm9YbXcxSFRKc0hNRlQvenZDbUpGaGw3Q29sQThVakR0SVNLd3BvanZp?=
 =?utf-8?B?Y2ZxcTV6VTNzUHBIMXhEaEZMVXNzSWJDT0dxS05WaDl5T0VIdlRySHpweUlP?=
 =?utf-8?Q?+tp9gVDVay25YJQw=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35e7499a-e9bf-44a2-87f9-08df5ddd8430
X-MS-Exchange-CrossTenant-AuthSource: DM4PR03MB6208.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 14:36:50.1726 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y4OsSnyUfoxWHHB6BuWKcKZdFarP3w4QS23xUk7mIr6I8BokZ8GBFlkA3YXsOA8NS39j5+LflExWqOTlTuLhYPPesk2g9urTd8fO/NceRoM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB989268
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


On 19-12-2026 04:45, Yixun Lan wrote:
> Hi Kathpalia,
>
> On 03:13 Sat 19 Dec     , Kathpalia, Tanmay wrote:
>> On 13-12-2026 12:21, Yixun Lan wrote:
>>> Advertise MMC CMD23(SET_BLOCK_COUNT) capability, so a multi-block
>>> transfer can be performed using this command instead of a separate
>>> CMD12. CMD23 will tell the card how many blocks to transfer before
>>> the data phase starts, so the cardstops automatically once the
>>> transfer complete. Compare with using CMD12, The downside it does
>>> not always guarantee the completion of data transfer, as the
>>> underlying device might be interrupted while data is being processed.
>> This sentence is inaccurate. CMD12 doesn't affect whether a transfer
>> completes.
>> It ends an open-ended multi-block transfer. CMD23 lets the card stop
>> itself after
>> the set block count.
>>
> Ok, thanks for review, so how about I put it like this:
>
> ..
> CMD23 will tell the card how many blocks to transfer before
> the data phase starts, so the card stops automatically after
> the set block count. While CMD12 is used to terminate an ongoing
> data transfer at open-ended multi-block read or write operation.

Yes, that wording works.

>>> MMC core will clear this capability for device which don't support
>>> this command, and fallback to use the CMD12 path.
>>>
>>> Signed-off-by: Yixun Lan <dlan@kernel.org>
>> With the commit message fixed:
>>
>> Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
>>
