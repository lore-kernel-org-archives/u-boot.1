Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE4B606A68A
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sF69yX+p;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=CXIjvYW8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 642CC40E17;
	Thu, 17 Dec 2026 17:15:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4QI8rKrAsTRg; Thu, 17 Dec 2026 17:15:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B2E440C31
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797527707;
	b=omjcljr1Cio8IZgOAQknYYskhyblP1dmg/3Wvy3BUBPGwekxYxe/kgFj5zDG464IDU2t
	 cyvIag1cbsOMy/bWO2IW/f0/xI+vLmrhncWoEHnHqkVb/USBSa3lzG+h/eTfzAnF0qA/x
	 g25LKOdrDG/0U3SbW1B+r0wThL5Hf0YOukceR0CM8F5ut0bG0W0jGQ0pgxwn9436Dw2aG
	 W1kf6A8KwxypbKzxV8shBhDzJLcAEUYUw4YZW1MlbSCU2Y8IXkL8uO++QC63+e2xV9nWd
	 zu3EH/idM8KVkoyIQ9uBmSc8rReglCFwZGehOZR6QS3s8gUyYozRiUBKoAaGYQhjmLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797527707;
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
	bh=A5ZTwBzN9vW+66yY5fVCpwEyZv+pAqR+qNhsi3JQR3E=;
	b=V5qyuNFY2C+ngFzFmfUD2f0njmLLq3k/uvVw2zwRZnpqT2H1eUdPv932Vvg+LmpkptXP
	 CEla93K8CmM/k9G6uAeja8ulnEkvFooQzGiyvsTLupPF5cjNb2opKUU51aq22m2MyxKUD
	 nzFce5O/3x+hcc28oV5iQnTEs70b3BQn+fiUFZ5Mp8U96XWPJnZcdW/zUSn5BNjcmVYcE
	 /FWzlkNvzMpMM20NuYAbQtBScdtxgWWji5ySXdmW+/6138cyid0lZ3Xe1loFS2iQNXoYy
	 or5yNTzmJzfrVzzhojZ9SKf9S2GuwrrUFsnh6DETgov2jqluhDaQSaFieQsw/Zr2QGQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797527707;
	bh=A5ZTwBzN9vW+66yY5fVCpwEyZv+pAqR+qNhsi3JQR3E=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sF69yX+pk9hUP3rFRqS4euwc56+sXisY3wX0ETfq32yUFW6JsQxUiefnR7JnPCP64
	 yNG5qJB7F8FT3ifvIJCR6LJKYnIckdPNGxts5yQmB0qZv+rG/zCrI4FSanICLszy6w
	 WOyKBipxJiWZaieSAyOvY1Xxuq8lVXbSXAT8V2aNmzmQebwho5zcluVMDQ2lEDEor+
	 iH/Te6WCAmxXctqPYpFnDPmK3/0WJ8xGw4sU/w+t2SiohRY7ksu/yu8ikF4AEjykBO
	 D8OPviM4y2GLQyopMYi1nvXFJsINnL8fc4UjBPazNjMUlRY+4rw/oqj34Tqy4Ca5HO
	 AuZlG9iFKfaUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B2E440C31;
	Thu, 17 Dec 2026 17:15:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 174C91BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:15:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 14C5A8226A
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:15:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1lCauX-aAI_D for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:15:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0DD168225C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=CXIjvYW8
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0DD168225C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A5ZTwBzN9vW+66yY5fVCpwEyZv+pAqR+qNhsi3JQR3E=;
 b=CXIjvYW8F5Hz9AOwnfABILc2ULq7qA3O03WX9sh4VFZz9dTR5fUxH/9Pyzg6OrsQr1Yz5T8U7RfdGPSqLcrcyWckbSSdU3wVpwOVQZpBfsBnHSLypj/vNq3ANA4/JwSitq3NNz8Sp9BcYLmeFLoeFthmCuCytZZdCLcgDKMgO8Th8gVPlvMr6TN4OANkKYiu/FOUL8gD0OS69yQAHwLMiNLKurny861UKxwxjK2ISZKHU3H2B/WsgjKo/c12T5I2kmnF3szBkEpx9HY/zLAzTdCtQAoDqO0u8HPrcmzQVCPWw/coCUtvaVTCA4u+AJUb1a6+22H2ADvwVbKnmhWFlQ==
Received: from DUZPR01CA0215.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::9) by GVUPR10MB9728.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:362::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Thu, 17 Dec
 2026 17:14:58 +0000
