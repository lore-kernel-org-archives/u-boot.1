Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A1F606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=A+iNaKqM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3CD1F61022;
	Fri, 18 Dec 2026 21:19:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nWBdvJ8RgWP2; Fri, 18 Dec 2026 21:19:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6BC1F6100B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797628791;
	b=aIhQZ87lLFHX5Qhh/gG0EYZ9l7pOUeV2y6wveNLZIb/DO1GqL7epotBpBovUQPtFjCuC
	 HLN4b/rDCHjrzW91IJRDkTXgJkXmiaz7RKyxXknRpy2FQbXPijG1sutuC38rCMYJjnu/X
	 TPJfrMTnJ3kyL1zJHm5pyMxxDUlVehqfK5QcXiZpAq7JmMCALQ1syy+yYHlUZCWzsEL6/
	 HyboaVb7x6GhBV/IVFLqmYG2cOg1K4mKobUfBeEjl3INYEbE/pt5DB9BNrd6YFY6Ybxi4
	 kQXK9OWoWAGqBaiUMdDTPisp15J05WUkDOyLIjZ5vjeQTtnxO2d2fGf080Nukksy7BQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797628791;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=3YlmY4bn8r4jdY3v1bjEBWstnfpG9/KUxmn60QRKcok=;
	b=hZ4PSSjFZgcLJuLFvfPCOjDOiqu9BBnmSinIQfhvD0ArTUJP/pjRyy1oQh/e+LeYB0Dp
	 N9aHp+CjDqPVV9hx0ixvw4U9yK03dnUO35MaN++Olhm7m6V2NDnYtbOQrT98IQC0Nk7IR
	 9nRaY2k927NCuS78T38ZiEUmRatM2yrnva8E52hweOQrkvS/JvsE65msnElhdk4QTQ+qU
	 8nGalCDTN+KSL5lFcuwCVlouOCq6cCUG+34lFRLzoFwLrQrPENs/JFErZjH/wA6uqR+Fq
	 AKqD36i2OtJ2wNvZ14W0Ig8VsSRAGV045dhq5oJi25as8tjmnetQJChifNpvyP5amIA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797628791;
	bh=3YlmY4bn8r4jdY3v1bjEBWstnfpG9/KUxmn60QRKcok=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=A+iNaKqMTNo8u0Lk5/1+IwzBJFtxTPNFPxb6ZshT8hKOj56zSDwJYtpN1yYuBJVn3
	 WnxuXfDMWa79Q2b5RfrXw68d5ySioFGbYcFxMNU4aI1XOkq7qMAUrcaLdOiabVSIZz
	 /7UVbmcO642ay7m0hvCop3SZCWaUCA3NJi3Wj4ZOOK1z/QPW76oSVonrQznNSpTZil
	 kF9KX91wBEJXgipCqelwZ8sN7CfJ6KGn0wBoAlCVVnxMO6TortURqpC+euo9apYPLU
	 C/sw5KiGrMeAJnprk9sI+voLUlwebqeVQov5ZF2toPXf2G5m9/z2FdXixjcOeyQ9VI
	 NjDDhsSh1H1HA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6BC1F6100B;
	Fri, 18 Dec 2026 21:19:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 84301F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:19:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6A31740712
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:19:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eyB1_PikyAgD for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:19:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E5DE440070
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::721"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::721;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on20721.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::721])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E5DE440070
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:19:44 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0776.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:19::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Fri, 18 Dec
 2026 21:19:33 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 21:19:33 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 0/2] riscv: Add the StarFive JHB100 SoC
Date: Sat, 19 Dec 2026 05:19:16 +0800
Message-ID: <20261218211918.3991130-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0026.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::13) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0776:EE_
X-MS-Office365-Filtering-Correlation-Id: 7fe1d10b-4288-437e-a8ae-08df5d4c9bea
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|376014|1800799024|23010399003|366016|5023799004|261009223027099003|261022105027099003|261021121427099003|38350700014|18002099003|261102123227099003|56012099006|261028144727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: aiP6asFuy05USlmOncG4HCv/Pw+fsftZfDa+cHohyhQhAP3Ifd0yzIwz2iHJ/kuC2zGGQXU+2G3BIM7JRprlLWXG/aAIH7ZZR3F8zExNUtGiUUt0SUhKN8LgUC/P5V2/hC4/qYF5BXBXASmCTAG55Bq7H9swVkF5j7E6tPeSZyacvCQdS8i+azMy3/68oIh+83q5EWN/bX9XpqP99w6kbSg8VrJVudQWcKlFok5IGen/GSptZ+s/4OyAAR2jQ6DvuvVEbROwzL20M0c4/ugvo3ZDvrERzmwvhLpcThjm2ywvGLEDZxgjIlE73h+cxoxDOcVYKuvjTAuJA5ScVHGNbDEJ1CvKGVqSO6dZ26VgKoIxRsHOTShDHQp2jOnASi4zQOKn5+FY7eVHrNf6YqgMjzMYETK3elMkPmcGxB09kTkGec36tCj10XoO9Sa4w6IZFuUtwqSFsQqLEnKI/fyu0omz3jNpHs80fVGT4Ge9qBk10Wd/PPbWmI5ppKvfwzN0P0F02FNXhVoLjB8ztxoRtJMde7PKCrB6dPpeEiUJygfG7hS25RcAH5eREXVwpDwX
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(52116014)(376014)(1800799024)(23010399003)(366016)(5023799004)(261009223027099003)(261022105027099003)(261021121427099003)(38350700014)(18002099003)(261102123227099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7A7lStcSIOx6nJv1G60OsFKrluJC8yKUdBRW3SGEUYEKlIuXoR3uctIIkI20?=
 =?us-ascii?Q?lm8j6LaP0bViJlIBKIlYxxXwaUFXJrtixHwZECyeMbS5qkUw+WrWS6VJmQtV?=
 =?us-ascii?Q?fAyTfjsq6FT4LQZK4EZs3LaVW4kyzO0X5FopJvdUyHtb5cQCT+fbydNz5n36?=
 =?us-ascii?Q?88WvxHXta65tVbIvsrxg75CevPw04qjlLy2srg5QePH38bHz5Kx+MbpdR6qA?=
 =?us-ascii?Q?2zZpSm64kVYTAM/wLRwqXix848uTqbxL1Vhyp/Qzo+OdutsTrYNE0wn23mFX?=
 =?us-ascii?Q?F8WV5fErAmmZKpNdxhflwAP4/SDM49uae5wxMDiXFnCjaKRKhV8/9ZSWigBy?=
 =?us-ascii?Q?lJmLN90MXTuv9TRnRS2KFoW0Mv5ZPrDdNpPF1guy6xoiXpVtv9M15oR0TREY?=
 =?us-ascii?Q?cPLQLuCqmw+UyZOLQchls61QEyqFwvWVRFKDnq9Al2wLdyxxpQ+4Ja7sYVnV?=
 =?us-ascii?Q?mZZo2RZ7Uev7vEy7kWGNhmrL1mnLj+bmXRxdbixMzmRsqds1utJfcxtGgYC7?=
 =?us-ascii?Q?YsRpAh+PL6VQgDQfOp3Y1L7Mizd2s4TDbvFu0QTiT8RoQd8OXUbGxWytANlx?=
 =?us-ascii?Q?fKXdOoigEoGgTvPlhLaNulLkIHJbCTnf6u8SfXgVQiYwTPeQ4OUsm6ofYxnz?=
 =?us-ascii?Q?zFego2xMc5r4+3K/13J7PLnQx/hMy/261b4Aktl2qo0VhXOwedLw1pYPTHKf?=
 =?us-ascii?Q?YY+8yZWNZUhVGqwNLQjRMsfd5tIxRKAP1cyjDPkdLH0ipAlbkXsE27qa1KUU?=
 =?us-ascii?Q?EOtikQ53Mh9lwlbdD5MNN7uunzJAyQydN+vKBp8l9cZelenGrkdEgLia2gB1?=
 =?us-ascii?Q?StKfwaBEerP2o+WHO27/gJl03LzlOZBIRcedtXxSJfIu5ySGTF+hzKSkVO7/?=
 =?us-ascii?Q?jKpeaPiEbvra3tk0P6j1Id01nb9oprRveGHh7Kj6RTd9wboamWrrFcpzrdT7?=
 =?us-ascii?Q?3n8qxW2gV5q9hthuPRiu+/QqBP0GqYQqo6YmipubwHYheaRGgLN4WU9gu+nN?=
 =?us-ascii?Q?3klBoAt4A34oNMZWK26++YJb53m5/tkYKQYyPcEK8B/+jOB1SRvjxVUBRsQ8?=
 =?us-ascii?Q?m2C3PxUN8/6dAh940msBVSMpX3R13/e/Idyo1TIgPgnel3CzFk9+MSS9bazS?=
 =?us-ascii?Q?yJu1u4ALejTXEqZ7kiWAMZ/JBqxpJMLqCPbxUngK70PfduQwutMWxbJ2vQLJ?=
 =?us-ascii?Q?9w/Y/PWhC5lTgGs6fef36ukxoVtd4+u4VSM4XBgTBgnMgOGjcIEiyERQnyUz?=
 =?us-ascii?Q?R/8CQ6R83O5dho0rJwHlDju7jbG3mt+54D1wKaaWdL5DJSFxv71mJRpjwxsd?=
 =?us-ascii?Q?czpdP8R3snzEER9W0tsbQ0U0StA9b8ym4KJcfZ2z1uDjDhaUW98AcWxSCBrm?=
 =?us-ascii?Q?eIN6ImpmuWbj2frplCiY1E630/ijP1BxeWR09L+YLoQJU4FMZkVSDRvn2Ot8?=
 =?us-ascii?Q?lAnYvbFisOWJqEHlxriBlQ7pTPFOyhM5iPUEdTgDUAznWs/zWiwNaGh5n8fc?=
 =?us-ascii?Q?OSnc/RtT62EcDbvLuwX0xLB4PXKWLJ4basb+w4GDNgAzgVM0KrbZP9JN1cMR?=
 =?us-ascii?Q?FtQX5AUzubKfEjYETb2gl7TxSCm6SrcF8gqXFtPDrqMrI2bnsCcH/bRBnpb5?=
 =?us-ascii?Q?FjnF5S7OJmI2YmK7tv/5HRQiwwZQ5RZYC193AcFCVzLHxbRlXrgWcP/5uqNT?=
 =?us-ascii?Q?ZfeuYxZpoz8ro8s2T3gzAYKU/ymWdJbvagoyWXI0W4K7JFNOMZCgvbH/GY8Y?=
 =?us-ascii?Q?7LV7R0ekPZn2oMLkuqtrQ8lI7QP2l2I=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fe1d10b-4288-437e-a8ae-08df5d4c9bea
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:19:32.7781 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: apPwRMTBE1reItjOzhM3k+T0/PVPTERHE6u6ZxiszsBNO+U6nKEsBD6vU4y2HqfRS9tSKvoup1jUJCa6e7roASriCR+lI9OuxETDRDdAzls=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0776
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The StarFive JHB100 is a quad-core 64-bit RISC-V BMC SoC. This series
adds the start of its support:

- dt-bindings headers for the CRG clocks and resets, the I3C pads used
  as GPIOs and the power domains.
- The SoC skeleton: TARGET_STARFIVE_JHB100 and the cache and DRAM
  handling.

The reset, clock and pinctrl drivers follow as series of their own.
Nothing selects the target until the EVB1 board series, which adds the
device trees, boot helpers, board code and defconfig.

Joshua Yeong (2):
  dt-bindings: Add the initial StarFive JHB100 headers
  riscv: Add the StarFive JHB100 SoC and board skeleton

 MAINTAINERS                                   |   8 +
 arch/riscv/Kconfig                            |   9 +
 arch/riscv/cpu/jhb100/Kconfig                 |  38 +
 arch/riscv/cpu/jhb100/Makefile                |  12 +
 arch/riscv/cpu/jhb100/cache.c                 |  78 ++
 arch/riscv/cpu/jhb100/cpu.c                   |  23 +
 arch/riscv/cpu/jhb100/dram.c                  |  38 +
 arch/riscv/cpu/jhb100/spl.c                   |  14 +
 arch/riscv/include/asm/arch-jhb100/spl.h      |  12 +
 board/starfive/jhb100/Kconfig                 |  52 ++
 .../dt-bindings/clock/starfive,jhb100-crg.h   | 852 ++++++++++++++++++
 .../gpio/starfive,jhb100-i3c-gpio.h           |  17 +
 .../dt-bindings/power/starfive,jhb100-power.h |  23 +
 .../dt-bindings/reset/starfive,jhb100-crg.h   | 355 ++++++++
 14 files changed, 1531 insertions(+)
 create mode 100644 arch/riscv/cpu/jhb100/Kconfig
 create mode 100644 arch/riscv/cpu/jhb100/Makefile
 create mode 100644 arch/riscv/cpu/jhb100/cache.c
 create mode 100644 arch/riscv/cpu/jhb100/cpu.c
 create mode 100644 arch/riscv/cpu/jhb100/dram.c
 create mode 100644 arch/riscv/cpu/jhb100/spl.c
 create mode 100644 arch/riscv/include/asm/arch-jhb100/spl.h
 create mode 100644 board/starfive/jhb100/Kconfig
 create mode 100644 include/dt-bindings/clock/starfive,jhb100-crg.h
 create mode 100644 include/dt-bindings/gpio/starfive,jhb100-i3c-gpio.h
 create mode 100644 include/dt-bindings/power/starfive,jhb100-power.h
 create mode 100644 include/dt-bindings/reset/starfive,jhb100-crg.h

-- 
2.43.0

