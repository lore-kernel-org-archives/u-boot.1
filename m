Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C38606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dxMAkBed
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E456410B1;
	Fri, 18 Dec 2026 11:04:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O4VvmM9J53lr; Fri, 18 Dec 2026 11:04:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7E7A140C65
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797591850;
	b=JQaBot1mLxJHcHK10fe+hIjdjYreTT30XFegNQZ4jLM149Mbt17J9TmHgOyAafeBFWR+
	 RjwvFvJDEg2SJtIaYNn36J3eS3sz/uV6W1sP07cBd/3VAKZYtJ4Lqx3nW/g6t/nUWzfHy
	 20UYvIBxt4wl05ojtSKf9QC3d6qxC7h4Qb/3i8vZuAbuqLfz/t/iWHMED5rDSM+otFmAj
	 ocDK+oIcTw0giPwY1hX2KwHDy4+lay9CJylrS/VBYZLu5+HThdT+UwCe0RiRZ8It0P+1c
	 GRDwbBAZ8YsAaiBJVjaci2gySFNgf13hLLvnwfvnaNzDKAmGdOH4s0aCY9THCyHZbAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797591850;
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
	bh=RcwSiveCqvqHeGO1wsYnO2I2mdpeN/XSTM8K7euAQ5M=;
	b=IVI1pCKAt/46759IVkpRlqIzaos4nEKpKD+X6ejXGy7pgMGqh0z0BmP1Au57xeWZNEOx
	 3TNNoMeXErLbxdxGHOkJno+cCtIK1TBaBqtLO3EnuUTsMDJAoXvSXOUv01KMtVEsn38fX
	 25BwlKQkAZaga7MvxUQWNH3D4JGyc3myNfbOpK3FXc6ZiFU2Qohsfz0nJldGbEhz6Dl8K
	 3eXxQtiQafALqRuYR+Mt3bZ9VvjkyrPo4fpcC2/8neT32bNdkiI1RoTbkRUA9BudpkCk6
	 a9Eq/iP5DgNaxAo8sN1cMqom9CWn+7gis1BEbxZFDRVKw4HfEE6Zhy7BfIM79dTfwTg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797591850;
	bh=RcwSiveCqvqHeGO1wsYnO2I2mdpeN/XSTM8K7euAQ5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dxMAkBedolRNJzhgAzsxdtWryVbu8ib7jBh1NH5MT60bItbFw3039QMPQOvvTVhml
	 196momVEm79mLmyONlTprkliyTvCx5HjplzGpSyu7sCpPy6a2vWR5lWTdnl2CJ5qcb
	 cuzvwMf8juCN7QhHqWyH+Cj98uPii5L1+3aN8+BebkUehXgkECI9kuqmg8ZjZtIzM3
	 Lt3B8unP3CVH1lzrMeQB+29U1hg5Cm2JiKH2Uwc91JeJa7R4SZdI0am2K7m3zfuDE+
	 FgXNtO2lPwKL1qQjcWLF1/w4D6/6x/Bgu4DFdvYGIjhdv1GmiFeUt4lFspPMc7/k+k
	 jSs/v9U7qJwnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7E7A140C65;
	Fri, 18 Dec 2026 11:04:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A616C763
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 98331402F5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cB0spR810055 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:04:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7EA9640662
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70c;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070c.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7EA9640662
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:06 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0760.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:18::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Fri, 18 Dec
 2026 11:03:54 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 11:03:54 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 lukma@nabladev.com, neil.armstrong@linaro.org,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 2/5] reset: starfive: Rename RESET_JH7110 to
 RESET_STARFIVE_JH7110
