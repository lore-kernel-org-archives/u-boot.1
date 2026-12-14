Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4F7606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 19:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PuVmOJT9;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Z3sdx9Y/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7E1F080CCB;
	Mon, 14 Dec 2026 19:46:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JrvKCseMdBMR; Mon, 14 Dec 2026 19:45:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B539780CC2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797277559;
	b=orDi14ki/SjmGoO0VRIdBGJ9AWsLHdS2N7C+UAYNQ01S7e0HEFmFzQvQAm/m3yl5fzCe
	 wih81qCjcMR2qoMpCqw1NotrwE3fWV0NAzJZDmQTtmQOcAoWC5IekHwa1e+VdaU01d/Xa
	 AQYk3CAmaYM7yNAaJMgM92yEGA3+6EsuQ6soW1vZz3UPmEYRGCCoUsoC56pHO/yHTZcCe
	 +24NUawLAzjMGVk5mw/b54BpPBtjciU9dbAg3zoEcTOaJ4ejDivFFoUDP6TAGs3cES75T
	 9YbTkPujr+d1R1qqQ/cA5qxrcRZuzGNPhjWS4V5WHMvHvtmDLgHnp192UDaRBGEPU+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797277559;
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
	bh=7u+eA45IGV5lZybih3wdDdOE1sb/DsQNPOnSDHGAGN4=;
	b=NS3uK1+3FHOt0WRcqpjqD6PCOmOyArFwRVUMEKbjyIx0DibxeBGtrSiYOVbtf/Y6mrM4
	 3CR8cN5DDO7M/Soxw1UahPC+kb7bivVpagxbQXpSVrsFmRaQBL4sgSDY5su1JdsCSW1ST
	 pRrWBl1DzcBejbqtxPgCW3UBh3AiiorIsic0Nqjo7mqMJa5EyOhxi0lGFEL4YNHdyc9an
	 W4ET+WQKP3n6fT6sSv4tufyPVofzNQRuSKObbx6Y7RHoOATKp+i4+1cbd8wHd73o5SeMP
	 cqJJAiyoaHI/8ADqLU0eUnSQezmWzEN8DXwz28ICgvoJ51p6BPNNnixr6MtISU8zu2g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797277559;
	bh=7u+eA45IGV5lZybih3wdDdOE1sb/DsQNPOnSDHGAGN4=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PuVmOJT9YnwuL+cU6CANpt/e2/CRBtUegeOB1lBhFoyYYwZ8DCRBzli9UrfAfRd0R
	 pfqcB4GVP2bv8iCtfYcnv/ykamuC5EK/uYMTxEzW3q5gpc8oZAXD6IDEkxnscntNFx
	 mFfNzgxlbhXUWU1uekmVZusfZqYnARbvsUURmdar3/hxJgWvywO+ITfCwBTTgmOZkE
	 Sh2ZmzPSR/f+p5K2Z73Tbuc1LJ59eFXODv6esSPoqjmWGXjUq2/dxguEUC9KKb/LWH
	 TJXoCrrdWBj9dygTnprL4W/F3pOyDn95Gn4Ez5NGYE86vlAobijXraglTd6qUKVK9/
	 s3YZDEyErqeiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B539780CC2;
	Mon, 14 Dec 2026 19:45:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 113D1372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:45:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 02DFC40136
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:45:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id syqqGTVlrBP2 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 19:45:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CA8D740120
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=Z3sdx9Y/
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CA8D740120
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7u+eA45IGV5lZybih3wdDdOE1sb/DsQNPOnSDHGAGN4=;
 b=Z3sdx9Y/b60OCIMpqQq30f9e1jydgK1xQcwiFJFzKT0RFehgXQBu9mwyyYlYX8SUPh191a6VAgQIEeQdij6866fqxSlg67cpkDj28lpH85XeT1za1Y0c9Vy0e99e0uEkcZGL7ZM9zb9DRgQhhB7UEw61u1OgMnqZX7c64IP4rmVHZh3SeH1PvQUYV68s35A/x0SdXW1IJTjI9EgCxw2Ybfj6dp3xNuKyV8o6jRw6azSIS7nYsykOczPrF14Zf9RlLUCRhK1y9eXUHGEyRl/Jp2jWtyeEE2yQDXKrUeNEoFbVNjs0RQTAXFIUoBdJLnMLsIBXbfecUoxpi0c1VbM0sw==
Received: from VI1PR07CA0255.eurprd07.prod.outlook.com (2603:10a6:803:b4::22)
 by GV2PR10MB6282.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:74::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Mon, 14 Dec
 2026 19:45:46 +0000
Received: from MI3PEPF0000849A.eurprd03.prod.outlook.com
 (2603:10a6:803:b4:cafe::9a) by VI1PR07CA0255.outlook.office365.com
 (2603:10a6:803:b4::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Mon, 14
 Dec 2026 19:45:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000849A.mail.protection.outlook.com (10.167.240.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 19:45:46 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:47:08 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:45:45 +0100
Message-ID: <67ef2538-62f5-4e0d-bbdf-a512b4ee348f@foss.st.com>
Date: Mon, 14 Dec 2026 20:45:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] doc: add board documentation for stm32mp2
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Kamil Lulko <kamil.lulko@gmail.com>,
 "Dillon Min" <dillon.minfei@gmail.com>
References: <20261202-upstream_stm32mp2_doc-v1-1-70897bc07169@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261202-upstream_stm32mp2_doc-v1-1-70897bc07169@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000849A:EE_|GV2PR10MB6282:EE_
X-MS-Office365-Filtering-Correlation-Id: 13f90cd8-8fab-455a-adf2-08df5a1ad8c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|22082099003|18002099003|10067099003|261028144727099003|56012099006|261102130727099003|261022105027099003|261021121427099003|261022075727099003|261022113327099003|261026140227099003|261026121527099003|261102123227099003|261021135927099003|261009223027099003|6133799003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: uTDVmMqKFZ42klHTGgMpYoYHvgO8XW5ULsG+3HqWDDaYgM/sMsXmqeF5ZR9eBZv6gJRwK5F5MrudxAe4izI8BEsvsBxiM5EpbDZ/94BBG5kH4dUeu50ww/uTEzTKHEYyGdS21dmgOePK+le9jzfqGkkNr7ZwhgQF3Rqr1OtH/8giOpjZVSafyzIhVPe/wP6gGGs42xYW+QJ2Q24+UnnTERkGgOxy8sqTHpKHvM03M+W3mhqeEOd3gkE2QSbeHVAWUvQpwHYES6Yj0VZPAlWX8iRk4tfqivP63/WigXGVDYG5kAw5F3vzAdaoB5utACt12RKkOy4q8G7V2mtHNcYSYAQrZ4jNZNMqhgewc/TKBTnoCDSMwOc7KLDe/VVey2LtJVEykQDORLHCIGm8XzcutKTHHf67UVHlIg+nFn1SIYZjE5As98i4xH8M3CQ3fifuAy+K7AMss8qO5+Uj7yae6s+A/kfhqXmFaha/syfI0TuUNsyh8JwYou4ZsvfAmYdFHfOcuGIsVmaPoSqYC7YK204RPGjX7f7jfjajk/qXKIdQlRHzl8Q9t7kiQ/jLlpkmbSAWTQbFqLw5+b8ywy+MkgMCpebAj7s8CJ0RXD6Z5+loGYcqStRFmIulQHS/WMim5GnyoJNH0E540RdgWGn7d5XfPSUgDB2iLqsoQkgWACceW/iJJa7kfMvZbmwQXPvu
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102130727099003)(261022105027099003)(261021121427099003)(261022075727099003)(261022113327099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021135927099003)(261009223027099003)(6133799003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iyThWZAga8xuM6Hp97dsrSuNBu5/R/iMAary9HxywzUStapm+Mf1a8zDTdZAqodzp3vx/+3p4FuJvovI6YimwyaQOlvjxE6XZIl/Ml7hvtC2Xkw9cCuquZJhMUWf7lOtCaBjO3qZrfqlJKgm5b8CtfRvNVemzkK/LZWEmaud2O5XNX0O5PP/ShNw+w02LGWAtp9mAgAWi2kNYu/dvMwI4OWpp0mHgMf+OQOQiIa7uDhQatphbijWz31coNJZJZDJG2DCJGxZ1bP9Y0Z8DB5v1ZxztWqA0duyZDWDlmyspZNplbjF1DnoutajUAh2Kosg8/Ae6Zla1qyjHKAg7AJ3pc3+13lMXSvC7p3bxF1sW8uDA7JWSiJWmNoRmqGeNAgnjuVbJb0pYnCDZnZYXrqkshffPwgoNt2CPYi2y2hssZZb5iKn1uZgv9qpli9Y2+Tu
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:45:46.1767 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 13f90cd8-8fab-455a-adf2-08df5a1ad8c0
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000849A.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6282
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

On 12/2/26 09:52, Patrice Chotard wrote:
> Add stm32mp2 board documentation
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  board/st/stm32mp2/README  |   1 +
>  doc/board/st/index.rst    |   1 +
>  doc/board/st/stm32mp2.rst | 587 ++++++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 589 insertions(+)
> 
> diff --git a/board/st/stm32mp2/README b/board/st/stm32mp2/README
> new file mode 100644
> index 00000000000..b9ec3c965db
> --- /dev/null
> +++ b/board/st/stm32mp2/README
> @@ -0,0 +1 @@
> +see doc/board/st/stm32mp2.rst
> diff --git a/doc/board/st/index.rst b/doc/board/st/index.rst
> index 2a8a4ef3b84..4aece52a079 100644
> --- a/doc/board/st/index.rst
> +++ b/doc/board/st/index.rst
> @@ -8,4 +8,5 @@ STMicroelectronics
>  
>     st-dt
>     stm32mp1
> +   stm32mp2
>     stm32_MCU
> diff --git a/doc/board/st/stm32mp2.rst b/doc/board/st/stm32mp2.rst
> new file mode 100644
> index 00000000000..115b1d58cd3
> --- /dev/null
> +++ b/doc/board/st/stm32mp2.rst
> @@ -0,0 +1,587 @@
> +.. SPDX-License-Identifier: GPL-2.0-or-later
> +.. sectionauthor:: Patrice Chotard <patrice.chotard@foss.st.com>
> +
> +STM32MP2xx boards
> +=================

[...]

> +
> +Everything is supported in Linux but U-Boot is limited to the boot device:
> +
> + 1. UART
> + 2. SD card/MMC controller (SDMMC)
> + 3. NAND controller (FMC)
> + 4. NOR controller (OSPI)
> + 5. HyperFlash controller (OSPI)
> + 6. USB controller (USB_STM32_USBH)


minor

boot device (based on DFU) is not USBH but USB OTG DWC3
see ROM code BOOT_SERIAL_USB_OTG = 0x62,


+ 6. USB controller (OTG DWC3)


> + 7. Ethernet controller
> +
> +And the necessary drivers
> +
> + 1. I2C
> + 2. Clock, Reset, Sysreset
> + 3. Fuse (BSEC)
> + 4. OP-TEE
> + 5. ETH
> + 6. USB host
> + 7. WATCHDOG
> + 8. RNG
> + 9. RTC
> +

[...]

> +
> +Build Procedure
> +---------------
> +
> +1. Install the required tools for U-Boot
> +
> +  * install package needed in U-Boot makefile
> +    (libssl-dev, swig, libpython-dev...)
> +
> +  * install ARMv8 toolchain for 64bit Cortex-A (from Linaro,
> +    from SDK for STM32MP25x, or any crosstoolchains from your distribution)
> +    (you can use any gcc cross compiler compatible with U-Boot)
> +
> +2. Set the cross compiler::
> +
> +   # export CROSS_COMPILE=/path/to/toolchain/arm-linux-gnueabi-

# export CROSS_COMPILE=<path/to/arm64/toolchain/bin/>aarch64-none-linux-gnu- ?

> +
> +3. Select the output directory (optional)::

[...]

> ---
> base-commit: 42680af8d15bb49201b298ab5f62058051c13083
> change-id: 20261202-upstream_stm32mp2_doc-096a466c9e9c
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>
> 



