Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B3D606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 11:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=omDscnJt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8287860659;
	Sat, 19 Dec 2026 11:07:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pdv6u084b0YZ; Sat, 19 Dec 2026 11:07:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 603F86066A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797678419;
	b=EdtQ7Mq5qQMjxIXviH8gk0aSYGwptMqLB6pLwzK0eg6Furiy+5IWrXYaxs8gu77EA0qq
	 vbSLDJL4scXN5GR70mgSjy+imM99K0laNzfXEGM1ik4B2ApVH5iM+UY60nkmbm9tOsJlM
	 GW9Al1K+oBP7q3/37WrqtEtTAYFA4dVwsYRGkTdFafWIsdkAl4oOGlWxMYOXPVUyEZt5G
	 ouFdZDCv3KZnqBs5TcQHePi85M5pFHUTvq1uXLh7hKoQMaGNGwWU8/BOU/icJnSXYLm7j
	 BAWy4kItbjTXsrwHZncGrkyMBYk2L9Wpv1DttiN0XfcERxsejwCbpXyxVxzrWgBcm6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678419;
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
	bh=vJtVm7tWaNKOfcRQewc/Hja4ooFVyXLgyNleCM2caLI=;
	b=WFe8n/4IXxNd+HE26+Aj84a2J5nwxbNooi/8ZUxv4b0EJuqvF2IncW+G75ct2QtQwhRi
	 37HM3zFYVXlM8fY15yHpU0db0DZbFaQuCxFXbwqHRsfoou7R5HI5a3FrNGeHPw9GI6I5O
	 cwuiNxKlSsCy7eCMFEZqvbZj2TZsz7K5MNuQr0iOnzxGLDMTg4Irq0pqsBi+UCo7rnw5q
	 6ClnvA6bQk0eCP1KBDOZDW2fzy+n36MYlS3ug4zwkj6Dn6fPcwpkQnaC+iBZNNyQhl2Et
	 eNEBDepgDaygOIpuZqGdYG3OAjjhTEWaxMwzeZR1oCjNk5JVcFJKQBXJK5W8jfFuj8w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797678419;
	bh=vJtVm7tWaNKOfcRQewc/Hja4ooFVyXLgyNleCM2caLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=omDscnJtkj1ejUt9kV0+HOSYtlNJQ7jqBScl5I4gyKHepiFiiUGFLbrBgAtewWawn
	 DTTI2gUNc55TeHSzGH9SqXV5WMlU+ig6zGpJvZPQeNxz6JfsXwzWAuY+6fN7F6uyBl
	 nCd+w/zf0AWvQqQ9AVfFfO/Z1gKLJfxV0efYbWZJXh0wU1UsePeoPRUmPAcD37msBL
	 4OLSvoJ3bRwwI0IYXJK5/lw8pi/241Ki+i7zYz310Tq2hS/lwDLZZ0aM1RUnxCVm/3
	 PSZdCgUkooTbgHphZA3OoKCfwQlSq+Wj6YhPiie4qKqFyWNfihNqd0CGMKVRzBqol9
	 0vXOCI8FxNr1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 603F86066A;
	Sat, 19 Dec 2026 11:06:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D8030349B
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:06:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D632940D41
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:06:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y3tjySvUkB_5 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 11:06:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8851040D4C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::729"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::729;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20729.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::729])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8851040D4C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:06:51 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0549.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Sat, 19 Dec
 2026 11:06:34 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 11:06:34 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 2/3] ufs: Add logical unit creation and removal
Date: Sat, 19 Dec 2026 19:06:10 +0800
Message-ID: <20261219110611.384904-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219110611.384904-1-joshua.yeong@starfivetech.com>
References: <20261219110611.384904-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0033.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::8) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0549:EE_
X-MS-Office365-Filtering-Correlation-Id: ad178027-580e-4829-ae41-08df5dc02493
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|52116014|376014|366016|261021123027099003|6133799003|261021121427099003|261009223027099003|3023799007|261022105027099003|18002099003|261028144727099003|261022075727099003|22082099003|56012099006|261026121527099003|261102123227099003|261026140227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 9mNynzefMfhbRBcaZXuDMdS2wQda+eUzO+HcyiYrp1DEsKo8fLI1b1Iguxgqf0uoYKZLkbJz5wToaUCtgLf8jNZZdy2wcSmueR8JVpUMg4D+XjPVjbU7Uwvjj1DF4qjrWVt8ziz7Mm6QkQPrDLETC/2vIRhzX9v8rezma2FbC5XSolnIvGoQ4VdHuGHgZqwollB2Hq8pNsRTJQ0RovAfBV4ABc7ac1I8KXFTPjkWWqrZ5b8quUyWjaU9RDyz4Ljz78lufvfvbT/x5gIu7P+wDl2TZAGyHzCfuS1dDmFAQtkKQE5L2aCumn8BGqVGlpHGGb0lBhpUmzzASj33ERNt2T9LKphUmQ9M1dQy0o+RTkgc0cAc7F2efjgDWMMwNauNCrdI9Ls5wc9taGz3oG7ItvCHTydLIrPZCV4550PmH8gkDVOCrHilUJR3WwtMJnwqAdUO5QrPJStxYIUTIw54Gs4tcppYix5YyMtkSE84b2bPWJrWOeO1rAwIB/EqnYSi1Zb1dUKJ/m+SchrF92ZlZ8w3fCaMGy9agStVSYbkoDsBrZLBUUmxSbwXS493P25M
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(52116014)(376014)(366016)(261021123027099003)(6133799003)(261021121427099003)(261009223027099003)(3023799007)(261022105027099003)(18002099003)(261028144727099003)(261022075727099003)(22082099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZuSI/OsJ2w5sR2VK2NaUEmWtuVaIAR+1BHlG2IJafTnSdQTcNxyQtUp1vz8m?=
 =?us-ascii?Q?zZU9vkssytNnd6DFuKQSVYR3vAVKtlGk4i/V1Zjh5vnaKFDKIh60Imb8gvL/?=
 =?us-ascii?Q?1hpuNzA7HCtfR/dEFg2h2chXxUY7uLJKdj/OCoi63z95JvkCfF11mTrJs83X?=
 =?us-ascii?Q?QKBEVd1c9ET9h2kndeYa8M+3YXYHzwJ729sGt5O02seJ+/k9+RFuBdmIWA9T?=
 =?us-ascii?Q?cQI8CQhYMR6RrQHkDyq72W5I/fyBSfsG36FBIGnCW0W9mVkH/HrTGAEp7yEH?=
 =?us-ascii?Q?PwAp1/4RwkqbKb54jgvQzh3gDyeeCiqlC/2/pz23DP6o9/CKjBVP2s9cE7Pm?=
 =?us-ascii?Q?HSLUNMXnSh6tQcHy6eo7zg+aWsVDkuIpDeNfcy3g9md+BDZi42URKH2GSe19?=
 =?us-ascii?Q?TAq7alHTjY29X5+0huiF9HOMp1AYQtUDdAKQCHODf7EZ6nAiryG3ghVvE3ea?=
 =?us-ascii?Q?cD0063eQy7c19eraw7NEKQGx0Xd6QhdndhjhEvwhvBJj4gg9jor4P1iqpgin?=
 =?us-ascii?Q?L1lyR+I2BjMn4v2cEUwTE4z8RtMPrthvZH1MwwNKMzaYby8pX6DaGFf81+IQ?=
 =?us-ascii?Q?j89GoVyMzOh8FNOJet/xVYjKicrL4BHoCkkeQnU4m9Q5Z8Qigt1VBiqpP7RH?=
 =?us-ascii?Q?Rcuafz3uan687GIIaL1QkvcLp78BfX2tPn8TEM1fUmYM4vbf4dvfq0H/U1eo?=
 =?us-ascii?Q?XQBYMFQ51EwRRKDOjR1dw4EO2xHfJy/2uAk2CtmvwBTzN8ZBnDamLxv3WQkj?=
 =?us-ascii?Q?o3nWVwL15sklidudZ6Q/ueyjcm1sEomFc/mpWu50xxQWQSq6ou3ftKxbohqe?=
 =?us-ascii?Q?mxDOm1AJkwyKmXBypDvIAJIJ94fpkKkPo4E4EVBtXTo6vB/b6RmCeV5gAgPT?=
 =?us-ascii?Q?JzMRL3YknZbs/+OME4QHww8Jz4GZxsqoECto5Vdpn90gAbzDV9IRCfwfeWc6?=
 =?us-ascii?Q?0mxsteF+ld1NeJauHb+891P+6Lbq/jn0LdM/L1umMu9PG/XvOAXIO0LvqOrk?=
 =?us-ascii?Q?/4CJjscQonyUZNbQ3SHVblVzHurS3mtbr8lDeXzluJpifjKPA2AwoUqlW9we?=
 =?us-ascii?Q?X42Atc4dTZmOLkuGqFXAHTJOFSDFWPjqDc+2hQBCR58I/dYehD8cqrf2/rf7?=
 =?us-ascii?Q?AjHKcVjqRZDPoTjYOl3WiR+cPtZs4DNkFal/QneN/P9iZG2LQSSiNFUAnZN2?=
 =?us-ascii?Q?iTIOHjgzCEKjF0dkP3pVRkwZgxo7GByCzOnqyZ1OhsPlBwTwwLDM5qTSJn1x?=
 =?us-ascii?Q?kwNtN2pRiJqgpsV0GVx3nfgb/1SnccMy8Ozgw3l9p51lFTB16tEAHcxHYBv/?=
 =?us-ascii?Q?HUIfi4lelO+aZYa0Pc7ay//wvl+6V5g1ZXxjRiRxl04TnCrkWRm5KBz6pbnu?=
 =?us-ascii?Q?O2s0HqLJbxiPipZXU37audg2T0rjdKu5Fxm6OoOX+Ma7avoA7DxJ3kWikuSD?=
 =?us-ascii?Q?uuU4PXuuXC+vqDdoo2HoAG5G0iQZ/jFrC+ceL22ce4xHElR3+weRVG+YRc2w?=
 =?us-ascii?Q?/YAsSW0eJm311bjXCJ2ITzPyzBY/IFwImefhAdjIyVQplavnXfMIaj4pbZyP?=
 =?us-ascii?Q?+9qQnViOa2Jpl+BmoOFETmHb0Yxvc229Ryg3hqkKE2KcDuI5i8IRg7ap2HWL?=
 =?us-ascii?Q?BAtFlnYmMd/QENljKCDlPyFDyKzB6M1Hfa/ujF5r+eHc9WUUVwe9ATGu11lp?=
 =?us-ascii?Q?nNnK6AqP+SWADjBnYZWG8lx9HDBxW97Aw55B7lgXqXD92h1dNuqeQHDTKntL?=
 =?us-ascii?Q?okcf26fDLWQCDIMOP966aOwr6wLLlEw=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad178027-580e-4829-ae41-08df5dc02493
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 11:06:34.6356 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rh7p4fYZ9TYWpxMTe0z7bvmxtnO7qr1zKvSmmh3Adhe0lx/SYYHuOaU7LiuQ0ZgDM3XNhNF6cMDqdHhpQ5tE5/Ig7EI+ZGCzZAFpjSAGwrc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0549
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

The logical unit layout of a UFS device is set in its configuration
descriptor, which the UFS core can read but not write.

Add ufshcd_write_desc(), and on top of it ufs_create_lu() and
ufs_remove_lu() with "ufs create" and "ufs remove". They rewrite
configuration descriptor 0, so only the logical units it holds can be
changed: 0-7 on a UFS 3.x device.

A new layout can reset the data of every logical unit, so the ufs
command is no longer repeatable.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
Changes in v2:
- Add "ufs create" and "ufs remove" to this patch (Neil).
- Write the whole descriptor: v1 passed the offset as the selector.
- Always write the boot LUN ID, and refuse one above 2.
- Print the size from the allocation unit of the device, not 4 MiB.
- Check the length of a unit's configuration parameters.
- Return -EIO when the device refuses the write.
- Make the ufs command non-repeatable.

 cmd/ufs.c                |  81 +++++++++++++++++++++++-
 drivers/ufs/ufs-uclass.c | 133 +++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufs.h        |  13 ++++
 include/ufs.h            |  34 ++++++++++
 4 files changed, 260 insertions(+), 1 deletion(-)

diff --git a/cmd/ufs.c b/cmd/ufs.c
index 3fb9eecb371..209c1387d04 100644
--- a/cmd/ufs.c
+++ b/cmd/ufs.c
@@ -38,6 +38,74 @@ static int do_ufs_list(int argc)
 	return CMD_RET_SUCCESS;
 }
 
