Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12195606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CllI6TB6;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=fWxg+sjk;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=rLnphqsV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CD157616B0;
	Fri,  4 Dec 2026 10:56:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dp1tujgiG4Ye; Fri,  4 Dec 2026 10:56:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 105AF612B3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796381778;
	b=qWi8x+aQ6Aep4/CqCg8QfUhuOAkcIJT/AMfI3BVltegbzcqoWRYyoeCQBQVlaXGNW9qc
	 Jbb09Ike9NnPHigLNxbA5CzjcsDQc0qVFxeK6/3ChugcclpqHUFZTfgdG0Q1JzewPq8BK
	 MovKb52BVxUGlbGG8KRgjTtdi0aYi4gOeKQywU4Ci3h/F898EzKHQwSIywdoXZH6dMHIF
	 X2Q3aWO9ZKfyWGLBpZYatilYZ+TwzIjrXhVgl9d1QSAu+pHn7Q2zojSBp1uNzNpxEgeyn
	 gtBCIrUNtB2tbyUIYmpeA1E/eveoRJ2L7ShFXrMtA2pB7lX9BZbioD5jShJm672jBew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796381778;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bBpaqxedSPySJaFD7nOzkx7ls5l25s/XXSTFKVg7/UY=;
	b=nFEC188k8asLQ6QgwNYp2Hy3fhN2HE2JrRi6QAxNjwqK9tADoJBt+LqnArTl6ip3A/WQ
	 PWqISQveABAjEBKIywQCQKl+sL3cNfO1JP1sXdSVqgW7lGvx8VKl39+iq1WZOYw5x+WxK
	 KfhGTeEyBM2kDWX/FaCEdtmGuDMAvPo9k8fdWUP6FejRbFha2e/O7Tse3qEUMhRyydhj3
	 +HbhXoZz0Xd/XZooLTpZ9CqGSpYNU5xG9HbZtOSNNrpkNrUCGT2pdOpJtkdxZRA5irMDB
	 2jQyG+WEFa+Xm1RzB+hEKy0zzOCv2ELYCtnnCVjgrH/a3Kno65K7bIgH4/Z1eYdvKkA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796381778;
	bh=bBpaqxedSPySJaFD7nOzkx7ls5l25s/XXSTFKVg7/UY=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CllI6TB63gTWkGZj2uI5hcyJpKbenQpqRBMiXVvsxjlJpZjrWKzXQHUWPS3liwDqM
	 msRWZpptUdgNcq4GZCzHjNw8c3EoCdKT/kN6Cij5XZmF8v2ZLXz5zA2vnS9/Q8gBAb
	 4C9wiF3YcdVpcAx7VQA7Fph8N3l+D6NpSBOXq4D8zVUqJN5zRvpMm9HluyuXpbv3Qx
	 bwMQ0PUGxD5rtgxNcMasooSCa4IF/wnnXubSUnyqW3bDVH0xZEdbpIp9hYXY6JdEYv
	 iDFCR0eQXTT2dEZdFvXx6fJ13JhiCCxaiWggg+oanTBKGRpZJKubsRa/4YQWbD3AEZ
	 iPlMYDueHnCtA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 105AF612B3;
	Fri,  4 Dec 2026 10:56:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A890C2A8
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:56:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9A08740BEE
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:56:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IQo9QK_mdZ1c for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 10:56:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DFB7E40103
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=fWxg+sjk; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=rLnphqsV
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DFB7E40103
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:56:14 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B4A7D9j3704951;
 Fri, 4 Dec 2026 04:56:13 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint-05-2026; bh=bBpaqxedSPySJ
 aFD7nOzkx7ls5l25s/XXSTFKVg7/UY=; b=fWxg+sjkBtOKE5qyBC5e7sec8BOUy
 DdJz568MRr3IFu6eKoeBeHxK54dDYebGynj7J/rL2wWX+f/1mzFxFl45Ym3A+H5g
 3gkgyje06t+uy14ycD5I1nmGo6jo5CIhMqBPU07JQKmYdB2nnXFUOXC657hPf8WP
 bQ0bWV5rOOiTUSj4y8C7axWOMjiuFElnP4mHGBsjAU5StNL/dNhiLtaRTNXFKX9o
 cYqR/MF8dxlfOpCJJP7r09aC5zKOXXlxHx31zZnoJkwFLxwpQunbTQPgHRmQs5e8
 htHYyom8pcWOZIMhfnySBtQUuW5qAuoMxHuO0j5PQPLZo6lyr+3ADrM3A==
