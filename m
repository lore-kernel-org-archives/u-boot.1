Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A61606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AwjP6BPR;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ylmTv+aW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 19C5140BDF;
	Thu, 10 Dec 2026 10:42:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id icc09ETVSuvA; Thu, 10 Dec 2026 10:42:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3B59740BFE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796899335;
	b=QcpvrLU7nZ87Pe7pNHZS09576zmJCJjzKXj0xQE9JN781zmS3MfIE459OC9GsqTvbsZ3
	 2RNYHQOu9wCYFaFu5LDoe76yFiGazBaWA7APj0oHJ7Ut2rNb5Xmf31gsCwukgFKVEj/9q
	 OIm8Nu21/hw4U7qblBp3Y+cp3KM8vqd5cp0kijftxgL1XVcFkNkytEnz5ys+41gxHhoMI
	 MLAMH1988F0SQY87kzjxT11lASMTKMnxPbRaQs/zRyp1eMJ8NojQjAl8LjIaFuqlkNAGQ
	 XeSRZaaeG5JtnsOGftr2ks1CUGzUR3xBEROpUOhHEzQTQwy/7aNlXKjDT4vDm8rWxYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796899335;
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
	bh=lC1RJdWwQA8MzYVLYfOdEfY9dKZ3NNTcrMMM3JUGAa8=;
	b=IkofdB4Zi6BXB6AKErMDXxPADMW3nr4C9zEh8u1x5wOnCzwNlDHfTC0XfzfillmdhTal
	 6sSvq4WmgeFyQ0eewSz57kzOJSnW1h6efp/7tZ4ky35ojoUgBLFQcIidCLrj7ZV4RK+I7
	 zle4jglXV/rqpeuPgRoub30EYWW1DybQNnVSgojYyiH2aNzICE5CO+xe/O1VhMDejDNK5
	 +FF0sCZe5/XgnJBvoLiAocGNcNfYS3k4eRNEf7yAJ3SX+1brhDBbUvJ3VedyO7zJoVtFn
	 ugDoEyieyH1tLlrQEl190o969kWtRtMyT213f8d4jwQiS996RDl4ZTjPPEXjJrvFOcQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ylmTv+aW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796899335;
	bh=lC1RJdWwQA8MzYVLYfOdEfY9dKZ3NNTcrMMM3JUGAa8=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AwjP6BPR8BV1KuPO7Y2tUB8bI5l7MhJ6bxMz13arVHSR6fLzXcVQRYt1aWfT+NAM/
	 EGOikTnlUcexko8JrSB1qUmRc+mS8rm1w1fMcvXJZLNVjkaeuFPTJklXNNjaPRd44n
	 cf8eGQ9gEV2eNXzM3jfqn34coCuxiNPT0BNV1LH/pAy38a0vON7DJPfcvFA9SyDqm7
	 wiEKxwthKPJJFzHiZPoqv7S6io5bjgIRn6302NGw40x+nr4M81MqSOFNAKv+NY+pEY
	 Ky/53vgiOGgipf1/Aeex1xfnqdCQwgo/SCGkXz7FW9YTvrGyJkVtYP0ZQFPZOtc5PY
	 W8phpyWUYnuOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3B59740BFE;
	Thu, 10 Dec 2026 10:42:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 65EB9111
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:42:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 38BCC40BEA
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:42:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3rdamqHIDjIs for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:42:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D24C240BF8
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c110::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c110::3;
 helo=bn8pr05cu002.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=ylmTv+aW
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c110::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D24C240BF8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lC1RJdWwQA8MzYVLYfOdEfY9dKZ3NNTcrMMM3JUGAa8=;
 b=ylmTv+aWj4N97is4kBGJ5nXRuVfdXc+A+vvieGnfJP4QWggXRUYEXQGP0SEEDPMTchfB1IYxgK2FwR2nlIykHCK3SR3EcSsu5dHMr1yds8H4WRuBLujlwiim3wiM8b/lsprEmE8d6Mgn1r/6txAEHzNreC7z2f+KgCNRS9wCPhs=
