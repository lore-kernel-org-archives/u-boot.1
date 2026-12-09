Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DD6606A338
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H0Yoqlbg;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=GXSjhXPc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 302468111A;
	Wed,  9 Dec 2026 16:40:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xM8SvyuGVHdW; Wed,  9 Dec 2026 16:40:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4108B810EA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796834431;
	b=edOTO8ixbgxk0+mVb0S90Mpsh2EwEt2b8YAQCwoDU0BpW4bI/xvrcjPgW3ck6+iDLGbH
	 9MAaSwNR0E+vhGcjjMZ5PiB8Zal7gwRqmbwmBNeZK+fFQIviqhpMEav+odoqFt/degZaX
	 LR0z0p0uPZIE2m6WDzTJYxiloHd0J7Jkg4DzlnA45/0KfXiml+wutgGT9ac8jNOezDsKL
	 rch+lp4/NZ3ZEwMUlj7BnxTKKiWMq223YIQI2RFHXRQ/pHUtNnxlLZIsYr62wS/fDGtlm
	 mLApkW19zV2512SPpv0u1W3WxCfeCCqWgwwXMN8O/RD3iv1VQZjXgj/MS+oE1AGwdDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834431;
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
	bh=UpjbfH8kT+SohG1HJ7+v/0mZMThN1FzePRaD+EVSy5c=;
	b=g5BhZ7H0Ub4Z6M86m9q7Kv8Ia1QlaCPUMJtPrYQ5DVNrw3KEAw5fQyuArKpcoPKAizTH
	 Vy7PEFTG9Fuoe4SSrNc3t0r3NJ504koQKhVJGL3SzObo/7XeonDSH/OD2MH0Af7BjvrUH
	 +jJPoWyBUAdiVLtFkUnx/VMqvjcXniEGZp2t7y99vsjhp0ByKtewxFq9L/ywKiV/CfVdt
	 csUZ5DQlRCNRYf0SIHFyQQYegKTCXMeouCKUbuZ3DjIGFAQq9fD4tzjjYzcd+uL0z38l1
	 ucbdJdH9KkNn4weHsmqXK9uM+wNjEAEeijtWIvBn8/55nIkZph+OOie6UOQBrDtPbsQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796834431;
	bh=UpjbfH8kT+SohG1HJ7+v/0mZMThN1FzePRaD+EVSy5c=;
	h=Date:Subject:From:To:CC:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H0YoqlbgySsQhplORVTEOszObWCqDFzl7kDAxeTKY0xsnARygb/2dS8+6Ej97Sv0c
	 rlnTvsWOtk7Z3sA1TEB3FsVzoOPB5WsmUHzCqfzQM2vmgFP6FXYwd9mo8cvP2Iffc8
	 9jbWrSnNdec0gmTJXB+mNLDhpFa3aGpU9XIAyvAgUu+GPAWqlOOMywRoxeVFJG1Zki
	 yJhfNtsyTUGZXu1KJz6HvNkgGeXJsvUAGprUWtfgDZHFpBIW3lcZy6ZQsbQSm/okgj
	 IsG73DBalNjGyTnh2TAtkDECRK5TRQOMTXRF6pgOitrfOWKK93GeiC06kLwWT4Y5SC
	 5C/pd9nTNQ+ew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4108B810EA;
	Wed,  9 Dec 2026 16:40:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 71F332FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:40:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6365C40048
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:40:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dlv0fexBCu6g for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:40:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E9B0D400B8
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=GXSjhXPc
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E9B0D400B8
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UpjbfH8kT+SohG1HJ7+v/0mZMThN1FzePRaD+EVSy5c=;
 b=GXSjhXPcqhmB7ZYoHXorGOtrvinWgSyLkiWaRttSTLI79mXYXKZiGt5hng/QcHBV2yEbvSIVJC2TSuQj/ohidHz68l6ctqBFuNX/lGW8/n66SHzkZJlSUiWJGsM61NAB3OIDvM3tVGrgt3LxQN03WvsMkNiQyU56ktK4iLVRid4O+F0CCBBhWU0txoBwkueaAx7BWIkNPZW74ix6CZwZzanAhPfjNq1e33dyocJBgGLDd19SFjSJwZVT6A3D8aMNpgLGLH6a2VOXIC1umtSuG6E0jalxHCnCp4QuVqPfbmw0Unby8xPGYVSBlfnycqxWs4xe1D9kT8zWP20CqBeIUg==
Received: from DU2P251CA0006.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:230::7) by
 VI1PR10MB3503.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:13e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:40:19 +0000
Received: from DB1PEPF000509F2.eurprd02.prod.outlook.com
 (2603:10a6:10:230:cafe::5a) by DU2P251CA0006.outlook.office365.com
 (2603:10a6:10:230::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 16:40:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F2.mail.protection.outlook.com (10.167.242.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:40:19 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:41:17 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:39:53 +0100
Message-ID: <8dd33ace-b437-4353-8c4a-ea03a0bf090d@foss.st.com>
Date: Wed, 9 Dec 2026 17:39:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [Uboot-stm32] [PATCH v2 1/3] clk: stm32mp1: add support for IWDG1
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
To: Antonio Borneo <antonio.borneo@foss.st.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Tom Rini <trini@konsulko.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, Lukasz Majewski
 <lukma@nabladev.com>
CC: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
References: <20261201105226.1734697-1-antonio.borneo@foss.st.com>
 <20261201105226.1734697-2-antonio.borneo@foss.st.com>
 <87c465f1-2af1-4f73-bce7-8cad27b0c563@foss.st.com>
Content-Language: en-US
In-Reply-To: <87c465f1-2af1-4f73-bce7-8cad27b0c563@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F2:EE_|VI1PR10MB3503:EE_
X-MS-Office365-Filtering-Correlation-Id: f73dc6d1-6fe6-4299-7a4c-08df56131cbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|82310400026|23010399003|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261028144727099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: yF9xUcwvOlqhPjDAcv5+QRAtUhuD18N3DjnuouBe7Tl0E4EdKg+GNbTnka+s0q4Nj5d8RKwOxRcZjTC+HZjeOHxftSKBvff6cfhngPGS1ad2y6GkHbJS3fu2De0+mZW7ctZR42jMGerJf44CvjYX4r9xZSskVo0e5pl/RNFxCvt4GvzstJYQSvHVuFcHHWIJW/yAbAfJVngRuIHNOFQkEhy/vq3zHskL0YFfLRhvkx2SptvHOyl59LEM35OOG6k2iLbB+h4Z3zqnluIkrIY6yvi9pjundrmt9UVSA6d1cvJVvL7c8BtOIT4pi6h961/khJSsiVc0Uc0DIomVHqst/TT41iloMKEn5mrvKHfooaJOlHfJfdFIYqLepPxFIe2vmwahMIfqVC+t42JcGgBqdhHGasR06YfNQRZwD++jiUixgAFP2X34u0eoFJLJ6Lr2k7E7BA+sd7BNbDXldI42YBqeJfFGng6Uswy0j9LQnPdtyYh+yt6kqQdcMU8vZi0DKT44eDJdk95BElDqAcumR7xFY0Z5xUOURX3bEHNoxxxdSdW6pBqYigUpwKceF+mibTvXj6DptP7lkxRe9Yct/xB442wjDOK5oYlRaqrkm71u/1V4+QtPCgf0OK7tB3BGuCdVNSRACYfCzJjcI4DLGpZxE4DUBmh1zqN+vyQTk+U=
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(82310400026)(23010399003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0aWdLIPsl4cw8Nx75zCU6rpD/8UQmh6BI5LL9sgrduKDAtWL2D31ttUtQIzFEPk7QO3Hu+h+hc9YaJ/3rRFnYhFBtunAzCMlNIm4n2PitR5GESgGjSKbJ1G3x/+kAd14Ahr19sEJBSbd/fFh0xnpgTgMS3HbA+kJ5ChTIqAQ2Y4qscJxOTZ1yJV8Uq8bZTW+utqLDU6EXJSRoS9TfBsGgCeHBG3ALNDxB+NfyWrFfDpR5OK2dQ+j9nCFKjw957gdViB75+WdAyRtBbxhc2OUNWH+OuEOV3ta2wrx517GcPyeGcjLOY6ys9xmFH7FbUOOf35peakaAzQADZC6cdlpG8/sB45KmxQdeEhjYHGrBLPRN2vyKtfCup1M0BQ5g3UZ8yqmig4lPHkUDH2AVpu/J3mB5GqxsxEcj4D0BVNxVqh9v06luU46Oi0wClS8JfQ/
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:40:19.5348 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f73dc6d1-6fe6-4299-7a4c-08df56131cbe
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB3503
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



On 12/2/26 08:08, Patrice CHOTARD wrote:
> 
> 
> On 12/1/26 11:52, Antonio Borneo wrote:
>> From: Thomas Bourgoin <thomas.bourgoin@foss.st.com>
>>
>> Add the missing IWDG1 peripheral clock, controlled by the
>> IWDG1APBEN bit (at position 15) in RCC_MP_APB5ENSETR.
>>
>> This allows SPL or U-Boot to ping IWDG1 if it was started
>> by the hardware or by an earlier boot stage.
>>
>> Signed-off-by: Thomas Bourgoin <thomas.bourgoin@foss.st.com>
>> Signed-off-by: Antonio Borneo <antonio.borneo@foss.st.com>
>> ---
>>  drivers/clk/stm32/clk-stm32mp1.c | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/drivers/clk/stm32/clk-stm32mp1.c b/drivers/clk/stm32/clk-stm32mp1.c
>> index 823ce132d0b..04087cabc14 100644
>> --- a/drivers/clk/stm32/clk-stm32mp1.c
>> +++ b/drivers/clk/stm32/clk-stm32mp1.c
>> @@ -561,6 +561,7 @@ static const struct stm32mp1_clk_gate stm32mp1_clk_gate[] = {
>>  	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 3, I2C6_K, _I2C46_SEL),
>>  	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 4, USART1_K, _UART1_SEL),
>>  	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 8, RTCAPB, _PCLK5),
>> +	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 15, IWDG1, _UNKNOWN_SEL),
>>  	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 16, BSEC, _UNKNOWN_SEL),
>>  	STM32MP1_CLK_SET_CLR(RCC_MP_APB5ENSETR, 20, STGEN_K, _STGEN_SEL),
>>  
> 
> Hi Antonio
> 
> Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>
> 
> Thanks

Applied to u-boot-stm32/next

Thanks
Patrice

> _______________________________________________
> Uboot-stm32 mailing list
> Uboot-stm32@st-md-mailman.stormreply.com
> https://st-md-mailman.stormreply.com/mailman/listinfo/uboot-stm32

