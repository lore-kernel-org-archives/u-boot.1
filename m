Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B3F606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 10:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JIrZAB/0;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=SpcyJCdR;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=SpcyJCdR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D84581004;
	Thu, 24 Dec 2026 10:42:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zV5sXBgQxx2Q; Thu, 24 Dec 2026 10:42:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5701081006
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798108945;
	b=akPNpH5vDNfX1Smhn0AYZaXUzYxwByB9AYZpb68kmAIXfQXj2dD2OG7ob8LOrgY2d/+J
	 R/h0yzm3zQ2vd2KHjVT5w7Jhh82RNfzHdeLILuQA+Kcs6lSU2NAfecdQCbFrW5FvWy4dM
	 Gpw8bUwWPa5hfITxM7c0A1iaoUTvwnXB6BCRIvIzWi1ZcE8veloaaFCKEBlQOeHLednzu
	 DvK/7DBW5iZdWrGPqCSRcpg1OiQ7LFRLhyVSDW01igc7r+W02WPFqv+FiaknIB1HORuiR
	 SEdBTMnFDd3F3oHAanN3HqxZ1RHpW66R7NZcTaw5gUtJe3Zscgi78moafZwrOrywNXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798108945;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:x-checkrecipientrouted:
	 NoDisclaimer:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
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
	bh=AL+UmULN3ccZlLTUNKt7DHzE2zVN3mFCJlZXcDNVLck=;
	b=TSYd5vbLF1tHhqwWuE/IeobnPIIbttV+y4RFFDpMsVM0NajHblRVK7iT2TEGDmW5QBll
	 wiW+rWriOCSbjO6WdoyHXshPeRASi6tqEIVfHSOBwLri+aSBnhqj9xBuTMj25zPg6gpFR
	 /wogNx+UkhQGoZ2n20o7GoJ//FgA9c1fDYiiZXu2fCZShvxhiaNMpBV5WK9oR2r9ESuK2
	 9PHCzpVtVepgeq1/fHEC3DkIyYK7ymBuYTykTN8B+m4qwg/RbZKGPom3tpmdUqbRcWPdC
	 phdLN3VgmBTSAG/b9YIvtACaGS9uX8DSS7pjF3OickD5qeX42KJwWTfEgC8TJ6a8STw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798108945;
	bh=AL+UmULN3ccZlLTUNKt7DHzE2zVN3mFCJlZXcDNVLck=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JIrZAB/0FOjEf7tU0d9zBc4aRZRxxbGiI2SeWrmq6Hu6auTrCc3zWU6z1v0q79TtC
	 4UKJ45IHBILQts7jzvA/NgXoFTZ4SWP0DizGk+Ye+b5Yy3CgLzKH15XHSJ+/kRvS49
	 YRx7Z1PqT6VrfTfSJGePo7Y8SLagyVk9J5rtL/ry4ZxV9t4IwCEC7t1Q0nGLoODPQ0
	 OIeiE0w5U99RXV+IP6H9ee1+z5peEaiEatAB0DsGLN1dtNOq/3WgLAdwjWTay/NVQY
	 2vKriQrlU087bxO55fSbw8VJrw0aX7IcXtAPrFOGqb8bwkyjSyR+L3Q2hLRKeu8Xxq
	 tRhBPPbeiafuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5701081006;
	Thu, 24 Dec 2026 10:42:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B55DA6C
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 10:42:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A634440CA5
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 10:42:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dD7wVCNLmYS7 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 10:42:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0298840C85
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=SpcyJCdR; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=SpcyJCdR
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0298840C85
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 10:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AL+UmULN3ccZlLTUNKt7DHzE2zVN3mFCJlZXcDNVLck=;
 b=SpcyJCdR7LoYA+aewPdQMX8UR1C21QBlJiR+T5/M/x2ibJ+q7Op9WegYLQ6mcl6PVv2G85hNWCP+90FPueFmEhL/gQdh6SsRV7KGhWPfABE16XuTpqIWMXp6pAjlSama0L9enDbxq0sOMMurDmUWDd+y2yzpTmK11ujVAUdLjAY=
Received: from AM5PR01CA0018.eurprd01.prod.exchangelabs.com
 (2603:10a6:206:16::24) by PA6PR08MB10783.eurprd08.prod.outlook.com
 (2603:10a6:102:3d4::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 10:42:15 +0000
Received: from AMS0EPF0000056C.eurprd02.prod.outlook.com
 (2603:10a6:206:16:cafe::92) by AM5PR01CA0018.outlook.office365.com
 (2603:10a6:206:16::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 10:42:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AMS0EPF0000056C.mail.protection.outlook.com (10.167.242.122) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Thu, 24 Dec 2026 10:42:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AL+UmULN3ccZlLTUNKt7DHzE2zVN3mFCJlZXcDNVLck=;
 b=SpcyJCdR7LoYA+aewPdQMX8UR1C21QBlJiR+T5/M/x2ibJ+q7Op9WegYLQ6mcl6PVv2G85hNWCP+90FPueFmEhL/gQdh6SsRV7KGhWPfABE16XuTpqIWMXp6pAjlSama0L9enDbxq0sOMMurDmUWDd+y2yzpTmK11ujVAUdLjAY=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by CPHPR08MB324191.eurprd08.prod.outlook.com with
 HTTP via P2P; Thu, 24 Dec 2026 10:41:40 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 10:41:40 +0000
Message-ID: <af27fd62-b446-4b0f-88d1-b4265396cbb8@arm.com>
Date: Thu, 24 Dec 2026 11:41:39 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH v3] net: tftp: answer a repeated write request in tftpsrv
To: Randolph Lin <randolph@andestech.com>
Cc: Tom Rini <trini@konsulko.com>,
 Victor Cheng-Yen Yang <cyyang772@andestech.com>,
 u-boot@lists.u-boot-project.org, James Hilliard <james.hilliard1@gmail.com>,
 Sean Edmond <seanedmond@linux.microsoft.com>,
 Randolph Lin <randolph.sklin@gmail.com>, nd@arm.com
References: <dc53cbc6-87a7-4f50-b321-149d03f438ac@arm.com>
 <20261221082111.2152849-1-randolph@andestech.com>
Content-Language: en-US
In-Reply-To: <20261221082111.2152849-1-randolph@andestech.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0436.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a9::9) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|CPHPR08MB324191:EE_|AMS0EPF0000056C:EE_|PA6PR08MB10783:EE_
client-request-id: 13d0e6af-6650-473e-8fb5-894237904192
request-id: 35b2c0bb-5e20-4c70-cb82-08df61aa7e86
X-MS-Office365-Filtering-Correlation-Id: 0006d8e7-9db2-40b2-e2db-08df61aa9201
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|18002099003|22082099003|10067099003|261028144727099003|260925021911599003|260925022911599003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|260925021311599003|261021121427099003|261026121527099003|261021123027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info-Original: XTZKswWnQ7P6PXrybCUzxy1snGZ6EvzCVpu8qmJiLSeWfbOaqZdi0ywYjWEgHYtaMG45ZKXmWnInkdON8IDW94l6cr7wSQacdbqFjQMSsZjkGrWrX/57b8Mz+OAggHCy19gFPV2R6b9AS507FXnJoGJc+OrS4vKdrsJfRJwj/HoyLCgRM+ULZJzBENDtofylgM+3QGYVOO7+FrRJPkAxHh74ag3W9YNlZoKlEv83KuKKWWet10KNQl0Vq+2vALqgdsUho0RDOhQZwTOeFZGek+soPCSse8hwHKamTha4XfoWKzHIV2fhCqiq1bBNe26vosEXEw6Hwb7Kbhnvlv8bYCLJYAnskKZ//UKcN/KwQk9CU+9Hb4Jges2DmY/cMQAy6N4+3/OZJhtUbojga2tZ7DS9CZV33n3Hnw22+xb0l3g8DoDdwiCwgGb1abipYIBiB/x1P5bs2Z5e+wkrCkRk4RIedvht6D3Oc8XlUHgAD5TGJ4+ZaBvoW9qn8ga/XXvImYCEk1iAXUAg0mvzZwzX6X4eMvV6Br1RtX4xClQI/wdQmMq8Z8h9h3HnFddISCi4hkdjq/DqjWLVrWZdptAmt+ovFmyauX6WD8Wr92L3vYZGY2aewlP5/6+vsqOjuc1p
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(260925021911599003)(260925022911599003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(260925021311599003)(261021121427099003)(261026121527099003)(261021123027099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: VByUx++wVy73fWsKUnvxywyskLrElEJRmc+B95TgmEiQDyIph+EnPmOHp6Cr5ZWWnOVn4gPRx1Msv9FWHYy6aU9DgDQ+HHXaHWBGpaQeaIpUvOiyMgdaoLLv74XRe+hiZGMjtxhNK8XTb/3uggJeu0FNxXTjEGPwpzhp5Mg9FwDuwq1ideRXsFtjuLXubFgu2vhtZVXJxQ70ecZECCP6Wsxp7a3U/jruOXlgVyidMcGV4egDqTMaGK30z4sSYrAsWIYXx+4HLcyG2S8MERl+ayh3kxJhB+nC+Q8aHcHxbQ8TmDB4uPa6vq2fV1T8g4Evu+x7x6ggnuu2YbTTy5c/Bg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR08MB324191
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AMS0EPF0000056C.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 35b2c0bb-5e20-4c70-cb82-08df61aa7e86
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|82310400026|14060799003|1800799024|36860700016|23010399003|35042699022|376014|11063799006|56012099006|4143699003|13003099007|22082099003|18002099003|260925022911599003|260925021911599003|260925021311599003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6PY1d13F0vlQpbFHZMjPMgF12ZjqZ3XDqCF4hbq9r0KUIJsY82NMzX+79xTmej9FOguqMZtrwgg9r5SMbxY4PBrUyeJboRhU/fsg1KpbESYuqqBF6VZj+NCh6Xs7C9F4kU9GcVQ3qzjaN2gmVKJwc6LTU4EvW8hJEVfKR2ETF5Z/x7LvWpyLz4PZx++t6mbQ1UqCTATUrtWeh3+uft58pew1QaRnI0jj3dqyZi9XSJfCmWah1GYzXQ1KLh2WpKPQGaCZH6LWpzm6iW0bktFeLhWq5jlGYMIW7DtOx9xIeXhGnHPW3s+wgGmRlmV4rG5xVecLWWOfwgNzlktOaDwmSHn3ng5T0AXlPPfJG4Ms/PTt0cP1qajVDbu6RJejEYw/s5WLrsQn4XsbseKS6mKgPbwWu+zwkCHc94xHF3/m1/iUn3xfdYjh0JtxngfypKcWTz96PqHQ3OzYLaiu9SSepHfjE4129iznaAgAwO1D+6a1wwQF2CsscFemDvIS2pTqDyS3/7Z1m3bndONlRIteG1/AMo2v9lreAOtMmIRydxK4lE2PsruI466couZN3xAY2vVUYaD729mfDPLIBt+ItdZqWdJa/umyTxVhJUoU+WfQfdKdTFv1qkYBr+XPxVKRIhUk21zS+CPb3JK0ZNHNvXRmqLRqB1nsiRBjECLz+KE=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(82310400026)(14060799003)(1800799024)(36860700016)(23010399003)(35042699022)(376014)(11063799006)(56012099006)(4143699003)(13003099007)(22082099003)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: H9NCPcuJ3K/hwROSqKRyHQ/BdE/OyPbCtb+feH+fD1jErl3J1UA7I5uOuTVQiwOI3HpWVl55inMyk9XMkbLoLY6YlYacfsfzjqOzarYiwKHHblentP+Q9VSHUaBcym9eCsi4c9kzCDlwxvl4XsGLU4oHRPYsISUsLuGR/wO5gRtBkfT9ThoOo79+hRpXXQAaNHbRbxrvKIXuvoYB0KgBPLW415QYH5FmmHfeTr9UMIlue8jm1UL4eb9V0HjEbl/yIaawS2KdJbLBJHEVfjJTLNuleR/zxD4gbuGPBSybvvs7unJhfk9Aj4jsP7mY7uLau9IIVcOvqVWfHxz15BMs2XdObDoAluRhuwjcW+vvRykiYD6q9km/nfXDzsAoUNd/DIkmlbazSe7n4jFHpKpjPTHcWA0lPK3fARLh7OQFnt/pEwYGcVN3KkeAQ48SWmXB
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 10:42:13.0836 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0006d8e7-9db2-40b2-e2db-08df61aa9201
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS0EPF0000056C.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR08MB10783
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Victor Cheng-Yen Yang <cyyang772@andestech.com>
>
> If the answer to a write request is lost, the client repeats the
> request to port 69. But tftpsrv has already moved to a new port and
> drops it, so the transfer fails.
>
> Until the first DATA packet arrives, check the packets in two phases.
> While listening, accept only a write request sent to port 69. After
> taking a new port, accept only packets from the first client's address
> and port, sent to the new port. That client's repeated write request
> may also be sent to port 69. tftpsrv answers it from the same new port.
>
> Restart the timeout and its retry count on a write request, so the
> time spent listening does not use up the retries of the transfer.
> Check the packet length before reading the opcode.
>
> Fixes: e59e35620af0 ("TFTP: net/tftp.c: add server mode receive")
> Suggested-by: Jerome Forissier <jerome.forissier@arm.com>
> Signed-off-by: Victor Cheng-Yen Yang <cyyang772@andestech.com>
> Signed-off-by: Randolph Lin <randolph@andestech.com>
> ---
> Changes in v3:
> - Bind the transfer to the client of the first request, and accept only
>   a write request while listening on port 69 (Jerome)
> - Check the packet length before the opcode is read (Jerome)
> - Restart the timeout count and the timer on a write request (Jerome)
> - Rewrite the commit message for the new checks
> - Rebase on u-boot-net for-main, which has patches 1/3 and 3/3 of v2
>
> Changes in v2:
> - Accept only a write request on port 69 (Jerome)
>
>  net/tftp.c | 32 ++++++++++++++++++++++++--------
>  1 file changed, 24 insertions(+), 8 deletions(-)

Applied to u-boot-net branch for-main [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-main

[1/1] net: tftp: answer a repeated write request in tftpsrv
      commit: 0c7564646849fae07a3310cd0f81e8284c653b49

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