Date: Fri, 18 Dec 2026 19:03:29 +0800
Message-ID: <20261218110333.2106662-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218110333.2106662-1-joshua.yeong@starfivetech.com>
References: <20261218110333.2106662-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0025.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::7) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0760:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ac9273e-eb3e-4cdf-e244-08df5cf69b31
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|56012099006|261009223027099003|261102123227099003|261021123027099003|261021121427099003|22082099003|18002099003|6133799003|261026121527099003;
X-Microsoft-Antispam-Message-Info: EV3c5Qo5LjfyFJvCKea5UcvbN490+LJINAGoNxJJcCOHEx7lk1wl3e8sVI48/9ysXJC/mYw+m62eZ7eqKAj+LP17FiRRjBBZtgM6NuEwxUHLtQ10dZtjoAIEuk+IOuizOxp62a5m+CYQHRa7mwvEieoboRob+eBXwncPD6Me4ENf+2OM5viNbSgrjQ44nODVOFK/nP3W/FzB9l51mp0fUSwd+OBDBaqstvYSXjpwOlvX4x60feFEgQ9HRchiPfXkDWsbNOA2u2kIAo+5g4w/T37mVMHHG5GY1WOHuP9XEUSJSdqB++Sn967Ees2INjZsrr3FMStL5fzGCsqZsZ6eXTcamNzVP/cnB0NoKAIVwHpG4sksd5IhtLrJPDbRzsodpVqTulPSyx6KxFIzqLVQ5X1tGk14PYfcZhm98b9RWnKuk5H4FELlNccgLYTwsfBS3ckQT1nW2AcKwvxykQ3std1TbLHdFVeH47qX0/ub51EiZseGhVgnUTL0K3BmbfwFECfhJBctIWspjcYrx4dw5LC3/XZuHwIzMSz+Z0v8W8bHYXZ7PdFsrSnD0vviW8za
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(56012099006)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(6133799003)(261026121527099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cHrk1/fEs/H5su7V6MNroZjJ6KlLbN/4G73Rq2MQ1xaADMVC7hQvYG5EAwe+?=
 =?us-ascii?Q?fRA5J+i4NiN4echen5ULYO/RS2q/n1lTM5eeofQ1kvWNfxiSAWpvrTO0IOir?=
 =?us-ascii?Q?LKm8eofrS32npd9v2ePbQHoz+BYRTnEDsmKpP6vHwczkh5ATwslG5oSmIpOP?=
 =?us-ascii?Q?afW0tF+iGPWbvUejs14d7g/IECKdPrDI80R7e3oHto/OZopkmyw+SghY0rgq?=
 =?us-ascii?Q?7yClcG/J6sqFzB2G5VNZZTVDSP5tctQrJ897x+RvOWMrIMO8tq7/C8kjKu6n?=
 =?us-ascii?Q?FnlomO3/tofdcW7UQDFtd2NBLQSEHYaolk7TeqVKuq1JuCXPkgrfQHGQ3ZHm?=
 =?us-ascii?Q?i/aFDXAsxFNhB34kuXPS3tC04KQPLnVDOQUWWnONrSvi/V/sbQ0J9Qygs9TU?=
 =?us-ascii?Q?41hza6isy3vh2LmGJeCdJKSH3hMiaCO7tK6Z3Lt+vTNqaLAq7R7LjVZYxny3?=
 =?us-ascii?Q?xrvLMfUSe5Ooe96LQEZSb6JJi+Jx2PvBRHzbKjY8vprHVDqZZBPMoCS6pzno?=
 =?us-ascii?Q?m4kbJfLTvhHWzbBUCAfXvj7913XhJMJrcMOD2zeNJKpt9XMHOClsmtNZw+aj?=
 =?us-ascii?Q?G5sAeEYayTWbAtPm+sNsZtrXHhcNSlJSGE2Y8EqU/DJ0Oougl0lwGCLQCFnR?=
 =?us-ascii?Q?sd8Jk5+nryPg0vqPTgwBffb5s1cY5JdoT92XRUFZs3h9xeYyDEZOFLIiWYkd?=
 =?us-ascii?Q?gmTFKVjVNbeK09vxQZyndYATWhNAtoMTAlkNLFP0K7P+JWPDrfPVw/bhyhiu?=
 =?us-ascii?Q?VziGXwxSmyHIn2I3TdiH6L9HKCisuvj6/fUPjCh8g6NPexUMQ1kQBPgyyxu/?=
 =?us-ascii?Q?Oaw6HCXEAfI/M9DwllliLCkBcyczfFwUIGK9I3nnY5Qw4OJC46PnanF1mo7Q?=
 =?us-ascii?Q?7WxTFtUxyjtZwhowpA3YuAixozRKuE2A9NgOMxLf4ZO1z4njWfCAMYLspeBN?=
 =?us-ascii?Q?27DOl4iF5blAIjIMkHzWVeX7WG5rulZuv1L89SrI27x5cu1WgbT2UWwXShZW?=
 =?us-ascii?Q?piyGptWuiFlgC8rRBepkE3x+B7eUhy+yiZRNsDY+3nEe4rFyfV+ti8EPmRdt?=
 =?us-ascii?Q?WQk9gBgpSFqjkPh4RGmAS6B6hbDJgi1qPz/xjGE+i8ctvXpjBC2Xj+EZAOpS?=
 =?us-ascii?Q?Ni5sp+pqyw/NlU04lDaFyUzr8USa2kqPXf4TsFL+zOBcdoY2Od4sM7KwLpEu?=
 =?us-ascii?Q?XtNio0fCdz/SckmM2i7XBEHo+jTi2pRON0V0NT6AdkQlw0GxamanlmS9TxU6?=
 =?us-ascii?Q?G8yXMv/ge4nmuuy8das+zOD7mWFNfJxs6utjDG3/6Qr3QC0BzH7FgAH0Qj79?=
 =?us-ascii?Q?xiraqXn8aC0PrdseOWeNiSI2TM/NP6A1RuOfgDONS3c4SN+3+R6NJtUN8AQe?=
 =?us-ascii?Q?bcjg60RuwE18iugNbfgBDnDIHjmuo0/oaNr9k1kzTghbAGnetRroN12XEsks?=
 =?us-ascii?Q?I50B1shMjr3W4kLxpCZfYSnmKQ8eAfadX3CRxxb6cvsaYB92v2AygaNDflIH?=
 =?us-ascii?Q?yoyJ7Ncq/5QUGVLWRoZeHxdon+v4qO81GUqTwKnP44ftLlu9nrlMRwMe7VMY?=
 =?us-ascii?Q?ntLPZmAPdPYK39OvhjgCfEuL3PxM6UimRLWuPU+Mq4k2rjz7yv+tGRp+GkAE?=
 =?us-ascii?Q?Xxl8lxJVCi5DaFQOatdY+y3t1cp7PTpdcf6SHXlw2P8O41+3RERYJcmd6hlN?=
 =?us-ascii?Q?Dsi/hC11kVIXZrwqkvmaP8063pCQ/xVE0WfGvnq+SyrSPDUcybRhB5w82cfu?=
 =?us-ascii?Q?kyH6C0r24+ao0BwaEDm9MLB+z+J96VI=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ac9273e-eb3e-4cdf-e244-08df5cf69b31
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:03:54.7834 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kuJb7xjuY44XiJ1KASMCU7LM60UEEZdp0wcHPKzo/IgPltZtNuT7LoYHENuJEHpSvPn+zv/iiqNv01jNuRPR9Pm0P4Zj0X/q8+frUbKmMZc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0760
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

The upcoming StarFive JHB100 reset driver uses RESET_STARFIVE_JHB100.
Rename RESET_JH7110 and SPL_RESET_JH7110 to carry the vendor name as
well, like CLK_STARFIVE_JH7110 and the JH7110 reset symbol in Linux.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 arch/riscv/cpu/jh7110/Kconfig | 2 +-
 drivers/pci/Kconfig           | 2 +-
 drivers/reset/Kconfig         | 4 ++--
 drivers/reset/Makefile        | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/cpu/jh7110/Kconfig b/arch/riscv/cpu/jh7110/Kconfig
index 0f481388d42..fb1ff9eb444 100644
--- a/arch/riscv/cpu/jh7110/Kconfig
+++ b/arch/riscv/cpu/jh7110/Kconfig
@@ -9,7 +9,7 @@ config STARFIVE_JH7110
 	select CPU
 	select CPU_RISCV
 	select RAM
-	select RESET_JH7110
+	select RESET_STARFIVE_JH7110
 	select SUPPORT_SPL
 	select SPL_RAM if SPL
 	select SPL_STARFIVE_DDR
diff --git a/drivers/pci/Kconfig b/drivers/pci/Kconfig
index 281e6dac029..3060ea746b3 100644
--- a/drivers/pci/Kconfig
+++ b/drivers/pci/Kconfig
@@ -452,7 +452,7 @@ config PCIE_STARFIVE_JH7110
 	select PCIE_PLDA_COMMON
 	imply STARFIVE_JH7110
 	imply CLK_STARFIVE_JH7110
-	imply RESET_JH7110
+	imply RESET_STARFIVE_JH7110
 	help
 	  Say Y here if you want to enable PLDA XpressRich PCIe controller
 	  support on StarFive JH7110 SoC.
diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index db764ed5ace..abcd1575cac 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -207,7 +207,7 @@ config RESET_SIFIVE
 	  different hw blocks like DDR, gemgxl. With this driver we leverage
 	  U-Boot's reset framework to reset these hardware blocks.
 
-config RESET_JH7110
+config RESET_STARFIVE_JH7110
 	bool "Reset driver for StarFive JH7110 SoC"
 	depends on DM_RESET && STARFIVE_JH7110
 	default y
@@ -215,7 +215,7 @@ config RESET_JH7110
 	  Support for reset controller on StarFive
 	  JH7110 SoCs.
 
-config SPL_RESET_JH7110
+config SPL_RESET_STARFIVE_JH7110
 	bool "SPL Reset driver for StarFive JH7110 SoC"
 	depends on SPL && STARFIVE_JH7110
 	default y
diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
index 384f4336331..356f7fa2c5e 100644
--- a/drivers/reset/Makefile
+++ b/drivers/reset/Makefile
@@ -35,7 +35,7 @@ obj-$(CONFIG_RESET_SCMI) += reset-scmi.o
 obj-$(CONFIG_RESET_ZYNQMP) += reset-zynqmp.o
 obj-$(CONFIG_RESET_DRA7) += reset-dra7.o
 obj-$(CONFIG_RESET_AT91) += reset-at91.o
-obj-$(CONFIG_$(PHASE_)RESET_JH7110) += reset-jh7110.o
+obj-$(CONFIG_$(PHASE_)RESET_STARFIVE_JH7110) += reset-jh7110.o
 obj-$(CONFIG_RESET_RZG2L_USBPHY_CTRL) += reset-rzg2l-usbphy-ctrl.o
 obj-$(CONFIG_CLK_SPACEMIT_K1) += spacemit/
 
-- 
2.43.0

