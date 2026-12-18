Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4895606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 19:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w9VxWaS9;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=emeD/TtP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3A0D740D47;
	Fri, 18 Dec 2026 19:33:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EN61IfLAFMEp; Fri, 18 Dec 2026 19:33:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 513AF40B9E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797622406;
	b=gsPN5QKNQ57rKg7cfVhPRvoWRL8S7dHQ1lB8LuLIacHcLQAdJdHQgXA6O0ukJ8rfdgqj
	 snvw9SxYm4HqaVB/ytDNqzOqp6VJRdCvOqWD8I6a7nei+7adEKfGAIcxjKclThoBQUfsH
	 te4cLG/MXHbNO+osnsXMPHkPz6PbjryCZb2TJ0eehiTS4l9WqPUPufMIN/7ayenornUZp
	 4Aw7JjP53F8kZBl1agzqObI92diSrJXlBBQYd6llN8gHbQGlg/gh63NAdUz3E49QFEHE1
	 uZNuuL+qS5XwpUQDEbxD8wsyM5UQFO3XlNkY02DtQqjC1CMddGXMY6urWLnichqfgtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797622406;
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
	bh=ccXjeW41mLcukXSQcoPh714tjfBvBWf9wPfcM9Hv6Sk=;
	b=Gwk9R2bufY2Pm6vD3sP3RtE3kZmR9zxQXALS0z3HzRqPVUQCB5jlgV60HHqB8rI5AL1r
	 cZTO66lul+94UB9NNWmIcj8QO2GIL5EeimVqzzBSexR60l7ewrzNNzcRzf5CqKY+xn9dt
	 d2hNfeFy8DemW6GYJikf7SdN/75IkEU6ZN+LeP6EOUwSbJDbzj1vYM9uBUsR5phkGx2jY
	 jWvkI2EpQMS/UI9F2WhtgsgUOKcmp/Us51hsBYjqP1+oE7OrLCpw07UiqU0jlUcNK9ysn
	 kLwypF8xKkd0NipV33hDMkqtZcCgxNMxsdNpmHmEgBSB14UQ7BD8Y0Sh+H8yN8fjNRw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797622406;
	bh=ccXjeW41mLcukXSQcoPh714tjfBvBWf9wPfcM9Hv6Sk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w9VxWaS9VX+GYf9JboGEJFQKcA8xwE38/lHLBg8itRnZJrj6nV+le2f73jnzhz2k9
	 jOumYxPFzax5bBAhwMBQkyRfNIED24UvUcBpDorZOBSVQZYf8g3A1zzOihsYs+t/rA
	 M7J+NzAG0t2pf/eRxj7mEmZqOyQ2gyyfod7ZVChcJ8B3GvVUukIuHwRQg/YbCkwR+7
	 01Z+HavjaGR+CTdhbWXBOcHvdWpN0kszFrKDnBQyzvdwD053MTp+k0uyGk3Isj65FM
	 gWlNaU13GOBGwNE0eiOoSwiv/RFHNoegJ4MlNTP8kvbnC7riPYiRN0/c6Ajdrd8k0z
	 sXEGRgQqM/G8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 513AF40B9E;
	Fri, 18 Dec 2026 19:33:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EDA4BD7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 19:33:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EA1CA4008F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 19:33:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2eZZiC16pCkU for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 19:33:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0350440070
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::9"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::9;
 helo=ph7pr06cu001.outbound.protection.outlook.com;
 envelope-from=tanmay.kathpalia@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=emeD/TtP
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170100009.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::9])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0350440070
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 19:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ccXjeW41mLcukXSQcoPh714tjfBvBWf9wPfcM9Hv6Sk=;
 b=emeD/TtPTbbw4lhQVBCFxTxPY8fmbtqbCCRg+7vXmEdaO+eKjYmzTbaJ8eYl9OtXd6HcrPLS0GSjtuSsF7bhUtTWKg4uY11t1U7JvJSE/yc33LoWmJl3RhJ3o/zLfLCuiKqrps/EWDd5S9oa5wCJdCNs2KMMy/fw4UDKbZijRJdzgOsrnK05QvAxBF+aUtm7R2TA5XKCaKSYj7+fbk5HEm3ySAs4toEe1V6dDFmhHpPaJ1Bck3EoaDRrZIBM5Yg4hERnOzgRen+ZcJKYHV1tIHiyZ+FCflSeYJ1/05bv50TD+6dW8ikczcdAiadABjWVUff1ifLaxkhK7lVakcAF8A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DM4PR03MB6208.namprd03.prod.outlook.com (2603:10b6:5:39c::19)
 by MN2PR03MB4990.namprd03.prod.outlook.com (2603:10b6:208:1a3::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 19:33:18 +0000
Received: from DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04]) by DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 19:33:18 +0000
Message-ID: <6616984e-d33c-4740-b3e7-ff4076f22908@altera.com>
Date: Sat, 19 Dec 2026 01:03:10 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: send CMD0 again when CMD8 times out
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>
Cc: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
References: <20261217120515.2998765-1-angelo.compagnucci@gmail.com>
Content-Language: en-US
From: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
In-Reply-To: <20261217120515.2998765-1-angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4P287CA0116.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:2b0::8) To DM4PR03MB6208.namprd03.prod.outlook.com
 (2603:10b6:5:39c::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR03MB6208:EE_|MN2PR03MB4990:EE_
X-MS-Office365-Filtering-Correlation-Id: d111c2a8-df87-4722-2738-08df5d3dc491
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|3023799007|18002099003|55112099003|22082099003|261026140227099003|261021123027099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: YXpJraFz1fB2/g6C4v1Gaib9xKjeYW2LxQJ3HhJT8rQptTAQ4LmyfXzImZkwmkDHPzWFAaSQEOqoErQiBEDeiA4nm99HLFPrpsfp32RgffIf9wHN0ERSjVU/GFaGMR8y6rz+k0rNmjcf7gJOx4IOoUIkEc2glnyaTbusVtW6QHDbMYL+eIbROaKxl95+yeyp6BY1Qq5Kau9ix1NK1SwC8e5e7Qto0fd9KCgv90JJjR2f7M5LE8emI/e+dofwe+uqNcpt4mqlCbg4Bz1zBg0RiNVKU1e3DmpmOeJ0c/OIqllMQ/RQK+56WQ1Vb6Sg/cPT7wdC7CQozUV/jFEzcu+ZKttZ6X4iaQD85hIkZqesPAWR5qzGwywxK5P8GiNgkYkWIJZ9N1ZcdI2cvPg5htbymg9M982F2HkQszmMuGMQcAKq/uvEU57Chkhk9vDYq+oi4m4hgZrR5fqpGJYKJScT6+bY1KOINtFggj+34vuYyancCkdpGLwrVJGegT70h7RV47QcC2BtVf+JEnwKcU7DkhhrcMBnhj2aGmRFSnOIll8IdWPFm/AetcrBTVXup38I99jljAtWQs6BqQf4FYeruWQ4/C2qPtOTTiC4INBVZxviX2A1HNhnNHqbDq6I6IS7vV/fCkzMzfVAyRW4qLFoTUXcNUfi3iJk7hEOlVvMwns=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR03MB6208.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(3023799007)(18002099003)(55112099003)(22082099003)(261026140227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RTNZc3lPNy9XTkJCYkdIZ01uWGpLZWFCZ3AzZStmSXdrNy9EWDE4cCtIaXRT?=
 =?utf-8?B?Q3I4bjZBdU9nci9XWjZKQ0ZZUmhLT3Await6L0RKTFZLQXJJTk15QnZjU3Vt?=
 =?utf-8?B?VTJsd0xpSUo0SjJUS21vM1ZMelMrQTZNbk5YdlJWK0trdGxlcjFFZjVsaGti?=
 =?utf-8?B?cytHZUp6R1pPb0FVQkc4UVB1U1pSVmZzbk1oeXhBaUtPNks4N0taVGdjQWRP?=
 =?utf-8?B?bFEvdkRHT3JEeHd6V3BJeUJTVkdmUjNYUUFBSXdLWG96NmNZcEI2K2ZDaUZE?=
 =?utf-8?B?OWg5bCs3UHpBV3pxZ2JveU1xYk5pQnBUYVdhUllnUXRaMXNlQ0tNeGg4Vkgv?=
 =?utf-8?B?YmUyQzUvQUU3M1NqVTZkOGNCRDJ0ZFV4a3BYWFIyMGxNUHdaREozS1pKaVdX?=
 =?utf-8?B?OW1Xd0EzdnhIVHlSUHlFWDczWlRKblFuSzFsVWRHcjZhWGpoZTFzSzRaaVJ6?=
 =?utf-8?B?YUFOTmlhMlhrRUZEU0NTUTJUemVRWE12NXJzTXJsQ0NGOGxzT0oxcXRzMENa?=
 =?utf-8?B?N0lTMTBSOWJzTTNTWUMya3ZQWDEwV1oveUZZOEREYTh6Vm5CamhuZ04xdW9Y?=
 =?utf-8?B?a1RZUnNaMVBEdUZ5amN4OHhqQ1dYUTRHNU1XazlrQUloUktuSGxhUHNUVEI2?=
 =?utf-8?B?aHFQN3p2YmI4WExicnFEZlFXd3p4TDFiYnhmTVp5NUJCckVIZnZ6SkxzT0Ez?=
 =?utf-8?B?N1ZwT0FXMXZqNDFkMkU1b1BUQjhHN1NOY0hOOVRKMkp1T2NSdzNVWlc0eUk4?=
 =?utf-8?B?MytpTXUzQmhmODlkTDJlQ0N5SElvUzVlazBNK2JYcEl4bk12a2s5QjhlN3Zv?=
 =?utf-8?B?cDBxVG5maTVmT041M3FGdDFreEt0eFN6S0NsMzVvNlpjTVEzZ01xenZZcTZL?=
 =?utf-8?B?YW9GakhxNFEzWTNCRUZ4VlAreDBMdkZEOHZRaDF5bU1hRjVKcXc0eU03ZDFq?=
 =?utf-8?B?N2ZGSzJVc3oxVExaK29ER1BvKzAwM3FWVDBNTUlwZ0VNczF2UjBITTB2M0Jx?=
 =?utf-8?B?WDZkS1p1UVdwT0cybGxQajVVdS83ZGhINGhScTRFK29ZR0dmbnAvc0hiek9T?=
 =?utf-8?B?QS9uRTlBLy8zenBNcnVrQ1lVUGVENFAzcEllOXJUZkg2MU9GMTYxQ2RrWUxV?=
 =?utf-8?B?cmJkK0NsOUZ4dmVDVXdWU1FjcEVHdFN1SjJJTnUrQ2RBTWxGV29hdERVLzg0?=
 =?utf-8?B?ek8rYkxvYzBPczlNNUZMRkRKR29oYk5yZkxlOE9kcnNDQzRBcWtWZ251NHQw?=
 =?utf-8?B?cXVYT1VjZkw1dTFRcDQyODVmeHAzSDhMV0YvdlhSRDBSczdzcldOYnZmR2JR?=
 =?utf-8?B?WHBFTUZDMExlekIxUFZrWEFSZXJMSTZPM0pZVFFreXQ1UmJTaCthdFpEa1U5?=
 =?utf-8?B?NXdCdVhDSTN6cVViUk53ejBWM1pRUndHMTdZR01jSDBEaWdHVjZJcTZ3MVov?=
 =?utf-8?B?akFTd1JsVlQ4a2EyNzhRVjNBbE9nNHdtVmNtWU9nUGNadVF1bkQyMmVlUEts?=
 =?utf-8?B?RW13KzJrQjhSdU1YakpqeWE3TCtYRG5kSk10eURwYnRXRCtRY2pVUzhNTklE?=
 =?utf-8?B?bE11QVNWSW1wcytTZTBHUU9KaEJhck4rTkFyUDNLaUp2VlZOU041Vk9GWThy?=
 =?utf-8?B?VDlwT28wVFhCSXhETmVkb3FKc0x3SkJSNlpEbFRPSDUyMkxhcGlneGhKaUpQ?=
 =?utf-8?B?OXY3YXFRS0VWT1ArUGVwV1J0VjlWa2ZzVUxrUkJJOTNMaXBrSDBpc3lKQ2FD?=
 =?utf-8?B?NWRQcEt4eGMycEluQzNEOS9BcjZrV3VjUVZHNG4vRkluSkhNdE9qcHYvaDdZ?=
 =?utf-8?B?STVmUmlyNDVHbXVSK3RiV29YY29hbWdLdFNNZWdMWWFDVHZZYVBmQUptYlcv?=
 =?utf-8?B?MVVsNE5VNTFhRElYREw5akJNSGJVRU5Cb2VXc3FjVjBRUGx1T2lWSThDekZo?=
 =?utf-8?B?YWpEcjdCTEErV2svbW12T3ZSNFB4dVJtTitjZUVkRFRTQ04wOTlrdGZ6RTZx?=
 =?utf-8?B?eEdhbDgrZnhSZDBQOEVlcG04aGtYTkRmQUVRbTRCQSszdGZMZ2RGM2x0aU01?=
 =?utf-8?B?Vy9kV0JRREpPRldYcGpSQmtsc2J6dUVEOEIxeUN5RmMxZTNRQVo4RzdhZzRj?=
 =?utf-8?B?bFB2RmNNbDdrNkNpd2JwT0tSWlRBQzRKR3lTRlNvM2l5d0FPSGFKZ0lMbXFn?=
 =?utf-8?B?ekU4T3B0M1YzZHZIbzBXdXFlUERWZlpBZmp6cjRDRUgyS2dwZlZIMjdDRDdr?=
 =?utf-8?B?UXZIbmJKVGtuWUQzMDZzUDF6aGVnVmlGNE9UWWNWcDRpeUZhMUUycTh2eTRC?=
 =?utf-8?B?cGs0T2pwSXlLOXFtYkVZRmdtMmJURTdQVzdWbVJtZXRXZXdBYTVhbm55Wjhm?=
 =?utf-8?Q?cbJcJ/818ha0Kkts=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d111c2a8-df87-4722-2738-08df5d3dc491
X-MS-Exchange-CrossTenant-AuthSource: DM4PR03MB6208.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:33:18.3886 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IPO1bNwUnl6SfnHLSKvW/Uq5k/jjWHM3AUgsijCIdjrZxim8NDfN3ZV507YEnENWrQDpOl5xtfT/rKJSf+6Zr7a9VudtfxDtMYfodIlwzKM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR03MB4990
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

Hi Angelo,

On 17-12-2026 17:35, Angelo Compagnucci wrote:
> A card keeps its state across a warm reset when the board cannot power
> cycle it, for example when its supply is a fixed regulator. Some cards
> then miss the CMD0 of the init, and CMD8 and CMD55 time out.

I don't think this is a card state problem. The boot ROM runs CMD0 and
re-initialises the card to load SPL on every reset, so whatever Linux
left behind is gone before SPL starts. Cold boot with a fixed supply
should look the same to SPL.

> mmc_get_op_cond() then tries CMD1 for an eMMC, which an SD card never
> answers, and the init fails. A second CMD0 brings the card back.

When CMD8 times out, sunxi_mmc resets the controller and re-syncs the
clock. So the retry here comes after a host reset, and it doesn't show
that a second CMD0 alone fixes it.

My guess is the host side. Linux sets MASK_DATA0 (CLKCR bit 31) and
clears bit 17 around clock updates on this controller. U-Boot does
neither, and sunxi_mmc_init() never asserts the CCU reset in SPL.

>
> Seen with a Crystal Flash FLSD04GHFLT SD NAND on an Allwinner T113-S3
> board, whose card supply is always on, as in the recommended schematic
> of the SD NAND. After Linux used the card, about half of the watchdog
> resets ended in the SPL with:
>
>    Card did not respond to voltage select! : -110

Could you test without Linux, and with this patch removed?
- 50x cold power cycle
- 50x "reset" from the U-Boot prompt
- 50x "mmc write" then "reset"

Please also print clkcr, status and rint in SPL at sunxi_mmc_init(),
after mmc_config_clock(), and after CMD0 and CMD8. Compare a pass with
a fail.

And try these in sunxi_mmc.c:
- set CLKCR bit 31 and clear bit 17 around mmc_update_clk()
- clear then set CCU_H6_MMC_GATE_RESET in sunxi_mmc_init()

>
> The boot ROM still loaded the SPL from the card each time.
>
> CMD0 has no response, so CMD8 is the first sign that the card took it.
> mmc_power_cycle() cannot help: without DM_REGULATOR, or with a fixed
> regulator, it returns 0 and the card keeps its power.
>
> Add the MMC_QUIRK_RETRY_GO_IDLE quirk, enabled with the other
> MMC_QUIRKS retries: when CMD8 times out, send CMD0 and CMD8 once more.
> SD 1.x cards and eMMCs never answer CMD8, so they get one more CMD0
> and CMD8 timeout. The init goes on as before if CMD8 fails again.
>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> Tested on a T113-S3 board only.
>
>   drivers/mmc/mmc.c | 17 ++++++++++++++++-
>   include/mmc.h     |  1 +
>   2 files changed, 17 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/mmc.c b/drivers/mmc/mmc.c
> index 4835ce0c64b..0ab083e386a 100644
> --- a/drivers/mmc/mmc.c
> +++ b/drivers/mmc/mmc.c
> @@ -2983,7 +2983,8 @@ int mmc_get_op_cond(struct mmc *mmc, bool quiet)
>   #ifdef CONFIG_MMC_QUIRKS
>   	mmc->quirks = MMC_QUIRK_RETRY_SET_BLOCKLEN |
>   		      MMC_QUIRK_RETRY_SEND_CID |
> -		      MMC_QUIRK_RETRY_APP_CMD;
> +		      MMC_QUIRK_RETRY_APP_CMD |
> +		      MMC_QUIRK_RETRY_GO_IDLE;
>   #endif
>   
>   	err = mmc_power_cycle(mmc);
> @@ -3032,6 +3033,20 @@ retry:
>   	/* Test for SD version 2 */
>   	err = mmc_send_if_cond(mmc);
>   
> +	/*
> +	 * CMD0 has no response: CMD8 is the first sign that the card took
> +	 * it. A card that was not power cycled, for example after a warm
> +	 * reset on a board with a fixed card supply, can miss it. Send CMD0
> +	 * and CMD8 once more.
> +	 */
> +	if (IS_ENABLED(CONFIG_MMC_QUIRKS) &&
> +	    (mmc->quirks & MMC_QUIRK_RETRY_GO_IDLE) && err == -ETIMEDOUT) {
> +		err = mmc_go_idle(mmc);
> +		if (err)
> +			return err;
> +		err = mmc_send_if_cond(mmc);
> +	}
> +

NAK from my side: adding an extra CMD0 and CMD8 timeout for every
eMMC, and SD 1.x card is not acceptable, so please move the fix into the
sunxi driver.

>   	/* Now try to get the SD card's operating condition */
>   	err = sd_send_op_cond(mmc, uhs_en);
>   	if (err && uhs_en) {
> diff --git a/include/mmc.h b/include/mmc.h
> index bf685a06a50..a4c2eec9b79 100644
> --- a/include/mmc.h
> +++ b/include/mmc.h
> @@ -350,6 +350,7 @@ static inline bool mmc_is_tuning_cmd(uint cmdidx)
>   #define MMC_QUIRK_RETRY_SEND_CID	BIT(0)
>   #define MMC_QUIRK_RETRY_SET_BLOCKLEN	BIT(1)
>   #define MMC_QUIRK_RETRY_APP_CMD	BIT(2)
> +#define MMC_QUIRK_RETRY_GO_IDLE	BIT(3)
>   
>   enum mmc_voltage {
>   	MMC_SIGNAL_VOLTAGE_000 = 0,
>
> base-commit: 05ef32987d314efbc811b99c6bf53815cf192727
