Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E20606A327
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=b4hFU93T;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=X0hvsYfb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5401280CF2;
	Tue, 15 Dec 2026 09:43:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QVMApS_C0v-8; Tue, 15 Dec 2026 09:43:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A75DE80D1A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797327821;
	b=Fl73NEinPAAyRx9YTWbcDisdaV4VY+Zld+aaEmauYHvlZQJhnS/olMl8f1+YH5ll63WV
	 4SBnHUOkdYGFke3to+bwDd+FVu50Ekqs8B26I5fTA9ZBVxGZANaxwZbs2SsTH2U43+QnL
	 T8k8Ri8lBPCew7/DwAKJFDIg0bZuV40ohB6hwzvSq2xpGYSQpwNKBqbiiRiF4u9VChW1v
	 Cz6xyjgPxzsYWbriB0Utcm9FSS72cAtk2rEVolfdVYArDPDk5dJxUy6ARVAXCx1Dd8RaM
	 oLJsxhFeoJoDfoK4zngOI8qTwfCaO0IzPzpDRKAl8ydGNztlPOPnbyv92f0YTi2hE2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797327821;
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
	bh=kVRPOCOAsDy6PsbSTf1d7z/wvMGhNnsBpQ2IIOtOers=;
	b=N+7DoPm8fFJn8jTxdh/YUXphNuI5jiMih4dxefsPw3Zs9ZNUvDJjkk94QXlXe9/rAes6
	 PEl0xOQQ/qPCU4ugaRbYPjAqqi2kKhB3vrQVwlNBVBDWDqicgc3oZrFInUCROr9ejtKch
	 wJ9eV+KwoGU5tUBwzC/UW76vIKWsSLM+EpNIlF6yYqwxPsi8VYrVEd/699mKo969Kyxdo
	 y6OLoYg9rIFho8dIsx8Cn6cErmgn2Q2qpX7RizqYxlp8xISs5RRsVIq5uaOUT6uOrJWgV
	 EGsmTKOLcHUMe1UWpVOn7hAYkBehT3wacX+LKkfAvM2EOO/ejd0Q4pulo1G95aRkD2g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797327821;
	bh=kVRPOCOAsDy6PsbSTf1d7z/wvMGhNnsBpQ2IIOtOers=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b4hFU93TC1py2pQz4U0E9DwnlnH8bkelya2WBujvqJmQ3gz7NM0T5uqpXEZnQL9iY
	 k/Eiy6tRINUNZa4gR42QYx0ALqM30QgJh1mSTNwJrGvw/zGTXssBpA/72Yh0dNcPJi
	 fmGGW/M1YEYHu64LW98ksyaYciHTIPSI5Hm2TgE5kkXwBaB3qMZyhikmoW8U8xfQ39
	 jsS7uZStTf6WlrB59i3ndJ3Yu1/FikqGfIG/2FSY8FmDA2XUTiLf41Aii1+N3u9k8c
	 o8HvYqnUtksH5LnCXRulm4PyqPgPFxNaZ0/bfaeVVsyzsNlQE3bV7M5TznaEjQsilr
	 1lnPEMXcT/L5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A75DE80D1A;
	Tue, 15 Dec 2026 09:43:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0159D25C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:43:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DBA8860786
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:43:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ael9o3O1n6e4 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:43:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B8EBE60649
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
 header.s=selector2 header.b=X0hvsYfb
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B8EBE60649
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kVRPOCOAsDy6PsbSTf1d7z/wvMGhNnsBpQ2IIOtOers=;
 b=X0hvsYfbMCowKiRFHVcQIMOMZ0xmNlLiIRojV8+20l1tV0ykXc9FzD3BIUjEa/SCSV97TU5f5nptYqP/j5k32S0V5q2fE/Q1S4HYFwOldtsw8WFILHxtfuQp+QfVhCx5owNtTvf30nwY6QdGvCmn+8P82clDlhmkkDUxt5fPALhMAhxN3modcQYe79W9mNtt8ZjAaJfGxXu8dpfelDTOMr9Xpxj2YZH0J5bMwupqrElExt+54HyGdPUeLCPPkzH5lDHnk90h0N8opHIxj2pc3vF7o2XDZnEUFsxMbjqskzeAY2AebJ9VddUofyIwQeQhZxSEsO/O2Ub0nLVTDa1J+w==
Received: from DUZPR01CA0036.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:468::14) by DU0PR10MB6318.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:3b1::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Tue, 15 Dec
 2026 09:43:33 +0000
Received: from DU2PEPF00028D00.eurprd03.prod.outlook.com
 (2603:10a6:10:468:cafe::2) by DUZPR01CA0036.outlook.office365.com
 (2603:10a6:10:468::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 09:43:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D00.mail.protection.outlook.com (10.167.242.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:43:32 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:44:55 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:43:32 +0100
Message-ID: <95b55404-1d22-4c4b-bdfa-9ea958b87c7a@foss.st.com>
Date: Tue, 15 Dec 2026 10:43:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 09/10] configs: stm32: resync stm32f746-disco_spl_defconfig
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
 <20261209-upstream_enable_syscon_for_mcus-v1-9-f0c23b9902ec@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261209-upstream_enable_syscon_for_mcus-v1-9-f0c23b9902ec@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D00:EE_|DU0PR10MB6318:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a008989-3d17-4f85-8ea9-08df5a8fe228
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: X+fNpbTtjkjr0U9047E9ZJjI0xQpDkKou+L1SNvqi2P1IFFDDxLTf/t7YgHRCuZaFFBIjmMbzMZ0Ht8T0ZwJKCYGjUwGgjGqcMZDEgXWer1RU7h5H4wxATRmCHXYj1+I2xaOZip9zfJAq0odTDoD3/Mu5lPrQGhvnk5GLrONvdA9sH0k2qe9NhDFi1OxkMqOo2fWRNqLCmhe0vTkFLetI/E2JmdmK5XUhjxJ7w999ECOANgX+8GkhpaoybauvFIvv/4GrTRy1zZy5F16qfo1+yGJLuddyfv07GZKPcbhlu5Ha3BryvYj4J7WyCQccUTQP4pMzKXaUm3SF/WjwJH1gGlvXZB/KDodOvTfUvRwRZ8V2ak0RyjHNmSWRIQ7DYhWx/rEReOmbFtiLp+P7WJPfVBeZmZIhfjkTbVPY/znjFBO2HSmWJzh0JpgDbHWOa/OhWEQV1BTvze3GfjjPMBomtBrCIiELnug1j00cBcV1YfuTZWKXpcF8WlKtCp9rW1mv7Ig2WDmdvZ7bh2OWepNQoevg6HBnc44S87gsYCUS+tsILihdVQ/ChXeRvmFeilCxpEd8IQSWfzQMZxK6fnVDR5zO+5eUEV0jKIXBXclkipDigDr/pJP6WPkASEfOoMjGVuz79BIq6Sq6I/rYlTDTFV4phm6YfwIKswTaBOSrjmK1UtW99pm7SQU/doW1dPE4WcETjyOGFzHTu/fK/GatA==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2C50c+Fk9sZMTE3G1QJjf2lR00SvRvcQteeY3kdLUxruVRtRIBXRAWrlJ7ErZGt1KsVVuFIXjvpEm+jM30Uj+nySBnvYJ9Qf5wNcBGt4Sd0/iH5AIAxmGf3Xl7TZkf4Qix1xvQMqMCsGDNQFZme/9skIktdz2qcY7FMkELPfOt7KsKH9JBn6qFK12c9GZIdMYAAHe2Kd4SEG787H8jTMhd/QfdE5Cjyhzx3KwFbuAyJm6RvfwRMaGAnGhX6z34Ajro/zz7fRavZ9s3LAeE8vSUpkrQqvZJddZeiXL1BgNlU5Kzefd9e2gxustY0+HZZ0KrOm7a5hbvzgk6x7Xi6VuYYwXocxUTtiNhl3IdXLoJt2HS19ceyDQz6b/vNYI76iK+26h7PcLmcqtXdrzRI5sAb5wYDAe+wEBxGEYJrvqB/aTXg0ZrPjGabkWJLGQhai
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:43:32.9841 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a008989-3d17-4f85-8ea9-08df5a8fe228
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D00.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6318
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
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/9/26 17:22, Patrice Chotard wrote:
> Run make savedefconfig on stm32f746-disco_spl_defconfig.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  configs/stm32f746-disco_spl_defconfig | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/configs/stm32f746-disco_spl_defconfig b/configs/stm32f746-disco_spl_defconfig
> index 6824c8ece61..0200a983f5c 100644
> --- a/configs/stm32f746-disco_spl_defconfig
> +++ b/configs/stm32f746-disco_spl_defconfig
> @@ -9,12 +9,12 @@ CONFIG_NR_DRAM_BANKS=1
>  CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
>  CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x20050000
>  CONFIG_ENV_SIZE=0x2000
> +CONFIG_SPL_TEXT_BASE=0x8000000
>  CONFIG_DEFAULT_DEVICE_TREE="st/stm32f746-disco"
>  CONFIG_OF_LIBFDT_OVERLAY=y
>  CONFIG_SYS_MONITOR_LEN=524288
>  CONFIG_SPL_SERIAL=y
>  CONFIG_SPL_DRIVERS_MISC=y
> -CONFIG_SPL_TEXT_BASE=0x8000000
>  CONFIG_SYS_LOAD_ADDR=0x8009000
>  CONFIG_SPL_SIZE_LIMIT=0x9000
>  CONFIG_STM32F7=y
> 


Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

