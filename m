Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB293606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CbZwN1HB;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dKn4AQ3p
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8434B8215D;
	Thu, 17 Dec 2026 17:17:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VGIwzUKLs0-c; Thu, 17 Dec 2026 17:17:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CFD5A8212D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797527875;
	b=rTG5bgx/3a/rhgappdXRNuNgfPJZMCozBZpmEmVjj8Geh2jJ4IzW7zJomvr2UjdmXwb5
	 THf8aXPQAnuDjN6JKkZXbtduYuzrlmKj+BVcZowTThEShaiUGboL/9rQ8dlBR3rg18nJ4
	 yYz5Y6hj3s5nVdxwIC9aDrzYMiZgKRX0PSJjlUJBzzL9VpOtiBED1TA/EaVRAfK5X/Ru0
	 Je4OR48TCe+LOzXvAejJUa8K805TsScUCfO2X4OgdJs2ZnOVD5DlTPNJNN0+CZjsdMXNr
	 unJhTV3I8EhKXxqIbaFSjQ1pKQH6vK1Z+kpuW9CVxGTND5VSN73MNZP142gb9848QRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797527875;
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
	bh=NNACupASn7SUMy4KSUfZfCPj4LBrTuXk5483wMiQ9hU=;
	b=XJ0GZOnLRCK2aUiYwkawd6CB/Tui8uh4iImWBweNPyQzGMKLP9T4pKpGXorjeK71cvEB
	 pHYhUijgWTAzdZzylTi/NTTi5LHR/gLSWbv8QbHinualq30R9HJ985eVautyylxwxyIkv
	 TWNFsNAWJ9zostrqhUc55WjRwjOcr4dWNqcGhwm2lTWOLDKEn9pmCynSMrYlG69u4d9Bh
	 NOvtw8qh7CxNEuNaXPoz43QkmnxJTMlNFPEh7gputVCqltEcRkYjDW3/Ese4YLvK2WHel
	 NvYlSEL3n6qXU00XIFqqcirZcJhkCSZA6VNN6MVzYvk+gIOj9O/XLMYiVqICK8A5suQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797527874;
	bh=NNACupASn7SUMy4KSUfZfCPj4LBrTuXk5483wMiQ9hU=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CbZwN1HBv2vh3Co/PUfRpkZgxdMcFBYxI5bYHY8C+ROhq+NAAy25p7fhRfh9Sy18t
	 4FK2qeUhRAVwB04VNV/0EjxSYcPaZyoDLybPGhpVC7DCJm52XK2t4mXHRm8y3EScMb
	 BPy/FD+1nUUhkjJxeqKwBgMWVYb3y93CDaYfhePTl6UYqFLqWZyJX6MqpvhLRRU98n
	 eVXWS5TOlzFoADQHGYTOSPrM3Xof29RsFN9KWsyheclioPQ1GtGZh7PxNX7yr3Vh41
	 YgOVmG9MqlQMG5eHqBPaJL0Ye/xCRt99B8gBpSURW8+aWAFm0xriE6UZgrbrBU/e8i
	 8BIchBsGReqxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFD5A8212D;
	Thu, 17 Dec 2026 17:17:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E5CEB1BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:17:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CC77A60F2D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:17:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2T-Z-mO2Iv49 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:17:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C0E8D60AC9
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
 header.s=selector2 header.b=dKn4AQ3p
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C0E8D60AC9
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NNACupASn7SUMy4KSUfZfCPj4LBrTuXk5483wMiQ9hU=;
 b=dKn4AQ3pWG//rstpl5mPTC1y5w2+wQ1Ame+v8a4unn9VTTo/uO+H3dHKDqo8bvf+Dg+yIgZwYJOVNRX7lY9/GcUokLeB5KE+QtggcIjgA62o56s5jHQZl0GEIYDa7le6nctJxir6/A1EfGD8LiXdM8/F4we6zf8yqYzzWMVnxMZP0L4bP8o9Ze89NyfK1Tw43giKxJfh+YFjbAXJy71BBgeLS7BuSdnutAGlMyrO3graauV5kLiR4TP3XEp9p7iHwN80gjRC9yjpQRL3kMizmgwkC4Oeje07HzLeqMorVaygFJQJvZkLb77Vw/GXqhQhPZGIwPcNKxjmTk0OyPQjqQ==
Received: from DUZPR01CA0340.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b8::13) by DBAPR10MB4137.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:1c5::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Thu, 17 Dec
 2026 17:17:46 +0000
Received: from DU2PEPF00028D12.eurprd03.prod.outlook.com
 (2603:10a6:10:4b8:cafe::4f) by DUZPR01CA0340.outlook.office365.com
 (2603:10a6:10:4b8::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 17:17:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D12.mail.protection.outlook.com (10.167.242.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:17:45 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:18:58 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:17:33 +0100
Message-ID: <46fd3dfc-4027-4131-909d-95aea2a243b0@foss.st.com>
Date: Thu, 17 Dec 2026 18:17:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] pwm: uclass: Check if duty_ns is lower or equal to
 period_ns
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
 <20261217-upstream_pwm_fix-v2-1-aae71f38a9cf@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261217-upstream_pwm_fix-v2-1-aae71f38a9cf@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D12:EE_|DBAPR10MB4137:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a074cb1-dd52-455f-2467-08df5c61aaa5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|82310400026|23010399003|36860700016|7416014|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|261021123027099003|261102123227099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: a9XDmu2k4M9MeiF2A6HYsG0ZwXufSL5nojmNZ+0w36A+Mnx1O6jzkC3+0LwOB3gBsSQaw+fr0HJI6CwTxd55oEnisl1mlB/849l8wQr2EFv7HHvtisPGRedLbTZ0LHJhHmnjz1M1iAumySdY+byXxf+5A/CLPPj31rSj+88elDFxiikrczxIpk80k2WuXxYqRSRISF0tTWAcePMKRNweXmQl8DNi7CLNxjkXXGKn/1vW+c8OQgA9U8AZ/GDbz/N+TKdjZzdHekPahXzSKI8taARYYM5t3DQkW8a5YFPp6aj9Z7WgSNcg4+12ftLzDOMHp5vkUxpONYboyxZiNq2mQns5qKC5D7Tbecw3RjyNS3bX46+e9K/qMbGHYyZ44b2ApxDIVQzs6YS2k6U9O/qdd0gOqgqoi2zs62cPmOek2KBlPpwIQk0XTGn/qVu8QbWHPAciawKUGR0nB/CV6ZFE1LHQe3rxuOURlMjFTQYPACMtLVamw15EhsytaiVTfVI86WXYbNEsqOSSSVVeP38v9vsDUAZ8EsJuBkRBChNhMiQWjn18A/yLa2J1kuJMqiXQiEOZLVq4xqyeuRFISwaUKJJMLO7nZtL1kn77kqEtlYvRHedCKv3plVC6NZqGagZz15IRNVT4sfXQYSCpKyJKQEWZZAZtLKJyY2NYdvFzC+AfOPYLKKUs3noexDHJiwpPZ6g5llGH6HNP7CkXRAK2OQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(7416014)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261021123027099003)(261102123227099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: op6pAH7XSi7q+7mfnhV5BKVBrMycg4GflhiY/SZfltB3rg/WCuwjhdDgsrC9sCyT/PMwfUJEz3J96K21InwlCiy/TlsOHKgcf6+sbbGS2tUq4hYY80jxX57rSM4GSMNusbYNJ1PAbNKUBAQNGEmPHPFKCunA+N5VuxC9VaQ6Yp0EUhpqtzZ5X1TouXTbyuIgq209PKjDqY+W8STzGYAZrkqxWAbogWKFkf7Dj+bpVuiXIX1biXey5WNsRzFRgEkHocAD/ib7nCs9bn6zBxrcO/T5laPaO877Ba9EN60WI9CnGZIiHN2f2hUN6YK7BqOkTRthuukPneJGaiAhu5KsBi+Q/GCZhN13Dlae70zWuAkhvEITbW9oCijlHvCeAA6BndOyvpcU0g3+utWxoIfidlcG0QRXN2zH/wIi+uYQ3+bDcu5esiQLlABGxxuIfJAZ
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:17:45.3309 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a074cb1-dd52-455f-2467-08df5c61aaa5
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D12.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR10MB4137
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

On 12/17/26 15:39, Patrice Chotard wrote:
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

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

