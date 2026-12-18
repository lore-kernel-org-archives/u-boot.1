Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9AF606A337
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 07:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VkXvy8ML;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eUDCAcGh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 49E9D60FB6;
	Fri, 18 Dec 2026 07:19:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id olR1mc72bRWL; Fri, 18 Dec 2026 07:19:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6B46360B8C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797578352;
	b=oPJS4BZOkfOKhbYvvosteNXxEBRWO5nYyZBCXukLknizMlZLqHxBAF40E8YATNa0PTOD
	 BjpWNOKSLGsh0cB0XB3/yOje2p+0JP2t6H8aV4Bohbpg4h5JbZTaqnqhMAo+9fw34Cle9
	 0rYd8bcKeAEArNeWB/IlLZf0g9B07umX1C15S/3D/fhwX1AKoDLpqslS3JZWNVk7ip+eR
	 BsDo9Y/tpPlf8m8p7keKi/AruI4WBYqkdssAjGDx9EfBKNc23pJNkGrhDyCqnv3jxQIZ8
	 IR/1eRJOdVbX4ACAxv4tJn5nKW2XDeREtwZ63k1vsSvDoAFvPdAlYVulEro0ADRK77A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797578352;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=Y6dmrpR4Ljoj1+C+A009EHRFGK2AxasOEBMJpmqJ6qg=;
	b=csEdAS84yj6QhMrlIQh+118RuKjAy+YtSqMM+VCByad8Rj8dNHRs27yAvjxGTN/8Qf7K
	 SUVmjBZnWqfUfZ+AXJ4BvQh0W0/d7zoC5PKOYaxdXfncw9NuIkSsd0npzYuE7QH0McLav
	 bR74RgwJOAPtsFm4eGGEZPl/013uPmVNdJy7fNSncA+0fno4z4fC97KlK+XaPV/tlzkmW
	 uvJreXW+HjLCrfC4wKfIVsaCIwBpA7ra418VRYK81CwbiVMnH9GFnVUP/+9lu6OgRSxnA
	 uMFFRHKd/uBwd3l185bbFQbOCr3bbEKzwHvprcDZvu8D1tX2ArQbjHoeX5qUZD3thcQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eUDCAcGh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797578352;
	bh=Y6dmrpR4Ljoj1+C+A009EHRFGK2AxasOEBMJpmqJ6qg=;
	h=From:Date:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VkXvy8MLZuBmfclqnIianQxYxTX5vC4xFWthP/LbqQWPROVjNs7Wux9v1LgZeFmt3
	 kKqzCbWQGHpGGbNxP6T/qY8juUtcSGVu5xk5hHSeyndkbGwo5vFdJP607hlR25AOuf
	 m3+EGBRn6BdzFWqvq1QKuq4RW+NZaAGFgWJ2cxK8CxJvqq+JIgMOEG61v6Mi0VJBFc
	 FEpKRLUOjKPR38E9Ky8TiXKNgIvfFPn8ISnkgMt1p2bOCQI0t7qSrLDJBbL9Ckt7cm
	 O9TQylAGW5MsbHU3AuVTNxDUebi8K7hiqCMF6L32jZPiM4DDCAAYdz8CBzGvkBczZV
	 3AY1lAnRPswfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6B46360B8C;
	Fri, 18 Dec 2026 07:19:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6EA72111
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 07:19:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6098960B8C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 07:19:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V2Vq8cWiXfl4 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 07:19:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A7B996071A
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=eUDCAcGh
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A7B996071A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 07:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y6dmrpR4Ljoj1+C+A009EHRFGK2AxasOEBMJpmqJ6qg=;
 b=eUDCAcGh0T3tyh1fri44i5W4SFMwaCus7BZ0y4Pr69MiOLl4YS2110xOCLAbR2wWHDOKucuEvfmGxgwUzqZT1GvScv8MWxiJPZd9rm2p6aVv/ZnnU7y8oIsJkh+ym39k+apg1HV5bfOGkCAmfKHjfg5ZdiABJYRcB8hmpbbeaNBamL07nUMYlCeXb8FqJzp5fBs6L9e68S/Sp+Lm6B8BeHIIw3TiBINsq8ZXItoV1KB168ILmLPN889wZsy4s4josvOLamOJBy6fdK00jY76+9HjipqrxR4gNDj/68QbdVK4fDA3ibgKyWE7KNbayFa+b/WVQEwCfk7b2f9au8v3Fw==
Received: from PA1PEPF0019A2B9.FRAP264.PROD.OUTLOOK.COM (2603:10a6:108:1::8da)
 by AS8PR10MB7732.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:62b::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 07:18:57 +0000
Received: from MI3PEPF0000849B.eurprd03.prod.outlook.com (2603:10a6:298:1::7a)
 by PA1PEPF0019A2B9.outlook.office365.com (2603:10a6:108:1::8da) with
 Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.11 via Frontend Transport; Fri, 18 Dec 2026 07:18:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000849B.mail.protection.outlook.com (10.167.240.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 07:18:56 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 08:20:20 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 08:18:55 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Fri, 18 Dec 2026 08:18:46 +0100
Subject: [PATCH v2] misc: stm32: Add STM32MP21 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261218-upstream_stm32_rcc-v2-1-e1e418f69bec@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAFXeJGsC/32NywqDMBBFf0Vm3YiJb1f9jyKiyVhT0Egmhhbx3
 xvtvssD5567A6HVSNBEO1j0mrRZAohbBHLqlycyrQKDSETBBS/YtpKz2M8duTkVnZWSlWPWZ4O
 qsqosIQxXi6N+X9FH+2PahhdKd5ZOY9LkjP1cr56f3t8DzxlnChXPh6TO07S+j4YoJhdLM0N7H
 McXZGyAVMgAAAA=
X-Change-ID: 20261216-upstream_stm32_rcc-7f4a4bd84877
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Nicolas Le Bayon <nicolas.le.bayon@st.com>, "Nicolas Le
 Bayon" <nicolas.le.bayon@foss.st.com>, Patrice Chotard
 <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000849B:EE_|AS8PR10MB7732:EE_
X-MS-Office365-Filtering-Correlation-Id: 864683c1-c900-4bf0-0c6a-08df5cd72d84
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: 4wCPUWBJcWjrbbjHOFoi4mEh+reISWFPkt2i+vHXjwi2mjuhwbdJOX2o7KRLF9DtN6XG3zYUMtbbOxg5Tk7OpRw0gwytXJDVl+CL0siCPgClRXKshqZM6MFUGYSXHCJKVwV2xbKjxBUdLsLEW1v+3NdRKI7WkdMk/fTafHyG9Xej2KdwMh7PeQVbqMgPm/rS5n4L0pa4K7QVCuz/mujIDG0hkg6FIMtbujmnaJnlLYeTjug3+gLbEbJfZWONcOuFlbs4RPUe/QkMAHQL7Aao7kE52cDE0n7YDXkM6oBfRy9783fvYuobhq8cUCQbfmmLlUDMdWWBaUZo86BFkx8g6YmwSVxv4xG9fNUS4zP36FV8Zejbi1+pwb1ks8Rg0/vSt29burVCRWQycr7SdjTGD7GvhyzBeSdw+i1lDLubMz0eIyGdIZOgbXdgj5m7kJo89BZQY29GFrOltyih+m1LmiSvmFTEhvTAhgDu/ub7x01NrHr3ZpuN/EfAlVt9NIGea7NLcARt6y2EP5CFXhW91WGeH4CIOmTPKSTbXtB/fOIh2Uw7tUlvzSfNDVur4AH9mc1a/6Nq/HKi5ezbAu527gQHa95aY4XfJJL1txAdDp2rE9E/swCy0lEmadZLVmsVVeyBvo3soU/FldCwpj5JQrGHrd/ixXcklHy2vHxvpdo=
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: o83lOWRyoggr5/Uf54aOkzvM78bmBXzZXSxhsFYg8xQZThhS1jdhojaYjrXrrktm0pa1+Ds7uQEfgzQL73WNtk54uTMkVpqOqHmaLbC1uPUS9ZquqAkIZu3YhcxGReWJTby2F4DkJqEF0uDMGh2c3ldHLN39vvy+SNXSmkZwW+/WSnz6N0h6OO/NrJoCOcmzVqNPflUuGO5hgU466QwY7nCJaADdlLYSHMLZnyat6JxxH2v2CqXIaiMPiU6m+7YSE/pWZc75W3mxKBKEbVfRr17+PiZb4DgHB9tpMATunAneVhaAIycRt+BHD9mK/nVd/t143yL2Pb9Vbe0uzAWl5oy/7Nci6XnP7+MI9Xni6Sse+AKE8FIGwWcsXIfUqi3lQWbeRm6qUuxrivOsgwzbRXJSpYLyURsGJ0lbZWZzYwBgouqoPdutCCF5nQhffaS0
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:18:56.0889 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 864683c1-c900-4bf0-0c6a-08df5cd72d84
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000849B.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7732
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nicolas Le Bayon <nicolas.le.bayon@st.com>

Add STM32MP21 support.

Signed-off-by: Nicolas Le Bayon <nicolas.le.bayon@foss.st.com>
Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
Changes in v2:
- Use Nicolas's foss email.
- Link to v1: https://patch.msgid.link/20261216-upstream_stm32_rcc-v1-1-ded15b095339@foss.st.com
---
 drivers/misc/stm32_rcc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/misc/stm32_rcc.c b/drivers/misc/stm32_rcc.c
index 15bf69f7d57..ece211af80c 100644
--- a/drivers/misc/stm32_rcc.c
+++ b/drivers/misc/stm32_rcc.c
@@ -47,6 +47,11 @@ static const struct stm32_rcc stm32_rcc_mp13 = {
 	.drv_name_rst = "stm32mp1_reset",
 };
 
+static const struct stm32_rcc stm32_rcc_mp21 = {
+	.drv_name_clk = "stm32mp21_clk",
+	.drv_name_rst = "stm32mp21_reset",
+};
+
 static const struct stm32_rcc stm32_rcc_mp25 = {
 	.drv_name_clk = "stm32mp25_clk",
 	.drv_name_rst = "stm32mp25_reset",
@@ -91,6 +96,7 @@ static const struct udevice_id stm32_rcc_ids[] = {
 	{.compatible = "st,stm32mp1-rcc", .data = (ulong)&stm32_rcc_mp15 },
 	{.compatible = "st,stm32mp1-rcc-secure", .data = (ulong)&stm32_rcc_mp15 },
 	{.compatible = "st,stm32mp13-rcc", .data = (ulong)&stm32_rcc_mp13 },
+	{.compatible = "st,stm32mp21-rcc", .data = (ulong)&stm32_rcc_mp21 },
 	{.compatible = "st,stm32mp25-rcc", .data = (ulong)&stm32_rcc_mp25 },
 	{ }
 };

---
base-commit: 712d0bbff4b2207016df51e061209bb59ebbf5e1
change-id: 20261216-upstream_stm32_rcc-7f4a4bd84877

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

