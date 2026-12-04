Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41AA606A32D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 11:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xgJT3Shs;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=k4fwVfpQ;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ci2Li41K
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C62F1616FA;
	Fri,  4 Dec 2026 11:06:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MIIH51c5WY-t; Fri,  4 Dec 2026 11:06:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EFD4D6079F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796382378;
	b=j1+bmyofX8FxETKE3w5d5A3pQNu2ZU1kUojcItpcVIUzlqicstwQDsgPhAMzPudFzL+V
	 AoPFXOt8e7FJ8K2osJb1GJX74gdpg1NIJRrftVh0UcD99uM5BV005LiCW3E5DkADK7foV
	 Qa+6QJWLENCZVKNCtbW+cIJpWF/1HbYxDvGMt+0TtobT/LblZvRMs9ZJGZ+naUrqtQp+q
	 V/sTs3VkEh9HbdAYQ+WYhDzYfA3ypWn7TT4+wk5qi6p3GZu06MZxlDWc6EztuN8Oa1rGI
	 p92CrbCpFnMxmLa1ItPX1z8mBXkpOCjuw2pouoS/lkFPOTGibpjEALp6uO0MHbCtzFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382378;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=L6IXZvZQ/uARx3DOxkgPZn99b+UNHAxQEOU99Dk3p6I=;
	b=jDexqQox+BlfoAyN3Zg+rgv3odVmniSGM2FDfPoyeT7wgcXyHxyjd8MUIWzmAkLtz1Od
	 jKr1fbEhAIcJvSMjvmaGr3k8SsyINRGmpJtheqqJFPfPMXDt0fJEqofoLns4qptnGEu3F
	 IPCWFaACGjiBy+uXwWUoFaYg68pCe60KRRUxea8sBawTxYnlp0rVcUq0UfiUT1pNlOXtw
	 FJsD0i/iJBOFKJdW6397lm+79LwV9RAmDP02aLKiEnMSt/CSaKLiqyqW2Z6+mJk+IssSH
	 OuYyUAr+Zx3jX8tu6QVet6U1nrKerqyaU4L6+LHnmN7igYi/ERrfLJVfT5Lf8nWy+xQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796382378;
	bh=L6IXZvZQ/uARx3DOxkgPZn99b+UNHAxQEOU99Dk3p6I=;
	h=Date:CC:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xgJT3ShsnWBb/NSFTVdxhn3x2rqMeEza/nO3wZP7OqU0qovh8rJp7Na5zmb5F1Tgk
	 Eqpb02gF7dR1dj5bzC6OSyHNEuU24y+uoFLuem9Z42YxMiPolreWsoAPzZjORq3JET
	 KKwfwK37S6Z00LSBACOh7fNSfUdJmtvWl0lV53nx5rJQkbyD7cx2Xxtt+b0vuES92v
	 jh7ljZ57WBMWZL7TTNPPb0QsGWQS2ieqdqP5cUp0yjAgdUFo/Q58hD1BR6UBVdF4P3
	 2Kfe8e0hgge+wCqmXvZNbtLh7dSdE5zEh56t+J79JtUa434aDBu6cowGs49ccW8CRj
	 GV49V2dtvzx4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EFD4D6079F;
	Fri,  4 Dec 2026 11:06:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 34FE8120
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 11:06:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 14EDF85CD8
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 11:06:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Xyp72EfOBf2 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 11:06:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 153BC84B7C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=s-vadapalli@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=k4fwVfpQ; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=ci2Li41K
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 153BC84B7C
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 11:06:14 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B4AUCNl3085359;
 Fri, 4 Dec 2026 05:06:13 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=L6IXZvZQ/uARx3DOxkgPZn99b+UNHAxQEOU99Dk3p
 6I=; b=k4fwVfpQzroSZ3M9ZU952EYxxA3bUcm6vofANd4wtysMlFbPMyXbELC8K
 V1mT+N3GPvBPaaYHYiRacRddu03XuF8zNJ0Qy/XAbVWu6J38DjxCvhQpYs3Ndc6L
 4HSwvdeezSmawMkUOrLHwUU/uNqrGVVzBb99KbVtk8TKKLn1Z7GGogaAnE9vB22J
 +TAL4lew0YWTqpMaGO0n8fUmM6k/fDS2AWnNyUz2Im7o7KIoXhXUNNfq+wuHEwP8
 HTweyEhAiTzmynBSjtclax/dbPW2ZZqjVQNRKbRtu/VeIHKgUAinF8+ElGV9hW+O
 m1ZoosSwFS/rwU+7paeQ4sT445EZg==
Received: from mw6pr02cu001.outbound.protection.outlook.com
 (mail-westus2azon11012049.outbound.protection.outlook.com [52.101.48.49])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jbqa11gcc-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 04 Dec 2026 05:06:13 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L6IXZvZQ/uARx3DOxkgPZn99b+UNHAxQEOU99Dk3p6I=;
 b=ci2Li41KNenqAN30/g5Om4wfw3cCEco8tF+z96Td4C0BYw+MD4BAJjbXkzpDbo1hPWJP9hGiVEX/+Bg8VrNEfwBPN1A6ow515/2gm9tuNHa2GS5tYk7c09AHzNuQr1HZPBfzkpcWfgG54fgDmcnqblLHDMC03n2s79izju4D358=
Received: from BYAPR01CA0071.prod.exchangelabs.com (2603:10b6:a03:94::23) by
 SA2PR10MB4524.namprd10.prod.outlook.com (2603:10b6:806:118::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.12; Fri, 4 Dec 2026 11:06:10 +0000
Received: from SJ1PEPF0000231E.namprd03.prod.outlook.com
 (2603:10b6:a03:94:cafe::a3) by BYAPR01CA0071.outlook.office365.com
 (2603:10b6:a03:94::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 11:06:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 SJ1PEPF0000231E.mail.protection.outlook.com (10.167.242.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 11:06:09 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 05:05:49 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 05:05:48 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 05:05:48 -0600
Received: from [10.24.68.238] (uhda0492258.dhcp.ti.com [10.24.68.238])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B4B5k4I1388981;
 Fri, 4 Dec 2026 05:05:47 -0600
Message-ID: <7e1ca17a-c40c-4ffe-a537-20f5105be161@ti.com>
Date: Fri, 4 Dec 2026 16:35:45 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <trini@konsulko.com>, <u-boot@lists.u-boot-project.org>,
 <danishanwar@ti.com>, <u-kumar1@ti.com>, <s-vadapalli@ti.com>
Subject: Re: [PATCH 1/2] phy: cadence: Add optional auto-probe support for
 Sierra PHY
To: Aksh Garg <a-garg7@ti.com>
References: <20261204105549.667127-1-a-garg7@ti.com>
 <20261204105549.667127-2-a-garg7@ti.com>
Content-Language: en-US
From: Siddharth Vadapalli <s-vadapalli@ti.com>
In-Reply-To: <20261204105549.667127-2-a-garg7@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF0000231E:EE_|SA2PR10MB4524:EE_
X-MS-Office365-Filtering-Correlation-Id: e7d84c49-df14-43a1-6d5d-08df51f699d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261022075727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: Lg1lCRm2vgf0StIds9RpxtsDdGvkfnOLWynasxvdNw1EX1/Q6AKnVRr6TIDzc2Qbd1KVwM7Tm/CPxYnJs4xRJk4DQfGPSL2/nK26aXTC55JWeEbvaDeJJGJPkxCMQYG6GDfWSd3JYAV3nHYtkdDuMSfiddgg36BvuH/XL7MFenvbm1s9iScE0tzy+8Mx2pR2fA97WMJjxW0GJKKsnG2rOph/6UWJDtHbt2oFLh8XaYtEP6vmI2EnqiYLjcsktrA5Y47eWTpNLc1moIkmLtyiAy9uYp2fk523nFS1oo+m016RZXdfgjAP2YO4xYfrnUuQs573VFVRwpz9MCfk7QvR06uXHTjlb8yEu+ULbk5zGvCRRWhypUIl9V6IKfthOcMnvOMPDBsIseEnC09TRZgbKFLFtZ5bE0e/VlNG+9DViodo1rPnvONKElgWF8DXW1WPVUKA1+Iq1zx0IPtUQG6toquXSGlub/ywIzsVlcmptKybojUsEjGoUlkkJF1yQqE1iOWFzkVbjI1A6/fkZpiF+myFG0sYsuzK75f3X8tktKGS0xlikt7pXxuXdyTGIHox3jYD2Uow3Qkc+gM1wUUXHdcWSFA3jTL/l8FU/eiDhZ7UEm+MLWjg50W37/yFwo3noaLPdeDGRuVZCCQwdyLTAFiZj+1+z0EQZea14SYtTUzEfsVlToyGLv+D8JOc3kl6
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5s8tmDIyFtgn+Qk7NzNNcp3mnAIMRryzyRUOQsQd4hy5uCzQ/qmHyp87vbhOOqN394inIJQhoxWtUcS4Arc1zMjge9aBGd8xvdAD93YWqloqh9w5yqevlWwmBnTh/w/WApwN7OTuPa2jFju8T3eI9h4K2p9O+g1eNR2ZmSnN7QWwxkRT85I5pNlmJMxnfiSsSEnP6dwAny1gpAEbcnPHZqoyjGRE0JjlACEtj0P28QuhjEMEjUg3DHQmC+HG+BUT5I6lexi00lOasnWOKkE3NWeXMABXCCwBvQj0WFmi+45J6TOU9QZEPL0RhG8hpXwvwia045V2pK3O5KRJ23k65uQ8FhB1IU6Wre7Fqx1xvqxqEvDIesxMz6z1spBrgbuBQtfP2NGe676TDyMxJZztasufnKi0r0TmaDgAxlrf0nX6fJ1Wl0bwe1mUJgYN7v4w
X-Exchange-RoutingPolicyChecked: gOvC4/deYrYsc7tCrEATf2Ld1qwBZA1b4RUz9/jdvggmreJtOsOmqE6T1VwwNfR5jpYRtGMdXaVI7eksT4+6WZv9ufXNVKM7vBlT6wSuIGh0VbrFBUyI54vS/8MnLAPl848eo9rW+qiauLxWjooiNQq+JTNzCwL5b1AfyklhpAypZd4h+WToHog8Ka2mchUD5AphmTwgKG/ST4ls9H06t3MDNj7yvHazamriFUxa06WspJR1coAUFRgu9XPISfhbO1/Kc6oNzenRRDEC/6QFavMsYx5qikNN/pYgFSO5jhWe0FqQS3G9jDWJCpU3hMFPkixdITVqBA5CCf3r+WJqVw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:06:09.3439 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e7d84c49-df14-43a1-6d5d-08df51f699d8
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF0000231E.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4524
X-Proofpoint-GUID: cYp7FZW8JM_rtZVP4Lz3AXOnuUAXRIlr
X-Authority-Analysis: v=2.4 cv=NvxE4MdJ c=1 sm=1 tr=0 ts=6b129ea5 cx=c_pps
 a=w9jTARCbdo3hRO6w7Rsibg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8
 a=qdeX6RmhlAnGzIfilBIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: cYp7FZW8JM_rtZVP4Lz3AXOnuUAXRIlr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX2SWq8FYAYJMb
 t1O6KIiy8v2iL+yNFYmL8LS7PK4Hgs4/fl7aVz1MlowE1Un/LZWNkA0Ohc9pOCSA7hRK00mQ5gc
 Iw+c+T0brS35uHj22MsxTIWaVYljg2vITgRYlLaJavCZIONo2lNzBy6s9rd+Iy4hvmoMMk023qo
 abYX/FeyIHQ0kgRndg3UmZfmmyjlIKFG6Sn9OsDYjOelitSSlrrrBLshUMH1zLFvLXuyEjzVnmc
 X8+XTqLSp+H4D4+sc2qY6tRTCacGBXIPACgMf97K8q8qRXynMzbJfbzgL/SGoIE+NtoozkKTJif
 vC1+Xl/PWd6vc5dJje+UEZR7AScu8XrxVk969Dp00aBLlP17+ZQT78oH+RzIvbQLhNBA286O7FB
 chMqTXxgokxSDYqrMTMocx8vDC4w+JwRZtI7qu+n8sonU9+zb1yeaxzSzk92428oXg5rWSFP09+
 shu82yr0xJT7Z11mjNQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX16ZolbBRhEPl
 cXMbS+86xCkhlJt+hEWAS/6hqB7XPHn/vUdMS42mpqmzgCfZXqhaXUByGdEYSYEnNnPUD6Ji7Hn
 722cH/fCg5WoRUqeoveYxTe/Q//gG6Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 adultscore=0 priorityscore=1501 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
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

On 12/4/26 4:25 PM, Aksh Garg wrote:
> Add PHY_CADENCE_SIERRA_AUTO_PROBE configuration option to support
> auto-probe of the Cadence Sierra PHY driver after binding. When enabled,
> it sets DM_FLAG_PROBE_AFTER_BIND to ensure the Sierra PHY is probed and
> configured immediately after binding for the boards that require U-Boot
> to configure the PHY unconditionally for use by the Operating System and
> other runtime entities that boots later.
> 
> Signed-off-by: Aksh Garg <a-garg7@ti.com>

Reviewed-by: Siddharth Vadapalli <s-vadapalli@ti.com>

Regards,
Siddharth.

> ---
>   drivers/phy/cadence/Kconfig              |  7 +++++++
>   drivers/phy/cadence/phy-cadence-sierra.c | 26 ++++++++++++++++++++++++
>   2 files changed, 33 insertions(+)
> 
> diff --git a/drivers/phy/cadence/Kconfig b/drivers/phy/cadence/Kconfig
> index f86b6cf55131..05ea8985cf04 100644
> --- a/drivers/phy/cadence/Kconfig
> +++ b/drivers/phy/cadence/Kconfig
> @@ -4,6 +4,13 @@ config PHY_CADENCE_SIERRA
>   	help
>   	  Enable this to support the Cadence Sierra PHY driver
>   
> +config PHY_CADENCE_SIERRA_AUTO_PROBE
> +	bool "Auto-probe Cadence Sierra PHY Driver after Binding"
> +	depends on PHY_CADENCE_SIERRA
> +	help
> +	  Enable this to auto-probe the Cadence Sierra PHY driver
> +	  after binding.
> +
>   config PHY_CADENCE_TORRENT
>   	bool "Cadence Torrent PHY Driver"
>   	depends on DM_RESET
> diff --git a/drivers/phy/cadence/phy-cadence-sierra.c b/drivers/phy/cadence/phy-cadence-sierra.c
> index 9f8a6d8d43d0..d613ee48c05a 100644
> --- a/drivers/phy/cadence/phy-cadence-sierra.c
> +++ b/drivers/phy/cadence/phy-cadence-sierra.c
> @@ -559,6 +559,14 @@ static const struct clk_ops cdns_sierra_pll_mux_ops = {
>   	.set_parent = cdns_sierra_pll_mux_set_parent,
>   };
>   
> +static int cdns_sierra_pll_mux_bind(struct udevice *dev)
> +{
> +	if (IS_ENABLED(CONFIG_PHY_CADENCE_SIERRA_AUTO_PROBE))
> +		dev_or_flags(dev, DM_FLAG_PROBE_AFTER_BIND);
> +
> +	return 0;
> +}
> +
>   static int cdns_sierra_pll_mux_probe(struct udevice *dev)
>   {
>   	struct cdns_sierra_pll_mux *priv = dev_get_priv(dev);
> @@ -589,6 +597,7 @@ U_BOOT_DRIVER(cdns_sierra_pll_mux_clk) = {
>   	.priv_auto		= sizeof(struct cdns_sierra_pll_mux),
>   	.ops			= &cdns_sierra_pll_mux_ops,
>   	.probe			= cdns_sierra_pll_mux_probe,
> +	.bind			= cdns_sierra_pll_mux_bind,
>   	.plat_auto		= sizeof(struct cdns_sierra_pll_mux_sel) * SIERRA_NUM_CMN_PLLC,
>   };
>   
> @@ -1013,6 +1022,22 @@ static int cdns_sierra_phy_bind(struct udevice *dev)
>   		}
>   	}
>   
> +	/*
> +	 * Make sure that the Cadence Sierra PHY driver gets probed
> +	 * after binding, for the boards that require U-Boot to
> +	 * configure the PHY unconditionally.
> +	 */
> +	if (IS_ENABLED(CONFIG_PHY_CADENCE_SIERRA_AUTO_PROBE))
> +		dev_or_flags(dev, DM_FLAG_PROBE_AFTER_BIND);
> +
> +	return 0;
> +}
> +
> +static int cdns_sierra_link_bind(struct udevice *dev)
> +{
> +	if (IS_ENABLED(CONFIG_PHY_CADENCE_SIERRA_AUTO_PROBE))
> +		dev_or_flags(dev, DM_FLAG_PROBE_AFTER_BIND);
> +
>   	return 0;
>   }
>   
> @@ -1055,6 +1080,7 @@ U_BOOT_DRIVER(sierra_phy_link) = {
>   	.name		= "sierra_phy_link",
>   	.id		= UCLASS_PHY,
>   	.probe		= cdns_sierra_link_probe,
> +	.bind		= cdns_sierra_link_bind,
>   	.ops		= &ops,
>   	.priv_auto	= sizeof(struct cdns_sierra_inst),
>   };

