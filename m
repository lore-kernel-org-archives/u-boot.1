Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED035606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lZYXvtXV;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=lD4HLTQn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C839660666;
	Mon, 14 Dec 2026 16:35:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zz7QghLfS0IF; Mon, 14 Dec 2026 16:35:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 29A1360850
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797266125;
	b=TR7hAQoA/+9FG904/03Fku0lYkbLURu/iyxPejdB2vRcUw7LowEIPUJnLYaQgD3HKQOo
	 1+J6EB9NxjVYEJijqPB8aCBchaInXEoSNxluzycV02YqsNf0xI6g86eZxs+VCkHYO3Mno
	 IgsviHEWZ3RZOiaW+dSEEFZwEYLq+tPyWYeZ5rwTWMVwkGNBqjlsgiCrv7FIAAl2grtGc
	 gudWt7BbkEJr0oONVqJeHEzKqwxiM1T+0OdFPr2pVBJei7WtCGbP9ScbU/XYoTR0vWO+P
	 Ca324647OTSyEQtKkoSZbbU2v9v4DIxsX4ypXMbX7BQhsMFzDnHM19e6hB9LBHY6CGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797266125;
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
	bh=K4GeoLm5M3bbg6XjJ80mAOguMmN3LPCnFtoxP2XGLE4=;
	b=JJGCrOGc1/fjOWzsdQm5rsp7HpAthgjU55YUKOfoRSMfoQsgP/fqfCbQ/dGmjX0BZgxR
	 8371bvFaozoZ5KC/FVDP24MYgAgPN9I/myFUwWfWqJGKO5BLZJ/zK6yVipAjlX3FaK3FQ
	 lzQ3pHk5QfTs5aTquPK0yy6FawJwLudvYCe6ixUNFaE5jYzyjYEhjYJRWiKZJYFd15f/9
	 9KKfuIk0A5Wrht1k25YOqHRxA3/D3iHycpb03jHD21Jx3D8czNaaj3A+GwC2693fU4CBV
	 gZE9G2hN0X80KsUniFc+HKVEMiYtI31WGOKPoKizd7b7UY3X6gIgOSkuAMOC45CuRvA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797266125;
	bh=K4GeoLm5M3bbg6XjJ80mAOguMmN3LPCnFtoxP2XGLE4=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lZYXvtXV9BJcXoCncZ6ja6HMjSXnJXYG1XaxEiaWer2c3VdLCYxfAIMlnw7KiK2yf
	 6ODFaDNKqHeg6iVlfuHhsu7CNV9pVVkq/Kni8iFrP+7Mw85+V9mACq+6IgzTHDEJs9
	 U23frg8CpURNIpcyx88K5EyNxKPhvCdR1K/+mA0KiKud2bolt2pohJJbLdagoO/Iti
	 Ou6fpC2Avo95pNchM3ShYG8M5cMe0XqxIXiXM22hdeM67rMxY+vLRfKA+vzPhPsj7H
	 ZRqSnm10Un4lvN8RS2jduYp1+QndxVGD9aEZXjs9BgUyjO3hq8lrJ/JKzYVa03g5nH
	 O/mX5TpN+lkcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 29A1360850;
	Mon, 14 Dec 2026 16:35:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B1A3D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:35:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F01B880DFD
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:35:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1dyWEaBgJit5 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:35:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F0B3280D59
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=lD4HLTQn
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F0B3280D59
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K4GeoLm5M3bbg6XjJ80mAOguMmN3LPCnFtoxP2XGLE4=;
 b=lD4HLTQnfy5fVRQLkMPC5JTQYelPeN/M+Iv/zLrH67nyKxmALC3ghqe4NeXazrm5gK8pCt6ANkUFNwR/V8iGnfoEJhsX/RAd7n8ljj8jsnsCyQkVvuRNBc0n85TgOiDlcEVrmxqvDuDbBMWVa/HI5G9urNv8d8OkJCy98zrrBt1N44pLXg+1Fh+QwqgJgXf67qIKhTzrqivCGwZVgI8uJVvA9drfE8BO/D1jsFcNVrtbkKE1BtHl0kBZz+Q1cgZUBIZVYBG2I+bvMUUYAc297eLVvImQdC0llXsGmwoZSFsyhpfiPH0i2TMezVH2I9B10qhWQovrGZZjx8KMPmraUQ==
Received: from AS9PR04CA0107.eurprd04.prod.outlook.com (2603:10a6:20b:50e::19)
 by PA2PR10MB8991.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:420::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 16:35:14 +0000
Received: from DB3PEPF0000885E.eurprd02.prod.outlook.com
 (2603:10a6:20b:50e:cafe::60) by AS9PR04CA0107.outlook.office365.com
 (2603:10a6:20b:50e::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 16:35:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB3PEPF0000885E.mail.protection.outlook.com (10.167.242.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:35:14 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:36:46 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:35:12 +0100
Message-ID: <663ed5d8-975a-418f-a64d-4ab14f64f550@foss.st.com>
Date: Mon, 14 Dec 2026 17:35:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/8] configs: stm32mp25: activate CONFIG_RNG_STM32
To: Patrice Chotard <patrice.chotard@foss.st.com>, Heinrich Schuchardt
 <xypron.glpk@gmx.de>, <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Sughosh Ganu <sughosh.ganu@arm.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?B?TWF4aW1lIE3DqXLDqQ==?= <maxime.mere@foss.st.com>, Gatien Chevallier
 <gatien.chevallier@foss.st.com>, Nicolas Le Bayon
 <nicolas.le.bayon@foss.st.com>
References: <20261127-upstream_stm32_rng-v1-0-b8b4a9fdc8a8@foss.st.com>
 <20261127-upstream_stm32_rng-v1-5-b8b4a9fdc8a8@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261127-upstream_stm32_rng-v1-5-b8b4a9fdc8a8@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885E:EE_|PA2PR10MB8991:EE_
X-MS-Office365-Filtering-Correlation-Id: a9b6df9b-702a-44b4-1227-08df5a003ad0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: +Rh+OPgfGelMBPK8rk8wDKuj/jBq1nV+XwbXr1djQWDwar3lfhcG03lMoCSFqBXg7+0dT7cprUTY9Ft7Y4aFv2kTrZJaD8eOGOXgdyliKhDZ8Q5G+xc6B+ReHwMRzJ7C4wkBmCivLo1T+vdMoBJpMTkKULtPnxb39O63VROchgYu5Jsn5MicYgEiQN/bsXzkhcXPtznNoFg8njD9RIJqmZdhocK88UBXaWIcPk2e+JUbtjZ5f8og+awz/MgHgB2LXfCpHlJBS/7kKwhwQZFwcoDVEm3VtUBs2NAgonDuIj3PpuHep9Ge6z3y0J7g9yixGXSi6FfB/eaLz9A+Lws587i8qQIG86ExxqRcmFRbaCv/s4+vdFtaF/sxDY2PDd0Y0lckM8FcZdgP87dDm03dWI3aJl6YKamYLieMD0VUWuf3StVPezYG59Mk1iQ4r/waN7PawVYIF3tdQENOgr6fCe9/+M5XQ5k5QAzImIUpJG1xq/OSJjLBvHgVwJbkHAO7bbD/FYhvtXAZpS7VD1wAQvXKc5fowYZtNX7EnXzTj6JameYXWbibNnBL09h9vfYvbwfsTv0hbKeOythgf3WoIS4JsezVvTCwCtYLozrL2s9hoTFwZxnihBah+XbJlbrGtFXf76PUIq0KPoRgDLKexzfNcdvWypOi8PUq13iQsfjPZbs7rPzfhJUJ1wjEVvpIDgckouJ04QTfPlsa1oszZA==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: v1+ESseUVY/DWnk9wgTVdVIA6o0Omc5M/KUcopweHPPYsNPCuy0UuodYSnAhxRB2NVoZDPAPAeaU7LKVBq0dq6ui0CUkX+1cIzfEUzSYdC/Q2qsBvQT4WOsIyQM6+BRUaFwNwAdjAjDeQvtcFX+Qu+JviHM6jDau0H0ItanCziqjMI09xcmM0wOAKnoeodIZxusa5eFu7iC/oNtg2hdYOngSb1WWfts1i7TO/D9QauBdWvmoi/Ac0RBdS1pbVr0Upipi+dxYlcRMQwRoCWkgPTUNU5KQIs2THa290Rix9oYxi9D4hmM86kJ24kaa6PNo0jJnhQN5IM4NWkWTQ/oPslArXxECfTwN+lXj3jXjSRKpZg0h+J7f8mXFofKNAkluMjJJSp4bGvcqpi4Kzi6LRin80MVaSrRyr7BPSeNwnaDFMO5UpjA0sV6P/Tcn4sOs
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:35:14.1959 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a9b6df9b-702a-44b4-1227-08df5a003ad0
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF0000885E.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR10MB8991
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
> From: Gatien Chevallier <gatien.chevallier@foss.st.com>
> 
> Activate the support of RNG on STM32MP25 platforms.
> 
> Signed-off-by: Gatien Chevallier <gatien.chevallier@foss.st.com>
> ---
>  configs/stm32mp25_defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/configs/stm32mp25_defconfig b/configs/stm32mp25_defconfig
> index e55ca2e3f0f..aba36e5ce56 100644
> --- a/configs/stm32mp25_defconfig
> +++ b/configs/stm32mp25_defconfig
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


