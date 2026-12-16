Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C221B606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VaEe39Ju
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 962B782087;
	Wed, 16 Dec 2026 08:55:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vl0IKlNqLmNT; Wed, 16 Dec 2026 08:55:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E64E08201E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797411355;
	b=EXm/7E8y2JNcZ0s8oFea3ewyZ26nWgbwyL+Ob5KlRjJ/PVs+WxcZx55xYyMdV6d6Ja8W
	 vXczUIMo8NxxNgh3drpp4WO2V1I4AUcLbBL9K0rW6bkgXPmELvSoQZXK5jXHWYuYRtWNY
	 EKBBo3cOA3foTnUoVRZSM9zwFdxaKA1XWPyJlqaIZAqLFzsVLj8GkgcXAAv9yo6MuOT8J
	 qhSnEJXOkfmib7pt1ZgGCSjHA/NFqM35GIOI4Wz66vx7xm0BfRWBNoejjVF0r5lz9MGD7
	 McygO/Av/uScog9p3J70KEI26AjtLua/l+GkTBRWDAmJ3WvCnSJppPUdVhEW2hmGQbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797411355;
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
	bh=k/ghA3LpfxfyjhKwtzBGrQ0m32BEcCFohKadkMCNWRM=;
	b=OSV71Ibgtt2UKV1rZjW3O+C+GdzeY17gmY4U5z+JpKG+tTooaerbJAkhipYdMfzgqf4p
	 1uTe4NkpuOIPD2LJ+N6bpd5gS2L2Ca0yf2tRXj2H6gwrRJMDsnAsN+wN9lGas46eOIcAw
	 7jj4qRTSRIt0ii9bAeOTpDKel/WSfp/Y/tOWiRZthmL7YkL+QGLqG0MCSPzlJN7tuBH5c
	 xBdw1/fNjgzWohI6P5ShvuRGorI/fLSdDqZSkkdKvNXBeyzNkSAtiEVoOYcemIvOXCKXj
	 TeXoF6frH3FVku1qRefN9zsw4CvawS3g/DnQ4dVv8oycSMAqumzeYjVhxj5rpEJOc8Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797411355;
	bh=k/ghA3LpfxfyjhKwtzBGrQ0m32BEcCFohKadkMCNWRM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VaEe39JucDU2JpaOHyQr0h5E/+eekGupWXv1ppqBab7pxr0R+4GbvxkP06J9d18h4
	 poxYadop5EQKIVGuhiEiiBNM3BuWl13EV6BcaSXTwlEe6sdBYkTx9tCf4T8Oh8DUQ5
	 pow5s3koj0BScD/sCMi73wZoRToZeEmzuxCMTQ8u0oJcgv0CQEY7eUASH0Xeds3Mnz
	 atwLFzPrgcZW7TG2A8a6js1P7rcDLVAU5+rZVOGXcN546bGlmHSrXm+jA+6NccMP9y
	 PPevoGz8jB8wjYI2aSHbjSqZJLJgm2Z906Rgm0CJ9rF9KzRHappqEKgmdFV7wdr5p9
	 CYJ9HqipeHjgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E64E08201E;
	Wed, 16 Dec 2026 08:55:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1CA61364
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:55:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0D2044069F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:55:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 97e88CWABKGi for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:55:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8523840689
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
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8523840689
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:55:52 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0886.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:13::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 08:55:38 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Wed, 16 Dec 2026 08:55:38 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 2/2] cmd: mmc: Add wp-gp-type and wp-tmp
Date: Wed, 16 Dec 2026 16:55:19 +0800
Message-ID: <20261216085519.3740794-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216085519.3740794-1-joshua.yeong@starfivetech.com>
References: <20261216085519.3740794-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJXPR01CA0069.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:12::36) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0886:EE_
X-MS-Office365-Filtering-Correlation-Id: 30d6ebd8-36ef-4233-3f1e-08df5b525b1a
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|23010399003|376014|1800799024|366016|56012099006|3023799007|18002099003|22082099003|20052099010|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: s540FQNsHKe+/qfv2MjN+8upN79GwjNH3iAUGnDe3Zrod3bRqNrAhhskZoFee2+GVSWb0EeEINjuFrDNYeQ1o6401/4EOdyt+SgbIEJX6V+8RrS2LJcR3bCMdXR5iOicfiB+IQfVqoaPV9G7WuQYZ28gdZ92O9wKp2D39NQNizg6ntkNzoexzdspXI8TdA/lrBP3BF8m9dOBbIaM0p3FlkOy88bMBjMl8jiAtN16JgKLiVQwA1kpvFH6LwYKiVUsJSeS++o5RZ7BbClp1ZiDilQFg7upmoEvBeMgBPnloAD2z/eNxW5+WFhsWLNuoYYuoIC0dt40owAi3ZWOpFUaDKYb1QwBJbJNxUNaRN4k4ilSQznalOivo1C+hbHaxcD3SrOLORwvQ4bUmEWl2SYmle1n5jnS91RtkYy/1PJ+6FXwh0fYO1pClkMeENJ0sTQs9b9l/thCth2pPIz9fXV7jC6QOsrHwJvDhZLbAGJL+S1hLyz6kkvXQWvdWNHVLBUjbdBscJ8Sqmrtvlz1RP3wBDXpCSdD088sPCQb4zgBqYrPGNp05peQXlmnr1yQoe+E
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(52116014)(23010399003)(376014)(1800799024)(366016)(56012099006)(3023799007)(18002099003)(22082099003)(20052099010)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fgOjFBTiMCNVjZU9D6O1b/XHPl+2Rsm9Jd48XnpwBN1naj48dkvqqpjIvXiP?=
 =?us-ascii?Q?sv7V2o8r/0fiG/Wm9wN1sz3QCHyH69+REkUxZdjBTvbnJb19OADrEcf7qL/v?=
 =?us-ascii?Q?5kTOEX7ZZOVT1uxT/j2rYD5JZBtMolHbhdmkItlhUUOJn1dUXRDxz3f3daJ7?=
 =?us-ascii?Q?iIPjH21i91457qGTVKBw/HYnD8dQF4FXGM7Cr0GXsEkFpx/o74FGVsI6pngl?=
 =?us-ascii?Q?Wjlw5JZ4h9bMmM95zdTO/cj9aFESEIvmMfSpyLNa9JfMWuifqQvIeZQDbqSM?=
 =?us-ascii?Q?n6kBscWIDd+JWl/81tNscszyLJzJXgSYLSOEo/tn9R+hFbY2siCSAZuu7s37?=
 =?us-ascii?Q?h65hKWdb1jhA2Ka/DI3t4cueVdfTiao/ZDbZDdWihLIIWrmdF69XiJHMOmF4?=
 =?us-ascii?Q?Xd2k5UySftI75eWc/PCSo8AZwi5kp3AQ8xFeMFUjU+7Wu5Ib0uUJnFyv2S8T?=
 =?us-ascii?Q?4nREd6wc9gUPF+xHXZHUsnKsJkIdUHlOorHjOH3tyYPiK76o7H1HFzorqqQT?=
 =?us-ascii?Q?+JxO0FiwtR4EMW6IlSPej55G+7v5tWagbzYEYaJ+zaKidzZl+oJR2yAlqB8W?=
 =?us-ascii?Q?i3be1bgeI3UbzwZJ1v84CNEiYxxcrWmiST+ueBLkV7uuscPOPikAemnc0ZVl?=
 =?us-ascii?Q?tdRhIA9hsWPz2kBgUKOs/P9y2KHiYawhvN7mHnjOr1f9qubJtx9Cbr16AgCU?=
 =?us-ascii?Q?9NfEXHxjhy7RmKBkzSpuQ15JYeojL6LjZCm8YKiSiG8rh6f00lswOiBNUUNE?=
 =?us-ascii?Q?pBhFjTtxYGPL4zKXfUFzcvmRTsHBoYRxTx9tbuFD43vD34Kl5UZyiqRbHpZx?=
 =?us-ascii?Q?nU23q9X41OjEjkpY1R73Y1nToQl4CFF7+nut5yIPG3sKV2xTtUeZiFesZCAa?=
 =?us-ascii?Q?iSRiCac6OuIvmq/GQ2gbzmcrBdIzKIhXut+1tvT+UYX59Mg1H4rluD5Mga/U?=
 =?us-ascii?Q?Sww7Lm6NV26BjAHsE4cvGxmizdsYiD+MxkAzr4QCvvBn5UWJvm3fWG71PejA?=
 =?us-ascii?Q?4uvG4gP2rFHxjWhjwPpJUWMtcek3dOfa191gRhxSiaf6tzVO2EYe8GXYlway?=
 =?us-ascii?Q?yGzNI2Le4Pd1ZLA5oLfq7++ZnHxAPzIhM6Wo50CSBbslore/4Q8TBaqDOp9Y?=
 =?us-ascii?Q?C9Yav0tmhUM6PvqPYLBges5Kn6cAiNW2Z9Ve4r3U1AladbFGRbhfyHSXqGyN?=
 =?us-ascii?Q?JXrrIG+5mgHKPqpW92pjJZJowrRJbky1Fl9t+qgifHrS+6lydzJ8Gf1kab02?=
 =?us-ascii?Q?weqIy4fvWNxw+VHQAIkKd38BoRS2kWhsowudvS4VOSazUQnPCUGo94CLvTow?=
 =?us-ascii?Q?NN4VOicJwPMnvbGg8I4ov7xjQCtc7qngbMbgykHHvlugJUIVTh34IrTV9Q4j?=
 =?us-ascii?Q?sxp67A6tttwGffEDP2WloxFosTzGNjkQiDdkpHrKC01DTvk0kvTXNvQjp+Ek?=
 =?us-ascii?Q?+bXcloU+P2NWEIHWU3VS26sT40D1QdtxqtvbHeFxqIw/uONk10JSNKkssNzF?=
 =?us-ascii?Q?64zh/kR6ou9SODlumn46cZRTHHCAqEcjyQ4gvrMrr2lhl7v/EzNRwhrO5u+A?=
 =?us-ascii?Q?VoNxruuYrgdvGlHkJtSn60ljLge8dXfqC07ldE7QGho6eHpIFSeU7MLcXDlr?=
 =?us-ascii?Q?mEJmK//wZYIpRqBsd1QxbvTj5NLh2ZZ2Y37/RTRl6Y5B7KNB76a5YnAQffeP?=
 =?us-ascii?Q?O52wdgur+2kmfmQkKnYByNHB9oGFJ8G1e7mYYd2Vm7YPxuJGJAnpSCAYh5nT?=
 =?us-ascii?Q?9El0usYqQUu+lQ0RM2cThwgGh2CZx6I=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30d6ebd8-36ef-4233-3f1e-08df5b525b1a
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:55:38.5476 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: akEChZ8w/qYV46d/QWBa967jP/ygwWhRvjtcWj8kNiMTc92XGGT5U5X80bVwehGIq9cJB9vBNL2Q1x05zUX5S6w5d1i5zzYlARdeVva0GCI=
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add two subcommands for the eMMC temporary write protection of a
general purpose partition (gp_part 4-7):

  mmc wp-gp-type [dev] [gp_part]          show whether it is set, one
                                          line per 32 groups
  mmc wp-tmp [dev] [gp_part] [wp_state]   set (1) or clear (0) it on
                                          every group of the partition

