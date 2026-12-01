Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB356606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 10:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LWOnTyma;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=oXycnTt5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 754C380FB3;
	Tue,  1 Dec 2026 10:52:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GEdfTZ7RSaaM; Tue,  1 Dec 2026 10:52:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B70BA80FBC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796122371;
	b=jAdedUHaqlZe2FdN+h4lsioZ8BmT9e6WkOZJBGpTBPXR90sZJrZkzB1UpT+5lrZ1bubv
	 goseL6H7yXx3ziu+ePIwo0yKbVhOZ8edv/onMFG+zaT44vcsYP781uzvPuGAHhbj3sjHC
	 6FscIpcy+db8m7HSNuYqLjD76hCb3iFAGSJwiqzBVaoPORHcuYesS1RukUgbhLS0Ofk6S
	 BF2sRIAzH+2jV0I9p5mc8Te0f3tjcdQF1mlplWWrWXiB0spovKOr/5fzgPm3pQ5ZjXvdD
	 F5pwXP6TA0/zrGELKHWrlKzUgpvzfuZAHNqu/RDbY5zncVpsrPlGO9/SUj9sb36BJ3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122371;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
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
	bh=xduqkaKbQBTt0/YlMJTw1M719Mt5CTVRdgfiCVdOd1I=;
	b=bacZRtSycbQRB6ISBn1um6uaMdZZnTzcOJX7tm4ek8+jpGF/3hQbESZIcvgIlUgviZlu
	 /TDTQjTji/c/3lTdc8J1HtceSv2UbsOiOiQ42oTHPmg4krd7t1QpCE3dj4D6t1CNki/8M
	 6m7TpX2ttqwYreexMY9hfAS/v6BQINdfUeL4p3qxZW19399qfdQvhcihmNpOAiZuIbBRZ
	 I89YQiXzh2z58fxqUbOUZuFcRRY1+QqC0Y0iXB8MCXgzqDC6TeiL34dujiY/h1Wt0iW8X
	 MjpsEHclSBO1RCLOgBOWZP4OJ7SXON9csP4DSV0inIY6nnXje8ZxzPM+wYfruYeUlAg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=oXycnTt5;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796122371;
	bh=xduqkaKbQBTt0/YlMJTw1M719Mt5CTVRdgfiCVdOd1I=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LWOnTymavvMeLlkD5BoJPz6KJWuaGvLnLjtAn5aCz/StKa/CaLxxArJRpsTWtwKiO
	 FVDMa78FI5QlPF7pLeFZfUeWchetoQXNg6hfBB2IvRAVGa8GD32XbbSfiQLZ/iXALI
	 uQ0k5I/8JuAsRH2FpOzE1qQppq0oEEEWTzrIth+LtX+eepV5QDx7PapIVKwiz3E5V5
	 85BuVxexWEaFEM+rYX3Mx3CekojSAasi/jyMatkuBjW8peLQ1MLMSB9aRpmR+PpX0N
	 ZG7k6rUyT90xmajsYZIkQNZ17QUZqdAjl58a3MeHUcuVOWypp0YqQ29jisTjqq75nM
	 XL98zj+YJxoEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B70BA80FBC;
	Tue,  1 Dec 2026 10:52:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 62A5BD1
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:52:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 44B1380F69
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:52:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AvbcACQPcbvL for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 10:52:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C7EBB80CAF
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=antonio.borneo@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=oXycnTt5
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C7EBB80CAF
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xduqkaKbQBTt0/YlMJTw1M719Mt5CTVRdgfiCVdOd1I=;
 b=oXycnTt54a6QTE32g9OYBxB5ry+NhJ0AFu3Sz3CJd1+6JwUdnZ4EVJBeQexdCtVx7YulV+M93P01XE/dhGXdiuxOaio6SuRj1rZ9tlaodNWL9FCQJSku6YBEGk6dmrNANewX3zd2wAR/kt/m47vQsNz0EpI95ORTohvVCEJQuySXjTz9bd4Gn+E0C2LQ8WHCRq2uGHJShtOuoyBhnWR4jld6ATjtoZtTX+o0YOPiL5fh+4BHSoyviXu5QNHgoZ6CnXE6INKQvnCqMY+OXadZlnwlrRr3JyGKiAJDNnuxjVa3qs3UsqPzPfarCpBgZKL/2dC69tvzQeqRf54CG7Z+9g==
Received: from DB8P191CA0021.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:130::31)
 by DU2PR10MB7696.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:49a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Tue, 1 Dec 2026
 10:52:30 +0000
