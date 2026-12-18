Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B37606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IKRSUDos
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 100D140CB7;
	Fri, 18 Dec 2026 11:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8kE12KdhdfEN; Fri, 18 Dec 2026 11:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AA587410B4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797591855;
	b=HwUJ1TpjMxEuwOxNZjbM/OTHqnAnD/XkOZPFXgz61kKDR9V9aDS4smwt1HhyPhVdNVyd
	 h8+wmiA+QLvW41HNhyiryeLIdoyDvJ6iO9yp2kHJA8nZHdNUBaYdOixBiCS1sz84u0WVC
	 P+uIOZGcanECFenNpsHiU683x3Dz4t7tUgyQLKIaD3IFeQYOP2msmnT8aTksoqUxti7yP
	 twrygSFbR8o3Lrd5DOiqJ1+26NGxMqnciXFj2jF1wd5f7AOpCGUSyvljsgBqUDz5inRHB
	 EDAEwz/l5PXfRQjCGvcn6SKA39aSgOIe8ZqCEaENl20rTYJ5Dv4Bpm3HrwL7jadMwAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797591855;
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
	bh=C/aVX8WdsAvNpf3gV1XfBKDJGOdE5FXtW/qvlVgPBUE=;
	b=jJsB7mq7sUVMWgdf1NHNGw0/58Rh4SruqNmsbJjOTrY/zB6Vpgy6fg0s9nzeAgdig+3t
	 dmECs2euZkrMqU5i/5F9LNowWXcYMaDLKN6rXPtNYwRSoQ7Xu3qaPtKF//7ZKDxQqOk65
	 m6mnZ2uWsfR9jm8tKcWPi+lNmF3BTfD4De3RGoq8cFx7s5tvG488CW4UUXXqGK3Y85quh
	 KS3JQCxr/IN03Y1+kRwloWLod/fBeR3ysOM66S7ott8T4a2ykSvf2iE/12HTBg6ubsjYx
	 +h9SeN+hHERi2cxZU3pHKQ2OBc/R3QGZiDr57IlHfwQv7iAAJ5gpwxCxP9V0WLjuCBQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797591855;
	bh=C/aVX8WdsAvNpf3gV1XfBKDJGOdE5FXtW/qvlVgPBUE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IKRSUDosimE3XjUfeIFDJ1YUhfCYhslN5MW2LPx6PD9mLnseGsnmaMEAdOqkd7QTB
	 4Fmo/HLK8LW4evHmEJTM/CYRZI2QdHeKgAE3JlkYfa0O7Wc0TWMpGbBaSVqAmpDbnN
	 mzG7DM2C8XJk7xsVQlznrhr4d2snfPvgwMKrM0fASEf4DYeN8nYhF2J4N/nuJQIvV4
	 ajnmJ8l3yQ53RstjbPWTj8PLfTcwjlIaLCgWg/ufOBwmif+aHcCx64XHBufmtaJdYw
	 YQZaeaQBNu7mITVROzTEncQ9FU+ZKBvTntkpfK0GJsP2I1ie85KjnkdYgEScOwuZ8Q
	 xSueTXu2HUvhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA587410B4;
	Fri, 18 Dec 2026 11:04:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E9AB475
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 04520402F5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gqA3TZCrI7XF for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:04:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3562540286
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
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3562540286
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:07 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0760.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:18::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Fri, 18 Dec
 2026 11:03:57 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 11:03:57 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 lukma@nabladev.com, neil.armstrong@linaro.org,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 3/5] clk: starfive: Build the JH7110 drivers only with
 CLK_STARFIVE_JH7110
