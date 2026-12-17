Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75837606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 15:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wRr6M2Rv;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dATopVkZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 45DE041137;
	Thu, 17 Dec 2026 15:46:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NWuUHKQIFZZL; Thu, 17 Dec 2026 15:46:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4A58141008
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797522397;
	b=CID85CP9AAgzFHnIAEI9csM8Y4qWwi2BneTOil5NYyBZM8ITfF6F0RZ5UcS6wOa9crnX
	 +icbPM8is5qDPobvHEnRTrkqhn+SB2iR/PaVC25sbm5r6BIjlB7AnuGkwBBFAKjToiLIu
	 h1fwW2ayhIkSuKnvUV4C/bKx/QIamSGgEmbLpXkXV/0jRLfMIG8BQVXKx9kTNVGnPjWaX
	 SIqu4ETopB5Sl9al5dwUxQygyHJxkLQ1JJHRTU01koWdbSCbyF9kgNw6pPl1+dR0HSImZ
	 uTPwy6okI6uz9oQIYyAbzzUJnpRxbNP+MhbCRioepaKJVGGEbw+Cve+9EvyJ/S7299w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797522397;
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
	bh=bm2qnoX7IkvJaY9HMHG1WBq4qunAcdpNbmpnELS2R/w=;
	b=Ijfj6GogVR9OaMmkPXzwPLs0E/6wohQ/JxdA0nI8HCVn66R0YK24pCw+6XDegUFXhZQs
	 YJT7LNI1xmFJow3gKmFkqBYkXORGfro69YL01AGSAb8tk554JEeKDImKJ/6fxpGqU46aD
	 IldjzRfHigtbv6EsTbUdfushE++PxbP7+MJv/KDrC0HSaIYIxdd1OBz2urXcHOEraYB/A
	 NFJbd5W+X1IlU7M3ME86XUO3CclvhGY13rsmcblwqpiCVMmboXP3Je0sDjlpceV4owy3/
	 eFlvp1GclvLxliTzYfgMj1o3a8QcSALdq2AGNZU6rrWyYaK3gMt+wJzAGlWBTXbxHpg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797522397;
	bh=bm2qnoX7IkvJaY9HMHG1WBq4qunAcdpNbmpnELS2R/w=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wRr6M2RvlSM7NH4/y8nzMLUzgOycSfpceaZ1ATj6FssSbkK7cPG0zR4dryuV/0MYh
	 RafkPMTbx4TR+wglWjV138J6snYGF3LyPsjR1w10qJYuehyWEukzG2rcX6Rpm5DN4u
	 Ov9u0tHSs0QSNlEY3s30XWHupEXMLvbSQFsYwmUy+8U59zrjiUo+ALCSnP5ynGHjyU
	 70GcyfyTIo/qXHEPqLba8t8Aohyfzcw+GgDFhHsWZYVJ1rLMEVZp5hiExmdzIq4Tzd
	 v0RnShL5tXGOc6ItfjXpcrxtDjHwBceklAChySajh3vw8KtzuVuijRwfx5TyigZPbU
	 20LdKuBAF5/8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4A58141008;
	Thu, 17 Dec 2026 15:46:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A1FD105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:46:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1BEEB812B9
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:46:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C4X9l9IYb1gO for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 15:46:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8F6018089E
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=dATopVkZ
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8F6018089E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bm2qnoX7IkvJaY9HMHG1WBq4qunAcdpNbmpnELS2R/w=;
 b=dATopVkZB5KKuYStcHBIIQmGYySuShhWkMwT+mIA7VSbMUdu6HRjuIO87mIzCjJMMhY/i9fLTdPG5dOxUYcfrU+2KmQlfRxAACnzv/tQsuO03T4phf6aLMGTkfKH9MvACMuLc862+w1wzrfNGUOsrNNOU3/6w2Y/pa4NUn54QrXMPN0RB7TcqFZbyRBRnzJkaFBfaa2KjPoMBbQc1QvlsUOeD35SPHNe1FwuykRyGfjqlbosnnFjqashdFFgyUa4ZDk1R9cug3VFOISx6b/6hfqI08N/oH1d4SIicJTG4pLAA18F2wjiFexa1vCIRVuofHfMU/TOH+DFs69ifwBSqQ==
Received: from FR4P281CA0200.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:e5::9) by
 PAVPR10MB6912.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:32f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 17 Dec
 2026 15:46:24 +0000
Received: from MI3PEPF00008550.eurprd05.prod.outlook.com
 (2603:10a6:d10:e5:cafe::a1) by FR4P281CA0200.outlook.office365.com
 (2603:10a6:d10:e5::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 15:46:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008550.mail.protection.outlook.com (10.167.240.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 15:46:23 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 16:47:45 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 16:46:10 +0100
Message-ID: <ce4a6c70-4f11-4398-a94c-bbd116350453@foss.st.com>
Date: Thu, 17 Dec 2026 16:46:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dm: pwm: Check if duty_ns is lower than period_ns
To: <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Cheick Traore <cheick.traore@foss.st.com>
References: <20261217-upstream_pwm_fix-v1-1-4e414107845b@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261217-upstream_pwm_fix-v1-1-4e414107845b@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008550:EE_|PAVPR10MB6912:EE_
X-MS-Office365-Filtering-Correlation-Id: a05fbc81-6b27-4658-ad3c-08df5c54e70f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 84hJTkPaekzhpDGlCMbCnpUU6VMh2UNZwZ31opbLI/4FvsNrOzpHqv9lpEh67OOM1kaSC5m89bv2i9Cagijp83HEL3mxzIgDNbvyuXcMR6zwBTDsZsbU3I/1aoVAgDU/x6gyZjZn5SWc8giATy12FINgym1wLQyjaUuAdCa8S59xkPJKU5T1jvSKHZNbYDF/tC/I8SoZZw2ib/Ej3iu76c7Ddw/yfu91XciEw//Hs3X4t6kCgbBodg2ol7t1pYxuWepjGZZAdJaVPS6wVee2xQsD1uxhZ8Phrf5knSdgCy73AWSgZDYtNrsRofifkzdwl3/whCAv9aj2u6x+LY4tCKDX75eoqVFw4oukG4iUnjZ1QKYwl93eD5ZWb+zkwFxuy2xIyeFwQrK8/40SsOir/39HiVc+niBxAUcE3zKSjfGdhpnUMTQsmHEtEVm0AU3NEmBXokKx+sRLnviNx5H+OWgCO/4Y2XSlCj/YUeThByb9IF3vaZj30TA8mEYTXMumq3So4QXbypCvc7lUFJrl0sPJ3tUzTlP8wXWDCeRuzLlf/Tthx59zHPI8G2tw4KqT+toofynq88IOG8QdbgxGBFdD7G8QF4Sn4d6CTmMfk81G6OsB0TS317QWMLEBJ3pRUdrPieRvynE/NBmr5JVgDA==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cDOQZo39UoUWIGQnDxnjbEbNVc6AQ21Jx98bzQ/jSeklei1yLt/8dIqon2u/i4/bo238SfFH4t/CnxpC9mqeUVE6brCpf1Q4lOxYz5QHsa2OeQotv545Yi4w6LlMUzJVNcVyhXao+JKKeDz6lgpSbtEN45IzQOans5ncxjphiVULqT17AK4RdhvKxhSoOmo/XxidLQAHH4AD7iGk1YN7mN2fopQcRfJ+TmQPrLzITFenskktDbTkNDBapQ8YjVkoTuWHJFzKqkWZJxsStQ/VszmNR2n7aDmn1dU3sDDNJaxCvHJboKgjUBHRvyvaKnQo8sQe12uE/uHbwBc0ztgFZp8YIcG49YolhtRfK0uQJf8q5ZNg5QYmF+HaJJBRYM1z+V0q4wRZja1CG0aqk1RyG95MuxqWhoWlYo3qq7FFzgHuXetdhOl+r5zWNO4jdI/k
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:46:23.3020 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a05fbc81-6b27-4658-ad3c-08df5c54e70f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008550.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB6912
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



On 12/17/26 11:08, Patrice Chotard wrote:
> From: Cheick Traore <cheick.traore@foss.st.com>
> 
> It was possible to provide a duty_ns greater than period_ns to
> "pwm config" command. The framework must check the values before
> providing them to drivers.
> 
> Signed-off-by: Cheick Traore <cheick.traore@foss.st.com>
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/pwm/pwm-uclass.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/pwm/pwm-uclass.c b/drivers/pwm/pwm-uclass.c
> index 6543db1d623..b4491f7dcd4 100644
> --- a/drivers/pwm/pwm-uclass.c
> +++ b/drivers/pwm/pwm-uclass.c
> @@ -27,6 +27,9 @@ int pwm_set_config(struct udevice *dev, uint channel, uint period_ns,
>  	if (!ops->set_config)
>  		return -ENOSYS;
>  
> +	if (duty_ns > period_ns)
> +		return -EINVAL;
> +
>  	return ops->set_config(dev, channel, period_ns, duty_ns);
>  }
>  
> 
> ---
> base-commit: 712d0bbff4b2207016df51e061209bb59ebbf5e1
> change-id: 20261217-upstream_pwm_fix-ab9a9a152416
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>

This patch is superseeded by this series "pwm: Move duty_ns against period_ns test to uclass" [1]

[1] https://patchwork.ozlabs.org/project/uboot/list/?series=541013

Patrice
