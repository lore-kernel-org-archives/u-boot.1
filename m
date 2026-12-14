Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCFD606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zn+crz8B;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=nOLzb539
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 09382607A0;
	Mon, 14 Dec 2026 16:28:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8G6LVZEcSrHQ; Mon, 14 Dec 2026 16:28:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3C08360851
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797265731;
	b=c/nPjD902HFlRETKXwxix9fCpAEuJTxYajxNfG6uR+Fz/mmyDWjaZsiVcIf7t3R9dTDl
	 JtBlknh+OXOTEK/iNd8T5B5CFQEIHorlPi18zVMH4CRrIUZkDzooxeYN5aLdCTmEmxED/
	 lQYg5RtVzu4WkGTs0t473pmMAlpX2imvcW/PmHj93hFVRW8fSmPrF+qddMHgBCvw8Jijt
	 Kkqi5SYh/wr8vznS7yCG5BXFbKzFAOAXRJCZ7GFLajjIdl98U/4cirY/8aJW0rB9ylQJi
	 RsuWvW4yuYrk3+62+yg1tP/gbrF8XaftEuj6ledkYn2u2zbJCbWRLiMo/gtdCatEZWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797265731;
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
	bh=j26DdKcvX2zKtcGpqVlYQaEaEHjHeTmHAC/OhccmhvE=;
	b=os3mV8Ai1YjutnYHpO5VuLTS7QzRziV9qqNQY/xwVMSeyT38u3+xstO2ADtV913IhNGj
	 p6fuJqgOFAAZCjx4y49Ob57kpNvsTY365c9NQfVav//Bd6Yv/4ZfKxF4GiQ0yhFFw0cv9
	 L3NaZevx0QfyzRWKcEHsJwfb8cQYftLFPWYxm/Z8HzoN9ex2Ez1qfLo06OS31nLInLV8p
	 bQMD1NW/2xsF6YRddevTcfMl+KZo4kdZlqAm00g96k4S0op+FJ5G5dKkEnuv7d71qMYdy
	 trQuAISaic4ckZ26o6IkSihL7WHOrLdseqVVMg04gs6JszIQEKFeVmnGIA8Qv/j/s/g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797265731;
	bh=j26DdKcvX2zKtcGpqVlYQaEaEHjHeTmHAC/OhccmhvE=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zn+crz8BeRiL6uJcgGiEkfgAfsPmgU7vHMFJYdVhkfocmZFVTjbnh6vD11qscYtrw
	 Zys0I2YUsqdGhRQCpbjO2UOWMJfVVlYxxnKiGPa7HQiNTu01vMneo1V2QwgX1yyBqy
	 a+JLf9cncSWSIiQMgVFPktrzYU6LrtTuwRYDFs24HnJOlV5ohtrfKsU1gSeiNg+hxZ
	 93jlCZs/uJmlkXca9QrHiB+imRY2hmCondjwP5tpF6mw01PY9iCS8NMpeiA1pxu1IU
	 NA2w3e/qAff2ZuPfoloc6latzIZ2KdPq8wQsCf4LOR3NX3pBkfhY81cW4VqNyRtX3I
	 kxDq+tGgrTjmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3C08360851;
	Mon, 14 Dec 2026 16:28:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F422A1BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:28:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E5D8640123
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:28:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rl03dOG1RZbj for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:28:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 06BF44008C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=nOLzb539
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 06BF44008C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j26DdKcvX2zKtcGpqVlYQaEaEHjHeTmHAC/OhccmhvE=;
 b=nOLzb539wErI08FwNbGRnK6sJ7+YF+7maY22kEudIOhGReJU5nm+F/ugc0bRbOt4TwbWRNuLjDUeBUGyuccNAb1mj/iquol3K5Q/DTC+JCgSIlunzfOVEmRZRurHse09w2M7UstS/NKjcgCRUC6BhbFxL65SavFtz9iVDMSwGjS0VFWSgyx1hqxeLhe+t4f/94uNnFw0+cSl6Z+/JLpag1vSRO0FtB2MpXvhu0un4WS0VetZlhL6OE4oz00jJ4+1leUiKtQou0fUb7WoX04xZuRnKwldLQasa5gMepfAc+nrytz0ebvSEIhgfrbBg32vrS+nQMC5KJOx65cPLxa/RA==
Received: from DU2PR04CA0336.eurprd04.prod.outlook.com (2603:10a6:10:2b4::15)
 by GVXPR10MB8155.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:112::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Mon, 14 Dec
 2026 16:28:42 +0000
