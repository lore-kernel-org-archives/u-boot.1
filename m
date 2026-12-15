Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4061606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QRDSXY4b;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=CEnp5h1n
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9ED446060E;
	Tue, 15 Dec 2026 09:43:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7cjnruRNVI-w; Tue, 15 Dec 2026 09:43:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F083960649
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797327806;
	b=VxykPGlWQICJY2eFSqJt0pARm2afJEaoQBWXR7rz+hZ9n5BRpSfZsPTTH9QR5FbmK9F+
	 rLCQ5gpy47fr+zbQ9Q6vWDo6YW8PsYM9O6rbNRAmXTrwqi8YZauQSGFqETIaVT9z1RvGs
	 pnPxQ8vkYYk9t0ir3HB6jUYQcLbmkplHmaAGvZvntRtd4BirLDlKTnstEMVj9SNcOrxev
	 LUELzvcl3kLkqSHMyPprdt0oGiO6rd9UBasTlIcc6eL5jugm8NAjclYUXRVESyP40zWUb
	 LAo/VNOcWmw5/JqGSPMzJzYJKnvsk0k2juRZ5poYgaC22iTq98IWXJny2+g10g3BJ3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797327806;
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
	bh=eIT3Vqu09XGGfnDqBsSCD6Ke+WX+bN/PneHxTXJ8iHw=;
	b=oDUUt3e7cGQ41g9ApsfMSjnw7hjAFR/alreR+rwp363LSG2jdK51ZHhkDj8qt+i0foA3
	 M8l5BcdhCz9F+VClil/TMPfMyliiIgC9gKKqluXXobaGoq95R7PtHiDrtcvpK87I9hqj0
	 fGY98JXFFj2Xefvv9qCXO59Fe6L//jKHNZzzmvO6nVlPcGn2QKdaB84suK+stipfnAA26
	 Q2M3x1TdzbtwSMUDx4Iw/rc6zOYXQx9yrnWpwFGkIQT7Xep5mBcz5/deyxFAyQd3E2+b7
	 Ot6q+ZGzR615Ytb144nBDPuva4Tl683C+61Kn4kCWpKu9JBR4dstgCMknX5u8ZBhUSA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=CEnp5h1n;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797327806;
	bh=eIT3Vqu09XGGfnDqBsSCD6Ke+WX+bN/PneHxTXJ8iHw=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QRDSXY4bvPlZ5WPXWYuCZBJ/GMXSmBfcNAEQd+4wynVI9vAwc4P+m/+j5WLGB+RBA
	 DJ7ujAbOHe4W9xl6c76+AyplPEGjMXuYQDM/7plqAwLWNZvhEpfNzKNsk3o7evCKtR
	 9lfEuJKrCF5Rw32U2sgaC62fyxTAa59zwK4m8OuVSwVDng+RCHHcngfrUGhRR84dlJ
	 i1UvVNlv9sAO38u7SwOHl2Axsd/sOf9NO1Al0ykWvKOurM3olKx91i0YNxeLEz8Vym
	 yNbbvh8QcXtUrMcLWfsWrhOABz8pyEXMGcTl010cWiHcv6MTMK0ZxDFZdtHxhdEz/B
	 cEZGX4kARcTDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F083960649;
	Tue, 15 Dec 2026 09:43:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DB1631A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:43:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C118360649
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:43:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M63qScQgMO-c for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:43:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0F7FA6060E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=CEnp5h1n
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0F7FA6060E
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eIT3Vqu09XGGfnDqBsSCD6Ke+WX+bN/PneHxTXJ8iHw=;
 b=CEnp5h1n4wlrrmxcGlj56H4iw6buzGgz5+fpDoL+MTJ247Uy/gtGsiQyxMJIposwxZGXGjgZm4hipHuHdYDr84ubsCE+Y7gZXjBoM7JT5zkYw0/9wzl8ETkCYwh0Ua7fD/NJG98cO036br6ISLTcX1H8UReMKfAnrtu2M0839WipW5S+DSgDCbPssh25J0pUeK2MhiVeREssskO0VES5XuG0eF9B8kKMSQJOwUyrjeqNdwMpUCcSQ/FsC7G2OjVeUCIb07tgiNCEc1K2Q39Z4YeEM0WSP3f24p3RVZnP390idP4BZusIh1duBrk+w/K45/JUv8xBWDkWXZDlLWsS7g==
Received: from WA1PEPF0000AE43.POLP291.PROD.OUTLOOK.COM (2603:10a6:1d8::6b8)
 by DU0PR10MB5310.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:34d::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 09:43:16 +0000
Received: from WA1PEPF00009B37.eurprd05.prod.outlook.com (2603:10a6:1d8::114)
 by WA1PEPF0000AE43.outlook.office365.com (2603:10a6:1d8::6b8) with
 Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11
 via Frontend Transport; Tue, 15 Dec 2026 09:43:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 WA1PEPF00009B37.mail.protection.outlook.com (10.167.242.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:43:16 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:44:49 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:43:15 +0100
Message-ID: <106af45c-302b-463f-88d4-9fdcd3d2c944@foss.st.com>
Date: Tue, 15 Dec 2026 10:43:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/10] configs: stm32: resync stm32746g-eval_spl_defconfig
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
 <20261209-upstream_enable_syscon_for_mcus-v1-8-f0c23b9902ec@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261209-upstream_enable_syscon_for_mcus-v1-8-f0c23b9902ec@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF00009B37:EE_|DU0PR10MB5310:EE_
X-MS-Office365-Filtering-Correlation-Id: f235bcd2-5347-491d-73e0-08df5a8fd861
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|18002099003|22082099003|56012099006|261009223027099003|11063799006|4143699003|10067099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: YR59L7cyIyppwfwszZxJ2czRt+mqT+ylGg7P8qpEvh3a/1QH6UW+IOEg9VmwucXTpZ1AcYQ2M1SlYqpDKYV+oE2EtOizNlEOtTzvvyKIvergzKKQ32VNL261Fi99xQ7MUCV7Vzea2YJ37sIv93+SlTYTDpho+zV2JoGMDbGEBdO+IrteuV/7IojU1jFAcIzKBubVwurZWHyjGmwNzQt0QgyUn8WUslIYryROQTCS4uxaf7Ut9psdLSjRAlqiZSnNrcH9xNvyXG8rRJwo8bNYrQgJS9fUQq8CXd7um+alqNS+7Y1nw4+1LE1vClSk3Op7lRGauCxD1ODnmINSpyquQGy11wXiAogr0ldwlyzzi9QC8InEDi8hvHbHEF96DbIwfHZjIhayC7nxfJWKLncf3Ex+oXoGNUNbdqwU0gQSLiOiU9Y5Shx6l4E7j+Ja9rU+ldqTtuBWN2qKZdDcaMM2BUaGbmexch7qtBOFOM/2ONdJA9AeL35P5wLr2RYqFFkSYf3Eu5W0gFiPr4LSGeql5DPW7oF/PgH2fjclI6iRA+mJquS+7A3XYUi7infy0pJUnB2jPHSoMM3BoDwnuqiMta5AcOmb8Fq26hptbgY+UF39C0Aal15Waaov2v/k8M2HSR8aKsMOQo9eLFn5dilJNrEiRNKVcT/SP00UhLfMQZ5r1mY+i240FbI0G5rz0CL4wXmFu1taUrfXg3gIdxJTkQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(18002099003)(22082099003)(56012099006)(261009223027099003)(11063799006)(4143699003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5PMWYiV6aZAcygWk35B9gGV2TYByvGhXrQbqNFSuva+BZEJbga1LPrm9leVVpocQTUklpPbOraENJVqoeb7/d/nL+7N5PA22OkIFsfH4kaTPHiTtWVkr4Wd55jb60R1zUuGEbETljb/H3rtzHdZXAsJzBtjSGiDK0Nr6hW0raQO7lMSf06SxoShkbhDRprsX118C+VXeEYoC4x519rT/9muNg3h5MQ0WzDObbkRNuWZIO7EhaL0XVNU1AA8qTNffEdaYmL5RBmoZ6tEl5Ct7ZWAo3SQ/c7hXKlm0NrdqeoROJD+7eRydIUtUtMn7DPCqMlPpZZcGtqJ7RWkBmSW/LE036BWisZEtrStUSJ2UjBrnxh2I0sY5/da3SeRht7ejiOiMo+V9BIf9Pia5Vk+b4EpVAenkQ9QyuBnmJBrQ5KxymtqZg7Un8vE2Ia8/o02F
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:43:16.5873 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f235bcd2-5347-491d-73e0-08df5a8fd861
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF00009B37.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5310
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
	TVD_SPACE_RATIO,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/9/26 17:22, Patrice Chotard wrote:
> Run make savedefconfig on stm32746g-eval_spl_defconfig.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  configs/stm32746g-eval_spl_defconfig | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/configs/stm32746g-eval_spl_defconfig b/configs/stm32746g-eval_spl_defconfig
> index 7a187e9c022..a2b3a0b428a 100644
> --- a/configs/stm32746g-eval_spl_defconfig
> +++ b/configs/stm32746g-eval_spl_defconfig
> @@ -9,12 +9,12 @@ CONFIG_NR_DRAM_BANKS=1
>  CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
>  CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x20050000
>  CONFIG_ENV_SIZE=0x2000
> +CONFIG_SPL_TEXT_BASE=0x8000000
>  CONFIG_DEFAULT_DEVICE_TREE="st/stm32746g-eval"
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

