Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6C6606A335
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 05:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kXIfq8tW;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=I1Ac5FuL;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KjDapqeu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CA711606F1;
	Wed, 30 Dec 2026 05:55:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hC8yYsMgqQ9e; Wed, 30 Dec 2026 05:54:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 62F1F606BA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798610098;
	b=BPug7gHZwJbhcTFeIZ4CK9jWayhKj+aQtmoCfJCKksk6aZNcuSQMk7fv1ux2FYF7GNdw
	 OYR+5qMMvU2MxUGXzfNzt4c5kenIpFtz7+17xq1ZfEZI2hc8RXeZgG6vF0+SsbpVWjfAE
	 OI/h5YvhRPwLFLQlwHlFK+5L11AbEqVibjFSJq2dVwHIeYCroF/0a1O6e0z9fHa/DkImg
	 Oio898x1GFdmddlfGm3pXBohmWCLfZ0CEbS46dD0i15Njam/doTukOQqEkSuXgptBfOuQ
	 KCI7qc2VQe5okE2kGGpNZ1n04RoOi8RJ2zl97UKbL1fN/ICAKdujpzuYFtqqUlhOn/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798610098;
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UkH0BlIR1rE3Lv1hqBrxMIMLkZNiKMuNgtfnf37GnMY=;
	b=jP/OLHro4xl+JZ+SqcwBtRsVTcB9lZQFER+TDh3CaVsx72JG+cL89AL3AaQeWRasJA8k
	 aOJUB4J6urfKDwwzs/tFQ4QnTutqkWRQfy8JeA/srESNybK+GEbVooox7YggmvkuKwXOV
	 ujKUvc3kY+YrR/rldixypDPRhp9VayJrT5FuL9Mz96Qmi3uI2eTFU1VWfXTFklIhV3m1t
	 Nmwp0ns6IOSRt0JeIFjw5bqGeCiCUEjK3ciNeYlw4QBneLekDpgKbghlQTQT13v1Mexyu
	 2Hi0cIlyKj5mION2nvK+lI1+dG5aycWmLKNmUbwGIKbD8SsK3ZE7fDK2pnW866HxL5g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798610098;
	bh=UkH0BlIR1rE3Lv1hqBrxMIMLkZNiKMuNgtfnf37GnMY=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kXIfq8tW0LGlbZtux4fPllsi4YKNr60pOWaMXZDaqDMUuMiGGTtyLQfS/7EdxQDGQ
	 GQ9vPKk9/trL+scT3vcQCfnMcMPacwSQof3unCJet6WSxbvAnFLOj5Wy2nBh984cFA
	 Flzud1ql/HbJ+D7JcI54J/d6K1FJp4GSNLdJIbVhZ/SxHrKQpTeiugZ1n64T8uMCF2
	 4G4CT26ZaHaFYu+BWj3b91V5vYHda7uZBk8O2PFLQewcJj16aF/Os/t5qvQkUzbKxe
	 20zFPrXS/2GFAQI6RCPt0iC65fHecjbMfTUJX4YzSOuW/peqZKy36ucTiVuN6/XRzM
	 iPUMcUjs1DsqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 62F1F606BA;
	Wed, 30 Dec 2026 05:54:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E16D1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1425480865
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bhb39OlDa8iN for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 05:54:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2894C8085F
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=I1Ac5FuL; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=KjDapqeu
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2894C8085F
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:55 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BU1f8te2417449;
 Tue, 29 Dec 2026 23:54:47 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=UkH0BlIR1rE3Lv1hqBrxMIMLkZNiKMuNgtfnf37Gn
 MY=; b=I1Ac5FuLfKGhHl2ebJBQdh6TjDFiMwdvyAyHzTKE3Dg3o+a01NyXq2F6A
 GqMFAh9/hlLfxXxb5OJfo+e4RZ9wWY1pLkkp5TPiliOiOqaxE5ZyfWSTOfzm5jBh
 0czRHIBCBa26HIx0UmB7HhTq9HJD8oSPgfcGMkHz6nO0OS9AbhfAjTU9CUVbbmXd
 oImZDQNKIKgoF6NFKIjrN8JdPs9xEYyG4Ejrr856sG1cAFzmZs54vsNQEEOdwl5X
 Hxi+8T0tdIyvHVzWxUtmNMOGKgIVB6f6GSTjjj80b1iOqdAzzeN/IH9zuo6U60e8
 8e2M4v547Cvd85UG0BrEKHUasEVQw==
Received: from ph8pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11012035.outbound.protection.outlook.com [40.107.209.35])
 by m0380145.ppops.net (PPS) with ESMTPS id 4jvanwmm4y-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 29 Dec 2026 23:54:46 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UkH0BlIR1rE3Lv1hqBrxMIMLkZNiKMuNgtfnf37GnMY=;
 b=KjDapqeugEe24LtWC+9jOmyKMmsZSXQ6M1aGfRpsniqwXBezK8a4DwNidU0+kOMja5RaANRa4L1nJUzTYm/Niq0EHIimKi+yCk/vSwoJZnyCBYYrCS1y0bC050mST6waJC/NiL0Xw/n+qjDJyYyhsgCpNlImw6Hc34R9ToGRrRk=
Received: from DS7P221CA0034.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:25e::16) by
 CY5PR10MB6143.namprd10.prod.outlook.com (2603:10b6:930:35::18) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Wed, 30 Dec 2026 05:53:22 +0000
Received: from DS2PEPF0000710C.namprd05.prod.outlook.com
 (2603:10b6:8:25e:cafe::2e) by DS7P221CA0034.outlook.office365.com
 (2603:10b6:8:25e::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 30 Dec 2026 05:53:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DS2PEPF0000710C.mail.protection.outlook.com (10.167.23.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Wed, 30 Dec 2026 05:53:21 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 23:53:08 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 23:53:08 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 29 Dec 2026 23:53:08 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BU5qpko2082048;
 Tue, 29 Dec 2026 23:53:03 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <vigneshr@ti.com>, <m-chawdhry@ti.com>, <ccaione@baylibre.com>,
 <michal.simek@amd.com>, <Michael.Srba@seznam.cz>,
 <james.hilliard1@gmail.com>, <neil.armstrong@linaro.org>,
 <quentin.schulz@cherry.de>, <marek.vasut+renesas@mailbox.org>,
 <visitorckw@gmail.com>, <anshul@vominov.com>,
 <padmarao.begari@amd.com>, <daniel@makrotopia.org>
CC: <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>, <a-garg7@ti.com>
Subject: [PATCH v2 2/6] cmd: dfu: add support for DFU over PCI at U-Boot proper
Date: Wed, 30 Dec 2026 11:22:46 +0530
Message-ID: <20261230055250.948122-3-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230055250.948122-1-a-garg7@ti.com>
References: <20261230055250.948122-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710C:EE_|CY5PR10MB6143:EE_
X-MS-Office365-Filtering-Correlation-Id: cb7bdb3b-bf3a-476d-1f30-08df66393645
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|7416014|82310400026|261223233116899003|1800799024|22082099003|18002099003|921020|10067099003|261022075727099003|261021121427099003|261026140227099003|261026121527099003|261021123027099003|261028144727099003|261022105027099003|261102123227099003|261022115727099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: baso9VzEtmZmazX/5IodI0cPfDUFsq0mBAGFLtIqHRWaBcSHexqLa7a/dmQG8hc0wYmIYyAguWN3DPYfph0H+MZS3zGlPmP9MEtJtW/WOVD6kIh0tgaWE20SD6CZ7LqRL6ZUYVBkkPFQIGqGEu/e0ADWbIT6d4KeNToF8yy18mpzyT8lTdv+zxbceGHAF+KGaj/KnjRMh+rFlz/FlRGz4ThwVExuCUkMgGkmBchohCmQmO8kgXQBPlNe89Zj+ENk8z6cQwBTH/HzPZIKLNyDy+1Rd961nwVRD3eMwz9OS/YgFEOP6zlTjb3WN2WDRcIHlP00o+jP87xp6C+6R1uoj8W68QuvAp+iYtziHOOxEaFNeMiLuJDPDxTZNzEUCPPLTVeMjE3INBZOaOHvDdYJ3NshqXPCwmm8/Fq4uAhVQ8fe9EY3sA7zkDs9OdF6K4zrfysV8EW4gee79xy6PAFP05FDpOCSwuWgoIuuuv9886MklCn3chaLWGEYCj7RdURkE82nxWbcFU80KK6fJn6Zk3FA9IDKjzf3rodGymV3knhGBSW4HxEYSmpop9MavcoJlaIMxApKouIQXFqDIK83P8UpZBvV2cAilRa1SLxr8u+s37XaJiH6DSF+0l/icnZk+/oY7VX3AlIs2/u8qBPbMvnC3TYEC9GLe6jCVQuVx6MuDSEpQIXp+5LjG6TcB9ZnCD+xoYTOfna6uum77jVbqvFmhMPC4LAmk93MAIHBQwUQbIQjm4GW2uTu3+NPZOyo
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(7416014)(82310400026)(261223233116899003)(1800799024)(22082099003)(18002099003)(921020)(10067099003)(261022075727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261021123027099003)(261028144727099003)(261022105027099003)(261102123227099003)(261022115727099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +l1sN44KKDzeA/VhCP3J7Cx13OR0PME+PLzc/g5tTJfiAjzyBIMOYcgBqsFxxzyE4DR+aULL9QyWtKTIJxN63LZ3hvw1Q1Zmh1zdRH5/wG8X1xzcBWCNrQB27DsnXHR0G7nfGfpfnw0bxH99sdwOSE0AXf5r4eXT7jZP+rMBa4S8dpbRCjCtIcmbr0n65qu9tc+RuB8EH9nfw3/KXZ3z4f+cfyqOxuP4Kyr0dcRyzODx7BmceMP66ngxPFILNgoRsJc6LihBOsPpNJunvQajBa025ZURmsCMEaCMY05RKq4v0CngpYaRocaLRBUDCKESmiE/l5qzKGFEve9/G3WdwowEi4xyZZmKvcDhJeEXg+VT+c4Vw4qUcSWIdfKKOTtC+nxs58QWPIEX7vEm2c+5dmuanDuo1H7/6TRtD1qUQPfVh09GUpnYmLel8PRrXmch
X-Exchange-RoutingPolicyChecked: oKflGeNtbP70MtnYqiCap6KByvlVvtOasUA+UPb9OA0CVR6MfEukFMI6Etc9GJoJPuTune0TMPJ9uW/uxpgxmwraYnEfSBBpH08USLH/y3szADgpIZ10EHWl8GMQyvP+cDo4VHzqNcUa/vhJ98pQPxawXMUqHAtkc5FqVcwxBjo5K67JnI7jChetzk7JswN9843DGuz/1j1kYTUYD3+MeD5dDjJBISBrXHYJhCtrmPZrXfUdE2AQzDos0nKLCL2AN3CzQL0NInAh6mqe/VKnif2gnw0xHVC5mYTZ7SxuAz7MMRl5nBTeaXUOSBGDpLvDwguflknnthXSDPsN5YVaTw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:53:21.8595 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cb7bdb3b-bf3a-476d-1f30-08df66393645
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6143
X-Authority-Analysis: v=2.4 cv=J7c/fwnS c=1 sm=1 tr=0 ts=6b349ca6 cx=c_pps
 a=4lv8HNOczMnyBuWqIb70LQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=YwrPU8WbuD20ycsGoV8A:9
X-Proofpoint-GUID: iVj10gpSt9wYTjRKppOmWiNVoNDC5QSt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfX/VtioKSXRI0K
 F59KmiqGwXB6hs854zh1DfDlGDqU1He6b6+7tPwPM9cjU9jH3qvoGW+9zEb4pLBgLw65p9wCd74
 d0Ru5Ymg5mUeFVbRoDs8qS0dKeDiqDs=
X-Proofpoint-ORIG-GUID: iVj10gpSt9wYTjRKppOmWiNVoNDC5QSt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfXz62UjAbq8vlt
 blgcprh9SMiYa42BE4a+gy+AfYQda/I7BZaoW/DSy3sq98oyX+Idb9zRjTrKXn4wwhu9N1GjeIp
 clLCQR4rb5gew7Fvj0AJCxouwAkPXqZc0MC/pEPnQAFe5bNqYn9fVjMZm8LmCP5uxDFpmYdxSAW
 CIR+Lb7DsJvVGfJxL+A+zYwl8+RFRGEIkq+gGXPyJgrFkrygzcKgA+ob7C4a1YQ0RprxMFr07d7
 NE1ZWjGlXQL4KRP0PBCU1soMIBtgNvpuNuyCoqWccMSZ5SHTXNCtscU/5ti3fQAV5BkZ+JOr4Fb
 YqigrQPo3MT49M9qOFqfM7kCsV0gNYfFBuIBA3mFuhUDtaXh7qbM9p+Xo5xoSZbDapo/gmTSgH1
 EikZ6fMOs0+HZ99raDv+hNyd+xMmEWMudQb+LZmRGVHlCP71lxZZyGFbQrmncNab3sBEZIPJwbH
 Vh6QOtaazSAEHOULbcg==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12010
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 clxscore=1015 adultscore=0 spamscore=0
 impostorscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300023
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

Add support for DFU over PCI by extending the DFU framework in U-Boot
proper to support 'pci' as a new transport to the dfu command, analogous
to the existing 'usb' and 'tftp' transports.

Traditionally, DFU is used over USB where a device enters DFU mode and
allows a host to upload firmware images via the USB interface. The SPL
stage already supports DFU over PCI endpoint, where a connected PCIe
Root Complex (host) transfers images directly into device memory over
the PCIe bus. This patch extends the same capability to U-Boot proper,
enabling firmware flashing to the persistent storage in addition to
RAM loading.

The target device to be flashed acts as a PCI endpoint, exposing a BAR
window. For each image to transfer, the host writes the image to BAR+0,
the image name at BAR+bar_size-72, image size at BAR+bar_size-8, and a
magic word at BAR+bar_size-4 to signal completion. The endpoint then
writes the received data to the configured destination using the existing
DFU entity framework (dfu_write_from_mem_addr).

Usage:
  dfu pci <PCI_controller> [<interface> <dev>] [<timeout>] [list]

Signed-off-by: Aksh Garg <a-garg7@ti.com>
---
 cmd/dfu.c           | 157 ++++++++++++++++++++++++++++++++++++++++----
 common/Makefile     |   4 +-
 drivers/dfu/Kconfig |  43 ++++++++++++
 3 files changed, 191 insertions(+), 13 deletions(-)

diff --git a/cmd/dfu.c b/cmd/dfu.c
index 46f0190588e0..5f8414429ce3 100644
--- a/cmd/dfu.c
+++ b/cmd/dfu.c
@@ -17,6 +17,88 @@
 #include <g_dnl.h>
 #include <usb.h>
 #include <net.h>
+#include <cpu_func.h>
+
+#ifdef CONFIG_PCI_DFU
+
+#define ALT_NAME_STRING_SIZE	64
+#define ALT_IMG_SIZE		4
+#define MAGIC_WORD_SIZE		4
+#define PCI_DFU_CTRL_SIZE	(ALT_NAME_STRING_SIZE + \
+				 ALT_IMG_SIZE + \
+				 MAGIC_WORD_SIZE)
+
+static int pci_dfu_transfer(void)
+{
+	void *addr = (void *)CONFIG_PCI_DFU_SPL_LOAD_FIT_ADDRESS;
+	u32 magic_word_offset, image_size_offset, magic_word;
+	char *alt_name;
+	int ret;
+
+	alt_name = (char *)(addr + CONFIG_PCI_DFU_BAR_SIZE - PCI_DFU_CTRL_SIZE);
+	magic_word = CONFIG_PCI_DFU_MAGIC_WORD;
+	magic_word_offset = CONFIG_PCI_DFU_BAR_SIZE - MAGIC_WORD_SIZE;
+	image_size_offset = magic_word_offset - ALT_IMG_SIZE;
+
+#ifdef CONFIG_DFU_TIMEOUT
+	unsigned long start_time = get_timer(0);
+	unsigned long wait_time = dfu_get_timeout();
+#endif
+
+	while (1) {
+		struct dfu_entity *dfu;
+		u32 size;
+		int alt;
+
+		memset(alt_name, 0, ALT_NAME_STRING_SIZE);
+		(*(u32 *)(addr + magic_word_offset)) = 0;
+		flush_dcache_all();
+
+		while (1) {
+			if (*(u32 *)(addr + magic_word_offset) == magic_word)
+				break;
+			invalidate_dcache_all();
+			if (ctrlc())
+				return 0;
+
+#ifdef CONFIG_DFU_TIMEOUT
+			if (wait_time && get_timer(start_time) > wait_time) {
+				printf("Inactivity timeout, abort PCI DFU\n");
+				return 0;
+			}
+#endif
+		}
+
+		alt = dfu_get_alt(alt_name);
+		if (alt < 0) {
+			printf("PCI DFU: unknown alt '%s'\n", alt_name);
+			return -ENODEV;
+		}
+
+		dfu = dfu_get_entity(alt);
+		if (!dfu) {
+			printf("PCI DFU: entity not found for alt %d\n", alt);
+			return -ENODEV;
+		}
+
+		size = *(u32 *)(addr + image_size_offset);
+		if (!size || size > CONFIG_PCI_DFU_BAR_SIZE - PCI_DFU_CTRL_SIZE) {
+			printf("PCI DFU: invalid image size %u for '%s'\n",
+			       size, alt_name);
+			return -EINVAL;
+		}
+
+		ret = dfu_write_from_mem_addr(dfu, (void *)addr, (int)size);
+		if (ret) {
+			printf("PCI DFU: write failed for '%s': %d\n",
+			       alt_name, ret);
+			return ret;
+		}
+
+		printf("PCI DFU: write for '%s' complete\n", alt_name);
+	}
+}
+#endif /* CONFIG_PCI_DFU */
 
 static int do_dfu(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
@@ -47,6 +129,31 @@ static int do_dfu(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 	if (!strcmp(argv[1], "tftp"))
 		return update_tftp(value, interface, devstring);
 #endif
+
+	if (!strcmp(argv[1], "pci")) {
+		if (!IS_ENABLED(CONFIG_PCI_DFU)) {
+			printf("DFU over PCI is not supported\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (argc < 3)
+			return CMD_RET_USAGE;
+
+		if (argc >= 5) {
+			interface = argv[3];
+			devstring = argv[4];
+		} else {
+			interface = NULL;
+			devstring = NULL;
+		}
+
+#ifdef CONFIG_DFU_TIMEOUT
+		value = 0;
+		if (argc == 4 || argc == 6)
+			value = simple_strtoul(argv[argc - 1], NULL, 0);
+#endif
+	}
+
 	ret = dfu_init_env_entities(interface, devstring);
 	if (ret)
 		goto done;
@@ -61,6 +168,18 @@ static int do_dfu(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 		goto done;
 	}
 
+#ifdef CONFIG_PCI_DFU
+	if (!strcmp(argv[1], "pci")) {
+		int controller_index = simple_strtoul(argv[2], NULL, 0);
+
+		ret = pci_dfu_setup(controller_index);
+		if (ret)
+			goto done;
+		ret = pci_dfu_transfer();
+		goto done;
+	}
+#endif
+
 #ifdef CONFIG_DFU_OVER_USB
 	int controller_index = simple_strtoul(usb_controller, NULL, 0);
 	bool retry = false;
@@ -82,31 +201,45 @@ done:
 	return ret;
 }
 
+#ifdef CONFIG_DFU_TIMEOUT
+
+#define DFU_TIMEOUT_USAGE	"[<timeout>] "
+#define DFU_TIMEOUT_HELP	"    [<timeout>] - specify inactivity timeout in seconds\n"
+
+#else
+
+#define DFU_TIMEOUT_USAGE	""
+#define DFU_TIMEOUT_HELP	""
+
+#endif
+
 U_BOOT_CMD(dfu, CONFIG_SYS_MAXARGS, 1, do_dfu,
 	"Device Firmware Upgrade",
 	""
 #ifdef CONFIG_DFU_OVER_USB
-#ifdef CONFIG_DFU_TIMEOUT
-	"<USB_controller> [<interface> <dev>] [<timeout>] [list]\n"
-#else
-	"<USB_controller> [<interface> <dev>] [list]\n"
-#endif
+	"<USB_controller> [<interface> <dev>] " DFU_TIMEOUT_USAGE "[list]\n"
 	"  - device firmware upgrade via <USB_controller>\n"
-	"    on device <dev>, attached to interface\n"
-	"    <interface>\n"
-#ifdef CONFIG_DFU_TIMEOUT
-	"    [<timeout>] - specify inactivity timeout in seconds\n"
+	"    on device <dev>, attached to interface <interface>\n"
+	DFU_TIMEOUT_HELP
+	"    [list] - list available alt settings\n"
 #endif
+#ifdef CONFIG_PCI_DFU
+#ifdef CONFIG_DFU_OVER_USB
+	"dfu "
 #endif
+	"pci <PCI_controller> [<interface> <dev>] " DFU_TIMEOUT_USAGE "[list]\n"
+	"  - device firmware upgrade via <PCI_controller> PCI endpoint\n"
+	"    on device <dev>, attached to interface <interface>\n"
+	DFU_TIMEOUT_HELP
 	"    [list] - list available alt settings\n"
+#endif
 #ifdef CONFIG_DFU_OVER_TFTP
-#ifdef CONFIG_DFU_OVER_USB
+#if defined(CONFIG_DFU_OVER_USB) || defined(CONFIG_PCI_DFU)
 	"dfu "
 #endif
 	"tftp [<interface> <dev>] [<addr>]\n"
 	"  - device firmware upgrade via TFTP\n"
-	"    on device <dev>, attached to interface\n"
-	"    <interface>\n"
+	"    on device <dev>, attached to interface <interface>\n"
 	"    [<addr>] - address where FIT image has been stored\n"
 #endif
 );
diff --git a/common/Makefile b/common/Makefile
index 6f088b20aef8..202c488f16f1 100644
--- a/common/Makefile
+++ b/common/Makefile
@@ -95,7 +95,9 @@ endif
 obj-y += cli.o
 obj-$(CONFIG_FSL_DDR_INTERACTIVE) += cli_getch.o cli_simple.o cli_readline.o
 obj-$(CONFIG_STM32MP1_DDR_INTERACTIVE) += cli_getch.o cli_simple.o cli_readline.o
-obj-$(CONFIG_DFU_OVER_USB) += dfu.o
+ifneq ($(CONFIG_DFU_OVER_USB)$(CONFIG_PCI_DFU),)
+obj-y += dfu.o
+endif
 obj-y += command.o
 obj-$(CONFIG_$(PHASE_)LOG) += log.o
 obj-$(CONFIG_$(PHASE_)LOG_CONSOLE) += log_console.o
diff --git a/drivers/dfu/Kconfig b/drivers/dfu/Kconfig
index 1cc2595eb019..b418fefc11f1 100644
--- a/drivers/dfu/Kconfig
+++ b/drivers/dfu/Kconfig
@@ -13,6 +13,49 @@ config DFU_OVER_TFTP
 	bool
 	depends on NET
 
+config PCI_DFU
+	bool "DFU via PCI endpoint"
+	depends on CMD_DFU
+	depends on PCI_ENDPOINT
+	help
+	  This config enables support to download firmwares on the target
+	  over PCI endpoint.
+
+if PCI_DFU
+
+config PCI_DFU_VENDOR_ID
+	hex "PCI Vendor ID advertised by the PCI DFU endpoint"
+	help
+	  A 16-bit PCI Vendor ID for endpoint device for DFU over PCIe.
+
+config PCI_DFU_DEVICE_ID
+	hex "PCI Device ID advertised by the PCI DFU endpoint"
+	help
+	  A 16-bit PCI Device ID for endpoint device for DFU over PCIe.
+
+config PCI_DFU_MAGIC_WORD
+	hex "Completion magic word for PCI DFU boot"
+	default 0xdeadbeef
+	help
+	  Specify the magic word which will be written to a specific
+	  address to signal the completion of transfer of firmware
+	  when using DFU over PCIe.
+
+config PCI_DFU_SPL_LOAD_FIT_ADDRESS
+	hex "Physical address of the PCI DFU staging buffer"
+	help
+	  Specify the physical address used as a staging buffer to download
+	  the firmware via DFU over PCIe.
+
+config PCI_DFU_BAR_SIZE
+	hex "BAR size to advertise for PCI DFU"
+	default 0x800000
+	help
+	  Size of the BAR to be advertised to the Root Complex. The size should
+	  be larger than the biggest image to be transferred via DFU over PCIe.
+
+endif # PCI_DFU
+
 config DFU_WRITE_ALT
 	bool
 
-- 
2.34.1

