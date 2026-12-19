Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F424606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 19:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JBCDa93l
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 150706066C;
	Sat, 19 Dec 2026 19:12:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1qz3h5x6hVdJ; Sat, 19 Dec 2026 19:12:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2F80E60642
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797707572;
	b=qtIG5PK2HspD5rRiDXUl7W3M46ks+rGokOmlPjG+Kq7mBsKfG+VcCkG4LyMIOrtB7pBp
	 wsfNg75SCC6CE+ooyYOaadYHybTMmhhbutWpfJCScqqnw2Vu1p7QiD+Uan8OlrDyL9RS7
	 Bm5GmHpZK/Dk02xQc+NS3FBVYVv69tb8ZE5k1pJEf44y8ZL3TaSVBwvkGDesCpIVyRvME
	 4eECkk+jZkjof3v+Dgjqi69OhrdaSPuiWpresLKXEXwRa9EyaJdUV878qCTRe6iPMhQz5
	 FPYbEMEDvKxNs+rpsrRRJNB+/0vFMS4YlAXtW5q0DtaDiy3ycms5znobqc7Mw9UKKww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797707572;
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
	bh=t8ZX8OB8ffypE3GONFjSf1PQpcGH7l0dZlpOTCNzRsc=;
	b=fYsrcombZ39Nx+zE7yaC7VuUVETaBX4Le+mrLSgQWJGAwFNqBnzf1cbvZ1N3BRPfybp/
	 kuHuDGRXBp0vZvQbD3DnTyqOKQ8CcSEsQf3ZJTX8LKckiGT/w4UfPSNCXLP+ZpridswDC
	 F61583JkODFK2Vi05ma9TKnquL1qi3lsuddaCQ26bEJOaAdaggNCmDjo6APii8MhJSQnV
	 wcSV7VE3+BhXjwT7FFZLneaaERie6jEFfKXoQn3uQYsXXcnp+aaJtiWGIVO6EEZCjs/7P
	 1LAss2T0O0Su+VDQ5Efx+LWjkKCxj2Ri5b1CAYfFvP3ljTtDAKZaiElrHWCjjcQF+LA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797707572;
	bh=t8ZX8OB8ffypE3GONFjSf1PQpcGH7l0dZlpOTCNzRsc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JBCDa93lCTMWwxmgXYS9fFXyOof2qMBtjR8RyWUirEExVM+cSZLlO4sksyDM+3Qxu
	 hY799qfm4B9OKc3R+P8MjWLGJ/58lKt3tMoLOghLtGagVhswOsxR2Stp7/WOb/xWUr
	 hPY0+SVoj58OlHUI1PxoAm/a4JV2UBvRdBaN4qVZjxvd+eN0lKvQ8oqY0UO+EOq3JU
	 oLuNUtLUSbT5F0UlY96rKwyQ8VUzpX1qtRNYu2RcME+IUC+fasrgMVhBZVXRFNOPjM
	 8Rc3Oh8w3TX2zKXR1d1+s0cPXNQgoHXbpXGogKmdpEvCjgCPim09jlRk82162cvud9
	 cqjFwjfUh9w2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F80E60642;
	Sat, 19 Dec 2026 19:12:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A4D9D3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 39AA281E62
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PfUcklwdgCVQ for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 19:12:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7457E81E60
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
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7457E81E60
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:31 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0520.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 19:12:21 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 19:12:21 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, leo.liang@sifive.com, tim609@andestech.com,
 me@ziyao.cc, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 07/11] riscv: jhb100: Add the affixbootargs command
Date: Sun, 20 Dec 2026 03:11:54 +0800
Message-ID: <20261219191158.2358549-8-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 93a781ff-f9ec-4166-28bb-08df5e0401e7
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|52116014|376014|1800799024|56012099006|261009223027099003|3023799007|18002099003|22082099003|261102123227099003|261028144727099003|261026135527099003|261026140227099003|261026130827099003|261026121527099003|261022113327099003|261022105027099003|261021123027099003|261022115727099003|261022075727099003|261021135927099003|261021130227099003|261021133027099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: MjIRrz66NXVdu8ZbVClJkqc2FctO8z3vn9+ZupYRaMdCWr8YtZsya7pq7hBrxrjx482EgRo9WoLVATBD6ZiRb69R9c3+/ifv/55NPzilLIN2ke3ay6bYnlkQX6E+Ga++tGk4UMQlrStwmdeAjg6y5g+53wtSO6aMoigGUEFg0T3N4BenDjtA+NrgdAb79hdTzFVS+Pf6UoJT+mdEKCVCVXa0M/BnUdQzl5NWogVDOVBJzwo64wM9fHQlMHl1QcmsmL2qYl0JJoq0FxOByVxNd6sc9thhV6XEtqXIPnrJq2uGGWCT2lmMvG7xx0LXirYPpA4by2v8kFOcP9YpDZJOn0fK0v8eP1Lyyw0KhqzcSjA1Tu4GkdI+PTk4zwrQWk3R5Yd9HGQwIAGgdltsqLXYdnioNT+uUPcehMTyXRYnmvZ0Lfu7N82xDtSckCcU8Lkyk2d5+NVcTM7rehO7PmycOTmfnYMqhBKApShy1xm6rNBGNOUBc8VQosMsR/Psv8LudniWp8ZsYBywgQsFqoONnIXtFurVNPKChToOwYorB6gNF57im42FXC4ZgggwUBmh
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(56012099006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026135527099003)(261026140227099003)(261026130827099003)(261026121527099003)(261022113327099003)(261022105027099003)(261021123027099003)(261022115727099003)(261022075727099003)(261021135927099003)(261021130227099003)(261021133027099003)(261021121427099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?77H9xvbSKLi6LztB7AGX2Uu+NNkNZ24y1HaHa3/6qkceyFpKFO6AUT3qjSzb?=
 =?us-ascii?Q?cyb6DlyYbqgKWCQZDWBrXhRYrtkItLXHZm8iYPvOVPobCJp9DYpM6wyWyoDQ?=
 =?us-ascii?Q?o6nxAosuCDDJ6z3jnqle1Ec/Sx6oPMaZvUFDhNOePZyDK1EF9BOqxAiKOWFx?=
 =?us-ascii?Q?OzakJYwlUkRT7VCSj11p6s3eVqoK7UD34Dmibdj1qsDoOrGJGCgPUNmovhe6?=
 =?us-ascii?Q?bSXxvva2V6LUvQwFPypTsmJJuW0+ooo87ig9bpltzOe8qWWVvs1lHQ6Yy1hb?=
 =?us-ascii?Q?amH8USy9c3qqg4LYG/U5C6WJB5SjhXXtdAnRMk29flnPElM+lmvIpMKTwmuZ?=
 =?us-ascii?Q?Y8hlPwW8HXzjGqNy/6GVKf2cbxqnAxM3AvbaTkJaQxDu22m+pcbNchpI/VBK?=
 =?us-ascii?Q?2A6+6W/49goN1cPIRyIw/YxZJ4Bl4nFGBq87f1eG+fssYbzFsmj62SypkE/p?=
 =?us-ascii?Q?LWFEO6nNC+IE0gvg4aawG+Ym9hr9HMXRWGi0w2kU2FJI24f0FNv9safX4ih4?=
 =?us-ascii?Q?QZpyI27MXI0paXyzHHCBW7rn/WrLb16IEnQKXfee4N4lfhVm6PwEc+8otpOD?=
 =?us-ascii?Q?1QC8mBLSIBKOTOc1yzl72n1x4ETKOeBlgCJLi3bLJ1lUUrFDe94osQZWg92g?=
 =?us-ascii?Q?InURjMIzo4xdgUBqbbzygJi5JCy5LDwxcGHJoIwdaWYYA0bvMkD/4hiiiUXz?=
 =?us-ascii?Q?sVA/XQShkbizifoTmgjRd047x85sptxQaitgXZUUSlWmElA5vS6lv4Nl2efI?=
 =?us-ascii?Q?DM+ZbSWnvUPp2VeI1dBRhjY50Ls1+0/uNcwRqOnNFpJy9pJasHFnwS04kNQO?=
 =?us-ascii?Q?7J0nbQoRZOHtM0JbxM7Oygm+jbO0yh2MvvE4yKMH0fZelehb4qz0VzYX8Zb8?=
 =?us-ascii?Q?S0K9rNkTUCkMmh1fsNHt75VTsilcMsByjP3oN4TJZIC2+S6So6ntE7sBImv8?=
 =?us-ascii?Q?SUQkXTE9fIRxleILBxHG3o4jjXIND6efSMWpKVA0j61m9wSiGfuX4e3uXNQN?=
 =?us-ascii?Q?y94xSH2ZGFnijkfLgbkf1Lyw4eqrsEHVKMk6BL2l6bN975PUZqOYIVAngPba?=
 =?us-ascii?Q?lcfA+pYvdQnqEKpRI10g/BEhmQ4J1pdCmvnEQ5fOHFhbXRcSOIrwvCkPoftO?=
 =?us-ascii?Q?YFXSlhABA8RwhvMuqF4+eLeniOJxWz6JZCg/UMJuqa/64D9Y3KqTiRC7YJ3I?=
 =?us-ascii?Q?nJd8DGTeqDnXaMKfoTg/2bDt0tCL0AeDjJTbMkK/OCiCUxZD0J5xf0QpXnDP?=
 =?us-ascii?Q?2KRlUTZeLw09FWRaNScnHQyj30UupxGQAhhrFpAdtqZHn3AWp0gdfSGdmQi7?=
 =?us-ascii?Q?y6jOaYcOXMElS66fmJIRJe1AI+0MeczjJhq31em3KDvhSwi3WAd228n1uYqf?=
 =?us-ascii?Q?z/7dpPc7dCIFS4JtScNQrNymV7NjG7ide2x29FETp1Cv6VcUttqbQmuZN2tn?=
 =?us-ascii?Q?W7TaMfpvyso4goeibW0m4V9DhdCV40RMFTxDocYWi/XgxZL82pVk7p44HWG1?=
 =?us-ascii?Q?F26LHrS9vgeppaGq3hfgl/ocnpSecuKp6hAt0U+gJkhTwvrpOjilHQi8UCGO?=
 =?us-ascii?Q?AOX5zdyHhJ70Cyu3yEY+FEnGMf0XrGJeWSLZTZ1OWyM39LBOMgSminE/UqjV?=
 =?us-ascii?Q?aHBNo+Sqft2tIosaBJLb62CG7IDVpTotYY4IC5I+llwRICWZTYjAmiuVkb/O?=
 =?us-ascii?Q?MrG64+RXJgCNs0FV/9X1q/j0qWNI+4AfWQ3ujOSBvfFsAy0zQyjGEXWaGG/6?=
 =?us-ascii?Q?yeSW/4bP17vdhJibQmto0AKLjgitESA=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93a781ff-f9ec-4166-28bb-08df5e0401e7
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 19:12:21.6152 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AvSCvfi8XBSLmJvtdA45kuB82Sne3gow8U7B1dqo6yHJxOCPWrqZJnDfJGOYOfF8medk/L8eOzJEw/sqlQFLalENr//GrFKe+5cParChhsw=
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

Add env_filter_add_bootarg(), which replaces or appends a key=value
argument in bootargs, and the affixbootargs command on top of it. The
command also refreshes reset_event with the decoded reset cause.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 arch/riscv/cpu/jhb100/Makefile                |   1 +
 arch/riscv/cpu/jhb100/boot_env.c              | 188 ++++++++++++++++++
 arch/riscv/include/asm/arch-jhb100/boot_env.h |  13 ++
 3 files changed, 202 insertions(+)
 create mode 100644 arch/riscv/cpu/jhb100/boot_env.c
 create mode 100644 arch/riscv/include/asm/arch-jhb100/boot_env.h

diff --git a/arch/riscv/cpu/jhb100/Makefile b/arch/riscv/cpu/jhb100/Makefile
index acafa330cad..8ed74d4d76c 100644
--- a/arch/riscv/cpu/jhb100/Makefile
+++ b/arch/riscv/cpu/jhb100/Makefile
@@ -4,6 +4,7 @@
 # Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
 # Author: Joshua Yeong <joshua.yeong@starfivetech.com>
 
+obj-y += boot_env.o
 obj-y += cache.o
 obj-y += cpu.o
 obj-y += dram.o
diff --git a/arch/riscv/cpu/jhb100/boot_env.c b/arch/riscv/cpu/jhb100/boot_env.c
new file mode 100644
index 00000000000..62336ce5387
--- /dev/null
+++ b/arch/riscv/cpu/jhb100/boot_env.c
@@ -0,0 +1,188 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author:	Wei Sheng Ch'ng <weisheng.chng@starfivetech.com>
+ * Author:	Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <command.h>
+#include <env.h>
+#include <malloc.h>
+#include <stdio.h>
+#include <vsprintf.h>
+#include <asm/arch/boot_env.h>
+#include <asm/arch/starfive_reset.h>
+#include <linux/errno.h>
+#include <linux/string.h>
+
+#define VAL_BUF_SIZE		512
+
+static void starfive_append_bootargs_generic(char *parsed_str, char *val_str)
+{
+	strcpy(parsed_str, val_str);
+}
+
+/*
+ * Find the boot argument named by @key_str ("key=...", or a bare "flag") in
+ * @bootargs. Only whole words match, either "key" or "key=...", so a bare flag
+ * replaces an older key=value of the same name and vice versa.
+ */
+static char *find_bootarg(char *bootargs, const char *key_str)
+{
+	size_t len = strcspn(key_str, "=");
+	char *p = bootargs;
+
+	while (p && *p) {
+		if (!strncmp(p, key_str, len) &&
+		    (p[len] == '\0' || p[len] == ' ' || p[len] == '='))
+			return p;
+
+		p = strchr(p, ' ');
+		if (p)
+			p++;
+	}
+
+	return NULL;
+}
+
+/* Remove the boot argument named by @key_str from bootargs, if present */
+static int env_filter_remove_bootarg(const char *key_str)
+{
+	char *bootargs = env_get("bootargs");
+	char *start = find_bootarg(bootargs, key_str);
+	size_t before = 0;
+	char *end, *buf;
+	int ret;
+
+	if (!start)
+		return 0;
+
+	end = strchr(start, ' ');
+	if (!end)
+		end = start + strlen(start);
+
+	/* Drop the space that separates the argument from its neighbour */
+	if (start != bootargs)
+		before = start - bootargs - 1;
+	else if (*end == ' ')
+		end++;
+
+	buf = malloc(before + strlen(end) + 1);
+	if (!buf)
+		return -ENOMEM;
+
+	memcpy(buf, bootargs, before);
+	strcpy(buf + before, end);
+	ret = env_set("bootargs", buf);
+	free(buf);
+
+	return ret;
+}
+
+int env_filter_add_bootarg(void (*str_fn)(char *ostr, char *istr),
+			   char *key_str, char *val_str)
+{
+	char val[VAL_BUF_SIZE];
+	char *bootargs, *buf;
+	size_t len;
+	int ret;
+
+	/* Get returned string */
+	str_fn(val, val_str);
+
+	/* Drop an older value of the argument */
+	ret = env_filter_remove_bootarg(key_str);
+	if (ret)
+		return ret;
+
+	/* Append the keyword */
+	bootargs = env_get("bootargs");
+	len = strlen(key_str) + strlen(val) + 1;
+	if (bootargs && *bootargs)
+		len += strlen(bootargs) + 1;
+
+	buf = malloc(len);
+	if (!buf)
+		return -ENOMEM;
+
+	if (bootargs && *bootargs)
+		snprintf(buf, len, "%s %s%s", bootargs, key_str, val);
+	else
+		snprintf(buf, len, "%s%s", key_str, val);
+
+	ret = env_set("bootargs", buf);
+	free(buf);
+
+	return ret;
+}
+
+static int do_starfive_affix_bootargs(struct cmd_tbl *cmdtp, int flag, int argc,
+				      char *const argv[])
+{
+	int ret = 0;
+
+	while (!ret && --argc > 0) {
+		char *c_arg = *++argv;
+
+		if (*c_arg == '-') {
+			switch (*++c_arg) {
+			case 'h':
+				return CMD_RET_USAGE;
+			case 'd':
+				/* Remove boot argument named by next parameter */
+				if (argc < 2)
+					goto err;
+
+				argc--;
+				c_arg = *++argv;
+				printf("Remove: %s\n", c_arg);
+
+				ret = env_filter_remove_bootarg(c_arg);
+				break;
+			default:
+				goto err;
+			}
+		} else if (*c_arg) {
+			char *val = strchr(c_arg, '=');
+
+			/* key=value, or a bare flag without a value, e.g. "quiet" */
+			if (val) {
+				val++;
+				printf("Key: %.*s\n", (int)(val - c_arg), c_arg);
+				printf("Value: %s\n", val);
+			} else {
+				printf("Flag: %s\n", c_arg);
+			}
+
+			ret = env_filter_add_bootarg(starfive_append_bootargs_generic,
+						     c_arg, "");
+		}
+	}
+
+	if (!ret)
+		ret = env_filter_add_bootarg(starfive_get_reset_event,
+					     "reset_event=", NULL);
+	if (ret) {
+		printf("Failed to update bootargs\n");
+		return CMD_RET_FAILURE;
+	}
+
+	return CMD_RET_SUCCESS;
+err:
+	printf("Unknown argument, refer to help command...\n");
+	return CMD_RET_USAGE;
+}
+
+U_BOOT_LONGHELP(affixbootargs,
+		"-\n    - Affix additional runtime generated boot arguments, if available\n"
+		"\tpass: String <key=value> - Boot argument string, e.g argument=val\n"
+		"\t      String <flag>      - Boot argument without value, e.g quiet\n"
+		"\t      -d <name>          - Remove boot argument <name> or <name>=...\n"
+		"\t      -h                 - help\n"
+		"\tIf no parameter passed, only affix default generated boot arguments\n"
+);
+
+U_BOOT_CMD(affixbootargs, CONFIG_SYS_MAXARGS, 1, do_starfive_affix_bootargs,
+	   "Affix additional boot arguments if available",
+	   affixbootargs_help_text
+);
diff --git a/arch/riscv/include/asm/arch-jhb100/boot_env.h b/arch/riscv/include/asm/arch-jhb100/boot_env.h
new file mode 100644
index 00000000000..cbba905379b
--- /dev/null
+++ b/arch/riscv/include/asm/arch-jhb100/boot_env.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (c) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+#ifndef _BOOT_ENV_H
+#define _BOOT_ENV_H
+
+int env_filter_add_bootarg(void (*str_fn)(char *ostr, char *istr),
+			   char *key_str, char *val_str);
+
+#endif /* _BOOT_ENV_H */
-- 
2.43.0

