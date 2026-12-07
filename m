Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D3B606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 09:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nRnWF5J/;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=a1I0SCc8;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=E+MtmNZ+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5BCA880F97;
	Mon,  7 Dec 2026 09:36:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Shh3PRb-DjGU; Mon,  7 Dec 2026 09:36:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2DCE380E70
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796636209;
	b=llkOR81gqav+aGPfIRksNI5yxPXqT88PFhVZEKhciGNlNcx1uw8mMqiRw5Py9ewNq9+7
	 6wOPyZbXijHiXhhtLUwj6Inoy71xRWQs3wcIN5KthE+/U3t4i4ez1UVodnokyAsthA7VP
	 QA9djmNkfuOcDwto3tAo3UAiQbHveB2F7pSXSH7hldS1EwIx5K52XVoQUG4K6VMzKQR3I
	 t2jpy/I2upvTZxP1WkjQym6/4Iryil+Oa+DzxXcyA7epTPkgkBtV/1vwXZNOyoxFpcyCS
	 pNB9/Uc7Ud2O2kkh7AXOqKu8iWP3hvBHsoTJicuVwx0xNMyr8kKPYAZDe1RD+Iup23g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796636209;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/g84VJbA8xH5/h3lCkp4GdLukle0ffaDkngNjv+PdNI=;
	b=hJqRXALlRQ8mYGCISGC8iEWijEh4R6V+Tef46g560nIaW5yW2NvezMgk93C+HKpT2lqb
	 vjJOowjopkcprQtwEkj5UBgtmQ3vw3LxHThtKIK41PsMytCzKrXhiiT7aZclaAqcjtYMv
	 mYKqseMHweaNuXeAhHvpUoT4Rroh9WOPdJYYiiCrXLjy3DZ7A8F+jb6O4kOkw7q5EgVQ9
	 cFViAiSnRs3TBfW9W5YUl8BsUt9ReFm9wH/TuoBat5745AesvCzVhdB53DziCKd+pVwuj
	 Dgg3oVLJb15OMCLqUAqCK8v6063I8Lv6WFMOSjhDZdasCeLlEMiaQ2LnCcEoUG+dAuw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796636209;
	bh=/g84VJbA8xH5/h3lCkp4GdLukle0ffaDkngNjv+PdNI=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nRnWF5J/1nRXWzNOoMMWYmxOdcvgI7CL5YzIsWD8m1S7BnvEk8ZVdpykDvi+SbW1f
	 fH+rscFRiV5tPswwMDGB6sSnrJ3rpNuXyxfd0Rz8RpWS4GHIcZglKfr0fYwY/hZxAk
	 8zq0zvFt17RenF+M19TC2jPz2r7wLHZRGubARowrXSDIMEMr8uuHDmd93j7no8h1qV
	 wonC7FKAjc5Ov4STmv0JPCcQ8P2U6BRFt0ozM7klUTgwqQec7ndfRtyMhCnWZhmFQU
	 xsWnAd2aqq7BkKIyIN0x4Ly1PR2gbsB3OT0FvPixWxQus0kxynOYz0rpUN/uyM060u
	 VYzvpUqGz3Mnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2DCE380E70;
	Mon,  7 Dec 2026 09:36:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DDBE95F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:36:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 13D6C60618
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:36:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v5vegYi34XDC for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 09:36:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EEA0860613
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=u-kumar1@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=a1I0SCc8; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=E+MtmNZ+
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EEA0860613
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:36:46 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B76jXwv2620744;
 Mon, 7 Dec 2026 03:36:44 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=/g84VJbA8xH5/h3lCkp4GdLukle0ffaDkngNjv+Pd
 NI=; b=a1I0SCc893OIteqsfpftSnCJ7+USEo4ThIMN6gsR6j/jVig/WPkaHZKFc
 gl/7KqJzT37n7bkkBsWQ8U/aGhs3LfNe9Z7pn70yBhntZAOzIr53lsF3TxQtzZES
 Uo4hTKVAFsNnydo8ORAXAPp5xB3ee1SV3q/iDoQMa6oFDJSjDsYNb0ocfXmWhryx
 5gieSpSJEYsdL7TGZNgO81VcGrJlKFg4JKd4LoAMHMQn/GRn3qG4XHeNghLSj2kV
 QDJxyaNtYuOV9u1IhEiP859wSRh6mpVNgLIm7CC/FbaPE25cQiQKwy+vonCEnB4T
 DnKVc0XzWskQprFpGXpt6rk0BlT2A==
Received: from dm1pr04cu001.outbound.protection.outlook.com
 (mail-centralusazon11010012.outbound.protection.outlook.com [52.101.61.12])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jdnqxsb5p-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 03:36:44 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/g84VJbA8xH5/h3lCkp4GdLukle0ffaDkngNjv+PdNI=;
 b=E+MtmNZ+5+o4Y1roMeMwj53lU/LIayUdghSk/X95A1ZwmqqHtaOj+IbhcAui/Js53HGvN2gKXWTfGj0bomVy4VfxNHxuVY+kPx3Qsobnoyguc2QlJEA5B0JjmnZTACEVbu67zrO6dLmtXm/m+YsYkyINXapEblVug1+UZpTG7R4=
Received: from DM6PR07CA0144.namprd07.prod.outlook.com (2603:10b6:5:74::22) by
 SN7PR10MB6406.namprd10.prod.outlook.com (2603:10b6:806:26a::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:36:39 +0000
Received: from DM3PEPF000265B2.namprd02.prod.outlook.com
 (2603:10b6:5:74:cafe::75) by DM6PR07CA0144.outlook.office365.com
 (2603:10b6:5:74::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 09:36:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DM3PEPF000265B2.mail.protection.outlook.com (10.167.23.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 09:36:38 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 03:36:25 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 03:36:25 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 03:36:24 -0600
Received: from [172.24.22.255] (lt5cg60819vj.dhcp.ti.com [172.24.22.255])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B79Zxdg2821113;
 Mon, 7 Dec 2026 03:36:23 -0600
Message-ID: <868e2f2e-4cb9-487b-991b-97e915c7d57d@ti.com>
Date: Mon, 7 Dec 2026 15:06:22 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] configs: j721e_evm_a72_defconfig: Enable config to
 auto-probe the Sierra PHY
To: "Garg, Aksh" <a-garg7@ti.com>, "trini@konsulko.com" <trini@konsulko.com>, 
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: "Vadapalli, Siddharth" <s-vadapalli@ti.com>, "Anwar, Md Danish"
 <danishanwar@ti.com>, <u-kumar1@ti.com>
References: <20261204105549.667127-1-a-garg7@ti.com>
 <20261204105549.667127-3-a-garg7@ti.com>
 <4f03f416-2420-4794-a16f-5dcffb8fa6d6@ti.com>
 <f4767951-c3d0-4e98-8f5f-04994c8a8de5@ti.com>
 <55a96ba4-e6d5-4b89-95a0-82883378df94@ti.com>
 <dc7cd234-e8db-4d72-9645-67bc70fa1a2d@ti.com>
Content-Language: en-US
From: "Kumar, Udit" <u-kumar1@ti.com>
In-Reply-To: <dc7cd234-e8db-4d72-9645-67bc70fa1a2d@ti.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B2:EE_|SN7PR10MB6406:EE_
X-MS-Office365-Filtering-Correlation-Id: e1092a8f-ab83-47d3-b107-08df544597d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|4143699003|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: D5LQoS9ROxdf8xM7kI8BuAvqe/04b7lYxPshnVNG3uS3Ij8f1ksTa6HuNGO4eRDZ7MqGqBajuVhY2LbD0lYc4kKtkANbohQJjaZyEWh9b5mflti5pYP9ZhrtCInbkAejXe5IgVgSreDbOYR+WMMmbpyhrlyO/Cw0Za8PrZezCEhk3/vOFRDq8mxuOZhArd8O97YNHbcKYhyf5DBuBUVr/puYIlVzfSHrh9PtLtBaF42BM/CIv12W9EEY/e547OepmJVM0RRm3ZGrYx89U5Nta5mVQLKuW2YUPRDvksGJt/1WjouediuU5IqUTLzdu1fLGpPzjuDaRtnkd8yKu3hbEEHN/q3e2x1EsQQaP3bwgjGs9r9sA0O5UW/wOwEOezTbyz06tKPz6gc50znxpzro6EMrE6vm5GhQ1ea6CFGyBBFhXPsP0fCyOeezqWBQ6r12rL/GoYAd88VhbJ2NZk49Lx4Had4hVx60ru6zhQk/KaGj6sDXJj02s+EYoHUEYl+PJlyA3epXSW3vCFLMSiH0PLRkx/0rsWVqtD68R3q4NmEGD5wh/1w147c6vLcFyXhddv4qNEDCFHC3hb723Rl/Fdeuit+gLEntALLPkyAR2kFkmZgsjkb0VTAre93RvFAm/WECdzLOxxg2f79/TuEicQR+z1Omw+S9wcsAXpFfiaI=
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(6133799003)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Jrstwe0BPb6dOhwVM2IlrSbWdv7IwEELJoSgBGBL9ec5boxG/TsY+/6pGWVPOxXLJ8xo53oa/i9NJMkFzk/qSHkUMm6d4qiht/Fhu/EsoYLzN2RLUDNYz7FvM/lSbsxz9SD7sbVGCRuNjnt9NR/k4Hot4wduGvA+8B3dnjYW4fAjIJe43+mF5ynNvNxxLvAuiLSw6kvFouFNHwHJNlQ5uWCbI7YUxcREp0L1TCvCDbOK9bRoQwCSKAqj4yNjuW+IQ5CsK20Ml4+q1MKlDhMj0SZvsnXA3+7W09tdaasenEpiQRilU5SlBV2CQNLh0o3gUg+bkE0LCtmrBFrQxEZ24epqp3JanX2OKrvc6f0gN/uG7JgKFxXRomDT8+86/sP9zpvsCqeqsU5zogP0Ok8+m/yFbE3Kod88B3RvF1+uNKnmFBR/PQuiZDLcTNpRkJgy
X-Exchange-RoutingPolicyChecked: YnlmZmU2xiG0cIGn3pKtTMNjYiJd19p/PSX46wXlh+KiGa/7ccDzQbG33RygyeCGLrTokCZUbVbr+kdgfGdueuiUBLSd7Bf9bErL+bBi42XqYMDf/f4jBgBHaaH6z1e3ae2KmuQqjPsCQOaYaxDCpzurL1r08Xr9UuFAdYgtgV3adJaQYVsD1RFzvUiDoyozpzCvIeZa4zTmRLWQAwA8APNEQbMDEp35hiOEIDHYKWuxBwfUUCFNyuQuG+qbYkzcYZcQ69zvjtkjm4LWAgzF285pIXpGugNutabRshnFeHDqLAweXlWzacLokM0wHU/UF0znjl+9aL5ZU+GgZgq7AA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:36:38.5957 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e1092a8f-ab83-47d3-b107-08df544597d9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6406
X-Authority-Analysis: v=2.4 cv=a7GlZkSF c=1 sm=1 tr=0 ts=6b167e2c cx=c_pps
 a=Os0crU6ZVxYeJaTskmJGZw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=P-IC7800AAAA:8
 a=sozttTNsAAAA:8 a=Y6oNIXs18f6W01oWag0A:9 a=QEXdDO2ut3YA:10
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX8HnYZWYPGbtz
 MVAMfItk3eDpID/h5sDxQzIcT1B78b5xn8aC1H/iTiVWY30IsI1gp3mJugRuQw2ZMCoDSqinmi/
 H5k7EXn38FzlLSpJhrTP/tXhfUItbHA=
X-Proofpoint-ORIG-GUID: HB6xVD_OlaO5e4rZi2Y2zn5Z4xs-QqEb
X-Proofpoint-GUID: HB6xVD_OlaO5e4rZi2Y2zn5Z4xs-QqEb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX0mCAFSbyGRjK
 MQsyTT0wpPVGfDb9FQSfl1M0VysMBhGzGGXiZ+nRlVQ4C5bZwUllD/xtORuVVgjx32FsxboAxL1
 Hjc596Aw9gPEK4nXRNJ8Llq4uEahFvf0APEZQzKjCnRQKsWMF9PKGRdqs3AXDV+Bm/jZWHr4GCI
 MW3loq+k4/k+LOaNBMQDS+dq/pgg+hadhfOaTaOCUiVuI1BsuqSkM/hGbP8DfYn348DKROAxviO
 i2zeFM+qDxd1fpiz157ST0yqXfVvW18RG2j5cEcCsKxzecacpsIupQfvPgd2KAcYbQJpVOd96rj
 5sXCzMCh0aB+Bcv88NqOoWSV4k7sUYLNcjcUUlshqJL5UNkB8oyeU4v1FvnJg9luOjUvnYxOfTp
 vZTixbkPV4efV4cGXlTLQhYtq/AzN10OrBOFYvD7y8JMRUmCE/P6BITda0xYo87TZbEwYdG4q+W
 4UGvjMKM6L/+sEZ5xUw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 suspectscore=0 adultscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070028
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



On 12/7/2026 2:52 PM, Garg, Aksh wrote:
> On 07/12/26 13:07, Kumar, Udit wrote:
>>
>>
>> On 12/7/2026 10:43 AM, Garg, Aksh wrote:
>>> On 05/12/26 14:05, Kumar, Udit wrote:
>>>>
>>>>
>>>> On 12/4/2026 4:25 PM, Aksh Garg wrote:
>>>>> TI's J721E EVM requires U-Boot to configure the Cadence Sierra PHY
>>>>> unconditionally after binding. This prevents any rproc firmware to
>>>>> configure the PHY, preventing multi-core race conditions.
>>>>>
>>>>> Enable the PHY_CADENCE_SIERRA_AUTO_PROBE config for this purpose.
>>>>>
>>>>> Signed-off-by: Aksh Garg <a-garg7@ti.com>
>>>>> ---
>>>>>    configs/j721e_evm_a72_defconfig | 1 +
>>>>>    1 file changed, 1 insertion(+)
>>>>>
>>>>> diff --git a/configs/j721e_evm_a72_defconfig b/configs/j721e_evm_a72_defconfig
>>>>> index ed94fff08853..e1c218062666 100644
>>>>> --- a/configs/j721e_evm_a72_defconfig
>>>>> +++ b/configs/j721e_evm_a72_defconfig
>>>>> @@ -155,6 +155,7 @@ CONFIG_TI_AM65_CPSW_NUSS=y
>>>>>    CONFIG_PHY=y
>>>>>    CONFIG_SPL_PHY=y
>>>>>    CONFIG_PHY_CADENCE_SIERRA=y
>>>>> +CONFIG_PHY_CADENCE_SIERRA_AUTO_PROBE=y
>>>>
>>>> Do you think adding this config in R5 stage will be better place to
>>>> configure this phy.
>>>> in case of falcon boot, this stage might be skipped
>>>
>>> During falcon boot, the rproc firmwares are not loaded by U-Boot, but it
>>> would be the rproc framework of Linux which would load these firmwares
>>> later. In this case, we won't face the issue of multiple cores trying to
>>> configure the PHY.
>>>
>>
>>
>> In normal boot
>> Step 1) Load rproc fw (rproc fw configures phy)
>> step 2) Linux comes up, since phy is already configured, Linux skip phy
>> configurations [0][1]
>>
>> With this patch, you are doing step 0), where A core configure the phy
>> and later rproc and Linux skip phy configuration
> 
> For Linux to read the regmap to check for already_configured, it has to
> send power_on request for that PHY instance to DM. If rproc firmware
> (running on R5 core) configured the PHY instance, this request from
> Linux (running on A72 core) would be rejected by DM resulting in the
> probe to be deferred. Hence, step 0 becomes a necessary step here.
> 

