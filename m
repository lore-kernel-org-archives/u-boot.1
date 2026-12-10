Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3067606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 12:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=obkFfqRK;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=B3ZerVak
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 791D281E87;
	Thu, 10 Dec 2026 12:18:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qrU57LKTbvws; Thu, 10 Dec 2026 12:18:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 97A04812CA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796905137;
	b=MYpvcwUiheKIX0Uw5arME4VszJHukm/wJJdDc5L0mjHSpjMxmrg6NAubw9aCAPVQALwM
	 cWC5S8gHWTTBIsmufzVubZdPib3wdlBfJalF7jgDeHCDVWIfwn2hkvGOQbolq3YPGBuY9
	 riuG3xNot0LU2WUxFpu8uH1DrsvFxwENAYSUpEpT6RHX7vZC9P6d5aVv3D/ZZYHQvGy5n
	 au6b1PM7HGAgWE49cRNZWh2HxJhQG5GQpGd4P67RtZ3BkhVfWpET/nGshmXtPgHCJLx0L
	 dhvppn0tNvO1wAPt+X8o/9rgmdZhk5y2UO72uOpvGYIcnvxXpFQO+OBhA/fQBjNhOOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796905137;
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
	bh=00FAyDa310C+s0CgWQKbbsoZeqGLfIT5rdq2uhLo+5U=;
	b=CkjKdw7mGTt5eSqk316stZlJ+1e4xc36vM3STxyNqlguuYH1I5shyA5HrNb56tmFe6Q2
	 y2E00QSCMiT+E6uMJd/8/f5xYasgqi5W71CI7e2KWUNGge5V4r9qKZmQl5LgGL7Dd7jM7
	 wYT7na6o00yweOtj715iZf2jty7NLW+1NxxwoJT6IKGCViZjrHsO0SsyPpW4AeqQ98y75
	 MhQrammFgPwrRXVim4tKow+8t5hDvRIoHqXrmrcTMFDwKkVVU3Eu+VjTeLlhItzXgylsk
	 VzXxwXC5rBc4/bAR+GRL44jAA4tRLbMpuVdIjh7PtjONjtWWteCOLvYcCWZ1o5+14XA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=B3ZerVak;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796905137;
	bh=00FAyDa310C+s0CgWQKbbsoZeqGLfIT5rdq2uhLo+5U=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=obkFfqRK+yTjeNKfLTkA7A8nKWJlsyQc1osqY0oThMWWRRy9MNIBjL7vqRCTpchQJ
	 6K22QPhp9ewGRTUYPLbiilINZy3KCScmlnhmYbyzFTXpim28DSyDMxq05mrKaZ0k8a
	 Sv8UhyvjD1Wm1MwQ6ZwMGtXmOP8AqhmsZA13QEq9T6RYgQjFbA3KfEM0P3D8LbBugR
	 ugt9uY+fTDSd25g71z8yACk6XpFsGnBRAddHXebYNFXhTZOht/EEYIKaco9dpoFDny
	 RQ04Z9BB5F/9gpKdjNPtMc5T8cJT8ZIZeYOWpL4yl2nGyrr3vhjaP2i/iAASyvJhVj
	 fbV6mR7xeiLbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 97A04812CA;
	Thu, 10 Dec 2026 12:18:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B91B36A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:18:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0CF06812CA
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:18:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UY6K1tUMdZIs for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 12:18:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7D4E981292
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
 header.s=selector2 header.b=B3ZerVak
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7D4E981292
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=00FAyDa310C+s0CgWQKbbsoZeqGLfIT5rdq2uhLo+5U=;
 b=B3ZerVakfF2185p+lOlHgHDlWtw5Cw0wu98mstGsI5hJ+3VdgoiZ9xRQTHHBsdIkg97LlyL/T/QQdLHuz/Mb678ueMZUOT2fcBqqeOTU2MVscrakN6j0j8bZ0++No2xkdFz1wpFXSdUWWVN+c80GyCdgEomrlChMyIttk2U7ZejOAqpCdLRuN5xrg5ZLvNOwbcvKld/UFFfp1svzNEQA3Chheu91iO93K5kiR82tFihe3xlqDMrGN/sHc3zS12nAbp7bgMPnL8tyWknMGDpPuFTtyIXbFy6fQPySL9nNUaKm404aOKy+/go7U6J5EtuikAGhXVUGUukIfbOt2D6DzA==
Received: from AM8P251CA0027.EURP251.PROD.OUTLOOK.COM (2603:10a6:20b:21b::32)
 by DU0PR10MB5803.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3a5::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Thu, 10 Dec
 2026 12:18:42 +0000
Received: from ZR1PEPF0000E462.eurprd04.prod.outlook.com
 (2603:10a6:20b:21b:cafe::7b) by AM8P251CA0027.outlook.office365.com
 (2603:10a6:20b:21b::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 12:18:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E462.mail.protection.outlook.com (10.167.241.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 12:18:39 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 13:19:50 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 13:18:38 +0100
Message-ID: <5351e12e-dae1-4a40-86e8-0031adacd04c@foss.st.com>
Date: Thu, 10 Dec 2026 13:18:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] STM32: PINCTRL and GPIO fixes
To: <u-boot@lists.u-boot-project.org>,
 <uboot-stm32@st-md-mailman.stormreply.com>
CC: Tom Rini <trini@konsulko.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
 Linus Walleij <linusw@kernel.org>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Antonio Borneo <antonio.borneo@foss.st.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Fabien Dessenne
 <fabien.dessenne@foss.st.com>
References: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E462:EE_|DU0PR10MB5803:EE_
X-MS-Office365-Filtering-Correlation-Id: 7424a090-e672-4633-b3b0-08df56b7b958
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|261022105027099003|261026140227099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 8c3tdOMwExQrSy9q0ptTkAiQ7mzltSDGoFdUboJfA+/tJnmcSL1FNnRCso6Us7FUd5V2p/z2MABq2O897VXVs4beuNePayvw4C/WYJuDyFZkBiEoNaBDt7/n2diWtKmxE3961PvTSayXf200gjmcSjOL6buYU3mBIezrVRL3R0Io6EZ5iH+hVUJJDHIQIEXUz6AJ7r+jsPnDBucEm4/KqjX00LzuiqHe89xUOwmiE0PAAaDR3X6Fr+CNQ30wFJYEdDClWSsc07eYQ4HuiWfX/o6QgMH8hEKP6Fg3sJXGNT22eMc9XA+GVWglO9xp9HSuuGD34zD7zqH8khelCQePEqZ7qKu9VcodfouXwnpBFfD1ZXxpvwFeb0AICiHEbsMlMaP7k16vO+yeuwePlLh69phh69haM2W+bx4EO/6ve9reNnqa1YQIeqVdglz5zYaaN5iO+PxNe6rma/uXiPQH16m+l6qdIApFgWPFTs1Mp85EoZd06CeAwJtDjg9KEBQMxg6boVDfXQELyD5lTIHeTEA8kznVhXPc7SP82VJ3gGaYAL68A6I/SndV7WRW9gFz51LnXKkLKN/kr73TzuQ+nwIDcZOX2lAKywgVmIY2Atz99MI4U4VbzOzEfLSR4dswBaroW+a6mZK04RU+AoZaGd19Bgdj3MMjLCsPh22lJ+kIEmcr9OK/cmgWa8h5b4X3z4nskTlV/y3Q0IMIcOa8OQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261026140227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dfX+SjLd7REnrPkOV7utwYcz/IqNSiYx41jQsTKGigsAm/t0Ve7U/nTGWgMYk4kACdYCsmIjXje3URpbjzu/KnEhkLnF7879y1a0AdoIeffjqzj530e9cvkueEIr44p/5P1+ARdTR76ka85DGrqh/A8CXnyv/npsyz3JbmNj/4jSRNww0MBAJZXaXF887x9HVRoFX0rIjo2nB+fSK4f0/N9pSSVC3HWOTykAI2WMquY31M+LseWfm2Q/lfzdB/3sSsRl2AGfQJ6LCeC5LEhXpQff0rhkeIwZ0EYWdnWqK4UbCEDjqZRaW4kpcJeyRrVvWrwLpt1NxzDf3q2cI7/QU5VasnfreNs8ie81N0M/IjNhQG1F74EMEU/O0UHpICEMtJMp9O+3+3INduHb0R8FWlZniKoMSMSNy6XdygLannCiUOnsLqrgjAHWhIOEwOi2
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:18:39.8135 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7424a090-e672-4633-b3b0-08df56b7b958
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E462.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5803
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



On 12/10/26 10:49, Patrice Chotard wrote:
> On current STM32_U-boot_custodian/next branch HEAD (564eafd8c7fb)
> several issues made CI build failed:
>  - STM32F769-DISCO SPL binary size exceeds the 0x9000 bytes limit.
>  - Sandbox build failed.
> 
> SPL size can be fixed by putting pinctrl IO SYNC and gpio RIF code
> under compilation flag as these feature are only available for
> STM32MP2XX SoC family.
> 
> Sandbox builds PINCTRL_STM32 without STM32_GPIO which trigger an
> undefined reference. Make PINCTRL_STM32 depends on STM32_GPIO.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
> Patrice Chotard (3):
>       pinctrl: stm32: depend on STM32_GPIO
>       pinctrl: stm32: Isolate IO sync code
>       gpio: stm32: Isolate RIF related code
> 
>  drivers/gpio/stm32_gpio.c       |  67 ++++++++++++---------
>  drivers/pinctrl/Kconfig         |   2 +-
>  drivers/pinctrl/pinctrl_stm32.c | 130 ++++++++++++++++++++++------------------
>  3 files changed, 111 insertions(+), 88 deletions(-)
> ---
> base-commit: 564eafd8c7fb404c9f1efffcff3e84e2b97dfc03
> change-id: 20261210-upstream_pinctrl_gpio_fixes-b014e65813ab
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>

I missed to indicate that patches 2 and 3 are temporary.
They will be reverted as soon as STM32 MCU's support will be removed from 
Linux kernel (expected for v7.5 kernel [1]) and DT sync will be effective 
on U-Boot's side.

[1] ec8278222e52 "ARM: stm32: remove stm32f4/f7/h7 MCU support"

Patrice

