Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0415E606A322
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 07:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GrTBo9c8;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=SBIEfKAa;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=d7x0xb6c
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9560240699;
	Mon,  7 Dec 2026 07:38:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tPXvc8A_lL9c; Mon,  7 Dec 2026 07:38:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 96F2640644
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796629131;
	b=DMBJwDk2ii4aIwfK9T5vF2gjwxdM2zRC6uR/o0uJ70vTkfTHFSo0IISME4rEbz3VIhiA
	 yA6bJgysmI5NZ7wTqjWzLCgsiz4DdU8xYJ54z0zq76iIC+fdb22e+gbd3VdIRdUUx3qW1
	 0qzILQGjEBHSoCh5gRC6x7xa3ZbXfhfEC3QheNgD8Log7uBe3Q56etWI8DsROwdZZUh6C
	 IpzOdRsWPxRKGdW48txwd9UyZraKxkQuTYDy1sttMgfclqOhA2XQohZSFw60W5uJXPB8X
	 iC3uMIceNEdXCzyWohUgRDz0rpplaD1TxjDeez0yBqU6zMiONOWG0hYfuG/cWZHpPvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796629131;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8hIlcqu0Ablv6SO5LJvmElx0X5uez//KCTDRgHp00eg=;
	b=nJPdO/aNL5mZnoijNX21u3Exf1qch/g8+FYEf3YFRiI0LS4DM5jGL06G3xzhfJnm/TKK
	 UvLPY4+ZKScNP3pqWn2+Pk+oNgyhQSi78opN4MAMO23Uib1fWHTQwGhXoLcIuZpqUI95a
	 pM6onvGQMYtQPeLcBJkNQw3mHk3smUf+MltQuewIV4H+2eIzuwxWaQtl4DhqoHkgMySKf
	 VTmJ4ebaPXpLQIrvH84G2oPpEFg48BhWMJhMQUxapgvrH5aPh72TfdAhcoOFoRfnid7nY
	 KBDuBm5bus1Qzukb1zuOeyIP12L2rcsiXw26qhJ14bI1kpz2k/Bv5Vj3tFcWlIbGVKg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796629131;
	bh=8hIlcqu0Ablv6SO5LJvmElx0X5uez//KCTDRgHp00eg=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GrTBo9c8pTfAGh/CELHwD8FJD7ufb0h5dUpAg+rH2DsRSp+bvwZ7x5fmQe22ePy7c
	 YGdAiZXphzIht672o3EAcnYp9LXR12UAKF+TWLaS6gg7ZAlVQYx+hQtgh14TF4DJV3
	 lw/EZ/FHTHe+T9D6OFmxgadGo1SNxJNrDouRnWWWQlywt/dIE493CyBnoRv77k8vrs
	 I9x9Np2/kXdEv0nK7dEt0WNZRIhapjuXZn4FDC9yK60WlwIo8u6FtH5weWDdto0R7K
	 y5X8kVe9mQS6Sy+9h/xFsU//+T2xVjNps2FlHrwuggWEWc0fQ8R6I0ytduZpFRrNZ9
	 O1LH8QZqrOLEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 96F2640644;
	Mon,  7 Dec 2026 07:38:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 294D125C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:38:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 11775606D6
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:38:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1ngKkk--wCLa for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 07:38:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 70575606AE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=u-kumar1@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=SBIEfKAa; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=d7x0xb6c
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 70575606AE
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:38:47 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B76jOlE2620505;
 Mon, 7 Dec 2026 01:38:46 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=8hIlcqu0Ablv6SO5LJvmElx0X5uez//KCTDRgHp00
 eg=; b=SBIEfKAaizmAmiozb0WXnFr6xbQFmN6CpX7XeaGmmNsxB9xKKRs8k0ZFm
 9OV714nSwTdS3M0Ndip5K+DGfc8XkPX6FRzCjylJKliefNv0r0ljJ4CtGt1LzkLv
 4BPFM1cfrrGn48BIfW/zRru6Kj9S8i1RbTTtTOUqwaPCRM/fFUsqMWM1u95UMoWB
 /4qtjXrn+AQMn+SL4SbnhdJ13+pBBCq9g+prelnErefxl+Iz4JLu1lI5jIZyA7/w
 ZZ1ABGjKWVadW+r/nwd0ffEI1a3WE6rT6nlcsDPaS7FLuS95EVKD/lxkz4j8mjKb
 tI2HHlz5NM/8iy2Tn84gp4dNobAvg==
