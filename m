Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15514606A33C
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I0+rg7I6;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=H2rumiSf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 57B2740C31;
	Thu, 17 Dec 2026 17:13:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BGFXDd6OvqwV; Thu, 17 Dec 2026 17:13:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 42B1840BD4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797527589;
	b=npjqKTLTFTImIkRuc0e7b1Eb+7aFVGHQf7s/7auSOMgYixy+HmtWuoCLcmrCKeT8uUrZ
	 tDAh/DmiyJ8aLe4RYu6v72JIaohq1PZp+MpNKNh8aKOmcgBe7L2i1SF9JgkX9XPp6IOaB
	 9KKpdcsVzrTJsjjbGjCmf6fksYOJtxS4oMpB8UfQxUxaQnzPNYAHrUvqKQcdC8Uqnwfxj
	 UVjkE8qkPKeDd/cTKw6TaY3FRnRtp3igCtHYTP64ML7SgW552JTwn+9SA+zIKq5uhyvuF
	 5UyJIXUKiJ96o0lwQQW7izwHWqxd+Cq4h/E+WGn95di7rZNAvgGrQPyadmYEttV3P5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797527589;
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
	bh=Q6KyQrOP7cmPAWRswQSaNb7H7/O1MtIWui1fZ3misHM=;
	b=SXwG2ixDNo+01gN9mXi8oc3dB/hNn4LhbZG+Cr0JaOmtoPspZz4U/N/h9bVcGh6Up2nt
	 VEKGo5VoR1+gOFGxXnbPRZSXKmsrOBDN3W4Ss+P9VZ9GaypvsnO7h65WEcbinIjQ42d/m
	 oLen6OqJR8mNsCxTbig/UlpAHC0H5oldsZDP8QsXiKPJJZNaKYUJMoBrMK8u21EhTEbwi
	 Wr5MSZzl7BzdMJTedAZptPQ1lRTkzwFi9Xqy3YWzm4OVjTgTikPanFP5/Cz8mP7LLE/3d
	 RITS0bgT3YnGQD0cyEFGzgebczOKK91Q58MO4F9Cxr15ip5U6cJOvPL11Cdxfpr0Gsg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797527589;
	bh=Q6KyQrOP7cmPAWRswQSaNb7H7/O1MtIWui1fZ3misHM=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I0+rg7I6A98+7OGtm2idIb7yTBy6SxDcNfaGzFUA2fYa7g7D5dj4SrthyzK2em4i/
	 y4WCrWB+Bvycwfg4/Xnbz8xnZsnCJXA65m25Wzmomm5BvFujxio9bF0Y8MuL53o1SQ
	 +vNkHDuoe/b7DzuZqGBQeYE5AsoE+LquZdI4ch1Z62jYSUz54aiyunuzaqL8GTHisV
	 OnbFzObZBv2y8dVhGdW/TaSzqBGvNpzWWZetnFpapmq4c3KNpZ+IVAD0IYfDIUagV7
	 Cthw0Em4qdltQW69l7mD2lceQBVPwA+0Is+4/93kfv3TY7M1VgnYZnVPDZ+kguQuPL
	 T5ASWd4ERiMFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 42B1840BD4;
	Thu, 17 Dec 2026 17:13:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 083661BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:13:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ED56E40CAD
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:13:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qS2FACflWI89 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:13:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CA24A4020B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=H2rumiSf
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CA24A4020B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:13:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q6KyQrOP7cmPAWRswQSaNb7H7/O1MtIWui1fZ3misHM=;
 b=H2rumiSfKhFussNjUdf+xDBI06dfof2A7C182XcuZnIwIuUOWgOX8yMbBPuu7ZQMWW1Q9CLwc+ejl0uPjB+f3YjBGGw/SoyjpDhnNrHnA8PApgoAHdrOQGJBxYyX0lvy1btfq2XAcNblgtjgFl97/z14XBub/Zg1e6wY6SZOkvz64l7T5j5832lJrUHuLt9IFphjjMfzSojjCTqUR8wpQrLJ4khSEchgnMZlo3k4uc6mhLFlZI3DrgKkwckFccpSa9wHkpu5+Mxqq5Pbtiv/d1zz5MY7gngp6KxADTEX1x6hczC8DGBRb2L4VQckZd/2yp8LnrsFbvlGPZuj2b5+LQ==
Received: from PA1PEPF0019A2AE.FRAP264.PROD.OUTLOOK.COM (2603:10a6:108:1::8d5)
 by AS4PR10MB6183.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:58a::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 17:12:58 +0000
