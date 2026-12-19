Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA6A606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 19:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=f+jgMDgI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 322FB40BB9;
	Sat, 19 Dec 2026 19:12:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PZogtQo4QVJy; Sat, 19 Dec 2026 19:12:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 989BC40C61
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797707557;
	b=TiT+9J5BOvAHLOLZRfpon7R5YG87EDicTeH1keXpF1k5itUPRIE0ScHEPV46l0ItqEcG
	 rkY1gcpfOKPvDiibCvGnlV8YhKC66qKSJUWkJc8eAtvasq66Ov5vdZXRGJ0XxLBTndser
	 Jxnlqx1gy1DrNSJLVTLcqUH4VrfQKxBagHe0ZmfjOOdysKlORutxSFvKguzr+cTfyhWlY
	 +pulcbOU7MdYjm9DOT1eXeWjAzr5RHRi4IGtJj4PCudA0BTT5tL2vYWcZ1YiK/DmrHwpQ
	 SU/oBysinn7XR+X79F+Ujgb4F0y1oe7KoYn/3dzcRRUdA61WLa43NpKabJzgLNkFgqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797707557;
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
	bh=jQVXkc3HWGWvs8SF4Pj4HIAL8WHOli9qZQ1BszEAPwY=;
	b=YNO//Y3mttoQplb6VB2WubgYuDn+evvOQzQpwmf0hiMTxxpda2euLAyWBH0G+xnoAlSU
	 Vu9GnouD5k+bzVAzwawq0r4NiBmuS9jYdU6EryiuyT9wM/kgpv6k5W9m/b/r2U7BlX7kU
	 lMkc67DuVzdc5P5YcbjlrpXgav2W6ddQAF31pZqGxdxMg2HrVwsJQBgiqIzERVwXomWUQ
	 ja0nEgwHPeD89wq621kWkcWX5iprT3iX9tmRyIYPZ4QKd6/hSszXx/BdbyeD8S8zk5RhA
	 2o5z+yK2FsN/9fd2TPUQrSq5jdRLQJmBY6M8jF5ImEffFPOhvPwnfA4LnBMFGUYKaoQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797707557;
	bh=jQVXkc3HWGWvs8SF4Pj4HIAL8WHOli9qZQ1BszEAPwY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f+jgMDgI7ptZg/AnzLbY7LfdgyzcuVGnp7XUC8U3By09hDq7495KZbOKBVPfohpiU
	 o4O4G021o8yqZcHDvZJoH/f4z6HIbftJH8GvjA9hvZUYr9d2sFGR7oBZY1CvmjIqo/
	 kTeRdBokNYNITyIfQPpjTHXGvkPGuRTmas4fxWdzyprPnrAT/WmlEnx2cnQzzoc9RR
	 9yW7r5HY900M/2ESAjq7e3MQOAqTqVUCEHkyKGvD3nzZFsD/TaFbmnzra/y49EpBVo
	 Dcz8V1V8sm9B1c0l70NLuma2MZ/3P4gimLFY6NRfhCl2oP4DyG5WlwiXSJjCPhkWmO
	 5U2zAgLkdGAwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 989BC40C61;
	Sat, 19 Dec 2026 19:12:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6118F1A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6029440BB9
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id USiCISvGEJwb for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 19:12:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 45FD440BDC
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
 by smtp4.osuosl.org (Postfix) with ESMTPS id 45FD440BDC
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:29 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0520.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 19:12:18 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 19:12:18 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, leo.liang@sifive.com, tim609@andestech.com,
 me@ziyao.cc, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 04/11] riscv: jhb100: Add the power control unit (PCU) driver
