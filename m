Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDA9606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=J8zKE48j
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 24096827BA;
	Fri, 18 Dec 2026 21:31:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mnnc_8ld39og; Fri, 18 Dec 2026 21:31:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0768582792
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797629468;
	b=k8C06Gsz01cwnzx7Ou+9EPCyunpt/LI79AVg6u2TSJiT0XOe383+dffk4tUWiMS93XAk
	 cVLFqDQBq/O4Gkb8RRjtjApbt+BHQP6wk3vvch48lqRqJei5gjhR0I3Qponn0SEZxc55q
	 hYrO4OwlVddCpsq0NSVBbJOuRCk3Aeq5qIyKYaWmJj6d+DSvEL22q9FIKBIVo/700p0Nq
	 HkAeqTjP8ajxQ7QTZIfG/Ykf7hbv9nWFlMCMAulzG90Z4dDpKsE+cvTU6UpnARrjBKMRz
	 xny9BxbOKNt1QKu5l9CNzT4d/MxW1MCJg0u0JRKzHz2YBXw8fCqOuFuv024J8wCpVqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797629468;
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
	bh=DyWs+oEH2XjNQOY0sJZJm2q/qeSbzcxvmwiKo72jFxg=;
	b=Xa+F4Mu3LGjcmZWc7imreO4eSsjgGsgbhrOi/SWXygTII7gz1bjlvR7ZX/FKdXsDFtrE
	 TZuw188xc2drLlq2yO/VPIiMfw7HmF5b5trk2b3Q2NobwS1OaeaXJZVmo/VUb7dzThZq6
	 xUWk7nvZ1OJU5yKjcKswp1NOLWvmJ4QglJ14w134r4C5oYchzNee9WSSIeTeCgRJ0Y1Lt
	 3ZOF2ECrc2D4VZzUctl98IRJjNBZGaKozotgRDMDkhbW2TgpAweofMCov60xV9nDDPl1t
	 YOSTRls+3DCbD/Uy1PrJCldBH9TDXM75C076mwhHqFa2Kp+rIv1IpOoD3gH2TEtoFuw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797629468;
	bh=DyWs+oEH2XjNQOY0sJZJm2q/qeSbzcxvmwiKo72jFxg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J8zKE48j3rX7UgBosCVefuJgUAu+wSwEdS887CUgTjGX3h1o1qrD9BY87Y3OHRieq
	 u8HRPmLsHBiv0VX6IoCGS70wvFgvdOUApCX2UOHrlBJGgiU2MmHmE8jWQFGZk9A9yZ
	 OnKwSP38u8V1PlWKLv/C/oApRyEbSg2f8KL9QIEtqAgrKqF32XkqZ7hL32fg0gEUmJ
	 diWdYok3A0bopbbpHAbxVUN0hPbNY5Q3ZjGE2CW/RXV8ymiTm9Sih4FmmrB0k14NFK
	 bf88ElGMSKf7J3zfDBQZhFzfSSFE//2kndPUN78sp0nRk4elJQ6BnZ6HNtr/36uWaM
	 RgzUEcnzlJk+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0768582792;
	Fri, 18 Dec 2026 21:31:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B3B7B9DF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:31:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A42A38274E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:31:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MPNNnwmG0O-U for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:31:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D77A382542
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
 by smtp1.osuosl.org (Postfix) with ESMTPS id D77A382542
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:31:00 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0838.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 21:30:54 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 21:30:54 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 2/4] pinctrl: starfive: Add the JHB100 pinctrl core and system
 domains
Date: Sat, 19 Dec 2026 05:30:32 +0800
Message-ID: <20261218213034.3992554-3-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 3ffed057-6cbd-4967-719e-08df5d4e326d
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|22082099003|261026121527099003|38350700014|10067099003|56012099006|261021123027099003|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261022075727099003|261009223027099003|261009221727099003|261009223327099003|261009221227099003|261009220027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: ILq5Jko91giWekglzhZjVV03vM7AyAKORp8rgMc/txN3IYblomDx3iQEDrw7MoKDuPf73aizEF/QYkI19NLJWOyjMGHNNp2bA2kipikdCDiU5izIDFx5Os7K+7/YQt7tnfxzSHsaQK3Ud9GQ7l7Xpc0FeAZ2gArMSM2NGL5e1TrJLr2Lga8p07jPTNjaBa5L5GkMCwIeJuFPZBx8rSPc8Vrs4EFGhk3Vcl49VuQWAhCPk2zvGyg0cOS+tphkkZNglPUQ2k3/xad3GRT6tQ+kLtbycdkRfcgLOmIZT/EqFz0ggxvsycPrd2aefNSYGdN89Ab/tiwVRolDW5z91vZ+qvz5Su/SInwduGg/wej2RRKXk3N2qgp9MzAz+XThPyct339TfBFDXy5EjtyBgfvj5i6tU4/gNW+tss4MtgxgKds+Cdr4Xr9cVaUdKmr2mFFh+SNKKfiAe6EK+Tkx3oSiesI343/5McoPS/y8bbL3moafcRjhSVS7AcwSvshtVJi0wUJGWmNngZPeAagvYvctkaV6zts7LygSx0lajeAbRXQM2813qJyNrAKDgNmOAktn
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(22082099003)(261026121527099003)(38350700014)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261009223027099003)(261009221727099003)(261009223327099003)(261009221227099003)(261009220027099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mzH8McMb+/x1D1kZJ24tMNjmWkOH2WUiYJNwR68bmbdRnuQUu0P83TC5Z3Zb?=
 =?us-ascii?Q?f4E1oSZvo5/mf4TDh+3x75p+Ve8WlixUSsxdz8ctehyvWEnu73TmCS15Khke?=
 =?us-ascii?Q?H519Udy95EKDWEqc2+7R5qvYxjDEhtcmBDaDrdNknP+eYYD12JaPdsYLFcNr?=
 =?us-ascii?Q?9xKjZ7mcyNRgbf8E9DaqV5Q7xf8pkvEDVShObatfbD76jxSdcEEkjCtN6Z4Y?=
 =?us-ascii?Q?cJ+9VwlfLNJgvYER796EwD+FmylOPIZ/E0BDGwYdJtxzOhKL7Yhgtm3a9i/f?=
 =?us-ascii?Q?f2JkilcS0/7KvcJBN2omrTBL8Pi7ZUcgkNrrO9cy7hQ5dE0mxES+eGiMmTkl?=
 =?us-ascii?Q?EUOdjbKwc1dM/ZAl/B0bOdsn5iz216PkCu04YJjfqRYga2hcZVJPnFIO0yQS?=
 =?us-ascii?Q?6u7f6RjuPnRJhGTnCBJ9UvPh1/3qmUAYmMcoJXVT/f4p9akQZhh9qJlNKALl?=
 =?us-ascii?Q?Hj7+EvdTtwRjWAddXwPEtCDPj4uZar2LbsHPpeO0shnqjbfGD/zfDbQYCIQC?=
 =?us-ascii?Q?jUyQ7IVtGNhvCkNV+r+6JEu4mRlFmcHRjBHoR4Bf7WYSA3k688tQWtTU7jXq?=
 =?us-ascii?Q?EMAqSE9WdoISqDEf1CqAEyFNX6mwPiD6YdRx2D8Dl/+bA9jqycENLaHHEBAT?=
 =?us-ascii?Q?ug21IiNekfDB8iljzyKFrW3jrSL+Zs53CmseU+aV7XwzWbuTPFo49+4wnEaD?=
 =?us-ascii?Q?kSc3sNH5UwLkgCPXB8RwF5Pm2R9yyjPnb/MyaP0PhEvFR/x48+ppAW5/lAjb?=
 =?us-ascii?Q?idcrzKGqZM7TcByJ1i3UqC6GTx2E34r2H16B16M2OJwUTYW/2Dvv7pfBHa2U?=
 =?us-ascii?Q?MSB7Kaw+4fI1AFrv8LOjTAAsXhDheqvi5pL8piWnBNB1U1koGCuOujTLmZEi?=
 =?us-ascii?Q?cPscgjyUWqwEV2GX+E/jf+30GFA4wJd/Yq37ywjCKaBpCyRtZseelEL1nVw6?=
 =?us-ascii?Q?T1FzS3g+1rhnBjF6RAUWCHnG5pSc/5hFbOxpzWsxDwaCLR46mf2f+aoaEZlG?=
 =?us-ascii?Q?r+BgWyDfKc6xLZe9dOyrjFI8oOOBbKn0zEnuc2vba6Bab7dZWpKwU6gyKNcB?=
 =?us-ascii?Q?N33ffkv6Mh7h0x4nhtdx1L+1UqF3tvwB5O/+DPix/c+l5JcH9KtmzoHGPMgi?=
 =?us-ascii?Q?HYBy3GCLqCIWXnDlKY405oPejMDmjnLqcL5EP2+DO08ngJmDDTfrgPXIV2JL?=
 =?us-ascii?Q?yGum863LWZr6gle20Udf9YtbSNnP4OD24+tN0H5+WxjfuEW2mFiAyjYLrtnQ?=
 =?us-ascii?Q?MRU/F9Xs17KA1mhTYu+IWoupaWH98/t9MMDAnoCmyPBpS+PZqra4VX9NslNb?=
 =?us-ascii?Q?yUliEE31rLwANlFCbdeOq2gteqJ7vXo4oLhNUiBh2jquG0jQhx4B5tNxF5aO?=
 =?us-ascii?Q?5LqtUqfATlT7oCzYojmKEJck+qWPP3lDGkxN50o6u6TOLeHSZ7gpyw95ERUb?=
 =?us-ascii?Q?jnUR0i1FkuYyoyCD2ZL18WkBmn/S6uosJtX0vQDbHefBdDW3giijxiNfOJk0?=
 =?us-ascii?Q?D/BriCXxkhQ9wwZlFMC4kbWmZt0c6fwnJo5UJadVmrxl+ylOOORtRYRQpoQx?=
 =?us-ascii?Q?IgPSeRSJgHBscHHi8BRDhX1DATWeSutippziMMCqOeoHVaMdRkUfsfQs6GEC?=
 =?us-ascii?Q?5/NrlwEYDtvDp2N+ziwTJ3bRKEe691sBn0c93iYj/tgoYH3eyPHxlwoSbEQj?=
 =?us-ascii?Q?ttRETysnkxlQmGYEmIFK0G7LPpZ0L1xMqX1O8/2heR5hrj0cctEicfm0zStM?=
 =?us-ascii?Q?voOaPcnoo7nntIkFcggIH3/3//JDdQM=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ffed057-6cbd-4967-719e-08df5d4e326d
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:30:54.7811 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RST0nv/6tfnzeJmdF7B6lH4RM71uLJyTgOqCoA4QjfWKfccqACR9s0N+3GuJix9RQjeXA4Wb7V+Fow8xqAdtkCOIsjEp6NW4SYhOSa+22BY=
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the core of the combined pinctrl and GPIO driver for the StarFive
JHB100 and the pin tables of the four system domains, SYS0, SYS0H,
SYS1 and SYS2. Pad configuration covers bias, drive strength, slew
rate, schmitt trigger and input enable, with the separate RGMII, I3C
and VGA/ADC pad layouts handled individually.

SYS0 and SYS2 are also built for SPL. SYS0H and SYS1 are only built for
U-Boot proper, to keep SPL within its size limit.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 MAINTAINERS                                   |   1 +
 drivers/pinctrl/starfive/Kconfig              |  13 +-
 drivers/pinctrl/starfive/Makefile             |   7 +
 .../starfive/pinctrl-starfive-jhb100-sys0.c   | 100 +++
 .../starfive/pinctrl-starfive-jhb100-sys0h.c  | 108 +++
 .../starfive/pinctrl-starfive-jhb100-sys1.c   | 104 +++
 .../starfive/pinctrl-starfive-jhb100-sys2.c   | 184 +++++
 .../starfive/pinctrl-starfive-jhb100.c        | 650 ++++++++++++++++++
 .../starfive/pinctrl-starfive-jhb100.h        |  71 ++
 9 files changed, 1237 insertions(+), 1 deletion(-)
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys0.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys0h.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys1.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys2.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100.h

diff --git a/MAINTAINERS b/MAINTAINERS
index ed95c15559a..289a7729cbd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1602,6 +1602,7 @@ F:	arch/riscv/include/asm/arch-jhb100/
 F:	board/starfive/jhb100/
 F:	drivers/clk/starfive/clk-jhb100*
 F:	drivers/misc/starfive-jhb100-io-domain.c
+F:	drivers/pinctrl/starfive/pinctrl-starfive-jhb100*
 F:	drivers/reset/reset-jhb100.c
 F:	include/dt-bindings/*/starfive,jhb100-*.h
 
diff --git a/drivers/pinctrl/starfive/Kconfig b/drivers/pinctrl/starfive/Kconfig
index 1b859c863e2..2f8bf0fbe3f 100644
--- a/drivers/pinctrl/starfive/Kconfig
+++ b/drivers/pinctrl/starfive/Kconfig
@@ -14,7 +14,7 @@ config SPL_PINCTRL_STARFIVE_JH7110
 
 config PINCTRL_STARFIVE
 	bool "Pinctrl driver for StarFive SoC"
-	depends on PINCTRL_FULL && STARFIVE_JH7110
+	depends on PINCTRL_FULL && (STARFIVE_JH7110 || STARFIVE_JHB100)
 	help
 	  Say yes here to support pin control on the StarFive RISC-V SoC.
 	  This also provides an interface to the GPIO pins not used by other
@@ -26,3 +26,14 @@ config PINCTRL_STARFIVE_JH7110
 	depends on  PINCTRL_STARFIVE
 	help
 	  This selects the pinctrl driver for JH7110 starfive.
+
+config PINCTRL_STARFIVE_JHB100
+	bool "Pinctrl and GPIO driver for StarFive JHB100 SoC"
+	depends on PINCTRL_STARFIVE && DM_GPIO
+	select STARFIVE_JHB100_IODOMAIN
+	select SPL_STARFIVE_JHB100_IODOMAIN if SPL_PINCTRL && SPL_MISC
+	help
+	  Support for the pin controllers of the StarFive JHB100 SoC.
+	  Each pin domain of the SoC is one controller, which selects
+	  the pin function and the pad configuration and provides the
+	  pins as GPIOs.
diff --git a/drivers/pinctrl/starfive/Makefile b/drivers/pinctrl/starfive/Makefile
index d00fd672c56..e143ba8c4e4 100644
--- a/drivers/pinctrl/starfive/Makefile
+++ b/drivers/pinctrl/starfive/Makefile
@@ -3,3 +3,10 @@
 # SoC Drivers
 obj-$(CONFIG_$(PHASE_)PINCTRL_STARFIVE_JH7110)	+= pinctrl-jh7110.o
 obj-$(CONFIG_$(PHASE_)PINCTRL_STARFIVE_JH7110)	+= pinctrl-jh7110-sys.o pinctrl-jh7110-aon.o
+obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100.o
+obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-sys0.o
+obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-sys2.o
+ifndef CONFIG_SPL_BUILD
+obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-sys0h.o
+obj-$(CONFIG_PINCTRL_STARFIVE_JHB100)	+= pinctrl-starfive-jhb100-sys1.o
+endif
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys0.c b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys0.c
new file mode 100644
index 00000000000..71c7afcf156
--- /dev/null
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys0.c
@@ -0,0 +1,100 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Pinctrl / GPIO driver for StarFive JHB100 SoC Systop sys0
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
+#define JHB100_SYSTOP_SYS0_NGPIO		4
+#define JHB100_SYSTOP_SYS0_PADCFG_BASE		0x0c
+
+/* registers */
+#define JHB100_SYSTOP_SYS0_GPIO_O_SEL		0x038
+#define JHB100_SYSTOP_SYS0_GPIO_OEN_SEL		0x03c
+#define JHB100_SYSTOP_SYS0_GPIOIN		0x040
+#define JHB100_SYSTOP_SYS0_FUNC_SEL		0x044
+
+#define JHB100_SYSTOP_SYS0_GPIOEN0		0x048
+#define JHB100_SYSTOP_SYS0_GPIOIS0		0x04c
+#define JHB100_SYSTOP_SYS0_GPIOIC0		0x050
+#define JHB100_SYSTOP_SYS0_GPIOIE0		0x054
+#define JHB100_SYSTOP_SYS0_GPIOIHL0		0x058
+#define JHB100_SYSTOP_SYS0_GPIOIBE0		0x05c
+#define JHB100_SYSTOP_SYS0_GPIOIEV0		0x060
+
+static const struct jhb100_gpio_func_sel
+	jhb100_systop_sys0_func_sel[4] = {
+	[0]	= { 0x44,	0,	1 },
+	[1]	= { 0x44,	2,	1 },
+	[2]	= { 0x44,	4,	1 },
+	[3]	= { 0x44,	6,	1,	1 },
+};
+
+static void jhb100_systop_sys0_init_hw(struct udevice *dev)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+
+	/* mask all GPIO interrupts */
+	writel(0U, priv->base + JHB100_SYSTOP_SYS0_GPIOEN0);
+	/* clear all interrupts */
+	writel(0U, priv->base + JHB100_SYSTOP_SYS0_GPIOIC0);
+}
+
+static int jhb100_systop_sys0_get_padcfg_base(struct udevice *dev, u32 pin)
+{
+	if (pin < JHB100_SYSTOP_SYS0_NGPIO)
+		return JHB100_SYSTOP_SYS0_PADCFG_BASE;
+	puts("Not a valid SYSTOP SYS0 pin number!\n");
+	return -1;
+}
+
+static const struct jhb100_pinctrl_soc_info jhb100_systop_sys0_pinctrl_info = {
+	.npins				= ARRAY_SIZE(jhb100_systop_sys0_func_sel),
+	.ngpios				= JHB100_SYSTOP_SYS0_NGPIO,
+	.name				= "SYSTOP_SYS0_GPIO",
+	.gpio_o_sel_reg_base		= JHB100_SYSTOP_SYS0_GPIO_O_SEL,
+	.gpio_o_sel_mask		= GENMASK(0, 0),
+	.gpio_oen_sel_reg_base		= JHB100_SYSTOP_SYS0_GPIO_OEN_SEL,
+	.gpio_oen_sel_mask		= GENMASK(0, 0),
+	.gpio_func_sel_reg_base		= JHB100_SYSTOP_SYS0_FUNC_SEL,
+	.gpio_func_sel_mask		= GENMASK(1, 0),
+	.gpioin_reg_base		= JHB100_SYSTOP_SYS0_GPIOIN,
+	.func_sel			= jhb100_systop_sys0_func_sel,
+	.gpio_init_hw			= jhb100_systop_sys0_init_hw,
+	.get_padcfg_base		= jhb100_systop_sys0_get_padcfg_base,
+	.debouce_width_mask		= GENMASK(31, 15),
+};
+
+static int jhb100_systop_sys0_pinctrl_probe(struct udevice *dev)
+{
+	struct jhb100_pinctrl_soc_info *info =
+		(struct jhb100_pinctrl_soc_info *)dev_get_driver_data(dev);
+
+	return starfive_pinctrl_probe(dev, info);
+}
+
+static const struct udevice_id jhb100_systop_sys0_pinctrl_ids[] = {
+	{
+		.compatible = "starfive,jhb100-sys0-pinctrl",
+		.data = (ulong)&jhb100_systop_sys0_pinctrl_info,
+	},
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(jhb100_systop_sys0_pinctrl) = {
+	.name		= "starfive-jhb100-sys-pinctrl-systop-sys0",
+	.id		= UCLASS_PINCTRL,
+	.of_match	= jhb100_systop_sys0_pinctrl_ids,
+	.priv_auto	= sizeof(struct starfive_pinctrl_priv),
+	.ops		= &starfive_pinctrl_ops,
+	.probe		= jhb100_systop_sys0_pinctrl_probe,
+	.bind		= starfive_pinctrl_bind,
+};
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys0h.c b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys0h.c
new file mode 100644
index 00000000000..de951a7866f
--- /dev/null
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys0h.c
@@ -0,0 +1,108 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Pinctrl / GPIO driver for StarFive JHB100 SoC Systop sys0h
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
+#define JHB100_SYSTOP_SYS0H_NGPIO		12
+#define JHB100_SYSTOP_SYS0H_PADCFG_BASE		0x04
+
+/* registers */
+#define JHB100_SYSTOP_SYS0H_GPIO_O_SEL		0x034
+#define JHB100_SYSTOP_SYS0H_GPIO_OEN_SEL	0x038
+#define JHB100_SYSTOP_SYS0H_GPIOIN		0x03c
+#define JHB100_SYSTOP_SYS0H_FUNC_SEL		0x040
+
+#define JHB100_SYSTOP_SYS0H_GPIOEN0		0x044
+#define JHB100_SYSTOP_SYS0H_GPIOIS0		0x048
+#define JHB100_SYSTOP_SYS0H_GPIOIC0		0x04c
+#define JHB100_SYSTOP_SYS0H_GPIOIE0		0x050
+#define JHB100_SYSTOP_SYS0H_GPIOIHL0		0x054
+#define JHB100_SYSTOP_SYS0H_GPIOIBE0		0x058
+#define JHB100_SYSTOP_SYS0H_GPIOIEV0		0x05c
+
+static const struct jhb100_gpio_func_sel
+	jhb100_systop_sys0h_func_sel[12] = {
+	[0]	= { 0x40,	0,	1 },
+	[1]	= { 0x40,	2,	1 },
+	[2]	= { 0x40,	4,	1 },
+	[3]	= { 0x40,	6,	1 },
+	[4]	= { 0x40,	8,	1 },
+	[5]	= { 0x40,	10,	1 },
+	[6]	= { 0x40,	12,	1 },
+	[7]	= { 0x40,	14,	1,	1 },
+	[8]	= { 0x40,	16,	3 },
+	[9]	= { 0x40,	18,	3 },
+	[10]	= { 0x40,	20,	2 },
+	[11]	= { 0x40,	22,	2 },
+};
+
+static void jhb100_systop_sys0h_init_hw(struct udevice *dev)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+
+	/* mask all GPIO interrupts */
+	writel(0U, priv->base + JHB100_SYSTOP_SYS0H_GPIOEN0);
+	/* clear all interrupts */
+	writel(0U, priv->base + JHB100_SYSTOP_SYS0H_GPIOIC0);
+}
+
+static int jhb100_systop_sys0h_get_padcfg_base(struct udevice *dev, u32 pin)
+{
+	if (pin < JHB100_SYSTOP_SYS0H_NGPIO)
+		return JHB100_SYSTOP_SYS0H_PADCFG_BASE;
+	puts("Not a valid SYSTOP SYS0H pin number!\n");
+	return -1;
+}
+
+static const struct jhb100_pinctrl_soc_info jhb100_systop_sys0h_pinctrl_info = {
+	.npins				= ARRAY_SIZE(jhb100_systop_sys0h_func_sel),
+	.ngpios				= JHB100_SYSTOP_SYS0H_NGPIO,
+	.name				= "SYSTOP_SYS0H_GPIO",
+	.gpio_o_sel_reg_base		= JHB100_SYSTOP_SYS0H_GPIO_O_SEL,
+	.gpio_o_sel_mask		= GENMASK(0, 0),
+	.gpio_oen_sel_reg_base		= JHB100_SYSTOP_SYS0H_GPIO_OEN_SEL,
+	.gpio_oen_sel_mask		= GENMASK(0, 0),
+	.gpio_func_sel_reg_base		= JHB100_SYSTOP_SYS0H_FUNC_SEL,
+	.gpio_func_sel_mask		= GENMASK(1, 0),
+	.gpioin_reg_base		= JHB100_SYSTOP_SYS0H_GPIOIN,
+	.func_sel			= jhb100_systop_sys0h_func_sel,
+	.gpio_init_hw			= jhb100_systop_sys0h_init_hw,
+	.get_padcfg_base		= jhb100_systop_sys0h_get_padcfg_base,
+	.debouce_width_mask		= GENMASK(31, 15),
+};
+
+static int jhb100_systop_sys0h_pinctrl_probe(struct udevice *dev)
+{
+	struct jhb100_pinctrl_soc_info *info =
+		(struct jhb100_pinctrl_soc_info *)dev_get_driver_data(dev);
+
+	return starfive_pinctrl_probe(dev, info);
+}
+
+static const struct udevice_id jhb100_systop_sys0h_pinctrl_ids[] = {
+	{
+		.compatible = "starfive,jhb100-sys0h-pinctrl",
+		.data = (ulong)&jhb100_systop_sys0h_pinctrl_info,
+	},
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(jhb100_systop_sys0h_pinctrl) = {
+	.name		= "starfive-jhb100-sys-pinctrl-systop-sys0h",
+	.id		= UCLASS_PINCTRL,
+	.of_match	= jhb100_systop_sys0h_pinctrl_ids,
+	.priv_auto	= sizeof(struct starfive_pinctrl_priv),
+	.ops		= &starfive_pinctrl_ops,
+	.probe		= jhb100_systop_sys0h_pinctrl_probe,
+	.bind		= starfive_pinctrl_bind,
+};
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys1.c b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys1.c
new file mode 100644
index 00000000000..374d074ec25
--- /dev/null
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys1.c
@@ -0,0 +1,104 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Pinctrl / GPIO driver for StarFive JHB100 SoC Systop sys1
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
+#define JHB100_SYSTOP_SYS1_NGPIO		8
+#define JHB100_SYSTOP_SYS1_PADCFG_BASE		0x04
+
+/* registers */
+#define JHB100_SYSTOP_SYS1_GPIO_O_SEL		0x024
+#define JHB100_SYSTOP_SYS1_GPIO_OEN_SEL		0x028
+#define JHB100_SYSTOP_SYS1_GPIOIN		0x02c
+#define JHB100_SYSTOP_SYS1_FUNC_SEL		0x030
+
+#define JHB100_SYSTOP_SYS1_GPIOEN0		0x034
+#define JHB100_SYSTOP_SYS1_GPIOIS0		0x038
+#define JHB100_SYSTOP_SYS1_GPIOIC0		0x03c
+#define JHB100_SYSTOP_SYS1_GPIOIE0		0x040
+#define JHB100_SYSTOP_SYS1_GPIOIHL0		0x044
+#define JHB100_SYSTOP_SYS1_GPIOIBE0		0x048
+#define JHB100_SYSTOP_SYS1_GPIOIEV0		0x04c
+
+static const struct jhb100_gpio_func_sel
+	jhb100_systop_sys1_func_sel[8] = {
+	[0]	= { 0x30,	0,	3 },
+	[1]	= { 0x30,	2,	3 },
+	[2]	= { 0x30,	4,	3 },
+	[3]	= { 0x30,	6,	3 },
+	[4]	= { 0x30,	8,	3 },
+	[5]	= { 0x30,	10,	3 },
+	[6]	= { 0x30,	12,	3 },
+	[7]	= { 0x30,	14,	3,	1 },
+};
+
+static void jhb100_systop_sys1_init_hw(struct udevice *dev)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+
+	/* mask all GPIO interrupts */
+	writel(0U, priv->base + JHB100_SYSTOP_SYS1_GPIOEN0);
+	/* clear all interrupts */
+	writel(0U, priv->base + JHB100_SYSTOP_SYS1_GPIOIC0);
+}
+
+static int jhb100_systop_sys1_get_padcfg_base(struct udevice *dev, u32 pin)
+{
+	if (pin < JHB100_SYSTOP_SYS1_NGPIO)
+		return JHB100_SYSTOP_SYS1_PADCFG_BASE;
+	puts("Not a valid SYSTOP SYS1 pin number!\n");
+	return -1;
+}
+
+static const struct jhb100_pinctrl_soc_info jhb100_systop_sys1_pinctrl_info = {
+	.npins				= ARRAY_SIZE(jhb100_systop_sys1_func_sel),
+	.ngpios				= JHB100_SYSTOP_SYS1_NGPIO,
+	.name				= "SYSTOP_SYS1_GPIO",
+	.gpio_o_sel_reg_base		= JHB100_SYSTOP_SYS1_GPIO_O_SEL,
+	.gpio_o_sel_mask		= GENMASK(0, 0),
+	.gpio_oen_sel_reg_base		= JHB100_SYSTOP_SYS1_GPIO_OEN_SEL,
+	.gpio_oen_sel_mask		= GENMASK(0, 0),
+	.gpio_func_sel_reg_base		= JHB100_SYSTOP_SYS1_FUNC_SEL,
+	.gpio_func_sel_mask		= GENMASK(1, 0),
+	.gpioin_reg_base		= JHB100_SYSTOP_SYS1_GPIOIN,
+	.func_sel			= jhb100_systop_sys1_func_sel,
+	.gpio_init_hw			= jhb100_systop_sys1_init_hw,
+	.get_padcfg_base		= jhb100_systop_sys1_get_padcfg_base,
+	.debouce_width_mask		= GENMASK(31, 15),
+};
+
+static int jhb100_systop_sys1_pinctrl_probe(struct udevice *dev)
+{
+	struct jhb100_pinctrl_soc_info *info =
+		(struct jhb100_pinctrl_soc_info *)dev_get_driver_data(dev);
+
+	return starfive_pinctrl_probe(dev, info);
+}
+
+static const struct udevice_id jhb100_systop_sys1_pinctrl_ids[] = {
+	{
+		.compatible = "starfive,jhb100-sys1-pinctrl",
+		.data = (ulong)&jhb100_systop_sys1_pinctrl_info,
+	},
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(jhb100_systop_sys1_pinctrl) = {
+	.name		= "starfive-jhb100-sys-pinctrl-systop-sys1",
+	.id		= UCLASS_PINCTRL,
+	.of_match	= jhb100_systop_sys1_pinctrl_ids,
+	.priv_auto	= sizeof(struct starfive_pinctrl_priv),
+	.ops		= &starfive_pinctrl_ops,
+	.probe		= jhb100_systop_sys1_pinctrl_probe,
+	.bind		= starfive_pinctrl_bind,
+};
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys2.c b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys2.c
new file mode 100644
index 00000000000..e0a704cae7a
--- /dev/null
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys2.c
@@ -0,0 +1,184 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Pinctrl / GPIO driver for StarFive JHB100 SoC Systop sys2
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
+#define JHB100_SYSTOP_SYS2_NGPIO		37
+#define JHB100_SYSTOP_SYS2_PADCFG_BASE		0x10
+
+/* registers */
+#define JHB100_SYSTOP_SYS2_GPIO_O_SEL		0x0bc
+#define JHB100_SYSTOP_SYS2_GPIO_OEN_SEL		0x0c4
+#define JHB100_SYSTOP_SYS2_GPIOIN		0x0cc
+#define JHB100_SYSTOP_SYS2_FUNC_SEL		0x0d4
+
+#define JHB100_SYSTOP_SYS2_GPIOEN0		0x0e0
+#define JHB100_SYSTOP_SYS2_GPIOEN1		0x0e4
+#define JHB100_SYSTOP_SYS2_GPIOIS0		0x0e8
+#define JHB100_SYSTOP_SYS2_GPIOIS1		0x0ec
+#define JHB100_SYSTOP_SYS2_GPIOIC0		0x0f0
+#define JHB100_SYSTOP_SYS2_GPIOIC1		0x0f4
+#define JHB100_SYSTOP_SYS2_GPIOIE0		0x0f8
+#define JHB100_SYSTOP_SYS2_GPIOIE1		0x0fc
+#define JHB100_SYSTOP_SYS2_GPIOIHL0		0x100
+#define JHB100_SYSTOP_SYS2_GPIOIHL1		0x104
+#define JHB100_SYSTOP_SYS2_GPIOIBE0		0x108
+#define JHB100_SYSTOP_SYS2_GPIOIBE1		0x10c
+#define JHB100_SYSTOP_SYS2_GPIOIEV0		0x110
+#define JHB100_SYSTOP_SYS2_GPIOIEV1		0x114
+
+/*
+ * SPL only needs pins 0-31 (UART0-14 TX/RX use pad indices 0-31).
+ * Pins 32-36 are non-UART pads not used in SPL.
+ */
+#ifdef CONFIG_SPL_BUILD
+static const struct jhb100_gpio_func_sel
+	jhb100_systop_sys2_func_sel[32] = {
+	[0]	= { 0xd4,	0,	1 },
+	[1]	= { 0xd4,	2,	1 },
+	[2]	= { 0xd4,	4,	1 },
+	[3]	= { 0xd4,	6,	1 },
+	[4]	= { 0xd4,	8,	1 },
+	[5]	= { 0xd4,	10,	1 },
+	[6]	= { 0xd4,	12,	1 },
+	[7]	= { 0xd4,	14,	1 },
+	[8]	= { 0xd4,	16,	1 },
+	[9]	= { 0xd4,	18,	1 },
+	[10]	= { 0xd4,	20,	1 },
+	[11]	= { 0xd4,	22,	1 },
+	[12]	= { 0xd4,	24,	3 },
+	[13]	= { 0xd4,	26,	3 },
+	[14]	= { 0xd4,	28,	3 },
+	[15]	= { 0xd4,	30,	3 },
+	[16]	= { 0xd8,	0,	3 },
+	[17]	= { 0xd8,	2,	3 },
+	[18]	= { 0xd8,	4,	2 },
+	[19]	= { 0xd8,	6,	2 },
+	[20]	= { 0xd8,	8,	3 },
+	[21]	= { 0xd8,	10,	3 },
+	[22]	= { 0xd8,	12,	3 },
+	[23]	= { 0xd8,	14,	3 },
+	[24]	= { 0xd8,	16,	3 },
+	[25]	= { 0xd8,	18,	3 },
+	[26]	= { 0xd8,	20,	3 },
+	[27]	= { 0xd8,	22,	3 },
+	[28]	= { 0xd8,	24,	2 },
+	[29]	= { 0xd8,	26,	2 },
+	[30]	= { 0xd8,	28,	2 },
+	[31]	= { 0xd8,	30,	2 },
+};
+#else
+static const struct jhb100_gpio_func_sel
+	jhb100_systop_sys2_func_sel[37] = {
+	[0]	= { 0xd4,	0,	1 },
+	[1]	= { 0xd4,	2,	1 },
+	[2]	= { 0xd4,	4,	1 },
+	[3]	= { 0xd4,	6,	1 },
+	[4]	= { 0xd4,	8,	1 },
+	[5]	= { 0xd4,	10,	1 },
+	[6]	= { 0xd4,	12,	1 },
+	[7]	= { 0xd4,	14,	1 },
+	[8]	= { 0xd4,	16,	1 },
+	[9]	= { 0xd4,	18,	1 },
+	[10]	= { 0xd4,	20,	1 },
+	[11]	= { 0xd4,	22,	1 },
+	[12]	= { 0xd4,	24,	3 },
+	[13]	= { 0xd4,	26,	3 },
+	[14]	= { 0xd4,	28,	3 },
+	[15]	= { 0xd4,	30,	3 },
+	[16]	= { 0xd8,	0,	3 },
+	[17]	= { 0xd8,	2,	3 },
+	[18]	= { 0xd8,	4,	2 },
+	[19]	= { 0xd8,	6,	2 },
+	[20]	= { 0xd8,	8,	3 },
+	[21]	= { 0xd8,	10,	3 },
+	[22]	= { 0xd8,	12,	3 },
+	[23]	= { 0xd8,	14,	3 },
+	[24]	= { 0xd8,	16,	3 },
+	[25]	= { 0xd8,	18,	3 },
+	[26]	= { 0xd8,	20,	3 },
+	[27]	= { 0xd8,	22,	3 },
+	[28]	= { 0xd8,	24,	2 },
+	[29]	= { 0xd8,	26,	2 },
+	[30]	= { 0xd8,	28,	2 },
+	[31]	= { 0xd8,	30,	2 },
+	[32]	= { 0xdc,	0,	2 },
+	[33]	= { 0xdc,	2,	1 },
+	[34]	= { 0xdc,	4,	1 },
+	[35]	= { 0xdc,	6,	1 },
+	[36]	= { 0xdc,	8,	1 },
+};
+#endif /* CONFIG_SPL_BUILD */
+
+static void jhb100_systop_sys2_init_hw(struct udevice *dev)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+
+	/* mask all GPIO interrupts */
+	writel(0U, priv->base + JHB100_SYSTOP_SYS2_GPIOEN0);
+	writel(0U, priv->base + JHB100_SYSTOP_SYS2_GPIOEN1);
+	/* clear all interrupts */
+	writel(0U, priv->base + JHB100_SYSTOP_SYS2_GPIOIC0);
+	writel(0U, priv->base + JHB100_SYSTOP_SYS2_GPIOIC1);
+}
+
+static int jhb100_systop_sys2_get_padcfg_base(struct udevice *dev, u32 pin)
+{
+	if (pin < JHB100_SYSTOP_SYS2_NGPIO)
+		return JHB100_SYSTOP_SYS2_PADCFG_BASE;
+	puts("Not a valid SYSTOP SYS2 pin number!\n");
+	return -1;
+}
+
+static const struct jhb100_pinctrl_soc_info jhb100_systop_sys2_pinctrl_info = {
+	.npins				= ARRAY_SIZE(jhb100_systop_sys2_func_sel),
+	.ngpios				= JHB100_SYSTOP_SYS2_NGPIO,
+	.name				= "SYSTOP_SYS2_GPIO",
+	.gpio_o_sel_reg_base		= JHB100_SYSTOP_SYS2_GPIO_O_SEL,
+	.gpio_o_sel_mask		= GENMASK(0, 0),
+	.gpio_oen_sel_reg_base		= JHB100_SYSTOP_SYS2_GPIO_OEN_SEL,
+	.gpio_oen_sel_mask		= GENMASK(0, 0),
+	.gpio_func_sel_reg_base		= JHB100_SYSTOP_SYS2_FUNC_SEL,
+	.gpio_func_sel_mask		= GENMASK(1, 0),
+	.gpioin_reg_base		= JHB100_SYSTOP_SYS2_GPIOIN,
+	.func_sel			= jhb100_systop_sys2_func_sel,
+	.gpio_init_hw			= jhb100_systop_sys2_init_hw,
+	.get_padcfg_base		= jhb100_systop_sys2_get_padcfg_base,
+	.debouce_width_mask		= GENMASK(31, 15),
+};
+
+static int jhb100_systop_sys2_pinctrl_probe(struct udevice *dev)
+{
+	struct jhb100_pinctrl_soc_info *info =
+		(struct jhb100_pinctrl_soc_info *)dev_get_driver_data(dev);
+
+	return starfive_pinctrl_probe(dev, info);
+}
+
+static const struct udevice_id jhb100_systop_sys2_pinctrl_ids[] = {
+	{
+		.compatible = "starfive,jhb100-sys2-pinctrl",
+		.data = (ulong)&jhb100_systop_sys2_pinctrl_info,
+	},
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(jhb100_systop_sys2_pinctrl) = {
+	.name		= "starfive-jhb100-sys-pinctrl-systop-sys2",
+	.id		= UCLASS_PINCTRL,
+	.of_match	= jhb100_systop_sys2_pinctrl_ids,
+	.priv_auto	= sizeof(struct starfive_pinctrl_priv),
+	.ops		= &starfive_pinctrl_ops,
+	.probe		= jhb100_systop_sys2_pinctrl_probe,
+	.bind		= starfive_pinctrl_bind,
+};
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jhb100.c b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100.c
new file mode 100644
index 00000000000..a21ec69ae65
--- /dev/null
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100.c
@@ -0,0 +1,650 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Pinctrl / GPIO driver for StarFive JHB100 SoC
+ *
+ * Copyright (C) 2026 Shanghai StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <clk.h>
+#include <dm.h>
+#include <asm-generic/gpio.h>
+#include <dm/device_compat.h>
+#include <dm/device-internal.h>
+#include <dm/lists.h>
+#include <dm/pinctrl.h>
+#include <linux/bitops.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+
+#include "pinctrl-starfive-jhb100.h"
+
+/* pad control bits offset */
+#define JHB100_PADCFG_SMT		BIT(6)
+#define JHB100_PADCFG_SLEW		BIT(5)
+#define JHB100_PADCFG_PU		BIT(4)
+#define JHB100_PADCFG_PD		BIT(3)
+#define JHB100_PADCFG_BIAS_MASK		(JHB100_PADCFG_PU | JHB100_PADCFG_PD)
+#define JHB100_PADCFG_IE		BIT(2)
+
+#define JHB100_RGMII_PADCFG_VSEL	GENMASK(3, 2)
+#define JHB100_RGMII_PADCFG_SLEW	BIT(1)
+#define JHB100_RGMII_PADCFG_IE		BIT(0)
+#define JHB100_RGMII_VSEL_1_8V		0U
+#define JHB100_RGMII_VSEL_2_5V		1U
+#define JHB100_RGMII_VSEL_3_3V		0U
+#define JHB100_I3C_PADCFG_IE		BIT(0)
+#define JHB100_I3C_PADCFG_SMT		BIT(7)
+#define JHB100_I3C_PADCFG_MODE_SEL	GENMASK(2, 1)
+#define JHB100_I3C_PADCFG_MODE_SHIFT	1
+#define JHB100_I3C_MODE_SEL_PUSH_PULL	0
+#define JHB100_I3C_MODE_SEL_OPEN_DRAIN	1
+#define JHB100_I2C_LEGACY_FM_PLUS	2
+#define JHB100_I2C_LEGACY_FM		3
+
+#define JHB100_VGA_ADC_PADCFG_SMT	BIT(7)
+#define JHB100_VGA_ADC_PADCFG_SLEW	BIT(6)
+#define JHB100_VGA_ADC_PADCFG_PU	BIT(5)
+#define JHB100_VGA_ADC_PADCFG_PD	BIT(4)
+#define JHB100_VGA_ADC_PADCFG_IE	BIT(3)
+#define JHB100_VGA_ADC_PADCFG_BIAS_MASK	(JHB100_VGA_ADC_PADCFG_PU | JHB100_VGA_ADC_PADCFG_PD)
+#define JHB100_VGA_ADC_PADCFG_DS_MASK	GENMASK(2, 0)
+
+#define JHB100_PADCFG_VSEL_SHIFT	2
+
+#define JHB100_PADCFG_DS_MASK		GENMASK(1, 0)
+#define JHB100_PADCFG_DS_2MA		0U
+#define JHB100_PADCFG_DS_4MA		1U
+#define JHB100_PADCFG_DS_8MA		2U
+#define JHB100_PADCFG_DS_12MA		3U
+
+#define GPOUT_LOW			0
+#define GPOUT_HIGH			1
+#define GPI_NONE			0xff
+#define GPOEN_ENABLE			0
+#define GPOEN_DISABLE			1
+
+#define GPIO_NUM_PER_WORD		32
+
+#define MAX_DEBOUNCE_WIDTH_STAGES	0x1ffff
+
+#define STARFIVE_PIN_CONFIG_GMAC_VSEL		(PIN_CONFIG_END + 1)
+#define STARFIVE_PIN_CONFIG_DEBOUNCE_WIDTH	(PIN_CONFIG_END + 2)
+#define STARFIVE_PIN_DRIVE_I2C_FAST_MODE_PLUS	(PIN_CONFIG_END + 3)
+
+/*
+ * mux bits:
+ * | 31 - 10  |  9 - 8   |  7 - 0  |
+ * | reserved | function | gpio nr |
+ *
+ * func: function value: 0, 1, 2, and 3
+ * gpio nr: gpio pad number, 0 through ngpios - 1
+ */
+static u32 jhb100_pinmux_function(u32 v)
+{
+	return (v & GENMASK(9, 8)) >> 8;
+}
+
+static unsigned int jhb100_pinmux_pin(u32 v)
+{
+	return v & GENMASK(7, 0);
+}
+
+static void starfive_set_gpioval(struct udevice *dev, unsigned int pin,
+				 unsigned int val)
+{
+	u32 dout, doen;
+	void __iomem *reg_gpio_o;
+	void __iomem *reg_gpio_oen;
+
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+	struct jhb100_pinctrl_soc_info *info = priv->info;
+	unsigned int aligned_offset = 4 * (pin / 32);
+	unsigned int shift = pin % 32;
+
+	u32 gpio_o_mask = ((info->gpio_o_sel_mask) << shift);
+	u32 gpio_oen_mask = ((info->gpio_oen_sel_mask) << shift);
+
+	reg_gpio_o = priv->base + info->gpio_o_sel_reg_base + aligned_offset;
+	reg_gpio_oen = priv->base + info->gpio_oen_sel_reg_base + aligned_offset;
+
+	dout = (val == GPOUT_HIGH ? GPOUT_HIGH : GPOUT_LOW) << shift;
+	doen = val == GPI_NONE ? GPOEN_DISABLE : GPOEN_ENABLE;
+	if (info->is_emmc_pad)
+		doen = !doen;
+	doen <<= shift;
+	dout |= readl(reg_gpio_o) & ~gpio_o_mask;
+	writel(dout, reg_gpio_o);
+	doen |= readl(reg_gpio_oen) & ~gpio_oen_mask;
+	writel(doen, reg_gpio_oen);
+}
+
+static int starfive_set_function(struct udevice *dev, u32 pin, u32 func)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+	const struct jhb100_gpio_func_sel *fs;
+	void __iomem *func_sel_reg;
+	u32 func_sel_mask, func_sel_val;
+
+	if (pin >= priv->info->npins)
+		return -EINVAL;
+
+	fs = &priv->info->func_sel[pin];
+	if (!fs->offset)
+		return 0;
+
+	if (func > fs->max)
+		return -EINVAL;
+
+	func_sel_reg = priv->base + fs->offset;
+	func_sel_mask = GENMASK(1, 0) << fs->shift;
+	func_sel_val = func << fs->shift;
+
+	func_sel_val |= readl(func_sel_reg) & ~func_sel_mask;
+	writel(func_sel_val, func_sel_reg);
+
+	return 0;
+}
+
+/* Make the pin a GPIO and set its direction and output value */
+static int starfive_set_gpio(struct udevice *dev, u32 pin, unsigned int val)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+	int ret;
+
+	if (pin >= priv->info->npins)
+		return -EINVAL;
+
+	ret = starfive_set_function(dev, pin, priv->info->func_sel[pin].gpio);
+	if (ret)
+		return ret;
+
+	starfive_set_gpioval(dev, pin, val);
+
+	return 0;
+}
+
+static const struct pinconf_param starfive_pinconf_params[] = {
+	{ "bias-disable",	PIN_CONFIG_BIAS_DISABLE,	0 },
+	{ "bias-pull-up",	PIN_CONFIG_BIAS_PULL_UP,	1 },
+	{ "bias-pull-down",	PIN_CONFIG_BIAS_PULL_DOWN,	1 },
+	{ "drive-strength",	PIN_CONFIG_DRIVE_STRENGTH,	0 },
+	{ "drive-push-pull",	PIN_CONFIG_DRIVE_PUSH_PULL,	0 },
+	{ "drive-open-drain",	PIN_CONFIG_DRIVE_OPEN_DRAIN,	0 },
+	{ "input-schmitt-enable", PIN_CONFIG_INPUT_SCHMITT_ENABLE, 1 },
+	{ "input-schmitt-disable", PIN_CONFIG_INPUT_SCHMITT_ENABLE, 0 },
+	{ "input-enable",	PIN_CONFIG_INPUT_ENABLE,	1 },
+	{ "input-disable",	PIN_CONFIG_INPUT_ENABLE,	0 },
+	{ "slew-rate",		PIN_CONFIG_SLEW_RATE,		0 },
+	{ "starfive,gmac-vsel",	STARFIVE_PIN_CONFIG_GMAC_VSEL,	0 },
+	{ "starfive,debounce-width", STARFIVE_PIN_CONFIG_DEBOUNCE_WIDTH, 0 },
+	{ "starfive,drive-i2c-fast-mode-plus", STARFIVE_PIN_DRIVE_I2C_FAST_MODE_PLUS, 0},
+};
+
+static const u8 jhb100_drive_strength_mA[4] = { 2, 4, 8, 12 };
+static const u8 jhb100_vga_adc_drive_strength_mA[8] = { 2, 5, 8, 10, 14, 16, 18, 20 };
+
+static u32 jhb100_padcfg_ds_from_mA(u32 v)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(jhb100_drive_strength_mA) - 1; i++) {
+		if (v <= jhb100_drive_strength_mA[i])
+			break;
+	}
+	return i;
+}
+
+static u32 jhb100_vga_adc_padcfg_ds_from_mA(u32 v)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(jhb100_vga_adc_drive_strength_mA) - 1; i++) {
+		if (v <= jhb100_vga_adc_drive_strength_mA[i])
+			break;
+	}
+	return i;
+}
+
+static void starfive_padcfg_rmw(struct udevice *dev,
+				unsigned int pin, u32 mask, u32 value)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+	struct jhb100_pinctrl_soc_info *info = priv->info;
+	void __iomem *reg;
+	int padcfg_base;
+
+	if (!info->get_padcfg_base)
+		return;
+
+	padcfg_base = info->get_padcfg_base(dev, pin);
+	if (padcfg_base < 0)
+		return;
+
+	reg = priv->base + padcfg_base + 4 * pin;
+	value &= mask;
+
+	value |= readl(reg) & ~mask;
+	writel(value, reg);
+}
+
+static int starfive_pinconf_set(struct udevice *dev, unsigned int pin,
+				unsigned int param, unsigned int arg)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+	struct jhb100_pinctrl_soc_info *info = priv->info;
+	bool vsel = info->is_vselcfg && info->is_vselcfg(pin);
+	u32 mask = 0;
+	u32 value = 0;
+
+	/* An eMMC pad register only holds the debounce width */
+	if (info->is_emmc_pad && param != STARFIVE_PIN_CONFIG_DEBOUNCE_WIDTH)
+		return -EOPNOTSUPP;
+
+	switch (param) {
+	case PIN_CONFIG_BIAS_DISABLE:
+		if (vsel)
+			return -EOPNOTSUPP;
+		mask |= info->is_vga_adc_pad ? JHB100_VGA_ADC_PADCFG_BIAS_MASK :
+					       JHB100_PADCFG_BIAS_MASK;
+		break;
+	case PIN_CONFIG_BIAS_PULL_DOWN:
+		if (arg == 0)
+			return -EINVAL;
+		if (vsel)
+			return -EOPNOTSUPP;
+		if (info->is_vga_adc_pad) {
+			mask |= JHB100_VGA_ADC_PADCFG_BIAS_MASK;
+			value |= JHB100_VGA_ADC_PADCFG_PD;
+		} else {
+			mask |= JHB100_PADCFG_BIAS_MASK;
+			value |= JHB100_PADCFG_PD;
+		}
+		break;
+	case PIN_CONFIG_BIAS_PULL_UP:
+		if (arg == 0)
+			return -EINVAL;
+		if (vsel)
+			return -EOPNOTSUPP;
+		if (info->is_vga_adc_pad) {
+			mask |= JHB100_VGA_ADC_PADCFG_BIAS_MASK;
+			value |= JHB100_VGA_ADC_PADCFG_PU;
+		} else {
+			mask |= JHB100_PADCFG_BIAS_MASK;
+			value |= JHB100_PADCFG_PU;
+		}
+		break;
+	case PIN_CONFIG_DRIVE_STRENGTH:
+		if (vsel) {
+			return -EOPNOTSUPP;
+		} else if (info->is_i3cpad && info->is_i3cpad(pin)) {
+			return -EINVAL;
+		} else if (info->is_vga_adc_pad) {
+			mask |= JHB100_VGA_ADC_PADCFG_DS_MASK;
+			value = (value & ~JHB100_VGA_ADC_PADCFG_DS_MASK) |
+				jhb100_vga_adc_padcfg_ds_from_mA(arg);
+		} else {
+			mask |= JHB100_PADCFG_DS_MASK;
+			value = (value & ~JHB100_PADCFG_DS_MASK) |
+				jhb100_padcfg_ds_from_mA(arg);
+		}
+		break;
+	case PIN_CONFIG_INPUT_ENABLE:
+		if (info->is_vselcfg && info->is_vselcfg(pin)) {
+			mask |= JHB100_RGMII_PADCFG_IE;
+			if (arg)
+				value |= JHB100_RGMII_PADCFG_IE;
+			else
+				value &= ~JHB100_RGMII_PADCFG_IE;
+		} else if (info->is_i3cpad && info->is_i3cpad(pin)) {
+			mask |= JHB100_I3C_PADCFG_IE;
+			if (arg)
+				value |= JHB100_I3C_PADCFG_IE;
+			else
+				value &= ~JHB100_I3C_PADCFG_IE;
+		} else if (info->is_vga_adc_pad) {
+			mask |= JHB100_VGA_ADC_PADCFG_IE;
+			if (arg)
+				value |= JHB100_VGA_ADC_PADCFG_IE;
+			else
+				value &= ~JHB100_VGA_ADC_PADCFG_IE;
+		} else {
+			mask |= JHB100_PADCFG_IE;
+			if (arg)
+				value |= JHB100_PADCFG_IE;
+			else
+				value &= ~JHB100_PADCFG_IE;
+		}
+		break;
+	case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
+		if (vsel) {
+			return -EOPNOTSUPP;
+		} else if (info->is_i3cpad && info->is_i3cpad(pin)) {
+			mask |= JHB100_I3C_PADCFG_SMT;
+			if (arg)
+				value |= JHB100_I3C_PADCFG_SMT;
+			else
+				value &= ~JHB100_I3C_PADCFG_SMT;
+		} else if (info->is_vga_adc_pad) {
+			mask |= JHB100_VGA_ADC_PADCFG_SMT;
+			if (arg)
+				value |= JHB100_VGA_ADC_PADCFG_SMT;
+			else
+				value &= ~JHB100_VGA_ADC_PADCFG_SMT;
+		} else {
+			mask |= JHB100_PADCFG_SMT;
+			if (arg)
+				value |= JHB100_PADCFG_SMT;
+			else
+				value &= ~JHB100_PADCFG_SMT;
+		}
+		break;
+	case PIN_CONFIG_SLEW_RATE:
+		if (info->is_i3cpad && info->is_i3cpad(pin)) {
+			return -EINVAL;
+		} else if (info->is_vselcfg && info->is_vselcfg(pin)) {
+			mask |= JHB100_RGMII_PADCFG_SLEW;
+			if (arg)
+				value |= JHB100_RGMII_PADCFG_SLEW;
+			else
+				value &= ~JHB100_RGMII_PADCFG_SLEW;
+		} else if (info->is_vga_adc_pad) {
+			mask |= JHB100_VGA_ADC_PADCFG_SLEW;
+			if (arg)
+				value |= JHB100_VGA_ADC_PADCFG_SLEW;
+			else
+				value &= ~JHB100_VGA_ADC_PADCFG_SLEW;
+		} else {
+			mask |= JHB100_PADCFG_SLEW;
+			if (arg)
+				value |= JHB100_PADCFG_SLEW;
+			else
+				value &= ~JHB100_PADCFG_SLEW;
+		}
+		break;
+	case STARFIVE_PIN_CONFIG_DEBOUNCE_WIDTH:
+		mask |= info->debouce_width_mask;
+		if (arg > MAX_DEBOUNCE_WIDTH_STAGES)
+			arg = MAX_DEBOUNCE_WIDTH_STAGES;
+		value |= arg << (ffs(info->debouce_width_mask) - 1);
+		break;
+	case STARFIVE_PIN_CONFIG_GMAC_VSEL:
+		if (info->is_vselcfg && info->is_vselcfg(pin)) {
+			mask |= JHB100_RGMII_PADCFG_VSEL;
+			value |= arg ? (1 << JHB100_PADCFG_VSEL_SHIFT) : 0;
+		} else {
+			return -EINVAL;
+		}
+		break;
+	case STARFIVE_PIN_DRIVE_I2C_FAST_MODE_PLUS:
+		if (info->is_i3cpad && info->is_i3cpad(pin)) {
+			mask |= JHB100_I3C_PADCFG_MODE_SEL;
+			value |= JHB100_I2C_LEGACY_FM_PLUS <<
+				 JHB100_I3C_PADCFG_MODE_SHIFT;
+		} else {
+			return -EINVAL;
+		}
+		break;
+	case PIN_CONFIG_DRIVE_PUSH_PULL:
+		if (info->is_i3cpad && info->is_i3cpad(pin)) {
+			mask |= JHB100_I3C_PADCFG_MODE_SEL;
+			value |= JHB100_I3C_MODE_SEL_PUSH_PULL <<
+				 JHB100_I3C_PADCFG_MODE_SHIFT;
+		} else {
+			return -EINVAL;
+		}
+		break;
+	case PIN_CONFIG_DRIVE_OPEN_DRAIN:
+		if (info->is_i3cpad && info->is_i3cpad(pin)) {
+			mask |= JHB100_I3C_PADCFG_MODE_SEL;
+			value |= JHB100_I3C_MODE_SEL_OPEN_DRAIN <<
+				 JHB100_I3C_PADCFG_MODE_SHIFT;
+		} else {
+			return -EINVAL;
+		}
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	starfive_padcfg_rmw(dev, pin, mask, value);
+
+	return 0;
+}
+
+static int starfive_property_set(struct udevice *dev, u32 pinmux_group)
+{
+	u32 pin = jhb100_pinmux_pin(pinmux_group);
+	int ret;
+
+	ret = starfive_set_function(dev, pin, jhb100_pinmux_function(pinmux_group));
+	if (ret)
+		return ret;
+
+	return pin;
+}
+
+const struct pinctrl_ops starfive_pinctrl_ops = {
+	.set_state = pinctrl_generic_set_state,
+	.pinconf_num_params	= ARRAY_SIZE(starfive_pinconf_params),
+	.pinconf_params		= starfive_pinconf_params,
+	.pinconf_set		= starfive_pinconf_set,
+	.pinmux_property_set = starfive_property_set,
+};
+
+static int starfive_gpio_get_direction(struct udevice *dev, unsigned int off)
+{
+	struct udevice *pdev = dev->parent;
+	struct starfive_pinctrl_priv *priv = dev_get_priv(pdev);
+	struct jhb100_pinctrl_soc_info *info = priv->info;
+
+	unsigned int aligned_offset = 4 * (off / 32);
+	unsigned int shift = off % 32;
+	u32 gpio_oen_mask = ((info->gpio_oen_sel_mask) << shift);
+	void __iomem *reg_gpio_oen = priv->base + info->gpio_oen_sel_reg_base + aligned_offset;
+	u32 doen = (readl(reg_gpio_oen) & gpio_oen_mask) >> shift;
+
+	if (info->is_emmc_pad)
+		doen = !doen;
+
+	return doen == GPOEN_ENABLE ? GPIOF_OUTPUT : GPIOF_INPUT;
+}
+
+static int starfive_gpio_direction_input(struct udevice *dev, unsigned int off)
+{
+	struct udevice *pdev = dev->parent;
+	struct starfive_pinctrl_priv *priv = dev_get_priv(pdev);
+	struct jhb100_pinctrl_soc_info *info = priv->info;
+
+	if (info->is_emmc_pad)
+		return starfive_set_gpio(pdev, off, GPI_NONE);
+
+	if (info->is_vga_adc_pad)
+		starfive_padcfg_rmw(pdev, off,
+				    JHB100_VGA_ADC_PADCFG_IE | JHB100_VGA_ADC_PADCFG_SMT,
+				    JHB100_VGA_ADC_PADCFG_IE | JHB100_VGA_ADC_PADCFG_SMT);
+	else if (info->is_vselcfg && info->is_vselcfg(off))
+		starfive_padcfg_rmw(pdev, off, JHB100_RGMII_PADCFG_IE, JHB100_RGMII_PADCFG_IE);
+	else if (info->is_i3cpad && info->is_i3cpad(off))
+		starfive_padcfg_rmw(pdev, off,
+				    JHB100_I3C_PADCFG_IE | JHB100_I3C_PADCFG_SMT,
+				    JHB100_I3C_PADCFG_IE | JHB100_I3C_PADCFG_SMT);
+	else
+		starfive_padcfg_rmw(pdev, off,
+				    JHB100_PADCFG_IE | JHB100_PADCFG_SMT,
+				    JHB100_PADCFG_IE | JHB100_PADCFG_SMT);
+
+	return starfive_set_gpio(pdev, off, GPI_NONE);
+}
+
+static int starfive_gpio_direction_output(struct udevice *dev,
+					  unsigned int off, int val)
+{
+	struct udevice *pdev = dev->parent;
+	struct starfive_pinctrl_priv *priv = dev_get_priv(pdev);
+	struct jhb100_pinctrl_soc_info *info = priv->info;
+	int ret;
+
+	ret = starfive_set_gpio(pdev, off, val ? GPOUT_HIGH : GPOUT_LOW);
+	if (ret)
+		return ret;
+
+	if (info->is_emmc_pad)
+		return 0;
+
+	if (info->is_vga_adc_pad)
+		starfive_padcfg_rmw(pdev, off,
+				    JHB100_VGA_ADC_PADCFG_IE | JHB100_VGA_ADC_PADCFG_SMT |
+				    JHB100_VGA_ADC_PADCFG_BIAS_MASK, JHB100_VGA_ADC_PADCFG_IE);
+	else if (info->is_vselcfg && info->is_vselcfg(off))
+		starfive_padcfg_rmw(pdev, off, JHB100_RGMII_PADCFG_IE, JHB100_RGMII_PADCFG_IE);
+	else if (info->is_i3cpad && info->is_i3cpad(off))
+		starfive_padcfg_rmw(pdev, off,
+				    JHB100_I3C_PADCFG_IE | JHB100_I3C_PADCFG_SMT,
+				    JHB100_I3C_PADCFG_IE);
+	else
+		starfive_padcfg_rmw(pdev, off,
+				    JHB100_PADCFG_IE | JHB100_PADCFG_SMT |
+				    JHB100_PADCFG_BIAS_MASK, JHB100_PADCFG_IE);
+
+	return 0;
+}
+
+static int starfive_gpio_get_value(struct udevice *dev, unsigned int off)
+{
+	struct udevice *pdev = dev->parent;
+	struct starfive_pinctrl_priv *priv = dev_get_priv(pdev);
+	struct jhb100_pinctrl_soc_info *info = priv->info;
+
+	void __iomem *reg = priv->base + info->gpioin_reg_base
+			+ ((off / GPIO_NUM_PER_WORD) << 2);
+
+	return !!(readl(reg) & BIT(off % GPIO_NUM_PER_WORD));
+}
+
+static int starfive_gpio_set_value(struct udevice *dev,
+				   unsigned int off, int val)
+{
+	struct udevice *pdev = dev->parent;
+	struct starfive_pinctrl_priv *priv = dev_get_priv(pdev);
+	struct jhb100_pinctrl_soc_info *info = priv->info;
+
+	unsigned int aligned_offset = 4 * (off / 32);
+	unsigned int shift = off % 32;
+	void __iomem *reg_dout = priv->base + info->gpio_o_sel_reg_base + aligned_offset;
+	u32 dout = (val ? GPOUT_HIGH : GPOUT_LOW) << shift;
+	u32 mask = info->gpio_o_sel_mask << shift;
+
+	dout |= readl(reg_dout) & ~mask;
+	writel(dout, reg_dout);
+
+	return 0;
+}
+
+static int starfive_gpio_probe(struct udevice *dev)
+{
+	struct gpio_dev_priv *uc_priv;
+	struct udevice *pdev = dev->parent;
+	struct starfive_pinctrl_priv *priv = dev_get_priv(pdev);
+	struct jhb100_pinctrl_soc_info *info = priv->info;
+
+	uc_priv = dev_get_uclass_priv(dev);
+	uc_priv->bank_name = info->name;
+	uc_priv->gpio_count = info->ngpios;
+
+	if (!info->gpio_init_hw)
+		return -ENXIO;
+
+	info->gpio_init_hw(pdev);
+
+	return 0;
+}
+
+static const struct dm_gpio_ops starfive_gpio_ops = {
+	.get_function = starfive_gpio_get_direction,
+	.direction_input = starfive_gpio_direction_input,
+	.direction_output = starfive_gpio_direction_output,
+	.get_value = starfive_gpio_get_value,
+	.set_value = starfive_gpio_set_value,
+};
+
+U_BOOT_DRIVER(starfive_jhb100_gpio) = {
+	.name = "starfive_jhb100_gpio",
+	.id = UCLASS_GPIO,
+	.probe = starfive_gpio_probe,
+	.ops = &starfive_gpio_ops,
+};
+
+static int starfive_gpiochip_register(struct udevice *parent)
+{
+	struct uclass_driver *drv;
+	struct udevice *dev;
+	int ret;
+	ofnode node;
+
+	drv = lists_uclass_lookup(UCLASS_GPIO);
+	if (!drv)
+		return -ENOENT;
+
+	node = dev_ofnode(parent);
+	ret = device_bind_with_driver_data(parent, DM_DRIVER_REF(starfive_jhb100_gpio),
+					   "starfive_jhb100_gpio", 0, node, &dev);
+
+	return (ret == 0) ? 0 : ret;
+}
+
+int starfive_pinctrl_enable_clk_reset(struct udevice *dev)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+	int ret;
+
+	ret = clk_get_bulk(dev, &priv->clks);
+	if (ret)
+		return ret;
+
+	ret = clk_enable_bulk(&priv->clks);
+	if (ret)
+		return ret;
+
+	ret = reset_get_bulk(dev, &priv->resets);
+	if (ret)
+		return ret;
+
+	return reset_deassert_bulk(&priv->resets);
+}
+
+int starfive_pinctrl_probe(struct udevice *dev,
+			   const struct jhb100_pinctrl_soc_info *info)
+{
+	struct starfive_pinctrl_priv *priv = dev_get_priv(dev);
+	int ret;
+
+	/* Bind pinctrl_info from .data to priv */
+	priv->info =
+		(struct jhb100_pinctrl_soc_info *)dev_get_driver_data(dev);
+
+	if (!priv->info)
+		return -EINVAL;
+
+	priv->base = dev_read_addr_ptr(dev);
+	if (!priv->base)
+		return -EINVAL;
+
+	for (unsigned int pin = 0; pin < info->ngpios; pin++) {
+		if (info->is_i3cpad && info->is_i3cpad(pin))
+			starfive_padcfg_rmw(dev, pin, ~0U, JHB100_I3C_MODE_SEL_PUSH_PULL);
+	}
+
+	/* gpiochip register */
+	ret = starfive_gpiochip_register(dev);
+
+	return (ret == 0) ? 0 : ret;
+}
+
+int starfive_pinctrl_bind(struct udevice *dev)
+{
+	/* The io-domain driver does not have a device node, so bind it here */
+	return device_bind_driver_to_node(dev, "starfive_io_domain", dev->name,
+		dev_ofnode(dev), NULL);
+}
diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jhb100.h b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100.h
new file mode 100644
index 00000000000..8c00477e902
--- /dev/null
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jhb100.h
@@ -0,0 +1,71 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Pinctrl / GPIO driver for StarFive SoC
+ *
+ * Copyright (C) 2026 Shanghai StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <clk.h>
+#include <reset.h>
+
+extern const struct pinctrl_ops starfive_pinctrl_ops;
+
+/*
+ * struct jhb100_gpio_func_sel - function select field of one pin
+ *
+ * @offset: register offset
+ * @shift: position of the 2-bit field
+ * @max: highest function the pin has
+ * @gpio: function that makes the pin a GPIO
+ */
+struct jhb100_gpio_func_sel {
+	u16 offset;
+	u8 shift;
+	u8 max : 2;
+	u8 gpio : 2;
+};
+
+struct jhb100_pinctrl_soc_info {
+	unsigned int npins;
+	unsigned int ngpios;
+	const char *name;
+
+	/* gpio gpio_o_sel and gpio_oen_sel register */
+	unsigned int gpio_o_sel_reg_base;
+	unsigned int gpio_o_sel_mask;
+	unsigned int gpio_oen_sel_reg_base;
+	unsigned int gpio_oen_sel_mask;
+	unsigned int gpio_func_sel_reg_base;
+	unsigned int gpio_func_sel_mask;
+	unsigned int gpioin_reg_base;
+
+	const struct jhb100_gpio_func_sel *func_sel;
+	void (*gpio_init_hw)(struct udevice *dev);
+	int (*get_padcfg_base)(struct udevice *dev, u32 pin);
+	bool (*is_vselcfg)(u32 pin);
+	bool (*is_i3cpad)(u32 pin);
+	bool is_vga_adc_pad;
+	/* eMMC pads: debounce-only pad register, output enable active high */
+	bool is_emmc_pad;
+	u32 debouce_width_mask;
+};
+
+/*
+ * struct starfive_pinctrl_priv - private data for Starfive pinctrl driver
+ *
+ * @padctl_base: base address of the pinctrl device
+ * @info: SoC specific data & function
+ */
+struct starfive_pinctrl_priv {
+	void __iomem *base;
+	struct jhb100_pinctrl_soc_info *info;
+	struct clk_bulk clks;
+	struct reset_ctl_bulk resets;
+};
+
+int starfive_pinctrl_probe(struct udevice *dev,
+			   const struct jhb100_pinctrl_soc_info *info);
+int starfive_pinctrl_bind(struct udevice *dev);
+int starfive_pinctrl_enable_clk_reset(struct udevice *dev);
-- 
2.43.0

