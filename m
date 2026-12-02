Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D21606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 07:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=h6p44Hje;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hLbkTJ/q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 76B5B80EFD;
	Wed,  2 Dec 2026 07:10:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ouFp1KDaJ-0C; Wed,  2 Dec 2026 07:10:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 539EA80F69
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796195441;
	b=SrEnn7TZl7PBAV2DFIMqQwUiv5RlT9GLFVVIF+1ZkHGtI7jiI++umY0yBMkaNuviMNOa
	 Tof7YeP9vVRNZNSiIhoXfuVX90aGalW8qSWTBBF8htl4+Av3zMOoqa64PtnUb1rXowXSx
	 NY4gKpS6luUiPllcmLgaUGd03Am9iLvlNOOdku8rnDxvT//DkO4qk0duFN5pQfUb8yD2Y
	 rXd2Wd9/VK2dtASI7s7Zqc10oGBjlwkxHmPYFaj/TY9K0c93g7RSZeRkaGoiCc/Ekc2Gj
	 3a0hYA/AObHzg9lMKutypa0VQA00AcRmAtdrWHKc7YXjUarzmA3EZAqWjLEa3EHX0bw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796195441;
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
	bh=cA+t3C2OgU84AOtMUb5lYTndwSl1aNBKYDQ8euG9Huk=;
	b=r/HU/sQq/HoqE0WsUC16KuWl4BFs5PZQZEgUWmRKb9j4voXNu6y/OqxG7zsYwBncu57u
	 iVC+VL0s2p2I1HWJGT0GFlsiC0kHibZIL/gFW5kNrioKFGYV529Yex7kyY17y+FMLw9xo
	 aKLxY/ev13NGtRAfCyVhsXYvH8EVaGaynA5qYBPFpPjMoHxj+CyaUHgdzCdSKpVTrWfRm
	 ie5/LNwx/b7QG9WkkQxMGYFdu0dZZtaV6dOZdKAmmC2JiNP+QMARvcaTJ62TufKDWlb+M
	 5rivlCRTLcoeJ1m0gOrhH8MQCJBgBdAO82p7030FTL6DjF/Ihq3rGvKKbFpjL65m6RA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796195441;
	bh=cA+t3C2OgU84AOtMUb5lYTndwSl1aNBKYDQ8euG9Huk=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h6p44HjeM7rfiumnNGtCjui9PCrDr4T/rDJq/DMRBrLiOEu8qvGx/Ir+wAkkmsoY7
	 OK9ojrqD2e1eVRdr3Mgb+jFTg8t4tJm/vuPTsge/ab7FQOKqcS/pkIxk6GxrI5IyJZ
	 9ZCY13/jXF+onFDJqEBQBihElUWPEC+p13o0duGquyD82apz05z6UvzUqcN5wCJUWs
	 TPU+ZSsHqtKpS6ttGRUbqYcfw+E1Ofe+wG+9Bpka5K3sg2ZgQ5wfFI5e1JDVICgthE
	 ZuN17tTptN40S54VGRStExSpoa1HpXwO7Hw0JhTsZbiJzi3dkWUQFnw2klltduJKwT
	 uk5uct/v0RizA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 539EA80F69;
	Wed,  2 Dec 2026 07:10:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AFFBB2BD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 07:10:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A140A606F5
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 07:10:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tzEl0mGfBJ1S for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 07:10:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2F8D4606C2
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=hLbkTJ/q
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2F8D4606C2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 07:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cA+t3C2OgU84AOtMUb5lYTndwSl1aNBKYDQ8euG9Huk=;
 b=hLbkTJ/qttRt49xMJrh5094b4l2JhW6+Knh6Z6n07nH8ySvrZaGJGIxKYt7FHLMXjqZzbz6T7ihYEzhb/fXF+QVWqKXXG9S6Nu0YKKNuXJXRD5jTJmbdB4bvF8UMaVjgd5CTveQHAzaUArZx7S2/k/Jx2oXDzFN4V7hI1Uva8BrN2fTFQ+5Ml1I+YNE4GzxfCsENqXpeqOlzqjPEien+RAJZIUEWgyt+LAHLaCVB3I7FURQ2ACQ+v65T4fZvKl4Rg2AP9ZEEczE1tf+3zm0sHa/OPrkPms6M5IW8e/uOijAaTYYNZsA42N8GZOnkELIlZ1tJGKbkROkl+89QsDPqHg==
