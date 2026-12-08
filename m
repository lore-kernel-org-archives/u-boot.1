Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343DB606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 09:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cyk50IG8;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZfLTkzVs;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=fM6/yUmj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D7474059A;
	Tue,  8 Dec 2026 09:38:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l6UkVlaauXjF; Tue,  8 Dec 2026 09:38:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A643840572
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796722697;
	b=UK8tX/I8ba8T1E12YLmW8gT5N9tEq3JvVIuVR7tvQd3/OxwTfZg0PoRoTliBVfXMgdVj
	 9+kwrOebG68LNkjHI8NAGo0bZmpE4w3P1ptaajE1RRsCnW7QfqxlAKDqUBPE5ScTOIBPs
	 OQ1mYbBNW5ToIX97qrdSrlg7HpRBjkD+jkCWV9gAmw82BNg6Keu0uvtSna5+5jP+vvUUa
	 4s9rJ88VsY2RPRtEueITVTY1pGMgygLVSebj+nHC9ioq31K6j4jN87o6r0cAriivN2G1p
	 IohE8eKXtiPHB+ukhX9uHyxCEtiZP4t/XYrRcATSf1ZRDnC7YahdUXzoFF6Rpbg2W0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796722697;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:CC:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	bh=EVdDMFWai0Th0PetouKT/aEXV+WQ4f8CJ8fYStC4LTw=;
	b=aEEA5P5N0eJfupiHFPkLmSGVVGBdOB6BD51DM3jHT/8Lbgn0og/LAziMvbztsgrDNc9l
	 8zlT7dmmY9J7XmG3348xP3TWBOlR1yJgy+FvT77LQ7Kuh1mRAgc4GX8Zww181JuLas4tW
	 V3hmBQ56HfNanueQZcgKuU2g04L5gcUk4mWitux2ydDwgGnweHvlQqh7LzFq1q3QtBZi9
	 VBDZHqB9jdLPHloUW/hT5nGwuFIpLqj98eTBbcT+W+S+OGQaqilh79aJXBi/rczIr8mff
	 zcXQBrrXGbKbhUHp+ZEcONFwkLbhy6FjhV04LJNnO5jJwwtH/YhRZb+aH4A78qIyfgQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZfLTkzVs;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="fM6/yUmj";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796722697;
	bh=EVdDMFWai0Th0PetouKT/aEXV+WQ4f8CJ8fYStC4LTw=;
	h=Date:CC:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cyk50IG8scCdBPXGBXN5cPRWOR3pMF22NjBa1XpcoTFBKFMt7kqI2TIpWcGamf9ga
	 Ka6k/ShKx+Mxxwi0zq06iqO8TowGEqtrOxEkI4/ka1beUfQn2iWhHBw2e8lMK3fN3Z
	 5wpqk4M2uWNcLpZfuFRLyw+9G1XwizpfFbkjG1KbbkTCLI5fYH6hFUR1Ydu7GORB7v
	 9zGt7VBIfEq9j3DlGpKQQyJ27+gDGLvK5UzCDyln4cWJ8U4eeWhLdABoDh+HhlnEWI
	 d/dPc1oPMl+44f5gSqqoAc8011lI8CNRYMbmhJzTwbH1njGEApv0gWqXl36LShjM74
	 Ie9rCk9Eo8V1A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A643840572;
	Tue,  8 Dec 2026 09:38:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CB3C02BD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:38:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BD04440572
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:38:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4WID5sm8uR1z for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:38:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 89ADC40556
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=s-vadapalli@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=ZfLTkzVs; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=fM6/yUmj
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 89ADC40556
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:38:13 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B872KMF605099;
 Tue, 8 Dec 2026 03:38:11 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=EVdDMFWai0Th0PetouKT/aEXV+WQ4f8CJ8fYStC4L
 Tw=; b=ZfLTkzVs+s+QNJyFDUxhFPaWDiPCCxKCQTEcTVyzrRAl64bzXic1u8X2S
 gPp+Xghp6GQBC7QLXnFfKgpHx7ILUszswOcya8Z3tNBnqyTa65uCJ5pvUApVk2R9
 sJOyOdGDRL0nlkX13rqokb9wQtps7Dtevzzw4isKFDGrzPnyGZIfF4yd5WjO9vGl
 0wiFLE1etN9BCvW2xJGNWd9vwgWQBFgX9vxtwfHh9Gi0j49zHxNJASQIBxhTTzb4
 1mthw5ClYGU1vkf0piBh2/Yar5gR8VT4AyHsznwWOpauvYFGQ0rz0zpc13nccRol
 ylKDR9AXUv/GJns+9Gw+UKM/f553g==
Received: from ch1pr05cu001.outbound.protection.outlook.com
 (mail-northcentralusazon11010001.outbound.protection.outlook.com
 [52.101.193.1])
 by m0384305.ppops.net (PPS) with ESMTPS id 4je8cw9ww7-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 03:38:11 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EVdDMFWai0Th0PetouKT/aEXV+WQ4f8CJ8fYStC4LTw=;
 b=fM6/yUmjAh7i9uZLTflQ3WrS5pZt5JFT1MYUbnFAqLI5x64lHpRMRKBp1cdy2X20Iz8qZv4uRFAE6TZHhrn+pSnJqt5AbNMikCmdwDlrE7WtQUkMh53ST5rkAse5acW6pT/rhKqDlrPVcRQMFHmyjPHjah0OQmHBCs43eGG9xS0=
Received: from BY3PR03CA0024.namprd03.prod.outlook.com (2603:10b6:a03:39a::29)
 by SJ5PPF7BC0D55AF.namprd10.prod.outlook.com
 (2603:10b6:a0f:fc02::7ab) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Tue, 8 Dec
 2026 09:38:07 +0000
Received: from PH5PEPF0000002A.namprd04.prod.outlook.com
 (2603:10b6:a03:39a:cafe::a6) by BY3PR03CA0024.outlook.office365.com
 (2603:10b6:a03:39a::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.11 via Frontend Transport; Tue, 8
 Dec 2026 09:38:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 PH5PEPF0000002A.mail.protection.outlook.com (10.167.243.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 09:38:05 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 03:37:14 -0600
Received: from DFLE205.ent.ti.com (10.64.6.63) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 03:37:14 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 03:37:13 -0600
Received: from [10.24.68.238] (uhda0492258.dhcp.ti.com [10.24.68.238])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B89b9CX864288;
 Tue, 8 Dec 2026 03:37:10 -0600
Message-ID: <7b7c76fa-a6ef-4f18-bf8e-4fdb5097e9c7@ti.com>
Date: Tue, 8 Dec 2026 15:07:09 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <trini@konsulko.com>, <m-chawdhry@ti.com>, <a-nandan@ti.com>,
 <neil.armstrong@linaro.org>, <bb@ti.com>, <b-padhi@ti.com>,
 <ilias.apalodimas@linaro.org>, <vigneshr@ti.com>,
 <marek.vasut+renesas@mailbox.org>, <u-boot@lists.u-boot-project.org>,
 <danishanwar@ti.com>, <s-vadapalli@ti.com>
Subject: Re: [PATCH v3 1/4] arm: mach-k3: am64x: Add PCIe device as a boot
 media
To: Aksh Garg <a-garg7@ti.com>
References: <20261208084954.1043485-1-a-garg7@ti.com>
 <20261208084954.1043485-2-a-garg7@ti.com>
Content-Language: en-US
From: Siddharth Vadapalli <s-vadapalli@ti.com>
In-Reply-To: <20261208084954.1043485-2-a-garg7@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002A:EE_|SJ5PPF7BC0D55AF:EE_
X-MS-Office365-Filtering-Correlation-Id: 02181518-22ce-4edd-96f3-08df550ef5dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|82310400026|376014|22082099003|18002099003|56012099006|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|10067099003|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info: bk1Ylsw6RZ6MnL+1924zKMQtn8YROQSB733BQfKIJIrviXFFJxFWsZNCJiR1GBOU4KJ2ypymgbACjKYPxquQE4OXa60a37i/QOVb8i0PxNagAiaDCa0Il0OVG+nICtqb715wnHhYQAIa7Kfa2WNHygMWBILJUpjTsqRsetljAPqlQtYUuzSDeJdcY9g9FdQBMyyu+a/GuceccFQ16MOm1SNR872EVWffbI1a995PCF4o1QRLUP303liJj7Wc3usOEAcq82HCelh8qR6+kJG+I/OU/BdbHU4sgsnHUdC0k76j0Ek7qwZigznltBa5+J+u4DXRsjw1dtOsseuebc8leahePeIX9/pL690Qdso9NHhdt0i0j9WodbkXc8FgfbKeIhAZYqVM1oeeV35cxLHDxJvD12J2EsK1yhfg4b4lxALFWwmfPs82TYR3P8UQvBt3CadeVaFMW6Rypmec9agIUCA2F+uxmP6mYaiB//vSGJaCgbC22uCroRFJ+UZaFfXjr4kUWCNGllELci9sj9Z1Xr1sguOUiczl20wFOBzZ8ByUm4ZT/uv6t/cQEF1nJZvowC/z9okbCvxWcxFRJ0hvPmGAKVdo01XY/KNUjR7vn65shegMWCbw/VVFui+AmQxQL/sxC9FZLEKwPvblY3W6grifPPKVRlbwcTU+egh7IzKR54XzHgsgBE/kT4azzrNV2cV/3vIHajZK9Jqj5ecHXg==
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(82310400026)(376014)(22082099003)(18002099003)(56012099006)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(10067099003)(4143699003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: RKql0JM+ZrztGK7sA3/VvzF9ePviWq8DQJY7qW+9qL1LUV7g/++GQBFPHv855J9AZa5CL7ulxrupM9QFy7Dm6rmCfd4/rp27RJSczUIU0g4+WePuxLMKruIymNQTfnjfEk3jAEUNKRv5vSQ181e09rC8r4Fo7Z+CM3hi/QVZYWxCy7Dk/a2eTxQ3lXYgOmTuJUkyv6zcEO/1C/ptrfqE2+4myG8u/ewe339IxO53iN/u1t4ohK91fTy5SGOgBh0C9Uti/kflGG4FTcZhlGkNOrYEZIiN6MInF6zEOqWGcqUgPUhku1H3zPnFHwlvRrh8ekXlHQdMF4Rhhc/XHAiHeZqu470Q4iNPZy2jfSZSVVg9PUARc1Ew9Sfbm2Xr0MkW43zDu2AY7E+RpBUecJJVVgWk2aeHOEeML0SkuHvjWKX/bAEJ/XVGAqDRq/UlK5xh
X-Exchange-RoutingPolicyChecked: jBec9ypIbSbo8ZRBCkxkuJR2kQpV3BROCpo8M0vAyBmqalxWhTNG3cAefKvxqTh1mt+UrxAS4NsNka21PsMYgkoJwdoPbjLjZe8XK/KI9RMXJ4++rV6V4fNlQvkznJUXvSTjLF8g9+1g8AB7l8lYzG6QWMTCgxnuNInznD/DYSknSjzk92FzgLvSXopeQOippwWuin+1dioGBEl9uU8l5ncHTJyDnyoMV04VqOurYvqHiPKYaVJbvSUVICayEO4/8M17+An3xAtK2QWrq/IwCACPFMg/GjYyh4/38cAzVicGlJguYhaMVoPjatDH2WLoVqfxx+hQdQ9OTXxoTNarSg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:38:05.1219 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02181518-22ce-4edd-96f3-08df550ef5dc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF7BC0D55AF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMSBTYWx0ZWRfX57LXWDiRzxCL
 3GTWTw2omEOY5NbQ/Itsrim8iJv7mzLNNJyEECtaX0uhahpcac3umg5xtJ12yn+eCBxBrSGdJxB
 mFZ/qcObL1HUkOjduUPRu6Z0pcEGZ4c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMSBTYWx0ZWRfXzaPof4RyD4ew
 9uDRMxPwaLKFcy2qZFmbki9LuzmF7E8CTPeWy473FMEr32SHrawhoprgRetzWYDbDo8daikaN4z
 3qvDNz1PI0l2pnWdqnFs8xD4fXxPnaCSLfDqVM5DLPMleQzhuKKKObVvUTI3ZehtK7VT75m1B0B
 cVkXYO/7hlgOUk2lzx3KIknAWJf/n0pGVoYYeohliNgarvi3cXwOIvlgSLqN34PP6Mo7DJ1srR3
 akGvfOQ1wIttIumamqX3chjVLKDGzdmMgza50Y8nPrebqNEqkeTomonLleDAI2/P0TaKzidbL+a
 y7HX9oY1iNf1hUrdkyUgIP/WjeMdZsxWf+igtFoxgpy44UJoYf9J4QFjF18ixK+rzMdGdpGhNoe
 lNIUVKgGpTnqv2+ZnrbCUeMwqJl43yoV2KlDO0azwdpkKZXFRcPj6Dc3xhl1MZFgyde/jARIYlI
 HWxa97V415QNy71QX9A==
X-Proofpoint-ORIG-GUID: gHhi_gyGTZZa-cDUEpDIwnvjNNy3_2zd
X-Authority-Analysis: v=2.4 cv=AZIkjHXG c=1 sm=1 tr=0 ts=6b17d003 cx=c_pps
 a=DmgWn/vclFWqUiYYRim7xg==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=UAUMwsnfzjesJ9oHYVcA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: gHhi_gyGTZZa-cDUEpDIwnvjNNy3_2zd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080031
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 2:19 PM, Aksh Garg wrote:
> From: Hrushikesh Salunke <h-salunke@ti.com>
> 
> AM64X SoC supports PCIe boot, when PCIe controller is configured in
> endpoint mode. Now U-Boot has support required for PCIe boot add PCIe
> as a valid "bootmedia" to allow booting over PCIe on AM64X.
> 
> Signed-off-by: Hrushikesh Salunke <h-salunke@ti.com>
> Signed-off-by: Aksh Garg <a-garg7@ti.com>

Reviewed-by: Siddharth Vadapalli <s-vadapalli@ti.com>

Regards,
Siddharth.

> ---
>   arch/arm/mach-k3/am64x/boot.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/arch/arm/mach-k3/am64x/boot.c b/arch/arm/mach-k3/am64x/boot.c
> index bf8e1a5cb445..ed74d06fa816 100644
> --- a/arch/arm/mach-k3/am64x/boot.c
> +++ b/arch/arm/mach-k3/am64x/boot.c
> @@ -80,6 +80,9 @@ static u32 __get_primary_bootmedia(u32 main_devstat)
>   			return BOOT_DEVICE_USB;
>   		return BOOT_DEVICE_DFU;
>   
> +	case BOOT_DEVICE_PCIE:
> +		return BOOT_DEVICE_PCIE;
> +
>   	case BOOT_DEVICE_NOBOOT:
>   		return BOOT_DEVICE_RAM;
>   	}

