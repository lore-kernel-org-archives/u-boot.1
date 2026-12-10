Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE12606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kEH69UNu;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FzPYbEPB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3CC50605E7;
	Thu, 10 Dec 2026 09:50:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HixPzRiAZqkD; Thu, 10 Dec 2026 09:50:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 62D2560787
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796896230;
	b=hSZwMeVABYvQEodUi4Z6PLYREmvY9Oe5JmXptlFsPljzneUPK5sxc82gNJyrmYjAiIkR
	 mdDwzO7liB/9H1PO75QYim7Nni1mLU1QLqKkjL8qMmfS0MEF+1eFKd8Zb/vqO22egDaNC
	 0OEZB84pXUR+w+WMF3TmwarAmAgU1YHPdoAb4rb1zk6BBBmwou5WbELUv53NGKvqjcJ6w
	 8culN/EEYP2C8u7u9QbGFArUnjTTHpxBIdRf9DCZQKtwRj88J5y1uVe66aEvPbBSY17g7
	 emUpRwuCDzIfqM+2wd97WbkPs68vGNOzHNxNB/A0NCnylDioG0y1Hv+A9FzOlYBkDbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796896230;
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
	bh=OyySY+bE/PEz1/mq01abHvBvp38uOy6QROGJS0NI7ww=;
	b=pph7iOqMRbF3UM0jvjWgJ8/e8dLk/k2eV5ip2BjnCyRqDxQ51Qh1XTjJq75FOuFUku2v
	 XYI+wcOTtUk4ahmlTVygaMVNqvnrm2Co/OkJ7p6Yb3Q94RM+mPN25oitMj3Gu9r1CqVpd
	 oCEUd4VWkv96hP4gfwR+JcveIk5Dk4q+KBltfkfdZu2GtoGjEBKi00j3ASNeNscRmrBo6
	 TS6WDtCqPeQX4G2Q/WPjf0lb77eOxb5ZPPwJbhEl2GcgqSzGDjhoV0Zv4vU1lHYFQq20s
	 tJGt4SpWlkKvCcbSaYoJGx0WY3ucUCmvIz3rXnIgOcQB6VTAMKNLmEC95jMhPhaE24Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FzPYbEPB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796896230;
	bh=OyySY+bE/PEz1/mq01abHvBvp38uOy6QROGJS0NI7ww=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kEH69UNuFBosxw+j1M8jhSZemQuuikdiGVHsEX25TFrLWai3P6AsiW1z+GI/bkf1R
	 BhfLCcZA4LjND1CruK8uTEouksBBuoWhcNv5x/bD57TjLbCKqOyl99nm0iofnuRogK
	 pEemQ7JaQDIbSvrJl73k1u37m9H8eTqkV6RSOe9YcXCwwGiuBId+Nglw7fkXHFmith
	 ko1NJyoVHpzhFdwm51zEWo/UWqN00sQTdwXkHflQCLDTEJj3EFLsB2EWa2vElDIcii
	 sbMsrPPu3kIFhCsCdYbRvM9+g19VmJmMzuVISByh+GGM5ojgi2kYLEvRuuhoeHgjzG
	 lUtHHELAW1K8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 62D2560787;
	Thu, 10 Dec 2026 09:50:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 30015762
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:50:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 21F4E60787
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:50:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id leTWtiK7Rhfk for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:50:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 72475605E7
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=FzPYbEPB
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 72475605E7
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:50:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OyySY+bE/PEz1/mq01abHvBvp38uOy6QROGJS0NI7ww=;
 b=FzPYbEPBtFLebz/tN1WDFvg+rKfANWqfp40wPjWAGwedHndb648HVXhn/f1/xQVumebQWNUpg2kVWslZRmLEaBlk4PgZtAc6uLZdnGwdBww6T+UzD9qUMqMYdKNX0RVqq1TpEmtI/GLLZhDWJh3bOOuoqsf7rgz3VssrQaKix3CUhOPuWZ0lDL5U8j1w+tdw3PdwcpvrfrnSUQeZrB+KjB9/2m/m8L5uEwNAOBfP7b0MnB+VJmwGHRCNKbJETosZXE3uUbkCrWQb2kb5jdzXJ1dACfGeENTXv++qNBqy4ZtBQTayvBV/wuNOczYcnX1oaTOC0T7oYakxfi3MTUBW0Q==
Received: from DB9PR01CA0024.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::29) by WA4PR10MB840233.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:1d0:30::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:50:22 +0000
Received: from MAD0EPF000008B0.eurprd04.prod.outlook.com
 (2603:10a6:10:1d8:cafe::2b) by DB9PR01CA0024.outlook.office365.com
 (2603:10a6:10:1d8::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 09:50:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008B0.mail.protection.outlook.com (10.167.241.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 09:50:21 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:51:45 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:50:21 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Thu, 10 Dec 2026 10:49:41 +0100
Subject: [PATCH 3/3] gpio: stm32: Isolate RIF related code
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261210-upstream_pinctrl_gpio_fixes-v1-3-6994e8ba4faa@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B0:EE_|WA4PR10MB840233:EE_
X-MS-Office365-Filtering-Correlation-Id: b367ce4e-4f93-4c5b-3fd6-08df56a301bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|10067099003|56012099006|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261021123027099003|261102123227099003|261028144727099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: rF3aMS2i5uga/3oyKLUhyVhu2QaApHETCewLaPiNblTuYAjbDZqeVxiZdGpNnrkpZh5mGD4jLZNBY6kete4mRng3V4Clh0jz9oCmH2XarGjnsc5oCubmEo8g1daOsfEzxviF3q7SKvzoDc0AGmr33oaINlw4Yx+GqGCBBnmW8VlQELCYgdZOMbZWn7Ndu0deW0Lxon4ytcCNdpEdPBeGKIUikKPwjVSMF93UQKndGIHbiFMrwQ+fbTiYupDUlsLiEnbUP2FnowgUvw93X16Oom5caQqq3LaTCjAfDRKy+EltRr/p0Yqase3V0xjknvel3GatsaTILX44H2cpE4vKyzo62Xmfv6QaUvLAzu4m4rNfW1IbdVzQBCiW95PPE7/SmwVEdD0u7nzGMyhGP2yc1Dq5gAj4Ln0L/Yd8p1coE5kV7rr2v875E86OUn+arAPtTDoAWQ9zP4X2+dRNVeWfuqycURMNVWN6lKruSPYIhp/33DtSg8XVE/4fAif1tWmrzhtPNi6jet2Jfc8dGQNiHb7lH4u5nwGccB5x83maGEhIaZnUgDwyvFfPPtwuc32Fktu+S3IO87zW7DxJEoid4YQccNbEF5P8TtInVYU/n1pJUdvGn8EmpeE+97ObQ1NbGZmBPlfD0d/vD7KKp7LaijViEnxXNYVfMgkzQpPQccIxvpDOOttstfTFnaqLlx1Sf4m1ze5pHXu+u5RBRt63JQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(10067099003)(56012099006)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261021123027099003)(261102123227099003)(261028144727099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nFV8POgTdtAeEWMq3lnPGmjcRwmOdiIKUtbcdTQuc7PocreW8a70xLgjGqhJH6frzEKKotGobcaXdfExbZdWd37V0JEwInhAgQ+R/ulmAHykl55qfisx7vqNZnFulM7dK07STas4eMhYYKEaXIW3YzerYK1kwchMoitzUUZ8SxPtOmJ7uWrL6FAuvjDP4H+ahpoXdqHxGb9Lc6dP40mU9yrXp8JO9rR2BRngYpOwt1lyhRGDSbtmoRmhCPL7kFtPolOFXSRg7oAy6g19K2uN9O0t6dOGVYAgFJRx8pfT0vw9tv/o1YHGCVizHcui83nwdu+eBptJDtkE5i3fWVh9QtjzihQqYDqGBIeqFbpZ9ce4JJzHyQ9fEERv4exFTU15oeeAM+b1Kv55PQgsTaHEX5TwdkZp7J5eNeKJuSWhdJA47R70JPJ7R2BRhp4Re6xc
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:50:21.7660 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b367ce4e-4f93-4c5b-3fd6-08df56a301bd
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008B0.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR10MB840233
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

Isolate RIF semaphore code using STM32MP2XX flags as this feature is
only available on STM32MP2 SoCs family.
It allows to keep STM32F769 SPL code under the 0x9000 bytes limit.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/gpio/stm32_gpio.c | 67 +++++++++++++++++++++++++++--------------------
 1 file changed, 39 insertions(+), 28 deletions(-)

diff --git a/drivers/gpio/stm32_gpio.c b/drivers/gpio/stm32_gpio.c
index aa933aa3716..cf04346a8f4 100644
--- a/drivers/gpio/stm32_gpio.c
+++ b/drivers/gpio/stm32_gpio.c
@@ -107,50 +107,58 @@ bool stm32_gpio_rif_valid(struct stm32_gpio_regs *regs, unsigned int offset)
 {
 	u32 cid, sem;
 
-	cid = readl(&regs->rif[offset].cidcfgr);
+	if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X) ||
+	    IS_ENABLED(CONFIG_STM32MP25X)) {
+		cid = readl(&regs->rif[offset].cidcfgr);
 
-	if (!(cid & STM32_GPIO_CIDCFGR_CFEN))
-		return true;
-
-	if (!(cid & STM32_GPIO_CIDCFGR_SEMEN)) {
-		if (FIELD_GET(STM32_GPIO_CIDCFGR_SCID_MASK, cid) == STM32_GPIO_CID1)
+		if (!(cid & STM32_GPIO_CIDCFGR_CFEN))
 			return true;
 
-		return false;
-	}
+		if (!(cid & STM32_GPIO_CIDCFGR_SEMEN)) {
+			if (FIELD_GET(STM32_GPIO_CIDCFGR_SCID_MASK, cid) == STM32_GPIO_CID1)
+				return true;
 
-	if (!(cid & STM32_GPIO_CIDCFGR_SEMWL_CID1))
-		return false;
+			return false;
+		}
+
+		if (!(cid & STM32_GPIO_CIDCFGR_SEMWL_CID1))
+			return false;
+
+		sem = readl(&regs->rif[offset].semcr);
+
+		if (sem & STM32_GPIO_SEMCR_SEM_MUTEX) {
+			if (FIELD_GET(STM32_GPIO_SEMCR_SEMCID_MASK, sem) == STM32_GPIO_CID1)
+				return true;
 
-	sem = readl(&regs->rif[offset].semcr);
+			return false;
+		}
 
-	if (sem & STM32_GPIO_SEMCR_SEM_MUTEX) {
-		if (FIELD_GET(STM32_GPIO_SEMCR_SEMCID_MASK, sem) == STM32_GPIO_CID1)
+		writel(STM32_GPIO_SEMCR_SEM_MUTEX, &regs->rif[offset].semcr);
+		sem = readl(&regs->rif[offset].semcr);
+		if (sem & STM32_GPIO_SEMCR_SEM_MUTEX &&
+		    FIELD_GET(STM32_GPIO_SEMCR_SEMCID_MASK, sem) == STM32_GPIO_CID1)
 			return true;
 
 		return false;
-	}
-
-	writel(STM32_GPIO_SEMCR_SEM_MUTEX, &regs->rif[offset].semcr);
-	sem = readl(&regs->rif[offset].semcr);
-	if (sem & STM32_GPIO_SEMCR_SEM_MUTEX &&
-	    FIELD_GET(STM32_GPIO_SEMCR_SEMCID_MASK, sem) == STM32_GPIO_CID1)
+	} else {
 		return true;
-
-	return false;
+	}
 }
 
 static void stm32_gpio_rif_release(struct stm32_gpio_regs *regs, unsigned int offset)
 {
 	u32 cid;
 
-	cid = readl(&regs->rif[offset].cidcfgr);
+	if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X) ||
+	    IS_ENABLED(CONFIG_STM32MP25X)) {
+		cid = readl(&regs->rif[offset].cidcfgr);
 
-	if (!(cid & STM32_GPIO_CIDCFGR_CFEN))
-		return;
+		if (!(cid & STM32_GPIO_CIDCFGR_CFEN))
+			return;
 
-	if (cid & STM32_GPIO_CIDCFGR_SEMEN && cid & STM32_GPIO_CIDCFGR_SEMWL_CID1)
-		writel(0, &regs->rif[offset].semcr);
+		if (cid & STM32_GPIO_CIDCFGR_SEMEN && cid & STM32_GPIO_CIDCFGR_SEMWL_CID1)
+			writel(0, &regs->rif[offset].semcr);
+	}
 }
 
 static int stm32_gpio_request(struct udevice *dev, unsigned int offset, const char *label)
@@ -188,8 +196,11 @@ static int stm32_gpio_rfree(struct udevice *dev, unsigned int offset)
 	struct stm32_gpio_regs *regs = priv->regs;
 	ulong drv_data = dev_get_driver_data(dev);
 
-	if (drv_data & STM32_GPIO_FLAG_RIF_CTRL)
-		stm32_gpio_rif_release(regs, offset);
+	if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X) ||
+	    IS_ENABLED(CONFIG_STM32MP25X)) {
+		if (drv_data & STM32_GPIO_FLAG_RIF_CTRL)
+			stm32_gpio_rif_release(regs, offset);
+	}
 
 	return 0;
 }

-- 
2.43.0

