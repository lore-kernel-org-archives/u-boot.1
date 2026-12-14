Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5EF4606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LKOWsogG;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gQn+FHGO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AB0C2605E9;
	Mon, 14 Dec 2026 16:37:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S95aXrJvFuHi; Mon, 14 Dec 2026 16:37:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D1E77605ED
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797266274;
	b=cgIpoamX0YKFvgtiAIKfZwoxVK7Kq9YMeYP6mSC/ZL+ntHYg7lDLF0ezqCVESwbedhK5
	 Me11WsNPrkOz9FG7nodKrJGPuLUdSZgI1L+4lW6VZ6nKToNHgles3IxnSbBUgPW/VqIs8
	 HTrZJMBi6rCGA8NmTF9tRNKgX3XUhiKhtZR+Z+wPNfAyI84b5XvGwG2BlNCniWf5QaqUn
	 obK4s9RUpTHkbEUU2XAy+XO+t6cgqJ5trI9iAHjo8+QL9ua2l9exPfqF+gXeuglIqiw6i
	 HqL1q9Igpgp5NwLO6dcmUGVMG25APk21WZlTObDAjIal2+nbcxevQBTv2tC1VAu2S5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797266274;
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
	bh=FJT1TAft0TtJk3ASbKZXaHNFIwEylply4c559ZC2ZuA=;
	b=e0S4kbFrC1QYEB5o9ttnbT6dNH3f5mgF3qfd1TuxGGDq5TmOTCefYXRYkszlKvOaMCvT
	 e8E469nQTF0RBzBZ6cJnO6rmQhHX156V9yL33G2s9qGneq2X3tZOXW4H/PJTeprefs0y4
	 yGCG3RWj69J1o9gnBDmG1d/fB0G24vdYlr+TxBl8iy3JshkzoUYKnTlLbFYAYu3h5RanT
	 36ckRiUGCFqg2EMco+BAjqykKO+ZwEUXTAPTZCLY58qfTsgrlne31TaVtO28yOYHkQkwg
	 mea4l205l3OZ2j3+BglGvVJTCqMyF9H47RXcluO7b+gOTp8LIhavoQq3eKqvXOp1Hbw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gQn+FHGO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797266274;
	bh=FJT1TAft0TtJk3ASbKZXaHNFIwEylply4c559ZC2ZuA=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LKOWsogGDLEC2sKz4GAfW0TUjN4ka2fWhbz4FlHO/VYVivZ/n+OkccixWNFxkyIm1
	 0jdcyJOV8H66+U29ahVS8jUgrvBBxRxasJ49frq0IQZz+Ro0KJ270nHlTP1cLk2/Sf
	 TPNq8WBKYs+Ug0qoxjUNfqRLyyrQ7naiL8l5ttmO7+wur/mJAShvLHDnVZ9eETNwm4
	 46xCvyXBl7AVFL0xuuplA+IrCYsAenSZac5+EHMc7bOMPM8b6wrxuLnTeyLH3a8eMa
	 tY9x4FrytfZAtu/aFREVv8KGEwiae1hIpcR9kuhNCLqOIAXNeDLIYsIOZ6qRV1pE0H
	 ylCEe+jko0WSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D1E77605ED;
	Mon, 14 Dec 2026 16:37:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 088D6D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:37:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EDA2C605ED
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:37:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tCMExXRj-5Pk for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:37:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BBB9E605E9
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=gQn+FHGO
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BBB9E605E9
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FJT1TAft0TtJk3ASbKZXaHNFIwEylply4c559ZC2ZuA=;
 b=gQn+FHGOSYkTMJChykOMrsAx0Up/m4eOLHg/LDwsIF35t4/hvW1N8x8OR+Caho08u36aSGxnz8xocOrGl6Km96XVI1DE2s2fUdObOzPEfhVJGkSGYuOASl1Id4C8ls3fIjfMVHp8blvqquXs64QgpmFxZQ8zyTvmiIVMN/LK1MUufuPv7thaW5qcej3VOgLMAvFrtrTrh9EjkGduFXBNdRJ//L54KUGzP8TOHi0Nb6sMeIkdiHIFCRd45GNzuaa6CF8EvsS43UTkZjxwpIT/VHglzxToLV26uBIwph3OzBFMMmuDCgjqYlePO6Lw/hFwCTNFHXiXoVDLmBBaOlfUQw==
Received: from AS9PR05CA0183.eurprd05.prod.outlook.com (2603:10a6:20b:495::19)
 by VE1PR10MB3869.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:164::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Mon, 14 Dec
 2026 16:37:46 +0000
