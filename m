Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FAA4606A331
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=N1eRVJu6;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=GAhpGnuk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3654F80BDB;
	Mon, 14 Dec 2026 16:27:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vw1zLYtSF0sa; Mon, 14 Dec 2026 16:27:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 87CAA80C10
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797265673;
	b=n2P8g6/gpm/eZzSjMceCm6yK6bArj+2vAogb/zPsSfmLxxxFfa88DSBvVyQSYMZctKdM
	 bhS46XFbdu93B3w1OtcOHfdRAfZKL8j1p6ZxPDg8wWz6M0pLQcYYLhoyjQXofZ3wd2Vyv
	 kJIjJmWmu/qyw2dGZx6OBNa/hkKFqTE9iNrzVjW5bA+RlhT4KOkrgeERRTpC2VJHMvJ2v
	 OSlImqMCahxb+b37GibESWU1I86M2hAEfNJogswvp4CMXcN/st8IKVg+seNG60trjah28
	 NIvNH1aMr6n5UVMPGP1HfE3BJnpoAIPbtRddsF+rbTM51l74o+yI2GmDzsl1LZb9qBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797265673;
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
	bh=fom5/a9ZHFOaMvbvglFpbad71xSUAuS/4b3+SCQgVzA=;
	b=QVlb5QnQ5TslUW3CH9DN8CZ75XR9MFh8f2UpB9ESXT0oUSRghsmVKynDuBDLuqev2E0N
	 z/jizChEbshe5jy47dayL1ZZfJ3BLJFC2HsOrHUliFcENVPx2WWw2uqKwtWlzhsouTBST
	 +RhbdDUW/qt8idMUHyzehXiNfbANk8apekSk++IXRLRer0b65URyybixztQTUPv/UzT1w
	 VdXU10XS11XmrE+iUyNjg/m4KITNqShTivt4b7oK2Uz1I1XmxQqdqfCZuaunr1JTgtGjQ
	 y/hEKbojVOiEbGqYQFcxHRS1aX1yu99gJ2QvvMbemGn2gM6lRc5SpCyPdO3q5rlFUxg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797265673;
	bh=fom5/a9ZHFOaMvbvglFpbad71xSUAuS/4b3+SCQgVzA=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=N1eRVJu6xMy4tGmj6nCa3l7Rb+H2AAuJ10FlopU+pyMrcdrU2w2gppjZUW8Gk+UpK
	 vnBtlRTjI9tw8twAvGu2gD7BvdSUSN/855rpRt/f4XDcKcaUmAHx62wa0OnOda3RAG
	 DF7KEa3eyxJX+CYvUA0AdpzP6UIF5quYY9BeSXBr0MV7muStoFKlqsVosYkDpU+UVs
	 XSXpH9eRnT3OPMAcYOybm4l3TsxkicwnVCdlrhXTfzFtTWBRBzpNRPyE2bSWhnghBL
	 6IqbpMHYgGL0r9nTMMCqGY+B5kM7GhqK4Cc0MgSlzqTAFgxI/M2JnF8Qen24yVxwtb
	 Kq9pysOd6k6zw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 87CAA80C10;
	Mon, 14 Dec 2026 16:27:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A51931BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:27:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 93F22405D9
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:27:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S5l7g-4xTNsc for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:27:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 82D8F405DD
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=GAhpGnuk
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 82D8F405DD
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fom5/a9ZHFOaMvbvglFpbad71xSUAuS/4b3+SCQgVzA=;
 b=GAhpGnuk9AUDfxxB3taaBgbntbT3DAFTG7q0TOyTLbQBQodBYWdY/T2U7frFDCOTNM2Txc7WonXBEguWpS1c+3cRCZok5uwAFk0beJlC1QzDC0Obni4yEcBpbRfN7rCI1lfN1G/+KclwYz79XecOjHMz38tpcWPtD66OBTJ9FbxMI7H6iziXptQ7xfDLHK9Vu0jhktQu8Ior8I5D8L3Fg1WNvbu4BwdYNvu4IjIh8GCzNTLeuxoQq1pQFyO2/KAKU9k5XxqNjCZTUb2DHahIDe/l70ylzJ+yeTgyIhGuq1lo7rg9laNV2xKEDsN2cDr7Bo1dnMwWVU5jmI74vM+65w==
Received: from DUZPR01CA0060.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:469::18) by PA1PR10MB8625.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:444::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Mon, 14 Dec
 2026 16:27:42 +0000
Received: from DU2PEPF00028D10.eurprd03.prod.outlook.com
 (2603:10a6:10:469:cafe::5e) by DUZPR01CA0060.outlook.office365.com
 (2603:10a6:10:469::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 16:27:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D10.mail.protection.outlook.com (10.167.242.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:27:41 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:29:14 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:27:40 +0100
Message-ID: <2df169b1-acb9-4339-882a-2355fee071ee@foss.st.com>
Date: Mon, 14 Dec 2026 17:27:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/8] rng: stm32: fix RNG_CR_CONFIG1/3 definitions
To: Patrice Chotard <patrice.chotard@foss.st.com>, Heinrich Schuchardt
 <xypron.glpk@gmx.de>, <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Sughosh Ganu <sughosh.ganu@arm.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?B?TWF4aW1lIE3DqXLDqQ==?= <maxime.mere@foss.st.com>, Gatien Chevallier
 <gatien.chevallier@foss.st.com>, Nicolas Le Bayon
 <nicolas.le.bayon@foss.st.com>
References: <20261127-upstream_stm32_rng-v1-0-b8b4a9fdc8a8@foss.st.com>
 <20261127-upstream_stm32_rng-v1-1-b8b4a9fdc8a8@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261127-upstream_stm32_rng-v1-1-b8b4a9fdc8a8@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D10:EE_|PA1PR10MB8625:EE_
X-MS-Office365-Filtering-Correlation-Id: de4e314a-65e9-458f-7385-08df59ff2d50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261021135927099003|261021123027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: q9OdMUP954ZTdcQbFtVVCPdCsIw/b2SpuldevDzoSA/5r2V33kHcx8H7C0ON8NY5hm2Guid3Z0wBFm4p1VHlsmGRXcCfYFJNynD35xtsIg29ItHIjVIyAlD/FkKzR7OizPUOuvIcFfxR1UkCl0iFuy+2ir/x8XEEfOy53DqPXP0in7TVVh7NkbFDjR18Vu19et5FUOn19UVmIKDyhqPX4UrJ9EQZsZV6g7l8hagZruaK98f9Hx3HmA9sDBfbzGBfbXfG5jjpamRfZT9NG1o1VSgtIy/ry7N0kP5gBsetbyXkf2eH3n/yI3OicvagCrj1MK1C0mIGFRLvZdBp6ktxQaszFO+d4OT0k25BFmf+uGHizNpixxDZLC4b+lr1nBibJ2ZR9uZA9Vrm0NVG1/riGIk5WUubLTsWzjmvL3Y3129qckbsDTVr6iIh+Akstp3efX5iah2SyRFpyPsTLzZGboX1RIhKxZWdGFekMKpHYsM+2hkjbH3FYE9qlAEFd0zl+D71qyBhrMqwj/uFY+7UoruKZ9Hb8L77KZtFSH3CJHp0TiRZRq/uESEF0882go2QlQgIfXR+oeiR/hxEb3xqEfuXt7g9AnLLAEpwvR3LDzm4HEg6RX0byhNDZkKLx5KN+jnxej4aEKAkUzGN9C8EuNENsnPTmjdxRTz+DF1FWzMwNDXB5qs4ORJLqHIUuWrTL4rHGeDCngzUdPjM3A7F8w==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021135927099003)(261021123027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 06WPIMiS2DU0VByPiRD/fFOG1q8OeOWaO9wUZ5qr696grZmNDDhyINVm5xYh9pFnCjVw2lTUO4R+0Cq2yo0WnH+HPAA6u5jiVM5JbRchWZekpaIFX2CwapOGy/Ad2jfM6rd6uYUqnqcRsPQlI7KvlDkescvEMLiGwKM/0RsZEdtlz6+n8k0zLzEa4H7OOrIs/wMFbFdI4TGqgSUTsz+LW/a9V3QvsJ1zFnbYdMpwLVAoTaRbxoSoJrXevmSo2RbbQKmmv+fGb2/OYVY2lKc/wBKb9GITnZ65d3EZFDBtxkibe0wtxevoVbuAMUC1P8FKUEoXJ7eRJKCpX4E6ulxF3TVn2nwxS0rK9oRrTkCpOOrWfZUGzw9viU+sFJwCC1T/YerRoYwDNRIE1YuEFXXJQExcH7oV3kGU03D3J/anWP4w4coh7w+knXuVnKP+yOMe
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:27:41.9070 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: de4e314a-65e9-458f-7385-08df59ff2d50
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D10.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8625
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
> From: Nicolas Le Bayon <nicolas.le.bayon@foss.st.com>
> 
> Swap RNG_CR_CONFIG1 and RNG_CR_CONFIG3 definitions to fit with
> Reference Manual.
> 
> Signed-off-by: Nicolas Le Bayon <nicolas.le.bayon@foss.st.com>
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/rng/stm32_rng.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/rng/stm32_rng.c b/drivers/rng/stm32_rng.c
> index 44e8a460752..2b2067a5285 100644
> --- a/drivers/rng/stm32_rng.c
> +++ b/drivers/rng/stm32_rng.c
> @@ -19,14 +19,14 @@
>  #define RNG_CR			0x00
>  #define RNG_CR_RNGEN		BIT(2)
>  #define RNG_CR_CED		BIT(5)
> -#define RNG_CR_CONFIG1		GENMASK(11, 8)
> +#define RNG_CR_CONFIG3		GENMASK(11, 8)
>  #define RNG_CR_NISTC		BIT(12)
>  #define RNG_CR_CONFIG2		GENMASK(15, 13)
>  #define RNG_CR_CLKDIV_SHIFT	16
>  #define RNG_CR_CLKDIV		GENMASK(19, 16)
> -#define RNG_CR_CONFIG3		GENMASK(25, 20)
> +#define RNG_CR_CONFIG1		GENMASK(25, 20)
>  #define RNG_CR_CONDRST		BIT(30)
> -#define RNG_CR_ENTROPY_SRC_MASK	(RNG_CR_CONFIG1 | RNG_CR_NISTC | RNG_CR_CONFIG2 | RNG_CR_CONFIG3)
> +#define RNG_CR_ENTROPY_SRC_MASK	(RNG_CR_CONFIG3 | RNG_CR_NISTC | RNG_CR_CONFIG2 | RNG_CR_CONFIG1)
>  #define RNG_CR_CONFIG_MASK	(RNG_CR_ENTROPY_SRC_MASK | RNG_CR_CED | RNG_CR_CLKDIV)
>  
>  #define RNG_SR		0x04
> 




Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

