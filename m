Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11E0606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oUFIRZIG;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LnHeab3c
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6DCDA60A7B;
	Mon, 14 Dec 2026 17:15:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wDTyu7VtP6in; Mon, 14 Dec 2026 17:15:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 094AC60613
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268520;
	b=OOfQkzTjjaq/zjPFXPKgLJFii4S1ddrSeMRI8Q71AzRnI5ikSZiQtOLHizl9bVOiAHwO
	 YpKCsuAVfCJd16oq4RD566hqCWrS5zT/L+uEYO3NeJ2Cq/48wJDP0mYBq3Ra43r+bdbsj
	 oAhf8TMd8mQe9wzuWKoJkHs9ax9TsZU7w4ZdzIdfhYdSTaQzUnkgT825XQGsbw9LfLBWR
	 B4P0lxo1Z1iIFmOPdCJf7WDHwWJKaw3PP6RZX9CHpSrLAqRhRHVNSZf29NKwcuDLuAyNK
	 OPYl/VP5pNmRgo6DP6PmzH7brpqDkieaesT25ZvGfh7KGo/+La9Grllr1rS0z6E0mMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268520;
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
	bh=7M3nuCqpdfAPn4qlxk34JZAQ/dKz/Eph6Wdkrd7DkYo=;
	b=jLCTzGoqbvdBLDM8hd9JEL5EDhGVFUkSLBCdbmCQw0nuAZwZaIRZL7dldMjzRwiy87f/
	 zL0CUJECwNeqtJoWhT35sWN7BJ/6ZCYcWj8UBZuBP/BwGfeW05wy4zO6qJb0WFDr/esiq
	 PrvnxdFYplKyz6qdjKKPb33QwUyP2q6gIZO8/SaZWYQqmseijUZQQD4VywYAdXIt0Vq39
	 neTtbeNxYgdlr1gfn1ixgBLeAbnLKnwg9WWi200GzexnqSRHrIyrTdmNzsaognxQJjJO4
	 8wLT8Q5JF9l645NotRLwvJt3WhGPYK82vXnNqjGa/a+0RbUe0LshVkVpXAXE05rlkkQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268520;
	bh=7M3nuCqpdfAPn4qlxk34JZAQ/dKz/Eph6Wdkrd7DkYo=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oUFIRZIG4bJGd9Nc16z6nWLix0mBFdFvRR6RX6qHPfaK04YYfhWS4t7eOceMCqQE5
	 3Pd2ZLq67KOzUCMnOfUrog08ecHrHgXwLvoSrw+6kcbLni7plBcBqjJVaAQydgi3QA
	 1CbRx0vaYzq5eyC5jvRxV56L26LGt/cyiz6WGfFdpeVYgnkNJHXnGkzttGxgdv6Wrn
	 dV0e5ydkmAGLZzzG3cRAcy2H21BIrDG7cK1wqO38bFGFlrV0F6YXvQ8Sln2Ow0HvAL
	 UhtVAEU2MFXzhY3MJdHVaZyQw9tCZgUIMG6FTqqkzxLLolFZiNUaeCLDagq6O1F0A5
	 8B/aWRIVwLhUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 094AC60613;
	Mon, 14 Dec 2026 17:15:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D9FFD25C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:15:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CBFD2406A2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:15:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n50YWzwlXw6G for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:15:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 982F140583
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=LnHeab3c
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 982F140583
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:15:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7M3nuCqpdfAPn4qlxk34JZAQ/dKz/Eph6Wdkrd7DkYo=;
 b=LnHeab3cnPOGw6izNssAXkrOjJ55pkA4hFZjtRyLEwpqb7JuiL35RIuEZHB0PPSgWsDi/gDXNVASjaqEiFNR1B7XOeou+0wdkHflvQA9bLyIDq6/G2SA79EmiVZ9lTPdaXkIQC1YzvpEoOaaiShcayxxqY/COsmWMgoHpz3PMUU+dj0MneB7yWXV/rX698/8SabCRdOgm1Azv82D1jBuXdd5RpF6U+vf9kwQJ0R7nDMYiyj0yI2j62a84hS2bne8qBEHfC8JNwZPnOM1NqIqRRYUCf4XQQYwNynNXro4Ett6IEme06STFWZRmKjTc0GeRkwb6+ynBN0sNTvBbEIaZg==
Received: from DU2P251CA0021.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:230::24)
 by AM0PR10MB3538.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:158::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Mon, 14 Dec
 2026 17:15:12 +0000
