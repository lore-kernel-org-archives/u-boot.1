Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49616606A339
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oAaBgM65;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=KtR0LCcl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 206B381F74;
	Thu, 10 Dec 2026 09:50:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VJlcHgDA7K3n; Thu, 10 Dec 2026 09:50:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5BE5A81F66
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796896233;
	b=AxGs3vhGfGQ4Gx9EfpJIO1pYZTrOJ+7CMgvGKMRG3VA3y7KmCo/8gPgNwWM8X6Fv37Qc
	 XzhyLaER9S8+3a8amTIBZnkUq+3IYyi+9bNdBBR/PmmQ0lg1jb/8q69AuS/4ckfFT5oCz
	 0RfFEmFdDm2D6s2hOxG3xa62O4wXMxkYH6Yo5eD8+gZQd9HDlvKKHPnJiG6m/4XY0hvQ/
	 30b8mcJQfJs2MJ0HgsuxbnHT9QUlBrEfd/KmZQ5PEEFeofAADsrCGWB1Uu2GwKcqo0OXa
	 0raSV71YyHOJAE9tSLbTJfaZglQyDiGt/M4OupUSaeyRTmmxq+Q+bLeOxnDYp40aH2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796896233;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=5CwVKjFfjDmOWdyBigRL7cHJVq65ap95vXnYae15GzU=;
	b=RPqdsSfqDolWSWozYz81FtSsojiCPA1i6yBeUHLL1fvdLDLQ9HrkIa/JWSZTKT9+85Lt
	 vZX3CqJUi3FRrt1dZhh9kPU930OYAxwzJlvASbNzgol2Q9LyTWcmbh6PL/6/tPFgDzvJA
	 RzGhrO1kQ98iO4lzjc+yk3bW25ERm79kjmG/zUKwAzm9dXOnLehBsYEjoUtE0XaM80Xow
	 49DJ5rjs8zD8Sbvd3o9nsgM9NTuLcfr/gSMEnPyRuTAr73MxuigZXBAoc84QjjYryTSMV
	 G/qh+zhdJxS9E+G4PlNmOYtgZPb/TnM7nshejuFWAJ64ymEQhxLzMJW+P7ijr9kSY+Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796896233;
	bh=5CwVKjFfjDmOWdyBigRL7cHJVq65ap95vXnYae15GzU=;
	h=From:Subject:Date:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=oAaBgM65QxbAZ3SfP2GQabZy8Tor+Vx7H5X5hphTKkCwEE/DV8qDqFc2t0ad/fQ7C
	 o9rsTNMx9lVKU+tKOKyyimuN1MVucbR1sG77fvoWYoRW1hthfpKlxY+bvpTlzap0n/
	 S8C149gos9dL9PAkpf2vpRiv6p+d9usUxHqZ/k4IkyEawC6e2Guma4EsxGZdZMyX1h
	 e3kh62aOZqAMwtrU3SmV7319+0EtULtlye4ddYsreUBVudKJnWldRvR+p66Toqhtd7
	 Ewjt4Cr1bNBjfcZH4sd5oiCmZro2oYoDmMxnv7vgDWPRuOfkpZUE4XZsxk8nne5frg
	 a3UubTaKZtwLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5BE5A81F66;
	Thu, 10 Dec 2026 09:50:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F18D762
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:50:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8511F400BC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:50:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rasNSCH_-qwO for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:50:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7946C40071
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=KtR0LCcl
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7946C40071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5CwVKjFfjDmOWdyBigRL7cHJVq65ap95vXnYae15GzU=;
 b=KtR0LCclFkP+Y52xZdDnxTOqbcTLjerO+3YBh2Yp9aYtek7JdNszcVKupRTns0Oi6WlA6SR0rDkMlhCo2c5v7zLRKD0pG+/Di6X7OfPiW5DZHVVRXYEqsagkSuxERH7tkZejzqUkvFvEZx3xtUWBSh91SbDCjU24TUV/uour1VEcNlEcwuSgcoT8zJpWED8aPeCK42O4WR7Et4rErBVzjEtN9pgWC27PvsxrzhjjIQD+MYasHCluaz4zNcOIoU/eq25rxSMGEPe3XuT1UhIzoG9GAzbr2O7qoRZi8zAeIn2bvMWxopxsdbuPAilVJ0H4Ot4dENPWA1/62wqOHuCT5A==
Received: from DU7P189CA0014.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:552::21)
 by DB3PR10MB6858.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:43a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Thu, 10 Dec
 2026 09:50:23 +0000
Received: from DB1PEPF00050A01.eurprd03.prod.outlook.com
 (2603:10a6:10:552:cafe::9e) by DU7P189CA0014.outlook.office365.com
 (2603:10a6:10:552::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 09:50:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF00050A01.mail.protection.outlook.com (10.167.242.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 09:50:22 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:51:30 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:50:19 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Subject: [PATCH 0/3] STM32: PINCTRL and GPIO fixes
Date: Thu, 10 Dec 2026 10:49:38 +0100
Message-ID: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALJ1GmsC/yXM0QrCMAxA0V8ZebbQVB3ir4iUtoszol1JOhHG/
 t06Hw8X7gJKwqRw7hYQerPylBtw10G6hzyS4aEZnHU9OrRmLlqFwssXzqnK04+FJ3/jD6mJFg/
 UH0+4DxHaoQhtoQ0u1791jg9K9beEdf0CBtQ5s38AAAA=
X-Change-ID: 20261210-upstream_pinctrl_gpio_fixes-b014e65813ab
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
X-MS-TrafficTypeDiagnostic: DB1PEPF00050A01:EE_|DB3PR10MB6858:EE_
X-MS-Office365-Filtering-Correlation-Id: bb968c05-b65e-4694-7f35-08df56a30257
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003|261028144727099003|261026140227099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: OoiMYzMnynd6qrxl3io9S1Oa9uOgKf9I+cNivaFVssozV2Y7nO7mbzYrF6T1950M17QYImaedsEknbl9C3Jzuq51zcGy7ENwt+94np1LL50LbT05JGVeQd/MnuU2Azg6KicxP+rIRMA/OaP7fONI3z9+ZXgWb6ApmytUFjdMcm6jJeyulueSYEa4LlrROb5EIKLZW6/IyFBDU1S0kGQDaFuDZO9WTDv3nZUWbInwDRR8E5Cj90gnt1Ju4yADdTxD8/UDKxcZZj8s8n3+ZguSb9acze83GfQ6beSHFu9nLwFxXjOeF4SxOVmjJVQWIqEQxPWBX1sGBdkKMos+iQqyxx4STXtGNnDnHNOkAZn+0Jp4Sv9lYkDeDNAtLFFLLhO44i06fCyNgBG99pdBTXtoDB7oGX7GDxVPg3NZ+pOwRgwbFqLqJiZjKBcSalLzMVEEe8IeumMyUW0Kg0njFJM+9LxUq94Dvpnl7ChD8/IfYTe8hMl9UEZq832vgCiy3th/lwODysSsWCcJsmu6dTEoLVfs1UBtZH2ajlmhxQTytNnIkCdLhbFAsXic+ap27AwdIi18e5d6xBBfpRPrPxzSF/Gh/CB+rWi5thRyphJ1Y5WqYxIcBOelLQCpEZI875LvCfgsDQW+DgXV+JyW7GNPQOH39nhPIETJ/MF/dPAzV92m0jbDH1OuJMnDAZYGwXx3
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(261028144727099003)(261026140227099003)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: c27nrXOmTzye/9nHa8AokKlkDQ7hhbLWyAF18H7RilVfesWGyePStUmemb6VeL/O9gdeZVPV+UyKKJjYbmpQBLUxPtCo1khVUe24GQZ/JKyMJxa/mcDjICuMWR7lOF4Ec3W4uCWr5LOcZ9flvFWOOUM+rnGtQwbp/y0+KjvkclIBC2/yxRO6A7k8RECBDwZEoHSV3lmqx4k+NfTjPif84DPzfBilya6KykkJLnfXyiSq1YOO3tL5f/TBVrwMBXfac9kIbmdKuhQtpiVKc8KwWUBkA79S7sTO8zURUP9UP716x9Zh9wliiO+lay3kdWy5BcbEFYp22QKJgEAI8VhjcaerhVw1kgcYIJBhV40Oy2G/r2DzB0HnQB3orhjEpDlWDFr0QXbdgndkB14VyArJozmpQ2FaQetBGK3SLkSrRwVe+VBTmSaiC//FBvzJ3vug
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:50:22.7645 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bb968c05-b65e-4694-7f35-08df56a30257
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF00050A01.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB3PR10MB6858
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

On current STM32_U-boot_custodian/next branch HEAD (564eafd8c7fb)
several issues made CI build failed:
 - STM32F769-DISCO SPL binary size exceeds the 0x9000 bytes limit.
 - Sandbox build failed.

SPL size can be fixed by putting pinctrl IO SYNC and gpio RIF code
under compilation flag as these feature are only available for
STM32MP2XX SoC family.

Sandbox builds PINCTRL_STM32 without STM32_GPIO which trigger an
undefined reference. Make PINCTRL_STM32 depends on STM32_GPIO.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
Patrice Chotard (3):
      pinctrl: stm32: depend on STM32_GPIO
      pinctrl: stm32: Isolate IO sync code
      gpio: stm32: Isolate RIF related code

 drivers/gpio/stm32_gpio.c       |  67 ++++++++++++---------
 drivers/pinctrl/Kconfig         |   2 +-
 drivers/pinctrl/pinctrl_stm32.c | 130 ++++++++++++++++++++++------------------
 3 files changed, 111 insertions(+), 88 deletions(-)
---
base-commit: 564eafd8c7fb404c9f1efffcff3e84e2b97dfc03
change-id: 20261210-upstream_pinctrl_gpio_fixes-b014e65813ab

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

