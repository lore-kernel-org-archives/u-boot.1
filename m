Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D744C606A324
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SR7/Hzfv;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=F6NILQfY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B245080C87;
	Tue, 15 Dec 2026 09:42:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pak1WAIxP6vR; Tue, 15 Dec 2026 09:42:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1331580C8A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797327732;
	b=e65xUkrI3ZWEdCOQ5F2LPSBaRf+9ghkGwJOlQ3n2nvW12JgePtVJI4EjaHi2//DUfrHj
	 +XnMKcWQJQB9zgkPLncVIpibwB21e+6sD0MeINjFd4Vi2iqzvYqlB5UtuA2aiFS3T8wHt
	 LJYXq996ToA38qvF02o9isqvcdtXQpsZuMONUhZ9/N7fm940hE6BXIXgOfH3eprdsFjjl
	 P/2nHNsCN3p2t+ZE5PX50P/rqdnNcBC3IJYcVzslgVPFym+/s4y3KY36+MFlpX47TNv95
	 Sht2BFJZ/Fb8xknSUyX47hdDnKfQE49DSle0DHAK+I8pNGh9QGj264rVT7GhO5L5VQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797327732;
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
	bh=x+Skh4zoS78PmUcC1m1w0PrS9L6/YdxIGrDREDwuzlY=;
	b=ZKhyNAXzz67ANdG2xyOdOZPJgpEZhJ5g4rtspFyIDYHO+4Z7sSDKMr3p9GBFBCJda2fO
	 oCBzxNNMhjJSHyKaOwc8hVv0IsMp5pRKkZfv0P2nFv6t0M5BmebEhyhm0evsZYpb8Jv4s
	 Uh4YMOmSsVqy5tSzZWUMPPLhXEp1hc0kyVy+rs+vv8zfEhRm6wX4T+fRrCofnwa81x5xl
	 anPBmGye7a9xXOGzH9S8WCkHfdTkdAlcskaSYi+/9fmx3izz7dVRiqJvTEm50UsxIvf8T
	 6o657NZIMZOSNUf9W2IOGzK/198E8+AJustt9Hs+kyEJzWcMS0ypx5hIHciojDt/nJQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797327732;
	bh=x+Skh4zoS78PmUcC1m1w0PrS9L6/YdxIGrDREDwuzlY=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SR7/HzfvQmdLLBDI05/+l1UrcYvHcdnI/WOcKWOADXWKsGd01zHIR+utUEAs6vMq/
	 J8otZahdcYFc78WtyJkXcPLUgUJHDl1KRy22kGrhSgjp69/MbwncMisgmiZJjiiSSR
	 jASIDWXGsG8hgrnxdrgOAuztcVPAYvTIiXxOECTRBzX7MyQ9cUnLbgg8UHADukQCbp
	 1RdxhuNnS9r1XkSubOvFcY02YIivHAEiFXs0VL8L75Y6NhODEu4JOlScjueWb1zp+K
	 QXkydCS/n4TlC3UIKsyMTJcVvQEB+m97e2+SgSWe8Epf5KHrtX5E2+SAcujesvZgjR
	 MpC2/+592VxpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1331580C8A;
	Tue, 15 Dec 2026 09:42:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C63DC1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:42:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B869E4068E
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:42:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2BOlZkR4k3v0 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:42:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A086C40652
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=F6NILQfY
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A086C40652
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x+Skh4zoS78PmUcC1m1w0PrS9L6/YdxIGrDREDwuzlY=;
 b=F6NILQfYpnUn7WBxICLdu0GWXPibHTqAqjgUs8E2pzVQLvz4I0jWqXu7E+X7KG5ykOHS3KatqfrkZMQ0N3mE3c/XDIKPdNIrce0y0a8pKFtcgQFyFwy0BBknbEFsT54XkaBoNXftfujI6QSAYsUEiJ261dRBqIk5vNxZffcfMZuQqrtHl4135wky1Hukhw9z+LO80l98YEFqf/dw3haYu+w7cANPsAIXWSfiwaK4K4lnsRXBl81fp+LDSlzW2uJz+oFJ2HJpubC/1P5Vwt9ippP+3S32CAvBAwUWBdB/10C7t9wWoPJbQGiabViHiu2OThPVt9OGNyOIfoRjer7Utg==
Received: from DU2PR04CA0326.eurprd04.prod.outlook.com (2603:10a6:10:2b5::31)
 by VI0PR10MB8716.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:213::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Tue, 15 Dec
 2026 09:42:00 +0000
Received: from DU2PEPF00028D02.eurprd03.prod.outlook.com
 (2603:10a6:10:2b5:cafe::1a) by DU2PR04CA0326.outlook.office365.com
 (2603:10a6:10:2b5::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 09:41:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D02.mail.protection.outlook.com (10.167.242.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:41:59 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:43:20 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:41:56 +0100
Message-ID: <8ded578a-bfbd-4961-8140-5cbf598c7bcd@foss.st.com>
Date: Tue, 15 Dec 2026 10:41:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] pinctrl: stm32: Isolate IO sync code
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <u-boot@lists.u-boot-project.org>, <uboot-stm32@st-md-mailman.stormreply.com>
CC: Tom Rini <trini@konsulko.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
 Linus Walleij <linusw@kernel.org>, Antonio Borneo
 <antonio.borneo@foss.st.com>, Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Fabien Dessenne <fabien.dessenne@foss.st.com>
References: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
 <20261210-upstream_pinctrl_gpio_fixes-v1-2-6994e8ba4faa@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261210-upstream_pinctrl_gpio_fixes-v1-2-6994e8ba4faa@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D02:EE_|VI0PR10MB8716:EE_
X-MS-Office365-Filtering-Correlation-Id: 41babfaf-ec10-4468-254f-08df5a8faa81
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|261028144727099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: E8Z6Ll9Y0BGnJXY41M+PUX1G4xnR/eX6gv+zIccIlMo/1y5cU8LYl2LRrvrZNAPbT6fW4mmaEPv5QrbBIIM3/Z0vgGHEIOeG5CcPpS5cj13vRIth8iZdZYJXeLq9BB7m+HYRQ5G9DVByAd6ujhGYXa5qhkMmE5gNrlNJrQv0EBFWgKF8uRlONUcQ3d3a1tIKNb2Slqrb+cVpNRDC4FmeTkZRHG2EpYBb3234Z6feK/v1YHrJn1iRVycs/Z9sg+OeWZdpsth1IWAAznv78dUC/PdfLdwfsmlSxnQlcPq8f/2gaYAWWEt7QxsqWx406mJ7x4hIObGbreCckxRcv6B2SjHf1kzWgQcblBscQeEgl7Bg9vOyzAmrL9QJb4WUanKGEuQUnc1a5ofHSGm5/0RDrW+jc7DhHZFX1oQgoW5aH0SHexDDh1GbqVgVv+KRmHdq5T4ofekKK7zPU2zsBBRLuB2YuuB6QCiE2ElLGyQEt6gaNSE7YQC3a+29yrw/8d6JUYo/UGP9WCshK14dfR+gZfC8yf4TMhIBvO8B86TDZZkHsLJSoORrfGIDovf3yfoUGx0F125T07mGSIeYcuti2xbWnJ6q2i6d3yQ96pqm565IoaqTP2RHObDsK7jt5zOer/ulD+nLBwGtKzgT3h5d9stt7BBHyb8qalHtGreVwDiiRh2CJJqBbq6yBcI0sqx8IKbLobfViXOUWPVVdPhssg==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(261028144727099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 61+DkzwtLoqD5OM/GcgFChkLW+xvPwcMH4OASUoWCsQQlEYBQEelPZgdg6Epzt19bniphawVPuaR8Fuoo3QjNw49b39Uz19N3ienO8fE/4uJ0MQOabNV1zvUbTt69kUhaAwemGGNokcchIjo3pIrqFRH2/vzIf00NsiZOhPIXHfykYMLEpKv2zuTfnme8aOMGkcRrzpB9V5XajXFER7BkRUjk6XzAsSDGT2MzodJWyBOaUUazjoQCNiLx0F85C58T+QJTmiRaJhepqYrl+k1Bv4qxO5RHqKSU6T+9W2eON7DOH7T5QGolG5LbqTeGtnE1X2QGAm4IVvgXnuVj5GTl9RUjbZfGzn1XIgT+uJjAmaZ83K4PUtJK8t59dzYSJcjPfo82nxeINETYQvhTqX6PUzc2ahc5GnPabRX3pFtOgQiom8PdtwCc1e/k1arogdE
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:41:59.6163 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 41babfaf-ec10-4468-254f-08df5a8faa81
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D02.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB8716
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

Hi Patrice,

On 12/10/26 10:49, Patrice Chotard wrote:
> Isolate IO sync code using STM32MP2XX flags as this feature is
> only available on STM32MP2 SoCs family.
> It allows to keep STM32F769 SPL code under the 0x9000 bytes limit.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/pinctrl/pinctrl_stm32.c | 130 ++++++++++++++++++++++------------------
>  1 file changed, 71 insertions(+), 59 deletions(-)
> 

seens OK as temporary patch for U-Boot

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