Received: from AMS0EPF0000056D.eurprd02.prod.outlook.com
 (2603:10a6:20b:495:cafe::7d) by AS9PR05CA0183.outlook.office365.com
 (2603:10a6:20b:495::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 16:37:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS0EPF0000056D.mail.protection.outlook.com (10.167.242.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:37:46 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:38:58 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:37:35 +0100
Message-ID: <698ed837-2c6f-4f23-bfc6-35c1237d706a@foss.st.com>
Date: Mon, 14 Dec 2026 17:37:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/8] rng: stm32: add STM32MP21 support
To: Patrice Chotard <patrice.chotard@foss.st.com>, Heinrich Schuchardt
 <xypron.glpk@gmx.de>, <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Sughosh Ganu <sughosh.ganu@arm.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?B?TWF4aW1lIE3DqXLDqQ==?= <maxime.mere@foss.st.com>, Gatien Chevallier
 <gatien.chevallier@foss.st.com>, Nicolas Le Bayon
 <nicolas.le.bayon@foss.st.com>
References: <20261127-upstream_stm32_rng-v1-0-b8b4a9fdc8a8@foss.st.com>
 <20261127-upstream_stm32_rng-v1-6-b8b4a9fdc8a8@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261127-upstream_stm32_rng-v1-6-b8b4a9fdc8a8@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS0EPF0000056D:EE_|VE1PR10MB3869:EE_
X-MS-Office365-Filtering-Correlation-Id: 37c5c549-685a-4e60-bffe-08df5a009552
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: h46uS2dA5CUu0Gf7xVGWdRZer2XJMPywYecvL0QAhSvwkd/49KBEwoE+xnrePRHndjshdC/x7+2J9RPumeMUjSTMugVPpw7DcTuzlPgA+HQqHByE8Abb96eHebfOn8Jnd27Y0O/RTL5y1mRYOKmVytMMHvz/JKtFhcioF9BNU7FZQVBXAIzbEgDnF6831fazhjXgjMfJ0bulsfjQS4ikmNsy2iB0YlAlde7aeSmSMCQwwWQGLYYr/wjsPfMVzjR3J7VI7lQz029aqjjsHIGNkd1IK15+OJFjTwB+4dyAY2RRiEaT1TpUa4awn7VIrb07eWdIQF0oEOf70ZQKKv2OQUm6FuZ/6OOPSHHRziSkN76LS1oNk6Z2cwGMMLrOt5yGm4Um7yfBLgC0XyQLhJkzNSNxWTpDH4eGasAWtgfzG/1n3NlyVX80/4kZPnt+Chvnv+wOhIKaTu2WjcR86aOk0im4DFWJVHcRbEJa3V3Rra/X7rOc4dFUxtADyCD080+DisCBhRJ0d0Is20vlaW+iodpx6K2JoygFvWFac+lzWFYpl2bx0Y7zd/PPVY7/rry6lAA5Qfi3SK3OOznaZVQgQs27SRmNjsN/7LyHguAsAYKIUCGZim3luZ50hd24Y1VhJcPuheOk1h6NIv9/Mg5kzNoF2vjSm4OpbrL2pxy5fJ3v2l76ioljTV3ZeNrznxut5/yTMP7MScZHXFEJywv/ZQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UYmvX6jaGwDx52lEUnPYdRzrB13bPI7JBuQvlYkqKLBzAFJvk8i419R5TrZxZ364dCeFyyKXYa2FikIsznVRVHO9gk0yo0N9rFB/d6AEH/SpmwyEyA/iPHs6aER6cZ6OIiId5fFluwzq6IK8QeRsXfVWL3xmLOHpihJSn49ZfO3iVOb7tYM1ky6WaOdq2LNFwqaqKGaTbJsPN/KmBMriYbK69x2Rhi8XPKDVpW1CbYSieRBmHvC1FxJX1V6NFREaxDU6HTnbEe+5ZjAprocT/P44Nky3BKKJ5rBLNbTsQtEWxDD66oEbrqyO1N6WI1nJMzdcLDGgLA7wHwwaQnBrFOBAOb8wyiTEoPuSsQnQ5a01TZjkjDqopa40MVCaq7pCfoBWKr7IOv7FqlmjC1Pk8QbmJPyHUp0r53ymXseGFmzA90vvH10Y/DytHP88CEvf
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:37:46.0850 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 37c5c549-685a-4e60-bffe-08df5a009552
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS0EPF0000056D.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR10MB3869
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
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 11/27/26 14:04, Patrice Chotard wrote:
> From: Nicolas Le Bayon <nicolas.le.bayon@foss.st.com>
> 
> MP21 needs specific NSCR, HTCR and CR values to work properly.

minor: use STM32MP21 in commit message and not the SoC nickname MP21

> Set STM32MP21 clock speed to 8000000 Mhz to improve stability.
> 
> Signed-off-by: Nicolas Le Bayon <nicolas.le.bayon@foss.st.com>
> Signed-off-by: Maxime Méré <maxime.mere@foss.st.com>
> ---
>  drivers/rng/stm32_rng.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/drivers/rng/stm32_rng.c b/drivers/rng/stm32_rng.c
> index d96485a64fb..e3ef98e8d5d 100644
> --- a/drivers/rng/stm32_rng.c
> +++ b/drivers/rng/stm32_rng.c
> @@ -409,6 +409,15 @@ static const struct stm32_rng_data stm32mp25_rng_data = {
>  	.cr = 0xF00D00,
>  };
>  
> +static const struct stm32_rng_data stm32mp21_rng_data = {
> +	.has_cond_reset = true,
> +	.max_clock_rate = 8000000,
> +	.nb_clock = 2,
> +	.htcr = 0xAAC7,
> +	.nscr = 0x01FF,
> +	.cr = 0x00800D00,
> +};
> +
>  static const struct stm32_rng_data stm32mp13_rng_data = {
>  	.has_cond_reset = true,
>  	.max_clock_rate = 48000000,
> @@ -426,6 +435,7 @@ static const struct stm32_rng_data stm32_rng_data = {
>  
>  static const struct udevice_id stm32_rng_match[] = {
>  	{.compatible = "st,stm32mp25-rng", .data = (ulong)&stm32mp25_rng_data},
> +	{.compatible = "st,stm32mp21-rng", .data = (ulong)&stm32mp21_rng_data},
>  	{.compatible = "st,stm32mp13-rng", .data = (ulong)&stm32mp13_rng_data},
>  	{.compatible = "st,stm32-rng", .data = (ulong)&stm32_rng_data},
>  	{},
> 

with modification in commit message

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

