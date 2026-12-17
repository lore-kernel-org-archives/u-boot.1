Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD65606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fhV5IuZp;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Cvz+4oL9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6262E821BB;
	Thu, 17 Dec 2026 17:18:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x4WVRvQtwiOZ; Thu, 17 Dec 2026 17:18:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B547482154
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797527913;
	b=DWIzxCaS8HYRn2t6Ud/uc0BhpivQTNYwbmEhE5Yhk00C6/D1qpH8iaDCZNokuEwjVOB+
	 C23OEMo8wyIDfHcSakQg/JaXNSadgLM12DjZ5US+Nu8gKc+w8rCC+RNngXkgh+JN/tDYd
	 WcDwScIMzKqzcRrcC9HCEcuy29zenY36v3ZARp+u9sdilviTDzm+tmLTtqnMJWr+syn7a
	 YAGefj1qLlV+tTutg7xS/MhJGgNzcf6lrmzsmB2AGXpdQOtzLJJJXMh6CVYPZNz95IZxn
	 szAfsgxGiQpsUe8y60D995BsXSnJUSn5q7vk2hBSqv5H6wSCiovCbs8iaB/o3qM9VUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797527913;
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
	bh=nvuTcpxcBxOlP+qgb6+NOAvi/AWJNIywVea69PyBbUo=;
	b=tNMl2XxJ0UCgG/n4OIc/sgG/NffoFjAYgOq4NyzkwjyKmy+ZVSYM058Ttt/nSiKpxKvx
	 ppZH05UvlUyTwCr8HOTaMrlVMSSkNiR27i5S67mDVHmdIuTGBXOjdfFWVRSfil/I3IFqH
	 7SijCpwS118sL2WPyoZ90kI3UCx3BWZD8+Hmac2PXFFru6SePpQv0Aftwsij8d3zxF7sK
	 hubDKHAQw8bLCiegJiedr4EOrbzmZPrNIgh7CQfhtI1RuQDpFIzDDNz2rHUQTEmCmhrVD
	 9vyeQ2t2PvqPy+ZJgVbULhvN+uYHjUXyE8fQ0R3iRqGqgH7ddtYL4mH+e2BGoPL/D9A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797527913;
	bh=nvuTcpxcBxOlP+qgb6+NOAvi/AWJNIywVea69PyBbUo=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fhV5IuZpkfrsu9FNwWNfoBmDtt9EcNOlZoqPOSl2Cg7dCfseYpPtzW3zby2SMUXPR
	 EAIBhACXHfRQRYx4wYLwdyIn8J7EfZPMRP6wip9JPCy3HOgk/q3PQ7wEvd5izfpiUv
	 2vdynTiFbvLKuMFLQECbwKvm2m16YSetsWCyWGF1+nKbKIfwY41Kb6rhCK5XEYFRVC
	 U+AGpe+hl7g3YeMvyEFpeWh6dPfPRLEyBhqbzbGL9+q3ostRvSLWt9NHlH5MO02iRU
	 bIhAuXR+TOhYoxBfSs0KpfCZjIOAqFjN1xa+Ou2qK7E52niD5v3HhIcK6sz6s0ByJN
	 NtAtpR22c2j8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B547482154;
	Thu, 17 Dec 2026 17:18:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D41AF105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:18:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BA61E40BA7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:18:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rb5YvTOWpARk for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:18:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0E5D340BEE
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
 header.s=selector2 header.b=Cvz+4oL9
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0E5D340BEE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nvuTcpxcBxOlP+qgb6+NOAvi/AWJNIywVea69PyBbUo=;
 b=Cvz+4oL9iE1L0anjyzj8+4OdBrnhsBqw3HitDFXdIg/zHHkUZ7KAYAgQ/NbjoqOW1OPeeQfUzhbyoUVtQXsoL76p96F6IGAxG7rod7xIA+5a5f2LNWaaPV38IIBZGcxDZlL9SgrSv+hlmgqmOL9J3oLozyPHSDhFfgaSc30sF7Ld+HLz4oj9hx+bTPWmdluCYIocLkblvzGC+WlPS1MunXTQNR32HgK+EDVtJnJAk1tK+Y71No/+ggnIi/ky42zcWlXLuyUZkMYUV9WOap05yJrqhCXLgtbt8IBfVZkFmZi9EYV8dCT0vLcL/e/NZPEXY2KhT1qmsDUyn+9oFDrvCQ==
Received: from DUZPR01CA0052.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:469::8) by PAWPR10MB7896.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:369::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 17:18:26 +0000
Received: from DU2PEPF00028D13.eurprd03.prod.outlook.com
 (2603:10a6:10:469:cafe::27) by DUZPR01CA0052.outlook.office365.com
 (2603:10a6:10:469::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 17:18:26 +0000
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
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:18:25 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:19:49 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:18:24 +0100
Message-ID: <dbc335ed-23df-453f-9a1a-da79246ff94a@foss.st.com>
Date: Thu, 17 Dec 2026 18:18:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] pwm: stm32: Remove duty_ns against period_ns test
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <u-boot@lists.u-boot-project.org>,
 <uboot-stm32@st-md-mailman.stormreply.com>, GSS_MTK_Uboot_upstream
 <GSS_MTK_Uboot_upstream@mediatek.com>
