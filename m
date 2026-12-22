Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49036606A68B
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 04:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lc0WqZQz;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=U599UjId;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=WjtrtKVn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 797606073D;
	Tue, 22 Dec 2026 04:15:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ugVbTFGeaajA; Tue, 22 Dec 2026 04:15:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7FDB56078F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797912913;
	b=jIDDwfzXclM2/UKDaU0L5Y0YyWJ6MvOkM8OAu1txUbwcZTGuYcvZwDevSUW/skw8nags
	 tW8lQ1qQZZCm5ABaRomiDSa6DAiP2izg+O19XBmEsa0dBP8FFOfZ+msuBrSI88rSXwh94
	 YWvbFTsJGHqoNjlDTwxbhdV+3qdUOXIumtI5iJAbaFBOWCiHIKRfTwXIbGGP6CygKX9OG
	 mxiysWcsD1OQqRhfk8gv7k7yLcCj4EmPo5bFWbHtCGLFuWu++0eEPdjH7s4/kXVBSq5UJ
	 AcuLlkVcunW4JnSFhQHA4daRrMhj5UUaJNHdGLSLTr49752AVCpYYz9146GboVekbuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797912913;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=L0C0YTycU5S9atLCv9GghgMQ3BpU76696VsWJDvwsj0=;
	b=Kh/Y1pdEVK43Ki7Qb/MCmc/hZMpMhTFk2eY/u9tV/GBfHXY1+C5yZHi8x4m18+si+IZR
	 LTbqFY4VowhrLbdf5d0dT5v+koyuZgy6x+cAemESw7fJURz0W8XoASgSoJQfDTTR+eUbw
	 F9d68U9hu4pMTyhRgPFQxG07SEO5B4df3O28wXbAAFE8QLM6Oqeg7vdovGfSnvpgPAJ9r
	 KfNcPBtLlvghY72/VIoOCgQ+4fhBKaN8pymEd6rJLoiqVHMlZUgAp/jObMX6nIkvAP4ml
	 sKqh2GbGVvPyntY11AhBnC9pP3fYMEoeIcMWWnMhilHkCqRx5VU17NVi7pOVT83muKg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797912913;
	bh=L0C0YTycU5S9atLCv9GghgMQ3BpU76696VsWJDvwsj0=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=lc0WqZQzsW2l+MKnyp+JAcJnQdDFcUKQd5s4oKy0xxU3vxkJ7fyX65zgCrJGCVFuN
	 RPcmXnqToPagrL6aMFLWA+BtbfB+un2k9iVgRpS0BLXBHInITK1XxrxIuk+YEs5FNY
	 gIK9W39JJ4NJlp3Zdu9+qkis0adlF0DISzYgQspmArIBK/BhwZK+B+Fnh7QULXWslZ
	 +tTaQWVcrIrjWpeU+pHa+4/4dkE0i5DQVBm+2ZuXvIrq+BDchQeQKzr8taWhx48eBI
	 AzOgjqJvkV3oakz2pZogtmbm5HKZ1z8hOW8E3og6vHGX0zChGq8GW2K6SirAfYmPbt
	 q8JiJvoyeZa5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7FDB56078F;
	Tue, 22 Dec 2026 04:15:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A3D93DB
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 04:15:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7A6D3401C1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 04:15:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9OMtG0uDELYd for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 04:15:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 88F4F4013B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=u-kumar1@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=U599UjId; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=WjtrtKVn
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 88F4F4013B
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 04:15:08 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BM0lojK2215154;
 Mon, 21 Dec 2026 22:15:06 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint-05-2026; bh=L0C0YTycU5S9a
 tLCv9GghgMQ3BpU76696VsWJDvwsj0=; b=U599UjIdWggPtR+gPY0AUmcEhBoAJ
 jfzcILQQPjEmY8SkWh7GL+rZwWQRy12gbFSjfpAL+wasz5TRSNNhRWtZpiZbEI8w
 MuwciJRDOOZpnYttrzNzjO3A5EB6yGSoxCOC63GDFds0hrku9nSAoFUihJtAR4OL
 CHOyPDfWHjYnbs7zVAojWB9V+Z4Md8zS3k4tfMQPGWAtYf/7n2rvt51mE4AXVV2r
 Q2Nhh/B/20ufkE/sXYPmVj5RuVgmtzqZjeqbW0AtdWu7ijecOkBtGcLz0fuZlamQ
 xRsGNmh++FUwKg01duiRtDiNY/Y3uP8wicfS1bxeHyKDpvW1NBqWVCw2A==
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11012032.outbound.protection.outlook.com
 [40.93.195.32])
 by m0380145.ppops.net (PPS) with ESMTPS id 4jq1bvn7fu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 22:15:06 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L0C0YTycU5S9atLCv9GghgMQ3BpU76696VsWJDvwsj0=;
 b=WjtrtKVndKdhE+Zb4JMXvZnIYKIUgcR5Njd+Cw0vAyevucXjp9zDi7mk2fCohH3afkxpqmCDNk3rjBDnQ5qlU/Hv4OKsHJZiEEfyLrSgsBXmpm+Kx5tjQSIHau5U6wRVvNV3zzT8yuHNt4qkrqVHHFQmQ3Mnls038JFQyQR6JdE=
