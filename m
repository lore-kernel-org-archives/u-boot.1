Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44AD606A339
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JYM9lY5k;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=natgv8zv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B23DA40C1C;
	Thu, 10 Dec 2026 11:31:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LNuKfJwjG3dz; Thu, 10 Dec 2026 11:31:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0212940C11
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902260;
	b=UuUAHCuMo+2xJQDy7GKS12JPSn+t9bzSb+TgijOcCEpcl3v7krE3sTVvOId9+hRsnOIE
	 2sZVWBYfEJZqIPdAyLrG1xP/iA4fC/RrOBe4R3HjQPOrNye29S8/BpKqkxHoZZrOkKcGd
	 7T4WFZ2+KHeQFZSoN0VhZPhSsjj0pTgIGR/TeqrHkJh4uLFcFDm4X2ueXQvB6GhnqBJ8V
	 VgTMD2gwRT8Lkwl+09AaQFdk9UjRq4EEE9UDY6DjyC1DQUjB/Jf56/LUSLJpU/fzc54ez
	 vACmWjqfKmoWjltAzUPTcHOfpfwZnXNex2MO/L935dEU65Wo/Aw8W8rwiZZnSlcO7xA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902260;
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
	bh=NBtvoz54U5ovv7xx+EADNaR01ZNJxOo2342Bw18QUjk=;
	b=G+1QSjhaaRxWW5R375ZI2+38/gQW5nyVhTJe+54ew8JojeYe+oQn5iS2t6XBYTO+6OJy
	 r8Nh8TbYwPvLbLGn0iFP9HWnfpr2/1OE+8a3EOkCsbpgk5dZksaMZv8l2HfpX8o4fYka5
	 uC0xngfpbDN3H/Nr7qtUftPaNP40gNpN+MtYAE6ksXqBEC/nNVm/zeQu73eQ3RiOTsAsP
	 MGd5KCf6Xiw4sLv62hukL2Vy77YqPt2jZRls+swYsYj3dnUzJvSO+sMh2pHixvFHDOvKG
	 Oh5cUUqhcQbJBggtIMrQ+ZTmdBRGtXfDy2Pc2cgqWnuDDWz7SgvgGGdjpILHY8tuOWw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902260;
	bh=NBtvoz54U5ovv7xx+EADNaR01ZNJxOo2342Bw18QUjk=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JYM9lY5kqBow4By3iyi7gUv9vo06n1TD2GH041P3BmEwM9aSy2H0TH/N/UxQruHrK
	 pJLL96w/e+Xv4Wg23FKkQ/7oYIaIMVeOQ4PvCsXzTFaHcHM/Zx03XaLRzGLJnzVvcP
	 eXldBBygMgT7Q4WbMJYXEp8KYX9N+hyvyVf196DhJ62qc0etyguNEc4qrVkUJDIUUe
	 e9QFS1FliIwl8S9u0kBMLfmsD34vC5IgyOFdYrcVAXKg/pzGxsNCkT+6cCqLxQTN2T
	 whFfp4+98EugjG8UH4FfNWZxOFfpZsLWVNsYNGW8dUgaiwDedvl6BqoohQnaQbV4zn
	 2r1VgUAysHjYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0212940C11;
	Thu, 10 Dec 2026 11:31:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7587847A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:30:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6758781FB6
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:30:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wTu4O1crtjqO for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:30:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 55E2B81FC3
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::9"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::9;
 helo=ph7pr06cu001.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=natgv8zv
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170100009.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 55E2B81FC3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NBtvoz54U5ovv7xx+EADNaR01ZNJxOo2342Bw18QUjk=;
 b=natgv8zvNU6wGWuC8eOOG2dT35HQfqp4ajxm1sQUiYMxugd73uz5IgVD1C4EAbbYmslaBq5c1o84ZSN+wdjcZuLBMCG1rvx9+qRJSaJntC2j/Y2XowY0hvfBLGy4YjZw8k4TPRYU5c1gAj5cTmZ2GgP88QjRxtKSAJy7iM0Q6G0=
