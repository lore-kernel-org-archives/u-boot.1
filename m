Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27AA606A68A
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 05:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UjgHjDYH;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=C6RiUDbd;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=J4OViJIl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 857C640402;
	Mon, 28 Dec 2026 05:28:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3EV_QlHrcAVy; Mon, 28 Dec 2026 05:28:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CCD414040B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798435711;
	b=KdSZ00lRhsugRpJ38q1gU0BGZS6dCj1CSKc7JiPe8BQ5Y2u5g0ajQePNf29bHVsjk2xM
	 N6EHe6xPmAvkwg5tWOFqpFplB6twSQIaxEDWokzFUm8foAmuyeY/YmBDFCxdXaBUtxPmH
	 XQFT5jLexgsGhQSX34ueIIQewy+pDN3bx7YQESfLx4GYm4USNA1Ul3Fs10WYvPd6cF4v5
	 5wJvE4NUWP/f7+jh8tCxjSKoRUmGmmZxbMEpuIhVSO5S82FfrgPIxY1alEy53O+LmtSig
	 ss4rkLXS9FY197Vz0K6NvVRflZrDEKs7KIFVYltV/uUdXQgOYs5/MgPdFQRA/MdtODA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798435711;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=m4qBTfzTecyZiscjJogke2JY2KCvyqbuYv7TbiRtwp4=;
	b=mwybwoCAKROjXsh1BUvPOb7OOpoAtxGWaS4RGL7hCBAF48wcOOJ9p77vS00SqUNjPaYw
	 ASujrZanVEU5AoDC099l92lXVMx2cmWBHjShP9qelNYZ+/D2TH472vcEvCyO10h3uu7s2
	 nN8A1sVezTBUe96ocCdRZFlwu8Wgfew0YYn+8zZBdpXzoc1dZLr99N0O6MMlRKpUDteaU
	 ck6ohx6xe18KcHtjqRj+gOdChG2koM+TlS/uk3MksJkwMchDq+VmC+ZeALVfkNgLoLQTz
	 2NcYp+PdlZbEkAovO4TS4MDq6P44VxifGPfA+6Eg+mcYu5MCSYf3O/SfrcSGwjrvHyA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798435710;
	bh=m4qBTfzTecyZiscjJogke2JY2KCvyqbuYv7TbiRtwp4=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UjgHjDYHKErrRsKk9QdOifU6AijbneOulU7Bhqr1fpdU5KOaP5+SlsMuRbP2IcA8L
	 BTo2g3v7jVjH/ef3zK1NHS2hkGcKC1AEf0vNq5jM+RXf4pB4ktrz13unwmpIlX39t/
	 K2mGUBMB7TVviFAS2ESo6Hoks+BclB1gTqIL1H/janCfU4UUciF4allGrEIKS3eW1j
	 J+q8XWNkem9c1UVoHErXzhN5gpjKIqV7nVJ1UGF76QkIzXs0wlgu1dnJdXLdXWN3xi
	 J3XfwRsHPG5DrRKhqDCckthQ5WEYIcNkQ51yJqhdPy+gdaSzVrRxlzQz6BwuFZmddd
	 xs/j6ymoNhilw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CCD414040B;
	Mon, 28 Dec 2026 05:28:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2876F3F9
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 05:28:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1A362400A9
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 05:28:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 32kc8fIaIIy8 for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 05:28:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 53ADD40060
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=s-vadapalli@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=C6RiUDbd; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=J4OViJIl
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 53ADD40060
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 05:28:26 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS3oFlI3601158;
 Sun, 27 Dec 2026 23:28:24 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=m4qBTfzTecyZiscjJogke2JY2KCvyqbuYv7TbiRtw
 p4=; b=C6RiUDbdXMdpPX7AwZKQujwsr1QEHZk8KmvsDdO0TouSQNjRfkMGHoQt7
 FxwDy2hO6Su7ORUnSiFLo5BUbMlF+wmTfHaSLMFhcOw7NsI3b4zYSoY1s7McZBEJ
 rEPIlqXtJQzKExt/xjFMrqDUeIo4umUPD6c88Yk3kKV0przhq8nSrBndum0A1OqK
 WXY7sZsbi0Fb3JBoO2SMBBCwdi3C3eVEs85NRpg5gf7C4hJTnNl9j0StPHUGr4ac
 yq85W8YpolArg3A+tIKtwMzF8YHDkdtf0k23A4pXnXI17sUDm2uJZO64lhvkn3VT
 1fm9cnAbXxrUqYcLzUJKUjC/JRcLg==
Received: from ph0pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11011014.outbound.protection.outlook.com [40.107.208.14])
 by m0384305.ppops.net (PPS) with ESMTPS id 4ju0dsb0q4-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Sun, 27 Dec 2026 23:28:24 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m4qBTfzTecyZiscjJogke2JY2KCvyqbuYv7TbiRtwp4=;
 b=J4OViJIl/xCvfP62Aq7/qVeYgljWCQIuW/ynM+8GC0IIBFHwFpMV+7IH/VDakqL9ysmbN9XlVbd0Cc217ckvpgxEdggkz3NeudAhbnU2wL220CW8JUZ8yO5r8/tMKUt/0d9g7nB2ZzmtDtpH6ImGtEFCxtqhBa6E37uOZnVpNec=
