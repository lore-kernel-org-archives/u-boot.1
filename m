Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5802606A33A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=le3oKu2A;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=cZ/D0MaX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7F17B81153;
	Wed,  9 Dec 2026 16:40:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QJ3CPvWzXpy0; Wed,  9 Dec 2026 16:40:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EEDBE81116
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796834446;
	b=bWzuSb2j1h42hJ7L34BlTQQvq9bRNwGceLxWyAT8zGqp0AwCJiNjgKEvpCi1mzYaCZLW
	 ptwwVnIqS88WE1C6vAjOZfEVnlBMkF8k8oMvZrU2hVikgZZtNDVhCP53E46xNlgC6nH3O
	 CVtOd+HvkF0iLjU5UtUmDShulU6FaT+rpDUXtZbNLUQCmJhRqtFbGuA7jXpODfar32SL6
	 kqvCnTiWpVcd+KOrdreQKBncYN++mm5ojl5fcAG5ErUiewPrMTrEYlNg7TltIz1DAFi1y
	 FwicEH4UlN/kpOK85Awh8laM7Qag6glZ04hhrAZSpzZ8qZIxiibRQs+AWbnWY/uE3iA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834446;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:CC:References:Content-Language:In-Reply-To:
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
	bh=87Ub0rGUqDX8kYpAAdFQ64seJJAOb7egA00Y234fOLg=;
	b=GGT9mhLMn2JiZgCe9rv+nJ7S7HO9YlMlJtiwwuZUhuNJsUJ32h0b4SPrGCAoghjzdAU/
	 UGxAaeyPeuQriWgzOEhyOhtVByu5LOKeAIn6PZb7HclVE9lzat7SXvP73Pi/qTmUiCDgc
	 uf2qY3HdY0GxVdQ4j13/09ztIzh9ASsqLTNF5UaHiXJGgSro7CIw2OqF8JnZv2P4xcTga
	 NcGImjM/ptCgsbsJDXTYuzputyeCTLTYc0vL+m9AKZjfv7e0MRnxGKbs9/Qbv0lYpsj2a
	 I7aMEUEYPiMex6Uo02WGfW4hkWGf0rMCPu7d91F50/btkgfcT40SF5k6U+bMSfwK4EA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796834446;
	bh=87Ub0rGUqDX8kYpAAdFQ64seJJAOb7egA00Y234fOLg=;
	h=Date:Subject:From:To:CC:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=le3oKu2Ay5/H+CNy93IV06S4NxGrnQbQLJyCKrjnnfjfRXL2uZqAocAsQ2hW25U6F
	 FY0c4CEikvP0HHBZo1/dKpG5ne88tdVYpvViFK9H9pRM3i12JGRdXu14AkYEyO6nXa
	 leHzRRmEVDIApemmtuDTbtQvK2bszD1ytnmR1WCefO6IaJsZtCsYi50FZKEXfNsxld
	 IaWXoWlULEEpzRQmeRXw4v+Fdbll2ZVmE5Aihir+7Oxs5UfZCzjrGwOYUuoBFYLih8
	 FGtKJCqniXQODZIKFHCoYpNeNoZEXvmwlXpqYP5EEIZiGFABx9b4RSPjGJfOqeax1u
	 tu0czEbKXIs4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EEDBE81116;
	Wed,  9 Dec 2026 16:40:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id ACCD12FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:40:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 90EC360A50
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:40:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SrCA4NxQsQeG for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:40:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 646FE605DE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=cZ/D0MaX
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 646FE605DE
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=87Ub0rGUqDX8kYpAAdFQ64seJJAOb7egA00Y234fOLg=;
 b=cZ/D0MaX4cK+vQ8BjS3vLbqF2a+GtkNs71AALTkyixrBVFFG0TbY4rkACGNtyGD3Kf1b+7G7Z5zj8hma7c7Vl4N/GZEkeUazgV+SQleYo8D5jTf5ZfaeRTSY423h194lopFsgJeO+MFFLxqZeEUfCYUlqIuGww22TbHMs95KRWhAuPWoUGQAQNSLrjbqJWNqfERJbgzc7Cj2zX+qMg3Usv/PJCgc+AffHa7liAPoC2bqAKLDL73fhcyivMapxcBsk91PG4g7s9LLTxH7g73B1Jz6HXv5p7WzI4XwdXoANfrEWCBc+XeyZhfLMzCvW70g43fx7wdmPy71Nr5yHfpY+Q==
Received: from DUZP191CA0005.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:4f9::19)
 by AS4PR10MB6061.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:580::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 16:40:29 +0000
Received: from DB1PEPF000509F7.eurprd02.prod.outlook.com
 (2603:10a6:10:4f9:cafe::62) by DUZP191CA0005.outlook.office365.com
 (2603:10a6:10:4f9::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 16:40:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F7.mail.protection.outlook.com (10.167.242.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:40:28 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:41:40 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:40:16 +0100
Message-ID: <7f143c80-bddd-44ea-9eeb-725bccb031cb@foss.st.com>
Date: Wed, 9 Dec 2026 17:40:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [Uboot-stm32] [PATCH v2 3/3] ARM: dts: stm32: set noautostart to
 iwdg2 in stm32mp157c-ed1-u-boot
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
To: Antonio Borneo <antonio.borneo@foss.st.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Tom Rini <trini@konsulko.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, Lukasz Majewski
 <lukma@nabladev.com>
CC: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
References: <20261201105226.1734697-1-antonio.borneo@foss.st.com>
 <20261201105226.1734697-4-antonio.borneo@foss.st.com>
 <20d98a9c-1337-47c2-be10-7707a1b40a92@foss.st.com>
Content-Language: en-US
In-Reply-To: <20d98a9c-1337-47c2-be10-7707a1b40a92@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F7:EE_|AS4PR10MB6061:EE_
X-MS-Office365-Filtering-Correlation-Id: ae018c9f-af49-4ade-66e8-08df56132252
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|261102123227099003|261026121527099003|261026140227099003|261009223027099003|10067099003|261022105027099003|261028144727099003|261021121427099003|4143699003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: Ltlwi3ZtnsHLUbS6Z37NlSq1HDL/NYuoVppC/zXZGNL/TeStYE/Qn0QkbJaytH3Rh5AFfp7MRn8XZfd8Yei+vX4l421ippEtmhN20/UVbZfhmdX/F6dZFzD1JJR9D+yDiM04j+t1Fqsh/EcM6KYcHJ/Djvb+8leWbqYXHyajbRFdR8f4Noj1keNg9O7BZLL4Rc1sn3+y+VwMFS+YiQ8c9rZiUwMsT1/bii4KT2ayJsNkMHdTuc8QzSZ2MlEmPLmduVIN8q2H9E4mOkQLVTijRhb14Kd49ar4IeiAL8jwUqjU7DBzUd8iiJF9UMyhhGX5v1N/SXoOo9497L164LTT5t1g1auRog5BR0CZy3CjCrDqLJnDi3g4Jryc+oruXmX5ct+TnL6DWudu1yOP2zXoqoVP4SxlH37Z3fRa+AUrYkxXEUfuzewhfy6ftMfQ7SwWWP2CgrGV50LIB05LuB/SzjgeuEaUSeDik8XwjJwCuEBQi9CQqn64CGE7T5NGdBP/i3AShUqdZ8Jc9hTd2/gtG9oy93aXTIQvlQJduL+z80E6wIDEIao+p4hbtjc9aMTh3o+P8znXlPSxsQxZR55+7cjK3NflTOAoYGt7VocAVdkkSQSKnHxpoA/1BjtIEm9KTqGbgweQI3kH83gN7HHKYsbWgfTR+pFem11eex3piyI=
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261026140227099003)(261009223027099003)(10067099003)(261022105027099003)(261028144727099003)(261021121427099003)(4143699003)(56012099006)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: RlUbwD3olTYo3t4vYhQY0ec0/FcHBy0tNojelW6I/egTKw1wVAL9v4AoreqzhJvuzMTGVeLRwOxOUPNJgrPYuPFCN9beo2x4GNdWoH1qcSQzolpUHTLu4dTu1QQF1eYXIktc3QfrhCj28IzfCug/I8OR+DmitvcWWKNOQ5pbloSaq5O/SprmGkdfZUN8GT4kshU7ntR5bOEr33GweBf3oEkEEjwevBt0xcMDOiEf85mSoYlT8FZbJCumPufwMC0b6W676tgiKun2f4hdbrYsJUVvmtjG0zz9Cu7H3LIiFtwWyIh8TvCvW4oUTtHge5TQAYCRi+pw5OrxDWia0QMUwfYtPEfl+GRuT0DFSFf05ODHoKR4W1shfeClP18+HD503PrBe5cRs71kp8f/ksyOO8h09K7+daYEB8t2pop4iMdsYSRahk+j04g9sl2amSs2
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:40:28.8892 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ae018c9f-af49-4ade-66e8-08df56132252
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB6061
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



On 12/2/26 08:10, Patrice CHOTARD wrote:
> 
> 
> On 12/1/26 11:52, Antonio Borneo wrote:
>> IWDG2 is not used by U-Boot, but its node is enabled in the device
>> tree inherited from the upstream Linux kernel.
>>
>> Set noautostart on watchdog IWDG2 to prevent U-Boot from starting
>> it when
>> 	CONFIG_WATCHDOG_AUTOSTART=y
>> as in stm32mp15_basic_defconfig.
>>
>> Signed-off-by: Antonio Borneo <antonio.borneo@foss.st.com>
>> ---
>>  arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi | 4 ++++
>>  1 file changed, 4 insertions(+)
>>
>> diff --git a/arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi b/arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi
>> index ef97a1184a9..c9f2b2e8d9c 100644
>> --- a/arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi
>> +++ b/arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi
>> @@ -72,6 +72,10 @@
>>  	};
>>  };
>>  
>> +&iwdg2 {
>> +	u-boot,noautostart;
>> +};
>> +
>>  &pmic {
>>  	bootph-all;
>>  };
> Hi Antonio
> 
> Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>
> 
> Thanks

Applied to u-boot-stm32/next

Thanks
Patrice

> _______________________________________________
> Uboot-stm32 mailing list
> Uboot-stm32@st-md-mailman.stormreply.com
> https://st-md-mailman.stormreply.com/mailman/listinfo/uboot-stm32

