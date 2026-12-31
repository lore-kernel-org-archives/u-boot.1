Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C248606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 14:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hQYY807T;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=S9eSUa/X;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=S9eSUa/X
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 098D560651;
	Thu, 31 Dec 2026 14:21:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jb_fv-_Csteg; Thu, 31 Dec 2026 14:21:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 32543606FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798726898;
	b=Wzz1LHuzVKqNcfFzW4yO3daslpBjGZ+WRcVYwI6a4KfE1Iuw6i1GICCTm6bX5RJ45aF8
	 Udb8uYS4FQjwtfww+S5IBwd45FhEpt0opwjLQ9TPklNaWXworH/u3a7ErJCxLPIoTJyeG
	 ufrmi1kxL4pOsai9rOgo0Xhc5bGnJCsE0X+VfK5PjtFEs6q5U0qcOvrHYv7BZCcF5UJly
	 n4RVSDpbzDri/E3nIjFCNvvI8lo6LsMaq5VmQZvOW3QVxQjzpRUQ5SReeC81COhJFB1SP
	 uEq1FVZ1/UmBcepCPa9wtcWRvSFUJeXbp1PJZ6U5mTF8kBTPHlu2JNz/WOm+0rrVZgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798726898;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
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
	bh=b9eYBB+Qx3H6OkSMpVw/yXh5a1jdw8f+n7Gp/VnAXM0=;
	b=ip2YomxLL9kzO69RtHstbSqKNuzA1W/I+Cjy9woBnucGWr9jbOcBzaakE4uqvuNihU4w
	 xajBbvf/Y7E8yRbVFV461gKmdccqQCaAYQplj6mYb2gn3gvLD3X3rmetJUR9r6CX2BFVL
	 99x41Y62Lvinv2bN/i5HVVaUj48Ubiq8L5i2GTertEYNfyPC6ij4yw9nHIF6ZhCjoYJGa
	 oX3KB9xkLhXoBzwYHtB4oJqEfYB4ehQV8LUkTNcsk8Bc5VNNKRi5/alVO2lJyovUTSDvZ
	 E5GFFNDWqJLIrhYZkN/ZtUSyYryf6jvFTRU0pUUHiMg7kan9L7wRxNbS6ROYEKTWibQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798726898;
	bh=b9eYBB+Qx3H6OkSMpVw/yXh5a1jdw8f+n7Gp/VnAXM0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hQYY807T5U0E1AWzGvQuoBfpdkSL8VS+IcWUUL5vhHsQS2D+wNRleIA3dMhejnW9P
	 OiV4/fwks73fBGcIvX6T7upQoEEUld3KI6cxLn4w0QfOqyUbTuoV5IG2VfdS3GaswY
	 MAV6o4Vv68mTMHnwvLuKdGgLpBEKM2wCHkfCwtILSFx+C5mLe4Nk6+MKEyFwAq42Cy
	 /y+V5FS86y1pNL/wjM2c8lnK61010MDOb7bDp14wsZc6KLUbldUxhjIqj2YjSdXpt9
	 XlySkzri0jrAiKC2K+xLveRATQ9CDif5YW8E5kVHXLt9n0ggjlKqil7P2qxKa2cyiO
	 walOColKr1iyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 32543606FF;
	Thu, 31 Dec 2026 14:21:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 890B6E2E
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:21:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7AE83808AD
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:21:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id syEWNAPmnJSm for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 14:21:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 802AB807C5
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=S9eSUa/X; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=S9eSUa/X
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 802AB807C5
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b9eYBB+Qx3H6OkSMpVw/yXh5a1jdw8f+n7Gp/VnAXM0=;
 b=S9eSUa/XN9dOw23kTE6M0ClZk94M+dXPa3hcrFzyliwXd9Eh9Cyk1BSPl9IZ7ZU1qscS5S0RyJGdV+HEh3//gDESwlR4uvKmj2aVbMt3hJU+3KdSpi7qn/B/nqR+dje8mmixxKnrOmhEmTO7ASx83RZwEpWQALNy3GtYWtj/rwc=