Received: from ZR1PEPF0000E6AF.eurprd05.prod.outlook.com (2603:10a6:918::156)
 by PA1PEPF0019A2AE.outlook.office365.com (2603:10a6:108:1::8d5) with
 Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.11 via Frontend Transport; Thu, 17 Dec 2026 17:12:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E6AF.mail.protection.outlook.com (10.167.241.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:12:58 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:13:51 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:12:26 +0100
Message-ID: <c9b73d6d-c1b8-4026-b8ac-066b8100ff81@foss.st.com>
Date: Thu, 17 Dec 2026 18:12:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gpio: stmfx: Fix stmfx_gpio_set_flags()
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Cheick TRAORE <cheick.traore-ext@st.com>
References: <20261217-upstream_pinctrl_stmfx-v1-1-0df1c4d7d486@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261217-upstream_pinctrl_stmfx-v1-1-0df1c4d7d486@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6AF:EE_|AS4PR10MB6183:EE_
X-MS-Office365-Filtering-Correlation-Id: 54308258-5853-4b8c-c659-08df5c60ff7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|11063799006|261009223027099003|3023799007|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: uFAAbs+LGndjlnh/qmqtxgJlOl6P0EXKPdQKAmMor3RevW7C04JUyAZfZBB6vpji0aWJ9iLk6/QatYBmTW//Z2SrEzvpOSXHwrBcb3pwavm1rdGTjzDJTK++7AG/oyvfcxEb3RsCfnvReaLPNJo7yp+uCh9YubDo4/e0+7k/SWZLiBK2gZeiQfkkpPU/sw5KybPFvWIqkQEmuNSFk1BLv8EMriBeImJ4G9W5FOCX0/L6G7/OeMPe/f3dMJqPDrt13KCAW3Vwz5RcENIemBZmNGisGmRmQ/awebQPKbeozakULDNhwuuX0WEHDbBE9p3D5Dnv6gtzTBAGQzuQerki0Iwz4wzRSNfvFyeg0+eoZAaAFt0Tem4dukGwppo3XV5mmRP3obuiZQ5jlRQjZK61PrndSosPLneVJqlhtnJPL+jzZnYF6+Auxzr0OJhQUEHeciHMLq/eMwrQO/Z6GAzpNqHEMszl7I6gNUeRLQWGuuG/3XwaKUw6DnVGrt7zzEI1+dRY0IoVB8Lh65k/8LILeed3Bmb7ZW2ZFVBWc3rJdoojpPxxd2IsPst6VOipW5nBZKh+BCzX5a/DinJNPW1sayKT47jOkbsug6Cb98VgBLaAvoRkq12tBsYvVbDE+0/Hngn8oxfxFLoUoGGOdGzTbw==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: U6K0qA+DvRHQNOFK63xxaoFGicf46TSOQf61rH35i8LhOYafaHSSBpbKST9JPQT3v4PQxOxTBIEiOjVEfIZynKBAKa4uCk9pGSvb35qJRDEk9rFyOS3Ph8hiImz4W3OIY/qjRaLPs1fcjzGDOHZ3JAaZVIsQkWwTxqR9G9NU7mCa+ihjwFksLYdsN/xMsyVN9+4sDclAwUv+oTXGKIn2A+yWEOgMnXkQLYzFgCll05Vidnuu+RHSJI975OaHvOOxU4JO8S/fwRueK+UZ4bdFKtXRSWTOM6MbtOE9uAqJCwOIifEGq8kwDUBKJ0J0d43LW5xjLZPhS9TAI99Jwj3ZzGwMj6Py2ZiIzOVr9AauJk8QRTbz3NHhfbSWi5MdebY0h3rCecb3EmqJ8ruImP/dZlHdnP6ljEw0Mqj9T/5yCURttTBeO5Kh/2dFZQ71yYwk
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:12:58.2575 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 54308258-5853-4b8c-c659-08df5c60ff7c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6AF.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB6183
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

On 12/17/26 17:39, Patrice Chotard wrote:
> From: Cheick TRAORE <cheick.traore-ext@st.com>
> 
> Set the correct value for open_drain and push_pull modes.
> 
> Fixes: 22b3fe4224a9 ("gpio: stmfx: add ops set_dir_flag")
> Signed-off-by: Cheick TRAORE <cheick.traore-ext@st.com>
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/pinctrl/pinctrl-stmfx.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pinctrl/pinctrl-stmfx.c b/drivers/pinctrl/pinctrl-stmfx.c
> index 0d5778faef9..0ed0b38276d 100644
> --- a/drivers/pinctrl/pinctrl-stmfx.c
> +++ b/drivers/pinctrl/pinctrl-stmfx.c
> @@ -177,9 +177,9 @@ static int stmfx_gpio_set_flags(struct udevice *dev, unsigned int offset,
>  		if (flags & GPIOD_OPEN_SOURCE)
>  			return -ENOTSUPP;
>  		if (flags & GPIOD_OPEN_DRAIN)
> -			ret = stmfx_conf_set_type(dev, offset, 0);
> -		else /* PUSH-PULL */
>  			ret = stmfx_conf_set_type(dev, offset, 1);
> +		else /* PUSH-PULL */
> +			ret = stmfx_conf_set_type(dev, offset, 0);
>  		if (ret)
>  			return ret;
>  		ret = stmfx_gpio_direction_output(dev, offset, value);
> 
> ---
> base-commit: 712d0bbff4b2207016df51e061209bb59ebbf5e1
> change-id: 20261217-upstream_pinctrl_stmfx-90e1f80875a2
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>
> 

Aligned with Linux kernel patch
https://lore.kernel.org/r/1564053416-32192-1-git-send-email-amelie.delaunay@st.com

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick
