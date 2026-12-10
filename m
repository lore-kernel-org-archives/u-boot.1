Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B18C606A323
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p5Ss+j1F;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HxNPvjZX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 13A8440C11;
	Thu, 10 Dec 2026 11:31:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fwRj_5R7izhI; Thu, 10 Dec 2026 11:31:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6980A40BD0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902269;
	b=o6eec8nqGfJXRDa56gFEIWzGxnROKyNh4fkutAjbzigY4yCKG3yHNnz5k+y5idNDmPE2
	 f8Lxqe1kR3CUtpThigPMj1CUaQgUT0sl3HolbRvo0VhWJi48lw0yyaB5+ajKeqPPpXurV
	 3XNecjio9j4NZQBO1EgfdWPbvar2n6aC+Yd8oTtQcmUb1aLRJOSizvEIRYApcsB8bEBsj
	 +sfZEDhP2PMKRbWslfA5JjC2J6Kqw3f5+0MmInfgULeQriAy4xZUX52bRjapzp5ItCgi9
	 inU1lwwTKW/V4n6dikC4zW2PXp/9kEgKCBpFsJYFIJe8qsbH9zeVO9VOi2J0u2EG6WQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902269;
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
	bh=SkpfYoNx7hymCV7DeTlX3ti2qbf5xGmWVpbaPPukYNw=;
	b=LSSROaSI3wRk+TuoSzhuyjcQhSYw1KUX5bU8+U+O7DD6KMZ9XTK86jU5gTcKI12r5nJi
	 Y4OVWKOPl7kEZVOV32W9lPtFpE9Iyf9j+n1m0ajg91QBNb9L6P5lvT9X+BN7WCtjdv+Lk
	 r9rVhsOldRoTuI1cjjFWXAnnuc4PSfoT+QBdxySNPCW+7fYVc+PwSq/INIO3MALZt3CUI
	 1cKs/w/vFVkdnmYvUzGHYheHWHs9G/CEWqo/3RAywd1u8P3wQuek/IkEJDTFhd91Ag7pl
	 kzqMKbaEbL91kwWzrYbqRGE3bQwx59gVqVokQvj7SUdWpxSqeCqhrmbPcN6240W2fFQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902269;
	bh=SkpfYoNx7hymCV7DeTlX3ti2qbf5xGmWVpbaPPukYNw=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p5Ss+j1F42CYalcgMJtF8/ZkKpMA+8gE0ZCqxNXnfAAqgPYeZZdIezLoZ6rSIgd0q
	 BGFoSxOdj1NMZn2MrCdiV1YllS9j8DGRa3zvXtn2Lx2dp3OaskACdPQQ1FpB8W55NA
	 pdqxt+lwIy2bHmaf3hswZNlgX5gMmjlIFU9NaRcIWcMW/As4vFyf0QKRwiFWKHUIoZ
	 jePXWqOwbByyDuMr7WaQh0/A1T7gwsrK1DAnCwCdIM9NikOV+yHZsW3mQLFZfqR8d/
	 Kcz01EphnHKTOcTHGQS6DRTLqe4JtKb580hGGp8J6dRZuDm/ZTL2UWFX1cNbi7RsTQ
	 tjEd7X5OwsETQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6980A40BD0;
	Thu, 10 Dec 2026 11:31:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 76676111
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:31:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 689A66086C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:31:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f3HyOxUGpeT6 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:31:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BB8326085E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c10d::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c10d::3;
 helo=sn4pr0501cu005.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=HxNPvjZX
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c10d::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BB8326085E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SkpfYoNx7hymCV7DeTlX3ti2qbf5xGmWVpbaPPukYNw=;
 b=HxNPvjZXdM3mgOsB48XyjV2mpNzwLb4m5l93aepLGc6cNeR/YovOq9qFv5X8XcvCGynyJmMroKwjFu3QAHqzW2rzqx0z8LHCRpT1shruBlgWlZD5p/k4mnKoBIJSwZD1iyrlainTTF+a9gzpPMRIKOH/BwD7AnAgI/3fWdFxrPI=
