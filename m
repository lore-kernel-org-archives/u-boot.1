Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51004606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 19:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=udW/E58c
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1E4176066E;
	Sat, 19 Dec 2026 19:12:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a-bO6trJL3Xe; Sat, 19 Dec 2026 19:12:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 44A6560658
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797707559;
	b=DkvCGZa5pge7dk9CpQpON19IvcT4JhpjvGl27MG4QdhCjQDdf4KF81mO7w9P5/ByaqAn
	 7MN2yZ7qMfypvXIo7wL/jtaZOuixh8UsxmIL32siUWEA1R7Io7WBODc0qN5ZdagyduOUv
	 gSnex1/CpuZZdGOolM+YUXSEWPxtNfzwd7E6ryEW4D0ywD+cHXVP6O5UaU3nSr4AKIfoU
	 tTqWEQ6lsiJbVB2UW0lp/h2FdiNfFMAdEzGv/aXJLs4AbMjiv4V9UY0tFHB2rmZW453t0
	 vifVCrCSJFcdEPIrICLimADgMhh145fpB9i0WK7rWnrCuqwkivw+n3AabVC63pF8tMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797707559;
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
	bh=BEvt63TT7KeuUthLCCUCSAav+Zpi0nuUVpMYWlvY1wo=;
	b=bTe7m9F+6jAPZR5e7KrlyaFy3ZD4AJ1ZsFnRqHTzkYcVw6Z3bjE10zho+qsw3De1zoAO
	 7BYDyRbIkzqw+VXdzJE+1CZiuWblbZw0d+m/hdfRYfXGy79v1GnJ+9crUfa4edA/vFG+X
	 luPTi4tVJB3xnbvIJVtNm6JCGloqnQIzq1dQYljdqHPa0SaRAZgdmANfQ9vGhHwrd0QCg
	 hkIaeWBjzu5A3Qqo0QuUAjsnqJXMeLzCGA4BNEBnwrMSn0pOo/0kRcScicDSwcsEiiU/y
	 g2pYKRg+/QC8f3QjafsCnsYtqLvUDaib4hHh0FrlNnsu9/50Yrune1CLUNNtyTN8VTA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797707559;
	bh=BEvt63TT7KeuUthLCCUCSAav+Zpi0nuUVpMYWlvY1wo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=udW/E58cQ7ZjoD/t8yW0fYY6ShKWlFkpmWCMEXd05/63/PV3f3JkVwNPyxKW0Q4du
	 HEQYY0Ts0RUFMIfZoE33BiUrrVMR5nyGJHL3osQSB7w7WNr7bqr/cm++42a0GuOG/3
	 uY8r0Glj1Y5fWmgHN7JtptrDd9GxU4/YhRSdncVWiabTQVWqPPSlIvXn7gu56O3q8F
	 KLY9QUA0uN+14K1nXkkYc7G6Ro2zBzu1z6yMVcPuAGr4gYbREZDVrV5IAgL0aqJrjh
	 E3SkAnLNofTx8h4XhkLyv7eCF1f8BQgoiSqo6Tc6UHLQcBfKr6utxfyIW76ldR7uhX
	 ixPTHnRj57jcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 44A6560658;
	Sat, 19 Dec 2026 19:12:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A67636C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5DF5C40BFA
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SBuksoFYU7yu for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 19:12:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2C9E840BB1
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
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2C9E840BB1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:30 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0520.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 19:12:19 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 19:12:19 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, leo.liang@sifive.com, tim609@andestech.com,
 me@ziyao.cc, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 05/11] riscv: jhb100: Add the reset event decoder
Date: Sun, 20 Dec 2026 03:11:52 +0800
Message-ID: <20261219191158.2358549-6-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: d12eaf2d-886a-4efd-278d-08df5e040090
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|52116014|376014|1800799024|56012099006|261009223027099003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261022075727099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 8gxe0Ff7aPpuyMWAX/7mdclwu22haxfpnnQ4YZS3LzsN+RUKFPgneyVkb1OBDVzjDQJiK6G8/eViIWzzPVWlE7HVR4T9nUZtPeigx46QdFrR1pjibkFsLgnboaCCm2YckqmvLXdSaQT3FXAvK4FnDoo6de6rSkbBqhFTudrQX2VvIbMWsQzvS4vlJmligKSf1DjosBEKi1WAVRk09+L4mPDx2jwm/2xhQr0euYI4CtFf2eUTWjpGL6xpJ+ftlla3t0Wrtj1WotWAGIZWKftMFS3YkvWLIPkz4dlp0hEmgTzbtA2Gya8mfLWkG1aQSMrHNHryFxVPqLCW5n0ddJ4IOsZ275MrrlCdTgXjl0nJVzqqwk4DvOz9eUluED/kVoeiSWWw/ngU2HPRH20igLSfg7Lg8gVQHd3WpIhTFq4HgoUSTAKr/z9gCWwoLyO75Nj9p4KM0ABgty3lFTfI+XKkLKHfBmzI/0H2LjWnrlvlcRKLxBq1Z/yz9IACdUQBNprJDYf1fp7V8//CR4qp4VueuuBO4Iur1Kqr56REU5KLJsuj4WbnvD2Nng2Sv4BSRje6
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(56012099006)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261022075727099003)(261021121427099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wBuODrrEyrgZM6/1EIk5xNIErCR3EntiIy8n9xy2dkkvWql6+raOroxtHmht?=
 =?us-ascii?Q?CjaEnu7WZtENevLfeZU5gAR7kFSi8b5L2A5x6DjyQlKiQK+l/Cgd9rdrq8lW?=
 =?us-ascii?Q?bUSV0iUfINWKP9rp1uF0s5MY6TLQY2dqAjlZD9GHovN7oTdQ1zvBm/1ihRIV?=
 =?us-ascii?Q?SuFyqlJXKyjUNCzBhBysd3YyUoQHEMF1d8TKdLoREF6tMZhP1X0Xk3XGO6vm?=
 =?us-ascii?Q?4Su9Zp68ew5cSwdn6BFZRMESmRF+2MxhF2BlN0XXK6iXwnMsoDzPrlfUh+zc?=
 =?us-ascii?Q?NyNj0pZfi3fIEVNd2T2PCIUV2oFdUb0JG48lGW/Rpm3qIe+ZIxOuR0qEWYDU?=
 =?us-ascii?Q?XD++pFY9mRNKdjcWgEiwgLdFGF77eecs++ma4+5gONYWUvxQjRDRM73+jdKD?=
 =?us-ascii?Q?gl7wJgju1nUZ8KsyaLe6rGjjdfuHGT5lZg+AnJrdsUjhLWrkBw1T13AUFAc7?=
 =?us-ascii?Q?QZC6JC8sWP3T2gCYbbtA5R0gJ3x1yyLj9yrQTf2ene/6RBrSkPcYNEm0GQ4I?=
 =?us-ascii?Q?yckQdInNvBxGKTGwmvNoUpB8Pi8V5M0nB1ppXLu0lA6vXRY6BZ3f/vpxPXV/?=
 =?us-ascii?Q?nQ3NY4IKC+IPT19sBOB3ufC1ClIXmk8Mn4zyofuYAKuVd0IyxqwtZ4H78ZqN?=
 =?us-ascii?Q?r2EqvHB9FxPXTjg8pycFBvsfcfy15W8VfORzzCcbCuRLkL57NIw0gBb5071E?=
 =?us-ascii?Q?gseifRYy9JiU+aHiUF7LhcpQp+YAURtGGeq57s4hilxl0mhWZOGy6gOtIZUo?=
 =?us-ascii?Q?CVY6ERJORFy5A+c3wkSMjkr2qn63CCKMqVTXEy35kFjpFVuLcMhHaDcdvzUz?=
 =?us-ascii?Q?8mDvf8e7J6BXbOuAwakJNsM8OzgjYhiVvK6drr1p2KcImjrzMdy5crBSXblq?=
 =?us-ascii?Q?8ak43X/2os/Pd/quTRtXDhJ3b/lZPjepjqQ3kKeDssGQ/YjYgzwwrNc/w/wo?=
 =?us-ascii?Q?WBcD/23Ku+6AaLtFb3u2FNTgZiE0l9R0O1A3Ft7c9FUZ60KCBFz+TKrd3quG?=
 =?us-ascii?Q?M22Ax6POoUeYbLtWhDTbafAd+li3JxPH4JxHy67z66Tp/Zpz0g0IgMAwFDb7?=
 =?us-ascii?Q?H8L/A9HvB8JtunNLozMFsIGDFur1lxkkcP5nzsqZ9F0Rdb4afnKoafbWlWq1?=
 =?us-ascii?Q?A7TzCoMAfGzvs8ym1RAiCPOtUfsT3M/WMtZ6OVyiUabdxv6JA0VTYVCqoaLm?=
 =?us-ascii?Q?vY1z8Rf+8u11OqfacQiao1xjanM+tPnY8KXm63opV+nRtfz4ZKVDHXi6Qcgk?=
 =?us-ascii?Q?K7iMtJpKNqcCHFZUx6jh4PmVOACQFu0t/YdaeWNj4N7N0O9redAlYnofcv3R?=
 =?us-ascii?Q?AfjAp1SUbD4qs4FzIq3Bp060OPcpfc2YUo1Bb0L95Bwkyabaw7GeNzWFeQWI?=
 =?us-ascii?Q?8djT9PM7Mlw9aF/1kT80jwXRcEt0V9xgKBlqqdHX/KdZaetWMRd0kmwgUs34?=
 =?us-ascii?Q?UJTCcJ4WlHmW0TaehfqCSnJd5YypGwmo0n6DNcjo+7Uc82dozOZhx7ah2Z7U?=
 =?us-ascii?Q?vQdggX9GcJPXwgmoOHPXoXSJH4OvjGCXIja+UkxGykKKe+PrI264LZZRKicq?=
 =?us-ascii?Q?s2/dT+p9pgmOwiE7ZJxX9EVZznO95CVNs/Lje6Rh5iD2LhJf8HzcwIQxyDfn?=
 =?us-ascii?Q?AMEVVpJ3pqv+x8TUb2A9ZJl+SBeXPwOH8c2g6u57cXNkWlgBo5V9AIcKlRTS?=
 =?us-ascii?Q?09wdkqt2TaWTzF3lXaY+XsvD4IDnSkh0u4XDv/M0xPscEeYLNruvBSKO6EDX?=
 =?us-ascii?Q?9KQ/uJI/nQ6EBIY2aHKS+/nHP6KJ07k=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d12eaf2d-886a-4efd-278d-08df5e040090
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 19:12:19.3794 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b6YvqRXxujNEPX1WKqoQQpmStxm3o5jeGXFiqLWk0MEYojIHaw/2M3AQnB4Sy0xVJnz6pL6NZuORHJA26VZnzZG6T4IZkRHxW2En/l7ox4k=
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

Add starfive_get_reset_event(), which decodes the JHB100 reset event
status register into a string such as "POR" or "WDT0+PERST0". The
board passes it to Linux as the reset_event boot argument.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 arch/riscv/cpu/jhb100/Makefile                |  1 +
 arch/riscv/cpu/jhb100/starfive_reset.c        | 48 +++++++++++++++++++
 arch/riscv/include/asm/arch-jhb100/ap_core.h  | 13 +++++
 .../include/asm/arch-jhb100/starfive_reset.h  | 38 +++++++++++++++
 4 files changed, 100 insertions(+)
 create mode 100644 arch/riscv/cpu/jhb100/starfive_reset.c
 create mode 100644 arch/riscv/include/asm/arch-jhb100/ap_core.h
 create mode 100644 arch/riscv/include/asm/arch-jhb100/starfive_reset.h

diff --git a/arch/riscv/cpu/jhb100/Makefile b/arch/riscv/cpu/jhb100/Makefile
index c9a7d1bbfce..acafa330cad 100644
--- a/arch/riscv/cpu/jhb100/Makefile
+++ b/arch/riscv/cpu/jhb100/Makefile
@@ -7,6 +7,7 @@
 obj-y += cache.o
 obj-y += cpu.o
 obj-y += dram.o
+obj-y += starfive_reset.o
 ifdef CONFIG_SPL_BUILD
 obj-y += starfive_pcu.o
 obj-y += spl.o
diff --git a/arch/riscv/cpu/jhb100/starfive_reset.c b/arch/riscv/cpu/jhb100/starfive_reset.c
new file mode 100644
index 00000000000..1ba5b5b0644
--- /dev/null
+++ b/arch/riscv/cpu/jhb100/starfive_reset.c
@@ -0,0 +1,48 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author:	Wei Sheng Ch'ng <weisheng.chng@starfivetech.com>
+ * Author:	Joshua Yeong <joshua.yeong@starfivetech.com>
+ *
+ */
+
+#include <string.h>
+#include <asm/arch/ap_core.h>
+#include <asm/arch/starfive_reset.h>
+
+static const char * const reset_id_str[] = {
+	"POR", "WDT0", "PERST0", "PERST1", "eSPI0", "eSPI1", "Host0_SW",
+	"Host0_PCIe0_SW", "Host1_SW", "Host1_PCIe_SW", "BMC", "WDT1"
+};
+
+void starfive_get_reset_event(char *parsed_str, char *val_str)
+{
+	int reset_id = GET_RESET_EVENT_ID;
+	int is_single_node = GET_SOC_OTP_DUAL_NODE_STAT;
+	int subsequent_str = 0;
+
+	parsed_str[0] = '\0';
+
+	for (int idx = 1, i = 0; idx <= RESET_EVENT_MSK; idx <<= 1, i++) {
+		if (reset_id & idx) {
+			if (is_single_node && (idx & (RESET_EVENT_PERSTN1 |
+						      RESET_EVENT_ESPI1_RSTN |
+						      RESET_EVENT_SYSCFG_RSTN_HOST1 |
+						      RESET_EVENT_SYSCFG_RSTN_HOST1_PCIE)))
+				continue;
+
+			/* Found reset event, continue */
+			if (subsequent_str) {
+				/* More than 1 reset event */
+				strcat(parsed_str, "+");
+			} else {
+				subsequent_str++;
+			}
+			strcat(parsed_str, reset_id_str[i]);
+		}
+	}
+
+	/* User command or unknown reset */
+	if (!subsequent_str)
+		strcat(parsed_str, "Unknown");
+}
diff --git a/arch/riscv/include/asm/arch-jhb100/ap_core.h b/arch/riscv/include/asm/arch-jhb100/ap_core.h
new file mode 100644
index 00000000000..239e7e884e1
--- /dev/null
+++ b/arch/riscv/include/asm/arch-jhb100/ap_core.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+#ifndef _AP_CORE_STARFIVE_H
+#define _AP_CORE_STARFIVE_H
+
+/* BMC cores status register */
+#define SYS2_SYSCON_SOC_OTPSTRAP_STAT1_ADDR	0x001301A034
+
+#endif /* _AP_CORE_STARFIVE_H */
diff --git a/arch/riscv/include/asm/arch-jhb100/starfive_reset.h b/arch/riscv/include/asm/arch-jhb100/starfive_reset.h
new file mode 100644
index 00000000000..fcb6300a05c
--- /dev/null
+++ b/arch/riscv/include/asm/arch-jhb100/starfive_reset.h
@@ -0,0 +1,38 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author:	Wei Sheng Ch'ng <weisheng.chng@starfivetech.com>
+ * Author:	Joshua Yeong <joshua.yeong@starfivetech.com>
+ *
+ */
+
+#ifndef _STARFIVE_RESET_H
+#define _STARFIVE_RESET_H
+
+#include <asm/io.h>
+#include <asm/arch/ap_core.h>
+#include <linux/bitops.h>
+
+/* Reset Event Status Register */
+#define RESET_EVENT_ADDR			0x0013010034
+#define RESET_EVENT_MSK				0xFFF
+#define SOC_OTP_DUAL_NODE_DISABLE_MSK		0x800
+
+/* Reset Event */
+#define RESET_EVENT_PERSTN1			BIT(3)	// PCIe1 Reset
+#define RESET_EVENT_ESPI1_RSTN			BIT(5)	// eSPI1 Reset
+#define RESET_EVENT_SYSCFG_RSTN_HOST1		BIT(8)	// Host1 SW Reset
+#define RESET_EVENT_SYSCFG_RSTN_HOST1_PCIE	BIT(9)	// Host1 PCIE SW Reset
+
+/* Read Reset Event Utility */
+#define GET_RESET_EVENT_ID		(readl((const void *)RESET_EVENT_ADDR) & \
+					 RESET_EVENT_MSK)
+
+/* Get BMC AP cores status */
+#define GET_SOC_OTP_DUAL_NODE_STAT	\
+	(readl((const void *)SYS2_SYSCON_SOC_OTPSTRAP_STAT1_ADDR)	\
+	 & (SOC_OTP_DUAL_NODE_DISABLE_MSK))
+
+void starfive_get_reset_event(char *parsed_str, char *val_str);
+
+#endif /* _STARFIVE_RESET_H */
-- 
2.43.0