wp-gp-type succeeds if any group in the last 32 it reads is protected,
so a script can test it with "if". Both select the partition through
PARTITION_CONFIG and switch back to the user area when done.

Both subcommands, and their help text, are built only with
MMC_TMP_WRITE_PROTECTION.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 cmd/mmc.c | 137 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 137 insertions(+)

diff --git a/cmd/mmc.c b/cmd/mmc.c
index 54c799891e1..268f26caea8 100644
--- a/cmd/mmc.c
+++ b/cmd/mmc.c
@@ -1152,6 +1152,132 @@ static int do_mmc_boot_wp(struct cmd_tbl *cmdtp, int flag,
 	return CMD_RET_SUCCESS;
 }
 
+#if IS_ENABLED(CONFIG_MMC_TMP_WRITE_PROTECTION)
+static int do_mmc_wp_type(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
+{
+	struct mmc *mmc;
+	int dev, gpp_index;
+	int ret, i;
+	u64 wp_bits = 0;
+	u32 gpp_capacity_blk, hc_wp_grp_size;
+
+	if (argc != 3)
+		return CMD_RET_USAGE;
+
+	dev = dectoul(argv[1], NULL);
+	gpp_index = dectoul(argv[2], NULL);
+
+	if (!(gpp_index >= 4 && gpp_index <= 7)) {
+		printf("Invalid partition index: %u (valid range: 4..7 for GP1..GP4)\n", gpp_index);
+		return CMD_RET_FAILURE;
+	}
+
+	mmc = init_mmc_device(dev, false);
+	if (!mmc) {
+		printf("Failed to init device %d\n", dev);
+		return CMD_RET_FAILURE;
+	}
+
+	/* (USER=0, BOOT1=1, BOOT2=2, RPMB=3, GPP0=4..7) */
+	if (mmc_set_part_conf(mmc, 0, 0, gpp_index)) {
+		printf("Failed to select partition %d\n", gpp_index);
+		return CMD_RET_FAILURE;
+	}
+
+	if (!mmc->hc_wp_grp_size) {
+		printf("Invalid WP group size\n");
+		return CMD_RET_FAILURE;
+	}
+
+	if (!mmc->capacity_gp[gpp_index - 4]) {
+		printf("Invalid partition capacity\n");
+		return CMD_RET_FAILURE;
+	}
+
+	gpp_capacity_blk = mmc->capacity_gp[gpp_index - 4] >> 9;
+	hc_wp_grp_size = mmc->hc_wp_grp_size;
+
+	if (gpp_capacity_blk < hc_wp_grp_size)
+		gpp_capacity_blk = hc_wp_grp_size;
+
+	for (i = 0; i < (gpp_capacity_blk / hc_wp_grp_size); i += 32) {
+		memset(&wp_bits, 0, sizeof(wp_bits));
+
+		ret = mmc_user_wp_type(mmc, i * hc_wp_grp_size, &wp_bits);
+		if (ret)
+			return CMD_RET_FAILURE;
+
+		printf("Write protect groups %u - %u: ", i, i + 31);
+		if (wp_bits) {
+			printf("Temporary Write Protection\n");
+			ret = 0;
+		} else {
+			printf("No write protection\n");
+			ret = 1;
+		}
+	}
+
+	/* Restore USER partition */
+	if (mmc_set_part_conf(mmc, 0, 0, 0)) {
+		printf("Failed to select partition %d\n", gpp_index);
+		return CMD_RET_FAILURE;
+	}
+
+	return ret;
+}
+
+static int do_mmc_tmp_wp(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
+{
+	struct mmc *mmc;
+	u32 gpp_index, onoff;
+	int dev, ret;
+	u32 gpp_capacity_blk, hc_wp_grp_size, block_num;
+
+	if (argc < 4)
+		return CMD_RET_USAGE;
+
+	dev = dectoul(argv[1], NULL);
+	gpp_index = dectoul(argv[2], NULL);
+	onoff = dectoul(argv[3], NULL);
+
+	if (!(gpp_index >= 4 && gpp_index <= 7)) {
+		printf("Invalid partition index: %u (valid range: 4..7 for GP1..GP4)\n", gpp_index);
+		return CMD_RET_FAILURE;
+	}
+
+	mmc = init_mmc_device(dev, false);
+	if (!mmc) {
+		printf("Failed to init device %d\n", dev);
+		return CMD_RET_FAILURE;
+	}
+
+	/* (USER=0, BOOT1=1, BOOT2=2, RPMB=3, GPP0=4..7) */
+	if (mmc_set_part_conf(mmc, 0, 0, gpp_index)) {
+		printf("Failed to select partition %d\n", gpp_index);
+		return CMD_RET_FAILURE;
+	}
+
+	gpp_capacity_blk = mmc->capacity_gp[gpp_index - 4] >> 9;
+	hc_wp_grp_size   = mmc->hc_wp_grp_size;
+
+	for (block_num = 0; block_num < gpp_capacity_blk; block_num += hc_wp_grp_size) {
+		ret = mmc_user_wp(mmc, block_num, onoff);
+		if (ret) {
+			printf("WP op failed at block %u\n", block_num);
+			return CMD_RET_FAILURE;
+		}
+	}
+
+	/* Restore USER partition */
+	if (mmc_set_part_conf(mmc, 0, 0, 0)) {
+		printf("Failed to select partition %d\n", gpp_index);
+		return CMD_RET_FAILURE;
+	}
+
+	return CMD_RET_SUCCESS;
+}
+#endif /* CONFIG_MMC_TMP_WRITE_PROTECTION */
+
 #if CONFIG_IS_ENABLED(CMD_MMC_REG)
 static int do_mmc_reg(struct cmd_tbl *cmdtp, int flag,
 		      int argc, char *const argv[])
@@ -1243,6 +1369,10 @@ static struct cmd_tbl cmd_mmc[] = {
 	U_BOOT_CMD_MKENT(info, 1, 0, do_mmcinfo, "", ""),
 	U_BOOT_CMD_MKENT(read, 4, 1, do_mmc_read, "", ""),
 	U_BOOT_CMD_MKENT(wp, 2, 0, do_mmc_boot_wp, "", ""),
+#if IS_ENABLED(CONFIG_MMC_TMP_WRITE_PROTECTION)
+	U_BOOT_CMD_MKENT(wp-tmp, 4, 0, do_mmc_tmp_wp, "", ""),
+	U_BOOT_CMD_MKENT(wp-gp-type, 3, 0, do_mmc_wp_type, "", ""),
+#endif
 #if CONFIG_IS_ENABLED(MMC_WRITE)
 	U_BOOT_CMD_MKENT(write, 4, 0, do_mmc_write, "", ""),
 	U_BOOT_CMD_MKENT(erase, 3, 0, do_mmc_erase, "", ""),
@@ -1331,6 +1461,13 @@ U_BOOT_CMD(
 	"   PART - [0|1]\n"
 	"       : 0 - first boot partition, 1 - second boot partition\n"
 	"         if not assigned, write protect all boot partitions\n"
+#if IS_ENABLED(CONFIG_MMC_TMP_WRITE_PROTECTION)
+	"mmc wp-gp-type [dev] [gp_part] - show current mmc device [GP partition] WP status\n"
+	"    - [gp_part] - 4..7\n"
+	"mmc wp-tmp [dev] [gp_part] [wp_state] - set or clear the WP group of GP partition\n"
+	"    - [gp_part] - 4..7\n"
+	"    - [wp_state] - 1 - set, 0 - clear\n"
+#endif
 #if CONFIG_IS_ENABLED(MMC_HW_PARTITIONING)
 	"mmc hwpartition <USER> <GP> <MODE> - does hardware partitioning\n"
 	"  arguments (sizes in 512-byte blocks):\n"
-- 
2.43.0

