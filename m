Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99752606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 19:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AAVIze3o
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 30E7440BC6;
	Sat, 19 Dec 2026 19:12:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pxd-6g3gtfuG; Sat, 19 Dec 2026 19:12:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2377840BCE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797707554;
	b=bMRw+oth0KD8GWri5e1AN8gdSFoCrvXwXMAqwZ4tPUmZLYaCYNGjYzvgBzg9MQqtmHpz
	 xTqouADD1tTYDkzIVDOUZFl9DwqqpmRu/Rt01kSFdGbbQQV/v0t9whAzf52f9IELopxFW
	 fYgN/XH3YBzmrFSceesbgmoHKmbheVe36tOUO8mcbZ3PfWC14m7TmuTtBWOW51+40JgDR
	 pzCYDFhK6+Jh4Byu1uuOEbfwx9w87FJksc2NxMb0qYQJqSDsjpM+rzEP4TrfK7qS+A+fj
	 PEAtTaO1FkxjonYMM+GucC4114tGAJqoxyvWD9esr1WB8OnOOudf6TEHgJYVc1VwbDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797707554;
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
	bh=SLHgvO8VN5/RifxGqZPZy93Qu2w3ftkR6YBS7BDL294=;
	b=H6kl16fj19aWcNTMVvviJyDhTa3X/k/Qn+YinWNTR40H5wmKtXnngvq3WXTqZDKvz7/4
	 V3fkRgZLr1Qx9Yk4vjCbvpK7meYVqjGwXYT5T6STszAR9tgYpdjABDXK/aZjeIA/cu54Q
	 48jgs6rgrLTyYVVEnR17xdvIRNjXsmWDCXuVF5AQhvJJshw2UGlC7eAEbulZDPNAmVh7v
	 mCqdOdUt/+1z6NskYrsCddUIZuFi7AWvN6BjBqbzh1jVp6+PxapLH71CqgCVn2QWtVfRN
	 qRYWREOoUKZxtiY72KZhGM+KklnY0/oQKSevvbFTdTZgZITVfAU6/m7U5TkGww7o+tw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797707554;
	bh=SLHgvO8VN5/RifxGqZPZy93Qu2w3ftkR6YBS7BDL294=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AAVIze3ohHD8wxkoKmWQ4tVfO6jaLXEG3uZuqdrubxSSh3aLZopZXC9B/hLskmsJs
	 Gpuky41ll4/8z6m205PloIYwdExas8v3ldbufakaKh/kqCGmdF7yfSQZphuHVIdAMG
	 YZsWUf9gfzJ8iTfBH+lLIMfjdb+0awbBceX9tHdOXsnr8en3oVH2/XU59HgyOQl0YW
	 Fvi7cKrfKxJQqg/lGkVI5Pc/AgdouRrHgrfPRU2oriJ3h7Db33kAHyL5Ml8jkhD9e1
	 /Df1GrDq6KwndjbIsIdA+9Oxm+kFZQY9JpY8y+QmWMW6GqyD1Orb0v4tkXKrySmR3F
	 y/wYT7974nsjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2377840BCE;
	Sat, 19 Dec 2026 19:12:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E1721A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5D4AB40BBA
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KR1XyOirzwxO for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 19:12:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D590D40BC6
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
 by smtp4.osuosl.org (Postfix) with ESMTPS id D590D40BC6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:27 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0520.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 19:12:17 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 19:12:17 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, leo.liang@sifive.com, tim609@andestech.com,
 me@ziyao.cc, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 03/11] riscv: dts: jhb100: Add the U-Boot overlays and binman
 image
Date: Sun, 20 Dec 2026 03:11:50 +0800
Message-ID: <20261219191158.2358549-4-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 85a18500-6a57-4db6-57c7-08df5e03ff28
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|52116014|376014|1800799024|56012099006|6133799003|261009223027099003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261028144727099003|261026135527099003|261026140227099003|261026130827099003|261026121527099003|261022113327099003|261022105027099003|261021123027099003|261022115727099003|261022075727099003|261021135927099003|261021130227099003|261021133027099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: JrCyLj91me1SAOXO2+Y/+5ZpYAsH1vy/Wppp5jo0+4xZ2rxnTqfUGqbXs15cJ6tt34iG+rLvfn5aKHV7sOWvV3QorvMBdBINZLovBiZKrau1IBfR5MPAk4T0H+9cF2LJBGAbHlIfh+9tPDpI2rt/lIiKpg8RBghvY7m0fSw/5aUwDDcTmkGok9YU/a0fy2pDUkNrrU16rrTonAMVRU1nYshlOT2uhBKxPuZjgXa4lAVMsq/jZ2kxORPnuLHMX8BuJpl787daC/fnTT3Hqw8oMFRF9rgiGJVJfAEI1R7K+mSx9ibansYQV3lZQg9PHFm+nY/8wlfc0cS6wjz0vWB01pDMrI92EnePblAIPPu066Dqz0WJiFt5E9ep5MLj1/kdzv973FVthfOUgI1bCJ8XF8J/+Bhs5XT8tMWz/uoMWrtzL/QeuOwACSBIikhR8jXgFICG/c9XGclT9G4Bswvf+m5oq4r65BPL3XR8BrXuzmQAiKYRLLY1IlHVBouDBg9Gemfo1ZIXJFSvxmR0et+4pIhCawFKQAORIQT3tr/z4GF7hlxWVb9uLW2z/h+yqGfz
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(56012099006)(6133799003)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261028144727099003)(261026135527099003)(261026140227099003)(261026130827099003)(261026121527099003)(261022113327099003)(261022105027099003)(261021123027099003)(261022115727099003)(261022075727099003)(261021135927099003)(261021130227099003)(261021133027099003)(261021121427099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FSo1pQUwyKYKHOAU1HANindUZTHwfJ7DI67IYmK4o11XWaql5u8BYa+EIoCz?=
 =?us-ascii?Q?LXJpMhk9WBldPzg0OJz+VZbcXYDUb34XIJJy8xWuD7o8IldOlnHiuWZzNCAE?=
 =?us-ascii?Q?px7rJ/vxnAhSzO6GYnwEnakdszwzjm7RAHrI1D7AInOrrX4PJ7uTV2jtSDXO?=
 =?us-ascii?Q?KPBkNMTA/4S/gU1/firl6Oe31pQJxHuyOIv2ZvN3/ofGn+jPyQPWyzT6IAqX?=
 =?us-ascii?Q?P7pjhHM4Dd/GI1zI+LNKCLQrd0ZQT/jHF4XwJDhKRATGKAbdqjGTWa3RSDVo?=
 =?us-ascii?Q?JrGtCI7oGEu+oQQMsSbAF95ARFKtPuSbWU9fyG50uvE2PBvj8jdyIpRX2iX2?=
 =?us-ascii?Q?LktVnUh5aV3Ax3SDrYPH3bxGtYvOP6yIayuHKb0Gzf8nTg+gwJ88JU/rFvxG?=
 =?us-ascii?Q?yMlVDjmcsGx6WeldmAY3gBDoBN22iUG/CFDmAn9Cgv2gBZtPkldncynM5ZJM?=
 =?us-ascii?Q?VGIX+XpK3l6G9zSMUcE9rBZn1qm+xqyvQL8T/GzfWY0w/WIscweTMdXQISPw?=
 =?us-ascii?Q?SSZ5DQ8ohbYtk3NNrHowNC+kUDCHA18WGNPGsuGegF/6feYte7Gr2V9Tmlrz?=
 =?us-ascii?Q?6yYR9w1MScrf9bJnVVSUVcyLcJ6/jqHm4Ke+A2BUauF1LLozDytQSpTDnFdR?=
 =?us-ascii?Q?LrhTybx4iTxi2txJb/flKVNxvpmy8aDn8CT/8Le8Kcp+R2yCbs4VHEdAzLKA?=
 =?us-ascii?Q?lVOmIStAAE84SsLorx+nuCydlT4XJXIWFsLiCHIhuT71jv6M3t254ZnKgXNc?=
 =?us-ascii?Q?6jxw9bejNXQllaz9ypdTvTnFi7GJZNgHn/V9NnMdVg5O0NrKiNas5epp2mj8?=
 =?us-ascii?Q?R+dcgndaUvAW1yB/NR8l8L/Nt5RP1dnkpmUYAk/yv2PI0DoSYb0RJHEL5+17?=
 =?us-ascii?Q?wtJUSxRlN4usfWHoIQQ3GSvJU52we7zqeko5O2OIkvnHtZ/IJz9RuzAAdXkF?=
 =?us-ascii?Q?AZsiFEfZvIiXLHcvJR7uzaqq5jk7dbbB59ulwHDMol7WS+rjXlQ4PYesH6ZM?=
 =?us-ascii?Q?IYWtyBfxDKbFXiKanmF8Xt0sIoppHUvggKZW5JlMwVr0Zk93Nifb6GIaajA2?=
 =?us-ascii?Q?XkNepg6DxxDIqAQIuvntw+93UVpZW5JOvLNi7G0iKihzDKsZBY2+hztUmCrr?=
 =?us-ascii?Q?i6M3IC+isSRdSkyAh3ITFISP6C4wLGJV7yE0HjeWdVfa7UtR9GYJy0sgaR4s?=
 =?us-ascii?Q?sMFJtOdV78Ff9oX1ifIc/0Q5u8jUlrEaLT8MOchg/gXXcN8gCe9nCkzkxyuG?=
 =?us-ascii?Q?7ZucOfV2jwtUvrsjQZwjQOypNXdOkR3sJKgI8axGgzmcOpVJ7fQ9aesKf4XO?=
 =?us-ascii?Q?iHYZnXcODHd8Xtk8R4o/n76jkLzeXxiVFD1xcCU9r2l/5ZAwZ8W7+LRw/wjY?=
 =?us-ascii?Q?n1cPb/fp0RJsvXqG+2Oc+Go4ghGmqLrMzg5eQDtKv03YtQLYB8V2j4+dwnLP?=
 =?us-ascii?Q?G24KKJwa8jB49voteTyxipO9pJPoKXV9VvjFbh2NMs0vp2mXavvV9gjXeG/F?=
 =?us-ascii?Q?8PqmuIJKKJ/8vxRvBOgZI9gUgXdhuQ0qI1gd18FziSYi8olLlUYZofsHsfBP?=
 =?us-ascii?Q?ZH4Y62EfE4bixefVcR0m4ZOcVDjpbqMrQMfEB72jmUZyW3OHdhBbgP5L/utl?=
 =?us-ascii?Q?qpwEZ6zNni8ql6CIQkH8RzzIAms9mm7JGY3m2aK9TBjcmn0tVJrSaGVeQ5wv?=
 =?us-ascii?Q?EhhgZuw2EMzTawIstfULTCHIGxq2gE1ekpIMwkytGz0jpU3bf+nRKV1eZ6oy?=
 =?us-ascii?Q?KkKP3M18s9tGzgYaLdHZTDsOGfHyVm0=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 85a18500-6a57-4db6-57c7-08df5e03ff28
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 19:12:17.0087 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aKUuWVIz7eu3uBf5CMYaBZCE05rIBnYzs0tBaZe+uPO40CPj8nVTbQgAQGaobzEJkTag0ASy0S/aNrqsPqYXbhDlsTq4E1uR94Tnm1g12pc=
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

Add jhb100-u-boot.dtsi with the timer, the OpenSBI domain
configuration, the RPMI mailbox and its service groups, the bootph
properties and the binman description of u-boot.itb. Add
jhb100-crg-u-boot.dtsi with the fixed PLL rates of the CRG drivers.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 arch/riscv/dts/jhb100-crg-u-boot.dtsi | 132 +++++++++++++++
 arch/riscv/dts/jhb100-u-boot.dtsi     | 234 ++++++++++++++++++++++++++
 2 files changed, 366 insertions(+)
 create mode 100644 arch/riscv/dts/jhb100-crg-u-boot.dtsi
 create mode 100644 arch/riscv/dts/jhb100-u-boot.dtsi

diff --git a/arch/riscv/dts/jhb100-crg-u-boot.dtsi b/arch/riscv/dts/jhb100-crg-u-boot.dtsi
new file mode 100644
index 00000000000..84ccb545ce9
--- /dev/null
+++ b/arch/riscv/dts/jhb100-crg-u-boot.dtsi
@@ -0,0 +1,132 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+/ {
+	pll2: pll2 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <903168000>;
+		bootph-pre-ram;
+	};
+
+	pll4: pll4 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <100700000>;
+		bootph-pre-ram;
+	};
+
+	pll5: pll5 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <100700000>;
+		bootph-pre-ram;
+	};
+
+	pll6: pll6 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <2400000000>;
+		bootph-pre-ram;
+	};
+
+	pll7: pll7 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <1950000000>;
+		bootph-pre-ram;
+	};
+};
+
+&per2_gmac2_rgmii_rx {
+	bootph-pre-ram;
+};
+
+&per2_gmac2_rmii_ref {
+	bootph-pre-ram;
+};
+
+&per2_gmac3_sgmii_tx {
+	bootph-pre-ram;
+};
+
+&per2_gmac3_sgmii_rx {
+	bootph-pre-ram;
+};
+
+&per3_gmac0_rmii_rclki {
+	bootph-pre-ram;
+};
+
+&per3_gmac1_sgmii_tx {
+	bootph-pre-ram;
+};
+
+&per3_gmac1_sgmii_rx {
+	bootph-pre-ram;
+};
+
+&pvt_aon {
+	bootph-pre-ram;
+};
+
+&per0crg {
+	bootph-pre-ram;
+	clocks = <&osc>, <&pll6>,
+		 <&sys0crg JHB100_SYS0CLK_BMCPER0_400>,
+		 <&sys0crg JHB100_SYS0CLK_BMCPER0_800>,
+		 <&sys0crg JHB100_SYS0CLK_BMCPER0_600>,
+		 <&sys2crg JHB100_SYS2CLK_BMCPER0_200>;
+};
+
+&per1crg {
+	bootph-pre-ram;
+	clocks = <&pll7>,
+		 <&sys0crg JHB100_SYS0CLK_BMCPER1_600>,
+		 <&sys0crg JHB100_SYS0CLK_BMCPER1_800>,
+		 <&sys2crg JHB100_SYS2CLK_BMCPER1_200>,
+		 <&sys2crg JHB100_SYS2CLK_BMCPER1_143>;
+};
+
+&sys0crg {
+	bootph-pre-ram;
+	clocks = <&osc>, <&pll0>, <&pll1>, <&pll2>;
+};
+
+&sys1crg {
+	bootph-pre-ram;
+	clocks = <&osc>, <&pll0>, <&pll1>, <&pll2>,
+		 <&pll4>, <&pll5>, <&sys0crg JHB100_SYS0CLK_NPU_600>;
+};
+
+&osc {
+	bootph-pre-ram;
+};
+
+&pll0 {
+	bootph-pre-ram;
+};
+
+&pll1 {
+	bootph-pre-ram;
+};
+
+&sys2crg {
+	bootph-pre-ram;
+};
+
+&per2crg {
+	bootph-pre-ram;
+};
+
+&per3crg {
+	bootph-pre-ram;
+};
+
+&cpucrg {
+	bootph-pre-ram;
+};
diff --git a/arch/riscv/dts/jhb100-u-boot.dtsi b/arch/riscv/dts/jhb100-u-boot.dtsi
new file mode 100644
index 00000000000..4f5cef08326
--- /dev/null
+++ b/arch/riscv/dts/jhb100-u-boot.dtsi
@@ -0,0 +1,234 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include "jhb100-crg-u-boot.dtsi"
+#include "binman.dtsi"
+
+/ {
+	timer {
+		compatible = "riscv,timer";
+		bootph-some-ram;
+	};
+
+	chosen {
+		bootph-pre-ram;
+
+		opensbi-domains {
+			compatible = "opensbi,domain,config";
+
+			ro_region: ro-region@404018000 {
+				compatible = "opensbi,domain,memregion";
+				base = <0x4 0x04018000>;
+				order = <15>;
+				access-type = <0x08>;
+				starfive,iopmp-attr = <0x3>;
+				starfive,iopmp-srcid-mask = <0x00000003 0xffffffff>;
+				clear-on-boot;
+			};
+
+			ro_region2: ro-region@44018000 {
+				compatible = "opensbi,domain,memregion";
+				base = <0x0 0x44018000>;
+				order = <15>;
+				access-type = <0x08>;
+				starfive,iopmp-attr = <0x3>;
+				starfive,iopmp-srcid-mask = <0x00000003 0xffffffff>;
+				clear-on-boot;
+			};
+
+			allaccess: all-access@0 {
+				compatible = "opensbi,domain,memregion";
+				base = <0x0 0x0>;
+				order = <64>;
+			};
+
+			rootdomain: user-domain {
+				compatible = "opensbi,domain,instance";
+				possible-harts = <&cpu0 &cpu1 &cpu2 &cpu3>;
+				regions = <&ro_region 0x08>, <&ro_region2 0x08>,
+					  <&allaccess 0x3f>;
+				system-reset-allowed;
+				system-suspend-allowed;
+			};
+		};
+	};
+
+	cpus {
+		bootph-pre-ram;
+
+		cpu@0 {
+			bootph-pre-ram;
+			opensbi-domain = <&rootdomain>;
+		};
+
+		cpu@1 {
+			bootph-pre-ram;
+			opensbi-domain = <&rootdomain>;
+		};
+
+		cpu@2 {
+			bootph-pre-ram;
+			opensbi-domain = <&rootdomain>;
+		};
+
+		cpu@3 {
+			bootph-pre-ram;
+			opensbi-domain = <&rootdomain>;
+		};
+	};
+
+	memory {
+		bootph-pre-ram;
+	};
+
+	reserved-memory {
+		bootph-pre-ram;
+	};
+
+	soc {
+		bootph-pre-ram;
+
+		rpmi: rpmi-shmem@12c10000 {
+			compatible = "riscv,rpmi-shmem-mbox";
+			reg = <0x0 0x12c10000 0x0 0x400>,
+			      <0x0 0x12c10400 0x0 0x400>,
+			      <0x0 0x12c10800 0x0 0x400>,
+			      <0x0 0x12c10c00 0x0 0x400>,
+			      <0x0 0x12c08000 0x0 0x8000>;
+			reg-names = "a2p-req", "p2a-ack", "p2a-req",
+				    "a2p-ack", "db-reg";
+			#mbox-cells = <0x01>;
+			riscv,slot-size = <0x40>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			performance@10 {
+				reg = <0x0a>;
+				riscv,sbi-mpxy-channel-id = <0x1003>;
+				mboxes = <&rpmi 0x0a>;
+				compatible = "riscv,rpmi-mpxy-performance";
+			};
+
+			power-domain@9 {
+				reg = <0x09>;
+				riscv,sbi-mpxy-channel-id = <0x1002>;
+				mboxes = <&rpmi 0x09>;
+				compatible = "riscv,rpmi-mpxy-device-power";
+			};
+
+			sec-boot@8000 {
+				reg = <0x8000>;
+				riscv,sbi-mpxy-channel-id = <0x1005>;
+				mboxes = <&rpmi 0x8000>;
+				compatible = "riscv,rpmi-mpxy-jhb100-sec", "riscv,rpmi-jhb100-sec";
+			};
+
+			hsm@4 {
+				reg = <0x0 0x0a200000 0x0 0x4000>;
+				mboxes = <&rpmi 0x05>;
+				compatible = "riscv,jhb100-rpmi-hsm";
+			};
+
+			sysreset@2 {
+				reg = <0x0 0x14110000 0x0 0x2000>,
+				      <0x0 0x13010000 0x0 0x4000>,
+				      <0x0 0x14112000 0x0 0x2000>;
+				mboxes = <&rpmi 0x03>;
+				compatible = "riscv,jhb100-rpmi-system-reset";
+			};
+		};
+	};
+};
+
+&cpu0_intc {
+	bootph-pre-ram;
+};
+
+&cpu1_intc {
+	bootph-pre-ram;
+};
+
+&cpu2_intc {
+	bootph-pre-ram;
+};
+
+&cpu3_intc {
+	bootph-pre-ram;
+};
+
+&uart6 {
+	bootph-pre-ram;
+	bootph-some-ram;
+	/delete-property/ clock-frequency;
+};
+
+&clint {
+	bootph-pre-ram;
+};
+
+&plic {
+	bootph-pre-ram;
+};
+
+&pinctrl_per0 {
+	bootph-pre-ram;
+};
+
+&pinctrl_per1 {
+	bootph-pre-ram;
+};
+
+&pinctrl_per2 {
+	bootph-pre-ram;
+};
+
+&pinctrl_per2pok {
+	bootph-pre-ram;
+};
+
+&pinctrl_per3 {
+	bootph-pre-ram;
+};
+
+&pinctrl_sys0 {
+	bootph-pre-ram;
+};
+
+&pinctrl_sys1 {
+	bootph-pre-ram;
+};
+
+&pinctrl_sys2 {
+	gpiow-vref = <JHB100_PINVREF_3_3V>;
+	bootph-pre-ram;
+	bootph-some-ram;
+
+	uart6-grp {
+		bootph-pre-ram;
+		bootph-some-ram;
+
+		uart6-tx-pins {
+			drive-strength = <12>;
+			bootph-pre-ram;
+			bootph-some-ram;
+		};
+
+		uart6-rx-pins {
+			drive-strength = <12>;
+			bootph-pre-ram;
+			bootph-some-ram;
+		};
+	};
+};
+
+&pinctrl_emmc {
+	bootph-pre-ram;
+};
+
+&per1_syscon {
+	bootph-pre-ram;
+};
-- 
2.43.0

