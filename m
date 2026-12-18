Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EBB606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yostGZlj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BF93C6101E;
	Fri, 18 Dec 2026 21:28:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id upaHeTrf_zd8; Fri, 18 Dec 2026 21:28:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DCB5561007
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797629334;
	b=F+/Eetyi8row/uExdavIOMa63L6MgQEuRkv6Bgjb9vZ8vHb2cwXkS4ZWk8IZeWEzpXep
	 9AhU2GtlpHSRkNB8LkBqDZhFhbSBtemVYtRUgJifK+X4+exDJHh8zpe6GzuSU0z0XkLRI
	 P50aPiiRnIGz1QbbgNegt4Fnab+fiYzz/QNu3UwZwg1IinKoOhsYjMP1vdIrI42EbhjIA
	 ZQXTxii2iyNdUfC56LCibbmXfkc5EfF3EbTbgiIZTz27o0JSourlfuAsiksZqIOqy0cDZ
	 plFkf6BjPaF14Xan3OzPFSPFHlunS9yXCm+MmXgXtAbNpFJbVJmYZQ0Y37IJSK5YdWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797629334;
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
	bh=u8hexGq4kpvhDCBwPhpPNWdy/5GpRwG2Sx9ALYLcNIM=;
	b=LT0A/fgZTr/MPB5u8iGQf0Lfmq8MwfAymuAjYsbi6L84CmzqH7B9hwViDRigHP+9sT+M
	 Xk0YXmjzT1z68wVLMyKvIVJKIt5Fcs+AyVqErHZBViGR5S9muFU0VdEwLZU5UZcz7ApsA
	 dlubSPj17I/2n8Ya+ObUlLMJysTid0HtshVTm7bYE2pl9S/TLa3fFE4uo0LIhIJO9c2on
	 hMV52rMuqwLKlA+z7+UKvi/8lHqKDaQ+sOMAZe1Ibqa5wx6Q0PDwpfj3I3wL9R2on8M+u
	 ImR0w1H75GfFRBZTYWVw4ealbsUIvMEbVw1Hdd/se9USgrMw9MZiRmoweNAZfx4xeFg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797629334;
	bh=u8hexGq4kpvhDCBwPhpPNWdy/5GpRwG2Sx9ALYLcNIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yostGZljM219Aq+1ETUSRfDV0vMKGuRsX7IxOgCgH3/N2atbEaidD5jIeHxrZl3BN
	 iYf0b+9f9qi43kM7uFfo1nmbADdqVFMGncRr+/zg+iaNi66kjc76M7MHezpOxSk4DX
	 rj66ZjkXapMn9oV3UBcymbR0IjM/s6w0wdFzyxsMZ6/r8tSj6m1gEEpFuEVYnHjlYn
	 kyJcFjWExVcEjSFSlt6kInTFOJq626l+JYmzsqtRLky+P7QkuO4eVU+3ebfHQyYxj4
	 uPPMqu9ThxC3jWOdwHMpX1kmGQDW6RQI1Zcjvu0pzYGWN2P7bh15D974bEILkvMzIV
	 AIxi4ie4bkEUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCB5561007;
	Fri, 18 Dec 2026 21:28:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F0774364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E246A6100F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r1gCtJLwIhNX for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:28:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8444061007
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
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8444061007
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:47 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0838.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 21:28:41 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 21:28:41 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 lukma@nabladev.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 1/4] clk: starfive: Add the JHB100 clock core and system CRG
 drivers
Date: Sat, 19 Dec 2026 05:28:22 +0800
Message-ID: <20261218212825.3992350-2-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 7531d0b1-e5fc-4993-745f-08df5d4de2a9
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|22082099003|20052099010|261026121527099003|38350700014|10067099003|56012099006|261021123027099003|261022113327099003|261028144727099003|261026130827099003|261021133027099003|261021130227099003|261026140227099003|261022105027099003|261026135527099003|261021135927099003|261102123227099003|261022115727099003|261021121427099003|261022075727099003|261009223027099003|261009221227099003;
X-Microsoft-Antispam-Message-Info: qkVSvFsuP3BB7kpgGCvfJFA7BRyhMN3+2zn6BU8OauZouoY/6EIFFjkdZjzukDkOzJEOxMHp8tfXCF5esuAzV6I9AMPgCNJQPGH8bDnfgW61PVginBnVEviDswOOzW+MajXGf5m5wJStrUUTz1Gb4t9PvoKwxQVdGjHK04+QyHjCHykt0mi+DdmiP0SmGQZaNeUfkvlUthbW/CRPJJkulfW/TJa4BSVhLAwBIvJQcWt1314duuyzmNJSyIWzbVTu08iNqJTWPZFKGDeaOBSoMAe7J4lSq0nh+tIeCwDQp5tURr+eBE/e6Iz+YJ4khLYyqkfe4804ttDuSsIvlMyHphA9Ba8xM76auEIHTpOVwQOIvqWvx1RDPyTXTWi8YDAqLzQGAEzjo3WyGf50eyMq+Wj/N4NGRpIUUxGXaVT/eAhXCe6lBIyw5E3a/7vyetMG+fkg1ZKRL8YZDkDd24z/6ITWgrnX30ayjY2X2RZNyPd5wcG9A1VxuU0t2ohXhmZV/mdcE41H/D7AtTF5/MmbeBfp7kjjoVLX/MuHUwukh0jAR1ll6j52kMzoFY44vBxj
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(22082099003)(20052099010)(261026121527099003)(38350700014)(10067099003)(56012099006)(261021123027099003)(261022113327099003)(261028144727099003)(261026130827099003)(261021133027099003)(261021130227099003)(261026140227099003)(261022105027099003)(261026135527099003)(261021135927099003)(261102123227099003)(261022115727099003)(261021121427099003)(261022075727099003)(261009223027099003)(261009221227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?U+6h4EfqPpIF2AJFb/ztphhf/VQ9bGED/skCuKqqUcFb5K3GK6pA+dDljetI?=
 =?us-ascii?Q?XHVZ90IORfRJjLvti6mLSPlX4BTLtwNC0Y7Cvj9CPhfr4yUToDy4Z5Qr6vbe?=
 =?us-ascii?Q?Wb2ptzHp1/IlDrAFo8j5dopZXfnzej6tCzfjC8qqd+CegOrEb/72CxCyfBiD?=
 =?us-ascii?Q?yT8C3Ageb7Zf7vY/DSnF2iBM4BDajI3uHpi42+nGE7KbX55DougNO1s4jIAS?=
 =?us-ascii?Q?SVAgG+eKnZHmr+6ceJpemLati0WUBRZRIYO236OE0gZ9CrriOKdaOmcxsDvD?=
 =?us-ascii?Q?NUfSFkzOJ7xwnvqNP29Jc4JENubFWYgHpoOGk15Pyvz4bNJ9S3rLMkZQTfw4?=
 =?us-ascii?Q?oNYheCMBakpML2iGWWbmPaAy/Rwv2oce5LrBEeOsDLenCEplko2Gj11J6oF4?=
 =?us-ascii?Q?kYVZZwrznoE3kv5q/DWhZjnuiirSHNhMiXTTjJr7ScWuOSBgBrZcelJsaXH6?=
 =?us-ascii?Q?UanRczQ15eeoLPPzR8rLZffwsM3KVW/rlwO14CrVVdj1t/51fmezk6SuGUK1?=
 =?us-ascii?Q?54YALsOehMWm0LuOSXSXyvzlbZuAXEL6HqMN7FI5Jur5qD69RQbS8dH9vMb9?=
 =?us-ascii?Q?O2jplFOITOLSM1Mv7462+FsNKMdezqggxxtxphSoMDgyWo6ZMN3iI5tnJuSN?=
 =?us-ascii?Q?vp8rzQR/x/tkKDf3M+2m+PLUAyuxHsryGEkc0aeIg/WhmMo4H87la0wJC9cQ?=
 =?us-ascii?Q?FxHAHVcbEgaNyzLsvP89ZJyRTFu5YfdIM6/e3qZR5NCgDoxW05o99KDrwPSz?=
 =?us-ascii?Q?uMqS7fX/nsWQrJUVRYTyzO8vtB9P+udXrjVBhCgJakdgVSWx/nDzo6ycZqX3?=
 =?us-ascii?Q?piTpTiAqqQ4XnbW6dH04Ne+cM2suKkYTlA2vaE8w+J/piXRBEPTQdgtJlzql?=
 =?us-ascii?Q?iVO+EeTRGNAPc8ybUWtJKLuCNqAEmIH9MaYlyNy8kxW+PyStYG6ICEKNRsKg?=
 =?us-ascii?Q?rekRHxlKuVv1NXI8vKlM6EOBIgOsgeguce3NCW5tzvTSkWRv/PbraHF9ikAM?=
 =?us-ascii?Q?hb0fYcmUNGkIJvT+mTmY95i7pX6nP+B2YXj6Nc6TYxobrphif6zVc+b6sALk?=
 =?us-ascii?Q?vhH0p9NDFtHxTvqGBiA/G4YljExrca4w3gNvsURTyxrSQkeOsVbl+u8Xm/5R?=
 =?us-ascii?Q?/cfgcXbch8A2/8XsXnU9IOr1hKcSdJWsU3HMNcTrDL2WAKTE4QNg28Ltmc47?=
 =?us-ascii?Q?WW2aRc2bkY6T7Q8qCr/NHStbGczbzDTs/+9BvqHkr+SjsH1NilC814DiQBnU?=
 =?us-ascii?Q?E2/RaChmytQkDjSO7Ei1t6x1hpBadvlcAaVq0rUiFevjauqSyN9G7NmUD3pF?=
 =?us-ascii?Q?OHWSsyqevWWDUww7a3pFP9QhNf8HNTAaFCgwz3aAUZKJUSTylsDvn1bzlhoF?=
 =?us-ascii?Q?7BjeyAefMgsQv4AVm1rH10BghrRwVlmCtTFU/61tdXP2MmAl9u0m/7NrE4dU?=
 =?us-ascii?Q?5obFpY7pQQuFCn9vSsHeGxO3z6N5V2Vuf9juTDU+dJ4sJCIh1MrfW0Zo8AaH?=
 =?us-ascii?Q?6L7brhuo6oRbzCfEAmMvmZDIp707ieUxJ0BJkUWG1diAxCFrjQ8sF2YBErdH?=
 =?us-ascii?Q?YyQ7E39R7RXNDcDcFCV9WhtvX9FmqTRiZVhu9fIKc4gKIibsK13KjBFNFae0?=
 =?us-ascii?Q?Y1CzFqAeB9wH+eJCgJcDsX9c9yZw4xGmDQn4mzqLnTdq3mGJQFwRfYDQNTkq?=
 =?us-ascii?Q?PLHNKwmJXbP10ldCMKM7mZtApeK7rRtN9OR7pr8a4sfaKVoRqmICFDzEQb1l?=
 =?us-ascii?Q?68gHJlbz93NBBCmlxCnLc/tZwW1PTs4=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7531d0b1-e5fc-4993-745f-08df5d4de2a9
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:28:40.9181 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Fl6PqDCdFtQ0xjIhsLQRgIcwDiTHMEhE90uJCm6WCJkeK14M2ptzB7rMFwyJvfssV5w+MOZI1gg8ixX7dNe6NC8EicdMwNw2nhTi3WZVYoA=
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

Add the core of the StarFive JHB100 clock drivers and the drivers of
the three system CRG domains, SYS0, SYS1 and SYS2. The core registers
the clocks of a domain from a table and keeps all domains in one flat
ID space.

CLK_STARFIVE_JHB100_AUTO_ENABLE enables every gated clock of a domain
as it probes, for bring-up.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 MAINTAINERS                            |   1 +
 drivers/clk/Makefile                   |   1 +
 drivers/clk/starfive/Kconfig           |  25 +++
 drivers/clk/starfive/Makefile          |   6 +
 drivers/clk/starfive/clk-jhb100-sys.c  | 130 +++++++++++++
 drivers/clk/starfive/clk-jhb100-sys1.c |  85 +++++++++
 drivers/clk/starfive/clk-jhb100-sys2.c | 116 ++++++++++++
 drivers/clk/starfive/clk-jhb100.c      | 249 +++++++++++++++++++++++++
 drivers/clk/starfive/clk-jhb100.h      | 114 +++++++++++
 9 files changed, 727 insertions(+)
 create mode 100644 drivers/clk/starfive/clk-jhb100-sys.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-sys1.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-sys2.c
 create mode 100644 drivers/clk/starfive/clk-jhb100.c
 create mode 100644 drivers/clk/starfive/clk-jhb100.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 49a660291e7..9215eeef83d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1600,6 +1600,7 @@ S:	Maintained
 F:	arch/riscv/cpu/jhb100/
 F:	arch/riscv/include/asm/arch-jhb100/
 F:	board/starfive/jhb100/
+F:	drivers/clk/starfive/clk-jhb100*
 F:	drivers/reset/reset-jhb100.c
 F:	include/dt-bindings/*/starfive,jhb100-*.h
 
diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
index 0782b658811..9b0257d0508 100644
--- a/drivers/clk/Makefile
+++ b/drivers/clk/Makefile
@@ -18,6 +18,7 @@ obj-y += airoha/
 obj-y += analogbits/
 obj-$(CONFIG_MACH_IMX) += imx/
 obj-$(CONFIG_CLK_STARFIVE_JH7110) += starfive/
+obj-$(CONFIG_CLK_STARFIVE_JHB100) += starfive/
 obj-y += tegra/
 obj-y += ti/
 obj-$(CONFIG_CLK_THEAD) += thead/
diff --git a/drivers/clk/starfive/Kconfig b/drivers/clk/starfive/Kconfig
index a711940efef..88e7b0bff41 100644
--- a/drivers/clk/starfive/Kconfig
+++ b/drivers/clk/starfive/Kconfig
@@ -15,3 +15,28 @@ config CLK_STARFIVE_JH7110
 	select CLK_CCF
 	help
 	  This enables support clock driver for StarFive JH7110 SoC platform.
+
+config CLK_STARFIVE_JHB100
+	bool
+	select SPL_CLK_CCF
+	select SPL_CLK_COMPOSITE_CCF
+	select CLK_CCF
+	select CLK_COMPOSITE_CCF
+
+config CLK_STARFIVE_JHB100_AUTO_ENABLE
+	bool "Auto-enable all StarFive JHB100 gated clocks at probe"
+	depends on CLK_STARFIVE_JHB100
+	default n
+	help
+	  Say yes here to have every gated clock automatically enabled
+	  as soon as its clock domain driver probes, instead of waiting
+	  for a consumer driver to request and enable it explicitly.
+
+config CLK_STARFIVE_JHB100_SYS
+	bool "StarFive JHB100 System clock support"
+	depends on CLK && DM_RESET
+	select CLK_STARFIVE_JHB100
+	select RESET_STARFIVE_JHB100
+	help
+	  Say yes here to support the System clock controller
+	  on the StarFive JHB100 SoC.
diff --git a/drivers/clk/starfive/Makefile b/drivers/clk/starfive/Makefile
index f5c3db13f44..f6dde49a87d 100644
--- a/drivers/clk/starfive/Makefile
+++ b/drivers/clk/starfive/Makefile
@@ -2,3 +2,9 @@
 
 obj-$(CONFIG_CLK_STARFIVE_JH7110) += clk-jh7110.o
 obj-$(CONFIG_CLK_STARFIVE_JH7110) += clk-jh7110-pll.o
+
+# StarFive JHB100 Clock
+obj-$(CONFIG_CLK_STARFIVE_JHB100)		+= clk-jhb100.o
+obj-$(CONFIG_CLK_STARFIVE_JHB100_SYS)		+= clk-jhb100-sys.o
+obj-$(CONFIG_CLK_STARFIVE_JHB100_SYS)		+= clk-jhb100-sys1.o
+obj-$(CONFIG_CLK_STARFIVE_JHB100_SYS)		+= clk-jhb100-sys2.o
diff --git a/drivers/clk/starfive/clk-jhb100-sys.c b/drivers/clk/starfive/clk-jhb100-sys.c
new file mode 100644
index 00000000000..7781ae3a622
--- /dev/null
+++ b/drivers/clk/starfive/clk-jhb100-sys.c
@@ -0,0 +1,130 @@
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
+static struct clk_info sys0crg_clk_info[] = {
+	/* bmcpcierp */
+	{ JHB100_SYS0CLK_BMCPCIERP_600,	"bmcpcierp_600",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS0CLK_BMCPCIERP_100,	"bmcpcierp_100",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS0CLK_PCIE_REF_CML,	"pcie_ref_cml",
+		"pll0",			NULL,	CLK_DIVIDER,	5 },
+	{ JHB100_SYS0CLK_BMCPCIERP_NCNOC_DATA_INIT,	"bmcpcierp_ncnoc_data_init",
+		"bmcpcierp_600",	NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS0CLK_BMCPCIERP_NCNOC_CFG_INIT,	"bmcpcierp_ncnoc_cfg_init",
+		"bmcpcierp_100",	NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS0CLK_BMCPCIERP_NCNOC_TARG,	"bmcpcierp_ncnoc_targ",
+		"bmcpcierp_600",	NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS0CLK_BMCPCIERP_PCU,	"bmcpcierp_pcu",
+		"osc",			NULL,	CLK_GATE,	0 },
+	/* hostss0 */
+	{ JHB100_SYS0CLK_HOSTSS0_100,	"hostss0_100",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS0CLK_HOSTSS0_600,	"hostss0_600",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS0CLK_HOSTSS0_PHY_SCAN_400,	"hostss0_phy_scan_400",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS0CLK_GPIO_ESPI0_66,	"gpio_espi0_66",
+		"pll2",			NULL,	CLK_DIVIDER,	4 },
+	/* bmcusb */
+	{ JHB100_SYS0CLK_BMCUSB_600,	"usb_600",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS0CLK_BMCUSB_200,	"usb_200",
+		"pll1",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS0CLK_BMCUSB_SCANCLK,	"bmcusb_scanclk",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS0CLK_BMCUSB_480M_SCANCLK,	"bmcusb_480m_scanclk",
+		"bmcusb_scanclk",	NULL,	CLK_GATE,	0 },
+	/* vce */
+	{ JHB100_SYS0CLK_VCE_600,	"vce_600",
+		"pll0",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS0CLK_VCE_100,	"vce_100",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	/* bmcperiph2 */
+	{ JHB100_SYS0CLK_BMCPER2_600,	"per2_600",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS0CLK_BMCPER2_100,	"bmcper2_100",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS0CLK_BMCPER2_400,	"per2_400",
+		"pll0",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS0CLK_BMCPER2_125,	"per2_125",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	/* hostss1 */
+	{ JHB100_SYS0CLK_HOSTSS1_600,	"hostss1_600",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS0CLK_HOSTSS1_PHY_SCAN_400,	"hostss1_phy_scan_400",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS0CLK_HOSTSS1_PHY_SCAN_400_ICG_BUF,	"hostss1_phy_scan_400_icg_buf",
+		"hostss1_phy_scan_400",	NULL,	CLK_GATE,	0 },
+	/* npu */
+	{ JHB100_SYS0CLK_NPU_600,	"sys1_npu_600",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	/* vout */
+	{ JHB100_SYS0CLK_VOUT_600,	"vout_600",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS0CLK_VOUT_AUX,	"vout_aux",
+		"pll0",			NULL,	CLK_DIVIDER,	8 },
+	/* bmcperiph3 */
+	{ JHB100_SYS0CLK_BMCPER3_600,	"per3_600",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	/* hostusb */
+	{ JHB100_SYS0CLK_HOSTUSB_600,	"hostusb_600",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	/* hostusbcmn */
+	{ JHB100_SYS0CLK_HOSTUSBCMN_480,	"hostusbcmn_480",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	/* bmcperiph1 */
+	{ JHB100_SYS0CLK_BMCPER1_600,	"per1_600",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS0CLK_BMCPER1_800,	"per1_800",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	/* bmcperiph0 */
+	{ JHB100_SYS0CLK_BMCPER0_600,	"per0_600",
+		"pll0",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS0CLK_BMCPER0_400,	"per0_400",
+		"pll0",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS0CLK_BMCPER0_800,	"per0_800",
+		"pll0",			NULL,	CLK_DIVIDER,	4 },
+	/* gpu0 */
+	{ JHB100_SYS0CLK_GPU0_600,	"sys2_gpu0_600",
+		"pll0",			NULL,	CLK_DIVIDER,	4 },
+	/* gpu1 */
+	{ JHB100_SYS0CLK_GPU1_600,	"sys2_gpu1_600",
+		"pll0",			NULL,	CLK_DIVIDER,	4 },
+};
+
+static int jhb100_sys0crg_probe(struct udevice *dev)
+{
+	void __iomem *reg = (void __iomem *)dev_read_addr_ptr(dev);
+
+	return starfive_clk_init(reg, sys, sys0crg_clk_info, ARRAY_SIZE(sys0crg_clk_info));
+}
+
+JHB100_CLK_OF_XLATE(sys);
+
+JHB100_CLK_OPS(sys);
+
+static const struct udevice_id jhb100_sys0crg_match[] = {
+	{ .compatible = "starfive,jhb100-sys0crg" },
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(sys0crg) = {
+	.name = "clk-starfive-jhb100-sys0",
+	.id = UCLASS_CLK,
+	.of_match = jhb100_sys0crg_match,
+	.probe = jhb100_sys0crg_probe,
+	.ops = &jhb100_sys_clk_ops,
+	.bind = jhb100_clk_bind,
+	.flags = DM_FLAG_PRE_RELOC,
+};
diff --git a/drivers/clk/starfive/clk-jhb100-sys1.c b/drivers/clk/starfive/clk-jhb100-sys1.c
new file mode 100644
index 00000000000..ea6d2589b40
--- /dev/null
+++ b/drivers/clk/starfive/clk-jhb100-sys1.c
@@ -0,0 +1,85 @@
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
+static struct clk_info sys1crg_clk_info[] = {
+	/* root */
+	{ JHB100_SYS1CLK_APB_MAIN_SYS1,	"apb_main_sys1",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	/* sensor */
+	{ JHB100_SYS1CLK_APB_SENSOR_ICG_BUF,	"apb_sensor_icg_buf",
+		"apb_main_sys1",	NULL,	CLK_GATE,	0 },
+	/* hostss1 */
+	{ JHB100_SYS1CLK_GPIO_ESPI1_66,	"gpio_espi1_66",
+		"pll2",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS1CLK_HOSTSS1_100,	"hostss1_100",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS1CLK_HOSTSS1_PHY_SCAN_1000_ICG_BUF,	"hostss1_phy_scan_1000_icg_buf",
+		"pll1",			NULL,	CLK_GATE,	0 },
+	/* vout */
+	{ JHB100_SYS1CLK_VOUT_100,	"vout_100",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS1CLK_VOUT_PIX0,	"vout_pix0",
+		"pll4",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS1CLK_VOUT_PIX1,	"vout_pix1",
+		"pll5",			NULL,	CLK_DIVIDER,	3 },
+	/* bmcperiph3 */
+	{ JHB100_SYS1CLK_BMCPER3_100,	"per3_100",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS1CLK_BMCPER3_125,	"per3_125",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	/* npu */
+	{ JHB100_SYS1CLK_NPU_200,	"npu_200",
+		"pll1",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS1CLK_NPU_CORE_DIV,	"npu_core_div",
+		"pll0",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS1CLK_DOM_NPU_CORE_CLK,	"dom_npu_core_clk",
+		"npu_core_div",		NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS1CLK_DOM_NPU_BUS_CLK,	"dom_npu_bus_clk",
+		"sys1_npu_600",		NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS1CLK_DOM_NPU_INIT_CLK,	"dom_npu_init_clk",
+		"npu_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS1CLK_DOM_NPU_OSC_CLK,	"dom_npu_osc_clk",
+		"osc",			NULL,	CLK_GATE,	0 },
+};
+
+static int jhb100_sys1crg_probe(struct udevice *dev)
+{
+	int ret;
+	void __iomem *reg = (void __iomem *)dev_read_addr_ptr(dev);
+
+	/* Make sure sys0crg driver is instantiated first. */
+	ret = jhb100_clk_check_parent(DM_DRIVER_GET(sys0crg));
+	if (ret)
+		return ret;
+
+	return starfive_clk_init(reg, sys1, sys1crg_clk_info, ARRAY_SIZE(sys1crg_clk_info));
+}
+
+JHB100_CLK_OF_XLATE(sys1);
+
+JHB100_CLK_OPS(sys1);
+
+static const struct udevice_id jhb100_sys1crg_match[] = {
+	{ .compatible = "starfive,jhb100-sys1crg" },
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(sys1crg) = {
+	.name = "clk-starfive-jhb100-sys1",
+	.id = UCLASS_CLK,
+	.of_match = jhb100_sys1crg_match,
+	.probe = jhb100_sys1crg_probe,
+	.ops = &jhb100_sys1_clk_ops,
+	.bind = jhb100_clk_bind,
+	.flags = DM_FLAG_PRE_RELOC,
+};
diff --git a/drivers/clk/starfive/clk-jhb100-sys2.c b/drivers/clk/starfive/clk-jhb100-sys2.c
new file mode 100644
index 00000000000..4460a73e241
--- /dev/null
+++ b/drivers/clk/starfive/clk-jhb100-sys2.c
@@ -0,0 +1,116 @@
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
+static struct clk_info sys2crg_clk_info[] = {
+	/* jtag mst*/
+	{ JHB100_SYS2CLK_JTAGM0_200,	"jtagm0_200",
+		"pll1",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS2CLK_JTAGM1_200,	"jtagm1_200",
+		"pll1",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS2CLK_JTAGM0_100,	"jtagm0_100",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS2CLK_JTAGM1_100,	"jtagm1_100",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS2CLK_JTAGM0_ATPG_TCLOCK,	"jtagm0_atpg_tclock",
+		"jtagm0_100",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_SYS2CLK_JTAGM1_ATPG_TCLOCK,	"jtagm1_atpg_tclock",
+		"jtagm1_100",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_SYS2CLK_JTAG0_MST_WRAP_HCLK,	"jtag0_mst_wrap_hclk",
+		"jtagm0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS2CLK_JTAG0_MST_WRAP_CLK_JTAG,	"jtag0_mst_wrap_clk_jtag",
+		"jtagm0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS2CLK_JTAG0_MST_WRAP_APB_PCLK,	"jtag0_mst_wrap_apb_pclk",
+		"jtagm0_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS2CLK_JTAG0_MST_WRAP_ATPG_TCLOCK,	"jtag0_mst_wrap_atpg_tclock",
+		"jtagm0_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS2CLK_JTAG1_MST_WRAP_HCLK,	"jtag1_mst_wrap_hclk",
+		"jtagm1_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS2CLK_JTAG1_MST_WRAP_CLK_JTAG,	"jtag1_mst_wrap_clk_jtag",
+		"jtagm1_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS2CLK_JTAG1_MST_WRAP_APB_PCLK,	"jtag1_mst_wrap_apb_pclk",
+		"jtagm1_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS2CLK_JTAG1_MST_WRAP_ATPG_TCLOCK,	"jtag1_mst_wrap_atpg_tclock",
+		"jtagm1_100",		NULL,	CLK_GATE,	0 },
+	/* hostusbcmn */
+	{ JHB100_SYS2CLK_HOSTUSB_100,	"hostusb_100",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS2CLK_HOSTUSBCMN_500,	"hostusbcmn_500",
+		"pll1",			NULL,	CLK_DIVIDER,	3 },
+	/* bmcperiph1 */
+	{ JHB100_SYS2CLK_BMCPER1_200,	"per1_200",
+		"pll1",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS2CLK_BMCPER1_250,	"per1_250",
+		"pll1",			NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_SYS2CLK_BMCPER1_143_DFT,	"bmcper1_143_dft",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS2CLK_BMCPER1_143,	"per1_143",
+		"bmcper1_143_dft",	NULL,	CLK_GATE,	0 },
+	/* bmcperiph0 */
+	{ JHB100_SYS2CLK_BMCPER0_200,	"per0_200_init",
+		"pll1",			NULL,	CLK_DIVIDER,	3 },
+	/* gpu0 */
+	{ JHB100_SYS2CLK_GPU0_100,	"gpu0_100",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS2CLK_GPU0_BUS_CLK,	"gpu0_bus_clk",
+		"sys2_gpu0_600",	NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS2CLK_GPU0_APB_CLK,	"gpu0_apb_clk",
+		"gpu0_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS2CLK_GPU0_OSC_CLK,	"gpu0_osc_clk",
+		"osc",			NULL,	CLK_GATE,	0 },
+	/* gpu1 */
+	{ JHB100_SYS2CLK_GPU1_100,	"gpu1_100",
+		"pll1",			NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_SYS2CLK_GPU1_BUS_CLK,	"gpu1_bus_clk",
+		"sys2_gpu1_600",	NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS2CLK_GPU1_APB_CLK,	"gpu1_apb_clk",
+		"gpu1_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS2CLK_GPU1_OSC_CLK,	"gpu1_osc_clk",
+		"osc",			NULL,	CLK_GATE,	0 },
+	/* main icg */
+	{ JHB100_SYS2CLK_MAIN_ICG_EN_JTAG0,	"main_icg_en_jtag0",
+		"jtagm0_200",		NULL,	CLK_GATE,	0 },
+	{ JHB100_SYS2CLK_MAIN_ICG_EN_JTAG1,	"main_icg_en_jtag1",
+		"jtagm1_200",		NULL,	CLK_GATE,	0 },
+};
+
+static int jhb100_sys2crg_probe(struct udevice *dev)
+{
+	int ret;
+	void __iomem *reg = (void __iomem *)dev_read_addr_ptr(dev);
+
+	/* Make sure sys0crg driver is instantiated first. */
+	ret = jhb100_clk_check_parent(DM_DRIVER_GET(sys0crg));
+	if (ret)
+		return ret;
+
+	return starfive_clk_init(reg, sys2, sys2crg_clk_info, ARRAY_SIZE(sys2crg_clk_info));
+}
+
+JHB100_CLK_OF_XLATE(sys2);
+
+JHB100_CLK_OPS(sys2);
+
+static const struct udevice_id jhb100_sys2crg_match[] = {
+	{ .compatible = "starfive,jhb100-sys2crg" },
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(sys2crg) = {
+	.name = "clk-starfive-jhb100-sys2",
+	.id = UCLASS_CLK,
+	.of_match = jhb100_sys2crg_match,
+	.probe = jhb100_sys2crg_probe,
+	.ops = &jhb100_sys2_clk_ops,
+	.bind = jhb100_clk_bind,
+	.flags = DM_FLAG_PRE_RELOC,
+};
diff --git a/drivers/clk/starfive/clk-jhb100.c b/drivers/clk/starfive/clk-jhb100.c
new file mode 100644
index 00000000000..d9385120db6
--- /dev/null
+++ b/drivers/clk/starfive/clk-jhb100.c
@@ -0,0 +1,249 @@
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
+DECLARE_GLOBAL_DATA_PTR;
+
+static struct clk *starfive_clk_mux(void __iomem *reg, const char *name, unsigned int offset,
+				    u8 width, const char * const *parent_names, u8 num_parents)
+{
+	return clk_register_mux(NULL, name, parent_names, num_parents, 0, reg + offset,
+				STARFIVE_CLK_MUX_SHIFT, width, 0);
+}
+
+static struct clk *starfive_clk_gate(void __iomem *reg, const char *name, const char *parent_name,
+				     unsigned int offset)
+{
+	return clk_register_gate(NULL, name, parent_name, 0, reg + offset,
+				 STARFIVE_CLK_ENABLE_SHIFT, 0, NULL);
+}
+
+static struct clk *starfive_clk_inv(void __iomem *reg, const char *name, const char *parent_name,
+				    unsigned int offset)
+{
+	return clk_register_gate(NULL, name, parent_name, 0, reg + offset,
+				STARFIVE_CLK_INVERT_SHIFT, 0, NULL);
+}
+
+static struct clk *starfive_clk_divider(void __iomem *reg, const char *name,
+					const char *parent_name, unsigned int offset, u8 width)
+{
+	return clk_register_divider(NULL, name, parent_name, 0, reg + offset, 0, width,
+				    CLK_DIVIDER_ONE_BASED);
+}
+
+static struct clk *starfive_clk_composite(void __iomem *reg, const char *name,
+					  const char *parent_name, unsigned int offset,
+					  unsigned int gate_width, unsigned int div_width)
+{
+	const char * const *parent_names = &parent_name;
+	struct clk *clk = ERR_PTR(-ENOMEM);
+	struct clk_divider *div = NULL;
+	struct clk_gate *gate = NULL;
+
+	if (gate_width) {
+		gate = kzalloc(sizeof(*gate), GFP_KERNEL);
+
+		if (!gate)
+			goto fail;
+
+		gate->reg = reg + offset;
+		gate->bit_idx = gate_width;
+		gate->flags = 0;
+	}
+
+	if (div_width) {
+		div = kzalloc(sizeof(*div), GFP_KERNEL);
+		if (!div)
+			goto fail;
+
+		div->reg = reg + offset;
+		div->shift = STARFIVE_CLK_DIV_SHIFT;
+		div->width = div_width;
+		div->flags = CLK_DIVIDER_ONE_BASED;
+		div->table = NULL;
+	}
+
+	clk = clk_register_composite(NULL, name, parent_names, 1, NULL, NULL,
+				     &div->clk, &clk_divider_ops,
+				     &gate->clk, &clk_gate_ops, 0);
+
+	if (IS_ERR(clk))
+		goto fail;
+
+	return clk;
+
+fail:
+	kfree(gate);
+	kfree(div);
+	return ERR_CAST(clk);
+}
+
+static const unsigned long jhb100_num_clks[] = {
+	[sys] = JHB100_SYSCLK_NUM_CLKS,
+	[sys1] = JHB100_SYS1CLK_NUM_CLKS,
+	[sys2] = JHB100_SYS2CLK_NUM_CLKS,
+	[per0] = JHB100_PER0CLK_NUM_CLKS,
+	[per1] = JHB100_PER1CLK_NUM_CLKS,
+	[per2] = JHB100_PER2CLK_NUM_CLKS,
+	[per3] = JHB100_PER3CLK_NUM_CLKS,
+	[usb] = JHB100_USBCLK_NUM_CLKS,
+	[cpu] = JHB100_CPUCLK_NUM_CLKS,
+	[vout] = JHB100_VOUTCLK_NUM_CLKS,
+};
+
+int starfive_clk_of_xlate(enum clk_type_t type, struct clk *clk,
+			  struct ofnode_phandle_args *args)
+{
+	if (args->args_count > 1) {
+		debug("Invalid args_count: %d\n", args->args_count);
+		return -EINVAL;
+	}
+
+	if (!args->args_count) {
+		clk->id = 0;
+		return 0;
+	}
+
+	if (args->args[0] >= jhb100_num_clks[type])
+		return -EINVAL;
+
+	clk->id = starfive_clk_id_trans(type, args->args[0]);
+
+	return 0;
+}
+
+unsigned long starfive_clk_id_trans(enum clk_type_t type, unsigned long id)
+{
+	switch (type) {
+	case sys:
+		return JHB100_SYS_ID_TRANS(id);
+	case sys1:
+		return JHB100_SYS1_ID_TRANS(id);
+	case sys2:
+		return JHB100_SYS2_ID_TRANS(id);
+	case per0:
+		return JHB100_PER0_ID_TRANS(id);
+	case per1:
+		return JHB100_PER1_ID_TRANS(id);
+	case per2:
+		return JHB100_PER2_ID_TRANS(id);
+	case per3:
+		return JHB100_PER3_ID_TRANS(id);
+	case usb:
+		return JHB100_USB_ID_TRANS(id);
+	case cpu:
+		return JHB100_CPU_ID_TRANS(id);
+	case vout:
+		return JHB100_VOUT_ID_TRANS(id);
+	default:
+		debug("Invalid id: %lu\n", id);
+		return 0;
+	}
+}
+
+int starfive_clk_init(void __iomem *reg, enum clk_type_t type,
+		      const struct clk_info *init_data, unsigned long init_data_size)
+{
+	for (unsigned long i = 0; i < init_data_size; i++) {
+		struct clk *clk;
+
+		switch (init_data[i].component) {
+		case CLK_GATE:
+			clk = starfive_clk_gate(reg, init_data[i].name,
+						init_data[i].parent_name,
+						OFFSET(init_data[i].id));
+			break;
+		case CLK_INV:
+			clk = starfive_clk_inv(reg, init_data[i].name,
+					       init_data[i].parent_name,
+					       OFFSET(init_data[i].id));
+			break;
+		case CLK_MUX:
+			clk = starfive_clk_mux(reg, init_data[i].name,
+					       OFFSET(init_data[i].id),
+					       1, init_data[i].parent_names,
+					       MAX_NUM_PARENTS);
+			break;
+		case CLK_DIVIDER:
+			clk = starfive_clk_divider(reg, init_data[i].name,
+						   init_data[i].parent_name,
+						   OFFSET(init_data[i].id),
+						   init_data[i].div_width);
+			break;
+		case CLK_IDIV:
+			clk = starfive_clk_composite(reg, init_data[i].name,
+						     init_data[i].parent_name,
+						     OFFSET(init_data[i].id),
+						     STARFIVE_CLK_INVERT_SHIFT,
+						     init_data[i].div_width);
+			break;
+		default:
+			return -EINVAL;
+		}
+
+		if (IS_ERR(clk))
+			return PTR_ERR(clk);
+
+		clk_dm(starfive_clk_id_trans(type, init_data[i].id), clk);
+
+		/*
+		 * CLK_INV and CLK_IDIV reuse the gate code for the invert bit,
+		 * so enabling them would flip the polarity.
+		 */
+		if (CONFIG_IS_ENABLED(CLK_STARFIVE_JHB100_AUTO_ENABLE) &&
+		    init_data[i].component == CLK_GATE)
+			clk_enable(clk);
+	}
+
+	return 0;
+}
+
+int jhb100_clk_bind(struct udevice *dev)
+{
+	struct udevice *rst_dev;
+	int ret;
+
+	/*
+	 * Auto-enable happens in the clock domain's probe, but DM probes
+	 * lazily: a domain is only brought up once a consumer looks up one of
+	 * its clocks. Set DM_FLAG_PROBE_AFTER_BIND so dm_probe_devices() brings
+	 * the domain up at the end of the bind pass instead, and every gate is
+	 * enabled regardless of who asks for it.
+	 */
+	if (CONFIG_IS_ENABLED(CLK_STARFIVE_JHB100_AUTO_ENABLE) &&
+	    (gd->flags & GD_FLG_RELOC))
+		dev_or_flags(dev, DM_FLAG_PROBE_AFTER_BIND);
+
+	/* The reset driver does not have a device node, so bind it here */
+	ret = device_bind_driver_to_node(dev, "starfive_reset", dev->name,
+					 dev_ofnode(dev), &rst_dev);
+	if (ret)
+		return ret;
+
+	/* Same again: probing the reset device probes its clock parent first */
+	if (CONFIG_IS_ENABLED(RESET_STARFIVE_JHB100_AUTO_DEASSERT) &&
+	    (gd->flags & GD_FLG_RELOC))
+		dev_or_flags(rst_dev, DM_FLAG_PROBE_AFTER_BIND);
+
+	return 0;
+}
+
+int jhb100_clk_check_parent(const struct driver *parent_drv)
+{
+	int ret;
+	struct udevice *parent;
+
+	ret = uclass_get_device_by_driver(UCLASS_CLK, parent_drv, &parent);
+
+	return ret ? ret : (parent ? 0 : -ENOENT);
+}
diff --git a/drivers/clk/starfive/clk-jhb100.h b/drivers/clk/starfive/clk-jhb100.h
new file mode 100644
index 00000000000..275cc3cb299
--- /dev/null
+++ b/drivers/clk/starfive/clk-jhb100.h
@@ -0,0 +1,114 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author:	ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author:	Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#ifndef __CLK_JHB100_H
+#define __CLK_JHB100_H
+
+#include <dm/device.h>
+#include <dm/devres.h>
+#include <dm/lists.h>
+#include <dt-bindings/clock/starfive,jhb100-crg.h>
+
+/* the number of fixed clocks in DTS */
+#define JHB100_EXTCLK_END		19
+
+/* CPU sensor gates, not part of the Linux binding */
+#define JHB100_CPUCLK_CPU_SENSOR0	12
+#define JHB100_CPUCLK_CPU_SENSOR1	13
+#define JHB100_CPUCLK_CPU_SENSOR2	14
+#define JHB100_CPUCLK_CPU_SENSOR3	15
+
+#define JHB100_SYSCLK_NUM_CLKS		(JHB100_SYS0CLK_GPU1_600 + 1)
+#define JHB100_SYS1CLK_NUM_CLKS		(JHB100_SYS1CLK_BMCPER3_125 + 1)
+#define JHB100_SYS2CLK_NUM_CLKS		(JHB100_SYS2CLK_MAIN_ICG_EN_JTAG1 + 1)
+#define JHB100_PER0CLK_NUM_CLKS		(JHB100_PER0CLK_MAIN_ICG_EN_TRNG + 1)
+#define JHB100_PER1CLK_NUM_CLKS		(JHB100_PER1CLK_MAIN_ICG_EN_UFS + 1)
+#define JHB100_PER2CLK_NUM_CLKS		(JHB100_PER2CLK_MAIN_ICG_EN_GMAC3 + 1)
+#define JHB100_PER3CLK_NUM_CLKS		(JHB100_PER3CLK_MAIN_ICG_EN_GMAC1 + 1)
+#define JHB100_USBCLK_NUM_CLKS		(JHB100_USBCLK_MAIN_ICG_EN_BMCUSB_SENSORS + 1)
+#define JHB100_CPUCLK_NUM_CLKS		(JHB100_CPUCLK_MAIN_ICG_EN_CPUSS_HEARTBEAT + 1)
+#define JHB100_VOUTCLK_NUM_CLKS		(JHB100_VOUTCLK_MAIN_ICG_EN_DP_PHY_SCAN + 1)
+
+#define STARFIVE_CLK_ENABLE_SHIFT	31 /* [31] */
+#define STARFIVE_CLK_INVERT_SHIFT	30 /* [30] */
+#define STARFIVE_CLK_MUX_SHIFT		24 /* [27:24] */
+#define STARFIVE_CLK_DIV_SHIFT		0 /* [23:0] */
+
+#define OFFSET(id)			((id) * 4)
+#define JHB100_SYS_ID_TRANS(id)		(JHB100_EXTCLK_END + (id))
+#define JHB100_SYS1_ID_TRANS(id)	(JHB100_SYS_ID_TRANS(JHB100_SYSCLK_NUM_CLKS) + (id))
+#define JHB100_SYS2_ID_TRANS(id)	(JHB100_SYS1_ID_TRANS(JHB100_SYS1CLK_NUM_CLKS) + (id))
+#define JHB100_PER0_ID_TRANS(id)	(JHB100_SYS2_ID_TRANS(JHB100_SYS2CLK_NUM_CLKS) + (id))
+#define JHB100_PER1_ID_TRANS(id)	(JHB100_PER0_ID_TRANS(JHB100_PER0CLK_NUM_CLKS) + (id))
+#define JHB100_PER2_ID_TRANS(id)	(JHB100_PER1_ID_TRANS(JHB100_PER1CLK_NUM_CLKS) + (id))
+#define JHB100_PER3_ID_TRANS(id)	(JHB100_PER2_ID_TRANS(JHB100_PER2CLK_NUM_CLKS) + (id))
+#define JHB100_USB_ID_TRANS(id)		(JHB100_PER3_ID_TRANS(JHB100_PER3CLK_NUM_CLKS) + (id))
+#define JHB100_CPU_ID_TRANS(id)		(JHB100_USB_ID_TRANS(JHB100_USBCLK_NUM_CLKS) + (id))
+#define JHB100_VOUT_ID_TRANS(id)	(JHB100_CPU_ID_TRANS(JHB100_CPUCLK_NUM_CLKS) + (id))
+#define MAX_NUM_PARENTS			2
+
+#define _JHB100_CLK_OF_XLATE(_name)						\
+static int jhb100_##_name##_clk_of_xlate(struct clk *clk,			\
+					 struct ofnode_phandle_args *args)	\
+{										\
+	return starfive_clk_of_xlate(_name, clk, args);				\
+}
+
+#define JHB100_CLK_OF_XLATE(name)	_JHB100_CLK_OF_XLATE(name)
+
+#define _JHB100_CLK_OPS(_name)					\
+static const struct clk_ops jhb100_##_name##_clk_ops = {	\
+	.set_rate = ccf_clk_set_rate,				\
+	.get_rate = ccf_clk_get_rate,				\
+	.set_parent = ccf_clk_set_parent,			\
+	.enable = ccf_clk_enable,				\
+	.disable = ccf_clk_disable,				\
+	.of_xlate = jhb100_##_name##_clk_of_xlate,		\
+}
+
+#define JHB100_CLK_OPS(name)		_JHB100_CLK_OPS(name)
+
+enum clk_component_t {
+	CLK_GATE = 0,
+	CLK_INV,
+	CLK_MUX,
+	CLK_DIVIDER,
+	CLK_IDIV
+};
+
+struct clk_info {
+	unsigned long id;
+	const char *name;
+	const char *parent_name;
+	const char * const *parent_names;
+	enum clk_component_t component;
+	unsigned char div_width;	/* 0 if not used */
+};
+
+enum clk_type_t {
+	sys = 0,
+	sys1,
+	sys2,
+	per0,
+	per1,
+	per2,
+	per3,
+	usb,
+	cpu,
+	vout
+};
+
+int starfive_clk_of_xlate(enum clk_type_t type, struct clk *clk,
+			  struct ofnode_phandle_args *args);
+unsigned long starfive_clk_id_trans(enum clk_type_t type, unsigned long id);
+int starfive_clk_init(void __iomem *reg, enum clk_type_t type,
+		      const struct clk_info *init_data,
+		      unsigned long init_data_size);
+int jhb100_clk_bind(struct udevice *dev);
+int jhb100_clk_check_parent(const struct driver *parent_drv);
+
+#endif
-- 
2.43.0