Received: from DS7PR03CA0132.namprd03.prod.outlook.com (2603:10b6:5:3b4::17)
 by IA0PR10MB7327.namprd10.prod.outlook.com (2603:10b6:208:40e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 05:28:22 +0000
Received: from CY6PEPF00000047.namprd03.prod.outlook.com
 (2603:10b6:5:3b4:cafe::78) by DS7PR03CA0132.outlook.office365.com
 (2603:10b6:5:3b4::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 05:28:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CY6PEPF00000047.mail.protection.outlook.com (10.167.247.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 05:28:20 +0000
Received: from DFLE205.ent.ti.com (10.64.6.63) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 27 Dec
 2026 23:27:47 -0600
Received: from DFLE203.ent.ti.com (10.64.6.61) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 27 Dec
 2026 23:27:47 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sun, 27 Dec 2026 23:27:47 -0600
Received: from [10.249.128.25] ([10.249.128.25])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BS5Rikr2277556;
 Sun, 27 Dec 2026 23:27:45 -0600
Message-ID: <67c1eed0-2013-4d55-bb4b-8fb05f39464b@ti.com>
Date: Mon, 28 Dec 2026 10:57:43 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] pci_endpoint: pci_cdns_ti_ep: Enable PCIe Endpoint
 mode in AM68 SoC
To: Aksh Garg <a-garg7@ti.com>, <trini@konsulko.com>
CC: <m-chawdhry@ti.com>, <neil.armstrong@linaro.org>,
 <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>
References: <20261222124755.2395174-1-a-garg7@ti.com>
 <20261222124755.2395174-2-a-garg7@ti.com>
Content-Language: en-US
From: Siddharth Vadapalli <s-vadapalli@ti.com>
In-Reply-To: <20261222124755.2395174-2-a-garg7@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY6PEPF00000047:EE_|IA0PR10MB7327:EE_
X-MS-Office365-Filtering-Correlation-Id: eb7f42fd-27bd-4f06-0a32-08df64a362d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|261223233116899003|82310400026|1800799024|22082099003|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: oYzL8Z7Yvfuaas6m0HjHE2mWHEGeCBYagJfI9EVH6uaQRvJfKnZbZjJKyyinIY0S26/WCPPOaQCBcgyNrGvKalWvkdV8R8RfwVRQfPdeDR+3esFR9fNHP0PFS43q5j1K4IgtULfcV0udBpdcvQB+Z1ENznEW2q811fPQICdXSTMSZkBWiJwuDPYSKv5sBkBHMN2Pt8rrI8x/+yGkjyTESUmdmBKwMcJ7XqvjEEzJEgtSycQ1IMhOqS/JDBrgc6g7VY3vLKz8ikTTl8TFQGh+poZzq/F3BWSDUQn5cfqfwCOZsWMkAWsEwWiPLP4SL/q29WbO7t7RTFAMVe80/2mJE+V/44bipCLOnbkxOo8Cu5ZNpKdaN3CHC7JguxS2tYY46O+qeTDzxG9sh5OXucofyM5+dAmNP5/0rQTjw8fGdygxrxgWjSqodhRLzXG63VdpvEu8OtxFx2DU20rtTqLzCncelxRcI9NvnY0yMtq9Uz+d4e95eMbD/MW1OW8fbrFKMkplV2C3L6juf86fGQJ3Qq9YQI4S9GjJREbN4TvC7rMkmpSL6Y7GxHU/5f9W4ysG6sQry/h2f2efmul9yfUp0Q/ZHPvuLow69rpDjLxjzbZFn55LlzNp9VEaYr6MhReDcUxJuh1Z7qkEybnATve3Y4etxFdxuSAq3yxeVAOR64QJWgQoND9jM8LbFXJE38yfUf2v/gsPIS11koHTGG2e8A==
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(261223233116899003)(82310400026)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uy+e0SYRMeWS/gDvJ5PIUMHOEpEX483uDDiDikH0X5SyDEr3inM1IKFYrUg4lBNc/iASCKm5kLZVwktecfAvUhpmwTQJ2YrE4tq7SlCGHKs3FkoEp9BPkzdaGlbxDF6RcCg0V2dZPP+SHhjot4IMjILX7s6HGvEODdOBiGTvuYU2PVEk1DQ0sTu6xwrWuz69dU0rvf69vQQOG5p4d7s3tVh9zaD20zFIDiahjzYZJqEqPWW4NQiCZU6kQBKd27RMLDWaUSHJzN6RNoXUY2rxilQ2I4E9sc5rTPVQDOF95+cFikJ8+7sxDicwA1haGbIUxOOCfhs23kCwviSsVR0J6TR444k8KEnxLKtZp7lm3t5t60cVuQYEVv6UCibHCxvo4X1K6DamgkW605gXv/N/sHtE89h0xH6DfrwEdbSwGCPNV3hGlpNldQt4CUI9du7K
X-Exchange-RoutingPolicyChecked: BXeNrkzFkSUqoGdZCzTH+xPhSkEi3qqqtNvtrAANFAImoTZJ+x0Q42lFRKEtfq2MjAOHVQB+vPJvPAgRYs6ZPuM8AXTVL4ISDA/GhXz0OGUZVAg5JXW3LtKhmkKOBsLixmn4qEYnXOZkug7iPxM87CqRACjKVaVYZ0nYRhnEdFY9JUrdJcJnvmGrL8Fufo+uP7bZ0toIuZdVI3XieZgOgoacb2Bl/0Lc8/swzggS2H/I2I8B/MQq+oV1nCFnEJ4RG+V4pA3F7LZ2zRNmoQojfwbTTKv1pvqzXipfNPP1EHTVdpej7W50xi2giZweC5tVzACVSrgrgfcXh5WsSQMfWw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 05:28:20.9868 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eb7f42fd-27bd-4f06-0a32-08df64a362d9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CY6PEPF00000047.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR10MB7327
X-Proofpoint-ORIG-GUID: jmU-g3ibP8RNO7AeIWNKdSPKlmi0_D6B
X-Proofpoint-GUID: jmU-g3ibP8RNO7AeIWNKdSPKlmi0_D6B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX+Mqd8fGOkCSR
 /jT2LFC8b6ND7gvUbMXEzP8DKOGyrV8pa+PhbWIhxaLIpSzsbzQgrE2O3yDlOhykwaBTMrDcpQf
 yiONnf6cmjQbnii4+jzFJxXH6hOu838=
X-Authority-Analysis: v=2.4 cv=JcEpPkKV c=1 sm=1 tr=0 ts=6b31f378 cx=c_pps
 a=RGFq7D/WLd/IouGP2/vkQQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=Wt3nGHW5_BYKtk1791MA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX5xi2CgLSMJHX
 nNv3AaHBkLiGqdK/UDZxpGKRGSxWUdjCg8bQJelIMVGi1k6TNtOvYj+l+qe2yywk+f99PVx18V1
 VRAEHeQETrSmFmwMH/hiM5pXkrNTauwWaERJANy2xllR1shnf76f5MRJeLZ9ONXNnoqPdBB4/28
 txQjX+XU/wUNubM3LLZS6aGu7MGz2AH4XnhwnyYFJkIo5DSMMvQkE61drvs8yDNmpyQOnEkx4tZ
 VDuFY7Arw65osbScQmvDtT+TyROyAzK7sTpYvccqtD4oMya7LJiSI7T6da1IdHUmbwR/QsopHuA
 Bxxi2QgkVa7cPJv2QfB6G4fNfaeHdo3z6FvQ+ezpX9MyPLySzdemIaDkjZv0NmfVFFd774hJ1++
 Kwcit9/L25g7vnzv70OjkK3QFR3XWf+hkkbEtNxfkiFobXa7BswGHhmlMRbvQPnKhLodGskvLDT
 ZFjWeO4RvzvWdJt7kDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280020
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

On 22/12/26 6:17 PM, Aksh Garg wrote:
> TI's AM68 SoC has single instance of PCIe Controller namely PCIe1, which
> is Cadence PCIe Controller. Add support to configure PCIe1 in Endpoint
> mode of operation.
>
> Signed-off-by: Aksh Garg <a-garg7@ti.com>

Reviewed-by: Siddharth Vadapalli <s-vadapalli@ti.com>

Regards,
Siddharth.

> ---
>   drivers/pci_endpoint/pcie_cdns_ti_ep.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
>
> diff --git a/drivers/pci_endpoint/pcie_cdns_ti_ep.c b/drivers/pci_endpoint/pcie_cdns_ti_ep.c
> index 021bd73a3835..b4973b9145e5 100644
> --- a/drivers/pci_endpoint/pcie_cdns_ti_ep.c
> +++ b/drivers/pci_endpoint/pcie_cdns_ti_ep.c
> @@ -402,6 +402,10 @@ static const struct pcie_cdns_ti_ep_data j784s4_pcie_ep_data = {
>   	.max_lanes = 4,
>   };
>   
> +static const struct pcie_cdns_ti_ep_data j721e_pcie_ep_data = {
> +	.max_lanes = 2,
> +};
> +
>   static const struct udevice_id pcie_cdns_ti_ep_ids[] = {
>   	{
>   		.compatible = "ti,am64-pcie-ep",
> @@ -411,6 +415,10 @@ static const struct udevice_id pcie_cdns_ti_ep_ids[] = {
>   		.compatible = "ti,j784s4-pcie-ep",
>   		.data = (ulong)&j784s4_pcie_ep_data,
>   	},
> +	{
> +		.compatible = "ti,j721e-pcie-ep",
> +		.data = (ulong)&j721e_pcie_ep_data,
> +	},
>   	{},
>   };
>   
