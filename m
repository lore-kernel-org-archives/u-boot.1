Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98849606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vMdm5waV;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hIUo27u8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 003FC60F07;
	Thu, 17 Dec 2026 18:37:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id egEGs3J1wl7m; Thu, 17 Dec 2026 18:37:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD93D6071C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797532676;
	b=ilx79aZTUS9+2rQ/BZwGSTQkelyGaYrbou3YMyFO0L2/9fIfGYrO+ytoNX+1K2Y875oy
	 4O47Tb49UUam1nf1z+sRJYAeYeQ1GSU/HnbNrlcGfzmVUco1hVebcDZyrjThARPZj4Xb/
	 Ob3m6yT9KyYXlVuzj53gAQairNm050MO14wuQPd934hc6l9Lfn7UVEwpnBp1s1llq0lrS
	 5NONoMJViVUfSCO1u8Z8LNiS6f7oEfrPHFECv2k0TnCQobWuwFg97JIEk6tNjpYIkHr4S
	 o7ro9QBot812zIIr3PpaSxJKxf2urchlmwOpevoFvtOSdPpaNtrf0zcNT+80H3L2RBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797532676;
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
	bh=b80eJxrj1EK2oI7Qdk66aCKBBYHksY9fdtl8pqpsB9U=;
	b=DERHGXHmUQLtubN0Zd8d9tJC0ILIAUJwxfjm3fBmqk9KdekN6YhBTpsA/djTN3rY50Zm
	 bYIbuyHAlV6bbc5FR3CWnfq2ZJDTvRqY2WAT8uUz1+2RbUdFVtnjaU54u3QCAnO6UpkMM
	 T6mV9dSMLW0kfbabcZG6l3m3QJ8LNI9aRSN2IvCry6hb3pkeVVLJsjbetVXQAceOeSbQ0
	 IgXn2ZjVQ9vydPPz9t3Z+BBB3u2e952XiRdRLhfYD3H/eZ5BbMkXvLLk7YMxHnvY9m7e/
	 O2REil/SaShGQv7fjlE23L1VHEKsRRae/Xu7y0LJ6hbgpombLJPhf5ShnW7JbvBb9eQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hIUo27u8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797532676;
	bh=b80eJxrj1EK2oI7Qdk66aCKBBYHksY9fdtl8pqpsB9U=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vMdm5waVLBvI9L0jkPiItmPLlWVYcajZfIzR0Kp2twUpaI0ImVvfdmrwOpogqUrUJ
	 nixP9mnjolNjb/2tettdQJeAVgZP8LJWmI+R5Q0vyDSwZfT1H/IfoS+XLaLfeAMXO/
	 e73thFtGo/QtAXTOAu6Pl3j0FHLe5SrDXvkB7lJs4RENgtPxp4hEE/PqKHKRmKlsfv
	 6Gi3xjfrYobh6tL5RIt1HhH7P8e/iJipc4M21wDnIs5wLiD8hB5ekwXXzHoyJTqIdm
	 VhzFWs4ccD3Pqv8A3M/vs/y4ApKHWjKWv1T1nXdCkIAw18NRLqa741rd/08a1Cdq8c
	 yvmBNE+bgLifQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD93D6071C;
	Thu, 17 Dec 2026 18:37:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F2C7111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:37:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 84F8F6071C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:37:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t8KiLxxm4Uhe for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:37:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CA49660665
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=hIUo27u8
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CA49660665
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b80eJxrj1EK2oI7Qdk66aCKBBYHksY9fdtl8pqpsB9U=;
 b=hIUo27u8HdeXsEghZuYPLSdBao0ODTHNmIIqm8cuOPJJoJUyXduB5X6a3tw4bG6aWESd6C9Eez3ZL8WQhOVdBG3n71lalpyIgKDzAvVl8Nu9Z/zsZPu14jP8zLrj0hkR8YfG2MNAciX+BHeTTwOOk43v810Y8E37vXLYAFHonbj9LpyRDLpykS1w+6LuKPwNABvMnlJP4NuvJjyWQbQ1Q0RZXMOgBQXm9tBo2xUTW7vK9EemJPNvk1VkTXxzIImGta+S1q+eJqP20B/wiVj3fQWfw+/1QByycdxkHg/ssWrpJc0tMoTlvAk1Fy7A18IXCZ4EATKhmJu3kBaSlDn9NQ==
Received: from DB8PR06CA0045.eurprd06.prod.outlook.com (2603:10a6:10:120::19)
 by GVXPR10MB8507.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1e2::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Thu, 17 Dec
 2026 18:37:46 +0000
Received: from DB3PEPF00008860.eurprd02.prod.outlook.com
 (2603:10a6:10:120:cafe::9) by DB8PR06CA0045.outlook.office365.com
 (2603:10a6:10:120::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:37:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB3PEPF00008860.mail.protection.outlook.com (10.167.242.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:37:46 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 19:39:21 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 19:37:45 +0100
Message-ID: <80e6f65b-9c65-4279-ba5e-067433826c6b@foss.st.com>
Date: Thu, 17 Dec 2026 19:37:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] spi: stm32_qspi: Fix AARCH64 compilation warning
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261217-upstream_qspi_ospi_fixes-v1-1-12c91093ebac@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261217-upstream_qspi_ospi_fixes-v1-1-12c91093ebac@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB3PEPF00008860:EE_|GVXPR10MB8507:EE_
X-MS-Office365-Filtering-Correlation-Id: d0fa42a3-5c0b-4024-11c0-08df5c6cd82a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|11063799006|261009223027099003|13003099007|22082099003|18002099003|56012099006|261022075727099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: mv3+oC3o94sdfSqmHmgZ9Fl1mBiRHz7KYmsFVj62OcYRoTaTa+Oj5wj92liSy9KcJqfjhkJWfM+shlFoRLgP5wQ1Or84Ia42aY7HdsplcUHRRXvVDowC3htKMNIvIag4E0BvAuUaSiIwlXLstu1lXER/YVDPFqJITtXBHZsTWRMAz8b9pW6kX+9e7t34TFZ+vs4bvRBfNwFbBHKPvQGPRNF5Lxv0TO1v1q8csitnoyP3S9Zh05pSJ0Up/C66oISF1HVqlDWgO/UxG9xSg/D9imfm+NlPME9c/V+ie9m9VLexFavP0KX1/YfEBoSqRAdvafTRdxbFJRNutpC/08B120EJjPXymiQUUJz0r4h8Hc3f43dC3iGMZYBAZxt58uv6UamujeGThWBxQ9qzB8ZD4fXmHWf7zFVNLSvWMNvp01rLXehXJoKgfdSQKnk/d85+28+lIBtEjDJkKsRZ097GyOpM52vr9zpm3ZLV2PdBZaC3GRAzzMo3v2Al5mx1MZUXuc24JddNL1QdGUGi+m7De6RRO2/MnUEntDBPuViEHrfiuRgvHz7spXBEq/u13ZMXn0quaNW3owQwJzIg0xzUwEEEJl3FeVv4AdpmLoBRiQr6KE5HTpLWQ3grzAYcFzGD7TgEYZH3vP5F3M5bM+/w/A==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(11063799006)(261009223027099003)(13003099007)(22082099003)(18002099003)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3W78ojAcWBJ3Yv27Qw9xkUbQJlP3HUcABw1cEs8fBLVqw65XEb3dx6HRC//ftIFC+6LARA/YY8UGgtHgehoPiAGCoSpEQb+1P+l2bgeSHSkkAffI1xFiHU4cHtctM9rhgZdIGfgcyXp7TTh9rdwtBE5tdHR5LuyIe/Y/NxJroRAJHTySWuJ+CPsdbGIn6LmUWwQXHc19ziqfHwiUBDL+Xti76yI1FDWzxEXSPkpnp22Lps4fdRQN9weMAkPufHSKKy24IOtOtrOwHpJbXbIpkQLa5koRaBejZ0gExjQUriVk9C3N3sNfr1GGbhrE8plWtMPFMe/ffI0KHDeO00ZZ/VzoOffPXpSQq1zog44JqFob/iwd+I5aiG54ROzL+SgKCFmr5dTIL6S/G0/O/clMggLCJM22jkdns6SjP+3PBIWD43VjrQK2qY8102MUjQxc
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:37:46.1666 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d0fa42a3-5c0b-4024-11c0-08df5c6cd82a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF00008860.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8507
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

On 12/17/26 09:51, Patrice Chotard wrote:
> From: Patrice Chotard <patrice.chotard@st.com>
> 
> Fix the following warning when building with AARCH64 defconfig :
> 
> ../drivers/spi/stm32_qspi.c:387:22: warning: format ‘%lx’ expects
>  argument of type ‘long unsigned int’, but argument 4 has type
> ‘resource_size_t’ {aka ‘long long unsigned int’} [-Wformat=]
> 
>   387 |    dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<0x%lx>\n",
>       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>   388 |            priv->regs, priv->mm_base, priv->mm_size);
>       |                                       ~~~~~~~~~~~~~
>       |                                           |
>       |                                           resource_size_t
>                                           {aka long long unsigned int}
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@st.com>
> ---
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>

minor: duplicated signoff

> ---
>  drivers/spi/stm32_qspi.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/spi/stm32_qspi.c b/drivers/spi/stm32_qspi.c
> index a02e0999ccb..6a922dd2b54 100644
> --- a/drivers/spi/stm32_qspi.c
> +++ b/drivers/spi/stm32_qspi.c
> @@ -384,7 +384,7 @@ static int stm32_qspi_probe(struct udevice *bus)
>  	if (priv->mm_size > STM32_QSPI_MAX_MMAP_SZ)
>  		return -EINVAL;
>  
> -	dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<0x%lx>\n",
> +	dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<0x%llx>\n",

minor: it is strange to increase the size for AARCH32

mm_size can use "%pa" to be compatible with AARCH32 and AAARCH64
because we have:

 resource_size_t mm_size;
 typedef phys_addr_t resource_size_t;

and 0x can be ommitted with %pa

I propose

	dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<%pa>\n",
		priv->regs, priv->mm_base, &priv->mm_size);


it is supported by U-Boot printf, see also 

https://docs.u-boot.org/en/v2024.01/develop/printf.html

./doc/develop/printf.rst

=> resource_size_t     %pa, see pointers



>  		priv->regs, priv->mm_base, priv->mm_size);
>  
>  	ret = clk_get_by_index(bus, 0, &clk);
> 
> ---
> base-commit: b77681c0951af464cdbeac0e6d9d77f6530dcbd0
> change-id: 20261217-upstream_qspi_ospi_fixes-2025e7033e78
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>
> 

With proposed modification or without..


Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick


