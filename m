Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B39606A326
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0H0HCWbA;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=HKr6Jp84
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 95CB280F5F;
	Tue, 15 Dec 2026 13:35:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CFq38SB-zip5; Tue, 15 Dec 2026 13:35:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DF77080F59
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797341707;
	b=NKB8SMMGhkdAFasKVxtGNAYf9OI1UikqjNYTb2AiWAMQqoeJK/zb4KKl2Lmjti4CJhVI
	 cA2QdBTKH30iV3wKpSOkbQc5l80O78jb0qzjjkLvKw4MHg+vYXeUMEF45D7cJRXkCeimL
	 o11h3SoHg52k29cl98gXywytTTFsX4xmwPmtvxWVtA1Lxw+04kCtnU2D2XDNzFNrmdpw5
	 8v+3tbfn8px2DRkhRPNsD+m1TlkvUrg88xqXbG6fRfeOV6YdAbXRSTwrI/BHYVJBgGqrV
	 gvSNkcRwPMoI596Z7GyNJeGXybOK+sE8S6WXTNNvSH/QNu/diGR4EHnZQ96Th5guP0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797341707;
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
	bh=WV6WSyBvdX6Gn5gbI+rBYXexk1kj6OFOA88RuZayaKU=;
	b=nUEPJ4kLUsvOKyF6thla7no7Cg6NXCXvhfqFJ3Asr46LM1fiG9ggv6SISdr64+d5Ks01
	 Y+cQs17FjKPssBxHq0P7xKsgjD/J23xGQJB4tnb9Y5f31Hb5c//+CyWx0IHYiohb/jHPM
	 Q80CjHCO9YaJEjLWyOa7OvATlwVUgahrrJgopanjuOzp1HZC5GuSJIo+B4/fEOSofTgh1
	 57MscQ8xEiTMzpWdTuge4vTEsItfElHBxJPSOElugPYmXQeMGlejBGlz1nQoNSeBDSmgW
	 y3XFtGOzVfaOaaODZzIuTd4X/CoI3A77oh1meUkx0G553U/ecOJ3d4dAArWOs/iyWrQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=HKr6Jp84;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797341707;
	bh=WV6WSyBvdX6Gn5gbI+rBYXexk1kj6OFOA88RuZayaKU=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0H0HCWbAFNn1FcbiLjvI5EJ3sCHkra3Touq6kE6sfvY9cUcoftN4C2oFK9SXTXUv5
	 wSTcBKOgMSHGLdsyBVOH3rY+5PFsrbEzt7Y2JGR+iU11o6HemZER4yCjEhCJdi3dn/
	 wurR/NEoIDirRq4AYK8QasiPm1FpcPB29K3yxNrWUcJfsjyGrI/g4Zhg4Bv565By4d
	 P9DhpinYNg31YJDpnPpJpTsXY7/MpaM1u7cjE0R/J6C3Uf/UBhjtGdWXs0gwv68kbo
	 eVDqhVTns/Ti6kjdbdz7r9zyR7F1SXJQ9eogsbNi0gk8ZVoE3PO5oGNJJep9w19oAC
	 7f69PlHc/gCdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DF77080F59;
	Tue, 15 Dec 2026 13:35:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AF179F3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:35:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AC27380F4D
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:35:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xRd8jDn_WhBp for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:35:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C92F480F46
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
 header.s=selector2 header.b=HKr6Jp84
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C92F480F46
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WV6WSyBvdX6Gn5gbI+rBYXexk1kj6OFOA88RuZayaKU=;
 b=HKr6Jp84ljDrugmimfPkYvaIUz4M3Ctq2hhWy3tLgwFofojgmaetYPK3E5zFYd31VMwTAWX+dobSfA5XWtBveOQoxpwE65z14K/uZ9gJ49KzF6TFdCv33ODLFwbiWctst18yCActTlRniF+ffw7AqbFIp3AOeogG3oyz1NcC8eRFP2S+iXxclAHrwfPLBhlbbpsBknl70gOW6aRzt1LGxRinFBrSfSkLrnXXuQpGn8LNehmC6Xn+l01lJ4fSnZjwt8eau7g2B6noJ64y8+J16oI4F2dOJ1yAgu40lzcOEwVAPkgc6XLf+cxyq0bXFwUV0FHgKHK5gog4luV+vl2GGg==
Received: from DB9PR01CA0002.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::7) by AS4PR10MB7616.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:4bb::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Tue, 15 Dec
 2026 13:34:45 +0000
Received: from MAD0EPF000008AA.eurprd04.prod.outlook.com
 (2603:10a6:10:1d8:cafe::4) by DB9PR01CA0002.outlook.office365.com
 (2603:10a6:10:1d8::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 13:34:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008AA.mail.protection.outlook.com (10.167.241.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 13:34:45 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 14:36:19 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 14:34:44 +0100
Message-ID: <12052368-1414-4647-ae7e-2070e596031c@foss.st.com>
Date: Tue, 15 Dec 2026 14:34:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] rtc: stm32: add STM32MP25 support
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Valentin Caron <valentin.caron@foss.st.com>
References: <20261201-upstream_rtc_update-v1-0-c1c5c9f0a646@foss.st.com>
 <20261201-upstream_rtc_update-v1-1-c1c5c9f0a646@foss.st.com>
 <61804b51-c579-40d4-b9d1-81cbc4fcbda5@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <61804b51-c579-40d4-b9d1-81cbc4fcbda5@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008AA:EE_|AS4PR10MB7616:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d051818-b98e-45fc-6864-08df5ab02ec0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|261102123227099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: DM0dh4kHr3CJdhsI/KMddChBMSFitTE96jwP7WioagnYLfCdk4wPEbIqO/Oabd33Cmkt8JC665wiy78x1KXO3RVC4iCVPJfOehrztMEr2flLdiB581SwWMaq/p4zZbbmrnRUEWCS/FFUtQ29UfegzpWhqZl2fc5/VOhwLDMzHb3QGKSeqU5pFpFHvVoUP7ndLfyeWpTe/a+z/AXbDk84RuguJBoziO8JcM3GzozeVlwbAL4Ul90kfZpjxt68qzvVpf4LG9cbOEFQQcVAZDF64qklMEoorV50xq0DfdNO5CacC8y8xo0MPLNlJEgbr488Joul/FQU8mxO0LC6kh2ZQkmcM/6XipQElGGB0BTvBFkNXZq80kMthRH2b6k9I9SzyQkYCUmtwP+QoSyF46uOv5c5XVeulQ1D6u0cfiWbT6tBy6WrdGUsb4688ypoi30QFfOTdvDGIM3MkGhToIPv/ZFRUEp5mpqQFDKxFD4QoUCB3wW0QtvzaWrkUQ4Pdj2R47jBolP2ksdsm3WQJTXe3Y9nGeudfc/Umd+qYuXmZCy7AaOqEM46Aj2OFquURHLKsdliHhRJ5e/5v1z6bEH2woRifdSLjfDkJ7veBXcKpNnuIOAM+oDFeEIPl87vb1MKSwaow6YGtPGe+ixcFy3o/IL8x/81Qm9tUXKpff5tuy5wpKYoD6kKuTLX5K0LYLJ0UyU4m1KXyJ8A+bxLbLVThA==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(261102123227099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: q7C1VtoIgY3arpToDH/9xDNbg1y24U1ESQW1sNh1NQh95Ayvh+lkPMIu7rvTGBHE0r3o/X8uA6p9o5s4hIznPTC/l4/ss6Pa5zYM64SekDEOxwswclhxr/yObFxgztkUG8Umr6aSt+u4gU/dEuEsduD+m/i7YtjPBETCDlQ0T2UlLeNYgnVHROZzbjSQDhG8996V2MEGESj++vGTEXZGAUbyEXMwn+qvOmQda5Iw8xkVkZ7a7sKFt7nQTPJGjNZAO4Y7OhL4udIQ4zMJN1h1hkIm46K+Q7psMpDgO8IDb0mPmJm6Vp+uiifCeV9sgVTKxED/ZO3qgMOTv9lFAmezlUiZb5Hb9sboU5D/S1BOFfcw1VsivYfh49Z1PkMTqpWRMgCJc/zzZhYRzNgIienjklI/4FsTsmGdpgCOHyJCN1d9Cq2h68Z3iYHAUWZbZLGK
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:34:45.3910 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d051818-b98e-45fc-6864-08df5ab02ec0
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008AA.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB7616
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



On 12/14/26 18:14, Patrick DELAUNAY wrote:
> Hi,
> 
> On 12/1/26 14:57, Patrice Chotard wrote:
>> From: Valentin Caron <valentin.caron@foss.st.com>
>>
>> Introduce st,stm32mp25-rtc compatible. It is based on st,stm32mp1-rtc.
>>
>> Difference is that stm32mp25 soc implements a triple protection on RTC
> 
> minor, use uppercase for SoC name STM32MP25

Will update it when merging

Thanks

> 
>> registers:
>> - secure bit based protection
>> - privileged context based protection
>> - CID filtering based protection
>> This driver will now check theses configurations before probing to avoid
>> exceptions and fake reads on register. At this time, driver needs only to
>> check one resource: INIT. Other resources are not used.
>>
>> Signed-off-by: Valentin Caron <valentin.caron@foss.st.com>
>> ---
>>  drivers/rtc/stm32_rtc.c | 56 ++++++++++++++++++++++++++++++++++++++++++++++++-
>>  1 file changed, 55 insertions(+), 1 deletion(-)
>>
> 
> 
> with commit message udpate.
> 
> Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> 
> Thanks
> Patrick

