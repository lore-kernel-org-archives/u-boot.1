Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE34B606A6AE
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y+HLnadn;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NkOfaec0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 931E181F65;
	Thu, 10 Dec 2026 10:03:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DamrJpkgGrls; Thu, 10 Dec 2026 10:03:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D5FA281F5C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796897009;
	b=D4N9nmxwaoeR1fwYLC8+exC/f6VgMlznnIWiuz8lKuBqFollB2iWAWoZuN1YItiQJDmJ
	 MBxHfV7q+XesgWzHFr6+jpOCFTdfM9bcqa8jt8Y8E2L3bGYp+Bb3PWqQIeYMt+gP+x9x6
	 FmHzqm5TeKFabbTtVv5tHwXnNuRIp2ZOOwM2M58rHEtNSMQFn2J650kWEj3Q2A1EE2IHl
	 xMJGeI3iNuVOXikMNky4Rx/0/BL+nwhHfwtZBIMa7pFzPYnvxdQuWJjoRyJYE+/1m92zz
	 hatAfUR7wgXCZF2UnuVmyG7gRDF4q0PNTMh4Wf5EHRCUmDMCj1FaKdygJuq4xajOr7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796897009;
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
	bh=kGk33vtPwPkHOvVqMD2Dg+j6JxLNwwKO8wuwATdRTC0=;
	b=JhQET/zeaBCpocGQRaD3uouMJ1RW0STvQ37nvrpJ/ehqu52y1ebBWrfYldWUF+JARr/B
	 dhJlQNurbiz6lW5DRHWZi/hugv7cDnFEM+OSw5vdSxT5LDkBcyZ7r6jfW2WKK1Ptb4c/T
	 jxESSuiEhKMX4f+hS1iXHkej5RvUpdCUcc1CEagVQgK+M6iYc2F3MSV5E19+hOX6xB2ob
	 mekIdkN/j1npqnkJRYOHmGAVlWsnhJ4Am2M1uiJT8yhnm/ATWCYbGfoOYZxl46xlKBlCI
	 M5RPZ09FpsqogKaqOJPX7rx24yMVEi++XKCbWRasNLt83sbl1Lhf3xx+x5PVblxHJNA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796897009;
	bh=kGk33vtPwPkHOvVqMD2Dg+j6JxLNwwKO8wuwATdRTC0=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y+HLnadnnHy5CfEolZC/sGIVb3vpFzTpAguiBGoBDokAIMGe3YqwYp/2yxpdqSVUu
	 B8fbNQDeyv453mNp++lAji0ghzuEYmDHA3egjh+1M5XGVqyacWomIvS74YvDPXQjrW
	 VOuafo5q+QZfBPUZYpIQvGlrgR42OJA9GWbSV/GAJljov/KPdu+BikhWSMFT71/gR8
	 S37P6IbJFL1W+8KaVfqCRj99lHH8iYzIJ7alwIMuSawVCap84S2V1TU/5/SUY4axAZ
	 xtmtq2hRQLsAibFdBYm3k57aOOBEYgHyM5JWCTt/c8VzeGbuc56qafN2iHIKrM08Fl
	 XAYu6K7NPkGbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D5FA281F5C;
	Thu, 10 Dec 2026 10:03:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B7DB9317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9E5B460787
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y9k4Jxw9tGBq for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:03:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A60A0605D3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::1;
 helo=ph8pr06cu001.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=NkOfaec0
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170120001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A60A0605D3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kGk33vtPwPkHOvVqMD2Dg+j6JxLNwwKO8wuwATdRTC0=;
 b=NkOfaec0ZJwHqFTmYT8NXzH+RjgnNpyRTSwApLyZBOMFDSZM23IEWsxufyk7nU5+/JPrblFkX2SIbM1fJwX7vVtoPv1solym1iOwuYgRrl91f3cAHtsbrlTTKhcfxD88cI0cWUF3fA3L4aFSM5ToZqZmcivmT588C7Hd90lZrYg=
Received: from CH3P220CA0016.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1e8::10)
 by LV0PR12MB999093.namprd12.prod.outlook.com (2603:10b6:408:32e::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:03:21 +0000
Received: from CH1PEPF0005BD5D.namprd02.prod.outlook.com
 (2603:10b6:610:1e8:cafe::45) by CH3P220CA0016.outlook.office365.com
 (2603:10b6:610:1e8::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 10:03:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH1PEPF0005BD5D.mail.protection.outlook.com (10.167.244.246) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 10:03:20 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:03:15 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:03:13 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Venkatesh Yadav Abbarapu
 <venkatesh.abbarapu@amd.com>, Ashok Reddy Soma <ashok.reddy.soma@amd.com>,
 Vignesh R <vigneshr@ti.com>, Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tom Rini <trini@konsulko.com>
Subject: [PATCH v2 1/5] mtd: spi-nor: Enable octal DTR for mt35xu01g/mt35xu02g
Date: Thu, 10 Dec 2026 15:32:27 +0530
Message-ID: <20261210100300.974419-2-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210100300.974419-1-padmarao.begari@amd.com>
References: <20261210100300.974419-1-padmarao.begari@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5D:EE_|LV0PR12MB999093:EE_
X-MS-Office365-Filtering-Correlation-Id: 0dc9f2e3-dbf1-4317-8d8f-08df56a4d207
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: OQGr127z74EJeb/ffqlriL2Uw35K9HBuUxcntgHjvgMp3xKy30XcEWl5tBaCL5w189mXCVkbdIxjEf6n+Q0PtpjAj/hongsQnsyM/QJV4boyCOYEfks9LWFDQpsaDpD5P3iT7rm0/DzlDo6BViMr0yAx9jewRvlGaXD1g7nuKSL49rGyBP5jgK+4eu7lA3WHRzY7euUZdR8p74g7neC6Kg9Ft5toeKmAhDjjtUJn69ybNPeuKSV7RSipTAg2g/x/rJlGB97g8OUWFfrRPTjAlmA7HZZ5cRa6qPhhpPbdC3TfGWIZ6t/sc/bqC1gt/mm527XcfVsxSlw9G80DugnZ3jnLBOF4iGmzbGLkN6he12v9cKSCFgwBzD1pArreUGv4YaxMArTqdTlj3cbFjykGBCtlxoJ0VpKWqoywJl0dNW4+q480eX7r6T+xh3Acqbs0yzYrp/gioYk40cSU8FZmrGcKGuKWmL1eiv/Ha4C1/1MfYTTL2Xb61UyH5xH1oxWMJrxxSvfAYCARek1ls061ZHoaQ/707iJYekrw2iMBzSDMjV0JHmHCrCUw3OYQroLlWgHhQRmUwPpAzWmB+t1qbOAdpsW7xorc3lk2b1HHkQZNpxud4PUs0VuiRnX5Va5YNuaw9PCmhHwuGflbVDCPoYFmtE34J82DgTIpX0BU6xVSaA24oMiWuPijhAXq2cpTNtpzO3vX6q3MkeIjtxGTnA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0UwVYY4jabf0nFlUNBj5q47sRbWKyLoOuD70U4DWOTzDE6xfjOIQkTMnZ/Z8RycoCS0v0hnkKcU/jFoSCnQLHnmLsihbRG/4YTqWgC/+aLnfaIbFJ/3JPRbB1DyTQv2K2Bzrsaae613dYI/JwMF20L8/Tgh0aMCi70oZ9fft3yRyj1ZORWq4WoF6vdjkiND8o9TdbQfRjBVsq5vPB6ccXzi1ad+PaGB6sekfURCxBgiLjire5Mx49MJ2VE3bXYVWjsy8bvuuS3x8HRmMt7oIgAngeaRvC6noM3jv5GPmd0U7aeYzJYd53LJQ1l+dLAC+7uAwgboz3NqPxkHWXe2FpkuTH32muTHa9E16E8Una4wtCtRg552KIGL2yHstb4ZsEIoaRNJ9Dgu11UypJzTCPfdXU9KneMPh86Xc19k4Lni90kXUXUIDZxaG7WW0BA/1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:03:20.7906 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0dc9f2e3-dbf1-4317-8d8f-08df56a4d207
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0005BD5D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB999093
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

From: Venkatesh Yadav Abbarapu <venkatesh.abbarapu@amd.com>

Add the SPI_NOR_OCTAL_DTR_READ flag to the Micron mt35xu01g and
mt35xu02g flashes. Also move them under CONFIG_SPI_FLASH_MT35XU, so
that the driver can apply mt35xu512aba_fixups to them.

Signed-off-by: Ashok Reddy Soma <ashok.reddy.soma@amd.com>
Signed-off-by: Venkatesh Yadav Abbarapu <venkatesh.abbarapu@amd.com>
Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
---
 drivers/mtd/spi/micron-st.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/spi/micron-st.c b/drivers/mtd/spi/micron-st.c
index 9982e9d660a..994709d1b6f 100644
--- a/drivers/mtd/spi/micron-st.c
+++ b/drivers/mtd/spi/micron-st.c
@@ -39,11 +39,11 @@ static const struct flash_info micron_nor_parts[] = {
 	{ INFO("mt35xu512aba", 0x2c5b1a, 0,  128 * 1024,  512, USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | SPI_NOR_OCTAL_DTR_READ) },
 	{ INFO("mt35xu01gaba", 0x2c5b1b, 0,  128 * 1024,  1024,
 		USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CHIP_ERASE) },
-#endif /* CONFIG_SPI_FLASH_MT35XU */
 	{ INFO6("mt35xu01g",  0x2c5b1b, 0x104100, 128 * 1024,  1024,
-		USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CHIP_ERASE) },
+		USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CHIP_ERASE | SPI_NOR_OCTAL_DTR_READ) },
 	{ INFO("mt35xu02g",  0x2c5b1c, 0, 128 * 1024,  2048,
-		USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CHIP_ERASE) },
+		USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CHIP_ERASE | SPI_NOR_OCTAL_DTR_READ) },
+#endif /* CONFIG_SPI_FLASH_MT35XU */
 };
 
 static const struct flash_info st_nor_parts[] = {
-- 
2.34.1

