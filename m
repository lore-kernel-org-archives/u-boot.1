Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E8A606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 14:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j8mufkVB;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=SQFspGu6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 142A440AD6;
	Fri, 11 Dec 2026 14:21:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gQ-HI9CCnBxO; Fri, 11 Dec 2026 14:20:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 59DCB40AE1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796998859;
	b=HS2hN5tDBJG2Wx5CK6nMBMKZffZYte54aEoGMu+N4S2OamOju4iyQkUUtVlMn4x3WKfg
	 WDev/f0cnvi9/r5b4IDe3M6nSzeInLi7aVjbVz9Py9NwDKA67kl9wqXzIFWMYWXdiKAbn
	 3JDdOZlDoGyQS/2Klrxdkua+9qDMqh+vbtLouGMbnTRqw8qhSJQA6byL5ejtMzC+HNT5E
	 sRar964P9uNQLlm9wn0bCVwx6EaB5+gs5qX1meS2PdDm+EwEW40p+kIaWY1+5gUCz1FyF
	 wZmrVZpWpbGBX14n1oSh4xDyVUcDar47NAZaU1Se/ggEroCLKabdOWgNDT0v1/fPaNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796998859;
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
	bh=RN90U29lU6vzcSm4E8v43mqktfvMztT6Ds8dlGjA3F0=;
	b=LfFvSDFeZtDrl2SlPj+GZNF4C9GjGhuw196vhgiUCbfwEiUZumzwRYeRcGiQuaeZdNP5
	 OfvImx81Vqj2R3H6g8+xU1a4soxTJOjbl3cdSrilfGrxyBdkVZvFtWnsf6CBbvHHcQ36f
	 K38M5VKM/IJN7zkWQKDnxqAsRyzAPx6Phtl/iaZ/YzWMbFYw8fufMe2ClzPtNmQKfi8yZ
	 VZOtMizmz8bRqRfZEq0yvSrUvPzhLFtWtjI1bf29eUCZllxEh63cJaAuAYNXCT0GeMRtT
	 IJuvwgGXzqf6udiT7Aqcy2L8vCv+fjERaf3o615BfxHIOt1b5URRd5x+5+53cdm8jIw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796998859;
	bh=RN90U29lU6vzcSm4E8v43mqktfvMztT6Ds8dlGjA3F0=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j8mufkVB9dmNU/cupAGGKYnkZv6nBNkaG6XpYjJKjHzIj3mymLulwgr1LpsMRl/y1
	 3KIYWHyi+xmkoDKMLGL5YCgnMf4AMVzt0+DP0dTPaAnapPdeQ1uLXXoTsTJQfy77lM
	 paiLpI/FFZ9Iu2SOTepHJYl49QGcyC5EpmtkGvfrGU7r85lQSVTM99jKkEocvCAiRN
	 BKZQVRY/I6jKqwaSipDoKTn4TPoq7U6blnxL8p51GbNYFp9wObRqYsP1RiNHyhBzmY
	 R2DZg7jAtPqkH1x2x27o+Pwr2JjCQuWNw/KJ/mDV3swj25frYQZ4XtVK1xNuC0CUI8
	 EJrs/gMvnmUQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 59DCB40AE1;
	Fri, 11 Dec 2026 14:20:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F26F325
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 14:20:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 85159406B1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 14:20:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TCVHUAN4-Lzz for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 14:20:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 59E51406A9
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=SQFspGu6
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 59E51406A9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 14:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RN90U29lU6vzcSm4E8v43mqktfvMztT6Ds8dlGjA3F0=;
 b=SQFspGu6nqMtNZiHQyRoVStcY7RT8UWvRKLXRl52iMrua/f4njp1XS4AP7GKcFAp0t7WNjAlNueA0YTr2IZtjzXKmC5GmJRJIHBSurR4FedQoDI3lMcb5weeWd/49stO75MvMO8UjkkSdP6V+adOFjWCRY1qCkSr4gB30SkPkK24IY2VhMuAP0Xj0EeClRCKg5aGsq3+ZjIovfnmKTvoZcTW8YAoQynMDS/Ir4DiX1H5JcTaisrqhrFPEGeVVjIyPhx5LNz0oasr9mYg4TIV6ttWnQWBGt2FAM1KArh2czLCUykaAmOHvsAwUCXweFI9vX3CQu+MsYKnzwgb2Q9SGA==
Received: from AS4P192CA0002.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:5da::9)
 by DU0PR10MB7556.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:427::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Fri, 11 Dec
 2026 14:20:33 +0000
Received: from AMS1EPF0000008D.eurprd05.prod.outlook.com
 (2603:10a6:20b:5da:cafe::81) by AS4P192CA0002.outlook.office365.com
 (2603:10a6:20b:5da::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 14:20:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS1EPF0000008D.mail.protection.outlook.com (10.167.242.84) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 14:20:33 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:21:40 +0100
Received: from [10.252.5.148] (10.252.5.148) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:20:28 +0100
Message-ID: <45c38ddd-583e-4636-b1a3-b8d620add77d@foss.st.com>
Date: Fri, 11 Dec 2026 15:20:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] pinctrl: stm32: Isolate IO sync code
To: Linus Walleij <linusw@kernel.org>
CC: <u-boot@lists.u-boot-project.org>,
 <uboot-stm32@st-md-mailman.stormreply.com>, Tom Rini <trini@konsulko.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Antonio Borneo <antonio.borneo@foss.st.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Fabien Dessenne
 <fabien.dessenne@foss.st.com>
References: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
 <20261210-upstream_pinctrl_gpio_fixes-v1-2-6994e8ba4faa@foss.st.com>
 <CAD++jLm3+SXuAvvw4ChpFcHO1FEw6vFxwqdF+e5=LnKDZerU_w@mail.gmail.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <CAD++jLm3+SXuAvvw4ChpFcHO1FEw6vFxwqdF+e5=LnKDZerU_w@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF0000008D:EE_|DU0PR10MB7556:EE_
X-MS-Office365-Filtering-Correlation-Id: e3237560-3cbf-4b78-c6ad-08df5791eae4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|82310400026|36860700016|56012099006|11063799006|4143699003|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: OLTY8Fm+a5kI4X0iL2Dol2x4JHjD/15A+vgCu9fFT69br7zd608n1GbIxCavK07D8IVXwVYogR3ciqVXsxPHoULy7y922rggTPlT9/VPYla+fd8w3U4Lpc0ZHLSZ4o+TUkaZererusApshsiqXhlFYGpzJqzawEQ4OSoz3LI83UDjFB0y9P4ffVh+aJntUSM3+Y7SDTXGkC5HPvoVCfbBd7ZageiyeLfaleYdRFYbBgQSsnMkhiW5fLUmjEDb0N6vXpGEL0q7meJOYPb22cXkFX7aW9lYLpdoyZW/YKEP8MbDe9tcvoBOegFLDyA0pYSAiUXtrdYtHw0+7jANCh0nLagf10GN7CUog2AMOvJpg2NcfhcR/lDuXGufsGg8He+1XktN+ZIWgKmZRWlgcv86cahtDTE9yUblwX1xnKijwodwD+rfhfjvJw7uBtuXPZavUFppblosbEA11BG59s5J4opFkJhB7TJDHixa81rohH3vTCIWFWTUsd5tqnnVN3XAQ76mrMd5rkK16ZiUpwqXnX6fdE0WqOxkQlMg63kgq+hWna9kiGO242kk9MqhZoYFId7KNyiwtsBfI8dkHXKPw2ZIvrH1+u0XUy38qiuPwOnFgqVNMGcmgW4LBX6EJ1xcBAgmfalNjFFGMUO8eIyfOGF8z6IPkCVw1f/z6q3ukrCX+eEmZpBiwjPgaD/0oZBvAh5N00/1KTvdp627MaNOQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(82310400026)(36860700016)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qApAIyO8e6g2eApOPFHa9jTGMooXVfZ8Tdmr2EucRJIJNhDa+7rRRNYiqT+ibFc5EO87xdmlIFdmi3daDV2r8tozHLJB9/cGu1JXwTy/+ozBtTv7PiA7n8AZL3xuFNgJyAklGyv4Gh/mPu2/dzGmyf68iMappC1KEsZqoP2Q2qmIbJyG76K51bnNHDfwvd0qW8gxvS/zte54wHFLYpyEwWBFLbQyKG3QO7Y5eCMYQ5T7t+wGqn7MQkWqGMTbS6tVRHlByJlVpRRtVIEBNfoLo5Ep+Z5n/qw7O3vfMCIiFXPSvD2PvGo6i09wGJXcdXdQCGrKSQnBkIv4NlyKJkGqC2XjxFMBfF5+1PtbJnz7Z/+EaWw/nJrK3ZVG6kvcppF7vrx7kHn8uRQ+6Qh1MojwjGXs6z22H1JweuKgE92O0oU241xcZqLRwJG+DIcNbGpR
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:20:33.1775 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e3237560-3cbf-4b78-c6ad-08df5791eae4
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF0000008D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB7556
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/26 14:47, Linus Walleij wrote:
> Hi Patrice,
> 
> thanks for your patch!
> 
> On Thu, Dec 10, 2026 at 10:50 AM Patrice Chotard
> <patrice.chotard@foss.st.com> wrote:
> 
>> Isolate IO sync code using STM32MP2XX flags as this feature is
>> only available on STM32MP2 SoCs family.
>> It allows to keep STM32F769 SPL code under the 0x9000 bytes limit.
>>
>> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> (...)
> 
>> +       if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X) ||
>> +           IS_ENABLED(CONFIG_STM32MP25X)) {
> (...)
>> +       if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X) ||
>> +           IS_ENABLED(CONFIG_STM32MP25X)) {
> (...)
>> +       if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X) ||
>> +           IS_ENABLED(CONFIG_STM32MP25X)) {
> (...)
>> +       if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X) ||
>> +           IS_ENABLED(CONFIG_STM32MP25X)) {
> 
> Four copies of this! Implement a function like this:
> 
> static bool is_stm32mp2_family() and use that in all spots.

Hi Linus

Agree with you proposal, but as indicated in my own response to the cover letter,
patches 2 and 3 are temporary.

So if you don't mind, i will keep it as it's, as these 2 patches will be reverted on U-Boot
when U-Boot device tree will be synchronized with kernel v7.5 (with STM32 MCU's support removal)
during U-Boot v2027.7 preparation.

Thanks
Patrice

> 
>> +               if (gpio_ctl->retime || gpio_ctl->clk_type || gpio_ctl->clk_edge ||
>> +                   gpio_ctl->delay_path || gpio_ctl->delay)
> 
> This also looks like it could be a helper.
> 
> Look over readability improvements like this please.
> 
> Yours,
> Linus Walleij

