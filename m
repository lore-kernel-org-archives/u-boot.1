Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB13C606A32D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cCoiv5d2;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=joKzsjUc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B7B5A40C19;
	Thu, 10 Dec 2026 10:42:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kNGiCoi-qUEV; Thu, 10 Dec 2026 10:42:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E446440C16
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796899339;
	b=ekdQ/Q0bN29qLlXwQRA7UTKghPpFX+Qushg/uXDsqLR/UhkLRoOeSXBNRYTI0D4uuxVB
	 Xf56fPA89pG7cH4KDcqe7xMX9p9bvp687XeYegz9vOo5CsCgzLMqc1s/eUIowR/+HBrFM
	 NbqnCt5xDsAsEoGfvdErzzoTvzLNQxLcB75zgB84Z5/FaTDMCAQIwS2aNfotqqHIOeZxt
	 L8C+1r4YaIionU5O/LAsXBf0ZoKM/9uiwxxhI8HIJRef6A5mgynreWTxOxwqLC+nGel3O
	 GX/St/CLv2BmuzcbvrNL+pLs//WqBgPOa5fJffD1oPZxEH1vuAnpycnfnoNSOcSbVGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796899339;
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
	bh=4xcHlpGu23bxefn25ERHh4ZCCIBEs4805q6NQsNGjTM=;
	b=FUifVKesfTFcFQ4sLez79h7s7sTT22+4pa3I/rWCOKKAncX32ULKzwzC8iVs11fRxuEa
	 Td2z6EmQPQQZvgM0RC3Mp7bVFg6oKgTjdggAx2J+K6e5N3USUL9OZmGVZ60J2ANjgSUws
	 yLOykdiddWDkvGKAmQ6wyoiDYbYEhvGOQiOsCL2PLoXVS7ckD44tz6m8TSog1T408n4qS
	 m0o93E9tDR7js8lHZx7/gJw5YKPVSY5kn0wiHBEhXkNVa6ZbLqFw0qk7/yHtjTYccXRJX
	 Qp3QwXA706q6Q8/WWOPZfhrY0BWGKP0FfHZ8p0nrPxm2sQd2+rxnVNBF9YiO/TWwyhA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796899339;
	bh=4xcHlpGu23bxefn25ERHh4ZCCIBEs4805q6NQsNGjTM=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cCoiv5d2doVB7pQcnBmk9AsjG35CSYuLdyAEx95gUnpmzgAdQqtdmOjSCRcnBAwnY
	 3agtnJndahOoETXhrp0WzOKq1eKTm8Q1zQ9FBusjEi3tof5A/IfczpifhobBkiSCi5
	 TABJEWcRPnRgjV7kvKeL5VVC36nBXkjiIWcNQd00LXFgi8NcaOdvPLspHS6NLH5Hrq
	 /SVDn71e41LE9Qk2xEe62wwL9ZLyVeCxn77Y10X5nY70J4bcgV70tHZtzuFpF512oz
	 7d2pKoHYAiHT/LhgDP8sYheiYz0vLNTj92CNWW8GGCTDgNEj4zedI0pVAHgWzm5q+b
	 fZ05rq+3YLSFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E446440C16;
	Thu, 10 Dec 2026 10:42:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C79E3372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:42:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CC70281F18
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:42:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y6NUh6SYH_DI for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:42:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 23CF681EFA
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c111::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c111::5;
 helo=dm1pr04cu001.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=joKzsjUc
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c111::5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 23CF681EFA
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4xcHlpGu23bxefn25ERHh4ZCCIBEs4805q6NQsNGjTM=;
 b=joKzsjUcyGcwTXzmbl7JCULyFgChnDGvWpxWmMCEDbZ4hiTMoT/aXErfsciJYg4aQS5xqnubd/9uoHsBTryldoLPDytITMF9uMOUI3+OFjxmyX/aDuwDADxUHRg2+AkFAVWQiIgaivDOvGuQNBwZ0odPa9imZEumESHRS4UpGiM=
