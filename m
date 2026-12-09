Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2265606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 17:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p8vQThaw;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jKTqFRxL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D7B2660ABF;
	Wed,  9 Dec 2026 17:09:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EqAW2AKcfhqg; Wed,  9 Dec 2026 17:09:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 37B0F60A95
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796836144;
	b=F97R2x6Di1xWYABQAq0OGWSgIFUFjrTjwgeMpMx7QPcBzBRKy3kA9KQSrcdRZk3ZiojF
	 feyuUQvl3gmgbl9hClRGAQanAdtKXF8voaTLthuplFZZU8YrS1iTFeC8UIv+Sx7K6pKa1
	 xsvHrVD+03OCqZ498heZPm/niKgDzuv2gq+O3MWOPaIFch6gz6D1i2dmjzXRJb6NpqiAf
	 4hUvsl2SkGHP/gDBBp8uRB4s6wooFB4HmLVkfT2CGi5J3C6UFm6ZddknxBmr0quMnDWjm
	 VDzRtiQsJKCLQTpeTACNsvouwbbQ6weD+TtwHy4CVE1roAJ7fmmr/JsF+Au1t8QI3EQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796836144;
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
	bh=m/sTm5i33UtYX7FLFmQRonyF4WkE0zY8gZ/M7sDvKyA=;
	b=dHgIcUSNHMxXHVPoyGUrDh+spRwiCNn7Wq5zwfvn+XSNQ7dPqcCHkW4PlMU1uEH1SMWj
	 k3ilG16k79ghz2FqO1l9L2bRH9zbPPPHjmWd116H/nc8F6ybJ8G+JvgQMMOx2ZBZKI/kF
	 VzdI6TzEE6yqTT1G+7vxNY97DC8fJNF6kRFDqbXi2VfgClPnqLl7wAPE/76/y+9TyChCX
	 C5DG8zuWa9JyVNOxnvYFu8EftHVp8ooL8s5Y67beDqruVzp1+Fyot7wT6nz8byCP6EDu9
	 eJIAYvXv/OrEtMtn5AgMIeU8XEM0atP59y2InkhlDCE3N2XOoeevqAVg1Ej6mRQE4xg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796836144;
	bh=m/sTm5i33UtYX7FLFmQRonyF4WkE0zY8gZ/M7sDvKyA=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p8vQThawArbkdf8/fFP9G5eazUku8eEDQEGwNVVLPdxrIB1bNaH/odqhuILNBKMcx
	 oUPQ+VcOYl73jNTSG9SwNUCpZxGw7Opz8jw63Y3Lb/0vqz1GWGcVLTvOxbZfFLYNzS
	 3vQF8WVTamo1eScfFOraCMuTYXCLNhR7vLwI6VNtmytTS+oIXOcnnAwjj21SQjLJ/B
	 Yggi7aLZdIRDZUDThyeTmvhUqkC07uKvDgt8cLvPVqWB2f7xiCuhg7PC96VPT3tkTC
	 AcAChu5/mSLLd7Mu8y8uGKSG0EPc7m7RyLxrdZt2ig9E6vpbkwOXVqjb2id9DPRwmq
	 tFTkZJ2fibB6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 37B0F60A95;
	Wed,  9 Dec 2026 17:09:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B54DD317
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:09:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A6EF540150
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:09:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 455koxn5hms8 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 17:09:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AB71E400B8
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=jKTqFRxL
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AB71E400B8
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m/sTm5i33UtYX7FLFmQRonyF4WkE0zY8gZ/M7sDvKyA=;
 b=jKTqFRxLuAk/0VcCLWrciJXxF8hljfau71JpYrYt5HUkNLXj6tU4J5j4Mwg/LO4Zxlrq+WIjfM/D2wcQefbzRL+2fwKLedNYSFYj6RGwRUtGzFiV4wFl4Q73b5bEosAKDlgWv6Ks92NDmClm61fA57BiXW15Ohvv05YTuR9Xtbqgl2mUxeMpwW1DMAnFRA0CzugF4b8xIsddRjOs+j648MF3hnUzn/rWYZBIRhp/eq0wlcosc3VO/xGNglx2lAaTUghQYL9kpH19a8L550timy3XI9b/M7UjogPMC0NAgF5fiEFGP2qVx1Y4JlYE/Cu8vbNxIWIQ1nua/LwKpulQgg==
Received: from GV3PEPF0001DC02.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::318) by VI0PR10MB8621.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:800:235::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 17:08:54 +0000
Received: from WA1PEPF000099CC.eurprd04.prod.outlook.com (2603:10a6:1d8::164)
 by GV3PEPF0001DC02.outlook.office365.com (2603:10a6:158:400::318)
 with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.9 via Frontend Transport; Wed, 9 Dec 2026 17:08:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 WA1PEPF000099CC.mail.protection.outlook.com (10.167.242.20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 17:08:52 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 18:10:02 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 18:08:50 +0100
Message-ID: <0d8ff40f-e3f9-4924-9a74-b0f4624d0554@foss.st.com>
Date: Wed, 9 Dec 2026 18:08:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] dm: gpio: Add GPIOF_PROTECTED flag test
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Antonio Borneo
 <antonio.borneo@foss.st.com>, Fabien Dessenne <fabien.dessenne@foss.st.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>, Vincent Jardin
 <vjardin@free.fr>, Pranav Sanwal <pranav.sanwal@amd.com>, Simon Glass
 <sjg@chromium.org>, Marek Vasut <marek.vasut+renesas@mailbox.org>
References: <20261106-upstream_pinctrl_update-v1-0-4f3d4f6e97fc@foss.st.com>
 <20261106-upstream_pinctrl_update-v1-3-4f3d4f6e97fc@foss.st.com>
 <22b54ed1-ad16-47ad-9605-2f6fd0578d59@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <22b54ed1-ad16-47ad-9605-2f6fd0578d59@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF000099CC:EE_|VI0PR10MB8621:EE_
X-MS-Office365-Filtering-Correlation-Id: 9553153d-00d8-4171-0ce7-08df561719db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|1800799024|23010399003|82310400026|10067099003|56012099006|261009223027099003|261021121427099003|261021123027099003|261102123227099003|22082099003|18002099003|4143699003|11063799006|41080700001;
X-Microsoft-Antispam-Message-Info: NOWjvDUKaR5ETjndxqjmpUMmn5hL4pTibFJMEn87j8KDdmT+WTXc+BEC1XzZ2iXokmqhRGZLRlEDR8Za6dqlM+M5WzrIZdkC+k633lXptoMlcNwbjhzbnbQ05G0GW4+icnZo1Upz6zm6ZKume6x1UAcU6KwgXCosKTPTkCH+vNIZz4RvmPpVepY8XRmc9DKf5C+yvKnpJiz0empUAkCNK7W52MhxVs5mex+dAxPVeXJho+VgWoqV317UTu0vh4zgXBjEIX6rydE2nVmbDKbvnTFeXSJaQcKH6N6RSIsSXAPQsIA5qwCTe3MSDkiFXPdyTlXrBgV+txAKy981JGDN8a1OZrCJ6rG47WQCMyTIdzNwUo5MgzwIHmCr/38LGyoUrC/zZH3CCyTH/Z/YVG0GQRcw6N1sThah/+42nEmKyusjPszq+g610YaL0ep43X4vOKaUdRjt0mJ01xA4fHGt+Pfg0TnZmrV7LvLysuhuvxbgod6plXWI/VzmhKVKenG0X1xrxLLhXGWSfTLBmRGT1HkpY5ArQiIh3b73IEyyCkLeDbnuuNCXQ+Re34MJ61XCQTwPTnXUD0NRNNKDcq494CcrgYTpG9mQ4j/QSyN/VRDGqopHIruYeA4Hql6gzAyPm+mrE6TV267GWrbszkO59UVkT75Nx0E6QGacgBOW9jlO0u+5P5F/Om12mG46jIFfCFRNYKCMe1SJM36+rJ1MlKtfqIpxFNV81q9qJ49psbYYjp34ErXHi/xWoiyTJZPK
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(1800799024)(23010399003)(82310400026)(10067099003)(56012099006)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(11063799006)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zITdpujUjg571MF4eSXk4btKj0UkynZGaIxjqHy/PvNidQeTSekRRaJGfzORNPpPmkGATWTtnJpZamkjAwfwo3o5sPnKZatHIzshEwE2LGtPXaJXndphUktN9DcrkBiswjUf3XphYNLwmTHpzukXQHdkgKGFp6MTq2ddK33yaVfNJIc6Tls2p67yxtPCeIawZGVTowPOwEH6tHMEn8DCJ9ktdsbX2/D9UewDkPyqCIGG967G6xFW34EwujnRHX5zx8xWnRc/UgOCEsmHez+ztNB7sAxBHENzzhzZZCylI5rAyAj9waRVhZpuMJwOkmAI+0D68n50vAqDsccE94372XHg9TEDHd8S1jll1aDdk3i8cKSwTEA0ciGnLlcV95cvlJ6uEtonalB4YBAOIr65QzWRT+Dffdfi74CfLtXUT/h8efX0c4fyQk6XJTbe1Wjl
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:08:52.6776 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9553153d-00d8-4171-0ce7-08df561719db
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF000099CC.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB8621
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



On 11/6/26 19:19, Patrick DELAUNAY wrote:
> Hi,
> 
> On 11/6/26 12:18, Patrice Chotard wrote:
>> From: Fabien Dessenne <fabien.dessenne@foss.st.com>
>>
>> GPIOF_PROTECTED flag identifies a GPIO which can't be used because it
>> has a protected access, this GPIO can only be accessed from the secure
>> world.
>>
>> Add a test and support for GPIO sandbox.
>>
>> Signed-off-by: Fabien Dessenne <fabien.dessenne@foss.st.com>
>> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
>> ---
>>   arch/sandbox/include/asm/gpio.h |  3 ++-
>>   drivers/gpio/sandbox.c          | 16 ++++++++++++----
>>   test/dm/gpio.c                  |  5 +++++
>>   3 files changed, 19 insertions(+), 5 deletions(-)
>>
> 
> 
> Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> 
> Thanks
> Patrick

Applied to u-boot-stm32/next

Thanks
Patrice
