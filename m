Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9FA606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 13:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VDUXKOVK;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LLV1IUyI;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=mx7O3Mj+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AAB7060658;
	Tue,  8 Dec 2026 13:15:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BSAf7tEyVSgB; Tue,  8 Dec 2026 13:15:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 943B1605EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796735707;
	b=epfkVJS/i8GyfYG91RuUA4TIRxU8/it7pMvFN7QPHewYSkpnMwmdrcnFVhhdPpI4xfYK
	 eGN3UobaR1zELfcl/7nNl8lelpJT/rn9UEYf/IhCO/xM1Ymjx1kl1CqWdgpecGR4bWY0E
	 HKmrOlAo03qrEKmDNQljuPFc2Q5yq8JPFsGWCdYoDZj76w9fhjkOzVi6iPY6pcgRPOKJL
	 Osriai5n9CK/m3cDvm8M9COB4Pz7tOh1bNZHf6c7AAysZydFJRVJTJ0qM1E9m3xbcx4L7
	 sQqx3NYt3FjlouyF1dNLGXisQQ7ECpG7HoJoln/fawUUlPVpSvbZKyvUIerDH08DjUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796735707;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CIfaZy9hw639JN4QgugzQKgjgHCLpzZITJesDY6Yuwc=;
	b=Bgu/HEjVrhpStHG6QOABKhPfR8r1FN3gY8ODwRSsibCrO9MFIwOTYUngKbYS262wusdr
	 FUrQd7NVt/lw1Lo8ipZff9ikNlnXZIULAORorUbpR60D7PCOvETpnH98CePeIF54c1bEo
	 bD0LW1IXtpdEghxajclq4HucqfsdTpfRYb9y/xD9qeBwexCWwkL8aQeQpDBoDv3OGYOW+
	 4ijU23WPxUoX4OH3KGZRaif0ryLEZi2iy9zXkwaJ40a2XoBI3DmTfJJV7GNrCSMMZDfh7
	 Zn9r+RVPZz6YdMcf2Nhp1nY1TGl/2AH9+XA9X580eTqKyiyx5zMMjdPHJx10I5IkuAg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LLV1IUyI;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=mx7O3Mj+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796735707;
	bh=CIfaZy9hw639JN4QgugzQKgjgHCLpzZITJesDY6Yuwc=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VDUXKOVKxwXYaH1TjE6gV64Mf0MVkHS/ZaxI52FBfE7o/24JuqQWtyJ5eTm27BYqP
	 epqrGI0vTDdqE2oP71J7+Pj0CmL9oEH5p5TjUy/y4v7rXx5mxEzX66XWDVz9X+tVEj
	 EwEI25j3WRvpRfb/uFAFbK3EYM+8IhHxPgUv2T+CXP89E037e4JmLogDVWG9W/rHJn
	 tXV3CXQylFjrsDFyIf4zIdEVUt/aQp8bBG+gRcL8U4Qs1k4AKSz43YuUEt8kTJYyaE
	 cr8S2sqQBS9n7/Es6zQNnXo5SH6gzC9aMu8IMuniTRScFVJ4P1wC0ysLZAaLWz9oFv
	 cHA4p2Iah0Tsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 943B1605EA;
	Tue,  8 Dec 2026 13:15:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 66DDD1C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:15:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 55065605EF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:15:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m6fNhkTQV-w4 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 13:15:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2C2B3605E6
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LLV1IUyI; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=mx7O3Mj+
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2C2B3605E6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:15:04 +0000 (UTC)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8CQkE82364719; Tue, 8 Dec 2026 07:15:02 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint-05-2026; bh=CIfaZy9hw639J
 N4QgugzQKgjgHCLpzZITJesDY6Yuwc=; b=LLV1IUyIf2/VDSzC3GhdGu/pSwxVt
 QC75JuBI7/s5nxLGdUB/Nn2khEkVE2w6XxiMIzrRHYfBxirWjjYZKx2mURrVve5p
 561gfLa4DlL3HNuhEp73HWzTaEsFG51q7JYmFfQywmRLZpf8cnB18O2VftOYwpOs
 qn9IBW+4WYXSbcW1DyrGolp5aYkgKOKN8oLyD/CLQhzEqGj1pOi4uX4BrouAh6Zq
 +S+sxyih45i3V80W8RVmpbjA7enRhGb5z3hMC50QHOBhdkq1Os1BpwVb1ixf1GGG
 JoZAdlu7C4AmFBK/c3NdUYZzDTul3WJwSpLjDbRK+uc0gvQLDdcqm/dOA==
Received: from sj2pr03cu001.outbound.protection.outlook.com
 (mail-westusazon11012044.outbound.protection.outlook.com [52.101.43.44])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4je8gparcq-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:15:02 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CIfaZy9hw639JN4QgugzQKgjgHCLpzZITJesDY6Yuwc=;
 b=mx7O3Mj+mQKoZcVMEGeA1bp71UCHZWAipmYm1ng2CBEVtMFnMCxIaLg6zZwiibzry2Z6pXe+BJqADz+R75yyMh3x0+nAYn86Wu8RoSY7WE5GtRZmwxOHhK5vtGYdxWJd1t7uHgAVx1Ylac85gV9wJotglPgHVgxzlCCRcMITd+4=
Received: from CH0PR03CA0358.namprd03.prod.outlook.com (2603:10b6:610:11a::20)
 by SJ0PR10MB4655.namprd10.prod.outlook.com (2603:10b6:a03:2df::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:14:59 +0000
Received: from DS8PEPF000000DF.namprd05.prod.outlook.com
 (2603:10b6:610:11a:cafe::14) by CH0PR03CA0358.outlook.office365.com
 (2603:10b6:610:11a::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 13:14:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 DS8PEPF000000DF.mail.protection.outlook.com (10.167.23.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 13:14:57 +0000
Received: from DFLE211.ent.ti.com (10.64.6.69) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 07:14:16 -0600
Received: from DFLE214.ent.ti.com (10.64.6.72) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 07:14:16 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 07:14:16 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B8DEBmm1181648;
 Tue, 8 Dec 2026 07:14:12 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <m-chawdhry@ti.com>, <a-nandan@ti.com>,
 <neil.armstrong@linaro.org>, <bb@ti.com>, <b-padhi@ti.com>,
 <ilias.apalodimas@linaro.org>, <vigneshr@ti.com>,
 <marek.vasut+renesas@mailbox.org>
CC: <u-boot@lists.u-boot-project.org>, <a-garg7@ti.com>, <danishanwar@ti.com>, 
 <s-vadapalli@ti.com>
Subject: [PATCH v4 0/4] Add PCIe boot support on TI AM64X SoC
Date: Tue, 8 Dec 2026 18:44:06 +0530
Message-ID: <20261208131410.1155086-1-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DF:EE_|SJ0PR10MB4655:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e233a75-c172-4e7e-278f-08df552d41ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261009223027099003|13003099007;
X-Microsoft-Antispam-Message-Info: eQe+IR7dee09R2oKFnGpjTJ03JtPLeUzpXqntc2HeGqSe3vDFFev6RWYWpgF1h3OGViEI3gTww9udQi0jE4Wc+jGEruRHgcgOIZUGtFecjkd+LmSIDHGveylk0EOMpQ5yiULwxNtpuyykTkfX4WmxdiWy+fLF36WnjdYbDDCtci9fPwtJdKFpVk2mb8wHhCMRbgG/tyEw8/gdZsMevA94TgkXise3Q1HUf5xVlx8GDY8ZEHsZQc1O+/puveCkoyxJjAWtmCkAe/YbLp+nTR9yCaCDHiwX1WPeyA1Gua5g4PhEOK3y8F47+Py0ZeT+8Kr4Zb8samuiOMVe8GjsPVkOwl3D0A4WizmrReGGNacf4bbSIyisveg5AhZYxTNPm5EmNAZEqMfmphzSAZy5ZjtWR6ej4RZzJDy3RrniWpVkfFkYR7IMLV3Tx8RhwRsgep+0IFaw29U1sjGAcrJLE0lu9zkqZhqsLdC4qebecNxTcQKGsxTjQgT3veikJ7AKBWcnqMxwpXD6PYi4GasbD8R+cRl0uZeUxcsmSs67KO50epzoc/waxkAvWIxw2lnz1x085T+EJ8PGqPaEvPTg3s34Tka0Ry0Y9GeDH0FRyw26o7euHI0FX8FR1K5sEqu/eyx0yvsUB+buTyadUkPQ4QeFA==
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261009223027099003)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CyXO1LedmPrHyrRtxod+EplUHPBxUTw9j60LaK5QQyUYMhESw0CrHv2fBLye2PKGvX1Eq3OD6rXioTOtQ7WpHvm7+dY1A8lf3VUhEDtcbmK/RYy6Dqz5h95qF2j2VHfDL7NzCPlROj7I6kw9eu1DVvJFw4DtKMfdXtt+TFYTOJCuNyIQ3rfcoZIefmOag8yrMCYSYuauCuoVx3lJvU0HLfS2Ufgf4kxAdINjV9S/z4RHOgTRqGqM7bC5mIeaGR4hYM1Oyo0/eloJjjXTdrwYAzLEzNAQZVtPnI+jWMRAUpcWQzquO8JBr+PFivu6VM4Mi4Ib0hU44G5M/kln43xWod+EGklya5ria5DmI8F/SHUucGwNJ71kVGMcab2osGQ1+ZUqfayu7kyqH2J3OTw6BKxbIucK5bJKoPsJ6Sl1DCjfSc91kqKnR0X4fzxYybxy
X-Exchange-RoutingPolicyChecked: YLZj51f3xgjNLK6ccUyDf7wiipasrjEY0aJTuplBPDlloAyL5JOBsWJE6Y/dQ6vh07ShY0Wc9VT02Kpo8kuNPlYb47ekkiraEOSYPVk5b7r7tSXFTEozqhNsmuWp1n4oO047DhTPuvN08oQWCWPXKRyvOF/PWiFkITV7xjOcDTabluZC6Ii80KepaDF4vtImlUNdzk7bayhLYpEvb6npxUu/x6BFgsZQ0BvWyo6QnkRTpQRZb2tnsUih8qCT5+OfRSLqpPAAn0tiE1fTddE6KQS4BfUCbg9fagx/wAFs6YAW4Cj3oLKebbqQOhu3W1qRLIGSLL5oNz3fcdyRZYYYGA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:14:57.2703 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e233a75-c172-4e7e-278f-08df552d41ae
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DS8PEPF000000DF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4655
X-Proofpoint-ORIG-GUID: lctRbDtHF4HCFePEWR8xoL3lSUdzHSE0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX2vt55ioDkLOc
 zjE2z0MTQGLYAM2M/5BRr8ukU2g3Z+Cd6aTvMEufZbEXiwzNnuRJ5n1MWHH32zm28v+jn7N+RdV
 /Pvx276ooidijZfMhXNJHtZzRrtVTHpZVneAy2pCGu4hPTsXOdp9RF1gscp1mfAGyAq8gzuAA+U
 Q5mLK5XSp/1lVbVaj7oK+Ycf4t1LlL7UL1HCLDcha+zSoOUAHhint8SSjGjg9qPGc0/YClGHtrD
 cjx/GrHMbp/CvJo76yh6s9Zzbd8tLczla9Q3h6vyOnwfOCnjNiAcMDwbfx4gWRqg+sRhsIBoRwv
 sUk4srAVX8vdNGuyE35PZOuTxNDIGAMhFiHvvTlIXx4fkbZR2EcDXg/Tmih1+60B4HZ9lUrPCxM
 eSustPX/pvZ7O9CNhM6icFBXWExDqwyel9IHtsCuIpYJIyQbGcC9E8GZo1YEQuKXf+gfVIZID6l
 kHkuaE9xwLuVPufaExg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX8V+lYGEQ7qgN
 pQahf02jQXGVNtWrpUGECL9rWSy+RMI8HLj0DPt3XgmcglqXR6dMzaLYJfZbmFVd2s9tm3/wntA
 rV8iBw6Mjwdd3jImGbSj20eJFl/itPY=
X-Proofpoint-GUID: lctRbDtHF4HCFePEWR8xoL3lSUdzHSE0
X-Authority-Analysis: v=2.4 cv=HMNWhYtv c=1 sm=1 tr=0 ts=6b1802d6 cx=c_pps
 a=JJOFz727VvkGy7wKLfv01w==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=K9qL-q2SC88E_y5Jt7wA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series adds support for booting over PCIe on TI AM64X SoC.

AM64X contains single instance of PCIe controller, which can operate in
endpoint mode to support PCIe boot. This series:

- Adds PCIe as a valid boot media for AM64X.
- Enables necessary config options to support PCIe boot.
- Adds the documentation for PCIe boot for AM64x-EVM.

PCIe Boot Logs (J784S4-EVM running Linux as Root-Complex transfers
bootloaders to AM64x-EVM configured for PCIe Boot):
https://gist.github.com/AkshGarg-19/d6b966c6b73aef54e9eefd052b3a45e1

Changes from v3 to v4:
- Removed the PCIe Boot Mode Pins for AM64-SK from the documentation

Changes from v2 to v3:
- Added PCIe boot documentation for AM64x-EVM

v3: https://lore.kernel.org/all/20261208084954.1043485-1-a-garg7@ti.com/
v2: https://lore.kernel.org/all/20250616165638.632089-1-h-salunke@ti.com/

Aksh Garg (1):
  docs: board: ti: Add PCIe boot documentation for AM64x EVM

Hrushikesh Salunke (3):
  arm: mach-k3: am64x: Add PCIe device as a boot media
  configs: am64x_evm_r5_defconfig: Enable configs for PCIe boot
  configs: am64x_evm_a53_defconfig: Enable configs for PCIe boot

 arch/arm/mach-k3/am64x/boot.c        |   3 +
 configs/am64x_evm_a53_defconfig      |   7 +
 configs/am64x_evm_r5_defconfig       |   8 +
 doc/board/ti/am64x_evm.rst           |  87 +++++++++++
 doc/board/ti/j784s4_evm.rst          | 212 +-------------------------
 doc/board/ti/k3-pcie-boot-common.rst | 219 +++++++++++++++++++++++++++
 6 files changed, 325 insertions(+), 211 deletions(-)
 create mode 100644 doc/board/ti/k3-pcie-boot-common.rst

-- 
2.34.1