Received: from BN3PR12CA0013.namprd12.prod.outlook.com (2603:10b6:408:2af::28)
 by LV5PR12MB9803.namprd12.prod.outlook.com (2603:10b6:408:306::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:30:51 +0000
Received: from BN7PEPF000000A5.namprd05.prod.outlook.com
 (2603:10b6:408:2af:cafe::11) by BN3PR12CA0013.outlook.office365.com
 (2603:10b6:408:2af::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 11:30:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN7PEPF000000A5.mail.protection.outlook.com (10.167.245.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 11:30:50 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 05:30:50 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 05:30:49 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 05:30:47 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH 3/4] mtd: spi-nor: Enable 4-byte mode and multi-CS for S25/S28
Date: Thu, 10 Dec 2026 16:59:44 +0530
Message-ID: <20261210113026.1288481-4-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210113026.1288481-1-padmarao.begari@amd.com>
References: <20261210113026.1288481-1-padmarao.begari@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A5:EE_|LV5PR12MB9803:EE_
X-MS-Office365-Filtering-Correlation-Id: f46f9ca6-37bf-457a-20f9-08df56b10b32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|82310400026|376014|23010399003|18002099003|22082099003|18092099006|10067099003|56012099006|261102123227099003|261022075727099003|261009223027099003|261021121427099003|11063799006;
X-Microsoft-Antispam-Message-Info: 7BA8KLxPMXXXBlqdNG+tslfEpEfYdPozhpEz9uOq62VWLLzDRH1J9FrWPZzxvFetmg6o2CM0TU29AKfHK3gnpwe4/Np724BGC2Kk9+JXyLq+nO0i15o+Z9a89jxtVNzqOAciXwtXYtDBae+9Yrvi4mktap50C+7orEoxt11S1FJZmZOOrLqkxkeDJJ6mkQuX3YxUAs0h5Q++DMugA9Mp6UtYg66GfA6mv/no5sdXo+1YNSkM87CGhKaGOQghs3fjFwe6Cc5sAfBUpquFUwJxbQBiIn1FOm9ajejlEAexCI5NE+jRL1FmkgjhdcO9t4z7zWjugoWhI/XkEMOcn2t1v7Zjcb4qiCr8Y3JcoASb00fRk63opVU0jAuA+9ie3PjgoxYh5Zx/uqyuEqMyp6umj4WNjpVEiw8jq6ActHEbendou2+j4U1is6Gi0gPfEspD7TkzFv/BuzznpHiG+v0BhbJJmVG/+Id0JRcOJlPW8zQhVmc5gY2mibYFbzQizDmUzo8rUE9BHBghZpBcCevBfXaOgjoS0JWCkXRUV83l9gLoxpAcqxhe6zSMpkYRqRVnSGBlvN+kxIbvAMqYCm6P7XJeHkl8+xA3HyAnsjWOaue7I7yDZYAPNWCUdUGNJmOQcjIVzxjHO4puCOBGg19WSKPicoSoLQqtpFio1RLmw3m47JIfw4z5stPPG8/lawkRa2LmDt+0+2lonpzd6UecIg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(18092099006)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261009223027099003)(261021121427099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Pd5LJsNiL7ysnzfHLrrEWfSwT7BaWqLcaiyR5az8Gqw288AQD/clxcZLfDcRscyIEZk0qHoKZF666nJyKHpCSxPPm7XHp3dW5vIdq3NeiWaJxybfNCU2uT6p9yiAUPu7jXsQUmdxth9OSLblwFlPe/xMLbuWzo6HzD09EOPhOpM8Xv2b6l9jeglVlpinA0gE2JwO7Z6YqnRrkSxcGL2wKks29OA0WtCBh5JIm29fdMfoYXVSHTHJ/JJRtG38kgfdzwxWc4pHyBU4AamxSiZWeMSFI3HlE9qf9OmUG2ZyBomHqQUdSqENoLHuG7IbBmOJII7pt2H67LwGvidnQkXOWd3SzLPstnZEE0/y/VnnTxHmErX+IjLCpoWJWLB86tr9OtiO/crccR85YdnsU51FzlPWcu3sqCRORRafMOzlVWNVOIWGyQrkUutBaBbUzcrF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:30:50.6490 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f46f9ca6-37bf-457a-20f9-08df56b10b32
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV5PR12MB9803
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Establish 4-byte addressing directly in s25_late_init() by issuing EN4B
and setting addr_mode_nbytes = 4. Also set SPI_NOR_ENABLE_MULTI_CS in
dual-parallel mode so both flashes are driven together.

Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
---
 drivers/mtd/spi/spansion.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/mtd/spi/spansion.c b/drivers/mtd/spi/spansion.c
index 8dbf91b9d27..5af19af2a27 100644
--- a/drivers/mtd/spi/spansion.c
+++ b/drivers/mtd/spi/spansion.c
@@ -8,6 +8,7 @@
 #include <dm/device_compat.h>
 #include <linux/sizes.h>
 #include <linux/mtd/spi-nor.h>
+#include <spi.h>
 #include "sf_internal.h"
 
 static const struct flash_info spansion_nor_parts[] = {
@@ -467,6 +468,13 @@ static void s25_late_init(struct spi_nor *nor,
 {
 	nor->setup = s25_s28_setup;
 
+	if (nor->flags & SNOR_F_HAS_PARALLEL)
+		nor->spi->flags |= SPI_NOR_ENABLE_MULTI_CS;
+
+	/* Set 4B address mode */
+	set_4byte(nor, nor->info, 1);
+	nor->addr_mode_nbytes = 4;
+
 	/*
 	 * Programming is supported only in 16-byte ECC data unit granularity.
 	 * Byte-programming, bit-walking, or multiple program operations to the
-- 
2.34.1

