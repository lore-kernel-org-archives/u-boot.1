Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC32606A33C
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BHy+znc9;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=TE7KK/sh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F177608BE;
	Mon, 14 Dec 2026 16:48:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e6_qkNG-LIpS; Mon, 14 Dec 2026 16:48:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6D2166088F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797266932;
	b=W0lMtplb1zPkZ5eIcmiq6+t1PfB2x+qBWrPL+LvtPfSPNPy+fFEUMsM/nV66/abfg8WT
	 8nack7FIsUr+IuDPCV+W38aHx8erdzSbtbBVZ80KRMC8YO+GDHZbHIEv7e2GqEutYdJ3N
	 FCjsLBQVjXS6wDlv3Rf8+ODGcJazcmeDghvkvQc9YFCTBRXNvT56HWIZ6zYrAbJXqbJPi
	 tnup/tmuM/rcG6A5xjrPasrLh/mUydAcwvFcM960bEx33KGCOW2v6C2D7XGKUVwfTh2gL
	 GlPZmlxi53ilHohxMfgAzWMJoHx8Dh/OwIIPG4jrCsLtI4G7yB0UHKgHi7Npf9Xhelw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797266932;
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
	bh=dYVE3FJNKTgcV75eoLcBzGuyOgXqq2YZMuKXiiL52eM=;
	b=Bk8GoSGcOCI3uDyrYfDc7GjipjSrlKL8nk1jDR5lokH8tBGAKSPp7I1ca4RdPrBs2jpn
	 f7muCTgiYukNKqYPf/kD5AsAvDmpNAWPOOSot0JisqqV1ZgTAokmvfBq1ByKmuXofoEQB
	 3iGZWLsRGUM1gQgGGl/DfRqsfPWssMmDQNOQ0wJ7BdfO86XrYMPzMEe8g5F7WlbtxlTjh
	 5i+IciKoJE64ISh6ML41jj/yajQhG/+3CEbnwQeCeHcrBXc9tnjuG0T9Da805z0PaKfV+
	 yfGauVsZsKGu1o4t8DR7exKyVohhanpx0REiHrDjhAzC7G1+bDHLyAhKljH+ooCmlSQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797266932;
	bh=dYVE3FJNKTgcV75eoLcBzGuyOgXqq2YZMuKXiiL52eM=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BHy+znc9O4wdvJGMZgGVRHUB8iykRMQmbOosLqwNSM0u4CFUSUEru/MdqRKOWdEaR
	 pZNSGBRs3Ho8guuJ7JjybHPxOwjsyj/RtAHLjMIg+KN16GHM1aEaFj7Lde885FVt1Z
	 LnZiiUAbhNod7+lIsuOQ34oNJ5h76kE0rlb22q/UgwyIPJPaZLuBroTA6BUsllO2Nj
	 ILp/8fhGzeNZrBS/bb7/WhBXkAeAv1LWM3zhIqdYbLSWH9SynZUYai67IRXbUSj2JD
	 T5u4FS4rDVZSjXaF86Id5QpICb1UxLOvg9DgSKd9NhilfAI3aTQUtNT4xDSgbtUvDb
	 mT449nukuhC3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6D2166088F;
	Mon, 14 Dec 2026 16:48:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 274AE1BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:48:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1531080CD9
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:48:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5TqXqSglAmPZ for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:48:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DD0E780CDF
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=TE7KK/sh
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DD0E780CDF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dYVE3FJNKTgcV75eoLcBzGuyOgXqq2YZMuKXiiL52eM=;
 b=TE7KK/shFI+QWO6LeNKUavojeOg/KWQWBMBtv8K+Ldze3yIUiWbp2FCTn7mmKMhgIrfGhKQqDC+2RPYI001N1WQssQDDPoBrVl+mern67kqn/jqvrrQiZO7jH6mhjBKAsM2dARSze9lXdkD2fMBupZ8xuOqOfyZnLMo7g6jvQCtIi/+vOiqLTNtgH4j0fu3O/z9xUlgPgBkioyOQuBwo5qad7QBr8NbTw5o5WNYo9yGDF0aYxbrdFhuckEkvZfrIQMUVCVBLvCYeYTRASIlmUGHjU3UYHrxuuCxH9olQ7hnwwDXrU58NZL3LhsFsOInsuNTyOUSpnskVzLnadtCh2A==
Received: from AS4P190CA0004.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:5de::10)
 by DB3PR10MB6812.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:438::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Mon, 14 Dec
 2026 16:48:43 +0000
Received: from AM1PEPF000C1AD7.eurprd02.prod.outlook.com
 (2603:10a6:20b:5de:cafe::80) by AS4P190CA0004.outlook.office365.com
 (2603:10a6:20b:5de::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 16:48:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM1PEPF000C1AD7.mail.protection.outlook.com (10.167.242.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:48:40 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:50:14 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:48:40 +0100
Message-ID: <696ba1c2-6e9c-49f9-a320-b90078a46f0b@foss.st.com>
Date: Mon, 14 Dec 2026 17:48:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/8] rng: stm32: add STM32MP21 support
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>, Heinrich Schuchardt
 <xypron.glpk@gmx.de>, <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Sughosh Ganu <sughosh.ganu@arm.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?B?TWF4aW1lIE3DqXLDqQ==?= <maxime.mere@foss.st.com>, Gatien Chevallier
 <gatien.chevallier@foss.st.com>, Nicolas Le Bayon
 <nicolas.le.bayon@foss.st.com>
References: <20261127-upstream_stm32_rng-v1-0-b8b4a9fdc8a8@foss.st.com>
 <20261127-upstream_stm32_rng-v1-6-b8b4a9fdc8a8@foss.st.com>
 <698ed837-2c6f-4f23-bfc6-35c1237d706a@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <698ed837-2c6f-4f23-bfc6-35c1237d706a@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD7:EE_|DB3PR10MB6812:EE_
X-MS-Office365-Filtering-Correlation-Id: 462888f6-7e9a-4234-fc5a-08df5a021baf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|56012099006|4143699003|11063799006|18002099003|22082099003|261102123227099003|261021123027099003|261021135927099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: e3U1N5mypnLvkCY4A0MxbCP1sOdTk4piUkvT5Lm1OgqoZWxeHGydMGoPsZvh+T0eKG+2R+BBBR229MwmBiaXUjGFguLOLKJPYkQ0XmnnFch12+6TWIZICrmFlSlDl10viGS+LmG6rFpKzAHM3WBJ3Gik7tD2WIvbuom1vYE5L2jhQ7XEPnienol/289nvCeOP4z+ALCmmrUX266a8zoIjbmP7IV6OLM/x+lgiBlXc2ob3KfJ0W4f7ueNUjmW4lv48Jj5C3bVEzd+rI5c3hKSy63egTsXZyX1UOFfIUxDxs21uEFLUrvai8fFSpduOi6oEzPpfDl/HmHNXenB8mHRmy61yB1OstsodYb+IOondw8Z+zNlrUTIjXpO8U8Q6xyFf6dpdWpzEMpeQVECZWGi+9pp5a5q66sAPkk5u933ggY22cAq6EyhE3rEF8OEJumPfNAMWCg4TcBB02+tPgcG15iPiGFvTT3zhmPBmnfotorMRhQn9nbVG7j1h4U3/nQdF3HD5X7U+UNLjva0Yx2rbFf8BHPm0CJCvUiwD1rLs5CYHUY3lm11tyDWQGPKiOe51X5RYJopfgMPKh0L3hKp5DvImnaneGmEcgMaIPk4l6VYz5E9K33wBr7H9IgccN7fgLP8ZlqHiDQui4TGxkKga6/n1wnY9w4A/TOaIrD0a2Opk5BwRf42/pSBHDCPall6UjdyvCMyObStVd2jnzs5Fg==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(261021135927099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6sKBqRTFmYE9YOIgGJbLq0kUGgRHHSBlzRHAouCE72XtbuWt7/uruDOtNdS7YrAyzx4cbvlf7mdvP69p2GXvUhr9QfxI/BdJExF49ZPqqdi/Seg30BT9QoYjVu7mjCzkzel4v4L+3zyrLtcfUfgbDpGbbTK2yU3LbNb4G+pF7z2IICcPAuOqS/MN9XvrpHwKvOQkHGqBYxxAXUfZuac7UeRGfWIG8Wwc8T/1W7Aa5Vlk5TIZ4Fu6sJ1k906CtkG6E2hKwrevGE53qq2Td5kFZM3TGId3CPYk1KEKkB3gADAgx5RbNB1pH5wY0dQ/ThZhReL6RWBpf1Y7kn34uNhqigGW45yuMJPD3+erDhLWHGzBzjf8biBxCqMJzcuDaKpR+RyIrIGflKAKJ3NbJQV4WraBeT4+Gy+7P/9ouiVpwORYhQQN+CGN6VdpPZtajS82
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:48:40.9964 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 462888f6-7e9a-4234-fc5a-08df5a021baf
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB3PR10MB6812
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 17:37, Patrick DELAUNAY wrote:
> Hi,
> 
> On 11/27/26 14:04, Patrice Chotard wrote:
>> From: Nicolas Le Bayon <nicolas.le.bayon@foss.st.com>
>>
>> MP21 needs specific NSCR, HTCR and CR values to work properly.
> 
> minor: use STM32MP21 in commit message and not the SoC nickname MP21

Ok will fix it when merging

Thanks


> 
>> Set STM32MP21 clock speed to 8000000 Mhz to improve stability.
>>
>> Signed-off-by: Nicolas Le Bayon <nicolas.le.bayon@foss.st.com>
>> Signed-off-by: Maxime Méré <maxime.mere@foss.st.com>
>> ---
>>  drivers/rng/stm32_rng.c | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>
>> diff --git a/drivers/rng/stm32_rng.c b/drivers/rng/stm32_rng.c
>> index d96485a64fb..e3ef98e8d5d 100644
>> --- a/drivers/rng/stm32_rng.c
>> +++ b/drivers/rng/stm32_rng.c
>> @@ -409,6 +409,15 @@ static const struct stm32_rng_data stm32mp25_rng_data = {
>>  	.cr = 0xF00D00,
>>  };
>>  
>> +static const struct stm32_rng_data stm32mp21_rng_data = {
>> +	.has_cond_reset = true,
>> +	.max_clock_rate = 8000000,
>> +	.nb_clock = 2,
>> +	.htcr = 0xAAC7,
>> +	.nscr = 0x01FF,
>> +	.cr = 0x00800D00,
>> +};
>> +
>>  static const struct stm32_rng_data stm32mp13_rng_data = {
>>  	.has_cond_reset = true,
>>  	.max_clock_rate = 48000000,
>> @@ -426,6 +435,7 @@ static const struct stm32_rng_data stm32_rng_data = {
>>  
>>  static const struct udevice_id stm32_rng_match[] = {
>>  	{.compatible = "st,stm32mp25-rng", .data = (ulong)&stm32mp25_rng_data},
>> +	{.compatible = "st,stm32mp21-rng", .data = (ulong)&stm32mp21_rng_data},
>>  	{.compatible = "st,stm32mp13-rng", .data = (ulong)&stm32mp13_rng_data},
>>  	{.compatible = "st,stm32-rng", .data = (ulong)&stm32_rng_data},
>>  	{},
>>
> 
> with modification in commit message
> 
> Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> 
> Thanks
> Patrick

