Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434E7606A33D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Um/ijPkJ;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jbyDnV34
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A221382179;
	Thu, 17 Dec 2026 17:21:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HcNbTKJr7V9K; Thu, 17 Dec 2026 17:21:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E80298215C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797528092;
	b=Zlehbp5OGhmr8UT+sU3obl55MNyH6MX3YdfAd6i+NVAj/0rF7ti3k0n/y2B7T0dXk9XZ
	 gvq8DZTSyWEoGSE+GmrGj6sujp8oYtYjSQxDZ4D5zugnFFvI2UkgbRDQW2DoxrteXLRdD
	 wL/9AEWyrSQoBtncC7VE4ceBTW77jTedl96ZwNGpw5b7VDaBOkjbxbBspqcbuKJMyR3H3
	 cfNo/RQ3lppgfVC0yUmKrebXgQwSMS+tjKRiTyVRg+lqaraZgvSx3z0+V1EaeIYru4/g+
	 9Z8VqOcEc18z4nH55BoRn8SWd3UxF12qWmyKrXsBKr37j9QI37htqaLWSo0wIxSjCIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797528092;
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
	bh=OM/YThS2C4y3PX44bgj2zfTTrA1kjgMT6/9uYh/OCkI=;
	b=HYp161Y6SzthbmZiU4NehjhY4rpSJxEsPj7D4B63CLaS2e/GoHCrW7hKjgmeLyKX9Pz2
	 RtnBbDaogPjykmKNNZ+q7sbZnjcO1Ofd4jb/6EDcMMxxhuHhr2OqgD5Sh62c4ObVX4meD
	 CEvCMWDW2JZXO45gw35lvsNCHjy6IcykmEmz2yx69YTaP8YPvX4QX865SywSMcAF61ZYu
	 roOPzNPWhV7y8tLyb2EzZwKIyDZtFOL+z5hnSjynQvuvhJBfEKxZCYSBS6iJvyJlrFqnE
	 M+eshsdGj5s7DYVCe3HtPyafpLVXURDHern3mTTKqfe1Onf9DytB1EmT3QZ5gvh8RLQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797528092;
	bh=OM/YThS2C4y3PX44bgj2zfTTrA1kjgMT6/9uYh/OCkI=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Um/ijPkJzyufX8HWiFg1U76Gz7YHH+lnBU4G6Cz1nfmYEQvsgIfBWrXIMGQ2j2D29
	 x8Hj7q52G8zgEPhP9Hq1kRZ+5zbiFsXlnaTXL5zUEURkcc9fuEFsfFnmA6XkAlz3SO
	 SfPEeKYKRdhBfk+L31GeYv8lGfsswKKKTmCNnNJ0uBAHkMUwxtbPZ26OiHpWF0zDok
	 GLYSlySGw+1kT4J16ATWo2UzqF2gnqxXKs+yVEH86INXO9F9neLGAZvSZv73rVpiOb
	 3cHElOibrRQm+Ek9mm4Ul8sMjSBlYeqBOuSNRfFEwPIxRshtyF15UiowKd4FF0HqRE
	 Wik8SsD+jlmwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E80298215C;
	Thu, 17 Dec 2026 17:21:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 37CA9105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:21:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1CC364015E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:21:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0bS2glmPmIzD for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:21:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 38DB0400B4
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=jbyDnV34
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 38DB0400B4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:21:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OM/YThS2C4y3PX44bgj2zfTTrA1kjgMT6/9uYh/OCkI=;
 b=jbyDnV34gebuKgap3xgVWjF2tZpPNsDmsSy/fAWlpG4qgK/0h6/AHY/vul3lc4gPgm4pGSWNxZ+zluELb1Z2y0SyOor6dYsUoySCpdmu/X2n1lVrfePErBfRQj4roECDKYfr8CrbK7TYHMQdupvHJSy3trko/jL8hIvqn56PiFkusOi1Kc6ExOAf9og/ybiKwGgEjrZvsuUdZBwpAQiGORpBiiIYv1zOzWJ0EBEiLTcpcpF1oL4QQ/TVM4HY/ZnwZpI0ai7RRcjSSWn67f+ngBsG65pOJBmddRzxQwkyZfYOAYFt8yQoguffZnFFf1CEcoXsHPo1Syj18251bIbGVQ==
Received: from AS4P191CA0002.EURP191.PROD.OUTLOOK.COM (2603:10a6:20b:5d5::6)
 by ZR6PR10MB952528.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:910:e8::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Thu, 17 Dec
 2026 17:21:25 +0000
Received: from AMS1EPF0000008E.eurprd05.prod.outlook.com
 (2603:10a6:20b:5d5:cafe::1a) by AS4P191CA0002.outlook.office365.com
 (2603:10a6:20b:5d5::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 17:21:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF0000008E.mail.protection.outlook.com (10.167.242.85) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:21:23 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:22:58 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:21:22 +0100
Message-ID: <464f25c8-9b4a-4c76-b218-3b12760948f5@foss.st.com>
Date: Thu, 17 Dec 2026 18:21:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] pwm: mtk-disp: Remove duty_ns against period_ns
 test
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
 <20261217-upstream_pwm_fix-v2-3-aae71f38a9cf@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261217-upstream_pwm_fix-v2-3-aae71f38a9cf@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF0000008E:EE_|ZR6PR10MB952528:EE_
