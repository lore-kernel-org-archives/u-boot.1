Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1A9606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EdLE9YsH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A1CE74115A;
	Fri, 18 Dec 2026 21:31:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CdRmhU344Hy8; Fri, 18 Dec 2026 21:31:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BA3494116F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797629470;
	b=oQjD6g8btxZ4ai4j7HhRNy/RaeIZoYOCRTiW27x6j4LGsmt6cwgPFAy5CP8nqsMU/zBg
	 NkmzEob3WE1Oqvu+LCFD89d9r9gVxSFLuexw/d0WVVRfystX/zIDTJNZXOaLoPGrIa9k7
	 sZSKlBenGW7HhK08HctIhnLoProQieNjPj4ePvws9b/GYXqTld9umLC9ZDJJoC3STtbQU
	 1pKfr9yHnvu+mOEwgHLx6dHDqgbjRYsm53YcPivFfKBITbgrlAJ8yxOtPKtwBlYYgRFgX
	 06uWnLIUYCnkJmbo4flX55Es1C6AtS4aLmGGI6FjNX7bKA/dPQCBWL8lmNnYm5ROrpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797629470;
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
	bh=WzME1585BmIij9hGlxb1DDY6uEOrQvXrA8OFU1GjHMc=;
	b=FJyd4YUASZCwASU30LUdpmVAVtiN5QiZDplQyEpymKOo5hd6Fps/ErcWAnSuEqqC2f8Z
	 x3Eo4xm2WC9S2zU8yqwOaVFUCHXP24U2PU7W1L0kzHeQD9U78r+Mtrfk3e99gc8C2Okbt
	 cc/QbiMWQmnLDjMWRDb7mF8qw/MPm94AH05mcODmd5VuDFsf/CiISKa0Qu2YtGkU95+sx
	 QRU4TiffBQW1Tz1KmHTmXbjc91+XZDXmOD7ILyJ8BLr/iXyqXEY6llZbttNvNmabv81JK
	 GMLihOBBEkItfWsKm9EcKrURMATmgGSIZnuHyUnpIwd+SowVCPdyW/8jT/eBgHfWmEA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797629470;
	bh=WzME1585BmIij9hGlxb1DDY6uEOrQvXrA8OFU1GjHMc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EdLE9YsHPzGZ8yU+XhtzRfFVvLiAZbdz9vkQbPIywEunM3hs38d9LAnRgsj5YaruC
	 +XIAyY+1YgI1I0lkfjUx7YXad97kwIMKt/wWgaCckypsEkXtdl9IvLHKOtml9y3d47
	 g9eZqp9Yyc0FtT74at9zV35AunXD3zDZpCGCHYZ4ksL5MkSBAXPEuNya/lN7kgsjJk
	 y2T4a3SsCY5OQpGlQa4syMMBiinI4YqA4orKPA8j0AqBI+gN7GIMlBgbGwBt/NyYri
	 YbBHMpPFVkJvhrcQbmTwVL8/Oz1rVa1SIj/b/crWm0IJYUu7c9WzgdVacot1/J0FQn
	 n6XMrGc/zKhQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA3494116F;
	Fri, 18 Dec 2026 21:31:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 75B3530A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:31:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 44AD0826E5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:31:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ame8KMkfmgHd for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:31:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ADBEB826C0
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
 by smtp1.osuosl.org (Postfix) with ESMTPS id ADBEB826C0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:31:01 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0838.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 21:30:56 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 21:30:56 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 3/4] pinctrl: starfive: Add the JHB100 BMC peripheral domains
Date: Sat, 19 Dec 2026 05:30:33 +0800
Message-ID: <20261218213034.3992554-4-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 275c7796-7225-45ba-b5c2-08df5d4e3358
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|22082099003|261026121527099003|38350700014|10067099003|56012099006|261021123027099003|261022113327099003|261028144727099003|261026130827099003|261021133027099003|261021130227099003|261026140227099003|261022105027099003|261026135527099003|261021135927099003|261102123227099003|261022115727099003|261021121427099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: FGWZKCkULGS2HjSf9+V4dtTJ1o/zViwKAPoyMec9FTUiAOfFGCUyD7Q54+M+de6pX7TrHj2qeGUVw1wsSbzijKznzT24mlVobdUP40ok2GBY7xQx3a9YKkG4+ZgIQWRxRgR8W4HnxtYe7zp9VDHIPDOA2QJGvj11YtzynvCot4m7MdbCphNh2dMeok8GGZL5fWPQ8ANx/HHx5GZfFlXohJJl5YUkH4SPVpc+4oZcmqjulecUH+SU833tEzaqwq4KhAAgbfs7fVgrvbfTZgTG+PsZD88ZBpk+iuJ+JCxaI/UXvlM2B4i/tWRK7yFB9EMxZqSOLhQHoBhHuRVdGt9eZ/Z5OPQGNSreP234LXkk6eC91My7ewQ6Uj0D58Nq91OJhZvAI7zeGLJJmLgImnvPW4+jMrbxmhOAGh+aUsykasfEAzn+SxE7bqA5DKor2BGJlLpvX0vp6B/XH2Un+a9r+UL2CR/u7VkZ0u/x2bpk//ZgQKXsoe+4uvWwCCzI7KDQ1tWjHhXEP26x+sT+dpQ1s2Wj0eA5yCgV5T6lDU1NrCLRuSbH6gGLbROzeGC280uF
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(22082099003)(261026121527099003)(38350700014)(10067099003)(56012099006)(261021123027099003)(261022113327099003)(261028144727099003)(261026130827099003)(261021133027099003)(261021130227099003)(261026140227099003)(261022105027099003)(261026135527099003)(261021135927099003)(261102123227099003)(261022115727099003)(261021121427099003)(261022075727099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5tESB/I2oLedkxfdrFGdRAfwrNtnAe5vmSq0hkiQnyp6IxLPCTLcRO+JnFio?=
 =?us-ascii?Q?SmvZMxs1OE/JZ10borVqHQ3V7Qb/8dIaNt7nfroIYwFEgLhINT5mq/IfZeh3?=
 =?us-ascii?Q?FxgSsbWn7kw+T+wL72TDuII5yk6TteHftgVRMbTYC2yyF4YUp+E3PaTsjZvz?=
 =?us-ascii?Q?V+XpeWc/on/tmi9NfYef7WDbbQRG2FC9qHpLr6qTCjKQa6gzWqIM3M63RJSd?=
 =?us-ascii?Q?QEdaUzLppLAKgusTYr8G1NkwY409M7VdSG/Fg/oP2fSn7F9oDv8tRKcLaURJ?=
 =?us-ascii?Q?iJDrBGViAArMblpOzKL+JW7B/o+ted5nDIQKiUdBbPDak8maT6PVErQBrBRP?=
 =?us-ascii?Q?U+BIRAIKjotYNiWaZu8HZc8YA1/rP8HW0zJggBn3IOJXZPzL67i4sI7JGghn?=
 =?us-ascii?Q?hTUI+y26eI8gCjXONsyHcV+0jjg0JnbwNCoFCl4/FdvuSB8c1wSvIfpuNGNB?=
 =?us-ascii?Q?y9vbn2tOQSUAGDVedcNUoZy9OYle14fAJhrhMtEC2D2cOm3C4KDzBX0HHViN?=
 =?us-ascii?Q?8qGEJ9OWnZtg2A3v9/qrtF3UVjynnL7zyIADvChnz48By5Fe2j+E/2stPMXq?=
 =?us-ascii?Q?NfsISh15Jk1bKQjyBHw6nv6JcaYeSv0Ef9LFZTtCz7SX7YkcczXeXnGwpSmg?=
 =?us-ascii?Q?70nHR58x22sj1U/2OFrhAiNr2Pkjg4+kdPElkuvRfYvtDhRevdl9O30fdJ65?=
 =?us-ascii?Q?EZtJYM7cKLeVSiF1jD71i3/i9079YAE4DH4QQtuMgmif+tsKn8TXlHY3IOAe?=
 =?us-ascii?Q?yOHgB4GYi2QgzYrqL7tiprMnOED9oqpQT1LvQc4IjM0zStwcMSVmy4dCaGif?=
 =?us-ascii?Q?aU4VKsnME1R/jKZvKXBygITfY7tP257xj0NPLTZKWRWC0oiSZZnNE9S+7RGQ?=
 =?us-ascii?Q?CBQmwAdiQ3+e8GjPZ7BS0JKQeR/hg1mldrfh9aaGP9ZtAh043i2Uj9fTJlXP?=
 =?us-ascii?Q?EHqkxx4DS1iHs/ZQrLzOaOvrzHHBJCCgGtkGBIVAnRUqBm62gXT/0lU3s/L7?=
 =?us-ascii?Q?EGozG6IFR84EnjFtadj4ZRVnJgJntw/oXi/Fzi6sW1bZjxXh2fJHYWoiWqvX?=
 =?us-ascii?Q?Zj+WQpmWNjjhotEka5/2TatPeA0MUwCc+NIXy587J0+S7m+z2PtkhK8cHp+/?=
 =?us-ascii?Q?HTgz6YuWgnN+LhuAUTrqQMtga+Ylk7TIWW5SIRA+FMay6yDeEX1kqCuN2nEH?=
 =?us-ascii?Q?CqTZRDQZ7qyB+wZkXEWoL7GGjFhCQymKAILrNGcS6nv1Cpv9OHpm6djLO8OD?=
 =?us-ascii?Q?+UphbVfR6LwYiUAhNBrWzgRpPAXIpxRXjPSAEGoBqRUX0Jz7gdP84o6HfgKe?=
 =?us-ascii?Q?Y0GmqsIcuPsNKB4HqXl7f0pRTb/ZI6lhbdHIwgPIWBi4qOH98Xkeoa53aIRB?=
 =?us-ascii?Q?Mka4/KVWfGF3eDy8gBK2zZpJti+twtYxKjhAIHTpEVpRbXTuWWYMS+qBd8cK?=
 =?us-ascii?Q?ovQ1QMiueAzWueGX/u7B0r+CAhgG1GUDkvQwNgmnVnY75dgV+eu8b7PEKOFS?=
 =?us-ascii?Q?zTSsfXQoP4y9fwLmLACCXLBtWmpyfgV1AEkfzABWwOsTA3wDABxU7tf7DoAu?=
 =?us-ascii?Q?OZtaO7tQzC9jtokiBIR5sxxhjLkBHRGo2YSsXNKTWH7uJBVbJsPqeZJgS/MQ?=
 =?us-ascii?Q?InEtSUeLdQRqfli8/fmtt8ZZD/5kWHmHsy9HNNfgMJGV/vAeD+IJh8ZAmP+H?=
 =?us-ascii?Q?7FL2HkJik8MFa8eb5LJrZPP7Jgmjdfqg8jdQj8Fc6uDR7FNtAV+ulKLAloox?=
 =?us-ascii?Q?ENmsh36jYxcpI+F3totiP1o9cZPtxLY=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 275c7796-7225-45ba-b5c2-08df5d4e3358
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:30:56.2156 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jb3wQRo75pDwSf6jW6LMyyWRpXDLqQBc1EGKArZ3guhTFv16UnsyV9M4xlcikpOdXMSLUzMqpq8cDhFud1LbNNbo49YUVSsZCLb7VM1ss50=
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

Add the pin tables of the JHB100 BMC peripheral domains 0 to 3 and of
the peripheral-2 power-OK domain. Domains 0 and 1 are also built for
SPL; the others are only built for U-Boot proper.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/pinctrl/starfive/Makefile             |   5 +
 .../pinctrl-starfive-jhb100-bmcperiph0.c      | 177 ++++++++++++++++++
 .../pinctrl-starfive-jhb100-bmcperiph1.c      | 177 ++++++++++++++++++
 .../pinctrl-starfive-jhb100-bmcperiph2-pok.c  | 114 +++++++++++
 .../pinctrl-starfive-jhb100-bmcperiph2.c      | 137 ++++++++++++++
 .../pinctrl-starfive-jhb100-bmcperiph3.c      | 117 ++++++++++++
 6 files changed, 727 insertions(+)
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph0.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph1.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph2-pok.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph2.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph3.c

diff --git a/drivers/pinctrl/starfive/Makefile b/drivers/pinctrl/starfive/Makefile
index e143ba8c4e4..cf89384450b 100644
--- a/drivers/pinctrl/starfive/Makefile
+++ b/drivers/pinctrl/starfive/Makefile
@@ -4,9 +4,14 @@
 obj-$(CONFIG_$(PHASE_)PINCTRL_STARFIVE_JH7110)	+= pinctrl-jh7110.o
 obj-$(CONFIG_$(PHASE_)PINCTRL_STARFIVE_JH7110)	+= pinctrl-jh7110-sys.o pinctrl-jh7110-aon.o
 obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100.o
+obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-bmcperiph0.o
+obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-bmcperiph1.o
 obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-sys0.o
 obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-sys2.o
 ifndef CONFIG_SPL_BUILD
+obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-bmcperiph2.o
+obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-bmcperiph2-pok.o
+obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-bmcperiph3.o
 obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-sys0h.o
 obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-sys1.o
 endif
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph0.c b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph0.c
new file mode 100644
index 00000000000..4449cc5533a
--- /dev/null
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph0.c
@@ -0,0 +1,177 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Pinctrl / GPIO driver for StarFive JHB100 SoC bmcperiph0 controller
+ *
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <dm/device_compat.h>
+#include <dm/read.h>
+#include <linux/io.h>
+
+#include "pinctrl-starfive-jhb100.h"
+
+#define JHB100_BMCPERIPH0_NGPIO			60
+#define JHB100_BMCPERIPH0_PADCFG_BASE		0x14
+
+/* registers */
+#define JHB100_BMCPERIPH0_GPIO_O_SEL		0x104
+#define JHB100_BMCPERIPH0_GPIO_OEN_SEL		0x10c
+#define JHB100_BMCPERIPH0_GPIOIN		0x114
+#define JHB100_BMCPERIPH0_FUNC_SEL		0x11c
+
+#define JHB100_BMCPERIPH0_GPIOEN0		0x12c
+#define JHB100_BMCPERIPH0_GPIOEN1		0x130
+#define JHB100_BMCPERIPH0_GPIOIS0		0x134
+#define JHB100_BMCPERIPH0_GPIOIS1		0x138
+#define JHB100_BMCPERIPH0_GPIOIC0		0x13c
+#define JHB100_BMCPERIPH0_GPIOIC1		0x140
+#define JHB100_BMCPERIPH0_GPIOIE0		0x144
+#define JHB100_BMCPERIPH0_GPIOIE1		0x148
+#define JHB100_BMCPERIPH0_GPIOIHL0		0x14c
+#define JHB100_BMCPERIPH0_GPIOIHL1		0x150
+#define JHB100_BMCPERIPH0_GPIOIBE0		0x154
+#define JHB100_BMCPERIPH0_GPIOIBE1		0x158
+#define JHB100_BMCPERIPH0_GPIOIEV0		0x15c
+#define JHB100_BMCPERIPH0_GPIOIEV1		0x160
+
+#define JHB100_BMCPERIPH0_I3CPAD_PIN_START	0
+#define JHB100_BMCPERIPH0_I3CPAD_PIN_END	59
+
+#ifndef CONFIG_SPL_BUILD /* not probed in SPL */
+static const struct jhb100_gpio_func_sel
+	jhb100_bmcperiph0_func_sel[60] = {
+	[0]	= { 0x11c,	0,	1 },
+	[1]	= { 0x11c,	2,	1 },
+	[2]	= { 0x11c,	4,	1 },
+	[3]	= { 0x11c,	6,	1 },
+	[4]	= { 0x11c,	8,	1 },
+	[5]	= { 0x11c,	10,	1 },
+	[6]	= { 0x11c,	12,	1 },
+	[7]	= { 0x11c,	14,	1 },
+	[8]	= { 0x11c,	16,	2 },
+	[9]	= { 0x11c,	18,	2 },
+	[10]	= { 0x11c,	20,	2 },
+	[11]	= { 0x11c,	22,	2 },
+	[12]	= { 0x11c,	24,	2 },
+	[13]	= { 0x11c,	26,	2 },
+	[14]	= { 0x11c,	28,	2 },
+	[15]	= { 0x11c,	30,	2 },
+	[16]	= { 0x120,	0,	2 },
+	[17]	= { 0x120,	2,	2 },
+	[18]	= { 0x120,	4,	2 },
+	[19]	= { 0x120,	6,	2 },
+	[20]	= { 0x120,	8,	2 },
+	[21]	= { 0x120,	10,	2 },
+	[22]	= { 0x120,	12,	2 },
+	[23]	= { 0x120,	14,	2 },
+	[24]	= { 0x120,	16,	2 },
+	[25]	= { 0x120,	18,	2 },
+	[26]	= { 0x120,	20,	2 },
+	[27]	= { 0x120,	22,	2 },
+	[28]	= { 0x120,	24,	1 },
+	[29]	= { 0x120,	26,	1 },
+	[30]	= { 0x120,	28,	2 },
+	[31]	= { 0x120,	30,	2 },
+	[32]	= { 0x124,	0,	2 },
+	[33]	= { 0x124,	2,	2 },
+	[34]	= { 0x124,	4,	2 },
+	[35]	= { 0x124,	6,	2 },
+	[36]	= { 0x124,	8,	1 },
+	[37]	= { 0x124,	10,	1 },
+	[38]	= { 0x124,	12,	1 },
+	[39]	= { 0x124,	14,	1 },
+	[40]	= { 0x124,	16,	1 },
+	[41]	= { 0x124,	18,	1 },
+	[42]	= { 0x124,	20,	1 },
+	[43]	= { 0x124,	22,	1 },
+	[44]	= { 0x124,	24,	1 },
+	[45]	= { 0x124,	26,	1 },
+	[46]	= { 0x124,	28,	1 },
+	[47]	= { 0x124,	30,	1 },
+	[48]	= { 0x128,	0,	1 },
+	[49]	= { 0x128,	2,	1 },
+	[50]	= { 0x128,	4,	1 },
+	[51]	= { 0x128,	6,	1 },
+	[52]	= { 0x128,	8,	1 },
+	[53]	= { 0x128,	10,	1 },
+	[54]	= { 0x128,	12,	1 },
+	[55]	= { 0x128,	14,	1 },
+	[56]	= { 0x128,	16,	1 },
+	[57]	= { 0x128,	18,	1 },
+	[58]	= { 0x128,	20,	1 },
+	[59]	= { 0x128,	22,	1 },
+};
+
+static void jhb100_bmcperiph0_init_hw(struct udevice *dev)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+
+	/* mask all GPIO interrupts */
+	writel(0U, priv->base + JHB100_BMCPERIPH0_GPIOEN0);
+	writel(0U, priv->base + JHB100_BMCPERIPH0_GPIOEN1);
+	/* clear all interrupts */
+	writel(0U, priv->base + JHB100_BMCPERIPH0_GPIOIC0);
+	writel(0U, priv->base + JHB100_BMCPERIPH0_GPIOIC1);
+}
+
+static int jhb100_bmcperiph0_get_padcfg_base(struct udevice *dev, u32 pin)
+{
+	if (pin < JHB100_BMCPERIPH0_NGPIO)
+		return JHB100_BMCPERIPH0_PADCFG_BASE;
+	puts("Not a valid BMCPERIPH0 pin number!\n");
+	return -1;
+}
+
+static bool jhb100_bmcperiph0_is_i3cpad(u32 pin)
+{
+	return (pin >= JHB100_BMCPERIPH0_I3CPAD_PIN_START &&
+		pin <= JHB100_BMCPERIPH0_I3CPAD_PIN_END);
+}
+
+static const struct jhb100_pinctrl_soc_info jhb100_bmcperiph0_pinctrl_info = {
+	.npins				= ARRAY_SIZE(jhb100_bmcperiph0_func_sel),
+	.ngpios				= JHB100_BMCPERIPH0_NGPIO,
+	.name				= "BMCPERIPH0_GPIO",
+	.gpio_o_sel_reg_base		= JHB100_BMCPERIPH0_GPIO_O_SEL,
+	.gpio_o_sel_mask		= GENMASK(0, 0),
+	.gpio_oen_sel_reg_base		= JHB100_BMCPERIPH0_GPIO_OEN_SEL,
+	.gpio_oen_sel_mask		= GENMASK(0, 0),
+	.gpio_func_sel_reg_base		= JHB100_BMCPERIPH0_FUNC_SEL,
+	.gpio_func_sel_mask		= GENMASK(1, 0),
+	.gpioin_reg_base		= JHB100_BMCPERIPH0_GPIOIN,
+	.func_sel			= jhb100_bmcperiph0_func_sel,
+	.gpio_init_hw			= jhb100_bmcperiph0_init_hw,
+	.get_padcfg_base		= jhb100_bmcperiph0_get_padcfg_base,
+	.debouce_width_mask		= GENMASK(31, 15),
+	.is_i3cpad			= jhb100_bmcperiph0_is_i3cpad,
+};
+
+static int jhb100_bmcperiph0_pinctrl_probe(struct udevice *dev)
+{
+	struct jhb100_pinctrl_soc_info *info =
+		(struct jhb100_pinctrl_soc_info *)dev_get_driver_data(dev);
+
+	return starfive_pinctrl_probe(dev, info);
+}
+
+static const struct udevice_id jhb100_bmcperiph0_pinctrl_ids[] = {
+	{
+		.compatible = "starfive,jhb100-per0-pinctrl",
+		.data = (ulong)&jhb100_bmcperiph0_pinctrl_info,
+	},
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(jhb100_bmcperiph0_pinctrl) = {
+	.name		= "starfive-jhb100-sys-pinctrl-bmcperiph0",
+	.id		= UCLASS_PINCTRL,
+	.of_match	= jhb100_bmcperiph0_pinctrl_ids,
+	.priv_auto	= sizeof(struct starfive_pinctrl_priv),
+	.ops		= &starfive_pinctrl_ops,
+	.probe		= jhb100_bmcperiph0_pinctrl_probe,
+	.bind		= starfive_pinctrl_bind,
+};
+#endif /* CONFIG_SPL_BUILD */
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph1.c b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph1.c
new file mode 100644
index 00000000000..596c61b4dc1
--- /dev/null
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph1.c
@@ -0,0 +1,177 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Pinctrl / GPIO driver for StarFive JHB100 SoC bmcperiph1 controller
+ *
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <dm/device_compat.h>
+#include <dm/read.h>
+#include <linux/io.h>
+
+#include "pinctrl-starfive-jhb100.h"
+
+#define JHB100_BMCPERIPH1_NGPIO			36
+#define JHB100_BMCPERIPH1_PADCFG_BASE		0x14
+
+/* registers */
+#define JHB100_BMCPERIPH1_GPIO_O_SEL		0x0a4
+#define JHB100_BMCPERIPH1_GPIO_OEN_SEL		0x0ac
+#define JHB100_BMCPERIPH1_GPIOIN		0x0b4
+#define JHB100_BMCPERIPH1_FUNC_SEL		0x0bc
+
+#define JHB100_BMCPERIPH1_GPIOEN0		0x0c8
+#define JHB100_BMCPERIPH1_GPIOEN1		0x0cc
+#define JHB100_BMCPERIPH1_GPIOIS0		0x0d0
+#define JHB100_BMCPERIPH1_GPIOIS1		0x0d4
+#define JHB100_BMCPERIPH1_GPIOIC0		0x0d8
+#define JHB100_BMCPERIPH1_GPIOIC1		0x0dc
+#define JHB100_BMCPERIPH1_GPIOIE0		0x0e0
+#define JHB100_BMCPERIPH1_GPIOIE1		0x0e4
+#define JHB100_BMCPERIPH1_GPIOIHL0		0x0e8
+#define JHB100_BMCPERIPH1_GPIOIHL1		0x0ec
+#define JHB100_BMCPERIPH1_GPIOIBE0		0x0f0
+#define JHB100_BMCPERIPH1_GPIOIBE1		0x0f4
+#define JHB100_BMCPERIPH1_GPIOIEV0		0x0f8
+#define JHB100_BMCPERIPH1_GPIOIEV1		0x0fc
+
+#define JHB100_BMCPERIPH1_I3CPAD_PIN_START	32
+#define JHB100_BMCPERIPH1_I3CPAD_PIN_END	35
+
+#ifdef CONFIG_SPL_BUILD
+static const struct jhb100_gpio_func_sel
+	jhb100_bmcperiph1_func_sel[20] = {
+	[0]	= { 0x0bc,	0,	2 },
+	[1]	= { 0x0bc,	2,	2 },
+	[2]	= { 0x0bc,	4,	1 },
+	[3]	= { 0x0bc,	6,	1 },
+	[4]	= { 0x0bc,	8,	1 },
+	[5]	= { 0x0bc,	10,	1 },
+	[6]	= { 0x0bc,	12,	1 },
+	[7]	= { 0x0bc,	14,	1 },
+	[8]	= { 0x0bc,	16,	1 },
+	[9]	= { 0x0bc,	18,	1 },
+	[10]	= { 0x0bc,	20,	1 },
+	[11]	= { 0x0bc,	22,	1 },
+	[12]	= { 0x0bc,	24,	1 },
+	[13]	= { 0x0bc,	26,	1 },
+	[14]	= { 0x0bc,	28,	1 },
+	[15]	= { 0x0bc,	30,	1 },
+	[16]	= { 0x0c0,	0,	1 },
+	[17]	= { 0x0c0,	2,	1 },
+	[18]	= { 0x0c0,	4,	1 },
+	[19]	= { 0x0c0,	6,	1 },
+};
+#else
+static const struct jhb100_gpio_func_sel
+	jhb100_bmcperiph1_func_sel[36] = {
+	[0]	= { 0x0bc,	0,	2 },
+	[1]	= { 0x0bc,	2,	2 },
+	[2]	= { 0x0bc,	4,	1 },
+	[3]	= { 0x0bc,	6,	1 },
+	[4]	= { 0x0bc,	8,	1 },
+	[5]	= { 0x0bc,	10,	1 },
+	[6]	= { 0x0bc,	12,	1 },
+	[7]	= { 0x0bc,	14,	1 },
+	[8]	= { 0x0bc,	16,	1 },
+	[9]	= { 0x0bc,	18,	1 },
+	[10]	= { 0x0bc,	20,	1 },
+	[11]	= { 0x0bc,	22,	1 },
+	[12]	= { 0x0bc,	24,	1 },
+	[13]	= { 0x0bc,	26,	1 },
+	[14]	= { 0x0bc,	28,	1 },
+	[15]	= { 0x0bc,	30,	1 },
+	[16]	= { 0x0c0,	0,	1 },
+	[17]	= { 0x0c0,	2,	1 },
+	[18]	= { 0x0c0,	4,	1 },
+	[19]	= { 0x0c0,	6,	1 },
+	[20]	= { 0x0c0,	8,	1 },
+	[21]	= { 0x0c0,	10,	1 },
+	[22]	= { 0x0c0,	12,	1 },
+	[23]	= { 0x0c0,	14,	1 },
+	[24]	= { 0x0c0,	16,	1 },
+	[25]	= { 0x0c0,	18,	1 },
+	[26]	= { 0x0c0,	20,	1 },
+	[27]	= { 0x0c0,	22,	1 },
+	[28]	= { 0x0c0,	24,	1 },
+	[29]	= { 0x0c0,	26,	1 },
+	[30]	= { 0x0c0,	28,	1 },
+	[31]	= { 0x0c0,	30,	1 },
+	[32]	= { 0x0c4,	0,	2 },
+	[33]	= { 0x0c4,	2,	2 },
+	[34]	= { 0x0c4,	4,	2 },
+	[35]	= { 0x0c4,	6,	2 },
+};
+#endif /* CONFIG_SPL_BUILD */
+
+static void jhb100_bmcperiph1_init_hw(struct udevice *dev)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+
+	/* mask all GPIO interrupts */
+	writel(0U, priv->base + JHB100_BMCPERIPH1_GPIOEN0);
+	writel(0U, priv->base + JHB100_BMCPERIPH1_GPIOEN1);
+	/* clear all interrupts */
+	writel(0U, priv->base + JHB100_BMCPERIPH1_GPIOIC0);
+	writel(0U, priv->base + JHB100_BMCPERIPH1_GPIOIC1);
+}
+
+static int jhb100_bmcperiph1_get_padcfg_base(struct udevice *dev, u32 pin)
+{
+	if (pin < JHB100_BMCPERIPH1_NGPIO)
+		return JHB100_BMCPERIPH1_PADCFG_BASE;
+	puts("Not a valid BMCPERIPH1 pin number!\n");
+	return -1;
+}
+
+static bool jhb100_bmcperiph1_is_i3cpad(u32 pin)
+{
+	return (pin >= JHB100_BMCPERIPH1_I3CPAD_PIN_START &&
+		pin <= JHB100_BMCPERIPH1_I3CPAD_PIN_END);
+}
+
+static const struct jhb100_pinctrl_soc_info jhb100_bmcperiph1_pinctrl_info = {
+	.npins				= ARRAY_SIZE(jhb100_bmcperiph1_func_sel),
+	.ngpios				= JHB100_BMCPERIPH1_NGPIO,
+	.name				= "BMCPERIPH1_GPIO",
+	.gpio_o_sel_reg_base		= JHB100_BMCPERIPH1_GPIO_O_SEL,
+	.gpio_o_sel_mask		= GENMASK(0, 0),
+	.gpio_oen_sel_reg_base		= JHB100_BMCPERIPH1_GPIO_OEN_SEL,
+	.gpio_oen_sel_mask		= GENMASK(0, 0),
+	.gpio_func_sel_reg_base		= JHB100_BMCPERIPH1_FUNC_SEL,
+	.gpio_func_sel_mask		= GENMASK(1, 0),
+	.gpioin_reg_base		= JHB100_BMCPERIPH1_GPIOIN,
+	.func_sel			= jhb100_bmcperiph1_func_sel,
+	.gpio_init_hw			= jhb100_bmcperiph1_init_hw,
+	.get_padcfg_base		= jhb100_bmcperiph1_get_padcfg_base,
+	.debouce_width_mask		= GENMASK(31, 15),
+	.is_i3cpad			= jhb100_bmcperiph1_is_i3cpad,
+};
+
+static int jhb100_bmcperiph1_pinctrl_probe(struct udevice *dev)
+{
+	struct jhb100_pinctrl_soc_info *info =
+		(struct jhb100_pinctrl_soc_info *)dev_get_driver_data(dev);
+
+	return starfive_pinctrl_probe(dev, info);
+}
+
+static const struct udevice_id jhb100_bmcperiph1_pinctrl_ids[] = {
+	{
+		.compatible = "starfive,jhb100-per1-pinctrl",
+		.data = (ulong)&jhb100_bmcperiph1_pinctrl_info,
+	},
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(jhb100_bmcperiph1_pinctrl) = {
+	.name		= "starfive-jhb100-sys-pinctrl-bmcperiph1",
+	.id		= UCLASS_PINCTRL,
+	.of_match	= jhb100_bmcperiph1_pinctrl_ids,
+	.priv_auto	= sizeof(struct starfive_pinctrl_priv),
+	.ops		= &starfive_pinctrl_ops,
+	.probe		= jhb100_bmcperiph1_pinctrl_probe,
+	.bind		= starfive_pinctrl_bind,
+};
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph2-pok.c b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph2-pok.c
new file mode 100644
index 00000000000..ac8535418cb
--- /dev/null
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph2-pok.c
@@ -0,0 +1,114 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Pinctrl / GPIO driver for StarFive JHB100 SoC bmcperiph2_pok (powerok) controller
+ *
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <dm/device_compat.h>
+#include <dm/read.h>
+#include <linux/io.h>
+
+#include "pinctrl-starfive-jhb100.h"
+
+#define JHB100_BMCPERIPH2_POK_NGPIO		18
+#define JHB100_BMCPERIPH2_POK_PADCFG_BASE	0x04
+
+/* registers */
+#define JHB100_BMCPERIPH2_POK_GPIO_O_SEL	0x04c
+#define JHB100_BMCPERIPH2_POK_GPIO_OEN_SEL	0x050
+#define JHB100_BMCPERIPH2_POK_GPIOIN		0x054
+#define JHB100_BMCPERIPH2_POK_FUNC_SEL		0x058
+
+#define JHB100_BMCPERIPH2_POK_GPIOEN0		0x060
+#define JHB100_BMCPERIPH2_POK_GPIOIS0		0x064
+#define JHB100_BMCPERIPH2_POK_GPIOIC0		0x068
+#define JHB100_BMCPERIPH2_POK_GPIOIE0		0x06c
+#define JHB100_BMCPERIPH2_POK_GPIOIHL0		0x070
+#define JHB100_BMCPERIPH2_POK_GPIOIBE0		0x074
+#define JHB100_BMCPERIPH2_POK_GPIOIEV0		0x078
+
+static const struct jhb100_gpio_func_sel
+	jhb100_bmcperiph2_pok_func_sel[18] = {
+	[0]	= { 0x058,	0,	1 },
+	[1]	= { 0x058,	2,	1 },
+	[2]	= { 0x058,	4,	2 },
+	[3]	= { 0x058,	6,	1 },
+	[4]	= { 0x058,	8,	1 },
+	[5]	= { 0x058,	10,	2 },
+	[6]	= { 0x058,	12,	1 },
+	[7]	= { 0x058,	14,	1 },
+	[8]	= { 0x058,	16,	1 },
+	[9]	= { 0x058,	18,	1 },
+	[10]	= { 0x058,	20,	3,	1 },
+	[11]	= { 0x058,	22,	3,	1 },
+	[12]	= { 0x058,	24,	3,	1 },
+	[13]	= { 0x058,	26,	3,	1 },
+	[14]	= { 0x058,	28,	3,	1 },
+	[15]	= { 0x058,	30,	3,	1 },
+	[16]	= { 0x05c,	0,	3,	1 },
+	[17]	= { 0x05c,	2,	3,	1 },
+};
+
+static void jhb100_bmcperiph2_pok_init_hw(struct udevice *dev)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+
+	/* mask all GPIO interrupts */
+	writel(0U, priv->base + JHB100_BMCPERIPH2_POK_GPIOEN0);
+	/* clear all interrupts */
+	writel(0U, priv->base + JHB100_BMCPERIPH2_POK_GPIOIC0);
+}
+
+static int jhb100_bmcperiph2_pok_get_padcfg_base(struct udevice *dev, u32 pin)
+{
+	if (pin < JHB100_BMCPERIPH2_POK_NGPIO)
+		return JHB100_BMCPERIPH2_POK_PADCFG_BASE;
+	puts("Not a valid BMCPERIPH2_POK pin number!\n");
+	return -1;
+}
+
+static const struct jhb100_pinctrl_soc_info jhb100_bmcperiph2_pok_pinctrl_info = {
+	.npins				= ARRAY_SIZE(jhb100_bmcperiph2_pok_func_sel),
+	.ngpios				= JHB100_BMCPERIPH2_POK_NGPIO,
+	.name				= "BMCPERIPH2_POK_GPIO",
+	.gpio_o_sel_reg_base		= JHB100_BMCPERIPH2_POK_GPIO_O_SEL,
+	.gpio_o_sel_mask		= GENMASK(0, 0),
+	.gpio_oen_sel_reg_base		= JHB100_BMCPERIPH2_POK_GPIO_OEN_SEL,
+	.gpio_oen_sel_mask		= GENMASK(0, 0),
+	.gpio_func_sel_reg_base		= JHB100_BMCPERIPH2_POK_FUNC_SEL,
+	.gpio_func_sel_mask		= GENMASK(1, 0),
+	.gpioin_reg_base		= JHB100_BMCPERIPH2_POK_GPIOIN,
+	.func_sel			= jhb100_bmcperiph2_pok_func_sel,
+	.gpio_init_hw			= jhb100_bmcperiph2_pok_init_hw,
+	.get_padcfg_base		= jhb100_bmcperiph2_pok_get_padcfg_base,
+	.debouce_width_mask		= GENMASK(31, 15),
+};
+
+static int jhb100_bmcperiph2_pok_pinctrl_probe(struct udevice *dev)
+{
+	struct jhb100_pinctrl_soc_info *info =
+		(struct jhb100_pinctrl_soc_info *)dev_get_driver_data(dev);
+
+	return starfive_pinctrl_probe(dev, info);
+}
+
+static const struct udevice_id jhb100_bmcperiph2_pok_pinctrl_ids[] = {
+	{
+		.compatible = "starfive,jhb100-per2pok-pinctrl",
+		.data = (ulong)&jhb100_bmcperiph2_pok_pinctrl_info,
+	},
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(jhb100_bmcperiph2_pok_pinctrl) = {
+	.name		= "starfive-jhb100-sys-pinctrl-bmcperiph2-pok",
+	.id		= UCLASS_PINCTRL,
+	.of_match	= jhb100_bmcperiph2_pok_pinctrl_ids,
+	.priv_auto	= sizeof(struct starfive_pinctrl_priv),
+	.ops		= &starfive_pinctrl_ops,
+	.probe		= jhb100_bmcperiph2_pok_pinctrl_probe,
+	.bind		= starfive_pinctrl_bind,
+};
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph2.c b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph2.c
new file mode 100644
index 00000000000..cf826ab0156
--- /dev/null
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph2.c
@@ -0,0 +1,137 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Pinctrl / GPIO driver for StarFive JHB100 SoC bmcperiph2 controller
+ *
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <dm/device_compat.h>
+#include <dm/read.h>
+#include <linux/io.h>
+
+#include "pinctrl-starfive-jhb100.h"
+
+#define JHB100_BMCPERIPH2_NGPIO			31
+#define JHB100_BMCPERIPH2_PADCFG_BASE		0x04
+
+#define JHB100_BMCPERIPH2_VSELCFG_PIN_START	19
+#define JHB100_BMCPERIPH2_VSELCFG_PIN_END	30
+
+/* registers */
+#define JHB100_BMCPERIPH2_GPIO_O_SEL		0x080
+#define JHB100_BMCPERIPH2_GPIO_OEN_SEL		0x084
+#define JHB100_BMCPERIPH2_GPIOIN		0x088
+#define JHB100_BMCPERIPH2_FUNC_SEL		0x08c
+
+#define JHB100_BMCPERIPH2_GPIOEN0		0x094
+#define JHB100_BMCPERIPH2_GPIOIS0		0x098
+#define JHB100_BMCPERIPH2_GPIOIC0		0x09c
+#define JHB100_BMCPERIPH2_GPIOIE0		0x0a0
+#define JHB100_BMCPERIPH2_GPIOIHL0		0x0a4
+#define JHB100_BMCPERIPH2_GPIOIBE0		0x0a8
+#define JHB100_BMCPERIPH2_GPIOIEV0		0x0ac
+
+static const struct jhb100_gpio_func_sel
+	jhb100_bmcperiph2_func_sel[31] = {
+	[0]	= { 0x08c,	0,	3 },
+	[1]	= { 0x08c,	2,	3 },
+	[2]	= { 0x08c,	4,	3 },
+	[3]	= { 0x08c,	6,	3 },
+	[4]	= { 0x08c,	8,	3 },
+	[5]	= { 0x08c,	10,	3 },
+	[6]	= { 0x08c,	12,	3 },
+	[7]	= { 0x08c,	14,	3 },
+	[8]	= { 0x08c,	16,	3 },
+	[9]	= { 0x08c,	18,	3 },
+	[10]	= { 0x08c,	20,	3 },
+	[11]	= { 0x08c,	22,	3 },
+	[12]	= { 0x08c,	24,	3 },
+	[13]	= { 0x08c,	26,	3 },
+	[14]	= { 0x08c,	28,	3 },
+	[15]	= { 0x08c,	30,	3 },
+	[16]	= { 0x090,	0,	1 },
+	[17]	= { 0x090,	2,	1 },
+	[18]	= { 0x090,	4,	1 },
+	[19]	= { 0x090,	6,	2 },
+	[20]	= { 0x090,	8,	2 },
+	[21]	= { 0x090,	10,	2 },
+	[22]	= { 0x090,	12,	2 },
+	[23]	= { 0x090,	14,	1 },
+	[24]	= { 0x090,	16,	1 },
+	[25]	= { 0x090,	18,	2 },
+	[26]	= { 0x090,	20,	2 },
+	[27]	= { 0x090,	22,	2 },
+	[28]	= { 0x090,	24,	2 },
+	[29]	= { 0x090,	26,	1 },
+	[30]	= { 0x090,	28,	1 },
+};
+
+static void jhb100_bmcperiph2_init_hw(struct udevice *dev)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+
+	/* mask all GPIO interrupts */
+	writel(0U, priv->base + JHB100_BMCPERIPH2_GPIOEN0);
+	/* clear all interrupts */
+	writel(0U, priv->base + JHB100_BMCPERIPH2_GPIOIC0);
+}
+
+static bool jhb100_bmcperiph2_is_vselcfg(u32 pin)
+{
+	return (pin >= JHB100_BMCPERIPH2_VSELCFG_PIN_START &&
+		pin <= JHB100_BMCPERIPH2_VSELCFG_PIN_END);
+}
+
+static int jhb100_bmcperiph2_get_padcfg_base(struct udevice *dev, u32 pin)
+{
+	if (pin < JHB100_BMCPERIPH2_NGPIO)
+		return JHB100_BMCPERIPH2_PADCFG_BASE;
+	puts("Not a valid BMCPERIPH2 pin number!\n");
+	return -1;
+}
+
+static const struct jhb100_pinctrl_soc_info jhb100_bmcperiph2_pinctrl_info = {
+	.npins				= ARRAY_SIZE(jhb100_bmcperiph2_func_sel),
+	.ngpios				= JHB100_BMCPERIPH2_NGPIO,
+	.name				= "BMCPERIPH2_GPIO",
+	.gpio_o_sel_reg_base		= JHB100_BMCPERIPH2_GPIO_O_SEL,
+	.gpio_o_sel_mask		= GENMASK(0, 0),
+	.gpio_oen_sel_reg_base		= JHB100_BMCPERIPH2_GPIO_OEN_SEL,
+	.gpio_oen_sel_mask		= GENMASK(0, 0),
+	.gpio_func_sel_reg_base		= JHB100_BMCPERIPH2_FUNC_SEL,
+	.gpio_func_sel_mask		= GENMASK(1, 0),
+	.gpioin_reg_base		= JHB100_BMCPERIPH2_GPIOIN,
+	.func_sel			= jhb100_bmcperiph2_func_sel,
+	.gpio_init_hw			= jhb100_bmcperiph2_init_hw,
+	.get_padcfg_base		= jhb100_bmcperiph2_get_padcfg_base,
+	.is_vselcfg			= jhb100_bmcperiph2_is_vselcfg,
+	.debouce_width_mask		= GENMASK(31, 15),
+};
+
+static int jhb100_bmcperiph2_pinctrl_probe(struct udevice *dev)
+{
+	struct jhb100_pinctrl_soc_info *info =
+		(struct jhb100_pinctrl_soc_info *)dev_get_driver_data(dev);
+
+	return starfive_pinctrl_probe(dev, info);
+}
+
+static const struct udevice_id jhb100_bmcperiph2_pinctrl_ids[] = {
+	{
+		.compatible = "starfive,jhb100-per2-pinctrl",
+		.data = (ulong)&jhb100_bmcperiph2_pinctrl_info,
+	},
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(jhb100_bmcperiph2_pinctrl) = {
+	.name		= "starfive-jhb100-sys-pinctrl-bmcperiph2",
+	.id		= UCLASS_PINCTRL,
+	.of_match	= jhb100_bmcperiph2_pinctrl_ids,
+	.priv_auto	= sizeof(struct starfive_pinctrl_priv),
+	.ops		= &starfive_pinctrl_ops,
+	.probe		= jhb100_bmcperiph2_pinctrl_probe,
+	.bind		= starfive_pinctrl_bind,
+};
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph3.c b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph3.c
new file mode 100644
index 00000000000..f4d773d757f
--- /dev/null
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph3.c
@@ -0,0 +1,117 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Pinctrl / GPIO driver for StarFive JHB100 SoC bmcperiph3 controller
+ *
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <dm/device_compat.h>
+#include <dm/read.h>
+#include <linux/io.h>
+
+#include "pinctrl-starfive-jhb100.h"
+
+#define JHB100_BMCPERIPH3_NGPIO			11
+#define JHB100_BMCPERIPH3_PADCFG_BASE		0x04
+
+#define JHB100_BMCPERIPH3_VSELCFG_PIN_START	2
+#define JHB100_BMCPERIPH3_VSELCFG_PIN_END	10
+
+/* registers */
+#define JHB100_BMCPERIPH3_GPIO_O_SEL	0x030
+#define JHB100_BMCPERIPH3_GPIO_OEN_SEL	0x034
+#define JHB100_BMCPERIPH3_GPIOIN	0x038
+#define JHB100_BMCPERIPH3_FUNC_SEL	0x03c
+
+#define JHB100_BMCPERIPH3_GPIOEN0	0x040
+#define JHB100_BMCPERIPH3_GPIOIS0	0x044
+#define JHB100_BMCPERIPH3_GPIOIC0	0x048
+#define JHB100_BMCPERIPH3_GPIOIE0	0x04c
+#define JHB100_BMCPERIPH3_GPIOIHL0	0x050
+#define JHB100_BMCPERIPH3_GPIOIBE0	0x054
+#define JHB100_BMCPERIPH3_GPIOIEV0	0x058
+
+static const struct jhb100_gpio_func_sel
+	jhb100_bmcperiph3_func_sel[13] = {
+	[0]	= { 0x03c,	0,	1 },
+	[1]	= { 0x03c,	2,	1 },
+	[2]	= { 0x03c,	4,	1 },
+	[3]	= { 0x03c,	6,	1 },
+	[4]	= { 0x03c,	8,	1 },
+	[5]	= { 0x03c,	10,	1 },
+	[6]	= { 0x03c,	12,	1 },
+	[7]	= { 0x03c,	14,	1 },
+	[8]	= { 0x03c,	16,	1 },
+	[9]	= { 0x03c,	18,	1 },
+	[10]	= { 0x03c,	20,	1 },
+};
+
+static void jhb100_bmcperiph3_init_hw(struct udevice *dev)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+
+	/* mask all GPIO interrupts */
+	writel(0U, priv->base + JHB100_BMCPERIPH3_GPIOEN0);
+	/* clear all interrupts */
+	writel(0U, priv->base + JHB100_BMCPERIPH3_GPIOIC0);
+}
+
+static bool jhb100_bmcperiph3_is_vselcfg(u32 pin)
+{
+	return (pin >= JHB100_BMCPERIPH3_VSELCFG_PIN_START &&
+		pin <= JHB100_BMCPERIPH3_VSELCFG_PIN_END);
+}
+
+static int jhb100_bmcperiph3_get_padcfg_base(struct udevice *dev, u32 pin)
+{
+	if (pin < JHB100_BMCPERIPH3_NGPIO)
+		return JHB100_BMCPERIPH3_PADCFG_BASE;
+	puts("Not a valid BMCPERIPH3 pin number!\n");
+	return -1;
+}
+
+static const struct jhb100_pinctrl_soc_info jhb100_bmcperiph3_pinctrl_info = {
+	.npins				= ARRAY_SIZE(jhb100_bmcperiph3_func_sel),
+	.ngpios				= JHB100_BMCPERIPH3_NGPIO,
+	.name				= "BMCPERIPH3_GPIO",
+	.gpio_o_sel_reg_base		= JHB100_BMCPERIPH3_GPIO_O_SEL,
+	.gpio_o_sel_mask		= GENMASK(0, 0),
+	.gpio_oen_sel_reg_base		= JHB100_BMCPERIPH3_GPIO_OEN_SEL,
+	.gpio_oen_sel_mask		= GENMASK(0, 0),
+	.gpio_func_sel_reg_base		= JHB100_BMCPERIPH3_FUNC_SEL,
+	.gpio_func_sel_mask		= GENMASK(1, 0),
+	.gpioin_reg_base		= JHB100_BMCPERIPH3_GPIOIN,
+	.func_sel			= jhb100_bmcperiph3_func_sel,
+	.gpio_init_hw			= jhb100_bmcperiph3_init_hw,
+	.get_padcfg_base		= jhb100_bmcperiph3_get_padcfg_base,
+	.is_vselcfg			= jhb100_bmcperiph3_is_vselcfg,
+	.debouce_width_mask		= GENMASK(31, 15),
+};
+
+static int jhb100_bmcperiph3_pinctrl_probe(struct udevice *dev)
+{
+	struct jhb100_pinctrl_soc_info *info =
+		(struct jhb100_pinctrl_soc_info *)dev_get_driver_data(dev);
+
+	return starfive_pinctrl_probe(dev, info);
+}
+
+static const struct udevice_id jhb100_bmcperiph3_pinctrl_ids[] = {
+	{
+		.compatible = "starfive,jhb100-per3-pinctrl",
+		.data = (ulong)&jhb100_bmcperiph3_pinctrl_info,
+	},
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(jhb100_bmcperiph3_pinctrl) = {
+	.name		= "starfive-jhb100-sys-pinctrl-bmcperiph3",
+	.id		= UCLASS_PINCTRL,
+	.of_match	= jhb100_bmcperiph3_pinctrl_ids,
+	.priv_auto	= sizeof(struct starfive_pinctrl_priv),
+	.ops		= &starfive_pinctrl_ops,
+	.probe		= jhb100_bmcperiph3_pinctrl_probe,
+	.bind		= starfive_pinctrl_bind,
+};
-- 
2.43.0

