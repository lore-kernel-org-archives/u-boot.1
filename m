Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8151E606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 10:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v+ZOpwOp;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Ry8yr0Ay
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5531F404DC;
	Tue, 15 Dec 2026 10:49:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oIxB7ZkuVkSx; Tue, 15 Dec 2026 10:49:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A0B9340A6E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797331786;
	b=MmzX+MHFCzTn1G6Sebh76sWG4bNIuRLdSwLDrursj44+EIzgqHt85XhJKyCl9YiQpAD7
	 cxcb99HgqJG+MKA00vPrbQN8y5x93r8SBZ4RSTNDOgp0ubM9pE/5Q+drxNMJseGYUCCH5
	 SkXQ2SRJ8Vx8NjGKdJsVDuL7fJqOp4nciucyjndZRiLRAuIhf1z4Ja7me7bZJ3CqpneYg
	 sSlAn3OoxIBmAIIpXmHbt9UBaR5ES0Xy8PaUf7qHeaGoWzcNESXeoFBCN7i4J2umPqf2W
	 4Hihwu07bIP2QDJeIAx2BZXyshBqA49J51bYYg1EARKJees5W5AgLmCeNpNt70lz+sg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797331786;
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
	bh=fTsFzx1+ta6AoVYBtQx2S1zMtbD4HaetcHL8dOl1q48=;
	b=GFUA2ibuHmoIZXfZXj2FqQ4FyOfuq6DbkIwNzJf5WQQgqVBTX7o84dCmetq5Kr45UqI3
	 PfMcANFJwMRFAPOVE394tBc+VYvGwr6H7SfrlGvMUVbzLYVJARvZE/KExD9cW0zuX7I3f
	 zOXROw+qTbZGDMgEiH2tGmKowCy/0iTVahv5dry9dYCus0vjIWQYxCkZm7fgESsaLhdeP
	 lVMxeF7snEb+gvr3mViCUdFZn+H6ofmH03YmJFBkCBuenobjV/0ei6PhNJom2aszvriB7
	 Wa6exMJaOrSNkR9UafBuC3egzk7dcIUGWRaqcsMLN+NozSrCUDzDharpqmG88nKyuxA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797331786;
	bh=fTsFzx1+ta6AoVYBtQx2S1zMtbD4HaetcHL8dOl1q48=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=v+ZOpwOpmH1szNIueNnKuic+aOjKWq57sZtnCYJvZSq9N9Zx9Z2FxS5cKOa2CQxrp
	 1FVuFM5lp38v1SQnaIngjlzgOH4mBvWbivjPaTYYV602PdknqeYbALh6KTU+0gtC3t
	 sj6r+cu3a5Tdw9kmghCXQ+HqGQBweyu/Vy6g0S6I6cZPmYj3bQQRpIagInsqxEvcjp
	 ZlTZxLOkAOy5py8rYa+rfqN95txVCB1CVdkMoqfKjE8wRSG+LeBP368lOh3oKRdR/n
	 6ZX5P8owc8R+n4oaqPZ3XMK7elx0quiIP8FnmjAh4vsKuZau4+j1EMbtm46NWIhHNa
	 nLskKWzGqAxRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A0B9340A6E;
	Tue, 15 Dec 2026 10:49:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6627125C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:49:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E818560645
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:49:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 02esiY_j85LE for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 10:49:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9A3B8605F5
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=Ry8yr0Ay
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9A3B8605F5
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fTsFzx1+ta6AoVYBtQx2S1zMtbD4HaetcHL8dOl1q48=;
 b=Ry8yr0Ay+J0k2lPayrmIyWRSv0cpPJ+EXxiIOiWqHcwQkcrHxdC4aXmQczclCkNp2J+cY9NUZX0UFWjzbloK/vR4o1ZhWkEGLTjVHZVCCf172RxzK+nLcSmL/Ez7d9jcH5RsPZ6SMNZ9YTDT4zJcsAmgk8epnr7jqfS2Mu1/JitN5gKvzovSN05sB97IjCjExzbycOxXVmOBNbzfRoRAiEGRsLHwIVHIvuqGumPgEYCbQgtJGXmBxZK33iszUFE/i2G5etmSOYguBZMSjsaquDl5yj75r3490XkycZaOLq3pzd5TMJL/GoNApKdjcu2mE4wjkpLyfGCTObZyy0ZZmw==
Received: from DUZPR01CA0215.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::9) by DUZPR10MB8236.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:4af::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 10:49:07 +0000
Received: from MA3PEPF00000408.eurprd04.prod.outlook.com
 (2603:10a6:10:4b4:cafe::54) by DUZPR01CA0215.outlook.office365.com
 (2603:10a6:10:4b4::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 10:49:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MA3PEPF00000408.mail.protection.outlook.com (10.167.241.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 15 Dec 2026 10:49:06 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 11:50:29 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 11:49:05 +0100
Message-ID: <160af272-cf75-4af6-b845-010417648385@foss.st.com>
Date: Tue, 15 Dec 2026 11:49:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/8] rng: stm32: Fixes and new SoC support
To: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Sughosh Ganu <sughosh.ganu@arm.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?B?TWF4aW1lIE3DqXLDqQ==?= <maxime.mere@foss.st.com>, Gatien Chevallier
 <gatien.chevallier@foss.st.com>, Nicolas Le Bayon
 <nicolas.le.bayon@foss.st.com>
References: <20261127-upstream_stm32_rng-v1-0-b8b4a9fdc8a8@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261127-upstream_stm32_rng-v1-0-b8b4a9fdc8a8@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MA3PEPF00000408:EE_|DUZPR10MB8236:EE_
X-MS-Office365-Filtering-Correlation-Id: 81248e57-8740-477a-8e04-08df5a990adb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|261022075727099003|261021123027099003|261021135927099003|261021121427099003|261009223027099003|261102123227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 4b9nqS1CPIoOoEN0OFpQxs9rmmuYJfTTwINIytoG0PMODgBq95wjwUpTbhpQBhUQT0v3nOQ22DrJok/ev4WvoPTaDLF23vHv63GFZp8SLJ+Vl/QR3zrDzNMzq3f+sb7gJwU+zpBbPUHf5RxdVTd98fsxsabdJKzbZjP+PUjTjMuYsuPGlInTPmzIX1UVa4vmMrr/sWW8NnFu5CEfo5mVIOT4idKgyZS746SJ0fqVAOInZUVOFNUN43H4IC5UnOYf6VBnQjqdeB2QLIeFVehflIDBvBhax0ZedSNGugD5/yGWyvJ1V7r4JA9WFXc6rd8mggf0gnEVD05fIRyS05uBWVwC4xch+Q7XNBrOjYq0EpzS8SU2rPwsUwzOalkqlhfD0V8ngG1kt+q04eYg7+u0KCYVvN6qP860MHf7RY5iyNjuOBhVxTXsMAS5elX61SPq85ZlTlrW+/G0cBi/cSHx3SBq40IUtwJ+A0k/k5ZJksUz0sj5b2LRMO42adt0SG9b5xRzfzAX+aCKnL6Um5Y5H5XXVZ8e6sMmOCTtd+Txh+TUNmFzBH2Hi9Uq6mYf2EHNaq6WaG5NXEAanmnxulifaU5ML2lcP1VL3oDMC00YqI64xTtZt97rTgK6QmFFw4rAvU79Tsse+WsPloV93IupBLDTNC7sT3thGP05OD2q1NFe2R1YSMcVIBn3y+kyIAkLPvyQbuiVITVrJhyfBt+9xQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021123027099003)(261021135927099003)(261021121427099003)(261009223027099003)(261102123227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: L5H44xD4I7MSq0DHPWoAUtxkRhsTK8NxYZZ/AdwTX/XgExAVOc3cjvj3EtS5PQR6rxF7Tsa0pfeVhwqvAq/ZXfYqFb7Qcir2g+dHJC1f5nxgTeASU/W78EVyLsvBN4EIS7B6g/l4RrGZV1mb3vu4AaWMKr409Lv41UJSQwM6GnbRVWczQ0SMfHG9+72ZXgPZ7X9WHyFg48Ci8J1YYVoojkHrYnnegZRBNq53RXTuN+vTUn24DylcSf79YPzwfOiBAITF7AzBgTeiV6X3r5qN7jlL/dIyOxdzHz7EPTztY7SzGok2qZSYAq/8zc2D1aZIywd+heNY/NHdGufvr5QUdVpCJKzeNIYwur2Tfgp2dzJEFqYO5o/oWbJaNxL12gwFy8QfKzLfWv0uDmnKReq1thErPQBEsMWrRKBP7JQ5pT+meRlluTnphbqTRMwD7rCd
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:49:06.7408 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 81248e57-8740-477a-8e04-08df5a990adb
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MA3PEPF00000408.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR10MB8236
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



On 11/27/26 14:04, Patrice Chotard wrote:
> _ Add STM23MP21/23/25 support
> _ Increase frequency for STM32MP15
> _ Fix RNG_CR_CONFIG1/3 registers definition
> _ Update STM32MP25 config for NIST certification 
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
> Gatien Chevallier (3):
>       rng: stm32: update STM32MP15 max RNG clock frequency
>       rng: stm32: add STM32MP25 support
>       configs: stm32mp25: activate CONFIG_RNG_STM32
> 
> Maxime Méré (1):
>       rng: stm32: update default RNG configuration for STM32MP25
> 
> Nicolas Le Bayon (2):
>       rng: stm32: fix RNG_CR_CONFIG1/3 definitions
>       rng: stm32: add STM32MP21 support
> 
> Patrice Chotard (2):
>       configs: stm32mp23: activate CONFIG_RNG_STM32
>       configs: stm32mp21: activate CONFIG_RNG_STM32
> 
>  configs/stm32mp21_defconfig |  1 +
>  configs/stm32mp23_defconfig |  1 +
>  configs/stm32mp25_defconfig |  1 +
>  drivers/rng/stm32_rng.c     | 89 +++++++++++++++++++++++++++++++++++++--------
>  4 files changed, 76 insertions(+), 16 deletions(-)
> ---
> base-commit: ee1b3477e3af6af1ae9b8f98bc84d2cc6f32a3a6
> change-id: 20261127-upstream_stm32_rng-0764ebdc0d1f
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>

For the whole series

Applied to u-boot-stm32/next

Thanks
Patrice
