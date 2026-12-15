Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7B8606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vYEeIcdp;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=krEpU5Rd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E47A608BF;
	Tue, 15 Dec 2026 14:11:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qgY3zP2QETcK; Tue, 15 Dec 2026 14:10:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B602C60B9F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797343859;
	b=TiHOL39HW5PTBu/FKEj/RUY6VbLaeRT0wUJy2djLeJe3LfiP7XshUksYzRakrEoPWWoc
	 IpeGEt1dzk77iduekEcugEwEP8HHZWQ6ZvofCvpTZoZK3x3p6uvBbziAgvta1mISE60Tk
	 qNtSjgNSwY7MPM8jptE/ezLSPk7h6PZ44WletNzjk9BI+e1Z6A1nSlTO9ms/jeKx8j0x9
	 lP9MDCqFmaTEXJhxUs9JZ9SxqeQK1rE9VTM9hB2lMgxxkerwR7yNoQ/PbmcFE7SGF4aeO
	 apxXts+JthNdn1pqxRwBUknpfXkPruuogEtDnt4LjIEPwkDfJxeSClOu2KGK1uSOhtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797343859;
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
	bh=kSoiNKRemoLZy9s4TE1bEibZCvhFvjBiQNbnwLMeqk0=;
	b=MzECvPuQZ6YuIq6zW86HtOoOEP+otemKMmcZTWXoVgp9DLOBbPD8wdY9AuI3ykP4qvGa
	 hmtd8bymxsaRu4KMp1qg0QPDnlrkGFM1OzOH0WqPlIlDghvXBESEcfArvtTSCHazy+GBV
	 qSJopO/MJCch0m+IbAeJ6ojOLsfXF1O+cTQAIeh8Ztkj9so1N6r+yf1xdjBS76aeEdlfh
	 GBHXPlL6bFcfU0IWR3tngBLZNvHaQ7ZMHVLdPzY8658+YUSnLC3qcuBA0oP4VR1Jbm6Jg
	 wa2XFvJkAOa44GI6Yh3ZItORad3GsCadwP3MmQTQHyCmpUsEbM1ZFUEsYDBCF4DY5Wg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797343859;
	bh=kSoiNKRemoLZy9s4TE1bEibZCvhFvjBiQNbnwLMeqk0=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vYEeIcdpWMPUrNi9wmwWQVvRw8J5jFKfPDll1xuMTd7akqjbOiMHK7qvASJxU3IFp
	 7KJpXw98hVsmAKzOdY/vEXGjo6Tm2jS+Ygo0vi4u2FIPGyYbhkzKPFqqYjVuUKr/AY
	 MmGCtxr4Jx1+HEUmmkV5Isceo5wlvkWUkYkbuDFxkBffJMRrhoYBK/NHdEqQjzadYJ
	 ld2tIv8yRS+af/rTeTe1TtzT8Sp3bC34A0e5oeEJx5QHBEu7uE2ydNTUMMs8iTjF/L
	 EvNnj8Q2kGRDQBU4Xp+5xdC8e4xExUMRSjgK9RFALWQgeV/ErOavEb4rBpLYwfmOXi
	 VGVDYtSTX33IQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B602C60B9F;
	Tue, 15 Dec 2026 14:10:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B335364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:10:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1770740B06
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:10:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RsO4NouNAWlZ for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:10:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C926B40B09
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=krEpU5Rd
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C926B40B09
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:10:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kSoiNKRemoLZy9s4TE1bEibZCvhFvjBiQNbnwLMeqk0=;
 b=krEpU5RdKwnppjhyvwf1WxYc5mAlFdKMcitO4JS/ETXAOBak+7I7rn2rsXcf0ki+3Xc3e8wmL0spHGvWXNToCREECgAkX5r5c4Nl0CCkE+hvo0NM4QUAIAlCDoDjdvcNIdubwf6p86l1HCu1G+jGbRE9QB5YuV88b71ZGt/K9UND9aacJgDc2nmxzTpHJ4rLoSZnh4C3L1Q6JIk4nU1HbBrTBnhh+i5LtGLIRfpyb1BHH/E/2HiT6KT+aIl12Uw9N7rLVhOIPcTqX3EYh8pyM4CWpCdPDkjUzIeQ1i9hM36+aC5etc6+6kV94S9V1JJFR9EgUnIReC08JlfLqLnSkw==
Received: from BEXP281CA0017.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10::27) by
 DB9PR10MB9916.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:601::10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.5; Tue, 15 Dec 2026 14:10:49 +0000
