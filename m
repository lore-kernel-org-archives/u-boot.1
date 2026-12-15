Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88BD606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xYyalXcy;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=VaOv0kYm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B72906079F;
	Tue, 15 Dec 2026 09:44:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dQEDjwFzuDG2; Tue, 15 Dec 2026 09:44:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 76CA060649
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797327845;
	b=sOf8uDd+E+V+6Lf17WmERgqmKZE9ykfv/+DB0l0pukX6jzsRPraf7hA5l48LFvdzB5k4
	 IQ88o+/meybbye0YmoHM1UVT2sWvFipzgWk/P/wTgsBRULOdZ2doK8KcTyFRLIenxXVO7
	 JYZlKi1Jw1LWtMfu+0fGxWGsuDn20xMUD2udLnDSqBl3uhH1zhyEMMVCUHwB4PBtK1hsv
	 XgNf2f6BJn1+yw1AXyiUkfbRRwYE79H28krnFeaVcttc+0zrRzMuPqU1rDn6IIWZImAsu
	 6HJkNpbqAuKbmSeLMxGoel6kq14uMwWu9j13DvN/u568VVUltESPRYDlBJhs0Px3/og==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797327845;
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
	bh=n+BEYwsWcqWvjTjt8KCDIvaREW+PeCgJv/0OOk67x9s=;
	b=Hqwh8INAruOyyutxRmYu5I4NYcSS4nzdAdnZzVIa0oBZsQ+mtTgmxQpvWTm1QlTQE78J
	 MhHd9pJEEVEeaVq9mkrEBUgeD/abpi+S6mza9vw9kCtSCKEvnilJlp1NN36H53dfHCCPn
	 061mZOIYqW8DjKFiCHMUj6d44YxgUEW6L3wCHYL00qm96vpVsFw4NfmStWY7S2oKget5A
	 Cb3lqZio6A6mqbvQ8yXw8x7JXALds97JNVR0AUSBtzNJR9JjjiwOB8eKVbPIsAlIFp7eJ
	 VXvWnYrdO65oDJhGD2zFV5exkJeCvfLA5Hl4r4EQ3q18WJotJ7J64wC+shrUl1hcAbw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797327845;
	bh=n+BEYwsWcqWvjTjt8KCDIvaREW+PeCgJv/0OOk67x9s=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xYyalXcyZDhh0rBq3vRM52q34jJbgExjpEfB848oPe1EX2vdi0m8+7u+nWAlbHsMA
	 ymvNcx2o2dDU2a+d2Cc3eWTaMUErZSPmK9f/Sc8OG/DmAreRigVQfkeQtAZvP9+X8r
	 xkA89aTqWDTRswJAKWlMSCnBvK1xxQaENaq7MkA7keUMRGbgwTxCHr0x2cdd5xoU6l
	 5dzQLJPiFcbsMfx63aAt769kAtusonjOM0s4wJCwqQJk0rL/6Lg6zpz0/XR47/j9Ng
	 vZ9DvB7q6JdhGEkOgo3S4Fp0ekqjijmj9ViWeuSljKcFsarfcvMMuhBYHZJCLxMqe6
	 Qr8Ez+DAnrvBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76CA060649;
	Tue, 15 Dec 2026 09:44:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E8C2513C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:44:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CECC4400FC
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:44:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eoe2N8IdYN_d for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:44:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B98C440042
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=VaOv0kYm
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B98C440042
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n+BEYwsWcqWvjTjt8KCDIvaREW+PeCgJv/0OOk67x9s=;
 b=VaOv0kYm2b/uoLU/M76RTMO/iRQtbsjcErsr4aL0NCD24xiTgr/q9lT+IokbLlGfVVAoJIqoYP84APhcMf+lXUkr3d+1ckEDpqJzWBdy+mezCo4fQ9vAO2ZC4ayN+dQ1zxBG2weuL8kI9rsUwxNRIJ1xJrfoXj/RTJNl1RydpdKDM3kWrRfzxZcHlV0DjQfvf2c/mubCgcsoqjDouoCJobabEzSCFS2yIirWR06PwfJnkLw0HwRISyt1goSyqhawW+wl32Nm+fqmiGYmh7n5U/M6wFuemKZkVhu/j3MFV449MZduoBzRg7q51KkNw5dVG08gyZC7QakAP05cjej7dg==
Received: from DU2PR04CA0023.eurprd04.prod.outlook.com (2603:10a6:10:3b::28)
 by DU0PR10MB6851.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:47e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Tue, 15 Dec
 2026 09:43:51 +0000
Received: from DU2PEPF00028D01.eurprd03.prod.outlook.com
 (2603:10a6:10:3b:cafe::30) by DU2PR04CA0023.outlook.office365.com
 (2603:10a6:10:3b::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 09:43:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D01.mail.protection.outlook.com (10.167.242.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:43:48 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:45:10 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:43:47 +0100
Message-ID: <8daf574c-8cf4-4d83-9d3e-8743270d4e59@foss.st.com>
Date: Tue, 15 Dec 2026 10:43:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 10/10] configs: stm32: resync stm32f769-disco_spl_defconfig
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
 <20261209-upstream_enable_syscon_for_mcus-v1-10-f0c23b9902ec@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261209-upstream_enable_syscon_for_mcus-v1-10-f0c23b9902ec@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D01:EE_|DU0PR10MB6851:EE_
X-MS-Office365-Filtering-Correlation-Id: 051154b9-7c25-4597-ed48-08df5a8feb7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261021123027099003|261021121427099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: ehZc2sFQSWc9IZpH5LRGkbKxH1rvXlwJQDIHP7cRjyot2lXXcFN9972R0owJCyre53PGIIhKYy1w/kfl9cMRXDTN7EF23UrtAT2sMtbO1hMz/DwBgZXkDQtqdqCcPwG+npiz0wuEVj5v/nivcAiWDQAPlNS9rqnNimIPj/5xaKJJ33cNxG8/ukjFn+hiQg2mhh5kUQ/oS4L+S8qmaS+hY4U9bBcRpw+t57ixjFC11ZWhSzko8q324FhOetYPQFymYRtjkRzplv98jD5CSoHl3TtKioYG2rNYobtP5VaOQT5FbzyfANjaSdjRUyUVQetytiexbroVPxiHR22ZSbGYy+J89gRKO1Am9kbqdLlHpogTUrdz14VzCqw6H1mBk0XW6GcCHlnjatg1mTXO8resAa0CtmVWJL6hk14dXOm9UIQdbMk/4NrwHQvJd2pbcexM2AYjwILC3EC5kugB3/HeTmo4gPuatYOsQId181YxnGTthPE6CsyT2QhW0J/LZLq1HMBSo27lAG+rZvt3NDZFQ8rOEpN8Wfs6Z+rr8m1Qxx0b/dlGHNvE9QHNmGThdDmNRrYQHNzzbmgsmEAujXVsCx9RquVdwWdpXefH4ae4a9iCSHHZzCO+3bfzxbNdUnk0mzq1Npz0iCU4FUzTSf3CUfXl8LjsC15C2TZU7nEcTVn3gVICTrr5xCbpqQml/hV4ogp4Y+yc3d2LyhvqKWRH2w==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: x/iFQZxDNH4xGUWlesD4pF8W+58IuILy674wJFZ3SKYnPs+//2WL0SbBBPBrOC+O1a6XrVwzZM/NSIj4AL7/d8YFbhtykXgsyDLMVjm1zynlfGZbSoAwQ/Pd2C5ZzyUMdAzMNyWPeyIVQY7aTx+MTf/C02KZq2q2X1Nu47Yucy18tnG0DJDB+REjmnaExNtWrlj30b3+8pbtxhSjeNFWru4a/lWuxSlCu+GnlIwXoQ+qjp7ibnU0KOOW6T0gpRrqVV1I17IFVa2G6kJtjpLcXkDdmFcrEYHeI9zWBJji5fg/Zkw5tJmr1UOqIW2NGVbply73yp6aP9MbSaQA16VY4MK+4XPmSPFCqI6X6yScm+Pjb8v8dNjFVi177+RiL+Oq6C9Te/n3IUF4FJOKvW1BpPFLi3hRg3Bmr1Cuf0L8wMrH7DuXsbLfvO09GpO63ChS
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:43:48.6442 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 051154b9-7c25-4597-ed48-08df5a8feb7c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D01.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6851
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
	TVD_SPACE_RATIO,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/9/26 17:22, Patrice Chotard wrote:
> Run make savedefconfig on stm32f769-disco_spl_defconfig.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  configs/stm32f769-disco_spl_defconfig | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/configs/stm32f769-disco_spl_defconfig b/configs/stm32f769-disco_spl_defconfig
> index 11c22798aa1..f7ed027b9bc 100644
> --- a/configs/stm32f769-disco_spl_defconfig
> +++ b/configs/stm32f769-disco_spl_defconfig
> @@ -9,12 +9,12 @@ CONFIG_NR_DRAM_BANKS=1
>  CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
>  CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x20050000
>  CONFIG_ENV_SIZE=0x2000
> +CONFIG_SPL_TEXT_BASE=0x8000000
>  CONFIG_DEFAULT_DEVICE_TREE="st/stm32f769-disco"
>  CONFIG_OF_LIBFDT_OVERLAY=y
>  CONFIG_SYS_MONITOR_LEN=524288
>  CONFIG_SPL_SERIAL=y
>  CONFIG_SPL_DRIVERS_MISC=y
> -CONFIG_SPL_TEXT_BASE=0x8000000
>  CONFIG_SYS_LOAD_ADDR=0x8009000
>  CONFIG_SPL_SIZE_LIMIT=0x9000
>  CONFIG_STM32F7=y
> 


Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

