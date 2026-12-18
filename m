Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48574606A33B
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rRKGeUna
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 322F3410A8;
	Fri, 18 Dec 2026 11:04:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BeS7WZyFgNLe; Fri, 18 Dec 2026 11:04:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1AA8F410CB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797591857;
	b=CwLUmmCp87O0ix1tAVR2MvZ1EbDCSu2Cz7syzVZN1f591x4abZJ5Jj8Vz8duKqsnVG4v
	 t0Rtt1Qf353dXk4JTG62NxSKvlHcM0w25IQo2dzJvtvZT/tm6IJpwE4DtfK2IHjL2AY/z
	 kryhhzXh81rpQajh0vPBzvMVEjoyu0vcsZEyeTP0LWADRvQaFUHSjWnxKC+kIjNRxW8gd
	 pS2k3UO1lD77VaWcgzrXbPzY9pSWH1GEiO5ey5wDVyugAkd0AXFYAwbw0psSNwoZzr4t7
	 jeIOhoSAqa/ba6h3vQ0HjVAp4jHhodeu+y/fvUDBmDOw6dw+xtkUwhvxjrXv6JwGPmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797591857;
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
	bh=2sPKuGXLtcncgtgpLq8Sm5fRfcwyZ20f0zA3KR4SnGA=;
	b=ajVHhPClcXLBSqEuxqREmavCxUx+vQAlXevjoCTXyqXr0zckzUmsHLKuX3EAHVBST2o5
	 6FphqsNP//BxpQ0T1kw0vMAch/nV2Qd2It0JzM/jqB1VVdPLa5dgoB+7BPDBlckJWEPL1
	 kLWN58/QeCxtckvpmMnARKPCxVT1sv3jbltbKTTnr49h9FzE1k+GBiP3JpkXpbqd0lAiR
	 DxxLwxyCaJ8R/IgdksYpYuNwQiG858bZqb1ZApm2g/ZoOc0V1QaukUivZRnm7LWpZE3wD
	 F/tXrTappuAviHG1pEOYRqnWiqGp4OvI7iapP6OFGnMLwC9EkBOq8CpIsldMlTMp6aA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797591857;
	bh=2sPKuGXLtcncgtgpLq8Sm5fRfcwyZ20f0zA3KR4SnGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rRKGeUnakEXhyt0auL3HvWyUqz4d0YYDGMtpMNrEd0JcxdU/CJ1VdotY86hAfF43Z
	 rPMy1BIlT24pKSzRw1coCb2a2ekJRVFZplA9HGuQVQnMZDXC43ubUQZgb3LlfzxkK5
	 AyDY05UICS5fl47zabtOLGk97KIYDRoebfm1bEK94rCvnYIH4NfU2dLn95lBQC1fYG
	 +vpXWAx1MaDEsRP6Hu1wULGor3HPK+vNFc8Udgi9Uyr3P4XTJGz3N3BhYF1pVw0H0z
	 6jsxlpRVVsZsfMKGBcNkgKxyvSqesoZBJoO6KxxXiaJX1Ij3d79dSl9Q+sDf7WRae+
	 IfhYVpeKKcklg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1AA8F410CB;
	Fri, 18 Dec 2026 11:04:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 96ABAD3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 94178402F5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G9mYHn8rEPkJ for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:04:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DB0F040128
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
 by smtp2.osuosl.org (Postfix) with ESMTPS id DB0F040128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:08 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0760.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:18::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Fri, 18 Dec
 2026 11:04:00 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 11:04:00 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 lukma@nabladev.com, neil.armstrong@linaro.org,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 4/5] clk: starfive: Rename clk.h to clk-jh7110.h
