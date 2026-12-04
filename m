Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA11606A330
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oE4oQu6G;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=EOdeg0f/;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=SPI7ZiCh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EAAB861B81;
	Fri,  4 Dec 2026 10:56:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gglgW7O7zmS3; Fri,  4 Dec 2026 10:56:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EB9D561B69
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796381784;
	b=I8x4/dWUzezIZ31y2s4cUapPQpjl2SJ96XxPdnJ21m3wOcLgkgSB4lC3AQs2s4Q0f1PI
	 1csWB9dimecJ21jWpReGBiBZvD6zzUPpsp+vtgKJQEuVoJ56OfYZHEnDCLfZJCht+hPMK
	 01pKg5+MQpZintl3h1QUKVSur9YgxT3AR9yaGpEhHyUuPvkP4KaLq0BNRuD3fqn9Tiq6f
	 Q7lMtBCeeabe8EsZAwrm2qD1+v4lBoYPZ+J+VryL8xY+IR7xUEonWXu3oAERsww+McPq5
	 h/YgjhWM5KraGsp1rkKWv9BnAoiUk9BWaQtDl44XWu4Y950kbz4Dayp7lV4URHCJm4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796381784;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/RqqwsYUkoRiqffbPw1VSzxh42viyP3w/GCmZUH12I4=;
	b=TuEwTiMpKTdbd3H/e+HlLVwhqRavfJfGc/qGhYTAlZF+0XECPKdZr2NZzF1jSrDsN0HC
	 uleEkjb8aCtPkNraHRaE7cq7fieGcb489nqPrwh9Qzrh46mYHWUzaVJU2KnnCD4ZXPKMr
	 637Ts/b5MtIk/Sx8zFNwPAFLT+crWrXRDzckRSpS1qN/Uz//3gKZnHhegiFUbxFMaMnFB
	 L+UwOospf+smjYI87kYyDUk5R1UfcD7GOWNGRltufnSuKmpeQL+zKyAvPzuFqkDgYDOFZ
	 NPTadcZU4Y/OnpfIOGb8wkduw+RwKjFd46i4Qi/N8tyjR0YglkCeSSA1z6d3hbxn86g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796381784;
	bh=/RqqwsYUkoRiqffbPw1VSzxh42viyP3w/GCmZUH12I4=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oE4oQu6Gf7v8cQpL5fFC9Adwp8tx9xfFcRhviRIObgRDhRBucZoY8KmZcCsnPnl1A
	 IZVmb0N7uVZjZ9y0j9BIWsSBw9yu8DibFwZgzRz72aAFjcsWPuyWWxGptKYmvxWp+Z
	 hsJNNu9xQCf2LvQJVFYCCm/mUTmBTiXlA/HJy5jJFQVzbRer9VZz4+of9prO49R6b0
	 dygPP7FnId14c4C6OdpA+xmLb9oxno7v9SBj5et1O4/04kCh86f02W6vQFSbFnKCKs
	 H3w00mSWQRgilcTFipHSXZmFfi0Lq+LYxMUbL41nkNfZ1TkDTPfUESXrSZ3a3ccR+U
	 8O+qQz41afUvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB9D561B69;
	Fri,  4 Dec 2026 10:56:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 114E233E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:56:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0319040C00
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:56:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D5dn1CSPprrw for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 10:56:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5965B40BEE
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=EOdeg0f/; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=SPI7ZiCh
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5965B40BEE
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:56:20 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B4ANLTW3085509;
 Fri, 4 Dec 2026 04:56:19 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=/RqqwsYUkoRiqffbPw1VSzxh42viyP3w/GCmZUH12
 I4=; b=EOdeg0f/B8VeZn49VsWxF9NjtfgugOsMlXu3kMBDKCD4at/EH7rUVeynG
 aeO6L967G40NyLBbP0obKXBDvbMXNroTqevsN8AQ11MoC32vjx5tt7wcaaAqwzGx
 iIeC999q9SUspLP2qybaj08ClQNrMlt6FXBO69gBLHdbv3NAqkB1vCRnwMt/tHJe
 xZTgo/E6kY5G1/oZvEcv7byh0Z51QCTEHRtIz1Fjbb+nDYEClfiCuVbrfAlwYkGW
 Ow/5otiDf3uaege9Q/nLL5ipB3JuM+Nu224Dnt3OnGJigWgCCUO/RHp2pzBUX9Wk
 Q4yFtT3Z0JA2VujCUhJ/lc2s1wlxQ==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11010034.outbound.protection.outlook.com [52.101.56.34])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jbqa11e66-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 04 Dec 2026 04:56:19 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/RqqwsYUkoRiqffbPw1VSzxh42viyP3w/GCmZUH12I4=;
 b=SPI7ZiCh/hvAEkiwCAa6mqfWcQOo443CgnNXnI0294/xn/q59CWqFMONZIZGYVu/obR2n4qryyEF1xPBUceeEtvgYLNj8F4uN82jaJahsldpuPyhX7av8qKu32O1FWfV1DK23IkXsqFKZ2yWGIKrniXb2GAmQVKMtAT/gINxXww=
Received: from SJ0PR03CA0082.namprd03.prod.outlook.com (2603:10b6:a03:331::27)
 by SN4PR10MB997921.namprd10.prod.outlook.com (2603:10b6:806:4fe::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:56:17 +0000
Received: from MWH0EPF000A6731.namprd04.prod.outlook.com
 (2603:10b6:a03:331:cafe::7d) by SJ0PR03CA0082.outlook.office365.com
 (2603:10b6:a03:331::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.11 via Frontend Transport; Fri, 4
 Dec 2026 10:56:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 MWH0EPF000A6731.mail.protection.outlook.com (10.167.249.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:56:16 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 04:55:57 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 04:55:57 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 04:55:57 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B4AtnV2427281;
 Fri, 4 Dec 2026 04:55:55 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <u-boot@lists.u-boot-project.org>
CC: <s-vadapalli@ti.com>, <danishanwar@ti.com>, <u-kumar1@ti.com>,
 <a-garg7@ti.com>
Subject: [PATCH 2/2] configs: j721e_evm_a72_defconfig: Enable config to
 auto-probe the Sierra PHY
Date: Fri, 4 Dec 2026 16:25:49 +0530
Message-ID: <20261204105549.667127-3-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204105549.667127-1-a-garg7@ti.com>
References: <20261204105549.667127-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000A6731:EE_|SN4PR10MB997921:EE_
X-MS-Office365-Filtering-Correlation-Id: 32807108-96ee-406b-3f21-08df51f5386f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: AtyeJSVDJwnfD87Urj8/xFA4Rnhqst653PeGwFeRFwXq8KynKjvTHg1xsOckKb5G1IDTl6RPgOHUgzFNa7UVKKJW1UNZu1CBBbNBVVWdGW4AGQNbA7cgM1NpRzqCvc1GdEOxQ+vH1sNZu/iuRvAOCnsXkovsvrX4EwaL/0TDqZ4QiEbJ1D8/A3dd51JxfN+OrrSaCn+CLzmsTFB+4tfqPNkitXiVsWYa5eW2GMW5IFrQ5tse8CXmPtPcMjncQxtMXWu8BPKAQUvYwURfktgUH3MU6fUT1yDLQ/Iyx6MXv+07cQBsRWRsqor8T1f5COr2zRUlDkgC70qhqgJU/a1WernL1wVCTDMVV2i2wXSfb4xKQ0Fhi7X5MGKDzd0T/EYEfq33zJ4z0BydmGoEWc+rsFV1D/hOjd+qpE2mSQyOBayrWSyIohrb5+eFOOhC00QSrDaOI1Ji9B4w/qTTABt14NkZzxaSHaaX1ykgBqKnZjV9sE5Kd3SenCHDd1s20FE78uL04I23Bq8t5MryyTTz3+m1bpTQoXpgd2Orgnlf+5zQoZwHOxP2s6qgLyUs1JxwbD2HCS8Bput9UAAM2YYRuudsYkxstSP0c3jIwbq/66mewSJFwFyQej1AyeOp3QeilOWTC9AZXnQwo9HaP/eQ94ldcgI1kt3C4Ecz6a43NQefgS9ZZgQzCw0pWJwxYRLryEPn2ijsze7bjI16cNsE0w==
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HnWpPYrXPCozBI0zTUUbYpFypx4r/IH+mKfKAnxi6E+nEDnPbeRwS+df9LWpJKfA50YEH1/6m104mwqJVVdiNozgpDJRATDDDjHHFK/As3/yomHkuwyBVeF3Go1m7sUGVeK32TGoHdYL8XIa/KlcdndZaqGwUxM8yBjqlXH5/lKG4L3NXPuCd8P4YzeDkumOGmdQisA6PtaPxWgWhC71LR3ChrZRDAKK4BcC5yNEkfHtU+MfvaGqOf9QSqRR7yhKBwjnQJvGgUGKl0vwx3lxzbeOdPXkhXcBduNAeuqtFRgz6p01wMsaxB8rv4QQ4NTgrwoGystwL+tMkk+DoNtDaGp88kvbQ/IsrJv0Y/bW1KEAp9UbCm/Y8Fc6W/URN7/Bx5VST6fGvvt0gfxVOyGCvV9g2lrNBurMC8T8CFk4S0eqICIG2V1xW0Z108rEaTJP
X-Exchange-RoutingPolicyChecked: OWzCAWvoC71YRPvgZUPGRl6Bb7eCANyj+tsCQMN0UJDP3PccEyJ05dZBDNeZv7++n7SCCyKHvGScvv6DTdlewZ3FlX95X84UwLxj2X45doQe3KtJE0UaauVX3pfHlsium1VBzPpfClwhvGYYC7RIutiAqx2EkT5+rEzT10XbUhIDLnWe8dOSjfSvq/NYvm3vmKnXglR/uz6tPjQCquPWNF7SU/yOYNGi3J4HfXmIuRmSVmqPkdEzVXvqvE7wwxBOfXtpM+kkmXvpzPTLeqn7A18M52rrxKVNApUeR5uMERhM8GC7ZBTr37vtp+85Z/lVdPywd824U612ThC0UklUZw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:56:16.4139 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 32807108-96ee-406b-3f21-08df51f5386f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000A6731.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR10MB997921
X-Proofpoint-GUID: Ti81wn3Lrs_gG91dQ-A9_CupuXfqPhHX
X-Authority-Analysis: v=2.4 cv=NvxE4MdJ c=1 sm=1 tr=0 ts=6b129c53 cx=c_pps
 a=KX2Ufr5/9I0VBrHrQzOW6Q==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=vMuevDPZNP1N3GAXpTcA:9
X-Proofpoint-ORIG-GUID: Ti81wn3Lrs_gG91dQ-A9_CupuXfqPhHX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MyBTYWx0ZWRfX8XZOHkoUvUA5
 yfbZiJr0s9QVyXe6s5YpBe+sxabByQWL06jglz7ADi6u4gW7taBhvSRDtFgpYJsGwugBewJ8kWe
 NS3cm+zV4wcpHncMI/fb50WR7rdMqwo4rP+I7hopz6sTJpzPmIuehwzUMSftXOOGh31e1cH/T3a
 y74phOMihhwMqK8cm+vkJhne0umNi4AYMmeM7CA81MNRXdBmA5lZOd/wY4ZzuR1JJR5wpwL8Ito
 W/ehtEI7PL4l3RKq5Lfrj6Dz73U9ozWOjO9mEnc8B+z7xdsC75QE1vTAMwntZLcQYIWVSFVsHMs
 q8KlHhMtlpUmYpacDFUOpHQkfBGZ8u3rQ1K4uXG3RAU/LuRqviksMEcYuKkCm4mdNErd+ghLzdY
 4bx1rklTUxbWLM+79jsYYInoTpt52268KYBoapvbmoxZ23vR3bcNpT+dlmvk8b4p11QvDzNUjet
 ffxs7Rg38sZi5AvO+sg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MyBTYWx0ZWRfX+GYm9MIvACS+
 uHpxo9l6eMjDxATR5urNfBvagceTTEFqrjTRwIgEhJ7bLejEVG+bT2FJzKqD9yolOzgLXy9cwbB
 5k7DoxkYKrLehRF9LoFCcfcvsYVaBIk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 adultscore=0 priorityscore=1501 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0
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

TI's J721E EVM requires U-Boot to configure the Cadence Sierra PHY
unconditionally after binding. This prevents any rproc firmware to
configure the PHY, preventing multi-core race conditions.

Enable the PHY_CADENCE_SIERRA_AUTO_PROBE config for this purpose.

Signed-off-by: Aksh Garg <a-garg7@ti.com>
---
 configs/j721e_evm_a72_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/j721e_evm_a72_defconfig b/configs/j721e_evm_a72_defconfig
index ed94fff08853..e1c218062666 100644
--- a/configs/j721e_evm_a72_defconfig
+++ b/configs/j721e_evm_a72_defconfig
@@ -155,6 +155,7 @@ CONFIG_TI_AM65_CPSW_NUSS=y
 CONFIG_PHY=y
 CONFIG_SPL_PHY=y
 CONFIG_PHY_CADENCE_SIERRA=y
+CONFIG_PHY_CADENCE_SIERRA_AUTO_PROBE=y
 CONFIG_PHY_J721E_WIZ=y
 CONFIG_PINCTRL=y
 # CONFIG_PINCTRL_GENERIC is not set
-- 
2.34.1

