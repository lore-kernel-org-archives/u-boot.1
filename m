Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60870606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 07:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=J+Oc7h6b;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jHjOiPq8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D5BF40AD0;
	Wed, 23 Dec 2026 07:52:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KMWlAWAsiI3z; Wed, 23 Dec 2026 07:52:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1836F40AAD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798012338;
	b=eSp9ISmOR3DdAl9XAWWrj5qeNVImj6HT/TN0tm6zenmVG4AbN6RlofJKEHUi44kPqCgw
	 VuUqtTbx7/GTDS33u18kxwZetAHbmRfNabFu2UAKjdZQkeLdWCSlKDFuxNyHN99pUP8bq
	 /Tgs1VqyQabEydcQJzqP3IiOy6cPW9e9JvSwa75S2GQRlwNNEGC48xTakC28YeGvDRfwR
	 shWYSELqRg/9yLHwe81dNh2Z3EO1775YJlYXL6fYFahwBXo2HeQBYEafOv2fj5BC4kbn7
	 4af3oFfuwE1k9xiP4diHD+tMka9cbYmxck5miWus8bPbwNqjEWzIrR2NzgqtRJF0pxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798012338;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=h9xc1IFv8PbH/L+Y2maL1nrAGYJikeoMxB8GMIiTgPo=;
	b=l5o0B47/6JsF1fbaXZrZPb/IQdiTdPujr9O6wvcVZcTxu12lBtKSA+a8+y/JyoxEfzdv
	 vBNVkecMDSHTz53G31rjJDTcoAiuHjuCGm9q1bFdGWFLANOQr/hc+xyFYeRJTujDkdVQt
	 J8+5eWBEDDx4vabIYnzFAQfQJ/oplIXxq5ozKJO90BEsB95Kn38uBQ3PFEinYYxnz/oTL
	 0XcKZehgulrNAu5GLP1KRNqkKMrmo+Ubn1IsAd0QYpHaMMHDzDqGFGyM1e8D2M755cfof
	 KTTmmrJP70mTsnsf6zgf5MQZmE9oD+ZmHQhJgC6jiBtBYGxO8o/+Qw89fGpqdYQ32ZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798012338;
	bh=h9xc1IFv8PbH/L+Y2maL1nrAGYJikeoMxB8GMIiTgPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J+Oc7h6bxke+0dYTooDAHyJQBdLLjT0hYHNf3KFvpFJ6yBeXl1NBBWWM2VFA5HQTX
	 Fi7Y9w74/YBRC/RaauVRO8h6s5CFwHSxNu0pzrqRIF2ZrP2iWTpq73RIKqZ0rPGBFQ
	 vSkNA7uW7bbFehiC5kJRhB/SYodg4nfXdrXpXyB9TsRpd8KW7Dud7itOHIuqhRMk57
	 cF3ZYKJKybgoTmk6Xcjd5RFZuu7LvXPUztO8LNgxnYvMmEEJ5NieYjnd3fRhO+UvJh
	 P3iOQk6aF832Szd212zEUz4Sx1Ny36o76Tk5WM1ADIIgtjIig44DNnYpuY6JsaWJjR
	 1W6tVOI8wsprg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1836F40AAD;
	Wed, 23 Dec 2026 07:52:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 22C52345
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:52:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 08E4080998
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:52:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3UASXfd-5gPE for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 07:52:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AD0C28096E
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=jHjOiPq8
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AD0C28096E
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h9xc1IFv8PbH/L+Y2maL1nrAGYJikeoMxB8GMIiTgPo=;
 b=jHjOiPq8bFlmk6zrcARLWOs7TBj4YH78qaTTKFHdFxfoIV5kasJP27SaSe+LXUprYxCTlpxcd4/LMb47kdQ26ooaGyiHW5AHnhiV02Z5uqfYOYgqGQ05sjPmccxLNGv2nWKQZEn/w+LhpajFWzhOu8gcRYjDOireDdIKejS+Ork17/NDFj+jZ+lostMp3+893biZc38GfFI9rmTmJDgUjYL6yoHknE2jUYzv5J1GJXER3HlaEpnkzALX9gbv2tunIkJsFcPZqQApgc6Q4NzgnruAKiJyoQV320qKonz+Agp281c5IHxKG/DI2GW9asBJutjAaKc0jc35l6cZigrhpw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GV4PR04MB11331.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 23 Dec 2026 07:52:08 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 07:52:08 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Tom Rini <trini@konsulko.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>, iav@iav.lv, Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Simon Glass <sjg@chromium.org>, Marek Vasut <marek.vasut@mailbox.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 u-boot@lists.u-boot-project.org, Nia Su <nia.su@sifive.com>,
 Peng Fan <peng.fan@nxp.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Cole Munz <Munzzyy1@proton.me>, Boon Khai Ng <boon.khai.ng@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 =?iso-8859-1?Q?Jo=E3o?= Loureiro <joaofl@gmail.com>
