Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B6E606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 10:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uS1p8KU5;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=dVkm8btf;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=dVkm8btf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 14D2E61408;
	Thu,  3 Dec 2026 10:36:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id McAFelv1uoPd; Thu,  3 Dec 2026 10:36:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 547C6615B7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796294165;
	b=JkprG4expD6C6otJNV2FYW1P+9zjKbxcK6FBFoV3lOQbS9EocOTpmEnkLk/1AnMlyp1K
	 /8eyjm0AD/krPS/NTgXpNAezxJlOk5/CZWcBmUQ+mCH/q92BGm4yWgK0Od+CNtk2tYBUm
	 2zSN+jCM1/zdamyWjHwIfDn0JvNCtbgosULhTce5pzF3drqPAheWYHziaEKpkzXBi6feO
	 v2fa3U92DYtDOeSZR9QBp3qRzjOxH6LfAwfKkWQ4g0yytotjI+WZI6ty81U64G5EeSnZK
	 cMXoePMFpKg2oh7w5g+1MWZI8PipeuwhFwfM+dHnhLKT6IschjpsG/18dE1W1DpWkxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796294165;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LeqwuIu4YZcHueKqj5L5TykkABMgL+IQnks1QWlGeok=;
	b=oxYTkUbECTqcbmy/qMoVD6JLh1UJANpgnyd85ImEfzaxNtqVZdnWOShgv98LfoW52ZuN
	 LpqIjKMWCaqw7GOLWV/iU4eKHZi+UbXVgL5nJJHefJcCj/52vt7AbCT2LA6Mj8WkXIzkB
	 VJVHr8NyNNa46eQWNS6Zjd2D0g7h7YUqX4OBUciHhSsFYZoSqDQ8pMAbJCPRxPi0VOW2l
	 AZFOw15A8yE2GxmpXClUwiNTPi+TRjfrjTNQO5AeOmWDPHscv63Hf3oV0s0+3J8MiiCnA
	 AZ27to2+0CrJ9+xY1FqcxaIpg55Cfr1Nab9yrND/iMvxbNhNnNIblfAXaflH1sUKfog==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796294165;
	bh=LeqwuIu4YZcHueKqj5L5TykkABMgL+IQnks1QWlGeok=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uS1p8KU5aoXZwF79GdsHX9wM4cTIu2SpSTDJ5LggHSlMXVAvHY1lZOTMx+zxBD9AT
	 lXvMXbbZactM/zWW9diUhE991JTce9ThaHldY72uouq96y5tMm0YPp0kpsTwHMkn+G
	 WaP/k4rXdrCOyltCwvDu9v0g9Q29wMbR9bda4mZSmK406TV17bnOY9ulVV9bCdwlzI
	 C8BEEghnUL57TunbWLp72jOkepJ1Aviw/A9RvqKEf+QKmrzurfTo1fA37vtZHyIqG9
	 ZQeM/vpcEg5xHokubKkBlgmOwyQURDf0nut1z+9XjW5JnC5UnLatYyfe6wQ/S1NEgF
	 Kk4YmBOKXUiZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 547C6615B7;
	Thu,  3 Dec 2026 10:36:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EB31540D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:36:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CC119400C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:36:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pKXWHf9-U-u9 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 10:36:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 691DD4008C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=dVkm8btf; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=dVkm8btf
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 691DD4008C
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LeqwuIu4YZcHueKqj5L5TykkABMgL+IQnks1QWlGeok=;
 b=dVkm8btf2Yhi2eNNZptWUhqyHDemURptwO8FBURQm4RykPGR2IgyI9Q435k8KemYkomfS1nc/PvtcI6Sr1b4XqaSX/626i7Gh2frC5nipd1RS5TaluWMKe/cYr3gD4lg0aWwqW62k0mydFB3KotIJpiqm1EQCecqoAMBey5Nxoo=
