Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E47606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 09:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NoVV/b9o;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ZuMwWiL0;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ZuMwWiL0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 87F3981FA4;
	Wed, 16 Dec 2026 09:24:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q2mZ-cRrhxqO; Wed, 16 Dec 2026 09:24:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B4FEE8205F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797413091;
	b=E87m+owqEerNTDDUfxQ2gP/tefWq5WoMJboZms6yhZG+RBiMvoGWBX2fhBA2JkNrA2Gc
	 uCmlGwLGHTyDSljhnLS3TiG6QJAsF9uYvErgy9HJDP1X8Ta6ecEVzBxAyO8KmANBRehlI
	 p3q3YigIzoUp9+WUZtngHgqKFohzDRhun7HYernO3MnKpbOOKhGC2HC6WKSMac3YOtHxR
	 ngBTZAf4JXsZmodXibyJfq7LS+TnTvVMk4cK3JFJSe7ZtdEuqpo9Oy5Re46NCbt0PxaC2
	 Lw6+5ePYHH8R9znSs9hJs5kkIn7DEWILF/A6iy9/giArptnLUP1XZRalfj+y2sEq1Zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797413091;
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
	bh=zolEdyJH3qdbqZjedVLuvFC0+voIUYeDpj4zaqVSsl4=;
	b=XZ5Xv+05fJEalP/LPKE0QtTljMXQkRn+SJZgU6HcmIVhHoH0MTYq/Set/cP/pgm4Dp/D
	 e2BQtjT48SZ6Zr6KhF++E7yGRrYARF/lkPzydwIyRB0vVAH2ARcY+0MiLajpBdOsgXCcm
	 x6zO/d54rhBUfSAYH6KoDff9GcaEYxN3hJ/I3g0r12j2Mqj3Oknf8YvbAoC3zIkvSaLjb
	 9qVLNRqb04TPePv9lIesYgKyau2Pajups5CUMJXOsn/WQ7A4U7HscGpfj4BBwfXKW5tva
	 uzcw+Ne9yRSL+SSmopF15FC3dfXlBhwfuIPJROupvLE1HdzeSKwtYqiVGEAsTEaMkgA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797413091;
	bh=zolEdyJH3qdbqZjedVLuvFC0+voIUYeDpj4zaqVSsl4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NoVV/b9oGloD9cBtmz3MMp+8VJIuOmA3XM31LuQwkh+6yNj7bpfWl79ShDeiFFbUa
	 Cj/VRJFtGmXo5RXBZnqZcu3eSNZIsc0eM6KZostTITlTGViCCcGanioQCREaa0sJER
	 Q0Ggt07+dNvjAfZxQKEkqXqsv4hflSRQDarD+9L7prkJHZCIEZKc76v61b2KA1WdCI
	 aAYUAyypguOAOrHvvpWqqdJEziqUwk8/rJ3m//CK9++QsKWh6g/E8KZlPx6R+SuiB7
	 2+2cz0qONKqMdGMMqmey/4RadlflvoRx1YUlJ/eDs2zt8ZwGTJSha9o81CmE7epnVu
	 PPrU3r76LizjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4FEE8205F;
	Wed, 16 Dec 2026 09:24:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1925B111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:24:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0955D40D7F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:24:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eO8yW5EbuOyy for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:24:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ED3EC40D88
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=ZuMwWiL0; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=ZuMwWiL0
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ED3EC40D88
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zolEdyJH3qdbqZjedVLuvFC0+voIUYeDpj4zaqVSsl4=;
 b=ZuMwWiL042WzH31A/baEzwiO/bpQlh+5WvLhySStQ4nlcf0YjSbrr90tU0pRMnFWG3eMZadAoGzJmri0LKjnYT2/ZkTQzJXEcKEE4uJHqqpTXHRp1c09nmTebxoG1ILxJwV72JdWipC9d3nojpeiIyoGh2MnpZF8SahS7hB1N9g=
Received: from DUZP191CA0003.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:4f9::22)
 by DU4PR08MB11835.eurprd08.prod.outlook.com (2603:10a6:10:641::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 09:24:37 +0000
Received: from DU2PEPF00028D00.eurprd03.prod.outlook.com
 (2603:10a6:10:4f9:cafe::21) by DUZP191CA0003.outlook.office365.com
 (2603:10a6:10:4f9::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 09:24:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028D00.mail.protection.outlook.com (10.167.242.184) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 09:24:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zolEdyJH3qdbqZjedVLuvFC0+voIUYeDpj4zaqVSsl4=;
 b=ZuMwWiL042WzH31A/baEzwiO/bpQlh+5WvLhySStQ4nlcf0YjSbrr90tU0pRMnFWG3eMZadAoGzJmri0LKjnYT2/ZkTQzJXEcKEE4uJHqqpTXHRp1c09nmTebxoG1ILxJwV72JdWipC9d3nojpeiIyoGh2MnpZF8SahS7hB1N9g=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by PAWPR08MB9808.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 09:23:59 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 09:23:59 +0000
Message-ID: <dc53cbc6-87a7-4f50-b321-149d03f438ac@arm.com>
Date: Wed, 16 Dec 2026 10:23:58 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] net: tftp: answer a repeated write request in
 tftpsrv
To: Randolph Lin <randolph@andestech.com>, Tom Rini <trini@konsulko.com>
Cc: Victor Cheng-Yen Yang <cyyang772@andestech.com>,
 u-boot@lists.u-boot-project.org, James Hilliard <james.hilliard1@gmail.com>,
 Sean Edmond <seanedmond@linux.microsoft.com>,
 Randolph Lin <randolph.sklin@gmail.com>, nd <nd@arm.com>
References: <20261203092328.1392773-1-randolph@andestech.com>
 <20261214074253.4115628-1-randolph@andestech.com>
 <20261214074253.4115628-3-randolph@andestech.com>
Content-Language: en-US
From: Jerome Forissier <jerome.forissier@arm.com>
In-Reply-To: <20261214074253.4115628-3-randolph@andestech.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0488.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1ab::7) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|PAWPR08MB9808:EE_|DU2PEPF00028D00:EE_|DU4PR08MB11835:EE_
client-request-id: c2c834e4-b1d7-4ef5-8f75-73419cc975b8
request-id: 8575e3cd-4351-4a07-6f29-08df5b565105
X-MS-Office365-Filtering-Correlation-Id: e61201c8-5f3d-4acd-6681-08df5b566721
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|261021123027099003|261022105027099003|10067099003|261102123227099003|261026121527099003|261021121427099003|261028144727099003|261026140227099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info-Original: ML+4HwUZ7Ecj5eh0itv+bI7JRA5FNVtjkjNf2pv5aThzfG1gYFuc/lH3rgUL/7k06yrQjElgznq6PWedgB3W6BaIxKvqFD/zThSpH0tHA0pXwTqOWVgQTDWZ+i1nDywnOS+gG3p7pwnsDIGKcWNxcEIevw4pWKw2zNMj4B4GaUvjfk7lkWvpBcDHaXLeLncRAXlOtFBtxGhGx/VOoYlFMKBX1XRKd4lU7SGmsYrmAITLNPsbM9vjhgMBUAGsyAbHskGSPUBNSIo9151eh/l5Ghw7HYGKp4J+ZJialA4na/dUxIDei7qjkQlR9HDfTkl15aX/U2KbHhuQ9z/sHIpIXPC06H609iWn1fL8X0xGz/ninH1p24dhrrK0Tib/L+BJcadwqucBJ9/R/491CeZkc2MGdX5kacbNj/ga0vm5m+c/aU5DjA9XXVJATUH1HyYWylRJmvrBTe2Jf5MxCXxScR67URTrdVpkLwPeVgwn/EoR2cBJh1a6gQz96zDSQuoClKDweafugnOqDzw3J8r+YnxJq6+Mq2KuOxF8dCxkT5QQxU3yzoDfzHtf3b261R4gDYS3G/sTR8w1DUj1lSQLx1d3KogHU15G85JhwQT+ItG3/JyJt8EU/8KT87DKSsSKCWZstDV6Mh4AZIAKHAjYMXWMeeDMcHpmJZdWj+bTL1E=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(261021123027099003)(261022105027099003)(10067099003)(261102123227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261026140227099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: AUlxA1t076gnBTBYCe8DdIGMIHiBYQVgz+0LhG/3s1MRQfItc08fRYO6gwPYwW65RhqW0KKbQQjuhin4nlcOp+OE/rH0Vew/UmGo7whN5fEwK4KMY9Nc9WdSuqID1O7HF3az0Mo9CKHt8e/Y1nhdzv0NYMb5CDMxBTtxhkoRfwNDXziADSLXnmeUPolMSL1wl7EW9199xWzKTgYvERcTXCX3DpF4AU89x6BUm/uoiYnGY9W4GH5R5nPdzCsdgRraCVTyJarrM8w71hXSpuO7+vABaBO2gNETpurOraFZ27dlwF9eofdYf2Wr9X+/EAF8v0yn/Lq6scOXIZ0xky55cQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR08MB9808
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DU2PEPF00028D00.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 8575e3cd-4351-4a07-6f29-08df5b565105
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|35042699022|14060799003|23010399003|82310400026|36860700016|376014|18002099003|22082099003|10067099003|261026121527099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: XRJdhibEuzU/JjO98S8RA4WH8/6TuW+UPkb5MiZEWjs4CdTMuwdCssO7ToeTRAsZHuRnShYQHvkKN2Xzx15rJqslxrTcwuIrOwCHRpgQIBFGT7hI1nNvA+CJo87p70mC/cFc9M712nPe4iKKL5TguCQ7QqvgaY9h4nvjVludyFp9txPBxvtGhEPXQclxfFbQiPxC8L64k2xhtVFuy6ZxBTDiYV/6wfASxHhgkKpFuzsfRZKu1RB3C2QTHHLl8dCAy3o+Pb/IRVQyzbktMqQXse3QfiHaXnUebhXhUSa+LL5JTwZBB/ptzt7ct6vmraKpp+PEVueIU5sh26mXizuwd3Za+huxibuHsedMqw95B/R6EOUJm2pyKVBxw5dko20N40JtCnOc1kGvvb+o7ClpfT21fihFkxyEBG+TpJjw2+kOz3DxW0hsI5BXEpaKNCl4E2zFAzTCmLmrHBzSg5RMFH2gR2DKoxzVa/gtYqs2UTiT3ceRvJ2XPgK5kuBcwOOwU578s1vue50f+7DsjGjFjt5WBHS7nSOI1Xuw2toH3pPFcIddomF7q6Pi59cwC0A6aN2+tUZeqArpPlLcqImf/UV/rhohbBSId0AXvNF1D8U9TKXP29p4yAmmu4YcOXkPtPL7LrepsyRDh3xgwP2rtauRN1VmuMdy2U2CHeLrArTV0O4RSt5VKaL+cXgcjaHjHT1zHsHeZIxImmkaZh5bsw==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(35042699022)(14060799003)(23010399003)(82310400026)(36860700016)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JMThz6doVTlgPDcbPc6V8aUr+zjfO2rTpdaEmMTbxnoL/WxTxotmIN0V5ZYoE8p2YS8Bs0RY8gOSUS8S1KmxIHp6kvm9eLpLKvufZw7SUUaGH2FvNUcGLM8HrQD9IUyH/re5izLIsBTfm33ZWEPYHA0+pclLmTyCxj+r5StgjOIlc6TNH3W8MerfX2jr4TWHK5nD+KxkMrF7+vw0sd7IokwYuX1IUAG9h/1WDwfkXbdNB4jkUejigQQo8JBUpR1XhWmhNDgBA97KShVGMk9yoQBmjz3BEtSFe7pjqMnGctjgrwGrVMMVo3MCFudQ06GCP5QPE84F5xTVnxVxACN40leV9Ftpj3rZfbiqQ4+qZ7YjLJejkEt5J3iBwxBsGbxLuQBkD0/dHKk6lFBN06eVMDaXznjngjRwUHQjiWNfDZHZlV+GaM/rIac+DHshNtsU
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:24:36.4374 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e61201c8-5f3d-4acd-6681-08df5b566721
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D00.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR08MB11835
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

Hi Randolph,

On 14/12/2026 08:42, Randolph Lin wrote:
> From: Victor Cheng-Yen Yang <cyyang772@andestech.com>
> 
> A client that did not get the answer to its write request sends the
> request again, to port 69. But tftpsrv takes a new port when the first
> request arrives and then drops every packet that is not sent to that
> port. So when the first answer was lost, the repeated request got no
> answer and the transfer failed.
> 
> While no data has arrived yet, accept a write request that the same
> client, from the same address and port, sends to port 69 again, and
> answer it from the port of the first answer, which the client can
> already be using. Every other packet to port 69 is still dropped: a
> request from another client, so that it cannot take over the transfer,
> and any other packet type, which the client must send to the new port.
> 
> The opcode is read ahead of the length check. For a packet too short
> to hold one, the read stays inside the receive buffer, and the length
> check drops the packet right after.
> 
> Fixes: e59e35620af0 ("TFTP: net/tftp.c: add server mode receive")
> Signed-off-by: Victor Cheng-Yen Yang <cyyang772@andestech.com>
> Signed-off-by: Randolph Lin <randolph@andestech.com>
> ---
> Changes in v2:
> - Accept only a write request on port 69 (Jerome)
> 
>  net/tftp.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/net/tftp.c b/net/tftp.c
> index db06d140215..3ae8dcc446d 100644
> --- a/net/tftp.c
> +++ b/net/tftp.c
> @@ -453,9 +453,11 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
>  	int i;
>  	u16 timeout_val_rcvd;
>  
> -	if (dest != tftp_our_port) {
> -			return;
> -	}
> +	if (dest != tftp_our_port &&
> +	    !(tftp_state == STATE_RECV_WRQ && dest == WELL_KNOWN_PORT &&
> +	      ntohs(*(__be16 *)pkt) == TFTP_WRQ &&
> +	      sip.s_addr == tftp_remote_ip.s_addr && src == tftp_remote_port))
> +		return;
>  	if (tftp_state != STATE_SEND_RRQ && src != tftp_remote_port &&
>  	    tftp_state != STATE_RECV_WRQ && tftp_state != STATE_SEND_WRQ)
>  		return;
> @@ -511,7 +513,8 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
>  		debug("Got WRQ\n");
>  		tftp_remote_ip = sip;
>  		tftp_remote_port = src;
> -		tftp_our_port = 1024 + (get_timer(0) % 3072);
> +		if (tftp_our_port == WELL_KNOWN_PORT)
> +			tftp_our_port = 1024 + (get_timer(0) % 3072);
>  		new_transfer();
>  		time_start = get_timer(0);
>  		tftp_send(); /* Send ACK(0) */

This patch still has a number of issues:
1. It does not fully bind the accepted transfer to the original client. The
filtering should distinguish the two phases of STATE_RECV_WRQ:
  - While listening on port 69, accept only a WRQ addressed to port 69.
  - After assigning a transfer port, bind the transfer to the saved client
    IP address and source port, accepting packets addressed to the transfer
    port plus retransmitted WRQs addressed to port 69.
For other states, retain the existing destination and source-port checks.
2. The opcode is read before checking len >= 2
3. A valid WRQ should reset and rearm the timeout handling.

Here is my suggestion. What do you think?

diff --git a/net/tftp.c b/net/tftp.c
index db06d14..fe1dc5b 100644
--- a/net/tftp.c
+++ b/net/tftp.c
@@ -453,13 +453,6 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
 	int i;
 	u16 timeout_val_rcvd;
 
-	if (dest != tftp_our_port) {
-			return;
-	}
-	if (tftp_state != STATE_SEND_RRQ && src != tftp_remote_port &&
-	    tftp_state != STATE_RECV_WRQ && tftp_state != STATE_SEND_WRQ)
-		return;
-
 	if (len < 2)
 		return;
 	len -= 2;
@@ -467,6 +460,26 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
 	s = (__be16 *)pkt;
 	proto = *s++;
 	pkt = (uchar *)s;
+	if (tftp_state == STATE_RECV_WRQ) {
+		if (tftp_our_port == WELL_KNOWN_PORT) {
+			if (dest != WELL_KNOWN_PORT || ntohs(proto) != TFTP_WRQ)
+				return;
+		} else {
+			if (sip.s_addr != tftp_remote_ip.s_addr ||
+			    src != tftp_remote_port)
+				return;
+			if (dest != tftp_our_port &&
+			    (dest != WELL_KNOWN_PORT || ntohs(proto) != TFTP_WRQ))
+				return;
+		}
+	} else {
+		if (dest != tftp_our_port)
+			return;
+		if (tftp_state != STATE_SEND_RRQ &&
+		    src != tftp_remote_port && tftp_state != STATE_SEND_WRQ)
+			return;
+	}
+
 	switch (ntohs(proto)) {
 	case TFTP_RRQ:
 		break;
@@ -511,7 +524,10 @@ static void tftp_handler(uchar *pkt, unsigned dest, struct in_addr sip,
 		debug("Got WRQ\n");
 		tftp_remote_ip = sip;
 		tftp_remote_port = src;
-		tftp_our_port = 1024 + (get_timer(0) % 3072);
+		if (tftp_our_port == WELL_KNOWN_PORT)
+			tftp_our_port = 1024 + (get_timer(0) % 3072);
+		timeout_count = 0;
+		net_set_timeout_handler(timeout_ms, tftp_timeout_handler);
 		new_transfer();
 		time_start = get_timer(0);
 		tftp_send(); /* Send ACK(0) */

Thanks,
-- 
Jerome