Subject: Re: [PATCH v4] spi: sf: Probe a flash at the requested speed and mode
Date: Wed, 23 Dec 2026 15:48:05 +0800
Message-ID: <20261223074807.1966916-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261222180541.GF7757@bill-the-cat>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0161.apcprd02.prod.outlook.com
 (2603:1096:4:181::7) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GV4PR04MB11331:EE_
X-MS-PublicTrafficType: Email
client-request-id: ecaa8f3e-ed12-4b88-9219-4dfc457c4852
request-id: 34fd02d5-75aa-445e-6717-08df60c9a502
X-MS-Office365-Filtering-Correlation-Id: 34fd02d5-75aa-445e-6717-08df60c9a502
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|261026140227099003|10067099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|261022105027099003|261026121527099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 97RTLb2djMzF32MN8pJpqisz6PxCIICCZp5eFukCcG9hMgr1omOlc5LkZFMoTJU1McaWMdVeNyGsSjmiJ63Lr/BmfACXiKpuION6QqjLQ3WRn6Sc6Gtc2FvTgd9LDk/5Z+U0J4+kjKZ8Oi868QXo0aSxf0c2MiPMFpQ7scmDQpZ/WJu8DrdDu7XUKb/YLJEBJ5zkDbEVgbcftu/4u0b7cQG4SEaMATg4V3XHZe7XedhaO+pPrhAprtTClRgHZXYDjQ9VIGGFgC++kxrlXJcnt1ZRIjvQmwBUFhpVryyi6/n8VlmD8/9Ur+6UMWxhKZvhOCczicyp6ib4iJzWzKDp75X+7GEXu/fzYi5uFuqJ17TJ0tlVHDDYo2q5du0FWG1xXrZ7cc1NP2uwS+JDhu8O7qBXM46dgTIQstoOW+FiWj257qSGKJ9Z/OcGG2OrwjBMG8/zQ3ozzA3L/lIE9bGgbyjyMhO27caywSJnTKeNvHX6080J2pz6cvmdQpUrQ1vO+W6hPfhs+dxO8r3coxvwB/zpHb9rjg30rr7RLBzUP3KTwKbueAkxOOdjFd95j9fd76t/voArHNSEqlbITETQE/N2wF5zBCTm4+Oa4F63tDQfuRlicJbRNWXdSWYL4ZXi
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261026140227099003)(10067099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261026121527099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PJAePADw4PnjwOnjtT7TOcdnm9l+NT8ZRkqaAR9dJhJ4G55rlzmCfgmYTJgP?=
 =?us-ascii?Q?sF7P6Sqo8WAAaiNAGk7jCmuilKyxKqgdE1ocE1X/2MpDnbyQ1t4fUyYNdq3F?=
 =?us-ascii?Q?zoIjotn+pckXBqxOmLniYLq8EOEpctS2/C/iA5KVfut4/686gr0rg80R0OB3?=
 =?us-ascii?Q?e4ZVhWi2in7gts78MxECBDlaAiKrxhuR8XkKs4dmg8G4PQSAbaNtpvrNuG2R?=
 =?us-ascii?Q?XvLfpqSaD1XttRazqpsdDIWvppDaebugh+U3/UzsVq833sknLGDYCqkbV8aD?=
 =?us-ascii?Q?wHx3CLjZIienCFXwcma/iaajsWaV6ESThb7YEC66Ku8MvxIYZPcJLbZuYySS?=
 =?us-ascii?Q?IBtHoeULwiEXiDZaYV9wkySXBnCJqXA5VlKU5wzrkhnhGaoL5z84dLMm/Pnv?=
 =?us-ascii?Q?xykZHKPWCga5WwK4pk0G8JBI6pNKFAd5l/Z8CarKEPRnrbX7lVcbzMEKkHf+?=
 =?us-ascii?Q?+yx+Xxu7aJ3C5Bmu49owvCzMGoLPuv418Q6yKmOK0nbZvGG3isL4KMGTfXQb?=
 =?us-ascii?Q?P78vKIMJTHlh6kqXKOxzNWHKI/ZkfgRhan3HA9a9Pvsf4Y3Q1sG73LMV6Mvg?=
 =?us-ascii?Q?xK6cVzQKtAPbH+Brc76Aopw+HtJoNIH83uMoSFdDB0s23uyyVHw7SZXCYaSg?=
 =?us-ascii?Q?eIEobe/s5mzvUzH2f44pFeFTF0XlApbTzeLGfFhPxPIOSKsBAEo4NkSWb/HS?=
 =?us-ascii?Q?PVdT5qk1IwviXaS33NfFnfpcylw/cBFNlJHn1IRtAaaFMC5eHdrwfci1y6gr?=
 =?us-ascii?Q?R9qiUHCNMVgzsLurd+ej/y2SRzGMusNjNZTDb16b2laFU+DhoFyVoA6ivxI9?=
 =?us-ascii?Q?Gwfv+HPRvH/o9nX2cPDe8xZRoIIz4MxC11dxoPbW/JfNMThcOsbskB7aMYr3?=
 =?us-ascii?Q?0EnRcAxABNXCnCY/hu5IxI0KhHc5qLmFrlcLSPisZmCPAJ7u7EzlPnoBYSRj?=
 =?us-ascii?Q?RXMe2fvPrk1SyJGKEb34GZTn/mTlP0rsv4WcmwyNLedKse/taUrO0ET00hLA?=
 =?us-ascii?Q?PNvjuP4P/dgVvWvveC7ibmj2wwxPFhC/0E7jBWltkvVuCzcPJmS/ayj2j3HG?=
 =?us-ascii?Q?chMhENHNlsxzNGfkPB4CDGixE7ShtLMWqkU7NDuwJTmHbu3rOiE1B1pfPdW2?=
 =?us-ascii?Q?tEi2W3mqfFc2Xlb1W6kKE9aADgpmiPckZupXAs56NSVCStrtOYohw7McPWvD?=
 =?us-ascii?Q?TjBZ59c5J5cqBOyfxeDKBPg5yXEgpxGr3CaifjFDfcE6JMNMgUjGCJdZaQc3?=
 =?us-ascii?Q?ubCRZkBheZwnQpdN7RrW6Z2LKXM7q8NElyURNTZxogtalgw1VrivnSnH5MqV?=
 =?us-ascii?Q?A0TXN5OI++4iRvPTayaVOg+6HEHoT5iq2tHwpVTsgIZFxmqyuk3F3liFqqeH?=
 =?us-ascii?Q?Z+KUDacThOFZiZ6k2Puud9HCDx4mRj6LEuD6mlWDZHk1DTM+OX2hJ3xAleY6?=
 =?us-ascii?Q?qTGW2LPzTJCgtkssfb0nAzkwAsjd1xIQXBPIf+p/N1S6/HZYBGo1mKa1lIR0?=
 =?us-ascii?Q?E5gQH4AI4/05AxK0yJXYJJVWoqdqtxWnnV+cBLRtPhyJVvBmMw5edjjSTQti?=
 =?us-ascii?Q?D/n0wq3VSE4HvD8S03CbqBcIGs9iJNkq2ZHuExSNvw0gyT0TJo6Z+Z96UZ5T?=
 =?us-ascii?Q?Rd05hic+PuGcUirm/ku8wlcyURxTmeyQGmoriEN5brwYCMxe/PEeIfncL4GJ?=
 =?us-ascii?Q?8IRbztjI+xCXp9o4kdbqlzXtHmjM9DkvQ22b0aS/nDAGrCH8P7VtDT2qyEDp?=
 =?us-ascii?Q?SzwrKgTku5nGiShb/XihQQusRu8+6xnqOtskpdHwivhNfkPP46Ye?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34fd02d5-75aa-445e-6717-08df60c9a502
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:52:08.4519 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RqT6Qlb8szGRnvWl/7DtrEXes2jw4KuOJDDJ3GUafjm7c89lWd+7g0FvH6r6U6BccKPCjxk3MSFeBDrwJSPzMvEXut0T6r804IwLLDOa06xKB2NYofNsJiGURspc9s8V
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB11331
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,T_SPF_PERMERROR,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 12:05:41 -0600 Tom Rini <trini@konsulko.com> wrote:

> On Mon, Dec 21, 2026 at 06:54:41PM +0000, Igor Velkov via B4 Relay wrote:
> 
> > From: Igor Velkov <iav@iav.lv>
> > 
> > 'sf probe <bus>:<cs> <speed> [<mode>]' ignores the speed and the mode
> > for a flash that has a device tree node: the probe, and with it the
> > JEDEC ID read, runs at spi-max-frequency and in the device tree mode.
> > The requested values reach the controller only after the probe, through
> > spi_set_speed_mode(), while slave->max_hz and slave->mode keep the
> > device tree values. Without a mode, sf probe passes
> > CONFIG_SF_DEFAULT_MODE, so after the probe the controller runs in that
> > mode rather than in the device tree one. A mode given once also stays
> > in the controller for later probes without one, since the bus still
> > caches the device tree mode and the bus claim does not reprogram it.
> > 
> > On ROCK Pi 4A the device tree sets spi-max-frequency = <108000000> and
> > the flash does not answer at the resulting clock, at any requested
> > speed:
> > 
> >   => sf probe 1:0 1000000
> >   jedec_spi_nor flash@0: unrecognized JEDEC id bytes: ff, ff, ff
> > 
> > Add _spi_get_bus_and_cs_at() to the SPI uclass. It probes a slave that
> > has platform data with the requested speed and mode and restores the
> > platform data right after the probe, so the slave keeps the requested
> > values and the platform data stays as the device tree set it. With
> > dt_mode it keeps the device tree mode. Add spi_flash_probe_at() on top
> > of it and use it in sf probe with an explicit speed; without a mode
> > argument the device tree mode stays. A speed above spi-max-frequency is
> > honoured, as it already is after the probe. The other callers of
> > spi_flash_probe() and _spi_get_bus_and_cs() do not change.
> > 
> > With this change:
> > 
> >   => sf probe 1:0 1000000
> >   SF: Detected xt25f32 with page size 256 Bytes, erase size 4 KiB, total 4 MiB
> > 
> > Add a sandbox test for it.
> > 
> > Signed-off-by: Igor Velkov <iav@iav.lv>
> > Reviewed-by: Simon Glass <sjg@chromium.org>
> > ---
> > Tested in sandbox (the new test fails at slave->max_hz without the
> > change, and at the controller mode with v2) and, with v3, on ROCK Pi 4A
> > with U-Boot proper chainloaded: sf probe 1:0 at 1 and 10 MHz detects
> > the flash, without a speed it reads ff ff ff at the DT 108 MHz, modes 0
> > and 3 detect it, modes 1 and 2 read ff ff ff. With v2, modes 1 and 2
> > detect it, and the next 'sf probe 1:0 1000000' reads ff ff ff.
> > ---
> > Changes in v4:
> > - Rebase on next (conflict in test/dm/sf.c), no code change
> > - Add the SPI-NOR maintainers, missing in v3
> > - Link to v3: https://lore.kernel.org/r/20261027-spi-probe-speed-v3-1-33e056720925@iav.lv
> 
> FWIW, I was waiting until the RELR changes came in, as that saves us a

What is RELR changes? Some compiler stuff?

Thanks
Peng

> bunch of space on arm/arm64, and I think v3 pushed one platform just
> over the edge on link size, while being an entirely reasonable change /
> fix to otherwise make.
> 
> -- 
> Tom
> 
