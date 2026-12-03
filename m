Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B92606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 09:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HZ/O5K0R;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=btuVyLhM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B2BCE60898;
	Thu,  3 Dec 2026 09:01:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yAbPMLtqHlBw; Thu,  3 Dec 2026 09:01:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 081E86124D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796288482;
	b=WncBgIERneaNznh0vIAdRJ1v7DVmWPYo8CPiSbowwuF2xWjGY3RhiF/RJoBMI40jy6gG
	 36WBVGiPyj7SPdKJlpsw76qD4bUXagMyNFz2tbB5e2ZBSRD2KbdU/GuI62rbHbDo/ErRY
	 PQg+46HPC0UpdzBfeTl2xEHZJ1ClOwCRCQFzpoYpJ8dA+ltBqaBYLIKonHkeWX7RupeBi
	 AvVO4O+0rNtYa4JWYSUCQSrbWL0Z9BX28Myo2eaEmuyyo00JrxuYnfzf7Y2OgrnsaJr+n
	 8frg2svCHszXgul09G1+sATbUIB2zAk9AMz+GXKIuBB1YW4D/RUFoGrJxVxgC473Ecw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796288482;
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
	bh=svYUBGFXxxcxkkIeEaDdSeMwnLT+xkOcoOGvIliJLuU=;
	b=s+OMTYAkdQVxbLv4aciP+ewF/16rZxYM6PlvhGy73QkkVirUyjBcsurcxRebx6k65J3e
	 vN13N259WzQQc7UOXUJyTkzqDBMZ+iXyQFPK4iW/ICRlzGmXFy7eXicJbYl249Z9HvAwS
	 L8L0PoYZa9vgNXmoHIvcGIPs4nJ8NAEXPxuipZrgqFohFMkhpyxcIVnf2T2RyfvMxEarz
	 jOQ4WRx8HKKZGYC++sGYzKA+2DVMaroXzIYOriKzlZyOoqzjWDHFM2//JS5vY4+DsO9zE
	 TFUQgarTBKZTHfF/EjmNi0RgoaKMIATZ56bet09+Wn7lf6Yqx9aU7Cematk9+qiBhzg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=btuVyLhM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796288482;
	bh=svYUBGFXxxcxkkIeEaDdSeMwnLT+xkOcoOGvIliJLuU=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HZ/O5K0R20AwlFCTQSxihkk8qw3gKw05XulI0lTln6DTkXbu8BgmBK80VGJcHL9lc
	 hL9wuKicKm8RsycCwVw4SYXqTj4y5+fCuim4LXI8bNGyLSetCFWqZNKgjTfHiHXn1H
	 zcyWLlvH2Dho8XqadkjuRghZ+p5fteyydV/3Hro9hISNp1xxNyjHYPkb3CkRFUw1ru
	 wrku55otrhAq1Y693e9N4TuAILdZeJH/QEhj2e/fMc/yHJdHqmp7FT67RRkXGSwezL
	 LZJiV41fCo9DooOlL6dwR1tUEi5RosBH6ORyDd3iCN2i9mJFCqJhLCrYYb0HgAzSjC
	 uDKPhzZicZdEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 081E86124D;
	Thu,  3 Dec 2026 09:01:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 706F12C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:01:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 629536124D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:01:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rgKSXSWMgwJJ for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 09:01:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CF45460898
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=btuVyLhM
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CF45460898
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=svYUBGFXxxcxkkIeEaDdSeMwnLT+xkOcoOGvIliJLuU=;
 b=btuVyLhMTeDfuFFX1JRmFHl8+90jTizWYNJ7+lBUm3Tia1phOY2BnAtXhqc+EwzE0fTvaEkUImR/NM5X50Wt763bGJg59ge+79S+I67IH3ZSfkRXi8t9JfuvDz443UumO7nXzXjZdiPG9qBrA2uNKhgW5zli5UBXvwnjwUNMpRM7Hdx8ZuPWmT9CzKJrYLMfHBAn/RosTUeJ7gZ57HvnLYUsCY9v2lZgcUK2dEKQJSzqmNZEteA11JoKx+WzVpAryAblCBluQ8c23pjSnbYM90ks8H8c5QlGG6bO6jT6vH/TMs9flFkHHT1sS9ovB+j/xO3ufPqn17E/SJYpd6BjXA==
Received: from DUZPR01CA0063.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c2::13) by PR3PR10MB3756.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:4a::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 09:01:13 +0000
Received: from DB1PEPF000509E2.eurprd03.prod.outlook.com
 (2603:10a6:10:3c2:cafe::68) by DUZPR01CA0063.outlook.office365.com
 (2603:10a6:10:3c2::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 09:01:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF000509E2.mail.protection.outlook.com (10.167.242.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 09:01:13 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 10:02:18 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 10:01:11 +0100
Message-ID: <6d075fce-c8eb-4c66-ac20-2126d3100659@foss.st.com>
Date: Thu, 3 Dec 2026 10:01:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] configs: stm32mp25: enable the LVDS panel of the
 STM32MP257F-EV1
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>
CC: <linux-amarula@amarulasolutions.com>, Yannick Fertre
 <yannick.fertre@foss.st.com>, <michael@amarulasolutions.com>, Tom Rini
 <trini@konsulko.com>, <u-boot@lists.u-boot-project.org>,
 <uboot-stm32@st-md-mailman.stormreply.com>
References: <20261127161542.1907090-1-dario.binacchi@amarulasolutions.com>
 <20261127161542.1907090-2-dario.binacchi@amarulasolutions.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261127161542.1907090-2-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E2:EE_|PR3PR10MB3756:EE_
X-MS-Office365-Filtering-Correlation-Id: 57482c2d-980e-43fd-bf5a-08df511bfb5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: f+oeZFMlf3fv6wQAAkK/KbQdNYQ8mdg14iX8gl+lVjBoqzx2pMAgzmEf6tU7ymUMZVhsSqT9kqBHiMR+Ag7GZxTszRgOIj6iN0/PjeiC8J8z6F9bYOabJ/fIOQClI6fRjMlA+HqgtSetgqd8d1dKoHex5MRPz/HpyACJNs7Lleb4z5wdQ6L3kAfxJPXJnbODn799K+fkIrX8wxw+uwIxUeKpKVZz5+wztxCfwm8ye3IKuOytCX5euIWOG9Ev67je89Y/mm5BzTY8YPw3Akj9pbHVuGWSYKYugFyGVhsaa8T+E2YYAGpKDkoa1b6fwrlAhmaz+qAKyJVa15SLBsG8XJ2Xqys1vfluHpdppD+n/XRelowaQuMhKA7YBP2GkpJtPW867mCyQWGc2gG+lpSIqDIkBw5B0VYN3zfPAN0JW0E0DvNTKNrk7aKdB3wk0W7Zh6DF7+21GElBkeY0ZYn/PybkDRfJCBX5ArBVHS6g8NUysM1mJRzZfTsc+RDRxhytUD9PbjvwPIFvAdSVKu8pKAPNxSozrm59xGNlGEq41i05OEgOlolipqZycAb13CN1iNQxjpD1KwzD/HYgoWCa3Z1WkEkoqOSIAU7NNwqsEli2xzfoeALPDuAO7+pFLcMXjP9sllCCicj8QSCBkfWtl/uuak7xxw34eryac4TjidP9wt9xEKDGn3lRK+8onAUSt2xIMmKnCDW+Lk/p1lUQtA==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5sIe8P3J8BbDt7J59tQqZXjoT0Hsb81yP5XD0DNPGFk3+zpUw9z9i90TLcQrg2Ob0e0QOnyIki6UpxTrLnSYecXFpMTTwQd25ToY2aETcxOlgC+g9l3/dZnva9sQ4WdyN9f7lC9ECwLHasTvRAcmOprdjidUYrelU1f3CfcHZG5xVx/Ze/KsMKiaWEowXfjHmAVgBPoSGKqQExbhiEGKk1wKMk6eej8ggyMoS9M7pHkP0YGJXXJf/kwGFj/0WuBRf4beLSlbN298xY81n4FkhVd46teAiHVIXQZe2y3xPaKCRud0idCFNSv5NxF6Zlby8UZ7Ozcl5T2aPJMYIlEY0vm7DqEZPd/06gVdZUumgC68LCvExgl+rudAVoRFl+zA2po8Y/LZkKnkxZ7rBeRk2zlykifpzY35vIHARkZrzcTjnF4X7nk0vDkEVwHE2YFR
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:01:13.1753 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 57482c2d-980e-43fd-bf5a-08df511bfb5b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E2.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR10MB3756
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
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/26 17:15, Dario Binacchi wrote:
> The LVDS panel of the STM32MP257F-EV1 has a GPIO backlight. Without its
> driver the panel fails to probe, and so does the LVDS bridge:
> 
>   stm32-display-lvds lvds@48060000: panel device error -19
> 
> Enable it, and raise the maximum framebuffer resolution to 1920x1080,
> the one supported by the display controller, from the default 640x480.
> 
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> 
> ---
> 
> Changes in v3:
> - Set the maximum framebuffer resolution to 1920x1080
> 
>  configs/stm32mp25_defconfig | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/configs/stm32mp25_defconfig b/configs/stm32mp25_defconfig
> index e55ca2e3f0f5..21fd2023053e 100644
> --- a/configs/stm32mp25_defconfig
> +++ b/configs/stm32mp25_defconfig
> @@ -95,8 +95,11 @@ CONFIG_DM_SPI=y
>  CONFIG_STM32_OSPI=y
>  # CONFIG_OPTEE_TA_AVB is not set
>  CONFIG_VIDEO=y
> +CONFIG_BACKLIGHT_GPIO=y
>  CONFIG_VIDEO_STM32=y
>  CONFIG_VIDEO_STM32_LVDS=y
> +CONFIG_VIDEO_STM32_MAX_XRES=1920
> +CONFIG_VIDEO_STM32_MAX_YRES=1080
>  CONFIG_WDT=y
>  CONFIG_WDT_STM32MP=y
>  CONFIG_WDT_ARM_SMC=y

Hi Dario

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
Patrice
