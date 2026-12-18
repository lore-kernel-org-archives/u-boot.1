Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75578606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wBJ9eVzA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 257A441048;
	Fri, 18 Dec 2026 11:04:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nThWYOm8JeKW; Fri, 18 Dec 2026 11:04:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1EA0940C0C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797591849;
	b=WIkm3xGY13M3NUf5VSH50j6zFXJEcGiTL5LmOxybl9cbr/cqJfvSOw3rX1ai61cngJnj
	 mogtRyyVFFZX0nPkr9B5gaaFnqKi+OB7231nCHK2GseVn1yq/weU2ZfhSQ0c/hiTC+xin
	 A3Uv7VZlKj3Jr2tctmXr8SR4hII/I5tbYHFuhlrN23wlFoOXYlA7YDt7JojCXtJ7FllrF
	 JmK91pQpk88l7K7pI91i9YeUjTBs5LpTMSB3gqR+/IFpX4Qy5x0kZEvQ7gb7B/K4sx/kj
	 Fxf/d9I20jbKT+QvZ8PqfN9J1O0sAT5LLUcHRCy1mk9QKNqXiZuQ43S9xWAG0OlEuVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797591849;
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
	bh=DyjX++PsWVNl7twfFef0MnFzF7Tq9Q4Ij0O8usyJ/1s=;
	b=QJgr80R2HuntKb8KzF4dHmhMc+zO/kHObSUP0zp+IQbz0PReCnIj5pI9wZHQsaBQxZMB
	 igb2fZ2HLJlXkfEtYqNIrbNsPV80TVpYpBGps4Ap8NMlL3OiqhaxqRwu7rRofKQqjlixp
	 F0trYZXT+AwvY3emaXpkRcS6ZQYRFFU3g9qDEPDzoJ9TDmuUQ9hmppCU9FlX8qVR+xVsf
	 68TJt7ARC6QZf0Z3FaxYapoI1CliIchdRNg+/9hUHnYr1rJK6uixO1oalvAFHa+ZYukyM
	 0AeFXndxS4aklFZ7b+E6j5qHoAi9R/ia+DgbfzxuyxHCiGhyrtsQlIu+ioEJOYInvrw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797591849;
	bh=DyjX++PsWVNl7twfFef0MnFzF7Tq9Q4Ij0O8usyJ/1s=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=wBJ9eVzAhSgjGYM74j/keDYpvAnHBH2hz6mJAnL75jnwaSJ2xBjKx/qxHfMq0koxI
	 gj3GbQjM5cppSElt63W50EPf0RIfTYq8LbG8k5t0x5f21u9rwtxkuZfozhIt6AS0wW
	 uswuj6liCes3b+PDyebKTPgBWiA0xVqbQ4WC5G8Ui+6+7ftHx0tFxcKSrssPNKTH+P
	 HGtZrTzpQtRg5X6IPGlVJcI7NKWs/i8CYTq9qFQgOR/JPp7rqJZSi1SRhWvV4FHeEw
	 iv2IpsrKg0nsM4q2ThLL24JABVccX963O00d1FYVD+aRy0LPv1XuyeIN7uc43yrR03
	 xL0PdZGIEGnTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1EA0940C0C;
	Fri, 18 Dec 2026 11:04:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A2CA7475
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 93AE840712
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IbbEfNhdauBp for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:04:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 57558402F5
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
 by smtp2.osuosl.org (Postfix) with ESMTPS id 57558402F5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:03:59 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0760.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:18::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Fri, 18 Dec
 2026 11:03:50 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 11:03:50 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 lukma@nabladev.com, neil.armstrong@linaro.org,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 0/5] starfive: Prepare the JH7110 clock,
 reset and pinctrl drivers for JHB100
Date: Fri, 18 Dec 2026 19:03:27 +0800
Message-ID: <20261218110333.2106662-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0025.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::7) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0760:EE_
X-MS-Office365-Filtering-Correlation-Id: eff1521f-97b6-49b0-32e3-08df5cf6986a
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|56012099006|261009223027099003|261102123227099003|261021123027099003|261021121427099003|18002099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: WPV7eWRekSAKeyzE7jkqNfvm6rHNQsuozlxAbjfiGn/TEQ+am4itjAFZrKYZhk9/nNb1h+joBOebyU3lfodxyG7uT6MRvW6lgUkAdzMjzCKq0hagptZBM+Cbuy1mL+gvWVWsGY49xG5Qcw/rkFmqQL7jVCi6EF7vPFer3gPXb3y26hQvOBqs6biIJ94aiGMqD4kWgq0WIV1gK5sx1jDf7nwWEVb47q1pVh3GL6Z6DLuhONy4C4+OfTGmzoWeespcDXZlOS3lrf8Uq6jeBDZa4K33ltU9uKoAlsiKUc2V+JPzy0FlzSSyx9Rvjje6Zwyov5S29d9IIHa/EWV+KcRGHQ05Gt4/Xqoz24QxgTzBuzMiiawJbxrZNhtrbGhmclRmVb//o9gnWFBbQnk0vh0nHAAK34PLu2riadgj/aAlpVmZ9Q15ITSRf82WYJWB7y4OxecRMBDgHYuy/FbzhmgFrLp8jEOP2B1y4lHT5kZpJ41CaObP5xnNWb12YhzHyQEv3hHnWkRhTH3gLN1sPBmNWVeEyLWZ4mmtrLTNaU7DkaHKmZ1lwuaTdQv/VSfXSHfd
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(56012099006)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(18002099003)(261026121527099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Ut4ye0/y8huDyu5xOJMhpk1aQKU5GCQNwykHw3NNiRGCbi72uD7+pob6tmBC?=
 =?us-ascii?Q?AVGwxvLeqboKuZdgr3gzdbCvm7XJjnjsG1uHD/OBbsFTYj96fLNcM6KTYfU4?=
 =?us-ascii?Q?1Pa5HSRukjCtrARrerJu1oavIKtaMD/h7ncogrhetUVV3fxsjVXcpYk4vNJV?=
 =?us-ascii?Q?zN9mCQVYf82Ls8ftXTNO2QvGnCM/ZO7d34B8a/bogGdzNpAeloRUGfrJAc2x?=
 =?us-ascii?Q?HdImH4OBmzZfNnWryJX2dMD9J2ly2d00qICIYUmsKL90P2JUxC4JH1xFvjSE?=
 =?us-ascii?Q?zFSkcYutzWlMbYFPmZxKbcJ4w51J3ohFFQuvFyfOrAE9YvCrk+VjZV/tUENJ?=
 =?us-ascii?Q?RPsSEI6Tj/gc6e0p+z8Rsh2OciP8uVJBdJqcGwx/P6VQLPL7Rb9zOlmH9BwD?=
 =?us-ascii?Q?83fMPjEB9j8QQobgdiS0dX79tcLqgjPKPa0h5gYI7g1Pan2b8e5V/i0ERAKP?=
 =?us-ascii?Q?O7BgauMduVRn/uhzBd1MwbCI3D7sChfJiFPszC0wbsiU5uuhG8unCKdME+AX?=
 =?us-ascii?Q?WWPlbgXWtbnWNJtXThvjtfRzOFoQVy3JJ8pqY2bH8xNaErI3Hx9NKwd5KgIZ?=
 =?us-ascii?Q?Pcs8Cch91aj//z9PUAbJ9uL6iZSDZ9Zm3rl94bkDzaLihdsgyQl6vd3JnaP4?=
 =?us-ascii?Q?BY0P+aAgwZogjl8g9KKzF3wSzwIARB2Gmp0NLCxVYkapIreguDHekFKogTt6?=
 =?us-ascii?Q?RCi+YaiCyW/kGuV/B/sEjOxEXnrLKUfJhfhg32KyuUeg3+Evup3ibMRZj1JB?=
 =?us-ascii?Q?nFZ66CIPMHDpzRDKl/+QbAkwz00pFoTqIqqERNTpfQyplmHjVmtnzMaDnKwl?=
 =?us-ascii?Q?AHBVZ/QjruQwp9GzBjC+V+6uWeGAt8frNVTgaeSVfA1IN/mzUFEP4dLgOSUL?=
 =?us-ascii?Q?B2PrKNA97vuYkXyVM+CGoGolIUaHltilHHg65/8o/nyEZRhSjLeinsAjZdtW?=
 =?us-ascii?Q?PJmR1JvPH/2AOejoy3SphZ8I/9x2d7pRAO39UsomPUH+voYgBeMvei65Ccs7?=
 =?us-ascii?Q?JaNXfVs6LMS51hTT4+nunW+nsqsrMWoqU7kJHLiDQb6EOBt5xM6/U6VBSGuj?=
 =?us-ascii?Q?FV5uog7C1DN7RpPMRGj1kTdAB1auyglWfpTa6qzi60tz4mZZHQ6aZT22/skY?=
 =?us-ascii?Q?X+9iKgcN6/Av0ui0o0i9Y/cZ3XeSoQ66QSjCtdv7Eldpg7iACtWhwScFpmtk?=
 =?us-ascii?Q?kwUH5MqrLYUf6cBy5i2rPw5NUh3HVViNtBBjQX30DCW3AJ2C9O7EWZY61ug8?=
 =?us-ascii?Q?/oc3IZXeQOWV8vI6TMYXnJAVePCrc9zwIvTYpDwT8xQhDHVVJLk0UiBS6+yo?=
 =?us-ascii?Q?+LMeC7rhu8tqzYoFPB6iiNcs3rtt6bJj4jnmlDOE5vUmXxfloqy7V6ydYRtP?=
 =?us-ascii?Q?0pAlaJBzRCdqDn7B+Wtqb+ruQzeUfDfbc1/Rybn1gRjbhEOIyB+YKpiHemim?=
 =?us-ascii?Q?hsIYJGNQwrCv99JMeODOkc80jy/n8HpBOU2rd/LZncM1gR5tEm03pVk4u7gv?=
 =?us-ascii?Q?t0CjSB7G66FHcVHlvgqBq+QuXGkVcI1QG5HXI/IF+6cc0WHVKqh6ly7p5+LR?=
 =?us-ascii?Q?mhbWO4whz9XY6x/8JyBk8McjBtRHOZL++cgz4SN3N2vXeXze6d0l9u+3j5iw?=
 =?us-ascii?Q?wzPfME4H+N4uN0jjsA2atwR3PB/PVzeyUDYXT1vsRz66MHA9T6heYXCQsk+Y?=
 =?us-ascii?Q?EBwwRgCFBcRqBeyIwbQqmyg1v5zSaWh8hYnf+thB5i+QVBSGZGV8VXJigsRM?=
 =?us-ascii?Q?6+W5qzhRZlvK0sIdmwgwWvMZyz8T8Y0=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eff1521f-97b6-49b0-32e3-08df5cf6986a
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:03:50.0757 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BBqmA5Bh0cSGvLz2CR8XdeK4N22xanwx9NIxNHMFX2Bb6DNZkWwHBgecXCRr8FQshNSz0y6c2jUHjjLgHI9YK9xQWfTU+qwHJVEEq7ce3fY=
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The upcoming StarFive JHB100 support adds its clock, reset and pinctrl
drivers next to the JH7110 ones, in drivers/clk/starfive/,
drivers/reset/ and drivers/pinctrl/starfive/, and its Kconfig symbols
carry the vendor name: CLK_STARFIVE_JHB100, RESET_STARFIVE_JHB100 and
PINCTRL_STARFIVE_JHB100. It needs this rework of the JH7110 side:

- CLK_JH7110 and RESET_JH7110, and their SPL variants, get the vendor
  name too. The VisionFive2 defconfig follows.
- The JH7110 clock objects are built only with CLK_STARFIVE_JH7110, and
  the JH7110 pinctrl core with PINCTRL_STARFIVE_JH7110, like its two
  drivers.
- The JH7110 clock header and pinctrl core are named after the SoC.

No functional change for JH7110.

Joshua Yeong (5):
  clk: starfive: Rename CLK_JH7110 to CLK_STARFIVE_JH7110
  reset: starfive: Rename RESET_JH7110 to RESET_STARFIVE_JH7110
  clk: starfive: Build the JH7110 drivers only with CLK_STARFIVE_JH7110
  clk: starfive: Rename clk.h to clk-jh7110.h
  pinctrl: starfive: Rename pinctrl-starfive.c to pinctrl-jh7110.c

 arch/riscv/cpu/jh7110/Kconfig                                 | 4 ++--
 configs/starfive_visionfive2_defconfig                        | 2 +-
 drivers/clk/Makefile                                          | 2 +-
 drivers/clk/starfive/Kconfig                                  | 4 ++--
 drivers/clk/starfive/Makefile                                 | 4 ++--
 drivers/clk/starfive/clk-jh7110-pll.c                         | 2 +-
 drivers/clk/starfive/clk-jh7110.c                             | 2 +-
 drivers/clk/starfive/{clk.h => clk-jh7110.h}                  | 0
 drivers/pci/Kconfig                                           | 4 ++--
 drivers/pinctrl/starfive/Makefile                             | 3 +--
 .../pinctrl/starfive/{pinctrl-starfive.c => pinctrl-jh7110.c} | 0
 drivers/reset/Kconfig                                         | 4 ++--
 drivers/reset/Makefile                                        | 2 +-
 13 files changed, 16 insertions(+), 17 deletions(-)
 rename drivers/clk/starfive/{clk.h => clk-jh7110.h} (100%)
 rename drivers/pinctrl/starfive/{pinctrl-starfive.c => pinctrl-jh7110.c} (100%)

-- 
2.43.0

