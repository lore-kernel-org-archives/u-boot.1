Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7575606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UUQ8A7Bt;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dd18xukj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 91AE6810FC;
	Thu, 10 Dec 2026 09:50:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oGS8h512UIXB; Thu, 10 Dec 2026 09:50:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B097181F19
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796896228;
	b=DbGUyOJ9KoOFlThH9mDALx4Uz2j2D4SH7offdO+2PE3t3DnkLy1SNaSXBQw2fDEfmnAk
	 r/hY5V3it+Iu00tGnU1VNgr32HodEG0v0Mv9mMacQdXQj5K/gqxtUAglXjOu/aU7+wtzK
	 9nYk/eJIg5Jbtd8K03FFiEsE2eCBgHa76uLE5SfScxYVp4H1EjolLDpKTwxXUGpI5Rap7
	 kTRXsT5zQSSD3nBjB2o/RjfCUzHZM9UE2DsF2ulr1DBdMi77fMTxVrooYAfKeokD7/SZH
	 6d1KEXWOAHEd9BRsSiwOmvpPJjFrByw0Bdi1c1n1IIzW4PNMHy1Qk6Jp2sSxoEzQw4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796896228;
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
	bh=P+9ulzyv3r8aNM92PIYenXHDHeZYD2Lr0w7oO3S4QlU=;
	b=NRyLNjybRyZ24fEdR5D51ykO+qH1/KDLYcvuqNvTWnuFd8njN2HZTnpaCx2aDtynqP6i
	 ubrqxP2td8ZbcbaF+lJXeoOMOxitOk3YPnQtJsj4EhR7xuNeiQIUBdYdWPEwqpR16d0ZN
	 hey1SBIjiV1weORfs+5eAQmjVE/v69CA1A2mw66w1O5kOod1gFrpApnmDOULpChqt+fAj
	 EDnQ9oNEZpmWFK0KB9QZPB3NWWGPCXt8/KuLWB3rceI+tqLikO5AaFzWJBqUFnbvIQlg4
	 K/A1kOJwiYwM06Oe12v7KCHtRZvdvczMKzlezWzUSfDNr84tdQmBC+Qed1Cbehe7xXA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796896228;
	bh=P+9ulzyv3r8aNM92PIYenXHDHeZYD2Lr0w7oO3S4QlU=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UUQ8A7Bt2sJbyTnhIInDra+M9Ipn9BVOuPH3mhWlp4WgMbLqIDFDRpFZsVTPYSpY5
	 bvw1whNq74M6+Vr5J/SKi1DWcltHs+Pv4ckNXs/3iE8u5aLl6DvEBpBCscG2jyGhIG
	 ZsUTh62P/sIz3chm4gGbkaWj/dHw6hJ96ks1rE558Dg11g5BaceTyD9xAlSP4r68lo
	 h3nMfcevg2F+o7SMOY2hcFIcOiKrdxicpv5My0pXgDH8xK6qfBgAZUqsthVO28azGU
	 NF7YIQwSBbYyugcNmdZrgiz3o1xPOu4eOx/+oHDwProSQS+lyAsmMgFNbFR01bK3FB
	 f2eMxWN2kanDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B097181F19;
	Thu, 10 Dec 2026 09:50:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 85C4C36A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:50:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 76DC640AE3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:50:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LIFRUhmsbq82 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:50:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4941640ACB
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=dd18xukj
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4941640ACB
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P+9ulzyv3r8aNM92PIYenXHDHeZYD2Lr0w7oO3S4QlU=;
 b=dd18xukjm1NO6mIDKeC4jXQY3Beiq49FCg9XYCUA1ekhb6YcP6jJrrsxBlpOl96G5jsEweGEXVXvXpcMw/zDwFnrQL/mySoslnmOmDkwZkC+x1opJ0+Bx2zyfclwVWIBSTPGSFCOGkSyqAvMENnBW/ln3bKzrsyFeMvLj+JwSFtAcYWf7hBJClhHhJLM8kxIa14856HysXWJ6J7B+D5rItFjpY2iW4X4iLs4VxDnnl38NKQ3J3AxQuqxEh1LmF0PaLFxxwabo4uIzBWK3k4dbj6Dlp1AFYy8uHOaVV7HVu3s4ab5wsCPGqTNLWtn5H+xlGtSRKAwv7Y06uSDntLd5g==
Received: from DUZPR01CA0296.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b7::25) by DU0PR10MB5410.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:329::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:50:21 +0000
Received: from MAD0EPF000008B6.eurprd04.prod.outlook.com
 (2603:10a6:10:4b7:cafe::4f) by DUZPR01CA0296.outlook.office365.com
 (2603:10a6:10:4b7::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 09:50:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008B6.mail.protection.outlook.com (10.167.241.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Thu, 10 Dec 2026 09:50:20 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:51:43 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:50:19 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Thu, 10 Dec 2026 10:49:39 +0100
Subject: [PATCH 1/3] pinctrl: stm32: depend on STM32_GPIO
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261210-upstream_pinctrl_gpio_fixes-v1-1-6994e8ba4faa@foss.st.com>
References: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
In-Reply-To: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
To: <u-boot@lists.u-boot-project.org>,
 <uboot-stm32@st-md-mailman.stormreply.com>
CC: Tom Rini <trini@konsulko.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
 Linus Walleij <linusw@kernel.org>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Antonio Borneo <antonio.borneo@foss.st.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Fabien Dessenne
 <fabien.dessenne@foss.st.com>, Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B6:EE_|DU0PR10MB5410:EE_
X-MS-Office365-Filtering-Correlation-Id: e5dfc097-dd6e-4566-daa6-08df56a300ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|11063799006|18002099003|22082099003|261026140227099003|261021121427099003|56012099006|10067099003|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: TONiAbOsBs6mGHabn/TvGWgWG8SDq3zo/OLbNWtV7EmUkGyYSE6XYzt6Yy+VamK2B3vBWnivnY2iSIfyXtX7RtiE55lFwhQRzdicZVzRm1/nuF61V1NAG/JRAsrJTT2P+su7BXHQqzBB3L+GYmW3lHZYTqmppMgOiACgenF0DkE9EDyK18yjALu9kW+XxbVtDFNMhZ8R0jqvCTpWytyg55+e8Y7DhuksmuFieJVFIFmkjV8ocUYy6OMnR3m17OrN46hFpGBr2MmbO7IH6fOFQKRY9AorZ0e/O1QeLFZ2Qd+bgaywWhO3G3MzBcnDcJpKj2aVD4CHAlAdS3YAF4wE3RYN75JU3QuaGDNRxnhSQsqVa3sVhTRYvw1ZKi4HTyXd/Q8jZKIXOfBq8JBQ8/cBwMrsFsQl3WEnr/eV2ZL1xpJ1eJmfWppUeZnlr1bcbhJCk6mRzslU1lnM2ihE9SmcCzn5Zz/p8mmNV0rwUctMH4XaM5cjDsTCTp9SnmWzvNDGzPC9ciuEmV8tcPYWk7i/MPL3VP0Y0bQKHsaKncFbdT/YyrfS+6IXKbyWgy59ohEnbpLFrHBvZmiW5EKW4GjxDSIYseZSAiK0UKesMopH5MTJnyZjszmw47YI52jYxPL8WgfpLbI03PFexibXh0JqjXDNg6JmKAXJLhvlOWNCYlVDU/gOUPBlvGC+Y+abFg+hfKQ3g09GQH6tgByAsRQl4A==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(11063799006)(18002099003)(22082099003)(261026140227099003)(261021121427099003)(56012099006)(10067099003)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: IBbFKgUcp9IC4kvnwwP/E2qmqBwW/nIXzis1BU/SnszD0cOQVEWgaNYWRUR4wnCn1uxhqltfVVEoJALgS1wY8QoSZjtaS6PJRHh8M0330YnA2OpUMG7MD/YXQ/Ke3JKiwOf5OME3e6Bnhjx4t+AiXFF60z0ppKeORj6msAtichjjO6zYKdS1DbY92OOX8UIPd5lHmoj+shWusCahncoWrYFX/5trj0UT5Unh1aP/CpF2h1QfjcIQHhSRFILqmnCDhKxryo/oNP2ITuEj8KyPDwlWgXWPWj2b3rulHVYpZvLpUd/7tg5EGCkwIQdQMLRTKWqb1q7soF1baaxt0uBIe/yhLd2Ml8Eox/IFEHlTsZLKlpPQPWgJSEzzuTNO6CgviArzwMAbSRLPJOTnjSA1/cM5J9is9YtU8h64u6Wrbghlq553Yr+ZIx37NEvgDgPJ
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:50:20.4196 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e5dfc097-dd6e-4566-daa6-08df56a300ef
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008B6.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5410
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

pinctrl_stm32.c calls stm32_gpio_rif_valid(), which is defined in
stm32_gpio.c. Building PINCTRL_STM32 without STM32_GPIO, e.g. on
sandbox, fails at link time with an undefined reference.

Make PINCTRL_STM32 depends on STM32_GPIO.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/pinctrl/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/Kconfig b/drivers/pinctrl/Kconfig
index 04785a927fe..1a8a0ea79e6 100644
--- a/drivers/pinctrl/Kconfig
+++ b/drivers/pinctrl/Kconfig
@@ -332,7 +332,7 @@ config PINCTRL_STI
 
 config PINCTRL_STM32
 	bool "ST STM32 pin control driver"
-	depends on DM
+	depends on DM && STM32_GPIO
 	help
 	  Supports pin multiplexing control on stm32 SoCs.
 

-- 
2.43.0