Received: from CPH1EPF0000052F.eurprd05.prod.outlook.com
 (2603:10a6:b10:0:cafe::5a) by BEXP281CA0017.outlook.office365.com
 (2603:10a6:b10::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.3 via Frontend Transport; Tue, 15
 Dec 2026 14:10:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 CPH1EPF0000052F.mail.protection.outlook.com (10.167.241.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 14:10:49 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:12:05 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:10:41 +0100
Message-ID: <eaa55909-65ee-4540-b3b2-9b94ed840055@foss.st.com>
Date: Tue, 15 Dec 2026 15:10:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] mailbox: stm32-ipcc: support ipcc probe without clock
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Michel JAOUEN <michel.jaouen@st.com>
References: <20261127-upstream_stm32-ipcc-c-v1-0-b5e3503ec0cb@foss.st.com>
 <20261127-upstream_stm32-ipcc-c-v1-1-b5e3503ec0cb@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261127-upstream_stm32-ipcc-c-v1-1-b5e3503ec0cb@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052F:EE_|DB9PR10MB9916:EE_
X-MS-Office365-Filtering-Correlation-Id: 8dba1327-5fa0-4cc2-d635-08df5ab53889
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|4143699003|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: EFqp3hTNkEiqdgSoiTn3u1dt+RWkPksonwfOnc4ouuyU+aNsGIBhFQ65cSOxUSepVUVJFRMPik+lEfxKk/HDRuLlqqnH+mWpAjAXtqHa+Z5inYSNammfdzaPyqcb9cdXoexMST0P9O9IIpmvHIM1F4FW3VwpzvsPAr9KnsTOWZJjWUEXLhcqnOcs/1iNBlyKeuClL4CSMKLFI95WlzHmYS7yXWTCL09jTtHAVg0OQxK0VK+FTOTX03DFLFC7ezSFdUgfNIWDHM1VbPD0rw8VLZ2qonh5SMuhR/pJ12ED2T8UcGgxJnIceOCGa9xETd+6qO1DwAkfprGNLQMEvLeGtkr043MzN26XQq+gamA8/ySjaBCqI6FWG28SPE6dsWCOANX9uEaK+ubccUxJ1JqiIJfJPy33ddhWg+BLy3sPpfO+3MeVPoxC2L+PACvwuR+hI3NDajc1oaNqXlaO7n9CVaJ/RVFAQjrOFbqoy2+Qh1b3Jdp+7cjMlGsaMQRa/xIuMszZELyoOKWdAgr/BOgTpxZymBfPZ41H4c79HbkR8BwYT8k+yGhAAAJOapLp6fOhpyo0ocZJMYrVRL6s5o+HpwAxnK/rLGAX1hg2O1D/5wgqRulTGmhgC38zqIv0H7CunEDLS9E32sqOg9MqbzYXQRtVG+5yYwogWJdSDW3oAEjd9XzELoWlqCBRD9o67Qp0V8Fs3And6TnwMEiPGtKdsQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(4143699003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jjY5mqGYkX6ATcIJ79ILxF2HYaE9oQbjIjRfUVZ78D1zz5aYzCo3qzZQMkEp408V73hvXexJyQfk616+hLBsUQ94MtpSlc6683NymFdTuZlTJoYtcUoX4QVOmH+ET2jPvlmKtph1G+5MOmzhijEDHGuxovcu8XNDHEmseMATJUx3GNpTTEXHuH4setgO/1ySEvidz2cEhYaj+kPARsBGsOikzkz1fuVxzznoKlbNMUG7Y9G2VdKIVDXDGLTNQwJU6IMvxlKETM/Y9q5HnRdSM5x3/R0r2kn8OQFsA2itP2Fe60XNJNXgobbIA763tIuLMCms6+RJvw8sGxzGsr95FVD3Q16ghmbZ5GBmhadn8+TPITAbx6NSPDQTZh6Zwk4/zaPre2UObiAkkVDOzh41JFzyjHdEmlHLi0hYuD00mVXIwjRzHbTLr6zPkxwiFsew
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:10:49.3173 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dba1327-5fa0-4cc2-d635-08df5ab53889
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000052F.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB9916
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



On 11/27/26 17:57, Patrice Chotard wrote:
> From: Michel JAOUEN <michel.jaouen@st.com>
> 
> Since ipcc is used for scmi clock service in m33td flavor,
> add ipcc support without clock.
> 
> Signed-off-by: Michel JAOUEN <michel.jaouen@st.com>
> ---
>  drivers/mailbox/stm32-ipcc.c | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/mailbox/stm32-ipcc.c b/drivers/mailbox/stm32-ipcc.c
> index 49f7795b3cd..b38c4c393bb 100644
> --- a/drivers/mailbox/stm32-ipcc.c
> +++ b/drivers/mailbox/stm32-ipcc.c
> @@ -102,7 +102,7 @@ static int stm32_ipcc_probe(struct udevice *dev)
>  {
>  	struct stm32_ipcc *ipcc = dev_get_priv(dev);
>  	fdt_addr_t addr;
> -	struct clk clk;
> +	struct clk *clk;
>  	int ret;
>  
>  	dev_dbg(dev, "\n");
> @@ -126,14 +126,17 @@ static int stm32_ipcc_probe(struct udevice *dev)
>  	}
>  
>  	ipcc->reg_proc = ipcc->reg_base + ipcc->proc_id * IPCC_PROC_OFFST;
> -
> -	ret = clk_get_by_index(dev, 0, &clk);
> +	/*  Check if clocks is present, since clock is not present in m33td flavor */
> +	clk = devm_clk_get_optional(dev, NULL);
> +	ret = IS_ERR(clk);
>  	if (ret)
>  		return ret;
>  
> -	ret = clk_enable(&clk);
> -	if (ret)
> -		return ret;
> +	if (clk) {
> +		ret = clk_enable(clk);
> +		if (ret)
> +			return ret;
> +	}
>  
>  	/* get channel number */
>  	ipcc->n_chans = readl(ipcc->reg_base + IPCC_HWCFGR);
> 

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
Patrice