Received: from sn4pr0501cu005.outbound.protection.outlook.com
 (mail-southcentralusazon11011009.outbound.protection.outlook.com
 [40.93.194.9])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jdnqxrss9-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 01:38:46 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8hIlcqu0Ablv6SO5LJvmElx0X5uez//KCTDRgHp00eg=;
 b=d7x0xb6cmjKFesR3Bh3T0q+n60yAaTKQtngESxSGQvHVKSTKPjMn1z/9/vcOXwCO9mSHM3bPqAK9ExeCPFALjdxswgIIEFabFS1JNdIOf+0oqq3+1FdZHmI1DTyGoMBtlEsLq9FsUOd9CVRpj88mMqKME7HMQiJjtNYlKHnuU+4=
Received: from BN9PR03CA0497.namprd03.prod.outlook.com (2603:10b6:408:130::22)
 by DS7PR10MB5152.namprd10.prod.outlook.com (2603:10b6:5:3a9::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 07:38:43 +0000
Received: from BN3PEPF00022BBB.namprd04.prod.outlook.com
 (2603:10b6:408:130:cafe::aa) by BN9PR03CA0497.outlook.office365.com
 (2603:10b6:408:130::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 07:38:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BN3PEPF00022BBB.mail.protection.outlook.com (10.167.248.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 07:38:40 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 01:37:57 -0600
Received: from DFLE200.ent.ti.com (10.64.6.58) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 01:37:57 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 01:37:57 -0600
Received: from [172.24.22.255] (lt5cg60819vj.dhcp.ti.com [172.24.22.255])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B77bt121687115;
 Mon, 7 Dec 2026 01:37:55 -0600
Message-ID: <55a96ba4-e6d5-4b89-95a0-82883378df94@ti.com>
Date: Mon, 7 Dec 2026 13:07:54 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] configs: j721e_evm_a72_defconfig: Enable config to
 auto-probe the Sierra PHY
To: "Garg, Aksh" <a-garg7@ti.com>, "trini@konsulko.com" <trini@konsulko.com>, 
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: "Vadapalli, Siddharth" <s-vadapalli@ti.com>, "Anwar, Md Danish"
 <danishanwar@ti.com>, <u-kumar1@ti.com>
References: <20261204105549.667127-1-a-garg7@ti.com>
 <20261204105549.667127-3-a-garg7@ti.com>
 <4f03f416-2420-4794-a16f-5dcffb8fa6d6@ti.com>
 <f4767951-c3d0-4e98-8f5f-04994c8a8de5@ti.com>
Content-Language: en-US
From: "Kumar, Udit" <u-kumar1@ti.com>
In-Reply-To: <f4767951-c3d0-4e98-8f5f-04994c8a8de5@ti.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBB:EE_|DS7PR10MB5152:EE_
X-MS-Office365-Filtering-Correlation-Id: 49758fa7-2af2-4b90-5cc6-08df54351d2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|36860700016|82310400026|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261026121527099003|10067099003|261009223027099003|4143699003|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: L82wjNWLnFv3ZILZf49s9o8kHSp5NluXj3FaN1xNEHOqosYJOC/PN5zmUI0Ezw7MZFI+AKwEjD4vA14WkJyhzGRss95J8KjJitHqkhPpJAW2nAP6rDrF42ylIWaHEVk8k9I1Bzs2qJuIwFfTsI3ue0xuXnD3299wM5VvL4TTuWfXbRBTyBGjAk1Cpa6xq7TyFlbV8iLo3ULQ9OrkuvRd069Depw9wrJliRwZg6n20lkDyTHwFyX5DiOkbkGHwC/uf6iSNqELuXEdBUfpADllZx8qzISAvJvYg6XoD59W7gb/iYh0lh7/lqxoaY5/QGkebu6BVreXkF8XoiU3yvfduObOk0qBOFUN4e8su6tN/u0AJSRh4CwYVBjcHqFsm/szDYk5+ef6nXa8L2nSTIfxTHhsmZBrH7w2tC7quokhm+ZyoM7qQeHY+dkHWhSm25zczAkoDU/fAm4lUocQlu/mXrjBVXqt1GhMWVI2aYaCVeahKvI8WReBsIUnTgKZ0Kcv0E6haOCR3XSbf0hP2qPAU5iS4+SMVhYBbEmxfXpwjzbwCAzGXsh23R5xDqNXjFq+YxUrasS/54b8jBRUfxPaoE9/2W30ouHJNIkGdJvXPf79SmeE5iNIiz6C9Pxyi8TLPUD6SKzYohgSGJVNqPnxvg==
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(36860700016)(82310400026)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261026121527099003)(10067099003)(261009223027099003)(4143699003)(6133799003)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jLpgVjn90nH5/6S77Q1+NEB4wWx5EWEApe+Q2+n523QARG62n+4BkBvZP/7KY/8LW483teqvYcNYvkw13LmXjLRvtKoPlfzourKWI1NPPmK8cFaWBa2DX2n2uOsvQ6y4ZDZmtp/hjGfwttlSkd1OresktqbRE65nMa9ZJU7KF0xJApK1Zw8xThzPHPpkSzC8OxGVwQ4weeQ6s8KgDmnSv9QBFjHH30iBTRE9+G72VQH46dt6Y/gXE34uEPMzV5KCK1ZSAh0t6UYwnwxyHa6Wa4hriqYawjylJzVw8b+MFun+dY+XWxG+3h/sjcWA58B0FS1SkMXuAcqvrrwkvK5+kpjDiHwpa51PnkNkJgj2f9Px67FbIhmUftWDAqYPaNLDrsPL8cstt+Ooyjsj8llUv4MPAqd0y3MiUctWWSlzRUqZpFcUxUtyAJ/KEcPl80jg
X-Exchange-RoutingPolicyChecked: lHJfyp2U4CTTY+oRHnzMtUj+7HoyB0O8VFajAq3gpgrtW1A+Qh/Jqaf4aDMmOi6pbs9Tn6wQmX4ibDpiAT2eoaocp3BKNhcVydx82AU2n+FP91WzLnbLw49/3aiLu6vWbMi5tEvjiCE6NMBRgEhzOkXFcIUDoqzM5n2cu+TJKBamkQbWXAf4G9bOP3tz+SP/XGowLG33r5FhdPC9NFvshEkp+JqQRDkPtFhtU3jpb4/B/hblovduaAMsEigzc4Z4iy/UI9wxGQNLdGAj4EafxK2XDg6TlgD2U8ZpFBkP/TshS8dMk4RZVjnwRtFaMj92NSSVdMZqXsIXPQLtgGj2yg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:38:40.8359 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 49758fa7-2af2-4b90-5cc6-08df54351d2f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BBB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB5152
X-Authority-Analysis: v=2.4 cv=a7GlZkSF c=1 sm=1 tr=0 ts=6b166286 cx=c_pps
 a=9d+VVJWglIGFt+56pYWlLw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=P-IC7800AAAA:8 a=sozttTNsAAAA:8
 a=DsBJ-pGi4Ujr7ECIu0oA:9 a=QEXdDO2ut3YA:10 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMCBTYWx0ZWRfX7ByyyfW+aM4w
 l7BvmLo7xTTEDU3KDVSWq7gsrRzW2VGitR1uNG2MYi3BwCtXl7cm51s4BQNY0lkZV2xuqRQjzTN
 OQHkgcjHQrqR6N8pxpHOAC+23lPH4lw=
X-Proofpoint-ORIG-GUID: nGL10efePujy7Tbm1ZEzCfYl1RM-EunH
X-Proofpoint-GUID: nGL10efePujy7Tbm1ZEzCfYl1RM-EunH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMCBTYWx0ZWRfX5Asa7EuSOcnB
 zrcA6vGsrL3sdirh+bkAqWF7kC3SRTNc8ZYU7UMaKIkpqRInNuK0iugUEFiqLy2Ds05rQrwG9d3
 I0aJbcIMjVfa4xM3jVQikLTW4zwsmP4jQTWIrqK/oOkm2+UYJkKDVIHnCdpRwAcODSniUqsYXdI
 3KYl3h2PpoPdHvuxGTtYS9two0u2ZFfGvMYB09dfiQIs4xx1q1VRXFuM49DRU/OyRtgYml+Nxuy
 EgMxxeeihhym0fKoQ8NhhTzgjRswoqeKHoUDzO98HFmf8eGIeKxhEQU8tQaxogwasWljTYbyeuH
 9NfCQ8kxBF16HWvVEoF077fqHhG54W5lPp3Fibko0gpZI3x4i+WuiyU6CU+f1RuCGRl9pgXErFP
 3T8Mvc/HaoEsCPoHsoECkVLhUPkSnv2BFeBB0Ww5p4r5iOp9JfMrGLF44C2NO3wsUI9DmiVBKiF
 XumHOirDIQSDrMTZeug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 suspectscore=0 adultscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070020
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/2026 10:43 AM, Garg, Aksh wrote:
> On 05/12/26 14:05, Kumar, Udit wrote:
>>
>>
>> On 12/4/2026 4:25 PM, Aksh Garg wrote:
>>> TI's J721E EVM requires U-Boot to configure the Cadence Sierra PHY
>>> unconditionally after binding. This prevents any rproc firmware to
>>> configure the PHY, preventing multi-core race conditions.
>>>
>>> Enable the PHY_CADENCE_SIERRA_AUTO_PROBE config for this purpose.
>>>
>>> Signed-off-by: Aksh Garg <a-garg7@ti.com>
>>> ---
>>>   configs/j721e_evm_a72_defconfig | 1 +
>>>   1 file changed, 1 insertion(+)
>>>
>>> diff --git a/configs/j721e_evm_a72_defconfig b/configs/j721e_evm_a72_defconfig
>>> index ed94fff08853..e1c218062666 100644
>>> --- a/configs/j721e_evm_a72_defconfig
>>> +++ b/configs/j721e_evm_a72_defconfig
>>> @@ -155,6 +155,7 @@ CONFIG_TI_AM65_CPSW_NUSS=y
>>>   CONFIG_PHY=y
>>>   CONFIG_SPL_PHY=y
>>>   CONFIG_PHY_CADENCE_SIERRA=y
>>> +CONFIG_PHY_CADENCE_SIERRA_AUTO_PROBE=y
>>
>> Do you think adding this config in R5 stage will be better place to
>> configure this phy.
>> in case of falcon boot, this stage might be skipped
> 
> During falcon boot, the rproc firmwares are not loaded by U-Boot, but it
> would be the rproc framework of Linux which would load these firmwares
> later. In this case, we won't face the issue of multiple cores trying to
> configure the PHY.
> 


In normal boot
Step 1) Load rproc fw (rproc fw configures phy)
step 2) Linux comes up, since phy is already configured, Linux skip phy
configurations [0][1]

With this patch, you are doing step 0), where A core configure the phy
and later rproc and Linux skip phy configuration

Problem is same even with falcon boot.
How will you ensure, Linux phy system comes first before rproc loading

[0]
https://elixir.bootlin.com/linux/v7.3.4/source/drivers/phy/cadence/phy-cadence-torrent.c#L2968
[1]
https://elixir.bootlin.com/linux/v7.3.4/source/drivers/phy/cadence/phy-cadence-torrent.c#L1612


> Other than this, if we configure PHY from the R5 stage, we create the
> same multi-core conflict problem: when Linux boots later and the PHY
> subsystem (running on A72) attempts to configure the same PHY instance,
> it gets rejected as multiple cores cannot configure the same instance.
> Hence, the A72 core (where Linux runs) should be the one configuring the
> PHY.
> 
>>
>>>   CONFIG_PHY_J721E_WIZ=y
>>>   CONFIG_PINCTRL=y
>>>   # CONFIG_PINCTRL_GENERIC is not set
>>
> 

