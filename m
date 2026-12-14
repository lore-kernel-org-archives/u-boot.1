Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9408606A321
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 18:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e2f5jEK9;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Z2EGSwaJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD0AC4066F;
	Mon, 14 Dec 2026 18:10:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qT-XHd_Iszbo; Mon, 14 Dec 2026 18:10:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F08494067A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797271829;
	b=iutzJyTpbRN4BRwKtgoeaCvzfLP6CWhNKr4QCJHbLyzjm41S5T1UKRnhuLBUN0QEVeJf
	 FXxSBtPGPMzydP/tW/Eb1qJfV69eMJFSa0b6pm4l7zwSqJINHfVNMtfHW1686X5wWJ+/d
	 FGYnJSPpf6yAeM/gLTZk1T2KmYnSl1+OYqZyXdo7mY2Z+9rtcvDNkUL3lL/pP5eyYrOow
	 0vr66/k+Z1xSYuU/S1bsCNXzR/t03wh6a8dPNRtvVQPfZoo9aAK8Hg0nE4P8etQghQxgT
	 VeNEiInRAlMFmd8Jam7hwx28GiRU6IrW4pR8WxLoGq12FlHVRseq0OO8Q8vLjJpoqdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797271829;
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
	bh=NKGY8+hQaOjjtZ7bWSbgkSF+gq/sXoMZuG3aLq6i2OI=;
	b=GhQBdZ5Ij1CdBlqW8YC/ppsFuNoyKAXb3KuPqTHaaVN7Qd672B69ud2HJRD1Ly9LPM3O
	 xHF1sL+gNzul2gV2kTSztGChyvD2SsRzm8q0E5croJybfYRAO8quj4gfvGxfVOvBOKGrE
	 jh7ltVKxPIvczg1ZtruFnDPRXrrTsbXhnPgd66ESIRXWAAGQX0/7tOk6FM3B7ofmSTmqq
	 94Xqm++5VRLV3qvXs8BHOq3Hsshgbj9PxZCxDOGagqKwTH+Cc+pq4HiC2S0cKYXgBJx49
	 f4GHIgsyqwxPqjj3EvmoMR5waB6Tw/oY76igZxipW1oA8F7v9ZUu0D6Z00Jsdn5aDZQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797271829;
	bh=NKGY8+hQaOjjtZ7bWSbgkSF+gq/sXoMZuG3aLq6i2OI=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e2f5jEK9yakPPs0yxRneDC/Xcne4kcMS3tGBCptuM2f0rYSRNIzpKWiy4K6GsQdfQ
	 XHdpqESxToFsFoKTq1wZHRHWvxp/3+1YFtKDGlvm/7pctnPUJ4YbxFq3h9rKfzaCU0
	 cvl+tg9QAMNbDLCmII/UqTUOOQck1qCuKtqgNK9KOzucOkOznrOSTkzmr9E6q/GuU5
	 KpH9jsqlCkhgR0wJOJbZP1PmotTW5FcfLIu6/703DbxaSy+N096qNVKWeddxyxHeI9
	 cQcGoCiormzoqWFmJKFk5Sey3gMS4TDiWDOanczT8S226D8us+enH7zMZeBWASMhKj
	 N5qT4meuIXZLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F08494067A;
	Mon, 14 Dec 2026 18:10:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A2B64AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:10:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F362980E01
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:10:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7GozdoWgsj0n for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 18:10:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D9E2380DE9
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=Z2EGSwaJ
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D9E2380DE9
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NKGY8+hQaOjjtZ7bWSbgkSF+gq/sXoMZuG3aLq6i2OI=;
 b=Z2EGSwaJ4SP9E6nD2+ltOJXJudaHHcE3ecrESzFijH4+hdSNO+7e3gKCqCuY1GShvAx9mKuwEFQUFKv8R3CRtDTt7zqR0AGt+tS9VAALHFW7EYThR5GdetNV3xc7UjaEnCP5jZsadeScudcP7zCuUTxyfsuGLBcXhXleMWgndU370S7hMsECfgACyVKha/Ru4swFotkc7gEepATWb9jfteX1L631mgmUkfV+aCJhiqLQMnqPIejfOG43qeiNBVnYUjfUEA9pw8nEnIDk5hWLTmyrJmB7SIVm0vNl4rfcUAjBcW7Y/cmoNrYLaqetka4s7IRlsAEsxYh/N55rxcCDGQ==
Received: from BE1P281CA0375.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:82::9) by
 DUZPR10MB8170.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:4ad::18) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.5; Mon, 14 Dec 2026 18:10:21 +0000
Received: from CPH1EPF0000051C.eurprd04.prod.outlook.com
 (2603:10a6:b10:82:cafe::2d) by BE1P281CA0375.outlook.office365.com
 (2603:10a6:b10:82::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Mon, 14
 Dec 2026 18:10:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF0000051C.mail.protection.outlook.com (10.167.241.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 18:10:20 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 19:11:47 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 19:10:13 +0100
Message-ID: <6627b5c5-c94a-4cda-a839-41be97702e96@foss.st.com>
Date: Mon, 14 Dec 2026 19:10:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] clk: stm32mp21: Remove FLEXGEN_28 which is reserved
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Gatien Chevallier <gatien.chevallier@foss.st.com>
References: <20261201-upstream_clock_update-v1-0-a81cd2bfbb77@foss.st.com>
 <20261201-upstream_clock_update-v1-3-a81cd2bfbb77@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261201-upstream_clock_update-v1-3-a81cd2bfbb77@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051C:EE_|DUZPR10MB8170:EE_
X-MS-Office365-Filtering-Correlation-Id: fe5b71a0-e837-4cac-18fd-08df5a0d8439
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|22082099003|18002099003|10067099003|261021123027099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: ePccfxOF5L31O5Yz0bv1s/ZGCMkQN4f5lLrmo9IM1lyFH2Wp/GFVuBPDb0rrFHyyjCgYEpenOSoLoJFCT8bbG4o/3U4KirLENUVOeNp6ckYyfOS8pKeihKo0/W+9+OSRmUIatH5CqU5u2myyg48jy8KMThkjOYNBBm039FJM7ADdBw9tChvqKlBYNfXePKHOPnQDEXvb7vj/rNWPaYRpOeUVcGogFRGPZPK/aEjJCg/H9MQpAjIScGs6msNjrNeNRqZk7oFOejwcpg8RKqNK4gA0mYvliQW7gV2VIaVHjarukxD2eyWrPwE7Wl4e76AbhX2SPPUR6vhM0nkiXGi9MiOrE5Ia3+cDWNqsJRfWNdLjfVXk7EJW+F5FQssGeiosvZ8TTFZZj8598Qb2iXjsme5wmVeiw0EevHcLhwSHIZ8Yz+4fVtkMNmj9jwz2c0OoXBbcM1JpztPzgjV2CiDBdHoxMMhRAu5R1oRkjEhXqzz+KchnziM3s2ORSwUXA6oeBkDK/AeZbNyaVzSUZ05Bdb8H7QsZuKRb66OQSEucR07DVBRM5L3p0DLPUS9M5SJ1Q0U8ZUfGgJeMEsQ3yio6M6MT6kESz2K4tQj2s2awVW2YZoBhKEMeQSMhuTaC4Unwlz9NaokNx8mYDlQ08Sgtt/dGdt3iABkzi9aYrpmPIK2MfAxIwOySv8qN2KKlczjRD6WgyrT658kuv+ZdaU3hrw==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(10067099003)(261021123027099003)(261009223027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: D75xIKWiqNuScbmGo/iRfh0V6mWW9onMzUt+CYMqeycYlYG0MLogUao6zPnvFbRvvQg8o/e6csmb5W9qJ+3KZOXdaVuIshNEhlIeWc7oz5yNU/mXG9QpU5mdkNtKbQBJKO9rqIgjZwf1MxwWNurGyqX8vbp9vzBviXaSTzHaJ7Tw47pPFxeZ5Tw0AjwbqYwvLoWm3TC0OcHcyCS5syoLlYeT+uBv98tBwqWZhMuz+4HFSv1H7YxgsI14bLquHKCiF2e9I13vDlErT9UvuQrwqMMEvUloDpt79FigmI9chdR17cmtKvk3raM9J1O+vgrt5tnRqrGizkRN1307Km3yNsvrxYCEQngR6J62pkKdiVCWXhwG2vReX2IW/juhrZDxqd0I0kfh26c0Z5GqeZ8QfyE0nhpJR/DE/8cZ2W1xYA54AByeeWbSqbMA+BtPBdkz
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:10:20.8388 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fe5b71a0-e837-4cac-18fd-08df5a0d8439
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000051C.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR10MB8170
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

On 12/1/26 15:49, Patrice Chotard wrote:
> enum clock list is not aligned with clocks declared in rcc node
> in stm32mp211.dtsi.
> Remove FLEXGEN_28 which is reserved.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/clk/stm32/clk-stm32mp21.c | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/drivers/clk/stm32/clk-stm32mp21.c b/drivers/clk/stm32/clk-stm32mp21.c
> index ad990b6ad93..c3a9ca5a4c2 100644
> --- a/drivers/clk/stm32/clk-stm32mp21.c
> +++ b/drivers/clk/stm32/clk-stm32mp21.c
> @@ -76,7 +76,6 @@ enum {
>  	IDX_FLEXGEN_25,
>  	IDX_FLEXGEN_26,
>  	IDX_FLEXGEN_27,
> -	IDX_FLEXGEN_28,
>  	IDX_FLEXGEN_29,
>  	IDX_FLEXGEN_30,
>  	IDX_FLEXGEN_31,
> 

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

