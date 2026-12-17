Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C97606A33F
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PD7tZXtM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A13D660FA6;
	Thu, 17 Dec 2026 18:55:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d7L7gPCtZs5c; Thu, 17 Dec 2026 18:55:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3D42D60FCC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533746;
	b=ZfOM+5AYzi0DiZmcoGv8jNZSA7rIf/ByKKhH3bEG8ReystpJv1nqcefhPKbXfvpMjy6A
	 hKdwxJ/5KEzonrshrp1GpNrDOJ/Uy7TPWIAaFbkSnPIaCJIY1IXWG5iU+6aKPlJTDhhFm
	 hXy4G7V1xtwCuOuzXmYNSCNokrNwWms/XGkicL9sDH5BpFbd1f9g9gXvWDYFVpfXyX/hT
	 Tl6CxEiYwR5msuEF6sI0wLSH4BRWaMzUguadxwdPPYLr/wgF1lRoL44t6vWlQAIWpfY/A
	 FnIaEuWexQAQ4FuMDz0D3WhbKjvhGwieyA+OkFctF4zQes5usfC0+yyWjtq7NXJrDaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533746;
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
	bh=9mA5AMLM19STekcZdA/Sec4lFevuh/B7k2ZSqtHRl6s=;
	b=XVNTBbWyf0BdaLQEBP6ylQOiKP3QxjCkPhnuEmDanuH5oK8INSce8f4xaAWeu6Kw87Vc
	 IJT9vRbl+HYuAi53WFnjuAuUtyImCv9UWU0wqshWMQC17VLIFFKGeoINfHTQoO8Yikp/h
	 LusnTTmWbpyaTGdt0oN2f7qkmC6d7FnslRbZwcMNE1NPYegntt7YJTCRYFNvEIs4r6Nr9
	 1kLM/pCVsC8FBmZctU311obpSAUj6Uzizz7d9jTSGeQFWmEM+UQNGgUMt8CD7k6RmPV80
	 RRiMcCP1QvhJhZpEc42sgPQBfRtjn5YKgoI//JJM1XZJ1AwYcNfBPHwsaae6S/veJ+w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533746;
	bh=9mA5AMLM19STekcZdA/Sec4lFevuh/B7k2ZSqtHRl6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PD7tZXtMv1gYH+7Zu9DR9AgtKzQmxXJek0am0mvsKVmdJSUzY2ChmuHMm8jghvRav
	 /zFEzu5B2CPEJ79a0NSjIHdF05DpZn+FDDyOAaqnSxgQBbkSzXuivLwAK/FEj1P1Yv
	 vdOs2GCehBBR1XgH3lQ/fu0upMqUkj8Z6i9mHliQv3EM48Mw/QzXqdsLpfCiOz/uba
	 JWZmfxHfbDczCp34N+Y2MUupPFk/1LSc06Sy/3421v27d6D0udhxWIEJ9Hc1BthQOs
	 3Dj+U6UoVmHFImW4IT2xKsZ6fjpDZ0bYq2yWt10YwphApjpMUXcieUMQ5QeAob7XZ9
	 B8qDOx/uHTFZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D42D60FCC;
	Thu, 17 Dec 2026 18:55:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B0C01C6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A313F82231
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cjn5ZERp1XhJ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:55:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 905B782237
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
 by smtp1.osuosl.org (Postfix) with ESMTPS id 905B782237
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:39 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0485.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 18:55:31 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 18:55:31 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 3/3] cmd: ufs: Add the logical unit,
 RPMB and write protect subcommands
Date: Fri, 18 Dec 2026 02:55:13 +0800
Message-ID: <20261217185513.974253-4-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 7fe31d56-3afc-4772-1f39-08df5c6f5313
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|22082099003|18002099003|38350700014|10067099003|261026140227099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261022105027099003|261021121427099003|6133799003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 5hdtiItPXL7D1BCaed/RskeK8mhbdEk+0f7dh6Ikmj1RJY9n0K7VQ5IGpnFM/TqqjLLViixRl/QI88zSz6KRQVFXoHB02daukHrvvt8rtn8hJwHYiznGGSt1b8ayGRuiKNt0R5yEF7sGddQgvCw2xXW+AEkzwLLP6F35sP6RX04Su0d/egixgRfJemvwzYTsSWeZIli9V9LYOTDL55FlkQRa4HtYvbY+KM3Ufj0x91t7cZ6szidOsEe5vnBe4AVvWZjzf4hpRLdK/qzHgvanIzh5DTAufPDJTCk9t25Md04Ng+duEMKi4kAmBXZQKbJOaU18r5WGDbK/IB/71D4BRLbeTRALShI7DysveTeslDuSPlrf9x2QuzHRT2y8AWfLJe5zrRjaRQV69nCZV3mm+4iLYtx50NjI+8AXosP3THJcqe7NEToyLsZbkGDSHMXgWoIbFg94dEfH3ylOcafRVlTu6uFIkFDeBrWBhD2CTDgfikrwJ2b7R4RIk+NtetaMpkhNMr/4Xrgw7x8Gxqn5lzKqxWdugf2IS4CVmpUC66I5rhDIlsaMLw++1CeGTkF+
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(261026140227099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021121427099003)(6133799003)(261009223027099003)(261021123027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?o9NScn5/lRdHc9O4JRSRlziNCFFVsznybbhEjk0PvsKGUO1Nq578IhhT2Kzw?=
 =?us-ascii?Q?h+2X1Yf2o4BsFZEvQP6dgRFX+fAIKrohpgf9NnvoKgqLRil72UlA7Mn+Vi6d?=
 =?us-ascii?Q?BvFvk6Ai6hK4aamcsY0btGocuN+Bo7FBdEofLFnw1qyp6wcjRn7h6oUPBTU9?=
 =?us-ascii?Q?EwG0JKD+7MiCAoB7c+bLO9N0VvH6D3juelTCwVcbuTU/YsiqU2L1OMDBJlOp?=
 =?us-ascii?Q?C3F6Dh23bLo2K4PJyfZFAc2ZoJpjorn9VqrggWM7eKU6IqW88hpZ/FTzrJPu?=
 =?us-ascii?Q?unM5tG+uAd99NyAd082waSMp8qGoLKNXT2VLNxJMmjQZ8t74lUlqWDghvFYi?=
 =?us-ascii?Q?ustLSXnGWDC152W1zFQx98SYHnQsMb2ExrbAcDIIJF588nt0SaH+HrM6qcS1?=
 =?us-ascii?Q?fYT2Z4OaSi1haWMBhvQCji9QOjqwmE8o5U78cqUGNWxFOFs7VGzXRaH4Mb7v?=
 =?us-ascii?Q?N3fERZrfNHe70HLezmztvjdLWGGL4K2v7zqx/KWn+SzOZtnax3/xXyGs99Sz?=
 =?us-ascii?Q?1R/u1Nwlib/xhRoBcXBwkqVCe2fqxc2iEwEzu7pNkP+pKFKdtme4QDKP+sS/?=
 =?us-ascii?Q?2VA6mjwJ5JqKXS7/9Y6C77Iunq8Sc3evYmNZ2BNsdgyooM+yP2YGYQeQ96vB?=
 =?us-ascii?Q?9dxERoQd6LT5M7jh9+bjIqxgWqZFxgYt5yKGDUvOs5Lh9eoFXM/EdxZ6uUPJ?=
 =?us-ascii?Q?Cuxcbj9NGks8wh1LKVc4zS6mmVOYgbq9l43z9C0L1Sh0iHrqIBNYmdNy8vrx?=
 =?us-ascii?Q?rP7WS3lrXQVoR+Y8erHWWfjxWhYRBzw2yU1M2sV9h8qAqhodlZntYsojtAxW?=
 =?us-ascii?Q?d6ZdOolwYUlSiCqM4GVQLPt2j0UX0cucg8qhIKZ3ANsMxRHGmrgw3StDlvpP?=
 =?us-ascii?Q?XscshBPy/9Y4PqB1M6YqwCKacTTMLc/7e77WP3BpMPSQJuawbzP8xsT7MRLf?=
 =?us-ascii?Q?y7fZDvgqHy9Ln0+/absivUDgy/ltK45qAKYYZh6QHX3MgAKMGEfxECPaPTgC?=
 =?us-ascii?Q?PyzvLpM+YM4gIVvJHBVIHcM31bUaryk7gJo4weaTLWR77uW3EwPgpoMGdzXR?=
 =?us-ascii?Q?iJaov+biItBOcX53sm2S3C/CgGv0pySMnneMfWZkVha3/kyWZLo54nxAfQ/p?=
 =?us-ascii?Q?/sjEGe+jdSHAmr+6R/TKLtWgLosytk7MlqE+EA3PbWM0k3KQXONzC2xBRiws?=
 =?us-ascii?Q?1XcPmXIdWClsWNlIhQfnXtOEyLIQpklE6Cyu3YRStJIUOUBYSBNi9NxcqxP2?=
 =?us-ascii?Q?ZTue+dTAaf9NE/viKengJJyb5WtUnV2HyO3CMRlALr15WdqqTsnrT/069cMy?=
 =?us-ascii?Q?LXa6t854N6uDjvlfZxhxOrdJxQkJFhu159cf4BXlUqFHC6AMF9cJ6CK8+is4?=
 =?us-ascii?Q?hIO7CzUfF5Z4hCjTrqVt3LAbKLZ1TbiH7yRSP/cPXBp5NZ+Uev4ArcdcRLsO?=
 =?us-ascii?Q?Qf1YZOsaxDhDY9EHjDQwMWHreCdkj0nhIa+DI5TRnpXAttVL9IEygzvLHb4n?=
 =?us-ascii?Q?4H0UIeHkfHijRmNJ1PwXb5H26h8o/C95w4sd0uNIzDMXL0YYiz6DH5DG/B0a?=
 =?us-ascii?Q?3FFd18R9WYJ8AkiB2MKJf2/cXsmB5pGaVZ62VohdyHzAcGxLS0445swJbQPw?=
 =?us-ascii?Q?cQcAojj8qW2maHALMJU7RZfAwBPGaH4HQ7X/VkVMPzpAXpj4QzgqgmG6c2pW?=
 =?us-ascii?Q?quESiKc7Z5BgwiqfZDC5ET5NiVjkxk67jgAljOSKxSFfJYcTwU/5+s2Rg5VM?=
 =?us-ascii?Q?CXGzrAyFdIv5XuR/5OqEwhRwp+ypcG8=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fe31d56-3afc-4772-1f39-08df5c6f5313
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:55:31.6541 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +qjbU9PXMrw8TD/h+ohkVtoCPuwEaFIH11nLLZT503iHVx/N5FYN6JGIoZhMkJf7Kp2SIuIcz0M9fpNLtBHhFyb4713/2n34I/EZa8AQ4sE=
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose the UFS logical unit, RPMB and write protection support from the
command line:

  ufs list                   show the logical units and RPMB regions
  ufs create / remove        configure a logical unit
  ufs rpmb create / remove   configure RPMB region 1-3
  ufs rpmb read / write      authenticated RPMB access
  ufs rpmb key               program a region's authentication key
  ufs wp                     set or clear a unit's write protection

They let a board provision its UFS layout from U-Boot, and check it
afterwards, without a host-side tool. The help text gives the
arguments, and warns that create and remove reset the data in every
logical unit.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 cmd/ufs.c | 292 +++++++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 279 insertions(+), 13 deletions(-)

diff --git a/cmd/ufs.c b/cmd/ufs.c
index 790dab50f18..6cc66e48904 100644
--- a/cmd/ufs.c
+++ b/cmd/ufs.c
@@ -9,30 +9,296 @@
 #include <ufs.h>
 #include <vsprintf.h>
 #include <linux/string.h>
+#include <dm.h>
+#include <console.h>
+
+#include <ufs.h>
+
+static int confirm_key_prog(void)
+{
+	puts("Warning: Programming authentication key can be done only once !\n"
+	     "         Use this command only if you are sure of what you are doing,\n"
+	     "Really perform the key programming? <y/N> ");
+	if (confirm_yesno())
+		return 1;
+
+	puts("Authentication key programming aborted\n");
+	return 0;
+}
+
+static int do_ufs_get_device(struct udevice **dev, u8 index)
+{
+	if (uclass_get_device(UCLASS_UFS, index, dev)) {
+		printf("UFS device %d not found\n", index);
+		return CMD_RET_FAILURE;
+	}
+
+	return CMD_RET_SUCCESS;
+}
+
+static int do_ufs_rpmb(int argc, char *const argv[])
+{
+	struct udevice *ufs_dev;
+	void *key_addr = NULL;
+	u32 blk, cnt, region;
+	void *addr;
+	int ret;
+
+	if (argc < 3)
+		return CMD_RET_USAGE;
+
+	if (!strcmp(argv[2], "create")) {
+		if (argc != 5)
+			return CMD_RET_USAGE;
+
+		region = dectoul(argv[3], NULL);
+		u32 size = dectoul(argv[4], NULL);
+
+		if (region < 1 || region > 3) {
+			printf("Region should be between 1 and 3\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (!size) {
+			printf("Size cannot be 0!\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (do_ufs_get_device(&ufs_dev, 0))
+			return CMD_RET_FAILURE;
+
+		if (ufs_create_rpmb_lu(ufs_dev, region, size)) {
+			printf("RPMB LUN create failure\n");
+			return CMD_RET_FAILURE;
+		}
+
+		return CMD_RET_SUCCESS;
+	}
+
+	if (!strcmp(argv[2], "remove")) {
+		if (argc != 4)
+			return CMD_RET_USAGE;
+
+		region = dectoul(argv[3], NULL);
+		if (region < 1 || region > 3) {
+			printf("Region should be between 1 and 3\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (do_ufs_get_device(&ufs_dev, 0))
+			return CMD_RET_FAILURE;
+
+		if (ufs_remove_rpmb_lu(ufs_dev, region)) {
+			printf("RPMB LUN remove failure\n");
+			return CMD_RET_FAILURE;
+		}
+
+		return CMD_RET_SUCCESS;
+	}
+
+	if (!strcmp(argv[2], "read") || !strcmp(argv[2], "write")) {
+		bool write = !strcmp(argv[2], "write");
+
+		/* the key is optional for a read, required for a write */
+		if (argc != 8 && (write || argc != 7))
+			return CMD_RET_USAGE;
+
+		region = dectoul(argv[3], NULL);
+		addr = (void *)hextoul(argv[4], NULL);
+		blk = dectoul(argv[5], NULL);
+		cnt = dectoul(argv[6], NULL);
+		if (argc == 8)
+			key_addr = (void *)hextoul(argv[7], NULL);
+
+		if (region > 3) {
+			printf("Region should be between 0 and 3\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (!cnt) {
+			printf("Count cannot be 0!\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (do_ufs_get_device(&ufs_dev, 0))
+			return CMD_RET_FAILURE;
+
+		if (write) {
+			if (ufs_rpmb_write(ufs_dev, region, addr, blk, cnt,
+					   key_addr))
+				return CMD_RET_FAILURE;
+		} else {
+			if (ufs_rpmb_read(ufs_dev, region, addr, blk, cnt,
+					  key_addr))
+				return CMD_RET_FAILURE;
+		}
+
+		return CMD_RET_SUCCESS;
+	}
+
+	if (!strcmp(argv[2], "key")) {
+		if (argc != 5)
+			return CMD_RET_USAGE;
+
+		region = dectoul(argv[3], NULL);
+		key_addr = (void *)hextoul(argv[4], NULL);
+
+		if (region > 3) {
+			printf("Region should be between 0 and 3\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (do_ufs_get_device(&ufs_dev, 0))
+			return CMD_RET_FAILURE;
+
+		if (!confirm_key_prog())
+			return CMD_RET_FAILURE;
+		ret = ufs_write_rpmb_key(ufs_dev, region, key_addr);
+		if (ret == -EEXIST) {
+			printf("RPMB region %u already has a key\n", region);
+			return CMD_RET_FAILURE;
+		}
+		if (ret) {
+			printf("RPMB region %u key programming failed\n", region);
+			return CMD_RET_FAILURE;
+		}
+
+		printf("RPMB Region %u key programmed successfully!\n", region);
+		return CMD_RET_SUCCESS;
+	}
+
+	return CMD_RET_USAGE;
+}
 
 static int do_ufs(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
 	int dev, ret;
+	struct udevice *ufs_dev;
+
+	if (argc < 2)
+		return CMD_RET_USAGE;
+
+	if (!strcmp(argv[1], "init")) {
+		if (argc == 3) {
+			dev = dectoul(argv[2], NULL);
+			ret = ufs_probe_dev(dev);
+			if (ret)
+				return CMD_RET_FAILURE;
+		} else {
+			ufs_probe();
+		}
+
+		return CMD_RET_SUCCESS;
+	}
+
+	if (!strcmp(argv[1], "list")) {
+		if (do_ufs_get_device(&ufs_dev, 0))
+			return CMD_RET_FAILURE;
+
+		ufs_list_lus(ufs_dev);
+
+		return CMD_RET_SUCCESS;
+	}
+
+	if (!strcmp(argv[1], "create")) {
+		if (argc != 5)
+			return CMD_RET_USAGE;
+
+		u32 lun = dectoul(argv[2], NULL);
+		u32 size = dectoul(argv[3], NULL);
+		u32 attr = dectoul(argv[4], NULL);
 
-	if (argc >= 2) {
-		if (!strcmp(argv[1], "init")) {
-			if (argc == 3) {
-				dev = dectoul(argv[2], NULL);
-				ret = ufs_probe_dev(dev);
-				if (ret)
-					return CMD_RET_FAILURE;
-			} else {
-				ufs_probe();
-			}
+		if (lun > 0xff) {
+			printf("LUN %u out of range\n", lun);
+			return CMD_RET_FAILURE;
+		}
+
+		if (!size) {
+			printf("Size cannot be 0!\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (do_ufs_get_device(&ufs_dev, 0))
+			return CMD_RET_FAILURE;
+
+		if (ufs_create_lu(ufs_dev, lun, size, attr)) {
+			printf("LUN create failure\n");
+			return CMD_RET_FAILURE;
+		}
 
-			return CMD_RET_SUCCESS;
+		return CMD_RET_SUCCESS;
+	}
+
+	if (!strcmp(argv[1], "remove")) {
+		if (argc != 3)
+			return CMD_RET_USAGE;
+
+		if (do_ufs_get_device(&ufs_dev, 0))
+			return CMD_RET_FAILURE;
+
+		dev = dectoul(argv[2], NULL);
+		if (ufs_remove_lu(ufs_dev, dev)) {
+			printf("LUN remove failure\n");
+			return CMD_RET_FAILURE;
 		}
+
+		return CMD_RET_SUCCESS;
+	}
+
+	if (!strcmp(argv[1], "rpmb"))
+		return do_ufs_rpmb(argc, argv);
+
+	if (!strcmp(argv[1], "wp")) {
+		/*
+		 * No default type: type 0 is the persistent NV-Type, which a
+		 * missing argument must not select
+		 */
+		if (argc != 6)
+			return CMD_RET_USAGE;
+
+		u32 lun = dectoul(argv[2], NULL);
+		u32 en = dectoul(argv[3], NULL);
+		void *key_addr = (void *)hextoul(argv[4], NULL);
+		u32 type = dectoul(argv[5], NULL);
+
+		if (type > 2) {
+			printf("Type should be 0, 1 or 2\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (do_ufs_get_device(&ufs_dev, 0))
+			return CMD_RET_FAILURE;
+
+		if (ufs_write_protect(ufs_dev, lun, !!en, type, key_addr))
+			return CMD_RET_FAILURE;
+
+		return CMD_RET_SUCCESS;
 	}
 
 	return CMD_RET_USAGE;
 }
 
-U_BOOT_CMD(ufs, 3, 1, do_ufs,
+U_BOOT_CMD(ufs, 8, 1, do_ufs,
 	   "UFS sub-system",
-	   "init [dev] - init UFS subsystem\n"
+	   "init [dev]  - init UFS subsystem\n"
+	   "ufs list  - list existing Logical Units\n"
+	   "ufs create <lun> <blksize> <attr>  - create a logical unit\n"
+	   "   1 blksize equal 4MB\n"
+	   "   Attribute[0:1] - 0: Not bootable, 1:Boot LU A, 2: Boot LU B\n"
+	   "ufs remove <lun>  - remove a logical unit\n\n"
+
+	   "ufs rpmb key <region> <address of auth-key> - program the RPMB authentication key\n"
+	   "ufs rpmb create <region> <blksize>  - create a RPMB region [1-3]\n"
+	   "   1 blksize equal 128KB\n"
+	   "ufs rpmb remove <region>  - remove a RPMB region [1-3]\n"
+	   "ufs rpmb read <region> <addr> <blk#> <cnt> [address of auth-key] - read from UFS RPMB to memory\n"
+	   "ufs rpmb write <region> <addr> <blk#> <cnt> <address of auth-key>  - write memory to UFS RPMB\n"
+	   "   addresses are hex, <blk#> and <cnt> decimal 256-byte blocks\n\n"
+
+	   "ufs wp <lun> <en> <address of auth-key> <type> - enable or disable write protect\n"
+	   " Type: 0: NV-Type - Write Protect persist through power cycle and hardware reset\n"
+	   "       1: P-Type - Write Protect clear to 0 after power cycle and hardware reset\n"
+	   "       2: NV-AWP-Type - Write Protect set to 1 after power cycle and hardware reset\n\n"
+
+	   "ATTENTION: create and remove will reset data in all LUNs\n"
 );
-- 
2.43.0

