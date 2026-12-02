Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7358C606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 07:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Dm2w3Z1g;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=D3r/0Bce
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 45B5680F32;
	Wed,  2 Dec 2026 07:10:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GhzwJVdky3Ib; Wed,  2 Dec 2026 07:10:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8DB9D80E72
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796195439;
	b=QLZMe+5swZ0AzhiAu7MPfJdbyOgb8XDwTBo4TTNnpMnQ7anCvCZ1Q2FhgvcrigGDs+Qv
	 TTJzbdaZqBeLVsnFT2wEVtzoO0oiUxqtJll4hxRUzyrteZLZoCu++ztc78yctfUesFcrY
	 wMXuW6q6zo6EWJW+LLBNGW03uCMa04X9sNsrijc0PH84sAGGFeyufKcDoPiYtKLralzJq
	 BIc/YPhdt+Yj3d1GfciqIDvf1KwdO8V/o1ywywuFMBzZvXsfdGtrB6i0xTIkxh2MYEwz9
	 a2I+uD5R13be75WJxoy/ORIXQ4UpAE3Ee8m7vd3Gkl0FYuVEuHuZO/RZ2f2aMKbYAKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796195439;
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
	bh=W7KDoqragy0v/hzAJds/yWxV93vE2GCKtzvYmblpiK0=;
	b=fmrZD4XPRyYtcbBD1+j16GodMS18uVAGjQNwH1Y4nTwELgihMPC0MZuRrD9zoCAtZAY/
	 pIndw0rrhNeLIPFkQYCAb2rO0klbmt4+YEASx5uMWjG9QJQK6aBH/wHC/f53rFSClq3mU
	 s66+CEfXYtUI0ftm8DhHJJTDXt2BIAVuMkS1QoZj7hcJIVZhCYvIj1z2i7nW/lqthRSo1
	 j/wp9ujnWf6t5EfcHMkxxAFcm1PhKnMowXKR7c/ijfOB06yYWIFiXFhWbtqKlw5o2+3vZ
	 5MQsmz2UkI3tEFAAbc1EoDb578Kb2IsWEMpAddievhwgX91LsGm8XVraFVXP9oNJyfw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796195439;
	bh=W7KDoqragy0v/hzAJds/yWxV93vE2GCKtzvYmblpiK0=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Dm2w3Z1gDkUb9jGmdtx0LcfpDoiakN8py+Jn4kstEnJgR84UAnrwffSBDlCgS16BA
	 b8VA034fdzq3E7VQE4ja2a90aDRLe62kpFmbYcKGEJsLQOE5cz45xFj8LmrDLXRpkf
	 Cb4kENVHq99gNkGjapqgkHbxduakSd6Yowx7XFvQWVUlIdcfxLaEtFXKZio1gzLysB
	 GD9qvG1ildd5UgvHWJxIoxBw/0fYXvsupNi+ijFKkzK5grzrtGKAySgXtBw7qxCUpv
	 35px/djk8MDh6uUJlHyYgkuJJZvrxn9fQRwsP8wx4hN4ml1GyTBDUMY3hyYQDKWfn8
	 cCv1mF3lES1pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8DB9D80E72;
	Wed,  2 Dec 2026 07:10:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 884FF2E4
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 07:10:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 79C07408BE
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 07:10:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AEStfE8KgmrE for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 07:10:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 95091408C3
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=D3r/0Bce
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 95091408C3
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 07:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W7KDoqragy0v/hzAJds/yWxV93vE2GCKtzvYmblpiK0=;
 b=D3r/0BceuEAfnhYuipNKY8/dZtQq0N5nwXwMCy4rA0NtR38l38U4eSBLkieKdiQEzoaIwxRMQH3PQnvX109hyKwEst8VYrAsFWjnNyWBI4WM/3WOFLcRjvxwXPHseh7gRrG6icGI8CGnn89gWgvukWS6xbk7DMvOdcKlrUpw7t8iVYhJ4fPjTBRSpzHZS/HI83+NEAtgzLKyfmJJpikQd5ItL/rRbgTQEnjR0txsMp+jidsyjUtFuetDqrMzQvlBojvdg8L0apogsHHkpjWHpO/L+5cJEplDkO7UNn3opiCPnDfBNXaieN+9h/AGLb94AdWf6a1RTA5u9JhmRHEubg==
Received: from WA1PEPF00005B99.POLP291.PROD.OUTLOOK.COM (2603:10a6:1d8::62e)
 by PA2PR10MB8450.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:41b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Wed, 2 Dec 2026
 07:10:29 +0000
Received: from WA1PEPF000099CF.eurprd04.prod.outlook.com (2603:10a6:1d8::167)
 by WA1PEPF00005B99.outlook.office365.com (2603:10a6:1d8::62e) with
 Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10
 via Frontend Transport; Wed, 2 Dec 2026 07:10:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 WA1PEPF000099CF.mail.protection.outlook.com (10.167.242.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 07:10:29 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 08:11:35 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 08:10:15 +0100
Message-ID: <20d98a9c-1337-47c2-be10-7707a1b40a92@foss.st.com>
Date: Wed, 2 Dec 2026 08:10:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] ARM: dts: stm32: set noautostart to iwdg2 in
 stm32mp157c-ed1-u-boot
To: Antonio Borneo <antonio.borneo@foss.st.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Tom Rini <trini@konsulko.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, Lukasz Majewski
 <lukma@nabladev.com>
CC: Thomas Bourgoin <thomas.bourgoin@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
References: <20261201105226.1734697-1-antonio.borneo@foss.st.com>
 <20261201105226.1734697-4-antonio.borneo@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261201105226.1734697-4-antonio.borneo@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF000099CF:EE_|PA2PR10MB8450:EE_
X-MS-Office365-Filtering-Correlation-Id: 18cc942b-9b23-47f4-bdb9-08df504358c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|22082099003|18002099003|56012099006|4143699003|11063799006|261026121527099003|261102123227099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Ev0e1T952nlzDK7r5BaPgGgiBDdEK0Y/YQpFxNj+LvhUnkOcpHLuejozhD5xTXbpGsr9pfiEw7U+fiFon26W1md8oehuH+nhPDpWZ0kpa74WNCwtHv9Z22ojqYoKReIaD+VhgU0ytsA5bAYZZRuHNlxvM/JSpR5ZMiop5dFsWu9bLh8HGKvhQuq0GRy3d+ZI1OU5c2AqfdC5AkHdlpuvZXgPdJFuWhNDUIp8YkKx7yJ5J8aMFVzVpUQKF/S3XJL3rM2uZ68J7r0Wy6NAOD3ZxZ1Z55UD/74TffLdLz9gW7zZrFgUFzzzJ/51Oe5BRl7xbqAWo/LxQ0uTRfdvitFGoVhty9pi+OJB2FhKdCAlzaolE0xXZxiK87Fdz8z2xRqY+32EWJ24Mor+0OSySbayvfBsspEgNAq97S1w+cRrWPNvz3Cdn8/2h7V43J6pdj280GodGwop3hSJJ1DQ5CFM3kmrN9cDT3ij7MOhNPzhwr00T2k7us7GwxIpeJFdbUbYJ5SVaZD0ywjm+nNFFEMCrO2l2b2FK0qtgNNshczv9orHZvph6ZZQapx11UXsGunBOn7KN+53bO8pRra8UoJpzJrGQd8R2SN8ZDjK+8uEfvieZgkDUTxA5JlZYHaUDZIzsgZaETCvbA7AAGThXUQJWBPYV5LntdOIx/6QTc7Q4JhvTChm3CaVSd52H0O9qWOJqWmLkM5CNvCJVbEMhxU6EA==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(22082099003)(18002099003)(56012099006)(4143699003)(11063799006)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0ioUVMblbAHkuhTM07T1k10u7szyrqxKnae0uOHiIbjZ9ZB1gHOGJPPO+NaaUpXOzwA0Gd7mNEEIgu4DTPpovfAMoU6nqg3o5JdPmxxobkKk6r2tHsKWeKHYv7JUxaKKBCUhFbQ7RniICohzy7UM6s8/rjP/0a+ggjX8cKL/DrqiR0jqtYs0YSt9sTKrDhBopMtNuMcAgfXgVC6AoJYp9RhxUiwCknglRqD1rt4J+CsHzPgV3By7hBuKpsQVmTRgsAvTjxySIqnILivV1XMCOqZTctybqcwyeQpRQYOe7HmUKytokGd7wAI+hepe9/GG7+VkSU8KFFQXYlwsII7PDhyOTDr36/spWU5LdD3GhtvmWPfWA7rIWU2kq/mTrmpuiFjU6lp726dEhHO4JnfCfRG9sgURNWZCOZG7GgSS6r6lIhDjwQ8Zo5ivuYQQsbmX
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:10:29.1085 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 18cc942b-9b23-47f4-bdb9-08df504358c3
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF000099CF.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR10MB8450
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/26 11:52, Antonio Borneo wrote:
> IWDG2 is not used by U-Boot, but its node is enabled in the device
> tree inherited from the upstream Linux kernel.
> 
> Set noautostart on watchdog IWDG2 to prevent U-Boot from starting
> it when
> 	CONFIG_WATCHDOG_AUTOSTART=y
> as in stm32mp15_basic_defconfig.
> 
> Signed-off-by: Antonio Borneo <antonio.borneo@foss.st.com>
> ---
>  arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi b/arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi
> index ef97a1184a9..c9f2b2e8d9c 100644
> --- a/arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi
> +++ b/arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi
> @@ -72,6 +72,10 @@
>  	};
>  };
>  
> +&iwdg2 {
> +	u-boot,noautostart;
> +};
> +
>  &pmic {
>  	bootph-all;
>  };
Hi Antonio

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
