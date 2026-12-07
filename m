Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F5E606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 09:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yr8mm8+C;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ozSUKava
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4011E406A5;
	Mon,  7 Dec 2026 09:12:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Iw-3EJAs5Ki4; Mon,  7 Dec 2026 09:12:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3EDB84069B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796634778;
	b=F7xwKKFLhWUUhUjP4ADI6/1lh9PnJccMtzdvOaso1CJuG4Si0hMeg3Ruutpm+3pNXgpj
	 kgQ0pi8PmMZqv236amX0XserLbWqJIwgGLujt5/kuyw26ZhFz3pqOX3NNATd0VGUuWyxJ
	 uWnBGEV7hWc6iFSzhuugC2XrY0VCEIFvIru0I0fQKBGbQkgTfQS7gpZVWek6rkirTtOKR
	 PZ/UqAZ0lebw73CC2i7Ih01i2FAvkyBWWljEASuWu+YC/071ndjgFk5M6b1c8yeVKHO2Y
	 z5z7fTjSt1JSL8B3I/fHSb81STWNZeP/AeU666RXoijKPWFt27JjFdKOAeMDdACXJ0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796634778;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zcaG8axpBSHjevz0r1HEjHlpKcQeR95BUneH9CATRao=;
	b=Z+38dKaZoMB90ePTR+N/XwNm7BDcBf1a0WAwnx5hGCuwsZXu9ZClHYx4q4gHgWyLQvVn
	 V+/nccJtLxrNOiwfisHVLKQjcRpxKdNaJ1mYpPGE3NUarM0TXmXb63r9iADigS3wx5c2M
	 oWUlNWamKHe8DxwQ/mYPVP7PWsUJVqgYOI8z6hXwDbz7lx54uik7eIWgiGGoKN5EFNxH9
	 TYUTP7OreVxsEXgH/s6bLnQxs0l5+3KNHHSiZtOpNyL7ax8OmSTgBL/fExqeyNsVrhx8F
	 CKj11F4/kHYK1kRFhP52+qJfP7uXqBIqJHUAp5xOvZlBGJUHww1hHZjSR8rUedk1vuQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796634778;
	bh=zcaG8axpBSHjevz0r1HEjHlpKcQeR95BUneH9CATRao=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yr8mm8+CohtZ4b48esVOCJAQhh/ZsBNJw6/TG8EdzjCD0C+LK8UyfxvGYkvU/H0qP
	 lbaqQeVwSxdwKghVJu2QIavvcp1xTrmEFTU8tw+B+oLeMF1HHLH4W2ieXvAwfenlo7
	 R3RlMzMHqnHC/k6vhn7KG+W4DGJcg2grdCkclu3kVGotphn+NSSnt9gSs1qINs8bav
	 rXkfGosxEi6mNWiFIWUK55gS/LlR8p29+BzYZ7QnORZvJth2CA3JWgyNLnmEKJP1nI
	 AFGpNkNl+7faddF99uEJLM2CIeIwifOhzvSmfnr5jr0UoEBtrKN2On1n/OYGTGWZ+V
	 2zmsgyv3Iqfow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3EDB84069B;
	Mon,  7 Dec 2026 09:12:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A922C95F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:12:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8E62D60619
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:12:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ri8nfIvPOIeV for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 09:12:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5FCE660613
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ozSUKava
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5FCE660613
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zcaG8axpBSHjevz0r1HEjHlpKcQeR95BUneH9CATRao=;
 b=ozSUKavaYXffYLrA+7hiDSPM7gEz8X+3O81CcP5sZharHyWHcTwDcRwAtz1HNFq2Udf3MGgv+FwWraC3wkwe8fWmZzMqUvg/WNjRzfuCOVpR17YmTcL7kIRdGYd+/bbieokyhKX3FKMz1HR4v/y7ONSQiyjDDdFbDd+I4HN8imY48ydIjARqcM5smXr7EW2+BtUvVC/+zh7FNuf6UZYRQt4IFSAfZvQsaDb+MyvCQWj1AxQ/EPXjpbEuG2ZsRL3Kr5a0PTHjsNs2I5En7npdIhKH/P4/+SeExbq9f15ZnR5C/Z6ZXwqf+rlVHvnmSTtZsK9/ShgmjDnUBApE4yGdUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AM9PR04MB8522.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 09:12:50 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:12:49 +0000
