Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87858606A336
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0FjSGkHc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 64FEF60F72;
	Thu, 17 Dec 2026 18:53:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EOXkVasZc2jX; Thu, 17 Dec 2026 18:53:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8197460F92
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533587;
	b=s78lbWBGXAzr9YSFk5aZU4Xl/7FUxqYo5U5uTjQKwz6FKnGqZHiii2EuaewGPJ45tVX+
	 9KRFheJMJM6PlEaVciLQBtvhLK/xTz34669+AMQa54bjZiE743w7oui75ZeYwRjmnluTE
	 bRiNyae6yXvXyB7tETFANFXTUqTmr6NDUJAYuV9L/Lkn3bv5XnYBo8oP4dHX3trgaTelj
	 SPVn541PWGtFDEEpExhzHks8w2pspNhPdSHEWlz7iNEt3EZZVlIgVodW12cPupR4/fw6f
	 evPBzv8kE2+8/d9ETBv0NJJZc2zpsSmvNaASbcLAFzgSqWqujBuT4m5Xsx4SwbG6MLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533587;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=++fqK9MVGpHs6ixw4t/KSDbqVr/7JEL18yGg8YKunak=;
	b=gd+wKmyOW3H6gH9tjz3muosmZvSRcoLNiePsaLNUeXWe1JACr95TFxUAxPLJIWxQimIX
	 cEC6amfOZmFMJhPSxnB0ypvO/M1yhca0XDGe5hNCYbcc0DWPiU7Uog6fzrHexLxyxKO+S
	 7Z7hWz8Tp7UQIPhxWrI8T2WZ3DrHwIgXI2hagcAAHId793rGiBb/wtXvN7rmWktmVmQee
	 HnGnoS3qVs6pS41N9lF+f1vG7v9hWrd5QVOpFiQdlNgScTofbFsAP9U6DUJbM3BAqff6g
	 9/xkbmltHYkGwEj2U/GMEXGsEeeA28yw4ULJleYpsAwDzoBQjnyo9kH87IYdoeWudtg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533587;
	bh=++fqK9MVGpHs6ixw4t/KSDbqVr/7JEL18yGg8YKunak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0FjSGkHca2enCFVd6KXx0gn9ueDblR2qh/U69WqPOU6vZoYpSsuCQoLReVv1ahW6e
	 zqqBwuUXfRO2VdQo4l/NqjYxo5CgAkmoDay9ZtCJZm/DrhaHZzMDXpQfZwERFiRlBF
	 YkRBnVaR6sAFXGIJh9b1SsudntNcCQn9MsJhXhdNbHbnafJZMgDdsmcNwvKmANnRzt
	 ff/RRGEKfbbNCABf+QotEeQH/UtsbwunGo8lq9+tYGLf7cS3JpIPAKmC0RLfzpLE4c
	 VYAwykqSkl+lfc7KqjYOMbpeIjgSmtgqn9ewtA0XbqGy1YpJutSgvilne4stMDiJO0
	 hsV7oQbVx261g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8197460F92;
	Thu, 17 Dec 2026 18:53:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 37EC2C6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:53:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2969240344
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:53:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K5GwEi22YfeO for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:53:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 947394008F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70f;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070f.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 947394008F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:53:02 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0695.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Thu, 17 Dec
 2026 18:52:58 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 18:52:58 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 1/2] ufs: Add descriptor writes and read the geometry
 descriptor