Date: Fri, 18 Dec 2026 19:03:31 +0800
Message-ID: <20261218110333.2106662-5-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: b723cdb6-e3e5-4d35-4bcf-08df5cf69ea1
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|56012099006|261009223027099003|261102123227099003|261021123027099003|261021121427099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: wzuoE/5dOwEmm8aHG70wLGYP6npVdV4nlTeukxl9p7lDQDf8iGtGvk08gRNgBb6e1Kml61UekJ2e3kmacNPB6MESge7LVGx8gjqYn0sWzZ3Hw/BNdedpwTuG+rPcKMBRBm7hbaqv7NKA/3p/niDDUbypz14NZgE20jAB9Ic1Xqfvwo4p4ben/DgC9oNaBwJIHyGEFuQycU5OmWD4M7Yg76SMTipoGaGLUqj4oiuHBcBsXyFduXlOWeE4rdiqAtQS3y7CG67vHA6FfRFd2tovouLjoc1XN1ZtxZqbgTC590vzifFU7uyTGx33PMakTAh+1zyxSktc2m8+yHFDhY3yEieGMsAcAwSFeeTOuqhImA14/G0rq4xZD2Qle7VLXPjU3SftuXKFU8r3iSVdT/OzztnxKp79A5AP3SzuXrhkDNkuTzq7JCeyr3YpIhL4Da2f/E91/xYHmF3uaEV3BsFcK31PAKzGiZ0+hnfATFw6IMUqCFPwLlQtGUMvOXZfvpYpkmgSBbaH2cK/Rc7pX17XTaCdbOMXLTUcbevgsiNpbLRfJhAVLgJxuoj8rYZUdiuk
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(56012099006)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?O0DjcuW0e0QpegUJodWNCG72HWDZSSYcLbvH4LqeBbrHcgYJcGVJhbSJBZbh?=
 =?us-ascii?Q?avujp/BWyS0VfpJ2z7qgQ+66bvG7RAtgX6Q2yqVbwt8kX3dd9ovPx4v5w2Y5?=
 =?us-ascii?Q?FdhLYSmy7Dt8XHhSueVdimLtbKuWCgrRDC69f7sX++NwF4SM32ghQ1fYy+/I?=
 =?us-ascii?Q?1jg0zB/xmnY1ab+tzsspPe9sF+uF4zGzpbzEAQsf6IeF8mweMw+s999fyoK8?=
 =?us-ascii?Q?CyxKY7dgiIPldsNPIDcHZoXvFg2bYZLlh2Z7UEKhKWmw09ScKMHivEcWm+Sp?=
 =?us-ascii?Q?HDW7DDa6JKCWQ7AfHhrTgHF29BvXsLvP18KbbL0o+PpBK7CoRg4YBpTw0NUQ?=
 =?us-ascii?Q?Tzz1IDAkwWuZteZHLzRb6dtzTLrTdd91gC+GHoEOT3b6E4G9tJ67nkMud08p?=
 =?us-ascii?Q?ggJR+wYBRRwAE7usGShOlxMesF0EGLRuVxiyFdmQ3jM1t2T4xyykLPySbqKL?=
 =?us-ascii?Q?AHeeaTZabraRN3jd7CuLf835TeS7ZIJq9gLopBdCamXIVwyaBvpkd0bKM6za?=
 =?us-ascii?Q?+phnmIhyqb7e+vQS/gJym26UwP3K9kQw7MUotHPwLI38rkrjd9gyfh047P1C?=
 =?us-ascii?Q?BwW3ksedP6FF6GG1hlFrj4z2T8K0pQGHbKiAgg06VN6XK9V4r1MIlX64sEDH?=
 =?us-ascii?Q?Wmh0UktYT5gCLvo3H0fCiNftEgiMtD86Ozly6/WyXGY2/URY+75LRPuhLLpZ?=
 =?us-ascii?Q?iUPRF5/LFbSWAMzWev92XPtaZiNQr9n3DgjFPQdcuIdNJoZbh81ifY9CBYGB?=
 =?us-ascii?Q?iBQd89VgKBm4jRF5KqgRu3xKjiQ4Q7HVFo1GNcfafpDB/LP52BLoNz1I86qj?=
 =?us-ascii?Q?1QsQ1ylsz7dYoCOOJf7ld0abV/qPqP8CIEhkiUvrNtOpY7hdB0J24Yodng9Q?=
 =?us-ascii?Q?SSjBzkECK2J1iKyAzpbdb6QY/OpXirREoiZ7LfLRLPg/JzvRTAdSjbOMIHwL?=
 =?us-ascii?Q?66kTgAQr51hc7bxiA+v4J2U50EWB3/JN7pMTeKRpC72niA1ELjtFCWU+vBVu?=
 =?us-ascii?Q?wdmaBhdZvz4VryFc1dLCYbGhrSRdysT0JWElydC+5iKmxr/qwm0XbHGCNcu4?=
 =?us-ascii?Q?LWLYSqEJEmI6aj8Uju+kHflKg/kQnsaGmH1VAB+g8g3rUk9W9o6t8L89vDlm?=
 =?us-ascii?Q?LX7FErGMYm1+GWR9vxvBX7VisP7v8pmt4rn+UTLHMFjr0NRj7mNzFPKyStjN?=
 =?us-ascii?Q?wlDsly3eUpg86ij3to9XuKlD48byb5diHsGU7j2C5aDD5oewMOap5h9I9coF?=
 =?us-ascii?Q?j4WG9z4URRTUFsAkO1Sp2ux86vUPZPpRs1bkQaxhKTrwmsr0NnBNOtyGfl/+?=
 =?us-ascii?Q?tjn2iwIyu2XqviwlsPsxjKSSBa0ocj0CxdCzIEMSTDuAvRno4Hp+81baOC4Y?=
 =?us-ascii?Q?L/6HsL7iRYE4BggIK42EVhBdV+OFtQtQxNGXCJxCBIRJEJtTrsrFOoNdno3T?=
 =?us-ascii?Q?cLqS25xemYK2pICJxtSS8wF+gzk/8vZ4Mlp2NRGfL5ISbt8UBInstJ6hY60h?=
 =?us-ascii?Q?scCSs8aETPgATd5c7cDpGjVV1Ls4gyFBZVFkJrd/EVbRC+GDg9iEYBzNRROV?=
 =?us-ascii?Q?5X0+1uXyDF8jabNZI581mu82Hc+nA1YYoU61KTRp20cx31IHuIx86d2up282?=
 =?us-ascii?Q?sj3eiD7LxUWZXA9TRKqni1WZu3Kf7KWJqJmDrV+ztuxVCWHJpnWi+3NmH8DQ?=
 =?us-ascii?Q?GKsjcmjnvNsS8Rg1GvVyIBYYn4LxYdA+TftyuWuzTirsA2rwLmMm8arq57Pi?=
 =?us-ascii?Q?h0t2fCgFqpAtwJWviHGtDr7yJ36zTfo=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b723cdb6-e3e5-4d35-4bcf-08df5cf69ea1
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:04:00.4730 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rUHGgRWr3rVRy4eKWv4rs46tct+Z+D3fCRQdWPudzzTa2CQHkGDnC/hovd0rJ6T9a+F1Im7nN/vv09cJfAz4xwUPHSegRWG7XhQi6tuTnWM=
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