Date: Mon, 7 Dec 2026 17:09:24 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Chris Morgan <macroalpha82@gmail.com>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com, u-boot@0leil.net,
 peng.fan@nxp.com, jh80.chung@samsung.com, clamor95@gmail.com,
 zhangqing@rock-chips.com, kever.yang@rock-chips.com,
 power.xu@rock-chips.com, Chris Morgan <macromorgan@hotmail.com>
Subject: Re: [PATCH v2] power: pmic: rk8xx: Don't set RK817_POWER_EN_SAVE bits
Message-ID: <axZ3xDgXsBYD4Wt4@nxa18884-linux-1.ap.freescale.net>
References: <20261125223444.603529-1-macroalpha82@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125223444.603529-1-macroalpha82@gmail.com>
X-ClientProxiedBy: SG2P153CA0024.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::11)
 To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AM9PR04MB8522:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5cb87939-f112-4509-9de1-841f80303300
request-id: 4e5f3fc3-158a-45e5-a135-08df544243db
X-MS-Office365-Filtering-Correlation-Id: 4e5f3fc3-158a-45e5-a135-08df544243db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|23010399003|366016|1800799024|19092799006|376014|10067099003|261021121427099003|56012099006|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: NEZj73iUnPy1968DJ1C28PTkbDhxPcAWa+qTubityYrPIKsB8dvsgNwCNy1wp8ELuT6h4jsW8JbFx0gv4FyYPoX8+Dokz2M0IT0WjbQDldF9T87tlsm3s/rEo2wr48rnVe5ZK/oXP+7GFnOIhsbw0aP1oRmn5tORvrFjQ1JXo9dfRRTMowEeelz164FqyViyRdjfsQbojF38UqaGo9i/SlTdXOIVPCwJWksuJhYBGgPpjjXDItZWvqIdgUsded5oL+6Pel+O6qBA6JR610JWEXcDJX3EeIMuRgNaJwKQChFl9CM9TTrPwHuu4giXRiSZgY1S5A6ruPk9/yNPYnPECT1IzGBao7Hv0EBoaDbIcxRVsNpUwqQAd59rdLoR9Ns2vagubT7xFivHL7pkwPv7f4Zr0MxHlxmy4SEpGEZ1opx3zyw5sX0uBC/Ic2HPTv9Ugk8PVyfumz0zqRtc+eUC+btTRzOVdKbwSz638hqADXQ/t0AfsdQR7OZiKYOovXZiNrNYXnHOjE8PCYIwpGcfgHR1T5HXKwLMOCIea4FAC79oUVTJPLn0D1Wcwl2JtlCXrLU99K6E6psHxOaFpRrJBQfmVDUHpkaMfRQWBz/Cnl3szxP/Ujj4sxQlQlg496LzUXxH1JQAPf0ptN3sQ6CXY8uo4/56dp5YHO6ZNHgKLLM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(19092799006)(376014)(10067099003)(261021121427099003)(56012099006)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?W/Omk7RCjQzcouGsQfIgvs7YJHZaj+s3uIKuOPN+zzt9OKN1MijY6UGhkCvf?=
 =?us-ascii?Q?ZCCaVTOm879wAuCkHDIu+65cg0Iguiio0tod6XxU8UKgLmLRGHi926ZIK8mC?=
 =?us-ascii?Q?JJLD3bPVVdwm/3tJOQru0FBfkGYwRPoydEueFZAxnxgurxW65r4pDe3Dg48X?=
 =?us-ascii?Q?5pQ8zNY5hsY5hxWueQyKMWWQ77G21M3rArJp5MyzQuCPhs7PSnD7fd2fNLeV?=
 =?us-ascii?Q?xMJhX+GanPaFcclHPkhNXGwDgfR4i8KKW5laAZY0nMGjhoTSa++JEjEi3uVu?=
 =?us-ascii?Q?rAaokpqUkW8fjrMmkF/WE/qq8RY9gCIv2JZm/WQ3C3F3wO31PLKGZavtqzKu?=
 =?us-ascii?Q?Ob3PY/dkPXFfFEdTPF2llL/00cNY4ROgWqZFsfm7NcPgJrmV3OVCS4vhKPJk?=
 =?us-ascii?Q?O6IY9tU/hF/58BUys8SqmXE2/zfVXCF02FoaDZXjqjQ145T2JHt0DNOeSRd/?=
 =?us-ascii?Q?BHomFudLLYVu6No23+xihEP4eW0+OTpw8GDDMhmEwMKWRYTbOksnWOush7xm?=
 =?us-ascii?Q?oXPLxeP/KJtJfNguRhe5nNMpR+WhJjq5HLuQreRpH6ydCkY6z5XdNjL+4nEK?=
 =?us-ascii?Q?coun2gAONQqUgaZsPLXMCiERuBtLhVxt+tzg3BGfR7DHSOGFpu0oXwsDX2b7?=
 =?us-ascii?Q?D7KBV5JQltI7APKZ0CiA3nqkGqgRn6D+T2rkccCqf3gKW7RJEgNjfwgef3Q3?=
 =?us-ascii?Q?sWhEscnXQHRdeCSnJuNfA+f58St6xb7Ih9ovLRXWJF4TPWQFMXVqeYoPp36u?=
 =?us-ascii?Q?6SPzn9h+Xf4q7+3O92Dv0VBKhsWcbkuKd9ZgfYcXZhonogcJKKnnDIqx93uh?=
 =?us-ascii?Q?Wlu5evrfKNCgSw6zBLDxtLaTNsScDnMLmCvj3wrBUdqYhY3SC3yWI2q+RIS9?=
 =?us-ascii?Q?AgllMgJ+B7ZV09/mno2B1iE1MPsgfQNoDLSDbgddi6f0idsX7KLGXLeOJCpk?=
 =?us-ascii?Q?9Sz3wuzqg/KlHfEw23LY84v/Kw/Ej4RYBwH/N5r46mS/MaxafV4xIH8xtDcm?=
 =?us-ascii?Q?402rkGaqa0LTbIrbSxMsTEHNYzGx+2ezKOTdhfmrCQGAK4sUx3RBmXDWSPKd?=
 =?us-ascii?Q?vtrEDqzfL0A4HQPDyadhTnm3XlmW6h1hMtzOZsU+GqdckmzUCYdKX5QWRdRf?=
 =?us-ascii?Q?7sVpkI7UszbAyBqDFRtjVb1WII5yZifcjFomzSTi65R7AajvBET2YMiRLRmb?=
 =?us-ascii?Q?ph7YUXIlHWOalqUViUo71b2ffAz5x9b+dBL0idvpqKVMp71U2j5etlkSYu4A?=
 =?us-ascii?Q?c0WpCJt6+8FgkkJ6/zFUwzEWgnQFVlIOX7950R0B5nm4wzmSMXUFTDwUc2+S?=
 =?us-ascii?Q?a4goo0hCdi0pNJjdyinhx9DTfJLXrBk9erdF1RTwMIeJw7ndUZQfDbX/tR1T?=
 =?us-ascii?Q?QM8IynKkNPKmfFa9a2D0ZlPAA/V05m012SGtG1dHS/fXgix6uV/SJj8ZQsYq?=
 =?us-ascii?Q?lDCQxnB0J0RUO2nwSEbaw30e+kOm2LP6GIpvUM6z1QlA+eIKhiD9xvvdxuLF?=
 =?us-ascii?Q?83hqPIt/U/X/Ej51H3kV7iE78Zmya386pdhrEYBG1uCeJVzxkZsbXPOcVUxM?=
 =?us-ascii?Q?XdWfYNXLVFuZ2Ia/LLkix2GqJoqeo4AI5ggYHvpxk7Xz71vhbcbotarWdRzL?=
 =?us-ascii?Q?miTiyp02q2o3k1PQ76+ThgVE6sm+n3i1aqBhhaINCiBGICkQkPT+efOpO2ZF?=
 =?us-ascii?Q?79xr/2Q1SX4yeuBv/vXtU2T4ikUR/TC43sjdT4c0ThPzdj6ss8HhuOlC8ZEv?=
 =?us-ascii?Q?RgXtSYW/3nnfSkqr+iG/pSRG8S3pe1tJgZGsE7j/tCwkIrNQuLmC?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e5f3fc3-158a-45e5-a135-08df544243db
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:12:49.4053 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fkI+9JjqXGA55W/a96JeaRNMzx3OoglWyLBF+8aY/KWY9gSgAyje/ZS0RDVo3XVx95XbX6DbrFNySTOpeJ2jSOrM3DGOfxoW+B6TCRt/IO+kwwcdwDO8NNDsURSNp99I
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8522
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 04:34:44PM -0600, Chris Morgan wrote:
>From: Chris Morgan <macromorgan@hotmail.com>
>
>Don't set the RK817_POWER_EN_SAVE0 or RK817_POWER_EN_SAVE1 bits, unless
>the device-tree property of "not-save-power-en" is present and set to 0.
>
>Per a discussion on the mailing list these registers are used by the
>BSP kernel to save the regulator state at early power-on so that
>late shutdown can ensure the regulators stay at this state to prevent
>a possible overvolt situation. However, these registers are not used by
>mainline Linux and actively setting them in U-boot interferes with
>their function for BSP kernels, causing systems to hang when
>regulators are enabled or disabled incorrectly. [1]
>
>By skipping this behavior except when the BSP only parameter is
>present and set to 0, we can preserve the registers function without
>creating additional problems.
>
>[1] https://gist.github.com/fr0z3n-cs/047b24a6fd430e816fe02a877ad7ab8c
>
>Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
>---
> drivers/power/pmic/rk8xx.c | 26 +++++++++++++++++---------
> 1 file changed, 17 insertions(+), 9 deletions(-)
>
>diff --git a/drivers/power/pmic/rk8xx.c b/drivers/power/pmic/rk8xx.c
>index 95b71d2fe49..614d749d5ff 100644
>--- a/drivers/power/pmic/rk8xx.c
>+++ b/drivers/power/pmic/rk8xx.c
>@@ -293,15 +293,23 @@ static int rk8xx_probe(struct udevice *dev)
> 		off_source = RK817_OFF_SOURCE;
> 		init_data = rk817_init_reg;
> 		init_data_num = ARRAY_SIZE(rk817_init_reg);
>-		power_en0 = pmic_reg_read(dev, RK817_POWER_EN0);
>-		power_en1 = pmic_reg_read(dev, RK817_POWER_EN1);
>-		power_en2 = pmic_reg_read(dev, RK817_POWER_EN2);
>-		power_en3 = pmic_reg_read(dev, RK817_POWER_EN3);
>-
>-		value = (power_en0 & 0x0f) | ((power_en1 & 0x0f) << 4);
>-		pmic_reg_write(dev, RK817_POWER_EN_SAVE0, value);
>-		value = (power_en2 & 0x0f) | ((power_en3 & 0x0f) << 4);
>-		pmic_reg_write(dev, RK817_POWER_EN_SAVE1, value);
>+		/*
>+		 * If the BSP only attribute of "not-save-power-en" is present
>+		 * and if it is 0, only then would we save the register values
>+		 * for use by the BSP kernel for use on shutdown. If the value
>+		 * is not present or not 0, we skip this.
>+		 */
>+		if (!dev_read_u32_default(dev, "not-save-power-en", 1)) {

I not find this property in device tree or dt-bindings.

Regards
Peng
