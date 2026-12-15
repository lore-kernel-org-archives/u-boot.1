Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3693F606A322
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hT6BqcAS;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=WXB1TexI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 159538108A;
	Tue, 15 Dec 2026 14:50:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y0TMQTszAHOt; Tue, 15 Dec 2026 14:50:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5FBEF81097
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797346236;
	b=f+TIImhVa4nKlpwEzf+AyL52rcaxH8fwfIrb8eohxUE78LuOhENqr3i2hj2sGZuabe/Q
	 MVLNwoobGrnfZBcgDUBg4XPkQntfmyEl8AAqitb8PIsWUirn2sfgWaI0//XkZC1VHBvDl
	 XfdL+7v5jzJBSNl7k0m1+yt3xwHlHd7SjjhyCAVY8SIBVT646swZGVVYeW48ijzDRW36B
	 nXnm4Qwfl+YK56yNvehA2huxbyagPRkKzK+4oVs5bd90UNlIGze+nR/ADiUL3kHuCx3WZ
	 r+jYFDWF8/zMgoo6K+QOneVCfqbC87FmTfhRcKRBbaI3sjMWugziDbVCON6C0mFsyBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797346236;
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
	bh=gVhH8g5aWYbNhT+bzqyl6VmzLwsMS77KWa2RzrXH3k0=;
	b=L3O9de6FuPqx2TwHuU+7zt9xoBap4J2Chsi/UxK3F2mvuim0IhjqEluasJWpswZDX/R2
	 EAFGI61VppZGd/KF8WDoTluahiQk+7q+Za+kN3RgycN0urFwqAr7zgxlNSUB5h+LeVYov
	 5pNJoJb4wu4v8ZhLG3oZHc/I3qQtyVyNl6kPbmfhNv/081rPRE9m26esOpwQPjWb4Jm2I
	 akopqFwfnYbjKS0PfGKwg97Iac5NfhP/0ULKRmaJh6Z9MfClDLf3mQZLIw751UyoTzpEJ
	 RjEDKWbtl2wW+rhC/y0h1IYy5zGNKmEAd/b8Rc0J0o7jxIqnb6l42MT9mK6FwmHO1hA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797346236;
	bh=gVhH8g5aWYbNhT+bzqyl6VmzLwsMS77KWa2RzrXH3k0=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hT6BqcASd1ARA9TwGoslOO9okytUuV4BlTP4dO939QKfS6v4RLROtlfq6z+S2mfQq
	 KQKEg/8SdestKO48L3abL7o0RsxNJXCm9jMRMygYEf1gig2TdghrsfvHjlIwtDwO0E
	 kfDUGBF2oq3NDFwS1zLb3PupfXD3w+IiyqR+rZdwW+Os7W2Vme4SSONkrUhxkWVX50
	 12dEGhvUvUTtHGSF36K6zzmDiwvrnC66/rA/elo2WjygcEuzqjAYXPrWMSbQXDNFSq
	 DGE1Hj8QWoqlEmPiev6drPetNEIXCPeXkDRFFhQRlUVs3RntCksAcEB6X2fVJ8nrvx
	 2W3RLPpw9rsdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5FBEF81097;
	Tue, 15 Dec 2026 14:50:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A24513C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:50:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2065B40C2A
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:50:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id icOsSlCbv7By for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:50:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3205240B8C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=WXB1TexI
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3205240B8C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gVhH8g5aWYbNhT+bzqyl6VmzLwsMS77KWa2RzrXH3k0=;
 b=WXB1TexIRsEL9xo/f46h4G8+I1kZiknR7GjVrii1honj8wO8laPSKSBU+tYizaOuNnj1FQ1odgrogsMLEqilXdFZlZOG4zHZUGFLYBEIm/J6rdq8Gkgxy8M+ACfjucIfU8Qf5DDP66rF5Zj36uNcA6chmmLdYh+/tNumtfl4SWrvjJrpt20O+jTJ0BzhRubpM71wUw0/POEN/OCwAqm5AOIg2IfKIVkmse3EHgr2JZ/T2dnuZx7M+IUoMEgG1YcTQZsSGjx492xS+winNSBGmt54LGQtXhK+S/tvxj/7KpnYyK062WKiJ/ltKL68NGpmY40CLho4hhIlq6vaLDWTDA==
Received: from BE1P281CA0088.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:78::6) by
 AS2PR10MB7779.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:647::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Tue, 15 Dec
 2026 14:50:20 +0000
Received: from WA1PEPF00009B3C.eurprd05.prod.outlook.com
 (2603:10a6:b10:78:cafe::27) by BE1P281CA0088.outlook.office365.com
 (2603:10a6:b10:78::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Tue, 15
 Dec 2026 14:50:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 WA1PEPF00009B3C.mail.protection.outlook.com (10.167.242.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 14:50:19 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:51:42 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:50:18 +0100
Message-ID: <8e03a551-cab8-4121-89ab-b2758f05e902@foss.st.com>
Date: Tue, 15 Dec 2026 15:50:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: clk-uclass: check parent device UCLASS_CLK before
 retrieving clock pointer
To: <u-boot@lists.u-boot-project.org>
CC: Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Gabriel FERNANDEZ <gabriel.fernandez@st.com>, "Markus Schneider-Pargmann
 (TI)" <msp@baylibre.com>
References: <20261201-upstream_clk_uclass_update-v1-1-328ea7b8ff21@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261201-upstream_clk_uclass_update-v1-1-328ea7b8ff21@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF00009B3C:EE_|AS2PR10MB7779:EE_
X-MS-Office365-Filtering-Correlation-Id: 55707cb9-e824-498d-a414-08df5ababd74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261102123227099003|261022075727099003|261021121427099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: xXu0pmCXxFbZEVWwcFXTfvVhWpagem1ElxWdx/5gn3ewHc1XYKHXjT4Z9ySAVFMhBM1aCTPxagpkoO8QsGOrsVYplzD9QMQngHZNpuUMzMtVW8x15BQtJA2NE7gY2YZ9XY1mVdsBHmfVeD4xVkb4BKHNgJdu24rB+menAzQpRoV0AaAWa7YVZbJ30L2EtPQHfYhZ4ic2V9K49GYp1Y8I1p4M/84eRqi7QXnUZ4zuCYrkL76DV2gSJ/n7Enl1StP5OgL0DRd7St8uTiymcOsO8B8prMqxGXmU3t1zVoz1gsAHuxLvZn5qNno0q/FcrFASMCe3PMVvP7K4E/4CAjaH7Q2OJFUb4DyK+jJLNegBkiSdAl7aDBxLFChQjnB91NDjDKah3C05jSzP11hVre42KQKzFXkQFKwmMimf6I0LQa3nzsd7T9J9mFxo+qKoQ5LtDVnyW+V+kWmoodyvVEMin6AEulnbj+tRILJ3lR8jpqes0z7X5dsrm+a3yOq+KeZckpsypB0PORg7B7LPOKlmpZM7Rgh0CB218+WLp5GFMJfKtn+0lt5ZkKANy1ZZDfdMDnyNs15WKrwPXusK7I/JzRGcrVPXLkEIlsABK/BWKGwIj223ikJGEaP9PSoRIP8tQLFRK7Q7tp2txTBm1NCt2lw1H6xwCodyLPzc9L3fkhkCAQ1uXVdW4w6cOa4p297SmZHdPp6SNYQfyfewVJ7/1w==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261102123227099003)(261022075727099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HpbydxhjjsBQRfM0IZAYUl9LZ09DcKCUPiO8yqR5xXnyFgrhu6Ss0ruq+EelDIkNk7QKquGV7Sat8iBn7IqBPH8wGetL4AVHld5LA6z4rW9rOyVV0f3xJC/P6gHSugXkezNDQt+sqm//XKHe7yNbtpki1JRCoLF9yKFG+ElkURufFWzz17+i5DLVeRG0XwYTKVyVgt6xOC+FaVptEetPSt6OqpLNTBAsAeckZAP5eL4dmIF63DaARxaZShxN8tszd7tkfCEs8JafKS5xv+2P4oCQI+oAccLvWJBiYJmB5HQdolbLKBxeAqHF2zrDd2AEu3Lj2jcVsMoFROcoViZu1hFRSwdbptGBmbFC2NbGIyYOZaVOIQwblObh1FhCKjlMGM8DQH8AIzeMJ36y00VRmwsqKrIAf9BP4lzoiqLh40UA6l2PI3fGxsWrpQiDwenX
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:50:19.7692 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 55707cb9-e824-498d-a414-08df5ababd74
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF00009B3C.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7779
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/26 15:31, Patrice Chotard wrote:
> From: Gabriel FERNANDEZ <gabriel.fernandez@st.com>
> 
> Ensure the parent device is checked for UCLASS_CLK before retrieving its
> clock pointer.
> This fixes missing clocks in the clock dump caused by invalid parent
> devices.
> 
> Signed-off-by: Gabriel FERNANDEZ <gabriel.fernandez@st.com>
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/clk/clk-uclass.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
> index 0069ce9a887..9aafdc8b9e3 100644
> --- a/drivers/clk/clk-uclass.c
> +++ b/drivers/clk/clk-uclass.c
> @@ -517,6 +517,10 @@ struct clk *clk_get_parent(struct clk *clk)
>  	pdev = dev_get_parent(clk->dev);
>  	if (!pdev)
>  		return ERR_PTR(-ENODEV);
> +
> +	if (device_get_uclass_id(pdev) != UCLASS_CLK)
> +		return ERR_PTR(-ENODEV);
> +
>  	pclk = dev_get_clk_ptr(pdev);
>  	if (!pclk)
>  		return ERR_PTR(-ENODEV);
> 
> ---
> base-commit: 42680af8d15bb49201b298ab5f62058051c13083
> change-id: 20261201-upstream_clk_uclass_update-db05b92da8ee
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>

Applied to u-boot-stm32/next

Thanks
Patrice
