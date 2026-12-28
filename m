Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CEC606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 10:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gPvRML+K;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=iAEiazBp;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=rzDAXEwC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB82C8084A;
	Mon, 28 Dec 2026 10:27:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0zuiSDcWRzOe; Mon, 28 Dec 2026 10:27:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 19B0E8084F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798453668;
	b=NsnDkdfV23RkUBlMGdx6xMj6Bk9U5CPLIFNZmwcdqLamEsTlCdgXNeuWIY9IhvK0d5Nl
	 uxBQiI/LIEIHRfAKhFh25/4MA3g2o9lerR5ubyFfSLpbAC3IfjaiJJIp39o094gD+xHUY
	 tFhJgkLtSpiNkh/TUqiTI8/sLuRss6s+f3N0yEbGaZTrpsCD7RQ+s5wwyzVlQciSYYzse
	 Dfva6chGTRrxpzk+l2McxzwmDEa8UQ0eZIGJ9yLFO2GR+zCpVYs1Jari46DutoJdnjIQb
	 DmOnwvpsLddT5ySiRgL/N9EZZuh3zErJb+WbXvMT6LFCHDH52lbY4qzg0sb1TW0osvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798453668;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2OjjevtyTANpWA8KUWrLcYIW/bHfu1YkQ65dPHlVGyI=;
	b=UZDy5xuF9fzYmKQTRj4vg3Y/ajCbYK9zgB6e5zLLXVQL2FlHKECURAjOAigHScioCapi
	 XBQbnucVE+D8eAmNYKelWkZhrtWhPqkpFT5r+KnAM5qXDkU12cLvlZtrOy5nix0n7Jk5i
	 Nq4yHxacUmyYRdFfgmfof3qP8xMnKMQMg07/eBj+TaIMFk99738dLehBwD64sxambieDQ
	 8rxocKKeqQAWpoLxvlTB0X3SVPczLloneHOKzVLpI5fB9u0VUvPLmX/QfQF8iW7xbAtkT
	 1q/4xrm6x3eFbjRPhoYs2Crou+np0CzWb14wT4TO/XuJXPSW/BAFS7oTSaCNE2el8Ig==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=iAEiazBp;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=rzDAXEwC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798453668;
	bh=2OjjevtyTANpWA8KUWrLcYIW/bHfu1YkQ65dPHlVGyI=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gPvRML+KjtMc4qVngOgP9yBTSO9S46Xw5BbdDfkfmuVH+szCE0Ssymp+oK1ZN91it
	 5nZbABeh2PxUmNVMpYCwz3KwvykchRdiG0yXImsv772DHPhpGL4ive1edDJrOvcI2f
	 cluKVOghnqwdk4rNN4oFJjyIe2ukEyJDqilu1x8i1hgjI8Ld/TMpMOyyywZHt0Jm/G
	 kppCsI5ietARbC4jHG5ngKUk0Psm+yTpMkJkVimNpwKvqmH/V1HS5n670R1cfKJx8J
	 XgrmhBZNmmdnMVgVWs3KW7u7Z10pB8shkjT1drqc/HSVvGRjMzhQ3LWvMS3z3HvyVo
	 8IgXN9t6KoKMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 19B0E8084F;
	Mon, 28 Dec 2026 10:27:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 14A39D1
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:27:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 062728084F
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:27:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EsnKXsq5qSi9 for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 10:27:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BC5648084A
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=iAEiazBp; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=rzDAXEwC
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BC5648084A
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:27:44 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS7ocEn2788838; Mon, 28 Dec 2026 04:27:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=2OjjevtyTANpWA8KUWrLcYIW/bHfu1YkQ65dPHlVG
 yI=; b=iAEiazBpxmSTdtMIGFeGQDRWg0DYg3N9kdaTOqVyVZ5MY+YpczoahwGgq
 nkkBTUGzCHX80jzJUQyd1bJC+CqKAsOT+W2hqk2nRaOpffF987PByIgLhjV8KKpL
 qHR1A0abn/17RHYFPNpQgN9+lFdQ4bNRGcC9/JPFN8xaE++GLcq0YtO+8+QU9UAq
 IXXm0o6L28MNmqGyFXJIuiorKVfSeji7tZ3rkZurkAfnbz2JPqVlYq/vJHH4lI0u
 aBS+fIvl4J9gs4utJFeDUjYhGwaP5e4jjU3SJRkk1vUP7bpnE6BRZjLF58gWBmcg
 XFT9++y+hbO6djM7l60rPnEgo4bKg==
