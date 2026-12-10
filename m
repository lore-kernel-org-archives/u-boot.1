Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A879F606A327
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=r8GSa4uX;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=isZNl5Wa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8411481FCD;
	Thu, 10 Dec 2026 11:31:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0AXrCyvTvv0V; Thu, 10 Dec 2026 11:31:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A97DF81FBD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902261;
	b=ke6DiesdSMtqptf3Mt7Jvki6DPwf/xmAgwyU3bCm4Rvwb6cW6v83iH4LCuI93rFGsjEx
	 DDf+oDRzTcQP8cE3arvBha6hhOQfAc73S1bKfWiqICSXIZO20eTPTatQqRte3SgQYMuWN
	 sW0j+NPaIepx/lHiXaCVrQwjVlirQE3yyOY1zJ3lsQHCYymj5+GPiOfbKxEiK6y9rd07h
	 mRYnFzuX2H1xbv84hZIL3Uk69aM8V1IC/urflS7HP/iEtoRzcUVv+mRlq4orz6x+R80JY
	 cQWcjZ+M7+VeNtAkusiunVxdfS7HHVtM/1/WsR6aNKX6CCiSBhefb8fABr3WnPY1dGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902261;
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
	bh=iavgMPj3CNneB3voaHvXloTrQlk7KnjDjrx3/fdeJM0=;
	b=MsX14BjG2jIxg2HKyTKv9f7plRZ/AXL2MSC9F0zIJeasoWKs64k9xTUWbQzKyDdHcTsl
	 bzrcbHKx/eYrgx2i56Vd9D7TTWQpkxpQMwW4WDZcs1UykDPPsnjilHEg6hs46+pugXcl9
	 aRBFonW4XOB+zuKY+Iledgf1NtuiO3NcxoOciYq0XvFANfP53MKLF8iQB6fr8vUB/+iZq
	 Tey7T+Ut5KaBG9eFTw9hsulRI+cRiXtf4PA5OvSti37dM5XKrDCGwSZat+RS+WAyd1vgM
	 ghc/bKf0tgZWHDICrWhblyXrnhllOtFuZ+9ZivtvQad1coGCMOSWuhusUvH0PrtxmhA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902261;
	bh=iavgMPj3CNneB3voaHvXloTrQlk7KnjDjrx3/fdeJM0=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r8GSa4uX5ax8WAD/xt/CBMbkZk/shkAAx9Bw5qZ6OAQfvqDMJKK9OnbfS3Pqsi0kJ
	 d+ShGyVTr8SMGPjdIaBHg1zsyk5y4xgeuhF3OPchHEwNRAmdwP2/mP3yBxXmG0qWcw
	 v1lX55Bm/TAnh/TLs+2YK8fwXTD3T6yQxyk7xiQJacwp7j5tII7OdrBd77YqymJ6cQ
	 PqSgonPPyciPkDtQQIZK+91Izjy/mIHcvb34cubJ10q1qqxxutGE3+WQWW7dKCSXOX
	 WGB4/YrZziCoKZ0wZ1re5czTH9bZ3a1CORLJ8Is6hZ4H4rqw1vbKFbbpgJiJHvCNXi
	 x4p/3BctmPVjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A97DF81FBD;
	Thu, 10 Dec 2026 11:31:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 686C2372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:30:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4E58F40C11
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:30:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DQ4Y7jXHcY0j for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:30:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B48C40C0F
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c105::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c105::7;
 helo=ch4pr04cu002.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=isZNl5Wa
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c105::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8B48C40C0F
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iavgMPj3CNneB3voaHvXloTrQlk7KnjDjrx3/fdeJM0=;
 b=isZNl5WaoFoEFLqc/+MYiBQQvj5XjDHBNCZ5SiE1/oay8kVl7hK4we32TzwnFP59szIJ3+psh2pfVSMmgdsHSWKCVYdCJ++EELGSfwdqOudi2+/Fd1c6MLotY8YixF93Dk6zmF5WaWN/7xXigKcYIGNVLlpU7lzv/+JGWv5Hcfo=
