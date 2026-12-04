Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7756606A683
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nGQ8hiQO;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UKTczf5X;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=D3ffj0SO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8560660E42;
	Fri,  4 Dec 2026 10:56:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ij44Pkqvr42m; Fri,  4 Dec 2026 10:56:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BBF7A615F8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796381801;
	b=Mg2FxtrIBxoCT5A1suc8xouwiqCRQMONvUGlhN+8j+y2UeKERjIy8wKPFyk4kVKZNSK7
	 gD4/igKjcgFAkTMYQbVMkbOHAzSFN2LUA3pWiOgW2ihYrPltbOJQd9taJHJZxMXgIUVaW
	 4cgUxI7EoVh4s8Dkp6tqnkAAqxCuyydCAZWFiujl+nGFiHdZnF0cvQyjK12MwV5z0coMf
	 KHyBjbnJ1e2yPfEAv9AKF22pqMUAUshpDCNvqWWDEQ9pcN5yjTbvLxbvugIaRBRpz9w24
	 1SfcxgZOUhgD12P5Lm5Z6UgRQt61YUxrZ9MyXE/tnhV451618MiFj7remxk8tWi8tBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796381801;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gOVj3unvHfPmc+qCkjYiEyHymqk7NLjpX+lRTA51cas=;
	b=QmlXKwv5Y4qgePQnHhsG8N0MfYG06NODu4z8SKKMiFFQHvZEajUrMdb5inwPSNGB6rzO
	 IcXjBHbYA+kzJXEKWCw3U70Yi+p8U7Es6L9oiwk43PMvBBT82nU+07jZ+08XmtXv1Ei1T
	 84vl7FSsBoFrSsN/0Lw+zocMMKY209HIefcF87Cefm74zpjcuoy/IYfc0KXL9dAyia78a
	 j9m25pAH/Wnpscop7SgW02Dc4wq/y2NZzK6iwVh6sxnTkc2BaPKy2U372K6DDS9DLX/NJ
	 VW3D04u6GRqEPFPqvK6Nj3Z317BWMqgaNMbwdD1qujgGifnENi+/s3WodV8/3ymXq9A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UKTczf5X;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=D3ffj0SO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796381801;
	bh=gOVj3unvHfPmc+qCkjYiEyHymqk7NLjpX+lRTA51cas=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nGQ8hiQOp0MH2XgVyBlvlwuIMG3r1MRMki1jwU4AXfVX8uCrIS5hMuqzUlda3QXx5
	 /H8qOnRf3zgasLaltX9JH4Aj80WEA4nzcYUlC/bxt3rJjqsF8+gGXr0JjahX06rbAY
	 xBtVNKmEbCf37H1JISQtOvzGTLrVNOkEFo1tf/ogBKAEUO2yL+vNCFpPWVSdI9EyM2
	 6H5Ve4hjESCbbOqJHMFa+ZLyTiDX59YadxKG0bCS22kFNZNdalki2VKn946ls4VS4M
	 3Unl9nram8J4ztxCfA72fi3YK+G4mNRZO5R1OHUwVUCe+/9OYSWTiCNkQMsFjn+5QM
	 2KDvtHo9asdiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBF7A615F8;
	Fri,  4 Dec 2026 10:56:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 446ADE0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:56:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2AA7F615F8
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:56:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2G7vyY9VH_iM for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 10:56:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0107260E42
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UKTczf5X; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=D3ffj0SO
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0107260E42
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:56:38 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4ADSFo4075783; Fri, 4 Dec 2026 04:56:37 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=gOVj3unvHfPmc+qCkjYiEyHymqk7NLjpX+lRTA51c
 as=; b=UKTczf5XpAi59yU4t7uV+NYSrK1UPLUXu/df1Hhsjntk2SUMOi/TwAfb6
 0MJ8VmI3CXS53oJXOyfLKm+NlWbCozWGdkhFMJdIOjuBM7Xd/Azdx435IsQ4oAwM
 7UBCteWnnAp6I1a8V/v/WsUqIhwm8/kkLfN2n8gSv9I02qwuaWrKxbVwVBTizTqc
 lziE7FpBpDPfqwhd33cmZrd6c1DjiqlrI+eRVzieAvKKdq4xAsW9jNW5quPQ8t5J
 evTJpgmbK3EIFa/fBhwoJ6qpnmcAzYbC5p0/EypBMAlI6+cH5hMSBX+rOvsxlHi4
 eIFmANg2mfClykCO3oGkcXQOLZ8aw==
Received: from co1pr03cu002.outbound.protection.outlook.com
 (mail-westus2azon11010034.outbound.protection.outlook.com [52.101.46.34])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jbq9s9e6h-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 04 Dec 2026 04:56:36 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gOVj3unvHfPmc+qCkjYiEyHymqk7NLjpX+lRTA51cas=;
 b=D3ffj0SObAPo8wpfbCsthJ2WYoT2GjLK/Zryl1mAWZnwjAsiiEUM1ewpBvSZ0fJAtRtoKzxSAcqHXb1Tv5EyrrFbGf8rFjonYzNde1QCK/1ra/F7qVg4vGkHoDCq1+7ySZl9u/vJdAt+pFo8CRxmm3O3K4zYY728mxtdyPdunlI=
Received: from BN9P222CA0027.NAMP222.PROD.OUTLOOK.COM (2603:10b6:408:10c::32)
 by CH2PR10MB4344.namprd10.prod.outlook.com (2603:10b6:610:af::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:56:33 +0000
Received: from BN2PEPF0000A893.namprd04.prod.outlook.com
 (2603:10b6:408:10c:cafe::36) by BN9P222CA0027.outlook.office365.com
 (2603:10b6:408:10c::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:56:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BN2PEPF0000A893.mail.protection.outlook.com (10.167.248.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:56:32 +0000
Received: from DFLE200.ent.ti.com (10.64.6.58) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 04:55:54 -0600
Received: from DFLE211.ent.ti.com (10.64.6.69) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 04:55:54 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 04:55:54 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B4AtnV1427281;
 Fri, 4 Dec 2026 04:55:52 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <u-boot@lists.u-boot-project.org>
CC: <s-vadapalli@ti.com>, <danishanwar@ti.com>, <u-kumar1@ti.com>,
 <a-garg7@ti.com>
Subject: [PATCH 1/2] phy: cadence: Add optional auto-probe support for Sierra
 PHY
Date: Fri, 4 Dec 2026 16:25:48 +0530
Message-ID: <20261204105549.667127-2-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204105549.667127-1-a-garg7@ti.com>
References: <20261204105549.667127-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A893:EE_|CH2PR10MB4344:EE_
X-MS-Office365-Filtering-Correlation-Id: ef42ebd7-8cc6-4b12-84a7-08df51f541cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|36860700016|1800799024|18002099003|6133799003|261009223027099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: 2Tt8km9PikmMMC5CYeBCTIY7YsvjNfeImIetMQMwrQr3uyxSoYaNLht3LD/aJduqE8jhhrBzDfMp+Fi484FnHJTx74pXNa7C5+35BWGbBEHbYKo6jg1vfvjhRX0h8cSjsmbG+A72RW/mNHOkz2BzMygnk2WQiS75PCUdC+lYGV8WaNvrifH5/WnTdgLCMQawspgd3FWHxPs/9/myAkLgYqL2YUY5M490UJmR5ZRoOh/2uR6mZtJe29x43tyjiZUTreldykbJE9OJN4x9uMidQeMop3YYqsu4Vi8X06yyL60F8lhEI93GYAfF4Ldo3QDYs9yfhge2vI9ZzE7zWelocM2T6uKRN6+YZUNz4nbHRkc8pR17TXAowlbAYajW2slagSM2E9gwwEOjtmQCKXtZHTP0TnaZJTEfXP44XGwLcl4EaDJFd4pHlH16UC3K+tehp7TbMKWf2sPaktcWwLV9+paZAC5kFMsRLgzmS1mqZxiSSG4Bp3fM03yEQcfptcijUhmKVjsc4+8SEtkr7eBtRLGU+qNfPJyISl2XGyoqZKifybq5Nkf4BoKgTxAjXkob37Y8KvAbaz7Y/rkOpQkFJU4TcHNriYZbosqEeaQr9iYo88KS+pwh8to5uWaZg3IF5RVOUetd5SnXjcQbC85YXGbTblYy8MrZD9gmTO8+I2vX+46FPPH+kXjyu2GB4Hpg
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(36860700016)(1800799024)(18002099003)(6133799003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JDKNU23w+KexUVdABngIQvEgEuy2VpVwC2e8x9B39zogtdNjKZbOkuDJhW+GrIgwdZ1jQLspQOHdEduLuJ7BeE0oFGp2mXO03f4JyL4YgUN/0x2ZbP+rp/Ltk70xgxeehAgHnelTQDNkg4J6dnbklNzChiFEyL8M/Di6Atn+TqyHqPsLivgJmkCKSDEbVLit7b/RSNlK0JKkOAFFS2O8nF5w87B6gKANj2G9Ta+u2WYjC2teXFjIr23BgaaHmkvw6SClyLeCT6hj2txblDMKFo0KWufD9K7LeYrPC9OYQvV7vIiMbsWhokylmf1ROgM/raw+j6Sfyjp/LcTyXoZT7oBpFwh34p90nJ+N5iyho/OVss8GLCbxqCpwYmTFIP36QUSY7dmzHIchaatS/3lVxPQ72H2AUuGlHeMtg+WUHDUmKEWkFcF1T6nBNPMZ2inF
X-Exchange-RoutingPolicyChecked: hYzDtDfeEGIvoIqJ+q2eT6q/6/maDGNQEHMJiMChdW+Vix+b9USu5x3QyKlqKw1yr8RoKZoKeT+JmPLit3AOU4VvKdFKXQfWoj2M10FTlNDVzL87G7w37n4fcqfssTCVIUHas5QTYtG4t5MRg5lUqenGMy5hMFUH66vpNSSdtmK+LFVg+gM1vuB2xnH8g8nVJqowxiHEDhEkI1z/NVX4sS+zujJzllpjnMFMHTmFH4uhx+JKM/4x6i2CU/7gCiZk8rnrlLzbyABM0dQgT51hynLukyFTZVVtdZ/6elBpq11vI6qxqzXcA1ZhBefLldlcO//7T/KrR8tXVZJvHnfYdg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:56:32.1440 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ef42ebd7-8cc6-4b12-84a7-08df51f541cb
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A893.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR10MB4344
X-Authority-Analysis: v=2.4 cv=Velir1p9 c=1 sm=1 tr=0 ts=6b129c64 cx=c_pps
 a=VZSJMqPseUw/+4g/T0Awdw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=SMltLkePBtFRoqvGqzkA:9
X-Proofpoint-ORIG-GUID: 90YQFldA39z2LCICJWHo3ufgboniA5aj
X-Proofpoint-GUID: 90YQFldA39z2LCICJWHo3ufgboniA5aj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MyBTYWx0ZWRfX0rkDJ8pP3Nug
 1DZgJRBfSf7E1yyAokKriUUuemn1p4SMOgSfDKeisCUIBtQMERQlEvyBZU4bVCI/n73k8oWqf0k
 fjeaxv7kChiljnQ6CYzIiknnGC1ojjIXjgt34MJYtgrra/Q5qXe397pJzE+aTeggnT8syTbXYGR
 m+FRzwUCKw4SbUnejoUx8TKNCEEKtWawMT9MDmHvmt7IAjkG5+xBiGvj1WYmivMQe2+UvmZiu2N
 5XftHR9RFgZwO+YWfAC0DPxKSRKX/LanXofVO4pUAsIKp8GDa9CO7Mq8dW4WcJ1esbdITOcjjGE
 tNNNcLC/wT3VN7y4cd/PXtiJdoBcdtAGgPxawnby52ea4wxmz5mnOTM2eaJS6vwmShduKitW+sP
 /pbnp27QLddkrC9jiiEEWb6qhFxT+DZBJHD7lpALMTht5G74oy+qlOF3UfpH4+k8t4w6v8b/tWP
 IRvc2wSg0F9h1SeyxIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MyBTYWx0ZWRfX+osS/O0RDo9Y
 RBpotTr8Z/s4cNGP/JmSKWtiO16zdpGT5rGAD0a42LyCyF4lgw8WnCxqYMdkUEXcTBXe59fVSDu
 z02IeZD0CvV1vx7ISq7SfYy9fMrWo8c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 spamscore=0
 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040043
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

Add PHY_CADENCE_SIERRA_AUTO_PROBE configuration option to support
auto-probe of the Cadence Sierra PHY driver after binding. When enabled,
it sets DM_FLAG_PROBE_AFTER_BIND to ensure the Sierra PHY is probed and
configured immediately after binding for the boards that require U-Boot
to configure the PHY unconditionally for use by the Operating System and
other runtime entities that boots later.

Signed-off-by: Aksh Garg <a-garg7@ti.com>
---
 drivers/phy/cadence/Kconfig              |  7 +++++++
 drivers/phy/cadence/phy-cadence-sierra.c | 26 ++++++++++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/drivers/phy/cadence/Kconfig b/drivers/phy/cadence/Kconfig
index f86b6cf55131..05ea8985cf04 100644
--- a/drivers/phy/cadence/Kconfig
+++ b/drivers/phy/cadence/Kconfig
@@ -4,6 +4,13 @@ config PHY_CADENCE_SIERRA
 	help
 	  Enable this to support the Cadence Sierra PHY driver
 
+config PHY_CADENCE_SIERRA_AUTO_PROBE
+	bool "Auto-probe Cadence Sierra PHY Driver after Binding"
+	depends on PHY_CADENCE_SIERRA
+	help
+	  Enable this to auto-probe the Cadence Sierra PHY driver
+	  after binding.
+
 config PHY_CADENCE_TORRENT
 	bool "Cadence Torrent PHY Driver"
 	depends on DM_RESET
diff --git a/drivers/phy/cadence/phy-cadence-sierra.c b/drivers/phy/cadence/phy-cadence-sierra.c
index 9f8a6d8d43d0..d613ee48c05a 100644
--- a/drivers/phy/cadence/phy-cadence-sierra.c
+++ b/drivers/phy/cadence/phy-cadence-sierra.c
@@ -559,6 +559,14 @@ static const struct clk_ops cdns_sierra_pll_mux_ops = {
 	.set_parent = cdns_sierra_pll_mux_set_parent,
 };
 
+static int cdns_sierra_pll_mux_bind(struct udevice *dev)
+{
+	if (IS_ENABLED(CONFIG_PHY_CADENCE_SIERRA_AUTO_PROBE))
+		dev_or_flags(dev, DM_FLAG_PROBE_AFTER_BIND);
+
+	return 0;
+}
+
 static int cdns_sierra_pll_mux_probe(struct udevice *dev)
 {
 	struct cdns_sierra_pll_mux *priv = dev_get_priv(dev);
@@ -589,6 +597,7 @@ U_BOOT_DRIVER(cdns_sierra_pll_mux_clk) = {
 	.priv_auto		= sizeof(struct cdns_sierra_pll_mux),
 	.ops			= &cdns_sierra_pll_mux_ops,
 	.probe			= cdns_sierra_pll_mux_probe,
+	.bind			= cdns_sierra_pll_mux_bind,
 	.plat_auto		= sizeof(struct cdns_sierra_pll_mux_sel) * SIERRA_NUM_CMN_PLLC,
 };
 
@@ -1013,6 +1022,22 @@ static int cdns_sierra_phy_bind(struct udevice *dev)
 		}
 	}
 
+	/*
+	 * Make sure that the Cadence Sierra PHY driver gets probed
+	 * after binding, for the boards that require U-Boot to
+	 * configure the PHY unconditionally.
+	 */
+	if (IS_ENABLED(CONFIG_PHY_CADENCE_SIERRA_AUTO_PROBE))
+		dev_or_flags(dev, DM_FLAG_PROBE_AFTER_BIND);
+
+	return 0;
+}
+
+static int cdns_sierra_link_bind(struct udevice *dev)
+{
+	if (IS_ENABLED(CONFIG_PHY_CADENCE_SIERRA_AUTO_PROBE))
+		dev_or_flags(dev, DM_FLAG_PROBE_AFTER_BIND);
+
 	return 0;
 }
 
@@ -1055,6 +1080,7 @@ U_BOOT_DRIVER(sierra_phy_link) = {
 	.name		= "sierra_phy_link",
 	.id		= UCLASS_PHY,
 	.probe		= cdns_sierra_link_probe,
+	.bind		= cdns_sierra_link_bind,
 	.ops		= &ops,
 	.priv_auto	= sizeof(struct cdns_sierra_inst),
 };
-- 
2.34.1