Received: from PH7PR10CA0007.namprd10.prod.outlook.com (2603:10b6:510:23d::7)
 by CH8PR12MB999203.namprd12.prod.outlook.com (2603:10b6:610:35a::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:42:13 +0000
Received: from CY8PEPF0000005E.namprd21.prod.outlook.com
 (2603:10b6:510:23d:cafe::62) by PH7PR10CA0007.outlook.office365.com
 (2603:10b6:510:23d::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 10:42:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY8PEPF0000005E.mail.protection.outlook.com (10.167.247.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Thu, 10 Dec 2026 10:42:12 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:42:08 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:42:06 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH 3/3] configs: versal: Enable S28HX-T flash support
Date: Thu, 10 Dec 2026 16:11:21 +0530
Message-ID: <20261210104145.1107906-4-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210104145.1107906-1-padmarao.begari@amd.com>
References: <20261210104145.1107906-1-padmarao.begari@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005E:EE_|CH8PR12MB999203:EE_
X-MS-Office365-Filtering-Correlation-Id: 2653b213-a05f-4242-4d63-08df56aa3fd3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|11063799006|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: Dao4FFelYHoExSH6QAWX+lTJzwlt1qwzvTtUN4fXEoXNaUWU97KeGncduEbDYogXLx7H559NIthno4eeEn6YhL83kDaQWkjZT6CtcOJQcLoTCmI+gLwAdylDCZ+e7e87AcIoMP+ZjeebzvLhw+LrFmx60z4W45xeVBzY8PiVQQnaGh8A+VML0zDeHBgZbbbElfKc4jimeWvee9PeM1h6ctyQetTIoAXv+SQc39Bjd4UgMN0TQ3H86duZyC9ALsW7j1W7coQszzQdAOtprBna5Nfi7y34NziRH62CJbatUwQZ+LnN8ckc3NVV7S8pDGgdpHMLMp0ckpb2AfDWqkNqq0xdhzABurJPZs/tar1oUiFavwFd0jG8D960IFLRx3mNyglDT5Nf12r+Q5uNf4rO5C9wDvt4+oFaRDUH8O5qNyf4tSu98140mB7oYpODIo7C8qrixc6LmOMugh8YU43XUsSh7DKCDrDgu5sKKYF87o+fSx/euSc4f8DMkPajohff8/1+HBM395UqyPxDC6IvR/CRR5l67F8dRlkXK2Rt+4rjh6HIrfAFSL31TXFA3fYKemzEaDnIm94sCiQI1UN3juPb5SBbUJ+hBd4OAfgP+IEfFPvail8njYeKoNICkvJK6u12UEUOhF0fKTWDvtw7yZeie224rIe2+72ahTA5+VQy43aDmFiHTI5p0PvA2exg+nDelx1jTC3a7UMtfRx5Jw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xA0Oc3g3ix42JZn/9eHPhuIs6YkzdIEx34QKf/pDt7KIlONWnsOlNxbyM+BJkNNjZRZC527o3YHrB2fzu7GSVtbfJtGoVlv97Q6ozdV0FVACdbY2uFtHzK/fj2fbMo3sSJ3umsU1v+LXMzdjdKuTcmWq1ijT1u6FWorP+PoJlGygDiTGhuM35zk9K7Qya5x3wjBeDw5ntG7+Ku9CRDhnmi3+PZelencFXlR3LLo546w3qtvxSmOI2e81GjFAdUx+XaAEMVZpMVlVRJdqGLVDJRuIRHHqwSYkPDmrhLaId+cJOwL9+Ia5Vm3d7pIxaIb4sTiI0ypcBHA/79g8yMkWvbPK9W4lmOwjqpGeIo1Dj3Pn+E6eY0Und1ia4vOtykMS3iTbo5TWwbrtaDZgqqNAeDH6uulMVITAUGewZt02uZgaZqzeIAOMoYso1f4C919p
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:42:12.4423 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2653b213-a05f-4242-4d63-08df56aa3fd3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB999203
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

CONFIG_SPI_FLASH_SPANSION and CONFIG_SPI_FLASH_S28HX_T are enabled so
that the Infineon SEMPER Octal (S28HL-T/S28HS-T) flashes are recognised
by the mini OSPI target.

Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
---
 configs/xilinx_versal_mini_ospi_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/xilinx_versal_mini_ospi_defconfig b/configs/xilinx_versal_mini_ospi_defconfig
index 7c0b14fac36..e6dd3cd0892 100644
--- a/configs/xilinx_versal_mini_ospi_defconfig
+++ b/configs/xilinx_versal_mini_ospi_defconfig
@@ -64,6 +64,8 @@ CONFIG_SPI_FLASH_SOFT_RESET_ON_BOOT=y
 CONFIG_SPI_FLASH_GIGADEVICE=y
 CONFIG_SPI_FLASH_ISSI=y
 CONFIG_SPI_FLASH_MACRONIX=y
+CONFIG_SPI_FLASH_SPANSION=y
+CONFIG_SPI_FLASH_S28HX_T=y
 CONFIG_SPI_FLASH_STMICRO=y
 CONFIG_SPI_FLASH_MT35XU=y
 CONFIG_ARM_DCC=y
-- 
2.34.1

