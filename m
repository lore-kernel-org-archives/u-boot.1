Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421D4606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 19:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qUU578cD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 16CDD40C7C;
	Sat, 19 Dec 2026 19:12:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ux4HU8cCO6HC; Sat, 19 Dec 2026 19:12:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 64D4340CBA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797707565;
	b=mdq/kPJn3AlR6lLx0kVb88/vGiHGt8kVX/67wDN7LZiz49B9Yegzb31Exqb6OmDI82yc
	 /IgM7uYx0vNN0Unz1ACicDwz3BlSSVjHTtwz9rPVGOYRb0SXeEgJOQVCHXbttlRPNvAq+
	 RGB9hX/5WeqCTFoZ3bT35BI1i5f4lUOlamSiIFDyHaL37OEMr1rkbTItkzAaQQNb9U2NF
	 b6vc19RzC4g4Knn51i6ACf5OKjb+0oVyuPHXS7L1Meb0WHYD5sjD/0oddPL/1a4pLbfxL
	 SDyqRuv8nIjBU+SOzOmUk1flTgDdz2ZSKLlydAVaekR0hFCUWIoUnKCltYMAcAUK3+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797707565;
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
	bh=CqAjFASsenuSa0//fnvVgmCC1jkUJfZ6i2IrSYwze0g=;
	b=Tr8iAcdkDY/ZvATnf+66vxeV9HWQcNU91OYd318K7ZNW1Dd3Ir6/YeR+emsvu6b3xnpV
	 CrSrcnvSe5Vci+0S5QCo8DikQKxFePz8d7ff/soJOyhIYDO3pklF9MfTULpcc98C/0fA3
	 w2WDvbVkCvqBCpdTpKY+bqLpU+yoXEpjK1hjR4tsQc2UVGuRTjE3R7WC18cJ84nyo94oa
	 CId34H+WPm20cDUhMTAptR6Q69NX6SDuINo8/VihBDhtBtvAgrke0JvRduQ2F+X+F8mOW
	 uwkyGKz6R7cQrKZ3axCl+D9SZXsXVqaqwjS4cgtyflT/kgrB0agYkB/gXx6Hwin4JRQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797707565;
	bh=CqAjFASsenuSa0//fnvVgmCC1jkUJfZ6i2IrSYwze0g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qUU578cD8e52mbnsrMPn0sJRBZWvqdy52iDpphQ/IPg9mykMOH0YbZw/S8jQ69GiZ
	 jqHYPYgriskehK9uVTEbL8VeKf36FkXr3cOm3L3iV47uWUpssVsbsJshcNU8Sf8ycY
	 p/RLuZGwsoikeEDWHIKVspgyGQnat+WWTHLH4yuN4EWNj5aqRnUk3wIfkf0ALO3Cup
	 RNNJ7BlWLcPG82L4XTvCm0V60k7C8WJWIBnWRND1QV5YuO6PK+iEaeuMuxNmPTgpwP
	 ip2N/UQyztD1A9OiDNCtiDNxEGgVlrEeUF1ocFlPD/mD+rYSUpO6jbRPScev+ZQehq
	 HmdrF6ecG9mbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 64D4340CBA;
	Sat, 19 Dec 2026 19:12:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 21A76C6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EF59340BDC
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C0XAF0dH0ltQ for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 19:12:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CB4A340BFA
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
 by smtp4.osuosl.org (Postfix) with ESMTPS id CB4A340BFA
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:31 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0520.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 19:12:22 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 19:12:22 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, leo.liang@sifive.com, tim609@andestech.com,
 me@ziyao.cc, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 08/11] board: starfive: jhb100: Add the config header and
 default environment
