Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C9E606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EzAW90d4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 45C7740EE6;
	Wed, 16 Dec 2026 08:56:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CHXHdYPs5L6R; Wed, 16 Dec 2026 08:55:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4A54140EB1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797411359;
	b=phmXtEDDX81WdmBGNSJK1S4klVXI99wFRsAhz9/5JjeVX62YSDoBrDXtWettZSu/aavw
	 leDj7HCh3vF9ra96tNGtruHqMBCZ47+pqxyuxzKh3eUTXqHa3aLcyLfdtspqJ7owe+p9b
	 NUEwtDgEThwyjrmZo4znyVsbnXQerl5tzzITgZ70xyR4210GsV4hIjvMkzysMiOrrBrGQ
	 ML+gTZTKpG50VhbFTOY5z7QHN9MQRlBMBhaWgROEYPV/9FGw3szSGNe31wI3FL7yUh8e0
	 dm0Z96VdxzDpjQR3ba7wRCqtQij1ekVRXoTatjru1PbjlPB/yl/XpLO0NGzR4KZG/Ng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797411359;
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
	bh=bkX6rJreT1ES1laYaFa1U0AIuaqzPkj2hlnj5tlhn68=;
	b=HqEgggfvYXD7bKUsc7Y8ya3CnyLxp85Sq+yR+VL3QqwpAoIMgwiCVNeT7RjwZ7HyspIp
	 HThNCaWI+Tf0/izDkFaf0MfZATaL1IJzKywOPHlEbcUzxDM3WVnmV/0Me5GzwnAAPiTsV
	 vOKYnIUopbSAoWpeyvdB1tlvE/7bELAmMN//b6Yo7Jos2zaHvJ7ZFtykXlm+Eu6TMIr6q
	 6mL/Cod8jeIVzXwDM5R/Gatp4GMpgKsownPK0rHSnWzO3MnqQl0TvHztjoYeZIjCeWjwH
	 yXrGPbdZ3Rwrft/Ky5eghLARzQ7WWvV/9LXgq4JCqyDgfACHyLuH0/KWsjpEwNBkvSA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797411359;
	bh=bkX6rJreT1ES1laYaFa1U0AIuaqzPkj2hlnj5tlhn68=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=EzAW90d4nhs1jNAEsbcD6MnFy1qMvW9oAYcxD0DWgH6hHXgpCsJc2/C69n5fx9xyx
	 5pBMrTDB+jSBqgx6p0GXTLhHZPr9bLTmFyIY0fb37dmfTiSefkcYvoo4+So5ZdNhR9
	 9UNet1QLxFQFyQ/XhCGwzSIICl716Rk5/Ei6tDEWQx1xs1sma0xV0Hr3IRTqlayS6Y
	 Lxjvy+eg8oQpZ/H8jildh9G101X45t1s31QgI0tZ4rMhdzWT9ar91f0DNEKGs0VV6K
	 9Rlb69HYl4nbrZeEwSL7V2EXfDLwVnvxOKV5/4XIG6Tn0GNcutSYegvLf3d2Y6OvWW
	 adwtSJPG3iOgw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4A54140EB1;
	Wed, 16 Dec 2026 08:55:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E2DCD7
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:55:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5283240677
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:55:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FrsCLYCCuK9d for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:55:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C80E64009B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70f;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070f.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C80E64009B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:55:45 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0886.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:13::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 08:55:34 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Wed, 16 Dec 2026 08:55:34 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 0/2] mmc: eMMC temporary write protection
Date: Wed, 16 Dec 2026 16:55:17 +0800
Message-ID: <20261216085519.3740794-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJXPR01CA0069.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:12::36) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0886:EE_
X-MS-Office365-Filtering-Correlation-Id: 9fc77a89-b939-485d-57cc-08df5b52586f
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|23010399003|376014|1800799024|366016|56012099006|5023799004|6133799003|18002099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 0wkGHIGpedYUNU+C9rPh2Ita6sqquJIu3OuqTCrj2hen6JPu9LEOtnBTtORooI5zQxpQAtuQGXt4kCHHnil2HHmExKPx+LVzV1wu+Zx02ex0+A5Cg5UaxADJZapJR7NA58rYh7K63MMfaslxzOYYTbNsEzmrODt/L3NTBjp6kN3rk0uvmGXmpDMRlaCsrrNSOytFq3WerWvvjIqRGV4149vXAP+b+tIDztjtFc6uY5o6YVUbLUe1W7Toes/XyTY0qlmd+5JtC+jROlaDHzCBMRY6nuK0fMNn+g0BSIOMPW01/p6SRI93bs2NGevdcpmPbgrC7FYhZT2b2jrxmp704F2GnC5NmGQSub4Bdb8XDObnJjApMu0r65m+vRSPholgK6hxc/9ZywHTPy12Ka/KLryVVE84zwT9lyroN1x9PDgHinFqckEHZ2x5XGfQ+Mdu8SZYKD1wLuXjws6WpFZE92tY19CfFDeYKRlP/6gCkQ0chFugYv4jYTAj4g/BpLJZZfDbdOdZLejMYF29rvyQxF3Zvk4gbCz8N95ROsPfWhbItQP0dV5jOWxp7HhSjs/9
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(52116014)(23010399003)(376014)(1800799024)(366016)(56012099006)(5023799004)(6133799003)(18002099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6n1ESr1uBJcGBCDTbJxGSIcbLXQx1BA3hTTgeOv9a9jUjLP8aA3ac2uu6750?=
 =?us-ascii?Q?oBvNnDgCR7XtrZ8ol09t37u15kxidgZA7A4B6NwrId5GsDRHf6mRTMXV6wFc?=
 =?us-ascii?Q?oGNRAkQpYEZscmR2FxkBf9jee74HN2ofbDJbz1usuOMSgVL8zYTSg6/n0ahM?=
 =?us-ascii?Q?1ftv4HVuTTS5n11QO6MjCL6vdzTx50rSzhYM3bwoDTOrhEnsKPIbxMiecaDD?=
 =?us-ascii?Q?gFWi2apGEWodSQOc3U8KCDuNEyTUln6PvPV9CwRsl90r4043V8f3dmXT4yG+?=
 =?us-ascii?Q?O+VW3x2JZDjbbh5rObMhTPQxf919z+pnCG0XNyYueTr0Pesqk6gxl5bspTtV?=
 =?us-ascii?Q?eUWzN942L+xif4m3f0l0cep4Yu96CkRF6MpnWIcG/4wiUstcOTF3kQ60ZSyy?=
 =?us-ascii?Q?9SPS6DjBWkLL1xT/qqwTACxAdtDf6OtFt2NTVyQfmxQArAd3PHi+T+phFNr1?=
 =?us-ascii?Q?1eHPU7hg6lQqeaQz8ou5i4YsP8MnnxAreE2jxywE1CnzE7fW/KK2iNWv1F9y?=
 =?us-ascii?Q?tu5MQsgZrfCteMu+oNy1fn8mZ6xxuy6t+pCGQFMfOE9oIQKf/8pO/O9+muB+?=
 =?us-ascii?Q?jB9Vw00TKVBdKbRR1ttcIWk+ypWNJcp+G+O9Zdl5c2cUEDU+hB4q8wne2IRb?=
 =?us-ascii?Q?JW+uwN1ijhcrlvKqNxbIVTk+XbCxlnS9ZgxA+OAa7VaeCF+qjlAVnXxzkZwp?=
 =?us-ascii?Q?DlkdYb+hnBwi0APhTn1R7E745TtKWLefUB2WRkf8P+97IMmclM2f6YF50Tqf?=
 =?us-ascii?Q?qTOHviumBFkqVtj4XwhCQVnHxWCh8cwNANYjU1PiwbjCEbq8rKEEEt1IVGIR?=
 =?us-ascii?Q?LRsAz3dvlWSLw+fm+Tp2OOfB/NL0oUWr63TCtksihSXFVNJQkUcySsDwQBtT?=
 =?us-ascii?Q?mJNYCGoMC7MIttPZx3L98L5d/a2hehmAhs49lnqwDNzT5gnncshx/xt8M31o?=
 =?us-ascii?Q?dk3IwfO00YNcHJDrwGb418mjBHqn/1wdtSygCXXr0WDXv9lkdMj0SQ8gJqs/?=
 =?us-ascii?Q?ZkBmSJEgtCIB4InY7O3eZYZe0fnhK4HFe8sirSmqTIjYuQja4oblgKYSnfOa?=
 =?us-ascii?Q?W9vNTYi0vq599jWGJVL2fu9Jn7gE6vmDS5hHU7/E8zTv0ErK4sU8yQwe38bz?=
 =?us-ascii?Q?J7PT3XHJgmZB+r92IcOCBOjtHxwurQC/yCPW/TykcLf+K0fO8kThoKpZTswF?=
 =?us-ascii?Q?sQSwk5tUAft7JRkmhEdc625NeT3M+SHKLVoRBW02G0eFla1W3WedjJMb7nmr?=
 =?us-ascii?Q?0I3GYlS+8VPS9PGt8SsrzlGem+jAqlKWcadP8+0xFM1WqalwXuc0+bm1UNk0?=
 =?us-ascii?Q?3Ct519aViUcZ4fbObcCz3oAu9+axji33coIZf+FyzSYNLuKy3S2VGGN5cb18?=
 =?us-ascii?Q?U9V4Q50QrrPSguW8GTgPwXabVlFDWbuJtbTlTQxgZMD8jNK+HkgOevEz6sFb?=
 =?us-ascii?Q?T3RUbSU5pH6yz1lTD609OHLyJr9cO9dUN0bt75gg3NrOMr9EKoE6fvs+DPuG?=
 =?us-ascii?Q?gpSyPPB5sjFRM4FI3TaaWMSB8n+oA3sI0Oc6grgM37ihoN0KgtC8d5Xp0ZoX?=
 =?us-ascii?Q?gO+ggWgv9HQ/S7amOOXak0qiIF8Udnmx+b9xgdFpjSlhHgTrWKnDoydvVSTu?=
 =?us-ascii?Q?6EIB3oaJTCiLTuYyjf6Mj/qgo4xgQCSrJOOF+ryhCa5oA2K+RaueKpG+bD3F?=
 =?us-ascii?Q?6VLLTMVS/WESUrQVs8rUz5gFIpHOQecjCSQHJ0l15yaIgHa3E5LCXo2S5P3Q?=
 =?us-ascii?Q?+XW4u3r12wT1LKY3YaiSz9CtBLuVKhs=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fc77a89-b939-485d-57cc-08df5b52586f
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:55:34.1634 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gv88614wBI7VUw/iCKvtV8ZYWrWL8YEI52upcrrJf5Hoj1UJACftRZwTx4fSgmXNr+obCYt4oIeMLr1GVJxG4jJQbL/7FbKplO3mSU/aOgk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0886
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

Add eMMC temporary write protection, which the StarFive JHB100 boards
(sent as separate series) use in their eMMC update scripts:

- Patch 1 adds the CMD28/CMD29/CMD31 helpers for temporary write
  protection of a write protect group.
- Patch 2 exposes them as "mmc wp-gp-type" and "mmc wp-tmp".

Both are built only with the new MMC_TMP_WRITE_PROTECTION option, so
nothing changes for a board that does not enable it.

Joshua Yeong (2):
  mmc: Add the eMMC temporary write protect helpers
  cmd: mmc: Add wp-gp-type and wp-tmp

 cmd/mmc.c           | 137 ++++++++++++++++++++++++++++++++++++++++++++
 drivers/mmc/Kconfig |  10 ++++
 drivers/mmc/mmc.c   |  68 ++++++++++++++++++++++
 include/mmc.h       |  27 +++++++++
 4 files changed, 242 insertions(+)

-- 
2.43.0

