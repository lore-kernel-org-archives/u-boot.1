Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B99C606A321
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IH198WqA;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=By5PVY7C
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 51F4660897;
	Tue, 15 Dec 2026 09:42:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8sCm-UamXfi1; Tue, 15 Dec 2026 09:42:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 21309607F2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797327735;
	b=J6a/uOF3xGr8N2++Xv20vzZH5e1EX8vZ6pAm89aXAQ58SKiySdic4w35uzHMO1vft6OV
	 AKI9lJzh9gVcWUJB8zE8YExf0d4AoQoDZzVN+Sggl67J/Ql5P6rKKhGxU/Daj93xjw2Z0
	 rcE5wDhUtoJJgEWbqUzw/xvZlF0Fae1tewt5WplS0XBDuTSUCgaFQtLDumkvwWDm016Z6
	 3DqQEMkmQs2f3JqcjSvZf58mSNTJJIuqBSWyJ4JOs1aCA4cdUSol4903pYJMXBYjuf8rg
	 ORsIIIOL7ObYSN9eUwfFkfvfAo1j1jPGAsH1U9XQnW6576bkJNwqeXcJvJRexpIQtrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797327735;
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
	bh=QbrGRtlw0hBQb3Wjs5KegACIW/GXcfraD+/h1WV8pGo=;
	b=pbE066bkbHAWcbqIAdQjdjelEkdOvzbGEa5FmltcVkgbr7LQ4xc0iMagABtxgt5zX0xW
	 dz+U2wUR5iCRkTc8Aey3/ns6Z4Xly3733Evg2zD2tC156XLBicK9vBqEM9O8kpcdPhox4
	 XKSeWHwLIXyCdq1eF0yds3iCwLRIG4ILjiAo5nNK3wKBCGh7APVzT7S9WkOTNTo9Yb88O
	 EU7OrPRY5NNNmwnhQKAovoqdbEe9CCHehfCOp1yJXVdwoS3M1TNUG0/fi0ayBfYn+NDqi
	 7EZicpPEk5EC9GJEAabkoII/XIdrlt5Kn/BTmd/XCghRIYFzzYHCFaqQPdcBZyy6l0g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797327735;
	bh=QbrGRtlw0hBQb3Wjs5KegACIW/GXcfraD+/h1WV8pGo=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IH198WqAzgWE9ES48ef4hKWGQp0NWThsQFSkTgzxxXPqXxT/jMMC+SLI7memxa1t3
	 xryfJi+tiK6JSxn+qObyhPGenn/JOZGXaNFEpAD/14Fg5oPXNxjX+3kbzhd5G+blON
	 TM3a3tKV0NCN7GqiAvaCecX/kc2mCf38E1Ia2iKZL2XeiAB2TkS/7d7O01p+l9WOyd
	 CpdWNAJlDcW27kCmjhg7+hegcN3nir36dhChW8ayHeQ2r0sMCvEGHbZkQY/jV/9elZ
	 HU8fC6cBxt6uRsIdnUH6N4kRChz4vtQ5Y6li6vVH7puE5yujenFu4Hzw9E+KDWSQjE
	 lTS4jU7O9b/3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 21309607F2;
	Tue, 15 Dec 2026 09:42:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F98D13C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:42:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 153E1400FC
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:42:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NzeFIN9ZPZun for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:42:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C9C1C40042
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=By5PVY7C
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C9C1C40042
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QbrGRtlw0hBQb3Wjs5KegACIW/GXcfraD+/h1WV8pGo=;
 b=By5PVY7CpOYqZ3BeMaIUjopdGN44N6ksklpvnTX7/X/cID6DHA8AyIY2ZvDp47fWvi211iQs4iDIIkeq1XxuHC+SlPRO9ATfKFIhqzRDf+fA0i93QLAjAJYPNnOtLT+kmao96xPllJOiB5xQHm5ahE8gVx/Tg7fMPRY231o+CQTUm7LYDG5sbGdf/GP5abBJ0RxcgH9/ey/myiVq021Ja4FTzPqXoFWnL9j/BltXXlvB2FUxUHNoAaETeGrsNLOKTmR1Owr1SdA1F1IN7ykvYc01pgQSjmVht5qmQF5Vi/sw9vmsVG+eZ0wj9XlMlHeu6WgSk6VpeTkX3uvJEVTVRQ==
Received: from OS6P279CA0153.NORP279.PROD.OUTLOOK.COM (2603:10a6:e10:39::13)
 by DB4PR10MB6944.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3fc::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 09:42:01 +0000
Received: from WA1PEPF00009B3D.eurprd05.prod.outlook.com
 (2603:10a6:e10:39:cafe::3c) by OS6P279CA0153.outlook.office365.com
 (2603:10a6:e10:39::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 09:42:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 WA1PEPF00009B3D.mail.protection.outlook.com (10.167.242.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:41:59 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:43:07 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:41:33 +0100
Message-ID: <cbea9856-4b9f-47e4-ab9f-53d11422c5ce@foss.st.com>
Date: Tue, 15 Dec 2026 10:41:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] gpio: stm32: Isolate RIF related code
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <u-boot@lists.u-boot-project.org>, <uboot-stm32@st-md-mailman.stormreply.com>
CC: Tom Rini <trini@konsulko.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
 Linus Walleij <linusw@kernel.org>, Antonio Borneo
 <antonio.borneo@foss.st.com>, Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Fabien Dessenne <fabien.dessenne@foss.st.com>
References: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
 <20261210-upstream_pinctrl_gpio_fixes-v1-3-6994e8ba4faa@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261210-upstream_pinctrl_gpio_fixes-v1-3-6994e8ba4faa@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF00009B3D:EE_|DB4PR10MB6944:EE_
X-MS-Office365-Filtering-Correlation-Id: fa0edc5b-dbcf-4cc1-5214-08df5a8faa6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|11063799006|56012099006|4143699003|261009223027099003|22082099003|18002099003|261102123227099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: PgxZmZ/zeaj1i4+YxIirjd9jVZnVlReVbixJLLH9Vi374Qh8hngCEE/TTCAtEDH7aRFyIcLYDTU7peuGUon9PucRaQpkr8E2FEOskBChAUG/pzlRHaDKbH5l5xgc9xSuUUA75nv8CpMUl/WFXg6oXX7gWIIZ4rZ6sGaNRj02iEZOU+Jk+sjJnocJ3b01Yoov91o9q8ySHfeN+NKanivLIciqyynV2mv5SCIHv41ifaZhN3Le1DdzUds3rwwagnykH5cIdo1WWhdUPd4WaAOn+doyapcQkbs1uGNQZGkyfLetGXVfFYPODryCZ5dKM2DPgUZTf46Yr+BzzO0Pp4AOgyWz7qw6cMuv7BP0I0CTPUw2xb5Tjv+isZQGR6y1MZjwxexvAHYimrKm+5RxnvPHjGwmV0VNxW5qToBKmB8oIitL5mQEW4a2VMMDhFeyqBOTL2M9Z/FWqP3HLflTpYmmuQ6b5IvaD6nrfF1PSf7hvHovNoaACsLfGkSwn/+slc9UUcK0QbfaAImEzU0wefZBW6RbJE2NishDteep5SGn0+kKdfm8XFrQc/wXLma5uC7+o5nQVU0tXeBfXIShyqeE2k/Y3BNl45yM66yUlFCJRGQGq8fJaGxmtCEFjXP+K8opF4+nhnbNevjVWctVtUAMri9XKU3SMgmw/z5E/KAziE4tGVIc54+nYekIhfJ8C9s/miSosBjOEP+N21RBudMfwg==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WTPiLrxkc7HBqliPzrEYMtcPVDcBsl8JvdsHcBD9yHs4T9aNXHE0wD+mw0rlxMlGFP0834lkbVjTyRF2FACOrhklLXl2ouy2+Pcm8PM1+CMt6KwZzxMyP1gMPJj68NertOsOsb7X9FV8S/eXVvxP4nZIZLQaT21jQ4ML4NeLJnaUj5MiwOLlUTj/MMoYlAnv1syflbhNkxQQlRyEebISftPaLCYYZcURzXlDsMkrkjvAoXFVZ0TscR5dt1Dz7w0FYI+VPlYeWJ5OeA9YgUKtSmjYlmtXm95Iv0UumVo3+JFo3J+Fo788lFnuyzY2U1vrjy5TdwhYJmE+lS5853C3zEw9YIz/E1B1s+c2XeezGkQFgo+AGqJxn9sVtF51QjjFl8GqGGXum9Bg1snNbegY9cB2haC2gD9OGlHCP/TliuTeeCJjlhlqUIIxuYjOqua4
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:41:59.4775 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa0edc5b-dbcf-4cc1-5214-08df5a8faa6b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF00009B3D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR10MB6944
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

Hi,

On 12/10/26 10:49, Patrice Chotard wrote:
> Isolate RIF semaphore code using STM32MP2XX flags as this feature is
> only available on STM32MP2 SoCs family.
> It allows to keep STM32F769 SPL code under the 0x9000 bytes limit.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/gpio/stm32_gpio.c | 67 +++++++++++++++++++++++++++--------------------
>  1 file changed, 39 insertions(+), 28 deletions(-)
> 

seens OK as temporary patch for U-Boot

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

