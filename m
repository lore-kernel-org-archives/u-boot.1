Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C27F606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EJWSlRut
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0F1BE6101D;
	Fri, 18 Dec 2026 21:19:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5U6obBDnqKJU; Fri, 18 Dec 2026 21:19:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AB49E61011
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797628792;
	b=jUhOaG0ZVLo8RjAjmflRkg5AO7d3SeQNpjTe2hj8I9baBFvFMacQhxuBoO5XuDtLorAZ
	 gU6CNWxXFjfTefUv9PntbXYbe/gUw1D4ZnFV2faCxt2dZy8dRv874ezo88YprdhIjsD6m
	 F8X8enKuGh7EUhFd1avlnbqt53kFVZbPDwTh9B0vrP87WpWXV3eIhYdLKPRwRIp7PykZr
	 WKXItHf3AAZkZRcA2eHgU97tUur7s/GZNuOGwslu/4lQvBd+O9Xo7L9y3dSzOcWKdv18U
	 jMMVJVryGDVtc5YLZXPoGervbssAE9cHmbITgPG/fQ+6VzlkR5CC2uZZtWXsBp6t+hQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797628792;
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
	bh=UyGgYYHzARelq/FV8EW6YN5d7ad3Xh6mU4oG0ZgWo+Y=;
	b=XleN9liGw2ME1gi/5yYmBv/4ieYUiqF1HnQaH5efibMZfZcvHVTMQiya8hmKiGZ4bah7
	 qafOm0ZYkpQ3R2I/WVmbQCbZFnEaZCg75PIDlOY7PW7X4K1/2+uGxvn71+qGsLJRtyNtF
	 L/DolYVw3Z3kB2N/cMXDwbgkQnyTBEfp+oVznQxjmhbSyCCaHcLZ6e27W1cInQAIpcU45
	 spfzsqnJGNynJjMcjzI8elRRZyYmdYgoV7OXmo9s83gFK8qLyAxaLkfiiqpH2D+dlVbwc
	 6XBUECWeEj375sK5e8cOduqQSFlvz5TwB1MwrlCGgz5bvEvfZHPsEEWJAZ7mPrYSm5w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797628792;
	bh=UyGgYYHzARelq/FV8EW6YN5d7ad3Xh6mU4oG0ZgWo+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EJWSlRutVLSNazla49kTd9Uut5IJPgwFsqR+RrJxBzoOlPKdwGjgxJMQfaYsTvQHb
	 6GDDvn34F1oZv5ksweZwhOWy8+E+p0Ra33387Ua7M0W4aXisqYNIsW7LokdgTcUOYj
	 g2dmwJ/5H1eQ94LOSXVjgF82vEitl6eBDrlC2O//7z/Lr0uoM6IpuqxBNQN3G3Ll+S
	 p80CxYdLlk0jtWzgt1K81ZRt5s1f2bZlCVoNTv7Cb8OiKbFrfqTmX0WKNwQ3Vnm7Bv
	 /G5i8uiUlxFf2j7E24ryUpiDzPjtHCRw3HX1p39rnOOpKJCNP8/INOWX1a+SVnrO9+
	 cgCzRYxvtrQjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AB49E61011;
	Fri, 18 Dec 2026 21:19:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E64EBF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:19:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D775140070
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:19:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S87wvYg3uY0R for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:19:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0546940297
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::721"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::721;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on20721.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::721])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0546940297
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:19:47 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0776.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:19::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Fri, 18 Dec
 2026 21:19:35 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 21:19:35 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 2/2] riscv: Add the StarFive JHB100 SoC and board skeleton
Date: Sat, 19 Dec 2026 05:19:18 +0800
Message-ID: <20261218211918.3991130-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218211918.3991130-1-joshua.yeong@starfivetech.com>
References: <20261218211918.3991130-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0026.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::13) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0776:EE_
X-MS-Office365-Filtering-Correlation-Id: fe253c21-eb08-45d4-e5e9-08df5d4c9dd0
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|376014|1800799024|23010399003|366016|5023799004|6133799003|261021130227099003|261021135927099003|261021123027099003|261009223027099003|261022113327099003|261022115727099003|3023799007|261022105027099003|261022075727099003|261021121427099003|38350700014|22082099003|18002099003|261102123227099003|56012099006|261028144727099003|261026140227099003|261026130827099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: eOKBnxoZqFTzhuWrmcalKI5tdK7oSakAqUFopcPv4ZZNJ4ndrEsyuyFla8TabU9+mOog4hGDfb7S4uLnAsrD/DmoYeyuVtphWGqfGS2cc3NY/UlsyHrFTw/9QUsbKA/cdeLjv/HNv1qWk+qiliprQGJ00ibcgP0gY0qU/utwgWxsCkoqRH05NjHRPevccjWnzXuX1Saitn6QpHwambHHRRniLPeKHpflTK9E6gsKISJjPCceQK/xO1WAbk5k2NdxhwaZJ7uLDb8ptNaKR6DsXwo3829kkLeV5lnovMq9L0AUBPmABttwp1Od8UHmaedWyE1C7ksBKyWZqQgHC9qqHuej83iGjTo/h39/z2Z5TH15eko9C/8cN2R9JB6LlN4s5CRA44QkxVBoaD67KUU5IavvxuwslV8M8UNXvqeHQoeh4VXDod/qI1L4YO4F51YAkZkSpKUnJoVoVNsMoLhPV86I3rLmEBjBLhRZ2gj61apCh9YmZtlllpZ6cH8UzRvWwoOWEQlKZ7Hv1mcpGQiUrDNiSrx2Q7pIh00fPC7u8dtuiqrHpNORHJ3XIp6Z+MDY
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(52116014)(376014)(1800799024)(23010399003)(366016)(5023799004)(6133799003)(261021130227099003)(261021135927099003)(261021123027099003)(261009223027099003)(261022113327099003)(261022115727099003)(3023799007)(261022105027099003)(261022075727099003)(261021121427099003)(38350700014)(22082099003)(18002099003)(261102123227099003)(56012099006)(261028144727099003)(261026140227099003)(261026130827099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NHClcaS0q4r36OCKheKP5jOHbVOzWdmiRg2x/8GHsZrBrGYCkDU2D9Dccyxq?=
 =?us-ascii?Q?/cPII2sL7LmQTKuceQEVpWTNmxI0fsQH0KQrjCwTiTpnh3Lj5ksKiVWeQg4M?=
 =?us-ascii?Q?vpdt3USpStnHNtUM2dtbdWrq5KWQ7+II1X5I3eDlhoZ1oCdqYZC/l+4MOfsd?=
 =?us-ascii?Q?ebJBaxZJZwjrWtPXwjXyQ49pAdkgTRiH06isAzMn1U5zjOeld72Wz/irevD/?=
 =?us-ascii?Q?2WjpS0q5SuIypaC24oojcpcKnib71BmwlnqZyjSEB9SCnnqE9rswMLiWcyJF?=
 =?us-ascii?Q?A6PvnqEj9c9sH+w/A3cAfOiV7cPHjOtCNnOaDLIZkBY1dzahRCrvlYwHI+9U?=
 =?us-ascii?Q?4S3Sq2mc+X0XJkOQTIGYSRF2r3d5q8Huw9xjuwqVVlbeNKA3hqSatYD3SB69?=
 =?us-ascii?Q?hj4m47mzhP1a1PZMH7P+PtIqymgcVKVSbGI7IS2+wSor7IGfDjJUh+OR6Yzq?=
 =?us-ascii?Q?FSnsHlKcLi3WVL4lC7x40YGofha2WUUwozdP50O/ywk1e916lIVMZiPpvdgv?=
 =?us-ascii?Q?XUqQvbW0N/v4DQQpc0PRk2+JMGqM4ll3HjIuNc2lhW41BOMeE0doYTieaskD?=
 =?us-ascii?Q?4iV/Yzm2mz1a3gWvH+VsBrvyafOhEcGq9voa69C5zv14PMsn8+2IfP1r09Kb?=
 =?us-ascii?Q?V2RQMhCDK82cnS+B0IUZBsbB/dlw4BTbfnz0PYTB8tkl5I+D+yMtjtluM1zd?=
 =?us-ascii?Q?9v8kp5a3twYeY9TWsJUdPQn0Byhr7ckPBdmxASiEADer69/LOxQkc4hyDLzL?=
 =?us-ascii?Q?OamHjEaxM6nzENHoUjKRH9+1lt84KFodevS7qRZUMAboDilzPKiwfneKGGNs?=
 =?us-ascii?Q?pXQCiKMT2m/vzOoelHolxZEBAaSqZsNrOEWOlm/8b0lvYmH3Ye8SJmsxWIUL?=
 =?us-ascii?Q?BNIZRsz37tli7E9lXHdfIeUCXd24hcAMl0BHnS2MEgxHfg3VN93mc1CeNLTA?=
 =?us-ascii?Q?XTpsPaEbDPdh05bscO4uuFNE0JYVoLLVdhOjXikwAw2Nz0DS3CcX2PcJ22LR?=
 =?us-ascii?Q?pjqIceWdp0wDTjzI/e7bAB93VSYjXHdCn53u2dddwWlElvtU8tm7fmIkfXdq?=
 =?us-ascii?Q?st8p4j1GkqBlb8u/iXteKa1rJdgRne/tYirV5gBmzL77IpDASaj5XgIOR4t2?=
 =?us-ascii?Q?gl4+fB/Yd8yooU6XRm7E3Vj7cTJdOYGgJwIyCOyFw3GPEGFAQAZtLB5G81DM?=
 =?us-ascii?Q?9olNhVaU0HEi7dYb5/W+ffpI75m6xKGTXyPKJadGRuZuUsIBbBziBfo9tgqe?=
 =?us-ascii?Q?RGuaO/TnLZ4kaoPPG4KgSIzIDexi8BepWHP9n6TEJe7CQelehPV4066iArUN?=
 =?us-ascii?Q?JMHFQgj3MPx79wiRJAlxW7Mi274SUl6GPmqTWuzphxryzrygZrZwATQAYUR/?=
 =?us-ascii?Q?kjCS6hW18bx00iUn64iVD9UwzpSvylh1xnz+RCEeneznYQbe24fledzX/2A2?=
 =?us-ascii?Q?YKvQXd+/ROaLBZycAcA6Qh+j/Cyb7li9mEyetD6wZwW/UFJL8cAI07Qmz+TF?=
 =?us-ascii?Q?0N6YG7r8nA6LCNnA6S8Fojw/qeh8AZTQH1w2gqf6rhAKczBMxBtwn/mTsg/+?=
 =?us-ascii?Q?C0kfgNbpnQ+A6R3ERhzF4DpfCLw6GglkaMlGIbXfkFeARd0XKZqHwsQ/nYIs?=
 =?us-ascii?Q?eiWy80Le+LobunZEUy8n8AaDhvDHfRJiM0y8rphrXuZCZpiLnreCbG5ehGO4?=
 =?us-ascii?Q?fPnJp6p4y+FQuMJD6/GRmCA42Wc3Uhgx1ph5oaU8eOSlr4BWioMfYGXbFc/V?=
 =?us-ascii?Q?/cGTblmCEoyPi6F31Xs0eSBNnnSb6Jo=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe253c21-eb08-45d4-e5e9-08df5d4c9dd0
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:19:35.8501 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RzHH+XIG8Q2QtXdi8NYZt3kWqf66dmPWlRNpQtfDoMDcqnZSHdNxMVzPmKvaYarFyVew+ImN7l3opUGSjipnW0BgEJsaUwrzAszRzmZjoXQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0776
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

Add TARGET_STARFIVE_JHB100 and the start of the support for the
StarFive JHB100, a quad-core 64-bit RISC-V BMC SoC: the Kconfig
entries, cleanup_before_linux(), the DRAM setup and the data cache
operations.

cache.c overrides the Zicbom code in arch/riscv/lib/cache.c. That code
does nothing until enable_caches() has read the block size, which
nothing calls in SPL, and it can miss the last line of an unaligned
range. An invalidate here flushes a line that it covers only in part,
so that the bytes around an unaligned DMA buffer survive.

Nothing selects the target until the board is added.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 MAINTAINERS                              |  3 +
 arch/riscv/Kconfig                       |  9 +++
 arch/riscv/cpu/jhb100/Kconfig            | 38 ++++++++++++
 arch/riscv/cpu/jhb100/Makefile           | 12 ++++
 arch/riscv/cpu/jhb100/cache.c            | 78 ++++++++++++++++++++++++
 arch/riscv/cpu/jhb100/cpu.c              | 23 +++++++
 arch/riscv/cpu/jhb100/dram.c             | 38 ++++++++++++
 arch/riscv/cpu/jhb100/spl.c              | 14 +++++
 arch/riscv/include/asm/arch-jhb100/spl.h | 12 ++++
 board/starfive/jhb100/Kconfig            | 52 ++++++++++++++++
 10 files changed, 279 insertions(+)
 create mode 100644 arch/riscv/cpu/jhb100/Kconfig
 create mode 100644 arch/riscv/cpu/jhb100/Makefile
 create mode 100644 arch/riscv/cpu/jhb100/cache.c
 create mode 100644 arch/riscv/cpu/jhb100/cpu.c
 create mode 100644 arch/riscv/cpu/jhb100/dram.c
 create mode 100644 arch/riscv/cpu/jhb100/spl.c
 create mode 100644 arch/riscv/include/asm/arch-jhb100/spl.h
 create mode 100644 board/starfive/jhb100/Kconfig

diff --git a/MAINTAINERS b/MAINTAINERS
index 3cc34e57df3..468d19b3b3d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1597,6 +1597,9 @@ F:	include/k210/
 RISC-V STARFIVE JHB100
 M:	Joshua Yeong <joshua.yeong@starfivetech.com>
 S:	Maintained
+F:	arch/riscv/cpu/jhb100/
+F:	arch/riscv/include/asm/arch-jhb100/
+F:	board/starfive/jhb100/
 F:	include/dt-bindings/*/starfive,jhb100-*.h
 
 RISC-V T-HEAD TH1520
diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index c1b2890f1f3..c5d344aa0a7 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -53,6 +53,13 @@ config TARGET_SIPEED_MAIX
 config TARGET_SPACEMIT_K1
 	bool "Support Spacemit K1 SoC"
 
+config TARGET_STARFIVE_JHB100
+	bool "Support StarFive JHB100"
+	help
+	  Support for the boards built around the StarFive JHB100, a
+	  quad-core 64-bit RISC-V BMC SoC. This builds SPL and an S-mode
+	  U-Boot proper, which SPL starts through OpenSBI.
+
 config TARGET_STARFIVE_VISIONFIVE2
 	bool "Support StarFive VisionFive2 Board"
 	select BOARD_LATE_INIT
@@ -124,6 +131,7 @@ source "board/sophgo/milkv_duo/Kconfig"
 source "board/sophgo/milkv_duo_256m/Kconfig"
 source "board/sophgo/licheerv_nano/Kconfig"
 source "board/spacemit/k1/Kconfig"
+source "board/starfive/jhb100/Kconfig"
 source "board/starfive/visionfive2/Kconfig"
 source "board/thead/th1520_lpi4a/Kconfig"
 source "board/xilinx/mbv/Kconfig"
@@ -137,6 +145,7 @@ source "arch/riscv/cpu/ast2700/Kconfig"
 source "arch/riscv/cpu/mpfs/Kconfig"
 source "arch/riscv/cpu/generic/Kconfig"
 source "arch/riscv/cpu/jh7110/Kconfig"
+source "arch/riscv/cpu/jhb100/Kconfig"
 source "arch/riscv/cpu/k1/Kconfig"
 source "arch/riscv/cpu/k230/Kconfig"
 source "arch/riscv/cpu/th1520/Kconfig"
diff --git a/arch/riscv/cpu/jhb100/Kconfig b/arch/riscv/cpu/jhb100/Kconfig
new file mode 100644
index 00000000000..5740fd10799
--- /dev/null
+++ b/arch/riscv/cpu/jhb100/Kconfig
@@ -0,0 +1,38 @@
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Copyright (c) 2026 StarFive Technology Co., Ltd.
+# Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+# Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+
+config STARFIVE_JHB100
+	bool
+	select SUPPORT_SPL
+	select RAM
+	select SPL_RAM if SPL
+	select SYS_CACHE_SHIFT_6
+	imply CPU
+	imply CPU_RISCV
+	imply RISCV_TIMER if (RISCV_SMODE || SPL_RISCV_SMODE)
+	imply SPL_RISCV_ACLINT
+	imply CMD_CPU
+	imply SPL_CPU
+	imply SPL_OPENSBI
+	imply SPL_LOAD_FIT
+	imply SMP
+	imply DM_SERIAL
+	imply MII
+	imply MMC
+	imply MMC_BROKEN_CD
+	imply CMD_MMC
+	imply DM_GPIO
+	imply CMD_GPIO
+	imply MISC
+	imply DM_PWM
+	imply DM_I2C
+
+if ENV_IS_IN_SPI_FLASH
+
+config ENV_SECT_SIZE
+	default 0x10000
+
+endif # ENV_IS_IN_SPI_FLASH
diff --git a/arch/riscv/cpu/jhb100/Makefile b/arch/riscv/cpu/jhb100/Makefile
new file mode 100644
index 00000000000..803370e6521
--- /dev/null
+++ b/arch/riscv/cpu/jhb100/Makefile
@@ -0,0 +1,12 @@
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Copyright (c) 2026 StarFive Technology Co., Ltd.
+# Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+# Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+
+obj-y += cache.o
+obj-y += cpu.o
+obj-y += dram.o
+ifdef CONFIG_SPL_BUILD
+obj-y += spl.o
+endif
diff --git a/arch/riscv/cpu/jhb100/cache.c b/arch/riscv/cpu/jhb100/cache.c
new file mode 100644
index 00000000000..bba54137d3f
--- /dev/null
+++ b/arch/riscv/cpu/jhb100/cache.c
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <cpu_func.h>
+#include <asm/asm.h>
+#include <asm/insn-def.h>
+
+/* Mainline insn-def.h only carries the generic INSN_I() encoder */
+#define CBO_INVAL(base)						\
+	INSN_I(OPCODE_MISC_MEM, FUNC3(2), __RD(0),		\
+	       RS1(base), SIMM12(0))
+
+#define CBO_FLUSH(base)						\
+	INSN_I(OPCODE_MISC_MEM, FUNC3(2), __RD(0),		\
+	       RS1(base), SIMM12(2))
+
+/* Run a cache block operation on every cache line of [start, end) */
+#define CBO_RANGE(_op, _start, _end)					\
+asm volatile(								\
+	"mv a0, %0\n\t"							\
+	"j 2f\n\t"							\
+	"3:\n\t"							\
+	CBO_##_op(a0)							\
+	"add a0, a0, %1\n\t"						\
+	"2:\n\t"							\
+	"bltu a0, %2, 3b\n\t"						\
+	: : "r"(_start), "r"(line), "r"(_end)				\
+	: "a0")
+
+static void cbo_flush_range(unsigned long start, unsigned long end)
+{
+	const unsigned long line = CONFIG_SYS_CACHELINE_SIZE;
+
+	start &= ~(line - 1);
+	CBO_RANGE(FLUSH, start, end);
+}
+
+static void cbo_inval_range(unsigned long start, unsigned long end)
+{
+	const unsigned long line = CONFIG_SYS_CACHELINE_SIZE;
+
+	start &= ~(line - 1);
+	CBO_RANGE(INVAL, start, end);
+}
+
+void flush_dcache_range(unsigned long start, unsigned long end)
+{
+	cbo_flush_range(start, end);
+}
+
+void invalidate_dcache_range(unsigned long start, unsigned long end)
+{
+	const unsigned long mask = CONFIG_SYS_CACHELINE_SIZE - 1;
+
+	if (start >= end)
+		return;
+
+	/*
+	 * A line that the range covers only in part also holds bytes outside
+	 * it, which the CPU may have written. Flush such a line instead of
+	 * dropping it, so that the bytes around an unaligned DMA buffer
+	 * survive. Only the lines inside the range are invalidated.
+	 */
+	if (start & mask) {
+		cbo_flush_range(start, start + 1);
+		start = (start | mask) + 1;
+	}
+	if ((end & mask) && end > start) {
+		cbo_flush_range(end, end + 1);
+		end &= ~mask;
+	}
+	if (start < end)
+		cbo_inval_range(start, end);
+}
diff --git a/arch/riscv/cpu/jhb100/cpu.c b/arch/riscv/cpu/jhb100/cpu.c
new file mode 100644
index 00000000000..37c2a0a5fd9
--- /dev/null
+++ b/arch/riscv/cpu/jhb100/cpu.c
@@ -0,0 +1,23 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <irq_func.h>
+#include <asm/cache.h>
+
+/*
+ * cleanup_before_linux() is called just before we call linux
+ * it prepares the processor for linux
+ *
+ * we disable interrupt and caches.
+ */
+int cleanup_before_linux(void)
+{
+	disable_interrupts();
+	cache_flush();
+
+	return 0;
+}
diff --git a/arch/riscv/cpu/jhb100/dram.c b/arch/riscv/cpu/jhb100/dram.c
new file mode 100644
index 00000000000..cd90df1d1f3
--- /dev/null
+++ b/arch/riscv/cpu/jhb100/dram.c
@@ -0,0 +1,38 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <fdtdec.h>
+#include <init.h>
+#include <linux/sizes.h>
+
+DECLARE_GLOBAL_DATA_PTR;
+
+int dram_init(void)
+{
+	return fdtdec_setup_mem_size_base();
+}
+
+int dram_init_banksize(void)
+{
+	return fdtdec_setup_memory_banksize();
+}
+
+phys_addr_t board_get_usable_ram_top(phys_size_t total_size)
+{
+	/*
+	 * Ensure that we run from first 4GB so that all
+	 * addresses used by U-Boot are 32bit addresses.
+	 *
+	 * This in-turn ensures that 32bit DMA capable
+	 * devices work fine because DMA mapping APIs will
+	 * provide 32bit DMA addresses only.
+	 */
+	if (IS_ENABLED(CONFIG_64BIT) && gd->ram_top > SZ_4G)
+		return SZ_4G;
+
+	return gd->ram_top;
+}
diff --git a/arch/riscv/cpu/jhb100/spl.c b/arch/riscv/cpu/jhb100/spl.c
new file mode 100644
index 00000000000..9b806b74ee0
--- /dev/null
+++ b/arch/riscv/cpu/jhb100/spl.c
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <dm.h>
+#include <log.h>
+#include <spl.h>
+
+void spl_soc_init(void)
+{
+}
diff --git a/arch/riscv/include/asm/arch-jhb100/spl.h b/arch/riscv/include/asm/arch-jhb100/spl.h
new file mode 100644
index 00000000000..21f74d8e975
--- /dev/null
+++ b/arch/riscv/include/asm/arch-jhb100/spl.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+#ifndef _SPL_STARFIVE_H
+#define _SPL_STARFIVE_H
+
+void spl_soc_init(void);
+
+#endif /* _SPL_STARFIVE_H */
diff --git a/board/starfive/jhb100/Kconfig b/board/starfive/jhb100/Kconfig
new file mode 100644
index 00000000000..4891d2b4bb0
--- /dev/null
+++ b/board/starfive/jhb100/Kconfig
@@ -0,0 +1,52 @@
+if TARGET_STARFIVE_JHB100
+
+config SYS_CPU
+	default "jhb100"
+
+config SYS_BOARD
+	default "jhb100"
+
+config SYS_VENDOR
+	default "starfive"
+
+config SYS_SOC
+	default "jhb100"
+
+config SYS_CONFIG_NAME
+	default "starfive-jhb100"
+
+config TEXT_BASE
+	default 0x40200000 if SPL
+	default 0x40100000 if !RISCV_SMODE
+	default 0x40200000 if RISCV_SMODE
+
+config SPL_TEXT_BASE
+	default 0x40000000
+
+config SPL_OPENSBI_LOAD_ADDR
+	default 0x40100000
+
+# SPL stack sits right below where SPL loads OpenSBI
+config SPL_STACK
+	default 0x40100000
+
+config BOARD_SPECIFIC_OPTIONS # dummy
+	def_bool y
+	select STARFIVE_JHB100
+	select BINMAN
+	select SPL_BOARD_INIT if SPL
+	imply CMD_DHCP
+	imply CMD_EXT2
+	imply CMD_EXT4
+	imply CMD_FAT
+	imply CMD_FS_GENERIC
+	imply CMD_GPT
+	imply PARTITION_TYPE_GUID
+	imply CMD_NET
+	imply CMD_PING
+	imply DOS_PARTITION
+	imply EFI_PARTITION
+	imply ISO_PARTITION
+	imply SYSRESET
+
+endif
-- 
2.43.0