+static int do_ufs_create(int argc, char *const argv[])
+{
+	ulong lun, size, boot;
+	struct udevice *dev;
+
+	if (argc != 5)
+		return CMD_RET_USAGE;
+
+	lun = dectoul(argv[2], NULL);
+	size = dectoul(argv[3], NULL);
+	boot = dectoul(argv[4], NULL);
+
+	if (lun > U8_MAX) {
+		printf("LUN %lu out of range\n", lun);
+		return CMD_RET_FAILURE;
+	}
+
+	if (!size) {
+		printf("Size cannot be 0!\n");
+		return CMD_RET_FAILURE;
+	}
+
+	if (size > U32_MAX) {
+		printf("Size %lu out of range\n", size);
+		return CMD_RET_FAILURE;
+	}
+
+	if (boot > 2) {
+		printf("Boot LUN ID should be 0, 1 or 2\n");
+		return CMD_RET_FAILURE;
+	}
+
+	if (ufs_get_dev(&dev))
+		return CMD_RET_FAILURE;
+
+	if (ufs_create_lu(dev, lun, size, boot)) {
+		printf("LUN create failure\n");
+		return CMD_RET_FAILURE;
+	}
+
+	return CMD_RET_SUCCESS;
+}
+
+static int do_ufs_remove(int argc, char *const argv[])
+{
+	struct udevice *dev;
+	ulong lun;
+
+	if (argc != 3)
+		return CMD_RET_USAGE;
+
+	lun = dectoul(argv[2], NULL);
+	if (lun > U8_MAX) {
+		printf("LUN %lu out of range\n", lun);
+		return CMD_RET_FAILURE;
+	}
+
+	if (ufs_get_dev(&dev))
+		return CMD_RET_FAILURE;
+
+	if (ufs_remove_lu(dev, lun)) {
+		printf("LUN remove failure\n");
+		return CMD_RET_FAILURE;
+	}
+
+	return CMD_RET_SUCCESS;
+}
+
 static int do_ufs(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
 	int dev, ret;
@@ -58,13 +126,24 @@ static int do_ufs(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 
 		if (!strcmp(argv[1], "list"))
 			return do_ufs_list(argc);
+
+		if (!strcmp(argv[1], "create"))
+			return do_ufs_create(argc, argv);
+
+		if (!strcmp(argv[1], "remove"))
+			return do_ufs_remove(argc, argv);
 	}
 
 	return CMD_RET_USAGE;
 }
 
