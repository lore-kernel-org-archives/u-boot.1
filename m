Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A100606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 03:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LoLxuJoc;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=N+ZG15jX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE2A540EEC;
	Wed, 16 Dec 2026 03:49:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jl-Z9LXk2LiO; Wed, 16 Dec 2026 03:49:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AE33640EDD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797392973;
	b=S7VbP7zTgJmrUK7FJI3Wy+8gFltrXp4NWxPncm0W8YzYvPCkRP1omZbhKOH5bAqoDnPu
	 q9YvElAFGCZaxnF2cvtcaFaP7x9cs0by3QmELRTtr2W0bGWST/aQ5LY2BeTn3AejJVy+W
	 tkrSYe+CE1MH7nH1iU2mXjabbE0pGxAleQwVt5Qa9SZC/uBf+qOuQiuivR44tbsrk2dfh
	 pGrNtIp+A3joql4uerovyEpBOCh76NslGryEy1McnG49wZdScF8ES4LZU8QSwRP/xolf2
	 22YLi9+GCmaoF3fy5XqIQJ89Nt6CLAeKVmEc42+FFMTISEQ6R4iK/H3lkAFBPj8KgwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797392973;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=YDoarzeMZKZ3TnEEU6ReokHeoV2Mqj+zx9fiHNS4vxw=;
	b=JkIflh7hO/KTy1MNLlo/8UHt0XOgGJxQ9I+hffpbRB/YbMlotS+aJPnRubgmTKYyZDQq
	 WBhp/FHyxxufxZBw1sVcrv0r0Nhs871ZCuTv3WAO2G0XWBSYuCqurpP+RT3JIEeVM4Kyz
	 zDgDms2u5wdyyJ/jSqJ6Lyyfm6nH3QyifGE/d3FITi6OrkNbimKBZFAf/FyDs8whpUa6s
	 fjroNC8Z2YIDlSKW8v+deoSHfHnHKVP3JkrOM4GXdlZ3MPwewa6K2l1u/EjRN9VBs1JbY
	 b/pn/EKzNB01+Q5wYsa+uijmsU5Rf0Pr1lTOnT+Iid5LU2mxTB1RGXPTLygDP09yvUQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797392973;
	bh=YDoarzeMZKZ3TnEEU6ReokHeoV2Mqj+zx9fiHNS4vxw=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LoLxuJoc2vosDAKrZSC0M38mtZI26YzA+DkIu0nZzwQUTShyQwT4cGwx3naZHSBz/
	 XMMgp1hVvX8VR/ImiTfJ+XQp/QZLo18/uZV9osdelb+n7YdqvPbIP4zAGZe0JwU4DG
	 3YSnFndnwURcyzns+5XhXqpJmqCfp1No+iysQg17j9kmOYQWNl3Fasja04i8H0/WZP
	 rh4hAH62olxs2Z89ebJCxlfTHz5NNIMtJtWhGhcMLHiUmeqYhBvXkV8fRS8ZjGq//6
	 oXp5Ph7eikQ5nuTUurYW/qFvYuayAXcU0qkBJlHuds5Gs4DTZO2W5NiABCUtuzWICZ
	 HS3XW4zHjnXuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AE33640EDD;
	Wed, 16 Dec 2026 03:49:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 120B0364
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 03DAD60D91
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tvfbppWsa9Y4 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 03:49:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 77BA860B20
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=d.haller@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=N+ZG15jX
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 77BA860B20
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YDoarzeMZKZ3TnEEU6ReokHeoV2Mqj+zx9fiHNS4vxw=;
 b=N+ZG15jX1yIiyM/i0AgR3cQII7IMevtajr3iVpgfkPyRklNNUZ6q6NZyowIL5MwtVgxSo6zSAor3gxlnQcfFbKCwS7RrCQrl0huw/VKY32KNQk0cNxViDVPc6VuWCkbIJKYtCkUYZQI0sE0+pDG3WSWDAaD5KWb2UqCfWf7UhrXk/qAy/LQZA49ZVePhdYe0xouICbsnN5pcoCC6qqdUyFHFyg3h2D3SdF/dgBce0a5JnYLgwC39MjPfklhmwScEepJIQ108be1mkqDiceQvIkypJSsWJZev+MRI7oBbm7qYfNcdzy4pAUkAcWnsxWsZzBUxRtq4Vw5jWpPjyWGO4w==
Received: from AM9P195CA0010.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:21f::15)
 by PAXP195MB1512.EURP195.PROD.OUTLOOK.COM (2603:10a6:102:274::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 03:49:18 +0000
Received: from AM1PEPF000C1AD6.eurprd02.prod.outlook.com
 (2603:10a6:20b:21f:cafe::4) by AM9P195CA0010.outlook.office365.com
 (2603:10a6:20b:21f::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 03:49:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 AM1PEPF000C1AD6.mail.protection.outlook.com (10.167.242.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:49:18 +0000
Received: from lws-haller-privat.attlocal.net (172.25.39.212) by
 Postix.phytec.de (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 04:49:17 +0100
From: Dominik Haller <d.haller@phytec.de>
To: Wadim Egorov <w.egorov@phytec.de>, Tom Rini <trini@konsulko.com>
CC: <upstream@lists.phytec.de>, <u-boot@lists.u-boot-project.org>, "Dominik
 Haller" <d.haller@phytec.de>
Subject: [PATCH v2 1/6] board: phytec: k3: Make k3_ddrss_patch SoC agnostic
Date: Tue, 15 Dec 2026 19:48:51 -0800
Message-ID: <20261216034901.744538-2-d.haller@phytec.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216034901.744538-1-d.haller@phytec.de>
References: <20261216034901.744538-1-d.haller@phytec.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD6:EE_|PAXP195MB1512:EE_
X-MS-Office365-Filtering-Correlation-Id: e27976e1-4462-4f1c-f0d5-08df5b279000
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|1800799024|23010399003|11063799006|5023799004|56012099006|22082099003|18002099003|10067099003|261026140227099003|261021121427099003|261028144727099003|261022105027099003|261009223027099003|261021123027099003|261102123227099003|261026121527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: kGX6LYr3sU8VZe0FxMNLFZ3YYAQ491Ddz1w9nbaJvwgG5NDhZU3RSm/MqH+inkN1rOA/YSrArS/FMKN4o+dz7qTqpVvLCP5l+yDUXXgFORTviJ5U9PdpJZqq1WYEZYNTWNFmyl+RiBCf43SSquXBcj0F84AG9/j68cPAe9zxzHNMxoy1jq1Hx582mwwOh6EzdmQNxXiUSCOqX29wgNI+8mHpjBDYt16tcYN7KgiyrRUQ2TmElKA4wkvWKlN97McMhm2NZUip/H9w1LvCcVFG52rooAUFveW623yY1SD7OQd8YC0vnw+m6grCoa5ELzirPblPq7OrYtnk+yQ+gbEvZqY5zg7X6za0Z+VKGnk/FLNBw/GuWZcYqsxPOeoUx0tLKPvPZRorAn5qV+BlK3CuXBL724DJH6dq0j1NQ6whtu/zLAa+hr/aCFLcmjmkDmqFscCixgmlPgv9kD6CHOo5KwUXi4osyVHpFIUXML8fOWbKMv7S6SbV85mOYuuam/AsaAw+9PSmj6s6D30Mw3ftY6itMqjGB7gCX3RlVFfyEfc81AZPhPxqyqPqSksKVdI6yvEsm06hMFMCXRrDskQL2Xsss3LkzjEw1qjBuCMsIPydX2JlLtW44D+/pmDNizBfWizw5+k37aY2eDAEP9ciL+qAMVXZIX7vfkog/eyAf9JbGrYgv+wiXPgqLYFBhv3DQ7EFJCpm42ULLyXUlT3TAA==
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(11063799006)(5023799004)(56012099006)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026121527099003)(261022075727099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Q6QTtd+5sFtWtZv8v5IQsRkPHqYVkjchJRfbFdwwC6P/RgxPoxsW2xf98pi5zzisxqQscru85jhxmneTSTWUh12MEFk8zA1BYWuwwV8OLFHAjUCZelNgl+fZyGx2fJgnO323/Z77uREtRrsubHq1nMnm4FSzvUWGzVUxyqm5Y5H0nbtDGAExLCmsMO0E5V40oHzMtC+NBxzhT1NaU8tT9vBIWMrbBRRFVqrtaDqiulOxcnEMHhS8YTaLzWpxXsijKIjk6JORbv9CvfOWd5L5DpjK87T1pw0zsrkkoMTYbfJpSWvN/+NQv/Aob/WcQuUma/Pbf2b206Qa7D683RGeSyJPGvGCba4WfA/mLHbyR/wPCXcqywjsN0eZmRTsvZOyBidnlNyQkuiC9ginkMo/PxRAhCggY2why33ZPz7DGDh98GI/cQZHUY9qB76njCYt
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:49:18.7275 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e27976e1-4462-4f1c-f0d5-08df5b279000
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD6.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXP195MB1512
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

k3_ddrss_patch is somewhat hard coded to support the phycore_am62x which
is using the ti,am64-ddrss memory controller.

Add the following changes to support the j721s2 dual ddr-controller:

- Instead of using static defines for the registers take the property count
  from the actual devicetree node and return -EINVAL in case the register
  is out of range
- Pass the controller node from board code instead of hard coding it here
- Ignore the msmc properties for single memory controller SoCs

Update the call for the phycore_am62x accordingly.

Signed-off-by: Dominik Haller <d.haller@phytec.de>
Reviewed-by: Wadim Egorov <w.egorov@phytec.de>
---
 board/phytec/common/k3/k3_ddrss_patch.c    | 135 +++++++++++++++------
 board/phytec/common/k3/k3_ddrss_patch.h    |  56 ++++++++-
 board/phytec/phycore_am62x/phycore-am62x.c |  15 ++-
 3 files changed, 159 insertions(+), 47 deletions(-)

diff --git a/board/phytec/common/k3/k3_ddrss_patch.c b/board/phytec/common/k3/k3_ddrss_patch.c
index 5afe5a20c7f3..8370a93c19c6 100644
--- a/board/phytec/common/k3/k3_ddrss_patch.c
+++ b/board/phytec/common/k3/k3_ddrss_patch.c
@@ -9,12 +9,6 @@
 #include <fdt_support.h>
 #include <linux/errno.h>
 
-#ifdef CONFIG_K3_AM64_DDRSS
-#define LPDDR4_INTR_CTL_REG_COUNT (423U)
-#define LPDDR4_INTR_PHY_INDEP_REG_COUNT (345U)
-#define LPDDR4_INTR_PHY_REG_COUNT (1406U)
-#endif
-
 static int fdt_setprop_inplace_idx_u32(void *fdt, int nodeoffset,
 				       const char *name, uint32_t idx, u32 val)
 {
@@ -25,45 +19,106 @@ static int fdt_setprop_inplace_idx_u32(void *fdt, int nodeoffset,
 						   sizeof(val));
 }
 
-int fdt_apply_ddrss_timings_patch(void *fdt, struct ddrss *ddrss)
+/*
+ * Patch a ti,*-data register array property of one DDR controller node
+ * with the given delta.
+ *
+ * Return: 0 on success, -ENOENT if the property is missing, -EINVAL if a
+ * register offset is out of range or a libfdt error code otherwise.
+ */
+static int fdt_patch_reg_array(void *fdt, int nodeoffset, const char *name,
+			       const struct ddr_reg *regs, u32 num)
+{
+	u32 count, i;
+	int len, ret;
+
+	/* Nothing to patch */
+	if (!regs || !num)
+		return 0;
+
+	if (!fdt_getprop(fdt, nodeoffset, name, &len))
+		return -ENOENT;
+
+	count = len / sizeof(u32);
+	for (i = 0; i < num; i++) {
+		if (regs[i].off >= count)
+			return -EINVAL;
+
+		ret = fdt_setprop_inplace_idx_u32(fdt, nodeoffset, name,
+						  regs[i].off, regs[i].val);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int fdt_apply_ddrss_controller_patch(void *fdt, int root_offset,
+					    const struct k3_ddrss_ctrl_patch *ctrl)
 {
-	int i, j;
+	int ctrl_offset = root_offset;
 	int ret;
-	int mem_offset;
 
-	mem_offset = fdt_path_offset(fdt, "/memorycontroller@f300000");
-	if (mem_offset < 0)
+	if (ctrl->name && *ctrl->name) {
+		ctrl_offset = fdt_subnode_offset(fdt, root_offset, ctrl->name);
+		if (ctrl_offset < 0)
+			return -ENODEV;
+	}
+
+	if (ctrl->ddrss) {
+		ret = fdt_patch_reg_array(fdt, ctrl_offset, "ti,ctl-data",
+					  ctrl->ddrss->ctl_regs,
+					  ctrl->ddrss->ctl_regs_num);
+		if (ret)
+			return ret;
+
+		ret = fdt_patch_reg_array(fdt, ctrl_offset, "ti,pi-data",
+					  ctrl->ddrss->pi_regs,
+					  ctrl->ddrss->pi_regs_num);
+		if (ret)
+			return ret;
+
+		ret = fdt_patch_reg_array(fdt, ctrl_offset, "ti,phy-data",
+					  ctrl->ddrss->phy_regs,
+					  ctrl->ddrss->phy_regs_num);
+		if (ret)
+			return ret;
+	}
+
+	/* ti,ddr-fhs-cnt is a per-controller property */
+	if (ctrl->fhs_cnt >= 0)
+		return fdt_setprop_inplace_u32(fdt, ctrl_offset, "ti,ddr-fhs-cnt",
+					       ctrl->fhs_cnt);
+
+	return 0;
+}
+
+int fdt_apply_ddrss_timings_patch(void *fdt, const char *node_path,
+				  const struct k3_ddrss_msmc_patch *msmc,
+				  const struct k3_ddrss_ctrl_patch *ctrls,
+				  int num_ctrls)
+{
+	int root_offset;
+	int ret;
+	int i;
+
+	root_offset = fdt_path_offset(fdt, node_path);
+	if (root_offset < 0)
 		return -ENODEV;
 
-	for (i = 0; i < LPDDR4_INTR_CTL_REG_COUNT; i++)
-		for (j = 0; j < ddrss->ctl_regs_num; j++)
-			if (i == ddrss->ctl_regs[j].off) {
-				ret = fdt_setprop_inplace_idx_u32(fdt,
-						mem_offset, "ti,ctl-data", i,
-						ddrss->ctl_regs[j].val);
-				if (ret)
-					return ret;
-			}
-
-	for (i = 0; i < LPDDR4_INTR_PHY_INDEP_REG_COUNT; i++)
-		for (j = 0; j < ddrss->pi_regs_num; j++)
-			if (i == ddrss->pi_regs[j].off) {
-				ret = fdt_setprop_inplace_idx_u32(fdt,
-						mem_offset, "ti,pi-data", i,
-						ddrss->pi_regs[j].val);
-				if (ret)
-					return ret;
-			}
-
-	for (i = 0; i < LPDDR4_INTR_PHY_REG_COUNT; i++)
-		for (j = 0; j < ddrss->phy_regs_num; j++)
-			if (i == ddrss->phy_regs[j].off) {
-				ret = fdt_setprop_inplace_idx_u32(fdt,
-						mem_offset, "ti,phy-data", i,
-						ddrss->phy_regs[j].val);
-				if (ret)
-					return ret;
-			}
+	if (msmc && msmc->intrlv_size >= 0) {
+		ret = fdt_setprop_inplace_u32(fdt, root_offset, "intrlv-size",
+					      msmc->intrlv_size);
+		if (ret)
+			return ret;
+	}
+
+	for (i = 0; i < num_ctrls; i++) {
+		ret = fdt_apply_ddrss_controller_patch(fdt, root_offset,
+						       &ctrls[i]);
+		if (ret)
+			return ret;
+	}
 
 	return 0;
 }
diff --git a/board/phytec/common/k3/k3_ddrss_patch.h b/board/phytec/common/k3/k3_ddrss_patch.h
index 0a47c85116af..c90425bf1037 100644
--- a/board/phytec/common/k3/k3_ddrss_patch.h
+++ b/board/phytec/common/k3/k3_ddrss_patch.h
@@ -23,6 +23,60 @@ struct ddrss {
 	u32 phy_regs_num;
 };
 
-int fdt_apply_ddrss_timings_patch(void *fdt, struct ddrss *ddrss);
+/**
+ * struct k3_ddrss_ctrl_patch - Timing delta for one DDR memory controller
+ *
+ * @name:	Name of the controller subnode below the node passed to
+ *		fdt_apply_ddrss_timings_patch(). NULL or an empty string
+ *		patches that node itself, covering SoCs with a single flat
+ *		DDR controller node (e.g. AM62x, memorycontroller@f300000).
+ * @ddrss:	Register deltas for ti,ctl-data, ti,pi-data and ti,phy-data.
+ *		NULL leaves the register arrays untouched.
+ * @fhs_cnt:	New value for ti,ddr-fhs-cnt. A negative value leaves the
+ *		property untouched.
+ */
+struct k3_ddrss_ctrl_patch {
+	const char *name;
+	struct ddrss *ddrss;
+	s32 fhs_cnt;
+};
+
+/**
+ * struct k3_ddrss_msmc_patch - Timing delta for the MSMC node
+ *
+ * Only used on SoCs with multiple DDR controllers below an MSMC node
+ * (e.g. J721S2).
+ *
+ * @intrlv_size:	New value for intrlv-size. A negative value leaves the
+ *			property untouched.
+ */
+struct k3_ddrss_msmc_patch {
+	s32 intrlv_size;
+};
+
+/**
+ * fdt_apply_ddrss_timings_patch() - Patch DDR timings in the devicetree
+ *
+ * Apply register and property deltas to the DDR controller node(s) prior to
+ * probing the DDRSS driver. The properties are patched in place, so their
+ * sizes must not change.
+ *
+ * @fdt:	Pointer to the devicetree blob
+ * @node_path:	Path of the DDR controller node (single controller SoCs) or
+ *		of the parent node holding the controller subnodes (e.g. the
+ *		MSMC node on J721S2)
+ * @msmc:	Delta for the parent node, may be NULL
+ * @ctrls:	Array of per-controller deltas
+ * @num_ctrls:	Number of entries in @ctrls
+ *
+ * Return: 0 on success, -ENODEV if @node_path or a controller subnode is
+ * not found, -ENOENT if a ti,*-data property is missing, -EINVAL if a
+ * register offset exceeds the size of its property or a libfdt error code
+ * otherwise.
+ */
+int fdt_apply_ddrss_timings_patch(void *fdt, const char *node_path,
+				  const struct k3_ddrss_msmc_patch *msmc,
+				  const struct k3_ddrss_ctrl_patch *ctrls,
+				  int num_ctrls);
 
 #endif /* K3_DDRSS_PATCH */
diff --git a/board/phytec/phycore_am62x/phycore-am62x.c b/board/phytec/phycore_am62x/phycore-am62x.c
index 376379767cfc..333c6874661b 100644
--- a/board/phytec/phycore_am62x/phycore-am62x.c
+++ b/board/phytec/phycore_am62x/phycore-am62x.c
@@ -142,31 +142,34 @@ int update_ddrss_timings(void)
 {
 	int ret;
 	u8 ram_size;
-	struct ddrss *ddr_patch = NULL;
+	struct k3_ddrss_ctrl_patch ctrl = {
+		.fhs_cnt = -1,
+	};
 	void *fdt = (void *)gd->fdt_blob;
 
 	ram_size = phytec_get_am62_ddr_size_default();
 	switch (ram_size) {
 	case EEPROM_RAM_SIZE_1GB:
-		ddr_patch = &phycore_ddrss_data[PHYCORE_1GB];
+		ctrl.ddrss = &phycore_ddrss_data[PHYCORE_1GB];
 		break;
 	case EEPROM_RAM_SIZE_2GB:
-		ddr_patch = NULL;
+		ctrl.ddrss = NULL;
 		break;
 	case EEPROM_RAM_SIZE_4GB:
-		ddr_patch = &phycore_ddrss_data[PHYCORE_4GB];
+		ctrl.ddrss = &phycore_ddrss_data[PHYCORE_4GB];
 		break;
 	default:
 		break;
 	}
 
 	/* Nothing to patch */
-	if (!ddr_patch)
+	if (!ctrl.ddrss)
 		return 0;
 
 	debug("Applying DDRSS timings patch for ram_size %d\n", ram_size);
 
-	ret = fdt_apply_ddrss_timings_patch(fdt, ddr_patch);
+	ret = fdt_apply_ddrss_timings_patch(fdt, "/memorycontroller@f300000",
+					    NULL, &ctrl, 1);
 	if (ret < 0) {
 		printf("Failed to apply ddrs timings patch %d\n", ret);
 		return ret;
-- 
2.43.0