Date: Sun, 20 Dec 2026 03:11:55 +0800
Message-ID: <20261219191158.2358549-9-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 69844d86-f204-4439-88b7-08df5e0402a3
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|52116014|376014|1800799024|56012099006|6133799003|261009223027099003|3023799007|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022115727099003|261022075727099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: HA23WmMay2yUwJbCbB8kaPEbs/bq7tBnRJVYxxQHnS8i7UHV5jShFFG4ARJ8CHpkJStx3Rz6HjKYZQqhh/C9Iu6sARQ3Foznfx1J6QdV/XqF0/sP/Y6Pls58wc7ERldWfv5JIlhF9a1VHKaq8gxpNzS/j8nQoNnU170qTTyy4IhrNhHPjtJqPOvzuBlxjyrrmI1WhTsYppr7JTdoTAYRCrerhvZZGYRiVBr/DkDf5v28xpY0aCAGy8LjK/Yo7Nx+Rbw/wovjNV4pMQfewcZmyAaprgoxuXgsOPWRLWJgtfMrst5hfJWv8/X8FZ+SWH7vy20VfnUUFMlMyza/IUd8geDatN7kv1xdPAIh7bZRuLEMBZrB/geKZhDDT5+dvm4U/BGjHJhFzg3VXe6UPRLIlRK8zjJ1L0vTQXFXB2f5pGZ2ogSsFwbBEbxQydKl7U2MNj7x3L6lEPQ7r8XV1YZyZvmsuhkAppy8lltU6y9wkh9wS880B6nQflTQXv+oUvpJATW+QphW19IDhbS0AicJnHQF8RTaqUXibgo9P6S119PpMiiBK3KxNvWiVAgJZVm5
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(56012099006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021121427099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?68NZyC96d715flNEzFS5K0I2Z4g4wwMKeP8qddneOoMRjKesV62uYMr3N8h/?=
 =?us-ascii?Q?1pPn3upOVLAdKJ8B9Ef696YOZUqIZ7UbALRVH0WXrHvtIA9r+Na6WhvvmMTV?=
 =?us-ascii?Q?4Y3ykawZ8AO8k1YlBfoE0s1tLF0Xnk9Gqog+2IJNLaFPYpUi2xiZOAXtNbJX?=
 =?us-ascii?Q?3QHtJff9jC0BuTq8PR6idNEOaDeCS04Q1f9UMz1q9aniM2uClkLzPA14yqcM?=
 =?us-ascii?Q?Ym3RR4dL0QW3A/8MutxpfheH3Ugo/lWQqu+/pat0RQhFx8j7TmABbamETfYp?=
 =?us-ascii?Q?04Pxeo495TYpfIs6p/n5LqAZM7BCjNaMeoLgqVjDxR4IArMgV5GnCP4QR3hx?=
 =?us-ascii?Q?NbcxExAV5IIlhufVQhCBi4p88l2bouc1j7WvYCDq1Moe74ZxQyXWQ2tJMWcS?=
 =?us-ascii?Q?uj8AJ9IF1lOUx3M3u67wUumfDGz+FqahHcH6V19lSor71DK5zW3XnU6KwbLf?=
 =?us-ascii?Q?yH6O36GRM9P8nwAZ/An2NJt3AVuJA6qsjpiI63yqf2nyv7ZcS5I0aGOFGchO?=
 =?us-ascii?Q?wsjcFP7lgFc0trmcKHY8E/1Pakc5EkByVNhQ2+RrJF58HoOFfXgTK/qZUB3N?=
 =?us-ascii?Q?dywwIlYll4hvBZ6brB34noqZbanCCpAwFw6iU+Ly6BN4UTwKQeVXxF94hVn8?=
 =?us-ascii?Q?O3xsKXBIOF3Q3E4ElsaTBEbxtvywh5W+T//1Y+uK2AVAf+ztz1jVVym9PiYv?=
 =?us-ascii?Q?WWPPqoOOKxA8FfWEu/pCOmHYD1HXnolQqnPFFmD4A4QGeNAf6r3rzKuHpq93?=
 =?us-ascii?Q?50d7vlbkJNTz3H+j5krt76iHY8KICmLf0fC4TbjqNsS2XODuMDxoT3haaep1?=
 =?us-ascii?Q?bwKh1/m2S/VWRFr2AZJ+FjCWF1YQq3Pxgpwwkbj/6cHWYCyC4/iVuNOByo9/?=
 =?us-ascii?Q?5GMUCyq7UZROhC04UZ20tE4dG6escJywJPc0yXaeySznMEv7dzUBSlZTtvbl?=
 =?us-ascii?Q?AVfMntvLPJ84Y7s5PsWaOMqc0dWDYWbrqXmmr1xBRH1Gc2FWH0xwyREDp/00?=
 =?us-ascii?Q?v1NbyD5ab1z30NUApISWp9LCAPQhUK9u+ukdRxSJsNdpHX/aKCPef1a2+hCp?=
 =?us-ascii?Q?ho+DFJIUIyJFLb3oUGyrnLgg9CbW9eYuMTPfV2o7Qe6pgwCj/weQHYmpNqYY?=
 =?us-ascii?Q?ONodDyztrVuNLnMOepV4lwAlvI08WLzRsIA+fEIVPg3/fMiCQeI4SfbhMMcu?=
 =?us-ascii?Q?nvIlV51Za7NqUiUWHXawFm7H6YIg0rX41iBsxkzy4rheRLxJLlq0jP7/0Bu5?=
 =?us-ascii?Q?YOWVy3Jgpz//YhNNeL7qunR1Xkyg7kc6spCVTGxC0IMPac7qFuVh/J/EfTDv?=
 =?us-ascii?Q?yFuGZrrPyXl8QhqeZLf26FwiqLYxVYwjjfhdnyY/xoX+2fjyI6ofukG65ii0?=
 =?us-ascii?Q?oI7XclPOrQBPeb557hS/W79UnHLw9btN4cQFtb58hu5n6sntZZvTgf7W4gIG?=
 =?us-ascii?Q?5J9TjJ4BUHDKM0LW2oYa/kvC5Ehj6DdjLy5M0sUZyB7lWZzQCH+5bOduouGg?=
 =?us-ascii?Q?xwTQ5LS+PCRwtabMssiqkt93802eNWojDmSVznfJgA4JSecCLYkcvkrRdQlp?=
 =?us-ascii?Q?Cr/3uWYZ9Xk3CShLG7dXSyF81wvuleLfqpWNyMiTq2jZb6gI993BBAqOcv2C?=
 =?us-ascii?Q?0XlXEzxcpeeek6do1mNaZQE+Wa9v4VxNFdnx7BAWFX8Xp8XjgzqPZKmDlY1x?=
 =?us-ascii?Q?2uyJ1HKQ4kjkVuZuHvG/1luPxp/LLX0/6+JWunj0dM4qQVM6wDd588HlykSP?=
 =?us-ascii?Q?Eccj+9bAXgHPeFdKkYBb2jSTblQ/aHE=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69844d86-f204-4439-88b7-08df5e0402a3
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 19:12:22.7830 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fUzIoB7x3JSsehpMYDQbpbzMw5wMtDgM8CxEDyoeQ+qfCVOi1gEGRZlMQsIostkh+UkucMhstZsilGpwNLqAXqkXW7VUy5h5GsZRkchXfhg=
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

Add the config header with the board memory layout, and the default
environment as board/starfive/jhb100/jhb100.env: the load addresses,
the commands that boot an image in RAM, and kernel_autoboot, which
asks for a kernel after a UART boot.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 MAINTAINERS                       |  1 +
 board/starfive/jhb100/jhb100.env  | 31 +++++++++++++++++++++++++++++++
 include/configs/starfive-jhb100.h | 28 ++++++++++++++++++++++++++++
 3 files changed, 60 insertions(+)
 create mode 100644 board/starfive/jhb100/jhb100.env
 create mode 100644 include/configs/starfive-jhb100.h

diff --git a/MAINTAINERS b/MAINTAINERS
index e86de437de5..ad274be33b1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1605,6 +1605,7 @@ F:	drivers/clk/starfive/clk-jhb100*
 F:	drivers/misc/starfive-jhb100-io-domain.c
 F:	drivers/pinctrl/starfive/pinctrl-starfive-jhb100*
 F:	drivers/reset/reset-jhb100.c
+F:	include/configs/starfive-jhb100.h
 F:	include/dt-bindings/*/starfive,jhb100-*.h
 
 RISC-V T-HEAD TH1520
diff --git a/board/starfive/jhb100/jhb100.env b/board/starfive/jhb100/jhb100.env
new file mode 100644
index 00000000000..fa65c01a1e8
--- /dev/null
+++ b/board/starfive/jhb100/jhb100.env
@@ -0,0 +1,31 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+/* Load addresses and sizes */
+loadaddr=CONFIG_SYS_LOAD_ADDR
+fdt_addr_r=0x6bf00000
+ramdisk_addr_r=0x6c000000
+ramdisk_size=0x7000000
+kernel_addr_r=0x75000000
+kernel_comp_addr_r=0x73000000
+kernel_comp_size=0x1000000
+load_comp_addr=0x47000000
+
+/* Boot source, set by the board code */
+bootdev=uart
+
+/* Boot an image that is already in RAM */
+ramboot=booti ${loadaddr} ${ramdisk_addr_r}:${ramdisk_size} ${fdt_addr_r};
+noramboot=booti ${loadaddr} - ${fdt_addr_r};
+gzramboot=booti ${kernel_addr_r} ${ramdisk_addr_r}:${ramdisk_size} ${fdt_addr_r};
+gznoramboot=booti ${kernel_addr_r} - ${fdt_addr_r};
+
+/* Autoboot: boot from the medium the boot ROM used */
+kernel_autoboot=
+	if test ${bootdev} = uart; then
+		echo Detected boot source is UART, please load kernel image...;
+	fi;
diff --git a/include/configs/starfive-jhb100.h b/include/configs/starfive-jhb100.h
new file mode 100644
index 00000000000..caa96d2c154
--- /dev/null
+++ b/include/configs/starfive-jhb100.h
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#ifndef _STARFIVE_JHB100_H
+#define _STARFIVE_JHB100_H
+
+#ifdef CONFIG_SPL
+#define STARFIVE_SPL_BOOT_LOAD_ADDR 0x48000000
+#endif
+
+/*
+ * CPU and Board Configuration Options
+ */
+
+#define RISCV_MMODE_TIMERBASE	0x2000000
+#define RISCV_MMODE_TIMEROFF	0xbff8
+#define RISCV_MMODE_TIMER_FREQ	5000000
+#define RISCV_SMODE_TIMER_FREQ	5000000
+
+#define PHYS_SDRAM_0		0x40000000	/* SDRAM Bank #1 */
+
+#define CFG_SYS_SDRAM_BASE	(PHYS_SDRAM_0)
+
+#endif /* _STARFIVE_JHB100_H */
-- 
2.43.0

