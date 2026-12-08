Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB314606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 08:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XKxehwH7;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ljliwScV;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=D1TkRYR+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B81F34057A;
	Tue,  8 Dec 2026 08:52:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tueKzZLRkeAw; Tue,  8 Dec 2026 08:52:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 079B3405A7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796719928;
	b=XDjnGIV5ulKJpl5lmv05sacds1dKfTasCc+9BSaJm728zvuzetgeQvIXeGlF3bMiJnqA
	 8i8FRkrgqkRHkNtPaWqmgMI4rXlcy968Ojec4FmJXcFkwqs0RgHWipO499n5WwFI8KGpG
	 z6EDcKg9MqoZY51BpAY7lfHwlybJFjX/VbRFQyodGXr4T/tahQ1zMMFgrWQq0dWf64aA0
	 UXvU7+LrywcPjw5e6/4LniSFk7P4AXIh9aLDsslZSqnhx9DKupQ8UPJIKIYMW1zHuOeuu
	 G8DgImW9Z8qHfL/L5/iZDmJLpyv0lzgsMaVpv+AVbWGIKXt4evTmOv/iD2CVKebYerg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796719928;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XT/B9BKY17HRETst1Hk65eXfK0whjs7NyQwj5fQQqf0=;
	b=OWv8VLrACX7HWOlB/y2ez8+xBDJIne7X/qK6DJJSMZG89jou+gcXsTdZPpk9HXlbBHWI
	 mSmP06kzr0EK+wTL85dgiHZiT4JlzUUvoqcE9bOuk9uLPyhNNB1bGIE6dmuERVQIviYcN
	 hQV2WMPbUsWd8bqEcferD5oEPHttGw9tRRU/6vcoCroJ0E5FD2nYcaRUFsGsviy0qB7bR
	 fsIN/e5cMCI1xYW6Ewm4hVyN/HdLZufOHzuCA5z/DsIdvgSN7nisEulfiFhwMGALd1ude
	 DkFzg4knJBRlxHBrPeY0cJFndsgmg7+CY4fFzWyadjEa/fB+w37PT6IJOGHjcAlKg5w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796719928;
	bh=XT/B9BKY17HRETst1Hk65eXfK0whjs7NyQwj5fQQqf0=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XKxehwH72PU2eA4gASeI3zPu3BrS5ij69piuVy+WrXteL8KBtVWDxMALtDZM+6SsW
	 3odlS8NYtoEnB8SSYfe8lkbcie8x9ksYT3v9pmvPQnVZp0p3WqdSkcnLzZw7FeBpni
	 32j7isbLvhWnEqlL8veKZxdDxTW0PP6cOUY5leIvsf86jNoLje7ehZw+pI3ssVWeAy
	 j1DzqdJzh9tldZtId8RotbBihoTrEOU5pVC4yBtBWbd3i07Bg1xGLo0FFH6UoDtp8S
	 5owxj/NXu8rbj80EOHYPL99igxYnU3DxO5z9jFVIjFGXJX8TWp35haQwK5HpH0EEdc
	 EwOgsP3KtqKlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 079B3405A7;
	Tue,  8 Dec 2026 08:52:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 20F4C49E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:52:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 12F01400B4
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:52:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fjLZOf-H67YZ for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 08:52:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5A28040087
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=ljliwScV; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=D1TkRYR+
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5A28040087
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:52:04 +0000 (UTC)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B87LxSe1104674; Tue, 8 Dec 2026 02:52:03 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=XT/B9BKY17HRETst1Hk65eXfK0whjs7NyQwj5fQQq
 f0=; b=ljliwScVCpQQked+FYduMmB0UVwksc9+si7iu7bKgSd/dUdZv3pdkLa6t
 VfC+D+lqVmPKHN2R6Ngtv24T81vBkO7CdfsER1FoEaUVQySJ3HfD4ODUEX3QAkUd
 jhJAq/HB2u/t8RARBfdfIV0EKCEdFj7y2F/GkKM6VmqJLKqkbqpMn2RS7YU3sWB+
 PXR7C/V0cR8abrvNJ5J2a098IjQpLvx1GjoMZsE0s2KtwlcFRVI/lVIJAtAlytuw
 1E7Bl8ln2bZnLsIWRwYuV7PuG+nLmZhyYDyGg9tq34HZbssRPQFT3DFknsBd87x/
 NsB9EgpSOb62jusQFL7BQdRm2tbLg==
Received: from ph8pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11012057.outbound.protection.outlook.com [40.107.209.57])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4je8gp9pkn-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 02:52:03 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XT/B9BKY17HRETst1Hk65eXfK0whjs7NyQwj5fQQqf0=;
 b=D1TkRYR+V9HAA3IDueFQh07dyDouOh3zzBVu+jzF+QFj58cGXCkTZh7O5otVik28/hARdkaLINHjRSbYJqnY07nZNlU1nOZrtNR1ecMzQ5jQYOgr/v3JEQpAb+vFCLh3Lf4St4LypcG3kx7/g5PNErdfEmxfLpD+onYzI/NOVdI=
