Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C8E606A334
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GOeVNvDF;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=oo3JMA65
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CFAEA6079F;
	Tue, 15 Dec 2026 09:01:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sM-zLr_6x-jE; Tue, 15 Dec 2026 09:01:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 20C65606A7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797325260;
	b=DF8aXaGP5HwxjvGaPVF+jhoWT4sbEDJluLX9XYDy9EP8Cky7YpnqzkN3NKHpLYsh5+2C
	 XRVD7RK9REF4cw3ARz8vFzkraB1m+9w/PLR240WFRE/xLlS9IeuI5eGyq1gUhK4c8Jcc8
	 N/39pcxTwsgNf9mAEivKHa/cpJWthSiqUc8qVJ9eekCV1f1iUZBGGtSlFx8CUtJyt0i6g
	 j8ZiSpet1CcX4E39RCY4q8LajK7N4RWmhRkJ2gcDWz16JN/5ttrv02Jt6XBmKjZNaaenE
	 WDcXra3OPqousodcyxQcYzSmZg8kaHTT+mAK6gn2/rqDtGNP2Qkp0bF186pVfC2d0vQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797325260;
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
	bh=8whOPl7V61EqOOyZC93dWBeKXt/OKEP8+pzEUCb3YvE=;
	b=fZxWY8DAO2mJ+z0iT+J3g86oGWnA9KMZmiEUr7sWIn2NEJA4Z4cpKtbykz0KYuE9QzUV
	 qoFbA/Q4UWbLqWVNSpeOQ15eRL9/7yS3zUFq7b81FNFOwandsEWuQ7EHMUeqIOFELhERt
	 TdOOgIewOz4Wyn8Vmbi6VlnqepfV5hFBbCKtBB3btKTs7AF0pzC/BXNINO5dob6C3uGsB
	 qEukDOawEV4AzVZcCeArHL3DQKQplZ4ucKPjiMPa2mdSYUdxK9hdZ0J+oCPb/4xfBLQ6e
	 uhfAEQTTFZ+/JIK13LOLT4YwaWUA+IfqEmFHOzO5K4wO3QuHvinY9rDx1hyDb9QWbPw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797325260;
	bh=8whOPl7V61EqOOyZC93dWBeKXt/OKEP8+pzEUCb3YvE=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GOeVNvDFYISE+4QjaxXLju/LZL+oGRYZStlhOCUoB2KuZ666XwEg+PG/0VL1Ww4pe
	 eoRQnTPNwxkH0bYQgUgm8DmyfGKfSI8KFbj6baSGQMs/h3ShS3WRUx7D1AZ/zr5tcf
	 KEUkZnr/DgA30kYU712UdiQPkrwzDwk3FyJJJIwdPRXboAsJjGkpVR8pD+7jFh6Nb1
	 yTg1UN9i0uh/vnyYrN58qY19QU410bkxJx3i2dhxZLHgzKfTOKOTnumPIhBQ0PDpE5
	 KAyV23BKD3szIzaapvE2lQtJY4+4Npb7m5VcaEUIAYtlpFNxdXcC/lMKXA+F0a+rZy
	 jpzOC7YKathVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 20C65606A7;
	Tue, 15 Dec 2026 09:01:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C0AD25C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:00:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8E1D240629
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:00:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s4MsPjwi8ifw for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:00:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C020540603
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=oo3JMA65
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C020540603
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8whOPl7V61EqOOyZC93dWBeKXt/OKEP8+pzEUCb3YvE=;
 b=oo3JMA65Padwmsa3WpfacoR+PZJ8CxNAB2WU6u01bjCXL4LID/X84SAYBw3koDZM9iwX6vh/+A9mM/CE6OOHJ8+ICajTK9sNKIrKzmEP4bcGYPlMYbiSiq9xu1UlcHN5a7zQalxpzAcPNF7TF+HGoUWXzvqEgWOBTyvwYEyqBbP7eTzIKkigM8Ebich1sEM+O7lgBftsyTKICcQ72mpvVLpNdq8vJQQLlCVzyLBEWGyQ+Hb9+3CtIKrfFm9hW/nR+hs6/R34Vn/1z8QNpsYquWXdaIOy7iwSjyoN7X0hTsdEgLN8R3yDGSAISaiV8tTox9aaSkeoy+JrUXRvGTJh2A==
Received: from AS4P251CA0008.EURP251.PROD.OUTLOOK.COM (2603:10a6:20b:5d2::16)
 by GV2PR10MB9655.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:300::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 09:00:53 +0000
