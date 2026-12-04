Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0F5606A32C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 10:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UETDzpIl;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=AyI+okfP;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=AyI+okfP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7C3E140E10;
	Fri,  4 Dec 2026 10:13:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vfo1Ar-Fpc3x; Fri,  4 Dec 2026 10:13:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 97D4140E09
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796379217;
	b=i4prx+enZI8536N83gjgnWAPra96RF/jBzGXJBUbpf4+xyM7PxdRbUALMkLYRktnd8Y8
	 hAPSeIVKIMhXpuR9XWYOPQ2PZOo3d294gGE25Ry1q4iSzuol/ZcNwO2Iwb7AcTYhFgx/k
	 qnk9ER/5/eblvopZRu05gqW/WQXtqWpXTB2Bp/ngBSugBzoVRGaADuLdY/DGxoGBDKngg
	 rjLnmxso1/ZpRqqLZ6QHcVkJETp98NM8K0MTyci/G+LKalQbjcLQ/OEvcoUgzEEmNSsiP
	 zgVs+ILD/KJiQ5rKEX17os/HVxDVjfHZUk6SlUp8cIketG1KEsTM4cUxN8ZqIb2TJSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796379217;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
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
	bh=oZcwgtvYzZqWsOm9tzLe87Z+DL09qstZdmPAWUSaObQ=;
	b=PhEuuJvd0Wj6lEPQlHzyZ3AHBNzPzSHezQKDWcJ/+gu9Jd6Ysz61CSef0pW/qrRMLfU8
	 b9+o3vOVJfmMOwfOZygjt1oceFygQ+e/JnRDs8nERytwLwNU2tPWD4Xj5IihoefAfrTdK
	 9z6dPJk3Ik+iFmELS0WY5OXOFhwp1Ez0ZWJf8NJD020DUNVu5eVw/8DlOhhEEYIf0eRfu
	 3n38RdfmETNoIQNiME3QWE+eSQNLErSvMa+0rIlTcaJOqOxMCoGby5caCuhxQCJkmMr6t
	 4EWedttEuuz10LgTqEpG5Q7p7ZCo7s5tDSdUMkV8GQra5TpTfdCaQhBr6ba9noq2Tew==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796379217;
	bh=oZcwgtvYzZqWsOm9tzLe87Z+DL09qstZdmPAWUSaObQ=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UETDzpIlld8mvrt9Z2aNaXEueOL5wE9dCXG1VhZl11m/5PanZGOH3bEck1gKffILW
	 GVz4vdCn42JkcJyH3DkHA7AzGR6SShG9oOFOH3lF6T4njigqoe24agVY4L69lOHDtv
	 hKq80sHu6Hlx4iB2MLB8ogP/xZN8SYoZEEvOaz+6UWiWo0Pt1mEFKDehqSX3yav5lo
	 KqcM76UJKaa7v5GLvORZ1P37N+KfHn4muNzvQNgzpKscQgseFO9CxzIpCB3/34oDa0
	 txU5RSH9DxiA63lkhK02M8m5Sn1mapZqPLqI7rekUm25r0a4MFB6s0NN8kQMx7RtkQ
	 1VPYPrjPhFcxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 97D4140E09;
	Fri,  4 Dec 2026 10:13:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7043E33E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:13:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 568A760D76
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:13:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Z7wbkpbcJcn for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 10:13:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BB717608B1
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=AyI+okfP; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=AyI+okfP
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BB717608B1
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oZcwgtvYzZqWsOm9tzLe87Z+DL09qstZdmPAWUSaObQ=;
 b=AyI+okfPf0knAca69w9I6kkoVvMw+hzb7XxZwoNOmig4fPkZg6oJ1pZhhGiZZNp6tzFEZ+FmzTWxgBZ4hgXuxAdYanxesgXEu2uEjw/3/751icoGnTxOarOs3BT2lZ843Ks7W/6QcnkuhWbvUeQYdxLBQfOI+8ovfa/0OGHaj/g=
Received: from DU2PR04CA0323.eurprd04.prod.outlook.com (2603:10a6:10:2b5::28)
 by FRZPR08MB11047.eurprd08.prod.outlook.com (2603:10a6:d10:13b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:13:28 +0000
Received: from MA3PEPF00000403.eurprd04.prod.outlook.com
 (2603:10a6:10:2b5:cafe::82) by DU2PR04CA0323.outlook.office365.com
 (2603:10a6:10:2b5::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:13:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MA3PEPF00000403.mail.protection.outlook.com (10.167.241.148) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.3
 via Frontend Transport; Fri, 4 Dec 2026 10:13:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oZcwgtvYzZqWsOm9tzLe87Z+DL09qstZdmPAWUSaObQ=;
 b=AyI+okfPf0knAca69w9I6kkoVvMw+hzb7XxZwoNOmig4fPkZg6oJ1pZhhGiZZNp6tzFEZ+FmzTWxgBZ4hgXuxAdYanxesgXEu2uEjw/3/751icoGnTxOarOs3BT2lZ843Ks7W/6QcnkuhWbvUeQYdxLBQfOI+8ovfa/0OGHaj/g=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by PAXPR08MB6653.eurprd08.prod.outlook.com
 (2603:10a6:102:15f::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:12:55 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 10:12:55 +0000
Message-ID: <14d52e16-abbe-46ed-9b84-b1c6342eaea7@arm.com>
Date: Fri, 4 Dec 2026 11:12:54 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH v2 0/2] net: make default address settings available with
 lwIP
To: James Hilliard <james.hilliard1@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Simon Glass <sjg@chromium.org>, Quentin Schulz <quentin.schulz@cherry.de>,
 nd@arm.com
References: <20261128-submit-lwip-net-env-defaults-v1-v2-0-261261830f2c@gmail.com>
Content-Language: en-US
In-Reply-To: <20261128-submit-lwip-net-env-defaults-v1-v2-0-261261830f2c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM8P191CA0024.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:21a::29) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|PAXPR08MB6653:EE_|MA3PEPF00000403:EE_|FRZPR08MB11047:EE_
X-MS-Office365-Filtering-Correlation-Id: fde8b380-c2b3-419c-e23e-08df51ef3d17
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021123027099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info-Original: rlUeCTDoS4T1E96OsCgoAjFPLkD08zwR4Ceq2Ln7WRPt7xiFgZa7aIBHTZRjS7nHnyXGtQ/nds5EQZrqhP1bh0boewT7cBks8QSZCqm2LSgjIxH9Q9vvqPAQJNVoHzLO+PEAhMgsPZuf5l/5zyUQ9++VCJlUKN5XcN3ry0DZFHcNZ2VGH1N+QRexAhkXuzZQtuT5NEnd/yiNUa+FjuCwT4MvXLtzQZ2Rsu+6btQ0pwEe+ZK4GptcO8xlzzpIkXmar38/oFVQ1dDXKcS1/4kfrYwPlyqcm7fECQJk8WfqFCBfSn8gpsTEiY3CEtYAFCoUn742PLmmpFnGvmMK/XXtoAp3kH1XxQJGlkRHxmgPxxp4fIOT4YpWA6DuouoQ/t5dRPCneD2iJuM9aobaraDMeDNyI+bB3NLWNFjlwIWaOVFwd7FaigCBV1c7oC+KGu2sC/WHKdewOxNGK1+wxLpOeHKYpHS0623T6evpk2/kLVIBUQ8ZwJ1lyboT57s6kROPjVnK14jhoXpubT5c/thKyeUo7mB3nQ0sEH9Id7G6ODQqCpwJUjJNy+X7aDwkfGoevgyYfwVi9ETQHQ+QBxKS5TEocrkfCm5tmgax2oNVHww=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:AM0PR08MB11733.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: XaOa8s7AW/wzEpjI7Z9/Co23ifvlIgbIuMy/nUUGz7GDjiov+x9/pzjObEV3Uv0aEeXb4dfrC8r7dCoVWITuKSLEsHsUbrWQgqHB0zaBSyT/joP/oGANf/X7GFaFKftBFPRIytnhh94GWJ6R4dq68FIiCRRpG/DtYsixg2MBeMmvJC4keGAYVJJMri4qbAJSHxIhWdCol3nmC18pyGXZI9R34vHuMpbzZo4OhKZt8HZfNW9v507A5nhehM7Z/kgMqVRjBSFUrGxKs8FdMTW/CfnTntNZePwR9eb3S11Z9UWI9gmHb8S40j7muw5FBJUxqzA5UY2cvP+J3lJTGHTs5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6653
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MA3PEPF00000403.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: f2ca5da6-d4f1-40df-30e6-08df51ef29b6
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|35042699022|36860700016|1800799024|14060799003|23010399003|82310400026|261026140227099003|10067099003|56012099006|11063799006|261009223027099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: KHa7b1P3tuzHc/rUjWZqyaLA5jGkACou8r0wIeNEFAhuMWX5u0HhW9VZfsx9+5fh9dbro0n04Gden72CSjeD9/TJTqJxgnlCuUBhdsUuThABqMvC3a7h2Sns/jHMGWcVv6URqE/eAeDC0K5mZTWjyAip+ZUhUyoD/URU4uFb0O1bz9QJvK0RCd0rLJYKcrhGoANqmu+ZaAi2W/k7iY07ehn3rnMHYOgkK4GWq5jrRBfctFM4y2jDAarMTBwtTg5Y05emr2JZ9WcQCk+t1rDWHkMbcDEqyos1e7KBN4gzZcDwNulq0kT4P1buScr3MfpnzwoooMXV1Q0KvfJAmgA98jv3m6QjfBHqiKaVURNd0/IRT8BrL9uJzyaJ65K+kma/QnWVAB57q5YnVPIUogmkV0esnKC9wvd8ng4acOcpclkfKsgD9qnBrlH2oG9Y1fnsnqoZ//zkM2ceIRpw9n5upDD9r49Nu9pKguL54zaGgduPxxuUCjD95YYnL0XnBRxrBsIPOsR0LhMGynQ589V8gN/LVqyJ6ZpHe1RNHFJhPyp8dK+XzwKbk93UsIeXfHsTDHYUIO39GmNz60OJamNV12Uje1jRc+Gm2B6LCozLs8AEdXHPyaG4+CUWqNEoNg2hUwIb89iLvcKAlLsol5W/8Q==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(35042699022)(36860700016)(1800799024)(14060799003)(23010399003)(82310400026)(261026140227099003)(10067099003)(56012099006)(11063799006)(261009223027099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(22082099003)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +P92cBkK+tCMWLvAfd3bYHwk34U7CCD3kqzZf0/4hWJJOdLv9TwNX7lncmfXpDeaaW1C1dHhZb9pl2QMoi0wWwwnJ2R6VDsf8dZ0/EbW9oUgTIzBGCGvCDX4iT54v7b3NIsErkjs8am7ZxV18MtKYwDSvEHj9I9Aq4o+R+pvkpvUMA8wnAkV9egMwq7Do7GvCRftTKxSa8r+rAFZp5aDdvsCZWfi0I31LQdDaKwtw15kVtBgjLvZFRwh0Zy17tGlY2Q5duikYwpzSo5EVlBhd63FBr4D9KUUcvhvpxH45j0ZWd1e/CqCllqnTUw7Itw99ZJS3RG/tkhmIHkli8KvmXxIfIaRIthsKTTNRUKqAmoDhlqgtVcc6sJ87YcNLsOL1x2//TI61fWbGsnSsB6sJUGTcN4USkPNK55QjMLLJLxIWqgaj2RfH8XuHnmeLDF2
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:13:27.2106 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fde8b380-c2b3-419c-e23e-08df51ef3d17
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MA3PEPF00000403.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRZPR08MB11047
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Expose the existing default address and root path settings to both
> network stacks. Correct the Kconfig descriptions separately.
>
> ---
> Changes in v2:
> - Separate the Kconfig description corrections from the dependency change.
> - Link to v1: https://patch.msgid.link/20261123-submit-lwip-net-env-defaults-v1-v1-1-db2e3436c5c3@gmail.com
>
> ---
> James Hilliard (2):
>       net: correct the default address Kconfig descriptions
>       net: make default address settings available with lwIP
>
>  net/Kconfig | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> ---
> base-commit: d778970a189b977c14f93961d7009f404d895b5b
> base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-net.git for-next
> change-id: 20261123-submit-lwip-net-env-defaults-v1-330a6588a9ea
>
> Best regards,
> --  
> James Hilliard <james.hilliard1@gmail.com>

Applied to u-boot-net branch for-main [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-main

[1/2] net: correct the default address Kconfig descriptions
      commit: 6910d21211776cf5f18755bcd35453b35f584553

[2/2] net: make default address settings available with lwIP
      commit: 8fa1c95d5942033d324a627ce60f45759ca2d460

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
