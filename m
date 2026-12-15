Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A350606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iAvhalFn;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=R3yl8xCU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CF1DB605F0;
	Tue, 15 Dec 2026 09:04:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cmeWvAhvL3bT; Tue, 15 Dec 2026 09:04:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2EFB3605FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797325445;
	b=fZpxxq/k1vjGj6WWD6zOMunwCTwBe/zRX9do3HAWkh4q5J3UeIZrse/2+nFtQqc2o+S8
	 oGNQTtZEOxrbQ8QV64m4X7DfhXAGlUYXROLRqINrvm00xYXqmHASR2+fJfDLHs4LFL5QJ
	 rr8FyUd1vK2ucJK3iT8t5pwxqDvX6bs5O+dN/p5xuccUiKrvaCjkeDsdglEtXc4JQiWn6
	 4VgH3dReGUxoX6QUC82SW1cE0L5ZSbGlAWsKOwkG1SZiLaM4P/Pu2n3BR5LZO9Kp6RwrL
	 16fqW6eadAqH62ZObRAkS41CEenN3vVWbJRGOaEzYVPhRBMAkV7vAJ0UUOUVJRtB4Cw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797325445;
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
	bh=HpFHqoVQDgvmREi7TizPJfEdTH5BYmfGxl5Hr0r+Slo=;
	b=dmj3OiDxbF9kGDgTdIOTao4UCCk1SPvCyvWbOSrNSu2vbYMZam5QpB7iV9qHhBZWVyXh
	 jYVFHNuBGYS2L3VvnVidkkrVgL9e6in53+giZ8nUV/tyNhLiLnghbyay0il1qHduCEL5i
	 Gea3yZnU63dFpOXx6qHClol2a8Mbd238Y05OhUJ9t3Yw0NjZS6w9/NCh7x3HPd/fUCFKn
	 4NeHoZ5yY9mefSKHtKgrOfSjuDCNhKf57MpCkW22KuIIAeox8Roqp3TRmWFeg1XNSzRe2
	 gmJGFldq2E0B2Wzqxtj6ZX1If0i6x7ZBS+4lDcApjqTsJJkFvlGz3HPmdoVnLW53KKg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=R3yl8xCU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797325445;
	bh=HpFHqoVQDgvmREi7TizPJfEdTH5BYmfGxl5Hr0r+Slo=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iAvhalFnlJxMvExVCY4F8JXHVJPyIf5/gdUw/FLExrGWCZEd/84HfkmoeULreGcMY
	 FP06X8o+OoBaCabQKsA9m5kyHVtOVBP3/2YROhY8v1j9hoPZC4tx/+YwyUUFOMCqbW
	 Ge/oEN+Pa2Rvsf6Y2mi+2WCVwtQRt3znHm4em/HJoR/ijfS4lPjRfkpENyfBm8oFNl
	 2SClXY9h4k4k+WdbXPuPiEwZhYUkEwtni7S/jYvifHQg/vqpUT1G+hfDiJRszGZn9n
	 PlnsnawZbunQmq0T/jDPN9Y/4p5qSYoCrQFpqHuRoyiWK/IAyfasPkL65eBSzq3lVN
	 CbtW525NRGcng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2EFB3605FA;
	Tue, 15 Dec 2026 09:04:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D19CE25C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:04:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B75BD605FA
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:04:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mcdo05Je8txd for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:04:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DAD63605F0
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=R3yl8xCU
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DAD63605F0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HpFHqoVQDgvmREi7TizPJfEdTH5BYmfGxl5Hr0r+Slo=;
 b=R3yl8xCUPOge+O7bJHgNWraIsWddwk6Kpl0hDWhxx3J0yZQwbFCUdZb1jx7pmX8pZky1gtd33kSRcFGSF7DDURIl+Bf34yEjF2icPANmmZQXJY4HNW0dkw0W2Um7IknRET0LrbR1fNKeJoLLSGSciqGj7dBH8JqIxhSDZOpII83w0aW0O7zHFbT/7WdR5U0aqrxblTOFTyBa1D2XzqUCRftuQVWXTkUOsjulmVEIiHPme8rso1bLJgeGomvvpUmGLJWDmnTXufEjN7q7e4lHJhVPEn0mXkqz0YYxS0u1RSil5y1csC0WDaiz0FxgQl4GfsYDYzJbOyxaas3sSCk4DQ==
Received: from DU2PR04CA0269.eurprd04.prod.outlook.com (2603:10a6:10:28e::34)
 by BESPR10MB333540.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:b10:144::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 09:03:57 +0000
Received: from MAD0EPF000008AC.eurprd04.prod.outlook.com
 (2603:10a6:10:28e:cafe::84) by DU2PR04CA0269.outlook.office365.com
 (2603:10a6:10:28e::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 09:03:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008AC.mail.protection.outlook.com (10.167.241.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:03:57 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:05:30 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:03:55 +0100
Message-ID: <d943c3d2-3fa2-4bf5-b80e-5bb292e27953@foss.st.com>
Date: Tue, 15 Dec 2026 10:03:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/10] configs: stm32: enable SYSCON for stm32f746-disco
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
 <20261209-upstream_enable_syscon_for_mcus-v1-4-f0c23b9902ec@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261209-upstream_enable_syscon_for_mcus-v1-4-f0c23b9902ec@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008AC:EE_|BESPR10MB333540:EE_
X-MS-Office365-Filtering-Correlation-Id: a2fcdede-edad-4497-a148-08df5a8a5a05
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|56012099006|11063799006|4143699003|22082099003|18002099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: UfZQZrVpCL4ZRsCTqjfAaYHgsJFRnRdWIq8F9VrJQ47fAog9AeCrCXfXdqEFI5Fa4zuA1chrIkm+7X/AQYat33w0xRLrU4hpM3AizizK7CSQTMO44izqlDmFAvY8pQ5FLH/l938U/cyJWj3DkH+zR2mKwRx4nym8cedwW0kcgm2BL5y5xWYa23ngTYMQm+2Rhn92W5TS5PCEDKlvW/lBe5uV0nLdqHyeuWz25XWuUCV6aWTvljWsdlW2zuqA+HYjhCDKHInHBdAjFoeKyWKkPkzfxpJ5RLbawRZ+pIyNU2ARHqC0c2OF9YNf/WVlIsqIbsv8Lqse34IMZ+lBr8jaPxDVGZRS4OOXG4u+MpcOX1IPVIJBqUSyHG1uk4Sb4/Y6Q7lNuuD1fF22GYebb7BSmKAlIgTxwUsUSU2BCktbD2MUTjM64HILsXZGGXaa9R7G8vTGgrmpXyoSC/HlADHOHcdZmcwE/8iGk8yFvJynfkbPsJV/NUNjdOzaHJQ/M83rjox4J47fCO9WU4N36SWP7LbHEvn1vvvHG8uk5DIk6HiuKMSONF84kR4GG3sM1gME27FWJB52VYn/LUMWEhp8fpW6fz4ZEB9t8jrbMkhqIhldhkHiI2iE8ArW6sX6dGrhFonosVVKCWELUzCVL3g3KXwe6+oXYP5AjVjnytYhK4T5Zp9CGL+z+oOJaZx1poAEtGm4BtDOndx7Qw4c4N+y4w==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: BsYkbnkGkwS+FqHRP74pF/u9TuIt07RNuZk85Bh/Q9vWJiWHa8DjulYnHiYvblqLT7d6p/Tyd46AYplWWderVAYDPoaHr5mY4nYTfD5pnGU9p4klb4fKUjNaWEblFyf+mIpAbx33+Yj2ny95d6v+l9AwU+6Kh46Tk5IUExJj4aNEGffcl/I8Bcd4aYVm/oAZeNCDwo3UVqQPKZGnoctiXHR8ECPNUZINDt4HvkcvE2FtxcO74F+LSMspZGydTP4unRk0ZINpZnYpE/kz1ukiaGQIA4UkbLN9eLLV+mQOj/w9kp2qzPogN/7FrDJ1xmugibsEdSMyTroUiENGtrL3K7QMNxBt+V06wxnXGJBtQ6/FKzg0fyZaZTb+4sdjtxVMIIM4uGnj4xiwgi7yaeuFq76vtmZ3eLGYd4KdjgEdEpNK4mQu5tq4z+fID9HK9v1U
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:03:57.1101 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a2fcdede-edad-4497-a148-08df5a8a5a05
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008AC.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR10MB333540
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

On 12/9/26 17:22, Patrice Chotard wrote:
> Enable SYSCON flag to prepare the ground before pixel clock source
> selection update in stm32_ltdc.c.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  configs/stm32f746-disco_defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/configs/stm32f746-disco_defconfig b/configs/stm32f746-disco_defconfig
> index 5501226a3ea..59b3d299484 100644
> --- a/configs/stm32f746-disco_defconfig
> +++ b/configs/stm32f746-disco_defconfig
> @@ -37,6 +37,7 @@ CONFIG_OF_CONTROL=y
>  CONFIG_ENV_RELOC_GD_ENV_ADDR=y
>  CONFIG_NETCONSOLE=y
>  CONFIG_NET_RANDOM_ETHADDR=y
> +CONFIG_SYSCON=y
>  CONFIG_LED=y
>  CONFIG_LED_BOOT=y
>  CONFIG_LED_GPIO=y
> 

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

