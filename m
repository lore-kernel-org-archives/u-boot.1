Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253AD606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 11:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Beduy8iX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E7295410AB;
	Sat, 19 Dec 2026 11:07:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LpZ_LQNh3vFM; Sat, 19 Dec 2026 11:07:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D2C8A4106A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797678421;
	b=lqosPnlFdPBzSgPzWkzRGL9x0MsE1qAPpa2N9AimnWehE3l5mFuojYr38CPxYgYJxjnk
	 7g2Dq5jYWBuqQNVnOEtmm6p5xSoANIfNmystiF7PQ9vZqi2oMsSN8kSiLNU0HLxxlM1k4
	 /Gf2ejb6pPgmkp+Ui5E7En26Tcx1SkUghuCQ59cRmT0e/RZ7TZOPSZeovUG5enNMvuOqa
	 FjXYN/MicMoK0DrP+1TdWKgGl9evZbErIBDME0ruZHAmzRCSV4jxS32dC2+XDRViZdnUa
	 HB2qE2cV4EA9ZZF+rbBnAPqUrpaBD+0pqReq/B2u+bswyeI1wkzDKJTqGiHv7zhJ2sA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678421;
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
	bh=dPxMIPP9iz3X8fxl9RH/kZnHtDz0itzQu6aBLt/SmnU=;
	b=H6VwnPxlg9KSUCoox0vGdxDr0zWP1IWbSe88Y9+Aw9QMROTSKb83nq1NEKwd784bPD7O
	 IMpIVXWyYKsPC9g1QLECrxNjVwkqhJulVgDIA3Dz0UgD+zVk0eqPkvipxU/RKHhrM32ri
	 ajlxj27J6IDhjiP/JUlQ3YHCdkJ7mWQy19TLHHrTLdwyIPU79FnkUlYvaM8TH8P36Fl7L
	 SJyhM5AO568Alf6yaDZgASHyC4y9hMNDMHcbmzxvDCoMEaNxzuNacYtABG6Ld4WKskgBG
	 gGxgdF6seLys6f7qYCpIl2/q092diGsdgxQLgWvvHnO732/oYFe9uk2w04zBnVlrMeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797678421;
	bh=dPxMIPP9iz3X8fxl9RH/kZnHtDz0itzQu6aBLt/SmnU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Beduy8iXXBw0OLtcFWNyQTgs9F+ZGxkJ03JNPkB96quz1EdxA66gYS4rmRmKiZJ+z
	 sI2spgCHpCUhylv9v0R/tTxYp4AiMrR+PrsE1XddKE0a7MSZ3A35Hrb1GO+kZ5Tg6t
	 gq7QPOpxIAmClQrWnUQsoEypEPL2RpxKT4z27Bza+32MlpnQWfKzhz9CKwEs5Wus7W
	 ig4WhEtXrvLKczOfz4QhmPB6FA43tIkh++AK/6h4la1VVZ6qRGQla84rBJ/b6fBKHA
	 8BZXkOOYfEs3sNpOsUPVAbsC/tFkEnMVAf7oNUZEh2DheUjBMyHUywV72hu6lvHCHY
	 AHerCB4rMW6gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D2C8A4106A;
	Sat, 19 Dec 2026 11:07:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CB2311A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:06:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BC8BC40D54
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:06:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4cj50OnkBYB6 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 11:06:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 50E3540D46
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
 by smtp4.osuosl.org (Postfix) with ESMTPS id 50E3540D46
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:06:50 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0549.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Sat, 19 Dec
 2026 11:06:32 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 11:06:32 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 1/3] ufs: Add logical unit listing
