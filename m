Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D15606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=piabUIo/;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0g2PlzJy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A3F3540BFC;
	Thu, 10 Dec 2026 10:57:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kgk8X6-50REr; Thu, 10 Dec 2026 10:57:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E270640BE1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796900247;
	b=OIukl41NoGqMRjl9ssXy9CQYKHy0kbhXXEh7D8yqZT0v7urQrRVGzd7ITpNMvbjdSDzg
	 ZEnCVCXPBpnow7nOwRevkpzkMbRCcAoORl3Zmjkp1gQEevydpDNkdEThHWuGIMvK63YzZ
	 CFtgfOEVMFlZLH45SxoAGBIKX2vhL96rfCwtaqD2gPcgOoPp/mZkoNUr7rlkthBIsoiEC
	 /YEv6KtO/ui0xnCTwch4KY+psbqasw9Okjccdgq9MdHkNbqdrrrxrNFECeQND72O5l6pf
	 mO8dkHSXvXI1xDgH4dr37FhQZxMdKNlGFVxGfpdpb1YISIF+ZCly1R2jm8Fg0e534Bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796900247;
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
	bh=74lIBqsx4xKDbvYHPzzj89NgDk+ozWgJ/sUI7iwK1eY=;
	b=D52b1NPm7DWBpAbLeDFnQ5FWWg2TnHO2Ax9gGCrGpl5wRlyHN1NepbxHi6Q+dxO66zp9
	 BvKQu/Wpnq4ua/R9USJOQkhLXpcF2g6H8N+zPTSWs5GbgHjHJLpVOrfjEh9uMjwqJdZLq
	 FeqCGAt6LAPEdi+FgdbU1XZijNfFD+uj0JFBv8QD093ho+/thJyebe6OJ5UWqyl5LXanD
	 AET5DYBZMzT6/lnAYu5iH4Y9jkZ2lHSKmH0INXm6L832ylqkdacd3/bpvCNE4dfcWRxRa
	 m6dVtrD9eCzz99VPv/Y47OGqnHQMxkS53LnWNhV32eoga1UeWohOezvohX2ifYq9F9Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796900247;
	bh=74lIBqsx4xKDbvYHPzzj89NgDk+ozWgJ/sUI7iwK1eY=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=piabUIo/mcKT5CTrrdUUj0ennLh+yncDq0QtfFijQazaGEh5YwXGxi0smsNi2UFXb
	 GVEmnCtKk8pD42i56Iopgr6PMYfPGXLhzKFo7QskGRZGqxvWJuRu7gRlydCH4L153c
	 PcXWU7KIhzOhOuRKht5NRDJjYh6WkdEEVcSvj2sTNzmZeg6MKUJHntuSfRc+caaTMp
	 pQydpSvnxBrEagNHpHZvPv6QAOrT8VExJQ5ucDaRg037y8sIRaHswlObiHY97N3CIe
	 prGFDgfRUgAkObfSA7wjTEVpGrupgODMtSgsLrQpU1HVQ4bHynrgV5ISKYTKuumJ+2
	 MK9LZ5QXIX6wg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E270640BE1;
	Thu, 10 Dec 2026 10:57:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C50D2372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:57:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AA01D6085E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:57:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M70hIpImS8f0 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:57:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8DB946080F
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c110::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c110::1;
 helo=bn1pr04cu002.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=0g2PlzJy
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c110::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8DB946080F
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=74lIBqsx4xKDbvYHPzzj89NgDk+ozWgJ/sUI7iwK1eY=;
 b=0g2PlzJylZzFniUTGQVb7ZqtIdrq5p0jLZz9ER7mx2duBWCzPIN5ffYn2NKo/xPKgcobtO26zOge8c2LHkFacPjLI34RVspCtIERTdgXhuUytFSnJQ//hkwi6lrURbb42x+AArJSx1SYCiPvkFfQ/Pn/PV8rIwYpEHR7NqWD95s=
Received: from DS1PR07CA0019.namprd07.prod.outlook.com (2603:10b6:8:44d::10)
 by SAWPR12MB999115.namprd12.prod.outlook.com (2603:10b6:806:4e3::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 10:57:20 +0000
Received: from CY6PEPF0000004D.namprd03.prod.outlook.com
 (2603:10b6:8:44d:cafe::1a) by DS1PR07CA0019.outlook.office365.com
 (2603:10b6:8:44d::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 10:57:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY6PEPF0000004D.mail.protection.outlook.com (10.167.247.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 10:57:19 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:57:15 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:57:14 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:57:11 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Prasad Kummari
 <prasad.kummari@amd.com>, Tom Rini <trini@konsulko.com>, Suraj Kakade
 <suraj.hanumantkakade@amd.com>, Jagan Teki <jagan@openedev.com>, "Siva Durga
 Prasad Paladugu" <siva.durga.prasad.paladugu@amd.com>
Subject: [PATCH] spi: zynqmp_gqspi: Clear DLY0 for ZynqMP above 100 MHz
Date: Thu, 10 Dec 2026 16:26:33 +0530
Message-ID: <20261210105659.1190288-1-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004D:EE_|SAWPR12MB999115:EE_
X-MS-Office365-Filtering-Correlation-Id: a9af572e-a3cd-49c9-eb4b-08df56ac5cab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|261009223027099003|261009221227099003|261009221727099003|261009223327099003|261009220027099003|18002099003|56012099006|261102123227099003|261021121427099003|10067099003|261022113327099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 8Lnmt0o3gT4sMNCfmZ4bfY/SK8W0Fho8uTJadgbw1XdsqaOScpmc0tMJmjDcMACCz0n2xSOaovwDlZbLULctREqHVzfF5xz+TbAK5VLsib1OEqfTICD/VFaiCSkm1MNf4fxwSiZbCWlAKCbCB5Oicu5rodFbObqF2Uc6VnkWqokLy+MIiI3W4UwbUWbN0Tv4dwIQGaZMShr957jTN8qnicuWHzqKGDli4dzJV950RSNlISavlTkSsmO6zt4Pnm1d2Uw8rBiLGwd6TbXL6ZkyyD68wvgQKMI2EW6mBmXREFF7oseWV/dkbxAP7tO0t5uI3LrbGdVlDVsXdLoCl4un/mq1bdbJOHDmpxpioQvLUg60Pkuj8BU9Zb512VucMmV7ukvtXaVojCezA2yhPXC14T628F8GZjb97VMVewfK+Cwsbul8EbXtYX4u6mTqr5OEA0ABRN74VcEG13b0/xmy5ZJnrjLrpW6S1kUVfWmpFPA+QFd/O2p33uGJdoRMHII4GQjqMSF1X2tPb+nLyDvCbtkibBpQaWy+Pnth801BrZztKeheKfw8oht65kXDxEQKGfkG9AP3ff0dtqfpKAnrziwYokBvvKnK37/0EDTkABwDQG+CYctrgOsAIVu8sEflXgO0p2cEHWJDu8X/dxqZucEOF0OwPp761/7TtzCoCp0ICvBLZh+f5JCdH4H5/SMCzDji072vgAekHpDoJ7aS7g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(261009221227099003)(261009221727099003)(261009223327099003)(261009220027099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(10067099003)(261022113327099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hILqugVx5cnao8A2mYcLgWstP6spiqFf0Fm8HHKZgU0hR2PBUPZjWrmWD/jNB+JSL7oGzUAlDaw5PhRoUJQsES23V+EllZgaSIrVLeep/DG6GBd3i2WOACXKchXnnsAxkbtRV2r4Dsj/RLJ/M/fWF9jHnDjvhd9MDp9kv2heJesRsOEXgm336dE5BhnLO+Bzsr0Vqe6Io9OStKcjYth1e2B9yGeozb8bPZMHLv9efrZe/LMEdB9it0XpwUEQ0i5yD8WaD98u6s3KkMKd9dx/oxZPFlwbXsAJ0HkVf0Px4gO3bRDueEnFWciM1ZNRtxEIll5xF6HwzZFyv/y8BzXv2LYq4Rgmt0w+a35UUK3tRXokMh5oQLvch5ehdRwj0mrPVeX16O/Sg3us8QPzh+2pu2MGYIb09KhUceBnQD4KAYH5DI8D5+ET1QQaDNYI5T31
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:57:19.8177 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a9af572e-a3cd-49c9-eb4b-08df56ac5cab
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY6PEPF0000004D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR12MB999115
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

From: Prasad Kummari <prasad.kummari@amd.com>

For 100 MHz < SCK <= 150 MHz the ZynqMP path programs
GQSPI_LPBK_DLY_ADJ to 0x23 (DLY0=011). UG1085 Table 24-14 and the
Linux and standalone drivers use 0x20, as DLY0 must be 0 when the
loopback clock is used. Program only the loopback enable bit and
drop the now unused DLY0 define.

Fixes: 22cca1730ec4 ("spi: zynqmp_gqspi: Add support for ZynqMP qspi driver")
Signed-off-by: Prasad Kummari <prasad.kummari@amd.com>
Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
---
 drivers/spi/zynqmp_gqspi.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/spi/zynqmp_gqspi.c b/drivers/spi/zynqmp_gqspi.c
index f572f2b3f15..c5b2a85d3f6 100644
--- a/drivers/spi/zynqmp_gqspi.c
+++ b/drivers/spi/zynqmp_gqspi.c
@@ -102,7 +102,6 @@
 #define GQSPI_LPBK_DLY_ADJ_LPBK_SHIFT	5
 #define GQSPI_LPBK_DLY_ADJ_DLY_1	0x1
 #define GQSPI_LPBK_DLY_ADJ_DLY_1_SHIFT	3
-#define GQSPI_LPBK_DLY_ADJ_DLY_0	0x3
 #define GQSPI_USE_DATA_DLY		0x1
 #define GQSPI_USE_DATA_DLY_SHIFT	31
 #define GQSPI_DATA_DLY_ADJ_VALUE	0x2
@@ -380,8 +379,7 @@ static void zynqmp_qspi_set_tapdelay(struct udevice *bus, u32 baudrateval)
 				       (GQSPI_DATA_DLY_ADJ_VALUE <<
 					GQSPI_DATA_DLY_ADJ_SHIFT);
 		} else if (reqhz <= GQSPI_FREQ_150MHZ) {
-			lpbkdlyadj = GQSPI_LPBK_DLY_ADJ_LPBK_MASK |
-				      GQSPI_LPBK_DLY_ADJ_DLY_0;
+			lpbkdlyadj = GQSPI_LPBK_DLY_ADJ_LPBK_MASK;
 		}
 		zynqmp_mmio_write(IOU_TAPDLY_BYPASS_OFST,
 				  IOU_TAPDLY_BYPASS_MASK, tapdlybypass);
-- 
2.34.1

