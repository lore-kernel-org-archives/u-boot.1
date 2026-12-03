Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7010C606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 07:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RXo4/dp7;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V5cf+m3J
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1079E408E3;
	Thu,  3 Dec 2026 07:11:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 06igQxxkfetk; Thu,  3 Dec 2026 07:11:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 540E540645
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796281906;
	b=JaGRgCsr/Z9r3VTtymtDBJNEmZnYv8BqbS/c1IndzIBWqkR3jNCUohqyp3jV4SFi+xMn
	 JqHLfiDq8Npzew1Pd705ZDyPAcOUihs45kDYRr1/LOhDAezQpTMRaLgyj01yU3thg8KZu
	 +VmcPcLXE2Tiu51A4SHch3l/GNiPTEfWUvyzOQjvkfuET+4854KPP2a0Ru8c80W94Y55l
	 DfCELoar0xAFBZSRZJPenWqjF3Y5eGmghPsZydFsGBbxLgT8xpaTX7Zg941Rhnw0JPImg
	 HIWxdrEkz6zTF6Z/wTZrri4bC21Wht1v3uH+hUfiCGZOoYWYsfaiQr3MLAoVI8fJa3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796281906;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=w8VGaWp67y6CLo7ymKzEXwPn7LAYloSrouKIgWRwDe0=;
	b=RP+tENekAeFFTFfa1BGxwVOb2Ns9/w6qm16ptWFxsRGz362s9r85+7IxGcbLgMqu430x
	 il3m7aGqOvYVB3O9QYZZtT70zjNcToQ9O70sPwHaLTz0qvrRBWhWT8fqS2Bw+8BjpgvcC
	 w63FjOhUlVtq52X5/WLumg0vOwu+IQbhUM+uO3bFPUBH1R6P5bHS6RBimNGkL3pWDMnx+
	 PBYTFfpK15iJCFdlNDRSC9pGl5SjmgwFNj1Rqxi/+1Zu8pr0GXaNDRr+TGFoVvOSrXaJ4
	 PTyGIFXkfUoLM4kt0Qoo2Upzccz69lmAUqtpMZ1yLMfPz+C81vxO8y+R+Tszt3j/LsQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V5cf+m3J;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796281906;
	bh=w8VGaWp67y6CLo7ymKzEXwPn7LAYloSrouKIgWRwDe0=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RXo4/dp7iRT08IULaq89+NghEV7Dm3azKlqxDS3oRc/7jO2SMfindpGI7sl+rw5BA
	 9yg89a65GMICioIVoVHXMmzwWgx/xsHBJILKwC9+hSkv+nyN19eo3LxEoEnYCBjc+C
	 8zfdIG4e+7tPdERwoP8uaDMFGbJ4GnDF1kaIMoo8+MeX40Pvp4ptFBSCcprKBHiRx1
	 x9LiOXFx7EJiR0c8TYSw5ROjUihNe3WypKGOz1YNwiTHiqh3aoGW7IqGYMacBAJZ+v
	 CkM3AHH+T9BSI+6nGuhWoxyg8v9sCQJsNbZJ83EwFDjUq4brxGHK+3HMdFPJrOtta0
	 v5kJCtreICNpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 540E540645;
	Thu,  3 Dec 2026 07:11:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EE18133E
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 07:11:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DFE7D40645
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 07:11:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gVbQu6Kk7v0a for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 07:11:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 164C04063E
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::9"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::9;
 helo=ph7pr06cu001.outbound.protection.outlook.com;
 envelope-from=pranav.sanwal@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=V5cf+m3J
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170100009.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::9])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 164C04063E
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 07:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w8VGaWp67y6CLo7ymKzEXwPn7LAYloSrouKIgWRwDe0=;
 b=V5cf+m3JN57IrkB6J01tDbYpVIxPIN4K5MOndmcmrgckLoBr7skxG5vevlM6VvXP2n49lZFscPMJrKcdIMAXWjgIh6Ww+YO98boSPTLgqTGlVayDBFURP3cMaeUQMT309yygRHd/Aqd/LT5HRYN8CfzWbtwBHZP1zNJxtRkI/iQ=
Received: from DS1PR04CA0024.namprd04.prod.outlook.com (2603:10b6:8:243::18)
 by LV9PR12MB9806.namprd12.prod.outlook.com (2603:10b6:408:2ea::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:11:38 +0000
Received: from DS2PEPF00007108.namprd05.prod.outlook.com
 (2603:10b6:8:243:cafe::87) by DS1PR04CA0024.outlook.office365.com
 (2603:10b6:8:243::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 07:11:37 +0000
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
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 07:11:37 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 01:11:30 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 01:11:29 -0600
Received: from xhdamitn41.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 01:11:28 -0600
From: Pranav Sanwal <pranav.sanwal@amd.com>
To: <u-boot@lists.u-boot-project.org>
CC: <git@amd.com>, <michal.simek@amd.com>
Subject: [UBOOT PATCH 1/2] arm64: versal: Map PCIe 0x6/0x7 regions for
 PCIE_DW_AMD
Date: Thu, 3 Dec 2026 12:41:19 +0530
Message-ID: <e8a7b7af990e01887506ab1beba75e810a40be03.1793351784.git.pranav.sanwal@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1793351784.git.pranav.sanwal@amd.com>
References: <cover.1793351784.git.pranav.sanwal@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007108:EE_|LV9PR12MB9806:EE_
X-MS-Office365-Filtering-Correlation-Id: 804b9d31-eac4-429e-6344-08df510cac1d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|18002099003|261009223027099003|22082099003|56012099006|261021121427099003|10067099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: IQFrqsdDBRQbe3SHbLly/KMl0BrlTVIhaO1QMlodlB8FT6dzgC3M97lW47Ir97qnLzom8W5Bqu2JW925LAMBsk3kDxz8DOKbzoqG4QxLZd3lOa1dN4J0hXzAoFbiV87uzAvqfZ0Yn6q8dh9UfBB1y9nsiCrudcA7qXolbJAGidI2tC9j6e7+3uiFwafjQDt7yZGDpJ9rheTlWSIoZLJTvx4kZOMABJjHwmBICDmutMzdDRO1G6pNwROs7fdK3OJlPkB0gXDpeiRGq7m5KKlglo//9dGMKOH4Vb3z09DlzzjeLb37RHJHYpmi0FIdRzn7+eg8ijOLlq1Qj+fQ2mnol73fOtJaal5BcO+GZ2ZFQEa3jSpKjx+aiQ63gA6D8OL/FmvHaFvr5L9E5B505hto4YA3IVWvNTqagpsF0ldKNn+yyLkRb3TU9BZG/HaJb6X/1r/JH8WVsY7bFeE1YC90Xnzlrm4XDqaOEk9uoOV1v5suMdq3BX2WkVKYzr7fehzvpH4FBCDDrIVGY5dv13rMf3eko2jJlGiJiAstbu8ZWu9hgcWoAJP5XLMGSOaDhk67dwJySq/CJGq+sa/aCbpHy3AybnwyqwVtnRvrjg7Nn+OLdsrZL5e/u9qZ9djds5vHN8T71PCaq4kk4ddN+f7lyiczSqSWE9rhaJPNiXu0et/T4cgzPirR/bUV5W9qzhfl9hFMbnjFjy/uxGMYD64+4A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(261009223027099003)(22082099003)(56012099006)(261021121427099003)(10067099003)(261021123027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ALdjznQCma6LWCO7ulF17v4s8Nj46Lsv5kLbl8juYoxSP7Jk3E4uhVxB3Jx1TwAILOOqw5MrQNCFOki+pAKyv1IF7YeIU5ddJNi6AVD9Z491J3vzEM9VpbNx7FtHDTauTjhLMc7V1M1qFXZmjeTfITC8Xe1t0VHO3QQMUqh2KKhM0Gz0+wl4Ikxcw75nLBEfqe48SN01VajJbkP8360mbKM8R55M//tqqjXegjBVvw0FwXVQZXf/cuIIJatDJ4a+YA0fjSFQ8sguwNJM9D+X7wJBaIXJHB7c4MOCWH3tHxG1v41BKOzXmFk8bPeMLiNE9EnDuY3oAUZ/Smh3/8zBKjsoNYPW4J+2KZ13RTMacoqntsvnGV2RZgQco/y6ielxrHMoNHkG38eBycWEzTddveGhJ9VeM6Ql/Gdbh+J+yOvEEdJnSp0cINgNkHJAlpJ7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:11:37.8179 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 804b9d31-eac4-429e-6344-08df510cac1d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007108.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9806
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 0x600000000 and 0x700000000 device regions in versal_mem_map[] are
only mapped when PCIE_AMD_CPM is enabled. Versal Premium Gen 2 uses
PCIE_DW_AMD, whose CPM6 controller has its DBI and config space in the
0x600000000 region. Enable these regions for PCIE_DW_AMD as well.

Signed-off-by: Pranav Sanwal <pranav.sanwal@amd.com>
---
 arch/arm/mach-versal/cpu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/mach-versal/cpu.c b/arch/arm/mach-versal/cpu.c
index 5edb0a736e5..9123c8e8168 100644
--- a/arch/arm/mach-versal/cpu.c
+++ b/arch/arm/mach-versal/cpu.c
@@ -22,7 +22,7 @@
 
 DECLARE_GLOBAL_DATA_PTR;
 
-#if CONFIG_IS_ENABLED(PCIE_AMD_CPM)
+#if CONFIG_IS_ENABLED(PCIE_AMD_CPM) || CONFIG_IS_ENABLED(PCIE_DW_AMD)
 #define VERSAL_MEM_MAP_USED	5
 #else
 #define VERSAL_MEM_MAP_USED	3
@@ -61,7 +61,7 @@ static struct mm_region versal_mem_map[VERSAL_MEM_MAP_MAX] = {
 		.attrs = PTE_BLOCK_MEMTYPE(MT_DEVICE_NGNRNE) |
 			 PTE_BLOCK_NON_SHARE |
 			 PTE_BLOCK_PXN | PTE_BLOCK_UXN
-#if CONFIG_IS_ENABLED(PCIE_AMD_CPM)
+#if CONFIG_IS_ENABLED(PCIE_AMD_CPM) || CONFIG_IS_ENABLED(PCIE_DW_AMD)
 	}, {
 		.virt = 0x600000000UL,
 		.phys = 0x600000000UL,
-- 
2.43.7