Received: from sa9pr02cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11013001.outbound.protection.outlook.com
 [40.93.196.1])
 by m0380145.ppops.net (PPS) with ESMTPS id 4jbq9tsfu8-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 04 Dec 2026 04:56:12 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bBpaqxedSPySJaFD7nOzkx7ls5l25s/XXSTFKVg7/UY=;
 b=rLnphqsVnZeeTiqh17i3qK8U/qPN3S8JBf27wc1XbKFdDegPbBJTj2IJwoyQ3vU/E49z/xiYWRjeyMRwlvxWxdXhXmJnsffjO6S6O9uzjJZ9pqdiwFXLLK5U8NLBGHwRHo1V1xGpGLk9g3gVxI9qjB+FVThC3CgWttd8f3pRW5g=
Received: from CH0P221CA0040.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:11d::20)
 by DSAPR10MB414093.namprd10.prod.outlook.com (2603:10b6:8:51d::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:56:10 +0000
Received: from BN7PEPF000000A9.namprd05.prod.outlook.com
 (2603:10b6:610:11d:cafe::8a) by CH0P221CA0040.outlook.office365.com
 (2603:10b6:610:11d::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:56:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN7PEPF000000A9.mail.protection.outlook.com (10.167.245.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:56:09 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 04:55:52 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 04:55:52 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 04:55:52 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B4AtnV0427281;
 Fri, 4 Dec 2026 04:55:50 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <u-boot@lists.u-boot-project.org>
CC: <s-vadapalli@ti.com>, <danishanwar@ti.com>, <u-kumar1@ti.com>,
 <a-garg7@ti.com>
Subject: [PATCH 0/2] Add support to auto-probe Sierra PHY driver for J721E
Date: Fri, 4 Dec 2026 16:25:47 +0530
Message-ID: <20261204105549.667127-1-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A9:EE_|DSAPR10MB414093:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e592f14-d344-4208-867d-08df51f53499
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|376014|23010399003|261009223027099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: o1l+uPQfj7xnxfECd7xWYvd7yMgRF8jBc5dQSXzLcwqXwXijaFHerExHF9T8YlU3tykkdWMGlkvsqRqnaiE4x7JjZPOPThHPM9zbVYZoQKzlK7dsGuw45q74yADlslMbU2keymvOuPJ6LKUehqkvXcO6XXnAa5KiIEH3WQ3sRu/ISQ18cIb0SgUMW4cXGEfkZrPZ7g6o7VKTxmrwEh5wAxqzxIHuZm1H1Stb5pmYUM/96LIUB80VK3M06gxvYOfBxI6Iiu74Biqz3uLpSfQySbZLSOmwgPYQAO7x3jy/BpFKNmEYXz5XJ/0U2jbpIcKUtRJLTvRIUNE548PXKuwueCVvT02xOMqeN3CxpLHoon/g4C6R1hJnW5pW1HTZR0RtI11rQ5Iwyvq9/fUIAhLUUZf/erG8ZyloEMcgjNblfqbPy8BvE8fWpvA06vfVkzWjcQzdEwc7BAOYLoFaqme/F7wmssccRQFi2Yh5GMdQBXr7qdaoeCQsARqEc1jJ1Ea72035sKLftbaVaeYo6WJljzteN0WvOZpI2kfUhUOpkpT2zkxKW/IpAfO13SDLTbTdAlha1ySKnh8/UFiRnf7J7qc+bGNtdGUkzAFmS2+Ht7AQhuC8mFBclySniEgI0YGTd/r/4PG6qs59DL1dmtW5nD+dPJHtj57oUnwpscwbFj7F/TlH8sVeevN9HeULrBi5gruUfOiB13WgIs7BuDICew==
X-Forefront-Antispam-Report: CIP:198.47.23.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet201.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(376014)(23010399003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GMfnDFnDKGKiQ6Qv3o2RL8XuO4i0dD2IrvEA5pMl+joKKSksFQoRElX88degsTmmLjVR2nk6d3j5K7C4W2aOoEcZRgLqEfzdx6QN0p7rkeTgFsOOdlnKVOfmrLUkjFVAZMh5afajgEh+b0uDe9cvnQG75w+8cNyM9MIimtWjO4EjLd7HDF9I8xYUz1fhr2Ey3/FmR8Vvl4PWCCRr69JzB/wAcvXX6iw1fY6k588FppS2TJswEF9PPDEjlLWU0Uc9sAhO3gMyksGdFA95v4SkVlHBDdZZJSTAuCVHlJficNpEF9e0mlv0Q7IDbuGQAqS9HQjYXIGsCfyhrJR49ndWDbhmkAZjBYpZxlf2+Z0s/bpd6ptrii0MXf/Kf5Dwawmo2W/Pnjnf6M3+OsOMMbK28EZyTyf7YfxlOROAJrHCoKs7g1WSs3MYjFL/25F2WbNi
X-Exchange-RoutingPolicyChecked: Ohz2SQDrqE7ZSL22JnU/VIowSkuEPb9hn1UAjlJyhr5j9R+Ge4KYuV7dEXmTNlPeU7iCWJ9VDhWsFzdPRUNXIPQebPjEQx+5wzpfxPMUwLCOkqMsq5eAjyRKuPfiK+d77FrtI5DJ+UeGySN91yJScYEbeqFqT+Mh8WUV8EhFWmPtEzibTTNedrXRpdLQUn7LU86E+Ak6TXJKLfxkhIoTJCOSx4BAI+FJ2UFyVJkldvaWTWsYPtjrpuTB+jQO/Xf147CQeA92kFDepneeR7fXwINeU7qxyNjON17qCNzCuJ8q/nxWYDTV3+EIcST8UeANy2/jrfiMsmciuSAz2vPwrg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:56:09.9933 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e592f14-d344-4208-867d-08df51f53499
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.195];
 Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSAPR10MB414093
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MyBTYWx0ZWRfX+yZ/9oPnkfmG
 SpvieLpi8w7p3u13ISvALx/DUv8CMtX1K5Ds8VFQjAqt36OMaaptrihy4LWV1QENpddsnLWIW/J
 8uPt3TEhlQaPdWzmQnRmB0fnRgVdvss=
X-Proofpoint-ORIG-GUID: MWsIe-Utomg7BAY_SmrqWzzfynR0VPUv
X-Proofpoint-GUID: MWsIe-Utomg7BAY_SmrqWzzfynR0VPUv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MyBTYWx0ZWRfX5Rssp49BprVR
 dQT9TkDqDr6XtpiLHRVt6CxMASkKCP64FsqY9w1L26Pt0eVGEI5KkKg5e7ilddvnxm1g28j8dfV
 KBcnPSYpPCvIsA4rSqA+vclLIEmJcDVlLdi1vKlMmskYNOYpKtCwwV06g3Hiag6wPpcZXZRPXRh
 9rfT7k7U8MFmgmuP7hGTz9U76AfdfL8bv3SrEh7EIc6ngqxRpeC5pmLqDVEbrx3UNsMkRgtE2J5
 H/hKo7IOIW2cDGY3CJ38P2NTMid2b+IZekMKyzA1Q6X/XEluQtbVs5i6/UQymRxbMrvjJdDDgvG
 lp7d8JOYl53gFVP8AHZB2mIcjjuGctc9np3Q+57BXIdEO2I4vHNTp6URyBe2f6E4qcUnNKmTV66
 O/izjUXK10vbvsOBPxgYHxJQnMSM9QxO0juu0Fg4gQwAlhVWHm3oi1qcvxWntWL5T76/rroaOGb
 mQKK7Ai3gMtxLDJdzMw==
X-Authority-Analysis: v=2.4 cv=OqraWC/t c=1 sm=1 tr=0 ts=6b129c4c cx=c_pps
 a=dImUGf+04sfXZTE2vAy0Gw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=MjojOK0HFpgTr9fzKL0A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 clxscore=1015 spamscore=0 phishscore=0 impostorscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040043
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TI's J721E EVM requires U-Boot to configure the Cadence Sierra PHY
unconditionally after binding. This prevents any rproc firmware to
configure the PHY, preventing multi-core race conditions.

This series adds the support to auto-probe Sierra PHY driver for J721E.

Aksh Garg (2):
  phy: cadence: Add optional auto-probe support for Sierra PHY
  configs: j721e_evm_a72_defconfig: Enable config to auto-probe the
    Sierra PHY

 configs/j721e_evm_a72_defconfig          |  1 +
 drivers/phy/cadence/Kconfig              |  7 +++++++
 drivers/phy/cadence/phy-cadence-sierra.c | 26 ++++++++++++++++++++++++
 3 files changed, 34 insertions(+)

-- 
2.34.1