CC: Tom Rini <trini@konsulko.com>, Cheick Traore <cheick.traore@foss.st.com>, 
 Thomas Perrot <thomas.perrot@bootlin.com>, Ryder Lee
 <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, Chunfeng Yun
 <chunfeng.yun@mediatek.com>, Igor Belwon
 <igor.belwon@mentallysanemainliners.org>, David Lechner
 <dlechner@baylibre.com>, Julien Stephan <jstephan@baylibre.com>
References: <20261217-upstream_pwm_fix-v2-0-aae71f38a9cf@foss.st.com>
 <20261217-upstream_pwm_fix-v2-2-aae71f38a9cf@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261217-upstream_pwm_fix-v2-2-aae71f38a9cf@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D13:EE_|PAWPR10MB7896:EE_
X-MS-Office365-Filtering-Correlation-Id: 202fc40f-c377-4170-266f-08df5c61c2be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|7416014|376014|82310400026|1800799024|22082099003|18002099003|261021123027099003|10067099003|261026121527099003|261022075727099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: FuR2/D2Da2xah9UtVuCaBdZNn14zVMJrVUfE17v6HtxHDHeaqsP9yL8M5Qdl37iciyQ9jFCBY6OVnLnxlbXRQAbfHu14lPA8Mdbxu6aNYJ4Qi2d/wECfETMOKCvA7YOvlMsx/z4sVT4AzVuWqZFMoXrrYVH6u9fK/1N33YN6GM8VriicwrPERjzpeCMzpM9KWA7IDYEqjyuXnfUeF9DO4Vp6hVLpoW/Pat9Oa/+y9riJW+4KOKs4wEOzMyEwFjVFqbmHhPgfP5g2HF6kIOpizI9DlKnogPE3f5Bis1aCf5pgJIQ9eISz3XavloOrhX0oZ/zj+Sxozja8z54T9t0JbyfB9QcjoVYi+PjzaNROgHqYN5IBVU4nNYXN5Ut7ryQk0iJ8SEQPgSgqQbT9HeDCKJpdQz0vcONRsV6uHI8S9TayBe6F+DHrjyGIuI2Wm0kQrpQxOKns53JKbgzDFxeJndh131eHPmMCyE4KkmN6SUm2sdOITEogTuKg6q6e6JJHBIY9JTWLHDgvz57FP70qdqvXDa89HPcT4ixYVRWVejhjswVGZwiFZLlZj0OhioY/7eNemBmzMMBFSBO2yGGEzGVRHxw+kIeBsFbXLOu0y35L0VrYWRUe5eCkbaGGFvArhU0EnhKQCHIyrW/652PPqeWbkkeHqx6xAmqiQLXDg48qSEg2Nx+qA3q8IsE9D0bacs5YSGgpZwBZZ94UIEUnwA==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(7416014)(376014)(82310400026)(1800799024)(22082099003)(18002099003)(261021123027099003)(10067099003)(261026121527099003)(261022075727099003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4zGHjyfB+ueX+jpVXRNfpfAyv7/CqFnumHg7xI82QSlYYgCe/MU6daurkX9tFeCYFQawHZfh2DsccoTfAXwwuPBNKFDQ4ymFngbvSiqdL+RUoT3/60JSYR/jcchFTwxSeoZsR0lihFBQyFeVOKKHI0JdWrng/x2PEGmyruADH+JlXZu6lniRxZ7exJuT2yu63jAjUKH0jRsbBhuRH0ohb5eboqrHWljjuYdI1BQiuzZ2zDkKQBbhcNW08vYqQW67L1CK/2N3KGQjHeb+JX1s4Bc7ml5c0qlwZiVl5pZx280qaXqLtfO9mg+r69Pkqdjldl/sLqWdakxNCU1f5488j75yHIgtWzhZj7Cj2/ECiVJbH6YoXJiaG/wwFjYRJWO7WxLkLV2eRGMBrdak/+zWMUurLVjAz52ORMK47xA9CFaLlf5CHsBuLJN6eVD2pmHv
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:18:25.7549 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 202fc40f-c377-4170-266f-08df5c61c2be
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D13.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB7896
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

On 12/17/26 15:39, Patrice Chotard wrote:
> Remove test which forbid duty_ns strictly superior to period_ns
> in stm32_pwm_set_config() as this test is now done in pwm_set_config().
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/pwm/pwm-stm32.c | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/drivers/pwm/pwm-stm32.c b/drivers/pwm/pwm-stm32.c
> index 212389088f7..57c73358eb8 100644
> --- a/drivers/pwm/pwm-stm32.c
> +++ b/drivers/pwm/pwm-stm32.c
> @@ -38,9 +38,6 @@ static int stm32_pwm_set_config(struct udevice *dev, uint channel,
>  	unsigned int prescaler = 0;
>  	u32 ccmr, mask, shift;
>  
> -	if (duty_ns > period_ns)
> -		return -EINVAL;
> -
>  	/*
>  	 * Period and prescaler values depends on clock rate
>  	 * First we need to find the minimal value for prescaler such that
> 


Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick


