Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BA7606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 09:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SzeN4PZq;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LO3zczyq;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=a/2Uf7XM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3EE0605EA;
	Tue,  8 Dec 2026 09:40:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BIjZKZG5n58f; Tue,  8 Dec 2026 09:40:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C372B605D6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796722831;
	b=NYhVYiTdGs0JDGqAgOAPfH0qfvEHQNXeikkR6JYFAOYT1iADol0rNi+2iWE/CJxqXp5+
	 036j+rjSdzRVjF706tl+FiOf3TTfoymkvBVINsKS6IqMAeT7Sq46/uJvWz5ClVEjMlWrW
	 1x6dcQCNgDDclTKyRLiIPXwGs0QAuz/L05sNGUgYwqLiOCjBEy6Lmll1pgo4+Yv8uwr40
	 srNSWcZCGqWFfDTrD1/RocT5Lyu+obKrY1TJ+Yj2fcovcf/Xn195rS2edzxzlwLophNOb
	 nCTiQ3IUXaS0+sLijCrRfbyQWclBXojqu18Nd+EzA/SDCZgvwsoG0ufV6oJuxtjJIXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796722831;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0+nPrCZQ0A9P6dcuqhxViZdxPcV3BgBL8sFmAMq8cZI=;
	b=lPU3YAfh1crqPRP7b9+Klu89ExQyRI+NxUBMTMo9zU1dNzm+dko8XDv5hLdDnH2ZAqWg
	 QFNk2KBPBDALleymcLxYtBFbw0HXgN36AbJsnP/YLzAnZ+cRrxJ9BNEgzP67EO+hgRHzK
	 ewWY2kXXY1U3NKpY2cfYzHipVlitZG4wiWQ/DJ8eXpY30MQjL3qf/OxSBBZPBsQlR0uOm
	 +GX+ZZ6JvTij+7TwbsAKHHREq6ihAjdqCCCb/9jCEoZHnmf5cJ/cbwLfNTXHSA6QPB15f
	 XYVqIqWcAz+FQfA/xt7VzFv6mQ25O2SFPK7w8fn57JEVWQD2kOZzIQ/OOQSsMaBxTsg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796722831;
	bh=0+nPrCZQ0A9P6dcuqhxViZdxPcV3BgBL8sFmAMq8cZI=;
	h=Date:CC:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SzeN4PZqeCast6i6oAZNV0L1s0omNRMiRMlodWYvCyify0ZMl/wQiPqyMAerQzIIc
	 mAcK/1fEJZslzhFyfkz8ilfbZ/LdBsJ/8GPQ/fEmeObxETxEHwSgPRs7Qhu+9GIhym
	 m6etUorRxTJM40rC4JzcgwKgBRvNWbMuT7qbeb3TPAtz6S0tL6YCFfk6hRxeysiyUO
	 d8IkqOQ0Zc5hggpeaal8JpSVOQEG48ObWjs5JPSs0CixfEL2dAYIrbubT1KbytuGVH
	 Q/S48Uy49GiYdqhNWV6ZJoqKSDTRchNK2alhaWDEy40thnByizGDXOt9Qbbo8s/uQk
	 PFQB7+2thnhxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C372B605D6;
	Tue,  8 Dec 2026 09:40:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 69B5D158
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:40:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5C0E54050C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:40:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tjVEPjG7-wGZ for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:40:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AFEFE40501
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=s-vadapalli@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=LO3zczyq; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=a/2Uf7XM
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AFEFE40501
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:40:26 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B873DV11524049;
 Tue, 8 Dec 2026 03:40:24 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=0+nPrCZQ0A9P6dcuqhxViZdxPcV3BgBL8sFmAMq8c
 ZI=; b=LO3zczyqV+paUXRoUWjMD94ugQ/dZxVXOeQRGnr6yjrgLpxLE1E6JCeb3
 wVIbfqiwIl89itcAqqcVLKYksX0yS4zbA3S2u0vRkKE4h9T4YX2qXLCavgR6/fEJ
 MfvQFSuROYKJNpkOSp31Cyb4ZU3vlCkvvsVDqAAv0ESP9kgk+sd1R8w9VFFk1x/R
 XasveQRY9RuK11J0VKK5IU72IT7vlPF8hDFrRKzo/r9saUk+hPq4hPSst4AfPPVS
 bwyEzGECuILEnp2msqtajduAlyrkhUFVSnn3U6JVKJ3I3hJK73GyXuDuit2vesTD
 IJ38A+S1qvQFjJS31VJLjIqBIg5PA==
