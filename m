Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75C5606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j+UAJ4Nv;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AgGbYBnl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE53040B97;
	Thu, 10 Dec 2026 11:30:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yyIZa99k7A93; Thu, 10 Dec 2026 11:30:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0C52640B91
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902250;
	b=AXm1PLShAPSc3rMvwCQBQw3PGPk5MecL4R/0+PawgnSZAXpGTnWruFFJYliYu5LYS1Ji
	 SztT34eQUoaLcny3p0QHskA9m7de+Grte91+lid48UtzV04VU6i+rw8fM/myJ1qpT8dKA
	 UntrWv9KJUy2cuZMAOaxaJIkNceW28zoUoom/v423LuXfP/Pz91EWUuX+vdTAuWzU+edu
	 Xu10U6xKFdn7UO0AdL+ZGsaz2tqWwe2Fvh8kd9Ytr/dH12ZsbKbR4DsBwfVzvp+75qymf
	 s9kjFOxiM1DtcrguOY2cLQgmENER9Vis38RbTd1NRCTTtqS+TdgSGcoNo0OHDH2RMVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902250;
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
	bh=TAs/XJ5RG5zXZpOO6CtXEkPNbvfK7blaq6kdXNLzV2k=;
	b=QzacSzbnz3NtesJCsJu0zdeIr8SXH5cfv3I7XwziWOrsK64O8JKd9wbXQTtcCHgjEJ7X
	 ScdHBwlz8CqP4cAIDWtCy59HrkKHyagc+S4mdYCg/7SiQt67JDA1N7922jtuAB1C6Wpar
	 AZgwy877fph3i43T/g15/Phcr4Sf8ZiS3MgGHO615yf1wQjacy0v7lZQNVH44rHnJ+UM1
	 G6MeF1HeMrA7xCChOTSFGZnGhYAkVrKZEo/64ghkDa8bRxI+YcCK6IzH6Hg4dVEQRGMvt
	 LyxieJf8Pm3UtWE9p+4C87uOxjsEEzysnLTG1kDJJf0qgceTM5NPuDJ6ZTgi254RbeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AgGbYBnl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902250;
	bh=TAs/XJ5RG5zXZpOO6CtXEkPNbvfK7blaq6kdXNLzV2k=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j+UAJ4NveiXDtoaZjpBRlIaVgv1XIto4QJy4DymRhYeb3zc0a22tlIRF4bEAzlnxK
	 MHfFchUF9NQC+OyWMmYw5xx91n3xs4qGOFy5QqR5lPWfowmVwdyzp5EJtosbAmH3Ap
	 JOcFLafcKJ/QvNPB7D+twkiEzCYPZ2Vycb2LvA3CtN6tkR15xDV6cyz9JZs/0eMIu/
	 fz8ReY+N8Y042iU0bhOFl71WkFBcdIAaYD7Oy+2meLnlwYOBpZk4nDGBKFMCUBmgRk
	 a0F8AtkrIYbe43SQbfMMsd0xAqMEXh9K3Xey20N5GzdpdLhqy1VH1F6LEV1n0AkATM
	 ksNex1bFQyLYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0C52640B91;
	Thu, 10 Dec 2026 11:30:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 652CB372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:30:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5731640B97
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:30:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yozK2fvWOD6V for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:30:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5923040B91
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c005::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c005::5;
 helo=co1pr03cu002.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=AgGbYBnl
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c005::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5923040B91
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TAs/XJ5RG5zXZpOO6CtXEkPNbvfK7blaq6kdXNLzV2k=;
 b=AgGbYBnlaPe9Sk49IcPUueH8NDVDW/IlPislNy/flbfi/tSbxiLHZaiIKCFP24hLvz8til0Sm3GcnuTwI8Im306fb6S/ixz7Pq4N2JJqXtsyBzAvp68yG8OTMrmxPYTSBMbJgNwWZRWACnbSeDp459fQln0xEIo3voW1TD/vDVw=