Received: from PH7PR10CA0004.namprd10.prod.outlook.com (2603:10b6:510:23d::22)
 by SA1PR12MB999107.namprd12.prod.outlook.com (2603:10b6:806:4a2::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 10:42:08 +0000
Received: from CY8PEPF0000005E.namprd21.prod.outlook.com
 (2603:10b6:510:23d:cafe::6c) by PH7PR10CA0004.outlook.office365.com
 (2603:10b6:510:23d::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 10:42:07 +0000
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
 15.21.709.2 via Frontend Transport; Thu, 10 Dec 2026 10:42:07 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:42:03 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:42:01 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Prasad Kummari
 <prasad.kummari@amd.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH 2/3] configs: versal_net: Enable xSPI soft reset
Date: Thu, 10 Dec 2026 16:11:20 +0530
Message-ID: <20261210104145.1107906-3-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210104145.1107906-1-padmarao.begari@amd.com>
References: <20261210104145.1107906-1-padmarao.begari@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005E:EE_|SA1PR12MB999107:EE_
X-MS-Office365-Filtering-Correlation-Id: cd6304df-5986-4fb8-a0f4-08df56aa3cb0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261026121527099003|261022075727099003|261009223027099003|261021121427099003|261102123227099003|11063799006;
X-Microsoft-Antispam-Message-Info: kr6nyTaUz2xr7AHty0jT5qkcc/urSSdH6TEYL6WlxgXPcZYtn6/pOdDSUoMMuKkFVtrrWOmMGgx/LxO169ltzMZiCN4O0zJ9Nt2GLzb55/rIxkzZQHUFRpyI+X8IREnTDnpHDyCfQVoLv48NJ6ON1HkdpeFmn7A5Zay/G4SfqtlIzVH7WRLtIwcbP9idPtMQIvZcTN7M7MazVQNo85/QZxte+zyQ2b+ilfkm2C9mnNG9nz/53Qq5EntQuq9NPVJSglPcsaBvz87/oHU+Arm5H5Z0nda9rsVRBMBf2LhheIY8ZWJ5nivyflXALkebzKGrTJzWx7Kawt2KUihbfPIZr7Xf5XwP/Twj2PjGoRrmonV+FQjsDjipGDlURweREMdrCxTkk/6P1b6PSP+dS9mpXeBrw92on6CFqFPsn2wCBLRI8nEXRZgG3pF5dH8wRFdVEvSbclUzX6eNeQlE4mW0pNN04ZU3MVjT8hzXdkdBHEGWJqLQdz5fcCJ0LLJx3zmDeAtsTuOvSqOiyBRMThvxpHmo6v9b/Kqza3+9gJ/JE+o/0GyAVAQGwxDbUlpwv4d1RpAqiEwkWDf7jnoRs/QbyjPHVb5y2M3cdZoVeLJ8aiKBGVMrGNsFJxRPYS3hlVd/xYVgSrL9byEtu5Tu4tnqt+dQoWeFLzJD0NYdsaJC0Z4639JdexYFw369QMuFqV3k8Pm1RtlpCeXnedhjuKsMQw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261009223027099003)(261021121427099003)(261102123227099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YynjMKPpCv6QiF5aq4xmsKCiut3oKp0YDCmv4LfPPuUnzOmPdNSsGpx00XcALoClR6eA1Y6gtkwsP1S+3GOEujqFYW7TdDDdi+CgsgWJa4rPISZyUh79qOg1+JGhFRMZmbrzpMcGyqEjbQvsIGs419A9a0jGvxA9U0fkNv9GbjzKchuC7nAOeWSeGOtjasbKXWVHNt4d3EPUsF9pwJI4KWyiguolC3TZ3NufDO6kit9/r/13uyw4stQ0KK0cP/dWbpoVYGQR9RbaEFJTQvvjXqbELvnfN+aKisMziUgeLSV55L+4VkSUJdEkucPoqpNWAwXD4Hcosp3YcM2CJ81hwJK4Ucg8itZwC1QRkcKx+/6+QwanruUqAyUsz1rebIuTATKFEKpEsZ8tOK1nzuliCa2CwgV0EIevRRwEOwJ+DzFAlwk49Re6KwCXmO4u1vOv
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:42:07.1918 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cd6304df-5986-4fb8-a0f4-08df56aa3cb0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB999107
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

Activate the xSPI Software Reset support, which will be
utilized to transition from octal DTR mode to legacy
mode during shutdown and boot (if enabled).

Signed-off-by: Prasad Kummari <prasad.kummari@amd.com>
Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
---
 configs/xilinx_versal_net_virt_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/xilinx_versal_net_virt_defconfig b/configs/xilinx_versal_net_virt_defconfig
index c9e62a85543..22708cb5a2e 100644
--- a/configs/xilinx_versal_net_virt_defconfig
+++ b/configs/xilinx_versal_net_virt_defconfig
@@ -99,6 +99,8 @@ CONFIG_MMC_SDHCI_ZYNQ=y
 CONFIG_ZYNQ_SDHCI_MIN_FREQ=100000
 CONFIG_MTD=y
 CONFIG_DM_SPI_FLASH=y
+CONFIG_SPI_FLASH_SOFT_RESET=y
+CONFIG_SPI_FLASH_SOFT_RESET_ON_BOOT=y
 CONFIG_SPI_FLASH_GIGADEVICE=y
 CONFIG_SPI_FLASH_ISSI=y
 CONFIG_SPI_FLASH_MACRONIX=y
-- 
2.34.1