Received: from DS1PR02CA0023.namprd02.prod.outlook.com (2603:10b6:8:44a::19)
 by DS7PR12MB9476.namprd12.prod.outlook.com (2603:10b6:8:250::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:31:01 +0000
Received: from DS2PEPF0000710B.namprd05.prod.outlook.com
 (2603:10b6:8:44a:cafe::75) by DS1PR02CA0023.outlook.office365.com
 (2603:10b6:8:44a::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 11:31:01 +0000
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
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 11:31:01 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 05:30:59 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 05:30:58 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Tom Rini <trini@konsulko.com>,
 Suraj Kakade <suraj.hanumantkakade@amd.com>
Subject: [PATCH 4/4] spi: zynqmp_gqspi: Add WR_ANY_REG to non-striped list
Date: Thu, 10 Dec 2026 16:59:45 +0530
Message-ID: <20261210113026.1288481-5-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210113026.1288481-1-padmarao.begari@amd.com>
References: <20261210113026.1288481-1-padmarao.begari@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710B:EE_|DS7PR12MB9476:EE_
X-MS-Office365-Filtering-Correlation-Id: c8f6131d-0c6d-4525-a18f-08df56b11169
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022075727099003|261021121427099003|261009220027099003|261009223027099003|261009221727099003|261009221227099003|261009223327099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: HGHU6RoYBkXPjpSpcWQ3NbFn7Ux+lUx07Z3FoYXVFpzFllE8aSK7ZBm0kk3idrLQ2Uq7W9neSc657VBTibRnD4yx30jivxT3lRwtYAejdx/ftLc7Gz67fOCradTWsjGqV1ZmF7IjfsBBOTeVAKEt4tjkESUi/f2Y/tWSJNc1m+u5cpsh+ewj4+VP6/ebIxdpeOmnwOadANWN3upi/e1O2awI7cE2kvMmNHIcInGMk2LHvq9hzsvK1Cf1OKjhlVzqxoLjVxTQXaVrIwc3Uo65aSr1MEitcnVtfsOm9T8OFR0VHAHI+UW6nqUpEaPAUCK6ESr2N/2Z07h20SawdGUmkFLce7+0/uLgCWZcYws7u2oalSnc3xeG7W9vOtyoQOLcdv5S03qU4NHIwMFP/z13D3sDI1rJlWz1XFJ9C5ADVVaMPVu+nnTfd5pnUP395Q/PNcm8EFZF3p7KyWPMJJraTtOK2aq4LQTkNvnwVn4fMBKPxbvTEEMxUWzLj2bYeMPabyIwXZ3/nHVjuFG8CDZ1zKjJiKtU/jt2sA7noP3DN5nSd2gcn9ZXjBqA+CQwknljP6y9krDV2isu3PrnVDTsd3TOaNyubp+0I65llWY/RSGI0FZ05JeNJxUREq4ncP+U6wXP4jQFOpSCm992hchxTq7iOcRIOFxl8q1Mu9fLfcqa0EzNbHuuhOKltTS3He1Qu7bog1ULO48xv9cGhPkuAw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261021121427099003)(261009220027099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009223327099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /QvIK/NKhc19ViMf9+JzOTKkRrSwR6GlqrfmEWbnB5DBuBqYdJPVLJ+smKceiLpYtucpDSU0wNLFvrYOTal0xrghM9btSZhkTJfLS9aUmeVGQYt9a+EUEPHMWoKWxxMzNP271LUiZhpAPTsz3Nau/sfQ9QnvvCy7pwVHgwPS+9RYfJm1QxKjeeAJqD21h/5lk/aAluQaYptUM4Oe+mC2Iw0/5SMwGHbmADd0KRA3w+ks+VuXpacyIoEVU6PwrxfQb62TrrO/JfUJTR/d6n4Ac6+gDvP1ZlSkWrUXgedor0ZPGcMzcxlb/nYZfk1WFo0N+2gKBqzVugJL4a7S3nRi0CvVKy8FMgDZEqUOt7AvNUFIaBndszemas7baIhUM/9APFUAol8aotCQUIooeEdymyjrQMfNGUoNRewxvJ8jyB7lg9BBODqXjh2gzsvuGqiQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:31:01.0495 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c8f6131d-0c6d-4525-a18f-08df56b11169
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB9476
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

In dual-parallel mode the controller stripes data across both flashes by
default. Configuration and status register writes must instead be
broadcast identically to both flashes, otherwise only one flash receives
the new register value.

Add SPINOR_OP_WR_ANY_REG to the non-striped opcode list so Write Any
Register commands are sent to both flashes, matching the other register
and erase opcodes that are already broadcast.

Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
---
 drivers/spi/zynqmp_gqspi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/zynqmp_gqspi.c b/drivers/spi/zynqmp_gqspi.c
index 06de70de733..db5378ba55f 100644
--- a/drivers/spi/zynqmp_gqspi.c
+++ b/drivers/spi/zynqmp_gqspi.c
@@ -859,6 +859,7 @@ static bool zynqmp_qspi_update_stripe(const struct spi_mem_op *op)
 	case SPINOR_OP_WRSR:
 	case SPINOR_OP_WREAR:
 	case SPINOR_OP_BRWR:
+	case SPINOR_OP_WR_ANY_REG:
 		return false;
 	case SPINOR_OP_WRSR2:
 		return op->addr.nbytes != 0;
-- 
2.34.1

