Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C1E606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mRD7GBPO;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jCrS8dCY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 945F280AE3;
	Wed,  9 Dec 2026 16:58:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mI-iv567adaW; Wed,  9 Dec 2026 16:58:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D7CD1809EB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835488;
	b=NyhNZC/y/cFMvHzP/23OHEXy1tFxEI/CQDU/VinrSYVeQABDdOQu3h0dpaF6utoaeHcL
	 KKFQ64uiFr9icdLf9iSQFHrdM62fBCW/jR2Jy/eniK/tNQ13X3efVOLd7wQvJ/OU+2nGS
	 UbJEmo+Vm3RobO1pa49Ul4d9QTU8QKyA3rie0/vKNkNIzFQvTzMCKAE+ONM1Z4S/MZdVJ
	 Cob2GlniyccurbXrZupFqpKLV76qbc5PIywPPi+vLt4dhP6FVpt4HcbnZ7dbYR5oDn/nC
	 Kg91l9/WPIV7O4g+Zo+92jL2Ilp0UT+62Lo/hdbKJCHPFB6SFrJV3CMocorEoYj2MUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835488;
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
	bh=5pEB/nlJ8RwnsNK83gABAFsDeWSHk60cKOom6/Nqh0Q=;
	b=YRAsmje1xzKJjKQtGqpDSTPAFUjy79yVejV7p3DemYZeoxzq6upSb5iw1c7MKJocHNmM
	 /ANtqcWomSGHw7gYbpL5sXz48WEeGamPu9nqR9+jXk3XSOopAvwwiioRF1QXYqagemZPq
	 twtixbPhm/bPV/bauFwdn2EzXvKoBpjfXA6Qub5xKJYxJUszlZNozLhAwm5eSqdvM+N77
	 LeEXruA6EJi6tz0WfNw0bnwM8FShBkjV7q/cEFEkhnXZFxB8T840ApYOuPNzAeaoHVUq1
	 XckWMMHe3DfUwLLS4kAcPcnLrse1pZHhfBS/3+kopxKr9KX3Aizifjz0UQn19yNVLDQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835488;
	bh=5pEB/nlJ8RwnsNK83gABAFsDeWSHk60cKOom6/Nqh0Q=;
	h=Date:Subject:From:To:CC:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mRD7GBPOvsJotQrnrKpbNU0Lcro2qtg9UCRq71UxA1a7Rq8nx5WQEDBNoL1x3ERrt
	 +CZwd0fpypb2cgnoxWUR9b09dS345E0o38QGBWKPM6BderTgWU2wfiYrUbG1Ck6B9p
	 M1YbfGf3jBeI3G3TveKiBcPmDwPJLF6RkS5k6RrSARRpueeyzEWZOVN+XHquz69yZV
	 T1u9XH4ZmIkndkl/eMXA2LXguBmltHTg2xmAWpEGbcWZnZj1Gsm3SpI34qCnb+Ajol
	 1rn+HHA7D770Mn7ntQ78hoiI6GE3Fv09tLU35/ph1M8nYqJYEdHlHU7mo9UrNvcNp5
	 maRXoVrzZdxhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7CD1809EB;
	Wed,  9 Dec 2026 16:58:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 27C339E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:58:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0EABF405A7
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:58:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VFscJB4Sqyau for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:58:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2DB5740582
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=jCrS8dCY
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2DB5740582
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5pEB/nlJ8RwnsNK83gABAFsDeWSHk60cKOom6/Nqh0Q=;
 b=jCrS8dCYXUh4Cl0Su9iFJAefak4JzjJbNCG3XtF5MAv99onndqJAZF9tT3RcfQxMmiRmaG7bp7I1m/edZhIKlo8hOkC8Z8CHDkIxbOplySWvatfBNvHQ8coh3wkPyGHNfJNAsMJH0sPOUhvnbqEFoS8+xAVpppMDrL1k5RTBFoDCIlK9NEjTZ5aSI5DOuJjZ8ZmHvwzQF8SMWw9t+Q7gIQRdeHuLoFCYZsjQ3ZOlCpsfvo7zeLNca9WagHN1/Mizd6zgyDTGMvcTNrLE8gOvGnl8Lbzd5i1PXNVb0o3ycLLXJIAB9MiUV8dS08XA1EOFj9wJBPn+Kp9RmVV7Q9omSw==
Received: from DUZPR01CA0023.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46b::17) by GV1PR10MB8534.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:1ca::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:57:54 +0000
Received: from DB1PEPF000509E2.eurprd03.prod.outlook.com
 (2603:10a6:10:46b:cafe::9d) by DUZPR01CA0023.outlook.office365.com
 (2603:10a6:10:46b::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:57:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509E2.mail.protection.outlook.com (10.167.242.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:57:52 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:58:41 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:57:11 +0100
Message-ID: <4d328f06-8d97-490e-a754-ac406991d6d5@foss.st.com>
Date: Wed, 9 Dec 2026 17:57:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] configs: stm32mp25: enable the LVDS panel of the
 STM32MP257F-EV1
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>
CC: <linux-amarula@amarulasolutions.com>, Yannick Fertre
 <yannick.fertre@foss.st.com>, <michael@amarulasolutions.com>, Tom Rini
 <trini@konsulko.com>, <u-boot@lists.u-boot-project.org>,
 <uboot-stm32@st-md-mailman.stormreply.com>
References: <20261127161542.1907090-1-dario.binacchi@amarulasolutions.com>
 <20261127161542.1907090-2-dario.binacchi@amarulasolutions.com>
 <6d075fce-c8eb-4c66-ac20-2126d3100659@foss.st.com>
Content-Language: en-US
In-Reply-To: <6d075fce-c8eb-4c66-ac20-2126d3100659@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E2:EE_|GV1PR10MB8534:EE_
X-MS-Office365-Filtering-Correlation-Id: 7812d7ad-8433-40ca-9d6f-08df56159058
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|22082099003|18002099003|56012099006|261028144727099003|261022105027099003|261026121527099003|10067099003|261026140227099003|261102123227099003|261021121427099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: xF2d2kQeGIUa6UsshQy47x4R9kOmdTILvfvrKkmjPg4gii25cos1fBdbjklDJsmBMyBeJYPnXAbh8MBasbL3anr2P2htsBHCWLqQwTNIBrHEJb2UMdPBJBntRuNyAUxAI32z/g3jsTNSo04HhFwsKm6W5qO7wTy3B8+sez+MMN2YZ8NAbq1uXBwNil036j2jW/9CVn4L44irSKGCIGuyw5mkfCn7dujrXqKKxwxeEmZIFmeG6uAhFwnGS8KSFXx1+lFCjdJmQILineuKShxX65N3c/EbmOWJFdEZdKpLfZmzCgHBCtEzEttwziSfzVpKL/BRetkXFYqFo4UXm+5rvT2LMI/wE0nfZgHEfmg5Uw4q1JrwCm2B5ohfjfpSWngO5IxQ/t6It/eEqZLxYoOyYfLLVpMpWyo82pGBp9WdrIAZ+lUU/isSr5F8f+qU9rvuiY9e2nWXV+zWoc6qZiXHTZYJbVKUd2RXDUJm+PQHnYjFZO/Fpq8/lkgDLWCysS3RrZsJzD55rWIy4TjdU1rpZAOVc+apSlbvXvV9yRTEnkEes0a581Vy1swFofj01/cN+CllhoVBX0cUWDzZBmpMujpR7zAabTmRZt3Msfvv8DKZn1ogW2v4UPbRV6h4PFdX0kdqfLfaWieqIjDPt0ZHVV64mAG2n20WD+uAYxGY/+VCKwN32h7XqxnkUFq7Q5L2pqCOOOzOhz5b8Y+QEHNX/g==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(10067099003)(261026140227099003)(261102123227099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iGeHwa4016sp/KHNWPnVardr87Op/5ot8hzQgQyvYBU956aVblVrbQDWqdljLvQtIoJlo0+YiJ8GdIb2O3rLNPAfDn1ZyZ0HOOJh8ZoMz9o68u8npKEPKXFEHbebxpWl7fsDAdlAuEGB7n+E5YSc3SmcvWhoJhsCxRDC6llvyT7JGpp2ziFIyQtX7BJUvdWr131vPsEArs3sE7AIiN3jFSFrmDFn5zKTesyK1XoofTwYk6yviY6M3XxpowqLebkAg1yxeEMm+Ncj3K+N7LocVzuxDBkHCHhYvUTq5gp0Dl8+Cw6naHQyAbVagFgjBU32nPPerAlpnSmzEhGAVoEDODT+8y6eSqpEAUM4TJNgMEmknbzpuqQlgY68svSQqJCaVGOs/jUF0L7PrAQ6OyaBPd+YWuzuCZTVf5vyEQRnxvL+kqqpynbXjF3yZ5DIb9Vz
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:57:52.4765 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7812d7ad-8433-40ca-9d6f-08df56159058
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E2.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB8534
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



On 12/3/26 10:01, Patrice CHOTARD wrote:
> 
> 
> On 11/27/26 17:15, Dario Binacchi wrote:
>> The LVDS panel of the STM32MP257F-EV1 has a GPIO backlight. Without its
>> driver the panel fails to probe, and so does the LVDS bridge:
>>
>>   stm32-display-lvds lvds@48060000: panel device error -19
>>
>> Enable it, and raise the maximum framebuffer resolution to 1920x1080,
>> the one supported by the display controller, from the default 640x480.
>>
>> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>>
>> ---
>>
>> Changes in v3:
>> - Set the maximum framebuffer resolution to 1920x1080
>>
>>  configs/stm32mp25_defconfig | 3 +++
>>  1 file changed, 3 insertions(+)
>>
>> diff --git a/configs/stm32mp25_defconfig b/configs/stm32mp25_defconfig
>> index e55ca2e3f0f5..21fd2023053e 100644
>> --- a/configs/stm32mp25_defconfig
>> +++ b/configs/stm32mp25_defconfig
>> @@ -95,8 +95,11 @@ CONFIG_DM_SPI=y
>>  CONFIG_STM32_OSPI=y
>>  # CONFIG_OPTEE_TA_AVB is not set
>>  CONFIG_VIDEO=y
>> +CONFIG_BACKLIGHT_GPIO=y
>>  CONFIG_VIDEO_STM32=y
>>  CONFIG_VIDEO_STM32_LVDS=y
>> +CONFIG_VIDEO_STM32_MAX_XRES=1920
>> +CONFIG_VIDEO_STM32_MAX_YRES=1080
>>  CONFIG_WDT=y
>>  CONFIG_WDT_STM32MP=y
>>  CONFIG_WDT_ARM_SMC=y
> 
> Hi Dario
> 
> Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>
> 
> Thanks
> Patrice

Applied to u-boot-stm32/next

Thanks
Patrice

