Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FABB606A68F
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v+l+dMJ3;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C6Bkdno9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D238F40BB8;
	Thu, 10 Dec 2026 10:03:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kwtKs7GGpLHr; Thu, 10 Dec 2026 10:03:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2C2A640A72
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796897014;
	b=btD8rGfaRr6VaJ2GRCdMuvGGspBQphVEwEifm4ayjvqhbM0Au2EIAv/SiD+Lziv+VyLD
	 adUjMeSqSU7pm6H+oYDISjVOtblZxmQPVst14VyfdvnmBff0PJ+GD1Hvq5g59hFUBe/T/
	 35QbGg5qKTuz1cO1IwEeZBwigjO2uYnnvjS9o7YAEFTtZ1bNOFpOhmnG4Uh79OXn3yauD
	 mDdXsgnRLSWJvni5lLpZibWiVHrtAAUoHD0Ux08Xb6HGW8fAnK3Y6MO1ixLvQKVaQv7fk
	 68YghM6urCbVHxB/802wHMxLuw1xOYniKrkPiQ1jnhdF5V8qRKprWMkZ4bjA/kN/4vA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796897014;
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
	bh=78L0hx+PKKu0ciCFU9nhdug68a0lpOQuznziDdOKLP8=;
	b=OBAKGzNco4Tw58iY48ijArsj5RIspAWS+zUnsJyAuf1fjN7o9w1u7zFtRWIkLbQPZhTS
	 abLf/bOSg0PsSV3VfibR5QLE9ifkbUmDnRjKCl9wBxE6TVpjolZgJ+x5s9p4n7zMrhHSu
	 zFTA4d+p9tuENT0doatQHnPUph0tyjxcuS3iAECKRO2HzD9MR9rq5joMdWhbnaXoiqAst
	 omMs3CyU9PgLFgl2pFgwfNHN39Djb+1BlnhlLfeAkYE0m1ZX+xT3Oqs/CK4eW2/DRHOZH
	 gD0shVSuzy6M6lVE5ynK5IS6fjfEINOgitIEdRiWsL5yO3ZWidB+0h7n3vbNk5d8zKQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796897014;
	bh=78L0hx+PKKu0ciCFU9nhdug68a0lpOQuznziDdOKLP8=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=v+l+dMJ3yOAaNCVZdK4RPRQFeLiYKU+LwXM/yrY7hZZ1vaNOjsOq7E8Q7WaxfWooh
	 pOXFaOHojX+tkqgpKPjdk8irLTuka+IO0bqV5stjV8Qx80bC6LS8ZxnEQdKCrXlHyQ
	 wMdR306nseYtB/idj37B2k3uQd0Mb7feb+c0FjeVwqbLElkbvOmkcY4GI06EWbhwhl
	 S0g5OaEXtFig5+05V17WTlUJYhaVnGxLKFcK2K38wdYKWWowbsZwrfxm04aXJ/IhWb
	 1mKN6WDNis0s8BDGKb320hyw2RsjivFNigW00WpsvYZsyOK43aT4sxDFYgwz+szh/D
	 7Rl5tigQbiDeA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C2A640A72;
	Thu, 10 Dec 2026 10:03:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BC4B8111
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A3050605D3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id akxB2qETYXqh for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:03:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CCC4260787
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c100::f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c100::f;
 helo=bl2pr02cu003.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=C6Bkdno9
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazlp17011000f.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c100::f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CCC4260787
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=78L0hx+PKKu0ciCFU9nhdug68a0lpOQuznziDdOKLP8=;
 b=C6Bkdno91a6wAs0vL0wXB4zOil0LtvJi2ZH6o7FjDmsm1oWCaBWgqHEbBe1mpU4cIQsF2PdA1FHaJKhG1wYYlMuH0Zedwm549w3zwISp/S3IBJRgPSOiNl6dHpFvXvi15zoJKBKmL6/3DemOasG7j6SIRX/AJ7wjO2C4sNLB59c=