Received: from AMS0EPF0000056B.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d2:cafe::5a) by AS4P251CA0008.outlook.office365.com
 (2603:10a6:20b:5d2::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 09:00:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS0EPF0000056B.mail.protection.outlook.com (10.167.242.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:00:52 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:01:59 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:00:36 +0100
Message-ID: <dea568cd-b002-4460-99d7-f415c125477d@foss.st.com>
Date: Tue, 15 Dec 2026 10:00:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/10] configs: stm32: enable SYSCON for
 stm32f769-disco_spl
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
 <20261209-upstream_enable_syscon_for_mcus-v1-3-f0c23b9902ec@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261209-upstream_enable_syscon_for_mcus-v1-3-f0c23b9902ec@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS0EPF0000056B:EE_|GV2PR10MB9655:EE_
X-MS-Office365-Filtering-Correlation-Id: 82fde71a-593e-4037-3101-08df5a89ebef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|1800799024|23010399003|11063799006|4143699003|56012099006|18002099003|22082099003|10067099003|261021121427099003|261026121527099003|261009223027099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: yNtd7/gZCOqJlmQA20IfD7D4Z0aQj0cGkP3lmD2/lWmkHyTL1TphwY2v9gsgLLE5B6kl4fIE9+pYDNFG+DEp+Fn+xKoMDCZ4+a+m1J8swkOhsSbA4U0tjrFu1jTYTUX8lVB0ofuvjN3Hu3RuYmDoaqm48qu42lKYBJ3IZujINOPOJPiYkNbnS7OTnsrxqSmd5/PVsLn44VQuqID1ddcxG+kS0sGeABc8xg+emTwEMFt9XDItsaxJH06HgIuzaeN1Rsm+UQB8PlU1+n3CtKNVCZL7QgZuDFcIq1JR8Co/U+HbA7YyEi6UoJQH4qndZZh1YKQNnolWby2FXJ89Msh7AqS8570uPnz0DF0t9Z80Tea20tSiKWJWYcGmx7OOfoRIjNGi4902FNgnxTapwIYrY7XOD0L1fFY1/VrjkTKlFrWcSi0jftR9QYZfqxp4VJQsjLt+a2D7vA9woWt7DyXXbUx2OvI/sjwBljcLdmamez35lWuauRzPC9FqDGxuVmDowtogLKPxm4U6BiQb0us+IHdK9e0Ol8mQdwwrgwS1rMtQmZ5uHDNUFklrIkMchGIE31WQ8LJG2dU7pgUokC2bRcf1SeEVwVaLBZXZJOBL5M0TLMwLb4CSf4oV0SrcatOA8TjCCachIOatFMS4cVbZSXbGM6bY14YgWvgfhO0g9D03sDKKE4DFv31WAUQCTfYBfAfOsS3Mol704Xwmsv5kWw==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026121527099003)(261009223027099003)(261021123027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: bPLMKk/OyY7YaSlsOvv3cPBniu5PG+AjkOyCcpuimWEiK7uJMAAMz6IW3r3NvUzFLPfIW2CRly4M+ZmRXP73CNtKkJf43soHwXwPENVbRsYOgNhcqoXIS+rn8MU3/OZyptrxKfYqplEdoiv3d0Sua2BITmZnkps7ijsfmj5qav7/1dBmjmSScZ+1hc9voXQ6nWyO/fIgHDaLE5n33Z7juKy8fYmX+D4ufhqQdykb8JR021rzZh4nfAsmjZubYf01fj/r42psc69lWpMrhXw5thcFBl17kkO8sDwtrlQsucuZdMiW2h5fI5/S0Nhb+3CsmGBuWyxXhZpznlcX7ZJEqXVvrDgSSXYhRkyvhPseUMip9H4ru8lRBFEx8utADiLjIXwajsCRrcZzpX7ozC2l3LUr1W+k+khM2tU5g0w4o3li+GJva8Ek/0Xo9ZP/ExES
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:00:52.4391 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 82fde71a-593e-4037-3101-08df5a89ebef
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS0EPF0000056B.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB9655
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

On 12/9/26 17:22, Patrice Chotard wrote:
> Enable SYSCON flag to prepare the ground before pixel clock source
> selection update in stm32_ltdc.c.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  configs/stm32f769-disco_spl_defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/configs/stm32f769-disco_spl_defconfig b/configs/stm32f769-disco_spl_defconfig
> index 0f350e7b1eb..11c22798aa1 100644
> --- a/configs/stm32f769-disco_spl_defconfig
> +++ b/configs/stm32f769-disco_spl_defconfig
> @@ -58,6 +58,7 @@ CONFIG_NETCONSOLE=y
>  CONFIG_NET_RANDOM_ETHADDR=y
>  CONFIG_SPL_DM=y
>  CONFIG_SPL_DM_SEQ_ALIAS=y
> +CONFIG_SYSCON=y
>  CONFIG_SPL_OF_TRANSLATE=y
>  CONFIG_SPL_CLK=y
>  CONFIG_ARM_PL180_MMCI=y
> 

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

