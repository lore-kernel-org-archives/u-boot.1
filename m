Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF00606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 09:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KajF1qju;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FrC62/3w
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 59C5D40F22;
	Wed, 16 Dec 2026 09:46:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zVCzB1V-bu2F; Wed, 16 Dec 2026 09:46:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0150240F11
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797414392;
	b=K6UUeYGvOussxUJeEgn8Oq75LSxnJfQ9NrOx1RC93pHlMM2knp6GEGhQtDCa+If4uHkX
	 J6f/oQAJb6YBJ9MszHDMtiiLIOX5SnZ5HPWCUpJyiyfeR/yFygf0SFlNdc+/GGBK6eNI3
	 ZxGu6cMD7fc6CD0WyzYnrdFZALIjeqv+y+DP4+/CZn5UOrne5jAr9xXtkvoCVP2dnqimh
	 QeQr5Veas+b0/1/nzvZBbZ/nlHbUbI22aCwbcC+1y5O/ZX+j2VHGuKNY0gfrOyf7Ar3vJ
	 OopMqe0UatV1CyG+5UdLMFhojcacY5U0jffinPVCz3YBuod/GyWjkebIBfPLIrZMmwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797414392;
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
	bh=b1UPCXL/tytcGudvklltEWbpSQAlN5ScUyOTvnxbfTg=;
	b=OKNoy4DdCTCMZBoqKtMEtmhWbQzTh+N1Jp8vT1WIBRx23UQ+wI13Z7AEB1Zp0bv5hHqL
	 Q8dQtQTr2koh94VY/rzt4xL6qe7GQn91I2AG7K7m5wTKRwZo+CEF7wX+HdLTDsHJp8p02
	 BcS2vMVy33qzN1AzvHbdvOv5MDVf9Hfum6w/r2a++BfZQNIOitnP3asIirnFSWPBYP4yh
	 vvpNphoMReAo+v+mX6WONlVr6nVjQ7QaCT/c26vlD03+nnEZsRFQ0PmoRLhqs3FvVWfGB
	 2IYB7fMfC2GDUigMF9oX1IDt/p6x491PyAcQfPMjaS5NhXGIIJQqQ5I+RKceMDwnVVw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797414392;
	bh=b1UPCXL/tytcGudvklltEWbpSQAlN5ScUyOTvnxbfTg=;
	h=From:Date:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=KajF1qjuU472sc8+/jfV/b39ZwD1HBcKY0bWnCRnTdSJXs1yZ9N3to2KT3G07i5Pw
	 tc19H0/kWk5v0Msr+ncTRxvbSh1jdtPJktC1Vhmq1IWY6WZqrtgAS4waVgLkQegcTA
	 K3qrFshTtEQXnMHjtQIP6axDNxT6UnbzDVTpf68h6gEDEQ0pWzyuVvn4HA6K+X2EAj
	 MtGY9Dxc5bhjVq0KOP1VrxPZahpyAsaAh5nNG5Hq+n7uSWamAQ1veEPXsMlAU5wACK
	 tOSJjhu32MQ5A72p9e05OXOB8kBCUB8SPQq8rf6+/tn+HY9gPg28L4bmbhythxxHf7
	 2fQMrI9Lpekxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0150240F11;
	Wed, 16 Dec 2026 09:46:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C38C8372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:46:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B4490406EA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:46:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HweAY9pEzLvV for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:46:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5AACE406B9
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=FrC62/3w
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5AACE406B9
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b1UPCXL/tytcGudvklltEWbpSQAlN5ScUyOTvnxbfTg=;
 b=FrC62/3wP6HxRaNL2pUOfrcoUOkXztsRfUszJ1xq+P2gRF3/9ljqM0XTCmBvXe9yKE7Ve3mzbBQ9xUu8KIAc2RsrAX4MORsQmkeXXX3PBXL5mR6NvIeNHQGcE+OyhHkGhBRMj/iB3SVwTqa4hg2yoVIU9RYsRGUjPgml1fS6e6L4oJzzL9avy8f+Tqnu85mqwGMkbJCUuDhPxmoApQinuyU5Cz0GyP0QTp+udrKsybS8+NUs3Es+8XgdTT0BcvGJ+O+Pnn97+swomejEADYKutljE5MDE4HmO6VH0bjCPhS/8K2ePTDMIfWpuobtH8tLK4OWrsuXFlXwycsHU/luvg==
Received: from FR2P281CA0184.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:9f::16)
 by DB9PR10MB5308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:336::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Wed, 16 Dec
 2026 09:46:16 +0000
Received: from MI3PEPF0000848D.eurprd03.prod.outlook.com
 (2603:10a6:d10:9f:cafe::53) by FR2P281CA0184.outlook.office365.com
 (2603:10a6:d10:9f::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 09:46:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF0000848D.mail.protection.outlook.com (10.167.240.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 16 Dec 2026 09:46:15 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 10:47:49 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 10:46:14 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Wed, 16 Dec 2026 10:45:48 +0100
Subject: [PATCH] misc: stm32: Add STM32MP21 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261216-upstream_stm32_rcc-v1-1-ded15b095339@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAMtdImsC/yXMQQqDMBBA0avIrA2YNBjpVYqEGEedglZmYimId
 2/U5Vv8v4MgEwo8ix0YvyT0WTJ0WUCcwjKioj4bTGVqbXSttlUSY5i9pPlhPMeo3GCD7frGNs5
 BDlfGgX7X9NXelq17Y0znCY7jD4w/bLl2AAAA
X-Change-ID: 20261216-upstream_stm32_rcc-7f4a4bd84877
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Nicolas Le Bayon <nicolas.le.bayon@st.com>, "Patrice
 Chotard" <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000848D:EE_|DB9PR10MB5308:EE_
X-MS-Office365-Filtering-Correlation-Id: d691e7d3-3cfe-40db-0aee-08df5b596d25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|82310400026|376014|36860700016|18002099003|10067099003|261021121427099003|261021135927099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: ftCgCXjKuOCk9rj67uoOm4VpAEM0kpwvibq16oTOSpECfTDMSJfpmklf0l/QQ2h7HdwwYg1TdeCT5/jaNoyiLaWtY/K9IO5Lo/YAjHpeG5+ecXn7eWKV8z39mGXXcQzl10J6GKcHve0EnjQqgcMLiIGE2pMrz80hBcdOt8+S7Cp/bk+n1YFI1GGLzyAVBoWsnhDPPQCm2PMMWmYX4s7rc/Rznca67lwD/LMF5hHl7lSFdChyh7gXGEbm3WXnUwBYg4zeCvxco6D1hwuxYvoWyxxfN2i2eNOwfFMkBgagrAOal99KVrX0X1oYo77gDMgpl7vis253rQH5Iw1kmElQU+u6LFa78BMjnv7Ai8is9FyVjoxwq76HlJFl3MKecasRo0W/arVbsZUlaBqqwhEYhYXrols52Hx3VYZYZ68PkqNO7rQxurAcmc0lJB8q08hBBSzyHBgph2GVKcE/TKZM2eh9PBbhsZB7Y0Qo/hl0n7Awi63QyJD72YiaV2Y8stQ1spv9ugQox1xYGe9gbYKNni5Oj4CahNcSXV7Q/VG2RFwto/yyQiQdFH6n03tqM6Eqe0Pp4pGqteInoAhqmHQVE2mZVm1fKkuoZ1H3o6d7Oa5FolmTOj86nc82yq/v07suuK2vcKknqX/Kv4Q4MSS3IoFSIn4X50qrWdkz1P+YukhiHqemj4chHQoMAIeME0A/JqBPhw4VLffwTqqPs65VSQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(82310400026)(376014)(36860700016)(18002099003)(10067099003)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AYUBAqrhmGOTnZi4OTbSn+6lXmyeUmVF34rP0DvAgOWuEGQFvnH/Ki0wcsjNK5y8UftKfZPYI3L22BttSU+zDCgQd6x0Du9X+Bqc8b8GMsUYuK2+Fo0CruDNcC7hvrEu26cdCUHsf6ffD+laCyqNfjfmPjPCLBAEZHHMjdOl9tVaORKbsFu0mkPidsRZtPSStDnHAVAqCBK5ysmBqzmtrlCrhksid7h4CN/uwMnsuXSSrfCDLaUwIJPUo9YhX0QFPeCHupw2db1P2i7N6GCK8X8RXLlrUX/+jJ/B865bVH4AChPvy6nF+msub9Ov5RipSoYRi8EGw7kkV3Oe72WCURRy2I8/tCNQwlTHtD6bGtnTF0olwrHaY461JDKHynfczAyMyHGu62XMuv88MxgQObcutS+ULUXoX4grvoDPhsYIk0yUM/3oR2Vsj6Ni4jD7
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:46:15.0885 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d691e7d3-3cfe-40db-0aee-08df5b596d25
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000848D.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5308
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

From: Nicolas Le Bayon <nicolas.le.bayon@st.com>

Add STM32MP21 support.

Signed-off-by: Nicolas Le Bayon <nicolas.le.bayon@st.com>
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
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

