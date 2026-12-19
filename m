Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190C9606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 19:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ezzEFRL3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E50926064C;
	Sat, 19 Dec 2026 19:12:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lF9Fnc96OQ7R; Sat, 19 Dec 2026 19:12:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 27DC060639
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797707567;
	b=bVt1CMzIl+XrxopBmyEw/H+5wiMgSyW42w5STtVdk5/PFPahccbA6Qe+2zHS6dVX1QAA
	 HuUMqwmUa32zkEzq/xpazdzOMBh7BtqXnWAM9dSNFkZPsBD/32lCyMYby8znTq/fR3RWV
	 Ctoh2R68B/0Il+y33CTub8jUMKtD/zTEAoUd/DXDCUbM6+/Uy6pS5bOZgMH2pDu5EFg+W
	 is/HaKvRFT49SM3F1ncfB8wfKGX0+5IyJCB/ljfl94//x8scGMC84FLF84aU+4s+wJpvr
	 Q1jK5oLGGl8t+AhRkWOXoDa7/uknNP3txQ/Bws+QfqpfY2Zt9e7uxKJpXD1C6Tls7UQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797707567;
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
	bh=ZkNQcV74PvkScgmF2m6uhFgy6vjiLg5YJnZ+nGHEbWE=;
	b=SJggCT203X0hGni/K16M3TQVqP8knKsF4/jj2uEEzQFA1/g14PUVG6uzWCo/doX0LYES
	 7iO/A6H7dztapZtEjhvtR6ww42YaKeYT93qRI56Jag0CaE9TxVmw5q9R3bd6TMpw2+mYZ
	 NqkWDf2J2HiB3OALKikrOqvYbLDLInk1/GKzKbakvjW/75yI8xTPNSHGcWq/EFgK1/xLi
	 okNcRIjfVuJz9J7j2ynlhbI0hI2q9cvIDenKgfhR3tkOd0mcUrEVekDRyij2LV1fl+n8y
	 srGBkHV8z5S9hjxHq0onRJkhXQMuLKwqMNWWuCGOolUz5vOUB/oDWOi9OSz6gqY4BEA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797707567;
	bh=ZkNQcV74PvkScgmF2m6uhFgy6vjiLg5YJnZ+nGHEbWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ezzEFRL3QlNcln6KWPD5Pk0do2Y6J3qWjBZJaBBgo2h2qdAmON4VOQQR01YapEgX5
	 V2iAIt1neFbgGgc+lK0unq2u/QhRMFR51zTlGhCS5GxX3J9hb9siDBNRCjhSkscRSK
	 Aw1vsYiVsXLxpgj2/m9aZNl8qmIRmEhxGuG0qvMKts4iYKJTl3CwRSEkBRNKTqXYDN
	 Y1ZaBrsaJl0Z32X1U06TSF8XnqLSycLFd4YY7Ct8fd5XQWnwR3L9A+0IpGECpkPAuM
	 iWbM5HkBFcr3Xv9erh7JqjsOVdBmXmILc1sD+DXwXpisHzxlMk9Ez1fWJ8hHh4L0dU
	 sheA+V/YHBbtw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 27DC060639;
	Sat, 19 Dec 2026 19:12:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 11F0FD3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EBED181E66
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G-lWGv4mHBot for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 19:12:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E29E981E64
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::722"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::722;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20722.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::722])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E29E981E64
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:32 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0520.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 19:12:26 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 19:12:26 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, leo.liang@sifive.com, tim609@andestech.com,
 me@ziyao.cc, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 11/11] doc: board: starfive: Add the JHB100 EVB1
Date: Sun, 20 Dec 2026 03:11:58 +0800
Message-ID: <20261219191158.2358549-12-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 159142c9-3144-4692-e437-08df5e04049b
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|52116014|376014|1800799024|56012099006|6133799003|261009223027099003|3023799007|18002099003|22082099003|261102123227099003|261102130727099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022115727099003|261022075727099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: xaTzJ0PTLYNYC+Vmie0G2GHMDYTZ2dW/+yUcStSnBWMIYoZzf1QXJHSkTIhD+jJWInSyz1tyLz2k5fSqq/li62QIqmdXEg+eUmZHUClG/WwI3Cgb7z1IaIW4j5aFFJtPFu6+sAf/TKsgcjzL3Ii1zPnZB0vEw7qYiApWzCDe/UeA5hUWBNk6JkXTp7gNw8OYXZERMk8BIKwh+CX+gaVFIgZmw9zbLFYOO8pTEY14IxWXwQ8F6qPxlbs3FMkJRr9msGYSzJmPck7/lA8OdSWQz04ZytTMpNxa34xZUiJvaTV1gDqUby5UG1+lQgkGnEflP70GQvOIksReLeu28Yo1RSbEUZuQzf4ykVldGMuDYl3IfJUHPi+a/3sa0gKnuH4VZh4VR0xgi6vmEszf8oJvaMQNWPBDi5sp/EL8YaMPhOXT5+fsnbME6YDSAkXku3nJXuHy6Qx2mSvd1c0gyKLi6dZln4aiOmHBDd52n7xIpZHGkLBcz1+XMeFGvmdFe/FjP1h6ZBxfjX1PqDqHTBPNEa4Wf5VtO1fyfaoFHAAcU5Iqcgo4BSqyXzzfcQnxSJpI
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(56012099006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261102130727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021121427099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6idqJEFPXetDjRYSsjmG7m5J773HaoVyKe2YupX3emhUDM42zvfziI3UjDNx?=
 =?us-ascii?Q?HAarLGKhyRIQgntWlp/FSHJdujj8fUZpH/TpACkTnRMRjiBf7xMaQnJMJ9uj?=
 =?us-ascii?Q?iq1oEqzSub6khq0N8md0Z1fKRHuJLdr5WfBXJpd9reSitm+OZnq6MkVgMXnL?=
 =?us-ascii?Q?BKLNdduTJzpY1STOKHLnB99Jl5oUejtAyrynfwNIMzmIlJSu+++70UeFQSxz?=
 =?us-ascii?Q?9D2LKRifX7zYHGwlfLwF286XMq4D9sJZlE8BA2UoYp+u3M2e6ren4ht+G3In?=
 =?us-ascii?Q?1+uGZk5HXE4v8TNzY5N7baabh786jWNkHIguq4MxwkvLAUm7CbQkKRL9GOgd?=
 =?us-ascii?Q?e1v10pgdTH9xSLjOWLf8yc+70g1Ajyb3t24eQdshhAemzFgAXP8OtUswddBb?=
 =?us-ascii?Q?PN1fSqzag7IFXhKGno5B451JbqoPJGeo4Ztrh7U61p1mgF8WkETtb5DAAGOq?=
 =?us-ascii?Q?oQiZSQu4y1xXBdMGBkygPdL63CWsScz9sixn25hL1Kgvwi2wemyPpRU1K2qH?=
 =?us-ascii?Q?LxWbow7AdEFU/rRZJN3qS0qbMRzcMKwoVqQP/CC06M1+xs3RwrHrdqSdFxQ8?=
 =?us-ascii?Q?SvfAPA6X0+wVJ+qBIzr82zUCKT46ImODvXqiFQ56ojFrRs4HwKk2+KXcFCOT?=
 =?us-ascii?Q?DsAlyLILoYzS6rEicSWHJI3jjFNq6S8C9jIpby30vMB3S/fhnkA6QYb3jZ4q?=
 =?us-ascii?Q?2aMSjO4pNm115RuwH3dORBaBSRNA5tM/5oMU3LYJxyATP0Spqxh1vDuHEkW/?=
 =?us-ascii?Q?hIlWAEkGgRSRTNMswtX9OL0yoxdGerz38Ju1nQ69xzO0Hnf01vKE0sKRps38?=
 =?us-ascii?Q?TE/QoWfQw28HgY0Ra+MTaT/Jf+3Vce3vhhxFWWJmPVikjrFvC0QNQ623QHSg?=
 =?us-ascii?Q?mH2lbtgzmm70jkrjRve8L2rvU6gakerJOkFqfv/jMEYDUIXiNQwdgsN/wfqp?=
 =?us-ascii?Q?FM9cTLFhFAf+N4qsAQmsWUz5fkqsq05GzRHSfmafqXvjGdl936BlLhkBlZSJ?=
 =?us-ascii?Q?gOqdakQ08uN7FcueuMkEwBdwUaq1Q1rXsoDYvOW7f63NSCaq8ZGlP0yMNApb?=
 =?us-ascii?Q?LKvVRkMOCqYUmbj2AaTa5bVNuCZG+6fgV4vdMFwSueXIFLQQM+y7el5ti1XT?=
 =?us-ascii?Q?frHKsiL32gUrNINevV2eZImA0zKA0uMr5yyAgiluHaPfkGudcxXioG+Me55E?=
 =?us-ascii?Q?+i6TIUWAlfCbQawwLYcgpHOU2G50vaf3e3qOuAaf9o1DMn6+hCGKM+cNugrN?=
 =?us-ascii?Q?PnKy6O+Qvxoetqudk5piNtSZk1SYacpEZ1BjdKmFDeoCdU1Lce2OB01/ovWU?=
 =?us-ascii?Q?1Fn+nZsVErJPTVGw6UpQE5DI1YPV95Re0+zX6E5zgYbEL77HFd0Grg98ey89?=
 =?us-ascii?Q?VVVSj/8IbYfVpBDTCNALNXk4RRY+CEz1ponz/dzcWYowCFpbHBNqNkxpVnis?=
 =?us-ascii?Q?ld+Q94L+aSeVx79/Og0Abu37yt8BS/WX6e5MvFBVKIKuEsWRCjYBJDtSxhq/?=
 =?us-ascii?Q?8Vt6V1po0svA3TAYzd0CeMrOca/3KIXN3CShdnxR1LH0mAVCbixhlRnMHJ5T?=
 =?us-ascii?Q?GXkG14nZqSbOlJaaKsKagQ9zpBlNnDvR5Y5uM+jcQ+IUkIdAEAornFiXKzrH?=
 =?us-ascii?Q?pOh/qO+rhzNQPy3pD33gvC8NfgenGvxLlT/+3zAMVrSZjCio0nFB9MmLO+yr?=
 =?us-ascii?Q?w/4UPVF7tIO5nRwAPRQH75C5HSGa+XeeISG542R2scBbrqrSpO9arxKAVXpy?=
 =?us-ascii?Q?T5kXgmQc1NpfjhDq917BkS/UKwrgD94=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 159142c9-3144-4692-e437-08df5e04049b
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 19:12:26.1967 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 33VTCxruwQ3DovjRzIfnIbSBYky1ddumE1GZ2Q0Bkks6+5Yt9BLAOo53LaXov82b4XS54jABHIUgnUDcoTkQkR98NfsiAuFsoYYkIuJd+uQ=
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe how to build U-Boot for the StarFive JHB100 EVB1 and how to
load it over UART.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 MAINTAINERS                   |  1 +
 doc/board/starfive/index.rst  |  1 +
 doc/board/starfive/jhb100.rst | 61 +++++++++++++++++++++++++++++++++++
 3 files changed, 63 insertions(+)
 create mode 100644 doc/board/starfive/jhb100.rst

diff --git a/MAINTAINERS b/MAINTAINERS
index e5aadbb0471..77f58d300e3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1602,6 +1602,7 @@ F:	arch/riscv/dts/jhb100*
 F:	arch/riscv/include/asm/arch-jhb100/
 F:	board/starfive/jhb100/
 F:	configs/starfive_jhb100_*_defconfig
+F:	doc/board/starfive/jhb100.rst
 F:	drivers/clk/starfive/clk-jhb100*
 F:	drivers/misc/starfive-jhb100-io-domain.c
 F:	drivers/pinctrl/starfive/pinctrl-starfive-jhb100*
diff --git a/doc/board/starfive/index.rst b/doc/board/starfive/index.rst
index 0996e0a68aa..c8108e5cdd0 100644
--- a/doc/board/starfive/index.rst
+++ b/doc/board/starfive/index.rst
@@ -7,6 +7,7 @@ StarFive
    :maxdepth: 1
 
    deepcomputing_fml13v01
+   jhb100
    milk-v_mars
    milkv_marscm_emmc
    milkv_marscm_lite
diff --git a/doc/board/starfive/jhb100.rst b/doc/board/starfive/jhb100.rst
new file mode 100644
index 00000000000..f1f9616ca31
--- /dev/null
+++ b/doc/board/starfive/jhb100.rst
@@ -0,0 +1,61 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+StarFive JHB100 EVB1
+====================
+
+JHB100 RISC-V SoC
+-----------------
+
+The JHB100 is a quad-core 64-bit RISC-V BMC SoC from StarFive.
+
+The JHB100 EVB1 is the evaluation board for the SoC. U-Boot supports its
+Ethernet configuration, ``jhb100-evb1-eth``.
+
+Mainline support
+----------------
+
+SPL runs in M-mode and loads ``u-boot.itb``, a FIT image that holds OpenSBI,
+U-Boot proper and its device tree. U-Boot proper runs in S-mode.
+
+The following is supported:
+
+* the console on UART6, at 115200 baud
+* the clock, reset and pin controllers
+* loading ``u-boot.itb`` from SPL over the UART with the YMODEM protocol
+
+Building
+--------
+
+Set up the cross compilation environment:
+
+.. code-block:: console
+
+	export CROSS_COMPILE=<riscv64 toolchain prefix>
+
+Before building U-Boot, build OpenSBI with support for the JHB100 and point
+the ``OPENSBI`` variable at its ``fw_dynamic.bin``:
+
+.. code-block:: console
+
+	export OPENSBI=<path to opensbi/build/platform/generic/firmware/fw_dynamic.bin>
+
+Now build U-Boot SPL and U-Boot proper:
+
+.. code-block:: console
+
+	cd <U-Boot-dir>
+	make starfive_jhb100_ab_defconfig
+	make
+
+This generates ``spl/u-boot-spl.bin`` and ``u-boot.itb``.
+
+Booting
+-------
+
+The firmware that runs before SPL only starts an SPL image that carries the
+StarFive boot image header. The U-Boot build does not add this header. Add it
+to ``spl/u-boot-spl.bin`` with the image tool that StarFive provides for the
+board.
+
+When the board is strapped to boot from the UART, SPL waits for ``u-boot.itb``
+on the console and receives it with the YMODEM protocol.
-- 
2.43.0

