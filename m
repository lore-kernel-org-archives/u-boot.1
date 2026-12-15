Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0189B606A322
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RzjVQkDH;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=heeTjRTq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CBB2E405A1;
	Tue, 15 Dec 2026 09:00:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id knjTkopNRFCy; Tue, 15 Dec 2026 09:00:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 236FB405F1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797325248;
	b=qNnaY8jRbYQPuBrcQ53l/kz+9uc2lwj1/ZPsXdDJ2Upf1mZ3v8gcZG/Yiv0dNQ7ufCxQ
	 6mnnrFOc2j1jG5WxhN7F6AcgAUTRaYQV2qVxhtq0pPENi1J3ufc8Ao5dsxIwhoW84PnWd
	 QbEMiAyDxtonYMEdE1nO3zImn+HFIVIMHahBhmsYWOpiWReyK5SCQSNRBvjpO9FNdy5IY
	 QQjoVwzwLgs1SD5PQEhtuwmwKMJNWIlhEoJXzNj15iKBN4rOQ4ipEaRIhVvoaiQM1aGVy
	 YIzROLDK50qPhmxH7/vBij1fuB7OxhFuT8oojigX0ksXzdxZvZDQhLeU7HPLl6mA3gA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797325248;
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
	bh=Gsu8E28yCzjme9PeOHIpBaLuemD154coGxHIPVSATLI=;
	b=R8IB6ViJtLORgVbamEKEJQEKyEx7zzUGdAgc+ZVB2Smzv3xvQXXG6alf8cBYZ6EunYXC
	 Li/QOihFI0EDiDg9R/ag4qo2fTDkQBND6NGPkuJdfOAaHoKrEyLLP6MtzNjmrK8S4BeKA
	 ec7gOJLfbF/mQ1Q8tMUcKdIrw2i9tQj7oeqlwzCRN61utIAOvdclas4G6CHjc+TS/t00w
	 129/0gnKioTdY+fBwBGM1kY/e3gKivGiC6cNa+Otdx3/d3UnECxrF1NfDdJjnEg3WAg6V
	 DMrtXKGSHxrI3dE8eQqBv5X+9gFavvBlauCsWVEIUolRNL+m+/B9yZ43vVNnT4NHEdg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797325248;
	bh=Gsu8E28yCzjme9PeOHIpBaLuemD154coGxHIPVSATLI=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RzjVQkDH36//ab/bt7VCNH0UxzpVYi/L/dMvVj5KtMpX0YL0zRsVGaTpfxtsYecMh
	 2p0VeQYTsUIXtM2WyXJeANL62SGdkzDxtYdQt/mVCLt0yB9FMr831G8DpVslJVlmgC
	 9GLHhiUi3pvke7muQ1NF681WPiwFGgd8bRZndr/u2riSwQjy3vPum8sq5JALfVUwYR
	 +/SUAzatBBfxTw8motgtM1Ag18P6d1hG8ItbIDRY6LIxvKAUG7AaggAwNU7ZUoQxCS
	 hcaPyHywFHC8FmcYYETizEl5AKzDBPGrfOfx9WhqALLFvuT2L2GXgwrZRWnm+RraQ1
	 d9748SvVCX0mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 236FB405F1;
	Tue, 15 Dec 2026 09:00:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BC36C25C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:00:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A2292606A7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:00:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E35Tv9XHaWqi for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:00:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F90B60600
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=heeTjRTq
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3F90B60600
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:00:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gsu8E28yCzjme9PeOHIpBaLuemD154coGxHIPVSATLI=;
 b=heeTjRTqa5hoia2SVbal9/oLES2MiIghuX+53WnnFNsBJxkGBT2coI2z8j6oXiT8zE3S5MxNfqWhw0lXYgFP+iAf3htJ+/lNL90/yCSiNpMpt34tFj9bCHtl6qLB8z9Ra42bfT2XHKpldxWCA6nOT323Ec+oXONiaZ75ZwGjPjLUomA9XRPPuLdJHkS1LJGUOj0uBhZcLeclaqtUdjKjd3u8P617j3AspbahfQIa5kQmrnRHNRtWmCdmE98x334wllAz1LbSVtGSVaRdGx8ik1CyGkv+jM7fgIqr6UbKwjxPCAbNyTyRPu5bQlIL2GOuBDnTvjcN7O/aFbOrnR+UQQ==
Received: from DB8PR04CA0011.eurprd04.prod.outlook.com (2603:10a6:10:110::21)
 by AM7PR10MB3763.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:176::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Tue, 15 Dec
 2026 09:00:40 +0000
