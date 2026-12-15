Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AB5606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 08:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pShVYmW4;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=cwXUr/93
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 086D1405F6;
	Tue, 15 Dec 2026 08:36:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U3bbI7r6qHqE; Tue, 15 Dec 2026 08:36:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 210534055E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797323768;
	b=Mt0js86hh4Ejn17YQN8mhxg8gcaepF6Q262RtQdRYPIVdDgdc9uB6+/3ePzdor73+ZKR
	 tz5MZWU4ix7a8eQJVTOkXNsav6vND2JiUSUQ1yBesNFoOApalBQCBuKO8/xSKZkC9Q7Kd
	 bAkVCu2Aiuu8KosppgJ3H4Sk+Tbjn+WD0geQm7MxzEbdC4Glxz+kyK7hEex86NtB3AMrR
	 PlNv2RGDeEZRpXN5crXMQ06NZpkCrroq1HUAmXdBlCza0GVyGFAvHgOUzbEX+wk8YvrZk
	 Oqb8NHa7ErHhBb4g8Zy0MRJdTNWimHryNQP6y6f1NycFM58OVu3bCqhtRzuhW5wgF1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797323768;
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
	bh=3X1Rrb2lbfIoAWyjsZYknGyJ8ZtRmvokaoI4RKXqEPU=;
	b=UljMut+KazMTDtTU/UxrgeQjYKtovtYo9fzuIqNx71sfHa+KaskFGwRUP2wP1NLSYK/m
	 2kY1DJM55yr9aF2MN1d6C1fKUlJ/FT4dtcHh/BVeYH9hDo1dP1ZzF87sVDlmh84V7p4m+
	 WYu0pJEyjhOElTz0l/aO8KvtOdQGqN0pdISDOmjfxGaJOkPMgvu5qU3eY1F5Xfu1+xPK1
	 HJvzhDb4K88UB3mPzleyvaTWEKhuXb/g9Z5T/iPFq5XxsTlJVAhImO+qHS/hALjp9/xoM
	 qp29BtDZMeTyo773LHuxPUy2zN8BPPQpOTIKU5a/J6NVTwFQFPl6Un9FoXv/7dIMqXw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797323768;
	bh=3X1Rrb2lbfIoAWyjsZYknGyJ8ZtRmvokaoI4RKXqEPU=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pShVYmW4B8OaYSyW3zyy7wEVLiANzBtgT27CisWYBgAlR9lDVkbvJ0Q0dtfnojkoy
	 qMYU6Vqqbzh6KlMupxtqWjUSxpinWer9oQb32KRfNI/6OZGF1u6BmhUvMI4yfdKSeF
	 87aFb90g5ppDzhvPTruNM2wNMl6xmXIo22iQD4Sy+55VaNA88IctdPQ7GbFCfyee6C
	 +POGA6xtqpaQCfGJBtBgfKE4oDxvwSe1zyRJNk2VSBCYC/Xmpg2kYzmXWr0Lh7z7Rl
	 4AHHqXeMEPwyFytU8AoIMbBPhQpEJz/I+bgqR3a2ge5f1az5GfzjFBZgSBLQhiE7mm
	 cKOjFqsCZnbZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 210534055E;
	Tue, 15 Dec 2026 08:36:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 14EF425C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 08:36:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EE8DC606D9
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 08:36:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GZM5KRaUtitE for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 08:36:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5AB27606AA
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
 header.s=selector2 header.b=cwXUr/93
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5AB27606AA
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 08:36:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3X1Rrb2lbfIoAWyjsZYknGyJ8ZtRmvokaoI4RKXqEPU=;
 b=cwXUr/93thoMvHBtP35ZhO9JwsZnByILJSnFZSwH272EjZCFG4VPFNciN7tihbQM2xohDMvXwjtrseXP4Bj6X9V7RVdAFgyjA8w1wR99Tf6YmBezQK0d0kQh7zQSFpoxxOA1+G4ovd62v6QmiMvSKvp6Pz+Yg2wxbQoGAcHJ+1W+m+zAHM9NcrNlBN9kc8faEi0orRyyVXrkY41ReK6/z3a+e2GsgZFMq1TU1Tfpex/w2u5G+WUPHfNhykwJ2EfRL9r4fffxFSFzw2Y4SgtUqd3mlG5yVrqjdtolp7yFDwNt9CIfHd5Hv9m+IBYNuehvmFAQ4VjOjSjFLMJPol9D7A==
Received: from DB3PR08CA0024.eurprd08.prod.outlook.com (2603:10a6:8::46) by
 PAVPR10MB7089.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:319::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.5; Tue, 15 Dec 2026 08:35:52 +0000
Received: from CPH1EPF00000526.eurprd05.prod.outlook.com
 (2603:10a6:8:0:cafe::49) by DB3PR08CA0024.outlook.office365.com
 (2603:10a6:8::46) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 08:35:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 CPH1EPF00000526.mail.protection.outlook.com (10.167.241.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 08:35:51 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 09:36:51 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 09:35:28 +0100
Message-ID: <abd58fc4-29a5-4818-9b2f-489bd92649fd@foss.st.com>
Date: Tue, 15 Dec 2026 09:35:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] doc: add board documentation for stm32mp2
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Kamil Lulko <kamil.lulko@gmail.com>,
 "Dillon Min" <dillon.minfei@gmail.com>
References: <20261202-upstream_stm32mp2_doc-v1-1-70897bc07169@foss.st.com>
 <67ef2538-62f5-4e0d-bbdf-a512b4ee348f@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <67ef2538-62f5-4e0d-bbdf-a512b4ee348f@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000526:EE_|PAVPR10MB7089:EE_
X-MS-Office365-Filtering-Correlation-Id: 68b7ca44-71a3-4b6d-234b-08df5a866d51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|376014|1800799024|11063799006|56012099006|4143699003|6133799003|3023799007|22082099003|18002099003|261009223027099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022113327099003|261021135927099003|261022105027099003|261022075727099003|261021123027099003|261102130727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: pHWOc3/3fzZ7y5Z/F9JgQND99TaPjOsIYRk0jKS+X3/VpLR0uOED9bDOPjoBtRLgU3s3AK4c5zKD5MIyhWVn4kpPymvt2T64VN6xYFzCd0G0kJtjqxB/9M5fbHT33l+YiCAbOLjSVK/AgpkI9jBMk5/xshn+cvvL+138K9LwZ0M/fHJwFGhoZo3uBFNJI5ArlKAVlEptfl0uw9TuLihVQzIn5/3wTXHrB3nSoJlkW7BlecvPf/4YiYn3/QltLI2p8uGKfKtghZuasTZMvKmB/reEszjYlztS9NNTufOsnAZS1d+5nFIk76JbMR3HzkUIWTD/7kEtbNhHz1z6DdMQY+UhQLHQ6496ajhlz0KYutED6o4mfnEhghj4J0H6ZAsSosUJWlK2/zWXvVIDFMXYv6lKWgYbxi5AdCMlxWHW+6l5+Oi/VEFDIXTA1K5HzsALj2UVQunvbGkQhNUHmoNDZCJAqTChVIfg/7GM1XoRqmz8NSgLldy5qJ5ZFGpzduWrL88Y7hWGOtHmpaZ5Ip8VIPiXBX5ivXhYrT4cPbo7KbE3BDY7Kyz/49Zfbi3UzjvZ66SOvZoPQu3y3ha097hQQGsaCQNWmRLL1UEmqgTf0zYSDoYqJ9KYKEosx+UwMLUIn8JzA7JlRMAFXeBCqpRzyqTOVzAIKY0XvmdxGk5Hc3duRqmclzGK3vqc0ys10dd9
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(261009223027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022113327099003)(261021135927099003)(261022105027099003)(261022075727099003)(261021123027099003)(261102130727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SEPnk3QeQBxknARnVkEoo9fT8RJ7GuO1yUZNJxBCHawC3xMyYB015V40GKccKv6Ct+H+U4LWv6OyIXNaiWi2sOf3uWpTi+St0nnhljuKyjFJZqxUwdxwlALKuWHpDDMQaQlEdSvFvsxhIc0SuDVJ1L0BKKtDI+TW8lDFo2nQ51JufnL9lF3jwhKuPU8SEuHnsZqqH+aGDdGJXfX51LEBvoiBUGu+ETFn8fZLWKY9VFAsfYH/qCxMQ52ERxk4pTWTtw7wtmcpKHm0lZPoeBuyY5+gWEGN8HW2MWEa9qGJr2sEs1WqkfgV+DSzAqJ+FJUo1f0DvjpTLF101uGwbMzFKatVNAGyEH4YKTRzxbu2Rr0cKfSLa2COYdzgTc0XF1Z2S+Fc0rA1lLP6c/Pk6JvDfonKbYv9N34oHTVpWeY0w+kksPkRzaT3ky27QjC3KBAE
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:35:51.5011 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 68b7ca44-71a3-4b6d-234b-08df5a866d51
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000526.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7089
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



On 12/14/26 20:45, Patrick DELAUNAY wrote:
> On 12/2/26 09:52, Patrice Chotard wrote:
>> Add stm32mp2 board documentation
>>
>> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
>> ---
>>  board/st/stm32mp2/README  |   1 +
>>  doc/board/st/index.rst    |   1 +
>>  doc/board/st/stm32mp2.rst | 587 ++++++++++++++++++++++++++++++++++++++++++++++
>>  3 files changed, 589 insertions(+)
>>
>> diff --git a/board/st/stm32mp2/README b/board/st/stm32mp2/README
>> new file mode 100644
>> index 00000000000..b9ec3c965db
>> --- /dev/null
>> +++ b/board/st/stm32mp2/README
>> @@ -0,0 +1 @@
>> +see doc/board/st/stm32mp2.rst
>> diff --git a/doc/board/st/index.rst b/doc/board/st/index.rst
>> index 2a8a4ef3b84..4aece52a079 100644
>> --- a/doc/board/st/index.rst
>> +++ b/doc/board/st/index.rst
>> @@ -8,4 +8,5 @@ STMicroelectronics
>>  
>>     st-dt
>>     stm32mp1
>> +   stm32mp2
>>     stm32_MCU
>> diff --git a/doc/board/st/stm32mp2.rst b/doc/board/st/stm32mp2.rst
>> new file mode 100644
>> index 00000000000..115b1d58cd3
>> --- /dev/null
>> +++ b/doc/board/st/stm32mp2.rst
>> @@ -0,0 +1,587 @@
>> +.. SPDX-License-Identifier: GPL-2.0-or-later
>> +.. sectionauthor:: Patrice Chotard <patrice.chotard@foss.st.com>
>> +
>> +STM32MP2xx boards
>> +=================
> 
> [...]
> 
>> +
>> +Everything is supported in Linux but U-Boot is limited to the boot device:
>> +
>> + 1. UART
>> + 2. SD card/MMC controller (SDMMC)
>> + 3. NAND controller (FMC)
>> + 4. NOR controller (OSPI)
>> + 5. HyperFlash controller (OSPI)
>> + 6. USB controller (USB_STM32_USBH)
> 
> 
> minor
> 
> boot device (based on DFU) is not USBH but USB OTG DWC3
> see ROM code BOOT_SERIAL_USB_OTG = 0x62,
> 
> 
> + 6. USB controller (OTG DWC3)

Ok

> 
> 
>> + 7. Ethernet controller
>> +
>> +And the necessary drivers
>> +
>> + 1. I2C
>> + 2. Clock, Reset, Sysreset
>> + 3. Fuse (BSEC)
>> + 4. OP-TEE
>> + 5. ETH
>> + 6. USB host
>> + 7. WATCHDOG
>> + 8. RNG
>> + 9. RTC
>> +
> 
> [...]
> 
>> +
>> +Build Procedure
>> +---------------
>> +
>> +1. Install the required tools for U-Boot
>> +
>> +  * install package needed in U-Boot makefile
>> +    (libssl-dev, swig, libpython-dev...)
>> +
>> +  * install ARMv8 toolchain for 64bit Cortex-A (from Linaro,
>> +    from SDK for STM32MP25x, or any crosstoolchains from your distribution)
>> +    (you can use any gcc cross compiler compatible with U-Boot)
>> +
>> +2. Set the cross compiler::
>> +
>> +   # export CROSS_COMPILE=/path/to/toolchain/arm-linux-gnueabi-
> 
> # export CROSS_COMPILE=<path/to/arm64/toolchain/bin/>aarch64-none-linux-gnu- ?

i will update with your proposal

Thanks

> 
>> +
>> +3. Select the output directory (optional)::
> 
> [...]
> 
>> ---
>> base-commit: 42680af8d15bb49201b298ab5f62058051c13083
>> change-id: 20261202-upstream_stm32mp2_doc-096a466c9e9c
>>
>> Best regards,
>> --  
>> Patrice Chotard <patrice.chotard@foss.st.com>
>>
> 

