Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C80606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wApaMJep;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=MpC+Uap1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE03240629;
	Tue, 15 Dec 2026 09:06:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y3kg_CdGqAbU; Tue, 15 Dec 2026 09:06:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1D920405F6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797325590;
	b=SMvTdMRTpXRcAhRBXeTIjoGgCh5PCAWJk/Mo0uyVaVUMFfS9pdphSK+IL1er23twlnxM
	 0YJlNdFrZ/mk7v3wNYfs58Y5F+0b/vDqWxh/+rkJ1OhCIUWM/HmtzttcoojNOnS8RcC2R
	 xcAffzaF0BRvVIZz1aCRBeIY/Znkokihj5zJ3D2qhDXm5GOFwsPMiPZRCVJSgVixEfrap
	 xa9i3olR9PQ7doQXBtHtFCq+Kd4SUK6MsUYcnOd/UmwvEl1yf51pCf8JA/nHlaWHomaA9
	 rq80IawGv/bIrTUUbIawxLnn/LaIuSbNf38FzFqYNjLttZ9d5RQm3sfAl0BdD+znZdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797325590;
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
	bh=YJ9U8DXjByr5UuRh/fxiOoI+boQWt6WAcOx8y+pCLRI=;
	b=bXa00vbQFwzapbY9c4bJK168rd8VhH8jtffoiBhwwscD+knnCIAsu5TDIhKxQTgUBj/0
	 bYJ06cT1sLgdWhUJYbByDDwzWGvN5k8Ynt1yGh4V7cs6LSKlIDfrsafkjaLDNC8prZUFm
	 0mMcblDI269qMlnSroR/d+MA2WUgD5+7WALv3nmBi5ZKwXoz5fW9xrfWvcoo0rAXC2+Lp
	 RP0d8+x+P2+RpANjTC7B1EISCPE6z5CSTRUz+euHO8/523tr9Q8wGPsCD5m1wyncIPWwh
	 Wi755UR8XIXS91ATPbAJH9kGUbw8CKJeTPcj8YzFoie/f+WAm8SHBWxx2WaVerYcJWg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797325590;
	bh=YJ9U8DXjByr5UuRh/fxiOoI+boQWt6WAcOx8y+pCLRI=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wApaMJepE26PEPdJqNCyQLnXZi3tUlQt8AcYX1QBd6EcrdNeIvWm7kJgI7NdBmXsn
	 PDuf/fS2ExLz7LxbvusLe22/LCQYb7aHK39F8NR1Id+mEpLrsl/LKdYwvtvbbOW04h
	 fc3XKXErllIj1DQhd4jKzE7CpEYECTbCkQQv5zRPPIy6uJHCs7f6a7YFeeCgsVjz/e
	 wPKPOZpTRJqV1VIHP6cJS3wU40C1h37qKJgLuuwfaGKp0d96klKNL/d50u6rhw5H+H
	 SRzIcdTwDotZdxxvyjJCUS/soaK+aiJboppFI2XuvTR2dwukPub3TPZWcBbJzzgdi9
	 DWDNeSJ4jR45w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1D920405F6;
	Tue, 15 Dec 2026 09:06:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F114D25C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:06:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D30644005F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:06:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CRW5nu57slKA for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:06:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2107440042
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=MpC+Uap1
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2107440042
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YJ9U8DXjByr5UuRh/fxiOoI+boQWt6WAcOx8y+pCLRI=;
 b=MpC+Uap1NWoZC8+9sohVQ9kjLBaZBalLckL1ZFXsfPtuS1aalJQhcsKuOm+zyq4oxUdn5+pcoGwk7OQW+fXvgLYtRdNq1dhNdkT3Trm2x8qZyC4w78NZITg/IUQEGJ5f+opWcq+DuRzyqEmNeTOafASCugIAGTgvG1B8sp4HvWjxkDypx4YVpYUaqCbrX6oxZJJ8xaZDtBxjSsphJ53FNVdnN6/vWfOFj/1BsE+J5HFICUtG4QNm5su3St41qfBdV91Ny9DWU//VCoQ2oarH+3FgOCuJUNbJCOjfQdJbvO4S7GTK2eiaeQKrGqzku+05d//he7LrlFPjGZ4sqgO/Lg==
Received: from AS8P189CA0024.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:31f::29)
 by AMCPR10MB992169.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:782::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 09:06:23 +0000
Received: from ZR1PEPF0000E464.eurprd04.prod.outlook.com
 (2603:10a6:20b:31f:cafe::66) by AS8P189CA0024.outlook.office365.com
 (2603:10a6:20b:31f::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 09:06:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E464.mail.protection.outlook.com (10.167.241.57) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:06:22 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:07:44 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:06:21 +0100
Message-ID: <d9aa24b9-abd4-48f1-8fd7-18e2eccc4b3b@foss.st.com>
Date: Tue, 15 Dec 2026 10:06:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] pinctrl: stm32: depend on STM32_GPIO
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <u-boot@lists.u-boot-project.org>, <uboot-stm32@st-md-mailman.stormreply.com>
CC: Tom Rini <trini@konsulko.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
 Linus Walleij <linusw@kernel.org>, Antonio Borneo
 <antonio.borneo@foss.st.com>, Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Fabien Dessenne <fabien.dessenne@foss.st.com>
