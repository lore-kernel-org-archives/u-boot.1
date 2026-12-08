Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDE8606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 13:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qi5W8t9V;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=NhThLMyV;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Dq4bErKa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 649724057B;
	Tue,  8 Dec 2026 13:14:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y5vMDZocOTb3; Tue,  8 Dec 2026 13:14:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9F26A40572
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796735696;
	b=GkxCH0sZZV3RJ5u06OmlgFlvTQcKGjOrRDEFCy25TiSjTUgCC7nyWbHhq/PeEUYw7bMt
	 hrSw59fs1lvnCal/4ZYwHSCIeIP/Xhf68e+uj51WDYrfVJ5mnfc+r1cjRp7IrBUPWTfHY
	 gHrCDOTuNmSUTRAU41cQA+7o7wSgbQEc5sNFX21jV7oYoXgu/OKe0xIXJvzzdo69vWgoe
	 vAkzHuLUwNY3UGGRHz8Ltvx0WboaP9Uwj6O32VRuMrNEyHJjdHwWGIz+VMTe8R/qKHqea
	 IFfPeOwUfFWLcjZbI/iF3hBnNCyx0n49tpqzg3LDNUYCVkPHCuF/gSB/t4nFmSJhmvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796735696;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wMIMOq+l8p3dHVQ+FmzrXdQYDj3YHfql4gMAX+1n5Ag=;
	b=Mw8WcNYEw17DKzFT13xeyxsJM1J+BcmbZqD92pJCvDWXzbdoIhljoSuIWUslmTmugQkq
	 /0xzSHyhGtmdvar4BHKCVJzdIonY7DTdLDQ7/D+ieNSBFTKb+gTLH+Ee5Nxnw+0EAdMKZ
	 TtnupNPdZlVNPaIEcjFP1xM4RerWMbs5EK/4kuRlLygIyQ0btMM1VYjdK4H6MNVlNIljd
	 x3sxxto5jSQ/dMGaCF8fbdSxlOEotc7iCMHgBwJ46U+wGbT6gd9wM5C3r6O9rcP7+W7fH
	 vVgTaw295uLe4tby4rS+mkg8ZWCDAE56aFPZ4ZOEA95IIJj/R4hRo/b71FOPE4lsgYA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=NhThLMyV;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Dq4bErKa;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796735696;
	bh=wMIMOq+l8p3dHVQ+FmzrXdQYDj3YHfql4gMAX+1n5Ag=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qi5W8t9Vhb0pYWc2+k0jlUHHpyTfrU8NxzEmoK9n1y1WONyVDkFd9v9hox4Al0plV
	 5HTWVGW5duGrfN97PAubyudhky3wvc4j8YZHxDpEQEN8WoQdBd+ZPcv/bPCiSmmkHh
	 spHccetCKa1MELlOjzmk9CbBA3DtbqKVgzTJBoL4h0hRBwA67sWLt3/5Ia8leTTbYL
	 vrRIhoJFsuGPOpqYTWx0+EQ4xyQ8D1tSf+cUyqsjpLJG6Pb+OtDC35bPP89W3fn6E8
	 Uo/K3dpaL5/Jl9d09HVZHEpWN6YFZvNrgbbxSlsXhkdsoCus65K8GbIhz3hL9oOo3F
	 zuPLp3VC/O+0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F26A40572;
	Tue,  8 Dec 2026 13:14:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C06A937D
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:14:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A694C40572
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:14:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lIWPDjZWHDEp for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 13:14:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1436A4055F
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=NhThLMyV; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=Dq4bErKa
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1436A4055F
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:14:51 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQaFs1842975;
 Tue, 8 Dec 2026 07:14:49 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=wMIMOq+l8p3dHVQ+FmzrXdQYDj3YHfql4gMAX+1n5
 Ag=; b=NhThLMyVJPVoO+qZOY4yLzmugr5u3IShFu5k7DfGFUoV5VHPmsW56QIEY
 ZUcq+qqhGt7jd8Ub8LEU/2CZHidUOWEoJ9hq0K4gCVFIrUboRZ8MpQNFL6aaB0SA
 cFOx/U2jpRsmbWCxC9p+ImxvL1Y0E0b8XQK8T7MgIA10s0sIRmuI+0KYRVnK9MUk
 stYnYpwAOhfCGfWoumhpD+1te8xmKNSeCtys89wblMTILl0tJ/tAT9Og3JiRxsX/
 179WuVmK8V7ZgMUlAsVaaKC+3B9ydDZ83/WlzxBsutJb/JvyMrLLi/glOtOMhShZ
 SpKHTQ1Aew/M13KeJRbroNowGl2uA==