Received: from MN2PR04CA0024.namprd04.prod.outlook.com (2603:10b6:208:d4::39)
 by MN2PR10MB4351.namprd10.prod.outlook.com (2603:10b6:208:1d7::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:51:59 +0000
Received: from BL4PEPF000003EE.namprd04.prod.outlook.com
 (2603:10b6:208:d4:cafe::27) by MN2PR04CA0024.outlook.office365.com
 (2603:10b6:208:d4::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 08:51:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BL4PEPF000003EE.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 08:51:58 +0000
Received: from DFLE200.ent.ti.com (10.64.6.58) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 02:50:12 -0600
Received: from DFLE215.ent.ti.com (10.64.6.73) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 02:50:12 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 02:50:12 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B88nt7L4074084;
 Tue, 8 Dec 2026 02:50:08 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <m-chawdhry@ti.com>, <a-nandan@ti.com>,
 <neil.armstrong@linaro.org>, <bb@ti.com>, <b-padhi@ti.com>,
 <ilias.apalodimas@linaro.org>, <vigneshr@ti.com>,
 <marek.vasut+renesas@mailbox.org>
CC: <u-boot@lists.u-boot-project.org>, <a-garg7@ti.com>, <danishanwar@ti.com>, 
 <s-vadapalli@ti.com>
Subject: [PATCH v3 3/4] configs: am64x_evm_a53_defconfig: Enable configs for
 PCIe boot
Date: Tue, 8 Dec 2026 14:19:53 +0530
Message-ID: <20261208084954.1043485-4-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208084954.1043485-1-a-garg7@ti.com>
References: <20261208084954.1043485-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003EE:EE_|MN2PR10MB4351:EE_
X-MS-Office365-Filtering-Correlation-Id: 1024edd4-6679-4478-4d05-08df550884c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|261009223027099003|261021121427099003|261102123227099003|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: ZNNTrdntHuWKjAX6dxdGAHGhxDd5Cid3emtFu05heRcDgQcccEZ07DCrZCrlOYSYhseUsaBqL0j4eSot+u6UvjGJbxIL8Ap2/qEs9Z1cq6sIVg+nNdF0Ej7ugmuJJEJzviumWBxReBkMpQHnaIiLyl5dLb6JsDlvglsYLEmQK7g51UO1/pL1yp5Q/wh7oP3dy63r+0hUqvkIY8I07I7HV3Uqd/UBqkESn91ftT3YBtHqzZN1SiLMnw76DmUPk7mJU50EuiiGoFV7+n918aHuKwPTwMP+JcorXPCR5GpH3ncWJIcl5Zi+S/9g9tS0nxuEEgkeU09y98XVFWI+B7z9WjiPYr6trFoXPEF47J/4yQvTIhn8KQcGx5mY3ldPTa6BOckA5dPgahTLbyBLHGIMgIjkONp6e6TnkcQNLzw6DJ/TQ+8a3LlvnkT/qvTJpdQD1MDZPVpIZ0JCb/GdVdzwp0By+u78akZ3UtMfdWbVmZVm7HpxoYWkZt+sgDnCC7R5Y5JvvLVXBnXSpQmvRixzxi4Sy0uOFp1PdpG8v6SJAScg8rDuLFacw51sYbVySDsD5HZD35fbmuSz3TIc3HxPTG+ELcV4lRcerKrUcVEI98IRMxypHGIGEanHvE2hnAdjCsLl/5B0ymfGp8rGkgedesnVrgJG6q/7vq2QfkchwZ9gxUhm2XiyD9JK+eW75++K
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(261009223027099003)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1ezyfxCPGjF2XPXIIrCnmMCqs9AYFG3zV+8M9NYKlYvPoXSQ7dy1XGIVIvJl626LFuc2wrQ1Up8rN4hVgaZs20Qtt8MHz13YzQXsL+cNNnnowdoqTjHTYW4ZbNfVQQiQlDPPwpeTt1DpAJ3s2d+6yULsf1yMbz/J31ZbX5UIh8e3Sp2NfOiNb2IsT1FJrmP54p/7WOAePqbwl3Mes9wRbsE+yLBqSRDgF4/qnHd/wrfVJq7h9bRxFRASEcTqv/Fp3jxfZzYOvhftIjQXhGIocVT5brJpvXrAHZewo0LcrU1WUO/MtZbtVMQsEuSIMNB2jtWLrgJTlrwbZa0L/j5x/grigiOyAt7womV9gXjNF2TcsuE2OCtNwtJQBRjnPNEnIm7hZGkz/BU1Rpo+39UO68akSFVgXg/PibSKmvqLjPe+UTS0WdQSWhVx4shYYgLg
X-Exchange-RoutingPolicyChecked: W7+5r4DIonzMW+VzbhA3fZ+PDzw8hF7yDm4ItQJ7qAUbIkq+jTgAuptxx6J0t6vb0Xb7x0moor/9A/K4/yRbmQt2NGqE7oBj78NAf7gy+ZeNOaX2OaUtM3FPDAfIzB+twlSHYAq9Husp4S+BznWHDSlzLYuRkBSTxBSO4jlPTmKvxnRtc01PIUbG7s7OmJFUaBHMNv1F2L6k8L+ecM8ZCc9gSLhBS2dRwM3OlUvuYMGXTfNAeNa+5vfbBAGjH5PD6vsfoxzDViS0e3ErW1MUf+7sfcTIG0DftVsqn/lKqX7CyPxRKdnG+R1DMiaAlLUQ4EyitU3tLEAA7+eO2xDarg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:51:58.4571 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1024edd4-6679-4478-4d05-08df550884c8
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003EE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB4351
X-Proofpoint-ORIG-GUID: 9iHrNhk7b9lJiM3ATYStsezGuTuErwyN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXwRrY1OWQWccc
 8LcPJAfhrUw/Uo+sbqWmJOuYHSh0DxQWRECTRVh07r5nJafxmGHFfUN9Xa6vom1OVxTJSIYLPuQ
 Nj/4C3UkZiC5/v9Z9Gmtv+gz39ewaKEgL3G59jjZw8YYtHtZMCP+4XGD8GgasuYAanxZDEOpJ6V
 B5ma3HdXFU6O8M3LDe2K2KQ2H/SF5tEkWB1QwvawL/H3nq0OUtz3v+6fsAIj4yV3c+RjF1EuDDx
 Q4xg1kn4GtCjZPeQS7KQTiGU/prUQCWeDOUNkT9eZOFQDoykcyV6g7Bk3xaXRv0WN8N//kap+IA
 nD8lIzjgII2ckI04SqvLc6zof9cxphS//i79z8qPRe/tj/qEQOYQMFdrEaDsFtm+Y9VBmOvuW5W
 mnlC1hRWUVOek+d+0uYQvYmcgzxZYvUqmheJeHNNWKDvjEni7WEdseEP1sQyFLTF/lbbV/Wh7Zy
 BQ9BoYhlA0Xsywrg+Fw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX5kYCOh3axsC+
 N5bNCvoQmSx38Y2aqe2lY5RBcNzP005VD7GUwW9lpvUA6FUKMsvUZCRcMI/79Dxz+xGuq3nvVCq
 KmJGYvLWOlR/agBrKGon/CROwtjNirM=
X-Proofpoint-GUID: 9iHrNhk7b9lJiM3ATYStsezGuTuErwyN
X-Authority-Analysis: v=2.4 cv=HMNWhYtv c=1 sm=1 tr=0 ts=6b17c533 cx=c_pps
 a=Ovo9riOs5JmVBBfNyWc1Cw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=4zYYgfkGMnrZr2AhOSwA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030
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
and it supports PCIe boot. Enable config options for PCIe boot.

Signed-off-by: Hrushikesh Salunke <h-salunke@ti.com>
Signed-off-by: Aksh Garg <a-garg7@ti.com>
---
 configs/am64x_evm_a53_defconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/configs/am64x_evm_a53_defconfig b/configs/am64x_evm_a53_defconfig
index 05664fc595ab..1ae26ead54d2 100644
--- a/configs/am64x_evm_a53_defconfig
+++ b/configs/am64x_evm_a53_defconfig
@@ -55,9 +55,16 @@ CONFIG_SPL_DM_MAILBOX=y
 CONFIG_SPL_DM_SPI_FLASH=y
 CONFIG_SPL_NET=y
 CONFIG_SPL_NET_VCI_STRING="AM64X U-Boot A53 SPL"
+CONFIG_SPL_PCI_ENDPOINT=y
 CONFIG_SPL_POWER_DOMAIN=y
 CONFIG_SPL_RAM_SUPPORT=y
 CONFIG_SPL_RAM_DEVICE=y
+CONFIG_SPL_PCI_DFU=y
+CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS=0x81000000
+CONFIG_SPL_PCI_DFU_BAR_SIZE=0x400000
+CONFIG_SPL_PCI_DFU_VENDOR_ID=0x104c
+CONFIG_SPL_PCI_DFU_DEVICE_ID=0xb010
+CONFIG_SPL_PCI_DFU_BOOT_PHASE="tispl.bin"
 # CONFIG_SPL_SPI_FLASH_TINY is not set
 CONFIG_SPL_SPI_FLASH_SFDP_SUPPORT=y
 CONFIG_SPL_SPI_LOAD=y
-- 
2.34.1

