Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7319606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 19:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=O0AjB/gi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 814F240C35;
	Sat, 19 Dec 2026 19:12:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FspUuFZVQVWw; Sat, 19 Dec 2026 19:12:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A6E8840C7D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797707568;
	b=Gdzc1eixfUNjsPKP64nzzbT7CDLWGASWDynq64f+YUEgjyvz5oGvX6DgZR4l0tWpdejd
	 SFFpVMdJVoJqnjJWwUMCCB2DFtv/E6OYaW7rHaOO7aXXFOy64qvQU5HwsDtDbP1+fXfYp
	 8Lv8G0hlVIEdSebziB0DdI0nH/1ZWo1yer3JjofPSU1YM4H99FJSgFbu64gD5ZZ2HaTyE
	 /aMYMaQlfFCUdNs58j1WO+TJK0tJ8KWUFontmbBC9eTmGqajOnewBTp8niiwv3uaQevQO
	 XTSXfXPJX7G0cEGjvBwsrm9IGlIvFjT/Skdv9yTxSJrclLHVMicrO0YLx3GS0YNYx7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797707568;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=QRfm/cNRwtQ6sd+4W+pll0iAEt34fdHaBO78EdLscqc=;
	b=liJUGjIJYGHbCEJwu31OVXqS+8kDDOdxOAcadzYEEsuchIPybnk2QuTFMHCEw/IsaRvT
	 lYWnRz6m5oXaT7ED9zNJTuN25LKOrVhPDnAQmkObB0a/8QDZ1T89QyUvlotAzJAzmaYj5
	 Pwtk0mxh8+u1Khz9eZD9Ou1u2DoiA94bJLFt18OLbfuyZs40cYGZv3Wi+MkrWtewk+cXC
	 G6HIVV/i2abkldXMqG0F5ZCLzb2ObKpV9tF2D0Q+LJ2N6ubZoIljIOISaroPXJxzbPdsD
	 bv2QnsunBPTzLkhtKsOMm6VR0M+sB+dNViOqEfRcxaP0hkCANZ1B1qZ76Sh6vVAR3VQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797707568;
	bh=QRfm/cNRwtQ6sd+4W+pll0iAEt34fdHaBO78EdLscqc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=O0AjB/giOfps1an7nouJtoh2CWKBAIMFSR/W/lG61jEMtxv1qbTs67J6vQwxkWqmv
	 OKWyfYt2w/rbMu5qhCMNjE9AI8EjhXeo18+AhMsZHL56OUAz5/k+DvQLXMOAXdlgUr
	 DiS6o0LZuzPJ9gIE0YggUaWLgu2iG93q9E1YHqce6F5E6t4r/Qk+46i3Qa2w5qRzgh
	 Ipx80/Auc4MBpmbjw5Cq+lzSjtNjky9hBwMGagxugWqMdxzF2ZUhItRE1eE/cH5vCR
	 fP7za4OLqdai4of9cCbbp62zIUhiefTATJiycYOCmB6mH0kpMHM5nAGUSsqkd6BA0g
	 AdlVpyP7LHU7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A6E8840C7D;
	Sat, 19 Dec 2026 19:12:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 13105349B
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EE15F40BCE
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MJ7OBQcP2ZXB for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 19:12:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8F1BE40BC6
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::708"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::708;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20708.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::708])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8F1BE40BC6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:32 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0520.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 19:12:25 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 19:12:25 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, leo.liang@sifive.com, tim609@andestech.com,
 me@ziyao.cc, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 10/11] configs: Add the StarFive JHB100 A/B defconfig
