Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8B5606A334
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 19:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AyAZKEZf;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=KR5XIwVZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2452480AA2;
	Mon, 14 Dec 2026 19:05:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0-8Q0NpUedwI; Mon, 14 Dec 2026 19:05:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 544A080A70
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797275153;
	b=PtVunpXhmS0hdetveDj1qRB75xnnY4F4zrUp87sthnhbS06LMoPUAzrodgsqYZGWz367
	 alXQH+LTpZ63HwHtOkNKrQEfxl1AL+yyC50T2f1wCu1nyp8QBNcZMdnztbPWkpCULF7Gv
	 xDXc8b4yS+59CAMQwjdNhOu1lg224BEN14VEXtBUcsrRGR0y2ysSx8jUkU5TlwMcWA+ti
	 Ce1RZHySfZpRGRGRpkX42YeyUgs96Eh48UXGzlX4OS5DDEO4qoMLiYpFqJa/R9/kMKMx+
	 eVXIqJralWH1lqGsGEmJZuW/Wnwigr1cYRCbMunktzijXoRmfeHwtUBqy5GDgNpwIPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797275153;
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
	bh=rbAdkqDTQk9Ov2D/JKwZ2fr3LLVhN6J1vihxN4wVwlY=;
	b=ifOGxZr6j6UBkfgKkic0uOhXpC55c9Q9hsgpbVAstdqVmpZKW71NNEM1zt5lGOmYRbmr
	 n7mUdpkDVPSARe43Ma7l0SeoFum99OQFnaHaogj6yIx3vvrahN5KJQmlN5eKWOPdjv9dr
	 WAaY9+eyFQImG1wN3tFRAwV0+dOWTcwRs5OmUWCabSRl5HZIbhCgRvmEh6t2+AHOSlzJk
	 Ivj5tVQDYIZ8AKVXViuzUUQk/bDhMJ2QBPWit5fsco9prOzz/4AJoNeIhIHVa97LB6Uxv
	 9qxdkEMxr15CtdoFtDpsaiURgU5gsffNQ8YCUt/LclH/MNeUpFsNCla4YMcFUaWuNuA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=KR5XIwVZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797275153;
	bh=rbAdkqDTQk9Ov2D/JKwZ2fr3LLVhN6J1vihxN4wVwlY=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AyAZKEZfdU3rr1TKAEF1bNEhOUu8WUD+a5gshVwuEVvY43FcaCGuQgNoe3RHbbZTR
	 vJyWHsXISfUx7q+Ah8E+QXPH/etdeEwnfxoMDiU2J0eTqhLKhBGw3eYxutunRVLdgv
	 9SBNJoD3biMxNDfE7ibu16cTgjGSu938mxvn2HYTJbD7cK7k9UWE8ntiTuYeLTJYuP
	 syZsezO71Dk3RgVZvxPna22pQwJY6+CEIQmJSfN/4e1jalawQVhJDEqX0uE75fE7uw
	 6XCpxriq/l3Bsm//zcXyZNQZkSpvKc2jMMomLmVAMysVJmBLQEHIikQNSs6isGBSkZ
	 dVclz8aFwprtA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 544A080A70;
	Mon, 14 Dec 2026 19:05:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2811D4AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:05:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1080F80A70
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:05:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0pXqZNkq68wb for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 19:05:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A73CD80A58
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=KR5XIwVZ
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A73CD80A58
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rbAdkqDTQk9Ov2D/JKwZ2fr3LLVhN6J1vihxN4wVwlY=;
 b=KR5XIwVZidMe3uo5FNfMRC1AvIKd1/fVi4MgkE6m4iOpVkw/M78tZGT7lZ2Wu6cvLGNwQi5+nx/b+1BHM9/xx+xC1PcQxhZL7eOpN0yc+Rwds2JPRkYyC1osmU9PP+jJ2rXzteOnlPoTRn2JoHbpjT6Yo/znt7G2qcH2ns4VNY3DmjxJUacxpC6tT6UBpqZh5SyngMoGgrgYcTTfqy6q7hH67liuVFpxPLOAeiCQWjMH6wqKQ6auUAw7yprAlUHQVR05SHXLnmQRQwjr/D683bWQbB4y3poudr8lr0YOaYxHT2ss60zLEzFtdV/dSYO+iGSJLROH+rOShDBXwYdKrA==
