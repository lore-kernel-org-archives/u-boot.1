Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35B1606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 08:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BTIi9x4/;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ObOHekos;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=oGn9Vd/m
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C34344057A;
	Tue,  8 Dec 2026 08:51:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dHLQrhiIgM6k; Tue,  8 Dec 2026 08:51:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F05F040582
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796719895;
	b=Osslm3xuxXc91JbMifN2AJ5Km1LVTFu8Il78vMx9OIuMlRE/lAfCyBWxgrJ5b/bouHzU
	 V1VSv45+D92HX383+xBQIn2EvMgN1GOO6QPVYIBpVeQ34A3zd0UfuIWqkCoaxHFZP2/Yn
	 uhOXbR5Ai91KZxcWC3gQWSGgl/Vs3XggSWhMT023L6qyeaUrrW92ysFcVOWDzUiZD8PC+
	 e9O6xnGr03ADMFGZXZpjXia7H3RSWkA+D49fqbvdqbBfpu+5k3/MY7cqisi/LH998KvLk
	 j6UpLVx0quNBlUA3sl3LokfthI85fUzPatVKEJmJS5hCHd6tBGDcgK+JGjRBPnf7x2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796719895;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PHDvEPhVrHYwDDYzpNGJIM4ha3rvJzYUU8SAOqnEnn4=;
	b=FKAj/E5oz/xvKJw1i4XN/XKhofX8FRWOFO/50mbnawPTK2zbrBLNdAAW/aZv5kkU9DAQ
	 hAHY654GGu9CxHzuPasmk1/+3rAlRvRmByVeCccaS/yycF7a18cea8IHWupZuNZc7qF4Y
	 CFhAYMF0/4euwUwZTj3or6I6B0UeXfxp3Hbk6f/kfEuxHCsjl+KzBc5o9UtGt/jIxZHK3
	 zSYyKRgWB9J46fL0kmF3gKN+9ugWTKIs6loC5IViHJS+eg1jMGKRYPOukMow41EggyvbL
	 8vKoofj6F7AtQRD+/z8vdlRqDD3+CUxbD0CifwWMMW3r8zGpOZHJBbtfUI5bgvkMwnw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796719895;
	bh=PHDvEPhVrHYwDDYzpNGJIM4ha3rvJzYUU8SAOqnEnn4=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BTIi9x4/Csx/NyI73zan25VBxhGCDmGcwXtWbGFiYY6XVW7B9YqyNbex3uxFJlPBE
	 eUK/n7sqn4CriquNZdwPwUzIJdYc9+frFmhzqvSEoXfkbWnAHywfQlhlZNtrSDGEBz
	 AO5VmrVJ+UocwxdYMz3irs7IH1N4v3zZEL7AHegOBPmVrK8wfZzl4gdkZG1tCqPQ7t
	 C26ok9FD9lza9vti711rD6vqrCkSSnKB42OiFWisAJcfOee0vzGbYiNi/zxq2SCCf8
	 DkIJuGi5Ll46v99Warns3YNg0pAxSe5Zm1CW1rmMKUfuCNOfecbM+5zJWSYRmXDRdK
	 AK7e1Jz1jb2ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F05F040582;
	Tue,  8 Dec 2026 08:51:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C40249E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:51:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 21DB3605DF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:51:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id udrvcP1o_ksf for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 08:51:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8FF24605D4
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ObOHekos; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=oGn9Vd/m
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8FF24605D4
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:51:30 +0000 (UTC)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B87Zv5K1104631; Tue, 8 Dec 2026 02:51:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=PHDvEPhVrHYwDDYzpNGJIM4ha3rvJzYUU8SAOqnEn
 n4=; b=ObOHekosQUrXWDGFwTQqyxyNeYggqAAV4HnU5tmKVtfONGOAmaZt2jZad
 v7YrB+iVTZz0kLJ8lTLs4f0sUbLQigbNwX0brItxglG2QEnxSB15YNbYFNRQjKBg
 Xjeuw2a0bslTQzwqz96nWpjWyi1KU+1rh+rSHuxAjFsaYTNgkfgkPry5qXt2tpbE
 vn008tDToVACdbGnlps49cvHZa5fA82KHiiROY6iH68Az95F+yjSmNEcRES7cnN4
 diuJ5Lu7Of1krP2zm3brgKYZtrTcTKcul4DcfsVkNUek0RiWtvtFJUQ5zIgfkx/k
 x0cIKKLczp6jkkoEnc3E4BbTGA3Cg==
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11010053.outbound.protection.outlook.com [52.101.85.53])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4je8gp9pgj-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 02:51:27 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PHDvEPhVrHYwDDYzpNGJIM4ha3rvJzYUU8SAOqnEnn4=;
 b=oGn9Vd/mFVyVK1QgC2uyl4GXzvL9W8Kd6RfO0fSEwOUcvwnwROludu8daD0FA7ZHFmeUFi4r6kDrYDYIaKWk00V1u5PEUfEhIivLgl2BUL1EOIzRWp+QvOA6lmu8SXceMnx45vRwTyHBsH8pXl7Gt6LKIiHPpgXAXFtEjui1nlQ=
