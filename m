Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8BA606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 07:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PvH275iB;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=bc9ONAGe
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 32B7A807EB;
	Wed,  2 Dec 2026 07:09:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qt4LFh6Sz5RM; Wed,  2 Dec 2026 07:09:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6B32080806
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796195345;
	b=ZPH2XfhG9yWymaPpIOeNJq2ix3indX0KqdOpOiyMczf6Pzgt6hJLm608YA+pS/OA/BXx
	 Hka2/4sH31US1Vpj5/eZn478zdlsBmxHxREkz1RcL+YXeOoAyAyJ8gsghDG9B35nZI4lD
	 qtd++lc2QXpRXDwDqSzogRLJWyX/arq5v9Gmabw8AJ7o0ZV7PdF9zG4ES856MX5F5wrSy
	 WQmofX1Kxab2+KldeFeoKVpV7tPoFMKtLE9Wku6qeIcth0huEkQAO3WW3iUsAL6+xmKpI
	 i2t2ZhviOTBOJgzBYgnwgV6MvPDzTk9DNTOapsUJC4q2hEnV4KV1tQg+bnJqVSpkjNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796195345;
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
	bh=x+udkr9AUSSrQywj75TgL2uIKqdZh1/qbQue6pymJTQ=;
	b=ZGrP/9ClNHJw0PavLY9AqRrB56cZSBsFn+QQoKGaXwggdsptCq22c0053xw755mdP7D+
	 wfBpjN/6XeMr5749UoYGVLMrgMcpUj71Cn6sDZ63v03yq4A5xx3glw9v72S1u9oCBJnJH
	 gBy6mqr+fVXED1rfbRNAygeZMTeCEg0CB1wO5sM6RsYEEfOWqmM54WYHQlPCiBXBaNKBA
	 o3ZlqubjoeUpOKCauqihLy64xwI4Us9S1iMFOXRujk4XLps4/RvLUD+4RkMOUQ/Z4YQj8
	 NUaeB0kzrGYm9U/i9CMyL3np5ng+FKBLkaseTp97kbnpgtrq5afmf6jHuKRMYC3wAdQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796195345;
	bh=x+udkr9AUSSrQywj75TgL2uIKqdZh1/qbQue6pymJTQ=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PvH275iBEBtsCdub6XHcNjtov1M9yB6XcfYJznlNVOnyvwqyX0xsPOMqitNLo7Qy9
	 wPbRszMscxbaTvgDVu4tGCCWC8HaVrdjVl+PHlJFquY1Li68afAv5kU9AE9bOwdAFj
	 MhQWefuPUnBdTDu5lcjG144tTt78paMfKy3cZqLTyv55z5I76/I2DBPOo2MMKOwUKF
	 58nG6sbTSEtIYpdSYIpbU4S7LoThlDamkLXPb1f05Qaz23qEU48gKuwPK/LG+bzH/c
	 3x/eEV6afy8DX6Kg5MIjSqbE/nlhxbdUMUti24sFSNBNyu3GJupKT5HbenIKTHW6pd
	 D68xFwO+xHJ4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6B32080806;
	Wed,  2 Dec 2026 07:09:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E5072FF
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 07:09:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4FEC14038B
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 07:09:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BpMg6UkJ0Zql for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 07:09:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8C35940179
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=bc9ONAGe
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8C35940179
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 07:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x+udkr9AUSSrQywj75TgL2uIKqdZh1/qbQue6pymJTQ=;
 b=bc9ONAGeu03eUwvht7lR+mV6xzh4pWh1BdNyBDsOTeG7p7uNrr6Bg7AhGMmYNyETFkeot2y/4KS6nHNo/pwUQlQPJ10bn5EFw9Eh+Gg23hbcd3DrtKjlPENqk2a89dPBRzDK3vY4f3EtS8D1aWCCHu1ixCx17xds6aiMbKrkmzl2O7RcUUrJC78oAAAf5YZio3jqvQ9/SYexKEHveI13B+7NeSQGMldF5T14Eh6Yq1QOkGa8nVgLZslYSqr8myVDKbqNYu7I6MwMiZlwuTvMiamj2fM0Mc49sjTpZS2vnRYpG78598efQMmcz4zi0T74lhRPcecgLuoid1pHVWuufA==
Received: from AS4P192CA0001.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:5da::15)
 by PA1PR10MB9180.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:445::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.4; Wed, 2 Dec 2026
 07:08:56 +0000
Received: from AM7PEPF00000054.EURPRD83.prod.outlook.com
 (2603:10a6:20b:5da:cafe::61) by AS4P192CA0001.outlook.office365.com
 (2603:10a6:20b:5da::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 07:08:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM7PEPF00000054.mail.protection.outlook.com (10.167.242.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Wed, 2 Dec 2026 07:08:56 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 08:10:15 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 08:08:55 +0100
Message-ID: <87c465f1-2af1-4f73-bce7-8cad27b0c563@foss.st.com>
Date: Wed, 2 Dec 2026 08:08:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] clk: stm32mp1: add support for IWDG1
To: Antonio Borneo <antonio.borneo@foss.st.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Tom Rini <trini@konsulko.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, Lukasz Majewski
 <lukma@nabladev.com>
CC: Thomas Bourgoin <thomas.bourgoin@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
References: <20261201105226.1734697-1-antonio.borneo@foss.st.com>
 <20261201105226.1734697-2-antonio.borneo@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261201105226.1734697-2-antonio.borneo@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM7PEPF00000054:EE_|PA1PR10MB9180:EE_
X-MS-Office365-Filtering-Correlation-Id: 04c8c495-7065-4aa7-5a1f-08df50432153
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|1800799024|36860700016|23010399003|11063799006|4143699003|22082099003|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: xr2GYNJjA3zMpUfcmD4VALzTZRGZG02jswlEz8LFgitQqH5DVN+JcCOxbPf6Nh4hkfA6ijtSEhruRHWrkC+jL2rgV1BRhIn/jXi7SeMdXqytKWHPQWW0p7zm3ksOyoG4c64wr6DzE8ikKg95N2CQBwQn5vjSoSLtKw2Li5BzKSJ5SOLHO9QBtIT4z8RFzF0wdwmi/W6EFlLZFNLGqLrt3UCFOMSb9QmtNAj9Xz45hVKldGR1mINGrhRPTsOvk0mMfxjF0lNwjrjvewxqNcxAZJg6SaEAC2e50fptCkFfXMRYDYk0kw9D/AiTb4yu2TWVa1Uw0Fy3GohTFVo0HGN+WUVs6/tqV1exvtE+Znnv2DChJfqtOtBcYJrstz5ze7NJpWyNK7WVzWMb/o7TwhJTluBeL13qVTTMRPItyiV7nH4ehjy/ESGAeNl/Hh3e+PYE6XpPQ2D9txxbHaj2ExwhJULUe8MqdshYqj9IMDE4pDm6NFLiqBpTHKaxMg48bMygI7ITV3XCLDePDF01kaj5tYYf3tkw8N1V9zQmPUeQVg8KzC0d2rE+c4sKygk0jGCxclHx5xk1m6VvtDdsdMXOaIAWmn4dRlmK0icQj20OPa2OdftzkjsrTjfT2SxHRsaBKCPhzGJdho/Dq76NOVDCfKiYbXHiDdddSJE7Oym1W1M5OHocy/zxfdSFAfshQuA5SdpbNHAkgQmBLDXAZfksyA==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(23010399003)(11063799006)(4143699003)(22082099003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SgcC3ldHv/+2RY+VYghRpvyBmJ5vh3fa2TH5BpN0Wp9URcXPVvZLhdIvrWn1TKqeeJ+wQx/wstIh1SbVmTRZsqh2CIX3gFCp9pQFgXGS7TqbHIIg3tpOQ/XWTMuUa0fgJK8hcs+HDxwjQyHYCxxcDa7tmmmXaXlIx8mnuBSpmSWm9R24Tk96fxqK1qEawokaEoJchAVK4Nhq+/aiGilK51yjruzLI8KdelhgDpn0xIQ1+RbRlPFxO6ZPqhSo8e/JygVb/P1SB8lkQtIbaIhZES33tux9Hwfunzg1Twi83Xey2MOjiJM3u4t+3C/ufDZ0HuzyYWj1vAVF+4IbjtZD+BOGt9Kf4+Srgd2Pe/lBLpEl+E/nXvw/0zMBk5v070CRs+uqEuIRx4qu5g+W6TSiby2iSfP9NvbZb53AWEQjg3hUYg0JuRTXlNgawO7YcKVR
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:08:56.1221 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 04c8c495-7065-4aa7-5a1f-08df50432153
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM7PEPF00000054.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB9180
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/26 11:52, Antonio Borneo wrote:
> From: Thomas Bourgoin <thomas.bourgoin@foss.st.com>
> 
> Add the missing IWDG1 peripheral clock, controlled by the
> IWDG1APBEN bit (at position 15) in RCC_MP_APB5ENSETR.
> 
> This allows SPL or U-Boot to ping IWDG1 if it was started
> by the hardware or by an earlier boot stage.
> 
> Signed-off-by: Thomas Bourgoin <thomas.bourgoin@foss.st.com>
> Signed-off-by: Antonio Borneo <antonio.borneo@foss.st.com>
> ---
>  drivers/clk/stm32/clk-stm32mp1.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/clk/stm32/clk-stm32mp1.c b/drivers/clk/stm32/clk-stm32mp1.c
> index 823ce132d0b..04087cabc14 100644
> --- a/drivers/clk/stm32/clk-stm32mp1.c
> +++ b/drivers/clk/stm32/clk-stm32mp1.c
> @@ -561,6 +561,7 @@ static const struct stm32mp1_clk_gate stm32mp1_clk_gate[] = {
>  	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 3, I2C6_K, _I2C46_SEL),
>  	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 4, USART1_K, _UART1_SEL),
>  	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 8, RTCAPB, _PCLK5),
> +	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 15, IWDG1, _UNKNOWN_SEL),
>  	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 16, BSEC, _UNKNOWN_SEL),
>  	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 20, STGEN_K, _STGEN_SEL),
>  

Hi Antonio

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