Date: Sun, 20 Dec 2026 03:11:57 +0800
Message-ID: <20261219191158.2358549-11-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219191158.2358549-1-joshua.yeong@starfivetech.com>
References: <20261219191158.2358549-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0019.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::22) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0520:EE_
X-MS-Office365-Filtering-Correlation-Id: baff3811-0186-44d2-29a9-08df5e0403fc
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|52116014|376014|1800799024|56012099006|261009223027099003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: vTnVbQ5LAWVdJhUAJ6rLijQ1VzmHF8pYcQu9b/zEfu7oy1VuOOOYSu9InlaM4hB7PkgKQ0PLRIHa/z/qzlLLAgR5GL9EDKyljcAeSFa/+OfdZtJxWIlQJe0HD8Ir5Y69Uj0VsCRk5rr6AG9IfvBAmwsJM4rtrSoaxQY+YXOJxzf14oTnYvl4C0QmW2Po+C7ab8ns5xyjG+HSopDGA0Xm5XlqJo8vqE7CE6wzrVAWwS2mjCUU1xLfRVzOiORaIiAks9OD8NKecElH0mmnkEnE0ea0ZQqnSlDtRQF1wiw4O8B3Tv/csyn6Y++t8f/phpU/+6buiYGR80J9SrrtcSHdqW4ox6HtyXRKAvYhI+iTTc3ChVnyZi2vXwukb1y7AziLoCtYsX2KUA82bGqlb6AOnWEz4PmJaDVUpn1TivA7U5vqY/ZSvVxWUH61QBS+XQMmfSjpxW+EISUOD73jgQBEfWUztzexEpkDUMsC1m6AZ0SJU4UjjUMvSi0gHQV+31BcCIMHMarl4XGRVKXimpwEOOvIMJb3uuX9rTvSMzjQjMTRisJ0imsIOipTnxDNavPc
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(56012099006)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yPoG8CDp5Bu7md7fHtCtS3MxJA1WzKjzSf5/VJBKfr8nyzhUS9k84Z0YhNlL?=
 =?us-ascii?Q?XVMHotsuY59L41FTo6Ncuj/zI18U16kTDfiLesGdB0E8h63H//s60QHd1tSQ?=
 =?us-ascii?Q?7C65fvIVNwoyZ2/n1udlHL+Vam+x9iE65LgmlYrai8qPoefl48ncqzWeIKYy?=
 =?us-ascii?Q?tSKvgeLTyD9gVtJ+DE4PL5ROlNKCrZrjUzeRmbMlNaASwoDhfN9fFKm0+vWI?=
 =?us-ascii?Q?h+Zr7nQajCGZxPEM6KSkPZZ3xP/ngfcTr+g6AAegI2xRvBWIaj9Vs2mpOHEb?=
 =?us-ascii?Q?M6cIPF3OofgdyxN/CNVT+T0V6q475pC2SsjOXokHQLz4JgJCqdN7nHd84Ahi?=
 =?us-ascii?Q?lBukx+w8SCIwteWM9nY7LvPSLCkjpo1Y9cj9vhoSWj94yCDc/Dv2LCV7bqSd?=
 =?us-ascii?Q?HWDrbneQzp71gf8op/xASdAusgzv02GrjwEPgWilrVzRZAQIQANYwMzJzvbB?=
 =?us-ascii?Q?AatB3rYjZSZUZV782QGjswXPrDlp/qKwUHkb37j1zzWxdaL74yoLu+IlPZWB?=
 =?us-ascii?Q?ZlQEilmniMFSUU230nD2GjbsB8k3NFnz9EdQdpfKmZhs8ww6hX6QK5la4AHd?=
 =?us-ascii?Q?W1oAM3/PQQriv0VgFTOelt58EGhMuEeTrC4oXMUcF2jhIKCb+ZvoBVSagmZT?=
 =?us-ascii?Q?Iw3ZZRtOggfCHWHjAxMkMQlKEjF0EMhdpexZol9JVEbAWhmOKsz3t1/0GqEA?=
 =?us-ascii?Q?t8b8ovS6lo3uuouvcT0WExHkDN+NjenQgvT+xp1PYkTYD0GYirUuaTUzJST4?=
 =?us-ascii?Q?ggE0BpQG4BvVfazMFt66m08spMSb2NHvXw+mLk+xKBK6Kk0DDmZI83JVx/MF?=
 =?us-ascii?Q?6fhZ7MTx0OOr2vwAwr/FOcawd5f8EpWZQ02C66fV+9Za/oZ+0jhWdwhVMjvA?=
 =?us-ascii?Q?u4T0J8HMSKPcZFOOzJTne3HAYfAEX/KxtIByjTn6dIzPm2omgPVy13717tOD?=
 =?us-ascii?Q?CHr1SS5HhmKPKO8PrwrD3h9tIUUtiFzwKwmJJzEMk5I6DYm3TKFtq+SMjeRt?=
 =?us-ascii?Q?T8kDLjlpmjiKYkLAIZ9k7QnqUdOaElFjEn4ref7QNup879yWD23KNdUan+DM?=
 =?us-ascii?Q?vxVIl5ROss1jV9NpSkiw+JrrA44/CUE/OQWOqDyW3yIdeS0n9OU/q6y9hGXd?=
 =?us-ascii?Q?lRxM4QjOQuDSewgxEUoMwJnimoX/QDuIOKj7+CxGkzICWhj90wM/0z+R9yob?=
 =?us-ascii?Q?MDcoAkb7bXQez7Yq34YOlQQYum5+flLpVRCKNO+mWowqK4jXAh11hfzrkHoP?=
 =?us-ascii?Q?B5k3iQUqw8T87vcgwzoUytH3H2KNZiGnMoM6Qa5s/HJgLobdKGIKzCNLvmh4?=
 =?us-ascii?Q?xk1Rb454yCvl78wDuyXL1pMSNehmPhbvxGUFDGkx3cpTJZO5qHRgWgV4BW4I?=
 =?us-ascii?Q?XtvFUDKSx71KmY7M7gAixMrQ0gRZxgtwu705d8uhGiATrX2H+uxUMML47xaL?=
 =?us-ascii?Q?EaxYFuTsa+yDF0QrNxO2qwYKDOQJoINCjFLWZlc4oonNTPtDueZqx/wRyjdT?=
 =?us-ascii?Q?WZcxRDcjlbc8u9HPL9T75Lcnvf6pAvxAuQUuSYryQJuTDjjIIJuW3U+4RnJS?=
 =?us-ascii?Q?BBDC8sKVfeJGeRbkAOq4I8emaa6GNvLO2+rleIInEIELvPiG7IbGE79nIlOZ?=
 =?us-ascii?Q?5wQtjWl/b9GDvvDbU+wNspMgO50qiUfhk6c+nvR1SRn8DOTy5L1yyau7I0L6?=
 =?us-ascii?Q?LXGK4OLYSrwqmLWpG7/oDuQCIbZ9kJgy5PYVM8m6n2FgEQuJtTAZIVMsPfU9?=
 =?us-ascii?Q?SY8lAzITKb+2PcZotVnsM7CuLDuwYtI=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: baff3811-0186-44d2-29a9-08df5e0403fc
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 19:12:25.0458 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o1f8iFy+opxxKpVb3Zhrip1s/tM8IV2oQ5YTmV9BeFSpCyYE88HLF8aXIfk1wqbu9Fow1Dhs520PBKeHumXUbjQCOSWDpm/gPC76DIpSksI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0520
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add starfive_jhb100_ab_defconfig for the JHB100 EVB1 Ethernet board.
It builds SPL and an S-mode U-Boot proper started through OpenSBI, and
SPL loads U-Boot proper over YMODEM.