Received: from AM1PEPF000C1AD8.eurprd02.prod.outlook.com
 (2603:10a6:10:110:cafe::97) by DB8PR04CA0011.outlook.office365.com
 (2603:10a6:10:110::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 15
 Dec 2026 09:00:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM1PEPF000C1AD8.mail.protection.outlook.com (10.167.242.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:00:37 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:01:57 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:00:23 +0100
Message-ID: <2ee8794a-36f3-4593-a735-516cf6dddde8@foss.st.com>
Date: Tue, 15 Dec 2026 10:00:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/10] configs: stm32: enable SYSCON for stm32f769-disco
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
 <20261209-upstream_enable_syscon_for_mcus-v1-2-f0c23b9902ec@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261209-upstream_enable_syscon_for_mcus-v1-2-f0c23b9902ec@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD8:EE_|AM7PR10MB3763:EE_
X-MS-Office365-Filtering-Correlation-Id: af169331-f4a8-4323-304a-08df5a89e30f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|36860700016|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: OJ2mlm2MXmx9YCdCehg9AzdS5ihREZYTMU6VpRfQ3N4HF2VbLkaYqN0NQWNp0x5zL8sW2M7zAtFHkf4HZuEGt5E1CeSB/FC5+W6ajxgeS9rJYM3U10PHvNxbAiwuxsreYZ2Du2laWUUJGNN1JfwtlH3/5GNdCP2ExfF+uQwMgLkrVrU80gfGx5Fvl5WBLNsL3y2ZdCd0wb+kqgFTiDUimFVYlx6WKu7dvF5eMrUtbLKu7sDhYVjusSS+dsdYkArjMnBHH6/pbCfaQ93vfuReXavMhT7vfHxmvwCZ8baWoxbSZXjXrDlwzWdvmy6wVIusujAtB4Pgu4vhEk8f4L7vAiV0XtfQAWwE/46U9TDviJgxxSEPeK12hyaMAsYdTXEsJHEIQxgrnW76BvXLznBKuUeWnBRjvWrCV62zoFjmi1sL+1YKzdMHwqgU9KiJ+QePxgVCaZlHDIxhfjj3gWEzAyMGFRfNwIMfbn71c7awu9HEnEBu62kjvHzjWjZv/+prdxauJMA2qeNDwxuYKWT0BsBaiHAwMSHi7j2WqBGDWNkKoIM1sH3RYScMwWfhviuMBVgGYNKZK/cy60d2pLEcOxu/aBoi7JZ9rDXlxfO3VDTZw120ChGNi0E7Pa/WLAGONZWnXkeJDbeGg/+9rLwt55pxfPBoX6Z7opMeF6Mk2t5b5XNazZlfaX2A2PuTi7DcsvPaiYNMvGVe5Gm+r0vo0Q==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: w/a7dTq4YP8mzVUzwp+KsHtWzcqgrFMdUxr32hPbsfYZDMAGlJ6Pl5tLXIPRib3oQOtj05OfueZ8UtQo0wLlUkF0+5oVt+GficLwSNg7T4toIJi7s1tp6b/EexKMd8V+EFLKjzW0pKrkI0i7+ZZGCRG+Lb2w7Awj2HqBIg3oYHKV030tIONqtkoEeFqHhw3wRYG8BaESw+BtEFHesoStioxe7Ag0jUCZlt9yXKTdjcic2Zaq52JLYJjBpgWCjDgGNMQbx4t39nTBJ/8o2gdQvL/TB2QyK5dVhTrQYCtZoJp0cCeuhUozX2sRVnQpwBySM50G9UTg5ZD3JNbh87rAyowOexh/tjfmCxPPP5YuzwgkfGeZrV6uav8hwy21R187AvCUNpTsW/fiE9BjOFt1cQaHa4omVu+A6poWTg7MFS7sqL8NfXekdkRgQqYforEu
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:00:37.5457 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: af169331-f4a8-4323-304a-08df5a89e30f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD8.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3763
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

On 12/9/26 17:22, Patrice Chotard wrote:
> Enable SYSCON flag to prepare the ground before pixel clock source
> selection update in stm32_ltdc.c.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  configs/stm32f769-disco_defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/configs/stm32f769-disco_defconfig b/configs/stm32f769-disco_defconfig
> index 3dbbcf5320a..9ebed9e8a64 100644
> --- a/configs/stm32f769-disco_defconfig
> +++ b/configs/stm32f769-disco_defconfig
> @@ -38,6 +38,7 @@ CONFIG_OF_CONTROL=y
>  CONFIG_ENV_RELOC_GD_ENV_ADDR=y
>  CONFIG_NETCONSOLE=y
>  CONFIG_NET_RANDOM_ETHADDR=y
> +CONFIG_SYSCON=y
>  CONFIG_LED=y
>  CONFIG_LED_BOOT=y
>  CONFIG_LED_GPIO=y
> 


Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

