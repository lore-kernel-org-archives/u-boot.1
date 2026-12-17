Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D803E606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 15:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Py+a7vr7;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=cHlfoZjt;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=cHlfoZjt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AC0A3810B5;
	Thu, 17 Dec 2026 15:26:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZyEPTa99nPHG; Thu, 17 Dec 2026 15:26:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C585080FAB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797521196;
	b=mfkbcXTr1VThx1pwbbEzATSZ67dHnvBv1WQv+/SSDY7IClbooDa8VkY/b2VW1i8trAOt
	 jX9k8rPp36foc28CJtHtNdz4RQRQM/eieOOnYAXcSX17RhVXmOVB8OExgvlpetcZZulLR
	 GK8o9MS8r2W3vruAwkIDDS3FoSG77uIjh69WGDG2SLw5qbFpfT4osn9nybduvt8Gy6BST
	 LV9VA7bx9prQ5PzSpCYOepvrYGIDaRs04ZklMsb+FhfaOJjPB1cpyy3iGfabTpo+SGEBj
	 rCy5qVKKgiDw8poOWNDF7lHtkZ2KRLTDaLvAVGiZIiIodjs8v7htsXFd6jtBc5TAfwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797521196;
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
	bh=L+qVL1X7E6NPQewl3KZ5poJ6+1l5r3VcULLuvWbG1hY=;
	b=sC7iNKvI2tgYKHeStDPC9NfMBaHqIhbUJcQ6ny0SH308bTQ1ENg8SlopLEJrv130b/sk
	 nblVuZRY4KMNUKQQeefoFM73Fd1V9Tn5Ybz2RXeei3aNkdfDg9z5WSG4dodJpV3uZCbq0
	 Y/3UTjCHWWhYQJkZRZv7iNgXH+g/nsK8jWnj1wnN3Ciw2XWKRfaIJo+V+DPhwL6RGeRQV
	 73A6tnJ1+W3ycqyr/43I/1P89At+9fJExF03V6O8z52uHsQcvx935zno9O+HjlNppccde
	 vPorCeMh2CrvkYdRRh5bgv4ae1toyKj64xV0sdZIlJG6CKtO4OjrgkEb7v+i8qTXr2w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797521195;
	bh=L+qVL1X7E6NPQewl3KZ5poJ6+1l5r3VcULLuvWbG1hY=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Py+a7vr7C0Ob9xtHJ06PgROmemaN8MwFde5b/x4Ssv4EOwR8oibABcadRTJsHlIMV
	 ar0e8VJcKzdvN0+jld6WA4zKZlA3a06PKpNoPbGW8nxchLKBWTZ3quvWgUgeO/n8b2
	 1sGU40qTkEjkazSV7S3ohjyVtfHWJ2kGGjNzR8YyVJBXQhFG2kWSDum122910z5V6B
	 i/qfh8DOsRCojtWjLxh+vq/G6wVrPKY4Cr+wYSplyRV/Ysu0Nw9RVcPNndsYkQG89Z
	 EGtbMAjCBzJk3yCj4YbT/YMsJurgC4ImteW06zM71KrlwuywP6wCUgQCC8lYwB7DUW
	 Ib3W/TVSRArAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C585080FAB;
	Thu, 17 Dec 2026 15:26:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F870D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 85DEA41140
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wp7gCvVpjBpN for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 15:26:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E505241127
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=cHlfoZjt; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=cHlfoZjt
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E505241127
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L+qVL1X7E6NPQewl3KZ5poJ6+1l5r3VcULLuvWbG1hY=;
 b=cHlfoZjtxiG/q4K4Rnt5GretEr+avUCrCiV1ELV3kFOt/33PXZHkr/IWugr+OaOD3QQ/UwJ1oakFwk+Qul6p+5Ni0lpOZE9qkuyo8XGkqW0zUrhgYcXkc/1Hv/FRUWZAh8w1jJ3FCWdxWXic/0EvN1SSZZIBYD8jCeZnH7XjP1Y=