Received: from PH1PEPF00013306.namprd07.prod.outlook.com (2603:10b6:518:1::13)
 by CH0PR10MB7437.namprd10.prod.outlook.com (2603:10b6:610:193::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 04:15:02 +0000
Received: from PH7PEPF00000014.namprd21.prod.outlook.com
 (2a01:111:f403:c95d::d) by PH1PEPF00013306.outlook.office365.com
 (2603:1036:903:47::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend
 Transport; Tue, 22 Dec 2026 04:15:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 PH7PEPF00000014.mail.protection.outlook.com (10.167.243.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Tue, 22 Dec 2026 04:15:01 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 21 Dec
 2026 22:14:16 -0600
Received: from DFLE203.ent.ti.com (10.64.6.61) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 21 Dec
 2026 22:14:16 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 21 Dec 2026 22:14:16 -0600
Received: from udit-HP-Z2-Tower-G9-Workstation-Desktop-PC.dhcp.ti.com
 (udit-hp-z2-tower-g9-workstation-desktop-pc.dhcp.ti.com [10.24.53.178])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BM4ED9O2291091;
 Mon, 21 Dec 2026 22:14:13 -0600
From: Udit Kumar <u-kumar1@ti.com>
To: <trini@konsulko.com>, <u-boot@lists.u-boot-project.org>
CC: <vigneshr@ti.com>, <vishalm@ti.com>, <nm@ti.com>,
 <ilias.apalodimas@linaro.org>, Udit Kumar <u-kumar1@ti.com>
Subject: [PATCH] arm: mach-k3: am64x: Enable cache at SPL stage
Date: Tue, 22 Dec 2026 09:44:10 +0530
Message-ID: <20261222041410.1340271-1-u-kumar1@ti.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000014:EE_|CH0PR10MB7437:EE_
X-MS-Office365-Filtering-Correlation-Id: d1ef4886-235c-437c-b57f-08df5fe225dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|3023799007|18002099003|261021121427099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261102123227099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: xm76xUw5GAJbCtdGMm1UrdGPeOrmp5trdjEp9RJusgCTudH8fDM//0DibZrDrVlK0P5tZZBBXQPBnuzWtfwf9/ln7p8YqFt9jBk/Unu3xGyp6+f6kRjibSj+fXVaf+GevIbn5VmRP1wWeYy3CTxfs7chWoPNxOReE/3422kh3d6skdMH4aIgNevKB+fUkaLokOunnsHbFV77lW12mQzYCXa4rQDWTZzqKbOQOy7QCB96eF7A0WLyTV4t+RgTPMvuoGljOnnEwH7tHo+fKfrBhzpB/FcnI88C8f52FgNHIFQy4fiFYsrhB1vmArkeshAQeudn0AALwiNoq2Ea/RpfNWj44wsgI9wNZJmm8yXuw1NXw7TgBcyQTnuiRKFle5B+F0hGYmSZ0RMMP2nDu6AN+b8BbEAWTn7EG3KxddZoWIKPcZ2DKVtabLMFX2Y/1KokA5om3F+xabZcvAE5YnSrlthdL+ydaVEWpmsKNHQ30FXer2uGZMCMl4l2cUftN1Q4mEneY4tZsXVIlFOfIf7ZkZqk29aWXyGt2qenvySwS1/u422NLgF0t6j3IQ51onnKU60fIa8aDKo7qjJgo51M3++ku3cGjXkA5UKJ3ONfkxsVglKZR0+y84Nijemm0Hl6+6+X2VGp1cHUSbbDnsSFPA==
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(3023799007)(18002099003)(261021121427099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026121527099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JcdEGbv6T99pmF2VjW5qcSpbs7MLBHLeHrP8xdBD8f7dwxGKQsnNjDZEp/LBOYEU5zKYhhIFPTtkEDFVtc/2FUE+IVpoXcUs0yJjSCnem5UGIupcQyUdGa2fTJbsNp5Jb4jo2zwFhX3n3ItMx0fSwp5PGQRpm6Us6hw9p19szwuk2WMJhTFSglmVIkKTGG5CcnivmWJZbbkLaeemTXKP5UPds+YrbMFGPYCJKRxTn1EDleLKIXW/5omGRoOm1e+qBiu5X01VJn11B4HRS27thHujNF3ZXUKgAulp1Kdi3Cxr+Qc56pSugALYUg3kSFsiCKoukDyWuf5snBqqNE8oeQ95yfanwP9FOE4+12coEcuIuGL7NK9ZZyrIj95IGSxdljpLjkqakMnGf+G7xkAw1Jfa7ksaheRXp8BEEtizHhlrEq4cGsZtMGyPE6DboHml
X-Exchange-RoutingPolicyChecked: bNQfLJ0O06cSEzcbiOI6nkOkJmH5CVgUpJD5FVtIi3QToUh4O0RdevIeg6UP/cRQUiUYG+MVaY2MjdxwAtFwAX417leiCC3yeNVv4J9IQ7G+6vxQq37WvLCBgEL6m+lYeQlLtOr9m+d+BdGIsH+/OuEhVso3R7Hbx1EcNKwVV4HCoS6xY0vU66ZWNa1yj/B/qRNCeuefHf2ubEz1x4bKLnrOaT+bbgqTGF0oY+B3T2OMwkzz5qEtU/t/izxuxgix5d54he+iu+XWGx0dhC007wbrc2OLkRxKBGYUzFyMN+RU90HvEkRq2hNDgAG5TV0bIXMiZHhcMnrh/JpG2jaofA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 04:15:01.1350 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d1ef4886-235c-437c-b57f-08df5fe225dc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF00000014.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB7437
X-Proofpoint-ORIG-GUID: 7Lt0kzVI-1Vm82qgpamKKVdGnVqarg4a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxMiBTYWx0ZWRfX64XKc/ELTBtn
 C7hLbQXajF7QA88m7YYpaOUBdO+rctPfkD3Uf63I2nBj2jZlv/vp5baTJ0v8ID3FN0qwDAiDvMV
 jSx57+bx2oPBrW12yyJCQoJaxRrSKHo=
X-Proofpoint-GUID: 7Lt0kzVI-1Vm82qgpamKKVdGnVqarg4a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxMiBTYWx0ZWRfX7rXPf2LZZqFp
 S2xrXIbB/6sSLR4HVbDg1btYdxndIGVYf8Y3nIU0E0hH/LvLD74FyeFUgV2OxAsrI9u/6Zqy7x0
 RFwIV0pA5zEt1VZFo/IogWgC7CHGpc2meGLGiBO2ZhNY0wOF4PwiRxvgvXoZ1RUKbADj3v+QVc5
 bbYnQZPI9Od/RKYaJhsHvuoU3cl9HRZuMdNUMxs2IcWe6PCgHw/hrD2nSsmXNluZX6hywTsmeuw
 iRSZsQJi7U+BCXtPeAQOEyr7g4OabaBRAC+RUBh1pDb+VgCzQooughLiTDnyguT3DKPKrHvtwJq
 wCdRBQD5w8osSf9eP0Jxg6F6Q+5iFJGxHwtwNzH39pEi9Pf86LHU/fgnc7ZaWrdHdyawdGqCAgy
 K7Czq9Iej05/ZjW+Cndl6bJ4caDFQX0pVtc0ZfKnnNiAXraKoHfTby2CziVm1A9T/mrcwlaAv5q
 WxdW8E9UqMPNrbJ3U8Q==
X-Authority-Analysis: v=2.4 cv=CuMq4X4D c=1 sm=1 tr=0 ts=6b29f94a cx=c_pps
 a=SD1VBa2HPYRYF6UykHdizg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=NEAV23lmAAAA:8 a=sozttTNsAAAA:8 a=IQw-t_SEKHF5VBORgYIA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220012
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

commit 52a86e69e204 ("arm: k3: Enable instruction cache for main
domain SPL") enabled caching for all K3 platforms but missed the
AM64x platform.

Add cache enable support for the AM64x platform as well.

Signed-off-by: Udit Kumar <u-kumar1@ti.com>
---
boot logs https://gist.github.com/uditkumarti/a61106cb64c1aaa41950302caa9300b3

 arch/arm/mach-k3/am64x/am642_init.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-k3/am64x/am642_init.c b/arch/arm/mach-k3/am64x/am642_init.c
index 94c006aa350..09e55fc8bd6 100644
--- a/arch/arm/mach-k3/am64x/am642_init.c
+++ b/arch/arm/mach-k3/am64x/am642_init.c
@@ -287,6 +287,7 @@ void board_init_f(ulong dummy)
 #endif
 
 	k3_fix_rproc_clock("/a53@0");
+	spl_enable_cache();
 }
 
 u32 spl_mmc_boot_mode(struct mmc *mmc, const u32 boot_device)

base-commit: 05e298ee3420b4228be1d991f4d19bd052fab73e
-- 
2.34.1

