Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 103A6606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 10:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Xhjlo7aI;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gzs4hIDA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CDAD160AE1;
	Tue, 15 Dec 2026 10:49:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uIm2flZKJEdt; Tue, 15 Dec 2026 10:49:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 17ACC608A0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797331798;
	b=JKQXFG6KJX0RtfnEZhy0wB2IzPzjg+oV/hBwOXr8HVeYXPcKQ/mmvrOzob+q5d06BsSc
	 EvwzONgpbBiakKTLxJWpLhx5pOn58g/M9v9/QjPDi6wuTi0m53xXA2svl4LTu6dPU1k+f
	 /zcmSdjKz8nqSBUAuKWtBy43EcyL9dchfuZJOJhEz1uezrrnenjwM2zv60OllChQqc4F3
	 FOYuqDItY9pZ0bO5hOcUS+WXwvV1nau5DKtReYxbogRwVRPptjjw5qsgUhBSeV2qCFHrl
	 0I+Q3GlgeAe7GCqARtazCey/h0MtSN33R32p2XcjlG6Cs6CA/C2968+YJjekLRXtLJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797331798;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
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
	bh=WVHbFFeUdpjXLpk4yV8J6BkDzVtL93rm8pPQnc9eH3M=;
	b=EjE0am62tK06C8Y+3xAJv9XO7AlB1L1GQAuDdneTFqWT/II90G0tZpsBsHurzbSdEAvX
	 fykEIcHKVZ5oIZ56tcCqtxSjV7gacKUtQwsle5n32nApxUXn24p/8IicJnZevBsrhgkbS
	 2ihwt1b6wteHEnc/kPYDTQI5k6Dzg7cE8YTqFyt4OkiritqpJEOYEF/je9yokO2wOR9rw
	 i16VhezuDXgZpJWQ94mVlKQmylsipx433vF6nJkIIZeKdvTOWZw/8uQT9MbUtQpB1HswW
	 Su6PdOau1Bl3wFy/AgIDzcjen/59itPin1WdwNdCU6nB9oDa9xYC2gn0cziuw7FOH+w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797331798;
	bh=WVHbFFeUdpjXLpk4yV8J6BkDzVtL93rm8pPQnc9eH3M=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Xhjlo7aIzaN8kpZ58ogzl0Cd7nLtkF7u9nHE1pEY7xAIrUBReo/QeGtuKCbPapS5r
	 7dnQxIGOgAsg2cKy/vwqxDWu4Nm/cbijm/B/ibdgYDOd033XMcsVvrWiz1fBxgDYul
	 qSy/J705mi7Q+JgU3n1T6S6nxz+JLtKgi7Fj7XmcD2HHaVmp8cEGEngr7rrpZxl6zQ
	 GxLT/D5GZK1igjc625iebIEKUwCQ0UD9KIyjx8KO2mwfZ43S/AXGrb2E6qyYOZ6C4Y
	 mINuAFf28ylHP+xUkU8HdszSabnq4obnc4Bq71nEpStw4PbhcIVFKqEr6qbChYcNM9
	 P3rLP0q5b2oBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 17ACC608A0;
	Tue, 15 Dec 2026 10:49:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 49A92D3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:49:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2F0A24031E
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:49:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RcUn9HYJBua7 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 10:49:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 16A92402F6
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
 header.s=selector2 header.b=gzs4hIDA
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 16A92402F6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WVHbFFeUdpjXLpk4yV8J6BkDzVtL93rm8pPQnc9eH3M=;
 b=gzs4hIDAKrV6bhGKB94eSZvNoSc4wBPQWdKBmBwD/nup8qpv+pWqSbNKIuGQ9tlIEDkpfkamKdJeAptnq9PenZqMsAPDj2UDnVd8WMFm9DgBas/tO5vJcDCxUipx+mAqQDN8pCWIixITujfB8k2agCck4WdTpcV5lvwZQMuPru9EKXhrDHT+a1EDerI16dVBoMP0CLVjbnuejNyICmRukMl9HCim3UD7I2TgRv68dNWqD+L4ODMPPgQ9jTDfDYdfYjcZSTqkNE/lRDZ1/wv6uWZPt+j5vWbXwYlIjiB+Pe9EJ3tv5UylCU3f6wIE0ZggQ06jFMduhtbcS4bUXJwvAQ==
Received: from DB3PR08CA0011.eurprd08.prod.outlook.com (2603:10a6:8::44) by
 AS1PR10MB5531.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:476::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Tue, 15 Dec
 2026 10:48:44 +0000
Received: from MA3PEPF00000406.eurprd04.prod.outlook.com
 (2603:10a6:8:0:cafe::36) by DB3PR08CA0011.outlook.office365.com
 (2603:10a6:8::44) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 10:48:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MA3PEPF00000406.mail.protection.outlook.com (10.167.241.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 15 Dec 2026 10:48:42 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 11:50:04 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 11:48:41 +0100
Message-ID: <14174e79-80c5-47a4-bd63-4202d290716b@foss.st.com>
Date: Tue, 15 Dec 2026 11:48:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] STM32: PINCTRL and GPIO fixes
To: <u-boot@lists.u-boot-project.org>,
 <uboot-stm32@st-md-mailman.stormreply.com>
