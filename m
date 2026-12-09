Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C419E606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e1Rgs0MI;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ooyyJ597
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8AE2A40582;
	Wed,  9 Dec 2026 16:57:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vN5WkDHWOoqf; Wed,  9 Dec 2026 16:57:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 61F9C40588
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835458;
	b=nudfkc1aW/SxggaanJh+qxM3Q+oVbgAwh+G6xgA3kJWIS6GC8KSfjzVEYWoKf5Gxeh1Z
	 UhkDKE1jRVvNEkxCYKtsOwnhk+Igz8CzUIqTsMnqBm6OWgsN+XbPd5qABK+fGkO/0e7+V
	 0Wjmjz8nVMjkKyZFJkOCq40ZpBaD2q+gSUkO3y0idbta0cdc4FtH2DbmMhqB6csq/EcLi
	 xEwteUmp1rRtM03/Mtxj1AvNDfkA/XizHUBn4//ABSBgtiu/ZXLuNLAIXbomnRRQ9xTnI
	 TiaZr3uNqgX+UA0ffD0dLQGb0CfODaSQRkgGvLUN/BMxNJfnlE2+MBDmMczvHWE5VKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835458;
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
	bh=y2hj3lGqZkxd8Us9Tyn2lOksQQSQJ3ENgCREnXZwF4E=;
	b=G17kw+jyV7taaELK4c6MuUxPjxvSoCAspYVwZyU9Hc1ubdZ38eZHNbWg4gkXuOhZjl8g
	 o+I+czq8gTCygoqMPWA/vlz7tAyGqxgCIxcNDl9lqNX+BIyH1hCwgRwW9pk3jrYYLT4iM
	 Q/hQliNX6NjMOuERKml/mj4WT053iX6yAbQak4Ugef513H36exdI6WCSyyS1m1h4gG72X
	 HiDLK/avQvqknUOm4iuE39DtopV93kIhMFH+UHhnKu41NiyueDKH8YJ5Bvx/RZwrJr92W
	 V09+MtkOO3mgkAl9gaKOd55sHuu9jpph4xVnNlHv6aspFQBmrAlwg/v9wtmlVj/UyIA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835458;
	bh=y2hj3lGqZkxd8Us9Tyn2lOksQQSQJ3ENgCREnXZwF4E=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e1Rgs0MIaGU3p8uJ1n+gcqq2B1aWZOn/wxwISpqBue2ryeztOeQu/KGAgm7qFcsPv
	 Snpi4flyd3SmgHa6c5/B2o35QeeuP884d/WZOFqjbE3F/qXx1GNJQpAvrrcZQps8gn
	 C7LZKhez/pNeskS3/cafGROlEejZtHxaKzALsMC9YgpJrkRp7jWSLCWjxabfE8sHtv
	 BmRcXB8/PJDdcFNBQ0INFRfpb1S8f7W3HAshZKsW+UJ+KzanKqsZsnT1YsmH8Svk11
	 dzgDEPRCkaMF9wHgf8shURVO0B8IWpM8mlidYPDqo4d/LV/GfBfodo8CYjRqejZH97
	 JvNn2mJcqNI5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 61F9C40588;
	Wed,  9 Dec 2026 16:57:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E05F1C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:57:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3F7B380872
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:57:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2cPh4sGdqLxV for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:57:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9443480845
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
 header.s=selector2 header.b=ooyyJ597
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9443480845
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y2hj3lGqZkxd8Us9Tyn2lOksQQSQJ3ENgCREnXZwF4E=;
 b=ooyyJ597y6HIbUgHy1SE4jGRSW5hYBztVACFlCXbnfqqG03xQyPaDdEgyZT8w/l0YyTigdzVs1Z8ErmAqlaUuDX/OYvNqefhiOsQjPlzuX0SU2jB3GJAlCxq4u/qU71hQrIC57zjML9HXZaCT8UkNOtonDJt2xawiZOOTfIHQ96DImiVA/HKahEGRg9Vs1NSbrNCKU4wkGPsB3cCrKlEDBzO0gI3vYG8vuY0s6WZ3ZKZao6rwUNJ4gaWv1ABHzZSc/VNR05TDdeJ2gf6XUS43HcqdH0rSP4QQzTqjNxFOezNJZjMo8NARlcIEXAKy9ygjZfh3QG0YCc8uSBKpBAcvw==
Received: from DU7PR01CA0006.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50f::6) by PA1PR10MB8458.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:445::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:57:24 +0000
Received: from DU2PEPF00028D13.eurprd03.prod.outlook.com
 (2603:10a6:10:50f:cafe::44) by DU7PR01CA0006.outlook.office365.com
 (2603:10a6:10:50f::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:57:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D13.mail.protection.outlook.com (10.167.242.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:57:23 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:58:34 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:57:22 +0100
Message-ID: <40400d0d-b4ca-4227-8b6d-0290c11419bb@foss.st.com>
Date: Wed, 9 Dec 2026 17:57:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] board: stm32mp25: add splash screen with
 stmicroelectronics logo
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>
CC: <linux-amarula@amarulasolutions.com>, Yannick Fertre
 <yannick.fertre@foss.st.com>, <michael@amarulasolutions.com>, Tom Rini
 <trini@konsulko.com>, <u-boot@lists.u-boot-project.org>,
 <uboot-stm32@st-md-mailman.stormreply.com>
References: <20261127161542.1907090-1-dario.binacchi@amarulasolutions.com>
 <20261127161542.1907090-3-dario.binacchi@amarulasolutions.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261127161542.1907090-3-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D13:EE_|PA1PR10MB8458:EE_
X-MS-Office365-Filtering-Correlation-Id: a85cfe4e-d731-4263-eaf0-08df56157f5a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|22082099003|18002099003|261028144727099003|56012099006|261021123027099003|261021135927099003|261026140227099003|261022105027099003|261026121527099003|261022115727099003|261021121427099003|261022075727099003|261102123227099003|10067099003|261009221727099003|261009223027099003|261009220027099003|261009223327099003|261009221227099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 7U3qTiQVz5pK9/mSNvQY6wQ2thE6Qg2EUP4R00orZHx+T4YgGERcm3AcQLAG/OePUs1H1i5XawzVrotAGRC1qUjwZ809+Aa52g4l/rRbwLOsSJNHlAlcUCaWgf+B/XxPaQE//DBEtzRtrqA5zaXQkjEqrUgLHI/hBlWHOQVbV+ryC3YZVrvbfeI7VzQZtYfVOmAfndxuMdPwNRKitGTr4vbXSIpz22OWnB4DpIDiru+zvYdz8vCZhcAgwdSPQigXelKTdiih596Vg4dSYd+IIque06VAPgdog8d3SsF+aaBDmgoVI3+dPUXR0zYnlwQlzdlMDacqsF/UPQR213he6km3KzGAO8NVO94g8fkmt9n4+nbiiqhrDyk6rGZZeFtEy+urz/l0XRZdktvvOOpMiDUlrXBSoeGkOhQRVs8LFDgLpqZQ0X3Zdtxm0FNJ0aW+BvURAhj6cCiLVBoi1yYqglIF4CEVIZ9lpDXyRuBsZiXQmJsM8jXCXptRWWgvP1iCyR6VyUuqZQHGqTAjlx/oyTq1lTgjbsxdxnG/qxjFKLH5BszgjwwV+dOygh3iqnyEobXFp6xwvU8EzeZF8bj0Y+NXw041HezU+RfaQCOiTVamYrYG41rzZm3EnOeyZAo9MV9uR5VIc+H9YSdCnU00B5QJLP0MV3BptIU8IX7q+7xD2WtU1cD7FLReiT7vctuo6IudcNHxXV2PyyqE4G2RgA==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:cs; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(22082099003)(18002099003)(261028144727099003)(56012099006)(261021123027099003)(261021135927099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022115727099003)(261021121427099003)(261022075727099003)(261102123227099003)(10067099003)(261009221727099003)(261009223027099003)(261009220027099003)(261009223327099003)(261009221227099003)(4143699003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QgQIbUoJxKY4WkGmVc3cT3qEzwvGCMHEZ7ttuoSPsBJjgk+B1JI+IuYSl15lrojKk/B6ODVmF9l2vlrIZ3f+ziko3jKULeVHEOlW5UHvob0oDGWnYb2IPUYFT8uyDpl4DqF8JxJHbA2S1daiEoT4dVS3RzRDihMQ6H07TKmdt9RO/3/rxcO2p18dZBV50DfC7FV9yNP8JQ5jbf4pXvNksUm+fFYluivcJ0rIz80+NusZheamHmFYJEWEITDhK6J0oDjOSfbD9qNJJjeHLtsRbgAx2dUBjysKxO3R393jWM3/TfgV0T3fBMRhasuRopfdaRGqQnGOzQct99NfLODf2MnhCPS6PPPfYrGT8hjcW5+dGDPV73Or50OsuIbgrWuBPhT8M86ARSDlMM7JZOp0Z42ypDmqyWSrUnWJjEvOs0j33YH2RRFjIRNMCWiC3ghM
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:57:23.9665 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a85cfe4e-d731-4263-eaf0-08df56157f5a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D13.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8458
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



On 11/27/26 17:15, Dario Binacchi wrote:
> Display the STMicroelectronics logo with features VIDEO_LOGO and
> SPLASH_SCREEN on STM32MP25 boards.
> 
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> Reviewed-by: Yannick Fertre <yannick.fertre@foss.st.com>
> 
> ---
> 
> Changes in v3:
> - Add Reviewed-by tag
> 
> Changes in v2:
> - Drop the redundant MAINTAINERS entry
> 
>  configs/stm32mp25_defconfig           |   7 +++++++
>  include/configs/stm32mp25_st_common.h |   4 +++-
>  tools/logos/stm32mp2.bmp              | Bin 0 -> 7802 bytes
>  3 files changed, 10 insertions(+), 1 deletion(-)
>  create mode 100644 tools/logos/stm32mp2.bmp
> 
> diff --git a/configs/stm32mp25_defconfig b/configs/stm32mp25_defconfig
> index 21fd2023053e..4404e42ef2fe 100644
> --- a/configs/stm32mp25_defconfig
> +++ b/configs/stm32mp25_defconfig
> @@ -35,6 +35,7 @@ CONFIG_CMD_PWM=y
>  # CONFIG_CMD_LOADB is not set
>  CONFIG_CMD_MMC=y
>  CONFIG_CMD_MTD=y
> +CONFIG_CMD_BMP=y
>  CONFIG_CMD_CACHE=y
>  CONFIG_CMD_TIME=y
>  CONFIG_CMD_RNG=y
> @@ -95,11 +96,17 @@ CONFIG_DM_SPI=y
>  CONFIG_STM32_OSPI=y
>  # CONFIG_OPTEE_TA_AVB is not set
>  CONFIG_VIDEO=y
> +CONFIG_VIDEO_LOGO=y
>  CONFIG_BACKLIGHT_GPIO=y
>  CONFIG_VIDEO_STM32=y
>  CONFIG_VIDEO_STM32_LVDS=y
>  CONFIG_VIDEO_STM32_MAX_XRES=1920
>  CONFIG_VIDEO_STM32_MAX_YRES=1080
> +CONFIG_SPLASH_SCREEN=y
> +CONFIG_SPLASH_SCREEN_ALIGN=y
> +CONFIG_BMP_16BPP=y
> +CONFIG_BMP_24BPP=y
> +CONFIG_BMP_32BPP=y
>  CONFIG_WDT=y
>  CONFIG_WDT_STM32MP=y
>  CONFIG_WDT_ARM_SMC=y
> diff --git a/include/configs/stm32mp25_st_common.h b/include/configs/stm32mp25_st_common.h
> index 0b0267ae99b0..3a5b65c813ea 100644
> --- a/include/configs/stm32mp25_st_common.h
> +++ b/include/configs/stm32mp25_st_common.h
> @@ -25,7 +25,9 @@
>  #define STM32MP_BOARD_EXTRA_ENV \
>  	ST_STM32MP25_FWU_ENV \
>  	"usb_pgood_delay=2000\0" \
> -	"console=ttySTM0\0"
> +	"console=ttySTM0\0" \
> +	"splashimage=" __stringify(CONFIG_SYS_LOAD_ADDR) "\0" \
> +	"splashpos=m,m\0"
>  
>  #include <configs/stm32mp25_common.h>
>  
> diff --git a/tools/logos/stm32mp2.bmp b/tools/logos/stm32mp2.bmp
> new file mode 100644
> index 0000000000000000000000000000000000000000..03ae80c816472f1022923d749e9cdc8a326f6087
> GIT binary patch
> literal 7802
> zcmd^EbyVERvaVvJW(FA;AV?BO&=>?saDoL0G2-rS8}|@*cXxO9WaAt6-MGs}*4=mS
> z+^>H_a`)}a?m6%MdpQSwEnipH*Hv9z-DK7n96;L7U_DVcl%6oretels_{EPuk*Blc
> zS8G6HW^SE6s_Xyq<MbD>-EODfe*29YB$TDQw{OvBpMFYTe(?o0t`tMnf^}3Q+)7*5
> zt)YMY>t9r_VmN*E<(JevJDI-t{Bz1L>qB*7g6Y>^f2BYE_=9>hZ%CU~ucTIa>9l+6
> zX6jhCI(2DKi+=e2d;0F%Z|TT^{q*70D>Sr6S6Vc48r3czKxa>#q-Rea(|b+p)6UHs
> z>Fck)qThf2joQ}8rj?84qx?I)dijFB`0O+K^pj8M$)ks~edBuSP&<z<o;^d~fA<~z
> z_`?s>wNY(qm|UJ7+`CK5=FX-c(Du`hKhlM>r|A#K`1O}x=%=54qR%1co3Fp7*RNht
> z&z6npM_`uDnMFVU{4<T{(}S*Gxs38pbnnh>x^U(+O(+;hr;i__;l1CZ#j~c<C$C@8
> z$i6-4()n}Lze8*K1>;)gR-#ugUQm<tigfYZSz0`M294_1i`wPqQr~th>2s{<_gI5w
> zSqZdc&P+Og`U86L{5f^1UlV-4q;<=e(9MrNq{$<O(%v20Xx!lbRM5RMJ-mM(^S!2T
> zzxjri&6`7q_w9x5U(vpu+i7su4)hB+ef<0x9Y1`Cmd~F{gSxb*NyCQFom)5Q^~;yE
> zcl%bFK6WHsyL^eBK7K?uKfF$Ds%6ov31jJ_YuD)P2Pd&6KhoGi{b<gl@pSpZdAbDs
> zXH6JGs~0b%VLiLi@%InYH{X0sqx<)!{X2KijB%rA)uILT8EkRt*iriU*)!U+Z7X!W
> zN7pW0qyxKm(*3)4=;*-%v;}^1?t@cw=jKgXvve_?Ie7y1dqm@h44~cHw$SW}<7o5R
> z)iil{0lmL}FKl;@=1-eUJGX42lSkgCnd3)Ow<dMz+i$<2#}6OS*7a+tcbjIkW77tD
> z@$qw-H)SHdeDN_oh5tN$_>jg7><hcTqyZh<(4z<UY5vqnG_Z3!S~z1W4SBB<Eto!q
> zri>g$S1w+l4J((^4Xnq;)hpmvuW9ANd2|)+#||B&waXUM$)iWG9_Q!-*na=69kdHN
> z9XYt4P8>N*&!0Y}^(&Uq=@ZB4(B9qPbsU`Ug2O)AwqYGz#X20^y^H#^ZBEagKA~H%
> z?ek|CvwSJm{VH^OK(}suM4Q*FqI2+tsiTHduU1Xy#`SA7ap)jAcK9G|T(yFxjTu3=
> zZ``1{lPA!@J-g`k%^O(rBbaj!ty!|@FFX1FSGChq4E%5VJCN9ob9{89&#7L^=1HWp
> zxy>cfk(5kMkI(c-#EO){x&Zen$NCBB!Ulzsjku<(kkNBZuO)^ab_xYz5XR0pZ6!b9
> z9P}^q5YngJXyb3EVDt_qGVsj<Vxl6#ZP9<1BW*x9t^YjKP9=dTATG-pzQScah!c6F
> z7v^%WG8glgK<`lERIcbFd=z8Xv6DA?3nCc3>bMw2oXz#o8;!B)+!CdsY_L;t^bIHO
> z#!E5lJd9if`Rm!uPQ}nOg1A55_7;w03&u@@=H0omor<DwBym6VIP(#VYKxws+}W;<
> z9vVe#M$dM%KlB9ylN|Q2lb@p}p3}U9eR&h)*?5b;@C`@bXyTg~wHBkAqqQmP?Bt6v
> zXpiRZ7_*XHFeZ-cqW66c9gg*~SZp>6&2pd;`8viY0K>dilTdyrk(vE-A1_^gVXi;T
> z0B#I%CvFI7Q#l^Uo<$Yg_#wnmyh;aq8Dm8}Ur%=+(>WZ-rd(2+Hv=;3@-f)S)xW+-
> z#V5yxTpcP>o~8jkmN*ZyPi6*o0i>>F9!O;5YvNoi4hOX%$}GM!XezML#3`u;?(9vh
> z<1oz7lG8D&G4I9<4Y?A==_~olV!@Zk%VRYrinuR3S2B{$Ct`&1uKqk8^9@2N0<)E1
> z8?3BL?3hQo5@c9Bs0qAHkJ9y1?4O4c=Wz=o^fC0RR=?dYGb9h$Kdv;sE<KA@t6xM%
> zRDD7@n}MjLU+&2+;b+<ZEEb_o)z<0Bqfa-xpO8-FWmGneSdg1cK<RC>E>(v-U8e;P
> z2wzD)(z;pe+&ER%Z7PAy0ZiuEdVUbB_gL7gvk7z8nNz=6L`Nhh&Mn^SU2#4ZGH3b>
> zDh+n!!6#E$Sb1kQuK~01Y(u#p`(RDb9zdMLUIutmpE}eXU)}BWo@5mM0BdXM273es
> ziZt3~B(9(n-oPQy#I1iL5i8nbN{*3W59s2OIJ&8r0!@;&E=csm7QPO2AS`d0@K72|
> zqcYZ5gW|_WC0B8&XBtVE!C2}8!8l+qvJG`zgf!DQwu&j(qc}EMBRhe&bQ_2nt<a>7
> zn%`1(sY8LRvf;8yF@+s{!L%#5C2=+ExjL}mdRTBS?B~z(s%|k^M|NpUy?5`GhLfsg
> zcPd`oJ+MR7vr2bERSEhsx7gYmBBKq&;d<dVY=Jfb{hXyy{Sr^E^by%EMLeKKWeIH1
> zuGqx}m>!{uy!^w(m=!T*&Pt<Pk>aJv&B@h8<LM>k70;T^RR}oOsO4g;daH7g_I0I;
> zhicIUOGS-oh^J2_)b)M=QW7IwHie1r_PpU;_G;RYTN{xr;lsx)%9lQ#QnZlkRdDSK
> zhAY7IAil%d3HCgUXr^1}R9ne6T8QpQgwiF>GiD;#7$!cI!}rvx8+fM3FqGH~uDevr
> zLm#PFMzyqJGpuG-Wc{6FMJ-MH(D^Vn65(aydex#@Tx`v~<sE#T6<^{a;(AWQ8Egq*
> zvgmL5s+p_zkyraPtz5jsdRJi$`^0*so6;tlBj6ivSSPbFL%0g~dLhmlVCzhdgpCa)
> zz`K~UtF}ujh?lmL3_-qSl`Ko1jEvG&dUD$$7PT_d#*1VmtG*`9Bs^2~Ib%T-<%KfI
> zO^vpUKm;Nx=PWhxu{?MeSF^_Tva_k4l3<=K@`&hNR#h|cWEmf&^mDe1ld4UK4#}uc
> zRX4C%q^P!A;lnmIgW&*WSul*iw+Q%||AC+0f2@3nD4?@+j?;L%&FUD1b=5C1H7$d7
> z=eRVD*%xx$qUJMSau-7M>|G1D8Zw8!F`_n>9bT(3gT^b=&4*0G&)_5gF|gGC*;~O&
> zZ`iBNZjPGQ+=X(Stku;Bef16wPmRW@kS-j{tsMIjoMPAm<y5e8XAb-ayOr^*J=cu{
> zPU+@WCJxcfU}-K>GnITxsdgGC{Dn@YVPQh?E2T1`u6ftH_?VQX;>XK}ZkX?HETrEi
> z4WeDqKiOJ^uy=GBg;oKFcy5*^d`vs5qj)G-#By`krWshA`v(rXGM+-t?hFrB`Xkm|
> zDy8XftEcJzo<sj~K>6i+msI+D{H^}!eZ<}3MB-kx&fj^NzJ-{aficQOT4t)RSX?V)
> z5kovXRplGUJc&zlabzRy!C)I0-2Mj!`Z8$}X7(YSGvsI-UdSBHD=fBz|HYw?`#!~?
> z$KP^@?=D8OH<{{64LwM7d6!4^6ss#R;x1i5B0#f6@PAmiaNlH==M3{A9>THU5yKV0
> zqyyrgkv~(X_1{DSeaIyD6zHe>r0FAaftOa6<;j{iwf-xU%#-p&G0FL#OcqIk+Cd5K
> zODTJ-^a>$yA#>^k8Jk4GrsZ0UX%*?Com(oJt9`#ig7&piIFnlgnLw)o^C4Gn+wRyO
> zu!@BzCn>uOL)P*UIGDku7_1WT4@?YvURIRS=Bpr8TPZHvTFMf|Wsm!xxR{k^CFaSL
> zIEA%XCOPQTZGi}9;6BpTrgpvgQyE3J1rpFh`KEcLY{hQ3I%&~DzeM`z)jlueqwoAw
> zDl60;@hnH3oUIGB{jQ62@QEc}&Ati3Sv(7T{P`0ws>&y@<NdXaBaK@iGk$BKj)k$h
> zRgiCrIt!Mxl&%&n5-kamqS%cFkC)QkpvBGjr;ZSfO{1|<+^ABJ1Y2Me%c{Z%ZQZQ6
> zl@n>;ug(<9#`onqQQ0&(r&i#+cs5q#+%GAVt(hF}q0Sq9d^NeJtYs@9X~=#MH7B;0
> zaiK&9Ww)Car8}>G6Q#j1k*mcE*I>6I#Dj|o=Yn4;E()uif5T3(@t-&d{2<p9n!3|B
> zvg5>TlwI@0RKK79#+~LgX&p+4NQM)QB&)JI?LOqbID6k1P_cB@SX#;lN_c-I$<<|r
> zdm&Sa9D^1f%%1AJ9v4kCqP4hoQz%2O#F|sIQsbjmNzh8cR%uv5m3;iYBrJz0HMRe8
> zY1271nnnajejaP6oGQ}tgjRBCD7%X(t#rKm%^6$)cL=UqQE_(xcMskS_8II4{+G23
> zWFV*Fexun}t-wIvg2ELj?Hy^gMiwkat8+b(+A%R<BAadGjvVTqr!?K0(Yw31)E@AL
> zJh<x=cjz0Im=`FK<B#|C5jo}XV3F9Y`^Ceg{cw}`W(2gf%4~JAyCn89Nz3A1Z6iez
> zFjH8t)m5DKhPREe$^}G2&zP1@5*FhdK{RooIBlsGUff%pE5R4sQoN;U%+%hV-jY$p
> z;mhEf%=s0B$8xF<ZV>^(J;5`Y!{O6b9`+xeTpa7;1zWU0-rNh)On&q0B5@8#L9C7E
> zU?UCzucR?@0SN|<EM-?+xgdd`b2+YxoZDs64weo`9-WQTYwOX`+n@G%5^}SKyb!1L
> zPOf24Yrai+?N+I;tBXFw<OG#tF;X)=4fZ-)ZUF%|j%#5|GB1K;qj5m!I0v7K#O>G`
> zBV3K+z{ke-!6-tzSIvg!w&oGIeQK72PwM^Cd|g6Retx%n`5{r@YG~EG-slwV3`iQ1
> zP`R77O9zjssqP(ykmmI&8?-)~E}?vm785)&WCtRJ(XuHwp<gYaoRiwrtJfx-D7-M5
> zL!%USibe*@O>iUC&B7hMxZ>Oy>+HtuvCfg)UuiY0Ft-b3M|4PSAU&rPMkST=zL6M5
> zye3Ncijv1698^MhIO6GA@SDJin8Og~cE;V2Czj}{WqQUQ^QCnsp7d^MEz0Be&J1a#
> zcxXxCE!ypA7yClD7|v7@j~ob+SQR65BaO4PSaErSObRC@5x1AYO26K+O3U!#i6=z}
> zPv=lS;?2RrI%qcv+6_^XY6f-hFjA9L!+o{#68)XtB1%rWIc$fLb0KZP8##~43GSZI
> z44L0DD-Khx0a>FRyHL|NQ&&rARdThTvWLziKAk43Z?;XndgwedL*K~q;M%3t9sCru
> z3guN{!kr*140=_!tCNzTw~b$v687c=!1UlV;g0Nd0x%~Xm;_>6#&9y103w>V0`1EF
> zu%tgQ?i^)T{y{)x^3hP?Mw|njAD_g`PP`8DjRUTo1C>bJCPX-&djivq50=Ht4Ud4V
> zX}~;VwyUgwfO6sYgOsc~z_s9yu_j^s9Jo^47Zx(|Xa_Qhcpj`bidz9!owFi^=VQi>
> zkT&Hlq9iv8RP%HL#*MRJ`3_tMvZA;<WTkOAJK^l6Wa2K^IU_j)xXbJV|6L4JD1QWL
> zbKYWxaBalKG)@7kBO9^rhH?~eb=Vcs8nE83tfHhb7sp5w_XDyGdn4jh04|eTqqUd=
> zm7-prtQa>3n0Z`)2z=bJb2%2R6*=0j{Dpw?Ks|_~;Q<ra38$2@z(#J1Rui{ypi+tF
> z<6Ws9TM)w&d0nFLHLS)mHUae!m$EA#B%t<a*;R-Z>1QS>>#NtQ9qb8QLymLcDiKdX
> zMtq*x8=jgpKukcY_me5m|Hxa+YG4*B#KZ_OB|Eaue(VlOS#L4fd<ZWT9k@DjyA&RU
> zoO>|jG=dzgJz^hWE(?zV28<C~%kV4QE)D~84w$hHOqzP}Q7=(5fvC<)ai8+#6zFZy
> z__?c<$Js!@CGl3^kOkp|FCRDRK<(zW6|%e>m~^~)u#-)=HW!10P@Y;@c&YZn6#|qm
> z*Rrb<ih%RyQNX!!W#F1*s}ZVX<NaV5%U2z^48q>Gdc466&Jlj8*|CDspDlL$TZthL
> zxM|!SILEvpz-{0ekmtuWAkRm=;W?0*@J8UUcQyT%19^sR?uzYV$PE4yZW9*(c@b>g
> zxC1l{(9Z1?&Vs~`)yt%sIg7XfP{DYQ)w?x|m2?x18cDF&5HULKcPAec>13t_ub+kJ
> z#XwKxY*;Lj%cSe^k{ShnVQ%cL2Zs;`@5+cK?ph{jS8<V0pNVl`QCQo^CiLG@J9{Gf
> zvx!fmp3fWK)@K0!K&{XOM}HFU2jUPXy=}4ZAYg7f>N&&)_5>nOy{nGL7_>0Y0b+_8
> zGY&1eDq9Uh3tmbK>&aXVb$1?M$IBy872;er!meG_%%dGGZd}|GcXUp+<3*Mz53dny
> zQmM+=ZR%BcgrluAyW*AEXcBAJvKTuItyPH!;=-yw&~7gLrohpXgO^-m%Yl!FRRZ^c
> zXsbplQzoPLhWxB9n+KUm=he%Pes=WC4v+$6frwJ{6I!Zcmn~9n#mR-WJBxAR6_zdB
> z3w;OJ@*|Kn)caos>N-`csYT9(*oCT=ul&Ep0u_hr{D68bcrfSBR}o{8s@I0?<N8`@
> zo{GIu-=n22;YD`CT;<u*RlOb%J2L`l4qm6Z$9HI{kCyD`6=}AL$gfpPLv@bLxOHeI
> e-WF9IiMX*;50~as8%)t&rB&O1+y6i`zWi^xD)n>#
> 
> literal 0
> HcmV?d00001
> 
Applied to u-boot-stm32/next

Thanks
Patrice
