Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91388606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 19:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Kf907bLt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8AB0E40CAE;
	Sat, 19 Dec 2026 19:12:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id viVLqT37bxxk; Sat, 19 Dec 2026 19:12:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7098B40C9C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797707561;
	b=dUwtBBAQUgf+uQ76WOQF6tvZ53QInAIBEiN4VM32q1QQ+SN6K8YsWEgK3thbra9DCAXH
	 0zW7JCDLqoQTeWTieFSGAZNUA/cnqcVtGYJ2mvBEMg2ItbkChrnpcL7f4dS4TDT7WkrT6
	 jtj1rdSe9kzjQ1cCU+qF16812py50GPCUC/1Jm4PcgsT2V/ucYls0HvA0uNejIvf7sRm4
	 QXQcungad5A2r2srT5BMKCGExJrl8y2Hf7qX67QGJAX5B/BUC519voQNUpd3JkEgGkkcH
	 oTkHleOymCAZLNw4KHLmMX8/+iNtWuXVMUu31EGl/XdJntYhiDq2dP/E/1XTfI8BSgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797707561;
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
	bh=B2Z0sIzFYLfLGKFhqsNAN/yBE+NfEgmMBtnTo2CE3lo=;
	b=SvyM5bm5/2DkI4a8d+drzOz1ATDpkUTaltE94QlvhYCqY7xmZxr8s/xPBR/wRNkZ9PFi
	 HGKYlEpvfRGAfLij+Pb+UVKxB0Y3FSPMnXh0nWlEj26wC8vRWWOC88Yg7Pzh/7h9Q8B9q
	 7PCJs//TAPEGskQ3JVvUO1SOpM76VcDy24ga7GsfxIJGxq8znQE/hxlxGocK4WvRGdezc
	 A4yCu5HqRg2eettnN/V1uu5vLfygq/HtQjQ3O9i8KEJsMYGLYnU3YUvBQQG+Thk7MZMz1
	 obfdDS5DoiMIlfJl6TZxE29dAIaQoO/UKrG69PuoJjlV1dGG34R6EsTPBxm+f8u+3mw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797707561;
	bh=B2Z0sIzFYLfLGKFhqsNAN/yBE+NfEgmMBtnTo2CE3lo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Kf907bLt0wcI2lr79ei1tphzno2eStS2nUxRqrBElwY/gtdkv1+iP0ryzrqvuk7tg
	 FeS/FS230Fo+9k+2mvT3jvech3A5ICv2s6Al9pR9NLr1bn6i/FExe7ZZoND4Fnojqz
	 8P3/XjhVCChbMdGk34a4u6MVIfv2i3DoOaEgLq78OgWO2dwYLmxrVvYW5drs3t8aBV
	 K/7VqfOgLdOvD92/zx6PUQWo7nzWcnO6oywZGugN+mMqb0kmZjclgKlo5TVnsK2qGW
	 2U1i8iSZUZrm6VKrBP7M6IXl1d1nf++wXTZftVYgKTxAy9W9p60F5igcrl4B4NhS3V
	 3bGlVaTEHD7+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7098B40C9C;
	Sat, 19 Dec 2026 19:12:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D4D2D3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F0AB140C12
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vfvophI9MyqQ for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 19:12:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1349940BDC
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
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1349940BDC
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:31 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0520.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 19:12:20 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 19:12:20 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, leo.liang@sifive.com, tim609@andestech.com,
 me@ziyao.cc, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 06/11] riscv: jhb100: Add the boot source definitions
Date: Sun, 20 Dec 2026 03:11:53 +0800
Message-ID: <20261219191158.2358549-7-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: d2858e9a-4c31-41de-a020-08df5e04013c
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|52116014|376014|1800799024|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 2eWQW6qqB+wK5+cCfZYkbm7Y51MqbFrs1m08MYJk/NESttQm4tpyq0PGFSqSA0vWPPmeCl0l2vmsqARi+D0Fd3c4z5O6gRwTO+1QwPaRMIUcSuiMLeth5+vaiu0RT671sXeiIf4Ug5r4oxzRR/kP5QZ5DlP/oiQpt3ItNT0NQM2lApmRfPIBLgYs5rw66l0tJssjL2ekMJEqI4c0MIYcEw+OEQW2JMYpHQOlIQ4wpl4WDNGBUHKcbFiV5UaU8Ck88Z7WgcmltAXqPRWhtd6JZtco7AxuFWe3UtYkHymHGJ4jRQ+w5nxLIH8bcoE2v9zbBhg01EEHQq4jayx9xgz+QXyQNUpDVztA4i1sWmI3MDaU2Sh+iGgOSqhDWaNgJMxtMgFY3OPVHY7ZbeehrncT08wcoQMpKNVMHgX+k4lCNGgJKrm06QeGN9ZUHSYz7JeG627NY+SJKJsUl5Tn7nkxJCpv797A+rD06T+c7t2s8GEUcc93kUdDT9ms/dkPuBW7gQEzlpibNv6I/xzAx3j6qtpD4rf3BtQlk6Yo79BtXNgLvYKw8qOQ/sx3xhvcvFZb
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mtOCPK/6/vyAnVnSroMa6dIlN/hMKNEeqE1QgFdLZnGBoRzzrL75QKHCbr8T?=
 =?us-ascii?Q?chpgzyP+B457f+e9CPIxKfkMmYTWJ91+JOYTRPtZ0blxhuqm2j9bNtLpLx5X?=
 =?us-ascii?Q?fgWIsN5ALd/J7r0vaWC7C1/aJLxeKxSqHwfbT+Qi32kkxjHN+ZSoOJUsW1PC?=
 =?us-ascii?Q?o7g48lsIJEAOdrOXcrB+htVcBqgLCsLsltvkW/Q/WfJ71gzxR4DeQ7nA+Ipp?=
 =?us-ascii?Q?7HLMsm/JbKkjN2oovaGhU/cZvudiv4DbcB+2eXs2z12GyJJTV7wXgWpjDexi?=
 =?us-ascii?Q?OoOQlHDhSxkRKgSgNRTX+cDey/XQ0BgBxl+lGyQAlNXoicvVSS/RjE6uHs5y?=
 =?us-ascii?Q?xpi8KU1PZAEbAu52+7XOpwv0WnFY/R1uejR7zEVopxz5GLvxeDyMKiCLeclx?=
 =?us-ascii?Q?edDN6uKfnzWcGorFccDftYu9Qbs5ojPyv+WC/vpHhs9nTqZUkksYAT0KBPVs?=
 =?us-ascii?Q?3wCA0wwUbfqOWeIg8s3wMLhYCIk2tdMAvxHy/Hw4v2pC6Vef1920wIjuu93J?=
 =?us-ascii?Q?GASf96KiWakisZKctjEi9PrfNjabDlnCMg9xutWjAJSFH9mR+MpOEmKFZIa7?=
 =?us-ascii?Q?OPJl9++9aiqcuI3s6Y6R8PSqu93Ay7ghma0AH8UCBhRf/UaZuypDNZ/cd7gb?=
 =?us-ascii?Q?mQAH5iN90Gf1mpFSWx+Is+nqV+rLRQS9lZMCu8wq1c4M8bRzD9qD+GfGRdK/?=
 =?us-ascii?Q?PiUUd0fhWVdLldtgnVOwU6Na3F1/gxTCEW89X3F3s/uanHTDogz6lbu80e6f?=
 =?us-ascii?Q?ht4TfzQp1t0/lLE1eETwAFnzAAR/Os/qU9UPezJBWRGTO+9Kmk3TwzTipq0E?=
 =?us-ascii?Q?pgaa13aMXyjyk7/GXimHDHDHtfnWGyAhqdLxC+52HZKVcFmrZZfGaekBSaFS?=
 =?us-ascii?Q?buLyAtlV5QF9zgCfEzvFPPmgJqGN1cHd0J9Y9l/k/LeAAhdO6bvcOXqlKJuP?=
 =?us-ascii?Q?OCKsebR9mhQ8pa6W0Y9WpFV/z/h6/7X5MJ2bHK4mmE4Y+hgyHEDBkBbBdRLZ?=
 =?us-ascii?Q?s2slqBkluvCvjCZuWRXGx2TxrflnFCbWGAg72uHeqVMtLCnWFF88uAfjk6CH?=
 =?us-ascii?Q?gsrJ1sSAH7rbX999FE85WePXRq3XjaKI6XAa9VvJDadaZ4UhAU2C6rnR7ucs?=
 =?us-ascii?Q?zOYTBCfDxeEe/74cRvwrIAJZh8FPa/9kbTWGuwlg6e0VpxY7kVOdIYzIXjGa?=
 =?us-ascii?Q?Fo3TNnROx2aZq1LWdHRJP1tBvppo+2NjBfLP1yqrCv5FcCyZ719A2JVco7ua?=
 =?us-ascii?Q?xV1qn8YY684kKrLq1NY3jMCOjGhvAeN8/ggKgeCsc6qGUqJ9fxK74oJSrfc+?=
 =?us-ascii?Q?LZ4b1kYPcFszd9xx1CKvOzAV1Ol5o8PQhMMbQ4D8bMQAYbILBjrxwu9K50mE?=
 =?us-ascii?Q?sBGfiRDnMac/NYmflfIyEkmLAiMEQQFSLloZwiqGJZDHxstQXIkV9aK5eHqB?=
 =?us-ascii?Q?PX6gpF4cMV3kgknIYYTEYyQhRWE3YxWQARS7OeyuJWuQlpIXopVxlreFpTOz?=
 =?us-ascii?Q?wPHZWS5vQ0aIV1FezM/chl0a0+kIR/Yn5nLpSfRLUEb1cuRyKshwW4RMekIh?=
 =?us-ascii?Q?fZSEp7onYuEyn1NMR0OpYPKEDK43bYl6VwQvMpXnYT8U4qXG5QRzj1BksTRN?=
 =?us-ascii?Q?+OZjly1L/NUGhOCxjNmCgzpwzg1d1U140SkEnnO5XfywY6xWjSromVuj+7p9?=
 =?us-ascii?Q?oi++rCWIvbrlirRpWRv72o4nhOGQLjivmSfAhra/ci/OU+fzx+2SyFJ+8gOS?=
 =?us-ascii?Q?f9w+TsS7ESq4zJdqlKM1GRP1y0KdoRQ=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d2858e9a-4c31-41de-a020-08df5e04013c
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 19:12:20.5026 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N+qaQGSLO40sff/keQf0ZDbJjLr/5pu1pP15sfwYYjLWubQ54KOXspaF0+jTwJLRCM2nl+AatWaJKp6i5UyMn4B/Q+QZt8fh9kneU3vp6yY=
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the JHB100 boot strap register and its boot source values, from
which the board reads the boot source that the boot ROM used.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 arch/riscv/include/asm/arch-jhb100/boot_src.h | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 arch/riscv/include/asm/arch-jhb100/boot_src.h