Received: from MAD0EPF000008BB.eurprd04.prod.outlook.com
 (2603:10a6:10:4b4:cafe::4f) by DUZPR01CA0215.outlook.office365.com
 (2603:10a6:10:4b4::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 17:14:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008BB.mail.protection.outlook.com (10.167.241.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:14:58 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:16:28 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:14:52 +0100
Message-ID: <0ce9f808-b589-4b38-9d72-3312bf52a7ea@foss.st.com>
Date: Thu, 17 Dec 2026 18:14:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] misc: stm32: use reset driver name instead of default name
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261217-upstream_stm32_misc_update-v1-1-b86019625ffa@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261217-upstream_stm32_misc_update-v1-1-b86019625ffa@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008BB:EE_|GVUPR10MB9728:EE_
X-MS-Office365-Filtering-Correlation-Id: 26b5afbe-4814-49d2-7891-08df5c6146f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|11063799006|56012099006|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: AJw90NzYXa3ieso7jwx4sJ3FBbU6xsIfRP34Mx1QrppSTncPQ2wCP9/LsUQokLpf3Xz8qu93UIakadFEgksvy9Rk3hsw4WEZDNydhyp6ZppZbqTlwIp/vkx0MSk71TJtE4jNY/g59K4S453g9sCTaFbXrf7TOBlnKk+/jm1TkeBIzdXSRaHlZVO0qs04iUlXQ8ND6VGZ9VgeRQPa+vlV8IEYq67AxBoLi/ViVPaaLOBYXQG9yARoV8iYA9EXDslHrjdooBSi2/PWbPTGflJo1CPCoySBzzh41Vjrv0wMmQ2E/rsDJZE/OixdMqKuSBsFtSctZOR+bBxivy8DVrL5e1T0acjn3A2yG2/8o9vTuiOgt74FEWX/U4HjxX2aPp3fnOhoQrLznFObgVv0FcCls3p+wiZWSScIvhgQpLZD0pmOdQdmNZzxloyxReiVTX+TPW5Y3djyU6RXkUcEw3rNNow5c3K4ZzRRveWfhle4C7vvsjyu/sUIA8Bb1iq8isicRzNXqL7KF6OPHoXEpqOUR1FRn3zkaBNT1Lai3rflkkSPTjCh6haTsc71SWU0TCEj4RaMV2yFvi03oq35apWKTEWEdqJjteuk9GUxmN0o2O1rm46xl3myHqKOmu1Z+jFZt/2WVTtd7mM6sY1HEi7sPu0NBMsR1ZVTEqp0MqTSh4jHpocbp8gvNG59gLLNgFHFablH2IRyiM/wAaapL5TLBw==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hMTc6ln9zF7t1XT8fXNM31TyKrFumqvQI16ZDIVx1sGd7ejPe8jZwRICCsX+Pl9+KfbJfZ3+IkOC9zXJTBKqqtVG+WdU5lfnRotFNb9EQi73fKu/h45TJZe5uDcgz/NygrapxkYM/aOobkyApPrfRdcLNUVsJBhrp/+BIdQDxj9rWx61HrEDSuxDOgA2qP8sQvHFezJCf8Y/NRtI6P7CWELjlonpNhfWRQ+ll/KZs//yCznwJiGft5/z7fe+RKbrLHNnnnYYTJYcWu5nyhrbdrR3v7gzHVLbnvzmUebmdjVyiSzL5X34CWOpqmGuomGwS7VIkakJS0BLpY/ueCeuUM2wKnUTmBryoTk4bEsNiuVI+fL6A5bEU5bMAb7IXPJxcCh6foaED5gTLBcAo8R0Ubsg0TQbcvI6FR5nQlA6L+6vsQlIg0Qaf1dDUHOKlVhU
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:14:58.0851 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 26b5afbe-4814-49d2-7891-08df5c6146f4
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008BB.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVUPR10MB9728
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

On 12/17/26 18:07, Patrice Chotard wrote:
> In case of error, display the real reset driver's name instead of
> default string "stm32_rcc_reset".
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/misc/stm32_rcc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/misc/stm32_rcc.c b/drivers/misc/stm32_rcc.c
> index 15bf69f7d57..752f10e368a 100644
> --- a/drivers/misc/stm32_rcc.c
> +++ b/drivers/misc/stm32_rcc.c
> @@ -76,7 +76,7 @@ static int stm32_rcc_bind(struct udevice *dev)
>  
>  	drv = lists_driver_lookup_name(rcc_clk->drv_name_rst);
>  	if (!drv) {
> -		dev_err(dev, "Cannot find driver stm32_rcc_reset'\n");
> +		dev_err(dev, "Cannot find driver '%s'\n", rcc_clk->drv_name_rst);
>  		return -ENOENT;
>  	}
>  
> 
> ---
> base-commit: 712d0bbff4b2207016df51e061209bb59ebbf5e1
> change-id: 20261217-upstream_stm32_misc_update-995315459706
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>
> 

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick


