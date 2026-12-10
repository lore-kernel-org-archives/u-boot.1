Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D1F606A6A0
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Sk0+HVeL;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=n97JbKxx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 13E2D40B0E;
	Thu, 10 Dec 2026 10:04:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yJIbgFsEXrOl; Thu, 10 Dec 2026 10:04:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6660F40BB6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796897054;
	b=pyenCyKjcXUeD7TzBLJN2UsHplaU2NaK4wmr3vd4/Qow0ZlrjEeNBcSg4YTheom65RHe
	 Lb7AmPMc1gQ+HcBcB4oth589EU6TfuD1vZcJsWJRQcAjB3RGnhpO/Et4HmrPNTpJoWkpE
	 OnEYbHQq6KsQBd88II9Vfi0b/pynTZ++BkL2aGIInVphbLtUdBQTQtKfDBHm5OLwf00OJ
	 agY5X06Mv2fM2Cw076rOSyM05AIE3FOv8c6c+OGjhLHXwmO02Sfxqy5RYoWdHDGqh5unu
	 tGfyavnILepCdXLV7wuBdkv9bDaj/qNNFLuDeiZgVyXE1u80qlnqnrYovHfvBCqerrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796897054;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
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
	bh=oFDW070/e9iFdeNSxzhq4EsyWcv2QPLdpCTXegadyFs=;
	b=fsoRZqf5yaVmMPPyeBMl9lX8CtSn6mvlwXiwOj9IHpLJ0jGMF7jukmIIX3wS9lZjJPa0
	 ct2txxsHFV6VIKKatd2mdAJeUx7ms6zwG2KxsD0OZmAZMPwJY1l8PIch0mu6zlC33WXxr
	 2eHw6+IzBr07CLTDlpnw2Z8IVZO2b/mxspBGbwFR/9gcJA0RaVkKVCeKmysST0LHiAfpl
	 2gyKeB7Ux1N2NwNpeRd0cuDt/awWkI95NVyckAKgbSXTCORFkNPu1W6YGTAEzwEXPwh+Q
	 rWOMFdOBX1EsA/I9ijr3bxqni8HncujAu2j2Gc5z18O1lzOoXN0uJ84CZAlzSwCeAcw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=n97JbKxx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796897054;
	bh=oFDW070/e9iFdeNSxzhq4EsyWcv2QPLdpCTXegadyFs=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Sk0+HVeL9YF5c2ZmOaEKGgCBVacS7Wi0TCV0T8SFGp7Dpb9+sYAyr7Ism5tWNRoP6
	 m4Bqg03vZzCdmEwFzW9F1CztOVlLTFP4NXbShpLcJZcGOvFdTwGTWpaUKDijyhj2jT
	 04p0Y2F1CIedrhsvUeLS3X+8ZTnX3PmRtEvPT6R0dij1g8jYxl/i2S1EIADCAtXt2l
	 Bp8cYb5NTP/Lk3Nl0nTxU/I/YGoBSyZfKl4HGrREuy9ULOyQjRDKg8xkXXgwgQ+AUe
	 IMMG29IjI5d4ohc28b0E3T5isVNYZmOvEfIEsUn12jNjupooSLa6/okQZ5CiA8so42
	 dcGt1GAUlHrZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6660F40BB6;
	Thu, 10 Dec 2026 10:04:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A8491426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:04:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8E34E40BB6
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:04:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mzUUajzlnViV for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:04:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C074440B0E
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c001::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c001::5;
 helo=byapr05cu005.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=n97JbKxx
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c001::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C074440B0E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oFDW070/e9iFdeNSxzhq4EsyWcv2QPLdpCTXegadyFs=;
 b=n97JbKxxX64G/rpsMMb/sboFJjWFIel5GxcfCHoH4lo24K8N5jej4hvEove0afykxUYCnQSBHkRv2//nFA96mNMZRmAj/t39pCyQaUsd9DlBq8ZP4aoj3z8NZxKNTPUwePO64zHsO8wjPxZl+ebdBb30EHP1pUidWWRKy3t18wo=
Received: from CH2PR04CA0024.namprd04.prod.outlook.com (2603:10b6:610:52::34)
 by SA9PR12MB407125.namprd12.prod.outlook.com (2603:10b6:806:a6::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 10:04:07 +0000
Received: from CH1PEPF0005BD61.namprd02.prod.outlook.com
 (2603:10b6:610:52:cafe::18) by CH2PR04CA0024.outlook.office365.com
 (2603:10b6:610:52::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 10:04:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH1PEPF0005BD61.mail.protection.outlook.com (10.167.244.250) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 10:04:07 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:04:03 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:04:01 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Venkatesh Yadav Abbarapu
 <venkatesh.abbarapu@amd.com>, Tejas Bhumkar <tejas.arvind.bhumkar@amd.com>,
 Vignesh R <vigneshr@ti.com>, Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tom Rini <trini@konsulko.com>
Subject: [PATCH v2 5/5] mtd: spi-nor: Disable chip erase for n25q512ax3 flash
Date: Thu, 10 Dec 2026 15:32:31 +0530
Message-ID: <20261210100300.974419-6-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210100300.974419-1-padmarao.begari@amd.com>
References: <20261210100300.974419-1-padmarao.begari@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD61:EE_|SA9PR12MB407125:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c40f514-9b13-4c64-c955-08df56a4ed9b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|18002099003|22082099003|56012099006|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: g32vVH23tXacdofgBYYurWUNMPVc07Hm4SPDmt31/bloK+p9pRbeKpCx8y688hhVrzijBMnbMcR688gJ+n+5bltacdiZDMcwBVS/82kwFSO6gVYM82dsWnwy/RhFuYKOLaL5Kq70d6yw6ESBN900G3SECTLAcrDLFks9+HpCNqQsvrQyOCMmcny9gWyY9xQbqvmkncGsjsKuf9tHIxm8XQmK7PNZzXlJ+I35Wg4aYIKyprFX11VaUOlUSfVk5k5KtbQkLywu2SJ0BVsmjIQPT/X3BW/tNe44YdYu8x3TXnwQLHj0q4MVKpiJEr3urx5BV3bbPjlahvderI3p5H4iekV4YuFn8QNE8fFlkYRGlPhu0buOrXSRrIYu8Jc2baBMUMaaWRyeVFHPc62klui0ad1cBc/lfGUPQlwP2DBqHpgD+pZf4WcD+Io5h/9PXAoNE/IfRDfnQ7V0I9R3vaP3k6j9DifVb3NWz+mpY/Ro34ZtFlkpkLZfVQQDUOR8p4QmRehhGqTeXx7ChFl77sgGW3+UbSweXajTD55nG1RWY3x4VkpmXYWO6scxyCUpqlvKQFhgpW2P1OHksps2PQ4k7XwySgxWrM1r5HPi7obUZ7cv9Ob162bqdY02qpBnKpVWPVXENbd5f75ckQJZfZikkLWHbfc/R7lH1nxI0c3DDlS1CAefAVnL4G+VgKABoHzPocmrZxpgU6ly6MGlURK5FQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iY1deJlgXXtzu8fsPhNniZxyUm46LkJ8haDz5ARBtPhhNYPOD/IhN2dfRgVtPeCneFuDxi8C7VRAn3/fGIloFF1ToOs4Gt9pSYyRcxSKd5cpD2asMwGPwDfpYJfsFWfRNjb4dvYtENHjrMq6VDgPwmQ4kq8MLlZ3gNuib8MAy6Bl0wUTIvnKlAXK3QXcLvvXd6xFf+9frhRiWMLWD4v+ljpezA9+60ojW0RwX6hQtJ2nGriyDb+yR+SoQy8LAGNIMoWKxgp2QC+PsFblKKppdttwMBGmXu5dSLyTgedOkDE0Y/gBOwEAiOCTc/CAUS5i6fIGtOTXvipQrgQ/dif1g9NsmMw6uOj/9RtFwbDwmEgPVLeV6VVnieE21d6oytELoTLcGS/SaGhzDn6G134FIPdOgoCOFHCeHyVsJyWwG51aeon0zCD6Tw5rFYziNXV7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:04:07.0353 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c40f514-9b13-4c64-c955-08df56a4ed9b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0005BD61.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA9PR12MB407125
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkatesh Yadav Abbarapu <venkatesh.abbarapu@amd.com>

Chip erase does not work on the n25q512ax3 flash, so set NO_CHIP_ERASE
to use sector erase instead.

Signed-off-by: Tejas Bhumkar <tejas.arvind.bhumkar@amd.com>
Signed-off-by: Venkatesh Yadav Abbarapu <venkatesh.abbarapu@amd.com>
Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
---
 drivers/mtd/spi/micron-st.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/spi/micron-st.c b/drivers/mtd/spi/micron-st.c
index 23ee48482ae..f2ca716c449 100644
--- a/drivers/mtd/spi/micron-st.c
+++ b/drivers/mtd/spi/micron-st.c
@@ -27,7 +27,7 @@ static const struct flash_info micron_nor_parts[] = {
 		 USE_FSR) },
 	{ INFO("n25q512a",    0x20bb20, 0, 64 * 1024, 1024, SECT_4K | USE_FSR | SPI_NOR_QUAD_READ) },
 	{ INFO6("mt25ql512a",  0x20ba20, 0x104400, 64 * 1024, 1024, SECT_4K | USE_FSR | SPI_NOR_QUAD_READ | SPI_NOR_4B_OPCODES) },
-	{ INFO("n25q512ax3",  0x20ba20, 0, 64 * 1024, 1024, SECT_4K | USE_FSR | SPI_NOR_QUAD_READ) },
+	{ INFO("n25q512ax3",  0x20ba20, 0, 64 * 1024, 1024, SECT_4K | USE_FSR | SPI_NOR_QUAD_READ | NO_CHIP_ERASE) },
 	{ INFO("n25q00",      0x20ba21, 0, 64 * 1024, 2048, SECT_4K | USE_FSR | SPI_NOR_QUAD_READ | NO_CHIP_ERASE) },
 	{ INFO("n25q00a",     0x20bb21, 0, 64 * 1024, 2048, SECT_4K | USE_FSR | SPI_NOR_QUAD_READ | NO_CHIP_ERASE) },
 	{ INFO("mt25ql01g",   0x21ba20, 0, 64 * 1024, 2048, SECT_4K | USE_FSR | SPI_NOR_QUAD_READ | NO_CHIP_ERASE) },
-- 
2.34.1