Date: Fri, 18 Dec 2026 02:52:38 +0800
Message-ID: <20261217185239.974023-2-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217185239.974023-1-joshua.yeong@starfivetech.com>
References: <20261217185239.974023-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0034.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::12) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0695:EE_
X-MS-Office365-Filtering-Correlation-Id: 84fb6b69-5d1f-4823-5b43-08df5c6ef780
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|52116014|376014|22082099003|18002099003|38350700014|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: DKja5WfPj1F+UoOLdEE9DyEKdaHNBBsr1Jxhe8tNQFVvWU5C8PSHQeZrmnSax02iGGhWzq3fANtaQcJ8d+au0wt/cZa3+jXtCSmXPNg5O+4m2V5b/nTTf0eT0tNhiB+hWkY3ucQwh80PZobQjnPMhYKl95sk6nfQNjYxIWYqGE15GoMWbZIN9Ah9sCcgNLJgPL3Y4gNsxihc2XSu4k2lzqr0tc/0VK0wuQVeFzBMQQgzqAewghlbROtsF6kgegPNJ+wP7LMZrNL6eVVh2S2lX0v3a6b1bmf2/FjKWBsiCCKEGkAqe8ty7x3wxG1E0PFA3w0l9QaJBbUVq0zLDivFLgbsNZaNQvsOttCdgOqgOWz42cB+/x9mXMzARGWNqHjKCKmzdms4kpk5pB3Stls+JYZ7Wq0w4zOcsOgNqG5tDIXPNck39FGpcxMr6EK8r3tRcIE28anLxrO2SaSkXxOfR58HpORFJqxcwKOmRHNYEKFJc3tsHVaoGirmlha3y4OOGfUlwmM+zteGhTvaC1776D1aaEoygAe84wSgE+HKvB7X92LG69QS9wfzGLw02LnV
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?t8uUi+Lm3mHC/0ZicO3LrZgsRIntjgM6vn0PJCMmnd0rY79n04LaDXxAYwy8?=
 =?us-ascii?Q?b526x1Fnw6Hj8geqjjmwl+9u7CM7glAw7icG7uQ2xAHj3RTPjXGCJjvHRIeU?=
 =?us-ascii?Q?ods+PZGfEr72yAAGY2PwgO4SM+gbhnVedjRnu4wnLAcnWTUXL8E2BZOV5d7J?=
 =?us-ascii?Q?s+h5YztzDsKdDXz3sy3ZCksjFdHuCUnb2YDepS6E+T/rOECUcLRtSUi/vQfw?=
 =?us-ascii?Q?AstkF21iW0EFMeeX24o+rgecMYlOT/GEFJEBQ1CiQgQW50H+4J2tk1Szh96m?=
 =?us-ascii?Q?vHi5JvbINv2cl3gtks3XIqAlOVZfGivcTtgZbsB2WZgzBXXflkc2wB/EKYoz?=
 =?us-ascii?Q?YsMKQyJ73uOKt1MCjVTnJDAPnypSMeEqIvtdxFq8dVE0zY1gRRAIanJHGQ24?=
 =?us-ascii?Q?Hn5HFDKUJoKO1ZFeC4cR913k7c7AH0G2/wbIapYACx5DY2hlHq5KohMSEv2N?=
 =?us-ascii?Q?YDkfZbQ5Z9AkTotz9Wwy6qEzbntk3qdaaqVrv3/t2ioqn4wU77lEUeKY3f94?=
 =?us-ascii?Q?ODGQIv1S4+PtxhQq2sa6taOI64Om4NYR/YlGjXnA8v1QU9EsQ6/9wUoc4EJ2?=
 =?us-ascii?Q?RX0pcvS5a+pyl4X4WnyinYcaYzamMELLU/7VsRPcBwWiJkPiDDOv/rlPazfW?=
 =?us-ascii?Q?6iBgGH+jGCvJtjfRla0ztWmqwCj2SUY0Q8oMLloFT00MCZCEkA4xU+PZZmI5?=
 =?us-ascii?Q?PKNK2Dy67eXi1PwZWTXKs03nCvDtaCR1j030JJYspYuisE0K5ueySwLi+o9y?=
 =?us-ascii?Q?wbhxinxANeItFOB/CBjVfdkXflCYU5MuzXdl+RNhm4QtD+ET0sp4s/RS4CXW?=
 =?us-ascii?Q?W70+2KVxbQBc8/AKdFr9AXmk/1t2hzOlwzTaxhuNIY/q284dxwfY0LPVgvVp?=
 =?us-ascii?Q?aj1A8RV67wIRBO2E4VyEVYppzcLOs0BMSK423fSWrOgi0X37NbRkHWea6Lrd?=
 =?us-ascii?Q?B2SsdR/sbnnhkw/TMsMTBLGhdslqylyVTN9KkHkJm0EYyaqelkcxxiYAZ+/7?=
 =?us-ascii?Q?8e3vGgEdFJsTkPeA/90o9ClQyizt4kAyXqD3RBlPemWZEpj1VdvQoyVLn2lL?=
 =?us-ascii?Q?kUqUWQl3wFD2mJ/zv1CfCsz8zdwMRPQvSX+WtjFxUqRppSYmjBoYs4D/QotI?=
 =?us-ascii?Q?zpZCRIBAJR4JRjr/cAYKsxUJ21kwaNkIyfvHWLBemdqFELqrYMTL6UC4x5AL?=
 =?us-ascii?Q?rL7XXkw2pGP0nid9qoQWzaCqw5vgIOONGeKCbFe9bdbHul7d0b3/3GnUv5c2?=
 =?us-ascii?Q?vijmERe1ynmR3LMxHHUf1iDuGf8D19/TXiJSER73Edu5xaKM+j5GYx2dr1bv?=
 =?us-ascii?Q?BeZJ2Qs44BhM+y3V8Dpnbjhu6QUAsVzN6A8ooTbsw0icHm0HXYsi6mCsckwC?=
 =?us-ascii?Q?t6OFItKZ5rU8D6WU04FzfOyo4OCw1JBMhHK9xvVntKj65Ks6hNeNnsXSw9K5?=
 =?us-ascii?Q?dKs9cSfpOFQBPjd/rpvrZQ4Di76/e02WdBPvobDEn5wTSbkW3Lrw6ylZTqmL?=
 =?us-ascii?Q?go2mAwtpmnPIvA6B+GzjYzpdzMiRSA0hvNMaHW1ZDuvCeVZAler2rS9X4LIj?=
 =?us-ascii?Q?iGEmnSw04hgJyXGhpt3edfnkFoNsQgVdHC3bePYddCXVsZUioOiUU5n+CnJJ?=
 =?us-ascii?Q?/pbjnAFA0A/i5pALQiP2QPjixZbweBFwK+swuHn+UR0f/Dr402H6dg+s556y?=
 =?us-ascii?Q?vsx+pRBSoTUrZD7UERgmjBE96wHVKYvxjw0w1GEUq6TmphblU771KUXwnvr1?=
 =?us-ascii?Q?BULqKqAprtqI7ShAscetNqYK5lxN0W0=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 84fb6b69-5d1f-4823-5b43-08df5c6ef780
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:52:58.0052 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sUnyLY9A+8dnQQEIKJZvBSEV+P5mCP5HsyRF3Qk4jr0A7Ovgcex/1NntcjG9EPtNKsgXb+MGf7a2T4KsspuNxQ2jfQEPb0AFCSKf9qABTOA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0695
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The UFS core can read descriptors but not write them, and it never
reads the geometry descriptor. Changing a device's logical unit layout
needs both: the layout is in the configuration descriptor, which is
changed with WRITE DESCRIPTOR, and the geometry descriptor says how
many logical units the device supports and what its raw capacity is.

Add ufshcd_write_desc_param(), the counterpart of
ufshcd_read_desc_param(), for use within drivers/ufs. Read the
geometry descriptor at probe and keep bMaxNumberLU (8 or 32 logical
units) and qTotalRawDeviceCapacity in struct ufs_hba. A device whose
geometry descriptor cannot be read now fails to probe.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/ufs/ufs-uclass.c | 68 ++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufs.h        | 44 ++++++++++++++++++++++++++
 2 files changed, 112 insertions(+)

diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 4745283b259..5d9359b60a9 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -24,6 +24,7 @@
 #include <ufs.h>
 #include <asm/io.h>
 #include <asm/dma-mapping.h>
+#include <asm/unaligned.h>
 #include <linux/bitops.h>
 #include <linux/delay.h>
 #include <linux/dma-mapping.h>
@@ -1454,6 +1455,31 @@ static int ufshcd_map_desc_id_to_length(struct ufs_hba *hba, enum desc_idn desc_
 	return 0;
 }
 
+/**
+ * ufshcd_write_desc_param - write the specified descriptor parameter
+ *
+ */
+int ufshcd_write_desc_param(struct ufs_hba *hba, enum desc_idn desc_id,
+			    int desc_index, u8 param_offset,
+			    u8 *param_write_buf, int param_size)
+{
+	int ret;
+
+	/* Safety check */
+	if (desc_id >= QUERY_DESC_IDN_MAX || !param_size || !param_write_buf)
+		return -EINVAL;
+
+	ret = ufshcd_query_descriptor_retry(hba, UPIU_QUERY_OPCODE_WRITE_DESC,
+					    desc_id, desc_index, param_offset,
+					    param_write_buf, &param_size);
+
+	if (ret)
+		dev_err(hba->dev, "%s: Failed writing descriptor. desc_id %d, desc_index %d, param_offset %d, param_size %d, ret %d\n",
+			__func__, desc_id, desc_index, param_offset, param_size, ret);
+
+	return ret;
+}
+
 /**
  * ufshcd_read_desc_param - read the specified descriptor parameter
  *
@@ -1718,6 +1744,11 @@ static int ufshcd_read_device_desc(struct ufs_hba *hba, u8 *buf, u32 size)
 	return ufshcd_read_desc(hba, QUERY_DESC_IDN_DEVICE, 0, buf, size);
 }
 
+static int ufshcd_read_geometry_desc(struct ufs_hba *hba, u8 *buf, u32 size)
+{
+	return ufshcd_read_desc(hba, QUERY_DESC_IDN_GEOMETRY, 0, buf, size);
+}
+
 /**
  * ufshcd_read_string_desc - read string descriptor
  *
@@ -1925,6 +1956,35 @@ out:
 	return err;
 }
 
+static int ufs_get_geometry_desc(struct ufs_hba *hba)
+{
+	int err;
+	size_t buff_len;
+	u8 *desc_buf;
+
+	buff_len = max_t(size_t, hba->desc_size.geom_desc,
+			 QUERY_DESC_MAX_SIZE + 1);
+	desc_buf = kmalloc(buff_len, GFP_KERNEL);
+	if (!desc_buf) {
+		err = -ENOMEM;
+		goto out;
+	}
+
+	err = ufshcd_read_geometry_desc(hba, desc_buf, hba->desc_size.geom_desc);
+	if (err) {
+		dev_err(hba->dev, "%s: Failed reading Geometry Desc. err = %d\n",
+			__func__, err);
+		goto out;
+	}
+
+	hba->max_num_lus = desc_buf[UFS_GEOMETRY_MAX_NUMBER_LU] ? 32 : 8;
+	hba->total_raw_dev_cap =
+		get_unaligned_be64(&desc_buf[UFS_GEOMETRY_TOTAL_RAW_DEVICE_CAPACITY]) << 9;
+out:
+	kfree(desc_buf);
+	return err;
+}
+
 /**
  * ufshcd_get_max_pwr_mode - reads the max power mode negotiated with device
  */
