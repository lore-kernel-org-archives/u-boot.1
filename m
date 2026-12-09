Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0E5606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 17:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KWDXA8hC;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=PpZTRV0z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8831160ADC;
	Wed,  9 Dec 2026 17:10:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fy_pJXISzfaJ; Wed,  9 Dec 2026 17:10:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BCC9F60AB0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796836253;
	b=OmyM9n+nAsBUg2VC3gPx4SZH2zMuqK79h59x9qv1XoRGXU+H6UN3mOvt4rggZRArXjZ2
	 OZ2rnR0h6zQx9hX8xrNjikEJBs+4iquee4hHLQaIeteAtdNffSWXRNupj0ZB30drdtcW7
	 s1LCvnkx+d4rkglU47mfxPlwJLGbMyLrWNeIwxCMq7r3J271vqv2LwlO9cyOTbsOI0Cyf
	 1KYYikQDOAXm92SrlB1JoT5UJpbLnkTbsjuubpE+2hWGsfoWReEqBTvzCRZRLLyi0aKWJ
	 1LeuSSCfIN2pprbRIKSBFaRDJXunKFWbpANvGwhI1kllCbgMQNxVH9TthCktDqYmLjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796836253;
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
	bh=WnmVNxdQml0Xss19aFN7H4C7xUcRPFKCJtKNrdFQ16Q=;
	b=ec6O7y0bP698ZKhRxciwk3SPVB9Z5SQuI82y5nCWou/vbUk7GFW73zxNyAhnE19CIdv0
	 q+QWhKmUtbaapsOb1hdg4DA8udzqsuwM269GqrYOrf7iZsAbJIBU6dDTuzZlbTBE9K0iQ
	 UFMF+S6R0z8znKcZ4RiWSL4pXUBac1kQ76y9hKdCTltEyTkTW+TMxykds8PGWxKwy2Fw5
	 wfh6EGsfOUs5N9aGamBV1nhXsdkJrMvJySxeHzaGQIKb6+koNrAsoauN5jSxXROilnVsH
	 9llt5pu+Uxkfr1K35YbD4GMIARcJAvOhOCJBTIsHo7YW9VTpD0x+j0OwEEIkcxZs9sg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=PpZTRV0z;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796836253;
	bh=WnmVNxdQml0Xss19aFN7H4C7xUcRPFKCJtKNrdFQ16Q=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KWDXA8hCts5rMCXsOXeAWeXmpXOfadK9LVClRabYg8H/3ilnuoNNLqNnHnUDVJu+H
	 Ay/V4RaaPABoYNcrgMpDSij5v89K0/6xOjg5sX5iTR5ll3NciHuV6nU+69D3Aai2RT
	 r5pygBcnyte8RzoPKmRBLO3m6RT5XeYnpjBueWfwghLZ/1hLVdb+0u5eJb8zE1aQOh
	 lsYlUZUlIopqlcv21eSJrt1q5J1hqW93POWDg5HKp4JI6LBTBaHZ3rjKEO8fI568iY
	 uMvxX4pdc8jAcHP/m92wt+nECIIsTUM5NxC3n7AkFs7T8HnEMQQ/mOt1g4+fvmvsv6
	 7Ig1Az8xWP7uQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BCC9F60AB0;
	Wed,  9 Dec 2026 17:10:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F1E421C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:10:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D7CB960AB3
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:10:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o9zpqJHYYar8 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 17:10:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EF5CC60AB0
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=PpZTRV0z
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EF5CC60AB0
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WnmVNxdQml0Xss19aFN7H4C7xUcRPFKCJtKNrdFQ16Q=;
 b=PpZTRV0zPpnlZDvjoqew5GwJOXdd3aWBH0m9ek5iWG6YysHxgiBBAQwcmORQ0DwYQTvCItANVBfCp05pg+KRAlBtZ8O8MOitqKIRYfP8yG/6hoWNzZPig5bi83PuJ1zsHOJixKTPyAAZMkl58Z+eL4GrsS/huexyd4ebXuoLXs6S0P/e6uEnUSzClxnpLDAbdqMFHsHni9BzZz3itwvoKUqyowxKDvqhOPxzZCVh4SknnDUnUb8LWcnd3p5ks9J32YMIBqqk3vpq6lk2fHdOIUE//z6ftX/i+hjx+UKZirnTuxNJ5VzbjcuOgTIrprXfSNmebbrYKkjzhljIq2iGcA==
Received: from GV2PEPF00048098.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::473) by PAWPR10MB7676.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:35b::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 17:10:44 +0000
Received: from WA1PEPF000099CF.eurprd04.prod.outlook.com (2603:10a6:1d8::167)
 by GV2PEPF00048098.outlook.office365.com (2603:10a6:158:400::473)
 with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.9 via Frontend Transport; Wed, 9 Dec 2026 17:10:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 WA1PEPF000099CF.mail.protection.outlook.com (10.167.242.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 17:10:42 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 18:10:52 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 18:09:41 +0100
Message-ID: <16f47194-a817-4dd0-bc69-b5c14d65b108@foss.st.com>
Date: Wed, 9 Dec 2026 18:09:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/5] gpio: stm32_gpio: release RIF semaphores before OS
 boot
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Antonio Borneo
 <antonio.borneo@foss.st.com>, Fabien Dessenne <fabien.dessenne@foss.st.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>, Vincent Jardin
 <vjardin@free.fr>, Pranav Sanwal <pranav.sanwal@amd.com>, Simon Glass
 <sjg@chromium.org>, Marek Vasut <marek.vasut+renesas@mailbox.org>
References: <20261106-upstream_pinctrl_update-v1-0-4f3d4f6e97fc@foss.st.com>
 <20261106-upstream_pinctrl_update-v1-5-4f3d4f6e97fc@foss.st.com>
 <1b66e0b1-4b08-452f-a775-633cfd8ca543@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <1b66e0b1-4b08-452f-a775-633cfd8ca543@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF000099CF:EE_|PAWPR10MB7676:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c9ce4f6-6163-4f59-57f7-08df56175b35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|4143699003|6133799003|18002099003|22082099003|261021121427099003|261102123227099003|261021123027099003|261022075727099003|261009223027099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: zK4gzuSFIvIx0IzkorXgFEbC1FQbO1I5Gvy4VtewLcnKP++pMkIC2Fevpd0P4/5MVGifPyL7i4Iy7DNVBUC0QQTM0s18WdT+zvuSBnknUY75EXCOk9/0l3wcm5M0giVXcjY/ZQhBMLBAghxxVnH84YbOvneDdWQ0LQT+aB0QtlOvYRJIPUD1cCmemL1lsd+MjlQEM14iHY3YzQAoG48JxftfH3mmog/xKuNn6RzDeLMyPiZP2fxPrVp35TEAZln1ff8TLIRXXsUapVkUssOpekbct4T6wTniOBnARPrsNUBwmbiesj3GSCc5hLaavYlIDKrbmpNxkXmV+9JcZzWpy6BJG2ruM8EZY1wNlQcCGyq0s0W0fJve10imQGvyF7Bcp7NyTGbAOO1eSfCOHpVa/c3aWA4WA9nNbISA34uCyhotHhlIuNte5nSqIqrOmmDuQhFe8+3gbFqCSD8/JAmnoCByW3iwuRyjjsLFr0o1YAORDPYk0yWdFFXLCeSNbyesdyJZKTXw27o6Fq1zIx6ZQINjOXNJlL6NWpXAUrw+iioNyKxCmGVDpTPhPN8D1yBXGRkt4gkpr+Tx23DER8qKcY1f3iJ5BIqcaPxfPWT/+xaIHaOEk7VlhaYlkif45mn9uWXKbk6LIKo7cq+ib1ZKL1KsiBio91C20vGwyliy1hHyAHCQruzwc3xwteyvHoif1OjtTN3JrPpPT4yNhVxyahN+sYW2drhecTIMOJELKP8OMTWsNBVNvTHr/4zBwqS2je+h3FJkaVvoPvS757RqOg==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022075727099003)(261009223027099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Rt+FZtfo7PZ/Kh6myADx2BIq8Lvn1Ug5+YuCbEq+0mwfq1kMZnNANUqbttyqbiTGDxlX9AF4Kt/fwLg09sM6ZVmhx4/PY+KlfnHxpUwNIrVi06NANk9LXoni6AqR03lZIcesX2OSQK6gKvnmP8wRLWenHL6i1ef7jV8K42XENHy0ZNWNyM4hhITNvsfqU3+m5A1JyXApJ4AWt6+fWSI12MVxblYN0dp1EcHtccYF8eAwOYkbS/R4Kyv/32gYpTVI0sRGfAge+3RI3KvZ5iJxU7HV++c4fruekLKnPOZvcX/VkQT76FbQXOFJKDDl1y3F8GwABxyOMwwbipvP8YKQAYkBC6kIsBCPb0+YmwGi/lJXlYIyj3LG1Kchj3xZJ5KdmYNlKkpPymQjUfsMKx06A1KFIAhXfJCbwzdMMHcA+H1Lxp5P6weOylndqK1eZpJ1
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:10:42.3218 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c9ce4f6-6163-4f59-57f7-08df56175b35
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF000099CF.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB7676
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



On 11/6/26 19:31, Patrick DELAUNAY wrote:
> Hi,
> 
> On 11/6/26 12:18, Patrice Chotard wrote:
>> From: Antonio Borneo <antonio.borneo@foss.st.com>
>>
>> GPIO is a RIF-aware IP, meaning it has to handle its RIF configuration
>> by its own.
>> The RIF semaphore can be acquired either with 'gpio' command or
>> through the pinctrl's set-state.
>>
>> The OS in the following boot stage could require to allocate a shared
>> GPIO to another CPU, thus the semaphores should be released before
>> the OS boot.
>>
>> For the 'gpio' command, release the semaphore when the GPIO is
>> released.
>> For pinctrl, release all the acquired semaphores during OS prepare.
>>
>> Signed-off-by: Antonio Borneo <antonio.borneo@foss.st.com>
>> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
>> ---
>>   drivers/gpio/stm32_gpio.c | 56 ++++++++++++++++++++++++++++++++++++++++++++++-
>>   1 file changed, 55 insertions(+), 1 deletion(-)
>>
> 
> Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> 
> Thanks
> Patrick
Applied to u-boot-stm32/next

Thanks
Patrice
