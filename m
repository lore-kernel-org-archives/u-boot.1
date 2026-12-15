Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3E1606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=a2F3OVzx;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=L3rCdy7Z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A767F40AEE;
	Tue, 15 Dec 2026 14:09:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TfNkHeUqD1kH; Tue, 15 Dec 2026 14:09:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2A3C3405CC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797343786;
	b=Beo/Pod53ujipM8UCOeJSRWaIlK95qmXovDzOZrERLvCDZtp4o8Hfy9SxQKSXGtHsQEB
	 Kf/aW9n9oHkr1EN4rt7Iv5rQ+hEhhwlcjqqxAHLrSjI8QddQiQEPwMfFfFHQk90nbEbcW
	 6VrKmw+5E9OVDnD7oYCKTi6hMSv9s5pnw1KSj58ClJcXbkpj2zVVHaMWEmEhSKBEarQy5
	 KJqwnU3rH+uox8ZgDQ29FRnpH8te2gHpZpeV4TxzJ1huGVsSPnvCroZgnS8pMXFxAEHog
	 jkPM+Lr5P5BWImnU+tX3ezvvgz6FQIKZSoMR8Ri7oZclthfU6eMhbbxcDKUOhkdPrVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797343786;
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
	bh=xjvg7Yu/kI9gyVyYPG/8gLF/Owo/Adv2kv9n4oZmQPI=;
	b=hQp4RotpIS/982PvbhhJIpst9nw83jQ1vbqJKE8e9cyomNGs8LRGZFxO0euVv6fYcBNS
	 SznApqFEziOP3c/KPnmPVMQ1Qac35RGLzMsC+MGFI+Ok4NmwsNMaUekazmT3EKY1B8pBW
	 Ax4MJuQrdyMu+okrtf8P0VopI77VMBurM75xE76DbdVeVqIqhc3TntHHMwuk/P/RmI0oU
	 0s+DUjVFGb9p3Ltp19lGCEKHGxSPILs2a446V1TnbTSr20YEauomBQxTc0dl33HCUaCrN
	 I98JEnj1ihBt9/xjOMlVXnFnwZ4HOmt3h5NiJOi6zartRd0JCZB16uHcP1EMtaWz9ZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797343786;
	bh=xjvg7Yu/kI9gyVyYPG/8gLF/Owo/Adv2kv9n4oZmQPI=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=a2F3OVzxUSdMQAUK9zmFLptpDyCc8CeNaxP/pzkOuByIXGjC4wv1vRltQwr5IPDFy
	 hMgO4HVqjB3wzwI8/Us6brs7gNq76cb0QUghHGjrxPnC0qqCEQHwZ9Y7V+Kq7MBprc
	 yevXI1DjwhOG+o3+lQXFR1HWlvr4qK5+VlvZrJprZMVeAvAUch3P/C5n2I4CjkRZaG
	 gKu8Eq5r6R/t5+AGtP682MlIrVrgD4Nq3Hv1aeFG7vKqrrpUeucwJivyIdeRy3hGc+
	 ZQnxKfm2e4vplh/7U0SdHblYrXc6PpV7Lwba3mR0FY4tIQYWJEyvU7RwkPl/r3mHRI
	 Z147vvA7zSDVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A3C3405CC;
	Tue, 15 Dec 2026 14:09:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 430451A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:09:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 34E1D60668
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:09:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J8l8hqgVuWjl for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:09:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A83FB60656
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=L3rCdy7Z
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A83FB60656
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xjvg7Yu/kI9gyVyYPG/8gLF/Owo/Adv2kv9n4oZmQPI=;
 b=L3rCdy7ZDY7fVWerBO6jVHil7pxKaVy4I8G15WDWVXx1Nzr47GRK66EdvKW5ydzKbsxB3kzu1Rdee9dvQFO4i/QQiIo66d0eHOk6ex9g+DObz/gdSirTAy9AFrRS9Imste/KsTRtGIIvkKFWXtVM1dsYbIuv1kniZn0gc9npllPuBArL/F/UlaBQwXG2gYAsahdatcP7KIbXrfX+1LSNvhk8ZQPfaAdAOGLgJzgC6sTARUpUjWX84x8U9VWtKkQsHxsevfa7oJpp6vl39UnzVDnHJhS7O0V8nqjoRcd0IOqkCKK//YSZV3TmfQ82UQOVRBn5OSIMXvE3ES2T9gVXYw==
Received: from PA7P264CA0111.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:34c::13)
 by PA3PR10MB9230.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:4d5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 14:09:36 +0000
