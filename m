Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EAC606A332
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fqukLKgW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C8F0260F86;
	Thu, 17 Dec 2026 18:55:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 30hbVzmStt5c; Thu, 17 Dec 2026 18:55:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 843C760F29
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533749;
	b=GjBoVb3e6l4OL1UxALdOTEtq7qQ45G4Gdm+TipCvFuKhCK4MwaTCU3WVUQdBiFojJWwE
	 G5wBPC9Nz/57/FVLxX3oMYPCXoW9EKaxrn+WaL4F7RQqkn73hql17gHiFCHCtX13z3v2M
	 irkh9w923iPwDfa72Iu3n6WWNEa5yb5E7i2Vq+Gs+JzBHc69N6FLXQ7wWVVFeKYPoRzOH
	 wZnZdPKXKVDQ/8jDxPiw6nIBsXAX8McT/zzP/a033lXzCS3mNxBkiEbP75Wy52ZIALsLJ
	 aKIg/+bhRyG7nXzpQyoD2/zv09oRZZbVT9Y4MxTv99sxIl8jCkK1nS7w0zlouaDQbCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533749;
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
	bh=+7A8Y8GDb1uFanSfzMKnM0lU5d2dIIqubWjM8zMdCvM=;
	b=I/DRo6Bj13/FmbKAxV9UujU+fiDPUuxdSZXaysr1MYFFFpL3RXJf5I4Uh/8Cbo1kTqyo
	 CX0P8rZHb/b3OYPwd8SJSfNC65JA2zlCHag+ZdyqSpDNLio1EJK+4p4lm1q2H4xt74pT2
	 JKwW+B6TDczuuNMpClJdqhS0gCvtLRc0Qyo01k8F2ftPycgMC2n4fK9c9CRI1vz4eOmRq
	 +9eCk5uOoxoSe4D1t9YE364PeXVBNkdvdTuumv/+2xpIOGrXB9gQPJGsrj4GkkQplqqDH
	 CmhRWizeWzAJupnt1emP0jGJo3XyAOr3sizp1ctonQMAUkpwdPXYXofVl6GQg+TSTrg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533749;
	bh=+7A8Y8GDb1uFanSfzMKnM0lU5d2dIIqubWjM8zMdCvM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fqukLKgW7644sr2f/0I9zQI68DhpomwVRxEu3+7FsVbtXMZhpVBsA0Go82yCU852F
	 KQtYxOTe89CJICo7LPU8wr3fef5m5kqXA/LrlyYJ6C+XpdeLqgGskIrepM/6JdnHBq
	 3mmFSLFJRVQSf0fgQ83ni80IGmij45cgPisC5IEJXQD5zVwpl7gN+NHaN7+cYzxoa0
	 uTaHnKtGh6Kn7t/yVAUTD5yX+thOaLf+/DMP7zM7W//13HEv+WwbcMiKHdtqokIiYy
	 zutARhbyoI0Q8g3O5FdMvsRV/57L8O5Oz4X/oF2qOUjZG4ftE5KG/7BLOtON6X566X
	 qOrNMTk6g212g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 843C760F29;
	Thu, 17 Dec 2026 18:55:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DE004C6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CFC2182231
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id og_TX5ydTgna for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:55:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E349982233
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
 by smtp1.osuosl.org (Postfix) with ESMTPS id E349982233
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:37 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0485.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 18:55:29 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 18:55:29 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 1/3] ufs: Add RPMB access
Date: Fri, 18 Dec 2026 02:55:11 +0800
Message-ID: <20261217185513.974253-2-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217185513.974253-1-joshua.yeong@starfivetech.com>
References: <20261217185513.974253-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0026.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::21) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0485:EE_
X-MS-Office365-Filtering-Correlation-Id: 62a4f489-55d8-4a1b-7ba4-08df5c6f519b
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|22082099003|18002099003|38350700014|10067099003|261026140227099003|56012099006|261028144727099003|261026130827099003|261026121527099003|261026135527099003|261102123227099003|261022115727099003|261021130227099003|261022075727099003|261021135927099003|261022105027099003|261022113327099003|261021121427099003|261021133027099003|6133799003|261009223027099003|261021123027099003|3023799007;
X-Microsoft-Antispam-Message-Info: uGSDiEXx545e3FE5b+NfEaMEexOpM6cb21lzO0oELOd9Hj6gIGEd+9++Q3Jo6jlY8KH2Uzu2wZJeb/Bfk5Abu4DAbFmpk7aFqUjF/1PKCAsyWtbfPt87+eIVPvvMk+lCfwdAjZDehkmroKJ3uzywgc3MCHX9suNbn5J3sIh4E1Srl+cVaVxhATo7wQm60bp4H8Y97QchAoB0ssWLwZ6Kudoa1zWuAd2KX5XL5GINEPFtndhuRRre2eQZTr/dA+s4KLmU41+bxSGvnrQ8hOHcoQ5o5IINChLhQ2MLyCkZt4g9yf5+Bi4YrgAbDB7rInktzxEHlKQblBuaB5Od2GoWt78Jfi8+0y4F+n+khqn/ZUnSM/n1jV3Mg3G/BtduKLcikwiw9sqvG8SDM40L55bZZaQCbdw5R+BNmWW4Ijdmc3n2D490c11/iQoXG7mYy76gpXhAbsYytR+sF/oIBGcfN9GqGeeiV3jSoEURlsrt+updT6Ue9p4PnSamlzKwt+qNqFkYa/wohYwG8OWznSj/jwMPWKOGBIKjit60T10JGKG3Dd/YQiXhSIRn8Lq87PHJ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(261026140227099003)(56012099006)(261028144727099003)(261026130827099003)(261026121527099003)(261026135527099003)(261102123227099003)(261022115727099003)(261021130227099003)(261022075727099003)(261021135927099003)(261022105027099003)(261022113327099003)(261021121427099003)(261021133027099003)(6133799003)(261009223027099003)(261021123027099003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JuL/OZBUl5eT8JjMpaWUFnWJ6laAZOTB/y0oI1dO/qQSKN1KxNVbk3X76moJ?=
 =?us-ascii?Q?V0O6tCfp3ELMWhGMJ2Gbhm36PHD9ZqDm5sXM1udYdPW47Hd9MUJeb2pl8T0q?=
 =?us-ascii?Q?zfDYjUvWlkR+xKyx30Msq1IT3XnCSW23/RpZFHV1+JRX6IFtn602UpuiWq3O?=
 =?us-ascii?Q?Ly/go2HBAbzIy+MNQ/EQKm1uAHQzQaDt6t83ZGxeYEuFzk8S6DOyxH0B7MxL?=
 =?us-ascii?Q?hIquNzcHixBvfHc3BIm5GHixNKVMDcMe+j1fvGLaai7NS637DGglt4IHqpkU?=
 =?us-ascii?Q?a+w4000DjUFpSRPztkshaTiiZVHbpjHQ2K/vnG/s2tZBJcvao7HnJftWiUEB?=
 =?us-ascii?Q?nr/ZA+cKOT4aBqbIZNlArV91l8TurqthcmnVXcjxVRIFQ3Qt+6BxmN8bvOTW?=
 =?us-ascii?Q?5Djy1DkwgQyASi+yytvrpa0Gp/VaPM4Ufsj7z5/obrE1WuO9TWiwNGowents?=
 =?us-ascii?Q?yca78bLQydekbN1LbShHDsFgZtRcvGLn0obw84r9F+1v7HaCcXjQH9X5S2hk?=
 =?us-ascii?Q?cgLBr2rycae/j+NoTiqwMI/nUtdurBfLUnkoO4iBFGvAwenaWvSs/sBd3uI/?=
 =?us-ascii?Q?MXfZyGO6IU4ZR6zAsXDSrnf5tn5cgPySXInbWp3g9v+qQRsijSVSC4WpMY4o?=
 =?us-ascii?Q?QNpeXq5kaq9TBt9nCwKjGe3geRzoYqIPD3KGeauSUSrZ1tART073kAl2Ox3D?=
 =?us-ascii?Q?QrpIDxnbeBD/0tgcnAC57Ma2NnhYh68to1gn29dHcc0UiQh9gYP5rp8uglN2?=
 =?us-ascii?Q?GXHNWXu/lO4D8JVGTDqozRvyNRE+DsYzHUFFcvGVVKy1+lGDFz8N9aVUa9mC?=
 =?us-ascii?Q?O+LI7v1HUTy2cA/V5bYuGt8q6Zyxs8htm8oXWVrdBcGVTio3Gk6p/AE9R3gJ?=
 =?us-ascii?Q?4WE7J7krRrrMFmEU/ieECLoePaCSAXnKjuioDF3lLat1rATespMAj0iS+JOg?=
 =?us-ascii?Q?zPT6mG6C1GUa5iwl3YP4vTvif8Zlmet0PrI4qEmwAM5nLJYfkbRd/XtuzpC7?=
 =?us-ascii?Q?ZLSDujdOhyagMXnRJ6nElnQDTAGE55jGqaLytj43VSkjHoZog5b5XPw8KkXJ?=
 =?us-ascii?Q?OsPyaFvTt1RvZ1wfPkicHbw14tmnprn+NUy9EeXMGVIVb9QKpE5ZG1lyUCXp?=
 =?us-ascii?Q?PYp23Hair1kLug+CJI+KBGGnQbOryYy19cD5rSpcTvQEIsmas4DrkCNK++90?=
 =?us-ascii?Q?/avCvHkRgUh3SLVy9ZYYwkfn67PzTv5Eyz6tnk7izLjIAIUY5WK/U+OP9+JI?=
 =?us-ascii?Q?MKZvFfoHwK/bR8+yrukbG2Ef3TwC/48MuZaCM91hwkWvj3cfuNGws+20pBmQ?=
 =?us-ascii?Q?PlooyVwgU7l0UI56DxcTIJp1P6Ms++u5KJerME6dYk2j7WQzWO634gqqPXIF?=
 =?us-ascii?Q?nD/5xdGSUEgIApNxyVkJIWlsr6kFQ7yzOuAvW/Iif/7ZZkExzzPsnzbm5UWw?=
 =?us-ascii?Q?wba9SQgf+hLfF0Gjggx+vgjzAYe6CbEZlVZnjWYCXXQeuADk9Piy7meOlio3?=
 =?us-ascii?Q?yBpx5o3Lqv+KKYTSP9omo+96FNbqRjuybbk7gc4qA8dJARepnQaBCNm8BTIB?=
 =?us-ascii?Q?t1Zd4HumOQHgtxWQorGILMsI8k4r5Tcl0Q5VxJEaZ48aWkUgaLFGir/LiOwR?=
 =?us-ascii?Q?HnYghc2MZm/lPeOYTZoQjO+nq2Yl+Go2jLNMItIIskoruud8T/fgXEpwlYGS?=
 =?us-ascii?Q?sgyJoM8kSPIQmi8CI75guVyszLQZLgXCClPdB4BiO5kXmiei6vWdKeaNy0IY?=
 =?us-ascii?Q?GC4AW4cxY2g630X5YPLAySJmVlV5ytQ=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62a4f489-55d8-4a1b-7ba4-08df5c6f519b
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:55:29.2961 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sjshb8q15te3Ukn3AV4rYZKbqZbTxgXK63yTkpuTfx15zEPIsuEf24jR7rc0894F7mPXZERSTCsL/nDGQPAaLWJgJdRvdkb6vAXPyfCW6/Q=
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A UFS device's replay protected memory block is reached through the
RPMB well-known logical unit with SECURITY PROTOCOL IN and OUT, in
frames authenticated with HMAC-SHA256. Add that access for the four
RPMB regions:

- ufs_rpmb_read() and ufs_rpmb_write() move 256-byte blocks. A write
  signs each frame with the key; a read checks the MAC only when it is
  given the key.
- ufs_write_rpmb_key() programs a region's authentication key, and
  fails with -EEXIST if the region already has one.
- ufs_create_rpmb_lu() and ufs_remove_rpmb_lu() enable or disable
  region 1-3 in configuration descriptor 0 and set its size, in
  128 KiB units.

Probe now also reads the RPMB unit descriptor, for the enabled regions
and their sizes, and sends TEST UNIT READY to the RPMB unit until it
succeeds, for up to a second, so that the first RPMB request after
power-on does not fail on a unit attention. Either failing fails the
probe. ufs_list_lus() lists the regions too.

Add the two opcodes to scsi.h.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/ufs/ufs-uclass.c | 628 +++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufs.h        |  63 ++++
 include/scsi.h           |   2 +
 include/ufs.h            |  78 +++++
 4 files changed, 771 insertions(+)

diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index f446ddcff5a..0a5ac9f4f13 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -11,6 +11,7 @@
 #include <bouncebuf.h>
 #include <charset.h>
 #include <clk.h>
+#include <cyclic.h>
 #include <dm.h>
 #include <log.h>
 #include <dm/device_compat.h>
@@ -28,6 +29,7 @@
 #include <linux/bitops.h>
 #include <linux/delay.h>
 #include <linux/dma-mapping.h>
+#include <u-boot/sha256.h>
 
 #include "ufs.h"
 
@@ -65,6 +67,15 @@
 
 #define UFS_BOOT_LUN_ID_MASK 0x3
 
+#define SHA256_BLOCK_SIZE	64
+#define UFS_RPMB_SZ_MAC		32
+#define UFS_RPMB_BLK_SIZE	256
+#define UFS_RPMB_LUN_ID		0xC4
+#define UFS_RPMB_HMAC_DATA_LEN  284
+#define UFS_JEDEC_SEC_PROTOCOL_ID 0xEC
+#define UFS_RPMB_MAX_BLK_CNT	128
+#define UFS_RPMB_MIN_BLK_SZ_KB  128
+
 static inline bool ufshcd_is_hba_active(struct ufs_hba *hba);
 static inline void ufshcd_hba_stop(struct ufs_hba *hba);
 static int ufshcd_hba_enable(struct ufs_hba *hba);
@@ -1772,6 +1783,252 @@ static int ufshcd_read_unit_desc(struct ufs_hba *hba, u8 *buf, u32 size, u8 lun)
 	return ufshcd_read_desc(hba, QUERY_DESC_IDN_UNIT, lun, buf, size);
 }
 
+static void ufs_rpmb_prepare_security_out(struct scsi_cmd *pccb, u8 region,
+					  struct ufs_rpmb_frame *frame, u32 blk)
+{
+	memset(pccb, 0, sizeof(*pccb));
+	pccb->cmd[0] = SCSI_SECURITY_PROTOCOL_OUT;
+	pccb->cmd[1] = UFS_JEDEC_SEC_PROTOCOL_ID;
+	pccb->cmd[2] = region;
+	pccb->cmd[3] = 1;
+	put_unaligned_be32(blk * 512, &pccb->cmd[6]);
+	pccb->cmdlen = 12;
+	pccb->lun = UFS_RPMB_LUN_ID;
+	pccb->pdata = (uint8_t *)frame;
+	pccb->datalen = sizeof(struct ufs_rpmb_frame);
+	pccb->dma_dir = DMA_TO_DEVICE;
+}
+
+static void ufs_rpmb_prepare_security_in(struct scsi_cmd *pccb, u8 region,
+					 struct ufs_rpmb_frame *frame)
+{
+	memset(pccb, 0, sizeof(*pccb));
+	pccb->cmd[0] = SCSI_SECURITY_PROTOCOL_IN;
+	pccb->cmd[1] = UFS_JEDEC_SEC_PROTOCOL_ID;
+	pccb->cmd[2] = region;
+	pccb->cmd[3] = 1;
+	pccb->cmd[8] = 2;
+	pccb->cmdlen = 12;
+	pccb->lun = UFS_RPMB_LUN_ID;
+	pccb->pdata = (uint8_t *)frame;
+	pccb->datalen = sizeof(struct ufs_rpmb_frame);
+	pccb->dma_dir = DMA_FROM_DEVICE;
+}
+
+static int ufs_rpmb_read_counter(struct udevice *scsi_dev, u8 region,
+				 struct ufs_rpmb_frame *rpmb_frame, u32 *counter)
+{
+	int ret = 0;
+	struct scsi_cmd *pccb;
+
+	pccb = kmalloc(sizeof(*pccb), GFP_KERNEL);
+	if (!pccb)
+		return -ENOMEM;
+	memset((uint8_t *)pccb, 0, sizeof(*pccb));
+
+	rpmb_frame->request_response = cpu_to_be16(RPMB_REQ_TYPE_GET_WRITE_COUNTER);
+	ufs_rpmb_prepare_security_out(pccb, region, rpmb_frame, 0);
+	pccb->cmd[8] = 2;
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+	if (ret)
+		goto out;
+
+	ufs_rpmb_prepare_security_in(pccb, region, rpmb_frame);
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+	if (ret)
+		goto out;
+
+	*counter = rpmb_frame->write_counter;
+out:
+	kfree(pccb);
+	return (ret) ? ret : be16_to_cpu(rpmb_frame->result);
+}
+
+static void ufs_rpmb_hmac(u8 *key, u8 *buff, int len, u8 *output)
+{
+	sha256_context ctx;
+	int i;
+	u8 k_ipad[SHA256_BLOCK_SIZE];
+	u8 k_opad[SHA256_BLOCK_SIZE];
+
+	sha256_starts(&ctx);
+
+	/*
+	 * According to RFC 4634, the HMAC transform looks like:
+	 * SHA(K XOR opad, SHA(K XOR ipad, text))
+	 *
+	 * where K is an n byte key.
+	 * ipad is the byte 0x36 repeated blocksize times
+	 * opad is the byte 0x5c repeated blocksize times
+	 * and text is the data being protected.
+	 */
+
+	for (i = 0; i < UFS_RPMB_SZ_MAC; i++) {
+		k_ipad[i] = key[i] ^ 0x36;
+		k_opad[i] = key[i] ^ 0x5c;
+	}
+	/* remaining pad bytes are '\0' XOR'd with ipad and opad values */
+	for ( ; i < SHA256_BLOCK_SIZE; i++) {
+		k_ipad[i] = 0x36;
+		k_opad[i] = 0x5c;
+	}
+	sha256_update(&ctx, k_ipad, SHA256_BLOCK_SIZE);
+	sha256_update(&ctx, buff, len);
+	sha256_finish(&ctx, output);
+
+	/* Init context for second pass */
+	sha256_starts(&ctx);
+
+	/* start with outer pad */
+	sha256_update(&ctx, k_opad, SHA256_BLOCK_SIZE);
+
+	/* then results of 1st hash */
+	sha256_update(&ctx, output, UFS_RPMB_SZ_MAC);
+
+	/* finish up 2nd pass */
+	sha256_finish(&ctx, output);
+}
+
+static int ufs_rpmb_blk_read(struct udevice *scsi_dev, u8 region,
+			     struct ufs_rpmb_frame *rpmb_frame,
+			     u16 lba, u16 blkcnt)
+{
+	int ret = 0;
+	struct scsi_cmd *pccb;
+
+	pccb = kmalloc(sizeof(*pccb), GFP_KERNEL);
+	if (!pccb)
+		return -ENOMEM;
+	memset((uint8_t *)pccb, 0, sizeof(*pccb));
+
+	rpmb_frame->address = cpu_to_be16(lba);
+	rpmb_frame->block_count = cpu_to_be16(blkcnt);
+	rpmb_frame->request_response = cpu_to_be16(RPMB_REQ_TYPE_READ_DATA);
+	rpmb_frame->write_counter = 0;
+	memset(rpmb_frame->mac_key, 0, 32);
+
+	ufs_rpmb_prepare_security_out(pccb, region, rpmb_frame, blkcnt);
+	pccb->datalen = 512 * blkcnt;
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+	if (ret)
+		goto out;
+
+	ufs_rpmb_prepare_security_in(pccb, region, rpmb_frame);
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+out:
+	kfree(pccb);
+	return (ret) ? ret : be16_to_cpu(rpmb_frame->result);
+}
+
+static int ufs_rpmb_blk_write(struct udevice *scsi_dev, u8 region,
+			      struct ufs_rpmb_frame *rpmb_frame,
+			      u16 lba, u16 blkcnt, u8 *key_addr)
+{
+	int ret = 0;
+	struct scsi_cmd *pccb;
+
+	pccb = kmalloc(sizeof(*pccb), GFP_KERNEL);
+	if (!pccb)
+		return -ENOMEM;
+	memset((uint8_t *)pccb, 0, sizeof(*pccb));
+
+	rpmb_frame->address = cpu_to_be16(lba);
+	rpmb_frame->block_count = cpu_to_be16(blkcnt);
+	rpmb_frame->request_response = cpu_to_be16(RPMB_REQ_TYPE_WRITE_DATA);
+
+	/* HMAC-SHA256 */
+	ufs_rpmb_hmac(key_addr, rpmb_frame->data, UFS_RPMB_HMAC_DATA_LEN, rpmb_frame->mac_key);
+
+	ufs_rpmb_prepare_security_out(pccb, region, rpmb_frame, blkcnt);
+	pccb->datalen = 512 * blkcnt;
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+	if (ret)
+		goto out;
+
+	memset((uint8_t *)rpmb_frame, 0, sizeof(*rpmb_frame));
+	rpmb_frame->request_response = cpu_to_be16(RPMB_REQ_TYPE_RESULT_READ);
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+	if (ret)
+		goto out;
+
+	ufs_rpmb_prepare_security_in(pccb, region, rpmb_frame);
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+out:
+	kfree(pccb);
+	return (ret) ? ret : be16_to_cpu(rpmb_frame->result);
+}
+
+static int ufs_rpmb_verify_size(struct udevice *ufs_dev, u8 region, u32 lba, u32 blkcnt)
+{
+	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+	u32 max_blk;
+	u32 region_size[4] = {
+		hba->rpmb_region_0_size,
+		hba->rpmb_region_1_size,
+		hba->rpmb_region_2_size,
+		hba->rpmb_region_3_size
+	};
+
+	if (region >= ARRAY_SIZE(region_size))
+		return -EINVAL;
+
+	max_blk = region_size[region] * 512;
+	if (!blkcnt || lba >= max_blk || (max_blk - lba) < blkcnt) {
+		dev_err(hba->dev, "Requested read/write area overbound\n");
+		return -EPERM;
+	}
+
+	return 0;
+}
+
+static int ufs_rpmb_key_validation(struct udevice *scsi_dev, u8 region,
+				   struct ufs_rpmb_frame *rpmb_frame)
+{
+	int ret = 0;
+	struct scsi_cmd *pccb;
+
+	pccb = kmalloc(sizeof(*pccb), GFP_KERNEL);
+	if (!pccb)
+		return -ENOMEM;
+	memset((uint8_t *)pccb, 0, sizeof(*pccb));
+
+	rpmb_frame->request_response = cpu_to_be16(RPMB_REQ_TYPE_RESULT_READ);
+	ufs_rpmb_prepare_security_out(pccb, region, rpmb_frame, 0);
+	pccb->cmd[8] = 2;
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+	if (ret)
+		goto out;
+
+	ufs_rpmb_prepare_security_in(pccb, region, rpmb_frame);
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+out:
+	kfree(pccb);
+	return (ret) ? ret : be16_to_cpu(rpmb_frame->result);
+}
+
+static int ufs_rpmb_key_program_request(struct udevice *scsi_dev, u8 region,
+					struct ufs_rpmb_frame *rpmb_frame,
+					u8 *key_addr)
+{
+	int ret = 0;
+	struct scsi_cmd *pccb;
+
+	pccb = kmalloc(sizeof(*pccb), GFP_KERNEL);
+	if (!pccb)
+		return -ENOMEM;
+	memset((uint8_t *)pccb, 0, sizeof(*pccb));
+	memset(rpmb_frame, 0, 512);
+	memcpy(rpmb_frame->mac_key, key_addr, 32);
+
+	rpmb_frame->request_response = cpu_to_be16(RPMB_REQ_TYPE_PROGRAM_KEY);
+	ufs_rpmb_prepare_security_out(pccb, region, rpmb_frame, 0);
+	pccb->cmd[8] = 2;
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+
+	kfree(pccb);
+	return ret;
+}
+
 /**
  * ufshcd_read_string_desc - read string descriptor
  *
@@ -2011,6 +2268,35 @@ out:
 	return err;
 }
 
+static int ufs_get_rpmb_unit_desc(struct ufs_hba *hba)
+{
+	int err;
+	size_t buff_len;
+	u8 *desc_buf;
+
+	buff_len = max_t(size_t, hba->desc_size.unit_desc,
+			 QUERY_DESC_MAX_SIZE + 1);
+	desc_buf = kmalloc(buff_len, GFP_KERNEL);
+	if (!desc_buf)
+		return -ENOMEM;
+
+	err = ufshcd_read_unit_desc(hba, desc_buf, hba->desc_size.unit_desc, UFS_RPMB_LUN_ID);
+	if (err) {
+		dev_err(hba->dev, "%s: Failed reading RPMB unit Desc. err = %d\n",
+			__func__, err);
+		goto out;
+	}
+
+	hba->rpmb_region_en = desc_buf[RPMB_DESC_REGION_ENABLE] | 1;
+	hba->rpmb_region_0_size = desc_buf[RPMB_DESC_REGION0_SIZE];
+	hba->rpmb_region_1_size = desc_buf[RPMB_DESC_REGION1_SIZE];
+	hba->rpmb_region_2_size = desc_buf[RPMB_DESC_REGION2_SIZE];
+	hba->rpmb_region_3_size = desc_buf[RPMB_DESC_REGION3_SIZE];
+out:
+	kfree(desc_buf);
+	return err;
+}
+
 /**
  * ufshcd_get_max_pwr_mode - reads the max power mode negotiated with device
  */
@@ -2261,6 +2547,33 @@ void ufs_list_lus(struct udevice *ufs_dev)
 		}
 	}
 
+	/* RPMB LU */
+	ufshcd_read_unit_desc(hba, desc_buf, hba->desc_size.unit_desc, UFS_RPMB_LUN_ID);
+	if (desc_buf[RPMB_DESC_LU_ENABLE]) {
+		u8 region_en = desc_buf[RPMB_DESC_REGION_ENABLE];
+
+		unsigned int size_kb = desc_buf[RPMB_DESC_REGION0_SIZE] * UFS_RPMB_MIN_BLK_SZ_KB;
+		unsigned int size_mb_x100 = (size_kb * 100) / 1024;
+
+		printf("RPMB | %6u.%02u | Region 0\n",
+		       size_mb_x100 / 100,
+		       size_mb_x100 % 100);
+
+		for (idx = 1; idx < 4; idx++) {
+			if (region_en & (1 << idx)) {
+				size_kb = desc_buf[RPMB_DESC_REGION0_SIZE + idx] *
+					  UFS_RPMB_MIN_BLK_SZ_KB;
+				size_mb_x100 = (size_kb * 100) / 1024;
+
+				printf("RPMB | %6u.%02u | %s\n",
+				       size_mb_x100 / 100,
+				       size_mb_x100 % 100,
+				       (idx == 1) ? "Region 1" :
+				       (idx == 2) ? "Region 2" : "Region 3");
+			}
+		}
+	}
+
 	printf("-----------------------------\n");
 	printf("UFS unused size (exclude RPMB): %lld MB\n",
 	       (unsigned long long)unused_size_mb);
@@ -2388,6 +2701,304 @@ out:
 	return ret;
 }
 
+int ufs_create_rpmb_lu(struct udevice *ufs_dev, u8 region, u32 size)
+{
+	int ret;
+	size_t buff_len;
+	u8 *desc_buf;
+	int remain_size;
+	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+
+	buff_len = max_t(size_t, hba->desc_size.conf_desc, QUERY_DESC_MAX_SIZE + 1);
+	desc_buf = kmalloc(buff_len, GFP_KERNEL);
+	if (!desc_buf)
+		return -ENOMEM;
+
+	ret = ufshcd_read_configuration_desc(hba, desc_buf, hba->desc_size.conf_desc, 0);
+	if (ret)
+		goto out;
+
+	if (region > 3) {
+		dev_err(hba->dev, "Maximum value for RPMB region is 3\n");
+		ret = -EPERM;
+		goto out;
+	}
+
+	/* RPMB Max size 16MB, 1 blk size 128kb. Max blk count 128 blks */
+	remain_size = UFS_RPMB_MAX_BLK_CNT -
+		      (desc_buf[CONF_DESC_RPMB_REGION1_SIZE] +
+		       desc_buf[CONF_DESC_RPMB_REGION2_SIZE] +
+		       desc_buf[CONF_DESC_RPMB_REGION3_SIZE]);
+
+	if (size > remain_size) {
+		dev_err(hba->dev, "Requested size more than available size.\n");
+		dev_err(hba->dev, "Total RPMB LU only 16MB\n");
+		ret = -EPERM;
+		goto out;
+	}
+
+	desc_buf[CONF_DESC_CONF_DESC_CONTINUE] = 0;
+	desc_buf[CONF_DESC_DESCR_ACCESS_EN] = 1;
+	desc_buf[CONF_DESC_RPMB_REGION_EN] |= 1 << region;
+	desc_buf[CONF_DESC_RPMB_REGION_EN + region] = size;
+
+	ret = ufshcd_write_configuration_desc(hba, desc_buf, hba->desc_size.conf_desc);
+	if (ret)
+		goto out;
+
+	printf("RPMB region %d created successfully (%u MB)\n",
+	       region, (size * UFS_RPMB_MIN_BLK_SZ_KB) / 1024);
+
+	ufs_get_rpmb_unit_desc(hba);
+
+out:
+	kfree(desc_buf);
+	return ret;
+}
+
+int ufs_remove_rpmb_lu(struct udevice *ufs_dev, u8 region)
+{
+	int ret;
+	size_t buff_len;
+	u8 *desc_buf;
+	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+
+	buff_len = max_t(size_t, hba->desc_size.conf_desc, QUERY_DESC_MAX_SIZE + 1);
+	desc_buf = kmalloc(buff_len, GFP_KERNEL);
+	if (!desc_buf)
+		return -ENOMEM;
+
+	ret = ufshcd_read_configuration_desc(hba, desc_buf, hba->desc_size.conf_desc, 0);
+	if (ret)
+		goto out;
+
+	if (region > 3) {
+		dev_err(hba->dev, "Maximum value for RPMB region is 3\n");
+		ret = -EPERM;
+		goto out;
+	}
+
+	desc_buf[CONF_DESC_CONF_DESC_CONTINUE] = 0;
+	desc_buf[CONF_DESC_DESCR_ACCESS_EN] = 1;
+	desc_buf[CONF_DESC_RPMB_REGION_EN] &= ~(1 << region);
+	desc_buf[CONF_DESC_RPMB_REGION_EN + region] = 0;
+
+	ret = ufshcd_write_configuration_desc(hba, desc_buf, hba->desc_size.conf_desc);
+	if (ret)
+		goto out;
+
+	ufs_get_rpmb_unit_desc(hba);
+	printf("RPMB region %d removed successfully\n", region);
+out:
+	kfree(desc_buf);
+	return ret;
+}
+
+int ufs_rpmb_read(struct udevice *ufs_dev, u8 region, void *addr, u32 lba,
+		  u32 blkcnt, u8 *key_addr)
+{
+	int ret = 0;
+	struct udevice *scsi_dev;
+	struct ufs_rpmb_frame *frame_buffer;
+	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+
+	device_find_first_child(ufs_dev, &scsi_dev);
+	if (!scsi_dev)
+		return -ENODEV;
+
+	if (!(hba->rpmb_region_en & BIT(region))) {
+		dev_err(hba->dev, "RPMB region %d is not enabled\n", region);
+		return -EPERM;
+	}
+
+	if (ufs_rpmb_verify_size(ufs_dev, region, lba, blkcnt))
+		return -EPERM;
+
+	frame_buffer = kmalloc(sizeof(*frame_buffer), GFP_KERNEL);
+	if (!frame_buffer)
+		return -ENOMEM;
+	memset((uint8_t *)frame_buffer, 0, sizeof(*frame_buffer));
+
+	/* Check RPMB Key */
+	ret = ufs_rpmb_read_counter(scsi_dev, region, frame_buffer, &frame_buffer->write_counter);
+	if (ret == RPMB_AUTH_KEY_NOT_PROG) {
+		dev_err(hba->dev, "Please perform RPMB key programming first\n");
+		ret = -EPERM;
+		goto out;
+	}
+
+	do {
+		schedule();
+
+		memset((uint8_t *)frame_buffer, 0, sizeof(*frame_buffer));
+		ret = ufs_rpmb_blk_read(scsi_dev, region, frame_buffer, lba, 1);
+		if (ret) {
+			dev_err(hba->dev, "RPMB read of block #%d failed %d\n",
+				lba, ret);
+			ret = -EINVAL;
+			break;
+		}
+
+		/* Check the HMAC if key is provided */
+		if (key_addr) {
+			u8 ret_hmac[UFS_RPMB_SZ_MAC];
+
+			ufs_rpmb_hmac(key_addr, frame_buffer->data,
+				      UFS_RPMB_HMAC_DATA_LEN, ret_hmac);
+			if (memcmp(ret_hmac, frame_buffer->mac_key, UFS_RPMB_SZ_MAC)) {
+				dev_err(hba->dev, "MAC error on block #%d\n", lba);
+				ret = -EBADMSG;
+				break;
+			}
+		}
+
+		memcpy(addr, frame_buffer->data, UFS_RPMB_BLK_SIZE);
+		addr += UFS_RPMB_BLK_SIZE;
+		lba++;
+		blkcnt--;
+	} while (blkcnt != 0);
+
+out:
+	kfree(frame_buffer);
+	return ret;
+}
+
+int ufs_rpmb_write(struct udevice *ufs_dev, u8 region, void *addr, u32 lba,
+		   u32 blkcnt, u8 *key_addr)
+{
+	int ret = 0;
+	struct udevice *scsi_dev;
+	struct ufs_rpmb_frame *frame_buffer;
+	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+
+	device_find_first_child(ufs_dev, &scsi_dev);
+	if (!scsi_dev)
+		return -ENODEV;
+
+	if (!(hba->rpmb_region_en & BIT(region))) {
+		dev_err(hba->dev, "RPMB region %d is not enabled\n", region);
+		return -EPERM;
+	}
+
+	if (ufs_rpmb_verify_size(ufs_dev, region, lba, blkcnt))
+		return -EPERM;
+
+	frame_buffer = kmalloc(sizeof(*frame_buffer), GFP_KERNEL);
+	if (!frame_buffer)
+		return -ENOMEM;
+	memset((uint8_t *)frame_buffer, 0, sizeof(*frame_buffer));
+
+	/* Check RPMB Key */
+	ret = ufs_rpmb_read_counter(scsi_dev, region, frame_buffer, &frame_buffer->write_counter);
+	if (ret == RPMB_AUTH_KEY_NOT_PROG) {
+		dev_err(hba->dev, "Please perform RPMB key programming first\n");
+		ret = -EPERM;
+		goto out;
+	}
+
+	do {
+		schedule();
+
+		memcpy(frame_buffer->data, addr, UFS_RPMB_BLK_SIZE);
+		ret = ufs_rpmb_blk_write(scsi_dev, region, frame_buffer, lba, 1, key_addr);
+		if (ret) {
+			dev_err(hba->dev, "RPMB write of block #%d failed %d\n",
+				lba, ret);
+			ret = -EINVAL;
+			break;
+		}
+
+		memset((uint8_t *)frame_buffer, 0, sizeof(*frame_buffer));
+		ufs_rpmb_read_counter(scsi_dev, region, frame_buffer, &frame_buffer->write_counter);
+
+		addr += UFS_RPMB_BLK_SIZE;
+		lba++;
+		blkcnt--;
+	} while (blkcnt != 0);
+
+out:
+	kfree(frame_buffer);
+	return ret;
+}
+
+int ufs_write_rpmb_key(struct udevice *ufs_dev, u8 region, u8 *key_addr)
+{
+	int ret = 0;
+	struct udevice *scsi_dev;
+	struct ufs_rpmb_frame *frame_buffer;
+
+	if (region > 3) {
+		dev_err(ufs_dev, "Maximum value for RPMB region is 3\n");
+		return -EPERM;
+	}
+
+	device_find_first_child(ufs_dev, &scsi_dev);
+	if (!scsi_dev)
+		return -ENODEV;
+
+	frame_buffer = kmalloc(sizeof(*frame_buffer), GFP_KERNEL);
+	if (!frame_buffer)
+		return -ENOMEM;
+
+	memset((uint8_t *)frame_buffer, 0, sizeof(*frame_buffer));
+	ret = ufs_rpmb_key_validation(scsi_dev, region, frame_buffer);
+	if (ret != RPMB_OP_OKAY && ret != RPMB_SEC_WP_ACCESS_FAILURE) {
+		if (ret == RPMB_AUTH_KEY_NOT_PROG) {
+			memset((uint8_t *)frame_buffer, 0, sizeof(*frame_buffer));
+			ret = ufs_rpmb_key_program_request(scsi_dev, region,
+							   frame_buffer, key_addr);
+			if (ret) {
+				dev_err(ufs_dev, "UFS RPMB key programming request failed\n");
+				goto out;
+			}
+			memset((uint8_t *)frame_buffer, 0, sizeof(*frame_buffer));
+			ret = ufs_rpmb_key_validation(scsi_dev, region, frame_buffer);
+			if (ret != RPMB_OP_OKAY)
+				dev_err(ufs_dev, "UFS RPMB key programming validation failed(0x%x)\n",
+					ret);
+		} else {
+			dev_err(ufs_dev, "UFS RPMB key programming validation failed(0x%x)\n",
+				ret);
+		}
+	} else {
+		/* The region already has a key */
+		ret = -EEXIST;
+	}
+
+out:
+	kfree(frame_buffer);
+	return ret;
+}
+
+static int ufs_rpmb_unit_ready(struct udevice *ufs_dev)
+{
+	int ret = 0;
+	struct scsi_cmd *pccb;
+	struct udevice *scsi_dev;
+
+	device_find_first_child(ufs_dev, &scsi_dev);
+	if (!scsi_dev)
+		return -ENODEV;
+
+	pccb = kmalloc(sizeof(*pccb), GFP_KERNEL);
+	if (!pccb) {
+		ret = -ENOMEM;
+		goto out;
+	}
+	memset((uint8_t *)pccb, 0, sizeof(*pccb));
+
+	pccb->cmd[0] = SCSI_TST_U_RDY;
+	pccb->cmdlen = 6;
+	pccb->lun = UFS_RPMB_LUN_ID;
+	ret = ufs_scsi_exec(scsi_dev, pccb);
+	if (ret)
+		goto out;
+
+out:
+	kfree(pccb);
+	return ret;
+}
+
 static int ufs_start(struct ufs_hba *hba)
 {
 	struct ufs_dev_desc card = {0};
@@ -2426,6 +3037,14 @@ static int ufs_start(struct ufs_hba *hba)
 		return ret;
 	}
 
+	ret = ufs_get_rpmb_unit_desc(hba);
+	if (ret) {
+		dev_err(hba->dev, "%s: Failed getting RPMB unit descriptor. err = %d\n",
+			__func__, ret);
+
+		return ret;
+	}
+
 	if (ufshcd_get_max_pwr_mode(hba)) {
 		dev_err(hba->dev,
 			"%s: Failed getting max supported power mode\n",
@@ -2451,6 +3070,7 @@ int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
 	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
 	struct scsi_plat *scsi_plat;
 	struct udevice *scsi_dev;
+	unsigned long start;
 	void __iomem *mmio_base;
 	int err;
 
@@ -2541,6 +3161,14 @@ int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
 	if (err)
 		return err;
 
+	start = get_timer(0);
+	while (ufs_rpmb_unit_ready(ufs_dev)) {
+		if (get_timer(start) > UFS_UIC_CMD_TIMEOUT) {
+			dev_err(hba->dev, "RPMB LU not ready timeout\n");
+			return -ETIMEDOUT;
+		}
+	}
+
 	return 0;
 }
 
diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
index 062e9bf892e..0a2cac8e64f 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -396,6 +396,25 @@ enum device_desc_param {
 	DEVICE_DESC_PARAM_PRDCT_REV		= 0x2A,
 };
 
+/* Configuration descriptor parameters offsets in bytes */
+enum device_conf_param {
+	CONF_DESC_LENGTH		= 0x00,
+	CONF_DESC_DESCRIPTOR_IDN	= 0x01,
+	CONF_DESC_CONF_DESC_CONTINUE	= 0x02,
+	CONF_DESC_BOOT_ENABLE		= 0x03,
+	CONF_DESC_DESCR_ACCESS_EN	= 0x04,
+	CONF_DESC_INIT_POWER_MODE	= 0x05,
+	CONF_DESC_HIGH_PRIORITY_LUN	= 0x06,
+	CONF_DESC_SECURE_REMOVAL_TYPE	= 0x07,
+	CONF_DESC_INIT_ACTIVE_ICC_LVL	= 0x08,
+	CONF_DESC_PERIODIC_RTC_UPDATE	= 0x09,
+	CONF_DESC_RESERVED		= 0x0B,
+	CONF_DESC_RPMB_REGION_EN	= 0x0C,
+	CONF_DESC_RPMB_REGION1_SIZE	= 0x0D,
+	CONF_DESC_RPMB_REGION2_SIZE	= 0x0E,
+	CONF_DESC_RPMB_REGION3_SIZE	= 0x0F
+};
+
 /* Geometry descriptor parameters offsets in bytes */
 enum ufs_geometry_desc_offsets {
 	UFS_GEOMETRY_LENGTH				= 0x00,
@@ -785,6 +804,50 @@ struct ufs_hba {
 	struct ufs_pwr_mode_info max_pwr_info;
 
 	struct ufs_dev_cmd dev_cmd;
+
+	/* RPMB */
+	u8 rpmb_region_en;
+	u8 rpmb_region_0_size;
+	u8 rpmb_region_1_size;
+	u8 rpmb_region_2_size;
+	u8 rpmb_region_3_size;
+};
+
+/* RPMB Operation Result Response */
+enum ufs_rpmb_operaton_result {
+	RPMB_OP_OKAY,
+	RPMB_GENERAL_FAILURE,
+	RPMB_AUTH_FAILURE,
+	RPMB_COUNTER_FAILURE,
+	RPMB_ADDRESS_FAILURE,
+	RPMB_WRITE_FAILURE,
+	RPMB_READ_FAILURE,
+	RPMB_AUTH_KEY_NOT_PROG,
+	RPMB_SEC_WP_ACCESS_FAILURE,
+	RPMB_INVALID_SEC_WP_BLK_CFG_PARAM,
+	RPMB_SEC_WP_NOT_SUPPORTED
+};
+
+enum ufs_rpmb_request_msg_types {
+	RPMB_REQ_TYPE_PROGRAM_KEY = 0x01,
+	RPMB_REQ_TYPE_GET_WRITE_COUNTER,
+	RPMB_REQ_TYPE_WRITE_DATA,
+	RPMB_REQ_TYPE_READ_DATA,
+	RPMB_REQ_TYPE_RESULT_READ,
+	RPMB_REQ_TYPE_SEC_WP_BLK_CFG_WRITE,
+	RPMB_REQ_TYPE_SEC_WP_BLK_CFG_READ
+};
+
+struct ufs_rpmb_frame {
+	u8 stuff[196];
+	u8 mac_key[32];
+	u8 data[256];
+	u8 nonce[16];
+	u32 write_counter;
+	u16 address;
+	u16 block_count;
+	u16 result;
+	u16 request_response;
 };
 
 static inline int ufshcd_ops_init(struct ufs_hba *hba)
diff --git a/include/scsi.h b/include/scsi.h
index 2520a8b8fe6..cc79b6dd4c4 100644
--- a/include/scsi.h
+++ b/include/scsi.h
@@ -183,6 +183,8 @@ struct scsi_cmd {
 #define SCSI_WRITE_LONG	0x3F		/* Write Long (O) */
 #define SCSI_WRITE_SAME	0x41		/* Write Same (O) */
 #define SCSI_UNMAP	0x42		/* Write 10-Byte (MANDATORY) */
+#define SCSI_SECURITY_PROTOCOL_IN	0xA2	/* Security Protocol In (O) */
+#define SCSI_SECURITY_PROTOCOL_OUT	0xB5	/* Security Protocol Out (O) */
 
 /**
  * enum scsi_cmd_phase - current phase of the SCSI protocol
diff --git a/include/ufs.h b/include/ufs.h
index 8b4c01b5f87..4baefa6d35f 100644
--- a/include/ufs.h
+++ b/include/ufs.h
@@ -57,4 +57,82 @@ int ufs_create_lu(struct udevice *ufs_dev, u8 lun, u32 size, u32 attr);
  */
 int ufs_remove_lu(struct udevice *ufs_dev, int lun);
 
+/**
+ * ufs_create_rpmb_lu() - Create a new RPMB Logical Unit (LU) on a UFS device
+ *
+ * @ufs_dev: Pointer to the UFS device
+ * @region:     Logical Unit Number RPMB region (1-3)
+ * @size:    Size of the LU in blocks (4MB per block)
+ *
+ * This function creates a new LU on the specified UFS device with the given
+ * size and attributes.
+ *
+ * Return: 0 on success, -ve on error
+ */
+int ufs_create_rpmb_lu(struct udevice *ufs_dev, u8 region, u32 size);
+
+/**
+ * ufs_remove_rpmb_lu() - Remove RPMB Logical Unit (LU) on a UFS device
+ *
+ * @ufs_dev: Pointer to the UFS device
+ * @region:     Logical Unit Number RPMB region (1-3)
+ *
+ * This function remove exisitng RPMB LU on the specified UFS device with the given
+ * region.
+ *
+ * Return: 0 on success, -ve on error
+ */
+int ufs_remove_rpmb_lu(struct udevice *ufs_dev, u8 region);
+
+/**
+ * ufs_rpmb_read() - Read RPMB Logical Unit (LU) on a UFS device
+ *
+ * @ufs_dev: Pointer to the UFS device
+ * @region:     Logical Unit Number RPMB region (0-3)
+ * @addr:    Address to store read data
+ * @lba:     Logical Block Address to start reading from
+ * @blkcnt:  Number of blocks to read
+ * @key_addr: Pointer to the RPMB authentication key
+ *
+ * This function read RPMB LU on the specified UFS device with the given
+ * region, lba, and block count.
+ *
+ * Return: 0 on success, -ve on error
+ */
+int ufs_rpmb_read(struct udevice *ufs_dev, u8 region, void *addr, u32 lba,
+		  u32 blkcnt, u8 *key_addr);
+
+/**
+ * ufs_rpmb_write() - Write RPMB Logical Unit (LU) on a UFS device
+ *
+ * @ufs_dev: Pointer to the UFS device
+ * @region:     Logical Unit Number RPMB region (0-3)
+ * @addr:    Address to store write data
+ * @lba:     Logical Block Address to start reading from
+ * @blkcnt:  Number of blocks to write
+ * @key_addr: Pointer to the RPMB authentication key
+ *
+ * This function write RPMB LU on the specified UFS device with the given
+ * region, lba, and block count.
+ *
+ * Return: 0 on success, -ve on error
+ */
+int ufs_rpmb_write(struct udevice *ufs_dev, u8 region, void *addr, u32 lba,
+		   u32 blkcnt, u8 *key_addr);
+
+/**
+ * ufs_write_rpmb_key() - Provision RPMB Logical Unit (LU) region key on a UFS device
+ *
+ * @ufs_dev: Pointer to the UFS device
+ * @region:     Logical Unit Number RPMB region (0-3)
+ * @key_addr: Pointer to the RPMB authentication key
+ *
+ * This function perform RPMB LU key programming on the specified UFS device with the given
+ * key address.
+ *
+ * Return: 0 on success, -EEXIST if the region already has a key, -ve on
+ * other errors
+ */
+int ufs_write_rpmb_key(struct udevice *ufs_dev, u8 region, u8 *key_addr);
+
 #endif
-- 
2.43.0