Received: from DS1PR02CA0016.namprd02.prod.outlook.com (2603:10b6:8:44a::15)
 by SJ1PR12MB6218.namprd12.prod.outlook.com (2603:10b6:a03:457::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:30:48 +0000
Received: from DS2PEPF0000710B.namprd05.prod.outlook.com
 (2603:10b6:8:44a:cafe::32) by DS1PR02CA0016.outlook.office365.com
 (2603:10b6:8:44a::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 11:30:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF0000710B.mail.protection.outlook.com (10.167.23.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 11:30:47 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 05:30:44 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 05:30:44 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 05:30:42 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH 2/4] mtd: spi-nor: Correct S25/S28 die size in parallel mode
Date: Thu, 10 Dec 2026 16:59:43 +0530
Message-ID: <20261210113026.1288481-3-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210113026.1288481-1-padmarao.begari@amd.com>
References: <20261210113026.1288481-1-padmarao.begari@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710B:EE_|SJ1PR12MB6218:EE_
X-MS-Office365-Filtering-Correlation-Id: 817c4765-9add-476a-4f9a-08df56b10917
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|261009223027099003|18002099003|22082099003|261021123027099003|56012099006|261102123227099003|10067099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: KtyrF5c/mipap2zX1OSRXApzppRWnqDUhVOEDHZhWpPbAz/kegZZzgRiez2FxOqBbdg5kdJ01LgetVeAqRLiImkZoN2zFRWWEWdUsIcI4Z+CEARZ+ZU9rdDWz7in6SSjuubLDn+xFyypR4FSu2SEdhWO7xEB3Pv9e6q2TRB7XJ38PBJOhbropsqrsyizLJ0rcnRZLH9axpdcIX6bF15aPyxOg16f4hIQg6mAALJex5Nzni1yY6wjWqeaOIhgOjV2uadA9sMUi3mGv1CAFX9ljwGpovNYdUN3S2hYMSP5itTVDiuKLl9R+P7CfaxjIbxd6l1L0TX1O1iUiV/ncNsTyc5cuOtcZCvIVfpPKRZsKNcaHsgOyjTQffh7vwZoeZCFC83gqcU0lq2ERHWVEYKFLSKMfUZIlKKlizt4UOPc9+Kd7o/AGGET2i1OWffy5hCYGY5EoQV3Dj5+CZ0AVhPyd8OgakV9snCzHPYSEyXGT5KAVPdUdaWDCxbch2kIDIQPLyN3REr03cDrm3gf9dD46FXoIyWHITk0aoaIJv1/lM4ty5yBKap1Q/ut8ZzuYMk9FWvokeG0uKgfX3X0q8bpkinGNdhPAceK+d9E6YD01b6MCLsR1z8X/0Kl5/0dQhYudDzBfO8q30Hyp0Z+t0oAXD7kZtDgZbtPgyqkLW3UVonphWqcgEcWAIBnp8jCkQQEAQq0eJJFCSntbRMSdBvELg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(261021123027099003)(56012099006)(261102123227099003)(10067099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: rc23X5MlzjH58NVmQtoFs0DvP2nkDDRm3MX11seyITfvVIvyauBsUfTc/OJh/tUrY0KskKlIWya495yQXxIPQ7HJCOcyMP4lXO1gCKqWA4yKND4TEewT/q4pAGVT3lNW1g74iXyiYXZw/JFf+SyqN2n8iDEZ897jmOVJNSQ9blCf1ETGwUGWloSjaLriJOrxZncZY16yymMiTnYQT547FBaTc6rZxmJ/OJVUE8+P9bBR5tHNnhQyNmB685yTBY0BEZQTOSOZ3gZBKW+dUeDT7ye5MMP+NAGl26SoxCZeEs6J8HCg3zQVagwkAyVAArCqdnOs47x0aJGLMDUtHt1uId4ZpYw38DVX61Ml+eVyV3PL5N0HBu3MR+wx+6kMXg42og/n1X7mXFDUC2+bfhqzdMRoQ1xruBafttNiczt23jN1ggyYSY2XGZ/aAUvKmEDK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:30:47.0818 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 817c4765-9add-476a-4f9a-08df56b10917
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6218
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

s25_s28_mdp_ready(), s25_quad_enable() and s25_s28_setup() iterate over
the dies of a multi-die package in SZ_128M steps using nor->mtd.size.

In dual-parallel mode nor->mtd.size is the combined size of both
flashes, so these loops would run past the end of a single die and the
multi-die ready() hook would be installed based on the combined size.

Compute a per-die size (nor->mtd.size / 2 in parallel mode) and use it
for the die iteration and the multi-die threshold check, so each die is
walked correctly in dual-parallel mode.

Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
---
 drivers/mtd/spi/spansion.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/spi/spansion.c b/drivers/mtd/spi/spansion.c
index fd0a7281f39..8dbf91b9d27 100644
--- a/drivers/mtd/spi/spansion.c
+++ b/drivers/mtd/spi/spansion.c
@@ -369,10 +369,14 @@ static struct spi_nor_fixups s25fs_s_fixups = {
 
 static int s25_s28_mdp_ready(struct spi_nor *nor)
 {
+	u32 die_size = nor->mtd.size;
 	u32 addr;
 	int ret;
 
-	for (addr = 0; addr < nor->mtd.size; addr += SZ_128M) {
+	if (nor->flags & SNOR_F_HAS_PARALLEL)
+		die_size /= 2;
+
+	for (addr = 0; addr < die_size; addr += SZ_128M) {
 		ret = spansion_sr_ready(nor, addr, nor->rdsr_dummy);
 		if (ret < 0)
 			return ret;
@@ -385,10 +389,14 @@ static int s25_s28_mdp_ready(struct spi_nor *nor)
 
 static int s25_quad_enable(struct spi_nor *nor)
 {
+	u32 die_size = nor->mtd.size;
 	u32 addr;
 	int ret;
 
-	for (addr = 0; addr < nor->mtd.size; addr += SZ_128M) {
+	if (nor->flags & SNOR_F_HAS_PARALLEL)
+		die_size /= 2;
+
+	for (addr = 0; addr < die_size; addr += SZ_128M) {
 		ret = spansion_quad_enable_volatile(nor, addr, 0);
 		if (ret)
 			return ret;
@@ -407,9 +415,13 @@ static int s25_s28_erase_non_uniform(struct spi_nor *nor, loff_t addr)
 static int s25_s28_setup(struct spi_nor *nor, const struct flash_info *info,
 			 const struct spi_nor_flash_parameter *params)
 {
+	u32 die_size = nor->mtd.size;
 	int ret;
 	u8 cr;
 
+	if (nor->flags & SNOR_F_HAS_PARALLEL)
+		die_size /= 2;
+
 #if CONFIG_IS_ENABLED(SPI_FLASH_BAR)
 	return -ENOTSUPP; /* Bank Address Register is not supported */
 #endif
@@ -444,7 +456,7 @@ static int s25_s28_setup(struct spi_nor *nor, const struct flash_info *info,
 	 * For the multi-die package parts, the ready() hook is needed to check
 	 * all dies' status via read any register.
 	 */
-	if (nor->mtd.size > SZ_128M)
+	if (die_size > SZ_128M)
 		nor->ready = s25_s28_mdp_ready;
 
 	return spi_nor_default_setup(nor, info, params);
-- 
2.34.1

