Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393EC606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xcn1umte;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=XG/XDPwJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B789260906;
	Tue,  1 Dec 2026 14:31:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pzl6--w-EFbO; Tue,  1 Dec 2026 14:31:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 15182608F6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135509;
	b=VhNDApTXuj4zKRFPURhS7pMGsI8xE8y2L5SB8PjjfH3dv4o7U2AAG59B+8YGDjzX4LSI
	 gRCttrfE2Mhq8wgM9NcVE3S5oZ3a17CXV3K+TXc7z6k1s3ac+3F0c2jiGWiUae6bQ3iUQ
	 2iKlP+A7HVrI52KV8oPFhXGwyiknf/fOCQiTA/8Gi/egqODdU2gZ0GHOeCscziaD4D0rs
	 fOUBxZh+ga6XuwV1gUcxjmX+M0jVycYn2GNfVZnMtTR6iuB7CLU5Y5oWP/9+nya7RHadq
	 17HvgxjP1mvw31yVUufBZogFnjVgwX5El200F8ryKRBE5yLY4nZlt8099erE/gvR8ig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135509;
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
	bh=0aNWsvCjpY648lL5r5V4/PIb2es/13VHrnMyrYPCRTM=;
	b=jfiLuEI/1TDggeWP55a1x34M2DBQ8XV12/XoXv5mGAgtFHikyHwsdwbNbdw0tqwAKzXe
	 w5g907IfBn60HmW+IOYEt+MyU6nfxBSfiWPEmeUYLwItGaiE4oZIH30PfKlA9HS3v8uia
	 uagwYefXGMy/x/GyGInl8Mkf02haxf82NgVyoloVZW7AgUuwdscYICpJZDVsTYkmDVe8I
	 vJ7Tvwt5a0N4IXHD0K6FX3061ho4Vl1kSlXIkRzmo7Rq025hKgum6IlHEpwkgjHxYg4gp
	 EM/NMSdJ339gXlZS10jNXosdpR28O9ORIne0N2ZfS+AUceH/CdrP6+MsNInYMY7TC8A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796135509;
	bh=0aNWsvCjpY648lL5r5V4/PIb2es/13VHrnMyrYPCRTM=;
	h=From:Date:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=xcn1umteR6Zqrt8pDGvuVYEMab519+6Di7SzeeoXvorcmuRVm8z3VjcLLNWMXfvUk
	 Zdgl5fDkCvhXSPxKzuEj+r92f5oSuFiGT+T55T/oW4wR6ZxWlQh1+mNKg2qkDbCraY
	 gnGr9NwKkHw7p+GMJNoTm4g4uHNbz9u6q9DZkT7zZPd2r3ejlIebWVMbysCWu2rhbC
	 2IYUkmCulJwXCODUxI6YPn/pBz1Y7qup5jO9lodkEEtvbBkoBBegCNzBUYUO3EzhaZ
	 rBChgPBEU6EihaEeWHrYsF4wKS2heIKfrX+sQxdk4aW4V+xafMH9hmTAwiaTTbOWXm
	 3Bd/gLiyr4VOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 15182608F6;
	Tue,  1 Dec 2026 14:31:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4EA3649E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:31:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3525F406FC
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:31:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JSgtLHpNiTt7 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:31:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 74B7B40704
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
 header.s=selector2 header.b=XG/XDPwJ
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 74B7B40704
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0aNWsvCjpY648lL5r5V4/PIb2es/13VHrnMyrYPCRTM=;
 b=XG/XDPwJuMRMHT9v0fz8nk3MNPS93Xm9YTP6NRldGSos3U+MRB7yI/cIerWjhrWffSLKOvZqc5z3nrOscvpNswLxUS+Qn6xl3uONeq2SQaDwQenr2qXf75p7QXpZO5ztMWxSpWRVYMIKdJ9J64CidFo31pRulLG3CAnugZCGdSwjoY4v1uNZWA0c1Kjif0QvUNOEuQ3MMpSpAjmjhQO9z3sUiI1Fmwsfgp5P3nWY0PHT0sun7lI1SGE2IWb/jEGLpvzoy9qPcbVpYkyxLZlRHAXyc2pe7HBhwtpgPWisO38UrPhFGvPr+hLCERpB5GmCxL0XQfwCrjCekPHGU3iBhg==
Received: from AS4P195CA0005.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:5e2::14)
 by DU0PR10MB7567.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:401::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:31:33 +0000
Received: from AMS0EPF00000566.eurprd02.prod.outlook.com
 (2603:10a6:20b:5e2:cafe::24) by AS4P195CA0005.outlook.office365.com
 (2603:10a6:20b:5e2::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 14:31:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS0EPF00000566.mail.protection.outlook.com (10.167.242.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 14:31:32 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 15:32:37 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 15:31:31 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 1 Dec 2026 15:31:28 +0100
Subject: [PATCH] clk: clk-uclass: check parent device UCLASS_CLK before
 retrieving clock pointer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-upstream_clk_uclass_update-v1-1-328ea7b8ff21@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAEDaDmsC/yXMwQoCIRQF0F8Z3jpBhYnqVyLkqbeypkl8GsEw/
 57V8mzOQoKSIHQYFip4JUnPucNsBgpXni9QKXaT1XZrrDaqZakF/HBhursWJhZxLUeuUNHr0e9
 t5B1APcgF5/T+5cfT39L8DaF+R1rXDy33MGF+AAAA
X-Change-ID: 20261201-upstream_clk_uclass_update-db05b92da8ee
To: <u-boot@lists.u-boot-project.org>
CC: Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Gabriel FERNANDEZ <gabriel.fernandez@st.com>, "Markus Schneider-Pargmann
 (TI)" <msp@baylibre.com>, Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS0EPF00000566:EE_|DU0PR10MB7567:EE_
X-MS-Office365-Filtering-Correlation-Id: acf0eac7-18ba-47e1-eae4-08df4fb7cbb8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|376014|82310400026|56012099006|10067099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Xf4T/P5sZrnv0AH7M+CE75+gwHvL8tktTfZxz2AIEH+bTM3DxOT0xkuKYgVCypF/Oik1n/fZhkx1LVaCfVyn39qR0CnRApZgNAv5sCeUGb1SkP+91TRFS3F+miQC0nraTpeuNUBks1mW/6XYlcqM9hqyDZvXA5Lo9KK2ucExqjQgo4vamymYllyBejcKm5BE8+Ijd+P3Gv0f30V+C8fmBiexjsBOBObzUtrYdCP6x4UBsjG+ds3yZHi3qBQPWvQwiVqQmOzJfrYnMQPBRsfujRjxMh28oLCdPcS7z5NyuNEypHrCS2MIOjW+q+XTnwcnRHJxaLwRCvTGCtvBAsN9K5WADUNcwDohBEjwThes7YeTKkGEpRoRjq9n7zPTy+kTuPGb11wmOl3rbT7z1inH8KRJnRfn9KmgCFOYzXBKAEXccxMEPVTZZFhImzUUfKxPhLDNJRgZHW6PAWMoX0WjziYXCcC88lVcccsmU1jnM9Td2d63YAwFn2Wl+nqduA8vloVeNwLKDGTkdvfxaso9QWplt4rTAVljbDVZMUMqCzl9g/cx8ZLHDDUNC88EUC47vvPgAOibZ0eEH6bWvEkRx7zaBANgrCwzcpb4qnyrEjLvBVmF0sxLXTKEAMC+/L61gAPRTOzhoJm6Mlnwhas9zHGvw+IDUA8lCxjBufXFhp6+Md+Akei61T5lA4oKMIMWILQoeDxnul3xXzzPbIes9g==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(56012099006)(10067099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4eBAr2VgOHxygEax7kljpzni/fac0NYSSlMjnhzARg4TB7vWjWX9FnxGRSfto1t+udgdsyzQK0Sb7eq396H8d3sJ7/FxIGOM60Boq/ND1OJyF5FnOKrXJBPuiACK4XU68d93lyE62KXLy7gGoI6FHVK91yGCTdkN3xEx97z8mEwCkSwnGnJrlq56emIcP4ue1cLkmc++lDBvX5MU8FpUt2jDwUsE7icsPEAqz1uTWdpvVetGM3P6qsIItZ1yKw6gRf8rlH/6S062T0VTFpIfxLlBgJkqKUZSH90T+i30J27OQ3PFNZEgbEDGrZkgcanPg9MX+agXAqeNfJpAPkYggQOO3CxmDsOLrcwgWVtEZrHGoC7Ht3NpoJer/ZJay+hvjAenRuEkdByWd0KROtJmP6Pp2ww18nUrypNeW8wydSghHL6ngBT2EsrMUOvm1AgT
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:31:32.4614 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: acf0eac7-18ba-47e1-eae4-08df4fb7cbb8
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS0EPF00000566.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB7567
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gabriel FERNANDEZ <gabriel.fernandez@st.com>

Ensure the parent device is checked for UCLASS_CLK before retrieving its
clock pointer.
This fixes missing clocks in the clock dump caused by invalid parent
devices.

Signed-off-by: Gabriel FERNANDEZ <gabriel.fernandez@st.com>
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/clk/clk-uclass.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
index 0069ce9a887..9aafdc8b9e3 100644
--- a/drivers/clk/clk-uclass.c
+++ b/drivers/clk/clk-uclass.c
@@ -517,6 +517,10 @@ struct clk *clk_get_parent(struct clk *clk)
 	pdev = dev_get_parent(clk->dev);
 	if (!pdev)
 		return ERR_PTR(-ENODEV);
+
+	if (device_get_uclass_id(pdev) != UCLASS_CLK)
+		return ERR_PTR(-ENODEV);
+
 	pclk = dev_get_clk_ptr(pdev);
 	if (!pclk)
 		return ERR_PTR(-ENODEV);

---
base-commit: 42680af8d15bb49201b298ab5f62058051c13083
change-id: 20261201-upstream_clk_uclass_update-db05b92da8ee

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

