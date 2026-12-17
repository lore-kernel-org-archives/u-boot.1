Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08673606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nV3JCmP7;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=RU2AM8ys
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2FA6941056;
	Thu, 17 Dec 2026 12:45:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RnQdPNtXisV3; Thu, 17 Dec 2026 12:45:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 132C04104B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797511527;
	b=GI9a+aNd7EI6CYYs29mLePYVeSBohojo22A244ZtZ+WYPoPQzIbn9wPKtn6own5xmI7q
	 bS3WkuUJ0y6AyBLj6kRmhpyzFj1rom38+oPP22UvLttmtxFYd+QdbdvKJ7Qnhwr7AHvCt
	 tr5Ed9UMtCKgpx9PRgsDLE8GpHqnwRb39pQnq1a9TQ/ZMwjuWkxJAt2nlMDU06YRSvdgb
	 J8wGGLBUK/qIMlHfFmrCYyfJi7ASGtjHUAKWEzSePDlnWhhmGV1MUHq9Vw68UVyYqbGrV
	 GVyJdIZQy5m8BmUKESsEMm4bAIrYrPf5aoTkJJFSwZ88Blz1LgwuwSzoIKVppKd/BvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797511527;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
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
	bh=W4Ar2Z8XSIT6tNTfe1UYbbEL/eERQKZ9Pn61wUiF9II=;
	b=TT8Ma9vK7rva7V8O6xdXpR024fRjEkZ6cJ6JhSNFx1R5T1Ks7vcvOtcunnT5RMPxX5nb
	 RMRuGMS3+tFhT3qCIQC0qyUPX+zmihDpT1R+vcK5WCngfM1hkm8043uqpsOFVaAG12Roq
	 Oag5NaKzAYlS1vv8/IedfOw1rzRNri6jBUDdSYHJoQshNDXO2ok4uoMEfz8GiUiRjfJj1
	 ssJ/hZU8phBIM0BCs5GN7/C52d6/9uXlX6fMcrvtYhrFUrgdli+AMD6Y4xMje9e6dZdsn
	 +rXozDL+eN/noy3fPYSUJlci4xE4P7R6aqKylUzSZVRDFFLloS/LWUAnOmkD8TtdEqQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797511527;
	bh=W4Ar2Z8XSIT6tNTfe1UYbbEL/eERQKZ9Pn61wUiF9II=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nV3JCmP7EEWSNfSEe3yhv3487nAzad86Zg+w2DcnVbI2jpq9C6mdJR66I4S7lKNd+
	 NUHulrezZ32CSS00Rp81jxJfN12Ytjdl6V1TXX3g2xWx1vtQP55cj58jVIEGgFJvQQ
	 mCE7FXL5M9ELN/AKVDYmi+U8ZRqoH3Wau0jazOQEzw3t9zVabPBdjIk18x/4rvvngD
	 GTpluorH9Fqv9dqlQ7/scPPGzI8vcxKGgxSWTizGt+mIx8ah5cH/nrTLhFYByByMq3
	 Od/zhl6qniM0aURfDBJqWmywR4bTDp0ofEzsMGdRhxD0paC6MfCWyzLUxWUr/o+gdz
	 5mimbhG3PN3SQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 132C04104B;
	Thu, 17 Dec 2026 12:45:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E8BA41BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:45:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E465660F29
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:45:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P_viItPi6lC8 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:45:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3B6D66068F
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=RU2AM8ys
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3B6D66068F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W4Ar2Z8XSIT6tNTfe1UYbbEL/eERQKZ9Pn61wUiF9II=;
 b=RU2AM8ysR4rMbUZj3wPEaCeScrsvWt1sjixMaK7GCQjQx5YKSWQRIb35hfRSBRFKmXyup6p1tWWbDkhoqsoeA/1dhnTZfx158QCzA0U6LkSssUNKLm/w0cYM6QNpp6k787PXmFs8CObBJgT2Xha4of0/ICIFypKO82tL+IuRcms6iKGKAeGh5BzK2rYmibkCEBrUC+FmvnqgPbOgHpaCe5cL9yeRZNugViCTGfMHzsQ7t/gJM8wdIJ+OlqHJJV3OHmY+JNySh/iPV55QYO3E+yeUwB5s5J354dwGfcERJpX1eA8iUVnvIjfiML6yQJK8nj0X+qEcV9XwOKxkk2JWBQ==
Received: from PAZP264CA0110.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1ef::14)
 by AS2PR10MB7660.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:62c::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 12:45:18 +0000
Received: from AM7PEPF00000054.EURPRD83.prod.outlook.com
 (2603:10a6:102:1ef:cafe::55) by PAZP264CA0110.outlook.office365.com
 (2603:10a6:102:1ef::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 12:45:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM7PEPF00000054.mail.protection.outlook.com (10.167.242.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Thu, 17 Dec 2026 12:45:18 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 13:46:53 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 13:45:17 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Thu, 17 Dec 2026 13:45:14 +0100
Subject: [PATCH 2/2] doc: Update stm32mp1 board documentation for FWU partition
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-ostub-1906-v1-2-5604f12c9584@foss.st.com>
References: <20261217-ostub-1906-v1-0-5604f12c9584@foss.st.com>
In-Reply-To: <20261217-ostub-1906-v1-0-5604f12c9584@foss.st.com>
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, "Kamil
 Lulko" <kamil.lulko@gmail.com>, Dillon Min <dillon.minfei@gmail.com>, "Marek
 Vasut" <marek.vasut+renesas@mailbox.org>, Patrice Chotard
 <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM7PEPF00000054:EE_|AS2PR10MB7660:EE_
X-MS-Office365-Filtering-Correlation-Id: 38f68d44-a80c-4629-7b03-08df5c3b9b23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|82310400026|23010399003|1800799024|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: KJbR3rLoouO5MRcTelvP25ewa1nY72OAPmVd+pDFDNE4aWRmwifI7bbFuHP6WNvgh4onDuc7KBAYDJjCqa7UrG5Y4PRUEIPYtVwNmJVCxYme60N8Nc5xOaOourWn/8Ri385h1+2GJLnM20w9ptTbPouFStdPdo/HQaNahpbSni4OQip317ZLE7l9rktn1yXRpYLrEACVSQHCBkXzZfppM7LbXR6KIWZXSUiLrZDJ+WN0Q7HzWilaJLHa+G7xdlN1VyoZ9n/LsSZIu5P3jUa/w2sdbudW9MzmkvdptsoNSyZ9FBroMvjypnGQNOImvcItSpi4BkSVF+fBEjl1OfhjW1csUoMQx7z1RZcOpSYQgzbMVGBnl7FeYBGR4uvYVBhkFLe3MFT7euxjCBLqrvInF4RiqMH3+lIAMln1g/jl5HHJjnDVIr7WQTw1cJYcvmL9PO6teAU7WZoenb7rHHVojf0DdO7IxMCZ4HsXSWgamFJDZGM+n0WTvpT+jq250i5Xe9pt00HlOIZGV2UNvfLJ3AXrAS06OEoF7f9Ix3BlzZcAvSgMlGN6NIpThlmH89zPdqb9eB2TnZnWsdUeHa266OmfxDwBt7y2a3CHixkN8n/LCLMXsfgdgaekNaeArsTYRh+20Bl4GLfCEffkmdMFOc6cubQ+P5Knf9hudc7wA8cPdyJDBobVZ5wzjzu0ktCT
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(82310400026)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: r5Um5a8QVgruQ3QHBjiOb61beiZXNn+e24SnBNUTD+DwoLaJNdPJc7dyFi5PGItc0kpNzPhdeswXT5a0eSfd4masMy5a26Yz75P/aRxDnmJzfb2eLiTUTZGTLcjs12FiDtNJQFUMHr+3nXnzNd8nKDwDwZKyMmsH53GvgTMfumHPDldjIJyIXdsqBtVjDMsgLYiaONuEGIk9ZXLaGn7/PCD1lEbsapQbkF4gzzRdErbzJSaMBnthnO+WzH+J+GZF6eCrzruvkEy0zgRDypZdy7ApPuvx1cMCtcTdKz+urNFWzPArPRgG4GPK5//oSFLyZNIbPqItYqgthb4tZHv15pgUKUMzx45m099VEb1lJ0TiDCv6SDF1kRM/y/VLor6wBlfcX0FDzNKYnbMZnnycw2mxFOoW8e+I6+NgD2Ah9d1BeqFsT6MduQTMFfS9QKEm
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:45:18.4709 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 38f68d44-a80c-4629-7b03-08df5c3b9b23
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM7PEPF00000054.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7660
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

Update GPT partition when TF-A is compiled with FWU update support
(ie PSA_FWU_SUPPORT flag).

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 doc/board/st/stm32mp1.rst | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/doc/board/st/stm32mp1.rst b/doc/board/st/stm32mp1.rst
index 203843a274b..07a9dab4dc8 100644
--- a/doc/board/st/stm32mp1.rst
+++ b/doc/board/st/stm32mp1.rst
@@ -482,7 +482,30 @@ For TF-A_ with FIP support:
   | 4     | <any>  | <any>   | Rootfs                 |
   +-------+--------+---------+------------------------+
 
-or:
+For TF-A_ with FIP and FWU support (TF-A compiled with
+PSA_FWU_SUPPORT flag):
+
+  +-------+------------+---------+------------------------+
+  | *Num* |   *Name*   | *Size*  | *Content*              |
+  +=======+============+=========+========================+
+  | 1     |   fsbl1    | 256 KiB | TF-A_ BL2 (tf-a.stm32) |
+  +-------+------------+---------+------------------------+
+  | 2     |   fsbl2    | 256 KiB | TF-A_ BL2 (tf-a.stm32) |
+  +-------+------------+---------+------------------------+
+  | 3     | metadata1  | 256 KiB |                        |
+  +-------+------------+---------+------------------------+
+  | 4     | metadata1  | 256 KiB |                        |
+  +-------+------------+---------+------------------------+
+  | 5     |   fip-a    |   4 MiB | fip.bin                |
+  +-------+------------+---------+------------------------+
+  | 6     |   fip-b    |   4 MiB | fip.bin                |
+  +-------+------------+---------+------------------------+
+  | 7     | u-boot-env |  512 KiB|                        |
+  +-------+------------+---------+------------------------+
+  | 8     |   <any>    |  <any>  | Rootfs                 |
+  +-------+------------+---------+------------------------+
+
+For TF-A_ without FIP support:
 
   +-------+--------+---------+------------------------+------------------------+
   | *Num* | *Name* | *Size*  | *Trusted boot content* | *Basic boot content*   |

-- 
2.43.0

