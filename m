Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47499606A32C
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XBT9uIeh;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=O6TdacI5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 243C2605ED;
	Mon, 14 Dec 2026 17:14:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RyMlMI1dad06; Mon, 14 Dec 2026 17:14:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 788F1605F8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268489;
	b=Qm/0IsA+dPizufUTcDeZdiqdC47IlAQZ8f+nFCqudwmnrmHpetV943UAbfXv8Q4F8PtG
	 lKyC3fjQa2kJLaQNWamyvjTjsILxywpl98sKW8QvHhEEeJ6a1Cj1HTmi2n9m2fLhf/3Uy
	 OzK0BKqe0sY2ieVM4vLxY8Zi/9BlCJU7vrW8FGG63rzUTwYBgIqpBI0ItAF9Z+MjUtAet
	 eDDsm+/jiPp2mtM3uY45wXPrk6xC6/L1Q0UhE9VXiAdLXYkePLiRd3X8lyBv4LybOjZmP
	 GNhRZKUh9qiZjtVkdTKeS2tQ0Q+gCoE8SQWszmIQ8aTJwPisfr7geO8sgT+TBwjOI2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268489;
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
	bh=PkX+DLbxf7ip1sjwjnaMztkBNYFR1A2TFNePZeBRHvc=;
	b=GdKG4WS4adbsi59lN4nhnPNe6bpfeIMZCIiRwmAd2wWNkSOgMsOr+arjKx+MBWm6wJmH
	 TXd9J5KYZ1psdXxz1g3vMbJ2sC/nLGySAgvScr6wOW9qBGrNI95n1kIC0RiPiDZ4wR89b
	 g46ch5+NQWkupkPL/N3BAx1plxl5wAkcG31CD24byVqsOIoUV2YVrE1Up0bDAe+Q5dRh6
	 NB5YUHnv5fw5SHGUc3hyKrjMj0jgqImFYcVFpO6uzjhkv/Yh8YvAWecaE0ZGwp3eVYXwn
	 dUPRHexkdo0p6BAL7+G00Pkz1RCLRPWbH5iOkR0gPptwDu38tiTePzzaVL1XkT9Bkng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268489;
	bh=PkX+DLbxf7ip1sjwjnaMztkBNYFR1A2TFNePZeBRHvc=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XBT9uIeht2mD/Y0hqn4pCdTDl6kd9C8y67HPhmDjLxhJ2LyCAxQ94bz6KonSQGmDg
	 fxtDMO77pieo9thw2Gbfx1XeCb86zmKgDIccJCy2RUchazBDs81Uj8uljWfhZIUbI7
	 c6GYqcbfjN2E2MdjO22cXE153uBRdHRnIEiChwxS/LmOmCHEb71czLc11Y66Fof/SQ
	 fFXaix75QRXRbidVw7dtK+GTmm69ha4M92QhdhrUYt/esH2EKPjzEbX5EH0L4G0Hfv
	 SO0WAugx/hqq6+1FsSeIY9BDg06bZfouud3bm/zoF2yA9P8cEMTMuralZ/7+sV0CCE
	 8qOzC23TfShCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 788F1605F8;
	Mon, 14 Dec 2026 17:14:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 68DF51BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:14:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4EF1C40131
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:14:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8QKU5EHGXRnI for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:14:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0E1D840076
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=O6TdacI5
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0E1D840076
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PkX+DLbxf7ip1sjwjnaMztkBNYFR1A2TFNePZeBRHvc=;
 b=O6TdacI57j37ne5jCMn8p4zWzya3KIQZnqVBwutra1ish/BzGzpUaz21Eg5vwle/B6l8s6CqrULZ07DQHm9/8OadZckscFJUSfrW8OAjm4jzfDdZdRXwcuPGGEuHsmzjYlvkkXFiTfZolV/yPFXsbTcdldPHJWHNN5CYj8GEyYFz1qij8iw5GheylHcMVsNHq0+aAv4ZUzkGZRivf4UuvXBkLNZ3G3PCv0hl2r+2OIaIxYpb/5yjG3ZBMNCgNMZ1ocXkzoB7HHz1ibFZXZ7Y4FJ1hE8oHmbWaJr3LsPvFMoXLjvGNxS+ZZ3i2XL3X/7Ekxqr6yf8weGbI1EPQ9ErAQ==
Received: from DUZPR01CA0035.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:468::13) by DB9PR10MB5713.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:2ec::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Mon, 14 Dec
 2026 17:14:40 +0000