Received: from PA7P264CA0232.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:372::19)
 by AS4PR10MB6232.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:58f::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:10:27 +0000
Received: from MAD0EPF000008C4.eurprd05.prod.outlook.com
 (2603:10a6:102:372:cafe::83) by PA7P264CA0232.outlook.office365.com
 (2603:10a6:102:372::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 07:10:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C4.mail.protection.outlook.com (10.167.241.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 07:10:27 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 08:11:13 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 08:10:07 +0100
Message-ID: <c260f0a3-fb4a-44cf-ba2e-60010a065717@foss.st.com>
Date: Wed, 2 Dec 2026 08:10:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] ARM: dts: stm32: set noautostart to iwdg2 in
 stm32mp157a-dk1-u-boot
To: Antonio Borneo <antonio.borneo@foss.st.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Tom Rini <trini@konsulko.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, Lukasz Majewski
 <lukma@nabladev.com>
CC: Thomas Bourgoin <thomas.bourgoin@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
References: <20261201105226.1734697-1-antonio.borneo@foss.st.com>
 <20261201105226.1734697-3-antonio.borneo@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261201105226.1734697-3-antonio.borneo@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C4:EE_|AS4PR10MB6232:EE_
X-MS-Office365-Filtering-Correlation-Id: 990bab3c-3f1c-4df5-b757-08df504357a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: l6+IGf1clExX7SsaFzWNy0x4PtktCZkRhdFPfqxgKr4W4kojeG5YtWZVwYWd+woECa5aoRzQPk+sDhRQnNPPxNZiH7IVmxmydo8aBXCNuO8jeyrZ4ktPUC5O7rJqipSXfYKT5U46Rz44cEwTCv+ozWjbtjwzP9HMdl6gPovbJHy30QOxgxWv4EUwyC9nDV8SnXam/G7oOocy8C0aZT4qKXf3F1EqTrlVAMT9QuLyhzZI0Y4XTySo9hN9cgP7W09KSeUsTk/NMRzlUPGRn9bhS9TMn074kjpwx3/me8Ggd2qnDULtDtyAO7ckFohN10axryvacpzJk2kxnM7kr0y7uLwCy54t4eB+2BhQMMw6RnFEcDHoIJl7bX2IDAeoIABYocYD2vrD0ZfD4ZMYAU+fWuUyx2zCPuMv5wNr4QZwGG6UIbQbaZFltroqsEb2MeeH7cUfaIg6bOjocuMpX51K14kAc8/pAR3x/2NLrYVmk13by/22Z+o6nu2tCc9sFi08ynLZF45p/wBJ9clsdsmBYXadLtoIxaJTZN34AvRyvwcYaN5wmLPoQ6OO2r6hRqwGD4bkVNYs+IzZDvvmopd1jiLsLW6CBtaEwnthJxNzUC+9fhqPi7oMd5MpFAOB1VLs0Bi8ezdvna2gKw6aChAjpv45GimOElrJ3GE4WFEJvJ/jcmmL2lWaAVsafZ2+IClz+EBsrRdvLEhKG1YaB8XCzQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WY7jT21B36RXnWFh87LC87Zkw9GyAgHbEXSjR5frkCRjEWm9aJgyohoVzOYuw9wLIpJYYOr/WV7zn08YNMtftZitGijXYPsA1uS0ODe9cN3OqTg4vmAryvuqZo7WJjSKIwL4NZaxaQB9u/cybaqiSjrMTRxRllaNAuRt48AIqntDxRC4ONXVlnj6SonapVp3M8K7rwahG+HKOWHPcjhUAVgPZCf82mYW3qwuctxKjbxyoaql93apMbkCLYvPbeMi+BzW+hWgGBZvQTS5cZ2YHHztJpoAGXLQZ3PMPAnKn3CQjz6frhWsGLe6xh9RZ65BLWSt3WD0xSDhLIEQP3gA31IbFdw9qgq5+pwTREBgFXf2ZbW02lF6aLSVwspExIapVgSyEIjT7nf7x8hp13139RzoLcN6BGGwN7rhSObeyfnsnQC4cOxGn8rCLBYL2GwZ
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:10:27.2308 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 990bab3c-3f1c-4df5-b757-08df504357a4
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008C4.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB6232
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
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
>  arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi b/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi
> index 78ebc3d3ea3..29e11fa7d2e 100644
> --- a/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi
> +++ b/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi
> @@ -88,6 +88,10 @@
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
