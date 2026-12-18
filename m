Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EACD606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=S8z4z/2C
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C964411BE;
	Fri, 18 Dec 2026 21:31:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ESmq7Yrf0CoO; Fri, 18 Dec 2026 21:31:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 999DB4111F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797629463;
	b=oH6NYmCxyDzd1czc3eYwD2VXLWQkArigxchV4KFlakKi4AOpdw9tkYT7HKAG6svTHKAh
	 pOVFog/8yeSR4dekMN5g6z92nLrnI0pd9BWjr4OR76wc2nU1xZKsM+kAwhKnVuOXfij6W
	 6Hon6MWxSlpZ/6zdxgSxO7G44BZME7MpGFmPseXnPPn1nEMSuc4tGV71W5RpQx+zwqymE
	 QgU6shMLGK5zzlQG1Vm2o+aaEJXKb3ryy+fmp8wLMKMv5kTO2XPkw7ClaV2oiqRPGklDn
	 GBW4c18pjJMy+MNBwoPulh7sCuQ87gqUEMD5wi3dc4yjacwmlazH7hM/lbgl3EuAKRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797629463;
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
	bh=9FiMp+4V+ymXCSk9lrzw1OYsQklG0fRx517Gw08oxA8=;
	b=aCezt8wohq53ANWF44kSdt3o7iPDLmGlsgJLuRPOoonTE19kd5w6IjPACyznmfhEok/E
	 49v2G0Ua2rQg4GjXAXqoqWDAh+5flL+l0fDgU0UI1O+YlF7WyiEe/eIcDyzPCqJ4omVU7
	 jxBhfajWk1zN3sfe/CzBm+3ymfwBQJkZnk1gl91hD8Sp+nb1eDscVc4KJ8P+ITsQLrJSm
	 l3S79RHoFqBSmy9TWI+GUhBd1EmHeQ9+gJWQb9/j5KdSu6qrvAERN47J1RNn2zB9HJuTb
	 1jm1LBJCXzxd7OChQoepquPyI8f63Vz9DjoD4dT8ke100/HzzgQu3Z8CSZxcPlhPHnQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797629463;
	bh=9FiMp+4V+ymXCSk9lrzw1OYsQklG0fRx517Gw08oxA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=S8z4z/2CoyB4JKCsISo2IN3leqQnpFy07Of4GJ4KlUMSwrKuMEOJMk5m4mu8cdUUM
	 An0im7z/3CzCy0XgMA0sUrN5Y3FRUUsww1S/pKzbrU9I+mkJAjzscbAJWb+F3FCXYP
	 aEBlrrhVARNucyHUJ8B4Fcjbxt5c5U0fJuHLng5V4lw+csI1TyyqX2yqvltintY9R+
	 pPX7i19bDwngktIAFvA0y2WFkbG7gHE6Snq9OyXDSX6VajWkizG2uSJ62kBvIUSCK3
	 TzcbSWXFUiIbeIFg9eoTB+3l78o/Y7QUbyBbXQ1kHgoxIGFx1sXHeEjvkpyPWbbDmj
	 OF+0glGe7MxWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 999DB4111F;
	Fri, 18 Dec 2026 21:31:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4817C30A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:31:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2E62F826C0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:31:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o_QZu4yiSVnM for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:31:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EEF69826E5
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::72c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::72c;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2072c.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::72c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EEF69826E5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:30:59 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0838.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 21:30:53 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 21:30:53 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 1/4] misc: Add the StarFive JHB100 IO-domain driver
Date: Sat, 19 Dec 2026 05:30:31 +0800
Message-ID: <20261218213034.3992554-2-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218213034.3992554-1-joshua.yeong@starfivetech.com>
References: <20261218213034.3992554-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0020.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::9) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0838:EE_
X-MS-Office365-Filtering-Correlation-Id: 40cef554-7c19-41ee-0383-08df5d4e3196
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|22082099003|261026121527099003|38350700014|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 4Z6rUnCwBhqE0KFJbxGxTPg1FN09uXCK7pTebTuAfgfCCYSc+c4D3nJdm7aOCBkRt7ZtEoZN7n4vlZxErnCjrUmbeHQmY8knJzrOgo2iPH/mAPSu5oOYz6OXrY2E61MZjJeMxLejwLioP0IynBMbVAjcsuq+ICd1iIXxAQRdMnOQ9s/gRD4E4CcHFfcPej8fcuxoz7jQpNtfI4pG140fQW4GCHGvuHNvHm3sgJgBA8W1HJcpAYfIMQw/j57MQhWfFDitc3x58M9ncWafXLhXFLE3sOCncxT6e9jV2bGQxPYwx7YyAkBvPpxBcsDTndmRbJd9ddF//PgK3Q+LyfZnbAuQMDQE5+oxM4e5nqEod6+Ghx5IGW2Io5x63JmxW1cA164ap7CJAdvhqLFUZ3H/xcD8lLLlut/H9XLqCLz9oxBpzfhKvC/hLlPlK3Zk22gKANBAuKExcy65NEJtZ1UujXCNu1R+FjUp8ZybTMvHR7zOWpYo8Fjt4tmKj9UXQAnGFey43MsdVn/hscBFjNhNs+/K8JFZoeMUKiyyOzM+8nFQwwXVd7IZOOUMhHbNJx8T
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(22082099003)(261026121527099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?E0gGznZnpZM6sDg5TvBUkTVrnX5KBtnzw6jKI4ipx71wUkJF6pcVJmBXUnH7?=
 =?us-ascii?Q?DP6tmxtyI5ikqe1rDvzwARCOvEHt0xeEsscULe0h8nJpL8xTK+vWvkhl+MUs?=
 =?us-ascii?Q?G8MFjNsmcv5+KRZovmVUOMOxR2EdIDQjqhM33xMfhc95eGoFuSat9IGUrAzX?=
 =?us-ascii?Q?oakciSlsh6jn0bHQyGuXz5MA0RFNJaLyv6+FMZuw5SWCzN40pIDUNQ2zSDgx?=
 =?us-ascii?Q?aTLj5GVazmalDpy2rhdIjB/noJvDoznM3wCU4W6P8T7ORpelC0oM4SzavYYH?=
 =?us-ascii?Q?R1QF98Xv3d0CErKVpa+PpY4Shqy5TQpEvfXDZo05LKlNbzOvtMnOn8ncJPg8?=
 =?us-ascii?Q?8cvVZhmEevpSXw9sgelfZDsoJabcOkukL49Bh0xqqswpzDLGlArmo2ueH3KE?=
 =?us-ascii?Q?wQBnEE5GUBSQBX0O/LMd/bEdksGYDSah/CkFOzEXMncBGfE/VqKijAton2PI?=
 =?us-ascii?Q?mFjkV7puOvfLN7soxZk0ObKJE366hG6kCLXnUrBJlAFqjBdGfoBwBL39VYf7?=
 =?us-ascii?Q?DHgBHMTZBY5/HpskSKAo2t8mXHiMqr6L7+F3sTjZakxo+VGbJKZ+u0PfBn6F?=
 =?us-ascii?Q?pBgPmmi+GelW8XzxHvTVSjBX1hxwsT5DDZccgum+rMkQsQwuFlWghMp+TwUw?=
 =?us-ascii?Q?0Tj8+z2kLt4jNebTtMrtoZ/LYurlGrIa6TPHLT8S2vOO3kyQVbzyyll151oW?=
 =?us-ascii?Q?0/nyjBlJlwhxAdhkT8vCW0ha3YYj4sE20cEQamm3NTpEbBgkaHxW1eNG2QQd?=
 =?us-ascii?Q?JdkFwpxZ2Of2CejTgL5p9Oun5NLjN++wda6bZoVazOIhtT/lsc6QK/TYWnwC?=
 =?us-ascii?Q?eWUDI3i8JC53L/lRPhUTP6GY99/N6B0Hn05eDxAicpjNc4QtpxkVi1NfghW7?=
 =?us-ascii?Q?oTEtwKhRWV0TSCwwM3ZMVU3rERb/r60Ys79sfQEdqnnBEV3O88QtcT2GMK7I?=
 =?us-ascii?Q?1XJiONsaMJQUuLvmyLRRPXJEKVuWhH98KLUY1QPF19qV8f8zp/7VXCJtGRoc?=
 =?us-ascii?Q?r1b0UovglBdG3rwawJq3022YHXARD7Ijlgz5yQ+hxjWYDN4IU8bHmSI0gwkJ?=
 =?us-ascii?Q?+SlYof4YafQUT28knfoVbOJOzPeOOquGKP/W92OoJGBRQ1JN+HH+UJwM4p1Z?=
 =?us-ascii?Q?EXboQOlEFoxavVTGblN9iCAEtpQXhSsXyJBFWKzb138/LU+LBYWu+xg4sLyD?=
 =?us-ascii?Q?qLou+Al4KjctlPBrCueznhGVU91EMZ2cBvWoBNmo+Dke24Tbwp5eGI/FFKKy?=
 =?us-ascii?Q?4HcQcKRvb4hbONcGyV2Zj3rLNcW8GWc8OXxZanUn/JnFjHlfVY+NWSzhhmXw?=
 =?us-ascii?Q?7i5OIvHwCaJnSvxanTkXtqk7xrvSVjh99Qe6zcgYpwAvt9uGu6ybfyn6hhlH?=
 =?us-ascii?Q?51p513wZbUBPcZvwRkqBB7xDF3QG32d4unJgO1E3ZNIC9Tb68z7U+QpKuCGO?=
 =?us-ascii?Q?d+sp7GSOKBGlhAoDYRHmsvT1uhX9bQ/GKkke9YpDWUDg/vBRDvj7uN8gP5s7?=
 =?us-ascii?Q?rxE4VU0PJkGthUrbmO0gVzmSr6BdoFkGPpT4e3X+noboLgR8Px34pNfM6EhN?=
 =?us-ascii?Q?0xjy1OSz3hgizjdBIzh8vVH3fwnPK3Xus+Oyb3bWrykAvTpOpIwjiMkbSisF?=
 =?us-ascii?Q?4bIBMcC3l8gvm4aiFt901DGvKw3rxhgDfMczLVoG3DhTyq7c1FfAobtJp/OR?=
 =?us-ascii?Q?NCFKarq4Doc1NlY4KNSroBS18B+WWdD5iNwfMVAB6Oce6uaVhtfaJJv/7EHM?=
 =?us-ascii?Q?KVaRt0N8i+QXEaXyyorkFjS80cdZARU=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 40cef554-7c19-41ee-0383-08df5d4e3196
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:30:53.2543 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ftGlirVwrRtKUZYiapbQjUvR+XNyGO8mdZs2eJxFbJf98Cq0/C7QAIQ8Kye3BqINhez+Rp44VHszxkjNvYFwCgkXwYXwLtFs+pXn7Tq5Xpo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0838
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

Add an IO-domain driver for the StarFive JHB100 SoC. It sets the pad
voltage selection of its pin domains to match the voltage supplied by
the board, which has to happen before those pads are used.

SPL needs it for the console pads, so SPL_STARFIVE_JHB100_IODOMAIN
selects SPL_DRIVERS_MISC. drivers/misc/ is only entered in SPL with
that option, and without it the driver would be dropped silently,
leaving the UART pads unconfigured.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 MAINTAINERS                              |   1 +
 drivers/misc/Kconfig                     |  17 +++
 drivers/misc/Makefile                    |   1 +
 drivers/misc/starfive-jhb100-io-domain.c | 184 +++++++++++++++++++++++
 4 files changed, 203 insertions(+)
 create mode 100644 drivers/misc/starfive-jhb100-io-domain.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 9215eeef83d..ed95c15559a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1601,6 +1601,7 @@ F:	arch/riscv/cpu/jhb100/
 F:	arch/riscv/include/asm/arch-jhb100/
 F:	board/starfive/jhb100/
 F:	drivers/clk/starfive/clk-jhb100*
+F:	drivers/misc/starfive-jhb100-io-domain.c
 F:	drivers/reset/reset-jhb100.c
 F:	include/dt-bindings/*/starfive,jhb100-*.h
 
diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index 44415f24ae1..f291f16257e 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -132,6 +132,23 @@ config SPL_ROCKCHIP_IODOMAIN
 	  for the IO-domain setting of the SoC to match the voltage supplied
 	  by the regulators.
 
+config STARFIVE_JHB100_IODOMAIN
+	bool "StarFive JHB100 IO-domain driver support"
+	depends on STARFIVE_JHB100
+	help
+	  Enable support for IO-domains in the StarFive JHB100 SoC. It is
+	  necessary for the IO-domain setting of the SoC to match the
+	  voltage supplied by the board.
+
+config SPL_STARFIVE_JHB100_IODOMAIN
+	bool "StarFive JHB100 IO-domain driver support in SPL"
+	depends on STARFIVE_JHB100 && SPL_MISC
+	select SPL_DRIVERS_MISC
+	help
+	  Enable support for IO-domains in the StarFive JHB100 SoC in SPL.
+	  It is necessary for the IO-domain setting of the SoC to match the
+	  voltage supplied by the board.
+
 config SIFIVE_OTP
 	bool "SiFive eMemory OTP driver"
 	depends on MISC
diff --git a/drivers/misc/Makefile b/drivers/misc/Makefile
index e2170212e5a..db9709a9e69 100644
--- a/drivers/misc/Makefile
+++ b/drivers/misc/Makefile
@@ -69,6 +69,7 @@ obj-$(CONFIG_QCOM_GENI) += qcom_geni.o
 obj-$(CONFIG_$(PHASE_)ROCKCHIP_EFUSE) += rockchip-efuse.o
 obj-$(CONFIG_$(PHASE_)ROCKCHIP_OTP) += rockchip-otp.o
 obj-$(CONFIG_$(PHASE_)ROCKCHIP_IODOMAIN) += rockchip-io-domain.o
+obj-$(CONFIG_$(PHASE_)STARFIVE_JHB100_IODOMAIN) += starfive-jhb100-io-domain.o
 obj-$(CONFIG_SANDBOX) += syscon_sandbox.o misc_sandbox.o
 obj-$(CONFIG_SIFIVE_OTP) += sifive-otp.o
 obj-$(CONFIG_SMSC_LPC47M) += smsc_lpc47m.o
diff --git a/drivers/misc/starfive-jhb100-io-domain.c b/drivers/misc/starfive-jhb100-io-domain.c
new file mode 100644
index 00000000000..d8dc10c39c4
--- /dev/null
+++ b/drivers/misc/starfive-jhb100-io-domain.c
@@ -0,0 +1,184 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * StarFive IO Voltage Domain Driver
+ *
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <dm.h>
+#include <asm/io.h>
+#include <dm/device_compat.h>
+
+#define IODOMAIN_MAX_NUM	5
+
+/* vsel register values */
+enum starfive_reg_value {
+	JHB100_VREF_3_3V,	/* 00 = 3.3V */
+	JHB100_VREF_2_5V,	/* 01 = 2.5V */
+	JHB100_VREF_1_8V,	/* 1X = 1.2V or 1.8V */
+};
+
+/* vsel voltage range */
+enum starfive_vsel_range {
+	JHB100_VREF_VDD1833,	/* 1.8V and 3.3V */
+	JHB100_VREF_VDD182533,	/* 1.8V, 2.5V and 3.3V */
+};
+
+struct starfive_iodomain_data {
+	int vsel_reg_num;
+	int vsel_range;
+	const char *vsel_names[IODOMAIN_MAX_NUM];
+};
+
+static const struct starfive_iodomain_data jhb100_soc_data_sys2 = {
+	.vsel_reg_num = 4,
+	.vsel_range = JHB100_VREF_VDD1833,
+	.vsel_names = {
+		"gpiow-vref",
+		"gpiow-inner-vref",
+		NULL,
+		NULL,
+		NULL,
+	},
+};
+
+static const struct starfive_iodomain_data jhb100_soc_data_per0 = {
+	.vsel_reg_num = 5,
+	.vsel_range = JHB100_VREF_VDD1833,
+	.vsel_names = {
+		NULL,
+		"gpioe-i3c0-vref",
+		"gpioe-i3c1-vref",
+		"gpioe-i3c2-vref",
+		"gpioe-i3c4-vref",
+	},
+};
+
+static const struct starfive_iodomain_data jhb100_soc_data_per1 = {
+	.vsel_reg_num = 5,
+	.vsel_range = JHB100_VREF_VDD1833,
+	.vsel_names = {
+		"gpioe-spi-vref",
+		"gpioe-qspi0-vref",
+		"gpioe-qspi1-vref",
+		"gpioe-qspi2-vref",
+		NULL,
+	},
+};
+
+static const struct starfive_iodomain_data jhb100_soc_data_per2 = {
+	.vsel_reg_num = 1,
+	.vsel_range = JHB100_VREF_VDD182533,
+	.vsel_names = {
+		"gpionw-vref",
+		NULL,
+		NULL,
+		NULL,
+		NULL,
+	},
+};
+
+static const struct starfive_iodomain_data jhb100_soc_data_per3 = {
+	.vsel_reg_num = 1,
+	.vsel_range = JHB100_VREF_VDD182533,
+	.vsel_names = {
+		"gpios-vref",
+		NULL,
+		NULL,
+		NULL,
+		NULL,
+	},
+};
+
+static const struct udevice_id starfive_iodomain_ids[] = {
+	{
+		.compatible = "starfive,jhb100-sys2-pinctrl",
+		.data = (ulong)&jhb100_soc_data_sys2,
+	},
+	{
+		.compatible = "starfive,jhb100-per0-pinctrl",
+		.data = (ulong)&jhb100_soc_data_per0,
+	},
+	{
+		.compatible = "starfive,jhb100-per1-pinctrl",
+		.data = (ulong)&jhb100_soc_data_per1,
+	},
+	{
+		.compatible = "starfive,jhb100-per2-pinctrl",
+		.data = (ulong)&jhb100_soc_data_per2,
+	},
+	{
+		.compatible = "starfive,jhb100-per3-pinctrl",
+		.data = (ulong)&jhb100_soc_data_per3,
+	},
+	{ }
+};
+
+static int starfive_iodomain_bind(struct udevice *dev)
+{
+	dev_or_flags(dev, DM_FLAG_PROBE_AFTER_BIND);
+
+	return 0;
+}
+
+static struct starfive_iodomain_data *jhb100_iodomain_get_cfg(const char *compat)
+{
+	for (int i = 0; starfive_iodomain_ids[i].compatible; i++) {
+		if (!strcmp(compat, starfive_iodomain_ids[i].compatible))
+			return (struct starfive_iodomain_data *)starfive_iodomain_ids[i].data;
+	}
+
+	return NULL;
+}
+
+static int starfive_iodomain_probe(struct udevice *dev)
+{
+	struct starfive_iodomain_data *soc_data;
+	const char *compat;
+	void __iomem *reg;
+	int val;
+
+	reg = (void __iomem *)dev_read_addr_index(dev, 0);
+	if (IS_ERR(reg))
+		return PTR_ERR(reg);
+
+	compat = ofnode_get_property(dev_ofnode(dev), "compatible", NULL);
+	if (!compat)
+		return -EINVAL;
+
+	/* A pin domain that is not listed has no voltage selection */
+	soc_data = jhb100_iodomain_get_cfg(compat);
+	if (!soc_data)
+		return 0;
+
+	for (int i = 0; i < soc_data->vsel_reg_num; i++) {
+		const char *supply_name = soc_data->vsel_names[i];
+
+		if (!supply_name)
+			continue;
+
+		/* Read voltage reference from device tree */
+		val = dev_read_u32_default(dev, supply_name, JHB100_VREF_3_3V);
+
+		if (val < JHB100_VREF_3_3V || val > JHB100_VREF_1_8V)
+			return -EINVAL;
+
+		/* Ensure 2.5V is not selected for VDD1833 range */
+		if (soc_data->vsel_range == JHB100_VREF_VDD1833 && val == JHB100_VREF_2_5V)
+			return -EINVAL;
+
+		/* Write voltage reference to register */
+		writel(val, reg + (i * 4));
+	}
+
+	return 0;
+}
+
+U_BOOT_DRIVER(starfive_io_domain) = {
+	.name = "starfive_io_domain",
+	.id = UCLASS_NOP,
+	.of_match = starfive_iodomain_ids,
+	.probe = starfive_iodomain_probe,
+	.bind = starfive_iodomain_bind,
+};
-- 
2.43.0