X-MS-Office365-Filtering-Correlation-Id: 34809ca5-1138-431d-6cb7-08df5c622d0a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|82310400026|23010399003|36860700016|7416014|261026140227099003|56012099006|4143699003|11063799006|261009220027099003|261009223027099003|261009223327099003|261009221227099003|261009221727099003|18002099003|22082099003|261028144727099003|261022075727099003|261026121527099003|10067099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: ld3kJ6NEUpmaTF/qEWVdojFuzSqMNXeFagAo1yCa2wNypEXkmI47gz6Q/0qeGDofEuonoBKvxDw6JPcSHoYAOOnwXF9aKfLxZVteHXRQuNb5RDhzhcT5uV0+GtpkqcNoFWUoO0khs6rgjqnIUUoEY7w4mJbxCekbZ2cUnGjkyiz5gZUmRFGf2hVp+0nySicICGUaW9jTXCnlt5Q2/YjPp1d4/pqLBCtZa1i42IkNWQ2uq/0C2shuSdBPieI/WtiCkBWHOysR/02qMtGwRVQfYvEnyRCi0MCdcQTdzP8HjPBbbJ6EPQvVXnbLUCGwU2onFSidtvc9PhiNxehZabMesm07R0hL5reW7+kgeujnYVwYBUDxvVh5Ib/SMziDq1V3ROrNMULKASO4f9qU632t/GWTo61UCVmRewld0lHx4klo73gIkZk2U4WCwQu4bCp8TrZCfRPVINIk+b9sLlhBS6tpjq3DZGVsZQuN96hzDyERb2IxS6i5vh1OHKDGu4YOcqjrvLTLY1A6h6IfgKkcijRoGFBMkE9xt6EsQltccu+OryS9euOAIFQ4p8TUnMhn1F1Z1h+cvn2xy2J1CDn5kJVtS/4FvHjIIRypRnJye8aHsCkhG6QxchvEv2Ra/RchbK1G5g5Wfqegii8Lef6X+Fz9twQYTIbEp4qiua7rTT0wG+Xt0F9AnbGAMXeUPjTdIZYM9Ig5Ge9enoa4vKEPNQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(7416014)(261026140227099003)(56012099006)(4143699003)(11063799006)(261009220027099003)(261009223027099003)(261009223327099003)(261009221227099003)(261009221727099003)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261026121527099003)(10067099003)(261022105027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: y0vMmzDEfqScvkqi3oP2isBKgd7FPPHtDCAHjMoT5eUxBQt6BCXlSH6mnGJcb8/xPlSgPblVmdao5XGhuEtJ7oop6+NgxzHwPkZE+QDYn7ffJLrtl+L8pDz7IriJyaOYEEzeNjkjnuIMHKMo1SCwfHHGOXgiC9Pgw4zubtrCANXrSsXecli3YhKp/uBYgu2+H/4/hRNb7iyuvxhcM3SJ8jg8dingXSpiiHMAGUei2lSxspajumBrkeh80xJyj4RQpoUd/Fo5Cw1AORwAuOqwlLfHv7fRWzi1S9aNrmvo+1VhUShabWddhjI3h8dcqguUcgQLj0LgChpjIWwBnX2zMJ49DZ2SfnmLftcfxiNEvsCk+LrroCFHsrn/TQnwTMO+cYsQKujUWyOr2bT2heEeil4CgKURvgxvetv7czhB3yxKMdWvWi1FjqfRbz5cMA7J
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:21:23.9715 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34809ca5-1138-431d-6cb7-08df5c622d0a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF0000008E.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR10MB952528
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

On 12/17/26 15:39, Patrice Chotard wrote:
> Remove test which forbid duty_ns strictly superior to period_ns
> in mtk_disp_pwm_set_config() as this test is now done in pwm_set_config().
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/pwm/pwm-mtk-disp.c | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/drivers/pwm/pwm-mtk-disp.c b/drivers/pwm/pwm-mtk-disp.c
> index aeaae006a45..e52ff796c48 100644
> --- a/drivers/pwm/pwm-mtk-disp.c
> +++ b/drivers/pwm/pwm-mtk-disp.c
> @@ -58,9 +58,6 @@ static int mtk_disp_pwm_set_config(struct udevice *dev, uint channel,
>  	if (channel)
>  		return -EINVAL;
>  
> -	if (duty_ns > period_ns)
> -		return -EINVAL;
> -
>  	rate = clk_get_rate(&priv->clk_main);
>  	if (IS_ERR_VALUE(rate) || !rate)
>  		return -EINVAL;
> 


Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick


