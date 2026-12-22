Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C27606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 12:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SfCjpYeh;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=A8qaXKxH;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lv74BCAd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E6C5160897;
	Tue, 22 Dec 2026 12:17:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V8cTth-Dq7AH; Tue, 22 Dec 2026 12:17:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D52FC60876
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797941860;
	b=JiSLeteBSau32Pk4vZS7GzrhWbfzg8Q0hlH+1vvqCqVVe6muaDSx274YQPqDlIc4aKZR
	 uZIooSirRjFNPir513cgxzliCL8Zz3gY6GIoYS3ZDQ6MiYqE7GWdKIQ1UWryQy0RXskfx
	 qH/femQMAdzM31ySCWg7xklAtlz8oKxm9yKN7EYVqmPKrBARF4jGJ8w6zdti2VxtJ/Um/
	 PFQc7S6CAGRwjbvnSVvPJzZ3mia7y0uauCjthMOIvqpvsp1nSH+FpBGp0t5RAtQhxmBrq
	 520S2LS9YF45us2cD4N+s/B1wL3TbhVumB70HNAspATftocnlqa/xaNuu9qJ4mhFNng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797941860;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=EMFzVtizBYjfJJH1dy8ye7gJBN8EvX2DSvv74HYBAxI=;
	b=ddLu8L0mYvycQpau8MJKVbTxyLIwAdc/fnv88gKcxuVrxEwTipPMGXwvglkGewge/Mml
	 LwlLaA5jwtLDpsOe6P9um3DJ5SdjWot32HzSrLk483pTLUA2/iBILq9+zmSak8wBFsXJT
	 rM2hUGxVbYe2WIip5X2b8NshXKeHkkL8Ib+1oIpNl5KuA27/SCopzw8ToD2LdxNMRCatN
	 3A7sFwtqO7ZrbWWEDb1wf1ZGIcywCODWXQEYVhPxQJWbrxkBO3i/IeiAscE88cw111eCc
	 f+RasE8SaEZkwjsamETooWSRYz6xhhDjwKRNk8+Gy23PFoLr2DySnAOhlLD3cMiII2w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797941860;
	bh=EMFzVtizBYjfJJH1dy8ye7gJBN8EvX2DSvv74HYBAxI=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SfCjpYehzlhh/u7It97xBnH2BchDcaJTGzxzGbn37UzJBD1PnwyUeGLDSECN4A2Ys
	 LmvaFRTXVbdWuo/qfBO+dAabUDPjTyirNsw/y8hkRtiSIMvcAiJRHZLP00r6I4vTep
	 VLucRWoRAIJXOWfrqJCQbIxkmdGmcxutDGK6SAOleZWWjRhmTQB171OR40GDJKfId7
	 vctqP7d5D7XmEdsdLEYoSwETqy52XNuybMneil3i33RXW8PuELVX7x1JfG0SIiaYTc
	 UuCo3FEh9g69guTayZAVy19gG22NOfUpHTzOYO1vYEs4zTvVqPSTPVKygIv0dtpN9x
	 nwjZHe1XFdxfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D52FC60876;
	Tue, 22 Dec 2026 12:17:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D4AF16C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:17:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BCE4C4013B
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:17:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BtAtvoFYH1yK for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 12:17:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 04C7E40111
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=A8qaXKxH; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=lv74BCAd
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 04C7E40111
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:17:33 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9AepS3613856; Tue, 22 Dec 2026 06:17:18 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint-05-2026; bh=EMFzVtizBYjfJ
 JH1dy8ye7gJBN8EvX2DSvv74HYBAxI=; b=A8qaXKxHl91eBn7TdtkDl6KumO8A4
 pcxdUAimXI0vRU1gsjuRT+Mwnz631X5fASyL4aoQxAUlRi9ANVXUbmfk8F0hzKbs
 eK6tgPTRSl2o2U4HG7sKFSKLoiIcEoCll1hN866k+gNVzRMIXE4LYgfd44D5a2lh
 5M7fXoio/dr1KcWnv59mSUM9hKaLQDNEYy+ALoHIwc2Q+Mm3Dpno5HGWRgNB1fa2
 UPAyodm8QbShBWxaKX9SdpxPnaax/qhnn47CMiuXra+ySnaYdi0Kdqra8VLRZYDT
 sSr1X8p6gif+w/beBygqBM+WkacCnDDYIZlVaePyhFUHaHNg7pvvWfFaw==
Received: from cy7pr03cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11010049.outbound.protection.outlook.com
 [40.93.198.49])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7s6kq-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 06:17:18 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EMFzVtizBYjfJJH1dy8ye7gJBN8EvX2DSvv74HYBAxI=;
 b=lv74BCAd+a8UYIgBIUSiUzBHHLc9b6KWK4XO5NEsqnVAIFAMlCS1FJMIfDSfC/LX+A2NNM6rgiRU6dt9vWlWsyZ+MPD3KP7EL7iX7rFdYePVwg7OduDygKe0QnNIabhace5637FQxGin0GPMAh4OgjyTBnR+DH07XF0g/jV2zMg=
Received: from SJ0PR03CA0142.namprd03.prod.outlook.com (2603:10b6:a03:33c::27)
 by CH3PR10MB6882.namprd10.prod.outlook.com (2603:10b6:610:14e::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 12:17:15 +0000
Received: from PH7PEPF0000000D.namprd21.prod.outlook.com
 (2603:10b6:a03:33c:cafe::4b) by SJ0PR03CA0142.outlook.office365.com
 (2603:10b6:a03:33c::27) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend
 Transport; Tue, 22 Dec 2026 12:17:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 PH7PEPF0000000D.mail.protection.outlook.com (10.167.243.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Tue, 22 Dec 2026 12:17:14 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 06:16:57 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 06:16:56 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 06:16:56 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMCGqT13055956;
 Tue, 22 Dec 2026 06:16:53 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <michal.simek@amd.com>, <james.hilliard1@gmail.com>,
 <neil.armstrong@linaro.org>, <quentin.schulz@cherry.de>,
 <marek.vasut+renesas@mailbox.org>, <visitorckw@gmail.com>
CC: <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>, <a-garg7@ti.com>
Subject: [PATCH 0/3] Extend DFU command to add support for DFU over PCI
Date: Tue, 22 Dec 2026 17:46:48 +0530
Message-ID: <20261222121651.2364425-1-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000D:EE_|CH3PR10MB6882:EE_
X-MS-Office365-Filtering-Correlation-Id: bb83771a-ce6e-4122-b41c-08df6025834d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|376014|7416014|23010399003|82310400026|18002099003|261026121527099003|10067099003|261022075727099003|261022115727099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: 83d373pEVYjcahgssZxJL2EPEpRtgYV44viBIHMEVI5ZUyYc9CUkuT83d7uBMWFWal2l3PlkyXkP8bM6Ppe0QhnV6ggGAr23pQmW1dmZM/GRvHj8bWsw1W2C/l54kdEa5kdJNwbv58QsS6US1WZheCT/UCZJdTWeNgyPABNLjWliZZePtxoJ/xLhdGQA5/TdITp+R+6SnkDSzHBfMQjEXU796x/mBoaHKVT8lpgOk/IPMCUduqlb488NrBCc5tBUcA6H5CYEZLO+jm/ArZDWmMXmx2kz+4bF+C9Vq/GOK4AGMdQtzvqJrxY9Ev1P2J1Mn+meCDn/ulfPOGjuAwcOLA5/gEZwggHYwgY8q4F3VohEWM6xUoaIsw1AnougkNNqnW5W5TlVoI1cCo4aqvyNDhpSJjyoezzmD+aVly2PChPKonTINEYxCjVJvw/tKhXw6oCAL2s7sbF2Mkl9bFSmopa7k2q9w9YRP9Gg7PlPwjvfYhcJR8jkdYDFxI//68aFH/yyoO3HuVfnCoK/ZWLebrYL6sskRy/8r8xhEg/4CfRMpuu0w0b6jv4SHHq2F5V1Z7R1oj18GV6cr9g+P8VUZrQEk3pVCKqyleWCtzwRt6+yl7Ji40ezJ4O8qJXT+vl24xkR0/JKff+MRLiP2JKdqye5okxqzDGXKfbpb/L4Ojo=
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(376014)(7416014)(23010399003)(82310400026)(18002099003)(261026121527099003)(10067099003)(261022075727099003)(261022115727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(56012099006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 11P/0z1+f5Ead7MGFh/yeTmMrxSKBdUO3zPyAdrEfR0dG289A72aPjIrSEZ3+HFTszx6HPunK7rLxre6APKEq+TIFXQDx41OyeMxgZ/eVJ+L2oU0YDYzkHhuWW3AeFOP9hW2MniFyMWI702EJEzV+10sGJ6iT47kKFkY9y7YhWCczaGDeJrClEoEHngPjh7RdMreS6zqo9NdvPmpvADgIiVk293OK8SMX0/F6O6IY1ge/nM+hTUOdTW4h6FQhyRufUTHKfdTygOwbSVOcbe7pZ0pyzubBwYjDaxI4A/E4HNX0y4lSlCvy19mUUp28H4AEnhZrKKpCVuEaVzsH09P0/ZLSKoXTVr7z4f+A9OYphL49rsR4a3YQQtcydfkJdHsS6rpQQdAxtxTNsVtm/dw4HzOCKgpjtJlQnwls6/QXJ0uecuqG3Bu70TAXrMwzYxn
X-Exchange-RoutingPolicyChecked: aEu9uZ69vozV6MNzWa+lXlxBevOtfE/KARdRaFZJA0MJBSSFh5oNxuaVTW3AVOIy0XXQ/spQ7M6T2Dvbpwj/5KE9T0hdwm8Q26qvuVm9/cisBC5iV9tXm7kA4EIjZTPmeNViIkPhFnVMoDkiKENfzdHWqN6xzzubfIQITY4K0ekQa/lJihBcTSc8sp5Gr5N4b8Rz5rQkHZD6KIRoVhdniaapL9ZJKusNlPEn3dYufxsKKfw8X7qcXIqnYcm0fPPtpBdCrBPYD2+8FZwPxZQnwHqX08HKU04D5cAnsw67TjTWZGsNGQHEgbXJgf9Zo7PL0t48BUwNxQXLLfH2gqFVXQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:17:14.1815 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bb83771a-ce6e-4122-b41c-08df6025834d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF0000000D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB6882
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX2HAAkfi6yXpI
 ob37YX0ykJ7J0Mri8GznRdA85ha2lM2IXJs2BC/0U3Z3ymzh/KMoaer9hGtawgLwvTD0ye3rHLW
 dTZ2Xy+hEgu2zmnCTHz8917pgyUKpsThngsPwRbJe7veKBpR8F0jPapkz6VVwQBgoa91sSEcf01
 Vs6Nj0s4VHY7lR8p/QXhRpGU4jyU71kwPTbBqTmtQW7g70O5SHxKs/wzHGqkKkvst1e+O0LkzpB
 RjzXoba+r3pKVPns+knPytUqpP33Oa/A/l2CaiHGLLyCiSEVut+KrBqBhW2nPVs+SrzvhHV/gj3
 Kb8F/a6YlTmr/bQK1iI0Y1IP2Vac6mYBQB2hrvKDtV7p3624ZizIGmnpH48PS87kvIYy6P7puAN
 zcMlwNJOEpdbMuR8RuNT2TLCCjnJUoXieeNv4Ug3OxJXnSqECeQoaZa4v+XMdP7KOIXDvgQvZAy
 I8TG9L2DGiuapwOM3ag==
X-Proofpoint-ORIG-GUID: 4idWx1IfQaboXo0KW2m20BeguGbCYNgN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfXwm3BvC5niqDr
 TtZdkmNJAQJZ22HtIGtwAt1XXiSsnapP4l4RfAzk8O8Dpk8Ab1n788J4b/7RHUQYle1XyVdpE7a
 FS/2gZZMgvYPQW2FyrjSEDelVnZdf1E=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2a6a4e cx=c_pps
 a=+3f3g5PcVU0WeXiSVbezXg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=NEAV23lmAAAA:8 a=gYWVrlvlbH0QBxidC9QA:9
X-Proofpoint-GUID: 4idWx1IfQaboXo0KW2m20BeguGbCYNgN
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series extends the dfu command usage to add support for DFU
over PCI.

This series:

- Moves pci endpoint setup to a common function
- Adds support for DFU over PCI at U-Boot proper through dfu command
- Adds the documentation on the usage of DFU over PCI.

This feature has been tested on TI J784S4 EVM as the target, which
receives the updated bootloader images for SD/MMC device.
Logs: https://gist.github.com/AkshGarg-19/6268d09fac91276279499d9da0328055

Aksh Garg (3):
  common: dfu: move pci endpoint setup to common/dfu.c
  cmd: dfu: add support for DFU over PCI at U-Boot proper
  doc: dfu_pci: Add documentation for DFU over PCI at U-Boot proper

 cmd/dfu.c             | 157 ++++++++++++++++++++++++---
 common/Makefile       |   8 +-
 common/dfu.c          |  54 ++++++++++
 common/spl/spl_dfu.c  |  43 +-------
 doc/usage/dfu.rst     |   1 +
 doc/usage/dfu_pci.rst | 240 ++++++++++++++++++++++++++++++++++++++++++
 doc/usage/index.rst   |   1 +
 drivers/dfu/Kconfig   |  43 ++++++++
 include/dfu.h         |  16 +++
 9 files changed, 508 insertions(+), 55 deletions(-)
 create mode 100644 doc/usage/dfu_pci.rst

-- 
2.34.1