-U_BOOT_CMD(ufs, 3, 1, do_ufs,
+U_BOOT_CMD(ufs, 5, 0, do_ufs,
 	   "UFS sub-system",
 	   "init [dev] - init UFS subsystem\n"
 	   "ufs list - list the logical units\n"
+	   "ufs create <lun> <size> <boot> - create a logical unit\n"
+	   "    <size> is in allocation units, see ufs list\n"
+	   "    <boot> is 0: not bootable, 1: boot LU A, 2: boot LU B\n"
+	   "ufs remove <lun> - remove a logical unit\n"
+	   "create and remove can reset the data of every logical unit\n"
 );
diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 279e808ba05..65f3ee3acb9 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -64,6 +64,9 @@
 /* maximum bytes per request */
 #define UFS_MAX_BYTES	(128 * 256 * 1024)
 
+/* bBootLunID: 0 is not bootable, 1 is boot logical unit A, 2 is B */
+#define UFS_BOOT_LUN_ID_MAX	2
+
 static inline bool ufshcd_is_hba_active(struct ufs_hba *hba);
 static inline void ufshcd_hba_stop(struct ufs_hba *hba);
 static int ufshcd_hba_enable(struct ufs_hba *hba);
@@ -1526,6 +1529,25 @@ out:
 	return ret;
 }
 
