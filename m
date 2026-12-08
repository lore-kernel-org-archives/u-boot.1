Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646E1606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 08:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DRVF5QV5;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=OxC0fh+o;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=C1fUuUdN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 40B6C80CE9;
	Tue,  8 Dec 2026 08:52:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D05OSx40PgVw; Tue,  8 Dec 2026 08:52:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7DA6F80D17
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796719920;
	b=B608Rv8D4DDUQt5CHkkuTbWs4oQZID0t/4PDlGLKTy8JXz1h+2nug7NFKQUyHalMB6lT
	 8ooEVqRXB3HcYimbualcZratkwvcukyRf7ljnBcpHhuhZn8kY+Z66bZq7TjjEVftBa4WL
	 fyjiVUKhuag6ThoCW2/ak2tVAuL+a4KoeIbgWw5NV2iRy4MqNjSSMyL/BIZanS9DSJd+4
	 iWF1TIEDN8z4MnuKVWBLk1oK97Z4wpMHXmk+Rmz65rhnAYKKXu1k8PLei2PHKFeOvWcQe
	 rTHFYxaWtLyZ0xvjaW/9ZQ4D1foZodSLJZAHh/QnwD2MJg4TYk2wypAuQLWsGTcWbNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796719920;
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
	bh=S4FoHIFWDTXYki802LAZDsXLFTli9r85k/O2uB7r1z8=;
	b=L5eGdjrQiLYDPd4L5V0qMaPpcbcxDaXMQGJtiAQyfvGXsj1Hyz05gK+I0u09sKtmbnY0
	 ePakvbkfRI4eeDILPKeM5hWwXyPxInPK4ZnZ77E0AJKQxfVphgvb7CXqSbh7Qa3sELK6v
	 bK5taxEDQTyx818ReMYYb8BbSL9Y4fMeUZqcjubme/FHWWc5qlv8V3wRtdPJRImC4U4xL
	 k/uQLVhLsgmbTLh8rCfrxAUC2FD4ksfTKpdB37ye7qhzQQWhZrtebqvllL4Ysfx83k0uP
	 8kU/3IQgJRL9rkAAqSK20eVGqcluRlJWG/6c9+DRk60hvCko3qR979kj2L2yLLae9RQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796719920;
	bh=S4FoHIFWDTXYki802LAZDsXLFTli9r85k/O2uB7r1z8=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DRVF5QV5NnaJZ57uHme2cMfYi5cyNsFYmfRMSDAWXs3I3Z+arRoNUaWhqIjUkIwPj
	 CYUph44Hr98wVG5U35B7dT4uEvS2ZTu5tl19PQMLWFcNlv97ZEswMPaf+F6FIBnkUz
	 IOP7xQ0vGyl4+ir3QZ2MlLOw36M/wkSnG/kMZPkIaDkf36sle41UC6w7FxSnb6E9WL
	 uVTu2beDQ8AC7+04Zei1Apx9YIQ3b1elLwu+NP/RUQqcRvSxS+4kzBQmTbsM9J3mwn
	 B1AdM7pSKX3wPGyu1otp0va3YTZqwf1B9zj1SA/Hs0h+pSPFeEK+JQbawe+An90LP9
	 rGTSPNZ6iINcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7DA6F80D17;
	Tue,  8 Dec 2026 08:52:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 73AB9109A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:51:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 642FF60633
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:51:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jwu3Ka3OjxdE for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 08:51:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 90D39605D4
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=OxC0fh+o; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=C1fUuUdN
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 90D39605D4
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:51:57 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B879FEL605064;
 Tue, 8 Dec 2026 02:51:55 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=S4FoHIFWDTXYki802LAZDsXLFTli9r85k/O2uB7r1
 z8=; b=OxC0fh+oqSYIQiUacIqd0LwYmlJ1os8A4u6zzNWRcZ7K52b0PbuWF5OIG
 hZNGW7rv4LnSaGX63r2CKJnR+ld1p09eDadIKBZm/voHXURBAeSiFMvL+QqpxA/G
 4GkSrw2tBRw5QyFxRpFcO2A01pVR3/X9LezVIl07MEXj4gzxNT0Yu0y7PnQu6nhm
 1e8R5mOHRH7uzfb8SmVcuNM9v05KKInfeHjQf3pMSVX+KodcasLu8DHucpCzEnbs
 gghlYB2nyYOeZxrXWXx2cMWKnRnXnHZB+q9FQBx8rUB7RZjihAvl1fiPNLo0e+VQ
 71tcSz6vmf8+qNaABdjnb3LeaqUTQ==
Received: from bl2pr02cu003.outbound.protection.outlook.com
 (mail-eastusazon11011030.outbound.protection.outlook.com [52.101.52.30])
 by m0384305.ppops.net (PPS) with ESMTPS id 4je8cw9qnj-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 02:51:55 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S4FoHIFWDTXYki802LAZDsXLFTli9r85k/O2uB7r1z8=;
 b=C1fUuUdNg6MSY+5eI2GZ3auHONvdK2qhFeLoNlfgFys6e9xFa5uI4SLKMMyHwYFfZ1nFEvnFd1r6vtZtckTMch24Y3Ddw2cbj5rb3z0xjOayhUFYHXXfO/Z3iAokeXZ6R2pRQ/Z6aFBMfkqOmyHpT/bLCiwxafaZd16x5wB9pjQ=
Received: from BL6PEPF0006F232.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc02::70c) by MN2PR10MB4206.namprd10.prod.outlook.com
 (2603:10b6:208:1df::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:51:53 +0000
Received: from BL2PEPF000352D1.namprd02.prod.outlook.com
 (2603:10b6:20f:fc04::14b) by BL6PEPF0006F232.outlook.office365.com
 (2603:10b6:20f:fc02::70c) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 08:51:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BL2PEPF000352D1.mail.protection.outlook.com (10.167.249.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 08:51:51 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 02:50:08 -0600
Received: from DFLE202.ent.ti.com (10.64.6.60) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 02:50:08 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 02:50:08 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B88nt7K4074084;
 Tue, 8 Dec 2026 02:50:04 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <m-chawdhry@ti.com>, <a-nandan@ti.com>,
 <neil.armstrong@linaro.org>, <bb@ti.com>, <b-padhi@ti.com>,
 <ilias.apalodimas@linaro.org>, <vigneshr@ti.com>,
 <marek.vasut+renesas@mailbox.org>
CC: <u-boot@lists.u-boot-project.org>, <a-garg7@ti.com>, <danishanwar@ti.com>, 
 <s-vadapalli@ti.com>
Subject: [PATCH v3 2/4] configs: am64x_evm_r5_defconfig: Enable configs for
 PCIe boot
Date: Tue, 8 Dec 2026 14:19:52 +0530
Message-ID: <20261208084954.1043485-3-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208084954.1043485-1-a-garg7@ti.com>
References: <20261208084954.1043485-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D1:EE_|MN2PR10MB4206:EE_
X-MS-Office365-Filtering-Correlation-Id: da46cc8f-27f6-46cb-0ef3-08df550880ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: eYPqYwU4vvV0zs30/SSoHgZlnxeDbc4bzSZ0KpfmwKXJ1dvA9TdU94w6Q/ITRC5Hcy8nHg1f16yByQlEw+8ir1QTf7KTrx3rjeAKhHqjiDXlinj01t+Bsq7VcvWScPm6K5a1/fyoJzTs0d+9fn4sc9ConvoiHJ+WCApZHck2cohJ1fkaepVe22UYsMzQVM5vgfQHeqw9ewcKYHM6IZ2jof+ueIjkNzuEHX6c/eHtvGsY5chtQlKikMgzyjJpMFR5QdN9IIh0Eovt1rFQFFEIu0p4aKNDrslQJOtquw3UkBS8HiJbyPYjFEcmi8sesiAcC9A6N7bsuNn2NE9eiaFsaITapDssFTf6G7dpcRpe6gcdmKRVrNuDOfKOqgYANfc2QPxrwhI2LAJfzl6pabqmE8g/gy++q4u0qWATV+3j+RPse2xbHtGWa2Xg95qNwCMVmAZaWmFnBnUC+51TfFliBTX32zton9HFzyR7fC1ppsq9Gg7a6YVkfdWofZ/rd0ZXbZhhRv0RzCeWb/OxKklDrQthKiEFKRI7kEf0C/cLvmdjFeG9m4sRk5xJtyCd1p7tHVAl1dH8W8LBfzF4+bI/zqMcEgzh6pVxlBrTNJ2J0duDcS2cACPtyNQ7tKTMaJo6iO0Y1+mOLkE3g+STu/DoH/EpF2H/xQfwOuEW/3A354ZlCdDTtn7QGZ7l0xxiBbBx
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JMXzKzgCGP/Yj9vOyX9hQi10PjiFdL6Xh1enNlK2NcwJ1O+58RgQeu2X8OSQqNqtdbsMqqjXnMKlbRVsJqjbEISNhe+6flrjUrr67wvgrKXQWHA1wHBZJAWldRye5VKwBVtbc6d+0J4q/ZzyPRwIN2CMZ5UE3ZR6OVSz9aO5mvs5TO55fVoc7B9VLpX0PDr+cChxcwnFXFN94Rr5PMuYFHz3tjikhkBOV1z207+cTbuIaXiiswQ/Hm3U+SLhAMaqdmEqnwlbQOMyTYoX6eYDW9FiGMHBK9rtPNoUtBu0EuqwXSkZNCb4PuhP2iSEE9VWlPkWWTMPYYHnKIwfnFuNuwodmHAyzS3c413xbCFgf2So/xNcTU+M68cYRPUGldByGR9T360jUUzTDFBGs3t/hv3S3rp6EpREo2xQzl6/YHEKO4X6W1PDKJb4J1ku6ujX
X-Exchange-RoutingPolicyChecked: DJSiBGB1W021LX7d8THHEfhDt5MVCRR/qTlRZ6s12xCgtiKQk2NT5bBMxKsztsVOHN8pl+WESUk2GcDM6A3TKUc65LSI68GSRHMeVzANIuG07/kA8dY68M1sIRTFyIFeJJLSl/6iWZfcqSmCNcGgbOx3Ih4YrL0fr6XpAoJlhb5DZGaCja5y1QQJTUl2wE0DXIc+8g2t2ibCjFoY1xnl7G7jibd0t8jwno70sY0JYDXBeMnI13a3TR5R4xKUeNe8EWUl/mPzbcvVIqB74M+bSIQBhJjR07seJxX85kJPWuZiDc+0FJlzR7O/nBsIQITPF909SamougUR5F9q6pErAQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:51:51.9725 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: da46cc8f-27f6-46cb-0ef3-08df550880ec
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB4206
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX9B1eUop66+nt
 XuKx++oHmhm118KsTLvy2Z5LMI0qlDYZaHG0JEKaiAwgF5i32ebLfv1DAssPIiDEOdREHHQxfxT
 PihdgO8Wtb40oaP3LBg+eFvnYwKwrNA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX0Z3ji/7Ht8uN
 D9dg4cUant1854YLUFVpyBinTR4BzyctPCDaEkYpY5ACSYcTqi0oJIdlZZ49BbqRILkB1M/cP5E
 9CrxJ2v5t97zRqq4eCi1Ybsk5bMPvBPWuUMQgz4v8df7bWTj+rlAGLK7k+TYwcsS3ZJzUlkaeAp
 VMrYICnJ6MZoGyWn3HvAak+amTmyE/DVSXbFxDaftCGH5ltVdo3LvBegL1cx8/C1jigz7C8zo+g
 +4H3YGgxo2rCfYTjlDt1uRePxWgvjcIxcf5tqYEHHBQ8102BsLHy9epo6MlNs1L/ZHrs1ANNj6e
 G4LCyDeO448Zr0FnnpzlDMrdlXLPif5qSVwKRklEfncRelKJFza/naSvg6QpxAzIzK3RPyBmiMA
 YbXtv90csR1xRbM4crFhh/w5QxFh4C2t/rqZSUsNcUegEbfhiKhQA+eO3QqtcRFzakjWjKkveMd
 mgTvq/hU0l6/cf9T/NA==
X-Proofpoint-ORIG-GUID: vI8467pJItcOLfwhg0owo5lXAzcb4nL6
X-Authority-Analysis: v=2.4 cv=AZIkjHXG c=1 sm=1 tr=0 ts=6b17c52b cx=c_pps
 a=lnATZ3Q5w/Ci7ZOK4Uls6Q==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=4zYYgfkGMnrZr2AhOSwA:9
X-Proofpoint-GUID: vI8467pJItcOLfwhg0owo5lXAzcb4nL6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080030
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

