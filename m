Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E59A606A683
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=c0iUBAVd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F20D660FE1;
	Fri, 18 Dec 2026 11:04:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GdBUAnSc1sr3; Fri, 18 Dec 2026 11:04:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4FC2C60B7C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797591860;
	b=cKOHZlSzybTOC/j7JwafhoD7Np5vtFHHpaxMdHtkMUV2/mIqliJ7Ijq0cXMbCvoI/Zg8
	 ooB8dstq83N7qRONkjSBMU73zvAkookzFLIjwcaIsuN3fIeQnVo2E+GhKViD/iXeLZJBt
	 hqPie3dKtbL3DSPz7A6rFfqez08OqChe8ubcilX5aSXM/EJjqXg2se46gFNPvfk+TPCfP
	 Ewi4a0t0XSpBjXjglWIL81Dgik4NGvtRjVkq/k7MG/SkcNw88yIr4qOZLsu88OhiWWDd6
	 TD5w4gb3Q+T+nGZyhhrYsNfr8IEq54qSrAY3WoqsunvsnZMtz1xJEJxU3xK9cKrT3Hg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797591860;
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
	bh=0wCuYJcbOvOK3Ow8qdidbtW0WifYAuZZbyLtENkr+eo=;
	b=YcfY0FU0bQTRf2+QxTo9108unEYPGysjGul9KQsx28SSp6hp8q20ZzrCNOCAu0UESJkC
	 Sf8rEfZcRyjCDG7Ofs7/spJskoqNYx2Pl3WuVqvEV4SCoylDAeNNRNocoNWXWFLjO/GWs
	 cYIUcqfLU11ECsCiRJqotJzVYmD5i4iZ6a/onrhD+BwUhzads4qgAQI8SOIgOcVy9LFSW
	 miJuLS3cEVy2MVZllTD+7bHcM0IAOLUR5eFqrOC77cwkd89Z2M0jw5jP2UHXRp0lnjdEe
	 eBaM7gRrg/jahsnpnNQUOAJHE2qI2/MRAwLQ1tGOFF95GGrUHgTymPuJBw4y6KiqfNg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797591860;
	bh=0wCuYJcbOvOK3Ow8qdidbtW0WifYAuZZbyLtENkr+eo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c0iUBAVdkh45TfaCH0klWrpYKdhAmTo4QZc9DHvdzr3P7GNLHI/nm3zSHh6i8AELv
	 sUQPK1+d77bkkDyaPvpXqB/KPRgmJ0lx3JkBnbTXs62l+LnW8L9zt4ykc+zWQL5nUu
	 ptPbGdFK47sZQ0MP2+H7F2rqMyU/hyWuggXJS77k7m7FKDeFAT5m8TCmlBWFsxllUz
	 uXaVtWB1e+HdvNaUxQ1/oRT4+U7M9q1Ls1g8IlQK2cG6j9vIJZkTCJ990j91cTNAkE
	 cNS1OydSK34NK5CjntVsp/k+wjIpj+DKRCPBwD9aZ+Ym6rHBVIOp+LLnMT6ppsJ6+P
	 L9U0ZpgNz/bZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4FC2C60B7C;
	Fri, 18 Dec 2026 11:04:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 602A7475
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 51CE940128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hFOFKah1W1jN for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:04:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 814C840286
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
 by smtp2.osuosl.org (Postfix) with ESMTPS id 814C840286
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:09 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0760.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:18::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Fri, 18 Dec
 2026 11:04:03 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 11:04:03 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 lukma@nabladev.com, neil.armstrong@linaro.org,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 5/5] pinctrl: starfive: Rename pinctrl-starfive.c to
 pinctrl-jh7110.c
Date: Fri, 18 Dec 2026 19:03:32 +0800
Message-ID: <20261218110333.2106662-6-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 09121334-1fa3-453f-66b1-08df5cf6a025
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|56012099006|261009223027099003|261102123227099003|261021123027099003|261021121427099003|22082099003|18002099003|5023799004;
X-Microsoft-Antispam-Message-Info: eSlDH5SUsM7aql90/DrSv5a2TFxtVl7ZjJX/kbJBTpV8hGzbd4t/eykgBcHM/ETU5F3myYk2jTJXAZlqNWSF3dxCtooNh3rfrUUy4i4gd3A2WumT7kVBl7MDmTbTvlhZQ0s/iPtGyNjco/tk14cnAQ6vtagrZu/+3EcPhira5VIKmJsRuzfUItWqJx5gcos17Vc8xjdMEryZ6JkDozz28+J8aPjrsh0HkpOJCcvT9S1lwe887sZirfoDSoyeaiNuRiLU2xW5HPGzb/ocqxn/NUfj6Yy/64anCYZTsHhM5bq+nDAE5JONqARpnRlkEbph/f6Q0w6LY7gl+dnORpTZMKaGQsvjS+4R1wAW5DRa5DhLlEEQ+S8mL8oiIEq++ef8RdcA7dW9Ji8hFxpQJ7CCsPXeJ2b7+ExlbWRBo69gREmGH0EWxTKjIXqsC659m3bsEILgdfMyg85ijY9nKAVv9VfSx8ffFVOkanGykheB11BDiSgCTWNBTkmgHiczBZP7Il+Aw+1gYC4HGmqNztSjicZZy73W9DHYn/8GrYzM2Jl14CjWrucYKSf0bFu+7NN3
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(56012099006)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(5023799004);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6R1iCxHNVTPA358e2HHSoxx362RjhJex+fRwFh5IzRcNm1xvMLY9lXQ8vmYD?=
 =?us-ascii?Q?DkLWQZBa/H/weTtkQsJXCwn/QQ07S4vLdXG7okyEaCCduhFjjPzMeb2eGdPH?=
 =?us-ascii?Q?VZHgeemCaATiQxgww1za/65hjqVW3HUZ5mJx+6Kl+AbYdkOl21LJt9Q/93Zg?=
 =?us-ascii?Q?3kOPasXpZ16AaCyY+EpRzlrhVIaW7SXQ/B+030QI7jFP5eMV3nOnwqxs1/qE?=
 =?us-ascii?Q?mjHpwLSmYkOj+MTXA1i6SkhRukA+cmJW9xYsf1qh0dBQbzjEDtyN5btkcImR?=
 =?us-ascii?Q?Cjv9ZOpFB2xlWVFoVO9Ww2b6b3TCJdQ65knWk61p8RrY8ssUZiLq9ZoSqED2?=
 =?us-ascii?Q?uB6Rod+6v0XIj13CDjfP4LeJ6Q7Q+08iTTVLhdyIbIaTb79pq3QyKkCFVHvI?=
 =?us-ascii?Q?83AleW6BnBuvC6b0LuEFVnrc8RqW+cxsZZ0VBzmsGTrMH2ulVOLFhywu4v3w?=
 =?us-ascii?Q?YiZ08ORvJTA6LBH0Y1Zb5NGbd6yy3AO9BFHbjEtdBFrtFcK6zsMktkBUkqnj?=
 =?us-ascii?Q?AizTXarN04QjKYLUULjZStP/aVRl+dEFi2kcvrUKNFZQ/EKqI6VPAuwhjr2X?=
 =?us-ascii?Q?eIcralk1vJc4GoUoXvjCMPyQgVfjwGWrMPzf+Ji/tidI+EwrBxWngiKqLqOc?=
 =?us-ascii?Q?4BzqdNrt5XBTKRcuRDCwISNpMIlHtPEyToFsnQaZdv1GsweW9yFXGXYJH+8A?=
 =?us-ascii?Q?d6rBBADbrlP8Ge8kMTX+cpCZa1+cX7JscnbHI75Ffgzgj0PY9F3uRq4qK1WQ?=
 =?us-ascii?Q?KEdModREWJyBuoxCoL0FxGWnXKquyDVlssgrCTYguhgufrju/061Xxqfhwlm?=
 =?us-ascii?Q?CQBEiicjcPcTT5lVlEBKtx8AT8kj4S9xPGtTVKKmEqpgpX9D3dGxBbnp/T5W?=
 =?us-ascii?Q?hUN0Z0ahKGGbGd289rLMtCQifHRzdaBOda6yWsvy8XWxoNDpThjqhtEl4Pez?=
 =?us-ascii?Q?3Lt0kSzs8rprH9BxZHWjjqaN52/mKYjuEynp9NAIPZVGREkAJA4sa9coQbi9?=
 =?us-ascii?Q?Hw4MG8Dd9LZLzEh7XRl/7RMWZ73//jr/zQXUKwOcfcrZ6wEUJnb6wmpNRO0F?=
 =?us-ascii?Q?jblA7hAAnWzSu2BzRlDGDlI+cNde/pxHrnRjkVl7xrsIA2RSzao5O1vJ5cLv?=
 =?us-ascii?Q?2SAlRsudLdPjbXQLBXcTTRC8EiUBcPOztSfj7I9/4cO3rdIy7AkGwTCukxve?=
 =?us-ascii?Q?QKFLbR+MJTDe13d5jYW6Rg8vLVMcqsCPthcGwJ9CraXMp3wGDTvIWMacW95L?=
 =?us-ascii?Q?gatrnNL2VGJJl+uZdYS+rlQzQTEAtKAavfMRR1nCpjB49HF4KV2Qs2Hzjx14?=
 =?us-ascii?Q?eQTaPJrxvRaA2XvIj1EQ7ohWU9x9AD/Q9PmgTwdoWjAYxph4RLfns21NGRzX?=
 =?us-ascii?Q?2SaG+AdEeHgQZhR9aW92xz5cesxIimkoORYWiFiUr5vypBK3xX5kVFeZ2CK4?=
 =?us-ascii?Q?3vgvXxLnUCBakRr0jGOsDIxMB2B0EZe/EQejhC07kZMRbcTYT+7rA8Zt9eDA?=
 =?us-ascii?Q?2C7J6+ZbCFUgd0rD0Iutoc7NfmwsOHfHykw+1Ndtq3vW3xWFEzV/cARz19QN?=
 =?us-ascii?Q?JCtDT/T4dOfckqpwGUI7n0xO6Nd/QztyYbeqYVG5zMlWRy+3oRto6PvpZ/3T?=
 =?us-ascii?Q?zf7oBXcSuoaaUfmbAsWaWcyGppdRbJsHEYMR3WNW04VGetFjbcwbDnBDxsgn?=
 =?us-ascii?Q?TTXSRdtDykKffrh+o88CZjwFHYgo9Jg1J3W4AY1Bbo0X9N4J8YAoXthbFceO?=
 =?us-ascii?Q?ApO2jrFyszpid7NtrzpUIbhgmgvJq58=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09121334-1fa3-453f-66b1-08df5cf6a025
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:04:03.0073 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lZ392zcupq5hJrwXwXiIMedW6mp/E0utcagFIq3Hb30jAE4WJD4elkUWTPkJjTeo2jmct6f++C05cHi5cKBmMb4QwL3RQxN5v04us/bRSO4=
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

pinctrl-starfive.c is the core of the JH7110 pinctrl drivers, and
nothing else uses it. Name it after the SoC, like pinctrl-jh7110-sys.c
and pinctrl-jh7110-aon.c, and build it with PINCTRL_STARFIVE_JH7110
like them, as the upcoming StarFive JHB100 pinctrl drivers add their
own core next to it.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/pinctrl/starfive/Makefile                              | 3 +--
 .../pinctrl/starfive/{pinctrl-starfive.c => pinctrl-jh7110.c}  | 0
 2 files changed, 1 insertion(+), 2 deletions(-)
 rename drivers/pinctrl/starfive/{pinctrl-starfive.c => pinctrl-jh7110.c} (100%)

diff --git a/drivers/pinctrl/starfive/Makefile b/drivers/pinctrl/starfive/Makefile
index 1503153ddc9..d00fd672c56 100644
--- a/drivers/pinctrl/starfive/Makefile
+++ b/drivers/pinctrl/starfive/Makefile
@@ -1,6 +1,5 @@
 
 # SPDX-License-Identifier: GPL-2.0
-# Core
-obj-$(CONFIG_$(PHASE_)PINCTRL_STARFIVE) += pinctrl-starfive.o
 # SoC Drivers
+obj-$(CONFIG_$(PHASE_)PINCTRL_STARFIVE_JH7110)	+= pinctrl-jh7110.o
 obj-$(CONFIG_$(PHASE_)PINCTRL_STARFIVE_JH7110)	+= pinctrl-jh7110-sys.o pinctrl-jh7110-aon.o
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive.c b/drivers/pinctrl/starfive/pinctrl-jh7110.c
similarity index 100%
rename from drivers/pinctrl/starfive/pinctrl-starfive.c
rename to drivers/pinctrl/starfive/pinctrl-jh7110.c
-- 
2.43.0

