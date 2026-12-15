Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F00606A32C
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 15:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Gjg9oqRv;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=bWLa9+M8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2973C60BAA;
	Tue, 15 Dec 2026 15:53:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cEn_6LdD_mnL; Tue, 15 Dec 2026 15:53:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 62CF860BBD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797350035;
	b=qCKxoKY4sS7JdOxH6w5quAaEbCQqjj4O9qljj31fyQhvyVvInmBeyBrPARKpTq70M/8p
	 taF9HmzpYPf0JXFy5gMDbU0+fRKlo54DmSkn4V8pVZ+KoxKPGloyNFuy7CR+oN90SOZYz
	 q6u03e5HMC8CC5/TLcbRq012Oqf0bruLIwgN6EjMIjsgH79eH+STxAcJt5QFh8r/shYhk
	 ZxPHY1yjSSsEOb6GEZACRdb2Aqye4NDT8LgWeg3h0Si3CnBboWK7Vn224bP2SeO9EN7YY
	 HJNyEuOqvtDJkgMzjBnD9Riukte+Q6GLxcsfr6J8VqskK0YodtP78NtlojtL76+OTIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797350035;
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
	bh=GQfGLebt7LYr45cPa+TspmgDrGBQI2cSqGySMe6OkvA=;
	b=sP2IWl0KglioVY6imdDEkIMGxxm1ResmiDS9QOtGE9Ko87utiu3sDKBpJUYJ3+lQTxsm
	 3rCWD4NWWvwzeYdiQE5yF158Py9A3lBY0bYYJE1UjBBLNJj0Gs7HXnIRMLJof9ph2Rnbj
	 6ALy/W//dPoCBqh1Etmv6EiiewAJ1pF3lRkCwe8z6e/l3hGlXrFYhfJv+KsxLgz64YGBl
	 q+nfZbD7QxVzBYKm+sR4xHyUx50GiEkiBgSJOpUqF7GkuvZDpwBs2XACgIkV/VXzxRPRr
	 QYPE10eJnc05PLVy5sWS9g5hrjhGu1ROYqQmUSb24Hj421KicVMAF7RX/KxmJqDm0PQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797350035;
	bh=GQfGLebt7LYr45cPa+TspmgDrGBQI2cSqGySMe6OkvA=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gjg9oqRv8J7X+mQ4zHzsfLAOJsE9SuUaHLldK2VF8lgjbGZh3RDttEoWOeb8lm8Na
	 EEYqcMfly4+5Hv8gWxrPqaYllmbxGcnxvbzi188XsUuv66qJAjzMrHux0qKnU7/QD1
	 vth37+TK+Z2psVH2RCfqRQbErp3qYtqyqws+e8j1FqtYc2Tok7jET8VLQyxhq12yhk
	 32bjN+Wykl2LBYtpDS1hDeayJ4MaIbj7NpG8OBnXhFMiCQveY8kn0fSEy9tYpfNhvS
	 e5DZU3IoixxVRParox4h0FoD/tPVQ2LOphzEzS6OCx337FkJ/X4W2fzzIn59mxC/8n
	 I1JaQSiR9hHpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 62CF860BBD;
	Tue, 15 Dec 2026 15:53:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0540C364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:53:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DFB7781062
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:53:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A0lNN-jeqC3C for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 15:53:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B128281046
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=bWLa9+M8
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B128281046
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GQfGLebt7LYr45cPa+TspmgDrGBQI2cSqGySMe6OkvA=;
 b=bWLa9+M8crqQqdQXErUlgqXwqtkFyVXc5WsjGoUvbOldWXo0trVKh0gtk0xR8rqIjXwusemZr1ZPwuaU9xS4CnbSDeI2293O6YAuSm3f6izPF6P47doI0g0uMnLsRW4DOluqbg/oMFCQ4KWbNpWSwrwNo7Ltie+m0+dh2snJFSn0q5U5ac1CDYLilJmBpUlcSf7lqF3zXhPjtjXYWRSgqQQ3ypADg4N1xAgilezI3xs8hnmgTyEzTqJGwuV8wc2Qpos9MusVtVEfaTQV69hDp0xPqbzLg15hLYBSMF7qfORVgJKsTqvhyyrU3EBClDHRRBea4v3rTY6zzo4PLlBe0g==
Received: from AS4P195CA0021.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:5d6::9)
 by DB9PR10MB5235.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:33c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Tue, 15 Dec
 2026 15:53:45 +0000
Received: from AMS0EPF00000568.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d6:cafe::2f) by AS4P195CA0021.outlook.office365.com
 (2603:10a6:20b:5d6::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 15:53:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS0EPF00000568.mail.protection.outlook.com (10.167.242.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 15:53:45 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 16:55:18 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 16:53:44 +0100
Message-ID: <7db39b7a-9211-4119-a748-18e59b9f3991@foss.st.com>
Date: Tue, 15 Dec 2026 16:53:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] stm32-ipcc: driver update and fixes
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Michel JAOUEN <michel.jaouen@st.com>
References: <20261127-upstream_stm32-ipcc-c-v1-0-b5e3503ec0cb@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261127-upstream_stm32-ipcc-c-v1-0-b5e3503ec0cb@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS0EPF00000568:EE_|DB9PR10MB5235:EE_
X-MS-Office365-Filtering-Correlation-Id: 6dc200b6-971c-4a36-d1c5-08df5ac3999f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|1800799024|23010399003|11063799006|56012099006|18002099003|22082099003|261009223027099003|261026140227099003|261021121427099003|261102123227099003|261022105027099003|261021123027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Lus3unI54Jz0f6z16LXJDHa9u3Th5zGArjGYQ+F8E8C/1/850Eo6NSkrrvJ0Caf9Ft6fx9JbpzP7n3pGEfpzcZRJ8hJpvc7Mp9W8fkHpCKmhkijQgOdNzHXjDcHhujtc9U7z9ySna2VlL5b3epotHHLftTmziNoH/LQzR8iH/UFy58lJTMYKFjeMrDC9QHwz5WZmvFY4fpN1nN4TahS1Z2D/m2+gAypGNgSIc9/Ka0QRiPzuXdPRbyrWIabsnNJTXQUP4xHw5xK5MxRrYgzEh6qHducqhuCLdw011dQgMLaMCo+amePmEoK1ElNLQx+Sp1yn3gLxR6+SMstMPS/WpH9Wv81STzzwNVyIBCrJoxvYwr1aSNe2/iIpqXVM9p2EKo7x91avEDUB7deHur1cE7NN7chPa8g1ckQ3Mk5egfv3HGSi0W3RorV3MmwL45aG0ayxnbaVZ/Z+VjdHDsheX89+NF6jl7jr6J7fiOPMoj3hL9BQwpsoeI2xmDSAuUiE6lYbPIri4TOdPSP3azJ4i3wgkcKIlaVBbo2e/sgdDfxziDe6Cdi599QsUGEGYw+KpBpJmUzpGZ2yXmbXrHIUgZoY27maWajnZ9Sd7QKiz7pMk/znDLph+8ZBuIz1LsgCHI9lm/HzExVzNn53D7cSO9KqMPTcVQSo5TXWCJW9onp3BHTVRyvmy0UGtfmNAnZSKbeAsyLnNVxy/sZez01Xmw==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(11063799006)(56012099006)(18002099003)(22082099003)(261009223027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022105027099003)(261021123027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: h2b6sh7uAuj/dg9ltbNlvfyB2SdjikMAnLm2t1XMjOpsrfulmrz9FR3rz2SvHFoCi6vV8k7A5p9CI184LPy9mjJLR4HW3zoI8gPuiQcVMDXHhLYdMCSAaIAuwhE/f+a56uzlb24GQ+0v6N7r/z2yRNDQv5AM4rwydwvVeFibqt2adUng5xj8Vx4T/3YbokBvTvPIKItdo3r82/bPhzZtp5Pu0obQUeTlvfucIBuvfaIP+W354Q6PDWy/+gCR/wV15UOtveAjRD+q7SOL5JWa+1SxOKkycwtxw1Bz0ZlVVY8U6jELzAZ1YLvjEtf+hPcs2LEVeD1ipyGTmylCtF1xib+9pSsSxTePIEkNOcW0OhRAafE9LsZdvmLoKAiIozuvUV0gjvyWfmJBbiM/JKcu2SpncEjLbwZlmMXxNXDP4HVlrVcEUibpRkIB1NyYY9qe
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:53:45.1491 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6dc200b6-971c-4a36-d1c5-08df5ac3999f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS0EPF00000568.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5235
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



On 11/27/26 17:57, Patrice Chotard wrote:
> - fix "st,proc-id" property typo and index.
>  - make clock optional.
>  - add of_xlate callback.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
> Michel JAOUEN (2):
>       mailbox: stm32-ipcc: support ipcc probe without clock
>       mailbox: stm32-ipcc: fix binding issue
> 
> Patrick Delaunay (1):
>       mailbox: stm32-ipcc: add stm32_ipcc_of_xlate
> 
>  drivers/mailbox/stm32-ipcc.c | 44 +++++++++++++++++++++++++++++++++++++-------
>  1 file changed, 37 insertions(+), 7 deletions(-)
> ---
> base-commit: ee1b3477e3af6af1ae9b8f98bc84d2cc6f32a3a6
> change-id: 20261127-upstream_stm32-ipcc-c-1dc577d2a688
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>

For the whole series


Applied to u-boot-stm32/next

Thanks
Patrice
