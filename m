Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E69606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 17:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bvn6gVJr;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=VvKYmV1Z
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 37A9C80CEE;
	Wed,  9 Dec 2026 17:08:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WLc-5_0Mz4sQ; Wed,  9 Dec 2026 17:08:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6424980CE0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796836092;
	b=HCGzlQBE1AIaedz69ZL2c+z49AUHo8lD9FXV76OjUMZ2+3dUaoJF46SrjSj7G8zzPBOd
	 uMfdO5sXRgVTLI8TtW0ZTtKHUbkS5umsn1JTGzsIZNlcX97BUQk48EH4OTKdOu7qHU+py
	 u1i8DVEkxwdQRCskSXXk3S/QEcquSwl4csYh8xITos+XogK6y3vluuxm7oCkWOQQpl+G/
	 e2n7RAbn3H64dJlCfPf94SHasrxdQu2nIflsP9aR4HxODSn/fxG8GM5VbNicMbaOexkgr
	 QbT0t52dwObyrXTTrcKm44p3JxnMMJ7b+qVoz3C3vuFk836SWRL3/sVljtQCdWE+Oqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796836092;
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
	bh=nFInZtcRRsAetvwy5/ja6rR8DTliYCvOCDU5WQf3EhY=;
	b=VoFrHgs+BMyYPjfGbVbs3/pXJ3rYetUI8E3xcJ7fOjPsqAENnZAcEMFFshCdq7mJxTJz
	 66XmlXfJY0rnPW6/r6GQE7kWTvMVBiipuMKIuZRf+54WqusPvNUDrqiBln+gK6/bb+M3I
	 6z03oDi4ws4hkSO+VEXsRlQeedULqLGHxs0Dc3I5R7Xwaa/pLY2cf4U4ERiCauEFXKc/q
	 FJe57x/AgC5kfI3QdLZYmTVDU8Hvx9FcytXA3W8ax1EJYaIaSrqXKP4p4b1okA2ub6CUo
	 B8abHDrggktzpTzoATWwr4zgok4U9FlooZUdWrI0F1es7iAzEoBfT21DKnQAkAHX+Ww==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=VvKYmV1Z;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796836092;
	bh=nFInZtcRRsAetvwy5/ja6rR8DTliYCvOCDU5WQf3EhY=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bvn6gVJrCRRQegsvMo5pxSuvmAw1MSPVDSxhyM4quW39n4R51VpvCytfzJmhyhiIx
	 Ci9gybyzVjRIJctdN3A3dYRh98eT32gHlBJlU/vrLrqzKuryNqIl6kD1I5oUvhMgze
	 BNxxQQe3WzOdT/Ulq9xPzaYkl9STRxDrCGZOFhYobLL0rHAw2N+cWkSPlJ9B2x24SY
	 lCIJKVveofr6OuNYeiz7fUkk7IXzxfoOTRPnVJG+WlNqM2R178fPJouQNnmjUDYnC3
	 v/vLGmpQFugQGhWpHeIbr/2EegdswpD0rIWivJkNRuAreaM3XnJGf9ZMoGopK04Qj8
	 sJ+8eZQwjQJFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6424980CE0;
	Wed,  9 Dec 2026 17:08:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3FB451BF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:08:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 30A4080C13
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:08:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p_jdlHCww6Xi for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 17:08:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 07A2E80CE0
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=VvKYmV1Z
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 07A2E80CE0
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nFInZtcRRsAetvwy5/ja6rR8DTliYCvOCDU5WQf3EhY=;
 b=VvKYmV1Z6LWGJnKTQafs6x+0KECqLrU2o6PSWsLy/J9OJiogstNF+gKR3RIJ6pT9XmK7mJF+rKylJXz3VvYJOIIZavKdhBuG9ZPyrrXS6pg2hiZBGX1UF4trhzCmJOr7bc2CZw85vZascl3QilG5EsSr/WbZQgdTGM5Y2hHb6kuYZ2oQ72kDKP2y81RbuDPUwAMleOsR3Ekb5OSNY4Jg1fZHNJtDZxkHzTT5xEiwHRxc4bTutinOq73zWLaKCpT6IFxPTjTRtG1Xnd1yMJ3Xoec2knA0lzp5uS/NByN1VrGcLEmYchGTk+/iSyef2V+Ew9W3etoqamCqzEpk0awYkA==
Received: from PA1P190CA0030.EURP190.PROD.OUTLOOK.COM (2603:10a6:102:4d1::15)
 by PR3PR10MB3914.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:43::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 17:08:03 +0000
Received: from ZR1PEPF0000E6AD.eurprd05.prod.outlook.com
 (2603:10a6:102:4d1:cafe::4e) by PA1P190CA0030.outlook.office365.com
 (2603:10a6:102:4d1::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 17:08:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 ZR1PEPF0000E6AD.mail.protection.outlook.com (10.167.241.84) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 17:08:01 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 18:09:24 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 18:07:55 +0100
Message-ID: <e81e2a9d-46e5-49b1-9505-0d7b9308a8bd@foss.st.com>
Date: Wed, 9 Dec 2026 18:07:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/5] gpio: stm32_gpio: flag secured pin as protected
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Antonio Borneo
 <antonio.borneo@foss.st.com>, Fabien Dessenne <fabien.dessenne@foss.st.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>, Vincent Jardin
 <vjardin@free.fr>, Pranav Sanwal <pranav.sanwal@amd.com>, Simon Glass
 <sjg@chromium.org>, Marek Vasut <marek.vasut+renesas@mailbox.org>
References: <20261106-upstream_pinctrl_update-v1-0-4f3d4f6e97fc@foss.st.com>
 <20261106-upstream_pinctrl_update-v1-2-4f3d4f6e97fc@foss.st.com>
 <a947daf0-dd16-427b-849f-cc89755cacbd@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <a947daf0-dd16-427b-849f-cc89755cacbd@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6AD:EE_|PR3PR10MB3914:EE_
X-MS-Office365-Filtering-Correlation-Id: f9056a97-907d-487b-4035-08df5616fb6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|22082099003|10067099003|261022105027099003|261009223027099003|261009223327099003|261009221227099003|261009221727099003|261009220027099003|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|18002099003|11063799006|4143699003|56012099006|41080700001;
X-Microsoft-Antispam-Message-Info: uHqyThOYcC+XAAgUGwykiFCuMvgDnhSmmts/MZhXmyVlZvwNLbshMEkBAcLSH/2k9J+Q+yMt8bG/oOBrOTGksGdn226HiYukWr2XtKY7EdAmr5E9jOqyrBPH2ZiMHSALEqXatb9wuNiXXi4er0nG70b2T04VW9mRby2zv5nD/knAvIq6+r6mI9U+waneA9u8CJDaXaW1S/6j3bsY4L7vrRhb9WS0WVNwQDBDz4jEUEuI5N5itwMESPk9u8qDKfo/oIr0C5YQFKR+XaXj1sNTf+NW6ZyNsNpxGPIkONBn51aiGPVDFvHEgWhG8VnZkl4GcPc7hwrKFvT0OQG9FJKpBYYmVgvd/KoEkSOYhmYEmrfsvDiUuhKu/e8a3vq3nXggx37wSAdxffSbrNzq/RKWeIgabu6VqNTFNmXQOKWXRWFh/642CKA7NIetoHa5Bx1o/a/4EwsWUqm+r05g8Aj9FRDaGemNfXuPe5smn6a/gJE8Oil7etj+zUvZcM7qFS+7XWjXWYhrzGxK1r8ATzB5Rbn0sCcKCY/wbrZi3uaZC3a24TuQZdflY1q93iW9jECVgfcznSWNciGvjbgjflu4VP6UazYyV2VQDmE571sl+72M3mQZP8xyEdqMb9tqbZP0lzcvdsHPXMhYpgkis3tOmO8fP6nMji352exmXB3p0sB3oc36GrUo1j/7do1AuK75JwpzuY5Ge42GUM5kkJkXf2Ux7VPszXeZClf40YzX2cEbTsjRyFACCbKR42/9W4Ry5Pn83loJ5Ckwv3XQI248sg==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(22082099003)(10067099003)(261022105027099003)(261009223027099003)(261009223327099003)(261009221227099003)(261009221727099003)(261009220027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(18002099003)(11063799006)(4143699003)(56012099006)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SM2wNJCrxh6gfRvCjDXLp/Kyy1Q0FL5ZeHS58BzWaprIWXTkXl/qv359tfC+B0Wsp9NU5wYGjg2Z7g4+RE8fCJF+n2InyhRa7KxId3+31cVkym+Ndaa36go+tZtpadwyimi8NtclWKSniYbvCXzAnbmaFOzrdBvtWPDuf73VxcJZbhWECWEx+WMESCwthJ1JRYPBTbV7znpymItYE5ohDkW04PkGaHvghmMG1IWFIc1Vr+Ij8vfVtigRiDZBy/yaUKYkUnK9OJ2T3AEUVZzJjvoesbp+h1Wz3CTPLdrHyZmEh1e23UfcLMox6D8QZtMceJjvEp99v3dzJxVy1gy+3qH3AYlpH0zDfbx7FSqDnbX+/wNRqJ40nizWD0OIl3Fta0eWdahSmVVHx55+dxAYyTSE0FAM66Lb66vORMzdQy073lg48kP7Y5teSuU/6kmj
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:08:01.7227 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f9056a97-907d-487b-4035-08df5616fb6f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6AD.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR10MB3914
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



On 11/6/26 19:16, Patrick DELAUNAY wrote:
> Hi,
> 
> On 11/6/26 12:18, Patrice Chotard wrote:
>> From: Fabien Dessenne <fabien.dessenne@foss.st.com>
>>
>> When a GPIO is secure-protected, it can't be accessed from U-Boot.
>> In that case, set its 'function' to GPIOF_PROTECTED.
>> This makes the "gpio status" command returning the "protected" status.
>>
>> Example with GPIOA6 pin secure-protected on STM32MP135F-DK:
>>
>>> gpio status -a
>> Bank GPIOA:
>> GPIOA0: unused: 0 [ ]
>> GPIOA1: func
>> ...
>> GPIOA6: protected
>> ...
>>
>> Signed-off-by: Fabien Dessenne <fabien.dessenne@foss.st.com>
>> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
>> ---
>>   drivers/gpio/gpio-uclass.c | 1 +
>>   drivers/gpio/stm32_gpio.c  | 6 ++++++
>>   include/asm-generic/gpio.h | 1 +
>>   3 files changed, 8 insertions(+)
>>
>> diff --git a/drivers/gpio/gpio-uclass.c b/drivers/gpio/gpio-uclass.c
>> index 33eaf2a2022..8567e8493fc 100644
>> --- a/drivers/gpio/gpio-uclass.c
>> +++ b/drivers/gpio/gpio-uclass.c
>> @@ -867,6 +867,7 @@ static const char * const gpio_function[GPIOF_COUNT] = {
>>       "unused",
>>       "unknown",
>>       "func",
>> +    "protected",
>>   };
>>     static int get_function(struct udevice *dev, int offset, bool skip_unused,
>> diff --git a/drivers/gpio/stm32_gpio.c b/drivers/gpio/stm32_gpio.c
>> index e354a4148ca..77bafe18ef9 100644
>> --- a/drivers/gpio/stm32_gpio.c
>> +++ b/drivers/gpio/stm32_gpio.c
>> @@ -170,6 +170,7 @@ static int stm32_gpio_get_function(struct udevice *dev, unsigned int offset)
>>   {
>>       struct stm32_gpio_priv *priv = dev_get_priv(dev);
>>       struct stm32_gpio_regs *regs = priv->regs;
>> +    ulong drv_data = dev_get_driver_data(dev);
>>       int bits_index;
>>       int mask;
>>       u32 mode;
>> @@ -177,6 +178,11 @@ static int stm32_gpio_get_function(struct udevice *dev, unsigned int offset)
>>       if (!stm32_gpio_is_mapped(dev, offset))
>>           return GPIOF_UNKNOWN;
>>   +    /* Return 'protected' if the IO is secured */
>> +    if ((drv_data & STM32_GPIO_FLAG_SEC_CTRL) &&
>> +        ((readl(&regs->seccfgr) >> SECCFG_BITS(offset)) & SECCFG_MSK))
>> +        return GPIOF_PROTECTED;
>> +
>>       bits_index = MODE_BITS(offset);
>>       mask = MODE_BITS_MASK << bits_index;
>>   diff --git a/include/asm-generic/gpio.h b/include/asm-generic/gpio.h
>> index 8229a5faac1..9e2d88cad26 100644
>> --- a/include/asm-generic/gpio.h
>> +++ b/include/asm-generic/gpio.h
>> @@ -110,6 +110,7 @@ enum gpio_func_t {
>>       GPIOF_UNUSED,        /* Not claimed */
>>       GPIOF_UNKNOWN,        /* Not known */
>>       GPIOF_FUNC,        /* Not used as a GPIO */
>> +    GPIOF_PROTECTED,    /* Protected access */
>>         GPIOF_COUNT,
>>   };
>>
> 
> Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> 
> Thanks
> Patrick
Applied to u-boot-stm32/next

Thanks
Patrice