Received: from MN0P223CA0024.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:52b::31)
 by PH8PR12MB7374.namprd12.prod.outlook.com (2603:10b6:510:216::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:03:25 +0000
Received: from BN1PEPF00018072.namprd04.prod.outlook.com
 (2603:10b6:208:52b:cafe::4a) by MN0P223CA0024.outlook.office365.com
 (2603:10b6:208:52b::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 10:03:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN1PEPF00018072.mail.protection.outlook.com (10.167.245.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 10:03:24 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:03:23 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:03:21 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:03:19 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, Tom Rini
 <trini@konsulko.com>, Han Xu <han.xu@nxp.com>, Jagan Teki
 <jagan@amarulasolutions.com>
Subject: [PATCH v2 2/5] mtd: spi-nor: Match mt35xu01g before mt35xu01gaba
Date: Thu, 10 Dec 2026 15:32:28 +0530
Message-ID: <20261210100300.974419-3-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210100300.974419-1-padmarao.begari@amd.com>
References: <20261210100300.974419-1-padmarao.begari@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018072:EE_|PH8PR12MB7374:EE_
X-MS-Office365-Filtering-Correlation-Id: 752662bf-b640-460a-8bdb-08df56a4d450
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|18002099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 11qQ9fUNuYb4AIo7zds5yed/A36WLrwdZOP6VERnk8aqlnyxH+Uk/OeBHpaECIIgqKPLrla1cL2HoJ1M+1+LR/mwLu2DjBtFllURmd7/RpyqPiHUzQ1QhFWZV7CoAKfMgBbDRzIwi0ym3FOAOsdaF1svbd3eiRoYHXTz6lDXKjFwS+2fBYS9PYbePAlQNzWPmZTDVue2HlTCojRrWUajCMDW+N/rLDf6ObxuM4NSD4Ejer/U1dVExOuyaPh+QCWscE6K/ZB92W2V2TsLuWZmip4yrcyWq0dXG1WIKLttC4QCPmvcMc5TzqBX5X3ClOlaKSoDFzpdeCgnk/RTefAtTiKLXn9X4nqfBM+aJhGRfc90zENQWo3jEq/gT1MfGiGo3WsHdgQgnvyT3yk9H9MuzFkPY9tF0LFqsrGoM7dEv2g2/+n1Z2ogkoFkoJ2LbJEMuYcs2OyN/uSLahNxl4Q4yolVqV8UUOXZup5wB6L5qsjEVEbkS3Yx3hhuM9TwRMgumXD3veSMmnkg0ySc4FGoPbBx+ABE6+O8Epj6j37B/WMuzqhAzrqy9fHqi7AeTLxB6EpPRyeHab+6WHoBIUC2z+W7GEG7jsX4JvN9kfZSaLleknc4jNDeCx7MNMaDO81tatjAWNjMuFF0Nb54mIAnTN1uzozFsmi3VvIEK1Gik0JuvqvTCFFaGjN3XBk7sgtzbYSXzUWXDpnUwdxDAJ7I2Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(18002099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5PGyjF/K1YHn2KTkrZTfC+u0YaLjw+jCxfpvTvzM0ku6Te4t1X/blHhE2sqf/Whvz9UVRLRzo6yru7M0yxpb00ZXk5ztPEGLuXyBQiLtReRnUPTeIwMyfAIBTg+JJx5SSezA/dY+YkeErNied+1gF9Y/aidEByM+3al4wDeYhGlOoIgkSgChhXlVeYn5g6afZH1Yh4l9lJzq42Kgn08n/2QE62I3jmqpHksiEqLGAXugkgeRVBalY+sXoQNzrTJI0486s/cGyIfn6cbhHwIWBLedR6SC4Spa1OdknwJnEa/NhKge/sLNpCpfv9/qJ8bX2k31R8DbLCjmrJ7us8K0+k7Q+P3Ql6R/vrdGt21SjFJGYVNdSCDaDqXi3AxHzC5seOvJ+zA/OGwNKxYa/3Xa71tXcJsmw35lOowcM6OgzUKFiVRc0be7OmNFJlf+MzVn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:03:24.6182 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 752662bf-b640-460a-8bdb-08df56a4d450
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF00018072.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7374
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

mt35xu01gaba uses the 3-byte ID 2c5b1b, which is also the start of the
6-byte ID of mt35xu01g. As the first matching entry is used, and
mt35xu01gaba comes first, mt35xu01g is never detected.

Move mt35xu01g before mt35xu01gaba, so that a flash with the full
mt35xu01g ID is detected as mt35xu01g, while any other flash with the
ID 2c5b1b is still detected as mt35xu01gaba.

Fixes: a3384940edf3 ("mtd: spi-nor: Add mt35xu01gbba octal mode SPI NOR flash")
Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
---
 drivers/mtd/spi/micron-st.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/spi/micron-st.c b/drivers/mtd/spi/micron-st.c
index 994709d1b6f..97f64e64fca 100644
--- a/drivers/mtd/spi/micron-st.c
+++ b/drivers/mtd/spi/micron-st.c
@@ -37,10 +37,11 @@ static const struct flash_info micron_nor_parts[] = {
 #ifdef CONFIG_SPI_FLASH_MT35XU
 	{ INFO("mt35xl512aba", 0x2c5a1a, 0,  128 * 1024,  512, USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | SPI_NOR_OCTAL_DTR_READ) },
 	{ INFO("mt35xu512aba", 0x2c5b1a, 0,  128 * 1024,  512, USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | SPI_NOR_OCTAL_DTR_READ) },
-	{ INFO("mt35xu01gaba", 0x2c5b1b, 0,  128 * 1024,  1024,
-		USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CHIP_ERASE) },
+	/* Must come before mt35xu01gaba, which matches the start of its ID */
 	{ INFO6("mt35xu01g",  0x2c5b1b, 0x104100, 128 * 1024,  1024,
 		USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CHIP_ERASE | SPI_NOR_OCTAL_DTR_READ) },
+	{ INFO("mt35xu01gaba", 0x2c5b1b, 0,  128 * 1024,  1024,
+		USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CHIP_ERASE) },
 	{ INFO("mt35xu02g",  0x2c5b1c, 0, 128 * 1024,  2048,
 		USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CHIP_ERASE | SPI_NOR_OCTAL_DTR_READ) },
 #endif /* CONFIG_SPI_FLASH_MT35XU */
-- 
2.34.1