Received: from DU2PEPF00028D03.eurprd03.prod.outlook.com
 (2603:10a6:10:130:cafe::58) by DB8P191CA0021.outlook.office365.com
 (2603:10a6:10:130::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 10:52:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D03.mail.protection.outlook.com (10.167.242.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 10:52:30 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 11:53:35 +0100
Received: from localhost (10.48.87.124) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 11:52:29 +0100
From: Antonio Borneo <antonio.borneo@foss.st.com>
To: Patrick Delaunay <patrick.delaunay@foss.st.com>, Patrice Chotard
 <patrice.chotard@foss.st.com>, Tom Rini <trini@konsulko.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, Lukasz Majewski
 <lukma@nabladev.com>
CC: Antonio Borneo <antonio.borneo@foss.st.com>, Thomas Bourgoin
 <thomas.bourgoin@foss.st.com>, <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
Subject: [PATCH v2 1/3] clk: stm32mp1: add support for IWDG1
Date: Tue, 1 Dec 2026 11:52:24 +0100
Message-ID: <20261201105226.1734697-2-antonio.borneo@foss.st.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201105226.1734697-1-antonio.borneo@foss.st.com>
References: <20261201105226.1734697-1-antonio.borneo@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D03:EE_|DU2PR10MB7696:EE_
X-MS-Office365-Filtering-Correlation-Id: d8ad4e91-afc9-4e22-2d3c-08df4f99326e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 9gBkMB4TYmmBVfCjNjjfQHizs4ckJNpeCAqdDUWHhS6e3QZKB5pX1JKZHfi5xI2xGUykZGi3tSJ520GIkmei02Oz0N19GXoZWudZhP/m4iG3rrMi8lVzw1jG661ngP8kczx9SLwkCPlcmm2XtVEaezQEqtrODLpt94iyR500iwbvGESSul8rGCcNzhlXTsl6hcWMFOovJH6051gvw6Z36SoYcQR4YDcvZ9f7Qi8bw0Q5I7FNGAGETPOimNHyFupaCPsu1B9f5A7gC2p587fuC95qFcd1n2g+hLUiTYFhLOG8v3FVDYio5t4B/xDvvjbYYfAlil8styp78B2c93Gzw0oerUic21G+osersdtFN2YSy2bEXB7CrZ5qN9kFrPMoChgUiq+MDPWSIRx5tSSZwrkW0UTZBR4Pm1jKKYDArFn+r+lCXxYoodnqty/qDD9zdfGxJAr748Fpu0KFBuDNs6fYL/VyV51ADEtOEyL2YkESgEuSBYGLBO2X+R/pkYbCBBFc1X35nfXL+WVFu3QJNx3DzxONjHr40d7bQRtAIiS8O9MOoNv52gY4729paqaN8KK61mhjkjl812CSIzwr4JsxnpDzga6Sma0rbU2s+Begle6u43mxmktGG09lkQfaE8OvimwTSjUXpXkQ6ws9nfRB8e+Sv/muF0R6rdzGpUBgv7fPoMoEA22jBCSl1qqHo53VY5KnX8PTvgDftTY5sA==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gr8UL81Xita+SLobS9ZqbtRee/3ZWsYRMGbfm+Mwxp9YwB0UgKqZXdUr6Y4DksvUantaDz/KJUoQXCGS6Lg30vryJpvqlz3R+QMLZBji9vv41RsXHIhQok1Z4EWp0aghAnIvZYQTW9ScliQfFLRm9KQom5DA3mrZKtMrTYReL8jW00ClYIG7+LWvSGXM30uAgaMV+xWdsh9NsAr/4d+jw182ubIWqdt+MtXUTsZ4sxOpckjRIl9ON/ifA1F1FhVKuLzDk26SAi6FnOV4R+7qQJrc4B/5tUAVV+Sj+6EzGOXlhhAnD/jYc5l+pTXXfc/V2CLLBBQmidJnRTmsHTZPUN0mTi4RxUw/Sw/QsNcNma8VJC1pHeX7KlPuOv8bfJZf91Ul5XwKQkHaEh1/sPBnkTZWy1jOM8HI9QprfYMfixqV8slnJ6j6LoWywGlKs8p3
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:52:30.3428 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d8ad4e91-afc9-4e22-2d3c-08df4f99326e
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D03.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR10MB7696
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

From: Thomas Bourgoin <thomas.bourgoin@foss.st.com>

Add the missing IWDG1 peripheral clock, controlled by the
IWDG1APBEN bit (at position 15) in RCC_MP_APB5ENSETR.

This allows SPL or U-Boot to ping IWDG1 if it was started
by the hardware or by an earlier boot stage.

Signed-off-by: Thomas Bourgoin <thomas.bourgoin@foss.st.com>
Signed-off-by: Antonio Borneo <antonio.borneo@foss.st.com>
---
 drivers/clk/stm32/clk-stm32mp1.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/stm32/clk-stm32mp1.c b/drivers/clk/stm32/clk-stm32mp1.c
index 823ce132d0b..04087cabc14 100644
--- a/drivers/clk/stm32/clk-stm32mp1.c
+++ b/drivers/clk/stm32/clk-stm32mp1.c
@@ -561,6 +561,7 @@ static const struct stm32mp1_clk_gate stm32mp1_clk_gate[] = {
 	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 3, I2C6_K, _I2C46_SEL),
 	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 4, USART1_K, _UART1_SEL),
 	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 8, RTCAPB, _PCLK5),
+	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 15, IWDG1, _UNKNOWN_SEL),
 	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 16, BSEC, _UNKNOWN_SEL),
 	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 20, STGEN_K, _STGEN_SEL),
 
-- 
2.34.1

