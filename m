Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8A0606A686
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PVH2PVe4;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=GYvT8xKl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E92B360EDA;
	Thu, 17 Dec 2026 08:51:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JB1mQBBKGwMj; Thu, 17 Dec 2026 08:51:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2DC6560B6C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497511;
	b=Cjx9A0ZSnRUXtnvGeXFizg/dkSoN4Vuui9T38+zg9sy38aN33GKpARCezvkmnuPnYiag
	 lmIWLeHxg0KYh+OWwKqOY8v9LusOAg23oP7e8YaYgB/xxcOkWxnd42epbEjlaZ17a0zUZ
	 NCYQoFsJ4l+MF+HR8UPTUHi5McZtSnKCmE7AiZl1U6N8O6nIt3lNb5lsRzcyezBepkt7i
	 TgiXX3hYqhCQMLjQZpL2ihq4MSa2KqJDXsnEDerJHtBudOxFkwKYeRLixP4ntuNE0fm+T
	 qxroVgpbee7mtXv86mKb6+d2E1BKgGN+Q3rzBgl/QHe8ifPwfr7FFkjJn9f0INN0vvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497511;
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
	bh=5uYNH9LlMiX4efZNN9d+agTyGBs6GuYlvzOMeUU/IAQ=;
	b=aue2mS5MuJLzPnu9kgotOXmSHz75plPLVn0Fo2CX3PLYgQ6+mYkxvq0uZXOlyEILx+ZC
	 U+o4mOu65GCHs5UbmGtZWpl8hOiCIKb9HokQDr/68q79oUIWHJ1zJYuvEzkSzNZL0Mrv5
	 hI44OdLYkdr3gDxVPON5vjHNpxvOPoEWFnW2nRNtZ3vwbhvd3wkYlAKR5z94Xoijfhyox
	 SlWq+Lc7PCcx5wgXKeGFIlR2fQps0nR36BuQWRlKzVYGIE5ljDQiXOJQ5a657DKJcIpkK
	 YwSwYfNkopl7b8XgjPhZ+RunCWv5F6z+wgKTsC2lKYQDQzMxzDUTDpZLlON4kmvlVjg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497511;
	bh=5uYNH9LlMiX4efZNN9d+agTyGBs6GuYlvzOMeUU/IAQ=;
	h=From:Date:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PVH2PVe4B3f/G8e4Nfy//AJArtHj9FcScmQsstE+kAc9E0aaG9wRc7bZy837HZjXr
	 MBLrg5LuIoHlFoaWW61ErlZoaRwyyQbNSg370NXdw/uUHVukGS5VSO9xMQSTW8Vauz
	 sZclNMNS3fVkWLroQxKl58eGqutDd8vW5wVI4lQXhZNbwdJK3Qk2RIDAZN7aLjsvz1
	 /61fqeUteQZvIvOshM8hwcmgKjT/3Unegpp+YbOy63XM0Fn+KNA7HrDQDGF2+FpmPu
	 C3qiPRktjL9AJsR1xN3NMdz4WIjMesxznSIExIBc6o0BdsmDA+MnYymVHC8e+rrrqC
	 0Zsqx8MbmRLew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2DC6560B6C;
	Thu, 17 Dec 2026 08:51:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DA2011A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:51:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CB9CB40EC5
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:51:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SNsEdRllqQRh for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:51:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A5EF940EB4
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=GYvT8xKl
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A5EF940EB4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5uYNH9LlMiX4efZNN9d+agTyGBs6GuYlvzOMeUU/IAQ=;
 b=GYvT8xKlc9y8Ha+TJE5IVIAVYyWE81RpCuKF86xDyI1ctpKuYguxC/ptGfy5ut2zWDyecAN5OywHxZ+NLRL+RuwWvNIiF+KrkQdv14DHcGh0ngdL5YbGGg0c2yT69xbC4T2c9v3b1umiH5tGlj8+4k1A9id+Sj9QPZun9ZQIdMkdEYdXZ25m5/HJ9tT64ao3XvtEdVjRTghbEqnn1eniCrqDZvkl4+d4adVV1ibIFLXb3BuBPEwX0nSD015BhiGvwNvUL/EL1j+pLHSyW2Jxzm4gBgfWO105y7rd75Iz1g8CUwOTuVsjX57c/OKtrDxY1v/2ZYviYnnK2WH3HmfWJQ==
Received: from PA7P264CA0125.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:36e::7)
 by ZR6PR10MB636254.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:910:df::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Thu, 17 Dec
 2026 08:51:41 +0000