Received: from bl0pr03cu003.outbound.protection.outlook.com
 (mail-eastusazon11012010.outbound.protection.outlook.com [52.101.53.10])
 by m0380145.ppops.net (PPS) with ESMTPS id 4je8awa008-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 03:40:16 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0+nPrCZQ0A9P6dcuqhxViZdxPcV3BgBL8sFmAMq8cZI=;
 b=a/2Uf7XMZPH+ZR0F+LMVYmElqdcaYpebPW2AVV2fW8xU3guR00uiUmHwaZpJLJH+oLQz2eJQZx8S/nz/U7aBwhTkOw/hSup2qG2Cy9lYsSYhKWqhiF6U1VziSznDbxWmKyfl269vsmK9t4pH0RKBLz3HDUbbbgt8Orfn8ZhnPSs=
Received: from BL1PR13CA0416.namprd13.prod.outlook.com (2603:10b6:208:2c2::31)
 by DM3PPF5CC7476E1.namprd10.prod.outlook.com (2603:10b6:f:fc00::c2a)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Tue, 8 Dec
 2026 09:40:11 +0000
Received: from IA0PEPF0000003C.namprd03.prod.outlook.com
 (2603:10b6:208:2c2:cafe::8d) by BL1PR13CA0416.outlook.office365.com
 (2603:10b6:208:2c2::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 09:40:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 IA0PEPF0000003C.mail.protection.outlook.com (10.167.249.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 09:40:10 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 03:39:51 -0600
Received: from DLEE207.ent.ti.com (157.170.170.95) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 03:39:50 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 03:39:50 -0600
Received: from [10.24.68.238] (uhda0492258.dhcp.ti.com [10.24.68.238])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B89dknu4156448;
 Tue, 8 Dec 2026 03:39:47 -0600
Message-ID: <1d2b0e06-d585-4b06-baf0-b96d79193288@ti.com>
Date: Tue, 8 Dec 2026 15:09:46 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <trini@konsulko.com>, <m-chawdhry@ti.com>, <a-nandan@ti.com>,
 <neil.armstrong@linaro.org>, <bb@ti.com>, <b-padhi@ti.com>,
 <ilias.apalodimas@linaro.org>, <vigneshr@ti.com>,
 <marek.vasut+renesas@mailbox.org>, <u-boot@lists.u-boot-project.org>,
 <danishanwar@ti.com>, <s-vadapalli@ti.com>
Subject: Re: [PATCH v3 4/4] docs: board: ti: Add PCIe boot documentation for
 AM64x EVM
To: Aksh Garg <a-garg7@ti.com>
References: <20261208084954.1043485-1-a-garg7@ti.com>
 <20261208084954.1043485-5-a-garg7@ti.com>
Content-Language: en-US
From: Siddharth Vadapalli <s-vadapalli@ti.com>
In-Reply-To: <20261208084954.1043485-5-a-garg7@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003C:EE_|DM3PPF5CC7476E1:EE_
X-MS-Office365-Filtering-Correlation-Id: c8f04537-9eca-4fc0-5fff-08df550f407e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|22082099003|18002099003|261021121427099003|56012099006|261028144727099003|261026121527099003|261022115727099003|261022075727099003|261021123027099003|261026140227099003|261022105027099003|10067099003|261102123227099003|261009223027099003|6133799003|4143699003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: +Vtf6T0ATLU9znPwasQHblh3fFZkdtHAxRaiTuIubei17D8W8uD0EajRBMlceOUppdeeOYwLMKb0cB8NEicdnEpXQnGWNqxhejUmAdh4nlPEf5XeJP98EMAExMD4LY8nhX2cQVuBbOZz7tXOksnU72SRmo5PPU4xpvOhVDL0Cm7Iz/TOzj0r7NW/dTrb5uPgKZ3KF5sDsjmucByd6AeyanOIUpouO+jKO6/bCJn8DmbyM7ArnUsm4LaRGcSgqF3AvDpe+ixu3QlJq5SBUhcdYapmioeJmpyVK9fJex+2hZ2kw8R+vd8GfyfUbNGze2tMLXStog0JO3y1p1GHvlvmcH4Ws/5Tauaowo+F3NOokEI/FglotkcgWLwOhm+LDsSzXrE6h//nNlqG7AM/C/d7ZFHA5TnzZ8yHTdphXFlJdlQxrh06g+oBurmL2zTqJYSiAYt34tLNDUiEJdAxT/YmATwy+q5xe/8pq75dhAGo2Mg/LKNLXfnabwEvckmIb5o6l+pS11oMcY7ofLFgiJSfc/vbkFnEPf51MI098eplDw3sk3f8v41xZJHVsMHUkiQqzNkkmYxU5Rfh0YuSc3TAcyEJ0FiR8OEgqNohN371UR8rHHZqiLSPdGr/47jiVN7UYYmUU2i/I4dVVj2XvcXRmjY9hR9Un0azvBi6QRBjF6nVlT3JTWCYPjkmzjBhhUuGZj1Q+9qu/orCGX26dTnRcg==
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(261021121427099003)(56012099006)(261028144727099003)(261026121527099003)(261022115727099003)(261022075727099003)(261021123027099003)(261026140227099003)(261022105027099003)(10067099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uJecvLj2QVxxqREnH8ABgA4ZcKNwVy0geh/9mifUXXsrE7K1n+xL22/QGm3cLOy0FuC+jXvW6zKeFUeMt94rZaHjRH/R1I4zOA7qLY2yRAya5M6T+TjQd+sxaEQQDOJGZc5hhJxXULyw0bhReLTdg3gb9tiM0bKKVGfyEhnxwmlO/j4m3sykjz7vDv6RuOn+4hGCjqXsM+cMQtH5Ow7c7KeVRKVPoHQs93J0H+yxifDryq4wYErrOQHt5r/xSvGb9imgZd9VoYiz7S2Oqlgq8uwZEXX1EzGkYTY6+Iw4FLYSQRE7pfioEzqAE07fgRlWTF6DNYjiZnsQtcRChdGMIIzE/qIneYXycS5h0sAUlpNrczFS/nvNilNJxu60pyBpMFV3UIYzidMfeZtR3a0eRXMEIQUtYK914HBXNC2cq6xvQ+MT9nda0uHuORkGM7/b
X-Exchange-RoutingPolicyChecked: jwFgEpTN6GQMspptRyiUGRvWd3mYGpWor3ELpNkvwVjxncMisjdFoFoLc+QrfCPyOFgtNLKax+kQF1RwxjXkfmH6BW9bNAvQFh06O9dCBCMkxpAu9DiaX7dLr+DXAj2WUj3qDbI3e9fn2Xz5DUUyO+hqYpXo3xMzpQjxGP1FzJwTJUkiemVBmAxdxfLpQle3tHpKRvJMgkILWGkMK6vYc/a+rFJCVtELRnfPqMePFMhIP7H1skHVcQEGHfX5A1hePYCSU2g+EERhvZ9v2CPyeowMK26cXuRlG6S0BERm3VCiY7kZk/rMnO+3kO7bYW3BhNhPmvxd2EXLadqU+RqTrQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:40:10.3618 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c8f04537-9eca-4fc0-5fff-08df550f407e
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF0000003C.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF5CC7476E1
X-Proofpoint-GUID: KkYNKyvHHWjQjuK4B3SuGPLIBrBuMGGR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMSBTYWx0ZWRfXwBD/4r3biJvD
 A7IfMnJSy/OCpwjFxYmOXTimpYde3Wa5CDoESIagKeeUe/Fl3TBxnmQuWWHsEMu1lFk1LkWewYJ
 MChWgKzvUsYZpUMvGYFYo3/cIQiAqdKkj18WDic0aAYaZV7pBKD+whw+bkqMDvWifywC+Zm9XKw
 MpDvXVOxByZ7zkBV77LAyQYJJgYAQ0nLJOLSParZXqcWH40reiwdmZ6n1Et/ZtO2D1qOcxO6UI+
 i0YXyQYW8tvZ3EVMc0Svw1pDkW0lzSSa81XJ3u2/8JW0teR8Mnd27+kHCAwAn0Wm2x0ELusW200
 jUktLMbiT9KGs9mbnDGGnEb6ho3Ynd15gYY5sWUru2Dd2qa+ffOTWgBiiyjIqEmSSL9F1FfvVIX
 ouLCF1l1q+o1uAbm0cmYOkzvg7j75g==
X-Proofpoint-ORIG-GUID: KkYNKyvHHWjQjuK4B3SuGPLIBrBuMGGR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMSBTYWx0ZWRfXwuGRg/snnpV/
 3VilqsLGNoEKEl5YSt9UPvQVq+VfOHJ79U92F9yeVJp1kVEIFV2YfrLYtm4U3He1GkizIadvei8
 rGQUrFMfJ0NtW4V51k3efmUVuhbABOU=
X-Authority-Analysis: v=2.4 cv=NIBAaE6g c=1 sm=1 tr=0 ts=6b17d080 cx=c_pps
 a=bwjaHK0hsJlcehRpTf+kTg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8
 a=CN4GI7ssMeqMtIdviF8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612080031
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 2:19 PM, Aksh Garg wrote:
> Add PCIe boot documentation for AM64x-EVM including boot mode switch
> settings, hardware setup requirements, endpoint configuration details
> and step-by-step boot procedure.
> 
> Move the boot procedure and sample host program to a common file to
> avoid repetetive text for each platform.
> 
> Signed-off-by: Aksh Garg <a-garg7@ti.com>
> ---
>   doc/board/ti/am64x_evm.rst           |  91 +++++++++++
>   doc/board/ti/j784s4_evm.rst          | 212 +-------------------------
>   doc/board/ti/k3-pcie-boot-common.rst | 219 +++++++++++++++++++++++++++
>   3 files changed, 311 insertions(+), 211 deletions(-)
>   create mode 100644 doc/board/ti/k3-pcie-boot-common.rst
> 
> diff --git a/doc/board/ti/am64x_evm.rst b/doc/board/ti/am64x_evm.rst
> index 2e7d8f0549b1..53dc27e5e52c 100644
> --- a/doc/board/ti/am64x_evm.rst
> +++ b/doc/board/ti/am64x_evm.rst
> @@ -199,6 +199,10 @@ https://www.ti.com/lit/pdf/spruim2 under the `Boot Mode Pins` section.
>        - 11011100
>        - 00000000
>   
> +   * - PCIe
> +     - 11010110
> +     - 00000000
> +
>   .. note ::
>   
>     For SW2 and SW3, the switch state in the "ON" position = 1.
> @@ -223,11 +227,98 @@ https://www.ti.com/lit/pdf/spruim2 under the `Boot Mode Pins` section.
>        - 00000000
>        - 00111011
>   
> +   * - PCIe
> +     - 00000000
> +     - 01101011

I assume that this is for AM64-SK (Starter Kit) Board. Although the SoC 
supports PCIe Boot, the Starter Kit Board doesn't have a PCIe Connector 
(PCIe isn't brought out on the board). Therefore, please remove the PCIe 
Boot Mode Pins section just for AM64-SK. Rest of the patch looks good to me.

With the above addressed,

Reviewed-by: Siddharth Vadapalli <s-vadapalli@ti.com>

Also, thank you for picking up this series.

Regards,
Siddharth.

> +
>   .. note ::
>   
>     For SW2 and SW3, the switch state in the "ON" position = 1.
>     Boot bits on SK is reversed bits to the bootmode signals
>   
> +PCIe Boot
> +---------
> +
> +The AM64x SoC supports booting over PCIe, allowing the device to function
> +as a PCIe endpoint and receive boot loader images from a PCIe Root Complex.
> +
> +Hardware Setup
> +^^^^^^^^^^^^^^
> +
> +To boot the AM64x EVM via PCIe, the following hardware setup is required:
> +
> +1. Configure the boot mode switches on AM64x-EVM for PCIe boot:
> +
> +   .. code-block:: text
> +
> +      SW3: 00000000
> +      SW2: 11010110
> +
> +2. Connect the AM64x-EVM (endpoint) to a PCIe Root Complex (e.g., x86 host)
> +   using a PCIe cable. Both boards should be powered off before making the
> +   connection.
> +
> +Endpoint Configuration
> +^^^^^^^^^^^^^^^^^^^^^^
> +
> +The following configuration options are enabled by default in
> +``am64x_evm_r5_defconfig`` and ``am64x_evm_a53_defconfig``:
> +
> +- ``CONFIG_SPL_PCI_DFU_BAR_SIZE``: Size of the PCIe BAR for DFU/boot image download
> +- ``CONFIG_SPL_PCI_DFU_VENDOR_ID``: PCIe vendor ID advertised by the endpoint
> +- ``CONFIG_SPL_PCI_DFU_DEVICE_ID``: PCIe device ID advertised by the endpoint
> +- ``CONFIG_SPL_PCI_DFU_BOOT_PHASE``: Current boot phase indicator for Root Complex
> +
> +By default, PCIe Root Complex mode is enabled in the device tree. For PCIe Boot,
> +build the Bootloaders with the following content added to ``k3-am642-evm-u-boot.dtsi``:
> +
> +.. code-block:: devicetree
> +
> +   &serdes_refclk {
> +           bootph-all;
> +   };
> +
> +   &serdes0_pcie_link {
> +           bootph-all;
> +   };
> +
> +   &serdes_ln_ctrl {
> +           bootph-all;
> +   };
> +
> +   &pcie0_ctrl {
> +           bootph-all;
> +   };
> +
> +   &pcie0_rc {
> +           status = "disabled";
> +   };
> +
> +   &cbass_main {
> +           pcie0_ep: pcie-ep@f102000 {
> +                   compatible = "ti,am64-pcie-ep", "ti,j721e-pcie-ep";
> +                   reg = <0x00 0x0f102000 0x00 0x1000>,
> +                         <0x00 0x0f100000 0x00 0x400>,
> +                         <0x00 0x0d000000 0x00 0x00800000>,
> +                         <0x00 0x68000000 0x00 0x08000000>;
> +                   reg-names = "intd_cfg", "user_cfg", "reg", "mem";
> +                   interrupt-names = "link_state";
> +                   interrupts = <GIC_SPI 203 IRQ_TYPE_EDGE_RISING>;
> +                   max-link-speed = <2>;
> +                   num-lanes = <1>;
> +                   power-domains = <&k3_pds 114 TI_SCI_PD_EXCLUSIVE>;
> +                   clocks = <&k3_clks 114 0>;
> +                   clock-names = "fck";
> +                   max-functions = /bits/ 8 <1>;
> +                   phys = <&serdes0_pcie_link>;
> +                   phy-names = "pcie-phy";
> +                   bootph-all;
> +                   ti,syscon-pcie-ctrl = <&pcie0_ctrl 0x0>;
> +           };
> +   };
> +
> +.. include::  ./k3-pcie-boot-common.rst
> +
>   Debugging U-Boot
>   ----------------
>   
> diff --git a/doc/board/ti/j784s4_evm.rst b/doc/board/ti/j784s4_evm.rst
> index 179d157206d1..d058032069bb 100644
> --- a/doc/board/ti/j784s4_evm.rst
> +++ b/doc/board/ti/j784s4_evm.rst
> @@ -425,217 +425,7 @@ build the Bootloaders with the following content added to k3-j784s4-evm-u-boot.d
>              };
>      };
>   
> -PCIe Boot Procedure
> -^^^^^^^^^^^^^^^^^^^
> -
> -The following steps describe the process of booting J784S4-EVM over PCIe:
> -
> -1. Compile the sample host program (provided after this section):
> -
> -   .. prompt:: bash
> -
> -      gcc -o pcie_boot_util pcie_boot_util.c
> -
> -2. Power on the J784S4-EVM (endpoint) after configuring boot mode switches
> -   for PCIe Boot.
> -
> -3. Copy the compiled sample host program (pcie_boot_util) and the bootloader
> -   images to the Root Complex. Check PCIe enumeration on Root Complex to ensure
> -   that the J784S4 EVM shows up as the PCIe Endpoint:
> -
> -   .. prompt:: bash
> -
> -      lspci
> -
> -   The endpoint will appear as a RAM device or with multiple functions:
> -
> -   .. code-block:: text
> -
> -      0000:00:00.0 PCI bridge: Texas Instruments Device b012
> -      0000:01:00.0 RAM memory: Texas Instruments Device b012
> -      0000:01:00.1 Non-VGA unclassified device: Texas Instruments Device 0100
> -      0000:01:00.2 Non-VGA unclassified device: Texas Instruments Device 0100
> -
> -4. Copy ``tiboot3.bin`` to BAR1 of Physical Function Zero of the endpoint:
> -
> -   .. prompt:: bash
> -
> -      tiboot3_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [1]+:/ {print bdf, $0}' | cut -d ' ' -f 6)"
> -      sudo ./pcie_boot_util ${tiboot3_bar_address} tiboot3.bin
> -
> -   The sample program automatically writes the image start address to
> -   ``0x41CF3FE0`` and the magic word ``0xB17CEAD9`` to ``0x41CF3FE4``.
> -
> -5. After ``tiboot3.bin`` is processed, the PCIe link will go down briefly.
> -   Remove the PCIe device and rescan the bus:
> -
> -   .. prompt:: bash
> -
> -      echo 1 > /sys/bus/pci/devices/0000\:01\:00.0/remove
> -      echo 1 > /sys/bus/pci/devices/0000\:00\:00.0/rescan
> -      lspci
> -
> -   The enumeration will change to something similar:
> -
> -   .. code-block:: text
> -
> -      0000:00:00.0 PCI bridge: Texas Instruments Device b012
> -      0000:01:00.0 RAM memory: Texas Instruments Device b010 (rev dc)
> -
> -   .. note::
> -
> -      When the Root-Complex enumerates the PCIe Endpoint after a 'remove-rescan' sequence,
> -      it is possible that the 'BAR' appears 'disabled'. If so, writing to the BAR via the
> -      'pcie_boot_util' to transfer the bootloader image will have no effect. In such cases,
> -      run 'setpci -s 0000:01:00.0 COMMAND=0x02' on the Root-Complex after enumeration
> -      (with appropriate DOMAIN:BUS:DEVICE.FUNCTION corresponding to the Endpoint) to enable
> -      the BAR.
> -
> -6. Copy ``tispl.bin`` to BAR0 of Physical Function Zero of the endpoint:
> -
> -   .. prompt:: bash
> -
> -      tispl_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"
> -      sudo ./pcie_boot_util ${tispl_bar_address} tispl.bin
> -
> -7. After ``tispl.bin`` is processed, the PCIe link will go down again. Remove
> -   and rescan the PCIe device:
> -
> -   .. prompt:: bash
> -
> -      echo 1 > /sys/bus/pci/devices/0000\:01\:00.0/remove
> -      echo 1 > /sys/bus/pci/devices/0000\:00\:00.0/rescan
> -
> -8. Copy ``u-boot.img`` to BAR0 of Physical Function Zero of the endpoint:
> -
> -   .. prompt:: bash
> -
> -      uboot_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"
> -      sudo ./pcie_boot_util ${uboot_bar_address} u-boot.img
> -
> -9. After ``u-boot.img`` is successfully loaded, the boot process is complete
> -   and endpoint should boot till U-Boot prompt.
> -
> -.. note::
> -
> -   During the boot process, "PCIe LINK DOWN" messages might appear in kernel
> -   logs. This is expected as the endpoint resets and re-initializes the PCIe
> -   link after processing each boot stage.
> -
> -Sample Host Program
> -^^^^^^^^^^^^^^^^^^^
> -
> -The following C program can be used on the Root Complex to copy bootloader images
> -to the J784S4 endpoint:
> -
> -.. code-block:: c
> -
> -   #include <stdio.h>
> -   #include <stdlib.h>
> -   #include <fcntl.h>
> -   #include <sys/mman.h>
> -   #include <unistd.h>
> -   #include <string.h>
> -
> -   #define MAP_SIZE 0x400000
> -
> -   /*
> -    * bootloader_file: Path to the bootloader image (tiboot3.bin, tispl.bin and u-boot.img)
> -    * bootloader_mem: Memory allocated in RAM for reading the bootloader image file
> -    * bar_address: Address of BAR to which bootloader image will be written
> -    * bar_map_base: Mapping of the BAR Base Address for the program
> -    * load_address: Address in BAR region where bootloader is being transferred
> -    * transfer_completion_offset: Offset in BAR region to write to notify completion of transfer
> -    * fd_mem: File descriptor for opening /dev/mem
> -    * fptr: File pointer for bootloader image in filesystem
> -    * magic_word: Magic word to notify completion of tiboot3.bin transfer to Boot ROM
> -    * use_magic_word: Flag to indicate if Magic Word has to be written
> -    * file_size: Size of bootloader image
> -    * i: Iterator used during bootloader image transfer
> -    */
> -   int main(int argc, char *argv[])
> -   {
> -      off_t bar_address, load_address, transfer_completion_offset;
> -      unsigned char *bootloader_mem;
> -      const char *bootloader_file;
> -      int fd_mem, i, use_magic_word;
> -      unsigned int magic_word;
> -      void *bar_map_base;
> -      long file_size;
> -      FILE * fptr;
> -
> -      if (argc != 3) {
> -          printf("Usage: %s <bar_address> <bootloader_file>\n", argv[0]);
> -          return 0;
> -      }
> -
> -      bar_address = strtoul(argv[1], NULL, 16);
> -      bootloader_file = argv[2];
> -
> -      printf("Bootloader File: %s\n", bootloader_file);
> -      printf("BAR Address: 0x%lx\n", bar_address);
> -
> -      if(!strcmp(bootloader_file,"tiboot3.bin")) {
> -          transfer_completion_offset = 0xF3FE0;
> -          load_address = 0x41C00000;
> -          magic_word = 0xB17CEAD9;
> -          use_magic_word = 1;
> -      } else {
> -          transfer_completion_offset = MAP_SIZE - 0x4;
> -          load_address = 0xDEADBEEF;
> -          use_magic_word = 0;
> -      }
> -
> -      fd_mem = open("/dev/mem", O_RDWR | O_SYNC);
> -      if(fd_mem == -1) {
> -          printf("failed to open /dev/mem\n");
> -          return -1;
> -      }
> -
> -      bar_map_base = mmap(0, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd_mem, bar_address);
> -      if(bar_map_base == (void *)-1) {
> -          printf("failed to map BAR\n");
> -          return -1;
> -      }
> -
> -      fptr = fopen(bootloader_file, "rb");
> -      if (!fptr) {
> -          printf("failed to read bootloader file\n");
> -          return -1;
> -      }
> -
> -      fseek(fptr, 0, SEEK_END);
> -      file_size = ftell(fptr);
> -      rewind(fptr);
> -
> -      bootloader_mem = (unsigned char *)malloc(sizeof(char) * file_size);
> -      if(!bootloader_mem) {
> -         printf("failed to allocate local memory for bootloader file\n");
> -         return -1;
> -      }
> -
> -      if (fread(bootloader_mem, 1, file_size, fptr) != file_size) {
> -          printf("failed to read bootloader file into local memory\n");
> -          return -1;
> -      }
> -
> -      for(i = 0; i < file_size; i++) {
> -          *((char *)(bar_map_base) + i) = bootloader_mem[i];
> -      }
> -
> -      *(unsigned int *)(bar_map_base + transfer_completion_offset) = (unsigned int)(load_address);
> -
> -      if(use_magic_word) {
> -          *(unsigned int *)(bar_map_base + transfer_completion_offset + 4) = magic_word;
> -          printf("Magic word written for Boot ROM\n");
> -      }
> -
> -      printf("Transferred %s to Endpoint\n", bootloader_file);
> -      return 0;
> -   }
> -
> -This program copies the boot image to the PCIe endpoint's memory region and
> -writes the necessary control words to signal image transfer completion.
> +.. include::  ./k3-pcie-boot-common.rst
>   
>   HSM M4F Loading
>   ----------------
> diff --git a/doc/board/ti/k3-pcie-boot-common.rst b/doc/board/ti/k3-pcie-boot-common.rst
> new file mode 100644
> index 000000000000..9494be7882de
> --- /dev/null
> +++ b/doc/board/ti/k3-pcie-boot-common.rst
> @@ -0,0 +1,219 @@
> +.. SPDX-License-Identifier: GPL-2.0-only OR MIT
> +.. sectionauthor:: Aksh Garg <a-garg7@ti.com>
> +
> +PCIe Boot Procedure
> +^^^^^^^^^^^^^^^^^^^
> +
> +The following steps describe the process of booting the EVM over PCIe:
> +
> +1. Compile the sample host program (provided after this section):
> +
> +   .. prompt:: bash
> +
> +      gcc -o pcie_boot_util pcie_boot_util.c
> +
> +2. Power on the EVM (endpoint) after configuring boot mode switches for PCIe Boot.
> +
> +3. Copy the compiled sample host program (pcie_boot_util) and the bootloader
> +   images to the Root Complex. Check PCIe enumeration on Root Complex to ensure
> +   that the EVM shows up as the PCIe Endpoint:
> +
> +   .. prompt:: bash
> +
> +      lspci
> +
> +   The endpoint will appear as a RAM device or with multiple functions.
> +
> +4. Copy ``tiboot3.bin`` to BAR1 of Physical Function Zero of the endpoint:
> +
> +   .. prompt:: bash
> +
> +      tiboot3_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [1]+:/ {print bdf, $0}' | cut -d ' ' -f 6)"
> +      sudo ./pcie_boot_util <platform> ${tiboot3_bar_address} tiboot3.bin
> +
> +   .. note::
> +
> +      After step 4, if the following message appears on the UART terminal of
> +      the endpoint EVM, perform step 4 again to resend ``tiboot3.bin``:
> +
> +      .. prompt:: text
> +
> +         Please resend tiboot3.bin in case of UART/DFU boot
> +         resetting ...
> +
> +5. After ``tiboot3.bin`` is processed, the PCIe link will go down briefly.
> +   Remove the PCIe device and rescan the bus:
> +
> +   .. prompt:: bash
> +
> +      echo 1 > /sys/bus/pci/devices/0000\:01\:00.0/remove
> +      echo 1 > /sys/bus/pci/devices/0000\:00\:00.0/rescan
> +      lspci
> +
> +   .. note::
> +
> +      When the Root-Complex enumerates the PCIe Endpoint after a 'remove-rescan'
> +      sequence, it is possible that the 'BAR' appears 'disabled'. If so, writing
> +      to the BAR via the 'pcie_boot_util' to transfer the bootloader image will
> +      have no effect. In such cases, run 'setpci -s 0000:01:00.0 COMMAND=0x02'
> +      on the Root-Complex after enumeration (with appropriate
> +      DOMAIN:BUS:DEVICE.FUNCTION corresponding to the Endpoint) to enable the BAR.
> +
> +6. Copy ``tispl.bin`` to BAR0 of Physical Function Zero of the endpoint:
> +
> +   .. prompt:: bash
> +
> +      tispl_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"
> +      sudo ./pcie_boot_util <platform> ${tispl_bar_address} tispl.bin
> +
> +7. After ``tispl.bin`` is processed, the PCIe link will go down again. Remove
> +   and rescan the PCIe device:
> +
> +   .. prompt:: bash
> +
> +      echo 1 > /sys/bus/pci/devices/0000\:01\:00.0/remove
> +      echo 1 > /sys/bus/pci/devices/0000\:00\:00.0/rescan
> +
> +8. Copy ``u-boot.img`` to BAR0 of Physical Function Zero of the endpoint:
> +
> +   .. prompt:: bash
> +
> +      uboot_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"
> +      sudo ./pcie_boot_util <platform> ${uboot_bar_address} u-boot.img
> +
> +9. After ``u-boot.img`` is successfully loaded, the boot process is complete
> +   and endpoint should boot till U-Boot prompt.
> +
> +.. note::
> +
> +   During the boot process, "PCIe LINK DOWN" messages might appear in kernel
> +   logs. This is expected as the endpoint resets and re-initializes the PCIe
> +   link after processing each boot stage.
> +
> +Sample Host Program
> +^^^^^^^^^^^^^^^^^^^
> +
> +The following C program can be used on the Root Complex to copy bootloader
> +images to the endpoint:
> +
> +.. code-block:: c
> +
> +   #include <stdio.h>
> +   #include <stdlib.h>
> +   #include <fcntl.h>
> +   #include <sys/mman.h>
> +   #include <unistd.h>
> +   #include <string.h>
> +
> +   #define MAP_SIZE 0x400000
> +
> +   /*
> +    * platform: Target platform
> +    * bootloader_file: Path to the bootloader image (tiboot3.bin, tispl.bin and u-boot.img)
> +    * bootloader_mem: Memory allocated in RAM for reading the bootloader image file
> +    * bar_address: Address of BAR to which bootloader image will be written
> +    * bar_map_base: Mapping of the BAR Base Address for the program
> +    * load_address: Address in SRAM/DDR where bootloader is being transferred
> +    * transfer_completion_offset: Offset in BAR region to write to notify completion of transfer
> +    * magic_word: Magic word to notify completion of tiboot3.bin transfer to Boot ROM
> +    * use_magic_word: Flag to indicate if Magic Word has to be written
> +    * fd_mem: File descriptor for opening /dev/mem
> +    * fptr: File pointer for bootloader image in filesystem
> +    * file_size: Size of bootloader image
> +    * i: Iterator used during bootloader image transfer
> +    */
> +   int main(int argc, char *argv[])
> +   {
> +      off_t bar_address, load_address, transfer_completion_offset;
> +      const char *platform, *bootloader_file;
> +      unsigned char *bootloader_mem;
> +      int fd_mem, i, use_magic_word;
> +      unsigned int magic_word;
> +      void *bar_map_base;
> +      long file_size;
> +      FILE *fptr;
> +
> +      if (argc != 4) {
> +          printf("Usage: %s <platform> <bar_address> <bootloader_file>\n", argv[0]);
> +          printf("platform: am64x or j784s4\n");
> +          return 0;
> +      }
> +
> +      platform = argv[1];
> +      bar_address = strtoul(argv[2], NULL, 16);
> +      bootloader_file = argv[3];
> +
> +      printf("Platform: %s\n", platform);
> +      printf("Bootloader File: %s\n", bootloader_file);
> +      printf("BAR Address: 0x%lx\n", bar_address);
> +
> +      if (!strcmp(bootloader_file, "tiboot3.bin")) {
> +          if (!strcmp(platform, "j784s4")) {
> +              transfer_completion_offset = 0xF3FE0;
> +              load_address = 0x41C00000;
> +              magic_word = 0xB17CEAD9;
> +              use_magic_word = 1;
> +          } else if (!strcmp(platform, "am64x")) {
> +              transfer_completion_offset = 0x1BCFE0;
> +              load_address = 0x70000000;
> +              use_magic_word = 0;
> +          } else {
> +              printf("Unsupported platform: %s\n", platform);
> +              return 0;
> +          }
> +      } else {
> +          transfer_completion_offset = MAP_SIZE - 0x4;
> +          load_address = 0xDEADBEEF;
> +          use_magic_word = 0;
> +      }
> +
> +      fd_mem = open("/dev/mem", O_RDWR | O_SYNC);
> +      if (fd_mem == -1) {
> +          printf("failed to open /dev/mem\n");
> +          return -1;
> +      }
> +
> +      bar_map_base = mmap(0, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd_mem, bar_address);
> +      if (bar_map_base == (void *)-1) {
> +          printf("failed to map BAR\n");
> +          return -1;
> +      }
> +
> +      fptr = fopen(bootloader_file, "rb");
> +      if (!fptr) {
> +          printf("failed to read bootloader file\n");
> +          return -1;
> +      }
> +
> +      fseek(fptr, 0, SEEK_END);
> +      file_size = ftell(fptr);
> +      rewind(fptr);
> +
> +      bootloader_mem = (unsigned char *)malloc(sizeof(char) * file_size);
> +      if (!bootloader_mem) {
> +          printf("failed to allocate local memory for bootloader file\n");
> +          return -1;
> +      }
> +
> +      if (fread(bootloader_mem, 1, file_size, fptr) != file_size) {
> +          printf("failed to read bootloader file into local memory\n");
> +          return -1;
> +      }
> +
> +      for (i = 0; i < file_size; i++) {
> +          *((char *)(bar_map_base) + i) = bootloader_mem[i];
> +      }
> +
> +      *(unsigned int *)(bar_map_base + transfer_completion_offset) = (unsigned int)(load_address);
> +
> +      if (use_magic_word) {
> +          *(unsigned int *)(bar_map_base + transfer_completion_offset + 4) = magic_word;
> +          printf("Magic word written for Boot ROM\n");
> +      }
> +
> +      printf("Transferred %s to Endpoint\n", bootloader_file);
> +      return 0;
> +   }
> +
> +This program copies the boot image to the PCIe endpoint's memory region and
> +writes the necessary control word to signal image transfer completion.

