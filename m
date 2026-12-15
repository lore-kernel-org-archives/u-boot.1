Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B14606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JKKGiseA;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=E/rC50O9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 005B380D47;
	Tue, 15 Dec 2026 14:40:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w-ZzbyZocDoD; Tue, 15 Dec 2026 14:40:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 343C581045
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797345639;
	b=iIDiBv1JWKAEd887P7op+d747QpnIfTKFAgDNCF6wxDE+zYg30ZnBzzi5ApZKA6xBDGV
	 HZogsCp1Rg4OfMcJGUoR94mVcCGMZvhT5kxY01QjRCv38SqU+yczJJEs/VIpPXlQQvIW7
	 O/uDr2XSLRarp/SzT1mTHUwvVGa628VKuxcQQ3hV5SuYxVJFzL5x0VVpaBqZu3a6GtfyZ
	 8rXYF/2N16Tg5nkiHFqEbvAgdQYn1+FKX/wmEfyc4tiIuDnkwKvYndVaD0Yr6eyKNJLo/
	 6FAu6Qsb4zBuKXVPeH9H2O3oKXbpswqJGr7RQdPftmEcBH9eJFVASWVyYYqnPkUH23Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797345639;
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
	bh=sMARbiKA07ge2kOMYWY8fdrChhdKueNuHpWY4sZ8z58=;
	b=RPt1wPBZom0S10B0g6TclapyIRhr2ByLGM+emxb1Q4VSRNSJsDPf73RR1Sqbe+cokV6F
	 XxxpjeizIOmVX+0NL/uwjevvPGdC6seIuFDu0YGj+yQGz2L1BcTXajMGFVQrsEBiXFiBP
	 8eLzTGH1Um7qbTgq2W3hN/r30807I52Qye3JG6m4eAu9c63cECIywOmHLGeS+e+1HikO4
	 OVKmASGLcg55USAe6R+rBDVBHYf2cfz6Sid2x4ZWZOBqxRcQrk0WJl12ruxafuuMVWERv
	 rXQwIchtctkwbAC+RPrCDvFWyq78yz4oPLAWjoUgkw1pie14UDCX4u7P3Nr35Tp9ggA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="E/rC50O9";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797345639;
	bh=sMARbiKA07ge2kOMYWY8fdrChhdKueNuHpWY4sZ8z58=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JKKGiseAKkNPpq6mdPv4V8R3R8N3Rv6tgfkYnLqbOSixddAkuksAf1Wi2JZ2fZLPm
	 EJxRnKaf7OoGLV2X10BMZgxKohKG5knKxPs1ZyXbW93yXr65l3Dd5k3+jrZtWYe4zE
	 Pg5v/QyXFm/5PDuf/AKXishisV4+5S18nIiZZsi15XRSxmTfJV+yPlhTJZdb3XhmTf
	 P0wANwLqxgEc/Ms6pqihIEUKVaOF9IMoY3UWBffSqbGCrOfG+/3erskFGVBGoFmWI7
	 /5gvyQjnAEMjXh2EPQkePkKwgp7Gl9dQ7hMiY0JfE7lbMwzz9kmAt5V/STxX792tvC
	 SLVxr1Gap0rXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 343C581045;
	Tue, 15 Dec 2026 14:40:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A848372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:40:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E456181045
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:40:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TM0OPcmYILaB for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:40:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 93DF180D47
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=E/rC50O9
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 93DF180D47
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sMARbiKA07ge2kOMYWY8fdrChhdKueNuHpWY4sZ8z58=;
 b=E/rC50O9d8YHh0scA4S7EOVAOg5aFEsW9pl6KYumx8IOcuxo45uVj/itZ/hg7Xa0nxzuqFPP9vOLAort7+lJR7i09g4z4VW0ZpaZRZiZDFuoJqbea3DoqV5TomnUJkB11+bGyRNL31J5XSG2IVkMD9ncSSg+wG7ecbBJ4hvI0SSCN+o+kXH7ZIPAiGg98lBc/dDEFP2+rAdgRh6vT9ORoN2zxB5Jk4lKPM52zvbJOKdGC8APABxt8clS7pNbZPu0N045khFDckXOlyafF2kg99cgQg1lObD1/hqln+7/KXevmPgi83Yka2xCfHl72LzqX0lZ2JwNeuMzCApBJYpLiQ==
