Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D43B606A69C
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AqqX2ruu;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PcM687wK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 787CA81F64;
	Thu, 10 Dec 2026 10:03:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KJTbx0sKfCRu; Thu, 10 Dec 2026 10:03:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C438281F5C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796897017;
	b=osLFZ505bcuwj+V9jrCySbaNX5R9bduufGUf5LZTgVq/tGxMWRsqKsgKEpDz80+y80Xd
	 OvGwUhMBfsX1czH25FBZhrCHsvkw812KvyK/2zlJY1M+oPqFXiOCDhiGenDVI5ujZLNdy
	 CanyBwNwIUzPdfKourfq3aVeF/F0BdRZY1zzyj+Oa2gMrLM6tJ2/LeITJ1QBa376KYroP
	 LOMEtBX5Y2xQzKdRLXV/VfNaFlTcjvorgqa0WVOzCwUIWxa+3lL22XVRt3yP6TDdkUXAe
	 LV+5o1+YvLdCdjoJHtJV+kOsdpy/GTrQg+2Ber/NS5lxejIQm0w5kIDUrDsPfdibbbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796897017;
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
	bh=9DcZw0B0UdIQoS9tlog9YYDr3tPHAbdtLP9lYtEQYe0=;
	b=SIAy21NXtXBvpGGEnHFc5qh2pCknMYw1gxWQO40obYiDOCjLVMwnVVCt+aSPb2/wdoHT
	 +0LoXKs3ejCkfXpbAnDQuwWdyh2+CDqiJDnbg7PDRWtCX1/goNcIz6P3kqTPZXkXIowao
	 rqHQFVtMKLUXha0dWO1/KNqKKUmIEwhAcluH5RRgAYeq7NutQdilj0gJUM5ZPbqQc2xSf
	 atWMw8RNh2Ivbm0eK4kReAXe/8r8c2JV6ja+f/KMN1xyiOstn6HnT1cioy2PpAMPps1jT
	 +RmwLP7r/U+2UsdDpkeAh5f058KWVK0VHGGGs5K/au3Oh5qb99rENGsVN+ghRwJai9Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796897016;
	bh=9DcZw0B0UdIQoS9tlog9YYDr3tPHAbdtLP9lYtEQYe0=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AqqX2ruurqgdqsC6UhooSfBeYzhTAGeYIaXXlHH6tXekxaFCKbzWuCIGmOEWy7h++
	 i/3nCBdHmyfiNvRuJvRXyxt/nLmRhYh9LoHW67sdEMu+LDkjX3o56ObAa5BxVsGQ3m
	 jqnLenHHDwaThCc/5mPvYW5+X0C9W5mCpgQTzOQXgHf3bqBrEZQKdF0zE4juM42ECp
	 IRIuscuQiAxqsLfNnDYSG6rHFvj5L1naU6HWiD2QLxCeP4pcRC3hPR/sOsimGN79RX
	 TRHiBwb4d/+qZcthKMc2HuwQ10Ev7UPkSeaj8I59GhwQBj9moFP8Eh6GI3u2xGhEp2
	 K5ghwmco14zyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C438281F5C;
	Thu, 10 Dec 2026 10:03:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F72E317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 11B1F406F2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GplOFkqWOptb for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:03:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 68AC8406B2
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::3;
 helo=ph0pr06cu001.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=PcM687wK
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 68AC8406B2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9DcZw0B0UdIQoS9tlog9YYDr3tPHAbdtLP9lYtEQYe0=;
 b=PcM687wKj12TagrF5mdOcIdLZXV1v36U+FF3sdg4gjTAktuNFoV+jxepx0cgBStE9ApUY7muBYFRlVn/XmTwIrKVCfCanrf280r4dPt2Lj0Q+2i/mnF5UDAjAwQJlBu9JbvZjlzm8X0TocAtsMIpvY1TKmp8g84vJSLOB6/WtTY=
Received: from BN1PR12CA0019.namprd12.prod.outlook.com (2603:10b6:408:e1::24)
 by IA3PR12MB373595.namprd12.prod.outlook.com (2603:10b6:208:711::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 10 Dec
 2026 10:03:30 +0000
Received: from BN1PEPF00018074.namprd04.prod.outlook.com
 (2603:10b6:408:e1:cafe::97) by BN1PR12CA0019.outlook.office365.com
 (2603:10b6:408:e1::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 10:03:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN1PEPF00018074.mail.protection.outlook.com (10.167.245.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 10:03:29 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:03:28 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:03:28 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:03:25 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Venkatesh Yadav Abbarapu
 <venkatesh.abbarapu@amd.com>, Ashok Reddy Soma <ashok.reddy.soma@amd.com>,
 Vignesh R <vigneshr@ti.com>, Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tom Rini <trini@konsulko.com>
Subject: [PATCH v2 3/5] mtd: spi-nor: Use mt35xu512aba fixups for other mt35xx
 flashes
Date: Thu, 10 Dec 2026 15:32:29 +0530
Message-ID: <20261210100300.974419-4-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210100300.974419-1-padmarao.begari@amd.com>
References: <20261210100300.974419-1-padmarao.begari@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018074:EE_|IA3PR12MB373595:EE_
X-MS-Office365-Filtering-Correlation-Id: d1310876-e435-4e46-98eb-08df56a4d703
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|23010399003|82310400026|22082099003|18002099003|56012099006|261021123027099003|261102123227099003|10067099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: G81mrOrSuCzMmBCom3hVk1F7JQBdxyPrcYOC50RcFkI6r1StxWd7QSJLkdbUUYwaB/eK8LoOGo3Mkv3dXsouLiO3txTRCSqcW/tMoRV1XJDzKtcIjk0agr8QrKB0vs81CYP+1dl+DaVCq2pcyR+y62xiIYdEV++BUFzTJ8PBxO2uleeaCllyuvcAoemuDJkGCz2cZHe5Zavye+/+LJaW1olyDwrYmnIWN/ldB67YNNbkku/HuFG84f5FQv2aecxYulJX0KVRv4+KD1MDwC+vdV75oOzQioI8IP1f+YavwcCXLY238eSZ3S86/0d/az1J0t8ew37CW86mByty0W3b4TDSeaQ6M+n5i0msJvjruMxey7tA0jXD8n3K6VlqID9MnRG9m2bXABEz9ysYHPufJxz+soT85EBnHohykkYubysc3Xy6t7/OrEICOuSqL+jdDT4aJsnsGcvzWPr8CSWnz/VjZk+CtqIu+hCU3UAVsnlyr2l4xUg8KECL//A4zrXWSskdlxyA0FEmEx2S0NctMZMTImDzNrMxbDiO72fsqa0VGO5UPPOKDSd4g5NMhwz9j0i37cyTTUa2DXwP3PWbX0UhgcLdqmQnadjQuet97RvD4V5SKjYeMy7ZIf3w/GpiZrerhkHWLnNZfRgS7r3t88Im965aEZwmQdEVweYP4QstL7p2dC5grBWMYNbj39sBoxt722Di1Jh2huPYJOc50w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(82310400026)(22082099003)(18002099003)(56012099006)(261021123027099003)(261102123227099003)(10067099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: H+Gx80waE/1dnaMFRA9D+l7FuVHbUC7kTVP0KxlgsbvJUkJKuDMzYTiuFPo6E6hJ6xuz3Z1azevHsxLxlD/cJUTc/LCpamJxScZTNPvX44fkZTM6fXReQablp+DHy5NtzPfSPAjRq5CVTM8MJv8Dj6GX8z0vjKjUEN3uFXmhGMFfBxahBKTueKgwuz+acIeXZzH0qOdUvhoaYX1KxiFsmBOD3JNEtf0uqucAzmPZo3j4I2m2DOOdMJRrtIgiL3LsiMcYDxY0JKhIYdNOWn5VcG2Z7Gudf6D9FMJdACcGuUs5v+qHnhSRzoa7zjTfzPpiSSOZwiZW0JDVXSP1510wWQRqTYe2bmJzby1saRegIh3nNBmTkX88/Q0wgKNb6CaWfP14hh6Occ9X3oy/z8QTZQp/2sBRHggFPbpn0mNfmHBT6ER/eRaXM1848CZkzqcf
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:03:29.1477 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d1310876-e435-4e46-98eb-08df56a4d703
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF00018074.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB373595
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

From: Venkatesh Yadav Abbarapu <venkatesh.abbarapu@amd.com>

Apply mt35xu512aba_fixups to the mt35xl512aba, mt35xu01g and mt35xu02g
flashes too, not only to mt35xu512aba.

Signed-off-by: Ashok Reddy Soma <ashok.reddy.soma@amd.com>
Signed-off-by: Venkatesh Yadav Abbarapu <venkatesh.abbarapu@amd.com>
Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
---
 drivers/mtd/spi/micron-st.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/spi/micron-st.c b/drivers/mtd/spi/micron-st.c
index 97f64e64fca..23ee48482ae 100644
--- a/drivers/mtd/spi/micron-st.c
+++ b/drivers/mtd/spi/micron-st.c
@@ -151,8 +151,12 @@ static struct spi_nor_fixups mt35xu512aba_fixups = {
 
 static void micron_set_fixups(struct spi_nor *nor)
 {
-	if (!strcmp(nor->info->name, "mt35xu512aba"))
+	if (!strcmp(nor->info->name, "mt35xu512aba") ||
+	    !strcmp(nor->info->name, "mt35xl512aba") ||
+	    !strcmp(nor->info->name, "mt35xu01g") ||
+	    !strcmp(nor->info->name, "mt35xu02g")) {
 		nor->fixups = &mt35xu512aba_fixups;
+	}
 }
 #endif
 
-- 
2.34.1

