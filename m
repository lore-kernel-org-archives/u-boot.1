Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D1F606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 19:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DXL+amwB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DC2B40CA9;
	Sat, 19 Dec 2026 19:12:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w16zhzbt7sCy; Sat, 19 Dec 2026 19:12:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5931E40CDE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797707570;
	b=rP7k+09mG/cu8MiwPUlJAk459UaUt27li7NW7JXWXhE3bLaT904AchmAp7ohO5S4YejC
	 W5EMy8uFyF8jbIrTgXt+4wUs7vVr6s7XZx6z1skXkZFdcVhHQjmnl6b930OW8B9RnIP2S
	 A+rgI1hZVquEwzG6/HlAs3fn5Y3oPYZ4/rTP38yO/nfXr4o8k+ew2NZWkNcCAjkYBV5Zv
	 Y7YegaUt5jcefvDtfMIjk9rSEttqqMcYG3OQ2kZ+lE1p4+dpoA1hkqPHvi1JmUny8cnH2
	 5xOWX5WH0l6L2hhOCEHKnM5Txp+GzFf4tjukO4w+4TYLFh6OswznV2C4/ox6tOPqC+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797707570;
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
	bh=EOTWTJ++G0NWdW3A5lOnxPShDPl4XqG764GIVAHRzGg=;
	b=rSz6SkLzonQhcbzAEv55bcGn/G3ybFqaAwj56XI6UjXP7A6VB6SLzvOTrYxOBPo/voRy
	 Z3BO+CYmXkPol5nUCm+yFYodNqHastQMJHHRPqr0GBCDA/YJSD1bpZeaObwCCVec0ZwTT
	 nWvTFIse/ye0mdQZHSsLQzOypf/2QlnZkdgufXihYHQJeNXv5uEgiyf449EtkaVJrRxBy
	 fvW2z+EUgfPOCtqic3+ftBQ6b71NcLpGbfPXYIzrtSFnSMem3KfXrTyxPEIjOJicHHNUx
	 b0mHbBwB7cPO75DjUTHfvwfcp1kdrhjYQnJMdgJjrUsZsv3J0Jn0uALrT9eQAozZDLw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797707570;
	bh=EOTWTJ++G0NWdW3A5lOnxPShDPl4XqG764GIVAHRzGg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DXL+amwBiwFWs933OSZI/NBis3pgDJf5bdWQPs+FsqQZD5LGD7yA6hPcyWvwYRDMV
	 RVWCjKZ9HB+piuUi982SIwicQC07QjtObsQ2SacQpz7X2BiEJsj0+eJizajPSEO3rW
	 U2M2dbrTuTqtR26Xvk8pkvDaBMUkMwVAtxM6qO2YAxMYLAbJoDoVJTUOaNIm4Sd3i7
	 hGb3oToVgGwcMGwAMYgExvU/UtdjOXz5ZVeikXj0OIl2uDpubZCrsGTM3gd6CPJpoq
	 E1Xb1iehNiTw+qvdQW/G+kiQHIu4E24XlHHH3CvTpB0Jw5hyHxVU6IWFEQra2gA2vA
	 xpX6IffaULi3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5931E40CDE;
	Sat, 19 Dec 2026 19:12:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A078349C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EFDBC81E64
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k_R4CPanfc00 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 19:12:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1C83481E62
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::722"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::722;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20722.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::722])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1C83481E62
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:32 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0520.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 19:12:23 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 19:12:23 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, leo.liang@sifive.com, tim609@andestech.com,
 me@ziyao.cc, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 09/11] board: starfive: Add the StarFive JHB100 board
Date: Sun, 20 Dec 2026 03:11:56 +0800
Message-ID: <20261219191158.2358549-10-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: f963b6c0-cadf-4dae-eb33-08df5e040343
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|52116014|376014|1800799024|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261022115727099003|261022075727099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: fYkiBZlE/XpW7z/IUHso0kIFD4J9mz9DhXr7bTBVpH3AKq7FhI/PHzrXv5S4ShxH7f2+rn5rlHA3iv5f0xC0NBGxt9Epe+cc7ruZZMqmDd0WkFSV4FSegIKTr0ftZrCgQZ2pFjBFiO2C7XWT7jY3DCUImx28QcswnXDZ5+09l0plmZQ/Pyw3mJP8VRv7CWbsEEwrpTtqt3dsUq5vyTj9+JBPzfKrGxq+s28KzIWrFPC5WwqhZR380dwswnvr5bkm41mchf6PkO7RT1Tk0w55v3IWxuWVuH9ElP/T8PJmeYd4ODGDQKbT8OKlEwgSgIBH/HbjbhJWgNw1gEWbGQlV2rNdcj8+ottuR7YsNeQ0pG28DuTqPJbsNQxj8w/nuHWj3n1tz64Xt4NTzdUX3zJ3j3175Tp4Rb7+5DFfUmj73N37vIYw9KAk8p9414kDyXevuinjLnQXGpjzcAyGjeoO41FZ5IbYs+C/+Hmqu8TeiyRsL3XhW4VtNigK1j5udYZfvlT77VIOnjCcFSU4CMMAouqECn45B5KyWt5Bw2SRRwhvtOfS45CmK8ZbxYbS0+jw
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021121427099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?r99AYeUmA6TkpxfI6ZWCpn9dmJoPXAXImIoCU2VTwBRsmxvachaQhmQ27Ydk?=
 =?us-ascii?Q?fV2p2qOz0S+0t9GC3d0CCd8W/Fpdd3CNAnP460+kajfoi/IJgJbn5v2oFYdR?=
 =?us-ascii?Q?+1RLVLxBbWb3PcG7YJ/nk9pPdJudhuzZt7D30UOAs5OZG6ABLubmkOL5UDSw?=
 =?us-ascii?Q?Q0kgrEi/8By021ujgSFR5ebY5ZmEuWvw9dvN9Z3Vfxa99PG7xMl4VnXTAMSA?=
 =?us-ascii?Q?r4cGsX8zo9x4Atrr/CGHDZceeTv/EKTAo7Wpsinz8+9v9N9I/yXWRPM1Xt/D?=
 =?us-ascii?Q?L6gUqkm2uLc8bWpld+mgM+XLR0QUNlAxr+BXL06sdPIeaOgxYFpukbRgmnqb?=
 =?us-ascii?Q?Rtw8iVICGj5RteW+rtd5BimmuGO7hTeS/6o5hDOBKjNg2KSIlxs/AK/R/eEu?=
 =?us-ascii?Q?yH2AXBYnjqqgb9XCwaCpnmA4L3Cnx3XaLJ6cSxcDffpynMvm2I/NSzbnf/zx?=
 =?us-ascii?Q?8/ijUSEApp5J7+7xHjub2MzxKNGfvAlMUzs5djjwAqHKXjI2jVWMYgOCELcN?=
 =?us-ascii?Q?rDb71dejzCZqLrbaKU6QNkllz5+FRlj2P+Y2X8w2Q7E1jTL16Ktjq/LDbbSG?=
 =?us-ascii?Q?+Mgqp/o+UxqFHgcSiXJqULb5KHnYBdHU6g7/oPHW3gyVE68ZSmRAFg/Wi7Gp?=
 =?us-ascii?Q?YOaDaonFiojsSc7291AY61eA6xhmW9IDLkAJgrF6qceipoQl8DNtAlDhWB3x?=
 =?us-ascii?Q?OyWiXX3ufqlFx+K43f14ySoVTA2PhvX1QAry/fj/0SyLfaFLkfh/hima5pnG?=
 =?us-ascii?Q?QOK3dPt1U3C3rncwNbXdS6AEoK5d19judAtaJ5PIH6DQ+DUR4vxUdMSqz+Qt?=
 =?us-ascii?Q?hqQ0YyZs7qjTe7xxPf8wmV08XOmtS0Ghf59p5mw66/kZLoYmLaLpcHEwKi6b?=
 =?us-ascii?Q?YyKMkUjqeHhrkdz4Bq4NMraSGHh9JRKAzL8ImhVJUCAP97QjeT86PErO3544?=
 =?us-ascii?Q?Tz0QirvhRDPBvs3b5bc9n1b0zB9GO6/HTXbawKwXfwNHuHgPngaKBrOWcg8D?=
 =?us-ascii?Q?SXCUFsaH5Lsq3wk5NV6by2qcdIIQ1s+tC0oxs3o/5InPeb7LYhN7gesOHhkx?=
 =?us-ascii?Q?YP9aVP+RKvzkIugf8G0EB576JjL8sd8/qMp/AMEyi9Bqj7KRGkQbN63c33VK?=
 =?us-ascii?Q?9hAvD85GHKP+ycLZS7RKPNZ2toCx+gKKtZ82qu6i1XUluGPZGw+lCaPvLyIW?=
 =?us-ascii?Q?bYFPPNqajuYzJGPz/X1RP97QUbX+12+KUYN9oxfKTTozS0nI9NMbdLg9v5ju?=
 =?us-ascii?Q?TQIE37x64lz1xaDWUVZiP+f3M42L5VE6k7GcUOyKcjy0Rho5DXc4vGR458Ti?=
 =?us-ascii?Q?7Uhth+to1SZoVA1Ko1emcx8/AS6oSNUbaNCwWHEBDqPVGlys78AxRC5FJYJM?=
 =?us-ascii?Q?NErhCXjLYJVWh2LWGy6+78OT4roLO2W7TrQHBU6GJ17mETWPsRaeHDJysofn?=
 =?us-ascii?Q?+5JgDli48seaj+ES1czgYoClhVDZk5ceLdzje9VGmOYUi63QHDeSuh5pgO/K?=
 =?us-ascii?Q?KUhjMXVF09tC2mvJZXWG1kp4e3IVe/8KY9SkOeudAocAzB+B5wWRlMVFBwun?=
 =?us-ascii?Q?Etu6EW0DYLojuL9ldY76TS/dqtLpUCFjxQcrvvhqMZ7BKTlAUej87IzH298a?=
 =?us-ascii?Q?R+9KsqvYUBrT0nTh3SSrTouUdMebG6yH1pMkeK2H+KIJQ1TxFm/IbkAliV1H?=
 =?us-ascii?Q?s4sIpzBProwQ2H/qKPbhWGOzgS4xsPHcuUUrdNPSbI0H4LlPVHn4HyLHcKgt?=
 =?us-ascii?Q?peK9t7TFPxZYHRK5wzi0WVUPyzV/la0=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f963b6c0-cadf-4dae-eb33-08df5e040343
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 19:12:23.9211 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XmnhMhQHWUzG7v1T0WzmmuiX4zgXuVpMdEi9SrPDmxtsLbSShUsG5aS03O0J00o5HsFEZfXWJGl+a9ZuJvO1QGZG1djUWlS/wbGN3cV/6ec=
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

Add the JHB100 board code. SPL ungates the CPUSS main clock, powers up
host subsystem 0 and reports the boot device read from the boot
straps. U-Boot proper sets the bootdev variable and the reset_event
boot argument.

spl_board_init() is empty until a boot from storage gives it work.
Select ARCH_EARLY_INIT_R, which binds the SBI system reset driver.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 arch/riscv/cpu/jhb100/Kconfig           |  1 +
 board/starfive/jhb100/Makefile          |  9 ++++
 board/starfive/jhb100/board.c           | 31 ++++++++++++
 board/starfive/jhb100/spl.c             | 65 +++++++++++++++++++++++++
 board/starfive/jhb100/starfive-jhb100.c | 49 +++++++++++++++++++
 5 files changed, 155 insertions(+)
 create mode 100644 board/starfive/jhb100/Makefile
 create mode 100644 board/starfive/jhb100/board.c
 create mode 100644 board/starfive/jhb100/spl.c
 create mode 100644 board/starfive/jhb100/starfive-jhb100.c

diff --git a/arch/riscv/cpu/jhb100/Kconfig b/arch/riscv/cpu/jhb100/Kconfig
index 5740fd10799..69f86ada832 100644
--- a/arch/riscv/cpu/jhb100/Kconfig
+++ b/arch/riscv/cpu/jhb100/Kconfig
@@ -6,6 +6,7 @@
 
 config STARFIVE_JHB100
 	bool
+	select ARCH_EARLY_INIT_R
 	select SUPPORT_SPL
 	select RAM
 	select SPL_RAM if SPL
diff --git a/board/starfive/jhb100/Makefile b/board/starfive/jhb100/Makefile
new file mode 100644
index 00000000000..04ed9cd36c3
--- /dev/null
+++ b/board/starfive/jhb100/Makefile
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Copyright (c) 2026 StarFive Technology Co., Ltd.
+# Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+# Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+
+obj-y += board.o
+obj-y += starfive-jhb100.o
+obj-$(CONFIG_SPL_BUILD) += spl.o
diff --git a/board/starfive/jhb100/board.c b/board/starfive/jhb100/board.c
new file mode 100644
index 00000000000..070ccdd1611
--- /dev/null
+++ b/board/starfive/jhb100/board.c
@@ -0,0 +1,31 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <log.h>
+#include <spl.h>
+#include <asm/arch/boot_src.h>
+
+u32 jhb100_get_boot_device(void)
+{
+	int boot_mode = GET_BOOT_SRC;
+
+	switch (boot_mode) {
+	case BOOT_SRC_SFC:
+		return BOOT_DEVICE_SPI;
+	case BOOT_SRC_EMMC:
+		return BOOT_DEVICE_MMC1;
+	case BOOT_SRC_UART:
+		return BOOT_DEVICE_UART;
+	case BOOT_SRC_AUTO_DETECT:
+		return BOOT_DEVICE_RAM;
+	case HARD_SELECT_BOOT_SRC_RAM:
+		return BOOT_DEVICE_RAM;
+	default:
+		debug("Unsupported boot device 0x%x but trying MMC1\n", boot_mode);
+		return BOOT_DEVICE_NOR;
+	}
+}
diff --git a/board/starfive/jhb100/spl.c b/board/starfive/jhb100/spl.c
new file mode 100644
index 00000000000..26eda06b321
--- /dev/null
+++ b/board/starfive/jhb100/spl.c
@@ -0,0 +1,65 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <image.h>
+#include <spl.h>
+#include <stdio.h>
+#include <asm/io.h>
+#include <asm/arch/boot_src.h>
+#include <asm/arch/spl.h>
+#include <asm/arch/starfive_pcu.h>
+#include <linux/bitops.h>
+
+/* CPUSS_SECURE_CRG */
+#define JHB100_CPUSS_SECURE_CRG_ADDR		0x14142000UL
+#define JHB100_MAIN_ICG_EN_INT_CTRL_OFFSET	0x60
+#define JHB100_MAIN_CLK_ENABLE			BIT(31)
+
+static void jhb100_plat_init(void)
+{
+	void *addr;
+
+	/*
+	 * CPUSS Secure CRG is now in PMP region. Enable main_icg clock during
+	 * SPL init to ensure Linux can boot successfully to the console in
+	 * emulator environment
+	 */
+	addr = (void *)(JHB100_CPUSS_SECURE_CRG_ADDR + JHB100_MAIN_ICG_EN_INT_CTRL_OFFSET);
+	writel(JHB100_MAIN_CLK_ENABLE, addr);
+}
+
+static void subsys_init(void)
+{
+	int ret;
+
+	ret = starfive_pcu_set_pwr_mode(PCU_HOSTSS_I0, PM_ON);
+	if (ret)
+		printf("Failed to power up HOSTSS_i0: %d\n", ret);
+}
+
+int spl_board_init_f(void)
+{
+	jhb100_plat_init();
+	subsys_init();
+	spl_soc_init();
+
+	return 0;
+}
+
+void spl_board_init(void)
+{
+}
+
+u32 spl_boot_device(void)
+{
+	return jhb100_get_boot_device();
+}
+
+struct legacy_img_hdr *spl_get_load_buffer(ssize_t offset, size_t size)
+{
+	return (struct legacy_img_hdr *)(STARFIVE_SPL_BOOT_LOAD_ADDR);
+}
diff --git a/board/starfive/jhb100/starfive-jhb100.c b/board/starfive/jhb100/starfive-jhb100.c
new file mode 100644
index 00000000000..1898c2639c3
--- /dev/null
+++ b/board/starfive/jhb100/starfive-jhb100.c
@@ -0,0 +1,49 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <env.h>
+#include <init.h>
+#include <spl.h>
+#include <asm/arch/boot_env.h>
+#include <asm/arch/boot_src.h>
+#include <asm/arch/starfive_reset.h>
+
+static void env_get_boot_dev(void)
+{
+	switch (jhb100_get_boot_device()) {
+	case BOOT_DEVICE_SPI:
+		env_set("bootdev", "spi");
+		break;
+	case BOOT_DEVICE_MMC1:
+		env_set("mmcdev", "0");
+		env_set("bootdev", "mmc1");
+		break;
+	case BOOT_DEVICE_UART:
+		env_set("bootdev", "uart");
+		break;
+	case BOOT_DEVICE_RAM:
+		env_set("bootdev", "ram");
+		break;
+	default:
+		env_set("bootdev", "uart");
+		break;
+	}
+}
+
+static void env_add_bootarg_reset_event(void)
+{
+	env_filter_add_bootarg(starfive_get_reset_event, "reset_event=", NULL);
+}
+
+int board_late_init(void)
+{
+	env_get_boot_dev();
+	/* Add or replace reset_event argument to bootargs */
+	env_add_bootarg_reset_event();
+
+	return 0;
+}
-- 
2.43.0