Date: Fri, 18 Dec 2026 19:03:30 +0800
Message-ID: <20261218110333.2106662-4-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 4a58c588-cd29-4e30-d529-08df5cf69ce0
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|56012099006|261009223027099003|261102123227099003|261021123027099003|261021121427099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: W1hudyi8yejYr+uqY06Cirt6UUpOWuozpAFM0QByv2hyByhMo+I6R6Siu6rSqJCB7y1qlTap0wxr3VPlzqWM56QraOF/15SUtw9l0z0z2GHFm3d/hIjZBSHjcrAPDbgRyQerNN1N62I1Dn/RvJPPgG2NQ/LeHK+v0tolID1Y3i1cfzLKZYfdJ4k3uqQgTvvjohhftUkk8o+WSB3IKBxohCl1SaNWs7Kt+FKRsXKGXvbTPRNRbhExQ+lEIMcGKIgY5wsri73ciBe9BW6VX1XaFRsZvifA+Ay0+EMvo5D9xkzGPPAVN5eXocSQjLzVq0/aJKAmp2VF0Px82FMcYOtco+4LubtTVtYg+1gjIq8DfJekDwoFGzoygfjYkb8pu9X3jJ/gsr1HLsAtbYB8e2JOgmJezQL0a9OAl/wfHpDcBgkhxk2OBVQzj9+D5OU25+dNlCSzSxzdmi++L1CIIqVF1Tg2Um9NRO7jKvYaF5D9KvASmKQ0nAlsejOWHdFx4Bz5SRHG7UkJWlfz/Dle9yrD9e85SZY7+Vw9eRe13+S4UVZXTV9Yf34KlD8HR8nYLhzO
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(56012099006)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CekxPxslTemxqjsuoakQ84iYsojNEZsR0SmItbP0AXnZ3nAe8IK5Q1lvQtD6?=
 =?us-ascii?Q?pGzoSFBtq0ljzQDY6OhT8MUZ+Qwafr7WOqQ502FSMwfTI7nzFeaK15hYHXrp?=
 =?us-ascii?Q?Wpnm1jy9bb/PdsHXG89RkJqoQ6+rXR/KQ3El3If2htZZKfOUSAWcUrNgaHyH?=
 =?us-ascii?Q?c7tqHG04G0ls3EULKHyKz9SPyzFGNqEobEF9sYxp+JRk6hcnXW+zQzVWq3P7?=
 =?us-ascii?Q?qi4UM/N/E5lum711ScZBw8aMPnCsvTrmL9J6y2AgVSQ8VRELkCpfktySaOQd?=
 =?us-ascii?Q?UqxHnBdOZBp8T81s+FJRK4q5/QnnJSBhBXs78X5r9RuPYGyJgIAIZLtZIPqh?=
 =?us-ascii?Q?BX60PK77MVBlf7OMMWBulCRdjzBBlaQiYlMMZlA/lY2ornyF3rJiyQecTv7c?=
 =?us-ascii?Q?AbajF79DfqVxScZuytBqUKrHUXuCvGTkVddPW1eJxo9cZSK0aog8vaQRUY5i?=
 =?us-ascii?Q?jbaB5rRMZyLSCOgImn/kyaJ76AXdRZUzocO6FLStf6ik+HNtMJtKp1w+iBJK?=
 =?us-ascii?Q?oIZLFlOD1bOtM7sXM2VmeTeyMxHkc0/0AdroNE1Dzj/ZZdXXQCWQVzifv+jY?=
 =?us-ascii?Q?tIjJFRdrYuzw5gy1DXrXFkvZGu7quhihndxiWM6p8pdmaYIRhUvhg4PK+HDk?=
 =?us-ascii?Q?NOnT+BAVUm+CL6th+D6ejdcWtV/sKCBvGlf+ixxWhcD4gpms299BDrijXCWF?=
 =?us-ascii?Q?XHL543yHz1n18APiQaGX4eRL+m/ADCh9pQleAbwk8rr1bk4a50QvJhM62trS?=
 =?us-ascii?Q?enDhL5Xi7GbmQcMmQHpQ0jprVTnQC3aOqr1bvsJYfFYamc9c4PesVHzgjSrl?=
 =?us-ascii?Q?kmMs8a5RivqpWgToS8Sf4GfXENhWlXhHmTQssU51dyWLwXhDFtOl3CLd8zYD?=
 =?us-ascii?Q?IyW/ShkRa1Nj63VdXEXL0tI4zyFkxN+KkHpq9X1+zt2v97W1RHpdv2/opVw7?=
 =?us-ascii?Q?wH93W5umnEZYz82rDpaJF7v9aPtkiijUDu6HmQViJeKmeN07zyJK1ME/z2y4?=
 =?us-ascii?Q?BdBH0WrvmhXH2nNIUQid1UP0WHclD1g7XC+tE/dOONudgIeewam2xGK3rCVJ?=
 =?us-ascii?Q?TzF87na3dmPaLmOlZpZUvT/L+CqMBr0pi9v0MNBsRudQZLFnawSz/J0AHwRj?=
 =?us-ascii?Q?Zz3snxZaLcLFY5u6zIGncuna2drwc0ehmqqQq4e3lg8E0WWuzDpXQ6rXygFL?=
 =?us-ascii?Q?qHwIg/SbOoc2BhJxkG00Qtl1WU57Eez4W89pN2+rQ54ZO5QBw/pmWna27m3a?=
 =?us-ascii?Q?sc9Mgf1+0iyQjeo0aMPVHRHZ7FOxJwkQuYdFuLPx0LCA+HiH8C4/Jf5T54Jx?=
 =?us-ascii?Q?/6aGKmFrVjBd/sVFpZgU2gF1lILN6rWP08QM+oO91ZwVv8Tw75JyY6hh4jXc?=
 =?us-ascii?Q?Z9vMF9rrV2+hXIMJ83Q1JywvkO94aNafHTGjhsiMRUuhijWHALfIz40Ewvol?=
 =?us-ascii?Q?ZAuDkaFA6PL43ZGzQshU6KuY5XvbopvF9JldEWJvjM7VmyccIeqF2AUP7qCD?=
 =?us-ascii?Q?5qEQYxi0/KLoc+J4OqIVEocX7SjWttVJFOGbzDGxyek5pAJW4ptcqHyS88Ud?=
 =?us-ascii?Q?0XIPKCXdNUDOZJ0RLIAiy+k8bKJCswKf28ZAMBcFwJ3zku+MRUd1UPhX/IfA?=
 =?us-ascii?Q?yTaTH8tHS4Rp9YP0UdkESdGgjxk541SATupDhPI9LIcWI+D8QAO7x2FoHovS?=
 =?us-ascii?Q?gQxXu5fsmmttORCz/5QhuQfzAtzteY9UIoVJx7da7AC4g5GfbHN2v5h0zCcz?=
 =?us-ascii?Q?6CYcS+0lOUX9WLOcUUu4SXTazSMWrCM=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a58c588-cd29-4e30-d529-08df5cf69ce0
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:03:57.5744 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2qrXjtmnLnMgJ3dgeeGlrXasMhbL5PsRAsStUXPEeZRN6MQgRD5YbGpYY/ZH7kjjvY/ZZKD1xltT9Gn5y76/zZkUa6PKY6t9wlbL47HRHbM=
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drivers/clk/starfive/ is only entered for CLK_STARFIVE_JH7110, so the
objects in it are built unconditionally. Make them depend on
CLK_STARFIVE_JH7110, as the upcoming StarFive JHB100 clock drivers go
in the same directory.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/clk/starfive/Makefile | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/starfive/Makefile b/drivers/clk/starfive/Makefile
index ec0d1570946..f5c3db13f44 100644
--- a/drivers/clk/starfive/Makefile
+++ b/drivers/clk/starfive/Makefile
@@ -1,4 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0+
 
-obj-y += clk-jh7110.o
-obj-y += clk-jh7110-pll.o
+obj-$(CONFIG_CLK_STARFIVE_JH7110) += clk-jh7110.o
+obj-$(CONFIG_CLK_STARFIVE_JH7110) += clk-jh7110-pll.o
-- 
2.43.0

