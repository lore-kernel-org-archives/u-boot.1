Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BFF606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 11:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AtIGBHFd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A03D821D5;
	Sat, 19 Dec 2026 11:59:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bsQhWgMWB1yY; Sat, 19 Dec 2026 11:59:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CC81E82151
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797681596;
	b=BjocibKHmnPA6GzniV7VAjOPxNqzL3/ghGorgiqJDEysTU5NtRA63bVxUz71lo981bhd
	 /Ns9a8bq/2a4n64WSDjl2BkakwaybVJSMGzEEsaXyJi+TU7dhEihtzXdVE/zSGGzVPpmP
	 5toi4Vr0S2TkYxcKGsoaiE72H5Zvam72fPO6rvfsmp87x2fcYTCjGmL+WZ+JgsCvH7iuB
	 pO3rYHd+4oEf8XQKUm0CqL3+D0O8Gb9A/B3ZTBvkM+F8NsCOmZzCFEzpz/x4KONA2vTgg
	 CsQGb/DJPDQ4AApuoyWfnhX2CwEREXdBpHDcIdt7PR3SzsNI+ks3acLY5aa9YePS/Vw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681596;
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
	bh=FUusB/G+ju4WlxI+i+6diEcZlQyu8sOXpzSG68r/5Qg=;
	b=ibqSUeTs8L3PwEpoRa0vWq8YlC2V4BJEEbIFR8OsIvyssV8zWfCoSNba39XXJejoSHas
	 HtedrjjkV4mjQWH8ItlmYKi3ebOc9ebYRwHndKurZsboYrkBCFDIy0ARaOk+Ao7vhJ5b+
	 VAGFhm33N9cDvQZWOfc8eHmLx6X0Op7LrVzDNq7YQvoo5HJEXoMR7+86ogevA0as79/Yc
	 9wxehy8+lg2ValoZ7qWIHklStgTcS8j2GNWhCD/hSfWPKJfejOLejVCpnOcBUw1Pv5q4m
	 qZclWzDm9db5+YAyZcVF9yX4V0VxUzatb6gAFkRdNhw3Cj5L+G2MPTxzEOx3zSklgwg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797681595;
	bh=FUusB/G+ju4WlxI+i+6diEcZlQyu8sOXpzSG68r/5Qg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=AtIGBHFdHyzmuWnidb8aKqTvK1Yv9iRJma6aBxfmdKqLSkHKvVw6yeVuUe5mU07P7
	 1Y/YLxcre6PPSnc7HJVXHf7KziX4/U/yiJaZ/3AK+V1THcwB6ehr474lYHYtJi49YH
	 iGr2i3aFJsV/lRMpq4lmwauklNyhs+mQ0LHvcO4G+VHi6CBxIxi8Cne0Rdo6FqQi3Z
	 mLJ1CGQgGfjdiiQU5YNXeAjpHDGxe9fj+Sr7JRu6HJGAwI8PFj4fdh/VpklzuMvpCD
	 RktKhLSB0GvTFJBbjUk2aTebXPOUdMpLF8cQ337msbEPNqTmiiPhCObleQVM6fK6HZ
	 3nLwOPlVIrqbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CC81E82151;
	Sat, 19 Dec 2026 11:59:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 85CE21A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:59:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6AE434007C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:59:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D41te0XJz9aq for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 11:59:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 79B8F40063
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::72c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::72c;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2072c.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::72c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 79B8F40063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:59:46 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0501.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:16::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sat, 19 Dec
 2026 11:59:33 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 11:59:33 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, sjg@chromium.org,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2] serial: ns16550: Support the DesignWare fractional baud
 divisor
