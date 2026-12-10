Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B200606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 07:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IacAS5Mi;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rv3YVrMP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F048340B34;
	Thu, 10 Dec 2026 07:58:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VdQV_wCe87Z5; Thu, 10 Dec 2026 07:58:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A89DE40AEB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796889510;
	b=IMOM483DHlKMRsKBxxzGYpVQPmn6j40UpxpWLjvx2UBoJ90UvqFLu+LQ5LLwz507X9wl
	 6FF1zurVPqwVs8Efe42diT4Y0Mqt+J9Ccl7nqBDj7evNrcBTnVsdeJBIZmWGiTHvP9tlp
	 Ua3ykSLTzsfjVyC/ETp/9MffIxQq/w8i8mpB/5y5+CHTxoOU0ODYDCtox6FRJRbMCNZ0p
	 /uxj0RPxk8RjlMOVhBkzzx03So8Sph8by3eLjT/mVO9qsPbVp1k0qArGNwf3M43vhbIda
	 JimlB7QcLG/zQbp5a/5YVppwmwJYGjrk084VvTQuWuGn4G7JPDVTOeK3L5xRH+brZCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796889510;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding:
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
	bh=Id2CEBaSCs7EdUGBIh/2m0XodMupbuqaHqo/zzn6GxA=;
	b=iNX8So9aQ99Wffij9tOZQB4oPNPwNY984uoveoIi4bvK5oQFsHDjEEdFTG3NxdLUox3+
	 KQNULoOh6ip0wuxPdqrni77jxMe2Vyqpptep9NETwqDZO6kXedMDDawBdF3qms5TvsVnr
	 ICeWDCsmubiSelrWeIkmHtdXmtAXEmo3Ux1kt/gDKNviqjaIlQIqeEQCIc4va44bOGnI+
	 TZWwiWDv6u19xgoSICjj045Xq2K3o83cqsYCszqE6oXXt9pyHcUzZQ43M1bj9qds3wkTG
	 5Qq7ipEsy3m/Qa1TJDTzFb8JF/0iEkDL8CZz6CvrGRDGZ9mnQxk7GZ1m0EmtDbovCdA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796889510;
	bh=Id2CEBaSCs7EdUGBIh/2m0XodMupbuqaHqo/zzn6GxA=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IacAS5MilhLoZzJlO0huuSEoJbQPFQBSb807WBTMQVW1OQcXrq+31F4yBsc/1i/Pi
	 aCrwVB2Xg2t7EqMRa12oXiwB/xDTckEFbUxiXojYPHvjGsMEtT2s4kVtHHtKqVk5Mx
	 exRc357Fx4YoZ7f5GxlcYu/r9+3sT7y4FpoCO/StBsoGi93ZZqkGOTQHHakjc8UHyp
	 Uj6rhRyXGHyCWBJuRx5Jj3XeSIaWn6lRYr25mHPxQJ6tkiBdndgxSLCawr3K+6AnHU
	 Sui8Kpyymi/FEvQ6CybmJ8//yBJ/PpcKzHXZ8+QhJMUqCRZUAplrHgOOyIdNcL8/9R
	 sXkkYXRMQqYgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A89DE40AEB;
	Thu, 10 Dec 2026 07:58:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CCF9317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:58:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7E4DB81F2C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TDhOfzvwKML2 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 07:58:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4C70581F2A
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c111::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c111::5;
 helo=dm1pr04cu001.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=rv3YVrMP
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c111::5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4C70581F2A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Id2CEBaSCs7EdUGBIh/2m0XodMupbuqaHqo/zzn6GxA=;
 b=rv3YVrMPdMPTiEbyEZPoxVVcAcaFaaAmiwK4L2uGbEht4Nx8I8bUjZFCDR5OWaLl4cR6UC/kEh20Uy3ZY9RSJy8+lOsJQcYkUO6Ou9Qh5GhMondfkxtS9/qzRfmCJ3pOiagn3IGZtF92IxuNvGm4COybxiB5fu9fxaaeFySmjTc=
Received: from BL0PR05CA0030.namprd05.prod.outlook.com (2603:10b6:208:91::40)
 by DM3PR12MB9288.namprd12.prod.outlook.com (2603:10b6:0:4a::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 07:58:20 +0000
Received: from MN7PEPF00000151.namprd04.prod.outlook.com
 (2603:10b6:208:91:cafe::8) by BL0PR05CA0030.outlook.office365.com
 (2603:10b6:208:91::40) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Thu, 10
 Dec 2026 07:58:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN7PEPF00000151.mail.protection.outlook.com (10.167.254.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 07:58:19 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 01:58:18 -0600
Received: from localhost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 01:58:18 -0600
From: Michal Simek <michal.simek@amd.com>
To: <u-boot@lists.u-boot-project.org>, <git@amd.com>
CC: Tom Rini <trini@konsulko.com>
Subject: [PATCH 2/3] arm64: zynqmp: zynqmp-sm-k26-revA: Update SOM clock setup
 for 1.5 GHz IOPLL
Date: Thu, 10 Dec 2026 08:57:50 +0100
Message-ID: <7ab1addec6dc2e40e7c7e677547e589aa66b1178.1796889466.git.michal.simek@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796889466.git.michal.simek@amd.com>
References: <cover.1796889466.git.michal.simek@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13207; i=michal.simek@amd.com;
 h=from:subject:message-id; bh=362ArFSF+nt1LBQ4hOHKpNfM0RbwNi3tMATrCMyH474=;
 b=owGbwMvMwCG2mv3fB7+vgl8ZT6slMWRLRU84WTZpa/Kt+btmzmjRbAu78lNcUzVoR6nl/eUVB
 T6Thb95dJSyMIhxMMiKKbJMZ9JxWPPt2lKx5ZH5MHNYmUCGMHBxCsBE8t8xMjxla268kpHx8lPS
 nexvXH6eTmn2P3N1Eiz5Ns9af/nJZCmG/+6pllsqfW76f+Ko/nJ769GFt41iiuRYWKfornx+nlU
 5jgMA
X-Developer-Key: i=michal.simek@amd.com; a=openpgp;
 fpr=67350C9BF5CCEE9B5364356A377C7F21FE3D1F91
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF00000151:EE_|DM3PR12MB9288:EE_
X-MS-Office365-Filtering-Correlation-Id: bc0880ea-e21e-4d51-5da7-08df56935b23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|1800799024|23010399003|82310400026|261028144727099003|10067099003|56012099006|261026140227099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: o8C9GQ0OMUi2IUJFbE8UyG86Ny1T3d3IVpbOM0bb2pX0LTsBAMHB1uIcvaQ7csUSEuYuGkbB355udYTYCvlRlEvD0R30YZ5fYW8ZPoYQcgTbSMl0g7YTubLdeqPnLXIezcrD4v1PPAFUlowqAtT2SyZlro/GFvp5lG3zhzlwOghfDVUDCegs23a2Y4n7RaEfG7tEBhX4yIHApta+/Vc6pntnCB8fA9u6lvx5S2YRsad5P0Uwq8JJfiGfv6f58KRaVvmwPZoqtSKdJkpczBoQou3x72p+XgS2O/xMxGpOpbO83BMIdschuFTYBanSQN7PKZPF4V7yNBoz4UbYBJm8yITDOML+SK2vLKVlF1Fl1JyUsJBz1l5dn450F+BXk+CR0uny6AttCNRI/umguLvgQd2QVCj0m8HeGDMTzYOEBzQAKxaRcDMiJwTiDuZhtfiSuBqfN8cDVq/U4ML9uG7OPb/WSEPjxow6nSzNrXfcmtH6DPhnpmB82KyPIobQCqmC1p2b5P4sy6IznXpYKsxtyY1iYArX14lmOmCnWZcy4nyt9Pd6upNMOjTGeAG+4K7TNJFyawsVyAtBReZdn2/mURzcPCPnUKB8vFwYtCbPUDDIeJHQufKanVx6t8rEquJNj/SUej58wJEkxYPy3fG3uINjecYoC46p+0VRumk6+8cYjcVwl2J1X6MW5jnBQn4jspoaseJeaep8wA5Fkcxf8A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(1800799024)(23010399003)(82310400026)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 34G+PxsUqHWXRU18AAwus27hVbrt3I/3DJtpvasultcC6001CwZaV6jMCujwDRaKGXQXHjGd4i2ZztPMb6MtoDrFrxpap6BpVaAFJRp+/rpLqc8/wtZLEvBZ7kQVLyB+QuPbaNXtmGs/u4ETCYM8HqLNb1cylO6UtTSwrKizc99q9WhG8glEhK3jr/piVCCRWI45zvIFosXXado55vmjqiAGdyB6fYf7JqDJc7FyJRbgzeJ3CGJqHT1ogC9hg6bwOV/JpEurTwHFVTdv3hzqayKHOG4tvPTWIj4aU/5aLC+qteS/1dZWO3HgOqDUVGkaHnCyYvzBNLT3ALG4lLY7xZjCXppO2pHamZXmad7MCjTVFzsnJFM+ve/XJPu0WEFgaXiKBUA8DiiScoBO9TjD0lmL5xGePF7E/LTSu5kFeuM4umXfnb2CEvbtrRYFw+1b
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:58:19.8686 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bc0880ea-e21e-4d51-5da7-08df56935b23
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN7PEPF00000151.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9288
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the clock setup in psu_init_gpl.c for the SOM. The IOPLL is
raised from 1.0 GHz to 1.5 GHz (PS_REF_CLK 33.333 MHz, FBDIV 60 -> 90)
and the dividers of the clocks sourced from it are recomputed so most
of them keep their frequency.

IOPLL: 999.990 MHz -> 1499.985 MHz

Clock                  Divisor0    Frequency (MHz)
QSPI_REF               8 -> 12     124.999 (unchanged)
UART1_REF             10 -> 15      99.999 (unchanged)
I2C1_REF              10 -> 15      99.999 (unchanged)
TIMESTAMP_REF         10 -> 15      99.999 (unchanged)
LPD_LSBUS             10 -> 15      99.999 (unchanged)
AMS_REF               20 -> 30      49.999 (unchanged)
IOU_SWITCH             4 -> 6      249.998 (unchanged)
DBG_LPD                4 -> 6      249.998 (unchanged)
LPD_SWITCH             2 -> 3      499.995 (unchanged)
IOPLL_TO_FPD           2 -> 3      499.995 (unchanged)
SPI1_REF               5 -> 8      199.998 -> 187.498
PCAP                   5 -> 8      199.998 -> 187.498

SPI1_REF and PCAP change because 1499.985 MHz cannot be divided to
200 MHz with an integer divider, divide by 8 is the closest below.

Signed-off-by: Michal Simek <michal.simek@amd.com>
---

Aligned with 2026.2 design
---
 .../zynqmp/zynqmp-sm-k26-revA/psu_init_gpl.c  | 129 ++++++++++++------
 1 file changed, 85 insertions(+), 44 deletions(-)

diff --git a/board/xilinx/zynqmp/zynqmp-sm-k26-revA/psu_init_gpl.c b/board/xilinx/zynqmp/zynqmp-sm-k26-revA/psu_init_gpl.c
index 09f0925b77b4..f710bc8c3504 100644
--- a/board/xilinx/zynqmp/zynqmp-sm-k26-revA/psu_init_gpl.c
+++ b/board/xilinx/zynqmp/zynqmp-sm-k26-revA/psu_init_gpl.c
@@ -17,14 +17,14 @@ static unsigned long psu_pll_init_data(void)
 	psu_mask_write(0xFF5E0030, 0x00000008U, 0x00000000U);
 	psu_mask_write(0xFF5E0048, 0x00003F00U, 0x00000200U);
 	psu_mask_write(0xFF5E0108, 0x013F3F07U, 0x01012300U);
-	psu_mask_write(0xFF5E0024, 0xFE7FEDEFU, 0x7E4E2C62U);
-	psu_mask_write(0xFF5E0020, 0x00717F00U, 0x00013C00U);
+	psu_mask_write(0xFF5E0024, 0xFE7FEDEFU, 0x7E4B0C82U);
+	psu_mask_write(0xFF5E0020, 0x00717F00U, 0x00015A00U);
 	psu_mask_write(0xFF5E0020, 0x00000008U, 0x00000008U);
 	psu_mask_write(0xFF5E0020, 0x00000001U, 0x00000001U);
 	psu_mask_write(0xFF5E0020, 0x00000001U, 0x00000000U);
 	mask_poll(0xFF5E0040, 0x00000001U);
 	psu_mask_write(0xFF5E0020, 0x00000008U, 0x00000000U);
-	psu_mask_write(0xFF5E0044, 0x00003F00U, 0x00000200U);
+	psu_mask_write(0xFF5E0044, 0x00003F00U, 0x00000300U);
 	psu_mask_write(0xFD1A0024, 0xFE7FEDEFU, 0x7E4B0C62U);
 	psu_mask_write(0xFD1A0020, 0x00717F00U, 0x00015000U);
 	psu_mask_write(0xFD1A0020, 0x00000008U, 0x00000008U);
@@ -56,22 +56,22 @@ static unsigned long psu_pll_init_data(void)
 
 static unsigned long psu_clock_init_data(void)
 {
-	psu_mask_write(0xFF5E0068, 0x013F3F07U, 0x01010800U);
-	psu_mask_write(0xFF5E0078, 0x013F3F07U, 0x01010A00U);
-	psu_mask_write(0xFF5E0124, 0x013F3F07U, 0x01010A00U);
-	psu_mask_write(0xFF5E0080, 0x013F3F07U, 0x01010500U);
+	psu_mask_write(0xFF5E0068, 0x013F3F07U, 0x01010C00U);
+	psu_mask_write(0xFF5E0078, 0x013F3F07U, 0x01010F00U);
+	psu_mask_write(0xFF5E0124, 0x013F3F07U, 0x01010F00U);
+	psu_mask_write(0xFF5E0080, 0x013F3F07U, 0x01010800U);
 	psu_mask_write(0xFF5E0090, 0x01003F07U, 0x01000200U);
-	psu_mask_write(0xFF5E009C, 0x01003F07U, 0x01000402U);
-	psu_mask_write(0xFF5E00A4, 0x01003F07U, 0x01000500U);
-	psu_mask_write(0xFF5E00A8, 0x01003F07U, 0x01000202U);
-	psu_mask_write(0xFF5E00AC, 0x01003F07U, 0x01000A02U);
-	psu_mask_write(0xFF5E00B0, 0x01003F07U, 0x01000402U);
-	psu_mask_write(0xFF5E0108, 0x013F3F07U, 0x01011402U);
+	psu_mask_write(0xFF5E009C, 0x01003F07U, 0x01000602U);
+	psu_mask_write(0xFF5E00A4, 0x01003F07U, 0x01000800U);
+	psu_mask_write(0xFF5E00A8, 0x01003F07U, 0x01000302U);
+	psu_mask_write(0xFF5E00AC, 0x01003F07U, 0x01000F02U);
+	psu_mask_write(0xFF5E00B0, 0x01003F07U, 0x01000602U);
+	psu_mask_write(0xFF5E0108, 0x013F3F07U, 0x01011E02U);
 	psu_mask_write(0xFF5E0104, 0x00000007U, 0x00000000U);
-	psu_mask_write(0xFF5E0128, 0x01003F07U, 0x01000A00U);
+	psu_mask_write(0xFF5E0128, 0x01003F07U, 0x01000F00U);
+	psu_mask_write(0xFD1A0070, 0x013F3F07U, 0x01010500U);
 	psu_mask_write(0xFD1A0060, 0x03003F07U, 0x03000100U);
 	psu_mask_write(0xFD1A0068, 0x01003F07U, 0x01000200U);
-	psu_mask_write(0xFD1A0070, 0x013F3F07U, 0x01010500U);
 	psu_mask_write(0xFD1A0080, 0x00003F07U, 0x00000200U);
 	psu_mask_write(0xFD1A0084, 0x07003F07U, 0x07000100U);
 	psu_mask_write(0xFD1A00B8, 0x01003F07U, 0x01000203U);
@@ -215,7 +215,7 @@ static unsigned long psu_ddr_init_data(void)
 	psu_mask_write(0xFD080068, 0xFFFFFFFFU, 0x01100000U);
 	psu_mask_write(0xFD080090, 0xFFFFFFFFU, 0x02A04161U);
 	psu_mask_write(0xFD0800C0, 0xFFFFFFFFU, 0x00000000U);
-	psu_mask_write(0xFD0800C4, 0xFFFFFFFFU, 0x000000E4U);
+	psu_mask_write(0xFD0800C4, 0xFFFFFFFFU, 0x000000E5U);
 	psu_mask_write(0xFD080100, 0xFFFFFFFFU, 0x0800040CU);
 	psu_mask_write(0xFD080110, 0xFFFFFFFFU, 0x07241008U);
 	psu_mask_write(0xFD080114, 0xFFFFFFFFU, 0x28200008U);
@@ -267,13 +267,13 @@ static unsigned long psu_ddr_init_data(void)
 	psu_mask_write(0xFD080700, 0xFFFFFFFFU, 0x40800604U);
 	psu_mask_write(0xFD080704, 0xFFFFFFFFU, 0x00007FFFU);
 	psu_mask_write(0xFD08070C, 0xFFFFFFFFU, 0x3F000008U);
-	psu_mask_write(0xFD080710, 0xFFFFFFFFU, 0x0E00B03CU);
+	psu_mask_write(0xFD080710, 0xFFFFFFFFU, 0x0E00B004U);
 	psu_mask_write(0xFD080714, 0xFFFFFFFFU, 0x09094F4FU);
 	psu_mask_write(0xFD080718, 0xFFFFFFFFU, 0x09092B2BU);
 	psu_mask_write(0xFD080800, 0xFFFFFFFFU, 0x40800604U);
 	psu_mask_write(0xFD080804, 0xFFFFFFFFU, 0x00007FFFU);
 	psu_mask_write(0xFD08080C, 0xFFFFFFFFU, 0x3F000008U);
-	psu_mask_write(0xFD080810, 0xFFFFFFFFU, 0x0E00B03CU);
+	psu_mask_write(0xFD080810, 0xFFFFFFFFU, 0x0E00B004U);
 	psu_mask_write(0xFD080814, 0xFFFFFFFFU, 0x09094F4FU);
 	psu_mask_write(0xFD080818, 0xFFFFFFFFU, 0x09092B2BU);
 	psu_mask_write(0xFD080900, 0xFFFFFFFFU, 0x40800604U);
@@ -402,31 +402,60 @@ static unsigned long psu_mio_init_data(void)
 	psu_mask_write(0xFF180060, 0x000000FEU, 0x00000040U);
 	psu_mask_write(0xFF180064, 0x000000FEU, 0x00000040U);
 	psu_mask_write(0xFF180068, 0x000000FEU, 0x00000008U);
-	psu_mask_write(0xFF18006C, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF180070, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF180074, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF180078, 0x000000FEU, 0x00000000U);
+	psu_mask_write(0xFF18006C, 0x000000FEU, 0x00000018U);
+	psu_mask_write(0xFF180070, 0x000000FEU, 0x00000018U);
+	psu_mask_write(0xFF180074, 0x000000FEU, 0x00000018U);
+	psu_mask_write(0xFF180078, 0x000000FEU, 0x00000018U);
 	psu_mask_write(0xFF18007C, 0x000000FEU, 0x00000008U);
-	psu_mask_write(0xFF180080, 0x000000FEU, 0x00000008U);
-	psu_mask_write(0xFF180084, 0x000000FEU, 0x00000008U);
+	psu_mask_write(0xFF180080, 0x000000FEU, 0x00000000U);
+	psu_mask_write(0xFF180084, 0x000000FEU, 0x00000000U);
+	psu_mask_write(0xFF180088, 0x000000FEU, 0x00000000U);
+	psu_mask_write(0xFF18008C, 0x000000FEU, 0x00000008U);
 	psu_mask_write(0xFF180090, 0x000000FEU, 0x000000C0U);
 	psu_mask_write(0xFF180094, 0x000000FEU, 0x000000C0U);
 	psu_mask_write(0xFF180098, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF18009C, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF1800A0, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF1800A4, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF1800A8, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF1800AC, 0x000000FEU, 0x00000000U);
+	psu_mask_write(0xFF18009C, 0x000000FEU, 0x00000010U);
+	psu_mask_write(0xFF1800A0, 0x000000FEU, 0x00000010U);
+	psu_mask_write(0xFF1800A4, 0x000000FEU, 0x00000010U);
+	psu_mask_write(0xFF1800A8, 0x000000FEU, 0x00000010U);
+	psu_mask_write(0xFF1800AC, 0x000000FEU, 0x00000010U);
 	psu_mask_write(0xFF1800B0, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF1800B4, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF1800B8, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF1800BC, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF1800C0, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF1800C4, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF1800C8, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF1800CC, 0x000000FEU, 0x00000000U);
-	psu_mask_write(0xFF180204, 0xFFFFFFFFU, 0x84000000U);
-	psu_mask_write(0xFF180208, 0x000FFFFFU, 0x00000020U);
+	psu_mask_write(0xFF1800B4, 0x000000FEU, 0x00000010U);
+	psu_mask_write(0xFF1800B8, 0x000000FEU, 0x00000010U);
+	psu_mask_write(0xFF1800BC, 0x000000FEU, 0x00000010U);
+	psu_mask_write(0xFF1800C0, 0x000000FEU, 0x00000010U);
+	psu_mask_write(0xFF1800C4, 0x000000FEU, 0x00000010U);
+	psu_mask_write(0xFF1800C8, 0x000000FEU, 0x00000010U);
+	psu_mask_write(0xFF1800CC, 0x000000FEU, 0x00000010U);
+	psu_mask_write(0xFF1800D0, 0x000000FEU, 0x00000004U);
+	psu_mask_write(0xFF1800D4, 0x000000FEU, 0x00000004U);
+	psu_mask_write(0xFF1800D8, 0x000000FEU, 0x00000004U);
+	psu_mask_write(0xFF1800DC, 0x000000FEU, 0x00000004U);
+	psu_mask_write(0xFF1800E0, 0x000000FEU, 0x00000004U);
+	psu_mask_write(0xFF1800E4, 0x000000FEU, 0x00000004U);
+	psu_mask_write(0xFF1800E8, 0x000000FEU, 0x00000004U);
+	psu_mask_write(0xFF1800EC, 0x000000FEU, 0x00000004U);
+	psu_mask_write(0xFF1800F0, 0x000000FEU, 0x00000004U);
+	psu_mask_write(0xFF1800F4, 0x000000FEU, 0x00000004U);
+	psu_mask_write(0xFF1800F8, 0x000000FEU, 0x00000004U);
+	psu_mask_write(0xFF1800FC, 0x000000FEU, 0x00000004U);
+	psu_mask_write(0xFF180100, 0x000000FEU, 0x00000002U);
+	psu_mask_write(0xFF180104, 0x000000FEU, 0x00000002U);
+	psu_mask_write(0xFF180108, 0x000000FEU, 0x00000002U);
+	psu_mask_write(0xFF18010C, 0x000000FEU, 0x00000002U);
+	psu_mask_write(0xFF180110, 0x000000FEU, 0x00000002U);
+	psu_mask_write(0xFF180114, 0x000000FEU, 0x00000002U);
+	psu_mask_write(0xFF180118, 0x000000FEU, 0x00000002U);
+	psu_mask_write(0xFF18011C, 0x000000FEU, 0x00000002U);
+	psu_mask_write(0xFF180120, 0x000000FEU, 0x00000002U);
+	psu_mask_write(0xFF180124, 0x000000FEU, 0x00000002U);
+	psu_mask_write(0xFF180128, 0x000000FEU, 0x00000002U);
+	psu_mask_write(0xFF18012C, 0x000000FEU, 0x00000002U);
+	psu_mask_write(0xFF180130, 0x000000FEU, 0x000000C0U);
+	psu_mask_write(0xFF180134, 0x000000FEU, 0x000000C0U);
+	psu_mask_write(0xFF180204, 0xFFFFFFFFU, 0xD4000000U);
+	psu_mask_write(0xFF180208, 0xFFFFFFFFU, 0x00B02020U);
+	psu_mask_write(0xFF18020C, 0x00003FFFU, 0x00000FC0U);
 	psu_mask_write(0xFF180138, 0x03FFFFFFU, 0x00000000U);
 	psu_mask_write(0xFF18013C, 0x03FFFFFFU, 0x03FFFFFFU);
 	psu_mask_write(0xFF180140, 0x03FFFFFFU, 0x00000000U);
@@ -442,8 +471,8 @@ static unsigned long psu_mio_init_data(void)
 	psu_mask_write(0xFF180170, 0x03FFFFFFU, 0x00FC000BU);
 	psu_mask_write(0xFF180174, 0x03FFFFFFU, 0x03FFFFFFU);
 	psu_mask_write(0xFF180178, 0x03FFFFFFU, 0x00000000U);
-	psu_mask_write(0xFF18017C, 0x03FFFFFFU, 0x03FFFFFFU);
-	psu_mask_write(0xFF180180, 0x03FFFFFFU, 0x03FFFFFFU);
+	psu_mask_write(0xFF18017C, 0x0357FFFFU, 0x0357FFFFU);
+	psu_mask_write(0xFF180180, 0x03FFFFFFU, 0x0357FFFFU);
 	psu_mask_write(0xFF180184, 0x03FFFFFFU, 0x0303FFF4U);
 	psu_mask_write(0xFF180200, 0x0000000FU, 0x00000000U);
 
@@ -463,17 +492,21 @@ static unsigned long psu_peripherals_init_data(void)
 	psu_mask_write(0xFD1A0100, 0x0001807CU, 0x00000000U);
 	psu_mask_write(0xFF5E0238, 0x001A0000U, 0x00000000U);
 	psu_mask_write(0xFF5E023C, 0x0093C018U, 0x00000000U);
+	psu_mask_write(0xFF5E0230, 0x00000008U, 0x00000000U);
 	psu_mask_write(0xFF5E0238, 0x00000001U, 0x00000000U);
 	psu_mask_write(0xFF180390, 0x00000004U, 0x00000004U);
+	psu_mask_write(0xFF5E023C, 0x00000400U, 0x00000000U);
+	psu_mask_write(0xFF5E0238, 0x00000040U, 0x00000000U);
+	psu_mask_write(0xFF180310, 0x00008000U, 0x00000000U);
+	psu_mask_write(0xFF180320, 0x33840000U, 0x02840000U);
+	psu_mask_write(0xFF18031C, 0x7FFE0000U, 0x64500000U);
+	psu_mask_write(0xFF180358, 0x00000008U, 0x00000008U);
+	psu_mask_write(0xFF180324, 0x03C00000U, 0x00000000U);
 	psu_mask_write(0xFF5E0238, 0x00000400U, 0x00000000U);
 	psu_mask_write(0xFF5E0238, 0x00008000U, 0x00000000U);
 	psu_mask_write(0xFF5E0238, 0x00000010U, 0x00000000U);
 	psu_mask_write(0xFF5E0238, 0x00007800U, 0x00000000U);
 	psu_mask_write(0xFF5E0238, 0x00000004U, 0x00000000U);
-	psu_mask_write(0xFF010034, 0x000000FFU, 0x00000006U);
-	psu_mask_write(0xFF010018, 0x0000FFFFU, 0x0000007CU);
-	psu_mask_write(0xFF010000, 0x000001FFU, 0x00000017U);
-	psu_mask_write(0xFF010004, 0x000003FFU, 0x00000020U);
 	psu_mask_write(0xFF5E0238, 0x00040000U, 0x00000000U);
 	psu_mask_write(0xFF4B0024, 0x000000FFU, 0x000000FFU);
 	psu_mask_write(0xFFCA5000, 0x00001FFFU, 0x00000000U);
@@ -481,6 +514,14 @@ static unsigned long psu_peripherals_init_data(void)
 	psu_mask_write(0xFFA60040, 0x80000000U, 0x80000000U);
 	psu_mask_write(0xFF260020, 0xFFFFFFFFU, 0x05F5DD18U);
 	psu_mask_write(0xFF260000, 0x00000001U, 0x00000001U);
+	psu_mask_write(0xFF5E0250, 0x00000F0FU, 0x00000202U);
+
+	mask_delay(1);
+	psu_mask_write(0xFF5E0250, 0x00000F0FU, 0x00000002U);
+
+	mask_delay(5);
+	psu_mask_write(0xFF5E0250, 0x00000F0FU, 0x00000202U);
+
 	return 1;
 }
 
-- 
2.43.0