Received: from MI3PEPF0000855D.eurprd05.prod.outlook.com
 (2603:10a6:102:34c:cafe::5a) by PA7P264CA0111.outlook.office365.com
 (2603:10a6:102:34c::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:09:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF0000855D.mail.protection.outlook.com (10.167.240.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 14:09:34 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:11:08 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:09:19 +0100
Message-ID: <6690d4b3-e055-431c-b83c-6b667d8abdf8@foss.st.com>
Date: Tue, 15 Dec 2026 15:09:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] rtc: stm32: Add stm32mp2x SoC family support
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Valentin Caron <valentin.caron@foss.st.com>
References: <20261201-upstream_rtc_update-v1-0-c1c5c9f0a646@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261201-upstream_rtc_update-v1-0-c1c5c9f0a646@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000855D:EE_|PA3PR10MB9230:EE_
X-MS-Office365-Filtering-Correlation-Id: 0664821a-dc1b-41c4-43c3-08df5ab50be7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: xiZNjFRUlNSJYKzM07//CmzbLYd28fhTsTCHKA2ZStB+MpjOPCo+cuDMthX9fqZIT2OeZ+nBkUcVBTN2zw5N/WvYaIJ72duBdGNEw0a7xjIMImE/UwwxrnIXELGV7Vssxyn3uCFg4ebbtS8OBof85OIgQaXNZ82PP4cWJAt4ssFdbi6DH/Y3DSzpxSF3WDc+Opwe5maX3u8H/1q/9Iwh5owrLzF34AKsOcaVPtLiNoKXKhniMf/XMASxQB1SBFPf4hyTosqN42ooLw1XdjWWQGgsEwjs1mMcTBjU7AE/xAmVH/h3E1uYZjEspU1npVMMwVNxpqmTtckiOSd7w1uahG2vHy8/vcgoEhYFrXfMp6/xt169v7c4jiqbyNBeIVsVuucGwMvqx3Fhg/O1bcYUs+HUIQ+lGOKM4hER7/uPsaeMr6b1oX5D7JFtRg26XG4hRPNE68QrerLHKrxGZpVvNcB0s7UpKyjcU/nWr2f2H2BqKcVROT+BwzKCU3bbEP5uDDK7ESjcsOReoL3MKXiTNuW+40AL1Ji0EWay2GeapqdEeyi5+fJ2rDJr75ObQcVY4BPt52q1BZnNGzTSwCC9FFxeUNYMCgwvM7zO3RHGUUnxSwQD/upyO01ALRguMkLRrv61VZyqKF3AxA3TgXPwX36d//ueow+kONmVHzI0Wq6klzrCUviKd4cm2picGEQcXAjzU5GGwsGfUg3tHbTi7w==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Y4quIBMHclIG9DdQhkx7tslBhMi9L0ThWaMKE6+NR28VuHIQDhgcDH5f8GswhKLHsWRf7UusUjrvioE5Ekr2IS1lKpBwEoP4ZP0XfzRA1UDuDnjByNyg5X6uyma0JuQACKPgKHuncc9vSYm0yVaQpN3ctuO2BjpGSGeCfBJsP4iDSE5XKRaQdAo5gdhMHBWA/yzuMiIis9JuO+/BJ78rNl5LtSO5BZhPkSIS4y4WXXEjm5/S7tMxTNb2+shP63cYiwHGOT22b/SoC0t55BbghKl7uiQF3qlumFf1mBWrMViX7ujF8t/yJL2kj+LFBpv+Kq/E85jXIg5NREop6Mat+VGwbacjCymcGDOHnJMHlgr+7Uufi41MFsZtTXWMnTIx5HIZ1nCNiEgFPUGRNA/ZL/ht6alGXoe9Aq9cQcRzpx0vPoUIUTnFBPGf6h34hwla
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:09:34.4778 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0664821a-dc1b-41c4-43c3-08df5ab50be7
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000855D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PR10MB9230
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



On 12/1/26 14:57, Patrice Chotard wrote:
> Add STM32MP25 support and enable RTC related flags to :
>   - stm32mp21_defconfig
>   - stm32mp23_defconfig
>   - stm32mp25_defconfig
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
> Patrice Chotard (3):
>       configs: stm32mp21: enable RTC related flags
>       configs: stm32mp23: enable RTC related flags
>       configs: stm32mp25: enable RTC related flags
> 
> Valentin Caron (1):
>       rtc: stm32: add STM32MP25 support
> 
>  configs/stm32mp21_defconfig |  3 +++
>  configs/stm32mp23_defconfig |  3 +++
>  configs/stm32mp25_defconfig |  3 +++
>  drivers/rtc/stm32_rtc.c     | 56 ++++++++++++++++++++++++++++++++++++++++++++-
>  4 files changed, 64 insertions(+), 1 deletion(-)
> ---
> base-commit: 42680af8d15bb49201b298ab5f62058051c13083
> change-id: 20261201-upstream_rtc_update-7817b73f01ac
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>

For the whole series

Applied to u-boot-stm32/next

Thanks
Patrice

