Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDD1606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v0D6LEBZ;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=TT78wsTE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B60660867;
	Mon, 14 Dec 2026 16:52:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XQrir0j9RPiL; Mon, 14 Dec 2026 16:52:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 383216088F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797267129;
	b=bIYHJ0IokW/OzWoF+8b/E4vNwR3jKVzxBGbuGbHFa8tHCI6ygxxsg8tzGlPE11Zfk0ez
	 GTtPhb69m7teyXZ+Dh7T+VlG4go655x9f4Cd/hKFHsj1s6ywd/D8roECoD8LE8IK/7kuc
	 Rhm8XcFBLydLODUHEofwTNogyo7Q0lmAFgK97w2A0y3V/caiSAruNhDLf7xcsKIIhzMMI
	 a6B8t5QzTt1pvD8Mmqqb5aZe1l/wKqwGwzb1qLckbjfI+G6u+cpGh50uwaXGY7rOJBAvB
	 9sF8JLx5oHoPeHJAYeQGmE/rYPtN4msf7owM+f0ZcIpsu2CDCYYy0KY58N/4sbL7Nhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267129;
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
	bh=7NY6p5Qx68eldGwJol6m36cxxew37+Zw3pusDTjBJuU=;
	b=o00R3qVUB3azL9VQFFuETYFuSRW+2ULWEvKiAbH688VCoc6zIJhcjwIYVn7kUa6665Ah
	 TZF40HvUSTXEcdN1BxY3ade3oGVgZI97VfR2ezaExGIyMFG9gqueg5rk3uU2b4qY7HZ3h
	 Vpp7x+EjHqeHdgWSQBo2TwcsxNxXSuJTK51RFFs16mgUk0yxx9q1sGByoUqLfYLhAIl+z
	 W0FX280lSDemoZTU5+FYW4Hk9EI0MbwldUaGM9b768NlWhJl4ZZk/bWbejvMLAuPR9gug
	 fm2xutpl0HP0wrNcLPuYtvqRsn/3aaxbeVHOfELBnSbaKiSWEmnpcmS439m83QMNsRA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797267129;
	bh=7NY6p5Qx68eldGwJol6m36cxxew37+Zw3pusDTjBJuU=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=v0D6LEBZGeMX5OZ91XKZ32+gPb595VwAvavf8y1EjNAwebNOw2UKroCPyWF56qzCZ
	 pMvlZMCsfDWYwlh50TEoawS6RBcgtTnYP3WTIhZYTfckeBvY6DojHL19E7yhwZnRh3
	 zXtBoCBDhSdxSQ+ytnYcDY6khHC/q4oOBjD4bHYo1ptcNz95CbM0HiXNTdJPf7fEAW
	 q/Ck0DTVJpjPPBTpuXAEB76OkRUyv+zudeC4p0SHF6lKzuclIrs1/zznVtoaHqXfdc
	 XooYDtmHoerXNmNCh7s541cbhLiIQsewYkwoT8FYS4HL/H8/HY3DX5FZF39QVuC5TP
	 qvih6HeZw6pAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 383216088F;
	Mon, 14 Dec 2026 16:52:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E2511D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:52:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C830680D36
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:52:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b_Yx6jqRN4RX for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:52:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B139B80D0F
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
 header.s=selector2 header.b=TT78wsTE
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B139B80D0F
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7NY6p5Qx68eldGwJol6m36cxxew37+Zw3pusDTjBJuU=;
 b=TT78wsTEmPpQzHVUqiOdgI39Fq5fvlUN/vnIHOcK9wkyQ4JL9WFU8PJkpZwC1l9muIF+as5qVI00a9t5kn4O10mE0m43yRWTPkhcr49PJdQ+hIiqJLxMB6wFxM6EXJYqyGTkuuKegJZmq/lUlI12Qzt718V5CHVQfPg+lv413gcDn2oJiJQ2ToYnLOB6xEbV0a/zAgAsoeB620GskXmOtGZNwF91FFzgvGe4fXM+Scu2KFbQp3TSCbQ7ncP1vCqAY/f38uSyfTMEwpadv3JblNP7LzuwCRhP6KRpRGwtQzZpq9Wy7PCDHyOTxj9RjRREY6mFvx+mTwcmgkdd2lGEuw==
Received: from AS4P195CA0006.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:5e2::11)
 by VI1PR10MB3326.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:803:139::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Mon, 14 Dec
 2026 16:51:59 +0000
Received: from AM7PEPF00000056.EURPRD83.prod.outlook.com
 (2603:10a6:20b:5e2:cafe::85) by AS4P195CA0006.outlook.office365.com
 (2603:10a6:20b:5e2::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 16:51:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM7PEPF00000056.mail.protection.outlook.com (10.167.242.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Mon, 14 Dec 2026 16:51:59 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:53:32 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:51:58 +0100
Message-ID: <f4e0ea74-1d49-4b50-8d75-d888ceae28bb@foss.st.com>
Date: Mon, 14 Dec 2026 17:51:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 8/8] rng: stm32: update default RNG configuration for
 STM32MP25
To: Patrice Chotard <patrice.chotard@foss.st.com>, Heinrich Schuchardt
 <xypron.glpk@gmx.de>, <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Sughosh Ganu <sughosh.ganu@arm.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?B?TWF4aW1lIE3DqXLDqQ==?= <maxime.mere@foss.st.com>, Gatien Chevallier
 <gatien.chevallier@foss.st.com>, Nicolas Le Bayon
 <nicolas.le.bayon@foss.st.com>
References: <20261127-upstream_stm32_rng-v1-0-b8b4a9fdc8a8@foss.st.com>
 <20261127-upstream_stm32_rng-v1-8-b8b4a9fdc8a8@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261127-upstream_stm32_rng-v1-8-b8b4a9fdc8a8@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM7PEPF00000056:EE_|VI1PR10MB3326:EE_
X-MS-Office365-Filtering-Correlation-Id: a2e7a644-9ea6-48e8-5ad4-08df5a0291d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|56012099006|4143699003|11063799006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: rMdUecnitcqv7iRD9W0fXn5/9ov8CPEbrNIWFNbCgsf7bAZuU2XQZx9CBVhCwfYXoaQsqi1/DOYnsltiRsDmZGRZyJHPFlHA3W2/YziRq26KVGWA+1xqNYXApVUPpqmexcipWd3G11L+wwoMYG1C2FOubd5JdvLIOA+a5hxX3V5rVqYSSnp3DCjS4Pt5uh35O5SBOmsUtxYBHQeKZXq8b7Afi7xKew98qNgouwTQALDzUu6GikpkoNgk6WQt7eiKZCWlHL5FyLTRs0LW802lt3VWSchXmLSUyxfmzNO9wZdRXATUFlBhFXcsuW5IVLV2ooAS4hFEZrAZ7T2sIqb1JWAEgvbHwhSt7ENBOf9WewpNuhOIxq+hTUqYtqrCeIMhjCwtwt2oMMC38MU6dZFycl+UXh3P9GboomDbFBzRNnypbpFbpxmogZyCVoXvORtAXj79lb+Q2xN0A2NDUcdnMMv4ZQgiUURLF5Co3GwwcyUOx1upz90oFjYNgRhZ8OQM/auqvmofSWcBwGpG/AceKH2a9mTLPhzwgmTmDPNnCCuDl8upXMnuCtfNux9ZHrwmpIZrIGx79cG8UQDNC/ERVetWeKeGH7vSqpC6BTLQK1nG2/FePrUjWH3PMn3eEXTSXvnSKw5NNbCtOfZONaSX+sIjj21qE4sMt7RiXflo3GQ=
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xVblwDP/tyNKLG3fU6JaWq1sjm8FcfWIAfUeEQq+44fS6TN3xO93wWTNeLXi9bo67w/JDwKQeCATchFP92YEqQ0aUL7a0kNN4SVuLYggtGXD3EbhnQcuCuzFTV7at0P/bY03vg3Z1M6AytpiyJWyKaiZUZwspZYiaalYcnhQ+dNi9TDt3e72EMKFlGJnlWjXCBy78kGl2EUMhLPZujXaBMVN5cz8bBMXSYWBDEUuNivB2tSb6qVb/sLZ4QAmHAI6CNzw5VxiLccAEVEAQ/wJPNTENpU7m45+QdUG6lmXwEz4yVcdwO4WTFA0wbOoYqwGGJBP7ImW5P+0fPMIC/Ddu/RDrpzmOI3kh2PhdOemL7ECOeTC9KhW5CaT8moEEG3NXz54OwIOJJ6nMExzTM6Dtu7X9FvhD9PBOmXaC0+U9IrOIPZsyZajegc4ZUtIEafD
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:51:59.2443 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a2e7a644-9ea6-48e8-5ad4-08df5a0291d9
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM7PEPF00000056.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB3326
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

On 11/27/26 14:04, Patrice Chotard wrote:
> From: Maxime Méré <maxime.mere@foss.st.com>
> 
> Use the configuration used for the NIST certification.
> 
> Signed-off-by: Maxime Méré <maxime.mere@foss.st.com>
> ---
>  drivers/rng/stm32_rng.c | 24 +++++++++++++++++-------
>  1 file changed, 17 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/rng/stm32_rng.c b/drivers/rng/stm32_rng.c
> index e3ef98e8d5d..27cebc3b3ad 100644
> --- a/drivers/rng/stm32_rng.c
> +++ b/drivers/rng/stm32_rng.c
> @@ -26,8 +26,7 @@
>  #define RNG_CR_CLKDIV		GENMASK(19, 16)
>  #define RNG_CR_CONFIG1		GENMASK(25, 20)

here RNG_CR_CONFIG1 can be removed

or updated to

#define RNG_CR_CONFIG1_V2	GENMASK(25, 20)
#define RNG_CR_CONFIG1_V3	GENMASK(27, 20)

and use the correct mask in next stm32_rng_data

>  #define RNG_CR_CONDRST		BIT(30)
> -#define RNG_CR_ENTROPY_SRC_MASK	(RNG_CR_CONFIG3 | RNG_CR_NISTC | RNG_CR_CONFIG2 | RNG_CR_CONFIG1)
> -#define RNG_CR_CONFIG_MASK	(RNG_CR_ENTROPY_SRC_MASK | RNG_CR_CED | RNG_CR_CLKDIV)
> +#define RNG_CR_CONFIG_MASK	(RNG_CR_CED | RNG_CR_CLKDIV)
>  
>  #define RNG_SR		0x04
>  #define RNG_SR_SEIS	BIT(6)
> @@ -58,6 +57,7 @@
>  struct stm32_rng_data {
>  	uint max_clock_rate;
>  	uint nb_clock;
> +	u32 cr_config1_mask;
>  	u32 cr;
>  	u32 nscr;
>  	u32 htcr;
> @@ -73,6 +73,12 @@ struct stm32_rng_plat {
>  	bool ced;
>  };
>  
> +static uint32_t stm32_rng_get_entropy_mask(struct stm32_rng_plat *pdata)
> +{
> +	return (RNG_CR_CONFIG3 | RNG_CR_NISTC |
> +		RNG_CR_CONFIG2 | pdata->data->cr_config1_mask);
> +}
> +
>  /*
>   * Extracts from the STM32 RNG specification when RNG supports CONDRST.
>   *
> @@ -276,9 +282,10 @@ static int stm32_rng_init(struct stm32_rng_plat *pdata)
>  	 */
>  	if (pdata->data->has_cond_reset && pdata->data->cr) {
>  		uint clock_div = stm32_rng_clock_freq_restrain(pdata);
> +		u32 entropy_mask = stm32_rng_get_entropy_mask(pdata);
>  
> -		cr &= ~RNG_CR_CONFIG_MASK;
> -		cr |= RNG_CR_CONDRST | (pdata->data->cr & RNG_CR_ENTROPY_SRC_MASK) |
> +		cr &= ~(RNG_CR_CONFIG_MASK | entropy_mask);
> +		cr |= RNG_CR_CONDRST | (pdata->data->cr & entropy_mask) |
>  		      (clock_div << RNG_CR_CLKDIV_SHIFT);
>  		if (pdata->ced)
>  			cr &= ~RNG_CR_CED;
> @@ -404,9 +411,10 @@ static const struct stm32_rng_data stm32mp25_rng_data = {
>  	.has_cond_reset = true,
>  	.max_clock_rate = 48000000,
>  	.nb_clock = 2,
> -	.htcr = 0x969D,
> -	.nscr = 0x2B5BB,
> -	.cr = 0xF00D00,
> +	.htcr = 0x6688,
> +	.nscr = 0x2E649,
> +	.cr = 0x08F01E00,
> +	.cr_config1_mask = GENMASK(27, 20),

.cr_config1_mask = RNG_CR_CONFIG1_V3,

>  };
>  
>  static const struct stm32_rng_data stm32mp21_rng_data = {
> @@ -416,6 +424,7 @@ static const struct stm32_rng_data stm32mp21_rng_data = {
>  	.htcr = 0xAAC7,
>  	.nscr = 0x01FF,
>  	.cr = 0x00800D00,
> +	.cr_config1_mask = GENMASK(27, 20),

.cr_config1_mask = RNG_CR_CONFIG1_V3,

>  };
>  
>  static const struct stm32_rng_data stm32mp13_rng_data = {
> @@ -425,6 +434,7 @@ static const struct stm32_rng_data stm32mp13_rng_data = {
>  	.htcr = 0x969D,
>  	.nscr = 0x2B5BB,
>  	.cr = 0xF00D00,
> +	.cr_config1_mask = GENMASK(25, 20),

.cr_config1_mask = RNG_CR_CONFIG1_V2,

>  };
>  
>  static const struct stm32_rng_data stm32_rng_data = {
> 

with proposed modifications:

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick




Regards