The name refers to the A/B SFC partition layout, which comes with the
SFC boot flow.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 MAINTAINERS                          |  1 +
 configs/starfive_jhb100_ab_defconfig | 76 ++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 configs/starfive_jhb100_ab_defconfig

diff --git a/MAINTAINERS b/MAINTAINERS
index ad274be33b1..e5aadbb0471 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1601,6 +1601,7 @@ F:	arch/riscv/cpu/jhb100/
 F:	arch/riscv/dts/jhb100*
 F:	arch/riscv/include/asm/arch-jhb100/
 F:	board/starfive/jhb100/
+F:	configs/starfive_jhb100_*_defconfig
 F:	drivers/clk/starfive/clk-jhb100*
 F:	drivers/misc/starfive-jhb100-io-domain.c
 F:	drivers/pinctrl/starfive/pinctrl-starfive-jhb100*
diff --git a/configs/starfive_jhb100_ab_defconfig b/configs/starfive_jhb100_ab_defconfig
new file mode 100644
index 00000000000..0ef2a934b3a
--- /dev/null
+++ b/configs/starfive_jhb100_ab_defconfig
@@ -0,0 +1,76 @@
+CONFIG_RISCV=y
+CONFIG_SYS_MALLOC_F_LEN=0x20000
+CONFIG_SPL_GPIO=y
+CONFIG_NR_DRAM_BANKS=1
+CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x40200000
+CONFIG_DEFAULT_DEVICE_TREE="jhb100-evb1-eth"
+CONFIG_DM_RESET=y
+CONFIG_SPL_BSS_START_ADDR=0x40080000
+CONFIG_SPL_BSS_MAX_SIZE=0x00010000
+CONFIG_SYS_BOOTM_LEN=0x2000000
+CONFIG_SYS_LOAD_ADDR=0x64000000
+CONFIG_SPL=y
+CONFIG_SYS_CLK_FREQ=1000000000
+CONFIG_TARGET_STARFIVE_JHB100=y
+CONFIG_ARCH_RV64I=y
+CONFIG_RISCV_SMODE=y
+CONFIG_STACK_SIZE=0x50000
+CONFIG_FIT=y
+CONFIG_SPL_LOAD_FIT_ADDRESS=0x47bb0000
+CONFIG_SUPPORT_RAW_INITRD=y
+CONFIG_BOOTDELAY=5
+CONFIG_AUTOBOOT_KEYED=y
+CONFIG_AUTOBOOT_PROMPT="Hit SPACE to abort autoboot in %d seconds\n"
+CONFIG_AUTOBOOT_STOP_STR=" "
+CONFIG_USE_BOOTARGS=y
+CONFIG_BOOTARGS="rootwait earlycon=sbi root=/dev/ram0 rw"
+CONFIG_USE_BOOTCOMMAND=y
+CONFIG_BOOTCOMMAND="run kernel_autoboot"
+CONFIG_DISPLAY_CPUINFO=y
+CONFIG_DISPLAY_BOARDINFO=y
+CONFIG_DISPLAY_BOARDINFO_LATE=y
+# CONFIG_BOARD_INIT is not set
+CONFIG_BOARD_LATE_INIT=y
+CONFIG_SPL_MAX_SIZE=0x00060000
+# CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
+CONFIG_SPL_HAVE_INIT_STACK=y
+CONFIG_SPL_SYS_MALLOC=y
+CONFIG_SPL_HAS_CUSTOM_MALLOC_START=y
+CONFIG_SPL_CUSTOM_SYS_MALLOC_ADDR=0x46000000
+CONFIG_SPL_SYS_MALLOC_SIZE=0x00800000
+CONFIG_SPL_DM_RESET=y
+CONFIG_SPL_RAM_DEVICE=y
+CONFIG_SPL_YMODEM_SUPPORT=y
+CONFIG_HUSH_PARSER=y
+CONFIG_SYS_PROMPT="StarFive # "
+CONFIG_CRC32_VERIFY=y
+CONFIG_CMD_MEMTEST=y
+CONFIG_CMD_CLK=y
+CONFIG_CMD_LOADXY_TIMEOUT=0
+CONFIG_CMD_MISC=y
+CONFIG_CMD_PART=y
+CONFIG_CMD_TIMER=y
+CONFIG_OF_LIVE=y
+CONFIG_ENV_OVERWRITE=y
+CONFIG_SPL_DM_SEQ_ALIAS=y
+CONFIG_SYSCON=y
+CONFIG_SPL_CLK=y
+CONFIG_CLK_STARFIVE_JHB100_SYS=y
+CONFIG_CLK_STARFIVE_JHB100_PER0=y
+CONFIG_CLK_STARFIVE_JHB100_PER1=y
+CONFIG_CLK_STARFIVE_JHB100_PER2=y
+CONFIG_CLK_STARFIVE_JHB100_PER3=y
+CONFIG_CLK_STARFIVE_JHB100_USB=y
+CONFIG_CLK_STARFIVE_JHB100_CPU=y
+CONFIG_CLK_STARFIVE_JHB100_VOUT=y
+CONFIG_PINCTRL=y
+CONFIG_PINCONF=y
+CONFIG_SPL_PINCTRL=y
+CONFIG_SPL_PINCONF=y
+CONFIG_PINCTRL_STARFIVE=y
+CONFIG_PINCTRL_STARFIVE_JHB100=y
+CONFIG_SERIAL_RX_BUFFER=y
+CONFIG_SYS_NS16550=y
+CONFIG_NS16550_DW_DLF=y
+CONFIG_SYS_NS16550_MEM32=y
-- 
2.43.0