clk.h holds only JH7110 definitions. Name it after the SoC, like the
JH7110 drivers, as the upcoming StarFive JHB100 clock drivers add
their own clk-jhb100.h next to it.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/clk/starfive/clk-jh7110-pll.c        | 2 +-
 drivers/clk/starfive/clk-jh7110.c            | 2 +-
 drivers/clk/starfive/{clk.h => clk-jh7110.h} | 0
 3 files changed, 2 insertions(+), 2 deletions(-)
 rename drivers/clk/starfive/{clk.h => clk-jh7110.h} (100%)

diff --git a/drivers/clk/starfive/clk-jh7110-pll.c b/drivers/clk/starfive/clk-jh7110-pll.c
index f8af17227c5..ca54afe09cc 100644
--- a/drivers/clk/starfive/clk-jh7110-pll.c
+++ b/drivers/clk/starfive/clk-jh7110-pll.c
@@ -18,7 +18,7 @@
 #include <linux/delay.h>
 #include <linux/err.h>
 
-#include "clk.h"
+#include "clk-jh7110.h"
 
 #define UBOOT_DM_CLK_JH7110_PLLX "jh7110_clk_pllx"
 
diff --git a/drivers/clk/starfive/clk-jh7110.c b/drivers/clk/starfive/clk-jh7110.c
index 6387e949d50..589686f5e06 100644
--- a/drivers/clk/starfive/clk-jh7110.c
+++ b/drivers/clk/starfive/clk-jh7110.c
@@ -16,7 +16,7 @@
 #include <log.h>
 #include <linux/clk-provider.h>
 
-#include "clk.h"
+#include "clk-jh7110.h"
 
 #define STARFIVE_CLK_ENABLE_SHIFT	31 /* [31] */
 #define STARFIVE_CLK_INVERT_SHIFT	30 /* [30] */
diff --git a/drivers/clk/starfive/clk.h b/drivers/clk/starfive/clk-jh7110.h
similarity index 100%
rename from drivers/clk/starfive/clk.h
rename to drivers/clk/starfive/clk-jh7110.h
-- 
2.43.0

