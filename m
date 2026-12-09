Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCFA606A33B
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WVD91Kph;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=JFlbSC/W
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 30BD840588;
	Wed,  9 Dec 2026 16:40:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MzMw1mt_B4g3; Wed,  9 Dec 2026 16:40:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 480724057B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796834429;
	b=N7ntIdi6J/9JnaI8iw1wOMXJMUycVrAGPhXv10NjEr436xADTtxyp0SKj3o0ZtcahDFL
	 fZc7ZmIJ3rsVRh05Vh4H0UH9rWZUulcuLUqUmKXIpRR8RCWyD8WHE1iHMY98AF708caHV
	 nfA7cSna+0hUxbPELg7mXuRSpZ+/tHirxBf5mRf3LHDUykQINvdoxKncK6MDmqICZpD7P
	 yCavQdGazzK0MeUu+GQTFwu9YPUpRvNEnoriecVoakq3tsRiFD5A/vUOkYTo27+1ql0lE
	 pXINsEVVBVHE6M4CHS5KqZmoI0Eb3ZVluF5hXlmk3sQO9CfjeQ19nydHvp/yL7h2paQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834429;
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
	bh=yaD8QBA0HI/HDC8E4cuXDTIe0hmiSY1qYHloLBUTM7c=;
	b=j/PDTnLDIPBRipBGjDlQMYjzwXwBfXXNH2fu4A8meLJkK9i7LkgJ/4DKJUN00bKlysm8
	 5WuOApwX5IHhV6PSX9O0mvmblxW+quE9yOX3zlVUIdPler98J2yej1l6nL/GU8tNdcNMi
	 CwrDE9YvlH9AGNgFfv0JN0ymy2YRllYGX47oHb/b0gpDVVJlH5kxMx+opRBbeyC7Olctj
	 StF/ISXiMoNwhSa06JBPud+j0oPxnAUbgEFFZnFYJp/IguHwjt86ePFBEqmVtkERbXr95
	 5hRn/O7+kFSknD4rpb/ZNQRZ76kMfXH3LkSe+WzXCP7rSzzaH3SkEq3rJR2wVIAm4Sw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796834429;
	bh=yaD8QBA0HI/HDC8E4cuXDTIe0hmiSY1qYHloLBUTM7c=;
	h=Date:Subject:From:To:CC:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WVD91Kphd9Bny9yn1h9DHrsHtKz8oYnrAdjjd7WFFP8G7yI9JyvLQrXZH1txZbbjl
	 uUs6Vdwr74HJSDxaazPRTdppdslq0JV8cbz7OkDEdS8sSwhR/1HNd/fgZcgfvNx+IJ
	 cjfFwertNyRicN3U0XOAuNRCSuURQ3gbBDrROGHwbdYyQ18HJMLZZkfi/kFEjHR6RI
	 NMaDFi1PcUBlRqL+coCMRd3z0EiIrwTbiy5jYkbNWA2Se+88If9OHD9ZWDCb73OoTg
	 jICZpIB+o3/7pe2USbs+MEnSdR1UgcDeRDLJlB7Nr3BCcxAI62y1YCipD+rEh6Vz+U
	 dFpE4WerVRk5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 480724057B;
	Wed,  9 Dec 2026 16:40:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F3B884DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:40:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D925D40136
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:40:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E3vZlLQjO4G0 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:40:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C542440048
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=JFlbSC/W
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C542440048
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yaD8QBA0HI/HDC8E4cuXDTIe0hmiSY1qYHloLBUTM7c=;
 b=JFlbSC/WdVjJ24kMx1QKyl4GSDn9SMt1i8xDnISDNH1iXCapfbAL5JxcEBVU5VpXRIBwRt9cGQk6C74HVvO1K3p1Os/R6xJhME6c+wL3dDcdFxBbJNedE7jjkXDK7+Ve5tUj5J23uKGRiGKoseFMijP+Unugjh/CUx538nIiyYNdCRoAykvdXcUu0Kw2XISuA4dnKHWXA1MuKr+s6YpzUXrnouZ906mLmy9gotgeCbCprv9g8BZkcRlsh7f8HZoFafpYGeobc7fsLMYKrukioWXBpLJOk29IlU56pbuUlWyHy5PI0w8a17pXFQPqzMgS6VG4Lk6uXAhOo0nBKypO3w==
Received: from DU2PR04CA0235.eurprd04.prod.outlook.com (2603:10a6:10:2b1::30)
 by AM0PR10MB9646.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:73e::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 16:40:22 +0000
Received: from DU2PEPF00028D08.eurprd03.prod.outlook.com
 (2603:10a6:10:2b1:cafe::5c) by DU2PR04CA0235.outlook.office365.com
 (2603:10a6:10:2b1::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:40:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D08.mail.protection.outlook.com (10.167.242.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:40:22 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:41:16 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:40:05 +0100
Message-ID: <683b7cdd-c36c-4b9e-bef3-4dbb2932f4c9@foss.st.com>
Date: Wed, 9 Dec 2026 17:40:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [Uboot-stm32] [PATCH v2 2/3] ARM: dts: stm32: set noautostart to
 iwdg2 in stm32mp157a-dk1-u-boot
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
To: Antonio Borneo <antonio.borneo@foss.st.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Tom Rini <trini@konsulko.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, Lukasz Majewski
 <lukma@nabladev.com>
CC: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
References: <20261201105226.1734697-1-antonio.borneo@foss.st.com>
 <20261201105226.1734697-3-antonio.borneo@foss.st.com>
 <c260f0a3-fb4a-44cf-ba2e-60010a065717@foss.st.com>
Content-Language: en-US
In-Reply-To: <c260f0a3-fb4a-44cf-ba2e-60010a065717@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D08:EE_|AM0PR10MB9646:EE_
X-MS-Office365-Filtering-Correlation-Id: 424b0f28-fc96-4954-a232-08df56131e5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|4143699003|261009223027099003|13003099007|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: Yq7hStAHe78EjAqcSBhwTyZRSj8S0DR/P/mbQhLDjUZxxhpiYNNv3Y3mky+3KHo9a3SjQnydPrIpb7qUn41jj2/1vXzsmZCEqP2uvwnPHnQGHoQBAs8P4bS6+Khx7id6zic0YOFJMWw1VylRzKPXRV/sju+VIuz+NVqnWmobwMpEfnoILJS7XRMhkA31XL3XK4FF+vx6SkOmzlwhRqmGt84SRw0NpxNqobeMQ32ZHxE1t7moSBTHILNrKnChcab3WXGeyN2i4RXjcn16MiYqXvZdQJ30i5hr3+09PyJNACtR11ykbCzK/fxaHuZIV4vr6cpSiw7qEglb6qyVVYk7696tFEFBhPFxQlxf5tyo6dpdFHwCVLK3Dh8AqcYeU2HbogAwJO46NCCi8vsTNoz75c8AVH2MudXViGTbi/fPrZ6si5ZF0BQKflkCnXi9oyomvkxJzw9FynCfcQBJUpjkHp5ZvPgJjuqxYBkMloQwFyZAC78+DlYblt46553qGb6heg0U5aLXTWmnVkvV8BTPoV8wembv+2PTELlOO104skoHSiAX4WDdfXs6HO5RvWc4uTsuqRAuQNMhLEHBsgjAgVJAMz4E10VeQoufCvaZIA6Uafw088pXlE+mDXDkWMhUQKU6Tp0QgqxzX1ajYP2ko2l3qPyy+W6986W4tmGpCpc=
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(4143699003)(261009223027099003)(13003099007)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 65c2fY3gA1cRnt9bgTJY0mkX4KVeYg5hVVYsNLXSBggmPPQR0N3z+Y+bFhD/HbjF6foEKDaexgSaR7iaqgrxCnZQGgN59eBnn7HAleK0DvIQHPZNw6Ff1SGvOzijAzSdYB4sJcTFhKO7Yfyr3EFkOui/mmDlCVep/MnsxeVTYhkq8jpSYSu7B+Tq0g/yBn0SwHwZ9jvbCEZRffj2/WGWVIeiURDRi+nrqQ4K2tHkUyVOIG4cYkF/C7CGOHVbqSK/O1P/0I5oij6pq+2mRCBXixkArY5hABqxRmCIoFKtkTA+Tjl6VuNz2CKQnu47b4CsJDqBdiZ/VZxHGaAUoiHwZ20oo2VRhl1uO5PiFiDoqKS1KYO99Cl93/H95zEr8mSn7OqBzzc8mJjgCa65WZGdn7QxwSAXbaBF8FtMTgo+CfpFQwsO0a+twcepBC3c6Vrp
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:40:22.2509 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 424b0f28-fc96-4954-a232-08df56131e5b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D08.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB9646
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
>>  arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi | 4 ++++
>>  1 file changed, 4 insertions(+)
>>
>> diff --git a/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi b/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi
>> index 78ebc3d3ea3..29e11fa7d2e 100644
>> --- a/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi
>> +++ b/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi
>> @@ -88,6 +88,10 @@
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
> 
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

