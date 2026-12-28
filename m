Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2559606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 10:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iXZwGZkl;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=k9+uPDI7;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=VBTHgwTb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9984080B22;
	Mon, 28 Dec 2026 10:48:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m6p3Ez-Rxv70; Mon, 28 Dec 2026 10:48:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A1DA980B03
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798454880;
	b=kuvAkDLhzH5OQCsIPxjnIuLR5e/8iqyoAQ1oL9Pr9+mdRfSuAQooPkKd5SQJ6DJukA1h
	 BjJOYnPvyPexr1vljJkYrrl6GUaqEZfjdELvHYjiQEJFbBZo5v+AC7Cqsim//klVX46gh
	 Fmgopl/U8rDJmcx5RTbgGhQSlrGlOPfEm91piyusz8AMlKgaPwe1+a6p0qFnM+uYzgiO6
	 iNi9rYk0cuuvKkodgIxn9knYHi2YDBaCE89XdUDB00tm4LuLyblrjvsRaeCjFjoWQYsC7
	 61HviyoVNJCjPeAmdvXvR7IhAAysI+G1FIVJPx3nGVhUMRcMYbZQJD2q5dkT9k26jFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798454880;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xYSfw0ZP/8bljWtUCypWDE9XUSwEF2oAIrAZ8geLWdI=;
	b=KEAasMhvm9tMiiywy1X0aDdiK288s2w2U1YHsp/GVQbcXFqwA8wBOilW4YooV+vEBqNb
	 0KqxWFAjvgcNMowF/f6ZgvFjJL6OSoDPX0Qf8CKbdyXaUKwU4/ujWd4fvODm3Usm0gyMZ
	 NeBOATV0g2GzKkpEnQkX4WHsRBiR8LjkIRbqvazg2O8IqEOfIe1SJYjTxD12usL2TZ3rE
	 rUiC4hzi2TiahaKV5UENeQmhsywOihZrAQmAcM3HVgx92WF0IGqRLrXTHF3tMDX/0szRk
	 lx286ZB3TQzihkIdH2A381x+NH0XTINyE4FZhzJlDjAACgUDG/vrGGX/xcfcq+pLl8A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=k9+uPDI7;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=VBTHgwTb;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798454880;
	bh=xYSfw0ZP/8bljWtUCypWDE9XUSwEF2oAIrAZ8geLWdI=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iXZwGZkloHD4VQHaelwZG+xUgO0spswVYjfmYF7V+JBgltThrfvpRMq0pN5zil6vn
	 RKVbVp/Pl4+qIFsMJy3RuSRmnyd+tcoiiqs4jzsMEFplfx+5tCs+A2KpZjl6v5NKwb
	 hby6HeMPgkIQkA57/TveAGAI62cdz+G7rhHhPTzSPO1j1v290kUaPmpv5kGJk+Sx49
	 t3+q+MIHnNMijHt1V3M/5h4H6+9efekAZJ0B2O6KO4BtwetD69wi1ZNtuqmwVxcnIc
	 fgsLj1mq+rQpFKEQv/3fA6rYbOt9XSeYUPkRbBgFV0pQcs1QplqD9eSvuR3fcW82Ue
	 CaA9n+pCcRw9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A1DA980B03;
	Mon, 28 Dec 2026 10:48:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 48BD896F
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:47:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2E69D80B03
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:47:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tVBUfdN6JBFF for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 10:47:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 23D4480B00
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=k9+uPDI7; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=VBTHgwTb
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 23D4480B00
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:47:57 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS9MHrg2527280;
 Mon, 28 Dec 2026 04:47:40 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=xYSfw0ZP/8bljWtUCypWDE9XUSwEF2oAIrAZ8geLW
 dI=; b=k9+uPDI7bWlzF42iFbJaRdWytifx5QOsAdS/N2dtuRbqR3H8h5ZhMd99u
 b3jf3fETCtN1mcv4ynYwWR0gMyUzi8sbp7DCzU8v8UTVVTNj53IA4aqcEx8KhuKP
 0SuI4n/fJcpbuVyHiX98IJ8Q7iUNnUc7RddOyjnmpOU7ERuCYPX+mL4noPaAF0xz
 JpJsa0R/rqPUB2p4LyxThuU7Qs2bNdQGXqqSRK1OlLZoEmElYG+uKgSwwpC/F2jo
 ToAjUvhy7uFJTTre+kUu+kVsQtIIlEn+EPf+GLHVa+CQtaUzxfajmR7XGc5M+zZV
 Az0GIL1Y+VVUV0kyZR+stiIzxHbvg==
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11012020.outbound.protection.outlook.com
 [40.93.195.20])
 by m0380145.ppops.net (PPS) with ESMTPS id 4jun31ragg-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 04:47:39 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xYSfw0ZP/8bljWtUCypWDE9XUSwEF2oAIrAZ8geLWdI=;
 b=VBTHgwTbZuqg6jodKBB9k370xnqZJE3ri0FhbRGz9pRwd2Kn0Ge8yJ8IK4Lic0x9IPbDNKL7KDqxMnc4swPF0EaoNyyL8IyJ+KEXrzFq2VUWzsF1dyqtaTjGxN2ury9SmhAK4xN0hTFL+RYwZJsHoDU90SzQq0tY7Bye48yYtS0=
