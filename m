Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D91C606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E7aB1kYy;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=EEEJp8+Z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E04BA60871;
	Tue, 15 Dec 2026 09:05:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eKt5GoyPQfi5; Tue, 15 Dec 2026 09:05:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 38702606E1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797325518;
	b=L3AZ8ySjHpI4YSoL+FaJQWzR+T2DuuYCQRWii7uWUmZE60Hp1YtAg2w8nCg2Nv4qkzFO
	 Au2jf+Wbl2ecUZSTTU/JvnKsX847vNOONiUXR+IxDcgmabEzpSWwPS/krY0tqTVxpVCmY
	 4cfjZywuJklPEsEya86aMIf6j0QVJFMCb++cs8Z23Gqa8Gyjn163Fz90xWkj4hiF5MXHV
	 q8R966Zh4wNvhhimlTIqGfEt2kDQoyrK96y9CZMfn7ODoSv5VA1yGO14JHyK063/u8vey
	 tH8e7Sxp1eLwdgHiKU3/Wrqk83fexXGa7jUT9og3Agf5BOOnoKyMqqTxFVR92kFSr6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797325518;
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
	bh=C4D9in/jhlewIO67rq+zcHTQqBy/as8ayvr/tVk2aGA=;
	b=ogAGJY7kF2JR0UUKB8G1o1ST0YkdcOx5zOERvhUU8DkeGbnNDYHn2X+uqzU4RMP71tiT
	 3cE/EydBO1zDP88M8PVDtvgT3AsTZe+Q709QGcuiar8o/CHTITkGC5wVGyDT2N1iaIdhZ
	 eMbo0CFTN8xZZRa+T7IpHSC5iETXrUB7lUQTObOSZ6mAmJZQQAUqPz8znBLStinwAn5fZ
	 L8jJ4HqIHhUWVOHwEE5+zuzBLwoDhr3bd4I6ThFpzMWRlvIgE1Os8O6vgO+9R/bL+gk0U
	 bKg+sOhFSZSZFtLhNzGxsu8ZEKhPsle16DEEpSJ0Fz866F1tL6o/TlXar6Wi8JefPsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797325518;
	bh=C4D9in/jhlewIO67rq+zcHTQqBy/as8ayvr/tVk2aGA=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E7aB1kYyPzouqBp2zOPYB6pREDan5Tc+0ROWSfud9kFIx96wxjoZs6cluyGTolDsV
	 4h9YGyotVKl231z/WjsbRvkcWCDFZ8T9IaftMwYEtlS+rZCdYStPAc0BQZvLCXgDDV
	 a+LGCQPOPe2Pco8UMsx2pftZ2a9pydihMnirlLh0ZxgdMiP4xtYrdMQXWExTuMnhjG
	 1y+FnLaD7a6tcI/NmiDRAcc+jBKskEBslb0bOHrmogLRak2+HPPvNUhmTwgtyiZrG8
	 pkTGsmaWl90FGz+8ByLJRSxrNqBE5hsg6yzrK/ZCaxtFV+VKd5LVASnWyOavuuty06
	 u1QT37vx0bxhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 38702606E1;
	Tue, 15 Dec 2026 09:05:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6BF3E25C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:05:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 574684005F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:05:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iWuVq9saaWsL for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:05:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 82D1940042
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=EEEJp8+Z
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 82D1940042
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C4D9in/jhlewIO67rq+zcHTQqBy/as8ayvr/tVk2aGA=;
 b=EEEJp8+ZYoL31bJjsBf5OoYednFmum7krS3AgDWuOWpqdy+TZ8Et4fM8IzMqMraSuN7GWU8pJ7I9CZELjdUeLGLeo3bbcdPSsiRnWb/ciB/c0ch3wVEHi5/DIr6E3DlvGnUXKoAbR7OS03mtR57pejxwVhJcicCiXYPIE2EE3vbWhErJEbhDvmHlprqEBzNcWOnAj+yZ+B3ksoEc5NaVD+tVRRfxjXFqTX9aMRV+z8Fy8jZuuAOK+xo9qQD3sf8updVFmXMR2r359QTCcwIAbBhTu7MIiw6k4fmawFhFmWtwrOKNW+H7A7zf2l+DAresgWPC3EW7ny68aiLF2lcFBA==
Received: from DUZPR01CA0240.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b5::8) by DU4PR10MB8949.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:56b::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 09:05:11 +0000
Received: from MAD0EPF000008AF.eurprd04.prod.outlook.com
 (2603:10a6:10:4b5:cafe::70) by DUZPR01CA0240.outlook.office365.com
 (2603:10a6:10:4b5::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 09:05:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008AF.mail.protection.outlook.com (10.167.241.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:05:10 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:06:42 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:05:08 +0100
Message-ID: <ea9fb70e-83f5-49e8-8090-01350c123218@foss.st.com>
Date: Tue, 15 Dec 2026 10:05:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/10] configs: stm32: enable SYSCON for stm32746g-eval_spl
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
 <20261209-upstream_enable_syscon_for_mcus-v1-7-f0c23b9902ec@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261209-upstream_enable_syscon_for_mcus-v1-7-f0c23b9902ec@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008AF:EE_|DU4PR10MB8949:EE_
X-MS-Office365-Filtering-Correlation-Id: acf61059-7245-481f-9adf-08df5a8a8600
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|261102123227099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: WRotMfOdfp6ZFJ8OLfvwatdmanzyeeOiSo5FuZh3qJUeFYUkME2gVJbzqH2Wg4paG2pDE06f4HnJyuzgBKyoEKmL1Dk9ejZU1b5LIlmuNxLlBO2bPFu8MGPNKsMDG/QSriXxLO6mFi6zDxgTEqJViBuYJq3XNeJp1Mib41G+a75qcWV25rQacz9bt8iQ2vZHio4zaBWEkayXQ1v8fTWkfVKXKOULQBQc3/2rDLqgYaJ+IoSJw3NN+Mhr51qjUIPGX5DRCWkfXOYK8d27krE8c9ax0YckkPoA/h/zGc3xWRK2NO7t5EhB6PzFxmtic4kvXBM7w1Ouj++NIoLLfjJGlXPWYFSVxKxVG38kAhbQXEfA2iCDhNLsSSVG5SCmvf1FdK5XpVC4xzu1F5B6TPCrIZ4egPaFn5/42iCagnyrZmqeieGOHrWTOMjS2g3RgrTp/AUfWxZyBb6jX+WT6jwpQkbtnV9rDsil/f5yiLpuMlZN+7xP0NhcjtXOcLX0+q+gG/rRprOTLGRqV+DGgfHMxmIHSMVSy5bJKD0yQEpSowMgQIm7zKzbwnx0WMIxmQnUmOZVuYIbOhD0hy3wTH7B4l5l0U5lMi9S8D4/mwGuXFOHRqevuuT1FLmAJ7uB+9ZB29VFUVuc/p1Kf7mB6NnDhhYb3rt98ssRoiTwQ+dOi88wHCcoSIRJ7w4wv1YbiLLhNrxRX6W0HH2m8wGe+wLBnQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: snYv1uRV6C7gigMl4VJwvpkLmXOkZr53HT16igUbEaJ1M2qzhZa7P1wmWDDICslFW1YYXMgcidjJ47K7CUeQmRzSvPNc2Evo6ylOXzkK3+b5cfczzVMg4cEpLw0y0jKW89lfxd/7BGWwS2tIhdXaYaGOWrLK3hay4z5Y8NUbaFayEn0R4aqWN4SoCTKH3j7esY1VAl58+CBgNvQNnZaMc+egOmT6sT7YX05NGQ6K6Prfkp0Ily2HZismzfUB4VZdV/bVqRSRh5Sw2GxpVfERid0EzSDGLhCltgKY+XcO82bSwVEnEwzvcxKL2HNc2to/WRlX7X+As39ALjzlOrrPmcXIOSknfXLm4lyFIW9SOfJ2ZFynp8qoF+0Xc5IDaR8ImMp8S/EyjhhEWwAISCub4YMCLC9wD0T3mjUGMWqBlDeLph6EmzOB2ZczPHiG556y
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:05:10.8908 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: acf61059-7245-481f-9adf-08df5a8a8600
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008AF.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR10MB8949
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

On 12/9/26 17:22, Patrice Chotard wrote:
> Enable SYSCON flag to prepare the ground before pixel clock source
> selection update in stm32_ltdc.c.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  configs/stm32746g-eval_spl_defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/configs/stm32746g-eval_spl_defconfig b/configs/stm32746g-eval_spl_defconfig
> index 02688c40409..7a187e9c022 100644
> --- a/configs/stm32746g-eval_spl_defconfig
> +++ b/configs/stm32746g-eval_spl_defconfig
> @@ -57,6 +57,7 @@ CONFIG_NETCONSOLE=y
>  CONFIG_NET_RANDOM_ETHADDR=y
>  CONFIG_SPL_DM=y
>  CONFIG_SPL_DM_SEQ_ALIAS=y
> +CONFIG_SYSCON=y
>  CONFIG_SPL_OF_TRANSLATE=y
>  CONFIG_SPL_CLK=y
>  CONFIG_ARM_PL180_MMCI=y
> 

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

