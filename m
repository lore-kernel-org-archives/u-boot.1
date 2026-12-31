Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A455F606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 04:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=alEt6eTC;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=KVmB9jaK;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=jaFdgbIT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E50D1808AD;
	Thu, 31 Dec 2026 04:46:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id la_vffsSnc-n; Thu, 31 Dec 2026 04:46:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DADA9807DC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798692411;
	b=WT0ovsDqEKcPwtJrgpYfabYihBD4H6uL6qqXOOQWQBrvGbewrV4O1uhpGI0+5h5BkwSn
	 YVrKvZOklZmE5nZMAjT2KxE/4vz8FXtRaMqxUAVQyEBov7gAUW3Nw9TRG8WcX/lcbaMXU
	 I7AMyMtdifPhp9+FAeJF/69RUoQJZTo7ldXcx0QIA0lijg/ye2bKIP70x+H1kdmANftP3
	 n6yyQOi3T4KBo+e43E1ZUk2XyRZl+V535CP3ldcjkqZgAndogprnXd0LKc//al5pllaI1
	 Yq0rJFliDtk9OWxYGolGf4aFHbAiPRPzUBgAjzBHbQWNV8FUlk6tBZi8zXPdfm7a8pA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798692411;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gbj772lo2GZ0YMnkd/zuyG4xwBbn1GJ0uEdGkC6nHas=;
	b=ZN8tWAxZdX1O4ugOXT2sM11ZHFNUuW3/02fi5HPxnN/mSrq80vbEmO7O8kM/G04nl2j3
	 qj+pJ6R4qmSXF+dJcGF2CJa7bxkx6bJcANMoUfAUGYVOIV2vchgvwOdVfIsqyWPFU8JHm
	 eZ3TKXsJUlwtRyFj0/TlkEXkJv2A6ovi2NSCDxVH12G6jO07tN1SIxOafw+Is6+CYpgFr
	 rIXJlMX4GMWNSUw3Gphh1QAsfnNM+QvP+PiLQOuvCX2yCkPnrS4CzOFiOUeKAJ5mTDhhb
	 SZu/QXU+kAahZwkNLqx4CbiAyR0qCBPDSi1HWoKugup7GpHpl2/5/oCJ5YOxKY90bAA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=KVmB9jaK;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=jaFdgbIT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798692411;
	bh=gbj772lo2GZ0YMnkd/zuyG4xwBbn1GJ0uEdGkC6nHas=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=alEt6eTCMJWomBFva7gCKW3Qa/1O247jx23LYj/SEB4/mNUcyOTOKp9Rv8UH2uhpy
	 hDLnlPBP8kwQA1erEqEqC1B2lfhSNPHjPkZamSERz9dsy3PLd/NhU2UbfR8BbaZHum
	 74pyDsW6GkdNKdFo8wxe1RA2JVCaRJ8bdzsEcjXI/Ns4WKmtbukvkFu99fUPlHpfkx
	 bYtba15ERV+WF931SAJRQbaeah0numPt76OYwMRiUiG5iTYLbFPxbkR36azLBbAlKp
	 IVEjFvA9L8wz3L53BZoqWqbpYpdQm7+h1XqyNjm6DQNUKL0vwpGyQmcHV3MA+KLG8D
	 IOwVfJpKVoKog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DADA9807DC;
	Thu, 31 Dec 2026 04:46:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A8F9A3D9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 04:46:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9A38D807DC
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 04:46:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d6qz-yAybB62 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 04:46:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DD6F4807C9
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=KVmB9jaK; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=jaFdgbIT
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DD6F4807C9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 04:46:45 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BV3a21j1150625;
 Wed, 30 Dec 2026 22:46:36 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=gbj772lo2GZ0YMnkd/zuyG4xwBbn1GJ0uEdGkC6nH
 as=; b=KVmB9jaKZughKAydDd13Gf2/j2m0drHay4WADub7DBJYWsXeYjBovgWwe
 djkTHyoTFDG5KkxghVBqo2uiTGs0J58BAfM7XoMnyFwef1GbCk1zj1AI7DJUoL0Z
 IG/FhIa1BB9/Oy3PHctaEsAXRWUBb4HKaP0InEWAP4L7cp3tPNJyBbyGj22VZpTY
 34Od1/G9YyKzdpfC0Xvml684DtefPxZxs4Bp9qVEA4IhMh5WnuF7HeADKBdCjX3+
 lc1+aoup4m2F0+WHsHB2rZBNvOldm95GJBou9vnAIOALoRm/n5NWm54KWmY+norV
 OcpYsWMLPGW982OHlmu1c+1QLeAFw==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11010067.outbound.protection.outlook.com [52.101.56.67])
 by m0380145.ppops.net (PPS) with ESMTPS id 4jwf9q072k-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 30 Dec 2026 22:46:36 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gbj772lo2GZ0YMnkd/zuyG4xwBbn1GJ0uEdGkC6nHas=;
 b=jaFdgbITr99mAohhmerz6zmu+8cPbZvfwM99eY1qMqKZCx3UMFvkKRN44bVL2pgZ1D91Np60hd5F/84g9gVy2zYo+4SlrF057UxMbZ3rDC3N6CarKpT6PnLzmxsm6nl2k2mj5urbCLQFXYsrJDqMI/bRY1uN+/j8XHK1ZvreQX4=