Received: from DB8PR04CA0019.eurprd04.prod.outlook.com (2603:10a6:10:110::29)
 by PA1PR10MB941089.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:54f::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 14:40:29 +0000
Received: from DB1PEPF000509E2.eurprd03.prod.outlook.com
 (2603:10a6:10:110:cafe::74) by DB8PR04CA0019.outlook.office365.com
 (2603:10a6:10:110::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 15
 Dec 2026 14:40:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF000509E2.mail.protection.outlook.com (10.167.242.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 14:40:29 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:41:31 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:40:08 +0100
Message-ID: <5fd42178-07de-42de-84dc-19753a841247@foss.st.com>
Date: Tue, 15 Dec 2026 15:40:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] clk: stm32: Replace dev_err() message in
 clk_stm32_resolve_clk_name()
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Gatien Chevallier <gatien.chevallier@foss.st.com>
References: <20261201-upstream_clock_update-v1-0-a81cd2bfbb77@foss.st.com>
 <20261201-upstream_clock_update-v1-2-a81cd2bfbb77@foss.st.com>
 <0d514279-9547-4380-bef2-09e3f72e6186@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <0d514279-9547-4380-bef2-09e3f72e6186@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E2:EE_|PA1PR10MB941089:EE_
X-MS-Office365-Filtering-Correlation-Id: c16ff294-bfbb-47f3-294f-08df5ab95d76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|261022105027099003|261021123027099003|10067099003|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261026140227099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: ZbffIi4ZE30553h6Kvd24kPHuRXEhq7zhmXcl/BjjDlm3Gs9X/ksyfltgfRcXUvS/uEC6LRNYp1lpoDyHK/+SWKpGfx7x5m+ZWGDIYHkPAKHGTeyUci+J5vDyRluQy3AnRY1cb5q3dVQwf5Sulh+j18CXdyBU8LzLOsqb0TdDdY3TX3Q4aO7+rymmUrJMqV6P9CocKREPsW1Mvo7VMU6d5jSFgjH2N5TvqjaxrXVY1qaBW8AywpamycEOVE7n6JcjqDoayKqMfFJhgYMNy2n52aNn905p0eHjtjxpIkDrjyarRjt2e9YEOLxSdakdlzKZEkeGk6Pl54mFiTkrO1hucwuWe8atHEdEn8FM60ecM3b7dMiB/tUQs00fAz924n1a4qUapWp7AVKVpJsj1KiuYU48qXRiXaZoHV0g6z1MEkS1h74Pi+lres9IwZgcrCgGqOlJMoxX8lD09BVeQOlfmdQ/p9Od+2AbNkSps6pSVZRaEgggBfVMyQoVMqSnU3udRKTk+d4c04mPTNtt4lnyDImaPrTNI9rf+ubRPEyxiNp5/P8DaO2a+skEietZEf44TqUCmvISKhb/sXdv/6HcMARWz/hSQUOVv4SDzYHjyZMMrMid85g1hVQb1Rn0sv4cmvRZw1gMxXIdeW9xlW4XLqml/w3Pm2LvTfMG4IM6fZOZS6mPPlNqOyNn6r31E+FfuUkiF+LdkXLjopeeaJmrw==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(261022105027099003)(261021123027099003)(10067099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: X0I0BVyF+qnrYpKa4uBs/Q5gPqrZKLQSTxSSylbwNUQdkXuW6e1ut6+S83FZHewT6yYuHnSGmo3iX38NJsJNWegTQrfHJixrKJ3mB7MhIliGd/OtFPK0Sw0gC/51k3BAFL1qHJb6gvq88eXWJbGlq3ITSzde/8VEVCYD+9Jdg5PHtuAUCTQNBqHin/pd6jYBjNaM+hn0GRrMiapcFeajQv0sKGpvVttGpM5SHiO4SF2uozCW6H9tmDCArjTZQegMX6QNAkCseFNrAj0CCWjbYYokwoKdh6lDvd/vg0FCVLn6Uq7oFeDhOz6WCKNdD2SBmQFAo38tCQ8hVJIsCJVyO89lhnOP8bt60QQ7SqIrbnTQT+A7RAVbAo0/Xyjo6mHiB+YuEEVCTOXD1SuaWPiDje0Fp4Le4MJneaBw/ds8aqGdbCt6IyZnOD1TcFxdW4g2
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:40:29.2294 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c16ff294-bfbb-47f3-294f-08df5ab95d76
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E2.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB941089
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



On 12/14/26 20:05, Patrick DELAUNAY wrote:
> 
> On 12/1/26 15:49, Patrice Chotard wrote:
>> Due to the particular case of DSI_TXBYTE which is not a SCMI clock and
>> not declared in rcc node into SoC dtsi files, the phandle associated
>> to DSI_TXBYTE is set to 0 in rcc node which cause
>> dev_read_phandle_with_args() to return an error.
> 
> 
> When the dsi clock phandle is set in <0>, result is -NOENT
> 
> So issue only when DSI is not present in SoC dtsi and it is not the case for all SoC, 
> 
> Issue for STM32MP251:
> 
> ./arch/arm64/boot/dts/st/stm32mp251.dtsi
> 
> 		rcc: clock-controller@44200000 {
> 			bootph-all;
> 			compatible = "st,stm32mp25-rcc";
> 			reg = <0x44200000 0x10000>;
> 			#clock-cells = <1>;
> 			#reset-cells = <1>;
> 			#access-controller-cells = <1>;
> 			clocks =
> 				<&scmi_clk CK_SCMI_HSE>,
> ...
> 				<&scmi_clk CK_SCMI_PLL3>,
> 				<0>					,<= DSI_TXBYTE offset
> 				<&scmi_clk CK_SCMI_HSI_KER_CK>,
> 				<&scmi_clk CK_SCMI_HSE_KER_CK>,
> 				<&scmi_clk CK_SCMI_MSI_KER_CK>;
> 			access-controllers = <&rifsc 156>;
> 		};
> 
> no problem for others SoC, with
> 
> ./arch/arm64/boot/dts/st/stm32mp253.dtsi
> 
> 		rcc: clock-controller@44200000 {
> 			bootph-all;
> 			compatible = "st,stm32mp25-rcc";
> 			reg = <0x44200000 0x10000>;
> 			#clock-cells = <1>;
> 			#reset-cells = <1>;
> 			#access-controller-cells = <1>;
> 			clocks =
> 				<&scmi_clk CK_SCMI_HSE>,
> ...
> 				<&scmi_clk CK_SCMI_PLL3>,
> 				<&dsi>,					<= DSI_TXBYTE offset
> 				<&scmi_clk CK_SCMI_HSI_KER_CK>,
> 				<&scmi_clk CK_SCMI_HSE_KER_CK>,
> 				<&scmi_clk CK_SCMI_MSI_KER_CK>;
> 			access-controllers = <&rifsc 156>;
> 		};
> 
> no link with SCMI and DSI_TXBYTE is never "declared" in rcc node
> 
> I propose a more simple commit message:
> 
> wiht SoC dtsi files without DSI support (stm32mp231.dtsi and stm32mp251.dtsi), the optinal phandle associated to DSI_TXBYTE is set to 0 in rcc node which cause dev_read_phandle_with_args() to return -ENOENT and RCC probe display a unexpected error.

Ok, commit message will be updated when merging

Thanks
Patrice

> 
>>
>> Replace dev_err() by dev_dbg() in clk_stm32_resolve_clk_name().
>> Add the clock index in dev_dbg() message.
>>
>> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
>> ---
>>  drivers/clk/stm32/clk-stm32-core.c | 4 ++--
>>  1 file changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/clk/stm32/clk-stm32-core.c b/drivers/clk/stm32/clk-stm32-core.c
>> index cd6bdee5412..76f8b1461b3 100644
>> --- a/drivers/clk/stm32/clk-stm32-core.c
>> +++ b/drivers/clk/stm32/clk-stm32-core.c
>> @@ -69,8 +69,8 @@ static int clk_stm32_resolve_clk_name(struct udevice *dev, int idx, const char *
>>  
>>  	ret = dev_read_phandle_with_args(dev, "clocks", "#clock-cells", 0, idx, &args);
>>  	if (ret) {
>> -		dev_err(dev, "%s: dev_read_phandle_with_args failed: err=%d\n",
>> -			__func__, ret);
>> +		dev_dbg(dev, "%s: dev_read_phandle_with_args failed with idx %d: err=%d\n",
>> +			__func__, idx, ret);
>>  		return ret;
>>  	}
>>  
>>
> Fixes: 213f927a5928 ("clk: stm32: Update clock management for STM32MP13/25")
> 
> 
> anyway it is only minor remarks, for mofication
> 
> Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> 
> Thanks
> Patrick