Received: from MI3PEPF0000848F.eurprd03.prod.outlook.com
 (2603:10a6:102:36e:cafe::94) by PA7P264CA0125.outlook.office365.com
 (2603:10a6:102:36e::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 08:51:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF0000848F.mail.protection.outlook.com (10.167.240.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 08:51:41 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 09:53:15 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 09:51:40 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Thu, 17 Dec 2026 09:51:38 +0100
Subject: [PATCH] spi: stm32_qspi: Fix AARCH64 compilation warning
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261217-upstream_qspi_ospi_fixes-v1-1-12c91093ebac@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAJmiI2sC/yWMUQqDMBBEryL73YCJtBGvIkWsTtsV1JhVEcS7d
 7U/A4+ZNzsJIkOoSHaKWFl4HBTsLaHmWw8fGG6VyaXuYZ31ZgkyR9R9NUngajzjzRvE6OIOn2Y
 ZfE6qh4irULt8/lmWV4dmPv/oOH6CzlvxfAAAAA==
X-Change-ID: 20261217-upstream_qspi_ospi_fixes-2025e7033e78
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Patrice Chotard <patrice.chotard@foss.st.com>, "Patrice
 Chotard" <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000848F:EE_|ZR6PR10MB636254:EE_
X-MS-Office365-Filtering-Correlation-Id: b645f1e9-e777-47a5-10c6-08df5c1af834
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|23010399003|1800799024|11063799006|261009223027099003|18002099003|56012099006|261021121427099003|261102123227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: tRqUukVZGKRAfQg+upSgKhcD+zNHLgKBooE3X6F3iZlPUeUvwX9ittK9rrrpBKr7mqg79NQJnjnwpV68dL8DlmiUWRcdJr5qFE9lzFrDTzYggHYd1cBd9Yqwyw9zDdIc1klfdpwX54Wl7/9nnWOgi8VYDXWU95AjNhM+4jqMUoa11P2jJPt6QAhxQDJFl0O3d9D9Wblihh1FkQf8YSNhjdjN4iBTrWc7erZYqljECfftva8yx7RgsuRm4cKkbAxZxrvx/q6rRrzrNs7psVVDANgmILmwLEGppQuwfKVkdNzNZ1kBanRRzx++Fz8TjX0nxoYBojPqRYncPxwfL0gj4qNPqc3HxDuJoJQRfgWHP2zPKhqQi/gTieiAGIFjVNVmjY/XkcjVFqU0iGBYKlFzCDcmbxMBl0bIA1C4iw6ofMms9O8P282BqAQSgW0Fmi6tBTo8SXVgrz62Y3IbGuztTQXE3nAOuVvf+S9MMEL2zoh/3GzLgbQYE1rbidptdL5YJSk5qQiCP5xpP3Nc8OKh7n3T6ZBO+Fby8hjgoXu3Et7d0jqOBozsLvFC96SR5SmZiNC2rskq7gGzwWlrRN/GVN36wRuZZuZIBwYFxgaDvLXDD0gxU+tX4jr8Ykkk1Aphvv0qFyA1igUcIwDcRvTtx5/Mbq5XQAuypJC76q1zVGnHhSKrIAH4T7upHK6kXETdn3vwTZKb8OH12aC84xkYPA==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +ZBx8X0OZQREF0ctXIA7B2gumc1XEJLZXi74kyJNzVaILE2oJKfY5DsDjfSlyaDlbtkoq06cWRMK/m9Xzn5rEntckMnSNFm7G2VE9jETC0tWOlc7Hd8xeL9ahzUZZBfJVdlK+LZnAD7vqoTis0RcgfTU1X/CCK0eXjv+uEgY5Jay7wT6gUQFJrz7YThVk36j1I8WdC57jcFOiUlKXUVI/eq4uUwn1+purpD4rH3s3Tu19uRRlYaWO/8fIqqcwrjzV4WvCZuFePewMJ6AlJBpXJ2M6rk6XG63rlmVK7YU0kVDGkskP1oW4WNdnFw7f14wn4wx+SWFdcTTHrLcMpu9ixQBhxw9Z2k03NXr+jNJ2+ZMihFZ5SpHRB6wS8+J4dvjX3ssXdcPs0nPbfxoQ9AnoU0tnnjfLhQM8yT4km3cEDjhBcCrrVQdNQQ0k/xOqrX+
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:51:41.2579 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b645f1e9-e777-47a5-10c6-08df5c1af834
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000848F.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR10MB636254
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Patrice Chotard <patrice.chotard@st.com>

Fix the following warning when building with AARCH64 defconfig :

../drivers/spi/stm32_qspi.c:387:22: warning: format ‘%lx’ expects
 argument of type ‘long unsigned int’, but argument 4 has type
‘resource_size_t’ {aka ‘long long unsigned int’} [-Wformat=]

  387 |    dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<0x%lx>\n",
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  388 |            priv->regs, priv->mm_base, priv->mm_size);
      |                                       ~~~~~~~~~~~~~
      |                                           |
      |                                           resource_size_t
                                          {aka long long unsigned int}

Signed-off-by: Patrice Chotard <patrice.chotard@st.com>
---
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/spi/stm32_qspi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/stm32_qspi.c b/drivers/spi/stm32_qspi.c
index a02e0999ccb..6a922dd2b54 100644
--- a/drivers/spi/stm32_qspi.c
+++ b/drivers/spi/stm32_qspi.c
@@ -384,7 +384,7 @@ static int stm32_qspi_probe(struct udevice *bus)
 	if (priv->mm_size > STM32_QSPI_MAX_MMAP_SZ)
 		return -EINVAL;
 
-	dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<0x%lx>\n",
+	dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<0x%llx>\n",
 		priv->regs, priv->mm_base, priv->mm_size);
 
 	ret = clk_get_by_index(bus, 0, &clk);

---
base-commit: b77681c0951af464cdbeac0e6d9d77f6530dcbd0
change-id: 20261217-upstream_qspi_ospi_fixes-2025e7033e78

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