Received: from DU2PEPF00028D0F.eurprd03.prod.outlook.com
 (2603:10a6:10:2b4:cafe::aa) by DU2PR04CA0336.outlook.office365.com
 (2603:10a6:10:2b4::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 16:28:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D0F.mail.protection.outlook.com (10.167.242.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 14 Dec 2026 16:28:42 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:30:15 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:28:41 +0100
Message-ID: <5349c48f-acc1-40f8-96e8-1e59d7980371@foss.st.com>
Date: Mon, 14 Dec 2026 17:28:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/8] rng: stm32: update STM32MP15 max RNG clock frequency
To: Patrice Chotard <patrice.chotard@foss.st.com>, Heinrich Schuchardt
 <xypron.glpk@gmx.de>, <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Sughosh Ganu <sughosh.ganu@arm.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?B?TWF4aW1lIE3DqXLDqQ==?= <maxime.mere@foss.st.com>, Gatien Chevallier
 <gatien.chevallier@foss.st.com>, Nicolas Le Bayon
 <nicolas.le.bayon@foss.st.com>
References: <20261127-upstream_stm32_rng-v1-0-b8b4a9fdc8a8@foss.st.com>
 <20261127-upstream_stm32_rng-v1-2-b8b4a9fdc8a8@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261127-upstream_stm32_rng-v1-2-b8b4a9fdc8a8@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D0F:EE_|GVXPR10MB8155:EE_
X-MS-Office365-Filtering-Correlation-Id: 8fc6fd7c-d8d8-4a7e-bb77-08df59ff5129
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261102123227099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: MV2ajE3h8rznf9fLa2sT8BpU8SNzmc4KXJURn9zh/JizX3oasxioVs5B/QBnZ8Dd+Gd8A/OLcCThRno6SXpoXea7LqFr+P7flbTuqCXD6xkp3IVTJhl+300b6/bgzqpQC5niAaabjSlrGQzQzlr3AGo+hKxn8z5MnGcocDPFx4GIyPj8Ole2n2bTylqwwtrLJqEWt5waWNJtciJifsCQJdnPHYYlBk/MT7XHsCGvqcZ7EspK2CI370Nx96qUeuLyGrzUFyrNW0mlCSy5VVJ0etqwgRJrwTH4nwUdiL0vMCxgpG6KCOiRpDdQZi9yu/BU4sgZGHY02yteBOzVEEPScKBZY/ljOv0gH0cR7OQUfiQqriml0RY8cSSU0Zj9RF7kt5QmQ95QeWC6WkF1yp3t/MbJnOelXoVQL0Bpmau37ztXylWnqBpCuEbOz3wlmxzUclKnccI7QzMf2m4gAnvw+Ok6sKnemYK1AFCis25IdbuMu4Vw+ll7c2K+1hFFxFzLT2autDSvZiLrjtM/oaJ3dmjApV32K0kV9wiKm7J3y3CFW/xzlKPsFMjc3iXuBPOMBWzZC1tUsJhK+s5CTOBr6w3xjhMhfzGvkmEPjzre0OWBvOyHCMLBN5h9U1sdb1Jeh2rPtfIy41c8LOhwE4ifs/os8yuw6MXvAbXxBiU98v+OpgTPrPQShi1n8zxRVCFb3y7HXGBLzDRDdrSdGcjwag==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qzBjO1fcfsYsUQ7Np86uYj7gFLp/IpZrX3Il0kUzpmv/z/avYvx/L+UYGmV27zreQikOEz6pznvFg4kjil1rbIW/Go7SUkQulw8zpWgH5OAvBTufSjvENreQzU+KJu4+00ahX/cfRETGe7qiMay+7gxFmud6n/eCg3KOy6hROQ/TxiS+huoy5MsJm/BVysKiSHpMnU3CSrjmecwaqJg1vT7Jmyjn61AKmvwFFLdkhERQk8ifjH/rBJ8LV6j/Ez5C3pKCVzlTGR0clUiOBalLqR/isJ9F/BG9P2R859/geGCh5zvh40uiGAAGEiT9Y3I20pICWLnm2GDyhokR6NkCcNL5mQEm16L+D3fvwAE0vHvx4/p7W/k7RquPhEkJGJnb97qjkB4WldWRSkPUTzUxJH1uPF6FYfgK1M5xQh2OyKbkl3v1WSyHgU5xI4VMKn6k
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:28:42.1926 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fc6fd7c-d8d8-4a7e-bb77-08df59ff5129
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D0F.eurprd03.prod.outlook.com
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

Hi,

On 11/27/26 14:04, Patrice Chotard wrote:
> From: Gatien Chevallier <gatien.chevallier@foss.st.com>
> 
> RNG max clock frequency can be updated to 48MHz according to latest
> tests.
> 
> Signed-off-by: Gatien Chevallier <gatien.chevallier@foss.st.com>
> ---
>  drivers/rng/stm32_rng.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/rng/stm32_rng.c b/drivers/rng/stm32_rng.c
> index 2b2067a5285..503dc545444 100644
> --- a/drivers/rng/stm32_rng.c
> +++ b/drivers/rng/stm32_rng.c
> @@ -381,7 +381,7 @@ static const struct stm32_rng_data stm32mp13_rng_data = {
>  
>  static const struct stm32_rng_data stm32_rng_data = {
>  	.has_cond_reset = false,
> -	.max_clock_rate = 3000000,
> +	.max_clock_rate = 48000000,
>  	/* Not supported */
>  	.htcr = 0,
>  	.nscr = 0,
> 

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick


