Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07A1606A336
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 08:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=a4otOZTG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 97940405BA;
	Wed,  9 Dec 2026 08:26:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FgIvV7E20NYU; Wed,  9 Dec 2026 08:26:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DD6AE406CD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796804782;
	b=k/nHBdWl74d7CWXMMGyyfrsU55Kz6zFxHAXgwGYw6faONC38UlKaL1QewGxNsaF/yp2L
	 zRjYfpvVjYP0r4KvhLljD4kIZAJyKoaw6DdKZvv/JDRT7/FaWI50i4CAGM1krn8Lb2GDQ
	 DY4+Ti+F4rLlLEeyUzX4F87d0oTC8rouRmlgVkCo3XbR6nNGCDch7PDmOjLgjXu5uRwF/
	 Ns8rkHKc50WDpmx4zJGP1zAmpT5pfODkppPpuwhI6hC/Jp4QjljU8H6e18zP4fhFO7YU0
	 bvN7BadL+htGuCuuzOPjioPjbVZvy8jB+3kgQK1cUZiU3RdB19oPnRHeAEXpqQBEDTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796804782;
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
	bh=gCXtt9x/Z1Y22d+SduvoLem2WY0GeUZK9FdBUvT9png=;
	b=ZSJg6CRUDg+aIg++I71rGYHDFSq8t4eyYzwkJQKKYnpqjUmjOrOJbvZlCuEUnm1dczse
	 aS6AH5vmi710lqKBiGOpXc0KYyijlswkSbmlh2VLsYc8dclZXx1JxPOBcurXFISKzuYw1
	 ZXb5ru7Yn9duzHCtmGONGQHIiwWbKiLvXpddWVRFD/Swp+Puw2YSSlLMsbRdyl9UKZj7Y
	 4H0a0XopKPRLeMbgEsUzyYC69EC+R9cCR2uUieVqkoRaXoS9hXdDaY2rW57F3nWNjUgFe
	 PmWJvjtj++bi0c3xvOk5EMzVmFKVo6gahpvjD+E1qNuVq8m0GK0QOU1fs416ihnkA9w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796804782;
	bh=gCXtt9x/Z1Y22d+SduvoLem2WY0GeUZK9FdBUvT9png=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=a4otOZTG5+u59eD0kNpmhvlW/0bvX82heK+m86BxQdpfUlnLv/xqrW20vdwDe4IRU
	 8GlAWEDe0KUESDMFBzBQUqRUIWdqTzIuvV54HXwsj+Mv+76fMLxizeeWDN1b4Jx+RV
	 UGIMxhEgWpK7ZDA5wv7d3FXMo0d3RbqNripFLx1kYZ4C+Jxr7uHXRI3qP+Fp8pMWlm
	 KV+y5+CYIwTZxRxyzg/0xmCcgA8h/+WkAdorZlNflvymNJ+H0M30+XFtFFZ2Eqh9pF
	 5Ta8qbNP0Qb2JN/QGH5OCUH3AfEgnBZ2fjM6U3iFTM3faqwfMcmvfWWm0fef5LURno
	 UDPsYmCB/3zJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD6AE406CD;
	Wed,  9 Dec 2026 08:26:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E054B9E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:26:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D1C5E80F19
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:26:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4ihQmnv8Ywhn for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 08:26:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3963C80EF4
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::711"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::711;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20711.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::711])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3963C80EF4
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:26:13 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0534.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 08:10:39 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%7])
 with mapi id 15.21.0639.017; Wed, 9 Dec 2026 08:10:39 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, sjg@chromium.org,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH] serial: ns16550: Support the DesignWare fractional baud
 divisor
Date: Wed,  9 Dec 2026 16:10:23 +0800
Message-ID: <20261209081023.3177481-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0004.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:5::12) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0534:EE_
X-MS-Office365-Filtering-Correlation-Id: 9bd5a7fb-fb20-445c-8cd2-08df55cbe994
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|52116014|23010399003|38350700014|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|261026121527099003|261021123027099003|261021135927099003|261026140227099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: AfqN6irh7JD5MkAOjkaMySY4XJF/Y9kDFWhLMIrbt3rIeZ1hlDQPqchv1GqFtMJd5hJSEvkPQ/ZoQyGKb6tQJAWjD+jBPtp7hb93RArGCVCnLcu01VT9bVgtwghtpSbllINJcMz+MXaVAByCljpLriwIsUxTgknyhnQLaMhIjVEHA3e9IayTXrUjAYVdXVsdgVJ6+Alp6zz47XMajX3XJHSSA9ApKedMK2IpmDLZr2+90/lbSXHNIji6BytXJWn5TEIcujLMKE1G2ESh4Ts6PGnPCdiU8tTn7Qzi5JniGY3GmWJpvRtE8nbtEahnwJcrKH4k6U/kjVu/xw0B0fe5earh3SU9WNwCszKWWDetsnGUevzDTVgwY/pApnhf+8QWq3WPuOtfxzIFd4xz77qVB3G7atBd7jJFAst2kHtIEBNZWg/glV+rWpiQ6RwhMAjGYc5kL/8r1hagG4NPc+VGr3vmj844cyNhecMIJnXVsMbDSRpMT0F8j48SpA7hbBO7O0NqDl3s83dW7NNJkI0jv4Lq66/yOEUB6nigR59gDwOoRkRRmnk5O7ftsXixY/t/
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(52116014)(23010399003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021135927099003)(261026140227099003)(18002099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0IOdJzDlCniWJZYmooqKLJwK7Z6H+bH+G5bL5sVNJUEscEQRwyxDQnkb0v7a?=
 =?us-ascii?Q?UrdcwtN75ibFGnJ1cpbD57v4ZT9y8RgmQpvjvsw/cpEZ756ew3jVsUPDeOjz?=
 =?us-ascii?Q?es82POAYC6yVVz8u4PCtL00KpT3wN+oEU01ZPkN+PY+81B/cmDlc+6h0qFjo?=
 =?us-ascii?Q?ABUm1hDVr/cFOPWLj614W26ZavqGImbzea3L9dACqXGG+8nDpUX68m47+ihp?=
 =?us-ascii?Q?zJk/mY4grYc6VUhopLBQoZth65M68c3mDSG5FT70TJ0BZhkdE1TRu3fmwQd7?=
 =?us-ascii?Q?Y9zPH+ZbezMS6WKOJlTChQMhDDWAYndZqBorNPB1Hk1OiljOQpei2S2iIpax?=
 =?us-ascii?Q?kzExEiB+ZSJxSNMDXRFoc9x9YrctkdDuGEuTCy9B2SLeiGSqWApK/vd3Thpm?=
 =?us-ascii?Q?fXj5mLMdL7ysz/iCwjo/VxWqU9R++vysjIN2gOVCxmS9gbIAQVNMRIc8nCVK?=
 =?us-ascii?Q?JB7hGH2/6zHRfP0h6rbeWFti7OKtDp7ZRCe0quvDaCGE3ErU712I32Y/F/PU?=
 =?us-ascii?Q?no1Uhu622AwF2LwZIkojV4S4nrtLB9TSJQV+z3npltUAROLmF4OcJ10yKXWm?=
 =?us-ascii?Q?5aLxf3IMHfvVCsduJr7nYtyWqN8MZ+LaXRgEunLo6BSRW6wlof4x0RBHcWkH?=
 =?us-ascii?Q?UZ9tTihWsSQk5eanhOe9vvxOm5kYNlt3V8LWk9zo+MXWoe3WmdpFrzYVBYr9?=
 =?us-ascii?Q?SHktvOBlM5tjytwSXqwanERqiq7kABsIHLUyMoGQyUKWvU8p3XhV14LSVoHA?=
 =?us-ascii?Q?ZlXTI6uJ2+BJfAaXgzTGf0dt6SHAXL/TOt47bYeUzYfLCxMXN5FT2AKTiRC/?=
 =?us-ascii?Q?MTl8+vfY3okaPZd9cFNyDQkcCJe0wjSnSXQVqcVbbiApBL+iaqzcXLR4Cm5I?=
 =?us-ascii?Q?OQiSSJ+b0EegxDzVUEtmgnotu3kfRbnvHzbQoO0eHBwN19H+9JvXR6tFU0Ak?=
 =?us-ascii?Q?NOLz6VFZJgcc+FRVFG3GRWg7rhRdLWdfHm/w4eh74ll4CKGyNiYwvyLRIklr?=
 =?us-ascii?Q?F2R1e9m+pIJ4uJm8R9jOQMAKsjM+F+8TQgKbJ7OQPiU7kh/fyRl3vhgGhdhq?=
 =?us-ascii?Q?YkEFve8s2kQU/oJLFFeNAaZRzcg+uSLhWI2M+XvmjSSHmcVI1ZfGFv/2DJ3d?=
 =?us-ascii?Q?Yw86hp5P2G2K7u63j/o6OCl5ZiKxjo7mT7XZKudWP0wEUwUXzZBm1RQGkVIj?=
 =?us-ascii?Q?lAL+EIGtNrTs3nNE4bMV8OWwgiEALUnm7Vp8UQwKviLVhqx6BGJqDoRvddeW?=
 =?us-ascii?Q?w6oCMykPReHAkZZlY6KKMkMbzdZwk1eR8Cg2VVRGqppE+7tcGzqLMLKDRldf?=
 =?us-ascii?Q?J2JsSeJ1GMP2GKoS46ucG66L7bM4q8//IRW1iwU5hyL2UC6ZS/0ymBTuJgmo?=
 =?us-ascii?Q?ZHWuCQX3dF1wVVz0ufbtkUbq30sv3HITjDWt98ixGtD21znFIx4XnrZdnp6g?=
 =?us-ascii?Q?X4sFNnn9Dp9U9jCg1OGt73fVxcRrbYpYzoiKnc9UQcEN+5bSdc0guLe0OQXz?=
 =?us-ascii?Q?pltx2ykxcgpE4L4Lq5Z7B7qohBjuNKaqdhQ6kV1n3DXMYnAUMhc9/ispEuBJ?=
 =?us-ascii?Q?yAFG7XWqKczhsNM5oQfNoxTzy+3bt8LtqziwlvW/9NVV3iYUyYSz5cUnTgyI?=
 =?us-ascii?Q?KsGMpSINnYEzfPSJAkxK2MSwFaAYH/DG/kWzYoy/tKF48i9LKZPOcQr3mkQ0?=
 =?us-ascii?Q?r9wa+nVbyoEwTRg5Hay2Yv6OaNPH2WgSYUKBFCooGxrgjlxnhYQokn5MzGQl?=
 =?us-ascii?Q?U6nLlpPLo15/X8hWPEB6pGINHWqTOWs=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bd5a7fb-fb20-445c-8cd2-08df55cbe994
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:10:39.7170 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HfV6B6kNEBYty8z7lzqZT0wjjn+F8Ia8oEsdMaVbTQYPLzBNHjsE7O8+0B/fHHGuf4ok2fB2RsElCqreYxFlUEH44zmP52hqVmVoL1rKHIY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0534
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

The DesignWare APB UART can add a fractional part to the baud divisor
through its Divisor Latch Fraction (DLF) register. Without it, a clock
that is not a multiple of 16 x baudrate gives a baud error: at 25 MHz,
115200 baud needs a divisor of 13.56, and the nearest integer divisor
is 3.1% off.

Detect DLF at probe the way Linux's 8250_dwlib does, by writing
all-ones and reading back the implemented width, and use it to program
the fractional part. UARTs without DLF read back 0 and keep the integer
divisor.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/serial/ns16550.c | 87 +++++++++++++++++++++++++++++++++++++++-
 include/ns16550.h        |  4 ++
 2 files changed, 89 insertions(+), 2 deletions(-)

diff --git a/drivers/serial/ns16550.c b/drivers/serial/ns16550.c
index 10271f46aa6..ba0c0e79914 100644
--- a/drivers/serial/ns16550.c
+++ b/drivers/serial/ns16550.c
@@ -14,6 +14,7 @@
 #include <reset.h>
 #include <spl.h>
 #include <watchdog.h>
+#include <linux/bitops.h>
 #include <linux/err.h>
 #include <linux/types.h>
 #include <asm/io.h>
@@ -182,6 +183,73 @@ static int ns16550_readb(struct ns16550 *port, int offset)
 		return serial_in_shift(addr, plat->reg_shift);
 }
 
+/*
+ * The DesignWare APB UART's own registers sit at fixed byte offsets after
+ * the 16550 ones, so unlike those they do not scale with reg-shift.
+ */
+#define DW_UART_DLF	0xc0	/* Divisor Latch Fraction Register */
+
+static void ns16550_dw_write(struct ns16550_plat *plat, int offset, int value)
+{
+	unsigned char *addr;
+
+	addr = (unsigned char *)plat->base + offset + plat->reg_offset;
+
+	if (IS_ENABLED(CONFIG_NS16550_DYNAMIC))
+		serial_out_dynamic(plat, addr, value);
+	else
+		serial_out_shift(addr, plat->reg_shift, value);
+}
+
+static int ns16550_dw_read(struct ns16550_plat *plat, int offset)
+{
+	unsigned char *addr;
+
+	addr = (unsigned char *)plat->base + offset + plat->reg_offset;
+
+	if (IS_ENABLED(CONFIG_NS16550_DYNAMIC))
+		return serial_in_dynamic(plat, addr);
+	else
+		return serial_in_shift(addr, plat->reg_shift);
+}
+
+/* Width of the DLF register in bits, or 0 if the UART has none */
+static unsigned int ns16550_dw_get_dlf_size(struct ns16550_plat *plat)
+{
+	unsigned int reg, old_dlf;
+
+	/* Preserve the value written by firmware or an earlier boot stage */
+	old_dlf = ns16550_dw_read(plat, DW_UART_DLF);
+	ns16550_dw_write(plat, DW_UART_DLF, ~0U);
+	reg = ns16550_dw_read(plat, DW_UART_DLF);
+	ns16550_dw_write(plat, DW_UART_DLF, old_dlf);
+
+	return reg ? fls(reg) : 0;
+}
+
+/*
+ * divisor = quot + frac / 2^dlf_size, where quot is the integer part of
+ * clock / (16 * baudrate) and frac is the remainder scaled to dlf_size bits.
+ */
+static unsigned int ns16550_dw_calc_divisor(int clock, int baudrate,
+					    unsigned int dlf_size,
+					    unsigned int *frac)
+{
+	unsigned int quot, rem, base_baud = baudrate * 16;
+
+	quot = clock / base_baud;
+	rem = clock % base_baud;
+	*frac = DIV_ROUND_CLOSEST(rem << dlf_size, base_baud);
+
+	/* A fraction that rounds up to a whole step carries into the divisor */
+	if (*frac >> dlf_size) {
+		quot++;
+		*frac = 0;
+	}
+
+	return quot;
+}
+
 static u32 ns16550_getfcr(struct ns16550 *port)
 {
 	struct ns16550_plat *plat = port->plat;
@@ -409,9 +477,17 @@ int ns16550_serial_setbrg(struct udevice *dev, int baudrate)
 {
 	struct ns16550 *const com_port = dev_get_priv(dev);
 	struct ns16550_plat *plat = com_port->plat;
+	unsigned int frac;
 	int clock_divisor;
 
-	clock_divisor = ns16550_calc_divisor(com_port, plat->clock, baudrate);
+	if (plat->dlf_size) {
+		clock_divisor = ns16550_dw_calc_divisor(plat->clock, baudrate,
+							plat->dlf_size, &frac);
+		ns16550_dw_write(plat, DW_UART_DLF, frac);
+	} else {
+		clock_divisor = ns16550_calc_divisor(com_port, plat->clock,
+						     baudrate);
+	}
 
 	ns16550_setbrg(com_port, clock_divisor);
 
@@ -519,6 +595,9 @@ int ns16550_serial_probe(struct udevice *dev)
 	com_port->plat = dev_get_plat(dev);
 	ns16550_init(com_port, -1);
 
+	if (plat->flags & NS16550_FLAG_DW)
+		plat->dlf_size = ns16550_dw_get_dlf_size(plat);
+
 	return 0;
 }
 
@@ -526,6 +605,7 @@ int ns16550_serial_probe(struct udevice *dev)
 enum {
 	PORT_NS16550 = 0,
 	PORT_JZ4780,
+	PORT_DW,
 };
 #endif
 
@@ -573,6 +653,9 @@ int ns16550_serial_of_to_plat(struct udevice *dev)
 	if (port_type == PORT_JZ4780)
 		plat->fcr |= UART_FCR_UME;
 
+	if (port_type == PORT_DW)
+		plat->flags |= NS16550_FLAG_DW;
+
 	return 0;
 }
 #endif
@@ -598,7 +681,7 @@ static const struct udevice_id ns16550_serial_ids[] = {
 	{ .compatible = "ns16550a",		.data = PORT_NS16550 },
 	{ .compatible = "ingenic,jz4780-uart",	.data = PORT_JZ4780  },
 	{ .compatible = "nvidia,tegra20-uart",	.data = PORT_NS16550 },
-	{ .compatible = "snps,dw-apb-uart",	.data = PORT_NS16550 },
+	{ .compatible = "snps,dw-apb-uart",	.data = PORT_DW },
 	{ .compatible = "intel,xscale-uart",	.data = PORT_NS16550 },
 	{}
 };
diff --git a/include/ns16550.h b/include/ns16550.h
index 5d9ff105411..2c759ee3483 100644
--- a/include/ns16550.h
+++ b/include/ns16550.h
@@ -53,6 +53,7 @@ enum ns16550_flags {
 	NS16550_FLAG_IO		= 1 << 0, /* Use I/O access (else mem-mapped) */
 	NS16550_FLAG_ENDIAN	= 1 << 1, /* Use out_le/be_32() */
 	NS16550_FLAG_BE		= 1 << 2, /* Big-endian access (else little) */
+	NS16550_FLAG_DW		= 1 << 3, /* Synopsys DesignWare APB UART */
 };
 
 /**
@@ -65,6 +66,8 @@ enum ns16550_flags {
  * @reg_offset:		Offset to start of registers (normally 0)
  * @clock:		UART base clock speed in Hz
  * @fcr:		Offset of FCR register (normally UART_FCR_DEFVAL)
+ * @dlf_size:		Width of the DesignWare fractional divisor in bits, as
+ *			detected at probe (0 if none)
  * @flags:		A few flags (enum ns16550_flags)
  * @bdf:		PCI slot/function (pci_dev_t)
  */
@@ -76,6 +79,7 @@ struct ns16550_plat {
 	int reg_offset;
 	int clock;
 	u32 fcr;
+	u32 dlf_size;
 	int flags;
 #if defined(CONFIG_PCI) && defined(CONFIG_SPL)
 	int bdf;
-- 
2.43.0