Received: from PH7PR13CA0007.namprd13.prod.outlook.com (2603:10b6:510:174::17)
 by SJ2PR10MB7825.namprd10.prod.outlook.com (2603:10b6:a03:56e::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 10:47:36 +0000
Received: from PH2PEPF00048915.namprd05.prod.outlook.com
 (2603:10b6:510:174:cafe::98) by PH7PR13CA0007.outlook.office365.com
 (2603:10b6:510:174::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Mon, 28
 Dec 2026 10:47:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 PH2PEPF00048915.mail.protection.outlook.com (10.167.243.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:47:35 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:46:56 -0600
Received: from DFLE209.ent.ti.com (10.64.6.67) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:46:56 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:46:56 -0600
Received: from [10.24.68.129] (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAkpp91760543;
 Mon, 28 Dec 2026 04:46:52 -0600
Message-ID: <64dc2a0f-cadc-4ece-84bc-eaf2b1c14cf0@ti.com>
Date: Mon, 28 Dec 2026 16:16:50 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] doc: dfu_pci: Add documentation for DFU over PCI at
 U-Boot proper
To: Anshul Dalal <anshul@vominov.com>
CC: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <michal.simek@amd.com>, <james.hilliard1@gmail.com>,
 <neil.armstrong@linaro.org>, <quentin.schulz@cherry.de>,
 <marek.vasut+renesas@mailbox.org>, <visitorckw@gmail.com>,
 <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>
References: <20261222121651.2364425-1-a-garg7@ti.com>
 <20261222121651.2364425-4-a-garg7@ti.com>
 <179844583771.837140.17586265535252817646.b4-review@b4>
Content-Language: en-GB
From: Aksh Garg <a-garg7@ti.com>
In-Reply-To: <179844583771.837140.17586265535252817646.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048915:EE_|SJ2PR10MB7825:EE_
X-MS-Office365-Filtering-Correlation-Id: 5416f945-8563-4897-af82-08df64cffbbd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|7416014|23010399003|82310400026|376014|1800799024|261223233116899003|18002099003|22082099003|261022113327099003|10067099003|261009223027099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: 9kT1yMXfvbSlPPVTQ2LKo2cVWfp9v7JZCP/790+B/5VNiYI+kN1LswKYw+VNC3Tr0bpj3TtGbBEfS7w8SV16jo/mrk2tbvix4b2SGefT23iFX/tXxxdDBfGLEnqv2YFlRFNe4RUywGvJZvhYF0svBT0ihcrL+tS8Z/Z/1NHnBsC+E4uUemfgWBc4XwzjPHNx9rnPS+3cxdILymeEDLT838wl1+va/vfXXAMdmPExFxzcKTj6oE+R4NnOUKigxly8QvcSDDjRnktmy2mCpcd5/5ofek4K/2Kh92CDPrGnDgq7HbKUvfdlDUAPGox9TX6P/Sm2kKYxxJF7cA8ttbPzdyR0r54pGeHRDfVMUEEp7QCgALZRJ0OU0yM2t4SQxCYaZONIVYpo9lMvnwxtGX7nTv9V6nTu0cOFe8CJi6lDOFEaw9FMhyw25io5zOJvh26uuy1FckOsf4eWACDRe8Kj8VSmNPvTJ1PDWSxKIuo4Ep2eoQhN/6J91g040SehDI2rhL4EmFo6DRNJ/GfEZyyhj8arpfNA/MaDGkYZcmjCMXGzaOOM9Fy+yz/jlJ63kbvL23QpsHFMFsb8H4wKiim+AQEPti/qjL7RueZyk3Xl4WD5Y/V1Z/WUKLQO8LulxruU1J67J7IsfV4Pp6ZfMVcw3leZjVeR0L4HKP1eU9ba6Tw=
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(36860700016)(7416014)(23010399003)(82310400026)(376014)(1800799024)(261223233116899003)(18002099003)(22082099003)(261022113327099003)(10067099003)(261009223027099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4ewNgO9sRgRajp/OaRAs7DdsX0ZUNr2XJqNJlKE83LWM8pxspvUEDXDQapSpJ3f5vpRLZHn+NdLXv4wQYXT0rz9CSq5/+BGqYU9yEVbRbQ0ISdnwWdvehMzSA7/2mvlWitJ/h5bEDscI1Rh0DufAh0UJjZsopDfs1MrjLYN0ZIZyjGqCBV/0nmLIJPRzt0SVpgeVcg8/0aZfYwUvTeLbUoKEow5aBvxBdfr3OnvO2Zx9Y80MmmxGvXBo3+gdOilo5qtkr5femPf3VTo5XbG32dEIrmz8bcNIr9XapxmEuGhsnDzfb+4Zb9tFr0qXlsy5MM3/lIE3ZbprhRuTokSmCt4iKv5wtzqayJzoPm1Nqlzt71aPNcOobRBkDEenxiyv7vi9RTVjxGusYRt3n543bjUaMX0OeJDdXFvIHM3MNpUNZROTOMsdgSJMJbwGRDLC
X-Exchange-RoutingPolicyChecked: J8oM5CmtIxenXcMt0HswdVzE3La6r6jbwU1maKB/u4jMoogtoeOD+WqOelini4BKE3b0irxeIfyfCfT03tGZDYHTA7BW1LY3v+CxG1fSme10EfkXyujjwY2ifgtkSTWx5TRghwqzaH4vGi3tTFiu2XWcO4SW+T5BByI8EUDOmQzD/Y0duinM0P48XMoU8tcZGkOmU1ej1Qr+Xml6Z6NobW3aXHiCbMP4PiC1SHO3PULQNYs15yFuTI3y/odFHSwNNpsVJ7aqD7efh6/K4pGJtkWLfo4pr7b3x25Kdsfhd/Jr1N7706RN2Vbx3RGUXK1/o5tKDzseSCUhEwTAj2MdSA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:47:35.3387 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5416f945-8563-4897-af82-08df64cffbbd
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH2PEPF00048915.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR10MB7825
X-Proofpoint-ORIG-GUID: Q2jYaWcRhiHKR5Dfp3NwmB7h4xVgeByA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfX9J7ejim8FSy6
 dtI6FLSfa3r5ZxFsjUWq20cZT4uJOcFcNLMW8hqxyIgdL2pK3e1KJSEZYSWsQIl5ydgwtwcU4HM
 Wm6noDx/nqzHrjhhqJKCY5T7RBoV6Ns=
X-Authority-Analysis: v=2.4 cv=bdb+w+PB c=1 sm=1 tr=0 ts=6b323e4b cx=c_pps
 a=88sJ5CXPnL4yMuzzfZxD4w==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=apn0q0EWAAAA:20 a=sozttTNsAAAA:8 a=2hac5TFQAAAA:8
 a=xdSW3rEGExRW1gw-WB0A:9 a=QEXdDO2ut3YA:10 a=tCVMktztKd9I568dn6Ha:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: Q2jYaWcRhiHKR5Dfp3NwmB7h4xVgeByA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfX3u35T9GJ3TpB
 U+efu6W3hjCW7aEVp6At1pz80DL2/XhNGf6uGLPH2H8XDrA8bImmsmlAk3ix8PWvafpijk0jM3s
 a9Ldxzb6LKO8e2TUOI1vzzIFkmirXRYog+pjx7+FyVRciN/8dlaRO/YvKYiUspWUqyn319TgYix
 1/tyjdPpvqZxHie03pmHlpBUCI1dc1tdbF/s433hnE9s03EFIgKuF1IsGQZlth8EVnUhxxhiB4q
 7tUaW//7RXf9iniSrOr4b8d3pCQKhGmxvr0qN78BGCX4Wemy1Q8Fgey2bGwlQYH+qtRPLCl0pCW
 u4+XxD8Uj0v8yEVs0V5feGPWExH3rfn5uHYGRaNig8xYz4w2mJjW7LCE6ihwz5hLRubkvBUzgrI
 PqtZM8tEoNFwDZydI2O1OXzObtZDK33r5rfpHqB24MMyz23VaN1DepptV5c2OTbG4JsaVhpO/Ow
 GJQ2ST53IRr11mmtxcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 adultscore=0 spamscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280041
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 28/12/26 13:47, Anshul Dalal wrote:
> On Tue, 22 Dec 2026 17:46:51 +0530, Aksh Garg <a-garg7@ti.com> wrote:
>> diff --git a/doc/usage/dfu_pci.rst b/doc/usage/dfu_pci.rst
>> new file mode 100644
>> index 00000000000..04ac401f935
>> --- /dev/null
>> +++ b/doc/usage/dfu_pci.rst
>> @@ -0,0 +1,240 @@
>> [ ... skip 229 lines ... ]
>> +
>> +   # Enable memory access on the endpoint
>> +   setpci -s 0000:01:00.0 COMMAND=0x02
>> +
>> +   # Retrieve the BAR address of the endpoint
>> +   bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"
> 
> I don't have a PCI enabled device to test but this script seems quite turse. You
> can just list out the steps to get the bar_address in a comment.
> 

I have borrowed this script from 
https://github.com/u-boot/u-boot/blob/main/doc/board/ti/j784s4_evm.rst?plain=1#L513

This just returns the BAR address of the BAR0 of the endpoint to
bar_address, which is later used directly in "sudo ./pcie_dfu_util 
$bar_address ... ...".

Should I just remove this script from the doc, or add more info in the
comment above this?

> Else, the docs look good to me.
> 
> Reviewed-by: Anshul Dalal <anshul@vominov.com>
> 

