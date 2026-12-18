Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FFC606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TyABBUM4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD3426100F;
	Fri, 18 Dec 2026 21:29:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AmSemIZzZbIH; Fri, 18 Dec 2026 21:28:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 58EC061011
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797629335;
	b=VTajpeN6fbyxN9T17koylUIducXZoCo+FHlMMAs+RpIdvkqzKTm+/0k1p2tKtX9tSinW
	 O3VcxYFSbZdTfl55S2UpKj+7YCURaiWqN3n6Jnd0lEAlv1Ecf36WIjdREdG56OlGhMhJj
	 Dt5J9MBgnZeHqtGBT/kfcjUCodps58QTR/ffxGgsum1xUFsKFn/jvf2+jjACneqSOXcvQ
	 iqhPCmVcKa5Um5mjKSUp7b6kjmJFjVwcEmDD5Kas6XHojoJ+cg1ogbSH8SDKQprhCTiWr
	 hwgpTsOB9Zm0cCnmNucZ26P15MoM50SIyl1m6VR2t/1y/fWbf+hOVPqtTnKXsqi4c0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797629335;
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
	bh=/CvLs+456a3AcCsKlOM0/UBO3PWPUqBmWPR1RPVfDl4=;
	b=bxyClGfWAxd278xHCPtyV9ybxFOL+MvPFhy3bT7lozHCftQeJxcDvhQIpec5xf7fxhMN
	 BV65FL9DQd4EhxYow/pkkVWkRmIe6d6TbdjLD0t8I1WXgcohSQRngVxKAhUTSg+HlyqEa
	 mb5nLn7spy426r6FNBf0yH3i9VFf1vr2N3jL3soer7AeRj854Jj7gWgF8W+ISbjmVmLlx
	 GcpLvFsW3Xsp6uG5ciomIdkqbP8XKlCniu61d7DmAN3N1mKK3x6AYmLgJoU0fDOr70uTb
	 UplBP+JT1SACzxWKYBbPgHL3EyVkJ2zpEUJKiYmKow1q+Tck7ug0RDVAmnvgZvoxCGQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797629335;
	bh=/CvLs+456a3AcCsKlOM0/UBO3PWPUqBmWPR1RPVfDl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TyABBUM43KT4QPuhFq+3to6el1KYBimuYrDGEqrAFpxr43ReIjNA2YpemtRpg3lS6
	 46P5g1MS0dyx9iL6mKwDkYYhugDt8pDXSFjnBV0S/22gi9oaxLyoVYUq71UkAwQQPj
	 S8aMERlJmUwjjPnamtlemVT8GcUdAvrLGayMNUG4sChmZ9IF3K7nImftzOf4nPM6th
	 CSd8L0CSe23QY+U04bPpmRoDKciEwbgySpR1tuy3YVcOpxuz10GoQyy4lmMXMShKqk
	 Fc24m4tLQoNR1IVzI0OZ6/D17zdvV1zE810vsj71XO7AY8UDmoYCB+Hr/QmGEOGMrl
	 jt7r97INVIhlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58EC061011;
	Fri, 18 Dec 2026 21:28:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D1C230A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2313161007
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id todFIvi7NPNa for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:28:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6D8266100E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::71d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::71d;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2071d.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::71d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6D8266100E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:48 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0838.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 21:28:44 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 21:28:42 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 lukma@nabladev.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 2/4] clk: starfive: Add the JHB100 peripheral-0 CRG driver
Date: Sat, 19 Dec 2026 05:28:23 +0800
Message-ID: <20261218212825.3992350-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218212825.3992350-1-joshua.yeong@starfivetech.com>
References: <20261218212825.3992350-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0021.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::30) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0838:EE_
X-MS-Office365-Filtering-Correlation-Id: 2266cc38-ab6b-4d73-ef6e-08df5d4de388
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|22082099003|261026121527099003|38350700014|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: gMbvGgvH+tJvOQhOuH8Oxs+6J5+Ybi9djv/0/qNZjpGin3gIULVs56R7wNYtmk1Sk43LHNCyin5ZgoZb78NxtxTW4nQfwadrCFMCDUpI/MmjuFSJRW55nAqrVNbxO4HnqoOfF060/xQQyxFFyc28z3JDmAQ0MLr9bDXU2r3+jJUC0Wdo0zcPSxLqMtOFglFE0uOsn6o6bOvKh3mfBmu1XoLo9ufY7bAFh57JgupLlnwDbQ/dQQGN2nn8v+O9RifJaAnMKHozrjW2TOWFTejRLuJAgaKSYv/r5u2Ld0HSY+NRQ6oD1CU7tokY9LnVo6l6VeGGNAMXX9dA4r7MPaO8LeVMXhjfwZq0s/7/3Jpyx+UAAOReeFjRAik0RA0Md9tCX3fZKPC0qab6hOExri9JCGXUJaPGygwPWmV/qd7O3TaPvh4PtpqTVZ1cuqU538CBgq5jsIMIcc2aIC9Ep79qUegZilDRkdxS5emmC5Lu7yz8+OBd1EpvScxE2hdiIpbz/ZodYrLktL+YojX9yxKViT9/MeZo0543MnE7gWTUcFIDTVEr8B8ppVFPRY+qn7L9
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(22082099003)(261026121527099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2m0urfyw9IUczhSQ00nFRbHbAv1OrKEJWh8R0a2JFT6DbbHEsnUo/lpTQTBo?=
 =?us-ascii?Q?EEBQI2SJPwMEDHbqtdz9QM8znHGpGoOvcELXPYw27O9qL7VY3CQrUCQ61PSf?=
 =?us-ascii?Q?ib/vREDg9twmhG1gUQ+mVuXiiRfpaA09F3dp6y3pBnyDmr8SfLC+Q8y5Y+f1?=
 =?us-ascii?Q?iHfG5M1cjcgN16rxyIsLdSWp6H1PhRiIWMnQDNw3dI9yriYGH3ApvOGczVwj?=
 =?us-ascii?Q?cCu+0sjwmRGanZYfKZ6cpbHiburVvAD8ebhMzz/VcskLvQFpDZjHjHZPvfRD?=
 =?us-ascii?Q?wd0i6pDKp/XxPDdx8AlSdc2d9FjNQT/dvT63n7E5YztfwboLxI1rd9StctRo?=
 =?us-ascii?Q?I03q8pCKSeaopBbd/2aXGXQrNGWTrX8QBCE04zV9I1OsgC5bZ0qcRrshB/h2?=
 =?us-ascii?Q?6m/3wJNXrzFMJF5DzJcYGlp2u3PCJ5l4EV9kUhrl8eggxGapJ2QM9dR62VwV?=
 =?us-ascii?Q?sLG/3Fk2Kk6hUdr5L+Zw0Dh+zXtJy4jEWOAx0aBWgRZPeNsr+Rer615KiGpP?=
 =?us-ascii?Q?UH7wja1LbEEoOVifKP2333Gqy0lyQAVpVD5tLdIEkHHmqqnULoBxtLX6/Rjc?=
 =?us-ascii?Q?TALFJFdEN4QHqDd+A40Y37flq4gVPMtQj3ZtTcRkkHJ7ATPwWrQil4ElTX9t?=
 =?us-ascii?Q?Qn8URJkS408XdvYiLIyncZkgDjEMMrFRsaP29TzxljBM2wBJ9gdrHFadwvTy?=
 =?us-ascii?Q?PPBlL/pHjymSrzRUZZWoAZIX6dzYpSd9Ueid/qopECnWfjnU6H7Opq5vFq75?=
 =?us-ascii?Q?g01RTDj+R3licdqfugtu3EL5reqj4SHJavWeo9/uz4xjZL/f9x1DAWDO0pnn?=
 =?us-ascii?Q?VbH1dxlO/YVflWY1E0MErCKN044dAbo9PrmGL+pu1xrRNqS/sUjnm+K6fmNd?=
 =?us-ascii?Q?sJJhm+MiMge3ZoUDjQYE42j+D40g5mdV+R61W3AOO3/5tOsAVE/CvJwot5TW?=
 =?us-ascii?Q?CVWvUFT6wotWWXDRpjTeBXvAGe3en/X87gap2a0xFhEI2oZ+XiyLZ9XIzCZ4?=
 =?us-ascii?Q?lQT+9Ahya750j1l7drb293s/rkvfPn2ze/5h8kgUEyps7AX/AePFh5BwMwIR?=
 =?us-ascii?Q?PHMJhzNvMF0kKzvFavGyOepYZj00K+z5rYB2aSFIb480PKyCp3L1SmJjy3Ry?=
 =?us-ascii?Q?19MnjF5IRUZHEqxKvpLFqeYBlEtMGlEqBEAeaQQN0K0xVZ4VP1FGhJt1RQoO?=
 =?us-ascii?Q?0d8ex4Vl2IGt8Oh5TxQQrJNlVRJAVmcmwB6ZsXOH5G3q/bnyFHiQQeawBo63?=
 =?us-ascii?Q?7wkhG+9QoSnrlG5+lkfkz9rk9iaNvAqG3Rl2eLruX/2tX5xttYpye30AJOa0?=
 =?us-ascii?Q?9sMmJup0Ni1ftevjfKa/ziufaXM+8bbnfoYZSu+FWDz/JeodY3JJ2aVkNh7o?=
 =?us-ascii?Q?Plx9VPJUV+bu2/iwlEK1haG6yUr/O32CoAK4hFonEtdhDXwBVeJwtGWa5ihW?=
 =?us-ascii?Q?KnDiA1qAu9Moj5VJv/TcxIi3Y9emOQLtoDjRB13s43fsHJR85gNqbpuTEZ2Z?=
 =?us-ascii?Q?gWzeirwxW3Nc19dzb3cRViGPReJ5N0aNlEoQYb7tZeH1LrT5Btk6wsZ+Osqf?=
 =?us-ascii?Q?DeQza/K8/jmqf4qm4pOaBAhsqcQHLtKMIfK/iauhfDQ/wKuJHd0PzhkQpJoe?=
 =?us-ascii?Q?6W/WzFrlqXGbkPf65ok8BdsGfj0m+v5yRVUS7MjVaCSasGOi7DlQZjtgZAaf?=
 =?us-ascii?Q?EOz25HcyPRRC+MWQAlI2ogJiXEBkiMfYIp6Rrc5v64NnRYBi3xYc6kuNY0pB?=
 =?us-ascii?Q?clMU8/P4WQT8SEkwHcuRAdwSu97L4rs=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2266cc38-ab6b-4d73-ef6e-08df5d4de388
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:28:42.3177 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7rxcpn1GEFfvh9PBJ4ZUGmmhKyDnHNotsUgisW27WWbAoQB5NShHJn7Py1XXARt3JdyzBZzvw3m1TQg68BrXjaEmxEpuDiCjBGV7f4KEkcw=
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

Add the driver of the JHB100 peripheral-0 CRG domain, which clocks the
UARTs, the I2C and I3C controllers, the timers and watchdogs, and
their DMA controllers.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/clk/starfive/Kconfig           |   7 +
 drivers/clk/starfive/Makefile          |   1 +
 drivers/clk/starfive/clk-jhb100-per0.c | 692 +++++++++++++++++++++++++
 3 files changed, 700 insertions(+)
 create mode 100644 drivers/clk/starfive/clk-jhb100-per0.c

diff --git a/drivers/clk/starfive/Kconfig b/drivers/clk/starfive/Kconfig
index 88e7b0bff41..362d100ec11 100644
--- a/drivers/clk/starfive/Kconfig
+++ b/drivers/clk/starfive/Kconfig
@@ -40,3 +40,10 @@ config CLK_STARFIVE_JHB100_SYS
 	help
 	  Say yes here to support the System clock controller
 	  on the StarFive JHB100 SoC.
+
+config CLK_STARFIVE_JHB100_PER0
+	bool "StarFive JHB100 Peripheral-0 clock support"
+	depends on CLK_STARFIVE_JHB100_SYS
+	help
+	  Say yes here to support Peripheral-0 Clock Driver
+	  on the StarFive JHB100 SoC.
diff --git a/drivers/clk/starfive/Makefile b/drivers/clk/starfive/Makefile
index f6dde49a87d..7a45d275f8f 100644
--- a/drivers/clk/starfive/Makefile
+++ b/drivers/clk/starfive/Makefile
@@ -8,3 +8,4 @@ obj-$(CONFIG_CLK_STARFIVE_JHB100)		+= clk-jhb100.o
 obj-$(CONFIG_CLK_STARFIVE_JHB100_SYS)		+= clk-jhb100-sys.o
 obj-$(CONFIG_CLK_STARFIVE_JHB100_SYS)		+= clk-jhb100-sys1.o
 obj-$(CONFIG_CLK_STARFIVE_JHB100_SYS)		+= clk-jhb100-sys2.o
+obj-$(CONFIG_CLK_STARFIVE_JHB100_PER0)		+= clk-jhb100-per0.o
diff --git a/drivers/clk/starfive/clk-jhb100-per0.c b/drivers/clk/starfive/clk-jhb100-per0.c
new file mode 100644
index 00000000000..f1e27cf2018
--- /dev/null
+++ b/drivers/clk/starfive/clk-jhb100-per0.c
@@ -0,0 +1,692 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author:	ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author:	Joshua Yeong <joshua.yeong@starfivetech.com>
+ *
+ */
+
+#include <dm.h>
+#include <dt-bindings/clock/starfive,jhb100-crg.h>
+#include <linux/clk-provider.h>
+#include "clk-jhb100.h"
+
+#ifdef CONFIG_SPL_BUILD
+static struct clk_info per0crg_clk_info[] = {
+#ifdef CONFIG_SYS_NS16550
+	{ JHB100_PER0CLK_600_DIV6,		"per0_600_div6",
+		"per0_600",		NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_PER0CLK_SCLK_UART4,		"sclk_uart4",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART5,		"sclk_uart5",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART6,		"sclk_uart6",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART7,		"sclk_uart7",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART8,		"sclk_uart8",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART9,		"sclk_uart9",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART10,		"sclk_uart10",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART11,		"sclk_uart11",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART12,		"sclk_uart12",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART13,		"sclk_uart13",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART14,		"sclk_uart14",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART0,		"apb_uart0",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART1,		"apb_uart1",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART2,		"apb_uart2",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART3,		"apb_uart3",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART4,		"apb_uart4",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART5,		"apb_uart5",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART6,		"apb_uart6",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART7,		"apb_uart7",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART8,		"apb_uart8",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART9,		"apb_uart9",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART10,		"apb_uart10",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART11,		"apb_uart11",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART12,		"apb_uart12",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART13,		"apb_uart13",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART14,		"apb_uart14",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART4,	"main_icg_en_uart4",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART5,	"main_icg_en_uart5",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART6,	"main_icg_en_uart6",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART7,	"main_icg_en_uart7",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART8,	"main_icg_en_uart8",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART9,	"main_icg_en_uart9",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART10,	"main_icg_en_uart10",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART11,	"main_icg_en_uart11",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART12,	"main_icg_en_uart12",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART13,	"main_icg_en_uart13",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART14,	"main_icg_en_uart14",
+		"osc",			NULL,	CLK_GATE,	0 },
+#endif
+#ifdef CONFIG_WDT_STARFIVE_JHB100
+	{ JHB100_PER0CLK_WDOGCLK_WDT0,		"wdogclk_wdt0",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_WDOGCLK_WDT1,		"wdogclk_wdt1",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_WDOGCLK_WDT2,		"wdogclk_wdt2",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_WDOGCLK_WDT3,		"wdogclk_wdt3",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_WDOGCLK_WDT_EXTERNAL,	"wdogclk_wdt_external",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_WDT0,	"main_icg_en_wdt0",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_WDT1,	"main_icg_en_wdt1",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_WDT2,	"main_icg_en_wdt2",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_WDT3,	"main_icg_en_wdt3",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_WDT_EXTERNAL, "main_icg_en_wdt_external",
+		"osc",			NULL,	CLK_GATE,	0 },
+#endif
+};
+#else
+static struct clk_info per0crg_clk_info[] = {
+	{ JHB100_PER0CLK_PH0_LTPI0,		"ph0_ltpi0",
+		"pll6",			NULL,	CLK_DIVIDER,	6 },
+	{ JHB100_PER0CLK_PH0_LTPI1,		"ph0_ltpi1",
+		"pll6",			NULL,	CLK_DIVIDER,	6 },
+	{ JHB100_PER0CLK_PH90_LTPI0,		"ph90_ltpi0",
+		"pll6",			NULL,	CLK_IDIV,	6 },
+	{ JHB100_PER0CLK_PH90_LTPI1,		"ph90_ltpi1",
+		"pll6",			NULL,	CLK_IDIV,	6 },
+	{ JHB100_PER0CLK_CDR_I3C0,		"cdr_i3c0",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C1,		"cdr_i3c1",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C2,		"cdr_i3c2",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C3,		"cdr_i3c3",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C4,		"cdr_i3c4",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C5,		"cdr_i3c5",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C6,		"cdr_i3c6",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C7,		"cdr_i3c7",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C8,		"cdr_i3c8",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C9,		"cdr_i3c9",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C10,		"cdr_i3c10",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C11,		"cdr_i3c11",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C12,		"cdr_i3c12",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C13,		"cdr_i3c13",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C14,		"cdr_i3c14",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CDR_I3C15,		"cdr_i3c15",
+		"per0_800",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_200,			"per0_200",
+		"per0_600",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER0CLK_600_DIV6,		"per0_600_div6",
+		"per0_600",		NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_PER0CLK_600_DIV6_DIV5,		"per0_600_div6_div5",
+		"per0_600_div6",	NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_PER0CLK_TIMER0_DUALTIMER0,	"timer0_dualtimer0",
+		"per0_600_div6_div5",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_TIMER1_DUALTIMER0,	"timer1_dualtimer0",
+		"per0_600_div6_div5",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_TIMER0_DUALTIMER1,	"timer0_dualtimer1",
+		"per0_600_div6_div5",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_TIMER1_DUALTIMER1,	"timer1_dualtimer1",
+		"per0_600_div6_div5",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_TIMER0_DUALTIMER2,	"timer0_dualtimer2",
+		"per0_600_div6_div5",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_TIMER1_DUALTIMER2,	"timer1_dualtimer2",
+		"per0_600_div6_div5",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_1200_PH0_LVDS0,	"1200_ph0_lvds0",
+		"ph0_ltpi0",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER0CLK_1200_PH0_LVDS1,	"1200_ph0_lvds1",
+		"ph0_ltpi1",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER0CLK_1200_CORE0,		"1200_core0",
+		"pll6",			NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER0CLK_1200_CORE1,		"1200_core1",
+		"pll6",			NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER0CLK_1200_SHIFT90_LVDS0,	"1200_shift90_lvds0",
+		"ph90_ltpi0",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER0CLK_1200_SHIFT90_LVDS1,	"1200_shift90_lvds1",
+		"ph90_ltpi1",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER0CLK_1200_DIV5_CORE0,	"1200_div5_core0",
+		"1200_core0",		NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_PER0CLK_1200_DIV5_CORE1,	"1200_div5_core1",
+		"1200_core1",		NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_PER0CLK_240_CORE_LTPI0,	"240_core_ltpi0",
+		"1200_div5_core0",	NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_PER0CLK_240_CORE_LTPI1,	"240_core_ltpi1",
+		"1200_div5_core1",	NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_PER0CLK_AXI_DMA_I2C_INIT,	"axi_dma_i2c_init",
+		"per0_400",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_AXI_DMA_I3C_INIT,	"axi_dma_i3c_init",
+		"per0_400",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_AXI_DMA_UART_INIT,	"axi_dma_uart_init",
+		"per0_400",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_DMAC0,		"core_dmac0",
+		"per0_200_init",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_DMAC1,		"core_dmac1",
+		"per0_200_init",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_DMAC2,		"core_dmac2",
+		"per0_200_init",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C0,	"hdr_tx_i3c0",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C1,	"hdr_tx_i3c1",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C2,	"hdr_tx_i3c2",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C3,	"hdr_tx_i3c3",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C4,	"hdr_tx_i3c4",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C5,	"hdr_tx_i3c5",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C6,	"hdr_tx_i3c6",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C7,	"hdr_tx_i3c7",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C8,	"hdr_tx_i3c8",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C9,	"hdr_tx_i3c9",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C10,	"hdr_tx_i3c10",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C11,	"hdr_tx_i3c11",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C12,	"hdr_tx_i3c12",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C13,	"hdr_tx_i3c13",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C14,	"hdr_tx_i3c14",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HDR_TX_I3C15,	"hdr_tx_i3c15",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C0,	"core_i2c0",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C1,	"core_i2c1",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C2,	"core_i2c2",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C3,	"core_i2c3",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C4,	"core_i2c4",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C5,	"core_i2c5",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C6,	"core_i2c6",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C7,	"core_i2c7",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C8,	"core_i2c8",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C9,	"core_i2c9",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C10,	"core_i2c10",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C11,	"core_i2c11",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C12,	"core_i2c12",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C13,	"core_i2c13",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C14,	"core_i2c14",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I2C15,	"core_i2c15",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_WDOGCLK_WDT0,		"wdogclk_wdt0",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_WDOGCLK_WDT1,		"wdogclk_wdt1",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_WDOGCLK_WDT2,		"wdogclk_wdt2",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_WDOGCLK_WDT3,		"wdogclk_wdt3",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_WDOGCLK_WDT_EXTERNAL,	"wdogclk_wdt_external",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART4,		"sclk_uart4",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART5,		"sclk_uart5",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART6,		"sclk_uart6",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART7,		"sclk_uart7",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART8,		"sclk_uart8",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART9,		"sclk_uart9",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART10,		"sclk_uart10",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART11,		"sclk_uart11",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART12,		"sclk_uart12",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART13,		"sclk_uart13",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_SCLK_UART14,		"sclk_uart14",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_PCLK_DMA_UART_CFG,	"pclk_dma_uart_cfg",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_PCLK_DMA_I2C_CFG,	"pclk_dma_i2c_cfg",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_PCLK_DMA_I3C_CFG,	"pclk_dma_i3c_cfg",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_PCLK_DUALTIMER0,	"pclk_dualtimer0",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_PCLK_DUALTIMER1,	"pclk_dualtimer1",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_PCLK_DUALTIMER2,	"pclk_dualtimer2",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_HCLK_TRNG,		"hclk_trng",
+		"per0_200_init",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C0,		"apb_i2c0",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C1,		"apb_i2c1",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C2,		"apb_i2c2",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C3,		"apb_i2c3",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C4,		"apb_i2c4",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C5,		"apb_i2c5",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C6,		"apb_i2c6",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C7,		"apb_i2c7",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C8,		"apb_i2c8",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C9,		"apb_i2c9",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C10,		"apb_i2c10",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C11,		"apb_i2c11",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C12,		"apb_i2c12",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C13,		"apb_i2c13",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C14,		"apb_i2c14",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2C15,		"apb_i2c15",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF0,		"apb_i2cf0",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF1,		"apb_i2cf1",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF2,		"apb_i2cf2",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF3,		"apb_i2cf3",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF4,		"apb_i2cf4",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF5,		"apb_i2cf5",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF6,		"apb_i2cf6",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF7,		"apb_i2cf7",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF8,		"apb_i2cf8",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF9,		"apb_i2cf9",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF10,		"apb_i2cf10",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF11,		"apb_i2cf11",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF12,		"apb_i2cf12",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF13,		"apb_i2cf13",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF14,		"apb_i2cf14",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I2CF15,		"apb_i2cf15",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C0,		"apb_i3c0",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C1,		"apb_i3c1",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C2,		"apb_i3c2",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C3,		"apb_i3c3",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C4,		"apb_i3c4",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C5,		"apb_i3c5",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C6,		"apb_i3c6",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C7,		"apb_i3c7",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C8,		"apb_i3c8",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C9,		"apb_i3c9",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C10,		"apb_i3c10",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C11,		"apb_i3c11",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C12,		"apb_i3c12",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C13,		"apb_i3c13",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C14,		"apb_i3c14",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_I3C15,		"apb_i3c15",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART0,		"apb_uart0",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART1,		"apb_uart1",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART2,		"apb_uart2",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART3,		"apb_uart3",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART4,		"apb_uart4",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART5,		"apb_uart5",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART6,		"apb_uart6",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART7,		"apb_uart7",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART8,		"apb_uart8",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART9,		"apb_uart9",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART10,		"apb_uart10",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART11,		"apb_uart11",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART12,		"apb_uart12",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART13,		"apb_uart13",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_APB_UART14,		"apb_uart14",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C0,		"dma_i3c0",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C1,		"dma_i3c1",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C2,		"dma_i3c2",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C3,		"dma_i3c3",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C4,		"dma_i3c4",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C5,		"dma_i3c5",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C6,		"dma_i3c6",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C7,		"dma_i3c7",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C8,		"dma_i3c8",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C9,		"dma_i3c9",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C10,		"dma_i3c10",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C11,		"dma_i3c11",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C12,		"dma_i3c12",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C13,		"dma_i3c13",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C14,		"dma_i3c14",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMA_I3C15,		"dma_i3c15",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C0,		"core_i3c0",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C1,		"core_i3c1",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C2,		"core_i3c2",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C3,		"core_i3c3",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C4,		"core_i3c4",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C5,		"core_i3c5",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C6,		"core_i3c6",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C7,		"core_i3c7",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C8,		"core_i3c8",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C9,		"core_i3c9",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C10,		"core_i3c10",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C11,		"core_i3c11",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C12,		"core_i3c12",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C13,		"core_i3c13",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C14,		"core_i3c14",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_CORE_I3C15,		"core_i3c15",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_DMAC_AXI_PERIPH0_HS_CLK_I2C,	"dmac_axi_periph0_hs_clk_i2c",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C0,	"main_icg_en_i3c0",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C1,	"main_icg_en_i3c1",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C2,	"main_icg_en_i3c2",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C3,	"main_icg_en_i3c3",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C4,	"main_icg_en_i3c4",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C5,	"main_icg_en_i3c5",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C6,	"main_icg_en_i3c6",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C7,	"main_icg_en_i3c7",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C8,	"main_icg_en_i3c8",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C9,	"main_icg_en_i3c9",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C10,	"main_icg_en_i3c10",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C11,	"main_icg_en_i3c11",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C12,	"main_icg_en_i3c12",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C13,	"main_icg_en_i3c13",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C14,	"main_icg_en_i3c14",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I3C15,	"main_icg_en_i3c15",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_DUALTIMER0,	"main_icg_en_dualtimer0",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_DUALTIMER1,	"main_icg_en_dualtimer1",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_DUALTIMER2,	"main_icg_en_dualtimer2",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_LTPI0,	"main_icg_en_ltpi0",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_LTPI1,	"main_icg_en_ltpi1",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_DMAC_I2C,	"main_icg_en_dmac_i2c",
+		"per0_400",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_DMAC_I3C,	"main_icg_en_dmac_i3c",
+		"per0_400",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_DMAC_UART,	"main_icg_en_dmac_uart",
+		"per0_400",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_SOL4,	"main_icg_en_sol4",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_SOL5,	"main_icg_en_sol5",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_SOL6,	"main_icg_en_sol6",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_SOL7,	"main_icg_en_sol7",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_SOL8,	"main_icg_en_sol8",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_SOL9,	"main_icg_en_sol9",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_SOL10,	"main_icg_en_sol10",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_SOL11,	"main_icg_en_sol11",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_SOL12,	"main_icg_en_sol12",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_SOL13,	"main_icg_en_sol13",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_SOL14,	"main_icg_en_sol14",
+		"per0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C0,	"main_icg_en_i2c0",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C1,	"main_icg_en_i2c1",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C2,	"main_icg_en_i2c2",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C3,	"main_icg_en_i2c3",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C4,	"main_icg_en_i2c4",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C5,	"main_icg_en_i2c5",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C6,	"main_icg_en_i2c6",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C7,	"main_icg_en_i2c7",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C8,	"main_icg_en_i2c8",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C9,	"main_icg_en_i2c9",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C10,	"main_icg_en_i2c10",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C11,	"main_icg_en_i2c11",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C12,	"main_icg_en_i2c12",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C13,	"main_icg_en_i2c13",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C14,	"main_icg_en_i2c14",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_I2C15,	"main_icg_en_i2c15",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_WDT0,	"main_icg_en_wdt0",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_WDT1,	"main_icg_en_wdt1",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_WDT2,	"main_icg_en_wdt2",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_WDT3,	"main_icg_en_wdt3",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_WDT_EXTERNAL,	"main_icg_en_wdt_external",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART4,	"main_icg_en_uart4",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART5,	"main_icg_en_uart5",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART6,	"main_icg_en_uart6",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART7,	"main_icg_en_uart7",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART8,	"main_icg_en_uart8",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART9,	"main_icg_en_uart9",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART10,	"main_icg_en_uart10",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART11,	"main_icg_en_uart11",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART12,	"main_icg_en_uart12",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART13,	"main_icg_en_uart13",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_UART14,	"main_icg_en_uart14",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_LDO0,	"main_icg_en_ldo0",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_LDO1,	"main_icg_en_ldo1",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_SENSORS_PERIPH0,	"main_icg_en_sensors_periph0",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_SENSORS_DMAC,	"main_icg_en_sensors_dmac",
+		"per0_600_div6",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER0CLK_MAIN_ICG_EN_TRNG,	"main_icg_en_trng",
+		"per0_200_init",	NULL,	CLK_GATE,	0 },
+};
+#endif /* CONFIG_SPL_BUILD */
+
+static int jhb100_per0crg_probe(struct udevice *dev)
+{
+	int ret;
+	void __iomem *reg = (void __iomem *)dev_read_addr_ptr(dev);
+
+	/* Make sure sys0crg and sys2crg drivers are instantiated first. */
+	ret = jhb100_clk_check_parent(DM_DRIVER_GET(sys0crg));
+	if (ret)
+		return ret;
+
+	ret = jhb100_clk_check_parent(DM_DRIVER_GET(sys2crg));
+	if (ret)
+		return ret;
+
+	return starfive_clk_init(reg, per0, per0crg_clk_info, ARRAY_SIZE(per0crg_clk_info));
+}
+
+JHB100_CLK_OF_XLATE(per0);
+
+JHB100_CLK_OPS(per0);
+
+static const struct udevice_id jhb100_per0crg_match[] = {
+	{ .compatible = "starfive,jhb100-per0crg" },
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(per0crg) = {
+	.name = "clk-starfive-jhb100-per0",
+	.id = UCLASS_CLK,
+	.of_match = jhb100_per0crg_match,
+	.probe = jhb100_per0crg_probe,
+	.ops = &jhb100_per0_clk_ops,
+	.bind = jhb100_clk_bind,
+	.flags = DM_FLAG_PRE_RELOC,
+};
-- 
2.43.0