Received: from ph0pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11011071.outbound.protection.outlook.com [40.107.208.71])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jtwu9cn0f-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 04:27:34 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2OjjevtyTANpWA8KUWrLcYIW/bHfu1YkQ65dPHlVGyI=;
 b=rzDAXEwCf4BYAv33O/VQQNWWY5orA6BT/kjtByKf15RrLecIEpAWye2RoK8HDbneiznpg2CIcZPFgF4zYSErR+qqjZyPXy3tJVrmNq8WU9Y1D3zuH9GDGON7shBEf8pjQVjQugJML2A387Ts7yPctUiSPFMffy2L7vCYc5rrxjY=
Received: from CY5PR22CA0080.namprd22.prod.outlook.com (2603:10b6:930:80::19)
 by MW6PR10MB7550.namprd10.prod.outlook.com (2603:10b6:303:240::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:27:32 +0000
Received: from CY5PEPF00000E88.namprd05.prod.outlook.com
 (2603:10b6:930:80:cafe::54) by CY5PR22CA0080.outlook.office365.com
 (2603:10b6:930:80::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:27:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CY5PEPF00000E88.mail.protection.outlook.com (10.167.247.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:27:31 +0000
Received: from DFLE204.ent.ti.com (10.64.6.62) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:27:09 -0600
Received: from DFLE215.ent.ti.com (10.64.6.73) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:27:09 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:27:09 -0600
Received: from [10.24.68.129] (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAR5WQ2740978;
 Mon, 28 Dec 2026 04:27:05 -0600
Message-ID: <4bb5832b-4332-48a8-8a10-283d3e56e1f3@ti.com>
Date: Mon, 28 Dec 2026 15:57:04 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] cmd: dfu: add support for DFU over PCI at U-Boot
 proper
To: Anshul Dalal <anshul@vominov.com>
CC: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <michal.simek@amd.com>, <james.hilliard1@gmail.com>,
 <neil.armstrong@linaro.org>, <quentin.schulz@cherry.de>,
 <marek.vasut+renesas@mailbox.org>, <visitorckw@gmail.com>,
 <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>
References: <20261222121651.2364425-1-a-garg7@ti.com>
 <20261222121651.2364425-3-a-garg7@ti.com>
 <179844583769.837140.12168050478737132290.b4-review@b4>
Content-Language: en-GB
From: Aksh Garg <a-garg7@ti.com>
In-Reply-To: <179844583769.837140.12168050478737132290.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E88:EE_|MW6PR10MB7550:EE_
X-MS-Office365-Filtering-Correlation-Id: c78821ab-9e55-4a9b-a025-08df64cd2de9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|261223233116899003|82310400026|36860700016|23010399003|1800799024|4143699003|56012099006|18002099003|22082099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info: F0kUcPMPqPQsZIwlCJKD8NEeljj9+kmog3Wydzu6r1+aNdZfBabfZkL4DODCiiOJQheFOTRwFY49SeBUZUt/RDCosHqGdJ4NxAuSnSlcv4KldCm1MotQmSRTDCRMaaMyQPpXRAi0T0RmTrc5o2OZKUtict0d4677trN7YG2uxnM1ha9M1SrIy33e2o8zbQi+RUBvqkNn1Sqa3lE4Yfl7Qtkzl4fyyqMh1xz9hmsMlET6bkfc92Cbc/iizQqGtiZNOeqATCi0615D1dMe+RskfEkod0VwLfjcSbzamSnRcvfntpho3255q/48bZMCHZriiilO3CfXor8YuyVW1eHkR7pheUE8OjnlshG2Dqy+ZY02e/4iLE1gy3fiZ5bZqV1gkxXBDslot5PfYsV1Yv1AYFJ2uigXjuq6t3w0Ha+0ycEXn+tQRwoMonlsDcXXk9RtdQYqwZi97xPpsk0pnNzx6mscgUj/UQ0j2Dn7sV23lqpsAqz/LxJz9Z6TWULQc6lCkzbjspzkqo5awYf3xSGEOuzgcKWDxlTrMtUxT4dWu+Yl7SXAVPGnuSaHTYQOAhnAPQ7OwXpgsGNGwH/PwnLhRML29DFp6CoG3UZRnHKhxhx1OXaS7oT+TQDF5A9tvvLXJTX8SZj1d28/MB9Mw6qqcEdvMoWAlNXRsf3GOagGlS3SwjOMHcc64h5u9P6AzG6CJHl6Xt8XOxeu8z4KFiiAUw==
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(4143699003)(56012099006)(18002099003)(22082099003)(261022113327099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: an8Z5HdC1vl/DqXUaEzepyyb23g0XvreB+MVZLUmryBOfn0cBgzRoAfcQfAYsKoRJATXH+ibFBBQu9Z39hZlMdsLLx6NwQFkARcb6QhDYRkB57NOBkBPDqQtq4xu1AE6OmAY2GzNsPi/CTEztUR8/V+YVQgbn8ZdqGndL8+3WtfE6anWMxIoaTZwO1DLTFSly4DvJfQNPeR6VXcTwe1oj1jiiYsWWv0kt1ZwZ7hw8DoTgRXAMjOcXHc08S981EAFOsuO1b4/1ek89ppBlWnd0GBkBNfEv64bfarcQn4bN8PNEc3rk8HFzL5BCmCMU1LWAppCsCn2FH3akeZLmkxOnXL1gWcmaX4jS7CYWN9pbcdcahNbPo0XSU9XVqPBSJMRtPhE51tc1HvHHUUAcsPWZtUDnK2dxP6W/YT2OjjiIsVeChub7u+soTb34pIhv9no
X-Exchange-RoutingPolicyChecked: PCYdqwXKJotQ+VkMFUtkuDUrs8oPkDTzWEpECcNFsdIuuvjFtX80XB2DqCL5W9OkzVWtzGerKJdIQCzivs8ON8UbdVOF23N3ewXD729XpReSRlLaX4LNKynLZsLCmlKaVgvfDk74MhOpKUeAJkxO6hof0Taf5lnIqeK1osMHayGM/PyWf1YEccbTHU3KB9Z08yF9426+HZudVi0cTD3mg0/DHST8BBSKzoMvv8Xx1L02bu7mi4PrDbqaF6mHTQRg3AyOfoVvF9HGvo/bm0MKeg6i2+o34lqZ3ht8+R3L+e3dO8ZUY4y/2IKaN2Ke9y0WqfMgp+nvOAbCcykuMuWB2g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:27:31.0335 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c78821ab-9e55-4a9b-a025-08df64cd2de9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E88.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR10MB7550
X-Proofpoint-ORIG-GUID: ketqmxweJvb6TB8B-9973gxh1cxDQ--6
X-Proofpoint-GUID: ketqmxweJvb6TB8B-9973gxh1cxDQ--6
X-Authority-Analysis: v=2.4 cv=FKiOVOos c=1 sm=1 tr=0 ts=6b323997 cx=c_pps
 a=cgmL7KMsZDthlzKGM6UXqw==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=oFn2aHx9RYvG2oYST8MA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MCBTYWx0ZWRfX7T0JNDjQsJO9
 3+H/Guk9r0Rfwzo2D5L+nolyUJ06mCfgd/Nd9MCxntEJsUfPuo0kNMNKZG5fodZEguKzDY4jzi9
 YTwEeueOXAfkLypUftVbnw3gRtEax4nVcgVMd5uyJjRIwrkCJx552HdOafsmgd3CdYGiQ5Q99BV
 w3RcMmT1hyIHSx7KSQTO1XbVLWaKBGFzcLuLARkaHLaUJ8suIn+c7xWoLLQLKncqcJrYpwRBiUA
 +IJPSr3fBR6JB3nT5A5tv4o2DJiiJNfoR7cU7kUx8b+08EktPmHKTfwb2GFQ32HIYbe8kkjTfIb
 6cMV3s+bK/vm4uihdLib3DaXLqovO4bl0gAhS6t2iLRTNptZllRXM3mUfPCnOMqHKeeQK0fV+0P
 vimSvA8xdMeFvVQq4sOFAPYjv0phkbI3yOzkiFPNtCjKDUrc5aAdF/n+5qOvi4UtE0HHaW1yduT
 gJIYxOdithmYh61mIiw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MCBTYWx0ZWRfX/7mpUKtsdhx3
 rVhgP1mZW9khQa1FuQZG07R53RGwH96gBcINW7ExpvCrcj6LtFj3wToTXlyMq1za9yn14yIeXK6
 DjsmVoeJXn8/ONT3sTweH/rzopXatR8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 phishscore=0 malwarescore=0
 clxscore=1011 spamscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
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
> On Tue, 22 Dec 2026 17:46:50 +0530, Aksh Garg <a-garg7@ti.com> wrote:
>> diff --git a/drivers/dfu/Kconfig b/drivers/dfu/Kconfig
>> index 1cc2595eb01..b418fefc11f 100644
>> --- a/drivers/dfu/Kconfig
>> +++ b/drivers/dfu/Kconfig
>> @@ -13,6 +13,49 @@ config DFU_OVER_TFTP
>>   	bool
>>   	depends on NET
>>   
>> +config PCI_DFU
> 
> Could we call this DFU_OVER_PCI to conform with the existing supported mediums.

I planned to name the config as DFU_OVER_PCI initially. However, the 
SPL_ config for DFU over PCI was named as SPL_PCI_DFU. Hence, I named 
this config as PCI_DFU. Please let me know if DFU_OVER_PCI is preferred. 
If so, I will rename the SPL_ config to SPL_DFU_OVER_PCI as well.

> 