Received: from MAD0EPF000008C1.eurprd05.prod.outlook.com
 (2603:10a6:10:468:cafe::6f) by DUZPR01CA0035.outlook.office365.com
 (2603:10a6:10:468::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 17:14:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008C1.mail.protection.outlook.com (10.167.241.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:14:39 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 18:16:12 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 18:14:38 +0100
Message-ID: <b04cd695-3a30-4b6a-bf5b-2197bca54e1b@foss.st.com>
Date: Mon, 14 Dec 2026 18:14:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] configs: stm32mp21: enable RTC related flags
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Valentin Caron <valentin.caron@foss.st.com>
References: <20261201-upstream_rtc_update-v1-0-c1c5c9f0a646@foss.st.com>
 <20261201-upstream_rtc_update-v1-2-c1c5c9f0a646@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261201-upstream_rtc_update-v1-2-c1c5c9f0a646@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C1:EE_|DB9PR10MB5713:EE_
X-MS-Office365-Filtering-Correlation-Id: 002aaf3b-1802-43cf-f1f0-08df5a05bcde
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: pmKvzNlQt1d9gB5Tzke7rx+iqOa/w2+Z0BZj2HXeW/RxXZwBZPjga8GGeASWnDvsRUndhm5I4FDJRuGHPqqmJ++O38xp3CPT/L1icknoWRseGy7WqFBne3BbSblaWL0H2A2hM+03Wt/sNs2gc6oSKyVqvc4FnesU3W7AmcI4xE+6om0mp9g9noARjcV3clIsx1afu1503H5lWQDrdU19U59In1f11zwCexhiWkGC9UV2oNr6rubGtXx3PRptmXGmmDWUWPfNoYGGfwIGqxCHda9nwtTi3ph2GHzw47GjXicWFnM4cCKtYrvFhnJT4z+aYR3g7/69Twp+4klFmMTfX5fM7a0lHfLIGKcxcXev60vfXV4lw8N4AqIAAyNFsHT/qDeEELoHy9zvqLoPzvE2JnxVQL+Hxyp4F+twYceHrw4t84jl4zQdgAj2wqMbV6TxJSXNKIA8fU6S0TVjzYz/lC8mSt49P/ienm41+VEs7VwCeSk/Q+YHqn9CBAD9VB7oSZgdWI9V4Grpg8o3ntVcqECsLr8xTeH0YVz8/x3DmdlX48UglLMoY6I9g/Tg6Y2RwLPf2Og/J7P2QKY5VxxkHzNvPnPvUeqPTOPObwrGE6Yw7NQ3IaSv6/72/nm3nyWSIZPXctw7j03saeT08z9p01zYuht2/kyfOnZtE8eGnjtZV/5ldiHzv8ZqOzdsmwNRI3KtYHRu3i5V3HmooSGjgg==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VAvLcJCTDfx+BwzYfCSGYVoUUDJBo0vUqvQGvoALOeuEs0ykB2L8RSGm3wsInzuBaxChZXgeXRxd5GE05O7QpywfkXNDQo9gnAgl7PucD3CduOC2UFBCp2Qh56QORb1C0iYll9Z6o1w4P0EdlCap2qAiWNqq3Ta3gJ4SsnAvygSnY+nlJjBITVlAPRn9N27AgHeNpppEuKX8Z/j15pQTBoxkHdVDrIhjcfHVSY/kBfAdFrbzDFj4TntfSNaVe5A4qTGf5SxGDtrsAkimqRFYEUOoUUWlvWYSrN8RhRotvqAtFjppF5ApbQEqOsWOSXXafZT8DXYHKjV0mtn1Nep1i6vIWF+xXxkR7BHIUnyz6U14gNL5lb4i3k8tRQOdlGNTHaT5+IB56IRaA+BPiwH8sPu5zlbuMY+ob0ejqAhii00K+9ZEA0F8mWpK0SBrYK3c
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:14:39.8887 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 002aaf3b-1802-43cf-f1f0-08df5a05bcde
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008C1.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5713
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

On 12/1/26 14:57, Patrice Chotard wrote:
> Enable CONFIG_RTC_STM32 and CONFIG_DM_RTC flags in stm2mp21_defconfig
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  configs/stm32mp21_defconfig | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/configs/stm32mp21_defconfig b/configs/stm32mp21_defconfig
> index 22077e1291b..a93e2c1bb74 100644
> --- a/configs/stm32mp21_defconfig
> +++ b/configs/stm32mp21_defconfig
> @@ -32,6 +32,7 @@ CONFIG_CMD_GPIO=y
>  # CONFIG_CMD_LOADB is not set
>  CONFIG_CMD_MMC=y
>  CONFIG_CMD_CACHE=y
> +# CONFIG_CMD_DATE is not set
>  CONFIG_CMD_TIME=y
>  CONFIG_CMD_RNG=y
>  CONFIG_CMD_TIMER=y
> @@ -68,6 +69,8 @@ CONFIG_DM_REGULATOR_GPIO=y
>  CONFIG_RAM=y
>  # CONFIG_STM32MP1_DDR is not set
>  CONFIG_DM_RNG=y
> +CONFIG_DM_RTC=y
> +CONFIG_RTC_STM32=y
>  CONFIG_SERIAL_RX_BUFFER=y
>  CONFIG_SPI=y
>  CONFIG_DM_SPI=y
> 

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