This is what i said, step 0 is fixing issue with A core u-boot comes in
flow.

>>
>> Problem is same even with falcon boot.
>> How will you ensure, Linux phy system comes first before rproc loading
> 
> As I mentioned before, we cannot configure the PHY at the R5 stage, as
> we would end-up in the same issue as mentioned above.
>

How you will end up same situation ?

R5 stage configure the phy, now on some or this core, you load other
firmware and firmware skip phy configuration if already configured.



> Typically, the rproc firmwares are loaded by Linux at the later stage.
> However, if we encounter the rproc firmwares to be loaded even before
> the PHY is configured by Linux during falcon mode, we can eliminate this
> issue by making the PHY as built-in module, keeping ti_k3_r5_remoteproc
> as loaded module in Linux for falcon mode.
> 

Phy as built-in does not have upstream path.

>>  > [0]
>> https://elixir.bootlin.com/linux/v7.3.4/source/drivers/phy/cadence/phy-cadence-torrent.c#L2968
>> [1]
>> https://elixir.bootlin.com/linux/v7.3.4/source/drivers/phy/cadence/phy-cadence-torrent.c#L1612
>>
>>
>>> Other than this, if we configure PHY from the R5 stage, we create the
>>> same multi-core conflict problem: when Linux boots later and the PHY
>>> subsystem (running on A72) attempts to configure the same PHY instance,
>>> it gets rejected as multiple cores cannot configure the same instance.
>>> Hence, the A72 core (where Linux runs) should be the one configuring the
>>> PHY.
>>>
>>>>
>>>>>    CONFIG_PHY_J721E_WIZ=y
>>>>>    CONFIG_PINCTRL=y
>>>>>    # CONFIG_PINCTRL_GENERIC is not set
>>>>
>>>
>>
> 