Received: from bl0pr03cu003.outbound.protection.outlook.com
 (mail-eastusazon11012044.outbound.protection.outlook.com [52.101.53.44])
 by m0384305.ppops.net (PPS) with ESMTPS id 4je8cwardu-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:14:49 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wMIMOq+l8p3dHVQ+FmzrXdQYDj3YHfql4gMAX+1n5Ag=;
 b=Dq4bErKaPhvkOtqkYfJvr4HIpTnUJPlor2gG25rpUdioCa0fiqE3TmWUyW7GfGOXwxFtb5FR6vkMMOvYK5taPGV3H2bZAb7whrscBAJsJu6WmGzgL6xTdX6UxpQ2PfUN97LkAfCi+yurz4kQzZxtR9rxKkACnQpEqcJqWcQRq10=
Received: from CH2PR02CA0018.namprd02.prod.outlook.com (2603:10b6:610:4e::28)
 by IA0PR10MB7327.namprd10.prod.outlook.com (2603:10b6:208:40e::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:14:44 +0000
Received: from CH2PEPF000166C4.namprd04.prod.outlook.com
 (2603:10b6:610:4e:cafe::9f) by CH2PR02CA0018.outlook.office365.com
 (2603:10b6:610:4e::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 13:14:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CH2PEPF000166C4.mail.protection.outlook.com (10.167.244.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 13:14:44 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 07:14:24 -0600
Received: from DLEE207.ent.ti.com (157.170.170.95) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 07:14:23 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 07:14:23 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B8DEBmo1181648;
 Tue, 8 Dec 2026 07:14:20 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <m-chawdhry@ti.com>, <a-nandan@ti.com>,
 <neil.armstrong@linaro.org>, <bb@ti.com>, <b-padhi@ti.com>,
 <ilias.apalodimas@linaro.org>, <vigneshr@ti.com>,
 <marek.vasut+renesas@mailbox.org>
CC: <u-boot@lists.u-boot-project.org>, <a-garg7@ti.com>, <danishanwar@ti.com>, 
 <s-vadapalli@ti.com>
Subject: [PATCH v4 2/4] configs: am64x_evm_r5_defconfig: Enable configs for
 PCIe boot
Date: Tue, 8 Dec 2026 18:44:08 +0530
Message-ID: <20261208131410.1155086-3-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208131410.1155086-1-a-garg7@ti.com>
References: <20261208131410.1155086-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C4:EE_|IA0PR10MB7327:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e33bfd5-26ee-4ea7-2bcc-08df552d39e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|261021121427099003|261026140227099003|261009223027099003|261026121527099003|261022105027099003|261028144727099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: DFQP9wMmF+bYcwtTU5UJ+1qx+vMp307GgmvbaO5s8id/OVe0+CudRAzqGqeNtiJ1IeQyaDYm7MFYSYEd/rQDhTq5dJ29/qM0MK7ERFtSq+MRSV8S/VIs/ctVpSO6kE1FBCRviXxB9QDAXkw1+q/Vd9rlpMgRFv84pJENRbdHC2JYIZ7kH/Xi5zdLpJDqWzSYIWb2ZhCEpGViU4eMhSan+5MFXVghoWlCXE8FJjXu9ypcUEYpFmVgd5aRplyWekTlm2ufqQZcyBSrsusgHxQbaMhlFQzMEfrsX+nSpLxzpbMi/fW7q289r2XJHF7U556YRrBjl0UGww+7S8RbZgRP9bmYsOlK2WDDhHTsw5DbDrin8UfsVNhsBAUQz/05Y2VSwLhfxbdTS91R6XSb8yO9nT/0COWCa7niiXNUKEDh3qdH/UzzcYX8U/5/Q1++cMaFW7gocpK6fqIvcrOCJwCC4rY6ORcTsUr5Ye8ycNtZhkpLctqFFqn6u6cBqqMSUuflQEgeCLpWShcwVnCAerU1tt56IAeiUJfi2LITBQQaA+DIsLuFKbFslSgemQe0JHNunqN7jhs87hmSn7S8bZiSGvlGG1+jgZk5D1WCPo2NIVH16/vj26pOohwLIkSmgPrjj5MnU3ZbLmITCTN2Oo8F7+mgDKJawv8w7A3ei71VCVd9MPuNywMUQXGP6GEwGaDO
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261026140227099003)(261009223027099003)(261026121527099003)(261022105027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tm5Mz/Cb0tP6NFLTtGWM9jzK6wbuFcIp6jKygWtdVUMHyIyJgn9aGVdEbIPZm9FcCKRlC/ZOoxKWYvSUzZEH+iYUegKVp6vrm5rfMeXE8mrZcf3iWDVD7yWtnfaO7iU7qpkPdroH4Fxqlz2pIJoHs4t+K52q4QhC+PzxT9XHMkbRJSxGVQ1Qjm6k63XyLiuEp63Nm4URFyggLvlt/trcdDqtJvbdHiQhyQIVmx+cxSLwoq5JL05zmMSgW3SIEHbCVHpMN+Y/zzkOIc75+I4BjKkKOkRuwiqtuLg7RlOUj2pk5R8K3481VrAcf8qLHyz0Bw+xfuwgVz6paVl8IkbQhcsKkrIzqgO/4kozphdZETroJ5bkf8zKy4hKBLMYDPiG9cVCxyGe78LJ2G3XuhIrshHfIsgSRJ5XUO0e+tyfmHuYVDhA13wUYyYYpmrEqDJa
X-Exchange-RoutingPolicyChecked: e2/hcAN+Np82EmGq3YFWZphFzd+6sl4SZO5exnFtyNyun/mRzHhKLfrHnjGTMdnmybusMDYiJzvJ9Hza0mcpjF/+6SugeinLfVzPUeDFRA14EuvEYagKlGCl06y2t4nX8ToWIutCf5PTSBpIcF7Bq68eCEBTJCfP0+7VNvnETQ3+yRI1BTfgEjKEaOt45hCqiWkuqlBF6p+AyfYhaaDyUHKT1nKgz2kqQzSIcYxUiBkiiHk9x3CYJ22xLQt6Q8GNRncgY0qhVyqyqE27/ryuGMKLrkJG9aUfoxB3XuxTuX133fDZXv3BYF32ADbvtcFgFjDdfSX2n/KnLZmoX9dcdw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:14:44.1961 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e33bfd5-26ee-4ea7-2bcc-08df552d39e2
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR10MB7327
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX6PK1BirG49Uo
 PaxgGR2ad/liu8dDObo4ftRO2JIxDrs99rx9VNeDyIAxroaHLgWSamSfwcf0F+dfcI+T7NOWhAy
 xP+QwR6Mnt1xtvOy3MD6YQH0fhCIwQw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX1TvvWrkCPHtp
 hGb1p6O/FSuzWsqzQo828Z7khydT1wiSE6l7vIDywGkfDeoXnfd0f1zwOLNqyfxyT6l49aYrlQX
 90wnwmRdcpLthMZEM263ZEcub1uv16OAAPBIIu0AcKB4Sq9WUe0UF17MnJ3sGbYRQE9e3Fu2c5A
 4f+/S1DEXeqwff3B/OK+CXsTwUykwSxOpgJdhrqrzFHUgjJkr7g7VbsfMgcfjztvWjLrKIUdGW0
 CS5jRfTHv1PxoYX6XelDbyLLaaFzBRFIym2dvpgNqXmsxLuxKcTjW3X3yWyVyysRf1RomoFqAxf
 LRFTdDPKD25MJ6mSsqstP+ceIxDQHlxhlAHxjSbs1nkLLof6qz4/Jq6DxMdv4es6ykBu17wlHq5
 JOa5zZytpEtaeRIli4geaQ9itBa+9aF+gMGG39P3NqzVjrj/SAbf0wPHTurPsdHEwzpKcE3lyG8
 KSKP9T7IVXgLJ70pOWg==
X-Proofpoint-ORIG-GUID: QYFd5Sri_GK72SmqUHaQB5LYr31ckyrS
X-Authority-Analysis: v=2.4 cv=AZIkjHXG c=1 sm=1 tr=0 ts=6b1802c9 cx=c_pps
 a=j0PM1b0aAxJgDjDzr34Dzg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=4zYYgfkGMnrZr2AhOSwA:9
X-Proofpoint-GUID: QYFd5Sri_GK72SmqUHaQB5LYr31ckyrS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080045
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

From: Hrushikesh Salunke <h-salunke@ti.com>

TI's AM64x SoC has a single instance of PCIe Controller namely PCIe0
and it supports PCIe boot. Enable configs options for PCIe boot.

Signed-off-by: Hrushikesh Salunke <h-salunke@ti.com>
Signed-off-by: Aksh Garg <a-garg7@ti.com>
Reviewed-by: Siddharth Vadapalli <s-vadapalli@ti.com>
---
 configs/am64x_evm_r5_defconfig | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/configs/am64x_evm_r5_defconfig b/configs/am64x_evm_r5_defconfig
index b03b735fc515..5ff5f70c0642 100644
--- a/configs/am64x_evm_r5_defconfig
+++ b/configs/am64x_evm_r5_defconfig
@@ -49,9 +49,16 @@ CONFIG_SPL_DM_MAILBOX=y
 CONFIG_SPL_DM_SPI_FLASH=y
 CONFIG_SPL_NET=y
 CONFIG_SPL_NET_VCI_STRING="AM64X U-Boot R5 SPL"
+CONFIG_SPL_PCI_ENDPOINT=y
 CONFIG_SPL_DM_RESET=y
 CONFIG_SPL_POWER_DOMAIN=y
 CONFIG_SPL_RAM_DEVICE=y
+CONFIG_SPL_PCI_DFU=y
+CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS=0x80800000
+CONFIG_SPL_PCI_DFU_BAR_SIZE=0x400000
+CONFIG_SPL_PCI_DFU_VENDOR_ID=0x104c
+CONFIG_SPL_PCI_DFU_DEVICE_ID=0xb010
+CONFIG_SPL_PCI_DFU_BOOT_PHASE="tiboot3.bin"
 # CONFIG_SPL_SPI_FLASH_TINY is not set
 CONFIG_SPL_SPI_FLASH_SFDP_SUPPORT=y
 CONFIG_SPL_SPI_LOAD=y
@@ -109,6 +116,7 @@ CONFIG_SPI_FLASH_SPANSION=y
 CONFIG_SPI_FLASH_S28HX_T=y
 CONFIG_TI_AM65_CPSW_NUSS=y
 CONFIG_PHY_TI_DP83867=y
+CONFIG_PCIE_CDNS_TI_EP=y
 CONFIG_PHY=y
 CONFIG_SPL_PHY=y
 CONFIG_PHY_CADENCE_SIERRA=y
-- 
2.34.1

