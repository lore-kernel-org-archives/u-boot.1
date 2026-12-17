Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B818606A33F
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pNjLc0ga
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EBCA760F8C;
	Thu, 17 Dec 2026 18:55:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RLfVTiLTWGLu; Thu, 17 Dec 2026 18:55:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D439C60B02
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533742;
	b=fUzRnkut1s8+EvJrWKEFUrCUtIUjfguZQtCdkRh8/6ott27HpGul0GcCSN7HWfayJFvy
	 MVqNKovDbxeqbULbZ+jOEx36JfKL8Y9v2cvFoQZlIgi8gK4napO8xANcXnmVnLeahRwH2
	 2ftUzMDjiQjnbnV/mC4M9GktlHwzZbdsjOwgJ/f1HjrbkX/vsnCi+hpfBSSzBL62ZHF2T
	 XEQEfPG92yfKeiqKCBS2UkdQm7RXOxN1zK+EYa/B+W7GGd6LV5wuAMeH1nF0OwwWZHkAH
	 hOVc5C6UBcCCtzXG1qnfOAx0HUCooJ5UiizaWahIt1sdUCgfXozGHHlUMdYV0q+kxMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533742;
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
	bh=8zfXPLv+4QUn6zRItTNurT9gJfuKU83g4LrBjE1CAtk=;
	b=W9stfzY3NuW8fdN79S+w0IglsquvKwpCwn2XfuKqHh+OxdjlxDtFZEe7QFns4jaFVdOJ
	 N1i0+XMl4cMwyn+YAF03u/ZxvXIkuXG8YaInXk/m8AfeI/YYa0ruNW098C+dSrI/JZFgi
	 tXlJr8rahYqax+emkYn4jf6sKTvd7L4ZxIPOYo1Se4lnkGz6aidEbKXw2JsIUx2onrmnH
	 a0UyIGkzj+N+f2XCOMmDaKrPpavlTcAxnMvngzQ2o7hEo4Hvw1V4YIpxBZyR4PnbHriTV
	 7ejveiTrqJBHXHX5WcKvg3wUe/PrdfPn1rsnOzD/S23DUZnVxAw/6tIeTUGHV2PRffw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533742;
	bh=8zfXPLv+4QUn6zRItTNurT9gJfuKU83g4LrBjE1CAtk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pNjLc0gaFyJ4qntEoJFW5sqN5NNrffKAO1icm93qNs1RkgpagNwfakAJ+kjUcJ+Oz
	 ctdJ1aRqhyQvXUQzdXB3V8XIJxK+yPMY+y1D/vBmmnPrRYZI/FanlJUwJvKCGei17t
	 koSR7mijYRMqtLtkxhWGE4EueaQM4T54FTgukk+4pezbiwIf4KE0ns1X7U9JqsTHEJ
	 AYpM7PXDDq6fh9ZrpEXGg7ZLYILeBPh1q/FJ4bJoYtQfBv3wE6WXM/8rXK7M0pHztC
	 +fRH7Cse4LmBII/kTWbw7EA/MICoKIn8+vZinTVKOKq781lChQt23UM1LvIyow358P
	 N7F/GKBvHfEdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D439C60B02;
	Thu, 17 Dec 2026 18:55:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D989C6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2364D82238
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XXRCyB4gPmyE for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:55:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 455A382231
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::705"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::705;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20705.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::705])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 455A382231
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:35 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0485.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 18:55:28 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 18:55:28 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 0/3] ufs: RPMB, write protection and the ufs subcommands
Date: Fri, 18 Dec 2026 02:55:10 +0800
Message-ID: <20261217185513.974253-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0026.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::21) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0485:EE_
X-MS-Office365-Filtering-Correlation-Id: 0491aee8-fc13-4eee-651e-08df5c6f50ed
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|38350700014|10067099003|261026140227099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|6133799003|261009223027099003|261021123027099003|3023799007;
X-Microsoft-Antispam-Message-Info: o07pP3JyxSvVgIqB6rJvtJAvEaCoB6uf6LgzO69tnLzyarWXis+RI7e94+GdiWVlBSYnCdwsi1PKldjGletBPAcylPCC+XFM0dQjM05zqonspVvaBfAjjEU83nbTTXL0LTt/DIkMRQFGOExvXhctio3iZ4JS6fKw6HXwiZkEr2gC9AEc5iSt+20Z7OnRKfXbuI3GQdLUr5ZSxbcZUxxW0s0DDKCAZwtuJfwJ4BECCHbB2+Y19apuqLgPXrALYJQcD2bWg0FmbOzpzZOuQ8h/tP3BWtouVJLVR26WiWJ37vGzs3DPe4+w7y8tjonIts3b1KeNFDZOwYaXuCXT9ta4HUAeJ+q1XoiRWMhR188uHNS+dS3ju8K810hVkdmS2ePHnpg/vDQ97f7ibDH546GoN3pASIALtPDl7P3iRLyRNroTwSeGBPLauc6VKq2od34pYcTYaYfG6DWhX0xtXMEEPOnyrn+q/JzQPvo8HcNyvZyIZsO5UDHTlX9kcGXR/XeEqec9JYdKz2ojfhkHu1WZUC9ueXmv7qT7GnD6QtNTsI7kdHnds3xkTX/XFI/Ohxo3
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(38350700014)(10067099003)(261026140227099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(6133799003)(261009223027099003)(261021123027099003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HfELUTc/CIv3iDmPBvgcdPfrMgNTNkADc45ZiPKaQlvkhwGfyX7M4CuKHiS9?=
 =?us-ascii?Q?vij96+S7oRvq4fDa6wMwc4/oqe6DkxFEfdtJLbG2E2N4NBhZmLZCWkUt9T7d?=
 =?us-ascii?Q?zHLDOBem8aJc2hgwoPM6tRTfxQyq6rkrwY2gLYLRAL8xZBYt159J9GghAZqd?=
 =?us-ascii?Q?gP+PV559VJkJSyt5XfXcMWi08OO1Jp/j364G30KOYE/7YpW++bZnonTvyBa+?=
 =?us-ascii?Q?Pkm2Exuaq5GwxBks7SEYSnIO73yyYWLH/B5AzxZLU+Eql6N1Os/hKLqg2eBZ?=
 =?us-ascii?Q?4SIJEjzhQfaLQWI2FRoH6UbZD+cOv8d6bD48lNH330t3OBCOiZZdMQfXrufJ?=
 =?us-ascii?Q?/Du1ktQJpQ5ZCmh5SzUzR7mrN+emHnBiL/oTU28rXry3VOcpW5E62X134TmE?=
 =?us-ascii?Q?0M0uMPOYBzYJfLAcRddaH+I8ImKNWOtXCwX7/IqkJ3nhV+6bJ74dU4TWcExC?=
 =?us-ascii?Q?1qcftjZM/ffcq5CVRiRUVctmDxXrqKJGK9sKzmvdPZttKR/JHa1620Vf8USI?=
 =?us-ascii?Q?H7c0R00ou/N2fWCgX1GTO4oNbmpMS+c28y5Qg5pI2DN383iDGiv5Dc7xvbP9?=
 =?us-ascii?Q?q1jjzeAhkNKyPwLfkkNdDRs36tW+Xj9QQUoz6A01ASDQCDD/4PLJsN8wxV9S?=
 =?us-ascii?Q?yXasqsXKDq2O7BZUQP1A5+DGHSJxtDITBEYx2xBU2inWpTrE88ERlFMO7YUK?=
 =?us-ascii?Q?65lY6SVuCCDtK9k4Mg+iEmZ4TNHFl++EVDPI5f+ljhqw4MmHXd510oF43WXB?=
 =?us-ascii?Q?j7KHd6YnB/G+J7O3bAYirleBVmc/VnNrEsUhMOfl6B2+tYa8MZ7a0JEG1KHa?=
 =?us-ascii?Q?4o/Sf11cz43LGDQFXoQo6FzourhOa+a23PEwVK2SL6F4XNsa2j9zUJ1diIRk?=
 =?us-ascii?Q?xwv88uNR2GyqSWGebGO105bCtH24V+dzqe9dDp8CAdOKtu4zjjkyeMCK2b/6?=
 =?us-ascii?Q?i4q2PqEDHuJZfleB2W6NptWiITRqXOKrp4tZ6/tPF7O4UbDCf/xokwBDR2Bg?=
 =?us-ascii?Q?u8kJ6abeAgyF9zBNp6icRcP0cfuYV3lQVnKYLC0MjxxANdwpWtL2dVOop5OY?=
 =?us-ascii?Q?Dg2r3e2/6dij26s8qerYzHZkKO6zr/xvYKy52jO151nMYjxG+BmziGtLKXWZ?=
 =?us-ascii?Q?RuFqvc1rVwJ1b+NMX4hizBrl03cu6Aoef6LUpPYb3UbbtNG1ByvI+EtRWno4?=
 =?us-ascii?Q?x+FsdW4ABJ1wCso19L8Y4AIKpma4cXLpts7qTkCbFShTSZaynyF10oTT6T94?=
 =?us-ascii?Q?3gto+8lMDmstkxxYw68x3B9iIs562adbGxaSNftNaT/z5MGJZv+2kf0FYhuS?=
 =?us-ascii?Q?7dOo4vc1Ci8+FO0XK8pLeBATWtn4w93ZQHQ1HDzsVxFyjEHSW86WY/gVL+lJ?=
 =?us-ascii?Q?fDyCGJckpuETTDxu6Zv6QL10UnG0lzaONNbXCvBf6hQx08ExDkqnYmCsxp0F?=
 =?us-ascii?Q?rewso1HcS5ZVbyAPWqJcCrMf+J68+eDY3l3wsK8FdF+xtnGZIGpwIZrSEoTq?=
 =?us-ascii?Q?Hi+piYkSxDJ0rwdIPXYh2ZTRR/TH+/pySw6waSHLdMdz9CxaghNqiYK9HTGO?=
 =?us-ascii?Q?D9E3x0xHE+b6kqSp4i88zIFicD5/wR3Aixa4b8me7PjZpdXY3SFzR1ReInMR?=
 =?us-ascii?Q?Wq17wiFfVmCwMClNoJmgTv9chgfUT23tpeqA3hFWP6VwprcvjEjdwYS1tCz+?=
 =?us-ascii?Q?tjMVCVD9XWfHy15ghxqv7My/cgIS2mLVQpYjdcCytzJP+D3DrK2/ZIbrq3fP?=
 =?us-ascii?Q?SQ/VnfQj3Q0FcPVBn3YRAgQjbz7Punk=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0491aee8-fc13-4eee-651e-08df5c6f50ed
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:55:28.0269 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H5J/BiEsclv6KnVJmPPNp411+UVTt8Jla/r1vzYGBACuvp/5PV5Kn1bYkWk/GTk94MYjuQSIs//jZNLjxXg/WeCq35pQOX4QhsRSeWowmCw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0485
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the rest of what a board needs to provision and protect its UFS
storage from U-Boot:

- Patch 1 adds RPMB access: authenticated reads and writes, key
  programming, and creating and removing RPMB regions 1-3.
- Patch 2 adds secure write protection of a logical unit, written over
  RPMB.
- Patch 3 exposes these and the logical unit functions as "ufs list",
  "ufs create", "ufs remove", "ufs rpmb" and "ufs wp".

With patches 1 and 2, probe also reads the RPMB unit descriptor and
fPowerOnWPEn, and waits for the RPMB unit to become ready. A device on
which any of these fails no longer probes.

Depends on "ufs: Descriptor writes and logical unit configuration".

Joshua Yeong (3):
  ufs: Add RPMB access
  ufs: Add logical unit write protection
  cmd: ufs: Add the logical unit, RPMB and write protect subcommands

 cmd/ufs.c                | 292 ++++++++++++++-
 drivers/ufs/ufs-uclass.c | 788 ++++++++++++++++++++++++++++++++++++++-
 drivers/ufs/ufs.h        |  87 +++++
 include/scsi.h           |   2 +
 include/ufs.h            |  94 +++++
 5 files changed, 1249 insertions(+), 14 deletions(-)

-- 
2.43.0

