Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82F5606A337
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 07:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AVkpn2yU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8F9804060F;
	Tue, 22 Dec 2026 07:50:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9vytKG9NC3IT; Tue, 22 Dec 2026 07:50:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A5CF9404EB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797925805;
	b=VZalKiq91I3L4iHb1tzj2DL+rvzOoK8N0J0r4BAhhxBn7M6bExDdU7WPhmc8MkBa+hQ8
	 usqNbggRC2vzgSGoLdXQyNjEMmCnEGj5z4KF08/RonwhTLTF5EflVhul92lT7Y//ZY1eg
	 bz4R1u4OcB+mo21Y8EAei031h8Xg/wcBewfJNgTeUZrH9l80q02pW/oYHznAtAQD+mb6A
	 PVrlif5HSaNNqzB9iV+Veb4czQU5yqgz4/vUm8CvATghtkv1WRXt3LIzc/nOMP/hLLj8k
	 qzWTuvQQ4VPl0ObYF0tDYD5mST19B3iVEzGsGYNguDlOPXStGyKkQglBHOuLMqgwWLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797925805;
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
	bh=CVgFVoEsXFe7yItmtSsiIbycb+kObdUBhQxZzzm2ZMM=;
	b=eur5o6FWXaN6pTY+qNESryJsNsFmCzOjKdfC6xeRgvKhPVel5unGjKrw/8uxhIYq7LiR
	 4lNV8KgNIZCvf5C1YOAxx+CxPElNha2zIuu5c0KAN7Z14r5MADAFEVibdG3eeED0g9Td5
	 tjrNXn/mnmnNXKtit4ODl4Q+1NeIgkPc0/iweaMdJMlNoS7/XTy37Qtgvpy9IvnET8t/U
	 bjiZy0VaJYYHiDzgytfjJ3wt2vJE+CobUzjP2XTvfKNOaSHBEDb9wIYDCuVW77vIz2WQx
	 jLrS3bN9De6Koy5QfKiC6kaw5a/yhcnlc+E4Lpjs0W/LIN6ZagtvA0wrKAa+EUw80ZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797925805;
	bh=CVgFVoEsXFe7yItmtSsiIbycb+kObdUBhQxZzzm2ZMM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AVkpn2yUGTK9rfpvnNd4CDEJjA2qNVsclaRqtOjCHNZDGXGZ7kLgt3S9XCwF4ymGc
	 6rLqIR83h6T23+kmpOdS7hSLP/bJ/HNuil2TR+cOrtsVJQPUK2RNuIb65Fa3LkxFQS
	 A5WsVUr8VRvmVIYBGRXAoq+fxdTZmCa3vGP6EzAnlkut7Ym0/YcjDIpvMuhy92+K7R
	 g8duclhuxSrRCw1hmpndgKS6/CjUQjhM8oeCfiwjxbWEuOJL8dPVFTcMYqmIJcupIu
	 r7bgX1ENwfpNoU+eSMet1aZjUsvHOK/fs++2i4/XK3cR6agujYmlxRrvq75y3UIPgc
	 r31eM8Fqyw5mQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A5CF9404EB;
	Tue, 22 Dec 2026 07:50:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D2B52177B
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:50:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B624440120
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:50:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 67PmsiiIS1UA for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 07:49:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 26FAB401C7
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::71f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::71f;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2071f.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::71f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 26FAB401C7
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:49:58 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:7::15) by SH0PR01MB0890.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:7::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Tue, 22 Dec
 2026 07:49:45 +0000
Received: from SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn
 ([fe80::eac9:df05:28dc:7578]) by
 SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn ([fe80::eac9:df05:28dc:7578%7])
 with mapi id 15.21.0731.010; Tue, 22 Dec 2026 07:49:45 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, charles.perry@microchip.com, leo.liang@sifive.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 1/2] firmware: rpmi: Allow RPMI in SPL