Received: from BN9PR03CA0641.namprd03.prod.outlook.com (2603:10b6:408:13b::16)
 by DS4PPF415C917DC.namprd10.prod.outlook.com (2603:10b6:f:fc00::d19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.14; Tue, 8 Dec
 2026 08:51:21 +0000
Received: from BN7PEPF000000A0.namprd04.prod.outlook.com
 (2603:10b6:408:13b:cafe::38) by BN9PR03CA0641.outlook.office365.com
 (2603:10b6:408:13b::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 08:51:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN7PEPF000000A0.mail.protection.outlook.com (10.167.248.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 08:51:20 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 02:50:16 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 02:50:16 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 02:50:16 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B88nt7M4074084;
 Tue, 8 Dec 2026 02:50:12 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <m-chawdhry@ti.com>, <a-nandan@ti.com>,
 <neil.armstrong@linaro.org>, <bb@ti.com>, <b-padhi@ti.com>,
 <ilias.apalodimas@linaro.org>, <vigneshr@ti.com>,
 <marek.vasut+renesas@mailbox.org>
CC: <u-boot@lists.u-boot-project.org>, <a-garg7@ti.com>, <danishanwar@ti.com>, 
 <s-vadapalli@ti.com>
Subject: [PATCH v3 4/4] docs: board: ti: Add PCIe boot documentation for AM64x
 EVM
Date: Tue, 8 Dec 2026 14:19:54 +0530
Message-ID: <20261208084954.1043485-5-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208084954.1043485-1-a-garg7@ti.com>
References: <20261208084954.1043485-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A0:EE_|DS4PPF415C917DC:EE_
X-MS-Office365-Filtering-Correlation-Id: fc27c210-3dd8-422c-ae0c-08df55086e6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|56012099006|261026121527099003|261026140227099003|261021121427099003|261022115727099003|261022075727099003|261021123027099003|261028144727099003|261102123227099003|261022105027099003|10067099003|18002099003|6133799003|22082099003|261009223027099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: 70t7ZmvWiaEXBXUPctWsHpjJTDD1H6TuVBVOzcpWLBOl8/N4QzaKtr3jU7+Ikjs+XZnlEKwwiC9UxPdHUjCxMaJtlDyMOfoCvnmJoY9prpzpEIDq108GVp2ePtK+ih4OBwPHS5yPh6JHL8xkpYrjVtQw4Q2tgkrb80Tjhr8aqJL/2mZgi5CN3yu+fbtPwIH3UAzhL1snlSQdJs3AVwyUdUr7jXSrxkJjU1U8AAEvPrpc17FmzjT6oiYbmyDXBGFO/j+n/un1d2uc5iTvE2u+qt8GbsvC9SJxqggahl95UULts7xTDcjS1ccbj/2ZEei0FM1aIQCvIscYpV1NwRnyT5v9RMh1GCTYgFUZ59qgdFkCjSmhO/dpiTXHgg57qKw93OgphpKnReeLp7Lj56OV12HHtADG8IJtpAA1o+ziqKSCsUk7Xt6HFOI+JAhVY5YBSAdJqEKhjl5TBGbUomb4rpYyqzf3UTbUoFSaao/ja8OjP8DJ+FWfV6wU8qKUeMtFOIg9ktbC6mWKtbzz3DFF5nWEv9Iv5q/O+y7w5fVrTlCV3KjulZgFBxjwmql0ItWPq5YFkAqdxHELEvAcmDNDmObxYDhnU8fa7/IFRPPh0GYG+EL7I6tY0DK7SGyKSGDWxAcMPBNjbfWntRgv9muFWt6wsvUsk8FDxj3QYC7uMr8fgkgvOig0L89b0xI5YaN07x95kW4JKvZrBn/dXNj96g==
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(56012099006)(261026121527099003)(261026140227099003)(261021121427099003)(261022115727099003)(261022075727099003)(261021123027099003)(261028144727099003)(261102123227099003)(261022105027099003)(10067099003)(18002099003)(6133799003)(22082099003)(261009223027099003)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: u5guUEXVKIa/ukmWjSsCoQzyUT32fpJAUViA2fAVEwfvB4miRQ3TdlT6pO7MHZyA1uN+BJYO7uZ2jmh2oJqb1XMffa5D/sh4hG6YUyZrLrh89w8sgxt2Yl0MxXKSkTfiDUWhaITCFgOXWZkyeDiLj4a9e8pMO7Xr8KFdaMEEtVVFC5lQnlRScHyOreYUoB+ioG2dJ7OLml9bJYS9PGZc6zXgmMTit404K9wOcx58lrUvFHufceD4cABSQsYxD0hOl83BfPFayUQXxR8CY2yXIPLWh/7moW8EKwRkqTsTv35c3Zn7AJaZeUJVpuIg0wtb4SccsEd+6aM2O4Zk+39wiM0PtNtrAlymzjUN8HOlRZEtsUVxF5vZRzm+ELRAwJmV+c015ZzlTg6w1TD5fQXxTOqkDUKf0vSBuend2ExWC993kVcx97DU3jfVuiEzMLrh
X-Exchange-RoutingPolicyChecked: mBhjWH4CFQE3dYoYLUF6RhvqnJ675RLpFiQhO3QbrObygA0DcrXfp7z850+c1QJXTOD1EmGNm0bM+CqXJTXTsoC0sNpAXWtopQDYDZKqVERr7uAzAFwkfGUwuS76bTngWWuAJXXqqaUcGe+EXbzGCX2mUhgK1/4JJSkGCREqcpqR1w7Tj7ZEzgO5ME+lKzSc8c2+uOv2SEtTGJ5oFCkRbcTdC1i7C1GVhfgVi7L9UKELRf3i2WCAvVYERs/hI6ASdksJlRnw9m+Z5jeZBUNmyr18RSZIrBvcUNJHFDwEHPk5H1NwMgUSud/Kz7SY57nTXfRTy1QNnUwVV/clCb6u+w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:51:20.9607 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc27c210-3dd8-422c-ae0c-08df55086e6e
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF415C917DC
X-Proofpoint-ORIG-GUID: dQcrlM7qHyF8-ZUfk4CMVh9ZfQWmiEe1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX8iq6WGxiWu8c
 sKkCfrp9xc4xippSqyTc/IfFcS87poJbE1y47g4YAW19RvNbI/pxylNqk5bLvdv7bF2FrqmhtNY
 b8m2T3xFRmGFuEKEL/rqjQsbMQlhrsSCQodYvLNDcvtp6jqJMaT5dTXq6ljU5SQvV/x5K97duu5
 KOrrXIkRlmgBhKuVjXdlune6DZwjZv2jt4232OZvOwEujfK6EHm25iDmTA6s6N23lf8wmW/nVFz
 U9dpY6mRMjPPZjK4NUCTFu4XHTq42BdcSdmO8HdUg9ZhyPz6UowF2r/3zb3HiOxtkHb6UW8A+Cd
 JksGJjnhVrqmJr7WPUU1I/JOTe8TqBofxM9C7IOjhh+PSaJdZldoGpeQQNjGYVvjLX9xN/6MkAU
 OotcBSAkhGpQuhaEoZevC36ff+wF/1wI/UCBTNvv8H3QRANgkGcQcAUZsQgPaegBjb8L291Ek7a
 ul2wCdT4HPNCPZGwVWg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXzod8FkBQxWkY
 GbIw6fJTW6emDzbQ2zdTJNPdDXK5nwLdHri75IgN2gto/cOa+MxjnpAlkMQX7S9UnivK3ahhkPL
 B4KJJ+5vpzG6zijumIrTDgaDV1cLCmc=
X-Proofpoint-GUID: dQcrlM7qHyF8-ZUfk4CMVh9ZfQWmiEe1
X-Authority-Analysis: v=2.4 cv=HMNWhYtv c=1 sm=1 tr=0 ts=6b17c510 cx=c_pps
 a=m6tRWrYHdetyOVyhMCHtWA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=suNMWGYu6P94eVhxjlAA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add PCIe boot documentation for AM64x-EVM including boot mode switch
settings, hardware setup requirements, endpoint configuration details
and step-by-step boot procedure.

Move the boot procedure and sample host program to a common file to
avoid repetetive text for each platform.

Signed-off-by: Aksh Garg <a-garg7@ti.com>
---
 doc/board/ti/am64x_evm.rst           |  91 +++++++++++
 doc/board/ti/j784s4_evm.rst          | 212 +-------------------------
 doc/board/ti/k3-pcie-boot-common.rst | 219 +++++++++++++++++++++++++++
 3 files changed, 311 insertions(+), 211 deletions(-)
 create mode 100644 doc/board/ti/k3-pcie-boot-common.rst

diff --git a/doc/board/ti/am64x_evm.rst b/doc/board/ti/am64x_evm.rst
index 2e7d8f0549b1..53dc27e5e52c 100644
--- a/doc/board/ti/am64x_evm.rst
+++ b/doc/board/ti/am64x_evm.rst
@@ -199,6 +199,10 @@ https://www.ti.com/lit/pdf/spruim2 under the `Boot Mode Pins` section.
      - 11011100
      - 00000000
 
+   * - PCIe
+     - 11010110
+     - 00000000
+
 .. note ::
 
   For SW2 and SW3, the switch state in the "ON" position = 1.
@@ -223,11 +227,98 @@ https://www.ti.com/lit/pdf/spruim2 under the `Boot Mode Pins` section.
      - 00000000
      - 00111011
 
+   * - PCIe
+     - 00000000
+     - 01101011
+
 .. note ::
 
   For SW2 and SW3, the switch state in the "ON" position = 1.
   Boot bits on SK is reversed bits to the bootmode signals
 
+PCIe Boot
+---------
+
+The AM64x SoC supports booting over PCIe, allowing the device to function
+as a PCIe endpoint and receive boot loader images from a PCIe Root Complex.
+
+Hardware Setup
+^^^^^^^^^^^^^^
+
+To boot the AM64x EVM via PCIe, the following hardware setup is required:
+
+1. Configure the boot mode switches on AM64x-EVM for PCIe boot:
+
+   .. code-block:: text
+
+      SW3: 00000000
+      SW2: 11010110
+
+2. Connect the AM64x-EVM (endpoint) to a PCIe Root Complex (e.g., x86 host)
+   using a PCIe cable. Both boards should be powered off before making the
+   connection.
+
+Endpoint Configuration
+^^^^^^^^^^^^^^^^^^^^^^
+
+The following configuration options are enabled by default in
+``am64x_evm_r5_defconfig`` and ``am64x_evm_a53_defconfig``:
+
+- ``CONFIG_SPL_PCI_DFU_BAR_SIZE``: Size of the PCIe BAR for DFU/boot image download
+- ``CONFIG_SPL_PCI_DFU_VENDOR_ID``: PCIe vendor ID advertised by the endpoint
+- ``CONFIG_SPL_PCI_DFU_DEVICE_ID``: PCIe device ID advertised by the endpoint
+- ``CONFIG_SPL_PCI_DFU_BOOT_PHASE``: Current boot phase indicator for Root Complex
+
+By default, PCIe Root Complex mode is enabled in the device tree. For PCIe Boot,
+build the Bootloaders with the following content added to ``k3-am642-evm-u-boot.dtsi``:
+
+.. code-block:: devicetree
+
+   &serdes_refclk {
+           bootph-all;
+   };
+
+   &serdes0_pcie_link {
+           bootph-all;
+   };
+
+   &serdes_ln_ctrl {
+           bootph-all;
+   };
+
+   &pcie0_ctrl {
+           bootph-all;
+   };
+
+   &pcie0_rc {
+           status = "disabled";
+   };
+
+   &cbass_main {
+           pcie0_ep: pcie-ep@f102000 {
+                   compatible = "ti,am64-pcie-ep", "ti,j721e-pcie-ep";
+                   reg = <0x00 0x0f102000 0x00 0x1000>,
+                         <0x00 0x0f100000 0x00 0x400>,
+                         <0x00 0x0d000000 0x00 0x00800000>,
+                         <0x00 0x68000000 0x00 0x08000000>;
+                   reg-names = "intd_cfg", "user_cfg", "reg", "mem";
+                   interrupt-names = "link_state";
+                   interrupts = <GIC_SPI 203 IRQ_TYPE_EDGE_RISING>;
+                   max-link-speed = <2>;
+                   num-lanes = <1>;
+                   power-domains = <&k3_pds 114 TI_SCI_PD_EXCLUSIVE>;
+                   clocks = <&k3_clks 114 0>;
+                   clock-names = "fck";
+                   max-functions = /bits/ 8 <1>;
+                   phys = <&serdes0_pcie_link>;
+                   phy-names = "pcie-phy";
+                   bootph-all;
+                   ti,syscon-pcie-ctrl = <&pcie0_ctrl 0x0>;
+           };
+   };
+
+.. include::  ./k3-pcie-boot-common.rst
+
 Debugging U-Boot
 ----------------
 
diff --git a/doc/board/ti/j784s4_evm.rst b/doc/board/ti/j784s4_evm.rst
index 179d157206d1..d058032069bb 100644
--- a/doc/board/ti/j784s4_evm.rst
+++ b/doc/board/ti/j784s4_evm.rst
@@ -425,217 +425,7 @@ build the Bootloaders with the following content added to k3-j784s4-evm-u-boot.d
            };
    };
 
-PCIe Boot Procedure
-^^^^^^^^^^^^^^^^^^^
-
-The following steps describe the process of booting J784S4-EVM over PCIe:
-
-1. Compile the sample host program (provided after this section):
-
-   .. prompt:: bash
-
-      gcc -o pcie_boot_util pcie_boot_util.c
-
-2. Power on the J784S4-EVM (endpoint) after configuring boot mode switches
-   for PCIe Boot.
-
-3. Copy the compiled sample host program (pcie_boot_util) and the bootloader
-   images to the Root Complex. Check PCIe enumeration on Root Complex to ensure
-   that the J784S4 EVM shows up as the PCIe Endpoint:
-
-   .. prompt:: bash
-
-      lspci
-
-   The endpoint will appear as a RAM device or with multiple functions:
-
-   .. code-block:: text
-
-      0000:00:00.0 PCI bridge: Texas Instruments Device b012
-      0000:01:00.0 RAM memory: Texas Instruments Device b012
-      0000:01:00.1 Non-VGA unclassified device: Texas Instruments Device 0100
-      0000:01:00.2 Non-VGA unclassified device: Texas Instruments Device 0100
-
-4. Copy ``tiboot3.bin`` to BAR1 of Physical Function Zero of the endpoint:
-
-   .. prompt:: bash
-
-      tiboot3_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [1]+:/ {print bdf, $0}' | cut -d ' ' -f 6)"
-      sudo ./pcie_boot_util ${tiboot3_bar_address} tiboot3.bin
-
-   The sample program automatically writes the image start address to
-   ``0x41CF3FE0`` and the magic word ``0xB17CEAD9`` to ``0x41CF3FE4``.
-
-5. After ``tiboot3.bin`` is processed, the PCIe link will go down briefly.
-   Remove the PCIe device and rescan the bus:
-
-   .. prompt:: bash
-
-      echo 1 > /sys/bus/pci/devices/0000\:01\:00.0/remove
-      echo 1 > /sys/bus/pci/devices/0000\:00\:00.0/rescan
-      lspci
-
-   The enumeration will change to something similar:
-
-   .. code-block:: text
-
-      0000:00:00.0 PCI bridge: Texas Instruments Device b012
-      0000:01:00.0 RAM memory: Texas Instruments Device b010 (rev dc)
-
-   .. note::
-
-      When the Root-Complex enumerates the PCIe Endpoint after a 'remove-rescan' sequence,
-      it is possible that the 'BAR' appears 'disabled'. If so, writing to the BAR via the
-      'pcie_boot_util' to transfer the bootloader image will have no effect. In such cases,
-      run 'setpci -s 0000:01:00.0 COMMAND=0x02' on the Root-Complex after enumeration
-      (with appropriate DOMAIN:BUS:DEVICE.FUNCTION corresponding to the Endpoint) to enable
-      the BAR.
-
-6. Copy ``tispl.bin`` to BAR0 of Physical Function Zero of the endpoint:
-
-   .. prompt:: bash
-
-      tispl_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"
-      sudo ./pcie_boot_util ${tispl_bar_address} tispl.bin
-
-7. After ``tispl.bin`` is processed, the PCIe link will go down again. Remove
-   and rescan the PCIe device:
-
-   .. prompt:: bash
-
-      echo 1 > /sys/bus/pci/devices/0000\:01\:00.0/remove
-      echo 1 > /sys/bus/pci/devices/0000\:00\:00.0/rescan
-
-8. Copy ``u-boot.img`` to BAR0 of Physical Function Zero of the endpoint:
-
-   .. prompt:: bash
-
-      uboot_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"
-      sudo ./pcie_boot_util ${uboot_bar_address} u-boot.img
-
-9. After ``u-boot.img`` is successfully loaded, the boot process is complete
-   and endpoint should boot till U-Boot prompt.
-
-.. note::
-
-   During the boot process, "PCIe LINK DOWN" messages might appear in kernel
-   logs. This is expected as the endpoint resets and re-initializes the PCIe
-   link after processing each boot stage.
-
-Sample Host Program
-^^^^^^^^^^^^^^^^^^^
-
-The following C program can be used on the Root Complex to copy bootloader images
-to the J784S4 endpoint:
-
-.. code-block:: c
-
-   #include <stdio.h>
-   #include <stdlib.h>
-   #include <fcntl.h>
-   #include <sys/mman.h>
-   #include <unistd.h>
-   #include <string.h>
-
-   #define MAP_SIZE 0x400000
-
-   /*
-    * bootloader_file: Path to the bootloader image (tiboot3.bin, tispl.bin and u-boot.img)
-    * bootloader_mem: Memory allocated in RAM for reading the bootloader image file
-    * bar_address: Address of BAR to which bootloader image will be written
-    * bar_map_base: Mapping of the BAR Base Address for the program
-    * load_address: Address in BAR region where bootloader is being transferred
-    * transfer_completion_offset: Offset in BAR region to write to notify completion of transfer
-    * fd_mem: File descriptor for opening /dev/mem
-    * fptr: File pointer for bootloader image in filesystem
-    * magic_word: Magic word to notify completion of tiboot3.bin transfer to Boot ROM
-    * use_magic_word: Flag to indicate if Magic Word has to be written
-    * file_size: Size of bootloader image
-    * i: Iterator used during bootloader image transfer
-    */
-   int main(int argc, char *argv[])
-   {
-      off_t bar_address, load_address, transfer_completion_offset;
-      unsigned char *bootloader_mem;
-      const char *bootloader_file;
-      int fd_mem, i, use_magic_word;
-      unsigned int magic_word;
-      void *bar_map_base;
-      long file_size;
-      FILE * fptr;
-
-      if (argc != 3) {
-          printf("Usage: %s <bar_address> <bootloader_file>\n", argv[0]);
-          return 0;
-      }
-
-      bar_address = strtoul(argv[1], NULL, 16);
-      bootloader_file = argv[2];
-
-      printf("Bootloader File: %s\n", bootloader_file);
-      printf("BAR Address: 0x%lx\n", bar_address);
-
-      if(!strcmp(bootloader_file,"tiboot3.bin")) {
-          transfer_completion_offset = 0xF3FE0;
-          load_address = 0x41C00000;
-          magic_word = 0xB17CEAD9;
-          use_magic_word = 1;
-      } else {
-          transfer_completion_offset = MAP_SIZE - 0x4;
-          load_address = 0xDEADBEEF;
-          use_magic_word = 0;
-      }
-
-      fd_mem = open("/dev/mem", O_RDWR | O_SYNC);
-      if(fd_mem == -1) {
-          printf("failed to open /dev/mem\n");
-          return -1;
-      }
-
-      bar_map_base = mmap(0, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd_mem, bar_address);
-      if(bar_map_base == (void *)-1) {
-          printf("failed to map BAR\n");
-          return -1;
-      }
-
-      fptr = fopen(bootloader_file, "rb");
-      if (!fptr) {
-          printf("failed to read bootloader file\n");
-          return -1;
-      }
-
-      fseek(fptr, 0, SEEK_END);
-      file_size = ftell(fptr);
-      rewind(fptr);
-
-      bootloader_mem = (unsigned char *)malloc(sizeof(char) * file_size);
-      if(!bootloader_mem) {
-         printf("failed to allocate local memory for bootloader file\n");
-         return -1;
-      }
-
-      if (fread(bootloader_mem, 1, file_size, fptr) != file_size) {
-          printf("failed to read bootloader file into local memory\n");
-          return -1;
-      }
-
-      for(i = 0; i < file_size; i++) {
-          *((char *)(bar_map_base) + i) = bootloader_mem[i];
-      }
-
-      *(unsigned int *)(bar_map_base + transfer_completion_offset) = (unsigned int)(load_address);
-
-      if(use_magic_word) {
-          *(unsigned int *)(bar_map_base + transfer_completion_offset + 4) = magic_word;
-          printf("Magic word written for Boot ROM\n");
-      }
-
-      printf("Transferred %s to Endpoint\n", bootloader_file);
-      return 0;
-   }
-
-This program copies the boot image to the PCIe endpoint's memory region and
-writes the necessary control words to signal image transfer completion.
+.. include::  ./k3-pcie-boot-common.rst
 
 HSM M4F Loading
 ----------------
diff --git a/doc/board/ti/k3-pcie-boot-common.rst b/doc/board/ti/k3-pcie-boot-common.rst
new file mode 100644
index 000000000000..9494be7882de
--- /dev/null
+++ b/doc/board/ti/k3-pcie-boot-common.rst
@@ -0,0 +1,219 @@
+.. SPDX-License-Identifier: GPL-2.0-only OR MIT
+.. sectionauthor:: Aksh Garg <a-garg7@ti.com>
+
+PCIe Boot Procedure
+^^^^^^^^^^^^^^^^^^^
+
+The following steps describe the process of booting the EVM over PCIe:
+
+1. Compile the sample host program (provided after this section):
+
+   .. prompt:: bash
+
+      gcc -o pcie_boot_util pcie_boot_util.c
+
+2. Power on the EVM (endpoint) after configuring boot mode switches for PCIe Boot.
+
+3. Copy the compiled sample host program (pcie_boot_util) and the bootloader
+   images to the Root Complex. Check PCIe enumeration on Root Complex to ensure
+   that the EVM shows up as the PCIe Endpoint:
+
+   .. prompt:: bash
+
+      lspci
+
+   The endpoint will appear as a RAM device or with multiple functions.
+
+4. Copy ``tiboot3.bin`` to BAR1 of Physical Function Zero of the endpoint:
+
+   .. prompt:: bash
+
+      tiboot3_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [1]+:/ {print bdf, $0}' | cut -d ' ' -f 6)"
+      sudo ./pcie_boot_util <platform> ${tiboot3_bar_address} tiboot3.bin
+
+   .. note::
+
+      After step 4, if the following message appears on the UART terminal of
+      the endpoint EVM, perform step 4 again to resend ``tiboot3.bin``:
+
+      .. prompt:: text
+
+         Please resend tiboot3.bin in case of UART/DFU boot
+         resetting ...
+
+5. After ``tiboot3.bin`` is processed, the PCIe link will go down briefly.
+   Remove the PCIe device and rescan the bus:
+
+   .. prompt:: bash
+
+      echo 1 > /sys/bus/pci/devices/0000\:01\:00.0/remove
+      echo 1 > /sys/bus/pci/devices/0000\:00\:00.0/rescan
+      lspci
+
+   .. note::
+
+      When the Root-Complex enumerates the PCIe Endpoint after a 'remove-rescan'
+      sequence, it is possible that the 'BAR' appears 'disabled'. If so, writing
+      to the BAR via the 'pcie_boot_util' to transfer the bootloader image will
+      have no effect. In such cases, run 'setpci -s 0000:01:00.0 COMMAND=0x02'
+      on the Root-Complex after enumeration (with appropriate
+      DOMAIN:BUS:DEVICE.FUNCTION corresponding to the Endpoint) to enable the BAR.
+
+6. Copy ``tispl.bin`` to BAR0 of Physical Function Zero of the endpoint:
+
+   .. prompt:: bash
+
+      tispl_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"
+      sudo ./pcie_boot_util <platform> ${tispl_bar_address} tispl.bin
+
+7. After ``tispl.bin`` is processed, the PCIe link will go down again. Remove
+   and rescan the PCIe device:
+
+   .. prompt:: bash
+
+      echo 1 > /sys/bus/pci/devices/0000\:01\:00.0/remove
+      echo 1 > /sys/bus/pci/devices/0000\:00\:00.0/rescan
+
+8. Copy ``u-boot.img`` to BAR0 of Physical Function Zero of the endpoint:
+
+   .. prompt:: bash
+
+      uboot_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"
+      sudo ./pcie_boot_util <platform> ${uboot_bar_address} u-boot.img
+
+9. After ``u-boot.img`` is successfully loaded, the boot process is complete
+   and endpoint should boot till U-Boot prompt.
+
+.. note::
+
+   During the boot process, "PCIe LINK DOWN" messages might appear in kernel
+   logs. This is expected as the endpoint resets and re-initializes the PCIe
+   link after processing each boot stage.
+
+Sample Host Program
+^^^^^^^^^^^^^^^^^^^
+
+The following C program can be used on the Root Complex to copy bootloader
+images to the endpoint:
+
+.. code-block:: c
+
+   #include <stdio.h>
+   #include <stdlib.h>
+   #include <fcntl.h>
+   #include <sys/mman.h>
+   #include <unistd.h>
+   #include <string.h>
+
+   #define MAP_SIZE 0x400000
+
+   /*
+    * platform: Target platform
+    * bootloader_file: Path to the bootloader image (tiboot3.bin, tispl.bin and u-boot.img)
+    * bootloader_mem: Memory allocated in RAM for reading the bootloader image file
+    * bar_address: Address of BAR to which bootloader image will be written
+    * bar_map_base: Mapping of the BAR Base Address for the program
+    * load_address: Address in SRAM/DDR where bootloader is being transferred
+    * transfer_completion_offset: Offset in BAR region to write to notify completion of transfer
+    * magic_word: Magic word to notify completion of tiboot3.bin transfer to Boot ROM
+    * use_magic_word: Flag to indicate if Magic Word has to be written
+    * fd_mem: File descriptor for opening /dev/mem
+    * fptr: File pointer for bootloader image in filesystem
+    * file_size: Size of bootloader image
+    * i: Iterator used during bootloader image transfer
+    */
+   int main(int argc, char *argv[])
+   {
+      off_t bar_address, load_address, transfer_completion_offset;
+      const char *platform, *bootloader_file;
+      unsigned char *bootloader_mem;
+      int fd_mem, i, use_magic_word;
+      unsigned int magic_word;
+      void *bar_map_base;
+      long file_size;
+      FILE *fptr;
+
+      if (argc != 4) {
+          printf("Usage: %s <platform> <bar_address> <bootloader_file>\n", argv[0]);
+          printf("platform: am64x or j784s4\n");
+          return 0;
+      }
+
+      platform = argv[1];
+      bar_address = strtoul(argv[2], NULL, 16);
+      bootloader_file = argv[3];
+
+      printf("Platform: %s\n", platform);
+      printf("Bootloader File: %s\n", bootloader_file);
+      printf("BAR Address: 0x%lx\n", bar_address);
+
+      if (!strcmp(bootloader_file, "tiboot3.bin")) {
+          if (!strcmp(platform, "j784s4")) {
+              transfer_completion_offset = 0xF3FE0;
+              load_address = 0x41C00000;
+              magic_word = 0xB17CEAD9;
+              use_magic_word = 1;
+          } else if (!strcmp(platform, "am64x")) {
+              transfer_completion_offset = 0x1BCFE0;
+              load_address = 0x70000000;
+              use_magic_word = 0;
+          } else {
+              printf("Unsupported platform: %s\n", platform);
+              return 0;
+          }
+      } else {
+          transfer_completion_offset = MAP_SIZE - 0x4;
+          load_address = 0xDEADBEEF;
+          use_magic_word = 0;
+      }
+
+      fd_mem = open("/dev/mem", O_RDWR | O_SYNC);
+      if (fd_mem == -1) {
+          printf("failed to open /dev/mem\n");
+          return -1;
+      }
+
+      bar_map_base = mmap(0, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd_mem, bar_address);
+      if (bar_map_base == (void *)-1) {
+          printf("failed to map BAR\n");
+          return -1;
+      }
+
+      fptr = fopen(bootloader_file, "rb");
+      if (!fptr) {
+          printf("failed to read bootloader file\n");
+          return -1;
+      }
+
+      fseek(fptr, 0, SEEK_END);
+      file_size = ftell(fptr);
+      rewind(fptr);
+
+      bootloader_mem = (unsigned char *)malloc(sizeof(char) * file_size);
+      if (!bootloader_mem) {
+          printf("failed to allocate local memory for bootloader file\n");
+          return -1;
+      }
+
+      if (fread(bootloader_mem, 1, file_size, fptr) != file_size) {
+          printf("failed to read bootloader file into local memory\n");
+          return -1;
+      }
+
+      for (i = 0; i < file_size; i++) {
+          *((char *)(bar_map_base) + i) = bootloader_mem[i];
+      }
+
+      *(unsigned int *)(bar_map_base + transfer_completion_offset) = (unsigned int)(load_address);
+
+      if (use_magic_word) {
+          *(unsigned int *)(bar_map_base + transfer_completion_offset + 4) = magic_word;
+          printf("Magic word written for Boot ROM\n");
+      }
+
+      printf("Transferred %s to Endpoint\n", bootloader_file);
+      return 0;
+   }
+
+This program copies the boot image to the PCIe endpoint's memory region and
+writes the necessary control word to signal image transfer completion.
-- 
2.34.1