@@ -2154,6 +2214,14 @@ static int ufs_start(struct ufs_hba *hba)
 
 	ufshcd_set_dev_ref_clk(hba);
 
+	ret = ufs_get_geometry_desc(hba);
+	if (ret) {
+		dev_err(hba->dev, "%s: Failed getting geometry descriptor. err = %d\n",
+			__func__, ret);
+
+		return ret;
+	}
+
 	if (ufshcd_get_max_pwr_mode(hba)) {
 		dev_err(hba->dev,
 			"%s: Failed getting max supported power mode\n",
diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
index 0f6c93fbce7..68b88986663 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -396,6 +396,44 @@ enum device_desc_param {
 	DEVICE_DESC_PARAM_PRDCT_REV		= 0x2A,
 };
 
+/* Geometry descriptor parameters offsets in bytes */
+enum ufs_geometry_desc_offsets {
+	UFS_GEOMETRY_LENGTH				= 0x00,
+	UFS_GEOMETRY_DESCRIPTOR_IDN			= 0x01,
+	UFS_GEOMETRY_MEDIA_TECHNOLOGY			= 0x02,
+	UFS_GEOMETRY_SERVED_03				= 0x03,
+	UFS_GEOMETRY_TOTAL_RAW_DEVICE_CAPACITY		= 0x04,
+	UFS_GEOMETRY_MAX_NUMBER_LU			= 0x0C,
+	UFS_GEOMETRY_SEGMENT_SIZE			= 0x0D,
+	UFS_GEOMETRY_ALLOCATION_UNIT_SIZE		= 0x11,
+	UFS_GEOMETRY_MIN_ADDR_BLOCK_SIZE		= 0x12,
+	UFS_GEOMETRY_OPTIMAL_READ_BLOCK_SIZE		= 0x13,
+	UFS_GEOMETRY_OPTIMAL_WRITE_BLOCK_SIZE		= 0x14,
+	UFS_GEOMETRY_MAX_IN_BUFFER_SIZE			= 0x15,
+	UFS_GEOMETRY_MAX_OUT_BUFFER_SIZE		= 0x16,
+	UFS_GEOMETRY_RPMB_READ_WRITE_SIZE		= 0x17,
+	UFS_GEOMETRY_DYNAMIC_CAPACITY_RESOURCE_POLICY	= 0x18,
+	UFS_GEOMETRY_DATA_ORDERING			= 0x19,
+	UFS_GEOMETRY_MAX_CONTEXT_ID_NUMBER		= 0x1A,
+	UFS_GEOMETRY_SYS_DATA_TAG_UNIT_SIZE		= 0x1B,
+	UFS_GEOMETRY_SYS_DATA_TAG_RES_SIZE		= 0x1C,
+	UFS_GEOMETRY_SUPPORTED_SEC_R_TYPES		= 0x1D,
+	UFS_GEOMETRY_SUPPORTED_MEMORY_TYPES		= 0x1E,
+	UFS_GEOMETRY_SYSTEM_CODE_MAX_N_ALLOCU		= 0x20,
+	UFS_GEOMETRY_SYSTEM_CODE_CAP_ADJ_FAC		= 0x24,
+	UFS_GEOMETRY_NON_PERSIST_MAX_N_ALLOCU		= 0x26,
+	UFS_GEOMETRY_NON_PERSIST_CAP_ADJ_FAC		= 0x2A,
+	UFS_GEOMETRY_ENHANCED1_MAX_N_ALLOCU		= 0x2C,
+	UFS_GEOMETRY_ENHANCED1_CAP_ADJ_FAC		= 0x30,
+	UFS_GEOMETRY_ENHANCED2_MAX_N_ALLOCU		= 0x32,
+	UFS_GEOMETRY_ENHANCED2_CAP_ADJ_FAC		= 0x36,
+	UFS_GEOMETRY_ENHANCED3_MAX_N_ALLOCU		= 0x38,
+	UFS_GEOMETRY_ENHANCED3_CAP_ADJ_FAC		= 0x3C,
+	UFS_GEOMETRY_ENHANCED4_MAX_N_ALLOCU		= 0x3E,
+	UFS_GEOMETRY_ENHANCED4_CAP_ADJ_FAC		= 0x42,
+	UFS_GEOMETRY_OPTIMAL_LOGICAL_BLOCK_SIZE		= 0x44
+};
+
 struct ufs_hba;
 
 enum {
@@ -702,6 +740,8 @@ struct ufs_hba {
 	u32			version;
 	u32			intr_mask;
 	enum ufshcd_quirks	quirks;
+	u32			max_num_lus;
+	u64			total_raw_dev_cap;
 
 	/* Virtual memory reference */
 	struct utp_transfer_cmd_desc *ucdl;
@@ -809,4 +849,8 @@ static inline void ufshcd_rmwl(struct ufs_hba *hba, u32 mask, u32 val, u32 reg)
 
 int ufshcd_probe(struct udevice *dev, struct ufs_hba_ops *hba_ops);
 
+int ufshcd_write_desc_param(struct ufs_hba *hba, enum desc_idn desc_id,
+			    int desc_index, u8 param_offset,
+			    u8 *param_write_buf, int param_size);
+
 #endif
-- 
2.43.0