Date: Sat, 19 Dec 2026 19:59:13 +0800
Message-ID: <20261219115913.704062-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SH0PR01CA0001.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:5::13) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0501:EE_
X-MS-Office365-Filtering-Correlation-Id: a0fab2c6-32ee-433b-f37b-08df5dc78b10
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|1800799024|376014|23010399003|366016|261009223027099003|261021121427099003|261021135927099003|261021123027099003|38350700014|18002099003|261102123227099003|261028144727099003|56012099006|261026121527099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: dneho4TsFl/dF+xHi5KJB3RESmeqbqh6bmFWlOpeIVm+E3lNPWK7PpUt24HmnBtXTAZhQCH0LA00sbP87yLcWOWbNK6uW0uhRt+7t7m2roaodwJd/rxP+9Tnz3DwFMqLSRVoCTHClz2kxjTUHAmE+5OYDZHFxmtiA/LCxra4U6h/Rwd6Wpmih8lMWSgnXo5EILcSwpcvJBxw3WmZfOHT8JGzijg6vbzLngKA7978kRH0wc47+l8QJWWWtIZHvDWOFkGxt9rBcxlvBBIPDIyAf2xfvbL0RMmg3Q25I+p/XJ0cdBW5oLX18pqKjtExtco/btfgyCSgideFjud9Y1pPIPg6de499I7Ac1jm9fWM0V05tWmJ0IQpoqpXA+FdLigcra3PEzzKkejJrdcRhyUXT0UaOrU6E5J9aAyRtIg6HgQgQyPD1ODBtP9ZP3HEtBr5wVKeN1+ljNx0UNlPYN4Z7vF5S9keo1MbDodQgtU3bbIqOP3mtgWNuh/VG46YSmLQe+FN00tAh0TZmXxq2FF5lrngGglI+K8G32KWMdJNG7NqA0lj67yLXyXJX7S3IgR2
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(52116014)(1800799024)(376014)(23010399003)(366016)(261009223027099003)(261021121427099003)(261021135927099003)(261021123027099003)(38350700014)(18002099003)(261102123227099003)(261028144727099003)(56012099006)(261026121527099003)(261022105027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?uUeaGNmWeCUHF2glDBRfTeuJl4M2wP7Tj5bRFIJ6y9Gra6D8YONFovniffZy?=
 =?us-ascii?Q?2B4rkMsa4WWEfpBipUotVLCCi81D+IdQnm9vCQDB3Y13BsB8ENV8+eBgcogU?=
 =?us-ascii?Q?XXX73Q01GRKSNeg0Dk6TvlLFGNQdfocVpofVcOucvFloITUIOynKBZ0To/iG?=
 =?us-ascii?Q?87QVL8Y0SEvs41oUbVVGVZiegRHY2Ry/DKh0MuDw4x1fwqTxgHF4WK3bIlK/?=
 =?us-ascii?Q?mfiOVU/W7yrSNv5cUuZ0CTYkqQfU7GzSMYg/Mkj5MuXFFlIKhIdw3x8KdC+9?=
 =?us-ascii?Q?MkXFDV2j7NAQmK1nXkiMLsOcsUP9b4ycaKesdB160cttJwQwN4PUhNEG6feq?=
 =?us-ascii?Q?5cWdP1zt3ZpNLtwIabEE5CARsxaulouJQ9Xlh/R2yQCpcKzdaI3HKnAsDGeW?=
 =?us-ascii?Q?K03RnH33eZcwRdZRt0GfeMTdrAzO7upJepl0NJqoUBhQwg1b/lVNDaGqtTDP?=
 =?us-ascii?Q?zZhFYJJUNtQhyuEEp95dkfnkGmS6BlT+y/v61p+/DjM9XW1ZlbYNUx2WpZ9E?=
 =?us-ascii?Q?TnrqXXgo+x9kif18En2hfR7/9xcRc6JaeMY4xEzZrjc9ZWULyDCPSYWi3UTc?=
 =?us-ascii?Q?MMoGP2Es1BUXEPQm6rsxfi3Bzj//QDnbdkdndXSTqm2TI5/na0W7bdAWt6pf?=
 =?us-ascii?Q?xycy+z0ANLME6CZ8xAJqcHbJ6dGPFN4kPX04apjavxP/3GAoYdHB9zd9WU/I?=
 =?us-ascii?Q?UBsm3EBFwQiSXvS7pH86h3Tze+G+N+eI74AI2O9dMb290fGkY+i4+Dtdi5If?=
 =?us-ascii?Q?JG0FGXzB1v7CfBB9FMen9KdxyycXOvmioeHOnLdeoSOwfm54RfbHmL7+AHHZ?=
 =?us-ascii?Q?iR4uaYKcsmis1Bry53TbTcpUEPtzNYseyWESGvC6Pl1/MOxcKyqu4+i+6hWf?=
 =?us-ascii?Q?QW+YqYZSEBdeh4ikLVpRFcGK46dLa3kxfS8pAvhw7Cu6+Vu030n/r0/WL1pg?=
 =?us-ascii?Q?2J58rTVvTwx/GmwCMvDyMid6hrayrVjzBLP2XfmPaiybcPQyS19ilQ4NowCn?=
 =?us-ascii?Q?FwV3RKpsSYZCPe/KJ3Bv/eGDRq4EuBhfWrqExtYLGUNIojtnl2cudIH0TG0K?=
 =?us-ascii?Q?vnELzhtfgyElU5WMMRZNHhqrxWHlCf58BNqPDUmo03npPb0VnWS+xgi7+nuz?=
 =?us-ascii?Q?CU7wICbQaGSh60c7Pd5ra0xlRcQj8ysU9zC6xEdRe3uPCiuxlVbr8N/z8U36?=
 =?us-ascii?Q?oh3mvYOQywbbX9LcilONv5ypeapbW5AmRez+T1yA/nuwrfvBHGn9VebKpz2n?=
 =?us-ascii?Q?O+TvZQnuaxJjr81ZDG0JEESRN6Q36aSFtKB59bUrsXxnl+t36jztBvC0+jxR?=
 =?us-ascii?Q?jCN4rSvZvhMUpMgwD/qPb6/LFmvIe1YWJGNVMtWfdGU+3Bjf5msiEl+OlRHf?=
 =?us-ascii?Q?VqotEx7cAl5SAO1EpEBHgLi9zIZJw2+EcHdZJlfq5jJJ6//ANsvhOKQfFwIv?=
 =?us-ascii?Q?oIpodAGp4c2SdPseSLaRsSOeHOKvHaahykGqCvgi/yyYZotlOZDxe8PF5WI7?=
 =?us-ascii?Q?RATUp0fb1+S8CquFc1hYoA3R1/YNVTxWckW7UBJir1YZQDM4U4ZJ6Yx2gwC3?=
 =?us-ascii?Q?2IMVRW/AdLS3V04cCWChn1EswAOKKCV0dapz0gbPa6DUG6jca/xCkqWp0vCE?=
 =?us-ascii?Q?m16X4So8W6VtKpgtC7DNQzFnyHm07RY5ZcGIk/okdY6qoOx3PQ3NXMTx2yfR?=
 =?us-ascii?Q?G5kytdR/GKmsnsbRnymvWNgq1SzF+TvL1+UUAs0/BEMaL81z7Vmc92XbRjK2?=
 =?us-ascii?Q?dw4IPum7FAB3Dr/8Q0Hzk1MbRLitwFM=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0fab2c6-32ee-433b-f37b-08df5dc78b10
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 11:59:33.0139 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q87Tm1MKJEvch7yX+qZmfIzhUBcJg0JlJlxsWs1rUUKtGjchMVij+/6XNnnNIEhRSxO6ce0S9+b23ojBM07wgD2U+1g+1Hxj3T2Ip4c0z7Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0501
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

An integer divisor cannot reach the baud rate when the UART clock is
not a multiple of 16 x baudrate: at 25 MHz, 115200 baud needs 13.56,
and the nearest divisor, 14, is 3.1% off.

The DesignWare APB UART can add a fraction through its Divisor Latch
Fraction (DLF) register. Add NS16550_DW_DLF to program it. The register
width is detected at probe, as Linux's 8250_dwlib does, and a UART
without DLF keeps the integer divisor.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
Changes in v2:
- Make the DLF support optional (NS16550_DW_DLF, default off) to avoid
  the SPL size growth

v1: https://lore.kernel.org/u-boot/20261209081023.3177481-1-joshua.yeong@starfivetech.com/

 drivers/serial/Kconfig   |  11 ++++
 drivers/serial/ns16550.c | 114 ++++++++++++++++++++++++++++++++++++++-
 include/ns16550.h        |   6 +++
 3 files changed, 129 insertions(+), 2 deletions(-)

diff --git a/drivers/serial/Kconfig b/drivers/serial/Kconfig
index ffc58d663ff..1d6cf13e09f 100644
--- a/drivers/serial/Kconfig
+++ b/drivers/serial/Kconfig
@@ -835,6 +835,17 @@ config NS16550_DYNAMIC
 	  UARTs in a system. This option avoids this problem at the cost of a
 	  slightly increased code size.
 
+config NS16550_DW_DLF
+	bool "Support the DesignWare fractional baud divisor"
+	depends on SYS_NS16550 && DM_SERIAL
+	help
+	  The DesignWare APB UART can add a fractional part to the baud
+	  divisor through its Divisor Latch Fraction (DLF) register. Enable
+	  this if the UART clock is not close to a multiple of 16 times the
+	  baud rate. The register is detected at probe time.
+
+	  This increases the code size in all phases. If unsure, say N.
+
 config SYS_NS16550_MEM32
 	bool "If memory-mapped, 32bit access is needed for ns16550 register access"
 	depends on SYS_NS16550
diff --git a/drivers/serial/ns16550.c b/drivers/serial/ns16550.c
index 10271f46aa6..edc3eeb229e 100644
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
@@ -182,6 +183,107 @@ static int ns16550_readb(struct ns16550 *port, int offset)
 		return serial_in_shift(addr, plat->reg_shift);
 }
 
+#if IS_ENABLED(CONFIG_NS16550_DW_DLF)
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
+static void ns16550_dw_detect_dlf(struct ns16550_plat *plat)
+{
+	if (plat->flags & NS16550_FLAG_DW)
+		plat->dlf_size = ns16550_dw_get_dlf_size(plat);
+}
+
+/* Program the fractional part; false if the UART has no DLF register */
+static bool ns16550_dw_setbrg(struct ns16550_plat *plat, int baudrate,
+			      int *divisor)
+{
+	unsigned int frac;
+
+	if (!plat->dlf_size)
+		return false;
+
+	*divisor = ns16550_dw_calc_divisor(plat->clock, baudrate,
+					   plat->dlf_size, &frac);
+	ns16550_dw_write(plat, DW_UART_DLF, frac);
+
+	return true;
+}
+#else
+static inline void ns16550_dw_detect_dlf(struct ns16550_plat *plat)
+{
+}
+
+static inline bool ns16550_dw_setbrg(struct ns16550_plat *plat, int baudrate,
+				     int *divisor)
+{
+	return false;
+}
+#endif /* CONFIG_NS16550_DW_DLF */
+
 static u32 ns16550_getfcr(struct ns16550 *port)
 {
 	struct ns16550_plat *plat = port->plat;
@@ -411,7 +513,9 @@ int ns16550_serial_setbrg(struct udevice *dev, int baudrate)
 	struct ns16550_plat *plat = com_port->plat;
 	int clock_divisor;
 
-	clock_divisor = ns16550_calc_divisor(com_port, plat->clock, baudrate);
+	if (!ns16550_dw_setbrg(plat, baudrate, &clock_divisor))
+		clock_divisor = ns16550_calc_divisor(com_port, plat->clock,
+						     baudrate);
 
 	ns16550_setbrg(com_port, clock_divisor);
 
@@ -519,6 +623,8 @@ int ns16550_serial_probe(struct udevice *dev)
 	com_port->plat = dev_get_plat(dev);
 	ns16550_init(com_port, -1);
 
+	ns16550_dw_detect_dlf(plat);
+
 	return 0;
 }
 
@@ -526,6 +632,7 @@ int ns16550_serial_probe(struct udevice *dev)
 enum {
 	PORT_NS16550 = 0,
 	PORT_JZ4780,
+	PORT_DW,
 };
 #endif
 
@@ -573,6 +680,9 @@ int ns16550_serial_of_to_plat(struct udevice *dev)
 	if (port_type == PORT_JZ4780)
 		plat->fcr |= UART_FCR_UME;
 
+	if (IS_ENABLED(CONFIG_NS16550_DW_DLF) && port_type == PORT_DW)
+		plat->flags |= NS16550_FLAG_DW;
+
 	return 0;
 }
 #endif
@@ -598,7 +708,7 @@ static const struct udevice_id ns16550_serial_ids[] = {
 	{ .compatible = "ns16550a",		.data = PORT_NS16550 },
 	{ .compatible = "ingenic,jz4780-uart",	.data = PORT_JZ4780  },
 	{ .compatible = "nvidia,tegra20-uart",	.data = PORT_NS16550 },
-	{ .compatible = "snps,dw-apb-uart",	.data = PORT_NS16550 },
+	{ .compatible = "snps,dw-apb-uart",	.data = PORT_DW },
 	{ .compatible = "intel,xscale-uart",	.data = PORT_NS16550 },
 	{}
 };
diff --git a/include/ns16550.h b/include/ns16550.h
index 5d9ff105411..4352b67a8e2 100644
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
+ *			detected at probe (0 if none); with NS16550_DW_DLF
  * @flags:		A few flags (enum ns16550_flags)
  * @bdf:		PCI slot/function (pci_dev_t)
  */
@@ -76,6 +79,9 @@ struct ns16550_plat {
 	int reg_offset;
 	int clock;
 	u32 fcr;
+#if IS_ENABLED(CONFIG_NS16550_DW_DLF)
+	u32 dlf_size;
+#endif
 	int flags;
 #if defined(CONFIG_PCI) && defined(CONFIG_SPL)
 	int bdf;
-- 
2.43.0