Date: Sun, 20 Dec 2026 03:11:51 +0800
Message-ID: <20261219191158.2358549-5-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: faf4cf83-1ecb-4434-b17a-08df5e03ffdd
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|52116014|376014|1800799024|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: m3eUTPNEa04jDD5CkeJ1jvClKxiswwXs3PumHakWdigUmNoJEyZinhtWm7VUZ7nhOeDwfbgffkScyQgH8Qtgv4F54d7/JBNxHFTcJd0vf1bHeBV2Pgx9AJepKgWpE+khxKZcKlO/GI9Zg172VXPZZhUiPZkh5iuZmGf6t1ZqxOYqr433znqJkClf2jPNg72wtaEaiWiXPY2lSaQGA4lSGR8H5oarBKz4yXsjISK98w9XQ3BzEjSnm/FjuZJOGn6E391dhvcYezx3qjcS9kFjkpWLYaGy7A4rqN+AQnVIZOOVg9o677zjPW7tnJoefiVuFt/s+EP2X8Emf943yXUrD/wkKbsWgXDXga5qE8pHsxPoh3zyIRYaPvJf9tRONIZW6urIl3LcalymANYHbFP7BL1J71KIC8BITK5t6f2yNEFRxJkpGUraQL9W6o3DFPnOj40E0HVuJGJn8RtREfs6GJAQtjL3ErtU7Su1GfZokjVhXhSVhZVLlJM7A4KGgWOtCtqm+2BotWCsLJorWTBATkgVb2/cOrE3ofhrkE0ZB72pnTMo2sTlxyGJ+Y1RmPC1
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pPzFXO47aT7bvMrT9hEyScg7jnrKeAOG2gJZrRq3gDRjDtNAejl1wkzharE6?=
 =?us-ascii?Q?Gbm1cnelwp1d++Dk7fOosRsxOvQX+T/GFjKRUhSLDHDx/CNyOri7/eBaWatG?=
 =?us-ascii?Q?lpQZxHyc+9y4sde9ySCtxGOxhsKjTsTHI34Y8w6TPPf564MpLBQMGC/NmcmN?=
 =?us-ascii?Q?WGCNXt62zDWezNtHoHramPCrWHBbTc9WkGOn78RNL9+e1eD/pcuWkX3Vb42B?=
 =?us-ascii?Q?ZGLgwQULAvWmNt1B0UyhAvcWw2mYd4R4/pHQuT+65LUHz3kxDVCTPQHU6cTT?=
 =?us-ascii?Q?Pdx9ClQtx06BgUEc7bbY7yeYH91AnrKzhcrntK0ONkbghC8f9Y5fwGtoiubX?=
 =?us-ascii?Q?20+58o3WodS2rehei8C/Pg/c87ZgL3e8r5RVwxt2uYgrIt8wvYjJAcv8bLpz?=
 =?us-ascii?Q?6ptN7k0ltza5wHOLFIVbNT2Ds+HeT+giEAi7g7tJ4tLMXxQZ/hN0vUgozeJN?=
 =?us-ascii?Q?kSkol+0QDyAggJTz+TuPrsh/VRR5yqZb/ETb7kS3FYVUm9KtI0D+ajhEV1+E?=
 =?us-ascii?Q?2/YeIz+PKT7czqKVhc4PUKT20G/zvGBZ9PiE7dsWBme195YDllLykX0Nxuq8?=
 =?us-ascii?Q?1aiqoc5krgBGmKO+Okt2mmcH9nuxZpDdonizxUnJpCMn5VuY3XEsJciPiBrN?=
 =?us-ascii?Q?2x00ZeL5b/e6PYQYd/JICtQNFt/xW+xt4Lj3+JfTEfoctbGy4TdZjEEqpsYo?=
 =?us-ascii?Q?VcZgMQUARi/+Q6mMp+eQFuV9K7hVzJg+e6U6yZidw6aAydSS2ReNak2gaQ5D?=
 =?us-ascii?Q?Hzz7dcThB4EphBLwwJlI5WunOrZZGT5EVsTYWI6Rryg5TTsvh4J9NpKOiat0?=
 =?us-ascii?Q?L4aqrobtLYiaRsoFY0+/DXpqun3NXnAmew6kRE4e9/bOE5q3rguH3WA4deZ/?=
 =?us-ascii?Q?aj2G1tXtWZsnfAu5cwCWXhFhTVSvvLspzsrkBxW9pwiDRslOdlzKs7JLpmrj?=
 =?us-ascii?Q?RrmJVDFdQxghqb5PBLtuWUF8SQFmmlCA8qyINCm1oS7OR9w3f6ina7bfxT93?=
 =?us-ascii?Q?y90J+jGhUSfI68HBWM/K4t2WXNe6/MkF11ylPRjlqem5msTzzZFVxUTbN8uT?=
 =?us-ascii?Q?8iMfpXTMBPKcRxJs169QdEXpiqPCjR2Hsr28fIzwV/Zoa5yj5jzoM82Auyit?=
 =?us-ascii?Q?cfYmHL8BEOrJZ9vPf9aVuYNlrlQBFbcvVoa3W4ciHJDjWcJ0nMClubl9QqC2?=
 =?us-ascii?Q?r+UiGwAWuqiQ+KsWgyFff2gktu5Y1KeqbI4MzF2/O6psURcfkO8QL7/jA2jT?=
 =?us-ascii?Q?Y/DmfR0bjb+q1IuElFhfvU9A15krdQXgI88iSU2598YuBzOpUDdnyTJrQg6h?=
 =?us-ascii?Q?Nk/QjJndymX9sZouFiCKKew+JkqfsX+1K6Spn52e9dM3rSCdRqDGy6ID0ZLo?=
 =?us-ascii?Q?mNjfnlykFl+FtrSuNivfjONKPcSBOXuOGYQeJ1X2fHq2ABoP3RGGkhNvnan0?=
 =?us-ascii?Q?3llmLLv3kEEcEY4VOD6K65i8e25It/FYMX4Ch7ypDC+qbEWZaPK1VlYwINsU?=
 =?us-ascii?Q?AxzqjCLyYnumut5EKzv6R54GOlmliaZN3KsnwRh2tRkRuqy6S8qzpsc1LxMM?=
 =?us-ascii?Q?wo3wa/QIJhMONAaW7bUHtVCqZ+nEKySBUcZQ27z6xYCpQppCuDpH0BmtbaeR?=
 =?us-ascii?Q?XFqUvOJXDuvuMx4gaIECBrSvhif5F8SaJZcBPl5x1neX9TbL+2ipuFzEadK/?=
 =?us-ascii?Q?6AMmpuboh8k7Fxu65++RovdNkrTH6ngiMd9qvAp9qwyVymKGbZS3ZbrNYF6E?=
 =?us-ascii?Q?R0obRqa9t1ObJkt4zgC8yAxxRaAUgZ0=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: faf4cf83-1ecb-4434-b17a-08df5e03ffdd
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 19:12:18.2165 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sPmBi4rqr1Nvs0wccpwov+zNYli/BSq5brJUZD1uYohTB4Vh4LNuSZcFVxQB+OdjUbnlF1Iq2KfT9Wft2OagBLm02hgDyIXrGD/HU+lTNUY=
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add starfive_pcu_set_pwr_mode(), which switches a JHB100 power domain
on or off through its power control unit and waits for the transition.
The board SPL uses it to power up host subsystem 0.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 arch/riscv/cpu/jhb100/Makefile                |   1 +
 arch/riscv/cpu/jhb100/starfive_pcu.c          | 100 ++++++++++++++++++
 .../include/asm/arch-jhb100/starfive_pcu.h    |  27 +++++
 3 files changed, 128 insertions(+)
 create mode 100644 arch/riscv/cpu/jhb100/starfive_pcu.c
 create mode 100644 arch/riscv/include/asm/arch-jhb100/starfive_pcu.h

diff --git a/arch/riscv/cpu/jhb100/Makefile b/arch/riscv/cpu/jhb100/Makefile
index 803370e6521..c9a7d1bbfce 100644
--- a/arch/riscv/cpu/jhb100/Makefile
+++ b/arch/riscv/cpu/jhb100/Makefile
@@ -8,5 +8,6 @@ obj-y += cache.o
 obj-y += cpu.o
 obj-y += dram.o
 ifdef CONFIG_SPL_BUILD
+obj-y += starfive_pcu.o
 obj-y += spl.o
 endif
diff --git a/arch/riscv/cpu/jhb100/starfive_pcu.c b/arch/riscv/cpu/jhb100/starfive_pcu.c
new file mode 100644
index 00000000000..75bb1f3f94b
--- /dev/null
+++ b/arch/riscv/cpu/jhb100/starfive_pcu.c
@@ -0,0 +1,100 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <stdio.h>
+#include <asm/io.h>
+#include <asm/arch/starfive_pcu.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/delay.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
+#include <linux/types.h>
+
+#define PCU_PWR_POLICY_CAP		0x00
+#define PCU_STA_ON_CAP			BIT(3)
+
+#define PCU_STATUS			0x04
+#define PCU_PWR_TRANS_IN_PROG		BIT(0)
+#define PCU_PWR_REQUEST_STATUS		GENMASK(3, 2)
+#define PCU_PWR_REQUEST_ACCEPTED	1
+#define PCU_CURR_PWR_MODE		GENMASK(11, 8)
+
+#define PCU_PWR_POLICY_CTRL		0x08
+#define PCU_PWR_POLICY_MODE		GENMASK(3, 0)
+#define PCU_PWR_DYN_EN			BIT(4)
+
+#define PCU_INTR_STATUS			0x24
+#define PCU_PWR_TRANS_COMP_IRQ		BIT(4)
+
+struct pcu_info {
+	const char *name;
+	void __iomem *base;
+};
+
+static const struct pcu_info pcus[] = {
+	[PCU_HOSTSS_I0]	= { "HOSTSS_i0", (void __iomem *)U8_PCU_BASE_ADDR },
+};
+
+int starfive_pcu_set_pwr_mode(enum pcu_domain pd, enum pcu_pwr_policy_mode pwr_policy_mode)
+{
+	const struct pcu_info *pcu;
+	int retry = 10;
+	u32 status;
+
+	if (pd >= ARRAY_SIZE(pcus))
+		return -EINVAL;
+
+	pcu = &pcus[pd];
+
+	printf("Configuring Power Domain [%s]\n", pcu->name);
+
+	if (!(readl(pcu->base + PCU_PWR_POLICY_CAP) & PCU_STA_ON_CAP)) {
+		printf("[FAILURE] No Static ON capability ....\n");
+		return -ENODEV;
+	}
+
+	status = readl(pcu->base + PCU_STATUS);
+	if (FIELD_GET(PCU_CURR_PWR_MODE, status) == pwr_policy_mode) {
+		printf("[WARNING] No need to transfer...\n");
+	} else if (pwr_policy_mode == PM_ON) {
+		printf("Software Initiate Static ON...\n");
+		clrbits_le32(pcu->base + PCU_PWR_POLICY_CTRL, PCU_PWR_DYN_EN);
+		clrsetbits_le32(pcu->base + PCU_PWR_POLICY_CTRL, PCU_PWR_POLICY_MODE,
+				FIELD_PREP(PCU_PWR_POLICY_MODE, PM_ON));
+	} else if (pwr_policy_mode == PM_OFF) {
+		printf("Software Initiate Static OFF...\n");
+		setbits_le32(pcu->base + PCU_PWR_POLICY_CTRL, PCU_PWR_DYN_EN);
+		clrsetbits_le32(pcu->base + PCU_PWR_POLICY_CTRL, PCU_PWR_POLICY_MODE,
+				FIELD_PREP(PCU_PWR_POLICY_MODE, PM_OFF));
+	}
+
+	do {
+		if ((readl(pcu->base + PCU_INTR_STATUS) & PCU_PWR_TRANS_COMP_IRQ) &&
+		    !(readl(pcu->base + PCU_STATUS) & PCU_PWR_TRANS_IN_PROG)) {
+			printf("Power mode Transition is completed...\n");
+			break;
+		}
+		udelay(1000);
+		--retry;
+	} while (retry);
+
+	if (!retry) {
+		printf("[FAILURE] Power Mode Transition timeout....\n");
+		return -ETIMEDOUT;
+	}
+
+	status = readl(pcu->base + PCU_STATUS);
+	if (FIELD_GET(PCU_PWR_REQUEST_STATUS, status) != PCU_PWR_REQUEST_ACCEPTED) {
+		printf("[FAILURE] Power Request Status rejected...\n");
+		return -EIO;
+	}
+
+	printf("[SUCCESS] Power Request Status accepted...\n");
+
+	return 0;
+}
diff --git a/arch/riscv/include/asm/arch-jhb100/starfive_pcu.h b/arch/riscv/include/asm/arch-jhb100/starfive_pcu.h
new file mode 100644
index 00000000000..eddd5d057b5
--- /dev/null
+++ b/arch/riscv/include/asm/arch-jhb100/starfive_pcu.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+#ifndef _STARFIVE_PCU_H
+#define _STARFIVE_PCU_H
+
+#define U8_PCU_BASE_ADDR	0x00140A2000
+
+enum pcu_domain {
+	PCU_HOSTSS_I0
+};
+
+enum pcu_pwr_policy_mode {
+	PM_OFF		= 0,
+	PM_RET		= 1,
+	PM_MEMSLP	= 2,
+	PM_ON		= 3,
+	PM_WARMRST	= 4,
+	PM_INVALID	= 5
+};
+
+int starfive_pcu_set_pwr_mode(enum pcu_domain pd, enum pcu_pwr_policy_mode pwr_mode);
+
+#endif /* _STARFIVE_PCU_H */
-- 
2.43.0

