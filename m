Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E23606A32C
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Sfq954nP;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=SlCKh1KO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 01C46605F8;
	Mon, 14 Dec 2026 17:15:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pbZn1mElh_DD; Mon, 14 Dec 2026 17:15:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 48CE260613
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268509;
	b=cJt34sTVy+vGRU+wUTRPf4z0QWEqrlG0bUmTGMOyQz7R9I4xQ9Z3LitMVuGDY9cjswVl
	 o0ojoreImK1lGE887TJjMJnBwrNSyKMDaiWjLz234nOXLO21T/yKSMzmseGgEe2XWVlbW
	 aPi+2gLH8GOQ0BhOpcAgJjnKzpMOxBxgbTUfQUqR5yWGaB1n3Eqba+33LqpIS9HIU5XvK
	 Pqv15osMk+FGmk2bijkMhPvavTPIZ8oH9s+KEdChcK4shCo/EZobHjXCcQIKzfA/CIt2h
	 lkjF/GREjKd49Cm1wDbHLHFJO7c4Ih7lOB9WQKHBG35JOaX19JnUr5G4RJoYDDfF+7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268509;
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
	bh=85V153xwtkNApNzcXqzPO/FyfK0rXj74trcpTGQSJTU=;
	b=JLe1Iz97u76ukWMBJtqaxfymK0E+dJ1KqqXrAJ+YC4+oMxJ8c+00Zdbm+TXPCaXdkscp
	 gca5LwrK/VretaDL/XTaA/eohqHi7YuyI/yjwk0KKor+Ss/ma4ofNkMxa4OJQav8J9LRk
	 xH0q8rMhApMIxZZIyawBaTbdaZuFDUudhVyQle9UgAXCA0BtitoRR3Zo+Y0Ds5e9hMXXX
	 EdWlcLWIuH6o4y6gA0eQ0eV9bjxiZMZYx3MnmsQ5oNPr0uR766LRfNhZhtblp+QLWXHnU
	 kQfADJXl8M2YeIrftzwbRz6oVQMe5N28MfLLFFdMfA8Ng4QEv+7Fw0o5+L993HN7t0g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268509;
	bh=85V153xwtkNApNzcXqzPO/FyfK0rXj74trcpTGQSJTU=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Sfq954nPQHQhzdaTY01lI1so615O1rMFDxP5lVu7HQAsjEMFSRJIzxw3SGyc+6XP/
	 GMSgxIf1bfHFiKJsHTD5RZefE7US/y0nyYI3EzXbGgZguTwL9Mopwp6ItXKqcJ0Qag
	 gieyNTvL53xwDP9V8tXGwEvcoDQnzflQnrxexbdZ0NBzUUp4RSAQ47EDsAAfPMUrlL
	 no8dm2J7/RsY3lvwwcWcJtzM/1aIYiFBDV6UDPV3XX0cP5MXOXhayZLcTpcHlddY9b
	 itDzYGEG6BP20bsR4Fne7YDRgU629rlke8m6oTOrffFmA9fdQbZldtnlICG1JR7BiD
	 4lgBTJmvp9yKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 48CE260613;
	Mon, 14 Dec 2026 17:15:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D0069372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:15:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CD30280DEE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:15:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K_VADigTLc9q for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:15:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C8DCA80D35
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=SlCKh1KO
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C8DCA80D35
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=85V153xwtkNApNzcXqzPO/FyfK0rXj74trcpTGQSJTU=;
 b=SlCKh1KOV0ILzCC6qrOH8e3R3a0RdW2fHrJVLgV19A4sCy7mnT50kja8wnTEjNfhV6eTsEaxeu5oEP0lZfKRFniStLdbnrXo7KvtiSl+6n07Cgax1ALufPZQfCgSFaZlIpb6HfjP1tnLO0xm0m8w18ykSgbZYcTc5ndPNOgeButrqto9bzg8bs+/jSZmFuCFAX8ClFcELdt95FsN8kRY4VcWoDOz4umr19PCu5jgSeJK7uC4KiIAJ4bf//cK7qIF1CVPzd2zKgkxFVDDi8KO9E3YaDVDOGgvOOFQkRStZT2QbhFQSCzlKnaOLTYyq8ovCF41d0clyiNCxdO3Nb+uQg==
Received: from OS6P279CA0153.NORP279.PROD.OUTLOOK.COM (2603:10a6:e10:39::13)
 by PAWPR10MB6903.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:33f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 17:15:00 +0000
Received: from CPH1EPF0000052D.eurprd05.prod.outlook.com
 (2603:10a6:e10:39:cafe::44) by OS6P279CA0153.outlook.office365.com
 (2603:10a6:e10:39::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 17:14:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 CPH1EPF0000052D.mail.protection.outlook.com (10.167.241.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:14:59 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 18:16:21 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 18:14:58 +0100
Message-ID: <dad48368-8e9a-4091-ab9e-c068c5e4a181@foss.st.com>
Date: Mon, 14 Dec 2026 18:14:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] configs: stm32mp23: enable RTC related flags
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Valentin Caron <valentin.caron@foss.st.com>
References: <20261201-upstream_rtc_update-v1-0-c1c5c9f0a646@foss.st.com>
 <20261201-upstream_rtc_update-v1-3-c1c5c9f0a646@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261201-upstream_rtc_update-v1-3-c1c5c9f0a646@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052D:EE_|PAWPR10MB6903:EE_
X-MS-Office365-Filtering-Correlation-Id: 70a84119-aa0c-4284-40d5-08df5a05c883
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|82310400026|23010399003|36860700016|10067099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|11063799006|4143699003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: al/0Ls9e8bRYxYgQM/mwgmurIG5PB2dYpf3rSd/w7pOKbvuHXpzo1k3arRAUYiMvC2Sg9N4YkoGsgiZ7060OD6OaIyhoOEd38kzl41che0A3CoMpJmR4/5B8JN0CkO9rVVqIdXFuICJ3KdkTf1kW0POm9WulvkuAh51/+qbiFOCbistWYMgd++j78NTp0Q7ahzoVugMXVqn32hyFu1Dggh45MSWQr7Lo6GtBcv9EHv5hBAqMGW22F4OxDvUqocWNoN8HKsOGBwXpxaFcaEQ8ityPYfUUDRv2N0CUZRFsMy9ccu3UugUpJXFx49uvImaJlk9EoNXJ6ZcTErDbxCyaWhPScfGsHOUI8CIhijIgrO3nguIbbVEaNaRIpXKJ+FwyS5FjtxqBJfDTJzb5O6wsccWrxUVGslJRIEr18S41TyHSrKOUrtIZxfh1CNCHN4YIhkkQj1e7e8OuU2w9u9jyT7kn7wwHvpkmz9sl2DsYDFDnRs/UWlEtr+yPO7xaP5elce19E4qiBv2CZ66COX+3/ycXBy527w1zoAk2dBdmXRFmqdD1G+cGjWUM+ahnqyaBbTqsJPjifTkT4yhzwTgp2WOhdGP8jUQCTalBND/H1rKb8pbk3VM+4ial9MrkKebYbdfdAXLSwekRA0OKqeF3/35c6X3p7BOuzk83wUZ9ogsSQoi64kNmkJQy/bsFO3Z+JA1agyYCuCFD0Qw+iO4fAg==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0a16tCToIZPBbdJKgohcvd1tcHJSyScMzX+X3cmDhKPlkiqUQvsKOEYbkyiTUHj7gKhA7fAnqz64UNbR52G3aYa24m33PBcdk1kc+DascWgu5kmYIJQRlJSmAwJH3BEGdx0oPnRGSMISKpCoUSTeHOoLo5NDRsdC99cXzCcrkKTCyJXAvACjj16YME7AsVYH0OndzuR4Xco1FiACvOdqYVZDnQK64tNz2sPBGQsreKXdIH3YrHiQUpUv9Ua8FYumq6stgrClaSs/5KRkDWvlI7LMJPhkdvtfr0GWWTDZ+LWLrZCuHM8TKCNmsJqx04L08zOhMvykABbMBDx/FDGRtvlbv+Y+4UwazqnwGKUsEO+ZL/ETfMrgVstQaqlTJZD6/5uPfosN/JqNCqHDiXhcQJfB2aS+MBRvNchVhHU1lVTjje7n8ez5y/yM0eobkAcJ
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:14:59.2646 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 70a84119-aa0c-4284-40d5-08df5a05c883
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000052D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB6903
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

On 12/1/26 14:57, Patrice Chotard wrote:
> Enable CONFIG_RTC_STM32 and CONFIG_DM_RTC flags in stm2mp23_defconfig
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  configs/stm32mp23_defconfig | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/configs/stm32mp23_defconfig b/configs/stm32mp23_defconfig
> index 04aaa0f6b26..1a114f4ea0a 100644
> --- a/configs/stm32mp23_defconfig
> +++ b/configs/stm32mp23_defconfig
> @@ -36,6 +36,7 @@ CONFIG_CMD_PWM=y
>  CONFIG_CMD_MMC=y
>  CONFIG_CMD_MTD=y
>  CONFIG_CMD_CACHE=y
> +# CONFIG_CMD_DATE is not set
>  CONFIG_CMD_TIME=y
>  CONFIG_CMD_RNG=y
>  CONFIG_CMD_TIMER=y
> @@ -89,6 +90,8 @@ CONFIG_PWM_STM32=y
>  CONFIG_RAM=y
>  # CONFIG_STM32MP1_DDR is not set
>  CONFIG_DM_RNG=y
> +CONFIG_DM_RTC=y
> +CONFIG_RTC_STM32=y
>  CONFIG_SERIAL_RX_BUFFER=y
>  CONFIG_SPI=y
>  CONFIG_DM_SPI=y
> 

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

