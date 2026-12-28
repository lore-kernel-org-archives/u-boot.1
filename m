Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D933E606A6A1
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 10:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TLC7WK1/;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=AZ3uuuGj;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=F7VArtSA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A9763405E8;
	Mon, 28 Dec 2026 10:25:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vELevyysQn3g; Mon, 28 Dec 2026 10:25:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3D1D2405C2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798453510;
	b=NRb7gF+YPW/XSJykHHi6uHa6v5u9nVr1N/eZuPm2gFuD1Q88lP8HvlEj3qM892qThWDS
	 n9xFDQYP84oY7L6ATsph/9zsNYa373QcxhZrwJAuYqZzZ5wBTRGmUvkQXiVgf7pPdPuDW
	 u5wsa+M3oYvsHBea/VnCyjWpcxf3n9Ebzgc8bIeyJD52b11yyyV5pn2omwU85CiDIDy6r
	 RAGLvt+gV3E3eAx6nnjVPPnw0p6OxWy+jcauQ/G10/k2vQAAUTebxCH4YeaDwC9RtPjb+
	 5fFzvDeUPUgwrabMmWaze3xSvlBrXMC2VxK7VJ368L6zwtBcZUDj/tA5sDFhlfaDHtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798453510;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	bh=V0gd4jLtlnHwB/VsX3BRY47DhWMpjbwyeVEAvT5HlHg=;
	b=XHg5Md37LADA0tf1ba8Zu6kiyQocAJpEONwq5UHlF+omPYhF1bJ7t/9ubHNseQ1WaAAV
	 cOL2Lz89S3HwLQZZ+GvBBLMODU0FCCypMIH5YlSB0n+VWPRXJk8cc2iI7gcOuJXWpamRq
	 N9ceqDJlAaxqhcKRX2HKqlBrH12/B+MqQfmOYqNA875W+y+tQthoCBeixdPNl8r5BAr0K
	 U5v11hyjfDPSJb8gPRy3BTEn9gijE5/rpsuClL16QLb8yuRKJcP7/Bobq1Cw2JYE8rd2c
	 lf/WQPY84YMA1WiT2yFc5X2PbR4S+VL27RfukU6BFiD1zd5IHHvotUsmNTVesMdEpiw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798453510;
	bh=V0gd4jLtlnHwB/VsX3BRY47DhWMpjbwyeVEAvT5HlHg=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TLC7WK1/Nt8g0ijdFuaRibpehsjqhVEB8UZNpSdxQmBgYKOTMhJLb3Jlt9Ko2tKV3
	 ru6qzr/PWaAf/z4dUeQstZVGzuR+Wj282KmAtvA/rbfsPcM1/dZNCLJI1SSLZKvIxR
	 ajYK4jiWQtxGZZzSCuQX3/msriHlgvEhfjCG84ZZZulwtT6pd6LQ+3MJlmEU7MeZZ8
	 N27dbTdc1fwNOKyJoJznuTV2i+nQUdMH/rdV4zzH22Iy5AbH7rzmTdBlRIonoRa/Y+
	 0hrY4iSQYNi9Ctk93RtEBKQQIYSW6OGwN5Znf2byyVB9IrH+sU1t+xPOThE6EELI5o
	 QjjYfUGRjmKnA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3D1D2405C2;
	Mon, 28 Dec 2026 10:25:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 27322D1
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:25:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2367B605EC
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:25:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IZr4hj4a2ZpY for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 10:25:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 37959605D9
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=AZ3uuuGj; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=F7VArtSA
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 37959605D9
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:25:06 +0000 (UTC)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS7qJDu1978584; Mon, 28 Dec 2026 04:24:51 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=V0gd4jLtlnHwB/VsX3BRY47DhWMpjbwyeVEAvT5Hl
 Hg=; b=AZ3uuuGjWeHnqOO2wU1FwQq5F1f0XtKNu/qTWlwojDHUPS1jNAERJP9xc
 S88JDAZlxaDAv6Q2r7fCTkbWLc0XcdRUecZJjgGVNXdVZpKWAXqO4Mpo5dp0rc4U
 lJUhfwvB13C05aYrZ6Af79DY2f5w31SD3l11kKDpboMjmICsH+yNp0nRupp1PsfJ
 OXmQJC4C0jVgE2kQeRpp7sO+9fWwv93j24tQ3uuOmeQfoq2H+5ZHwYp+QK/iyzp0
 w5XSNkKwiPv9XNXMkcLnCaaAZQ94usQmzZJH8uih9a7ZmArUKGFCw/Q26iffzxwy
 jUXWycfEqQuU14bDerq45YFdf6s8g==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11010032.outbound.protection.outlook.com [52.101.56.32])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jtwksmnc7-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 04:24:51 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V0gd4jLtlnHwB/VsX3BRY47DhWMpjbwyeVEAvT5HlHg=;
 b=F7VArtSA6lJ9B6DKorUDBa8EL4chyH4uyXBKXqF2luv4+SsjnA0V1FEv229O3gH7WedCmqmA/+fpU1gZOet580n3iLIGQRWSD3WpcTFWQOABWWhQo2Wfo77RL5PNorPET7wtMEZubs6lTtO+Li7TmvGtstL1opyzjuQYmkj1A3E=
Received: from PH7P222CA0030.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::13)
 by DM4PR10MB6136.namprd10.prod.outlook.com (2603:10b6:8:b8::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:24:45 +0000
Received: from CY6PEPF00000049.namprd03.prod.outlook.com
 (2603:10b6:510:33a:cafe::49) by PH7P222CA0030.outlook.office365.com
 (2603:10b6:510:33a::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:24:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CY6PEPF00000049.mail.protection.outlook.com (10.167.247.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:24:44 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:24:01 -0600
Received: from DFLE213.ent.ti.com (10.64.6.71) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:24:01 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:24:01 -0600
Received: from [10.24.68.129] (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSANuCT1721799;
 Mon, 28 Dec 2026 04:23:58 -0600
Message-ID: <228dedbc-47c0-4a56-b2f0-cb4a3ef7a330@ti.com>
Date: Mon, 28 Dec 2026 15:53:56 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] common: dfu: move pci endpoint setup to common/dfu.c
To: Anshul Dalal <anshul@vominov.com>
CC: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <michal.simek@amd.com>, <james.hilliard1@gmail.com>,
 <neil.armstrong@linaro.org>, <quentin.schulz@cherry.de>,
 <marek.vasut+renesas@mailbox.org>, <visitorckw@gmail.com>,
 <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>
References: <20261222121651.2364425-1-a-garg7@ti.com>
 <20261222121651.2364425-2-a-garg7@ti.com>
 <179844583768.837140.2130287767116394213.b4-review@b4>
Content-Language: en-GB
From: Aksh Garg <a-garg7@ti.com>
In-Reply-To: <179844583768.837140.2130287767116394213.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY6PEPF00000049:EE_|DM4PR10MB6136:EE_
X-MS-Office365-Filtering-Correlation-Id: 87280234-fc11-4463-b2e3-08df64cccac0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|261223233116899003|36860700016|23010399003|1800799024|56012099006|4143699003|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022115727099003|261022105027099003|261022075727099003|261022113327099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: w9Ojo2FcKIPRSlyJbD8qnpKl736IswTZRmDnaY38PdeQdQJWPKN5wue0tG5lCMhjNm+PqL5oT+rFvIMz44vwgQr2/qfbbztFUNEhAFQqgazg5AGYV6qckYBdctQ/8gGHXKUCJkvDcLkYxAMJct5R1A2FGEJdYkEBo2KByU8MGk9r4va/gF09eLANtfLWMmktoqQoMnkvx1SBP06pgNGB41T8lZSlWpIYEnm4qRICcDSm0Dpk6EyyRgIveE/2e0ZEfFB7HBlsnedIw65zLq7zie08v1JX65pFLJkBzMc9oNlxdGTPYBcWeDoHD3GcAKv8Fisr7Ytwqk5cuv56I+NGet+btrql+dyGkVRNJRxEFeV9qc7bOIhTppl2HgyU/Rm7tVzEiT4SQjT9m/cK3vV4A5e1WCJB1ePZ5LaGnRL+rMJKgoc1iHX0avqYys9XdKqk4ZwxMNt/VuDtInO9aydf4IkRs4xmKbHK3NRsEsyCwiuyn2yN3IhFYf4ONXSBuuRzAm/aS6pLJlYmdXA0iA6NTiXhwYzqAgDdOGig0gorIQN/W2x+yKAXoocoV+ZLWF4PMv9Uwy0+4GYMGzgX2sE/Pp+Io4MoZ40B3ZGQlxrfnAxdU8Sh14Pg+3KB6tKJ1a06prjDgdVj+sh01xzL+c6FP33NuoZc/TLLlQ1PcxFfTzwPNBTJpzKLeuegB+VabzG/ZuF3KA+/CXBDiNtbgjE5gw==
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(56012099006)(4143699003)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022115727099003)(261022105027099003)(261022075727099003)(261022113327099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: z/jlEn0aEnMBNj/WePFl7nMiUc+IsV+GAjS2ykzKlDvimoZlKqaLWBVoVpNqn8ckAfaegTA44VqDQD5AFUk8vgIRfQXEznYbFAq2HJj3espFKlSiDNODDWmAfcxE19E/5EMpcs/DTEdaxvGGZIJrc5QgrZvjP8nnZWE991MwOkRU5DhfMAZn/jqLJs0qLpz3EgRcQbQvAZsPbzkPfLEyAVDjMnP/X3ZAjDnE9tHOj9RXshLFWoCMKg1JfvhTCxMdBwn1ZqJWr2Iv+tKhYDmjjOrIQwLJMjE169eXp0FRVdO5SiK1YCVRWaBlE5bV2buHFKzPzXQbSL+sZfY+AoCO0CGqaiEY1DkecizjiF4T4M2dldDrk7aB6lIPHDoyYlOiGPmWA8E0DSw4pAMFb3bxqBREnYijhglkwLNyWNxBLGN5lsJ7fS3QxF2yOMSnXHjG
X-Exchange-RoutingPolicyChecked: JEmyG82ZAtnIuWeczNa9vFWUeoehItGBkwx1oFkSrmK3f31HsJalaAQeb4ve4q9RXg2ccbaZsD3+f8A01DfDTiumCkGrJ/Kom+5wEwOhPayLDAKEMJwd/NGdXg+y+gdqzEoCCMU0oiyvpVNVGMRMSRT2u3Rdn+mmd7BbVt9FCK9K20zqB1rfE6YMH3UNJe6q8yQTNkIgDEDamQbkIYFeSTGzoyPvHQeX9ILc55yYplLe5XVLGNB0v/JwE8DmE6mynRqIUXAUa/cpfgzA5l1uzZC1UlXOArrJmOU0CIJVzYlr/OGfS60f8r0iLS76U/SCrsEvSoMQeNDmaW3i0zNYSw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:24:44.6746 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 87280234-fc11-4463-b2e3-08df64cccac0
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CY6PEPF00000049.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6136
X-Authority-Analysis: v=2.4 cv=P7KvFSAu c=1 sm=1 tr=0 ts=6b3238f3 cx=c_pps
 a=JAdTqqN4+A8LnUbrk8iLvA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=1sW-YSe0qnPIgXT7pyUA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 3YerxeNKVg756RoVSO4qa0Nlog46UM9j
X-Proofpoint-GUID: 3YerxeNKVg756RoVSO4qa0Nlog46UM9j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MCBTYWx0ZWRfX2voD5Aa1CS5A
 HkBskL+QD+yhmlSqlGTtUlpwav8pMh1NQYa1bXW9sdCieiycdiyN5sKmnwAW49Wrem7euh7YzOz
 cjLk+AUp56QaSDSLyK0Y6viO4emHQSPzZBd5jOvcC37ASFqjEEztwGgklnAoXWxFSdWhUp8Jq95
 ccOjp84ChNIIoArnzjj6E7ZX1zbK27ktXXJJkf2eYF+aBDdAffcWzDzmODSpSPGdWWMNFnw+yld
 k2HHCvgTV7cNC6Plwio5IWr6vAVdcqc7xVqQdWD/BX04sUJlGJ3Q1sOWOS4q1Hpg/qZKJ0OHjKy
 pM3+xUYCwGXiesHTbtv5qJ5pWZO6LFPrNuM3IuM53QMGLU/bjQeBQhYOXzkKjtI31uAeWdg6tjY
 uuBRl61YO+4PF3JPtS2wfqcKILYBCYNrzsJ5orvyAz+zkaqIlvvCpRqzX3w7APh7slTK+zmhIwE
 6Vwh1AHioluHNnc8bsg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MCBTYWx0ZWRfX9Es7SLasc7Fd
 7HRhGxXIg5mwyp+hkPHqDIISsjnHachOnKxZCDw6MN0M6+neqzLwUV3us/6JVfHcCE498nYPWLA
 zgqbfQ4W2O3JtIvepM9U7LX83khiE/o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 bulkscore=0
 clxscore=1011 lowpriorityscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280040
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 28/12/26 13:47, Anshul Dalal wrote:
> On Tue, 22 Dec 2026 17:46:49 +0530, Aksh Garg <a-garg7@ti.com> wrote:
>> diff --git a/common/Makefile b/common/Makefile
>> index d62ea34599e..6f088b20aef 100644
>> --- a/common/Makefile
>> +++ b/common/Makefile
>> @@ -56,7 +56,9 @@ obj-$(CONFIG_$(PHASE_)BLOBLIST) += bloblist.o
>>   
>>   ifdef CONFIG_XPL_BUILD
>>   ifdef CONFIG_SPL_DFU
>> -obj-$(CONFIG_DFU_OVER_USB) += dfu.o
>> +ifneq ($(CONFIG_DFU_OVER_USB)$(CONFIG_SPL_PCI_DFU),)
> 
> This might lead to size growth for SPL, has that been validated?

R5 and A72 SPL image sizes increased ~32B and ~24B respectively for
J784S4 EVM, which have CONFIG_SPL_PCI_DFU enabled in the defconfigs.
I hope this increase is acceptable and won't create any issues.

> 
>>
>> diff --git a/common/dfu.c b/common/dfu.c
>> index 1af8194139c..cc297da14bb 100644
>> --- a/common/dfu.c
>> +++ b/common/dfu.c
>> @@ -118,3 +122,53 @@ err_detach:
>> [ ... skip 26 lines ... ]
>> +		pr_err("Failed to write header: %d\n", ret);
>> +		return ret;
>> +	}
>> +
>> +	bar.barno = BAR_0;
>> +	bar.phys_addr = (phys_addr_t)CONFIG_VAL(PCI_DFU_SPL_LOAD_FIT_ADDRESS);
> 
> Does this mean the binaries over 'dfu pci' are loaded at this hardcoded address?
> 

The binaries are stored temporarily at "PCI_DFU_SPL_LOAD_FIT_ADDRESS"
intermediate address, after which dfu_write_from_mem_addr() loads the
binary at the backend storage device and location defined by
"dfu_alt_info" for that alt image.

> If so, it would be better to make it user configurable by an env or as an
> argument to the command itself.

As PCI_DFU_SPL_LOAD_FIT_ADDRESS just acts as a temporary address, I 
think making this address user configurable isn't required.

Please provide your insights over this.

> 
> For SPL, can we reuse SPL_LOAD_FIT_ADDRESS here?

For PCI DFU at SPL stage, SPL_LOAD_FIT_ADDRESS defaults to 0x80080000
for ARCH_K3. However, the base address of the PCIe BAR (which is used to
transfer the binary) must be some address aligned. For K3 SoCs, the PCIe
BAR base address must be 4MB aligned. Due to this constraint, commit
cde77583cf0b ("spl: Add support for Device Firmware Upgrade (DFU) over
PCIe") introduced SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS.

However, in SPL stage, SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS is the final 
address where the binary is loaded in RAM during PCIe boot.
I am planning to add a few more patches to v2 to refactor the
SPL_PCI_DFU implementation to follow the unified code approach for SPL
and U-Boot proper stage.

> 
>>
>> diff --git a/include/dfu.h b/include/dfu.h
>> index 80593a906fd..31b86073df4 100644
>> --- a/include/dfu.h
>> +++ b/include/dfu.h
>> @@ -449,6 +449,22 @@ static inline void dfu_set_defer_flush(struct dfu_entity *dfu)
>>    */
>>   int dfu_write_from_mem_addr(struct dfu_entity *dfu, void *buf, int size);
>>   
>> +#if CONFIG_IS_ENABLED(PCI_DFU)
>> +/**
>> + * pci_dfu_setup() - configure PCI EP controller for DFU and start the link
>> + *
>> + * @controller_index: index of the PCI EP controller to configure
>> + *
>> + * Return: 0 on success, negative errno on failure
>> + */
>> +int pci_dfu_setup(int controller_index);
>> +#else
>> +static inline int pci_dfu_setup(int controller_index)
>> +{
> 
> This else block is redundant here as all the invocations are already #ifdef
> guarded on PCI_DFU being enabled.

True, will remove the else block in v2.

> 