Received: from AS4P189CA0063.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:659::13)
 by DB9PR08MB8316.eurprd08.prod.outlook.com (2603:10a6:10:3dc::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 14:21:27 +0000
Received: from AM2PEPF00070CF9.eurprd02.prod.outlook.com
 (2603:10a6:20b:659:cafe::14) by AS4P189CA0063.outlook.office365.com
 (2603:10a6:20b:659::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 14:21:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AM2PEPF00070CF9.mail.protection.outlook.com (10.167.242.11) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.804.2
 via Frontend Transport; Thu, 31 Dec 2026 14:21:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b9eYBB+Qx3H6OkSMpVw/yXh5a1jdw8f+n7Gp/VnAXM0=;
 b=S9eSUa/XN9dOw23kTE6M0ClZk94M+dXPa3hcrFzyliwXd9Eh9Cyk1BSPl9IZ7ZU1qscS5S0RyJGdV+HEh3//gDESwlR4uvKmj2aVbMt3hJU+3KdSpi7qn/B/nqR+dje8mmixxKnrOmhEmTO7ASx83RZwEpWQALNy3GtYWtj/rwc=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by VI0PR08MB10427.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 31 Dec 2026 14:20:53 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.011; Thu, 31 Dec 2026
 14:20:53 +0000
Message-ID: <93cd4edb-ce3a-4aa2-8a64-f24a78a7243d@arm.com>
Date: Thu, 31 Dec 2026 15:20:52 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] net: nfs: Introduce NFSv3 over TCP with LwIP
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: u-boot@lists.u-boot-project.org,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>,
 nd@arm.com
References: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
 <20261121170127.942522-3-marek.vasut+renesas@mailbox.org>
 <7d3e155d-aed5-4a00-b5c9-fec3e8ae3c7d@arm.com>
 <84ac148b-fc02-4351-9fde-35f4815aef97@mailbox.org>
Content-Language: en-US
From: Jerome Forissier <jerome.forissier@arm.com>
In-Reply-To: <84ac148b-fc02-4351-9fde-35f4815aef97@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PA7P264CA0062.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2de::17) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|VI0PR08MB10427:EE_|AM2PEPF00070CF9:EE_|DB9PR08MB8316:EE_
client-request-id: 0801d939-0ce6-4780-b9eb-524e4f96328e
request-id: 40542854-2c3e-440c-63ce-08df674946e5
X-MS-Office365-Filtering-Correlation-Id: 5daa696d-4a4f-41d8-4ebd-08df67495b47
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|1800799024|261223233116899003|366016|23010399003|18002099003|22082099003|10067099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|6133799003|5023799004|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info-Original: VvDbswNvz+RQ19OIXvHj9NtbfDgFyfyxfqh4Pk2MB0/GvlNCBDjRraBSFuL8LATAWLB0AMo9Vp8GKkndu3YC79E6p5BCBxOtj67LdyqGEZyZqJfBBAwRHjz9LTN9m4yWVUiA034ERTFyii/nP5pL/fp99tKe4ssbf/f4Nf5gRY/lnU5WUxIQ1pDwHf0MFmephp20mya8oaJNRJowMV85DTkZCUV7HqJLZhMYAeCOabzQoL9MuxWU+xqY+lId9QX826ZUOP2o94PXBI2PNPny2u3SQuS3lLNe3eobsbzCQ7Ry1AN9bfsqX9fcax4YUzYpWerIE4eUHt23psDoxT2iRbxZ5GvAEHYKOkBxwPaHHzp8amackQjYT7Xf3Av3LhCLIVsdZxbjvOzWnbt9g1f9DE5NtMvmQQLZw6YNoXhpS7wPNXxFicYNvs3mB0UhsdGkkzVnzVcNnaqLsgAOTzIkobXPnAlwF8EEJb2je6M6SRQRuDaVeReoCdlF8emi8MGsSrl8fKoNZ4U9dViDSQbx7PDVUiHDHGfIylTGybbqpG/76tNZzqiaOwBZuWht4KZMBipNbzmSGPHC25FEubJeWIOM3Cwb5JpYqGAO49xY+MxWNuEm/E+oVflIWYkYRDp5RXbYNL9D0pczjVw+xDL6la91ItywRXyGGC9Mkx5Pbjs=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(261223233116899003)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(6133799003)(5023799004)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: DXKLLy2UlaVqxct9ZZp0x8M5ycXfKe/HlzE+EEOTTfMkYcXFYDLYxmHUHemOdjTID6sG5Mia9GJgTqBiqmdqa/07si9HgL71BQjBrjnRD9bVq22ygCatPGYTAWKfaX4rGjzY7f7rLdvoKndcPzUldcX9i+pag2ZfnLpDbaS2pi3G+urDlzmjmKDKdGfmoS+1BwqFYrO10SMJaoqjZP9BR56ZT5hzsZbAFaa9lvbxewnyipEp/cQZ1SsHCm+DXmgeFey5u4GoZ6RssCHnYa1aIShnIuu9WAstL42cT/GnFo/DO/b7uad8qN6nNKN7LVxBnt9BWMnON0Mbxp6UXHTwDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR08MB10427
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AM2PEPF00070CF9.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 40542854-2c3e-440c-63ce-08df674946e5
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|14060799003|36860700016|261223233116899003|1800799024|23010399003|376014|35042699022|11063799006|5023799004|56012099006|4143699003|6133799003|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: QG/fuytBI5VBFozffUDRgrbuf2wcd1crzgmflZ70GQJbRTsKkYPuHCD0yFnqKg31X/j8mvK24Ec+ENxNjMAhLFQEwP68Hlp0aKPALiXtarI4oL/k+evP/It4fPPgj9fDcpYypCgPlpDw14+5RMKfThVlk4Lc9ravLjNarwE4I5SbYpeZ4BI2TJ8NmBz9O+Mvg0+fCdACk5UBlGoSsAKM4tGTUX7qz3jJjfHHTXBRbTWblZP9KgscMP8EB63/1XlRJodRSUDHNm1FJhTI9LSh2tX9A03rzfQBSKL7+4hWQQi2NCLEKSglmZgiMo9PdHeT9mOxTZm9K5gbuMuU5IUHjAEhtioKEj4azjQRRxZcM61RIpEANooHDgo78cQnNMG/JwFV3arlEC/q/sR1QsqWFOwTNdeHz7hHR0NsKzJI/sHG0YPnsVo7dXQ5k0Nz0SASiP+HYdvDCjHSg4nAv+hHcbkKGDBGiipJeR1IZOw++FR3LCv9ECK8JWNtJCiusEE5tMlQ9jC3VRPvqbY2plPn9c7Yaat4gKk/gVE/8jyv05P1kBEG6nAr/VJ8rUiuu1pGtM7kVUJaxZC50RF4Kniaq4agNVTIv/tJFXfuqL7N54DJ6RkO75xhTxpqthfPMMfCaXnSfwp6VSf5D/DmL7hcOGDzGQBhM4WMIqIgANbHnvyd4LdBppNSK7tW9N7bs7T3frnTWezZpbl2WxjXFJ8NYg==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(14060799003)(36860700016)(261223233116899003)(1800799024)(23010399003)(376014)(35042699022)(11063799006)(5023799004)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: McXLokF2B9nDyBcAi880hPWOMCjFBRc6QyD8lNd9xUcvfWYGPEfmCNwI+Y5J4ThQHZRb2Lk37o746OyyqpT3KYGJT+ZxhHsTnQs00xsEXcEMSfdCtj1A7zhwOVSh2D0OMV6IeJPAxzb5H75uCCosU8jr3gkhjemoe3KFHFUBClNuirBjlOFlwJKUJfrLW6KUSrKTw6KIR+I46F6lXb07uxOZpBTtgWAigVEFirg2IDkwG4X12z1GQP4xWq8L6y9vej4IBZ9P2V1ZH7ufRrmzHccjor7D7aaL+6h66RwhGaYNFsHNTLNs6Q2RdN9/t+f+kSPkfyLvnMYyA3RjQBQr8Xm087LWpAt1d5V3tctG6cnZillbzkvmXC2rCmAKWepT2+QMB7UxlnheIM9Z6CQUGsq7trTHHPQxWVFcwqHIxfAuE9W2XrnHJVq0CQ8IrpvC
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 14:21:27.0687 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5daa696d-4a4f-41d8-4ebd-08df67495b47
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF9.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB8316
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On 31/12/2026 15:01, Marek Vasut wrote:
>>> +static err_t nfs_tcp_recv(void *arg, struct altcp_pcb *pcb,
>>> +               struct pbuf *p, err_t err)
>>> +{
>>> +    struct rpc_frag_t rpc_pkt_frag;
>>> +    int plen, ret;
>>> +
>>> +    if (!p)
>>> +        goto exit;
>>> +
>>> +    if (p->tot_len > sizeof(rpc_pkt_frag))
>>> +        goto exit;
>>> +
>>> +    plen = pbuf_copy_partial(p, &rpc_pkt_frag,
>>> +                 sizeof(rpc_pkt_frag), 0);
>>> +
>>> +    ret = nfs_pkt_recv_nosend((unsigned char *)&rpc_pkt_frag.pkt,
>>> +                    plen);
>>
>> TCP receive callbacks do not preserve record boundaries. This needs
>> per-connection buffering and parsing.
> 
> This one I do not understand, can you please elaborate ?

TCP only provides an ordered byte stream. A call to the receive callback
does not necessarily correspond to one altcp_write() by the peer or to
one RPC reply.

For example, if the server sends one RPC record containing 1000 bytes,
lwIP may invoke the callback first with 300 bytes and then with 704 bytes
(the four additional bytes are the RPC record marker). The current code
would pass the first incomplete record to nfs_pkt_recv_nosend(), then
interpret the middle of the record received by the second callback as a
new record marker. Conversely, lwIP may deliver two complete RPC records
in a single callback.

This makes TCP noticeably more difficult to handle than UDP but that's
how it is ;)

Thanks,
-- 
Jerome
