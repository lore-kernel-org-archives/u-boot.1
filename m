Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00840606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 12:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WaLNRg27;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=OEiH+Xhi;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=e0dGLuTh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54CE360879;
	Tue, 22 Dec 2026 12:17:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H-FQ9yKGnnWt; Tue, 22 Dec 2026 12:17:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 57961608C0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797941862;
	b=bqeLojTspSCDwZDb3Vl2dQJNAo3dxb6Hs0o5+2HAs7BcNVkILYya7O0m7A+kUYbAMjMN
	 eMLfOWeBqSLu+at/NVeG7PcLp9DSQSw1KQoOCIMqKDxq0xLXYvIg/ZKzzrkIh8CwSF7EQ
	 4PSGLCmi6dH0yrcEnnlXo64kxdoiT6pze0QATxEnpVwoQZOnF12MI/w6Kk8XbZUiQkgvK
	 JLR7/lhCSJ4JWtyu+QrFxeJ/tFuxHIwnH9B6NefeLP7OwGhYpk+VK/2XXSfh92nm3b7RA
	 AQ4DIV4s5g4GtpyI4NJzJ9H7DFRGeFTY08gJTKTP7XKSV0q/r9czZFP3dnHr2LyaBYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797941862;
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
	bh=Rb65XUHXYQTCd6JzJIKNXCc1owoY+1iSpM2GSu1mkck=;
	b=qPBcFAVIHrXKieZIXQgenTbR4ACxZGsu/y9wWLmVRtq8t7fNJC3ZFSazBIWD+ZeVDG72
	 Cc7FjKEMvdfy9sDy1b3FvK7I4POi8u75GzPFi4Hgy3MRX/q7QKu3Svnnt/WTq+x941bLg
	 184VLQ2vZ1kgjPt4zRznW2Cx9026gAgwNPUv4LZp55LVXWeYNSNNAeD3nVQNny2SykwQy
	 j77P2dnfyeB602p6yBm+T9K5j6+LEOyTg4Oi5Z0pRCIKGVeerXyfU1euTame5ktXgFJJb
	 q1VIMukHO7A5tw+MdvUzBoZl9y/L7lStcvRHLab1w4weAevgAbESYHlF0u8RduOx/YA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=OEiH+Xhi;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=e0dGLuTh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797941862;
	bh=Rb65XUHXYQTCd6JzJIKNXCc1owoY+1iSpM2GSu1mkck=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WaLNRg275ckLAkFrHvoFhrMnAV0I++QdYLZ6qAdSrBm27vJ/xtvohemAZXDbKWfc7
	 UuI9CBSvqbtJDKFgOHV1pyBo0OzuMJgw+lbfVlA9uUA++GO/Fv6L0fJv0b2OEkn5dE
	 8sBUKsF+oLvSo41X53dWhX8ZE8R8jr1+zE1T0iFmZ11/GCn0NJp/1WWVihFExiPlaB
	 v/p3l1/eudVhzdEujoVwdK7EmAqSdMdIB+gcZ4fU2pNfuL9dZWmoecyIrOEPfq9Bw+
	 0O2GvFbNXwpz7UeLGVVoMeCrBOrsHK60py9PD8BYDzX5XYoxTJ3bOg9QIGRgIiUlBc
	 Ry/lBguoiWPOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 57961608C0;
	Tue, 22 Dec 2026 12:17:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C1CF3F3
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:17:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B35BF60897
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:17:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FeXU7NcQjOQR for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 12:17:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4882560608
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=OEiH+Xhi; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=e0dGLuTh
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4882560608
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:17:38 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9AeNd3613863; Tue, 22 Dec 2026 06:17:25 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=Rb65XUHXYQTCd6JzJIKNXCc1owoY+1iSpM2GSu1mk
 ck=; b=OEiH+XhiQ8Xc0ZDEeJiPwqufBZtNEU+5CWXMuF0+ZZp+6zJZXdG87Qv4/
 +WDwDTO/YOAVRngYxM58+nXu88uXfiAvrn5EV9NEw+WPZUtp8urO9zMiCZRv1+fZ
 dmnctLg+4mBRBEjy0tl6usksWHwCcmZa1zqvAke8WovovqBBpajbB3qJXQQUDnZa
 WCkgKNHQ30WuMpweJu7sa2TJhs0ngUg8n2tHRgSOB+ucRE9K2EzMD3dcIY/4eTPs
 Liqv6XoX9iajymFHd1XJFlgFcK6YWn58U02QrICPYleNteo/q6KfFChJG7C6XqyP
 J4Bj0+SABTM8c4+EsmZyyCJUMC3tg==
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11012044.outbound.protection.outlook.com
 [40.107.200.44])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7s6m1-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 06:17:24 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rb65XUHXYQTCd6JzJIKNXCc1owoY+1iSpM2GSu1mkck=;
 b=e0dGLuThfBdAJv1UV2Ht9xzR4uYprBxviSSDfDqxZtIVrHmqRRDeZ0wQp0Cko2E5tSk5LHByisibNv70N++FcnootI5FGFrs0mToPR4GwgHVtZUJ4LthvBXdGNBgdKYzX6aelA6LKMU8NUe25NcsMJFqEOpAFny82EmLyVhvs3c=
Received: from PH7P220CA0126.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::11)
 by DS4PPFA0EC85B6E.namprd10.prod.outlook.com (2603:10b6:f:fc00::d3b)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 12:17:22 +0000
Received: from PH7PEPF00000014.namprd21.prod.outlook.com
 (2603:10b6:510:327:cafe::a1) by PH7P220CA0126.outlook.office365.com
 (2603:10b6:510:327::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend
 Transport; Tue, 22 Dec 2026 12:17:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 PH7PEPF00000014.mail.protection.outlook.com (10.167.243.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Tue, 22 Dec 2026 12:17:20 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 06:17:01 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 06:17:00 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 06:17:00 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMCGqT23055956;
 Tue, 22 Dec 2026 06:16:57 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <michal.simek@amd.com>, <james.hilliard1@gmail.com>,
 <neil.armstrong@linaro.org>, <quentin.schulz@cherry.de>,
 <marek.vasut+renesas@mailbox.org>, <visitorckw@gmail.com>
CC: <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>, <a-garg7@ti.com>
Subject: [PATCH 1/3] common: dfu: move pci endpoint setup to common/dfu.c
Date: Tue, 22 Dec 2026 17:46:49 +0530
Message-ID: <20261222121651.2364425-2-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222121651.2364425-1-a-garg7@ti.com>
References: <20261222121651.2364425-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000014:EE_|DS4PPFA0EC85B6E:EE_
X-MS-Office365-Filtering-Correlation-Id: 68c80bd5-7a13-4b05-4d44-08df60258749
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|23010399003|7416014|36860700016|376014|10067099003|261026140227099003|261022075727099003|261028144727099003|261021123027099003|261022105027099003|261026121527099003|261022115727099003|261009223027099003|261102123227099003|261021121427099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: W7kdn4YIGT08FhdBmIbACUTqut7VDlG8AUyF+BGyRUE5BaGwT2Gpk3aBLzbe4Qp38/lnnANSOxvszfhxV4dZgzrVk0GBao65AtU7J1iwa0o7eSQ3ILIcWBCiVVyA27SIgDdZFhhN8d6HkGlMAZzulVLpr/e8qOROvhYGzgmSIOW/xJUqxaboan5clWaaWkgsjBpEG+mFK7aY7UtsqGwbaCVP0JlZEYgpCW8dQf443MXbwSY1PRgnx17qVFQ+sjBYHrnyuhS9yKLbBqtsZrTEXMmyVyJPLYtNCuoCyoLCwn9Y3dlRVvaEa657gO0WtHIUIozEM4ptDgZwHn1tnEFKA0WJw4kZJfa4aFKpMxPjTbyRUsR1XH9oHFncnU2yj3svjWtRe2Fi4cGdM4TOLCFTTFBLpvWH5U1/275lqo5YkWF94625zPaXZvGD7ZHIM/+t6itJSqPalbCPvwyn3EDoGg4fU6qegTDH9FRofyuefem02ZFBX0NzAPA8jcDr7bhluPY6uoi2rUzcVYOGTSsPHQV40mZxVghn86cV5IneXpfKC6s0wTfg1CSaYASvBGisV4HflZsMxqdDTzyPrezNuni/EJGf5hPsvwg2MG7shtLjdu5M7731iBcf0v3AohEkiFz/04YIT8a/nZfPcQ7QSLE3BtaPR1U4+AVJl1w1x241z+JjvmVo+Q7wljfjVeaLBssgEy9KHgG5XQlclv2YWg==
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(23010399003)(7416014)(36860700016)(376014)(10067099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261022105027099003)(261026121527099003)(261022115727099003)(261009223027099003)(261102123227099003)(261021121427099003)(56012099006)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: b6ghnWhQ/7k3iEbq6tR8Nz+aqj1QXo09KJYLSQtj0DskZhZFPUr9bhaOab9Fq5RidPA3pp0GQbE6YlQA9Oc0KxWtiJMlR6aSF8jTRKSGp9SGFq2Bu6PK9+/a9xpIcC8zHC4ksgGrIvZ6lIOEV1K9+97bh13dwfirefMJC3eli3BAz9NrBh/RfvsDWvLqt4oiuzFTeAlyu8hdWMhAlBMmFzcfxbtDpF8C1XP2/vu5I4EMvHb0X54Ml40KROERZx3UUkkxnx2cZdPGL45bH077Ur8vkJbyv//j7PWmZXFDoFDqNmar6b/yzmQf9Pctvw2I5QxNC6hze3XBz5Y8KEx0t4WMCusFI1NPgcp9xvVjsYX5738yKbor6Ll1xPmsGVJZrdslQDl5Kg8kmUNzO4St6/ra3bd6qCDuCPrpiqdSyRZXdrqvM0kvSzXCGdN8HHpr
X-Exchange-RoutingPolicyChecked: FhEGOp1NJPofpZtCumSHQ482G9nTDagk7di+VgcYmwIbqwuEx9LR5L0QBSuczjaZx1uJbmI9iojZk5TvzMKef+09GVd/Ia/px1WLXf1tRYg29Vbv2jmWl54E2gWUjxvSiYzRmDVu7DOfUdMXEjc7C6XZZxIMAI8lnfDLabACJQmV8y+ds61v+R9Zb/0E4LYccTC7354u1e3wZcBdGgejjE9Dukeu48pnlWuB2Xpfm6PpI1Ph0mT8yAyshnQYWUIeK5AInTyqAWWdIqILLYP3+IpnaTKDDviv3CjLttcSyc0EOg9wSriL6tcQyferjUtsSFUCxmnKO0ztpMrfolbnRA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:17:20.8705 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 68c80bd5-7a13-4b05-4d44-08df60258749
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF00000014.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFA0EC85B6E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX/CKd2XUCyibe
 9rwAQe59CHeU5kZv+5huML0eme57zXdqfZaTfZLuAZaM6TFEsXuLPfFVTShhv6WSSPdBrZAD2nv
 1I7YA9BXbJDyFJ4U2VnatPoFHdKWSPCVpNBJ0CXYkr9SBkoZxeLf1X4PgTpY7SdLhG7nWa4XnZi
 IdaT/voa3VF54AOs8+csIugj3605auHqEa3yhINqAb6pNjNaeu/mS8fdRc7a20exNdsyyOREBr2
 59dDljiJanErXIK7PzbDFOciobuvAdk2RD/C/SVBjZdPzn7/DUO1KaC72d4wskzrb2RsU7UGGxO
 oDIW9KdDnB1EW4PAmkf9quQDiIPFYlYL2BLqnq5lI8gvL6jXoi3QHLW1MWbeOGqC2eHkaQbHh3J
 xKzBiCW2qmJ3m33eBc1qFnGia5gCZSL+28ECks5bKI36Pw/+Qgp1FTtFnmvCjeMSfLsvf4l9PgO
 Y4kP2V+d7eB2CYamyOg==
X-Proofpoint-ORIG-GUID: B3j-VmnW8tHgYiTnaI1QtaMB6-G4NGq-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfXyoS43NBrNz83
 UEvZnSEx5+kDSfj/Spbo4yc7uMKj1C03C8p74V8vYH9VAQgspb6O9mLBf3yt4hBQfA0kIcaO/rU
 eoXkalWyDfn5sQblO7BC8oC7wqbDtPU=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2a6a54 cx=c_pps
 a=DLgJpnoc0/49jVUGH+L3OQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=EwNbDucP51KJ7TrQeOoA:9
X-Proofpoint-GUID: B3j-VmnW8tHgYiTnaI1QtaMB6-G4NGq-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1011 priorityscore=1501 suspectscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220032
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

Move the PCI endpoint setup sequence (pci_ep_write_header,
pci_ep_set_bar, pci_ep_start) from common/spl/spl_dfu.c into
a new shared pci_dfu_setup() function in common/dfu.c.

This makes the setup logic available to both SPL and U-Boot
proper without duplication, in preparation for adding PCI DFU
support to the dfu command in U-Boot proper.

Signed-off-by: Aksh Garg <a-garg7@ti.com>
---
 common/Makefile      |  4 +++-
 common/dfu.c         | 54 ++++++++++++++++++++++++++++++++++++++++++++
 common/spl/spl_dfu.c | 43 ++---------------------------------
 include/dfu.h        | 16 +++++++++++++
 4 files changed, 75 insertions(+), 42 deletions(-)

diff --git a/common/Makefile b/common/Makefile
index d62ea34599ed..6f088b20aef8 100644
--- a/common/Makefile
+++ b/common/Makefile
@@ -56,7 +56,9 @@ obj-$(CONFIG_$(PHASE_)BLOBLIST) += bloblist.o
 
 ifdef CONFIG_XPL_BUILD
 ifdef CONFIG_SPL_DFU
-obj-$(CONFIG_DFU_OVER_USB) += dfu.o
+ifneq ($(CONFIG_DFU_OVER_USB)$(CONFIG_SPL_PCI_DFU),)
+obj-y += dfu.o
+endif
 endif
 obj-$(CONFIG_SPL_NET) += miiphyutil.o
 
diff --git a/common/dfu.c b/common/dfu.c
index 1af8194139c3..cc297da14bb1 100644
--- a/common/dfu.c
+++ b/common/dfu.c
@@ -19,7 +19,11 @@
 #include <usb.h>
 #include <net.h>
 #include <linux/printk.h>
+#include <linux/kconfig.h>
+#include <dm/uclass.h>
+#include <pci_ep.h>
 
+#ifdef CONFIG_DFU_OVER_USB
 int run_usb_dnl_gadget(int usbctrl_index, char *usb_dnl_gadget)
 {
 	bool dfu_reset = false;
@@ -118,3 +122,53 @@ err_detach:
 
 	return ret;
 }
+#endif /* CONFIG_DFU_OVER_USB */
+
+#if CONFIG_IS_ENABLED(PCI_DFU)
+int pci_dfu_setup(int controller_index)
+{
+	struct pci_ep_header hdr = {};
+	struct pci_bar bar = {};
+	struct udevice *dev;
+	int ret;
+
+	uclass_get_device_by_seq(UCLASS_PCI_EP, controller_index, &dev);
+	if (!dev) {
+		pr_err("Failed to get pci ep device\n");
+		return -ENODEV;
+	}
+
+	hdr.vendorid = CONFIG_VAL(PCI_DFU_VENDOR_ID);
+	hdr.deviceid = CONFIG_VAL(PCI_DFU_DEVICE_ID);
+	hdr.baseclass_code = PCI_BASE_CLASS_MEMORY;
+	hdr.subclass_code = PCI_CLASS_MEMORY_RAM & 0xff;
+
+	ret = pci_ep_write_header(dev, 0, &hdr);
+	if (ret) {
+		pr_err("Failed to write header: %d\n", ret);
+		return ret;
+	}
+
+	bar.barno = BAR_0;
+	bar.phys_addr = (phys_addr_t)CONFIG_VAL(PCI_DFU_SPL_LOAD_FIT_ADDRESS);
+	bar.flags = PCI_BASE_ADDRESS_SPACE_MEMORY |
+		    PCI_BASE_ADDRESS_MEM_TYPE_32  |
+		    PCI_BASE_ADDRESS_MEM_PREFETCH;
+
+	bar.size = CONFIG_VAL(PCI_DFU_BAR_SIZE);
+
+	ret = pci_ep_set_bar(dev, 0, &bar);
+	if (ret) {
+		pr_err("Failed to set bar: %d\n", ret);
+		return ret;
+	}
+
+	ret = pci_ep_start(dev);
+	if (ret) {
+		pr_err("Failed to start ep: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+#endif /* PCI_DFU */
diff --git a/common/spl/spl_dfu.c b/common/spl/spl_dfu.c
index 7d21bb4d16ac..eba88246f0f2 100644
--- a/common/spl/spl_dfu.c
+++ b/common/spl/spl_dfu.c
@@ -15,8 +15,6 @@
 #include <usb.h>
 #include <dfu.h>
 #include <linux/printk.h>
-#include <pci_ep.h>
-#include <dm/uclass.h>
 #include <cpu_func.h>
 #include <linux/io.h>
 
@@ -48,49 +46,12 @@ static int dfu_over_pcie(void)
 {
 	u32 offset, magic_word;
 	volatile void *addr;
-	struct udevice *dev;
-	struct pci_bar bar;
-	struct pci_ep_header hdr;
-	uint fn = 0;
 	int ret;
 	char *bootphase;
 
-	uclass_get_device_by_seq(UCLASS_PCI_EP, 0, &dev);
-	if (!dev) {
-		pr_err("Failed to get pci ep device\n");
-		return -ENODEV;
-	}
-
-	hdr.deviceid = CONFIG_SPL_PCI_DFU_DEVICE_ID;
-	hdr.vendorid = CONFIG_SPL_PCI_DFU_VENDOR_ID;
-	hdr.baseclass_code = PCI_BASE_CLASS_MEMORY;
-	hdr.subclass_code = PCI_CLASS_MEMORY_RAM & 0xff;
-
-	ret = pci_ep_write_header(dev, fn, &hdr);
-	if (ret) {
-		pr_err("Failed to write header: %d\n", ret);
+	ret = pci_dfu_setup(0);
+	if (ret)
 		return ret;
-	}
-
-	bar.barno = BAR_0;
-	bar.phys_addr = (dma_addr_t)CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS;
-	bar.flags = PCI_BASE_ADDRESS_SPACE_MEMORY |
-			  PCI_BASE_ADDRESS_MEM_TYPE_32 |
-			  PCI_BASE_ADDRESS_MEM_PREFETCH;
-
-	bar.size = CONFIG_SPL_PCI_DFU_BAR_SIZE;
-
-	ret = pci_ep_set_bar(dev, fn, &bar);
-	if (ret) {
-		pr_err("Failed to set bar: %d\n", ret);
-		return ret;
-	}
-
-	ret = pci_ep_start(dev);
-	if (ret) {
-		pr_err("Failed to start ep: %d\n", ret);
-		return ret;
-	}
 
 	addr = (void *)CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS;
 	offset = CONFIG_SPL_PCI_DFU_BAR_SIZE - MAGIC_WORD_SIZE;
diff --git a/include/dfu.h b/include/dfu.h
index 80593a906fd2..31b86073df41 100644
--- a/include/dfu.h
+++ b/include/dfu.h
@@ -449,6 +449,22 @@ static inline void dfu_set_defer_flush(struct dfu_entity *dfu)
  */
 int dfu_write_from_mem_addr(struct dfu_entity *dfu, void *buf, int size);
 
+#if CONFIG_IS_ENABLED(PCI_DFU)
+/**
+ * pci_dfu_setup() - configure PCI EP controller for DFU and start the link
+ *
+ * @controller_index: index of the PCI EP controller to configure
+ *
+ * Return: 0 on success, negative errno on failure
+ */
+int pci_dfu_setup(int controller_index);
+#else
+static inline int pci_dfu_setup(int controller_index)
+{
+	return -ENOSYS;
+}
+#endif
+
 /* Device specific */
 /* Each entity has 5 arguments in maximum. */
 #define DFU_MAX_ENTITY_ARGS	5
-- 
2.34.1