Received: from MAD0EPF000008C0.eurprd05.prod.outlook.com
 (2603:10a6:10:230:cafe::c) by DU2P251CA0021.outlook.office365.com
 (2603:10a6:10:230::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 17:15:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008C0.mail.protection.outlook.com (10.167.241.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:15:11 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 18:16:44 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 18:15:10 +0100
Message-ID: <1e987913-10a2-48cb-ac2b-151d45631bb4@foss.st.com>
Date: Mon, 14 Dec 2026 18:15:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] configs: stm32mp25: enable RTC related flags
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Valentin Caron <valentin.caron@foss.st.com>
References: <20261201-upstream_rtc_update-v1-0-c1c5c9f0a646@foss.st.com>
 <20261201-upstream_rtc_update-v1-4-c1c5c9f0a646@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261201-upstream_rtc_update-v1-4-c1c5c9f0a646@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C0:EE_|AM0PR10MB3538:EE_
X-MS-Office365-Filtering-Correlation-Id: 505edd68-6df1-43a3-abea-08df5a05cfe4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|261021121427099003|10067099003|261102123227099003|261021123027099003|261009223027099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: WvXBUsvpMDlLNw9u88z0yH5K29sVh/m1+/bYMpnggFBusmW7oZNfEkvKhvii0uKf6a3CTMwB9facQlMzBW4l2eWyLi6nffjsYFk1jICoXnZEvntSdZAQrn6YRmlwoSphPP+gmGZVxKmfPm1Aj3BZNTYRtGEZi2Rd5N2uHa7OfIPRWDoIZIkvlkx6BXS/a5zU9xnVF9ffHXSrwPkCNmImZV3sCbk4azkiwb2V7afrGzwvvwx/BadNkStmtcPFpcU6OAtfAo5amqygVxc7Gn1h6bEHEUUKiX50pwyuLuAelUAdqWeZY8oEzeMGcUyy4wQuf72wRmj4nvvtIHw+Oid+3z0HvkDOVZeAXmUhf/G4Y2W+m4hXI1XruqkGoePbRCN20qdJA0ipsnVDyvs1vjiTamEcWkyy4Zqsna5X1tx3TNmK+5aDTS37oq8XAs+43gvs8zhnfsWa/8uKcfm50ihJVMX88dYQ+Z63big7VOqjpZdoJK045nTGgeC8t7bFGuYXq8NpeKfYcQr2nHRUI0G6ad6FF/DzB6gq+EmxNlaTol1w/kdPGcDDYO9RU+ENj0GL79e2DBpf6NaKqvhylms0JdkM1rMjqGAZ12UlA/pMihUlB75HJuEfpE38NkxgdZhWw9Nb6T3tlZ5jc46xdk1ZarKow2qezPYhPnpgSIYwNGH/S/Vh4CPRNOPKvluTAvbw37J8HcGQk/TZ6uUTyacE7w==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(261021121427099003)(10067099003)(261102123227099003)(261021123027099003)(261009223027099003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wxZIr9d8d7gSdWBzGVXoWNsfyjVc4sYcXBVdkDvaoqUDeJqVaF6pfPCUrAoKjHsPXtRMfFWZtBK8OttFQD2u8Yc4ayX5V/0Y98Vt/yxQaqGwBHCu1XXAmCyP3b9EOmFjHNWmgoeB97ueKvOcBoVndQPH82JbIAEYJr+SyXACPHGDKOfSZijm+jg7I5oSCBZ/ySIAV0Q/gmAsAW/QQ3cZdrxHR2EnYT84sdNyhjtlkwH7sViyMkJmDq34NvIFXdrryzxUgn1Wn4xDmrUyaLdbBixIMm3WSblVfXQ+ISRJflLhcVYibPVDpn0VIRJldZkLlcDXJ8nLRdox/5UkRumYI2AoLCNtUk6guJ37Wsv0MN9zMLWRs5MV03OZAH3ItU5lZu/OD8ISxdUDRAGyQB15wCUugR7JxUnj+LEOPGI8w9dP1AI2gYZcgiPCQCpOA5FA
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:15:11.8071 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 505edd68-6df1-43a3-abea-08df5a05cfe4
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008C0.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3538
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
> Enable CONFIG_RTC_STM32 and CONFIG_DM_RTC flags in stm2mp25_defconfig
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  configs/stm32mp25_defconfig | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/configs/stm32mp25_defconfig b/configs/stm32mp25_defconfig
> index e55ca2e3f0f..103d74f5794 100644
> --- a/configs/stm32mp25_defconfig
> +++ b/configs/stm32mp25_defconfig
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