Received: from ZR0P278CA0121.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:20::18)
 by GVXPR10MB8155.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:112::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Mon, 14 Dec
 2026 19:05:43 +0000
Received: from ZR1PEPF0000E45D.eurprd04.prod.outlook.com
 (2603:10a6:910:20:cafe::1c) by ZR0P278CA0121.outlook.office365.com
 (2603:10a6:910:20::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 19:05:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 ZR1PEPF0000E45D.mail.protection.outlook.com (10.167.241.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 19:05:42 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:07:15 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:05:41 +0100
Message-ID: <0d514279-9547-4380-bef2-09e3f72e6186@foss.st.com>
Date: Mon, 14 Dec 2026 20:05:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] clk: stm32: Replace dev_err() message in
 clk_stm32_resolve_clk_name()
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Gatien Chevallier <gatien.chevallier@foss.st.com>
References: <20261201-upstream_clock_update-v1-0-a81cd2bfbb77@foss.st.com>
 <20261201-upstream_clock_update-v1-2-a81cd2bfbb77@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261201-upstream_clock_update-v1-2-a81cd2bfbb77@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E45D:EE_|GVXPR10MB8155:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b3f858d-2a75-4ae0-48f7-08df5a15401d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: bU8W8SIQmVN02Q5vGnhhzU4dhJSop0HeiZ+hNYChbYj0Y4B4hqX2DyL4ZE63MztemK37yhwaC/RLRkyq1F9ie6L/0M6Aq8U0t2xzKEfV5tgtE4YUdCz2cM+8tr2yOJE2BU9JKuU7avwME79Zt9X++RoUUcXFYOXvOtwgI+qADCDeVsHitUED7rfr63Tc9nqtPQymQ5/vDvbvZhh2QMp788AjX/6HM+HIlruhiyr053FbUv/ux2WX8/oLw9ES37ehESKkyj6V0EbCvFKEHGFQ7zJEw6LTqwB0Ak7UWvV28f+yTRyZkS+SVtSvSKbiPOeAvrut5VRiOf2VrMCIopuCBaYNosmo/4Gl6odgjiMyxuHaBDl5o7gEBedUhBemezOyoASZ+/evH/BygOlnXFHdn10DrAFvx/QySvPz+TFB0y3RE3ncnqB4ld9CUOEuRgKCiEg9hiOqBhSDktW8ShPLGUcvBJNeAYYsy9jPzn7ajUYxZl9GUA2im3UwiiSJuLmFz22xxDDMF73F9+vdM9uy3TZ7uQvQI6jdCXWC+PMxD6/OuEeiRkY8ENfJZamGx46bRRNICcJ5CYnvuZ+adNkTX2Hjf2DuFfhIlYhiYzXR/qayDod8qfdpbGYqJJq+t0EQJ17m7rXp7x9W5H/YDTGbO32LE8HVv/pd16DD1MI5N3xKOEhTUgahnCBBeVjdPcPRbYREP4EL/H97CMFkXfxQKQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hgfyjVh2YYXEue4ewPGRkyUaHGXRYCdT1NaTCpu6zUOLuQnvy9vCMN1NNxen4jOeGKxrnUlaerhX+aIRfboYfHiHrnHCcYF2BbGEA+9+u3gL5UHn8KZgL3zEXDVFs4BsVYpB/tatoJFTI/6LaBvIpPeXEF3r32ReRanMyhA1jOKlF/z4752qTqu0zZaTZPDijuMoa90QhDswVrXFKcc9erb0PF7LSvOGwUS5qjAOJ2r2HyiCFjaoLxykb2hwHLhXkEZMnDZ4uAte++fi4gO21/Ntz57UDujiiYOrIhiqKx+15fFcZI7jZLuMWbJFRHMQ9Wje9CEypV0Rb7ZAb/ghnxaZwnmkYZRVX6caMzRgenx/Mub89WHAF4dG8/rZBLUB4XETMal7BaO0cttkvvqDzoh+1UqIwEdDRnyKJlFD3L/piOY7doOH+MWDvTblSyBm
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:05:42.6081 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b3f858d-2a75-4ae0-48f7-08df5a15401d
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E45D.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8155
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


On 12/1/26 15:49, Patrice Chotard wrote:
> Due to the particular case of DSI_TXBYTE which is not a SCMI clock and
> not declared in rcc node into SoC dtsi files, the phandle associated
> to DSI_TXBYTE is set to 0 in rcc node which cause
> dev_read_phandle_with_args() to return an error.


When the dsi clock phandle is set in <0>, result is -NOENT

So issue only when DSI is not present in SoC dtsi and it is not the case for all SoC, 

Issue for STM32MP251:

./arch/arm64/boot/dts/st/stm32mp251.dtsi

		rcc: clock-controller@44200000 {
			bootph-all;
			compatible = "st,stm32mp25-rcc";
			reg = <0x44200000 0x10000>;
			#clock-cells = <1>;
			#reset-cells = <1>;
			#access-controller-cells = <1>;
			clocks =
				<&scmi_clk CK_SCMI_HSE>,
...
				<&scmi_clk CK_SCMI_PLL3>,
				<0>					,<= DSI_TXBYTE offset
				<&scmi_clk CK_SCMI_HSI_KER_CK>,
				<&scmi_clk CK_SCMI_HSE_KER_CK>,
				<&scmi_clk CK_SCMI_MSI_KER_CK>;
			access-controllers = <&rifsc 156>;
		};

no problem for others SoC, with

./arch/arm64/boot/dts/st/stm32mp253.dtsi

		rcc: clock-controller@44200000 {
			bootph-all;
			compatible = "st,stm32mp25-rcc";
			reg = <0x44200000 0x10000>;
			#clock-cells = <1>;
			#reset-cells = <1>;
			#access-controller-cells = <1>;
			clocks =
				<&scmi_clk CK_SCMI_HSE>,
...
				<&scmi_clk CK_SCMI_PLL3>,
				<&dsi>,					<= DSI_TXBYTE offset
				<&scmi_clk CK_SCMI_HSI_KER_CK>,
				<&scmi_clk CK_SCMI_HSE_KER_CK>,
				<&scmi_clk CK_SCMI_MSI_KER_CK>;
			access-controllers = <&rifsc 156>;
		};

no link with SCMI and DSI_TXBYTE is never "declared" in rcc node

I propose a more simple commit message:

wiht SoC dtsi files without DSI support (stm32mp231.dtsi and stm32mp251.dtsi), the optinal phandle associated to DSI_TXBYTE is set to 0 in rcc node which cause dev_read_phandle_with_args() to return -ENOENT and RCC probe display a unexpected error.

> 
> Replace dev_err() by dev_dbg() in clk_stm32_resolve_clk_name().
> Add the clock index in dev_dbg() message.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/clk/stm32/clk-stm32-core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/stm32/clk-stm32-core.c b/drivers/clk/stm32/clk-stm32-core.c
> index cd6bdee5412..76f8b1461b3 100644
> --- a/drivers/clk/stm32/clk-stm32-core.c
> +++ b/drivers/clk/stm32/clk-stm32-core.c
> @@ -69,8 +69,8 @@ static int clk_stm32_resolve_clk_name(struct udevice *dev, int idx, const char *
>  
>  	ret = dev_read_phandle_with_args(dev, "clocks", "#clock-cells", 0, idx, &args);
>  	if (ret) {
> -		dev_err(dev, "%s: dev_read_phandle_with_args failed: err=%d\n",
> -			__func__, ret);
> +		dev_dbg(dev, "%s: dev_read_phandle_with_args failed with idx %d: err=%d\n",
> +			__func__, idx, ret);
>  		return ret;
>  	}
>  
> 
Fixes: 213f927a5928 ("clk: stm32: Update clock management for STM32MP13/25")


anyway it is only minor remarks, for mofication

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick


