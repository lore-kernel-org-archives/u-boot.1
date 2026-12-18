Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F2C606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KTwFRaed
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8C42A825B1;
	Fri, 18 Dec 2026 21:28:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ju1hNj5HZnIn; Fri, 18 Dec 2026 21:28:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8BBBF82532
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797629330;
	b=R6jrALVqxl1UJguQ+vpSbeEhvekiEtm5bnDiOuWgyVt9AaVEUCGt4ruKpgtE0oXQlhIa
	 Y6t+1puQtpj4vwyQBA/TtSrrEBLpP12WvcPqnj5o/MSBpUBxRZp8B6yggJ/UtHEhiRuIc
	 8n0frsyVp+18SatuOrqwsjI4/y0DOUVLGZt6aWDh60oH5qlb6EObKzDDvnuaQVqk3ErWV
	 i9uetOYeKpaPgIrFU0RnsUV72Iia0s2Ct1f5QAfI/mbqlFydcEPvYP9KEUMb6IdHwBITy
	 24nH9GgzsyjAFdjMi5x8UvewyWMdqWd4W4mhqFMWsbNQqKJZLh+gxz3WfkLYl6il0BA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797629330;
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
	bh=mE8+dGHNxZaYe4jyCZgn5dcxBCi5yI3woXiJtuuMueA=;
	b=QwrhE07s6vDhKFwwWIma4YrGpoAiz1kaLonYaX7+f5Aky8fzYxekE9rZl4oR3jqYX9um
	 BvJsVlTLxySpbRBJOpAtLA2K14xwE+8xgbWCFU6WbyU8BeI43snq+nQZADxXs6g3AZHjo
	 WfXrPn51/1mFN6rKLcFj8FcvE+eZed6R39XSrC1mpynOUOVJ4ISA//XudESRN91W0nDEB
	 w6JvZGF3rc5elQr5G3cew2UQrzKBwmnYyHroyqL0eP0bUcDG3Whez5HhFf98IhUUd49Th
	 8Qb1vdOliJmaLPi5brJv3kSLDNxtHOap5LQyLLkN+ipBu1OWI81/89wVdjPl4BiIWkA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797629330;
	bh=mE8+dGHNxZaYe4jyCZgn5dcxBCi5yI3woXiJtuuMueA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=KTwFRaedptWe82I0C6re7f1jwt5KJMBDTaIpw1pqjc/I8ULEM88ZWl3XTr4tVBnh8
	 red4WZQ1kYmRzHBfw2MPEkPLamaCJDEXjmpoNkUGbh4/Q7IH31WBMBgh0ZD90pgXR2
	 sZNB6PHFCz1eHjhg4mqOSndD5Y1QTB+uBddstYdA7uhS9ZNhddTkZQRx0gpBt13odY
	 sAxnyPJjsEZnc4j6nc07HdixH9AVq7qQQ4gbBM9w6lm9+18UjdCHDdTgaCVYP0449a
	 bmXnemsosEqCK61yHxsfYF4wvn0qDiNIX/U0Td1K6fUCz91EfFfPiobMzj4EvK7Eqt
	 A1urdZ93WdZ2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8BBBF82532;
	Fri, 18 Dec 2026 21:28:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 21E7E311
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1429E6100F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A628g5s70nsP for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:28:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B9A25606F1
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
 by smtp3.osuosl.org (Postfix) with ESMTPS id B9A25606F1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:45 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0838.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 21:28:39 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 21:28:39 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 lukma@nabladev.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 0/4] clk: starfive: Add the JHB100 clock drivers
Date: Sat, 19 Dec 2026 05:28:21 +0800
Message-ID: <20261218212825.3992350-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0021.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::30) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0838:EE_
X-MS-Office365-Filtering-Correlation-Id: 26a3c970-8008-40fe-84d7-08df5d4de1cc
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|261026121527099003|38350700014|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: tKMbNLNfEmSZ8FMzipz/AZBhC+tzx2pFKidXdPg1q8U91MNA/KxXvhoc4ldQ2LYA3VXQZypz+CrgnjXK0BlWRSJf8W8vJmXSQdRprkvf5HPN0zjL0Q/JP3C03L1diV7E1arWY+wtY4EMGWaeDzecYxmLI8eaeRo65kXR6gDvPeLAhkV3XZdX9xK/XCilu2ZNm9aJ3szNvuIgMzM3r4yqo+mDhiCEh2dwwFNPMTJj0HVgDDuGmTMMWbZuk+EBObqMySUjEazFuW0WyraBlXf/6MmxnVrVr6QGMLFUY9Uaob1M63Ha0K5hyw6ynLo9GQ6Ocwnz36W/7Z9GCgA89bfYQX0lKGO+GDK8ov0SUy7s/x16rLaHQSD58zfRaU2axIX5zBgLx4jofSaQyM0wnMJITOCEHI/kD4POopd+wFSyQkl+JS1X0LOSHl62FSj1mboBsSChWZHNF3zt0EJtUdfyLWt5SBxt0RLE9elvVXMwzCS0YsxbO/tOhvGeMi3D5MRQesav+CJRehvzm5B1Ww1GdII56fkLdRgN1EeohkY27wmDuXAIuPwZLY7hHzSlfT5Q
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(261026121527099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HQbGWPOOgxo7RiPmt3KvHMMeA2QmMsmmMjJtNKcGQ7D9Mvh5pTeNSiGJTqsv?=
 =?us-ascii?Q?8+b5ACw/R9eI0/Gk1x7ljf81FHe4ANKIMAceD8i9a0S0MGnyqFHZyTK1FF5u?=
 =?us-ascii?Q?bk5gqsnY1Ub8Pt2R6Ex3tvUkYTePuZIQPHR05ckI5i0LpVvfm7m1nmSW7Muf?=
 =?us-ascii?Q?tJlr48/JAcYZpcUilMSJ05/afJSEi9ocWsWz0YL7FUu1PwPNMLEkdO1em+Fd?=
 =?us-ascii?Q?GCCRBVuXgugaH6L16ZWlSBeuecie09fjZFg5gWkhAfDhIF/cO+FSk6GKG8Ot?=
 =?us-ascii?Q?xBf13rhMJhMQIDVG8QWdQVg6WaFT5lIGhtoIHRX3d51AYYGLL2Bz/y8zWMzj?=
 =?us-ascii?Q?qfSFxzWRxOKMKVpS/gfwBOrd9m4AEi7Uki3G1zLomg1iDyLlt79TMI7YnsYp?=
 =?us-ascii?Q?m5M2tYVdtQouIyRR9JCf4Qixjn8e0qIXuijZL0Kxhrp2nueTSzzprIHWhi3B?=
 =?us-ascii?Q?ENfczn/CixY8n45Bdc+JIiCzlV5qyW51O/VlL/dd/XQNyczhq5iULvouakfG?=
 =?us-ascii?Q?kOoVHFj8FD8btan6spY0PARs06YGOA30YtlFqMtOzPYHRQmherXsbQfLrigK?=
 =?us-ascii?Q?hVSBsc8e+uXXB4Jkv75Iuj2TU8S5EWFYXz2ZNPfqHzP7rndbnP6HLMCRYqqe?=
 =?us-ascii?Q?XgeWtISxikpZ4rvNhPSpFwrSv5ebuu75mMFLOp8Qy/97mkKKOnYd+UEtJIH4?=
 =?us-ascii?Q?XzJ9QFbMwBGke2zaHb5nSqPAAPJx/8gVuTDAne+Ni83XE2fhNiJtWe5J5B/e?=
 =?us-ascii?Q?lexsIVyioRjTXUwg4NS5Uq8wipW6nDJvvt6E6/iEdHgRuKDpPP5R9O2oHbB5?=
 =?us-ascii?Q?plh/fMBcGpPq+Ip/K8mC2dNeZlCGlYTOLRiACbxOJKKOP5Bf4g/CVltSpM22?=
 =?us-ascii?Q?a0OUZt/WjqXbvtpa0EMJdFsf5bDpezt7KM8EFNgoOZ956/+bOFEaWlBlpMER?=
 =?us-ascii?Q?DHo577XNs8uIvoH1+bx99j6e//up3SmuVRQ8vgR15cNsG+shaXbzUQHnTFeS?=
 =?us-ascii?Q?JMYjD8x2hnwf9+NMOw+mnSMlmhJH1MlToxAU0ceSnpyDrtTfcyt/PxdFdDpR?=
 =?us-ascii?Q?JCejkSQAgHX4XG1rF1OMznHPOViv17a868+RyFuXkMwlfcJsyNZdFB5P6pUL?=
 =?us-ascii?Q?273/PDxsm8yDVfbRn2Elc4WIcC7XFwdwrfw8LE0Ieu3TjyQMqOMOk/ZBc4pB?=
 =?us-ascii?Q?v9uovKr4jMB2swn6whNPxcC61ZZ6Q4+XdamuAgy/z5liVqKZqLEWVWRNLo3T?=
 =?us-ascii?Q?OH+jOf4iU3LBydIrGcCBxl8L8PhAjRxoeSp7PIn39vNeoiJVGUQ/EeGv0ljV?=
 =?us-ascii?Q?o5rWx76oIDLdnUzDG+Z4Xq+Vy6m6BxHodtwG3D4ClZMNUt3xxbrqG3CoKoR5?=
 =?us-ascii?Q?2iqfILCPeVQG0LJVYmCksaUwR35Cz/oTWe7pu9CaGetq+5hBUmeXYQHVXhTo?=
 =?us-ascii?Q?RRD9qv5b8Pt+qNDcc3Ccgncpa8+fuai9Hm6JqTUREGi/TZTbkCrzuMvC38gq?=
 =?us-ascii?Q?VNn7u5fvoG4bGYP5VAtdH229Bh8eEUyUN7MmOXanqouC3H8jXxItTzXofGBW?=
 =?us-ascii?Q?+oaSXjQ/m4DEuc1kyAZs7YJhyy412J06YU4VmswsALIEQ8AOZcBw3TiI/fSf?=
 =?us-ascii?Q?62X7Zzvvh9XGIklT17y19ud7yu0tWoWHiw8wnRRuITbWg6woXpX3zSXQOHNs?=
 =?us-ascii?Q?AEGus/RLKDUhhzlErX3E+oWyWDGLr4509SFO/UKFCXVbie02/gErzGhsnJ9/?=
 =?us-ascii?Q?iUzVEBHrbefrT6DP6yuAQFAfYw13GeA=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26a3c970-8008-40fe-84d7-08df5d4de1cc
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:28:39.4692 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 73e/N3Cvx6r4cHfTGtSLig3jg/wItRYS5DIH7XhXwGDss7z6umNB3QNgHATF8lscT7xcTAOFY+TdWQYTM/4iJG92wYYZD9fVZP062w+vc0Y=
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the clock drivers of the StarFive JHB100 SoC: a shared core on top
of the common clock framework and one driver for each of the ten CRG
domains, the three system domains, the four peripheral domains and the
USB, CPU and video output domains.

Each CRG block also holds the reset lines of its domain, so a clock
driver binds the reset driver to its device tree node.

This series depends on three series that are not merged yet:

  - "starfive: Prepare the JH7110 clock, reset and pinctrl drivers for
    JHB100"
    https://lore.kernel.org/u-boot/20261218110333.2106662-1-joshua.yeong@starfivetech.com/
  - "riscv: Add the StarFive JHB100 SoC"
    https://lore.kernel.org/u-boot/20261218211918.3991130-1-joshua.yeong@starfivetech.com/
  - "reset: starfive: Add the JHB100 reset driver"

Joshua Yeong (4):
  clk: starfive: Add the JHB100 clock core and system CRG drivers
  clk: starfive: Add the JHB100 peripheral-0 CRG driver
  clk: starfive: Add the JHB100 peripheral-1/2/3 CRG drivers
  clk: starfive: Add the JHB100 USB, CPU and VOUT CRG drivers

 MAINTAINERS                            |   1 +
 drivers/clk/Makefile                   |   1 +
 drivers/clk/starfive/Kconfig           |  74 +++
 drivers/clk/starfive/Makefile          |  15 +
 drivers/clk/starfive/clk-jhb100-cpu.c  |  53 ++
 drivers/clk/starfive/clk-jhb100-per0.c | 692 +++++++++++++++++++++++++
 drivers/clk/starfive/clk-jhb100-per1.c | 190 +++++++
 drivers/clk/starfive/clk-jhb100-per2.c | 182 +++++++
 drivers/clk/starfive/clk-jhb100-per3.c | 130 +++++
 drivers/clk/starfive/clk-jhb100-sys.c  | 130 +++++
 drivers/clk/starfive/clk-jhb100-sys1.c |  85 +++
 drivers/clk/starfive/clk-jhb100-sys2.c | 116 +++++
 drivers/clk/starfive/clk-jhb100-usb.c  |  67 +++
 drivers/clk/starfive/clk-jhb100-vout.c |  85 +++
 drivers/clk/starfive/clk-jhb100.c      | 249 +++++++++
 drivers/clk/starfive/clk-jhb100.h      | 114 ++++
 16 files changed, 2184 insertions(+)
 create mode 100644 drivers/clk/starfive/clk-jhb100-cpu.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-per0.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-per1.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-per2.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-per3.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-sys.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-sys1.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-sys2.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-usb.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-vout.c
 create mode 100644 drivers/clk/starfive/clk-jhb100.c
 create mode 100644 drivers/clk/starfive/clk-jhb100.h

-- 
2.43.0