Received: from LO0P123CA0005.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:354::17)
 by CPHPR08MB277131.eurprd08.prod.outlook.com (2603:10a6:380:101::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 10:35:54 +0000
Received: from MI3PEPF0000848A.eurprd02.prod.outlook.com
 (2603:10a6:600:354:cafe::a0) by LO0P123CA0005.outlook.office365.com
 (2603:10a6:600:354::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 10:35:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000848A.mail.protection.outlook.com (10.167.240.137) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Thu, 3 Dec 2026 10:35:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LeqwuIu4YZcHueKqj5L5TykkABMgL+IQnks1QWlGeok=;
 b=dVkm8btf2Yhi2eNNZptWUhqyHDemURptwO8FBURQm4RykPGR2IgyI9Q435k8KemYkomfS1nc/PvtcI6Sr1b4XqaSX/626i7Gh2frC5nipd1RS5TaluWMKe/cYr3gD4lg0aWwqW62k0mydFB3KotIJpiqm1EQCecqoAMBey5Nxoo=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by PAVPR08MB9037.eurprd08.prod.outlook.com
 (2603:10a6:102:325::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Thu, 3 Dec
 2026 10:35:21 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 10:35:21 +0000
Message-ID: <757359d1-d9c6-4f41-a124-45802b17e648@arm.com>
Date: Thu, 3 Dec 2026 11:35:20 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] net: dns: check the A record length before copying the
 address
To: Prasanth R <ragaprasanth@gmail.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, nd <nd@arm.com>
References: <20261202070046.3548590-1-ragaprasanth@gmail.com>
Content-Language: en-US
From: Jerome Forissier <jerome.forissier@arm.com>
In-Reply-To: <20261202070046.3548590-1-ragaprasanth@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM9P250CA0029.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:21c::34) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|PAVPR08MB9037:EE_|MI3PEPF0000848A:EE_|CPHPR08MB277131:EE_
X-MS-Office365-Filtering-Correlation-Id: 01d8e627-68e8-4e96-b21e-08df51293595
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|261028144727099003|10067099003|261022105027099003|261022115727099003|261021135927099003|261026121527099003|261021121427099003|261022113327099003|261026130827099003|261026135527099003|261102123227099003|261021123027099003|261021130227099003|261021133027099003|261026140227099003|261022075727099003|22082099003|18002099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info-Original: F/ydBiBp8HtBX9RQDpcL7ZR6byJv8e7M3rzyDBFMQNs9OX7zO8u0qGodJtadvqaMlbtmJmaQ8EHNnmREx+MArHZ48p+fPUiC2mSIKEGDwAOMyRf0vim+pNDT6SP0z7Yq9bG3xNu2zGKz0ev9XKLCcvMoyo/VEaZJ6BhgxNIaBtk/c+nfNodRXVVUhcMaL+7rv2FmrgA/A/BOfVTHN1+uMbI2n5W1g0uWJv2qVL8ealfQ1S6Jl6VRBp+tC90OjkNe9LfUtsNN3i/+y9J9aVR43yMfgYRzNQF7++pNgfnmT/faNuB1NJWrLnxa/4cR20MBphDfwJ0i1Rpchl6gZIDd2Le2XzANwYxKUTZNOJpY4sNPkDppQNHomhR/iRJ4iJ9MmGym/q6i5cK/EGO/vbejBAuwOvX3hLi0GWhzBMFN3ZJuHrCUYFGJECVqxcxDHhPg7uI/pFL5Irp53E1R4E0QHQ5A4PPUv1dLE82f80SnLG1L6zouTeEUwboWbZijrr+FgeQnsGpFbgIvjDXH9l77XyUYAYHVVMMXa8rKEIafHMMzZ3uXSa8TdzkD5sh4xbUjSL0ylUzCNyNZy1vYE7EQy+HBCxzoR2iTMrzFgLLZgZ0dxOYvGhEPv5KMccV6YFfiTSQO8Ve/mOZkr3S9aZT8yoTrEEHVHyZnk2acfdjcLwA=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:AM0PR08MB11733.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(261028144727099003)(10067099003)(261022105027099003)(261022115727099003)(261021135927099003)(261026121527099003)(261021121427099003)(261022113327099003)(261026130827099003)(261026135527099003)(261102123227099003)(261021123027099003)(261021130227099003)(261021133027099003)(261026140227099003)(261022075727099003)(22082099003)(18002099003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: QqFz1Bm3LuVcwpuJVIqFYd3U05q7zYjuimags2/EaSiOvjxrAEJK6ZATRG+ELvl4ZPi4OW8FA/+QI1rgULLpHAwWJY+IeKJ8H3JRXIX2KnI7BqvOxwWHZ/FtBSNLprs751/MrVD+u4UmP5obHVeFdrSeHfRYTNv/CmFLHESWgv8+39B9Y/lq/ZbVrnqR+t50SAHGPladtv62VfDpxSEyBQnD1Pk6mkQIYwGXDkHFjK5X7sPJeWxZ5BBhWjYw8FzxiRPqpOSZk3D3zmPHUaKSdQESc9Aqp4f+kuP9nxjidltwrrgnRp+LHg+96/j3n1i6C5MdaxzZyqikyeLonV6KfA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR08MB9037
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF0000848A.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: a983ea4c-cfda-4eda-41d0-08df51292189
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|14060799003|376014|35042699022|23010399003|82310400026|1800799024|10067099003|56012099006|261028144727099003|261021135927099003|261021130227099003|261026130827099003|261022115727099003|261021133027099003|261026140227099003|261026135527099003|261026121527099003|261021123027099003|261021121427099003|261022113327099003|261022075727099003|261022105027099003|261102123227099003|18002099003|22082099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: WPnO8CkBEM7QWcHar8UzD7FI7s7cGsSYZvS/hHrQGrWhGjWSpTgKxE0X5IJRUZzKT7+DdMMhJiMpUx0YeJTw5WPvptZGp+Hh5CsjgCnaA9oxt/m+ngmx+epbYJG5mj95SlNih7XPrUif8HXRtneD9qSEosger1jkB3oo7dfrpKhA3jHkiewxYI4NEQFal7sa+tp8gEizwQjlo8KcIsQ3n2LU6IhRnhtlJiFxrIHp/0PzvbYrLnt9U/oy540lxCQWAUWey/FdnA4DFndFaBncb9b8hugT9a1HehpiRcZbzDT5gMcqjRG34pvqL9E91sMzf76quuGkmqgClqiCEwqWmc/yjUlE0GhHACoMWBEEFKUMx8ljvKqGgDr97/YoqgYanwi4EQWBHm4i49CeGoFGSBIQHbKHFsq65QuVrfT4YCzYywzrWGKe/uerEyX+8ktqHUrlnLmiB/y/yFnm4kXXj1fmTfMsf9CIn315KtJUDWv6xvgC7YoAFYS5ARj+mgTLhZM+AwMPR1ft5T82IMylKL/v3cNQ1KtmShXMxFfSEYqs8p86NBwcEXfXof/FILqfBwCdGvtbU2RBv/D4X+Tq37gZqQyb1yxsOzhhuP5EP/jIN0SIh0RvemrMEol3dEIWTxAiIZvO+QN6HFoqZZrTZACKul2e47hjVBljFrMGrtFSbAIU4cL0EBBLuRyLRRq/
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(14060799003)(376014)(35042699022)(23010399003)(82310400026)(1800799024)(10067099003)(56012099006)(261028144727099003)(261021135927099003)(261021130227099003)(261026130827099003)(261022115727099003)(261021133027099003)(261026140227099003)(261026135527099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022075727099003)(261022105027099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MVcfRU1TKcG9FJLXzlBfGg7DHArQiehYyP/0fbwGCk6eCZyTkdSlxcqqHNYU3rsXv0Hdwcsmbudu00PrJSlFInaayXUaj5RcJkVZfdSfQprbc0WzYAjHslSh8DO1AqI+Vijp3GsA1u72okdTwtuUQrfLGqGppl3R9j9qutKef5ot5XV4S0fN1XboFbgi6c+i8F99wb+ZI8tDvyXg4FoW34Subk8WkgmHc9lLou4BqTSC2h6oS+qQD0VxOBh7AMkTDMBGzKuW3cPASIQSyqOfyP7j9FIAsBVB5AdX/3NByjvIBE4Kwfc1TmxXYFf+1kB570STuJ9rv4wUnpKF0QFdzSjie5lkyLV5NAEreyLJio9iWYqXjGBlzAZouIIK1s5FD/7aGwN92+ChXUDTVQeEvOiW4jTKPiI0h12vIaW1+6RkW2W62pQbWZj3SPtUlGlE
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:35:54.2557 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 01d8e627-68e8-4e96-b21e-08df51293595
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000848A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR08MB277131
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Prasanth,

On 02/12/2026 08:00, Prasanth R wrote:
> dns_handler() copies 4 bytes of the address before it checks the
> record length, and the check uses the length from the packet. An A
> record with length 0 at the end of the reply makes it read 3 bytes
> past the packet and print, and store in the env, a wrong address.
> 
> Copy the address only if the record length is 4 and the 4 bytes are
> in the packet.
> 
> Fixes: 1a32bf41881b ("Add DNS support")
> Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>

When I save this patch from my mailbox and run checkpatch.pl it
reports:

WARNING: From:/Signed-off-by: email address mismatch: 'From: Prasanth R <ragaprasanth@gmail.com>' != 'Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>'

Which address would you like to use? The one in the Sob I suppose?

Thanks,
-- 
Jerome

> ---
> I used an AI assistant (Claude) to find this and to write the test.
> 
>  net/dns.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
> 
> diff --git a/net/dns.c b/net/dns.c
> index 08ad54a0..088a35c8 100644
> --- a/net/dns.c
> +++ b/net/dns.c
> @@ -188,9 +188,8 @@ static void dns_handler(uchar *pkt, unsigned dest, struct in_addr sip,
>  	if (found && &p[12] < e) {
>  		dlen = get_unaligned_be16(p+10);
>  		p += 12;
> -		memcpy(&ip_addr, p, 4);
> -
> -		if (p + dlen <= e) {
> +		if (dlen == 4 && p + 4 <= e) {
> +			memcpy(&ip_addr, p, 4);
>  			ip_to_string(ip_addr, ip_str);
>  			printf("%s\n", ip_str);
>  			if (net_dns_env_var)