Date: Tue, 22 Dec 2026 15:49:27 +0800
Message-ID: <20261222074929.485294-2-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222074929.485294-1-joshua.yeong@starfivetech.com>
References: <20261222074929.485294-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0010.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::19) To SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:7::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SH0PR01MB0540:EE_|SH0PR01MB0890:EE_
X-MS-Office365-Filtering-Correlation-Id: 147ef265-fb5d-4384-e24e-08df60002585
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|52116014|23010399003|366016|1800799024|261102123227099003|261028144727099003|261022115727099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|10067099003|3023799007|261009223027099003|56012099006|13003099007|22082099003|18002099003|38350700014;
X-Microsoft-Antispam-Message-Info: dQHDClId54PGWIRFaKjGHiyY3yQBpG3h6I75zpkHuKy/2jL11lLo7ogbBIkZiACLnZFMoqB+Sj+o3sv+p1ZySAgv+sb+kcIxVZXJI8OLUt77XVTkXs/M8ulsoKyYB0j+8REgu05GW/HqkRzCQiOWmpTLrJcN6IHKYmDhJ5GNfAaua0pQbI7aAS4F0FW+aI3soA2w9IW7qnMl+tsp1j2SYbU6da1ATG9/AMXOe1vYhZN+XYki5ILHHMZ68MJexZapsMMTDoboWjUe8cSk/NK4L3el7rnFlKz4PuLk1jmhTLY+taM9JSmQSZjcg+rdws+U+AnFOTtZQ1PeFmUL6akktdJ2N2Exgo6/WvfxMsQ3/zWi7F0wzRVQOU2BQZn0FLhZb/88AYgtBW2qOLgueDSL0+Qk9h5B+aEtd7YIPk2J23aSreXTH0CnzBUWvSZBSD61VEm+YK+4YHLdg4qoZcGZbeNngQ5Dm54zAiqMeON4sTYzk2B39anZ01tEDsHHODq5j0+RqyvhxuafScBQKbO0DM3ZzWdD3O3sqZPJg1SoB+XIzH7GHj65yvf54sUOU09I
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(376014)(52116014)(23010399003)(366016)(1800799024)(261102123227099003)(261028144727099003)(261022115727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(10067099003)(3023799007)(261009223027099003)(56012099006)(13003099007)(22082099003)(18002099003)(38350700014);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EF8E3Pqf062iFr1UqJFpTl11/IUuZJt3OJI4URhdYxH+SUwCwSSfd1p1M3kP?=
 =?us-ascii?Q?3d/0hARk9qlOqjqPFAo5gpGWU3MB3Ky3h6zYCWJoRo40+6MJy2W58bHnX5+4?=
 =?us-ascii?Q?Q5pmMhagtL8ieRKrNz5b+fzV2usiJsgB3SsA+8x1JZONQaBYvifXWuvdNQVU?=
 =?us-ascii?Q?LL5UIlA6eIgzVlnHAhW2FUgTP+A2tXe9GtbC9IYL/JzT0MYYAaqvdLTmJc97?=
 =?us-ascii?Q?jhvYx0FLDmRldPcimPWGFYx83WC2rm8F8KEYjLDkyCriH6MPi0Zqjzbn50AU?=
 =?us-ascii?Q?zMtcTABtdQDqc1o7qpWAQLmv0i8jwaQQ3/NARi8PabImfVvw8/Y+5hyByItA?=
 =?us-ascii?Q?Xiq+4iqh7X9Hq6H7oVyfmhpoDEeZyVNywbHCCXOHLd6rCKovd2ND31r5E/qA?=
 =?us-ascii?Q?0omIHy18PbROs4YC2VB4tYdIoiON3zqHC55wCRUwnO2zr5RADmAHQvggjf9a?=
 =?us-ascii?Q?GIDSZOcmSWGaDdfuJwSUkJWe/aXr1dCSKsFepGrBByazbStQyvwOfAFNdH/b?=
 =?us-ascii?Q?Pqj5nZWP/zjGAwIK/HwCebpoFL8jN8wkbL71ZbYPlulb803WudXC4osG8+0U?=
 =?us-ascii?Q?01EOIoiFgtd051TX9tmPOMrkET96+RIotWw1ciVRo9QJnXq174Nlr9PJirjA?=
 =?us-ascii?Q?xDa6Iw+HvlDiubFGfkB5iSv+gqQgFTxaB7tlYXmk3jAKSmutS2tf0OG53Hht?=
 =?us-ascii?Q?jH2noYS+gBVoc4UTCIOQNQyTiOWKuJAMV0DiKToEVa3/uN/uQJYaIkwQ/N89?=
 =?us-ascii?Q?i7SzP3xTockYZ1HydP+GFSt12xKJMbyU2zjDsQb2ups0y9hAWwdnlXKwpIe5?=
 =?us-ascii?Q?o+zzLwviyJp68XKjQkx3xMTOq9jg3CCVlxe66fy+n6YivoJw6QpozcFs1h+o?=
 =?us-ascii?Q?94pdtBDlqOs254tAPAKA41X26sbfbgvUhyAGYRLxcglYLRPbHj51+547+x3v?=
 =?us-ascii?Q?+ZUWXJXf2LbQ2VLBeFuPo/wL0+IPIlCfVx+TVQP/pSpdijNkEMom803qyI77?=
 =?us-ascii?Q?QDucMWbcB2BW+6NLQNm+5raPPfKqMrozl/ZOvaPhjeNPD0sFFK6bUX9f5YiO?=
 =?us-ascii?Q?jbpJPmyK9yrH4VAEguLZx5BGwP8yv7iahY8RsyJwva/lLimc50ftMwe/C/kt?=
 =?us-ascii?Q?f0TTTvyU85bQQpgAjxcTb1FsYinPAM5HqQQtY7/wgj3dZNcQm8q+ORziY4Se?=
 =?us-ascii?Q?G+QErPZYAjXlsrMcL6186UO2RShGhRwNpF0ecgX7H6/buJ2FYSv8QEMOKdsP?=
 =?us-ascii?Q?BcgDShpLoNiiDUq2jyS25yNsIOIGpEhH9uc5b2b5ZZyE2/1MhWsUino3YpG1?=
 =?us-ascii?Q?V9rH0DN/KCFkpqJUKDvfDDI5gV2uoMBfyjNq2BGyncRJ0RCn+gzFfJH4YT2T?=
 =?us-ascii?Q?90RFlm9r3T9/9Rt7strJRhjZMd23uwBtClwOhEkccWfqn/tYI5lmnrvPIS2l?=
 =?us-ascii?Q?303WOxNlL9flK7FK3vnO3m+7liJOT3ZxcJ5x3zUFPvQVv4gfaxl6YeABSQ7m?=
 =?us-ascii?Q?gpEnHZ/BBfbUDFyMagOMSAIvqHr0iAe9mo0qi1Y9QYfK7ALA9sC/lITdVeMY?=
 =?us-ascii?Q?6FYhFIONnQbT2frznNJQmeRvB5yU7J66Cwo7rdH603/kdY8XwZwiEmzpX7/1?=
 =?us-ascii?Q?FtNiqu/MeF5qYHMxfUdWd3l5LKt0lefRC6DfwzSaaioPUODSVFjHmEq0AWZu?=
 =?us-ascii?Q?sfiK6HPu79ac+iqWGMP0PEd4Bvy3e5C2dIxRjy2ejZtSQkfzcrxbwN53viy2?=
 =?us-ascii?Q?aoFYAZKj2L+sE8ldtJqwUWFQTjabq8o=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 147ef265-fb5d-4384-e24e-08df60002585
X-MS-Exchange-CrossTenant-AuthSource: SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 07:49:45.7518 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /YBvUxn+fFcWjs2Vm6tR1xptAkXgrq8iwSTerhOwKI5Lv9PJmc5Jz/r0XkQTOq389coVrV7TBQaMqlsQ5vqCuAq4vBLkTJ38W2QiZPrn7dY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SH0PR01MB0890
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RPMI_SHMEM builds the shared memory transport for SPL and U-Boot proper
alike. With an SPL in M-mode and U-Boot proper in S-mode, only SPL may
use it: after SPL the queues belong to the SBI implementation, and
U-Boot proper goes through SBI MPXY.

Add SPL_RPMI_FIRMWARE and SPL_RPMI_SHMEM, so that each phase selects its
own transport.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/firmware/Makefile      |  2 +-
 drivers/firmware/rpmi/Kconfig  | 18 ++++++++++++++++++
 drivers/firmware/rpmi/Makefile |  2 +-
 3 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/Makefile b/drivers/firmware/Makefile
index 7d7b09a5d39..cf9648e6ec0 100644
--- a/drivers/firmware/Makefile
+++ b/drivers/firmware/Makefile
@@ -4,4 +4,4 @@ obj-$(CONFIG_TI_SCI_PROTOCOL)	+= ti_sci.o
 obj-$(CONFIG_SANDBOX)		+= firmware-sandbox.o
 obj-$(CONFIG_ZYNQMP_FIRMWARE)	+= firmware-zynqmp.o
 obj-$(CONFIG_SCMI_FIRMWARE)	+= scmi/
-obj-$(CONFIG_RPMI_FIRMWARE)	+= rpmi/
+obj-$(CONFIG_$(PHASE_)RPMI_FIRMWARE)	+= rpmi/
diff --git a/drivers/firmware/rpmi/Kconfig b/drivers/firmware/rpmi/Kconfig
index c6a6b6fe61d..140098f487f 100644
--- a/drivers/firmware/rpmi/Kconfig
+++ b/drivers/firmware/rpmi/Kconfig
@@ -9,6 +9,16 @@ config RPMI_FIRMWARE
 	  platform microcontroller (PuC). The RPMI specification is available
 	  at: https://github.com/riscv-non-isa/riscv-rpmi
 
+config SPL_RPMI_FIRMWARE
+	bool "Enable RPMI support in SPL"
+	depends on SPL && RPMI_FIRMWARE
+	depends on SPL_DM && SPL_OF_CONTROL
+	select SPL_FIRMWARE
+	help
+	  Enable RPMI support in SPL, for platforms where SPL already needs
+	  the services of the PuC, for example to authenticate the images it
+	  loads.
+
 config RPMI_SBI_MPXY
 	bool "RPMI over SBI MPXY transport"
 	depends on RPMI_FIRMWARE && SBI
@@ -32,3 +42,11 @@ config RPMI_SHMEM
 	  Enable support for transport of RPMI messages over shared memory as
 	  described in chapter 2 of the RPMI specification, available at:
 	  https://github.com/riscv-non-isa/riscv-rpmi
+
+config SPL_RPMI_SHMEM
+	bool "RPMI over shared memory transport in SPL"
+	depends on SPL_RPMI_FIRMWARE
+	help
+	  Enable the shared memory transport in SPL. An SPL that runs in
+	  M-mode comes before the SBI implementation, so it has to reach the
+	  PuC directly. U-Boot proper can use the SBI MPXY transport.
diff --git a/drivers/firmware/rpmi/Makefile b/drivers/firmware/rpmi/Makefile
index 7c4ed755f80..0f4681bd5ad 100644
--- a/drivers/firmware/rpmi/Makefile
+++ b/drivers/firmware/rpmi/Makefile
@@ -2,5 +2,5 @@ obj-y	+= rpmi-uclass.o
 ifeq ($(CONFIG_$(PHASE_)RISCV_SMODE),y)
 obj-$(CONFIG_RPMI_SBI_MPXY) += rpmi-sbi-mpxy.o
 endif
-obj-$(CONFIG_RPMI_SHMEM) += rpmi-shmem.o
+obj-$(CONFIG_$(PHASE_)RPMI_SHMEM) += rpmi-shmem.o
 obj-$(CONFIG_SANDBOX)	+= rpmi-sandbox.o rpmi-sandbox-clock.o
-- 
2.43.0