diff --git a/arch/riscv/include/asm/arch-jhb100/boot_src.h b/arch/riscv/include/asm/arch-jhb100/boot_src.h
new file mode 100644
index 00000000000..0dc067cf9b9
--- /dev/null
+++ b/arch/riscv/include/asm/arch-jhb100/boot_src.h
@@ -0,0 +1,31 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+#ifndef _BOOT_SRC_STARFIVE_H
+#define _BOOT_SRC_STARFIVE_H
+
+#include <asm/io.h>
+#include <linux/bitops.h>
+
+#define BOOT_STRAP_ADDR				0x001301A050
+
+#define BOOT_SRC_UART		0x0
+#define BOOT_SRC_EMMC		0x1
+#define BOOT_SRC_SFC		0x3
+#define BOOT_SRC_AUTO_DETECT	0x5
+/* Debugging */
+#define HARD_SELECT_BOOT_SRC_RAM	0x6
+#define BOOT_SRC_MASK			GENMASK(1, 0)
+
+#define BOOT_SRC_SHIFT			0x6
+
+/* Get boot source reg value */
+#define GET_BOOT_STRAP		readl((const void *)BOOT_STRAP_ADDR)
+#define GET_BOOT_SRC		((GET_BOOT_STRAP >> BOOT_SRC_SHIFT) & BOOT_SRC_MASK)
+
+u32 jhb100_get_boot_device(void);
+
+#endif /* _BOOT_SRC_STARFIVE_H */
-- 
2.43.0

