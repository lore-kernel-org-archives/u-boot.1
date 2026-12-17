Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA9F606A6A0
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wh6znrLW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B96DE60F89;
	Thu, 17 Dec 2026 18:52:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u8x9EUR5KumL; Thu, 17 Dec 2026 18:52:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A020160F07
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533547;
	b=c+a4ozFwcGxgSA9INsinTCrk5RuxEmN6U/Ei+ZGZkvqYKU+ZeYWPdZIJrVrE0eXC/bVs
	 1kacoBy9URss7Hpg5pfvnhxBfePaM2PeRUVZg5HUVBb1EVtgUQYXSQHCjDXtbJjsz7PLG
	 /N81IqJgqIQBuD4PaEHq1qftOabn8SuRGd3V+4wORzIGKZg929ouqUPK6PhHx/WOKabID
	 wZQmQFsGj26zF4fJ2WAuQXzRR5Snauq24ZjD9ZPySHwyxsozCR63TGLJVluEP6iJps7Zz
	 Naf8fLFuSCANqku1JopbkLgn85yVT/U7S2kmfohu4mjcs+3QdJt56umYbEOooe+55wg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533547;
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
	bh=+g53ZR5f7rBYdif+DFleOAAB7cWw8a7CQ66kPJHOhPY=;
	b=JUjL0+rOncHWYGrNBJ0jG1W1OQtSF8wWaE1SVvPHzzR6VEO7lvuOEanI2QlAkOckuZ8L
	 +W7V9qfJDvkTmG9wdmX5H4uUX5ducUjqNqxb12MhMGNVuHTXMCV48hY0jbnz9Ll0j+/ST
	 LYYbVDwh57FsoJIO4gmX2BScszMC33J2AuYA1ZvMZtK3Pcf14jH8WAZneIs3PC0pLdGFu
	 SuPPYM0yrrm13ijkbociUo03YSf7DvkbRquEGASOQNgJ3LfFzR2xnrQSsgbxbQfrXkUSF
	 HGTtUBe0DUROqLRBeentGWczYAMjRrxwg7xO9LzhvEvFYK+O2mrHgGIh9vruc+JpHbg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533547;
	bh=+g53ZR5f7rBYdif+DFleOAAB7cWw8a7CQ66kPJHOhPY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=wh6znrLWpe3QcHpGGSroV3yPXR82CqfOpFmaGdB134/SD4LCGA69A3XMYEPAl1V7/
	 A2MkcBacwN7+32oHBtdgILZbS7kZw9uDe/p3u2R9ETF8AYMdrcyevr9HMPxlBsk7m7
	 Hubvbt5Lx+Y3wVValuZKcpDc540QW0dt/vtoYbwZNhZH81SuRyuK5lZi7WSeXFIwHu
	 qPWyd+fS9SyIlKW/my74SMZ6vCZCtoTzfsux5E5tqdPNPI1jt3ANOJDigk7hnCLDTW
	 J2Za2E2X4SZDsbAlJFk+wSwogiL5eCGijWATcH5FpF4MUDyUrjRaie/3Sv3ukxh1Sj
	 TnuSx3sKaRptw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A020160F07;
	Thu, 17 Dec 2026 18:52:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 13F7AF3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:52:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0570840D60
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:52:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r7rOEZ72Tfto for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:52:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4706140D57
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70f;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070f.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4706140D57
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:52:17 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0695.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Thu, 17 Dec
 2026 18:52:07 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 18:52:07 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 0/3] scsi: ufs: Service cyclic tasks, and two cache fixes
Date: Fri, 18 Dec 2026 02:51:50 +0800
Message-ID: <20261217185153.973929-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0009.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510::19) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0695:EE_
X-MS-Office365-Filtering-Correlation-Id: bfca3d9f-bb26-45cd-f4a8-08df5c6ed929
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|52116014|376014|18002099003|38350700014|10067099003|56012099006|261102123227099003|261026121527099003|261022075727099003|261021123027099003|261021121427099003|6133799003|5023799004;
X-Microsoft-Antispam-Message-Info: HLxmRxrD/7pWQDFnmUeGNoGM/50/oAvRPQ5o/4zoYy2y/TydCWJaOqLJ5RaUg/XJ1TaxvSrZclA15Q0vi6rmcEEf4LsO73Hz+0i7nCde9tNVygcaFmzuPbrxB3tktL48KQo05p2tBNBChDR9q65saf2/vr6ClkASD34ygebUD2AOLxJnYhODg27VNCgwPmy921nVD2OT5gTXxPuTA1k4Qqma10O9G0usRByBqV+MAOgNoPSwSaQ/xTnnZjJay23uy7gmUoxqicjSbBiB6DYCGm+hY5Hd1AetMsyLRRoL4TnTTO1OdVyZlHdXsLtMjuDmiMXKHmj0ov4LAi3eFPS76ssLrzf17K1sglbBpTUgOP3pz0eS8zBDwJEST3M984AHnr/4ZCz7tCVrlLLksg/lKM3LWPRnzttVcf3c4ATgTfB88+rGxA7q2Y/NKwg2PmpctJxiWu1bF1XoV0KmwdSHzSd2qL1sNHItcAaacbEsFEAS7FkCnJevErIwoAoG3RNEowwM0cTvFAhm/WVy5FgKn0so8Fc4rKPlFIySojmJKZ9YnFUV1uKtYPkaX2vBkqS+
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(18002099003)(38350700014)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261022075727099003)(261021123027099003)(261021121427099003)(6133799003)(5023799004);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nwIYoyNJ6Ct6612+45tCelzlXzMqQBAPg+4QfBRjK7g7DIE7GOxUwjf4HFmk?=
 =?us-ascii?Q?SOEVsQ9BpMko1cagxgfegUEHH0rAm3zfO2dZGx0xn46YqBQgE9GgIb7PDNSW?=
 =?us-ascii?Q?WuUDLiOBIIp9D7DUz/6InSj/HYeuAbPaJhLpNPm+ZvNU20DCAQZRodi8LPiD?=
 =?us-ascii?Q?BDaKX7vK72Y9C5/W/CsSuMQXaqAMzl3U63n25/iokec63xvws7zQW4K1gQSE?=
 =?us-ascii?Q?muZGAJIFuKk4cK2lsQZ7KrYU2gI2FpokwB8UA9aQupJ/7i4oTJx9iqpdzCKY?=
 =?us-ascii?Q?QnY6wT9uLxK3Vu+vdEi2DL63Vt2mjE03EX9D1It9sISNix9y6UuRFJASRG53?=
 =?us-ascii?Q?lUHKC6CB/5pibqj15aa28kA0haFbsjRqFc/zqE4DiBjgL8HEgNSvMqYJ1ohD?=
 =?us-ascii?Q?6OoViw14kWmgxe00SErKbu/+Q79OaTpwnCZALf9pOND/FC3aXaIkoSZ3enWI?=
 =?us-ascii?Q?H7kJVnbwPR1DuQjrifzgi9gkoWiFKuQOLqiqN9NRpPK28o5wWKiO+y4Ndhof?=
 =?us-ascii?Q?5S6Ck084No/87wXUuur67JZDhxPnVROfqrxvmddijTWMZTOf0PZ6ADPDT+J7?=
 =?us-ascii?Q?nkQg3fcVrUb7igVhv2WAL5O9Uo+7k2++7CV0wnowLtx4SOZH6mQQeI147nBM?=
 =?us-ascii?Q?WgA7ntCFIcXSa72RNc1yUfGz17obdgHgnFjiX16GIvVgyrDELnnSe0e7Bppu?=
 =?us-ascii?Q?xktSGtuXkbsGTZCHkNjnuxfeeXIwZiAv6xlm3jinCmmabp2UoUDFvmbNATJw?=
 =?us-ascii?Q?t7uVwebMFDSgp4irh7Pr9xLGMi5eSoRf3aPHtfxWsQTYbcRXA8/h9xRvX5dU?=
 =?us-ascii?Q?lfyXUAFMLrYlKuluEeEStebvhpMh4DX0SVWjF6SkCsK8/CjPRJSDM/Gu6NOW?=
 =?us-ascii?Q?MKwP/UnDD78sPl53fKoInfBLSsnaivAzmm8vZCWQj2tZFPPc3pQje9nNMI6p?=
 =?us-ascii?Q?C29cl4NDV2IGL0/zwNAwK3S/mRPEgZRyW9v5bZAiZY5KO3nBoRpoeerMuaDo?=
 =?us-ascii?Q?+uwV/Dmiz9hr8b1HqBfM8pfLTctmc5qhCpYB/n1DfWc1hk1m0RGGYAHdFds3?=
 =?us-ascii?Q?ulBBhmitq8SoDoXHB1G5Qyz6Wl+8k9w2nV9CfvpocPEj7fLlNxZBsy7bY7cc?=
 =?us-ascii?Q?QdE1jWmqFF+iM3B3eR1YM4RKjqHOl/GD5sKV9JHph0tMCvwVKTB92/o01CpM?=
 =?us-ascii?Q?EBZUhqdg1WipYYEUiOsoKWEoysOdH2jprGc2csjXiZpt4X71aQAGuxAQVE1q?=
 =?us-ascii?Q?QHNfUPWFRTo7L2KiD7z0o8sSKS4fJQNeFQNILX6CO0o86OKTQwyJjGFfNUXs?=
 =?us-ascii?Q?QYeEUeavsxCCSsaP7SEMz6s9mS3zLZS/MIW5sRDmJHMWmc/sEjDgCiBvS3Ri?=
 =?us-ascii?Q?PYgmBcAG4UIJ95tDVd3WOt3nexnwPk7ozCNS8/sw6g4flxovWggnCivS9YtE?=
 =?us-ascii?Q?qbLrYdJT8dER5vhfkH+2Rk0tTXFuAs6MIvDKR8VUso4muBLoqCUJFvN1qVXY?=
 =?us-ascii?Q?MJl1tMMNU+kxIW1OsZLejadfLGGPclobTWOLnbXrkBRgUxC91HpiF4raqPES?=
 =?us-ascii?Q?mpt8k9zDGr6ySztk6+6T1Ip96D/O2q5b6jnNZnxYd3qvz+mTX8BVf2bmfF9Z?=
 =?us-ascii?Q?GPRJuIMOAN5xPmeOCLSwwMM9tcsUCQOyZILYICljoiL8YjhPp6PHfU2jvJd7?=
 =?us-ascii?Q?KW1hTrgXNDMKjwlcF4HIubAHUgDKUz18qMBDTV7HYf3CjWkDJ5WgXpZv4VUd?=
 =?us-ascii?Q?54P/b+6VlPgvmZ+brXQ364uS6KzZVvo=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfca3d9f-bb26-45cd-f4a8-08df5c6ed929
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:52:07.1725 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: t2zxfZFul8duNX51UBoKEdCbLNAtC4JHoF2HIlsoFDfZsGFeMOturoWCkRXIjSqUSru+nG0mL1DuqgB/MrD3MnG3nsCeA3tguofJBvmEviU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0695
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

Three fixes found while bringing up UFS on a host whose DMA is not
cache coherent:

- Patch 1 services the cyclic tasks in the SCSI block loops, as the
  MMC and SPI-NOR paths do, so a long transfer no longer starves the
  watchdog.
- Patch 2 bounces a buffer that is not cache-line aligned, instead of
  letting the controller move the data to the wrong address.
- Patch 3 flushes the whole descriptor of a WRITE DESCRIPTOR request.
  Nothing sends one yet; "ufs: Descriptor writes and logical unit
  configuration" is the first user.

Joshua Yeong (3):
  scsi: Service the cyclic tasks in the block loops
  ufs: Bounce buffers the controller cannot DMA to directly
  ufs: Flush the whole descriptor of a WRITE DESCRIPTOR request

 drivers/scsi/scsi.c      | 7 +++++++
 drivers/ufs/ufs-uclass.c | 6 +++++-
 2 files changed, 12 insertions(+), 1 deletion(-)

-- 
2.43.0