References: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
 <20261210-upstream_pinctrl_gpio_fixes-v1-1-6994e8ba4faa@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261210-upstream_pinctrl_gpio_fixes-v1-1-6994e8ba4faa@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E464:EE_|AMCPR10MB992169:EE_
X-MS-Office365-Filtering-Correlation-Id: bc7e8340-b69a-415f-ece3-08df5a8ab05c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|22082099003|18002099003|261009223027099003|10067099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261028144727099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: kM1A6wTv03vt12+ZPD5m01uQfg/0Hb+2Aawt9HBZhmq+4/v70XDeFvsFg87gg6hs1kjzm20edZn5rZjCvOFSZmkgTsH6SgXjVDKEvYrlc4PN4KETIXTcY2BuRRHevirhcyI4pNuDJgS7Kf6ZjJLRhWIoqNCpTpxYkRMIrel5Qph4xPpyaNZLjiHeUYmoXfOIIU5daAnoCVXR8aD4/TfbAm3oVIdUEbvcRgie87VkI1GvekiwLspzRWJ9liLUBR6N7+K9JXHNX5wpDwpMReMEBHB9pvDnzIuncXW9OFD2dVoMb6WdusCzFZgL8qEt0DkYFYRg86eb2kDF5AbO9xPjNI8et6jPcsVf2uJcXzQ8S8cKuMA+vE2sC7erlK80VzpQdfSEtAoZLinZoSYUuybT0YbJvSqDb4b9cntMJrnk6FDVLfVlTKVSlLoP0SZBmrsbFQPUntBZHAvquWUix8RquS9C6UG4eDa38VD7pV1cOSsv4XWZbKFeNq6nDsHht3RtHcvzrJd0wL6z+CM7CGVVDZc03aDX2y4uR1cxDZItaGgikrwFCfq8cm20BiJu772oo3keHmekVrU1Cp/oOtKTjZ9/n7HS2OJLQTgl68B7nS1iZqGrC51JVB0CLsS2/FaQ86aAWKO4vf9SBaYmW4WFWOsEqSMidtJ9P0nfiRECO9d3kw3l40NYam+wxD1/7uadjoNTaC5gzOdCwyg1kJWSNA==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(261009223027099003)(10067099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261028144727099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 00Q4xdKhMmGVTkROYjXjeTuYNpt5wmIzXGnX1Y7GSmgKxh0kJQwyU5tRDMXjaS6173P1j918JiLbIRr52rt5NCQ1zhtfnbwrenZ1MUWAIBuY/yKe4oJMkoTRGoc1ufhR5TNuUT/4TdQ3wrbwCzko6tJ2BvHqXjy2o0nEwRrxh863Qh5GlorKIgwcEx72nqKVkoFg0N3Cj9s9SORwTaEg1QC08qPZEbzdu8cNyn56iCT2aZiw35wTQVJ0xm8PhoXfWR/cNXn8DBWLci8UsIeFasmGrhWYzaD1hDSKv/loIDO9YC6mcwj6opL6TB9ogSUbcSW1YsO060kvEiVhsWw8jBCrD3Ek8NNdu+cqZxzgsX6gZ/JTME0eriBvZTtUKpw81TremPd1Oqnv3iJnTO3CJm0EDwuSXypbsaFhhUHyu4UbjSjsKFkxQoXRDDvkNP2S
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:06:22.0424 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bc7e8340-b69a-415f-ece3-08df5a8ab05c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E464.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMCPR10MB992169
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

On 12/10/26 10:49, Patrice Chotard wrote:
> pinctrl_stm32.c calls stm32_gpio_rif_valid(), which is defined in
> stm32_gpio.c. Building PINCTRL_STM32 without STM32_GPIO, e.g. on
> sandbox, fails at link time with an undefined reference.
> 
> Make PINCTRL_STM32 depends on STM32_GPIO.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/pinctrl/Kconfig | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/pinctrl/Kconfig b/drivers/pinctrl/Kconfig
> index 04785a927fe..1a8a0ea79e6 100644
> --- a/drivers/pinctrl/Kconfig
> +++ b/drivers/pinctrl/Kconfig
> @@ -332,7 +332,7 @@ config PINCTRL_STI
>  
>  config PINCTRL_STM32
>  	bool "ST STM32 pin control driver"
> -	depends on DM
> +	depends on DM && STM32_GPIO
>  	help
>  	  Supports pin multiplexing control on stm32 SoCs.
>



Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick


