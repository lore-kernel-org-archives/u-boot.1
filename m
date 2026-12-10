Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B263606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PUbehLQA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 418D78129D;
	Thu, 10 Dec 2026 11:32:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d17XLsi2kEF4; Thu, 10 Dec 2026 11:32:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E8B12812AF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902373;
	b=C4eWC2UCLTTJdyK1nC4dbC6CxB5e53YVxWd0juty0QzpkzEnIHdXODbEY4UwwjugL0fl
	 rmOARriGPRnnWAAEal6oyfwO/CDc/9b9Yv8wz3ayHWaTkp5cBPM7OmjZuu9SXb5mvtyQC
	 APSyLmVdsqnMhaUba00R5iiHD5CYpyAXK3tAtDiiaJhiEWMp4bOq8uHt1TpDTtrWZgFGZ
	 05UEpbZeW4NBWIo0WI3TwJGlkHcTrlBiIfNuUH80Obq6DoJcUu0y6N9h2hCIkVioIGEXC
	 cudhk5l6aKsbaDpsrEcXTV+Jz0TSYgc4h96R+/Ho8vJsdhW1m39MynSi5Q3BLZFzMbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902373;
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
	bh=bgIJZOD2bgDfPFEyQn0Pse/pMVO0Q6izJMRRRsqO6lI=;
	b=D7ti6uGAQ5yDapyaOXTDV9I2MsOrfHSqX2O79WUAdgcTx8weozNhS1VeFXo+8ZyKh7vB
	 R/c4OteLGHMHKNdab45GD6QXvP0x1PXKrmNMfMbSbVcpsB18qlHZdsFSKHzYtseXEQ5ma
	 iOPLxxYtIo6mMtNDykirb0izJgSUTLnX7iQ+ndDh05r4lbDnVN+h4AiLvSSMFWxPSGpWB
	 ejd95IRoWz5FcBwqbI2ps/0w6vgpaqvZ43KyMPZCdeoxJ8/LU+r5Z85jH5GGxF/OFHvnb
	 +8UEPCEJmfJR9u+rsEmyOOhPdnp5cJLheBm4IxP6Muye4pz0AwxqzCYb2PYKEkr6Pog==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902373;
	bh=bgIJZOD2bgDfPFEyQn0Pse/pMVO0Q6izJMRRRsqO6lI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PUbehLQAoXF9pMfohGTEm37jMaZ+YOa1+f4wIe2XS4uMWQHgofBf7UAT0shFLhT7u
	 tRpkqMjJAMr5iKrTB7eLrhQC2LAxaf1WhWghCE9XPuXgtq+UY61fWIaqVMoa65jiNP
	 wNBC9DQ3++kfT0RQK+h8a8BCU634zXVZJel/OtUvOUNpv5jSK0Gjb/rtTgeF0XxXa9
	 wWcMlkUOStNfUafhzxBP32NSeuPUCCl93yhJNVWn0HhEpI7CxMJFdX7st/ere9gnn+
	 BoaD4WwT9UkN+i/EkwyCoNZS+/2dyh1jtyhYmAQMGOchh8DleeNXYyPmuOlOEOo4IQ
	 Py5Zxb4LukxBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E8B12812AF;
	Thu, 10 Dec 2026 11:32:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C1295111
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B2FB06086C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dznuUxhhqbOb for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:32:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7178D6085E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70c;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070c.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7178D6085E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:36 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::18) by BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:32:25 +0000
Received: from BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 ([fe80::a601:a500:51c7:4491]) by
 BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn ([fe80::a601:a500:51c7:4491%5])
 with mapi id 15.21.0639.012; Thu, 10 Dec 2026 11:32:24 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, vigneshr@ti.com, takahiro.kuwano@infineon.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 0/5] mtd: spi-nor: GigaDevice 4-byte mode,
 watchdog servicing and flash IDs
Date: Thu, 10 Dec 2026 19:31:58 +0800
Message-ID: <20261210113203.2109221-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SH0PR01CA0008.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:5::20) To BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJSPR01MB0531:EE_|BJSPR01MB0577:EE_
X-MS-Office365-Filtering-Correlation-Id: c4ae7695-31c7-4913-4815-08df56b1431c
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|52116014|18002099003|38350700014|261022105027099003|261021123027099003|261022075727099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|10067099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: fWbW0wiJsK8YMSklfMnSxiTjAZ+Pluhk4K7plqGLvmWdfsqVCDWi17AZqjOPbhkiXp6v63zZq4VaEhC6rehSjSmwf+Gdo2oUWZ2RnNgnuivK+VAXCtp/4qXEkdzfG3In/6+rUl0REjqnmIqhFNmz7GTD/gqGI4HJvSNwy46oQ29qanBeA7r66tEP9cwr98+71D3GpPMhBQzacQ1Fh8bbkGbmOa9q+lb0FTEve3FnhC5TNd80YN7iMnUDH/AioP0y0Pk/Y4ADzOSTiigFK5uY6cmtzMJ17BW0caDc+wFxYqBPiL0jcztL+Y0vpgT5P+7Hh/LqURrkGopuTmh9OaFsOxTcydy+7cY6dTE9s9wWVPEIA/FCulv66BTVq3UpJncJVC2hEDlpDfUt/jjBIkhumXzwL8boMRJZDuNSC9Q5GFzl0BlW8MeCo3eHi9HGwl2nCmc7Uj0RBObul3rklloKCEQO1jPzVg7dq2E3xZm6FEumEl5vQuo5kAQrRLHZ+ASux2/UWaZxwoPRgtkSvpC7ftY/XngCKTa/k60sI107v5muByw71uou6D7HdZ8VyUjv
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(52116014)(18002099003)(38350700014)(261022105027099003)(261021123027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(10067099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vRNZEStp2eQLn6kyZXhJ6E/HPjANN450bGzMbxbKzKCTWky0TfAAb6U+cbRI?=
 =?us-ascii?Q?75QK5xhpI7vWLE01NHFlWw3q5/ybsjMIXcEYfhFvgM+8zxc/MipMP55Z1P4D?=
 =?us-ascii?Q?bHoNF0aVFsDxEJQf48EzYj+D//PjXF6Mp/f2w8Fl+0ehLqPkwgYzpJVHCbvA?=
 =?us-ascii?Q?WT4GpsMBT2kiMmhylYfMGabhJms4KB52CHd6j6L524Q3IftkKh5N3eGyhQSc?=
 =?us-ascii?Q?G16Ye0FNwOEAJYoXQ6GTVO94AJeI8wWbCNzraEro3KsxVkFL2YLrQurwWF45?=
 =?us-ascii?Q?zImoBPX6DejQvPL5FBWrb8KrF4mL89z0edwB+CymwGvojXpGG3kRYUbDnjaK?=
 =?us-ascii?Q?Jtmtw+WOLk7mkOCO/GOfhgVWbsIkigLiGdk6mYMy45TRcpyfIXYrGpN09WyV?=
 =?us-ascii?Q?gcSgV+c5sghKXT+22SPXAWddVitBf34WlvOJphtzwfmcjf2YwOLhSfFScvJV?=
 =?us-ascii?Q?178lbZGGgJPqqAkeD773XEp+1Yuzwwo56waop5AKAegmnb0UFIcqK18kUSgp?=
 =?us-ascii?Q?ed4oNgwmaBSRQDcwCF4s3QSls1CDHFZ4WXqX+r+VAm5OOEZtqQUWeZ5TD/9Z?=
 =?us-ascii?Q?WCIQg5lNFhY5aVg89Wn7DY9OdRUQj8cHv6Rwuze7EZi8PPVDpnDyf5C9iKFR?=
 =?us-ascii?Q?jLTkjHCr8zixAZ62pSdEMd1cjoMvPjGI9A3yLy1kt3zdfuiLj5K0gqcOzPUR?=
 =?us-ascii?Q?XW/zRjo+9eABIhyE/QKd+j0a3Fe2r1kuJgevqtwqObtx6vpUIeIKDDi5BzxA?=
 =?us-ascii?Q?lXq/4idcYLfPPwkCN6vPhT7eOV9gMUa3ZHMsrOXkm5jm3hhhWqzT9ZEhNkEL?=
 =?us-ascii?Q?JD+hIA2nZuhYauIx4Qw2BzPlsbA5PGpvARJcCI6oRAhAS90DNh7+m8bUosMJ?=
 =?us-ascii?Q?0NZFmud+qBkmvPnvSr6l8tQkmk5QXRfbaKMjIZbzipz0ZuRlKmO6aiFvvotp?=
 =?us-ascii?Q?Sd3QOeB6GZCLKtGomuCU2h99m96yMyQxVtxh7HK8cmtfkhGjkCVw2KXpvorc?=
 =?us-ascii?Q?kgVs4bJ26NGXlIB0obDfDCxwcs3HGm5QYoKkrXP7mRTvz8GDt3Zhjxi2u51O?=
 =?us-ascii?Q?/CZSyJRbMRCsJhfhxYiScRPlsEpwKFBeu0QhF434xTgTuH0jMvCiUYJLblUh?=
 =?us-ascii?Q?9gEnIo6c3n6eNYUWDcFdMb5LuVqjB5dGxsNvtzxHpl1lurPy70nGzPBVwbMA?=
 =?us-ascii?Q?+WIYaJeI7Z+HlxCfOoBbIp+xAV6Yd2FzUvmMegjzmz6jVKQN8ij3ZYLEmHQX?=
 =?us-ascii?Q?bn/Mj2LkwKBaovVU2qAy4IuOm3COuzReblQwpxIiBj3q4U4eyua77VpErqK9?=
 =?us-ascii?Q?QfeuS/TrhiaVJIxRML5lrC6WqmAKfXiRrXGwzuuFeZqjPNLVEf1PEGncWrTq?=
 =?us-ascii?Q?7vwtYkbaUdW6Ns9fn4DUEJNzDUF3LeK5WEgnvRbKkwpijvcEXliaQO7A0oNm?=
 =?us-ascii?Q?3jE+I8IT6zNkprLnIfY7C6FgFOVzX/4iKmW3fxZxJ/VFYs1oRQBMeYcMK0gc?=
 =?us-ascii?Q?sr95snz6SAMJJgFJvPimrdTTgcpdLzh1YTGGH/TljmeoYMwQy0OiwLcCTyTe?=
 =?us-ascii?Q?El3pf2OpvR0MQtU23uKbiumb0n7XeRELedtOt7ZqoDofDf+aTxJ16iijp4h6?=
 =?us-ascii?Q?sV/LOXRjQHsDocuvBcn22A4uj+UwG/aUqDdRVQm5/wHdyg4XLp51QYus5JZl?=
 =?us-ascii?Q?tdJ0elx1nQcNsO0hPZgRJwNb7Il87FafsldM6QfEC087EjaWDXfgRFyAKi/A?=
 =?us-ascii?Q?jwtM5YxJAkKDx2N3csL3GVwpB+7BaVg=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4ae7695-31c7-4913-4815-08df56b1431c
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:32:24.8246 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LkJXyRbx+Y1Y/PuQRMjbt0tU2rDHhtH870dKDL2vp3f+wcrKprKCEHiB0JwA3YWogKt7STnYQ+yr/0/alW2W8MViz2jXY8WigVq2Bj5V6xk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0577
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

Fixes and flash table updates from bringing up 64MB SPI NOR parts, and
an SPL build fix:

- Patch 1 lets set_4byte() put GigaDevice parts into 4-byte address
  mode.
- Patch 2 services the watchdog during long erases and reads.
- Patch 3 adds the 64MB 1.8V GigaDevice gd25lb512mf.
- Patch 4 marks the Winbond w25q01nw-im as lockable.
- Patch 5 builds sfdp.o only in the phases that enable SFDP. SPL
  failed to build when SFDP was enabled in only one of U-Boot proper
  and SPL.

The series is based on next: patches 3 to 5 need the SPI NOR split
into sfdp.c and the manufacturer drivers.

Joshua Yeong (5):
  mtd: spi-nor: Set the 4-byte address mode on GigaDevice flash
  mtd: spi-nor: Service the cyclic tasks while polling and reading
  mtd: spi-nor: Add the GigaDevice gd25lb512mf
  mtd: spi-nor: Mark the Winbond w25q01nw-im as lockable
  mtd: spi-nor: Build sfdp.o only where SFDP is enabled

 drivers/mtd/spi/Makefile       | 2 +-
 drivers/mtd/spi/gigadevice.c   | 2 ++
 drivers/mtd/spi/spi-nor-core.c | 9 +++++++++
 drivers/mtd/spi/winbond.c      | 6 +++++-
 4 files changed, 17 insertions(+), 2 deletions(-)

-- 
2.43.0