Received: from DM6P244CA0019.NAMP244.PROD.OUTLOOK.COM (2603:10b6:5:174::39) by
 LV3PR10MB8202.namprd10.prod.outlook.com (2603:10b6:408:28c::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 04:46:32 +0000
Received: from CY7PEPF000000F7.namprd05.prod.outlook.com
 (2603:10b6:5:174:cafe::a5) by DM6P244CA0019.outlook.office365.com
 (2603:10b6:5:174::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.804.2 via Frontend Transport; Thu, 31
 Dec 2026 04:46:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY7PEPF000000F7.mail.protection.outlook.com (10.167.247.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 04:46:32 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:46:23 -0600
Received: from DLEE204.ent.ti.com (157.170.170.84) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:46:23 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:46:23 -0600
Received: from [10.24.68.129] (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4kHJK3899655;
 Wed, 30 Dec 2026 22:46:18 -0600
Message-ID: <870bce27-1e5b-4220-86ae-fe6c01d39301@ti.com>
Date: Thu, 31 Dec 2026 10:16:17 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/6] common: dfu: move pci endpoint setup to
 common/dfu.c
To: Anshul Dalal <anshul@vominov.com>
CC: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <vigneshr@ti.com>, <m-chawdhry@ti.com>, <ccaione@baylibre.com>,
 <michal.simek@amd.com>, <Michael.Srba@seznam.cz>,
 <james.hilliard1@gmail.com>, <neil.armstrong@linaro.org>,
 <quentin.schulz@cherry.de>, <marek.vasut+renesas@mailbox.org>,
 <visitorckw@gmail.com>, <padmarao.begari@amd.com>,
 <daniel@makrotopia.org>, <u-boot@lists.u-boot-project.org>,
 <danishanwar@ti.com>, <s-vadapalli@ti.com>
References: <20261230055250.948122-1-a-garg7@ti.com>
 <20261230055250.948122-2-a-garg7@ti.com>
 <179862944129.370741.7497078720762572536.b4-review@b4>
Content-Language: en-GB
From: Aksh Garg <a-garg7@ti.com>
In-Reply-To: <179862944129.370741.7497078720762572536.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F7:EE_|LV3PR10MB8202:EE_
X-MS-Office365-Filtering-Correlation-Id: cde22bb6-e8da-4ac4-da49-08df66f90acc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|82310400026|261223233116899003|36860700016|1800799024|23010399003|5023799004|56012099006|4143699003|6133799003|22082099003|18002099003|261028144727099003|261021121427099003|261022075727099003|261026121527099003|261022105027099003|261026140227099003|261102123227099003|261009223027099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info: zK8Dam7I/7XClJ/dfrMHS5jmjIYJEchR5WCk+bvK5gRcHMWBPr6O7kkf0bn/k64fyOjx/5BX4pQ2lAMp8AXAGwf4yAavJy0aM+/sBgp1r4+pVp/Ok9SDEyVZHf07qHc0Np6ONPtBPbchC6kP1SyQsX0FPYz7EOkh7xCRZIgj/X/+UYtRFySO6XPJsMjwD1eks0A58rRb4zSYzpkI2mVTm8UugonycsDkvwhu117QAW/OOINShKVAUit/l5zAebzBnmEtdFr5pexKYFP7ui+npUrzwFGKrt6Ca0lLfi4lUtd3GOZVDgw2cqmup3loyeYXGjWtkO+2lKqYVXjMN4RkCpix222C3f1dQ5J+1F3nsBvD7o/SWerlkpbcF+KeR3Nnu8oKujAz1BttB9LSGn+0Ea2q6uh+o3DB3tGtPJMRj3ivO4WgSY+jyyzi1Ar9fMahdVBfpDcTHU/MjbOxP6P9QLd0dJmE7GEhYSg/wJ3g1WQFEgwFbu+kYPv6kirqPJqIPnmCn5VKcvTC7pkWMYXpBhgOV2MVaUVRP9+NXeMMtyA4oN/+eamIHtx76Mm9hDi2KDzi8khzUJBZXzxQoFdWbfD03LPIvTGWeNr/fszaqR3I/KnuxytDPOVP3cQW15g8meIGo65T3JcAIeNtL5b+4E73s71Hz+9Z97e0sN7vowQ=
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(7416014)(376014)(82310400026)(261223233116899003)(36860700016)(1800799024)(23010399003)(5023799004)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261102123227099003)(261009223027099003)(261022113327099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GwHD9LdmT4nqZu0p7hMqZJe1VWG4UXZaCtT7azjFba+Eunfw/LnDmzuEuPM3Biu3a+rGOpIQcdMZvZJuwdjcRXwQ6yRaZCHWBJnarWMrByiduU22Fy//fjZMhLEnSHHihOBIBBsXm0vUZBCsHTiortdLzX4+fMZfrDiAVXOVJ5SsL+eC8rOtpZ2m+mJmpJelaf7njHn4/lhRzLHrSiZl2zRAb5tx8XXT3KmN5RpVU1PZdu/JmpeKmeCG3+P7sDb3YSd+PLf3N8h+iKaSv8khK4Vyc6KHpG6ziC7sleK3MExUCGgj5Gyg2nIbu0Et1UXdymPvEzZjWQBtEb7/mABurs2XJusp8gblXubdOKDl47hHn+XQPutvBAsPDXTP0GP1N+BoEiaDHp66AmpK5g3PU1ViAr+VqfHG8T0QNrQOILP+XCO41/WxbxeX1tY5znTd
X-Exchange-RoutingPolicyChecked: fagkb+1oN60mGDU+xTXsNhhFU0kOC8BhvLZQvN1RvDGX5Y9TlsTTTCZTlBolsGn/CUtSeMmC2ipvjw01acH1Vmi7mNY1unXbeHMeKsumY92Q/8pdbcmSmNACsA1atLuFToCZwPuJtIvSsRj8KEmvo82mda/CSBEp6sOTgxTqIICmICe9Y0iQozyjyH7N/CEv1m88ii7GrtQ3oLkkRL+6JvTD3ioIRJoRSxUvTsidjbVEwHnCsQhEWrFM24JEJys2+CW7feiXYdFWK7foFBoXOP9yn0PZyt+3w0PE7j70ckqF2OcWBPBQJiCljFMewkyBguiGk7M7qEqs9PIQ46jyqQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:46:32.3082 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cde22bb6-e8da-4ac4-da49-08df66f90acc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000F7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB8202
X-Authority-Analysis: v=2.4 cv=EpxHPicA c=1 sm=1 tr=0 ts=6b35de2c cx=c_pps
 a=rvqTtZJOg9Ha/t6LIbsz2g==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=1VxDqnHFAAAA:8
 a=apn0q0EWAAAA:20 a=sozttTNsAAAA:8 a=1rg875KnfaFCuCL7sucA:9 a=QEXdDO2ut3YA:10
 a=aZ5uHUMKh6B-zo3GvD48:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: C4ViwgwIgNF7i4L2qd76eyRzeafAJhyt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOCBTYWx0ZWRfX7dN/jGx2HrP9
 JGxmrxk7WpH66gAcvlbvUZFVCa5ord/G16KWrECikqKPSsGnANVivRz11rO1Bmc6Ym2Y8fWs+Ti
 FzOFHdiFoj/g5wF1EnVkAvU/7tUaKiw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOCBTYWx0ZWRfX0VAxh+2uXhF6
 /ak+UwdPnQN2wnro9CN4l6/65z7CX8fzi8Vo1rxruhBqpNhEsyyOVr2vohAR3a9KVABhAE/ivwY
 mc4aexFyyfZzkLQ/ZzlPndTb6tArDPAvXH1L5klhMpXCh7YIRZ06ot35e7pq+bDPHITzTkdIWQr
 n2E2KFMmpFdTfB3VI93Rcb0dF961z/TfLDycQY3H0a6BM4wwXrxzE7y2Y39jQ/c8aN4Wu2ldg+J
 qadnlVGGKUXCEMpkNbr5fS6YBNeRpk61ng3xsIfoHCDg2GPD5Q7BtkXXwtJNVw9Xr+J0bvwqa5a
 FqbGN9g+IPX3uACpeuwtUVP5Yx18VEBr0Wv4CSldZiSqTKQuBDDcwor6AI+VOQgS03fKAMCq+bv
 xMBiVzQFuLjjn/AiwO9TuO4ngcz07wy1aZltUvQ+N0WWkKMkyuQn96eMkW3KJO6Wp7Ye8SrGJ8u
 uqfQ1PdA4JbIDrkd2Bw==
X-Proofpoint-GUID: C4ViwgwIgNF7i4L2qd76eyRzeafAJhyt
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310018
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 30/12/26 16:47, Anshul Dalal wrote:
> On Wed, 30 Dec 2026 11:22:45 +0530, Aksh Garg <a-garg7@ti.com> wrote:
>> diff --git a/common/dfu.c b/common/dfu.c
>> index 1af8194139c..cc297da14bb 100644
>> --- a/common/dfu.c
>> +++ b/common/dfu.c
>> @@ -118,3 +122,53 @@ err_detach:
>> [ ... skip 45 lines ... ]
>> +	if (ret) {
>> +		pr_err("Failed to start ep: %d\n", ret);
>> +		return ret;
>> +	}
>> +
>> +	return 0;
> 
> Nit - You could just return ret here.
> 
>>
>> diff --git a/common/spl/spl_dfu.c b/common/spl/spl_dfu.c
>> index 7d21bb4d16a..eba88246f0f 100644
>> --- a/common/spl/spl_dfu.c
>> +++ b/common/spl/spl_dfu.c
>> @@ -48,49 +46,12 @@ static int dfu_over_pcie(void)
>> [ ... skip 19 lines ... ]
>> -	hdr.subclass_code = PCI_CLASS_MEMORY_RAM & 0xff;
>> -
>> -	ret = pci_ep_write_header(dev, fn, &hdr);
>> -	if (ret) {
>> -		pr_err("Failed to write header: %d\n", ret);
>> +	ret = pci_dfu_setup(0);
> 
> Does it make sense to expose this as a Kconfig option? I see many K3 SoCs have
> multiple EPs.

-	uclass_get_device_by_seq(UCLASS_PCI_EP, 0, &dev);
This itself was configured to use the first PCIe instance, which is 
enabled in EP mode.

Yes, many K3 SoCs have multiple PCIe instances, which can be configured 
for EP mode. However, only one instance of PCIe is configured by Boot 
ROM (which is used for PCIe boot) for Endpoint Mode of operation. Hence, 
for PCIe boot, only that instance should be configured for EP. The same 
has been documented for PCIe boot for J784S4-EVM: 
https://docs.u-boot-project.org/en/latest/board/ti/j784s4_evm.html#pcie-boot

Independent of this, it also aligns with DFU over USB, where controller 
instance 0 is provided during SPL phase 
https://github.com/u-boot/u-boot/blob/next/common/spl/spl_ram.c#L143
Hence, instance 0 is used for DFU operations at SPL stage.

> 