Date: Sat, 19 Dec 2026 19:06:09 +0800
Message-ID: <20261219110611.384904-2-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: a02b73ab-816f-45aa-b341-08df5dc0238c
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|52116014|376014|366016|261021123027099003|6133799003|261021121427099003|261009223027099003|3023799007|261022105027099003|18002099003|261028144727099003|22082099003|56012099006|261026121527099003|261102123227099003|261026140227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 4H5f0GNaDQ4Vo4kPrCIP+2MpoPLM3Li0JaZatjAE7VU/zaW6Gyxum9G6CZrUtMQ/jMzxAS/0Iu65OkoKrauyynWx33GODwkCJGok/AtkfCroQW6q6MbAqtO5CkiH70Ryms8xYciqjcdDYM6QGIFinu58IayR0vxdf1SqhXyMIg5R4khodWzMEa+cEDAmoFiee9cx4uBkn6XTFakwmbogisLQ5VkG0wK/KmD2yUEqtXstNH4gCYn49vw+Sd4PKU+AWsHPDmlAXhpQQ7B6Q7h80wcG262tmq0DgZ/aNvxKcUx/6PMP90LPNvS2wGybm3utTwu1GUr2VPoVlMYxX8thdYP4xm8yN0Ktf4SkrLeFu8puLazC2vvg3UurzcSmOjFCuDuexbPgzbPd4aJhTiH5CGTB/UtwaWnvnxjaPS88y+GV3czhoBT7DZFdSrbhBsZQp9I8Hb+UwmMNEcvGabK0fYE+dOxWbuYqpTasT12BTLUuklTu+gd2h9bGh/Q3fBYYsepgEiNKaxyhYSR642oumhJTd1aZYGDRgEFDuqh5t1ZCxyzb9yD4tJMRaaMkSV8O
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(52116014)(376014)(366016)(261021123027099003)(6133799003)(261021121427099003)(261009223027099003)(3023799007)(261022105027099003)(18002099003)(261028144727099003)(22082099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PxAd/20lgNiangBONvb/bddRtFb89jtwRcKmrlidWWNm1pzmSy+Slg4CyJO/?=
 =?us-ascii?Q?5H+C/BlYeS+Miko6sf1D+22zrJB0TjHpZ9K3cSKuG672AvCu6p7LWLHn36vA?=
 =?us-ascii?Q?opcbuIbkD/TufX91AVdXYTajkq6Nui1adFmxh5C0u8ruGtqni736xjp2RBZv?=
 =?us-ascii?Q?e80MStImW4QVytRjgOO8PGyF9hbV5Q2/QpXUEq/dx/nJFJdOGIcq9aGNEhAi?=
 =?us-ascii?Q?lCsEnvhcpRZRKr3FDQJjy6Ggbw8ziz/ECKUkZ9qOxsI1nZt/m6oOKkRPBLWO?=
 =?us-ascii?Q?mHsLCcWl8IzHE0aTQGbj1Nd6bXdIMA/9Fc8NulLXpNJKKgfTtze/p38VbkRk?=
 =?us-ascii?Q?geOilXJTlzvPHF4vTQOjmZ1r0XFpABI4ukFQEc4YJfHK1l3Ade0H4utulr1m?=
 =?us-ascii?Q?8ckwiMGMOeWaieXJ49RA3Ebv9s/kd2A/V0TySZGp4Tq+kKjH0VHpSXdKd994?=
 =?us-ascii?Q?9VL9qxSDhqf+1LyUt8pfP1VQFNcg7Q0H49sM+hBm13XszNRijBmKHAsVX0uf?=
 =?us-ascii?Q?Pr7GQRcAqSZDI709OejTZU/XPboOBgm1egJJedpV7ekL0JOhJnCnkxKkI9Kk?=
 =?us-ascii?Q?R60cCI9baDidbjmy/ydeyP9Bd9Zbk78/v/tqXi2WCGlm6eib9Hu31HM4MkII?=
 =?us-ascii?Q?OqLUh8Mvj7p3qrMN9avgE+Mp4dwjqEW8xzz8TY3BwpdArnFLGR1vWh0FNrzY?=
 =?us-ascii?Q?tZBNcSKLO932MXBXQY3uqCwk4Fodyh4iqUSvokykQQRrN/tvrmO5GXwH/4el?=
 =?us-ascii?Q?vLVjOl6Hc+9J5OlAc2M92z2rU1I59zu7Y0/qJ0MZcg4BUTaWzTgwbrCTfr07?=
 =?us-ascii?Q?pTjux8SFaSd1yI0+fney219Ioj2w2RL5drylC22K9iz3fqesc13SAkY5Yf7e?=
 =?us-ascii?Q?YxkjACLNrvdVOh+OMJ1ZF5fwEDnm8P1nwQDlR4sm1NjueUA1/nLONgC13Bch?=
 =?us-ascii?Q?zuKxXC8tsO04cTVzeBvPlXgsm8gzp3B4PGx8F/gZZDB4c+72v/oiP5pm7S4a?=
 =?us-ascii?Q?tAP1x8Talq1hiAFKC20BwGCVwrhVT9gZ0TKUR8VVFrHQvepBn0Wc8RpSZE0N?=
 =?us-ascii?Q?r74d4wb4DkehnYWSZ+FaBsH1+EzKZ6ICA3FakNX87SsPFCrNgf6XAqidIi8U?=
 =?us-ascii?Q?3Fn92SftQk47fJijOsP8mhjSeA6PPW8Ytd2PX4Fv7yyK69gqw/Y5vcVINBTj?=
 =?us-ascii?Q?so7TxstZXktoAfO/WvoBfh13TtBik2oGIQ7WVAn4m2aS7niEE3uNWf1bYG1V?=
 =?us-ascii?Q?lGNVe3cf/hF91Tb4lRGwjG3rE4m3WNQ4T4z1QboHd5C4dM21+RaqqVwmpH9Q?=
 =?us-ascii?Q?s8viZk5TeT+0TzB659WeH11DSh9Ort+q5dVguHebSJXYEsCSWukitMLSSpZj?=
 =?us-ascii?Q?ALcufwuVvGWlV+dE6DyBooUN/whUomDHeT+UtylHeGntFZMXvNmHEUjoC1/j?=
 =?us-ascii?Q?ziV9EqkeWu3VNQK3BzcHxsR4ruHp0luJkQ0S+JL2o85OexOCxJGz3pnt00Zr?=
 =?us-ascii?Q?lmgSKPe7Z/MSXy8dRlQfLw7YqzvFaw5sy++T5oA1jMm9vQ0SvBYHRx+Iwy4i?=
 =?us-ascii?Q?Wlt2l9fgE88X21Ccce+poso5U+JkUw3KnU874NdozgjAyH9ktj797d7IpDCT?=
 =?us-ascii?Q?2d82ZXvWUhkQmYQUVZ04AqU5SqaKm0Q3zE0ig9Mj0roF9gyx//EB+koxxkrk?=
 =?us-ascii?Q?BXHO2/0TqRX4+cKhd7NUHFzyuKFet7IU67VKg5dC5L7lfGkRsgmSQE/IsKc8?=
 =?us-ascii?Q?CLP8z1UFSeX/Eg4sPxudawgUtr9J4BI=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a02b73ab-816f-45aa-b341-08df5dc0238c
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 11:06:32.4708 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pI8ubM7qNnQmRf6jKWxNI1BIw/5i6RxLnUUa8cjUNhtyw++AVFm6v4lKsssT9791WLsQaLU3BazgFDarjDtYzyVJcA6dnPbVrH5QuJEqXrc=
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A SCSI scan finds the enabled logical units of a UFS device, but not
which of them are boot logical units or how much capacity is unused.

Add ufs_list_lus() and "ufs list", which print each enabled logical
unit with its size and boot LUN ID, then the unused capacity and the
size of an allocation unit.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
Changes in v2:
- Add "ufs list" to this patch (Neil).
- Read the descriptors when the command runs, not at probe.
- Return an error when a unit descriptor cannot be read, instead of
  printing the previous unit again.
- Use the unit descriptor offsets, not the RPMB unit ones, and name
  them as in Linux.
- Print the size of an allocation unit.

 cmd/ufs.c                | 32 ++++++++++++++
 drivers/ufs/ufs-uclass.c | 92 ++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufs.h        | 63 +++++++++++++++++++++++++++
 include/ufs.h            | 13 ++++++
 4 files changed, 200 insertions(+)

diff --git a/cmd/ufs.c b/cmd/ufs.c
index 790dab50f18..3fb9eecb371 100644
--- a/cmd/ufs.c
+++ b/cmd/ufs.c
@@ -6,10 +6,38 @@
  *
  */
 #include <command.h>
+#include <dm.h>
 #include <ufs.h>
 #include <vsprintf.h>
 #include <linux/string.h>
 
+/* The logical unit subcommands act on the first UFS device */
+static int ufs_get_dev(struct udevice **devp)
+{
+	if (uclass_get_device(UCLASS_UFS, 0, devp)) {
+		printf("UFS device 0 not found\n");
+		return CMD_RET_FAILURE;
+	}
+
+	return CMD_RET_SUCCESS;
+}
+
+static int do_ufs_list(int argc)
+{
+	struct udevice *dev;
+
+	if (argc != 2)
+		return CMD_RET_USAGE;
+
+	if (ufs_get_dev(&dev))
+		return CMD_RET_FAILURE;
+
+	if (ufs_list_lus(dev))
+		return CMD_RET_FAILURE;
+
+	return CMD_RET_SUCCESS;
+}
+
 static int do_ufs(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
 	int dev, ret;
@@ -27,6 +55,9 @@ static int do_ufs(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 
 			return CMD_RET_SUCCESS;
 		}
+
+		if (!strcmp(argv[1], "list"))
+			return do_ufs_list(argc);
 	}
 
 	return CMD_RET_USAGE;
@@ -35,4 +66,5 @@ static int do_ufs(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 U_BOOT_CMD(ufs, 3, 1, do_ufs,
 	   "UFS sub-system",
 	   "init [dev] - init UFS subsystem\n"
+	   "ufs list - list the logical units\n"
 );
diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 127be5f0c37..279e808ba05 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -11,6 +11,7 @@
 #include <bouncebuf.h>
 #include <charset.h>
 #include <clk.h>
+#include <display_options.h>
 #include <dm.h>
 #include <log.h>
 #include <dm/device_compat.h>
@@ -24,6 +25,7 @@
 #include <ufs.h>
 #include <asm/io.h>
 #include <asm/dma-mapping.h>
+#include <asm/unaligned.h>
 #include <linux/bitops.h>
 #include <linux/delay.h>
 #include <linux/dma-mapping.h>
@@ -2148,6 +2150,96 @@ static void ufshcd_def_desc_sizes(struct ufs_hba *hba)
 	hba->desc_size.hlth_desc = QUERY_DESC_HEALTH_DEF_SIZE;
 }
 
+/**
+ * struct ufs_geometry - what the logical unit code needs from the geometry
+ * descriptor
+ *
+ * @raw_capacity: capacity that can be given to logical units, in bytes
+ * @alloc_unit: size of an allocation unit, in bytes
+ * @max_luns: number of logical units the device supports
+ */
+struct ufs_geometry {
+	u64 raw_capacity;
+	u64 alloc_unit;
+	unsigned int max_luns;
+};
+
+static int ufs_read_geometry(struct ufs_hba *hba, struct ufs_geometry *geo)
+{
+	u8 desc[QUERY_DESC_GEOMETRY_DEF_SIZE] = { };
+	int ret;
+
+	ret = ufshcd_read_desc(hba, QUERY_DESC_IDN_GEOMETRY, 0, desc,
+			       sizeof(desc));
+	if (ret)
+		return ufs_query_errno(ret);
+
+	/* The capacity and the segment size are in units of 512 bytes */
+	geo->raw_capacity =
+		get_unaligned_be64(&desc[GEOMETRY_DESC_PARAM_DEV_CAP]) << 9;
+	geo->alloc_unit =
+		(u64)get_unaligned_be32(&desc[GEOMETRY_DESC_PARAM_SEG_SIZE]) *
+		desc[GEOMETRY_DESC_PARAM_ALLOC_UNIT_SIZE] << 9;
+	geo->max_luns = desc[GEOMETRY_DESC_PARAM_MAX_NUM_LUN] ? 32 : 8;
+
+	return 0;
+}
+
+int ufs_list_lus(struct udevice *ufs_dev)
+{
+	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+	struct ufs_geometry geo;
+	unsigned int lun;
+	u64 unused;
+	int ret;
+
+	ret = ufs_read_geometry(hba, &geo);
+	if (ret)
+		return ret;
+
+	unused = geo.raw_capacity;
+
+	printf("LUN  | Size (MB) | Attributes\n");
+	printf("-----------------------------\n");
+
+	for (lun = 0; lun < geo.max_luns; lun++) {
+		u8 desc[QUERY_DESC_UNIT_DEF_SIZE] = { };
+		u8 blk_shift;
+		u64 size;
+
+		ret = ufshcd_read_desc(hba, QUERY_DESC_IDN_UNIT, lun, desc,
+				       sizeof(desc));
+		if (ret)
+			return ufs_query_errno(ret);
+
+		if (!desc[UNIT_DESC_PARAM_LU_ENABLE])
+			continue;
+
+		/* bLogicalBlockSize is a log2 that the device supplies */
+		blk_shift = desc[UNIT_DESC_PARAM_LOGICAL_BLK_SIZE];
+		if (blk_shift >= 64)
+			return -EINVAL;
+
+		size = get_unaligned_be64(&desc[UNIT_DESC_PARAM_PHY_MEM_RSRC_CNT])
+		       << blk_shift;
+
+		printf("%02u   | %8llu  |", lun, size >> 20);
+		if (desc[UNIT_DESC_PARAM_BOOT_LUN_ID])
+			printf(" Boot LU %c",
+			       desc[UNIT_DESC_PARAM_BOOT_LUN_ID] == 1 ? 'A' : 'B');
+		printf("\n");
+
+		unused -= min(unused, size);
+	}
+
+	printf("-----------------------------\n");
+	printf("UFS unused size (exclude RPMB): %llu MB\n", unused >> 20);
+	printf("Allocation unit: ");
+	print_size(geo.alloc_unit, "\n");
+
+	return 0;
+}
+
 static int ufs_start(struct ufs_hba *hba)
 {
 	struct ufs_dev_desc card = {0};
diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
index 9f55735602b..ad93e92b5c1 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -399,6 +399,63 @@ enum device_desc_param {
 	DEVICE_DESC_PARAM_PRDCT_REV		= 0x2A,
 };
 
+/* Unit descriptor parameters offsets in bytes */
+enum unit_desc_param {
+	UNIT_DESC_PARAM_LEN			= 0x0,
+	UNIT_DESC_PARAM_TYPE			= 0x1,
+	UNIT_DESC_PARAM_UNIT_INDEX		= 0x2,
+	UNIT_DESC_PARAM_LU_ENABLE		= 0x3,
+	UNIT_DESC_PARAM_BOOT_LUN_ID		= 0x4,
+	UNIT_DESC_PARAM_LU_WR_PROTECT		= 0x5,
+	UNIT_DESC_PARAM_LU_Q_DEPTH		= 0x6,
+	UNIT_DESC_PARAM_PSA_SENSITIVE		= 0x7,
+	UNIT_DESC_PARAM_MEM_TYPE		= 0x8,
+	UNIT_DESC_PARAM_DATA_RELIABILITY	= 0x9,
+	UNIT_DESC_PARAM_LOGICAL_BLK_SIZE	= 0xA,
+	UNIT_DESC_PARAM_LOGICAL_BLK_COUNT	= 0xB,
+	UNIT_DESC_PARAM_ERASE_BLK_SIZE		= 0x13,
+	UNIT_DESC_PARAM_PROVISIONING_TYPE	= 0x17,
+	UNIT_DESC_PARAM_PHY_MEM_RSRC_CNT	= 0x18,
+	UNIT_DESC_PARAM_CTX_CAPABILITIES	= 0x20,
+	UNIT_DESC_PARAM_LARGE_UNIT_SIZE_M1	= 0x22,
+};
+
+/* Geometry descriptor parameters offsets in bytes */
+enum geometry_desc_param {
+	GEOMETRY_DESC_PARAM_LEN			= 0x0,
+	GEOMETRY_DESC_PARAM_TYPE		= 0x1,
+	GEOMETRY_DESC_PARAM_DEV_CAP		= 0x4,
+	GEOMETRY_DESC_PARAM_MAX_NUM_LUN		= 0xC,
+	GEOMETRY_DESC_PARAM_SEG_SIZE		= 0xD,
+	GEOMETRY_DESC_PARAM_ALLOC_UNIT_SIZE	= 0x11,
+	GEOMETRY_DESC_PARAM_MIN_BLK_SIZE	= 0x12,
+	GEOMETRY_DESC_PARAM_OPT_RD_BLK_SIZE	= 0x13,
+	GEOMETRY_DESC_PARAM_OPT_WR_BLK_SIZE	= 0x14,
+	GEOMETRY_DESC_PARAM_MAX_IN_BUF_SIZE	= 0x15,
+	GEOMETRY_DESC_PARAM_MAX_OUT_BUF_SIZE	= 0x16,
+	GEOMETRY_DESC_PARAM_RPMB_RW_SIZE	= 0x17,
+	GEOMETRY_DESC_PARAM_DYN_CAP_RSRC_PLC	= 0x18,
+	GEOMETRY_DESC_PARAM_DATA_ORDER		= 0x19,
+	GEOMETRY_DESC_PARAM_MAX_NUM_CTX		= 0x1A,
+	GEOMETRY_DESC_PARAM_TAG_UNIT_SIZE	= 0x1B,
+	GEOMETRY_DESC_PARAM_TAG_RSRC_SIZE	= 0x1C,
+	GEOMETRY_DESC_PARAM_SEC_RM_TYPES	= 0x1D,
+	GEOMETRY_DESC_PARAM_MEM_TYPES		= 0x1E,
+	GEOMETRY_DESC_PARAM_SCM_MAX_NUM_UNITS	= 0x20,
+	GEOMETRY_DESC_PARAM_SCM_CAP_ADJ_FCTR	= 0x24,
+	GEOMETRY_DESC_PARAM_NPM_MAX_NUM_UNITS	= 0x26,
+	GEOMETRY_DESC_PARAM_NPM_CAP_ADJ_FCTR	= 0x2A,
+	GEOMETRY_DESC_PARAM_ENM1_MAX_NUM_UNITS	= 0x2C,
+	GEOMETRY_DESC_PARAM_ENM1_CAP_ADJ_FCTR	= 0x30,
+	GEOMETRY_DESC_PARAM_ENM2_MAX_NUM_UNITS	= 0x32,
+	GEOMETRY_DESC_PARAM_ENM2_CAP_ADJ_FCTR	= 0x36,
+	GEOMETRY_DESC_PARAM_ENM3_MAX_NUM_UNITS	= 0x38,
+	GEOMETRY_DESC_PARAM_ENM3_CAP_ADJ_FCTR	= 0x3C,
+	GEOMETRY_DESC_PARAM_ENM4_MAX_NUM_UNITS	= 0x3E,
+	GEOMETRY_DESC_PARAM_ENM4_CAP_ADJ_FCTR	= 0x42,
+	GEOMETRY_DESC_PARAM_OPT_LOG_BLK_SIZE	= 0x44,
+};
+
 struct ufs_hba;
 
 enum {
@@ -816,4 +873,10 @@ int ufshcd_read_desc_param(struct ufs_hba *hba, enum desc_idn desc_id,
 			   int desc_index, u8 param_offset, u8 *param_read_buf,
 			   u8 param_size);
 
+/* The query functions return an errno or the response code of the device */
+static inline int ufs_query_errno(int ret)
+{
+	return ret > 0 ? -EIO : ret;
+}
+
 #endif
diff --git a/include/ufs.h b/include/ufs.h
index a8b7d370f78..164a899ee4e 100644
--- a/include/ufs.h
+++ b/include/ufs.h
@@ -20,6 +20,19 @@ int ufs_probe(void);
  */
 int ufs_probe_dev(int index);
 
+/**
+ * ufs_list_lus() - print the logical units of a UFS device
+ *
+ * @ufs_dev: UFS device, probed
+ *
+ * Prints each enabled logical unit with its size and whether it is boot
+ * logical unit A or B, then the capacity that no logical unit uses and the
+ * size of an allocation unit.
+ *
+ * Return: 0 if OK, -ve on error
+ */
+int ufs_list_lus(struct udevice *ufs_dev);
+
 #define UFS_RPMB_CID_SIZE	16
 #define UFS_RPMB_NUM_REGIONS	4
 
-- 
2.43.0

