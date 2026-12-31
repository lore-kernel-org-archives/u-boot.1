Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08CE606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 09:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mDV2BwPv;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=r5IO8aI2;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=r5IO8aI2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E855402F4;
	Thu, 31 Dec 2026 09:40:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5D-6i6aVdbyH; Thu, 31 Dec 2026 09:40:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C13494034A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798710030;
	b=HLZq9qD9ZClu6XftJosyAcMibh3V8DLOpLKWM/gtHW2Cp5K2EQyCqTEEISKTA9TLId0i
	 wzUuSKfww22E4VvTbG81cx6da4QIgrq1sESIMdEejVFH/JkB4llkJgHUtsQKOCrl6QOq/
	 4djT1AYhbZoCkimW0EuAcrggHuhhGH2ihCvlvNQz1Z/1CiBIvTRhi01PCvKbvBDdgUqZi
	 gkbmgdSyKLTA8CtbrMVg9xZGtFp8Df1uvASxP9IZX+5/VccOQAtiERuysar4ZaiMPVADm
	 nPqEvY52gN+xpcWpL7/NFykDe939NemrZlxQeo+optZZzuhxFEUg5s4B7Bxqe1TDQnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710030;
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
	bh=QKAK0Rxg1Vl/LdeRbY06stnWl4OuHcvHh8unYxnihKw=;
	b=AAIVmmcd8oWZSl67mw8RVk/l9MBSm+7MpksNCXwMjtK5qfejQDzKDNxjSSGvngdYl/GL
	 PrN8+G2U4m4d0nu+NID3kawm9CMkqp46WQbQsddgVr6BwbOtyl4sbgwyp07IjbaFdoJup
	 MhwuaixoIkjUXWPtXCSWQT+ckdfiE6auImrzaEOa63Xgv2dlj/UUoRiZOAmZ8ul/FFo37
	 tUo9+MLoNpfBo5YrXss27ZozHmJYg8EXdYHo5lP3L+VSMLlgRXuujzAVOL/7A2yJWRo4O
	 wqGoOdK3z6TnApN8m5/bSqbhT1DSGFdG2kbGo78sjTG/9MX2Bga6gWk/S5Muuh8QCOw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798710030;
	bh=QKAK0Rxg1Vl/LdeRbY06stnWl4OuHcvHh8unYxnihKw=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mDV2BwPvKEIURv3Yg4qYWucFjRanoIVDHVPECU8LHeQAtGVACa65i73zo9ODTxxUs
	 5cBtRIWJ/IHslknpdPQdo6xoIhk0GvzdlccyB0LZPMlbcHdKK8dUV5gFTaJEpHnBI6
	 1pNDz4peVDHmF2Do23fJfWqdAvCU9c/kA9Q08bS4B7LuEDAcKvUnm3EBK5LNI+9CGJ
	 HVke8kfWVYBhExREUhZo3f2iC9hxWPpuppQOvUMuDlE5S4o/kccwQRRZWTOiMOrJfF
	 6BkXKSwRs0ZiTIeuHUTCQwhQ6VhCEHNru4ckn21PB9Eqa0njnBc59zvQ/htPbIqs4M
	 FrWqBXxx3oZ9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C13494034A;
	Thu, 31 Dec 2026 09:40:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 046703D9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:40:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EA0DC400BE
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:40:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ji-439IlNGHO for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 09:40:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org F058F40042
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=r5IO8aI2; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=r5IO8aI2
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F058F40042
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QKAK0Rxg1Vl/LdeRbY06stnWl4OuHcvHh8unYxnihKw=;
 b=r5IO8aI2mRzuY2voz8FmHwaxjhULrH4iXFJFpnDXnLQrtWxWAeIznwgGr/Qe6NF/UnNTBLBwHRSdPSziUxrTA7qkQupjRe0Ept2Gi+NpDY1Rpx6ax0fR/MpUW0b73zTk2+FR7YZ520ANr1uzzUeW9J/mzphdJUY3uwArBTRjVwA=
Received: from GVZP280CA0057.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:271::11)
 by MMZPR08MB506501.eurprd08.prod.outlook.com (2603:10a6:190:3e::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 09:40:21 +0000
Received: from WA1PEPF00009B37.eurprd05.prod.outlook.com
 (2603:10a6:150:271:cafe::50) by GVZP280CA0057.outlook.office365.com
 (2603:10a6:150:271::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 09:40:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 WA1PEPF00009B37.mail.protection.outlook.com (10.167.242.36) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9
 via Frontend Transport; Thu, 31 Dec 2026 09:40:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QKAK0Rxg1Vl/LdeRbY06stnWl4OuHcvHh8unYxnihKw=;
 b=r5IO8aI2mRzuY2voz8FmHwaxjhULrH4iXFJFpnDXnLQrtWxWAeIznwgGr/Qe6NF/UnNTBLBwHRSdPSziUxrTA7qkQupjRe0Ept2Gi+NpDY1Rpx6ax0fR/MpUW0b73zTk2+FR7YZ520ANr1uzzUeW9J/mzphdJUY3uwArBTRjVwA=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by WA4PR08MB661891.eurprd08.prod.outlook.com with
 HTTP via P2P; Thu, 31 Dec 2026 09:39:44 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.011; Thu, 31 Dec 2026
 09:39:43 +0000
Message-ID: <7d3e155d-aed5-4a00-b5c9-fec3e8ae3c7d@arm.com>
Date: Thu, 31 Dec 2026 10:39:42 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH 3/3] net: nfs: Introduce NFSv3 over TCP with LwIP
To: Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: u-boot@lists.u-boot-project.org,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>,
 nd@arm.com
References: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
 <20261121170127.942522-3-marek.vasut+renesas@mailbox.org>
Content-Language: en-US
In-Reply-To: <20261121170127.942522-3-marek.vasut+renesas@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0424.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18b::15) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|WA4PR08MB661891:EE_|WA1PEPF00009B37:EE_|MMZPR08MB506501:EE_
client-request-id: 2d3d454e-e140-4e86-8708-28edb14b8dc0
request-id: 31fc8959-7a34-4b80-2abf-08df6722001b
X-MS-Office365-Filtering-Correlation-Id: 78192efd-3bf3-4e3d-602b-08df6722161f
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|22082099003|18002099003|10067099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|6133799003|4143699003|11063799006|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info-Original: Pe2iB41QCdLv3R6ilIUrnfBCJD2nEFfFiFJFz+YboR+F0B0/AGP/PwE/jZbMhbB4EWSrBfs2RTk2spNJ7K2FVG1ASOJN5eP6q4xZryvlWyFLp65pGYIRKysSHPiHIGw/4c4BfOtvkzfXbp4eIegW1cTQNLWTEb0P19PRcUdsASy8XKl/UYy7RuC07iyR8X3KBst7PIVGwKOU4yAMrhDUI+pEmO3QRWQ5g6MfY75r5/WJsfNyNLroRD3UVDCpNrpen/Q06KMfpLdZ2OQKNrIIn0k8Tw/n32FBXPql46J5Jg1S9bVF8arbx2BVKKlNB83OyJhl3w2la9+HR8CljhXVAX9B1i3EgefB4RCtxO2Sa3t0dl4JtGEE+VaBm9pmjzHxrG7uAvRPuiHiYACO+FjTaoLQG9aLl9L1dPFjGPBKgqB7u7ZXOlJ9bGMixooVkel951aLub+sBGp1VeSmpEeAKvxtXE1t/3J3DNBqBR4yGjg+S/xESWRMhrfiGITzzXIgpVbgoQ7HaCCiyQDzSGa8QgO9AcybCkzxZSuD6EUlqioxEks4+t8Eg6UuDTh3Al2X8PMEvm0PgpihOO4OYnNi6dP9MAiMGRNMxi+l1zk+POn9jZF9c6RdYoil1bxgmEPyvf1IbpAPzR4ISyyo9Vep0eoFD5v3VI57GqZRG0tXjA4=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(6133799003)(4143699003)(11063799006)(5023799004)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: dJxXZ4Db8g47o5XZvGnoIFRKzHIiWH3tD+dTTbjttIKg2Cq7NFzFHIMyjlEc9vKH9NSuykEi6Zq2xFnvw0f6WvHQEc3x7KHEWdtCGgacROeBowyzwK+AbNbtfoFO3fzTKT/iaQTAuubS1i71SfQvbwQOsy7IlrZQluNDivZa9t5YHTcZ8JYv8pkuL70Ew92LobZjMeh2ussSlTOXsPWrv5QEx7I4VJc1NTFZiWUuPakDkCJTW79lx9eKDcCPZg8MJzvvSWCakfw0ckffFh/xsZ1ESHQKYL1sj49oCBjDfhRxPwR7z3guj+HzK9JYfkxZLP4A5H0qxy9xKu3p/0enMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR08MB661891
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: WA1PEPF00009B37.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 31fc8959-7a34-4b80-2abf-08df6722001b
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|261223233116899003|1800799024|35042699022|82310400026|36860700016|14060799003|5023799004|11063799006|56012099006|4143699003|6133799003|3023799007|18002099003|22082099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: CaR8j/NIjSfGl+p8snuqY3io2YgNtGA56GOwWHXUJQfDaNmsnmaMdlSV+XLdJVKDugepCd+GLt8hDiDZFeaQauJIIEJXju5/5STbGyPAfq/wMb36o4tb+6NLZPXmXq1FJyjlaXKv87L50gHN7L8QuBtbB8xX2zHhHpAZGeKEi7Fb3oLAvL4irgCnHC5bGESPVqtIZG1kX3lXVQ/hXEvdmg8fnOabr/qNFeyuOc/pp+iKbN2LNAAoQExF/dpKvFid2vH4U3CmhIk7ZZgJSqWHvPVzlK8C9Fhwg0+5EoJR/pyGHs2F7qUNfQeiXYZVTONw+3IKrNWjaaKCLHqESKUaqsYmvw14hvBJKRHTqWfgg+3+KP4uX1WVFRDInN9wLjkaUoFjTX1FgwGa7tMI6sETzGgZjpR2lxffOY2Htx5L9li9G88EcNE0Als5+jAPjBr2EKKY0TAakM1PA7HJx/P9xQZIzRFk23U64nx/sqA/Kpi8lYMtoX3NV+LNaovnLPMtb32a4Xf9JPk44rFOclckTrit91vRXnPqkxlV4PdC7KDCAObI91NnebLXr4XjR1E8w7tGfexnom0+xpskRYLnTSwp+I29InnLms9ArlhnuD7eFkdzNiDSW/8C4xaOVaTNOKK56A9+5l6bNMuLm6+lAAATSnCn50klU+uq/JPH2MilmJYlpBVqkOgGwmHiL6w5nP28N1c68PoHFXDxf9xYUg==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(261223233116899003)(1800799024)(35042699022)(82310400026)(36860700016)(14060799003)(5023799004)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: sp1SkvmKneSDiWllxMiKGXFDggcwXeyW53QMCSPNZyxuwk04XHzvNM7tD8kothGYeJIOfM+DJKnd3/hs3VlQXy6HP51MiAP9YXanhm94wvZrrztFlgSplUIU5qp+Ev853GoLRBRL8BdkFd5j1I0wmLI852+YagR4wC5gVmLW7pcqwEF1gwg541v4d62OgmOkJfA/1OvIxOBm/3oRTzxwh7mtRHq9wArQBBgB5FGLOgBrJr1pWlMW7jZSBEIxoA3us8Q5N+rFmHpPjyrUx05tRGF6EmUToOmfPCu01SY/4SsHM8GLscF94iRk2UJWAO2K+hE9DA2cM1jz1Wx0CG7hD1R25T5L1ReIrFp7OjhqJpS8ry0yvMau3vLRPoBMvFOE+CoTgqyjvQNa5zVF4U6PFTTmHLcIbdBmW+v7ygDPAM612M3rbLI9GFROYzRdm5Sy
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 09:40:20.5745 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 78192efd-3bf3-4e3d-602b-08df6722161f
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF00009B37.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR08MB506501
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

On Sat, 21 Nov 2026 at 18:01, Marek Vasut wrote:
> +	ret = altcp_write(cctx->pcb, cctx->pb->payload, cctx->pb->len,
> +			  TCP_WRITE_FLAG_COPY);
> +	tcp_output(cctx->pcb);

cctx->pcb is an altcp_pcb, not a tcp_pcb. Passing it to tcp_output()
is incorrect. The other tcp_output() calls and tcp_ack_now() below have
the same problem.

> +static err_t nfs_tcp_recv(void *arg, struct altcp_pcb *pcb,
> +			   struct pbuf *p, err_t err)
> +{
> +	struct rpc_frag_t rpc_pkt_frag;
> +	int plen, ret;
> +
> +	if (!p)
> +		goto exit;
> +
> +	if (p->tot_len > sizeof(rpc_pkt_frag))
> +		goto exit;
> +
> +	plen = pbuf_copy_partial(p, &rpc_pkt_frag,
> +				 sizeof(rpc_pkt_frag), 0);
> +
> +	ret = nfs_pkt_recv_nosend((unsigned char *)&rpc_pkt_frag.pkt,
> +				    plen);

TCP receive callbacks do not preserve record boundaries. This needs
per-connection buffering and parsing.

> +static void nfs_tcp_deinit(struct nfs_conn_ctx *cctx)
> +{
> +	err_t ret;
> +
> +	if (!cctx->connected)
> +		return;

The connected flag does not represent ownership of the PCB or queued pbuf.
This causes leaks during initialization and asynchronous connection setup
and leaves stale state when the peer closes the connection or lwIP
reports a fatal error.

WHat is missing I think:
- Make nfs_tcp_deinit() test and release cctx->pb and cctx->pcb
  independently of cctx->connected and clear each pointer after release
- In rpc_req_tcp(), free the local pb when altcp_connect() returns an
  error
- In nfs_tcp_recv(), handle p == NULL by closing the pcb and clearing
  cctx->pcb and cctx->connected
- In nfs_tcp_init(), register an altcp_err() callback for each
  connection. Since lwIP has already freed the PCB when this callback is
  invoked, it should only clear cctx->pcb and cctx->connected and release
  cctx->pb; it must not close or abort the PCB.
- If an altcp_new() call in nfs_tcp_init() fails, icall nfs_tcp_deinit()
  on any connections allocated by the preceding calls.

> -	data[6] = htonl(17);	/* IP_UDP */
> +	data[6] = htonl((env_get_yesno("nfsservertcp") == 1) ? 6 : 17);

nfs-common.c is also used by the legacy stack. With nfsservertcp=1 it
would request a TCP service port but still send NFS over UDP.
Please introduce nfs_get_protocol() like so:

In net/nfs.c:

int nfs_get_protocol(void)
{
	return IPPROTO_UDP;
}

In net/lwip/nfs.c:

int nfs_get_protocol(void)
{
	return sess_ctx.transport_tcp ? IPPROTO_TCP : IPPROTO_UDP;
}

Then do:

data[6] = htonl(nfs_get_protocol());

Thanks,
-- 
Jerome
