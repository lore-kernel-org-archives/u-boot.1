Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800CC606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hrslnD1Q;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=bnm1OrjT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4F9C480D59;
	Mon, 14 Dec 2026 16:34:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g38WOXntDj9I; Mon, 14 Dec 2026 16:34:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A18BC80DDB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797266088;
	b=ciyBJAZmNxg+L1AKlz66rkRYUWJR3G7tPW4UmFFqEONtM2FPiNKypeSBInLH2DKiiPB4
	 wv0Dhhs6TgzJzbsmWec8uoAimowVKv83SBRhMhai+kYM7ldGsJYu0vbKo1yqQsf4W3xJv
	 CYOFHy8nFM9YGoxSMzChVn0KKB4xo62k3SuCjS+qs+sy1ZssetHRoKfuoE46VqKI/F/cv
	 8qNf6YuEo3Iic12bDsqzDahb7H+GWzygKcpc7WS6cHlUlrx/QMCrgG/2IFZZs0VcnmUR9
	 4Vjxl+Vh/jqECMiMWVP5U/s3kKl6YA8pp4xP1l4dcu4Gi7dzY0j585Si+PaWipl3X1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797266088;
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
	bh=TaoszGaxEzIBQeqlAkfT/NJOOVWVd2TQhE47UT1oJqI=;
	b=S5Ejr/kNkZDTroCUhomIVZkviy5sMkkqpMrI4rcnUJxpA0FZydsz5gtfwROBdOHHhZlD
	 sC1dWO7aUaZT4ReuEjaiRvzuoPZdq+/UmIxhXMtPZ/SM0cyyDyU4al2JxKKnQzqG3Ocf4
	 F7HRuZ+AAUH3jOQoS1DgT3+4kNSVbksPfI+JcemmDI1RKfM3OOFpE2R1sIYPbqwYUWBWB
	 Plb1hlA7tMzDBTfxNERT9ItuLGI6IjchmprP6ANHHYw6RgsejNs7/f/KH+DwJmg6O463d
	 ygh8NHEbBuCUrpakOoaNlLg7Nn0cVyOOafY15bbtgBuQpwGfs3ybtdL2LlvMFZ6PDnA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797266088;
	bh=TaoszGaxEzIBQeqlAkfT/NJOOVWVd2TQhE47UT1oJqI=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hrslnD1QGioIDaEkhB5sI+31WVsEClbssfJzDAT0CNK6uCgsJy8lXUtarcmnx9+th
	 KJQu0Eil8HRmU/a6rpcLIePhubGFM1v0aziJ0d/Apo78iynow3Do6tYsiRr4y1JDNW
	 xpGhuIbd1XmLAQSN5OMj7t8IsESqrhxUxGN/qulEvHyaHecsGplJ6lJEA3Q0NI1n4X
	 NTwysItfC+L2OaMpbQaNgOb1mBIxfJ1mcTGKWBkTk5poYWkk10jj5cSRf2CBaxmAYr
	 Vg1qmk8VmBAqrPpmBEBfNW6q/PXt/8nj3pwu39asn2rg0MkN2V4hn0Po1j/mKJ0pgk
	 BaBjMMztacT5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A18BC80DDB;
	Mon, 14 Dec 2026 16:34:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 55765D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:34:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 478C46085A
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:34:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wSAqRdr0EvpE for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:34:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9682B60666
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=bnm1OrjT
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9682B60666
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TaoszGaxEzIBQeqlAkfT/NJOOVWVd2TQhE47UT1oJqI=;
 b=bnm1OrjT/zhUKPd5EKh7MMaGiuuVR65CoAldJ087dsTf2sOUjex5m96EZUEZvpWH5aCLsLCEmamHF1t/YcuvnM6oJvEulgfeyw7CgqGWtnrj1X9f/JSK3SyVMQvHojJCmETQtGNoLoLUnmAZ8wEShSa6yqnvfLS4EzrMQ2sSxFCGgxTF3YJmezXW5qs8NaHtf57gZsIg1sYQJIo/rQ1wGwEe2lcwXTVaxGDRB8i5j6TIJe3lhnY3Y2Q3A0bMBGoG53vlJMsEfZs77g+NufkFRGvUO48rM/kduBVHUZBJp5DhVjw6d5Ns9AneUyFefHjvVBUZCrFxkZdsYXPcdvPB6g==
Received: from CPBP307CA0002.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::14) by
 DB8PR10MB3941.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:162::20) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6; Mon, 14 Dec 2026 16:34:43 +0000
Received: from CPH1EPF00000530.eurprd05.prod.outlook.com
 (2603:10a6:380:1:cafe::1f) by CPBP307CA0002.outlook.office365.com
 (2603:10a6:380:1::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 16:34:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF00000530.mail.protection.outlook.com (10.167.241.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:34:42 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:36:15 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:34:41 +0100
Message-ID: <f4111d4f-3461-4344-a4b3-b049f5bc88b5@foss.st.com>
Date: Mon, 14 Dec 2026 17:34:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/8] configs: stm32mp23: activate CONFIG_RNG_STM32
To: Patrice Chotard <patrice.chotard@foss.st.com>, Heinrich Schuchardt
 <xypron.glpk@gmx.de>, <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Sughosh Ganu <sughosh.ganu@arm.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?B?TWF4aW1lIE3DqXLDqQ==?= <maxime.mere@foss.st.com>, Gatien Chevallier
 <gatien.chevallier@foss.st.com>, Nicolas Le Bayon
 <nicolas.le.bayon@foss.st.com>
References: <20261127-upstream_stm32_rng-v1-0-b8b4a9fdc8a8@foss.st.com>
 <20261127-upstream_stm32_rng-v1-4-b8b4a9fdc8a8@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261127-upstream_stm32_rng-v1-4-b8b4a9fdc8a8@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000530:EE_|DB8PR10MB3941:EE_
X-MS-Office365-Filtering-Correlation-Id: dcb9b9f9-df6c-4e3e-96e4-08df5a0027ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|56012099006|11063799006|4143699003|261009223027099003|18002099003|22082099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: T0s3hlHOre+3kfpkfJJLYWu1u3E5bLN+hhk+iVsFIYS6+aaefQ5vrXd6nTbIzGMxyaCVQ/+CzwqpNn9Rz2j0RTsdlE6fpgKOif6Iaj2jM87AI5KGu7deRNjNolimOAW/6xpqkeKjs8v/cCzyg/ZJ/gqKgfxNz49b3QvVmLWOkrMgL67qZlw4yuswQdfAJiVib7kAjn5W3X9zymDdpRvL2JKFR9FzKQg7WxDfFXHLPAHNMSTi6aZcEtbjla0PpMiTnHZyoUNJqNMPCn3RNiDSntN0z4sYP571ccFR+J+ZUD4zYZj8EI0zrzYspG++sfqVlQVTVb6D3PjNDc17t8kg9c/td4SVHxGbWsJM3vKl90NLuNh593UoZTzRIjZ7WH/DqKi8apyYzYfJ+ExqU5asvpsLIR+XVynboosJ4H7N9Pb74kAP6EIpZlJHXonvL30BgzdTjRIZfV2USq7P2LmcL6RLkcV77X1yRJdFfuAlQHfghKCZZhEZ+Xri2MX9VdKRXGiitNi6UiNJwCYcXRUT90gBG/GUz6n6N6lVip9npMD/4kQkBzOAm+DpDQ1o0ZXmBsCKz7Vq7r49lAY2/fEMik3MeZxAgpTbPSOAIPqxRfDfSxFlEsqtvXhn/nU1KmI36G6pJ7ZWAkvua8nOPWoIZL2BmFLy83oT9aUg1kv9tWPXrY6aZRrhhNE4o3Tvv997STuJE6IFTxtzMIblBECoyQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pp0Y0TzFTxR1ao9TC3m4WFgsEmaLdGFixecGEFNh/CBw6/9l46b5gp6NfVz/vbulNUbTWxxjgGQ2M2i9Xr+ayH1biwubIkxw7zUHOzvQeeNBcFsUfPSikI1WuGVDebdPFfE940nqXsBm/SYl0K/Nq9BzuBXHSvV5tM7S46OHE8mAwrCYGac+FxNJ8Rt7jAlw9zKKsHZ/bmbhmc8G3UOG/g/Paf8p20MbACBqeVudL0QiPfrf9HyNQxRmbhXtOFqo7pYZvoF1XbLxT9ceqgVoHVB3eZ7nHUNyJeCUJr45YdaCDfg+4k8Fl8Co9XC76RrJVedQnPNipEpyCiXwqFy2WkjCyCLzWS8sXzaw1J20b/UWf5NEDtUUyNOmHsiewqNZTVDVEfyyUnN/TjNzsWvAUXzxaEoSf8yfBcp5uFHpHtEB/GX1xGTPr6BP6RpDfXfP
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:34:42.5219 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dcb9b9f9-df6c-4e3e-96e4-08df5a0027ec
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000530.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3941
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

On 11/27/26 14:04, Patrice Chotard wrote:
> Activate the support of RNG on STM32MP23 platforms.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  configs/stm32mp23_defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/configs/stm32mp23_defconfig b/configs/stm32mp23_defconfig
> index 04aaa0f6b26..a7818cfcd8e 100644
> --- a/configs/stm32mp23_defconfig
> +++ b/configs/stm32mp23_defconfig
> @@ -89,6 +89,7 @@ CONFIG_PWM_STM32=y
>  CONFIG_RAM=y
>  # CONFIG_STM32MP1_DDR is not set
>  CONFIG_DM_RNG=y
> +CONFIG_RNG_STM32=y
>  CONFIG_SERIAL_RX_BUFFER=y
>  CONFIG_SPI=y
>  CONFIG_DM_SPI=y
> 


Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick


