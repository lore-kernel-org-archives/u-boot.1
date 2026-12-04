Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E7F606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 08:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0mPdXUM1;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=eaKuPIlx;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=eaKuPIlx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7FA2640DB0;
	Fri,  4 Dec 2026 08:23:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LjS4m2M7CPHz; Fri,  4 Dec 2026 08:23:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C2D2340DB1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796372585;
	b=Gj6LPkerkx0R22SBEyTn40Msyp9IhLq5u09qcEOzOSylaxGF1y6hN4LnS2t4JuRoKsAk
	 lzbvzAXsWX/bRlxUIKQAzIIxp0VprnhLMW4+7eV2KqoHOo952NHk+X+nkVpoVJzbAqa6o
	 E4NUS9HEG+J7er9eXIPOo4oIvRLher2suajRZQHx+YtP1+KHrWl7EKQPsjRFZ6i2jbzXy
	 4qEw0OkIu/KyslngmOPlPyJ5Thy9iTW6DufpdmSAuvGTJgL2dg0HzezxpdlEAkuRcc4Gb
	 5pEUlrk1XCxV3gAjzY2vJ3y95YAgaGpoygVmaK7QZezAW6AQD3iamNeHgGNTu4DG3Dg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796372585;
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
	bh=1+FYQKGeaSnWn6ZflbBvPPsP0SB+Pvwu5aooEllkHAs=;
	b=P6tDnL6t8+qxQ7Ajgt+1YpOupbKdVCb/s/bagOv0ihe8v/XcaPd6xcnWaoG8I86vkPPX
	 uJhg4OPm+btQfJ1FjWHYejGLxS8WGqyAnGRGwEKYpojGk7ngjFCbYaset1wSBgz6P36Gr
	 OpglmxWQcygWn/6fRk91DcbUQZgRvqsSFRbgZF6EbM8pEpnbXev3ZRV1s7vxKo7sHbCKw
	 i9SuEqzugnGchpFXevkQ2s1KnEbDtsGDU6pAg2Avzx3lhaO/zRFaApj6nzWxeMeQH3wBJ
	 T66aOR645xB7tUJfQg7UIelnvQ419p3r8DxwqT+u+mzkIhbndFynG1+Me7ij24abLQw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796372585;
	bh=1+FYQKGeaSnWn6ZflbBvPPsP0SB+Pvwu5aooEllkHAs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0mPdXUM1HsXYPimnZdGcxY2fhFkIpRfZFxEza+jg3jL4BILxFs6xfPP8BI3TgcTgj
	 IhV3+z2qAZfd6cmKVm8/TbL8OH8WY3DyLvUtyLKXfSHnreSMUnciL1gp0AaBG/0y6C
	 VwVMRCuOEhNkarDgyrwdgd6DqYvosx02otzFB+PershHPcSemrUAlsLmXb278Fw66k
	 5rXwpmGdlpd+YvIUb0BGK423L6unSHnLQMI7aApnosA68iiAVP3KVgrxbAfah571E5
	 1FG/GeSM4xirY5YbY7zHwCQiomX89bpztHfrczcULt8i5PqL4NE7Se+YFX3MiiFz1/
	 Gb04UGcLMMIwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C2D2340DB1;
	Fri,  4 Dec 2026 08:23:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F3F50E0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:23:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D9C5383E6E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:23:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U_zNjZa3aJ6E for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 08:23:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 87BB180698
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=eaKuPIlx; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=eaKuPIlx
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 87BB180698
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1+FYQKGeaSnWn6ZflbBvPPsP0SB+Pvwu5aooEllkHAs=;
 b=eaKuPIlxkHzkXDfGLBniy8KuQEtID8jWiEeEbRuAIWQ3c82eS9P2wMch9LgaAKbE3yJ+NmYEpZZwtQ5UazMr7hUIMTWuGofOpHvFFd2XgB+KdcgDx4Yhbpani4zBefwXjazHkizxKyoxbm0Ho4n9yldV+T1fCptuSBnkamAyqh4=
Received: from AM6PR04CA0064.eurprd04.prod.outlook.com (2603:10a6:20b:f0::18)
 by VI3PR08MB432197.eurprd08.prod.outlook.com (2603:10a6:800:37b::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 08:22:54 +0000
Received: from CPH1EPF0000052F.eurprd05.prod.outlook.com
 (2603:10a6:20b:f0:cafe::83) by AM6PR04CA0064.outlook.office365.com
 (2603:10a6:20b:f0::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 08:22:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF0000052F.mail.protection.outlook.com (10.167.241.170) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 08:22:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1+FYQKGeaSnWn6ZflbBvPPsP0SB+Pvwu5aooEllkHAs=;
 b=eaKuPIlxkHzkXDfGLBniy8KuQEtID8jWiEeEbRuAIWQ3c82eS9P2wMch9LgaAKbE3yJ+NmYEpZZwtQ5UazMr7hUIMTWuGofOpHvFFd2XgB+KdcgDx4Yhbpani4zBefwXjazHkizxKyoxbm0Ho4n9yldV+T1fCptuSBnkamAyqh4=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by VI0PR08MB11135.eurprd08.prod.outlook.com
 (2603:10a6:800:252::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 08:22:20 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 08:22:20 +0000
Message-ID: <4ec6f378-5400-4f70-9327-332f27c62862@arm.com>
Date: Fri, 4 Dec 2026 09:22:19 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] net: dns: check the A record length before copying the
 address
To: Prasanth R <ragaprasanth@gmail.com>
Cc: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 "trini@konsulko.com" <trini@konsulko.com>, nd <nd@arm.com>
References: <20261202070046.3548590-1-ragaprasanth@gmail.com>
 <757359d1-d9c6-4f41-a124-45802b17e648@arm.com>
 <CAG7eodEfAWAbZj0rW4-DTxV+W96JUFqJf+8vJF+VpMnUYCA5KQ@mail.gmail.com>
Content-Language: en-US
From: Jerome Forissier <jerome.forissier@arm.com>
In-Reply-To: <CAG7eodEfAWAbZj0rW4-DTxV+W96JUFqJf+8vJF+VpMnUYCA5KQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS8P189CA0030.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:31f::35) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|VI0PR08MB11135:EE_|CPH1EPF0000052F:EE_|VI3PR08MB432197:EE_
X-MS-Office365-Filtering-Correlation-Id: 38384cb2-1c02-41a3-aa17-08df51dfcaf3
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|56012099006|10067099003|261022105027099003|261028144727099003|261026140227099003|11063799006|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info-Original: D5QNkHhvnCtBxsarzEdFiSuNA9CftcYXhbtFlrgTSa5wG/wog214xuaZlY1ZTZ9l/5b5b4FkC215vAfZM0xboKJXO8yaADXFT967UAPMkcLqr648sD5ccWpppVl3GJ9NnQptzPAFGnuCq6MtMhsvI73/aiQRbfa0RGOIOm9pglqYtCM9YMQlZUUfUeaCP+m2WOFijFoZKSAQfgJfKgvUvgfEwtP586a8DI60XrSD8Jr0XHaIOu9TQ83gwgxV8Khnij2wl7wLpFR+rbTF5AulCLJotrqcByj7UVTacAxZfGXTEwAerVyEZyNaYUiRNuuF1d4WMyNT5L7aiSn5x2l1QuK15QmrImW5SpiKMgwDs0Tpi1y9t4pwkvrjsKLX1PxfKw3c/uFYWjc7kVEIVxtzAPkNkrGfvw58cCerggzzZRHpufNF/Pn1YKtFKkcJxza6ueej460E9a5hjqm0iW0kWLrV5c7pQCctXNpBNdiwCGSJY2xl8GR4H6Tr5yta3k8G2DPQU5Ic8uspT4jY/CzmiQEEfpsnVmvyGlbdmGnQLfp+T3gl1Zhzlf2czFVwsUtZUw0m7R+u849cGyPDNSLd99PWcnhGXMwRjLbZS3ls02XToZFRAfTXswn+b5Hsb/RUdAxtf5LbYciZncJCNBWtjYzHxpvAxnkRZQ3MtFJJpGE=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:AM0PR08MB11733.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(11063799006)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: iPg93KOTIP5qv4uaNNstJJkix91HYYawNKgrW2ab4NPt6QMb4Va32NRX9Za21vAjwroDN2JfuX/1Ss7ZxjsmIH12hR7H52NZ1+2YkMr9NhABAGbg9z6weTXWIsz84+KeL5rLUJLMDa9p/ImjDn3BFRq+k3/e5W2Ziqn6s3waLAbhShDbir9RqtYcXbaBjNUNY9938j4xhZsqWIiBtd/WnFE4ANAS7RafZjiJgHAikf1rkb/H70PjO+77O13G6nJX0DMTktaJN4zcoXHmFsoI0f5jNq2LumqR7SUAyNY34sixf37voP6SOhkVCsATi73cPNmYwtKIT9bEZ0FjKCCrmQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR08MB11135
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: CPH1EPF0000052F.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: df946224-c678-4ce8-cf2b-08df51dfb732
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|14060799003|35042699022|82310400026|36860700016|23010399003|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: IRjwynAAt9vIXV/tXSQIdQcTL//ZlAbQchBCxkEVc1G4WXgpwfSFDTFVBYS0+l7iTCbza58OmtPTvBDmbuZmDO8uhwrm496jLXPrnEg3w9WmRglERSKijJO2u9ZrySbQcgZE7h3/rEARLeteM8d63dnHk5pjvG0jifl2n0/k3+hq/njj4fxzzBPHIyuib4aBuDCm2NTlPvi1FQ8McBNaT8FbpE7xvs+luJEcyVIfAWntDAc/6lxQPyEFOgOpw2XATerLlzUOcqLe2Ran6wntmkj4qTIdvF07jt7OUlDgeScING+AGHlImoZm/McM/3X62wi6pcggm+VWSY7eDk5iczixzfQozq4eWsyrRbvrd1iQpUX9305W5jWQdzL6gPHngW7SO74714AsMKaO5x/yIHS0eatjzSvevYXya2bDVHnH+WmPgLXbl489Hwn9z54jv1gzQatvODIUUdZzgFh7MEypgQsfsDVdprkL6rLH8HjncgPSZUbst/9pnZb0Wz/ZNRNE5Tjd1dzmWLRSj1f7N9purVzW1ADzSf6cwYXqaBJauh8rNa3SLIVT7fBazgKDuoJ/8fa5dmSxCvFsqWRLfkYqi/puXXWvOoNuK2doqIW6t+VrWux+aRDKl30tkSGFpAP+4yKGhTnwUkdjBmEIFIJUoTx7g2sItedsW5nO5wHJSBlJpMtFSta7HPByT/t0
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(14060799003)(35042699022)(82310400026)(36860700016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jBnuaL2dN5pC9q0sJ9PNLmARYz/Fc21N46FjtDTOZRfiAka+HqQqcYiOyAvBiAQ0fmurBWi0JA9yey6zwVeLvDoekMPNlqy9Hv8x2I11FHDYG+N73RzkM/gS/9FvzONs3jB3Rcer2siuy/vROaIzUchjPIMbx15wL/6SLAxZa5TsdnP1f4AUam17s0TGrxDsSVFgJIpx+hWDR8wOtEokTNGFaHuEUYQkT9P3sGdgJmG9+rcWfsCQWaQtDZcHvaz0dm2lgoZhP8D2TQ8DjdNoZeewqT3ZxnQQnaXi5b0EqptuC5zlodZi3ClHX8ta3uh9DECMmiRRVMyrZiJIZvbHCVa5DEyxVbhH0LsXCMeamGd0szWkNP4yRNBVQ0+hiid+AL+L2qyTwfb+ya6QkxvSbacKWPyBGL6iwcbz7xb57PI3Gb0oJrcQNIPzpsU/gp5k
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:22:53.2957 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 38384cb2-1c02-41a3-aa17-08df51dfcaf3
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000052F.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI3PR08MB432197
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Prasanth,

On 04/12/2026 01:14, Prasanth R wrote:
> Hi Jerome,
> 
>> Which address would you like to use? The one in the Sob I suppose?
> 
> The Gmail one, please, for both author and Sob:
> Signed-off-by: Prasanth R <ragaprasanth@gmail.com>
> 
> If a v2 is easier for you, I'll send one.

Thanks for clarifying. No need for a v2.

-- 
Jerome

> 
> Thanks,
> Prasanth

