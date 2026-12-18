Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D85606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I+BVDJ1x
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B811582656;
	Fri, 18 Dec 2026 21:24:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h8nSRmWTsLT1; Fri, 18 Dec 2026 21:24:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 096F68261C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797629093;
	b=jla9XBLmXnE+PP09UZjWvbMEKpvv//5Pw1ZTo1YjjvEE6bQpFMs2LPpbN+ZA36GHkcC3
	 oNl3y0nlNVl0l5/QYhT9SYvRr1Z7hBjniZOPedYpROP+TfJubs30h1+dmEUp7ACbTTE8w
	 qKc7Mpqg+xt8dPm97E7uVDP28nzPDBoaYyjZLFgD77pacxCWZKNh01CIq0ZEuFR4AmPfD
	 FG/ai3Iw2inm2Yp3KYnsbWBjiebtu7FVoKNY4MWsfJaEwGPX8bjmt3aqSX6iUK4rcRFwG
	 W2qimBhKPs++1dyJHaPxjmRZwbK6LFJKdyE5/bI+GNZwQjItGLLktWBFJx6C7BVNTLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797629093;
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
	bh=iLLlMqA/99uyopZQwp6IDeTRkB736J100aDdKcVIOag=;
	b=awHWkUiON5QEC70O7SsVUtbJDq0BPLTS2UHFSLf7a2vRLbhmi3G0eHSwHdRq3VyNVRro
	 AFqHqHrf13ScIiQGFstMgTSreCjbd4sTnWQeohZGZJEf0sX2U0wv5JArimFlx77vRLzkM
	 S3HGGMkM/kDBGj0BL+LfyhoUpspkvzu5+ENkyI7Wh3kP1yJT3X2aOA32dRDGMlfHiY9ly
	 /wdsKAmx4YtwrONLYQkg2/wB+t6aja3eP62Ka+Tv2oPAV83LR1OX5JrPixmbQpvHHIYPA
	 xPbExOliVcfdaPVccKRI26WlpQUnsFgOA5eH1BChyBCkAw07auXr1kJXBNiiVFL1M1A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797629093;
	bh=iLLlMqA/99uyopZQwp6IDeTRkB736J100aDdKcVIOag=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=I+BVDJ1xrHePufDW9S+ZMDn0h0c3BJcgg2Y98wn7hRRiA+BnlC2c5QLW7N14Af1ns
	 7ItNc2BgoBCPwJ/rCkkdJg5gL6CLx3Nr+oDLxr7+n01cE134Qw7KltYwi16vhuhQN8
	 BZYNBs3ttx2qsEPSmIgKd52VszJMnbCMSmUUcsDhcHRNJhwvUu4TdUzysA3mCx10Tt
	 tikkUxPFG6v+0f999YD5LHxKZ2II7UDWco/unKkBFOA0OwICHx9XkoHjMJhJ7UJIPq
	 YBG7sfjJflM9/dkigce6nQOEGfVhNGWgUqCMhr9bErrrcxuygK1DCuTq30+AYGda5C
	 IOmaL84TUi0qg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 096F68261C;
	Fri, 18 Dec 2026 21:24:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6AAC0364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:24:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 42D0140C75
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:24:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2IA2JyKg6aDe for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:24:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1C3CA40C74
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::72d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::72d;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on2072d.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::72d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1C3CA40C74
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:24:45 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0838.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 21:24:36 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 21:24:36 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH] reset: starfive: Add the JHB100 reset driver
Date: Sat, 19 Dec 2026 05:24:21 +0800
Message-ID: <20261218212421.3991471-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJSPR01CA0003.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:c::15) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0838:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ce5e139-409f-4a92-92a3-08df5d4d50ea
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|261026121527099003|38350700014|10067099003|56012099006|261021123027099003|261022113327099003|261028144727099003|261021133027099003|261026130827099003|261021130227099003|261026140227099003|261022105027099003|261026135527099003|261021135927099003|261102123227099003|261022115727099003|261021121427099003|261022075727099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info: Wyg0DEukGOVwBVnW7QjQ2CFHoBAwUaCj1hj2RYixvWI5LYMESxN4DkpQ9UQPkBYXDzmD7cfLk3nE/WnNhEMuu9e2xict6rDh60I8VBhlR/sTjqSEulVO1d+oMJQr2sMvbtfXqZXnN2AucLyB4ksn2m1b+9FYMAeoUxUZxNFU59yyCJ6vcRP61iHgv47E6TEFodj6v2Ew+7uzQ0kxCTggQQERh/C0gQDXCvCAyLd/w20lLnH1EJAkJ2W0BRnBU3jmkXvvHCgAtOLYw7R/FbLK24Z8lM1NoM14RMEUxCjlZvHjvCrGIVPZqc8zx2orjlz2T2Kqn52+0bWZI+5TwulMfQVV1OfedkNR3//fJ0JK+VpK/y8SgeO01D4aoh5qcsj2oqqZ+JR9JZtNi4R1mQBHgeRurGHIL14coy2KCjLPgJgW9/pTVVedRdQa4uNoQPSU8XTZV/opS4zXeULVrLoGtCxkJ+doTurQHea2FFZfAdkETe5f3NgONvaeGwqF5LQlI/H9q1PO2pinc/A8dPxH6w/yrm7FAqGiXrNORmMmRRADeiTfghPBzqX2RVu/ThT0
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(261026121527099003)(38350700014)(10067099003)(56012099006)(261021123027099003)(261022113327099003)(261028144727099003)(261021133027099003)(261026130827099003)(261021130227099003)(261026140227099003)(261022105027099003)(261026135527099003)(261021135927099003)(261102123227099003)(261022115727099003)(261021121427099003)(261022075727099003)(261009223027099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/BKQyA95ztlLXwsnEH67RWLUOKaer01+JfzqnmvaPuy/zXN4diXkHZtNwBGs?=
 =?us-ascii?Q?aRk4DAf4G7vW4ebaW4XTzUNh/5ur4xPkIwXQqhCnNnJXGefuv3s3jc8sZc46?=
 =?us-ascii?Q?o/XUH9eOi0nSi79wU2Q8+h+I2J2uTVtenzTQggxVIpnRF2uA8Puc4Ru2IEDI?=
 =?us-ascii?Q?yRCVzOfHpB5KkDeO1PR9PUUlxJsQgoKxQauYgZHAdnDM2nCCUUpYDR6/JWdG?=
 =?us-ascii?Q?4IcwFESU+pgJJeSHMP1fa8qoepkGT1/W58po1PalWJz+k64FJLlGVGEXy2e5?=
 =?us-ascii?Q?hxtGvnTqynDjsGQKvLxz2y5Ete6rVyV3tue2sCR4uovUOYuP01cDvrS7Hw0W?=
 =?us-ascii?Q?xciICZyBrQtdB6RrjpFuoLvuIT+8u5maa8Kr9CBaHu671mtoPy+2fhxP5CH4?=
 =?us-ascii?Q?zgUbNa+JEx+EGe5ziB1KnMRV9oOX7RIP5dT8FiMWIy/QWA1egS4i7WFYpaSK?=
 =?us-ascii?Q?gNiLpYRhwZ1F/hEXr+uou+icB7Auro6RjIvKoS3gdnUQlSc76+pqzfsBOAmZ?=
 =?us-ascii?Q?mS1tgIR+YL9pB/wDZUYZvhT1p56rleypIc3h4V4uxnobHu/LCcJSA97w7N42?=
 =?us-ascii?Q?KDOy6HcMwu6uEbP9nR741s0s/TFHQILGIVLVJBcjO1ZbqnHz6DP053aF7ub1?=
 =?us-ascii?Q?63d7x46Rcu1bLr7Yna9SNvyZEQo3kkckZ4skUEUnQYP+2Gcel+YVs93F7cho?=
 =?us-ascii?Q?ZfeeKZmhFzPVxkH1wUjzsL6lfvbP3LpkdiPFm2wNJ/CbYaGP3jfUItSxxG0y?=
 =?us-ascii?Q?g9/3gXQ2uQRtUXUUc8K5qWq5DOAEBLbB0Eg3+iZdeRLbgbyHdV5sJNjRkbT5?=
 =?us-ascii?Q?w1k9L3k1vHu3K2KdGuHDfxnbOW0d8jwuXYejjlGeDs8+midHnyjbMh1b+MJS?=
 =?us-ascii?Q?jDQ1Zv1W1/biog1WKw3Aj5OFU2PT4qgsVxut1mzcZC3/uV26h6uVXdbwYz2F?=
 =?us-ascii?Q?4dRB7UrWWeURDAH6PoKzNiBNDbkl5JKtHlH8B9KCm9AcenmNvnB3m405NiR6?=
 =?us-ascii?Q?dwA+X2TOg1k/2U/ZEmKhYFKyTbN/NxxB1MvRjhYE6M9p/A6/FWVjOh4LxjW6?=
 =?us-ascii?Q?jc0e3iVaSEMuIhEgi9xGJVCQ+0OPao3gwgkgplBcqpsnbRMnUt6AWGLHnFWX?=
 =?us-ascii?Q?D5VS2fLl+RtHUZKljpsBbLM4yGYC3P+/Is0Xh5P67s4BF6VXjXvriUEwuR1g?=
 =?us-ascii?Q?fHDjZZutXIw4HKPj+0iLYgGCIMDHAzmnwVvuc0/UCXqL793MMDBBALHa4lgV?=
 =?us-ascii?Q?1djsDTvo6wsRFkr5bqzhppeZnoD5L01EOmP4mBs6kDrG8gsJSpv7ipe3EQo4?=
 =?us-ascii?Q?1o0ii6v5KEeudoO7wE6ABpnYypWm2bwQmPZRmK+nIwT8jhqocVh3EmjKDYVs?=
 =?us-ascii?Q?WEr3aui+EIoYW/f03RDBQNv2/FnKGMR5s+lZC1eTtbzpmaZxOqidExGimKnx?=
 =?us-ascii?Q?T8uTRjfDU4ieoHIx3Fh7a8YPIXfRoVtZYj+K9qKi/IMisblaaLXiCWr/JLHl?=
 =?us-ascii?Q?bRuXPrMIA/bptldK0kOT1TLwYvMUsmbrZOcEZXuDRrWq3grdeBC8EYFCXS0V?=
 =?us-ascii?Q?knkEFvIL/GefXDHk0ZXqHlEAdGdmJSgnGh4KwQ6ePLe6LY1BmvTR7Jo/cySy?=
 =?us-ascii?Q?BGuV0TNCCDf+0nzLsxsniZMo0ow2IE6RldDO2OThTS/BJDBk5/7bKn08vfSH?=
 =?us-ascii?Q?0Xd1/fGCBsVuyW4WjovqqtIGd4YC4wURB3aAL8I+vljAoIyFM7MJC7Hhvapz?=
 =?us-ascii?Q?DT5XU+7g7q/TZj7KYemWJLnlQLSRLFg=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ce5e139-409f-4a92-92a3-08df5d4d50ea
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:24:36.4915 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wQXfmgd8hoMt2ILfA6a2XJ9M7qZgQ0rUL4H8OQfkRAuTqNaScyQen/dIHCb9Qq83peaOxQJBtkyV5f0KAN37z3msClpEZirgH8rOoVqlLDg=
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

Add a reset controller driver for the StarFive JHB100 CRG domains, the
same ten domains as the clock drivers. Assert and deassert write the
per-domain assert register and confirm the change through the matching
status register.

RESET_STARFIVE_JHB100_AUTO_DEASSERT optionally deasserts every line of
a domain as soon as it probes, for bring-up of blocks whose driver does
not request its reset. It runs from dm_probe_devices() while gd->timer
is still NULL, so it relies on TIMER_EARLY for the readl_poll_timeout()
confirmation.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
This patch depends on two series that are not merged yet:

  - "riscv: Add the StarFive JHB100 SoC"
    https://lore.kernel.org/u-boot/20261218211918.3991130-1-joshua.yeong@starfivetech.com/
  - "starfive: Prepare the JH7110 clock, reset and pinctrl drivers for
    JHB100"
    https://lore.kernel.org/u-boot/20261218110333.2106662-1-joshua.yeong@starfivetech.com/

 MAINTAINERS                  |   1 +
 drivers/reset/Kconfig        |  25 ++++
 drivers/reset/Makefile       |   1 +
 drivers/reset/reset-jhb100.c | 250 +++++++++++++++++++++++++++++++++++
 4 files changed, 277 insertions(+)
 create mode 100644 drivers/reset/reset-jhb100.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 468d19b3b3d..49a660291e7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1600,6 +1600,7 @@ S:	Maintained
 F:	arch/riscv/cpu/jhb100/
 F:	arch/riscv/include/asm/arch-jhb100/
 F:	board/starfive/jhb100/
+F:	drivers/reset/reset-jhb100.c
 F:	include/dt-bindings/*/starfive,jhb100-*.h
 
 RISC-V T-HEAD TH1520
diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index abcd1575cac..9f6de850a98 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -223,6 +223,31 @@ config SPL_RESET_STARFIVE_JH7110
 	  Support for reset controller on StarFive
 	  JH7110 SoCs in SPL.
 
+config RESET_STARFIVE_JHB100
+	bool "Reset driver for StarFive JHB100 SoC"
+	depends on DM_RESET
+	help
+	  Support for the reset controllers of the StarFive JHB100 SoC.
+	  Each clock and reset generator (CRG) block of the SoC holds
+	  the reset lines of its domain. The clock driver of a domain
+	  binds this driver to the same device tree node.
+
+config RESET_STARFIVE_JHB100_AUTO_DEASSERT
+	bool "Auto-deassert all StarFive JHB100 reset lines at probe"
+	depends on RESET_STARFIVE_JHB100
+	default n
+	help
+	  Say yes here to have every reset line in a CRG domain
+	  automatically deasserted as soon as that domain's reset
+	  device probes, instead of waiting for a consumer driver to
+	  request and deassert it explicitly.
+
+	  This deasserts from dm_probe_devices(), which runs inside
+	  dm_init_and_scan() while gd->timer is NULL and before
+	  EVT_DM_POST_INIT_R binds riscv_timer. Deassert confirms via
+	  readl_poll_timeout(), so TIMER_EARLY is required to keep
+	  get_ticks() from panicking there.
+
 config RESET_SYSCON
 	bool "Enable generic syscon reset driver support"
 	depends on DM_RESET
diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
index 356f7fa2c5e..fd2a13d0ea7 100644
--- a/drivers/reset/Makefile
+++ b/drivers/reset/Makefile
@@ -36,6 +36,7 @@ obj-$(CONFIG_RESET_ZYNQMP) += reset-zynqmp.o
 obj-$(CONFIG_RESET_DRA7) += reset-dra7.o
 obj-$(CONFIG_RESET_AT91) += reset-at91.o
 obj-$(CONFIG_$(PHASE_)RESET_STARFIVE_JH7110) += reset-jh7110.o
+obj-$(CONFIG_RESET_STARFIVE_JHB100) += reset-jhb100.o
 obj-$(CONFIG_RESET_RZG2L_USBPHY_CTRL) += reset-rzg2l-usbphy-ctrl.o
 obj-$(CONFIG_CLK_SPACEMIT_K1) += spacemit/
 
diff --git a/drivers/reset/reset-jhb100.c b/drivers/reset/reset-jhb100.c
new file mode 100644
index 00000000000..ad5763b95a3
--- /dev/null
+++ b/drivers/reset/reset-jhb100.c
@@ -0,0 +1,250 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright 2026 StarFive, Inc <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <dm.h>
+#include <log.h>
+#include <malloc.h>
+#include <reset-uclass.h>
+#include <syscon.h>
+#include <dm/device_compat.h>
+#include <dm/of_access.h>
+#include <dt-bindings/reset/starfive,jhb100-crg.h>
+#include <linux/iopoll.h>
+
+#define BITS_PER_REG 32
+#define NUM_RESETS(x)		((x) + 1)
+
+/*
+ * struct starfive_reset_priv - private data for Starfive reset driver
+ */
+struct starfive_reset_priv {
+	void __iomem *reg;
+	struct starfive_reset_info *starfive_reset_info;
+};
+
+struct starfive_reset_info {
+	u32 nr_resets;
+	u32 assert_offset;
+	u32 status_offset;
+};
+
+static int starfive_reset_update(struct reset_ctl *rst, bool assert)
+{
+	struct starfive_reset_priv *priv = dev_get_priv(rst->dev);
+	int id = rst->id;
+	u32 bank;
+	u32 mask, value, done = 0;
+	void __iomem *reg;
+
+	bank = id / BITS_PER_REG;
+	mask = BIT(id % BITS_PER_REG);
+
+	reg = priv->reg + priv->starfive_reset_info->assert_offset + bank * sizeof(u32);
+	value = readl(reg);
+
+	if (!assert)
+		done ^= mask;
+
+	if (assert)
+		value |= mask;
+	else
+		value &= ~mask;
+
+	writel(value, reg);
+
+	reg = priv->reg + priv->starfive_reset_info->status_offset + bank * sizeof(u32);
+
+	return readl_poll_timeout(reg, value, (value & mask) == done, 1000);
+}
+
+static int starfive_reset_assert(struct reset_ctl *rst)
+{
+	return starfive_reset_update(rst, true);
+}
+
+static int starfive_reset_deassert(struct reset_ctl *rst)
+{
+	return starfive_reset_update(rst, false);
+}
+
+static int starfive_reset_request(struct reset_ctl *rst)
+{
+	struct starfive_reset_priv *priv = dev_get_priv(rst->dev);
+
+	if (rst->id >= priv->starfive_reset_info->nr_resets)
+		return -EINVAL;
+
+	return 0;
+}
+
+static const struct reset_ops starfive_reset_ops = {
+	.request = starfive_reset_request,
+	.rst_assert = starfive_reset_assert,
+	.rst_deassert = starfive_reset_deassert,
+};
+
+static const struct starfive_reset_info jhb100_sys0_info = {
+	.nr_resets = NUM_RESETS(JHB100_SYS0RST_BMCUSB_RSTN_CRG),
+	.assert_offset = 0x12c,
+	.status_offset = 0x130,
+};
+
+static const struct starfive_reset_info jhb100_sys1_info = {
+	.nr_resets = NUM_RESETS(JHB100_SYS1RST_BMCPERIPH3_RSTN_BUS),
+	.assert_offset = 0x54,
+	.status_offset = 0x58,
+};
+
+static const struct starfive_reset_info jhb100_sys2_info = {
+	.nr_resets = NUM_RESETS(JHB100_SYS2RST_GPU1_HOST_PCIE_RST_N),
+	.assert_offset = 0x88,
+	.status_offset = 0x8c,
+};
+
+static const struct starfive_reset_info jhb100_per0_info = {
+	.nr_resets = NUM_RESETS(JHB100_PER0RST_UART_MUX_REG_WRAP),
+	.assert_offset = 0x554,
+	.status_offset = 0x560,
+};
+
+static const struct starfive_reset_info jhb100_per1_info = {
+	.nr_resets = NUM_RESETS(JHB100_PER1RST_MAIN_RSTN_PERIPH1_RAS),
+	.assert_offset = 0x134,
+	.status_offset = 0x138,
+};
+
+static const struct starfive_reset_info jhb100_per2_info = {
+	.nr_resets = NUM_RESETS(JHB100_PER2RST_MAIN_RSTN_PERIPH2_SENSORS),
+	.assert_offset = 0x11c,
+	.status_offset = 0x120,
+};
+
+static const struct starfive_reset_info jhb100_per3_info = {
+	.nr_resets = NUM_RESETS(JHB100_PER3RST_IOMUX_PRESETN),
+	.assert_offset = 0x98,
+	.status_offset = 0x9c,
+};
+
+static const struct starfive_reset_info jhb100_usb_info = {
+	.nr_resets = NUM_RESETS(JHB100_USBRST_USB20_1_PHY_WRAP_POR),
+	.assert_offset = 0x2c,
+	.status_offset = 0x30,
+};
+
+static const struct starfive_reset_info jhb100_cpu_info = {
+	.nr_resets = NUM_RESETS(JHB100_CPURST_MAIN_RSTN_HEARTBEAT),
+	.assert_offset = 0x50,
+	.status_offset = 0x54,
+};
+
+static const struct starfive_reset_info jhb100_vout_info = {
+	.nr_resets = NUM_RESETS(JHB100_VOUTRST_MAIN_RSTN_VGA_SCAN),
+	.assert_offset = 0x10c,
+	.status_offset = 0x110,
+};
+
+static const struct udevice_id jhb100_reset_ids[] = {
+	{
+		.compatible = "starfive,jhb100-sys0crg",
+		.data = (ulong)&jhb100_sys0_info,
+	},
+	{
+		.compatible = "starfive,jhb100-sys1crg",
+		.data = (ulong)&jhb100_sys1_info,
+	},
+	{
+		.compatible = "starfive,jhb100-sys2crg",
+		.data = (ulong)&jhb100_sys2_info,
+	},
+	{
+		.compatible = "starfive,jhb100-per0crg",
+		.data = (ulong)&jhb100_per0_info,
+	},
+	{
+		.compatible = "starfive,jhb100-per1crg",
+		.data = (ulong)&jhb100_per1_info,
+	},
+	{
+		.compatible = "starfive,jhb100-per2crg",
+		.data = (ulong)&jhb100_per2_info,
+	},
+	{
+		.compatible = "starfive,jhb100-per3crg",
+		.data = (ulong)&jhb100_per3_info,
+	},
+	{
+		.compatible = "starfive,jhb100-usbcrg",
+		.data = (ulong)&jhb100_usb_info,
+	},
+	{
+		.compatible = "starfive,jhb100-cpucrg",
+		.data = (ulong)&jhb100_cpu_info,
+	},
+	{
+		.compatible = "starfive,jhb100-voutcrg",
+		.data = (ulong)&jhb100_vout_info,
+	},
+	{ /* sentinel */ }
+};
+
+static struct starfive_reset_info *jhb100_reset_get_cfg(const char *compat)
+{
+	int i;
+
+	for (i = 0; jhb100_reset_ids[i].compatible; i++) {
+		if (!strcmp(compat, jhb100_reset_ids[i].compatible))
+			return (struct starfive_reset_info *)jhb100_reset_ids[i].data;
+	}
+
+	return NULL;
+}
+
+static int jhb100_reset_probe(struct udevice *dev)
+{
+	struct starfive_reset_priv *priv = dev_get_priv(dev);
+	struct starfive_reset_info *cfg;
+	const char *compat;
+	struct reset_ctl rst;
+	unsigned int i;
+	int ret;
+
+	priv->reg = (void __iomem *)dev_read_addr_index(dev, 0);
+	if (IS_ERR(priv->reg)) {
+		dev_err(dev, "failed to get reg (error %ld)\n", PTR_ERR(priv->reg));
+		return PTR_ERR(priv->reg);
+	}
+
+	compat = ofnode_get_property(dev_ofnode(dev), "compatible", NULL);
+	if (!compat)
+		return -EINVAL;
+
+	cfg = jhb100_reset_get_cfg(compat);
+	if (!cfg)
+		return -EINVAL;
+
+	/* jhb100 reset private data */
+	priv->starfive_reset_info = cfg;
+
+	if (CONFIG_IS_ENABLED(RESET_STARFIVE_JHB100_AUTO_DEASSERT)) {
+		rst.dev = dev;
+		for (i = 0; i < cfg->nr_resets; i++) {
+			rst.id = i;
+			ret = starfive_reset_ops.rst_deassert(&rst);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return 0;
+}
+
+U_BOOT_DRIVER(starfive_reset) = {
+	.name = "starfive_reset",
+	.id = UCLASS_RESET,
+	.probe = jhb100_reset_probe,
+	.priv_auto = sizeof(struct starfive_reset_priv),
+	.ops = &starfive_reset_ops,
+};
-- 
2.43.0