CC: Tom Rini <trini@konsulko.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
 Linus Walleij <linusw@kernel.org>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Antonio Borneo <antonio.borneo@foss.st.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Fabien Dessenne
 <fabien.dessenne@foss.st.com>
References: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MA3PEPF00000406:EE_|AS1PR10MB5531:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b2c4c20-05f4-447d-b3d2-08df5a98fc3a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: wn5emSKhDw0N9pHzERlJKY8nTeOp54gbn6E7qHbPeHpGjwsMkdULuet71US4VVFazDZDgYaloy6ig8LsUV6iou4Rf4MIzj2JOuOAi2Bn2cJGupcV00RBY9+/3O28lAGupsRML149aB6POg+YE6a/5zTg9pVnDV5FFnqAWco4kmfUAyyvmeMed0igxtlLgL5Fu7J+i9VjpEoSS9/pWoWA/fg2YAtuFt+AikE+CLpAy6LxmtRAxU9DtVdyDJOSq7b+eu/aSH1nz5zEA9WGMPHd8ATsMkSZjPa2vboFIBk0R3v5x6OZzp2oP33TxBNcCEjI1ZSE1dMuqU2Ifq7/8rauruGE/BkqvHKfTDHTLChL3c9uvvSiopVMt0H54ySCo7Puqn5qpKe/kMl3nAboR4/ptm3fhDbgye4kQoUpv+ahnmMYFKbywmsZBqwO1d1NDHAI5vF7jKb/udFzelz6HA2dVNLn92R+TkyBnPirvoXp2sQAlIUpmsNnt2M/C/9NI7xlLiqFzx5T7D7M21aS9p4RTiJhtANIATy76U5U1IbHirotmEhlCXzlnjwr8lhD5UIFbxRFdppf7keyYHk0AfdAPD43Kkq0EQFj1BMUXA9tMgipZpYyWtxfSTqdw0H1L/2TKB1dwLRAEQOFY8Zo24MiUca6IH8IKOVOTZ5p4YQgrNC3dqQsHa4S1jLU3cgG1kuY
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gSojgwZBPc5zy/GSD+NzkVCb3oNx++YjLBJwYbMZ/xfxMr6FNJdR3qjOj5SdnE3xj5ikYI56PGhWNP6ZctvcIwM6/yJBjnmnoY3emC+cJZphGPjCEYReqz9P5ygF+uRGWH96uzz73ee1HUePxYOl54KVj3OLc5zgoHjFQ6UbI4DElvcSSgAFWzsdnn/VQds7KVPfD6TiCCq4LOFn+j9cdjIj/ut4cIDNEspwx64LRtTSryp5Neh2X5dPayYjVTMfgm74+gTNmNNCe253M/zML7gpRNoVxQRv6Y3v4s+bB2xGE8V4BrC16KJIkFcNB0lwHHIFrIkUStC0yImH7R/2b47m4TgzbmuIZNlrduaHHPt7e+DDPXleRCZfC9inIOFiD5Ijgw9yRxAQAzSgCxiR75Ay/V7QYaVa/Tit9ICHesj1xk5/J6hShOwilh+OIW5e
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:48:42.1951 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b2c4c20-05f4-447d-b3d2-08df5a98fc3a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MA3PEPF00000406.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR10MB5531
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 10:49, Patrice Chotard wrote:
> On current STM32_U-boot_custodian/next branch HEAD (564eafd8c7fb)
> several issues made CI build failed:
>  - STM32F769-DISCO SPL binary size exceeds the 0x9000 bytes limit.
>  - Sandbox build failed.
> 
> SPL size can be fixed by putting pinctrl IO SYNC and gpio RIF code
> under compilation flag as these feature are only available for
> STM32MP2XX SoC family.
> 
> Sandbox builds PINCTRL_STM32 without STM32_GPIO which trigger an
> undefined reference. Make PINCTRL_STM32 depends on STM32_GPIO.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
> Patrice Chotard (3):
>       pinctrl: stm32: depend on STM32_GPIO
>       pinctrl: stm32: Isolate IO sync code
>       gpio: stm32: Isolate RIF related code
> 
>  drivers/gpio/stm32_gpio.c       |  67 ++++++++++++---------
>  drivers/pinctrl/Kconfig         |   2 +-
>  drivers/pinctrl/pinctrl_stm32.c | 130 ++++++++++++++++++++++------------------
>  3 files changed, 111 insertions(+), 88 deletions(-)
> ---
> base-commit: 564eafd8c7fb404c9f1efffcff3e84e2b97dfc03
> change-id: 20261210-upstream_pinctrl_gpio_fixes-b014e65813ab
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>

For the whole series:

Applied to u-boot-stm32/next

Thanks
Patrice
