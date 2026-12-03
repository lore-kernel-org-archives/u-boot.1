Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C45E606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 07:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=clUn/LKd;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CmlliELk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 25FAF61B7B;
	Thu,  3 Dec 2026 07:11:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HVqpz95aVjJ7; Thu,  3 Dec 2026 07:11:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5AF3661ACA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796281901;
	b=DTGdWz6oAlS3C19oEYL4rhgDZqjTKwPmzXqodj+6nrQWtKq3Iots/MVkGGdWnveiKBok
	 JGiWEqZ3M3/ah+0SJH1q1SJbEnBJW4yVz8QlLTpKX4O2z9s9A2dEmak0gfzqXIL2wdMPy
	 /DMuih4wJx4a0ptMSRdpkWgzDRBxshJpCPxeIedI8j/cZ6C+CpomrRXGyJzd7G39jH2Mc
	 /NSLPoBcJabS5gO32pgpwIKwnV1zbhgHijlL5zUcorMgE+rGatRtPbMJ6XOiNHU709rOJ
	 qAz/vcQckSWHODxobv4e6pcs+a9xG6/eXIUhfFk4ghPehU7a4tQ86icWs83TDNuxziw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796281901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/Fa5Iqu267z+Q530L+pfdaro0Ts7MCz/X3oTbwM3hZc=;
	b=h1ExFc5B2Hb7P9YBAN5dqmYb+QrUqawOKPjDohe1GP2sIsZKmoih+/oSCnbimrC5A+8r
	 tE2OsI7ul1mQ8ZCp7OlYkzpwOomwBheHE4AuNlB36NMAJmVvyT0zmGP5OF9uYFyavw0wN
	 U6vNdgCy0n6h1Rjn3Ok6f4K1PWgiksuid+lME6a5QXAE72Aqj5zZzOTibfUztxkm6m/Vv
	 SIksbIJBO2o0ra1GDq99QjSGXSuqoplNksrnFw1PjOo+dPO7Jzd5rAWs3VaskT+e9Vd/n
	 6kdEqU3lX+cI0mmidtPVk7P6O+sfhLh8VE5xxaCIpz4Q6aAVUOqyvyPlEj8LodorP6Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796281901;
	bh=/Fa5Iqu267z+Q530L+pfdaro0Ts7MCz/X3oTbwM3hZc=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=clUn/LKd/q4sR4hThDaq+txySnr6D0n/+pXMsbzri7kS7DirSHMx13GAeWQGxUUT8
	 1ks2ri82Bp0VwoFtL0YDtRGoxID9PHDEcg8mYEZGMAcGzW4dn5kWRNUA82Z+pjQxk0
	 1GRFKaRWkEatzp6srU5jMmveLZO+/StBLl3g/5flrASlv7XRmIMMAaC2HjSqdQVi9x
	 ENBz89AubqN97qfXHo3VpDoAw7o0g7nlbEI9wiRhYYzWM8uAZjrbzxwaEauTr9bGLn
	 wHZJNPdHxsVP+6AypX6Frj/TIuWxePeXF5lNrqMKDJWXYTi3xzSwGD+hrPGZ/cY+hq
	 tx/Uo55a6Ltvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5AF3661ACA;
	Thu,  3 Dec 2026 07:11:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 980D1158
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 07:11:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 953EE40645
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 07:11:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id APq4CfNhRbcp for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 07:11:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC4A14063E
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c105::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c105::1;
 helo=ch1pr05cu001.outbound.protection.outlook.com;
 envelope-from=pranav.sanwal@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=CmlliELk
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c105::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AC4A14063E
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 07:11:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/Fa5Iqu267z+Q530L+pfdaro0Ts7MCz/X3oTbwM3hZc=;
 b=CmlliELkq6WNqRdE9M8/xrPPqdQtc+jptGvYA7GmICfAQj3R3Xf8DkxWU26FgCv6flC9MBiz7/b84aQZKbBNzt67kPDuTV5cMv+MAtW2lOZHJbGxCf9x0vBUQxR6/5kTvR4p5vCXJgizTH3EBkj6cHv7kpbVmvUGJ8xonuupKys=
Received: from DS1PR04CA0022.namprd04.prod.outlook.com (2603:10b6:8:243::9) by
 MW4PR12MB7334.namprd12.prod.outlook.com (2603:10b6:303:219::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 07:11:31 +0000
Received: from DS2PEPF00007108.namprd05.prod.outlook.com
 (2603:10b6:8:243:cafe::3b) by DS1PR04CA0022.outlook.office365.com
 (2603:10b6:8:243::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 07:11:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF00007108.mail.protection.outlook.com (10.167.23.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 07:11:31 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 01:11:28 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 01:11:28 -0600
Received: from xhdamitn41.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 01:11:27 -0600
From: Pranav Sanwal <pranav.sanwal@amd.com>
To: <u-boot@lists.u-boot-project.org>
CC: <git@amd.com>, <michal.simek@amd.com>
Subject: [UBOOT PATCH 0/2] Versal Premium Gen 2 CPM6 PCIe support updates
Date: Thu, 3 Dec 2026 12:41:18 +0530
Message-ID: <cover.1793351784.git.pranav.sanwal@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007108:EE_|MW4PR12MB7334:EE_
X-MS-Office365-Filtering-Correlation-Id: 7342b64c-9859-4a3c-559a-08df510ca80a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|10067099003|56012099006|261021123027099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: DDypgD8jMByeCxsXuCk99Prphu+Es4fjZLdPB9YGanQ75P55Hlk6ZDY2fAMCT4gVToKKatRX5Ng6WZcmX1jvVTpjc+ao3FCRrTyLEgaNYZ9FoE1eu02o7tc0BKZxKLlBjZCQMH8zjIPIuLtSSj7xHm+Lu603BJG/cbFAdewaicIuxoKFrDykQd3CWqWSgaWvz2H9uxul4slEKIkvxr61VSs7dkGaknhhqfPZX9IdwksjD5+BkFFkoBU+8/ZSzwgCGduOPJeu6KlY2k1qu2OLeupuGMxRYzt9Bc+JV7NRqPhypOKPytYQwKP0U1l9ZSeGjlP7XWMMkrIrilDf0om9E7SrKa0Jo4QKdsk9H+mpzcUi/MLVuTRFc5osT0KtmKavTI/fihBew7X+jxE7ONzgWejHC4xZ+dMBMJyJqhmQ222sBMMrk08rmr27ZkrY33Vc1/dGAIwznfMiKyO0DUzl2myViXWoOoBb//PayPWvShMghmZEV3EdIP1Xra8/oqzW/4fYlP1SQY0Z3Mq87kzmUNMc9tJj6dlbwX/ZgiErk4mB37HBP7NNyYxsy+8V+OZdr6HfFb9kMnbIRBHj0D6E6vMF/h/tPflEaK67JGHeIstC0OML4z9ry0eUS4p0R9N1TLqwvATJeQoqPVZ//Q7ZfHoDyFm3jIXvj9mRRzG7KiNTzlSv5vhhFTQMBJ99RDOLx1eHBH2ByAoMFPx91t7kSw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: V4CrTbR8JfZ/HdEJ1d7eEu+LPznzSzrG5i7qYzlfepjUE6JmzELtvA19/scjVBdquiJCy7DRjeg2O7UE3tkY6WWIVLJtYucfoov6Q555HPQoRwWqE9c/uhT6DWt2syBq4nhXqFwzkeRSo5JRWS0pE7hwyCUWZjGztbJq0vH4ioOnbARHiBR7/v7wBO5Sw1Rt/XTryQ2YCmbZgPWYDJIVLFjFAG+9wMV6/+MVR6x2LD6kAIauHINg8dZ6h2lZDzxUKP14NdGqcbp9ie5Vw9WmVKJHGB7GgGgOAo1dqSnv6AJ6kSmeGHEski3bw3fz/zTfbDqBn4I9VimKARn2mXpq6K5IJT2LEv3Jrn9eMP1lQmjRPVrLQXQIEBYqcaW+shRKFgAtIjfXHWJZjWznU0niqGtFG7lnr0f05hysj9PVHpkms9xGlOEO1AEs+S6J4fQ9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:11:31.0153 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7342b64c-9859-4a3c-559a-08df510ca80a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007108.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7334
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Map the CPM6 PCIe register regions for PCIE_DW_AMD and release the
optional CPM6 controller reset before link training.

The reset takes effect with the series:
  [U-BOOT PATCH v2 0/2] arm64: versal: dts: Add CPM6 controller 0 reset

CR-1286609
Branch: master-next-test

Pranav Sanwal (2):
  arm64: versal: Map PCIe 0x6/0x7 regions for PCIE_DW_AMD
  pci: dw_amd: Release CPM6 controller reset before link training

 arch/arm/mach-versal/cpu.c |  4 ++--
 drivers/pci/pcie_dw_amd.c  | 45 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+), 2 deletions(-)

-- 
2.43.7