Received: from DU6P191CA0016.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:540::10)
 by AS1PR08MB7564.eurprd08.prod.outlook.com (2603:10a6:20b:473::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 15:26:23 +0000
Received: from DB3PEPF0000885A.eurprd02.prod.outlook.com
 (2603:10a6:10:540:cafe::27) by DU6P191CA0016.outlook.office365.com
 (2603:10a6:10:540::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 15:26:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB3PEPF0000885A.mail.protection.outlook.com (10.167.242.5) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Thu, 17 Dec 2026 15:26:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L+qVL1X7E6NPQewl3KZ5poJ6+1l5r3VcULLuvWbG1hY=;
 b=cHlfoZjtxiG/q4K4Rnt5GretEr+avUCrCiV1ELV3kFOt/33PXZHkr/IWugr+OaOD3QQ/UwJ1oakFwk+Qul6p+5Ni0lpOZE9qkuyo8XGkqW0zUrhgYcXkc/1Hv/FRUWZAh8w1jJ3FCWdxWXic/0EvN1SSZZIBYD8jCeZnH7XjP1Y=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by DB9PR08MB9804.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 15:25:40 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 15:25:40 +0000
Message-ID: <f50fb90c-266a-4b11-807b-d5508e5838a7@arm.com>
Date: Thu, 17 Dec 2026 16:25:40 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH 0/4] net: ftmac100: fix TX and RX descriptor handling
To: Randolph Lin <randolph@andestech.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Peng Fan <peng.fan@nxp.com>, Victor Cheng-Yen Yang
 <cyyang772@andestech.com>, Randolph Lin <randolph.sklin@gmail.com>,
 nd@arm.com
References: <20261203101828.1770357-1-randolph@andestech.com>
Content-Language: en-US
In-Reply-To: <20261203101828.1770357-1-randolph@andestech.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA1P190CA0009.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:102:4d1::14) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|DB9PR08MB9804:EE_|DB3PEPF0000885A:EE_|AS1PR08MB7564:EE_
client-request-id: c94c2e81-8c64-455a-a5dd-a1e19257b57f
request-id: b45da7ca-2931-4c21-945a-08df5c52025e
X-MS-Office365-Filtering-Correlation-Id: f1d28f21-d5af-4cb6-631d-08df5c521ab9
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|261022105027099003|10067099003|261102123227099003|261021121427099003|261026121527099003|261028144727099003|261021123027099003|261009223027099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info-Original: iC46oj64AMILYxZxVMm/Qt/EpwxOPpvCkRaxtBxDWhJgGyTwPQKoXplSctmrRwYKheRQ8tZ3dHD0mEfNoaM64YQsED+XfqM9Vnt1pKowTplKHlZDFzMLCeXoPeklL/HwH1ACQX9qZKX5PYgaehFqj9yHbb5O+wJACyIBcp6XOHl4QvYJK5HKEcWr6ZVItbp1/SguO4dQ0/oc2NsKNJOHrMm9n0ddopUIlazGh3jhBp3bqd+T+alO4WDXSPSjBdRilW4FL4nWHeBI9jv5NIQ5WyM5O9P3BCoNLllEIxJjhvfr57HvGYGIpA32yl+5DKvnJzpfyijX/gnBpFUBCBbGyGVo6zllV3C8S8MgrLl8tgbVeDKYVTzjuRAiAXkXECzjZYpd/WYZjdnN45ZHjW4uqcvGheLbwwZ1X0Qa3m1pE2lmJCnJmvqP45nKDLN0LpQneEf+55niz0ThMk6wSmFwuQy5Ge2hdxcEJ7sm5z7DI7ZX+LTZCVOPXIUIGp1IeoH4QuJknZeMQvi8zQ8m343hacy1sx/9w2uFbn0USGbCQFHCcbsdmwC/enx9NOU4fgd3ZGs4OJP9BZPEhUa8U0Tu2fwE2qj9ANyaBUmr5VfX6bG3ik1yx562ID1TqIzHhZj+
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(261022105027099003)(10067099003)(261102123227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261021123027099003)(261009223027099003)(261026140227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: B8c7jw9C1ZPb2PS+VFuCwrj2YfnrzYi91STjaVO+NN+JwumPXR8VpiEPj/2CrcpK+n+QeYreVCIZ3Wpzd86HPLiHRR86wgZVmmVtvEinScTufKDrDpAjHwmPv0ZSUTBfdER/MJUW+BQZYw5Ujmtpr7x29Ld4ZhGnReUsvIvMN41CK6XGL1ISniVTUl1FgQjZ1e0PmZbtwQ4Is5ObFgC2V4/9sUgoUJR6KQgwjt8mgbkZjhE3bMbA92eJc5mXrryC2z0eNKwoAYk9hT47+71n2PT05Q9Qa5sS2hs8XwFsRSjRhE0KY7LORShrKZX3xEi92/ISUiykwRkqm4YR1w0SqQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB9804
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB3PEPF0000885A.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: b45da7ca-2931-4c21-945a-08df5c52025e
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|35042699022|1800799024|23010399003|36860700016|82310400026|376014|14060799003|18002099003|22082099003|261026121527099003|10067099003|261022105027099003|261021123027099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: YCS6ZmeXzkM5SitOFz9QQsB5BnvxaR81VQ8C6383RELXW+211D76rDzfMVZM8GpB9WokLMGnF3tVSSeW6JoAI6bI+0PHYpMXDkccaZ5APoRuvKEen4142nfDTpIfs5QE9MDsWROEJ/DpcsAMhNZ8k6nklx6QCgbNyH05ElgZVxhpkL+xbddhzO8fnwss1a1HLMwlLMx3zRNlerEtjwNrlPnlYsZlF2U5XfCguXrGGgXdT0GV66iSOv60IrFi6msVNlY+9VE8HjLdI98WSMQdnFJcOBkHcCcHEpOnFxK0jfPEqaujd9v8U+URjDvRhH4Bbr7EL/2sl7U1pXZ3lwXUhk9QmLGkCDCB/4HyJAjEQk2KO02OdJ2QOYLSaq8603inQowgoq7hyc+jE1l18gz3LllP0X8aO62HYeHjVEWA+EOCd2Rx2XyuNzaFN/z4MWXC2pJkDcwgfMjpypbRLfjUpgCKWixtYDRp2GDNDUhCoeA1fwLCZImdH5Ycgo7bTstAQLjMKC80s+Ds/BPqx1Z/wEi3ppVD908hA1415hU9kHNicfQnEDOLar3DzG5ZVBt/aZH+nIWYOhTu7IM8bhcDLIcqBdNfKlDQBX9cpqdtQXFfUVOpLaaaEiKF2jFjpUhSde9gi7PG3eGZfkeiPO3FQrL+Rq8Ucq3l3j0vpCNkxrs=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(35042699022)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(14060799003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261022105027099003)(261021123027099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: E+k+Gib7zIgYWvBiQDguovW9ey6rREkpQtIF5qYpzs7DRNDR/LXdhOobQ/3xwc78RGVeBB8sunYVg9iO6ml3qTX+RoccNhIExPSY23aDSbmLtHKu1cPkKzX8h3fHQJdvHUkSlGMkczoBkqfXlQGyJC4+bdo6vs9CaM63I19JxLYT7xgD84q9boRouVo5VG5lHlr2t+okKw1nt6fGj016rAbSMzjYmu8q+jSX2uJ0Rcq7J5eva3JVJrPn0MhIZZuTNeRwp/Jef6fI6Hk2+gNaKDBWi2Zoywk/AA1a7sjVyqEXsfQAoy91wLozDSwhLi+zkYOWv8E2x5bUVBDqkcbNMTtI1CtgoxRHpVDuhf/uNX2JvhQxptWiPllBX0n0uTg8wK7KG8EjJKXGonlLwrTkM3K6QIQrc+C6pbah6MxwiQFiwyHTV6hoHKdaFIWTxxdn
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:26:21.4358 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f1d28f21-d5af-4cb6-631d-08df5c521ab9
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF0000885A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR08MB7564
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> This series fixes four bugs in the ftmac100 driver, which the Andes
> AE350 boards use.
>
> Patch 1: send() returned -ETIMEDOUT when the frame was sent and 0 when
> it was not.
>
> Patch 2: the driver used a TX ring of one descriptor. The MAC reads the
> next descriptor before it writes back the status of the current frame,
> so every frame went out twice. Use a ring of two descriptors.
>
> Patch 3: a received frame with an error bit was never given back to the
> MAC, so RX stopped until the next network command reset the MAC. Give
> such a descriptor back at once.
>
> Patch 4: an RX buffer was given back to the MAC with no barrier after
> the CPU read it, or wrote to it for an ARP or ping reply. The RISC-V
> memory model allows the owner bit to become visible first, but this
> has not been seen on hardware.
>
> Patches 1-3 were tested on the AE350 platform with the Andes downstream
> tree: ping and a 20 MiB TFTP transfer work. On mainline all four
> patches are build-tested with ae350_rv64_defconfig.
>
> Randolph Lin (1):
>   net: ftmac100: finish with an RX buffer before giving it back
>
> Victor Cheng-Yen Yang (3):
>   net: ftmac100: return 0 from send() on success
>   net: ftmac100: stop sending each TX frame twice
>   net: ftmac100: give back RX descriptors that have errors
>
>  drivers/net/ftmac100.c | 43 ++++++++++++++++++++++++++++++++++--------
>  1 file changed, 35 insertions(+), 8 deletions(-)

Applied to u-boot-net branch for-main [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-main

[1/4] net: ftmac100: return 0 from send() on success
      commit: 13e14954d28cfa398d43cb2ac974f8bf7ffd886e

[2/4] net: ftmac100: stop sending each TX frame twice
      commit: 2f9e45b353224b94ff2b211f9b22c5f745a79f3c

[3/4] net: ftmac100: give back RX descriptors that have errors
      commit: 72ff4ae27f98b600b0a7bbd8c2a952fa220b447b

[4/4] net: ftmac100: finish with an RX buffer before giving it back
      commit: 17f338e33ee64761f2910ae9063d7a864918fe0f

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
