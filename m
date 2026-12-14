Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8314B606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bD5tJwe/;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=CzoY3imH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5F661809EC;
	Mon, 14 Dec 2026 16:38:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dzLJGkIXmpep; Mon, 14 Dec 2026 16:38:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A41B980C4E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797266299;
	b=Mnidg72fG1UCDRGvI4A0Bk3n0aiwFFuULVayisiUAlZkYzUrcOkVbeqpbq3ncYXppC7D
	 wHUwEATHiULyTUYh1JcxC147EqmTjRjaJ72pKpSVzMZMV/tdDE4ctxXyUJ5HsvjGuvuVr
	 cWSjOMkTtRnbGDavhBapwmgWEbCFoLFCTLPhojNndgI1MOADszjrDHHlGtWO2PPbwbTW3
	 4wP/+QnFZcXE7qGy7KyvBVaWjhxHt9TbH6gHsoVgsa1ApCwzUTdoXCmxfmQ+/AndxrllR
	 5GQrtmNdKGnMT7IGjhWAICjUfMf7hwrhAQoVh07pKd61FNtaU2xHwCgFPkSgXjArZhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797266299;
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
	bh=tXiA4anfRs2GcTwPuMJJhPDlD1+497cFCGK7967rX3g=;
	b=XBk6XDCeHrQDhwtN8lDtaDl9HPvHD0YB6YYbF+99BoKZSpPRYTRm5mcty2LJpg/h+6b5
	 ITeUjgq0kk4tXFDuU+1mG3TUbnms6oqdHlDpIR3gVDCoI3WPrTcwcHRuU9ztyszGrVgDU
	 J8Xs0dJkmk+fUYKqLHYEMzOpDaa2LPqA/Z4M7WtTfX47SWMKhnkEiwv7ZnQsVQPcTdqGh
	 iS4tPRGToPha22CDft22g6u5V/R7gMBzOjl+YxsTeZEECNbtpplodzgf7NW6GffWxXsAm
	 a9of5skUcNZXrKb094saNlDgc6TdA4OulZzwGkhhtCVZEov0mBfo00Z10lqVHmNKhjQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797266299;
	bh=tXiA4anfRs2GcTwPuMJJhPDlD1+497cFCGK7967rX3g=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bD5tJwe/kr5FnokQT1m9lfw+gNtJb5Gyg8FdBA5V39PZ67KXqcAZOq9dJ4P5seLXT
	 e1DnYTMXl6kA2MOdgaxlHu/C5yIRc24ZqqpDpr1B/A+D7iM7NNnETXTh2jhSRv1kPQ
	 kGhjymBqZ6X8VYGFzvRJ4iMf6sTrtSUgBh4moX1IjlXBNI9IL+eqYvFC3+qOFYcJM1
	 QCN0VSqAIcHR5Sn/mkFkktCnQXdrmO12dCQHvECrr57LQrJJwdSY9ZTOCp+87dXkRx
	 RNut8RvIW6Lu+TA2WMlL5v9BGbEqs/BVwE2Lm3FdUI3g3sJcEB3TRZv0msQSc6xwhZ
	 SdVMsBtZdM0Uw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A41B980C4E;
	Mon, 14 Dec 2026 16:38:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 69F1F1E3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:38:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5C6EC60600
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:38:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RWeXHCZZyG5Y for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:38:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7684F605DB
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=CzoY3imH
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7684F605DB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tXiA4anfRs2GcTwPuMJJhPDlD1+497cFCGK7967rX3g=;
 b=CzoY3imHi7XFKPlNUV1fdYA7zTmYZU3NExfUr2ZmZwwzW9jsdkRkA54QhLr0HZ2rcoN9oEiIntbArdIykSVQ7bcN7ELMBcPplRnGSjfB2RJp624R36CLUJpsfzA2Fs+LJnvW2zFuytvyRG4012wezyTEM1pkzQoSGC+WmRncFECGtuB/jQme5rlqR2x7uOcHNWajdbrZzo36Z9maL626D/aToc9WndoqcaCDpfRpzcSrePqFe4CVqLixQVqRSOpRRiGS37PIqZv9GaGpqYuGBInVlt/YuWbwOluDeJDuT072j3c3S4zb2qklEQheYZa3Zbj54Pk6UM9bknFaRhDpcA==
Received: from AS8P189CA0029.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:31f::15)
 by GV1PR10MB409108.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:137::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Mon, 14 Dec
 2026 16:38:11 +0000
Received: from DB3PEPF0000885C.eurprd02.prod.outlook.com
 (2603:10a6:20b:31f:cafe::95) by AS8P189CA0029.outlook.office365.com
 (2603:10a6:20b:31f::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 16:38:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB3PEPF0000885C.mail.protection.outlook.com (10.167.242.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:38:08 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:39:41 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:38:07 +0100
Message-ID: <ebf5d576-32ae-46b4-87a2-7310d1a522aa@foss.st.com>
Date: Mon, 14 Dec 2026 17:38:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7/8] configs: stm32mp21: activate CONFIG_RNG_STM32
To: Patrice Chotard <patrice.chotard@foss.st.com>, Heinrich Schuchardt
 <xypron.glpk@gmx.de>, <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Sughosh Ganu <sughosh.ganu@arm.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?B?TWF4aW1lIE3DqXLDqQ==?= <maxime.mere@foss.st.com>, Gatien Chevallier
 <gatien.chevallier@foss.st.com>, Nicolas Le Bayon
 <nicolas.le.bayon@foss.st.com>
References: <20261127-upstream_stm32_rng-v1-0-b8b4a9fdc8a8@foss.st.com>
 <20261127-upstream_stm32_rng-v1-7-b8b4a9fdc8a8@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261127-upstream_stm32_rng-v1-7-b8b4a9fdc8a8@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885C:EE_|GV1PR10MB409108:EE_
X-MS-Office365-Filtering-Correlation-Id: aa5babb6-715b-4afc-69c0-08df5a00a2f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: MGLnuWjCD6TrH/IR7Xl129V70/D5Gq5zilzyGV0qqRGiQVKlG9vUV+gOv0xup1G5nc1idXkRWGDXjH45y/+88yWX5M2gDNscbiG6w+d0xE+KmODjXFjNvYrrAdArSpVmwH6XoWO2yGtPF9XsxRajMfgwmthnCBANqzYv9WbLTn82Ad/HrwYJfVqF93zneqmW4e2GS2ZSP0rnMbUdofjCcZ2qwxGAbVisNQwW+Qe+IC3R5Un3Hu4cG6nKlCJfACDu1H7BXP0qknwyWH0bteVBj6bN5t1RRxjFM5Yv0T0ULVJXLGXMsrTjL4C+MswlQC9fiaYtcEF0OfZ3b0C9Y6rKUJNuP0itgU3SpBmBVkOkOjff6ossf85bUihcXy/ocIw1d+qhByZTbFqvQo0F5m+0VuJL1aBWUND0t4vkRoYkQ5hNJ6Hy9ONJ6kUUsvC9hgJdjEqkh2pGpqwLOtitZAdnfkbONY+pPoBnpqXSjvNjpLmyi4ABjteFzVrqc4Sa839MkmmLPjFHnF9+eT0vFcf0xqoQdnwqAOwkw0MD3gqkzlmWlQEmxpZa9ruNfkIPQGlONYQEGWocF2zAwStQRTv3TBZCUmHCMzsiMrWABiQE0yhdfMJ1jSBI94bBWUS84F7iFHI3USaAQFlQ1hNrGGHxyF6kVoe3970nxQKf4tB1DMKO2GcCB+heBLaI0lUNJOWk0Ac7puNNvcHcE6YR2X3kzg==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NwPnpjr4dFKEWfHK8rkzagBpvmDDWgfRicT317We0neYaUoAE8K0Nk07c98axfH4WqOSB0NuBSqung0YYllStocBaHc7AJuJa5BRPVsRHNDIAG9UbWjD2qYYEv809lEclA4aysc89hOlVzp5unakWTg2xkeqQ/8C059fHlbABhL+of4zUhWvftNk6+rN7fNDpXpa1mndnDYxNwsfCo0Z4dzqrsJfCnoxOobo7A9vB4dp2QfbRtbWNapg5MsU3biNxzZZxbIycBETzGUSpKR4N9C7DqWeL2cS8vE3YAAe0t0VoSMlCTnmi+EiqvLino4vW2pQync7tWFa/1YLUb6JcNCBUtzgNySTMUl6XtIep4yk+y+mTh9oSGJWhP5G0vXcNLtFthhp/FCdSAn1oHeFtmsAq8jlIfBU96rM8ay0BmJRHayKfRvcNjxeGCl2LYxu
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:38:08.9046 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa5babb6-715b-4afc-69c0-08df5a00a2f3
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF0000885C.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB409108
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

Hi,

On 11/27/26 14:04, Patrice Chotard wrote:
> Activate the support of RNG on STM32MP21 platforms.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  configs/stm32mp21_defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/configs/stm32mp21_defconfig b/configs/stm32mp21_defconfig
> index 22077e1291b..35b6031d3f8 100644
> --- a/configs/stm32mp21_defconfig
> +++ b/configs/stm32mp21_defconfig
> @@ -68,6 +68,7 @@ CONFIG_DM_REGULATOR_GPIO=y
>  CONFIG_RAM=y
>  # CONFIG_STM32MP1_DDR is not set
>  CONFIG_DM_RNG=y
> +CONFIG_RNG_STM32=y
>  CONFIG_SERIAL_RX_BUFFER=y
>  CONFIG_SPI=y
>  CONFIG_DM_SPI=y
> 



Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

