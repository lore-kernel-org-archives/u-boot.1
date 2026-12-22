Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386E1606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 12:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Mzqp0Tfe;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=FvM8krzh;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=QgyYR192
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 05C60608A3;
	Tue, 22 Dec 2026 12:48:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lx_FXMLEbbqo; Tue, 22 Dec 2026 12:48:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 45E9F608AF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797943714;
	b=jNVLBkZeE7PXq9COmRexODUOW7gUb9ScLGgwnTo/K5vnuWkcvkTfmswfGLH9zyeDtDxW
	 ShGS+gHx+i2VkxCTXV/CfSfEPaX8aOq4cYLpI47D6VQ4/ii0GRlNdskW9oZKCHXffFfsO
	 Q4d0cPk8J00fkVU8AbnPzQWsfBL16XrlGKdfEJaY73Epjy8KS1CJHwOPqodnnMhow2n5G
	 cb/G7RIr9eKCXfnRl7uJdN3WjoSNirpErgUx8Y1YIKVYcfZR46lJFrsPegsSMmih4Pzk/
	 yKuOfuIOdZZRk37y3uq82IPjLsj5gIzBzbL1/5i0hBqxlyMfY0nOMEDqhMvrGgFYzcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797943714;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FYpGKprBTn2FyEtkbMfwfue+8xQchIS9Xyd0sLordGY=;
	b=Yvgf6+/ck0KYhdi2BsN+465bYExwKpG4b9k1KPwmXZ1s7zfvrRnqxBvXsZT8sVg9EF2O
	 +fK5PyxH5ZTdtGwm06e6XUlZbW99OzLaatz79lfltwLDJBxy+cjiFJO4q5TVN7T+rha0g
	 DIIUQrHcsPTLB4WEyoCRL/oDGqOovgmUsPZIuRQV3KPoTnY4I4ZJCz8MXxNQd0lG3ujxT
	 K6Eo1F2VhONK1mV9td+kVt6NGKlq1iSuNp6D5PW5mx6HxphA/6qSuUAU+KJs/WkWz194Q
	 gw/fzr5QEvVvW+vBIrkt3yOnhGo0bVFj14SatzTzOd1yDSar9JiPW+DSKV55/uUlEjA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=FvM8krzh;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=QgyYR192;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797943714;
	bh=FYpGKprBTn2FyEtkbMfwfue+8xQchIS9Xyd0sLordGY=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Mzqp0Tfe7UjTgXd76WVpNtorK7tc4g5d6Vc0fPsgMy2nc87A6gDq1zBzwhtgU9SWY
	 KWJ0dazliYyIKuj4oPfg4wsM4Oj9BdehOBKKhgratHg2UORWauV+/Amd8RlBVMRXId
	 s3NDZ9tdnLljdMwiXvYfM+tvQCsXwvsV+G4nin9ra0hj/OcA94l9AVRAaSYXy1esMw
	 x6wLZMIhMmST6SEqNfqGKAEfY4YTkH+FvLaaINoFgejTX4ATwJLXVTHEj6zQhvae0N
	 4BpQJYtGy28qkN7K8ghhggykoPJfRK4VWnJMctEoTe1ONW1PTotQRTgkXifvt1Ymh6
	 UTxSVTVeqbutw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 45E9F608AF;
	Tue, 22 Dec 2026 12:48:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9630F1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:48:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8834D608AF
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:48:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qcyj6K4dJev2 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 12:48:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 16C72608D4
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=FvM8krzh; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=QgyYR192
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 16C72608D4
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:48:30 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMCaSpM4010085; Tue, 22 Dec 2026 06:48:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=FYpGKprBTn2FyEtkbMfwfue+8xQchIS9Xyd0sLord
 GY=; b=FvM8krzhCJhDMqshLL0eVWvo0VJZfKLohkpDouM1C0O6gwVsbeH/GLtUB
 lC9uYGrT1EurCK3YimG9K756B+ZzDH5ctCikg+oFMriR5HZ5YaG+1ILlxvfwfCmG
 7+oq5R+ifBaSW6qqu8A6d39jRsOnugpZut5ziwaT5MV16rViRNi0xvPoh3nGRWu+
 XAzDF36sz6euUgJ7b1SfWBBiitlUSgEQeDcKzD6vaNE2GFATARPHHBlPxS+9QkLA
 pKTXWd+pm1cL6jVuHtkJTNVRVqPA0ZSakBAdAhQvhXRcNl/zh0TjnYUdRnbuheXI
 xavDAC6X/UXHp4F9R7nXddAUQ1S5A==
Received: from ph0pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11011028.outbound.protection.outlook.com [40.107.208.28])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7sa49-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 06:48:28 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FYpGKprBTn2FyEtkbMfwfue+8xQchIS9Xyd0sLordGY=;
 b=QgyYR192UX0wb9ZzSJFLgWuU7kPrZcvGQk6cJKQykegSdrRvmnkKBeDhs688R+O+mc+fBVTV8gii1ApU6UpqzLTxlc9SZKtlM/Yi8Lvwv8lzG5+YrCINZ+ru0fdypKRlXiqil+m+4rwtnWJgy0JgmWtiCv3peI/8Llml0gLH/lg=
Received: from CH2PR19CA0023.namprd19.prod.outlook.com (2603:10b6:610:4d::33)
 by LV0PR10MB998146.namprd10.prod.outlook.com (2603:10b6:408:391::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 22 Dec
 2026 12:48:26 +0000
Received: from BN3PEPF00022BC6.namprd05.prod.outlook.com
 (2603:10b6:610:4d:cafe::93) by CH2PR19CA0023.outlook.office365.com
 (2603:10b6:610:4d::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 12:48:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN3PEPF00022BC6.mail.protection.outlook.com (10.167.248.219) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 12:48:25 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 06:48:04 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 06:48:04 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 06:48:04 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMClu0V3099977;
 Tue, 22 Dec 2026 06:48:02 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <m-chawdhry@ti.com>, <neil.armstrong@linaro.org>
CC: <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>, <a-garg7@ti.com>
Subject: [PATCH 2/2] configs: am68_sk_a72_defconfig: Enable configs for PCIe
 Endpoint mode
Date: Tue, 22 Dec 2026 18:17:55 +0530
Message-ID: <20261222124755.2395174-3-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222124755.2395174-1-a-garg7@ti.com>
References: <20261222124755.2395174-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC6:EE_|LV0PR10MB998146:EE_
X-MS-Office365-Filtering-Correlation-Id: 5cf4db1f-13e8-4747-4942-08df6029de6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|36860700016|82310400026|1800799024|10067099003|261009220027099003|261009221727099003|261009221227099003|261021121427099003|261009223027099003|261009223327099003|261102123227099003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: r912DZCck4mRecqj5NSVfMVpK+oWxS0V5a7GUUi/Oysvo7C+5NzQ2a2X2AuGwyxynwVsLepNSgeZHbq/85yLHdFGyrTr9QnswnmpsP6nzsgdNrw55B4K83gnkElx39TbqC62hw+91SqgSdoj6eQPnJfQ6L/vUL3wX7SeBtBmnxTKGdnCa6ZUh+HwiKENN3Q9/NE9Bo/Gt2HZnCZpBine5Q0ayAywF8Bf17uSTaHUYYu/ZUHntNVJ37lnTA9cTlcvX8cPhs908UU3M0O0evhYanRRMohkeeBU1cA5AqTaiTAGsMQ57mx+qD2HwhyO9THPAW24wr2PwXZ8YRdaTJEG6KPpV42aSB5zm2pTj5w5q4TLvCr7xUEQNkoDwE/1+DGgaH7t7jH/Y9SlYqg7NIwNUlALbxc1kZbCjIx5sVDFhjXARQmb2rTmcFRD5cAps/5G6fSrCjdOw4TYekHwnMy/RaFhJOCmbAAkyOa97SYVA/SS3YcGaUt8KaulwJPlytcToRYxItjM6Sv57ADcC7d/uTbYJ0P8F88vSpoeQ/K+Pz4NPkKv9YD/188n9Eto7QNutUHhNY7jFmL+EkKarnmiICfs6L6AUVqIsahVrIeuhTrLoh/RBVdKX7yDYorWdCz0h+wRHrzG4sX1AIgsWDrLEDSfFVIX2Bf1A/oPrUhVYGxlCgKeu7EIe4iiUiY+FAvGOWYvSooMMO2Ix5lURROAFA==
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(36860700016)(82310400026)(1800799024)(10067099003)(261009220027099003)(261009221727099003)(261009221227099003)(261021121427099003)(261009223027099003)(261009223327099003)(261102123227099003)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 79tMHuPqPc5LRXIwnK6IGQ+ZywlOJjJg7iFnMj/t3IJVddmzRVav3nJYQsXAAqNZRLwPwxUVVsBWHnADTR0GgG2srPvqbMpxKdbZmV+c6VPUOnd+SoLSowtr4fAMbs4PS2RSESgJPN9udJy4dz+4XOTl8+57y4WC7f4Jn4QIQOZ1C3SJq35V62O8yOisV2KygND4MdIT8LlfuQ/84uNYzSyrcc3wFNjRI45I8/weFKgPEe9KQeffHwuRG234cfKn0fvo+zktanJUGmWyV7fFgW3Qzke8xRPemkxD+YiqTsyrDYsWzNtANB7ojbnNo3eHafFyFTKbhN50v231ZIBKGSYrc/B5Y3U4N+S5e+0iVSg0OuFOHs2lS08IMX1EzjJDYiVlxf6KFmiBcaSZDa2zw/y8YIIpqdoVHzeL7uq451BGg3KPYB2+9dA1IiHOGni3
X-Exchange-RoutingPolicyChecked: VRq0y0c0gJ/O9iaOMcKufBGi+1bLbjKnG8tK5dERZA/I5ll6vJ5YGZ2iUHxXS9WVE9aXhpPX4FoBg425sXELZtZYf6OlokpjSj6iiQioi34uT5FA+/B9XqFfhdQg61fFQAAdg/6w9bC3ssDPCozjKMB1Ff5a1ZXg7Dpmu3e7VDvo7EHwzayn/J5wZZr1jq6Gp0vpcnkEeAqcqV/WxUsxXABIa1CjDbinQjlz65Ho+R8VdKFjTpirV0InnJyZfId9kmeLPJRynnyj77v7T7iXYu1PC/RTdCPmBmk27Rvbt7DC8+pMqBIRZCAKe+h0DnDG9Mhokv7Noauyy/D314N1Ug==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:48:25.0464 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cf4db1f-13e8-4747-4942-08df6029de6e
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BC6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR10MB998146
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX4nL4VaVC8Yqc
 mj+6NmO6deE0ssAv5hNmOzp6ACF5ujHv9H4IG7AX28JByLr2tNUT3OxLAObzj1MBOQbkOr9YHIs
 HLVbUux4cUIqv3mvbGRAtuI2d3hiqdvqZPvYYoYhFhM4ixnY5ef5DQf95nQI//hQigTsQddM+8z
 kL0/dKl3to+SatPFMFnlPMscS39xlFMX0qSvqHoLpG1awTRR9UAo6N3jWKw2wuZ+dg4GDhj4Blw
 YUuFXclVqGLYUBeNKvOBbnuvGi7igyl/cP+xx+N6gGj3UiUMYXqZg/ZC0TsT/UHu2XZMRyrwBxT
 Twk7STv3GwCb/63VAR8pXTZah7DGIVYrY8n2wvEzu3nPj01yB/6RzieZfS+1lvf+Q7donXtsycS
 SXX/EvB1WkA/MXJqq6AqHI7bUtzq7G6FTsucAJumDy8mUOTf/MZWvOOfzciWXuG7ky0Ug0Qu7R5
 jX7jFVbTWruhTn+jOsQ==
X-Proofpoint-ORIG-GUID: _-G5Y2Y1wqUx8IJ9YQDrKQOTQykA_E15
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX2S1B30VJHCLW
 brkZtOQ6V/5JGfOMnifFt93ZVueY/T3jS5CPqOxj/HDXlJ9vmiA+yvHyMpCuWZZmMfd2dWTYGng
 wrUXVhAwMlGSl26SrgE8jDuaLICBniI=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2a719c cx=c_pps
 a=r8gZD2gelFFA3OdVKTiE/Q==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=9Hz52_xXK4GNOIVWwhYA:9
X-Proofpoint-GUID: _-G5Y2Y1wqUx8IJ9YQDrKQOTQykA_E15
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220034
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

TI's AM68 SoC has a single instance of PCIe Controller namely PCIe1, which
is Cadence PCIe Controller. Enable corresponding configs to support PCIe
Endpoint mode of operation on this instance.

Signed-off-by: Aksh Garg <a-garg7@ti.com>
---
 configs/am68_sk_a72_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/am68_sk_a72_defconfig b/configs/am68_sk_a72_defconfig
index e750614ba302..9ce0f105b26b 100644
--- a/configs/am68_sk_a72_defconfig
+++ b/configs/am68_sk_a72_defconfig
@@ -8,3 +8,5 @@ CONFIG_TARGET_J721S2_A72_EVM=y
 CONFIG_SPL_OF_LIST="ti/k3-am68-sk-base-board"
 CONFIG_DEFAULT_DEVICE_TREE="ti/k3-am68-sk-base-board"
 CONFIG_OF_LIST="ti/k3-am68-sk-base-board"
+CONFIG_PCI_ENDPOINT=y
+CONFIG_PCIE_CDNS_TI_EP=y
-- 
2.34.1

