Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B584606A33B
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 18:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kKBM8Azq;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fUaEdHFf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6688B4066F;
	Mon, 14 Dec 2026 18:02:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vDEJsRI_usWt; Mon, 14 Dec 2026 18:02:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AF98E4067A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797271367;
	b=HAkcZov3JAjajHi9W2Uf8aUCWQmvgW/W2VIEEodj7MhsLv/PH53lb8K+R1YjZUgG2mqe
	 I9BBRrbVNTsRSdmGbhfIZNLnZdjH6okr3RIenfvaDCTSie3Fiy9+N/mHvDijiZtHWMEN/
	 i/ZwDeIqBTlKednM1dRL2B2GxKbVjF/1aBHgwDTXkv21KTN3ps/Am2jCESznSPWpLVbXp
	 WQ3JPkW11HUZ5BInEv2bJ6U/M1nCvFsWQvsQSGstjSapnziZtYbRfzxFbvuJiiKAsxVyD
	 4RHUcv3ptKban5bEUnu25shq4eik/IhA555Cwe60MHG1bWoryEAFiAPt/TmYnd+07Qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797271367;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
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
	bh=kbnv3T4PkwRRqmZDQtl66BjSah3crVSwmsSuobOnOMk=;
	b=FtUBGbabTSZkQwtm6XNbkLeup/g33ZOV0kFGpEkOxCWjZKZmnJoasnXsAL2DI8/j88CY
	 V71czdCOgEb4sTdbMEfudXoloOM15XkvTh201X39tDL5HBD300fef8/mcoXzPoTnWBFbT
	 rR3IekSjlzMiQHWG13Z9smYo6eDdkyiQ63k0uRB/lbP4NRaZSrfedXg+d6XcRsOYB4RHN
	 Gyyi/ApsJG9HUxC1sRzExlzjfoNAiF2YqTcaT8FXmCt+JOsAW0mhxUbzGzmxaZLOyHZsk
	 K6I/E8P7CESXQn/QHvhDj0VcKw27N8KBhxjtI/snXmPp/s/AP0IOSQV1/nGkQEIrc8Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fUaEdHFf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797271367;
	bh=kbnv3T4PkwRRqmZDQtl66BjSah3crVSwmsSuobOnOMk=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kKBM8Azq4BZE68oelF4i5RnAcrhAFjJmwxDm8syHC+8iab4b7XVu31QgUHga6nSoj
	 3iiGEOYDi9GUoZD6ksdjc6REFRxsWnntICEu5w5AQCbiED8FjxmqUzM4Gg0BS0kVxK
	 /LX2t7ZtbniP3qadRwIYHszd/La8q3ltn+sjOcu/D1edcGRJppa09A4Ksi+AfyZDZ1
	 r0sAKaYDQnIBeIV6T88vLg3jnJLVIEKwcHnuw9tJHuSpjVUQIc/bibxkGI6v4MUGZG
	 2IesB7YUZqII8nZl3PjRlv3noQd0u3LhtbNb2mXnlVID7sq3BmCeyE08yBhx3eD7ix
	 NlR/Ijl2c9C4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AF98E4067A;
	Mon, 14 Dec 2026 18:02:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 70C8AD3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:02:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 56E154067A
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:02:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BmtczKZ4N0_8 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 18:02:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 957374066F
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=fUaEdHFf
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 957374066F
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kbnv3T4PkwRRqmZDQtl66BjSah3crVSwmsSuobOnOMk=;
 b=fUaEdHFfklrfPKwian3YS0dBrgEOTvZgZXifKUKS3OuU1wYQ0vJ0w+Jd8EpXM+0dNVaoOY6tcQeEsY1ozjwTIkj1YkdFI5yWK2JjliA0hH5f7GITqXsyUSeX3P6hlXTX74g8jf3MVilWnNxOHpZ/4UpLe1xBcYbQaucE49QKt9/H4NT+PtO253XEB38xRKFYAXzfheRmNXw/JGflPqfuGlSaVJuOoydHO4OocxtPWAlux/LpBKmzEXtDuNUvzUSxh4OsbXf0ntWmYtPMAUiVj6D/C5VaDWj3EPj+dzn+cYzqEXAlxLht6cLTryQ/76Jyw6lwBUrN3ATR3fqCo60ZFg==
Received: from VI1PR06CA0154.eurprd06.prod.outlook.com (2603:10a6:803:a0::47)
 by GV1PR10MB8442.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1cf::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Mon, 14 Dec
 2026 18:02:37 +0000
Received: from ZR1PEPF0000E6B8.eurprd07.prod.outlook.com
 (2603:10a6:803:a0:cafe::a1) by VI1PR06CA0154.outlook.office365.com
 (2603:10a6:803:a0::47) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 18:02:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 ZR1PEPF0000E6B8.mail.protection.outlook.com (10.167.241.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 18:02:36 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 19:04:09 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 19:02:36 +0100
Message-ID: <33b5e7dd-5afc-4432-a83c-29dc53f7cb8c@foss.st.com>
Date: Mon, 14 Dec 2026 19:02:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: scmi: do not register clock without a name
To: <u-boot@lists.u-boot-project.org>
References: <20261201-upstream_clk_scmi_update-v1-1-1958c7dba537@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261201-upstream_clk_scmi_update-v1-1-1958c7dba537@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6B8:EE_|GV1PR10MB8442:EE_
X-MS-Office365-Filtering-Correlation-Id: 52b32884-3465-4fb1-6899-08df5a0c6f94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|23010399003|1800799024|56012099006|11063799006|6133799003|18002099003|22082099003|261102123227099003|261021123027099003|261009223027099003|261026121527099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: aTa51BncrWNkRdFtHG/zkmeEt8I4StMY8ut6EZkKwINJjvqQyr4HUZ7xCZNcoMc3ECmxo2pqBA7+2JU+mgL0ETmwm+rzCkZVWXB0YsQHMn3f7P9zeWXLtGy1z0Faz7c65B2ejFT21On7iNcN/rpOtBqX/dMcJaes8IpTDQMCqYBZetv7zdwKAHLoc3x+bYvizNSCcbKYYTUkRytjr9IU5smjITFjjgoVZ70tN/b3Wp7SchED40KRfLyxzRAKjFDqwv9GtOHKLVv/5kzFSRhWdSlLgmiT+XfmsxX4/9WVYXi+lCeJTOTqYp1Tl8P3G+RbtIbzVnGQDCgvoV8jX6Q3qjAEi43s+VjVpcn1dvR2b1FOHxSx9H2fcpsl2qtKmhHKHvp0ppsAt2HBe1iZHxNbYUCnT2EGXcUQ/CpOcSf0ijwcPZx/JMJFutqiwxC/4Uj1hUy0YLVb5zlVm54evjsih+VEV8Y0Gkg0D3L/pHp0BRzSNoyYTdQFipmP77uw27Rj7rNsNCkHOs57WxWoC/7+5zcdF9Ti5U9qGo6xUocokYPgiBuAc83bjD5v8V6bxP1YVw9Av51SLiSpre7vXjcKyVGY/DbCqA+UECsCdBmy29djAgHHtPRdWnp3e0SibFLO2Vh3VxSvgf+Okwwib19WbgcLsjdEkJpLbMiCmxOTnYDhhxIzdra/WZOsSMMMx2maSfgDMhpehQzhAeJI7Ywz+A==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(23010399003)(1800799024)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(261009223027099003)(261026121527099003)(261021121427099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oUQdwFHLXjZbJPzToKKHNlsRUXlG/VXA+/xDDHFDxstBX4ViK5QJaYix6pyE9rh451NyNvRe4/GPcN9jsTvj+b2vkA6hT90U5uTE3MNdiwUot8+FxktahqQZdhhZrctizmym0VJWOjQQEXJuDxLnVeBsHsQT1xA91s+QcMq04E48lOKZMoU0E0plC5L94ea4rm7MBXbWDN+hrULP+cG/l2+G9mBWsn9CW/XU3B1ZskzP9r9PMXxxDMpONGr2iqK0PNMr3KOZSqyyXwn03egHuh5HGl6oshkqxpwH+3Aw7sUawixcpM7xG95i/U1ALUdoFL4pFvKEL5+9xnYQYmoUl2l4lfv6I3iNCfaXXz5rZzqGuPPllTOLTN+wleKi6SkPNuLt4OJ9z5Bn8kPta9dDR1FSOiJZdRRO18/c5QbIRCvz7RXXEr47XFCyo742e5mB
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:02:36.7676 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 52b32884-3465-4fb1-6899-08df5a0c6f94
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6B8.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB8442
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

On 12/1/26 15:43, Patrice Chotard wrote:
> From: Valentin Caron <valentin.caron@foss.st.com>
> 
> Avoid to register SCMI clocks with an empty name. Empty name
> signifies that this clock hasn't been exposed to u-boot.

minor "u-boot" => "U-Boot"

but in fact SCMI clocks are exposed to U-Boot and to Linux,

"signifies that this clock hasn't been exposed by SCMI."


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
> 

Alignment of U-Boot behavior with Linux in scmi_clock_info_get()
(as Linux cann't register clock wihtout name).


Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

