Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C6E606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 15:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=k8NnV4E3;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=JEeAkWg1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2563840CDE;
	Tue, 15 Dec 2026 15:53:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8l_7i3EgO8n7; Tue, 15 Dec 2026 15:53:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6588B40CE6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797349983;
	b=R977IhqZWgajhRPmdJEUlpzkEAfYTaQGJP4wL2mINe6nU4iqFSovov9z0XEXiQo0vniR
	 A6T3qO5UzKNJdZ1J3jsR8QBAR4Xws61Kw9yffWjT2FcJddoJKc4sE6K2EcPpiOHvoCzB6
	 jYfnxY9UxKddDDfM8MWvwgAsN6ueIHlKJxhkwG3/yoQUj7sqYQZKQdXe8sr0ROUavOz08
	 Lf9eAI9YsreBTmpg4BLzCQzmDf2g9BDsxiQV3sToNoI9Zaa68besQm4I44zk/Xdwku8Us
	 sW7EPQsD1QP4Y9SzPgjiNb/oRlKs+4lfbjr4731MCboB6qAwy+u/vI2PUH+NQNjTPIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797349983;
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
	bh=TH6pQhJ+SdPocHDpWyUTLv2P/uS0uNXDDb3na0wxuOA=;
	b=DZgFKGj6vL4OTPgzcl+n5yCWiLuShjnxzOaWy+ObdFvaKL3pkRND1HpG1JEsc4GJt63s
	 84YYdoBOWaAeVy8lgKM22drBziHYIt7d3jjMRBPB2pksyjvFkzaEqbQstiSZqFnSw7vqw
	 LjHiojVf4Z1lNjIpW9gLwptmUXk3QqtdO4tfTnG6E3U0063uX8QoQKNjIe9RUutb9ZCwF
	 UwSXEEPIsyNT37g/elHQAj1H+j0h61MK3xIVhu4sYB4qOftEZrsyvEI2w48Q8EOaMIDMZ
	 CROcTjUQclIWThiaHLjKHl78W5dBDGg6w62j2FC9pnQL/VpXmNNW7GU0aGSbP95kEpg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=JEeAkWg1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797349983;
	bh=TH6pQhJ+SdPocHDpWyUTLv2P/uS0uNXDDb3na0wxuOA=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k8NnV4E3a6c+By0XNFToSfeXdcvOCZmFBaeSkNkAEWPdKQymRWPTDiFq7D3f/5poa
	 vXb3k+rET1zHyH769lcp1zjefoJqFBw70D+e4BqaX8ki6G00RNzFU/ayP9kHq3Oe9K
	 MjRpkydkvMA/WkhAGAbXVrnByz0cqF84B2baihPviInu+MbKxXHCJb5lxdQo/1OYqT
	 GOeKlJ6oxvDhOO5LTQvwAA07GDPL+qymwRu//P5BdRN6h586c74zfhS63hUlB0n9L+
	 JuGq0Gz7VUge14IJjbYTEG6Og5XHH/xk2x750PATyK0VPpYJpfsuiwJeYr6ceCVyqA
	 tkj14OPPvpLBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6588B40CE6;
	Tue, 15 Dec 2026 15:53:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 213EB13C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:53:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0793F40CE6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:53:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 97Vntk5mGxfL for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 15:53:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5C1FA40CDE
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=JEeAkWg1
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5C1FA40CDE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TH6pQhJ+SdPocHDpWyUTLv2P/uS0uNXDDb3na0wxuOA=;
 b=JEeAkWg1ttokZfXkFHXl74sl0vWC8FI/w/927JhlcjSskIa8YoswNAkl4oCIm2TFR771jS8lkdfyWG6iaDu7ogKbXTqNLQiKf05QwX3Htcy78G75cSAcKle5RZogsNjLddgtS7RRPcVrYzPr05ji8gqXdYwp5cqpBXd+u6ONcffN4Ma+PEoyL4HaulJNvNctEWKW9mJ12BQa7OqFLnsD8a4JRadHDsCTHOuNz3qttdkcu/eyQpqosy5sOJcJHITv1zv+u5lPbe4l0jCCT9na7sLyjGPHeFfar0xmcUpLZ97aELp89ABd35p7iPXGD910eyHi88Xu3SiKPTyTY+g7tg==
Received: from FR3P281CA0180.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:a0::13)
 by VI1PR10MB3134.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:803:12f::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Tue, 15 Dec
 2026 15:52:53 +0000
Received: from ZR1PEPF0000E461.eurprd04.prod.outlook.com
 (2603:10a6:d10:a0:cafe::50) by FR3P281CA0180.outlook.office365.com
 (2603:10a6:d10:a0::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Tue, 15
 Dec 2026 15:52:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E461.mail.protection.outlook.com (10.167.241.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 15:52:52 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 16:54:14 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 16:52:51 +0100
Message-ID: <5044b7f6-3f9a-48ae-8043-adb6eac35931@foss.st.com>
Date: Tue, 15 Dec 2026 16:52:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: scmi: do not register clock without a name
To: <u-boot@lists.u-boot-project.org>
CC: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>, "Tom
 Rini" <trini@konsulko.com>, Valentin Caron <valentin.caron@foss.st.com>
References: <20261201-upstream_clk_scmi_update-v1-1-1958c7dba537@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261201-upstream_clk_scmi_update-v1-1-1958c7dba537@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E461:EE_|VI1PR10MB3134:EE_
X-MS-Office365-Filtering-Correlation-Id: b46bfd7e-66f3-4ce2-ff6d-08df5ac37a0b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|376014|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261021121427099003|261102123227099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8Bn+/vJ8e5LJ/obRtNHuq5VXd360YskbVVdIEZla+H9uTWO3wXBA5vygb3HC52w4iYjM3tglrlV4MakOsXfOz5eoeWXlYswj44ixZE735vXJ6yLy/H5hNqwZn+rJc0YFLuJkeEMaGn5nm2gmEawMluEthuups6jfSZ+9/2yd4F22UsEiYvNQVGQhtS9eqvu6Xlf4GIde4Qzr8xMQXEL2gq0d4bvid9EcR8SepcC26mqPWu1xI8amaOcxZ7TRw7C1NESicjrVRCc8reNASC1AauXHXIRo6ApVO2eovO46G6bljbo4moZKZdX3mvbiELDClJLajXZSqGBj2iNTrfG5m/ceWhDfOrTlWe4w0wyr+qd82j11s6BaeOiodbpTk9riCAKgTeP72gFRjvkWwfWmJ/cp5pI5Y/T+0lR0243ytjzhOHjORYdAeK1yCrnl6RbiWmyOwSq6wAd8DktTDlV9phlGyBDzqPLbJ0pjsPVR1eV6PwFZVzIx3wpox7tvy2LnSJAbYqlDJ30m0jr4Aii5bx/fPa4aKvCnIIvrpNMIMg+LdsQgHOW2ZEe2C4/lXSOSJGM3uiEJiPIh53x9JyaulCGl/NSA69cPRsIGKL0vDB3eNZdToH5rmic7pVHhNvQrXu5atksRlPY/968aKPC2+DMiW6pSRCCMt72o+fMWFR0NjtAK+Z3SD/7Fu537XGV1SfV8qeHt2fw5LniwMtj7Dw==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: FayGednCfMwAADHhTByCxlBWV/1SbcGBdUHEJ8D89oN9cqN2T8L/Cb4+gHizs6bqI8Cn22Bgo0uGWMzMYUFQ/o40i3OdI0+J6Yw4IXWtV3UWoNCzZ3zE4kOWDJ4XJzWKNeMvHqWDW5uxedVCVjJUoQ5mda71sjszwLECPYNDxJNhbT3fQU7VR0gzE++SiDVDMqSv+ZcveKeQMgw97kaMg8v1odB7AeTMRJdni7M52tJzBi1MsO8XbXdmGZd9kwsKeMNq5wo8DhUcaq/pwNIODdhxa/9LsveyJTC1aFlnBaSAIZaPOmnh/SPDYSzew87c92a13Ebhp6LGxLo6UosbmWhLiYAIt6UhU+dali0MnIV6/zGvrU3UzHqiotTsJmAtw5UL/vDEPr7Uo9uIKVNu2A8nYT8yRe44UXyQfAW4mTWzDDITRWtVrTR8gH3d/oqx
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:52:52.2371 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b46bfd7e-66f3-4ce2-ff6d-08df5ac37a0b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E461.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB3134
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



On 12/1/26 15:43, Patrice Chotard wrote:
> From: Valentin Caron <valentin.caron@foss.st.com>
> 
> Avoid to register SCMI clocks with an empty name. Empty name
> signifies that this clock hasn't been exposed to u-boot.
> 
> $> clk dump
>  200000000      7000055         0        |-- ck_bus_bsec
>  0              7000056         0        |--
>  200000000      7000057         0        |-- ck_icn_p_etr
> 
> $> clk dump
>  200000000      7000055         0        |-- ck_bus_bsec
>  200000000      7000057         0        |-- ck_icn_p_etr
> 
> Signed-off-by: Valentin Caron <valentin.caron@foss.st.com>
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/clk/clk_scmi.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/clk/clk_scmi.c b/drivers/clk/clk_scmi.c
> index 12c7b1e8254..5fe05f2690a 100644
> --- a/drivers/clk/clk_scmi.c
> +++ b/drivers/clk/clk_scmi.c
> @@ -111,6 +111,10 @@ static int scmi_clk_get_attribute(struct udevice *dev, int clkid, char *name,
>  		if (ret)
>  			return ret;
>  
> +		/* Do not register clk with empty name */
> +		if (!out.clock_name[0])
> +			return -ECANCELED;
> +
>  		strncpy(name, out.clock_name, SCMI_CLOCK_NAME_LENGTH_MAX);
>  		*attr = out.attributes;
>  	} else {
> @@ -128,6 +132,10 @@ static int scmi_clk_get_attribute(struct udevice *dev, int clkid, char *name,
>  		if (ret)
>  			return ret;
>  
> +		/* Do not register clk with empty name */
> +		if (!out.clock_name[0])
> +			return -ECANCELED;
> +
>  		strncpy(name, out.clock_name, SCMI_CLOCK_NAME_LENGTH_MAX);
>  		*attr = out.attributes;
>  	}
> 
> ---
> base-commit: 42680af8d15bb49201b298ab5f62058051c13083
> change-id: 20261201-upstream_clk_scmi_update-4e28dd2235ff
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>

Applied to u-boot-stm32/next

Thanks
Patrice
