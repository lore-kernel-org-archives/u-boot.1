Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7666B606A681
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yMm7doQv;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gXTjqdbc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 52C4160608;
	Mon, 14 Dec 2026 16:34:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iWLNu6RalGZq; Mon, 14 Dec 2026 16:34:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 99E3A60666
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797266045;
	b=rQ5FUyFHbjBXDgVrzcp9yeIGH6pgHlW4IsiOYmKsTwTHfsNwRrabItFK3nl2O1tGUXQ7
	 BsOfDd59MMQt5GzO0xeKMwY79UgDeORm70NbLKkJs+CUl79hSYKezJBQ00joJEkzU7AM5
	 y/NbMtE4b0WmFuA9/xlidW3VIW+/mvDI8VR1q0XfjfcLuWW7wy1SS7UJjAFZGSwUfkhca
	 p6dM9gDn7zWpTKho/IHOnI2RZKYFVbgnn9uYTVNM0/RGs+2R2KGy7YECSng1bm3o/It3v
	 5EeTWcV7RIhGmqzs917Z4lGQZBgyHi3PZb6kCe4mBOGPpmxRO9IDlT9KSgNVG2T+7kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797266045;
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
	bh=wKjo6kcUHKf4vx4wiEj2N5dTjjPtqfNh17BttTskB78=;
	b=fHzhdmP7U0ZuQhIR6dQWpnPhHhc0UU5x8Wi5MQx/1Gur2rMMcBItkuTGmGnebnOp4zM+
	 DppfdETz5uZQv1zpasU30VDMO8tFBqXawpm5VrqgcfD+Od5dylIjALbegBc9VllNv5E/j
	 /3wSibfmr15G0Bb1bhPQRkFCve/MdFHFXRjfGQGv6AjZ5gvZuqvM9zjWXRmO08a39nl24
	 4mUeb3U/fYLAf+HC8EYFeicHUhygcCs33n16suC2LGinw6q2fuuSbQFsT974zXgV5qsiK
	 8+zZtZWLyWEx3Drn/lO+HWUQSfZAW39vLhp3oSSGA2hT6n7EAoyV9pF8gTXLR8fDJOQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gXTjqdbc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797266045;
	bh=wKjo6kcUHKf4vx4wiEj2N5dTjjPtqfNh17BttTskB78=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yMm7doQvV0mIXmlAOe5RPBlXYZkb53nq0QJfpHZJYr9JCkUGo4gLrgn8YGZVm/NaE
	 JRFliV48dSE0qpRfSrKzH69TLAoW7Ep68gn21NdCnBy6yn9QVSlPZwAa6o1wWXMYyM
	 v5es19fOiWxSgeb9q5dYHzoLwFDTZPue/0pJfj/tkOeYYgvzZm9t5OUwEGWcCCmdHg
	 u8dfZcZJxETN1255gAiDXhHfmZbv4rDws43aotLvhp+yTBrC9ooMx/0YPduMXT/m/8
	 d91ozQ9kCIgidTTiEQJwp5/7jnud1NNesUx/aqFL1h72jCZozMh7Kz0Sh21Ll7Eokw
	 rAxHAy2bSkVmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 99E3A60666;
	Mon, 14 Dec 2026 16:34:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A0EE111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:34:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 038EE60666
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:34:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Fb71FxRQDLD for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:34:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BF5DC60608
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=gXTjqdbc
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BF5DC60608
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wKjo6kcUHKf4vx4wiEj2N5dTjjPtqfNh17BttTskB78=;
 b=gXTjqdbcl48JOM7kLHUOninV2Wyz3kxQU5GBQKsEesmeQhtiR1D/wYihsR+Bi3b3kbz9JM0Yf98gmfLpUkkkgSZms6K7oVfeanfCktS6eBdBSD5nruOOjd3iLSib5c5OY0Xgn8r1jxOsda02/p06matBbjZJBTjy47VThQuBS7NA06mFyRiFZLGtOSbnYByTIVWJ+d61FFpDeKGOpqHySQOMi/Qb2E1tNGpc656RJEoQIp3oyIXtsMkH3ErnoNKi3powzfIycgR7tNrEpvLhS15VKtGrY7KhCKlWbkzqM5+2y4blI1pGDVRkqiXiS/lTES3mxoXNMAOIHgDf3kjJGQ==
Received: from CPH0EPF000005EC.DNKP307.PROD.OUTLOOK.COM (2603:10a6:388::636)
 by AMCPR10MB992170.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:785::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Mon, 14 Dec
 2026 16:33:58 +0000
Received: from CPH1EPF0000052E.eurprd05.prod.outlook.com (2603:10a6:388::189)
 by CPH0EPF000005EC.outlook.office365.com (2603:10a6:388::636) with
 Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11
 via Frontend Transport; Mon, 14 Dec 2026 16:33:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF0000052E.mail.protection.outlook.com (10.167.241.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:33:58 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:35:31 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 17:33:57 +0100
Message-ID: <e42b7d9b-fa20-4c7e-8cc9-9b4e886c9f9f@foss.st.com>
Date: Mon, 14 Dec 2026 17:33:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/8] rng: stm32: add STM32MP25 support
To: Patrice Chotard <patrice.chotard@foss.st.com>, Heinrich Schuchardt
 <xypron.glpk@gmx.de>, <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Sughosh Ganu <sughosh.ganu@arm.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?B?TWF4aW1lIE3DqXLDqQ==?= <maxime.mere@foss.st.com>, Gatien Chevallier
 <gatien.chevallier@foss.st.com>, Nicolas Le Bayon
 <nicolas.le.bayon@foss.st.com>
References: <20261127-upstream_stm32_rng-v1-0-b8b4a9fdc8a8@foss.st.com>
 <20261127-upstream_stm32_rng-v1-3-b8b4a9fdc8a8@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261127-upstream_stm32_rng-v1-3-b8b4a9fdc8a8@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052E:EE_|AMCPR10MB992170:EE_
X-MS-Office365-Filtering-Correlation-Id: 203adb1a-0b7c-4441-19ca-08df5a000d75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|11063799006|4143699003|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: FmztWiGOeyFLHtatYY3ckQHK7iFmaQA1WygP37qXbjlBHznzIMBamRwjQTkNdMA7T2CNkx1Wf2EsaPoSIAC8kY4No2cBMoBy57rD3lfWcoj6zOfn6X4tMse7G4bd0x4wZYdRevVL0W4AUHS+DfN2JkM++cbzimlMAg2IglIrkLTwwXyhOtP+9w3NBVtrMlRc7DVTIwM21v41GakER4Bvs0be1xc9VWBlQB5APDeQTMZPXqm8D4fv+41ANQT8jwMQbpYuCy7bBkkCEjoITihC2duz83AFPw33a9nie/WAXUX++Z5vG0xOd83tumBM1f533ltXMWvN8/97k+7DreRUVUpF/PUXMhmR8C8UgBftijspRHGoHT0Akeo52jGuGdseiqW1dQATRumXZ+4cF+XgSc6cgikJ90eOPMlmUk8iKh9LcIedqMTRFC93hwigIyNsSiMVIk4U8cQkNdDcme2qkUcZeXXqBsns8/q2OQawsq/fF7OLuryRkcRhWi08CO3RsN7/Uh1whO9r6sEdGET1WbH8rZoscsml1lIA5Pn602BHXNlF94FHYzzgfS996II8WSOzaxdaMfB5NuCHqldX8VNApmvIHxVkeQtdwKHnBpxbKBpPlIPOl6BWS0IQzCnbZxceHOG+hGBUr4Z3Jmr+j1ZU9qMgTUzSbQrgzv5483AK7zW83c3ReG4WnqodVDJfJzP4ZkhSmKt2c+XOjBo2GQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SqyaWj9+Wtl1kT7qOOzJ7F/p992cI8REK45l1qW13Mt1UCcCGjrAJbMHzZdRCdOk9i97ZFAm5rboJBdUwgT5r3yz7WTqjZmYJcD1l9+GDMzb6UsmNeHS6VIwxqMl5RKLG7UIbJFn9gb0UamdzuZs1H+PXbNs8MJUBoZhPG3MSK9mK7ryPnZe4FjxYzFcZ7PIQ9jBAk2F08eWrGIeJ/hCYIjKO7vROnqmj1q0i93miD1TurtLlq01NbpHf18ASRyfpje5DxUH6kTqj6Tbai959kNB/cdsKeba8QT00wHv3T0BMAiJCYVKstkL3xLGELn3mw8kQxItQ+2yYrebxfaK1jZNnv9tg+pQuc2wW1EpBDO1aNgZhr95uzbtC6uGJyDWfh5F06tugcR34SxQ6Sodo3WbGB/YsYgz6TCrjqSIG1eETV5JP9dNmaC8jMfSF1SZ
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:33:58.1223 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 203adb1a-0b7c-4441-19ca-08df5a000d75
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000052E.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMCPR10MB992170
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

On 11/27/26 14:04, Patrice Chotard wrote:
> From: Gatien Chevallier <gatien.chevallier@foss.st.com>
> 
> Implement the support for STM32MP25x platforms. On this platform, a
> security clock is shared between some hardware blocks. For the RNG,
> it is the RNG kernel clock. Therefore, the gate is no more shared
> between the RNG bus and kernel clocks as on STM32MP1x platforms and
> the bus clock has to be managed on its own.
> 
> Signed-off-by: Gatien Chevallier <gatien.chevallier@foss.st.com>
> Signed-off-by: Maxime Méré <maxime.mere@foss.st.com>
> ---
>  drivers/rng/stm32_rng.c | 55 +++++++++++++++++++++++++++++++++++++++++--------
>  1 file changed, 46 insertions(+), 9 deletions(-)
> 

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

