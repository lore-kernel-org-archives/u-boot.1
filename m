Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5E8606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XuD4vgK6;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gaERW2+8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 120CB40629;
	Tue, 15 Dec 2026 09:05:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1lE0yMP4U9i7; Tue, 15 Dec 2026 09:05:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5392C405F6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797325501;
	b=O9+OMEcw73cDvUW4CZgVHqvmE9o5gwKRTovrMx2thRza9BDYVP9BBINgEpKyibZPxZYX
	 XwyIgLDc3xXy2kXZzzcbW9VftjmiX7oIGaZiEUN3PyzGg4S9MBmYsq6PL6CeX+xb8QnXP
	 Y5vauEuPZlPQIUrEqhAmvZ/mxtz5zPNylVX6VCOQSsJx84jPbclQ8GTpWF9EDPtBRaoQp
	 0d8sXz+YNDXcYBwcqy+UbbMcsZycppeE+dSNY5lzGP0kcqkO65LrO6heBNGhg7LyKyCJ6
	 aYA01uNijjXMki3Fpt2WobNhJMyJTjjGEgu5Zj/TEyw/pAqhtSBxi32Ma/NehquG5Ng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797325501;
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
	bh=Uw18wQLWijcG8nhCAC0ZtbEXXbpCCeprlv6rVtqs7Go=;
	b=rQfL7LvIgZY7Bvc6Wzk9pzkydCh/9Fevc1f5sycJzRWAmGkA+NVmkZTlvDCGw0nICdE5
	 VGLZEAJG9isxSOHbKzrXx065oWoysbrycr/eKoihhphyjJIg9cl+gmPPn9EqXIoZ/27NZ
	 liLhyiJlHpGB6SXuqy4SxB61qinfch7an54j0HoX1GBsyCfXLFECaXLDJiycF/3THYg+E
	 Cmx40VuGeD82e8oul3KzuJjMEJEclgwDEeSJjwrj801po8FYa+GnI907jc9DH0VN2serf
	 RdJFms2SepBLNpleG7il41wb0lO8Q7yuMjV83sNT9sLF3/4XIucL8AiXlUYDhKtD9tA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797325501;
	bh=Uw18wQLWijcG8nhCAC0ZtbEXXbpCCeprlv6rVtqs7Go=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XuD4vgK6v49sgU+hxXX2Lp1Cu7FLRLcEIjXCOWBCXZG9C9T4Zidqn10BaApIVKhjd
	 Sntyq2d/B2PzAtNg32F+CDbQsjMCspJXMmeIOxuI6cHgbH9nnRCnnnA37VWPXYY6sC
	 vGcYn5WlImPQHcgQ4d+okmIhAVXtpoEIXTBnL9w2SBQnRhbubs8VVDG9o9yi5naEQM
	 7vROnMRY2209lWB7cniBRWwJnhcwhUdvrih03qyldaSEexBBRpjMGfV/kfIE1MVsIi
	 u7T5zirPpZ+8mTQY+HMRrZK/mGQ37Z+iPDzMyI5CgDGIGkbJz2fSTvt9cAcZlGxUCt
	 /wrTSQiqjauYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5392C405F6;
	Tue, 15 Dec 2026 09:05:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9CB6A25C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:04:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8EA636061E
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:04:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nlT1fj3Nvvuw for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:04:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1488B605FA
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
 header.s=selector2 header.b=gaERW2+8
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1488B605FA
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Uw18wQLWijcG8nhCAC0ZtbEXXbpCCeprlv6rVtqs7Go=;
 b=gaERW2+8TRHvLkF2uC0+Gjz/cTkeKmcFEXme83yTmsOyDv9agppBKnj8J1JDYnfsRcVnIBP8o9erskZt3JvUBOxkg7cAueRpzws3R9paoWJK/Eer/QIEtjfoE+/1eGkEw0lT0nXcAISzJmNTrid0JAUQAcjZDMtZjtBK7fKpwnRQm13qqOy7ozWiPqGM8pF0QS3iDWv0BaVIrfw0tnDt+ef+E+bVYhDapl+4jaRxZukfDneycpRtZxLfJ5owlNApTfGm0IHokR498H42K182L49/kdCiEiFtIwAE88stHlELtS7B+6ISxwvmS5lX9Y1ple5Oo8AqvXMv1X72P9sp6Q==
Received: from MR1PEPF0000EF74.FRAP264.PROD.OUTLOOK.COM (2603:10a6:508:1::71a)
 by DB8PR10MB3980.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:134::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 09:04:51 +0000
Received: from MAD0EPF000008AB.eurprd04.prod.outlook.com (2603:10b6:140::1b7)
 by MR1PEPF0000EF74.outlook.office365.com (2603:10a6:508:1::71a) with
 Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.11 via Frontend Transport; Tue, 15 Dec 2026 09:04:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008AB.mail.protection.outlook.com (10.167.241.183) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:04:51 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:06:17 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:04:43 +0100
Message-ID: <a9a2f510-d20e-4bde-ac90-5bc10b3884a3@foss.st.com>
Date: Tue, 15 Dec 2026 10:04:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/10] configs: stm32: enable SYSCON for
 stm32f746-disco_spl
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
 <20261209-upstream_enable_syscon_for_mcus-v1-5-f0c23b9902ec@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261209-upstream_enable_syscon_for_mcus-v1-5-f0c23b9902ec@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008AB:EE_|DB8PR10MB3980:EE_
X-MS-Office365-Filtering-Correlation-Id: 45a4e114-b9cb-4660-77e2-08df5a8a7a61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 7U4GytXUTaWFgmXzl9ekADOfRKAKeZUUyT9jUn30lBijn26GOFEoTy8gCisMV85HJTlegi+i7uO8LbR8oyhQpmAzJoYqyR6znz+BDTGWWCwR4g6rd1uNILRla8gVKGnJmRodATHheskCwtjXh5WxBtaXo6faz1P4zuWlX2bwn2+VWEtqOnQWZOIEIKvk++klQAPGRozPZAJAsv7oGoeFzg/DR2Y1U52fpRc396rBiboxwY95178p+3P0LSfTfHtq0xOvR9rlQteJWR5YzFhAnf8uZwaVJeF6OV7nkWNDk/SfG5BYWe6H0L8u7W4wuoJ0ufvhsCTue7TaVhHX/Hz7PkZLsEplDS7UjyJxyJ5vjLZKVYsv0+h+BX2KovdEhf3h7XxL6HcLmULO3AQHSfu6M0b/QO2wMDDqDHiU/AHGk74HpKz3qcKfStCiibFM1BjTFaMDP3a0sOt+e27YmswBhpn056LxK7untLv+Tr9S+ZsCmvlvdikqFwceU8oxP8epvFo4WRdKQw9DsK+ixxDwoTbSflq2JRMT+fTyBvMpHyGmg+x0BjWmg1/HEfUXz935NwJumwdzqavOk5SwbCso0a8BKc5jaLbiKR2kYImiXtnBfALJhn2MYK6K/raWqR0yaLqeaCfGwlJEV0Li+xXEkvBaqsY6mX/1jHd3hCE3FUHhmzt05FiqKjGRJ4SZzKJUQBREevk5/JFRHZn76EB0tQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yhDN16d6lNSQz9ky+XXRVXeDI5W/JBR2+ZbKARQDOBotLiKI5M8qaSOr8ELlpr55h76QLHO4gGo6srMf5Q3/gAUrkbkZylioRgA2Qa3d/ZaGgJF3jnE5BojNYw/Wz1LLnIgs0mm+rUSw/oNl8+KnNUVGahyuJ393AJu+o50HTSyMOanAI22vx+mlbs1eaOLaZWhRWViVU4b4Vgv3lcgaOtqRxtSDQYIEWHH+jrEs9faf0mMbuIiBrpy5bRbi5rnIkS9xOO+jmiGeABWePRTDkVxbafPtWoJJxdzVK7bp0gEXHjB1NlD/U4PijR7A3Uku07DePNdV+ViO/5K8dG6CEpZfhEc7U/32ulaKodKVGQWZKxLzo1kl7UHIi8DATFfpEE8tWb+UYpfPSWPmcQh3pQDbFZrEYiLkTn3VRViwxVH/22ipqXAPgajMiyfMoyH1
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:04:51.4053 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 45a4e114-b9cb-4660-77e2-08df5a8a7a61
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008AB.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3980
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
>  configs/stm32f746-disco_spl_defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/configs/stm32f746-disco_spl_defconfig b/configs/stm32f746-disco_spl_defconfig
> index 74bee2e54f6..6824c8ece61 100644
> --- a/configs/stm32f746-disco_spl_defconfig
> +++ b/configs/stm32f746-disco_spl_defconfig
> @@ -57,6 +57,7 @@ CONFIG_NETCONSOLE=y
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