+/**
+ * ufshcd_write_desc - write a descriptor
+ *
+ * A descriptor can only be written whole.
+ */
+static int ufshcd_write_desc(struct ufs_hba *hba, enum desc_idn desc_id,
+			     int desc_index, u8 *buf, int size)
+{
+	int ret;
+
+	ret = ufshcd_query_descriptor_retry(hba, UPIU_QUERY_OPCODE_WRITE_DESC,
+					    desc_id, desc_index, 0, buf, &size);
+	if (ret)
+		dev_err(hba->dev, "%s: Failed writing descriptor. desc_id %d, desc_index %d, ret %d\n",
+			__func__, desc_id, desc_index, ret);
+
+	return ret;
+}
+
 /* replace non-printable or non-ASCII characters with spaces */
 static inline void ufshcd_remove_non_printable(uint8_t *val)
 {
@@ -2240,6 +2262,117 @@ int ufs_list_lus(struct udevice *ufs_dev)
 	return 0;
 }
 
+/*
+ * Read configuration descriptor 0 and find the parameters of a logical unit
+ * in it. Only this descriptor is read and written, so only the logical units
+ * it holds can be configured: LU 0-7 on a UFS 3.x device, even one that
+ * supports 32, whose other units are in configuration descriptors 1-3.
+ */
+static int ufs_read_conf_desc_unit(struct ufs_hba *hba, unsigned int lun,
+				   u8 *desc, u8 **unit)
+{
+	u8 dev_desc[QUERY_DESC_DEVICE_DEF_SIZE] = { };
+	unsigned int size = hba->desc_size.conf_desc;
+	unsigned int off, len, max_lun;
+	int ret;
+
+	ret = ufshcd_read_device_desc(hba, dev_desc, sizeof(dev_desc));
+	if (ret)
+		return ufs_query_errno(ret);
+
+	off = dev_desc[DEVICE_DESC_PARAM_UD_OFFSET];
+	len = dev_desc[DEVICE_DESC_PARAM_UD_LEN];
+	if (len < CONF_DESC_UNIT_PARAM_NUM_ALLOC_UNITS + sizeof(u32) ||
+	    off >= size || len > size - off)
+		return -ENODEV;
+
+	max_lun = (size - off) / len;
+	if (lun >= max_lun) {
+		dev_err(hba->dev, "LUN %u out of range, logical units 0-%u can be configured\n",
+			lun, max_lun - 1);
+		return -EINVAL;
+	}
+
+	ret = ufshcd_read_desc(hba, QUERY_DESC_IDN_CONFIGURATION, 0, desc,
+			       size);
+	if (ret)
+		return ufs_query_errno(ret);
+
+	*unit = desc + off + len * lun;
+
+	return 0;
+}
+
+static int ufs_write_conf_desc(struct ufs_hba *hba, unsigned int lun, u8 *desc)
+{
+	int ret;
+
+	ret = ufshcd_write_desc(hba, QUERY_DESC_IDN_CONFIGURATION, 0, desc,
+				hba->desc_size.conf_desc);
+	if (ret)
+		dev_err(hba->dev, "Failed to write LU descriptor for LUN %u\n",
+			lun);
+
+	return ufs_query_errno(ret);
+}
+
+int ufs_create_lu(struct udevice *ufs_dev, unsigned int lun, u32 size,
+		  unsigned int boot_lun_id)
+{
+	static const char * const boot[] = {
+		"", " (Boot LU A)", " (Boot LU B)"
+	};
+	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+	u8 desc[QUERY_DESC_MAX_SIZE];
+	struct ufs_geometry geo;
+	u8 *unit;
+	int ret;
+
+	if (!size || boot_lun_id > UFS_BOOT_LUN_ID_MAX)
+		return -EINVAL;
+
+	ret = ufs_read_geometry(hba, &geo);
+	if (ret)
+		return ret;
+
+	ret = ufs_read_conf_desc_unit(hba, lun, desc, &unit);
+	if (ret)
+		return ret;
+
+	unit[CONF_DESC_UNIT_PARAM_LU_ENABLE] = 1;
+	unit[CONF_DESC_UNIT_PARAM_BOOT_LUN_ID] = boot_lun_id;
+	unit[CONF_DESC_UNIT_PARAM_MEM_TYPE] = 0;	/* normal memory */
+	put_unaligned_be32(size, &unit[CONF_DESC_UNIT_PARAM_NUM_ALLOC_UNITS]);
+
+	ret = ufs_write_conf_desc(hba, lun, desc);
+	if (ret)
+		return ret;
+
+	printf("LUN %u created successfully (%llu MB)%s\n", lun,
+	       size * geo.alloc_unit >> 20, boot[boot_lun_id]);
+
+	return 0;
+}
+
+int ufs_remove_lu(struct udevice *ufs_dev, unsigned int lun)
+{
+	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+	u8 desc[QUERY_DESC_MAX_SIZE];
+	u8 *unit;
+	int ret;
+
+	ret = ufs_read_conf_desc_unit(hba, lun, desc, &unit);
+	if (ret)
+		return ret;
+
+	unit[CONF_DESC_UNIT_PARAM_LU_ENABLE] = 0;
+	unit[CONF_DESC_UNIT_PARAM_BOOT_LUN_ID] = 0;
+	unit[CONF_DESC_UNIT_PARAM_LU_WR_PROTECT] = 0;
+	put_unaligned_be32(0, &unit[CONF_DESC_UNIT_PARAM_NUM_ALLOC_UNITS]);
+
+	return ufs_write_conf_desc(hba, lun, desc);
+}
+
 static int ufs_start(struct ufs_hba *hba)
 {
 	struct ufs_dev_desc card = {0};
diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
index ad93e92b5c1..698a7f38871 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -456,6 +456,19 @@ enum geometry_desc_param {
 	GEOMETRY_DESC_PARAM_OPT_LOG_BLK_SIZE	= 0x44,
 };
 
+/*
+ * Offsets of a logical unit's parameters in a configuration descriptor. The
+ * device descriptor says where the first unit's parameters start
+ * (bUD0BaseOffset) and how long each unit's are (bUDConfigPLength).
+ */
+enum conf_desc_unit_param {
+	CONF_DESC_UNIT_PARAM_LU_ENABLE		= 0x0,
+	CONF_DESC_UNIT_PARAM_BOOT_LUN_ID	= 0x1,
+	CONF_DESC_UNIT_PARAM_LU_WR_PROTECT	= 0x2,
+	CONF_DESC_UNIT_PARAM_MEM_TYPE		= 0x3,
+	CONF_DESC_UNIT_PARAM_NUM_ALLOC_UNITS	= 0x4,
+};
+
 struct ufs_hba;
 
 enum {
diff --git a/include/ufs.h b/include/ufs.h
index 164a899ee4e..132a1d44932 100644
--- a/include/ufs.h
+++ b/include/ufs.h
@@ -33,6 +33,40 @@ int ufs_probe_dev(int index);
  */
 int ufs_list_lus(struct udevice *ufs_dev);
 
+/**
+ * ufs_create_lu() - create a logical unit on a UFS device
+ *
+ * @ufs_dev: UFS device, probed
+ * @lun: logical unit number. Only the units that configuration descriptor 0
+ *	 holds can be configured: 0-7
+ * @size: size in allocation units, whose size ufs_list_lus() prints
+ * @boot_lun_id: 0 for a unit that is not bootable, 1 for boot logical unit A,
+ *		 2 for boot logical unit B
+ *
+ * Enables the unit as normal memory, by rewriting the configuration
+ * descriptor. The device can reset the data of every logical unit when it
+ * takes the new layout, and the SCSI devices have to be scanned again.
+ *
+ * Return: 0 if OK, -ve on error
+ */
+int ufs_create_lu(struct udevice *ufs_dev, unsigned int lun, u32 size,
+		  unsigned int boot_lun_id);
+
+/**
+ * ufs_remove_lu() - remove a logical unit from a UFS device
+ *
+ * @ufs_dev: UFS device, probed
+ * @lun: logical unit number, as for ufs_create_lu()
+ *
+ * Disables the unit and clears its size, boot LUN ID and write protection,
+ * by rewriting the configuration descriptor. The device can reset the data
+ * of every logical unit when it takes the new layout, and the SCSI devices
+ * have to be scanned again.
+ *
+ * Return: 0 if OK, -ve on error
+ */
+int ufs_remove_lu(struct udevice *ufs_dev, unsigned int lun);
+
 #define UFS_RPMB_CID_SIZE	16
 #define UFS_RPMB_NUM_REGIONS	4
 
-- 
2.43.0