Received: from BN9PR03CA0248.namprd03.prod.outlook.com (2603:10b6:408:ff::13)
 by MW3PR12MB4426.namprd12.prod.outlook.com (2603:10b6:303:58::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:30:41 +0000
Received: from BN7PEPF000000A8.namprd05.prod.outlook.com
 (2603:10b6:408:ff:cafe::1e) by BN9PR03CA0248.outlook.office365.com
 (2603:10b6:408:ff::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 11:30:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN7PEPF000000A8.mail.protection.outlook.com (10.167.245.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 11:30:40 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 05:30:40 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 05:30:39 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 05:30:37 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH 1/4] mtd: spi-nor: Read both flashes in dual-parallel mode
Date: Thu, 10 Dec 2026 16:59:42 +0530
Message-ID: <20261210113026.1288481-2-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210113026.1288481-1-padmarao.begari@amd.com>
References: <20261210113026.1288481-1-padmarao.begari@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A8:EE_|MW3PR12MB4426:EE_
X-MS-Office365-Filtering-Correlation-Id: 472c2dbf-7720-476a-9289-08df56b1052e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|82310400026|376014|23010399003|18002099003|22082099003|56012099006|261022075727099003|10067099003|261102123227099003|261021121427099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: Z8vn3Sn4OeCrsjrx0pieZeexHFTfZoEEi2RSZ/q10v3swPyhdKX78Du3p6R9z0wB3c4clT9eFnkjEhlkRZXK4SpVLW11D/jP5XlV/wrVAqf/x52Q0PukEvij/QcsoYAXaepxe9hgHbBPzI7XWC0kPiePjDUmP2Cd7ZLMJAwxyCzsxDLwI1isz0wUeuiUyCbvPbJDfqTkrsVs0FGXW3ozTBHASAOa7wv0EtBGg0rhLtuTrFafEO3n20lT2ExRbFfcPCsBTul+m5IBG70hDjXIhhXDsI/AWzEcV3IwLjmFplkLmNAe2SADEZalpbmkEkQOm0Fcux5xZ0aQfB1ybBDr8wtTJpVNxr50ABWCQIPwRvuNTdl6c/gmet38DoHysOCE4nXqNTJ8M0gfP7X4G2JeYTSHRe8EeJCX6EQWk/zxzN92FLw6ZF+2ejjtOrG4UMtuTtj3QBd3wPEDB5qNpwhB2g6XfKD87cL+KoXBrnYbN5CIZrL3jrjQpUkd6vvuloHqNeWJbT6n0Qxkj23x9NzHDj1iftx4M4HeR5jF4Ng+fF4db0LlJwjo9JsZi1/sz0e4OflOy3OxhwWSAATnMM9B3jWLB8HahU5CmZ8jWy8eWL4L1+8neOQZzTiBFmbxIZ4dubWnksp+7Aoe+AsmSbbIqnGSXYksVm+Y8SOw70nV1noDPT9ldEfF/ydmXnHY50frbFkQKOjruISrYfCesnT/hw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(56012099006)(261022075727099003)(10067099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KJ70tJnvj85AlR9/JPyWoKhr3uIDngSA0HhXS08v2E3ya5bCM77a8wV8pYrJ1dWOeP6nBxDvthqKs9/IsSqD38xJjuIqVizDwOZvJ1AvMgAXDX13N2wPZs/oiQR4dvrlDXzYMLcn/HsBU1XhNhPMSfi4MBaEag3mJ9+V/pPCOpGAMRvgqWXhl1qc9SmR2dL+94w4ewUM4nj4BgCPSP4xGvcSQTMnZT1L11B8esxn0VlVHN60LerZvyWYTi/9pjbd2t1zUlRoBfbXQjEEv27Nbe+3rl6S5QC1+3I4aufvsw9C2lkl2i5dEkXFf9SxQOeWvvpCxllu7mRU40jBBGkdN+7OpiZ7gVS7GY77vA1xfkmPz6VcMzVl42Gs0tyBaogOoQbHtmilNeVAvS/OnIkaLKbEMEzZqSskKZU+u3Ixf4tpJqAKwW7Vax4pD/KB3dx6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:30:40.5609 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 472c2dbf-7720-476a-9289-08df56b1052e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4426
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In dual-parallel mode the Read Any Register command is striped across
both flashes, so a single-byte read only captures the register value of
one flash.

Read 2 bytes (one per flash) and AND them together so a status bit only
reads as set when it is set on both flashes.

Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
---
 drivers/mtd/spi/spansion.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/mtd/spi/spansion.c b/drivers/mtd/spi/spansion.c
index 1dd38667062..fd0a7281f39 100644
--- a/drivers/mtd/spi/spansion.c
+++ b/drivers/mtd/spi/spansion.c
@@ -104,11 +104,22 @@ static int spansion_read_any_reg(struct spi_nor *nor, u32 addr, u8 dummy,
 	if (spi_nor_protocol_is_dtr(nor->reg_proto))
 		op.data.nbytes = 2;
 
+	/*
+	 * In dual-parallel mode the register read is striped across both
+	 * flashes, so a single-byte read would only capture the value of one
+	 * flash. Read 2 bytes (one per flash) and AND them together so a status
+	 * bit is only seen as set when it is set on both flashes.
+	 */
+	if (nor->flags & SNOR_F_HAS_PARALLEL)
+		op.data.nbytes = 2;
+
 	ret = spi_nor_read_write_reg(nor, &op, buf);
 	if (ret)
 		return ret;
 
 	*val = buf[0];
+	if (nor->flags & SNOR_F_HAS_PARALLEL)
+		*val &= buf[1];
 
 	return 0;
 }
-- 
2.34.1

