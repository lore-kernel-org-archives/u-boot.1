Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB42606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 07:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p4BN1lH3;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uTM/r9mS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A42DB60690;
	Tue, 29 Dec 2026 07:12:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4oSDRA675heg; Tue, 29 Dec 2026 07:11:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A502760672
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798528319;
	b=n221cBXkdstySTdOke1B/SoWGlRjE/RMWeCV/H8H6y4he3KNO0FJ+Y6yKlkHSlb6pRx7
	 JV7IR3qal/4nv/D3TnE3yNcXQkNU29npsoKG2C/cKLRSJWQVJB4GA+aTmcPtJdSFiq8iV
	 FGD5JasssnzJRhG/bxzt9TlN3qGeO7PDi4OSkXkkH4MuIputMeMVlmPF0mk0accEbPbFI
	 MMAGyId8r5KkUnuovHgo00eLLm7p35s2xdAOMj6zfUtxVhZf/8xY2mO7MjO5OhuBiNsvF
	 ypwMX1vLPh9nbCsV/+esXlBJ8AhvkpNnv4QNdoCDnDFfOkgA4DAqBde+rJ4SU1c2Cyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798528319;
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
	bh=7uiRb0XRob1yFfAI0LnG5Q5stNZBAKQPHznRaoBPUtI=;
	b=Vf06xIvsTpOij23eSMmfL6W2/GhTJ30+9QusYUn2fe1J4RGY0unh0EJPE1Pf5keFa35U
	 cqfKRvGQlkX/WzaYu/Aze81/B/FbRopAOfwClssLyt4CDILflk9L87uOqrrGGDGRrpVJx
	 eZT5L++95nm8/L6O+SWQVSFh/rN+5T6M8mgEFZhBWTzKkJFbz/CLlb/3GYBnbj+7neApd
	 5BYbdQ8v3Q5Lyr9HuyB7CHlVRILdW97zd1yd4EKooYAC5nrcFfpfcScMx+HQpWyu2DjCu
	 mDcsZRQUSeGXHMdWbYnCaGnmwxmx67/18zupz5KSMW4n5657dMhqoyJP2/GT6L37YLw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="uTM/r9mS";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798528319;
	bh=7uiRb0XRob1yFfAI0LnG5Q5stNZBAKQPHznRaoBPUtI=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=p4BN1lH3G4uarAgLhvF7IbqYHnkX1RR0Z6KfojpQ8EIB4JLEMdPq6xDpSwjEDucA8
	 TYQ07/PgN3faIk6SuDOi0hqm3OSO6IRdaA2v4wjlEFTen2vOd50vm5v98El90RaSzY
	 X+KUnvYRk7xfqThjb1uMbzDjLEkYdKMN7Gp6e/VCZSvhqpbXCLTM1DNmH0eX1NfTJn
	 2OpEiOnTLfiqvKnlRntikselV5vjF0wlYYAJQ7w3oaqZ/i07+2EZQkAaNfEvcPenSj
	 TXL+oraYOzV1ZK0b6iCY9mAc8k/XZeEduXY+2pFbZqivEZ2wnj+ETZFesAh23rH5jI
	 QLT9kH0p+6+gw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A502760672;
	Tue, 29 Dec 2026 07:11:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 63D90D32
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:11:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4A17B60672
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:11:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bq1QxmJjZuFY for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 07:11:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 84A42605C9
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c110::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c110::1;
 helo=bn1pr04cu002.outbound.protection.outlook.com;
 envelope-from=pranav.vinaytilak@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=uTM/r9mS
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c110::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 84A42605C9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:11:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7uiRb0XRob1yFfAI0LnG5Q5stNZBAKQPHznRaoBPUtI=;
 b=uTM/r9mSVxz765CIG1R9CYcdQh6JcuqSkIMMzsAnFDCXgvXHx4SHYViBWRxu3Sz4pDc93fK2XP4VyrK5ZdbJVU/722UY2n3ZrIM6EGAKRKGFcwjtUrp7lgtviOxX5+rXx6PR12DKZ050QV61nuQuFiAK61OvkwUCxeCyvrtaqBw=
Received: from CH5P223CA0005.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:1f3::17)
 by MN0PR12MB5979.namprd12.prod.outlook.com (2603:10b6:208:37e::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 07:11:49 +0000
Received: from CH01EPF000BE942.namprd02.prod.outlook.com
 (2603:10b6:610:1f3:cafe::9a) by CH5P223CA0005.outlook.office365.com
 (2603:10b6:610:1f3::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 07:11:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE942.mail.protection.outlook.com (10.167.244.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 07:11:47 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 01:11:47 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 23:11:46 -0800
Received: from xhdpvinayti50x.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 29 Dec 2026 01:11:43 -0600
From: Pranav Tilak <pranav.vinaytilak@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, <clamor95@gmail.com>, "Pranav
 Tilak" <pranav.vinaytilak@amd.com>, Tom Rini <trini@konsulko.com>, "Jonas
 Karlman" <jonas@kwiboo.se>, David Lechner <dlechner@baylibre.com>, "Randolph
 Sapp" <rs@ti.com>, Daniel Golle <daniel@makrotopia.org>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>
Subject: [PATCH v2] boot: image-fdt: Skip FDT regions that are already reserved
Date: Tue, 29 Dec 2026 12:40:49 +0530
Message-ID: <20261229071130.2111174-1-pranav.vinaytilak@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE942:EE_|MN0PR12MB5979:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ea5b76d-31c3-4cab-5a80-08df657b00c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|261223233116899003|376014|82310400026|23010399003|1800799024|18002099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261022115727099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: zHIY8qsZlty1h4o1af1V2FKfosFDqoHiN1c9aTHpPcu26eBKMLznvVFeua//QGOQ+DHHZw1x0W0L5B+SsqIa2OGJMniCH1XwbNQ9PSph7NYklbJ9QdOJLsGqNdCflKeBifJKD/+De0CcgmSOq7MHDjMPe/gIGGOBz8o9dff0w9826DOV+xTkc80/ENBd9vqEL/rEEcwBoyIN27K1u68ZZoDFA61d43v48+FUxVa3Zo6BoSkaN2QhKzqFM05LsPWIq0azAT4xy5hPFzg3rZDx0lJnUQzJBCT3kBWVbvlr2o/E2BAJEkPp4+b7+Ehij+fY6TFgmJS/a0vYCsOfoGYBzGRKCrDF+vubJe+d76TErsOAfl8SiyqYXa2Tt2dZ45m5nHztN4wslvmN3pSv5+aO/6Z3uSiFnoTxaoEZkt2h3UxM6CFisjteI87d9gOsvQBgexhtSp7RIGHulEUBU54jLqX67+4sQKCH5/hx/ytY10hSNNeJvsv0X0LPbXs6nYhVNloNpYS98ruExf9YnYMaZy/sYiorKwTLr1HwzlFlu/pOLSfzaU/IYMTOMn3h/eaCB0PPeIVjjB4JeC/rvW2cwfrtMtpSx6CDOjJU2iG0YtpEYF+NzIxaPY+Q0eZ9qX0i74QJ2c4MwA2M6cBUpOzMd0fhMTZBdkGcRdGuBnQKgV6UfOKKbV43GK9akggGjuKnOTBfsjcxvMf0xlGz4/n/eQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(261223233116899003)(376014)(82310400026)(23010399003)(1800799024)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022115727099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(5023799004)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4uosTZufBgA4OZ/TMFk27rtszm/RngpeRJxwGxB/FQvq2p5rC5o5GdJJ3jwDh1QXBFCKdumpkfkxnKh01u6dBlo/ghdtblaze/lFJVKjG0kWAqjHKIPb7UmaXrVDDsafPzdmjYvOKCwmuX8lJvhVK6HR+eP/Vp13OLWtwV33U7rhEOGPH7lxgSXVDMCHenhud8rYWWUOeRNXDBQwYt2UaIc+1jpF3d31Rtmv/sW8esYpnFiCw0nhDVgchAZJDkWMX0Ml/NPICvFBoRNvo9ZmdITebAFYVARMXdnFh1zFmz+SbBL6+ePi8NHUAFyK1FFoEV0/XAGrTCVxWfL/m07nOrsg9nR150B4rsfgxunnVBF7TeFgCMBDcA5WPQzHQVGQyBuG5vRPZUUaUb5u2g+EoVSV0OhtFfySodUm5i+v15ypndigLOTr/7HbSbqDKdv2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:11:47.7467 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ea5b76d-31c3-4cab-5a80-08df657b00c2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE942.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5979
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lmb_init() already reserves the memory regions described by the control
FDT. When booti or bootm is invoked with $fdtcontroladdr, the same FDT
is processed again and its regions are reserved a second time. This
causes lmb_alloc_mem() to return -EEXIST, and an error is printed for
every region.

Add lmb_is_range_fully_reserved(), which returns true when one
reserved region covers the whole range and has exactly the given
flags, and use it to skip a region that is already reserved.
A different FDT still replaces the previous reservations, while
genuine reservation conflicts continue to be reported as errors.

Update test_boot_fdt_add_mem_rsv_regions() to check that processing
the same device tree again produces no output and that the starting
address remains reserved with LMB_NOMAP.

Fixes: 623f6c5b6ab7 ("boot: image-fdt: free old dtb reservations")
Signed-off-by: Pranav Tilak <pranav.vinaytilak@amd.com>
---
To reproduce, boot with the control FDT on a board whose device tree
has /reserved-memory nodes:

  => booti $kernel_addr_r $ramdisk_addr_r $fdtcontroladdr
  ...
  ERROR: reserving fdt memory region failed (addr=0 size=20000000 flags=2): -17
  ...
  Starting kernel ...

There is one such line for each reserved region.

Changes in v2:
- Update test_boot_fdt_add_mem_rsv_regions() to check that processing
  the same device tree again is quiet and keeps the reservation.

 boot/image-fdt.c      |  2 ++
 include/lmb.h         | 14 ++++++++++++++
 lib/lmb.c             | 19 +++++++++++++++++++
 test/boot/image_fdt.c |  8 ++++----
 4 files changed, 39 insertions(+), 4 deletions(-)

diff --git a/boot/image-fdt.c b/boot/image-fdt.c
index 7098ab068db..7b3bd00cd45 100644
--- a/boot/image-fdt.c
+++ b/boot/image-fdt.c
@@ -108,6 +108,8 @@ static void boot_fdt_handle_region(u64 addr, u64 size, u32 flags, bool free)
 	rsv_addr = (phys_addr_t)addr;
 	if (free)
 		ret = lmb_free(rsv_addr, size, flags);
+	else if (lmb_is_range_fully_reserved(rsv_addr, size, flags))
+		ret = 0;
 	else
 		ret = lmb_alloc_mem(LMB_MEM_ALLOC_ADDR, 0, &rsv_addr, size,
 				    flags);
diff --git a/include/lmb.h b/include/lmb.h
index 157a24baf97..c108bc6d359 100644
--- a/include/lmb.h
+++ b/include/lmb.h
@@ -161,6 +161,20 @@ phys_size_t lmb_get_free_size(phys_addr_t addr);
  */
 int lmb_is_reserved_flags(phys_addr_t addr, int flags);
 
+/**
+ * lmb_is_range_fully_reserved() - Test if a range is reserved with given flags
+ * @base: Base address of the range
+ * @size: Size of the range
+ * @flags: Memory region attributes
+ *
+ * The function checks if a single reserved region covers the whole range and
+ * has exactly @flags. Adjacent reservations with the same flags are merged, so
+ * a range reserved in several parts is found as well.
+ *
+ * Return: true if such a reservation exists, false otherwise.
+ */
+bool lmb_is_range_fully_reserved(phys_addr_t base, phys_size_t size, u32 flags);
+
 /**
  * lmb_free() - Free up a region of memory
  * @base: Base Address of region to be freed
diff --git a/lib/lmb.c b/lib/lmb.c
index 8067f184f44..dbb9adf5548 100644
--- a/lib/lmb.c
+++ b/lib/lmb.c
@@ -834,6 +834,25 @@ int lmb_is_reserved_flags(phys_addr_t addr, int flags)
 	return 0;
 }
 
+bool lmb_is_range_fully_reserved(phys_addr_t base, phys_size_t size, u32 flags)
+{
+	struct lmb_region *lmb_used = lmb.used_mem.data;
+	phys_addr_t end = base + size - 1;
+	int i;
+
+	if (!size || end < base)
+		return false;
+
+	for (i = 0; i < lmb.used_mem.count; i++) {
+		phys_addr_t upper = lmb_used[i].base + lmb_used[i].size - 1;
+
+		if (base >= lmb_used[i].base && end <= upper)
+			return lmb_used[i].flags == flags;
+	}
+
+	return false;
+}
+
 static int lmb_setup(bool test)
 {
 	bool ret;
diff --git a/test/boot/image_fdt.c b/test/boot/image_fdt.c
index 13d2f83983c..8612ddd7935 100644
--- a/test/boot/image_fdt.c
+++ b/test/boot/image_fdt.c
@@ -29,8 +29,8 @@ DECLARE_GLOBAL_DATA_PTR;
  *
  * This test depends on the UT_DM device tree and ensures the following
  * statements hold true: The default reservation in test.dtb exists.
- * Re-reserving that region will result in an error. Loading a new device tree
- * will remove old reservations.
+ * Processing the same device tree again keeps that reservation and does not
+ * result in an error. Loading a new device tree will remove old reservations.
  */
 static int test_boot_fdt_add_mem_rsv_regions(struct unit_test_state *uts)
 {
@@ -44,10 +44,10 @@ static int test_boot_fdt_add_mem_rsv_regions(struct unit_test_state *uts)
 	/* Default reservation should exist */
 	ut_asserteq(1, lmb_is_reserved_flags(start, LMB_NOMAP));
 
-	/* Attempting to re-reserve should warn the user */
+	/* Processing the same device tree again should be quiet */
 	boot_fdt_add_mem_rsv_regions(gd->fdt_blob);
-	ut_assert_nextlinen("ERROR: reserving");
 	ut_assert_console_end();
+	ut_asserteq(1, lmb_is_reserved_flags(start, LMB_NOMAP));
 
 	/* Loading a new_blob device tree should be allowed */
 	fdt_sz = fdt_totalsize(gd->fdt_blob);
-- 
2.43.0

