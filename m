Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52457606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ajPr5OjE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B741682064;
	Wed, 16 Dec 2026 08:56:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2fhDDPb3r3Fd; Wed, 16 Dec 2026 08:55:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 81F6F8206C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797411357;
	b=bDzxZoQ36HDHUp6ZYDhYDlkvB7NrbrYf9x0MlSLu9o9DIBaj7qiFMHGOy8yOjrEVsdVK
	 RyHCZ9DO2ulSDY083zcWFenpj/tDpdBHbEZOHszeRiTSDqdbsoiSsy1cnDaPDvoLdnMGX
	 VCCm0zGVdQc47dVekWZDBndPz1796lKmWeF99JCZIGe5zFbb04uh+AfMaxldWpWbrjgOa
	 CJ88hD/d8VKCajn6L1JrT7HCV6O5SJVuxXonzIq/5VOjKwPEk8YGcdrsHM/BohKn6Iyxf
	 rSAg5BkexOFDYXxVzns5EY/qc+4tkrpoxWFK+/e3/hp/TisI+wXcSVA/giAN0CHA8CA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797411357;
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
	bh=gJXLHb6zxWRiqZVuXwe3L8tDNB0Wlr14z+erqLT406Y=;
	b=BSOJHHZ3E8W4J0fHasEBIuXsAbDJQwlh3wKKXp7QQCKi8v+Rz6lcweFfIp2Zp0OVHr5g
	 pjxxw2by0fyQUsK3p0dTl0oA7j0P0KQ/iZrBsr4VPfsDd+0h6XPvFTyQ5Pz+Bb60xyZtz
	 qaH+WxFqW46EEyHfJZxSD/HgT0SSeX9ErT79WsYswBDR+J+UJAH4st1YvqB4aM1t1NdWy
	 0pssLz1ee9ltOX3iOhIvXeQB9gZgdx7sdni0USwtFUi8C+OL4w4X2rtsclg+Nq0hMZCsz
	 0+Rp2mmOdWI42aWgtttFk6sfxFc+cXAhGBqRmoqqlrmwV0/Jhb1XLy5vUwvm6LTgQlg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797411357;
	bh=gJXLHb6zxWRiqZVuXwe3L8tDNB0Wlr14z+erqLT406Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ajPr5OjEnNXHK+rFMGF5AON5Tl4jyEXcS9XctHzZZIxcQ+qGKRFiokyxCMTEtGo0l
	 qBQZTmpkk7kYGWwB3zWRSDwE+aQuiJxmt1TfTuJswlxJ33m2GzXodlY+IwKvnml0gU
	 jQQuooNrUCef0SqV6WSB5/CQ0pvboswKeCDn1r+QvGfgoY67CFO03WPiy6ME1nyu0y
	 7cVQiX5pFIOKkrlF1lgyqq2cwBT5QsFvJPavaj9hU8FyzJh3FgbMQMH/JWQBY92l1z
	 5+7P2e8UFqLdSK+z1rQiu7fPvyiu+6gAqbpBU35hBtnhYVQgLnbpebvPghFrbSMQrX
	 eL+/G7TJ7jwCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 81F6F8206C;
	Wed, 16 Dec 2026 08:55:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9AC28105
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:55:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8C15340689
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:55:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NMffyufKbVZV for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:55:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1463C40677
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
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1463C40677
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:55:51 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0886.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:13::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 08:55:36 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Wed, 16 Dec 2026 08:55:36 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 1/2] mmc: Add the eMMC temporary write protect helpers
Date: Wed, 16 Dec 2026 16:55:18 +0800
Message-ID: <20261216085519.3740794-2-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 1907dce6-26b0-48f2-f1cd-08df5b5259d2
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|23010399003|376014|1800799024|366016|56012099006|18002099003|22082099003|261026121527099003|261021121427099003|261022115727099003|261022075727099003|261102123227099003|261009223027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: lwVjhntVmzB/lgbemZf9mmbXabMViU5pGZwGkoRNCoDd5bXoztjG787eeS6pjuDtkL4wbzTfmB9WN/uDCI2jkzR9TK3zQA7Dxkl8ZSjDGUslQzDBZxIKB7Bbbh21IAIyCNZE4YTSJEshl63AWiLBD2Q/Jsdu//ZTybCAlSdOGLYRWRTeFmQEl1Q1Qs9loe7VEItzzWdIF45sTrkeQik3IwPp+y3VnpeV/AbdMy29wrDvUh7vk02S1v6mL0o3h345y7xb/q1unuabWFgr03qFPwxKpXdcrJHVSdwajyxX+N2dtT4Ma/26jxWqNmUHopov8q4k1G8V6YkQ0sqfiN7tj/Kwh8kZuZ5btSoblt+nsw9O1gQXpZu9aBpw4K3rZpJf+p4O/yY5Cv57E8PYAJkvN/3iBY1GHfpG/gelyd+we8Gb+oe2IPoyiMq/gc4JlSRP6PqeU2N/ScjioHDMdZTIpCsOr6AP54JlZYyu7qBxx4RlA8GRoE8SuVsPY8YEzgI0M2dF2lxHnBOUXNV+rMriULMyhq9pjtc0YqUvhFo4kANKZVDPIupEChgJObIP00r0
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(52116014)(23010399003)(376014)(1800799024)(366016)(56012099006)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261022115727099003)(261022075727099003)(261102123227099003)(261009223027099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RV6mwgG1QBmErpIEH4c6TC6lRd1E6rEsSbVZMioWuLMR8C45rhXvKfDZZKUJ?=
 =?us-ascii?Q?6jJIyuE6azkb3js5+JjVzxWkZlWKQomecnblM5VSzatSILFzfCt0Abac+BIE?=
 =?us-ascii?Q?oYiR5ECjfqrB9RLiIf5vIv/eKGlttuBqBS1XsGOulCwjl5kZVsO3pWQPZyDs?=
 =?us-ascii?Q?w0B5brlZVr2aDWsqky6jvRSGpkzwr9lalEykZb+7d6CaGqZdUVxJZi/G5BTG?=
 =?us-ascii?Q?ZJjtU7v6FMdMoC8kCnOpDPfDGS1nQu+Ly9bYZcD15dmLXfsJNzxu82W+vfef?=
 =?us-ascii?Q?yrlciWgWi/6n97W0r6HMF47fvqHvBOLGd0Q10/DbJnx9fttjKAhSRl5LSTk+?=
 =?us-ascii?Q?2MdzGCWFca53IZz0dGy5FXDX3GyMKBXG7w8lEBg1tZ9PMjarjAkgoonn0CLb?=
 =?us-ascii?Q?RLobTdQQJsKaltH2eAyiKYxAuhIQNgLNXGYYa6rQ9FUIuGH2N3NYWMRCxA1c?=
 =?us-ascii?Q?z8vVULVBC+mbp7vf2Dd3H2vkiq/ljmIczlBTPNw2+s28y7IlhpfWzoJVb5B2?=
 =?us-ascii?Q?PtU3B1WpCBq7qx0IAkiAt4W3l0Km74RUYj12+X4upIuHYx750bkerdFh/Dju?=
 =?us-ascii?Q?NkRu95pPOXnzAHlIRkQ5ruThHmUA61YI9A2vXt1ylIG9AM8CBtGGNCEXq8DC?=
 =?us-ascii?Q?kXrOqiviQkwGQEg37B5gS8TrYxMmDkIgNnKNVejmq9Rr5+e9AqsoVsRPsIwe?=
 =?us-ascii?Q?8E5z9drYApyGrZety68L763XHLv0DAiQFNYhOA0Yq2AcfRpAQwmD2AGjRaHo?=
 =?us-ascii?Q?ueNFQ1DiHD47cD3pVpJtRxs/fWL5bouzMnc6Tt59BRHxRemtMU4XuTpTtgGK?=
 =?us-ascii?Q?szvRf9OqeHLmX96IgVIUuO7Fk7n1QyPKZxzPtP8pCS3jsdpceiKLGbjTlEA7?=
 =?us-ascii?Q?4xkygu0yeCDA1tcMHhFWZUN3EKlb6CgOq0y88UzPkEx0ULNv8CaGsHQknXfU?=
 =?us-ascii?Q?2w9NMpVXKies+LpBXqalJ0uejkA2N2luavTw1eiYX4fZUt0WZF1EtAtdsNn/?=
 =?us-ascii?Q?O164UYVZ35vd7/1LbaZji5bEZ239G6HJpFIReGU/tyRDcb60TbDcgrhujcAr?=
 =?us-ascii?Q?1euJqa2Z0HjXO26ai3geFwLF0aYlwIjv37Pbi5W9+yJ1vmc7cYbz+8bdYquo?=
 =?us-ascii?Q?AvLNUlkUU9gBZD7Si9wgIUF878KYqRKZ617OyQX68WsU98vklY3/KY79jKTL?=
 =?us-ascii?Q?rVuElLi/cP6FLi1qoTpcpPDWStCSJMeTzhhMpnJGHA0AXLN9k2x0vZbiK1UX?=
 =?us-ascii?Q?k8kG/LmtP1DSWOJadl51iKFZg/UJ3tK3ZjXB9ztSBxMuOndblCvfd7eFacjd?=
 =?us-ascii?Q?g+NoFL9VWNposSrq7VZ+zAW9ulSBg3JBVoe28NgyHfjGp7t9OfygaN3iYaq5?=
 =?us-ascii?Q?VJZbhNIpDrRuZEXQ/sWTxAROUnR4Sj6pwTk84vy1egAElmJIcu+DnjDBKmVC?=
 =?us-ascii?Q?8Xx5W1UBCjhPR6r7T7uVk9Hbvzw6v3L0dsHyP1KLuMyUuv1vXXorC6eaJ4k9?=
 =?us-ascii?Q?XYDVGciiC6+prRxi9nNR2m9w2i/h+Bycxkm58f68G0y0WykMZzf2oF9fubAh?=
 =?us-ascii?Q?oJk0YfRQ/NrFO4qwKnevBUISP/RTkWaLVch9DvLEkf7qPYeFVa8nbUhUe5VW?=
 =?us-ascii?Q?EGbeF5fhSTAtJlzxAJ06JPN3jw7jj/NR4YYNzWSyTL4+AivVewKQxfv9t6cB?=
 =?us-ascii?Q?8CDposAWFgnFQwbd0iS0bTX76vj2Apt8hrhpFk3a1DRrjV5schl5vo3t7ZBW?=
 =?us-ascii?Q?NcD5uTnK5izNjs3Xowpi4xWbf8hjZ6E=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1907dce6-26b0-48f2-f1cd-08df5b5259d2
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:55:36.4087 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aO5F8tPW1Rfg3khS65zlNHXcL120RlfbaQFDz9XUJmBvGeHCUeAi7g335dGqIWBDr4F4YapSegQ0IZsND2z069KE0PJYUuOG+xkDrj3xxNo=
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add mmc_user_wp(), which sets or clears the temporary write protection
of a write protect group (CMD28/CMD29), and mmc_user_wp_type(), which
reads the protection type of the 32 groups from an address (CMD31). The
protection stays across power cycles until it is cleared, so a boot
flow can use it to keep an image from being overwritten.

Both set ERASE_GROUP_DEF first, so that the high-capacity write protect
group size applies. They are built only with the new
MMC_TMP_WRITE_PROTECTION option, which depends on SUPPORT_EMMC_BOOT for
the partition helpers that the next patch uses.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/mmc/Kconfig | 10 +++++++
 drivers/mmc/mmc.c   | 68 +++++++++++++++++++++++++++++++++++++++++++++
 include/mmc.h       | 27 ++++++++++++++++++
 3 files changed, 105 insertions(+)

diff --git a/drivers/mmc/Kconfig b/drivers/mmc/Kconfig
index f9f7aa5cf97..c0e0f42e2c3 100644
--- a/drivers/mmc/Kconfig
+++ b/drivers/mmc/Kconfig
@@ -159,6 +159,16 @@ config SPL_MMC_IO_VOLTAGE
 	  support. For eMMC this not mandatory, but not enabling this option may
 	  prevent the driver of using the faster modes.
 
+config MMC_TMP_WRITE_PROTECTION
+	bool "Support eMMC temporary write protection"
+	depends on SUPPORT_EMMC_BOOT
+	help
+	  Enable mmc_user_wp() and mmc_user_wp_type(), which set, clear and
+	  report the temporary write protection of a write protect group in
+	  the user area or a general purpose partition (CMD28, CMD29 and
+	  CMD31). The protection stays until it is cleared, also across
+	  power cycles.
+
 config MMC_SUPPORTS_TUNING
 	bool
 
diff --git a/drivers/mmc/mmc.c b/drivers/mmc/mmc.c
index 670e92ee12b..4c96fa8944a 100644
--- a/drivers/mmc/mmc.c
+++ b/drivers/mmc/mmc.c
@@ -964,6 +964,74 @@ int mmc_boot_wp_single_partition(struct mmc *mmc, int partition)
 	return ret;
 }
 
+#if IS_ENABLED(CONFIG_MMC_TMP_WRITE_PROTECTION)
+int mmc_user_wp(struct mmc *mmc, u32 blk_addr, int set_wp)
+{
+	struct mmc_cmd cmd;
+	int ret;
+
+	ALLOC_CACHE_ALIGN_BUFFER(u8, ext_csd, MMC_MAX_BLOCK_LEN);
+
+	ret = mmc_send_ext_csd(mmc, ext_csd);
+	if (ret)
+		return ret;
+
+	if (ext_csd[EXT_CSD_ERASE_GROUP_DEF] == 0) {
+		ret = mmc_switch(mmc, EXT_CSD_CMD_SET_NORMAL, EXT_CSD_ERASE_GROUP_DEF, 1);
+		if (ret)
+			return ret;
+	}
+
+	cmd.cmdidx = set_wp ? MMC_CMD_SET_WRITE_PROT : MMC_CMD_CLR_WRITE_PROT;
+	cmd.cmdarg = blk_addr;
+	cmd.resp_type = MMC_RSP_R1b;
+
+	return mmc_send_cmd(mmc, &cmd, NULL);
+}
+
+int mmc_user_wp_type(struct mmc *mmc, u32 blk_addr, u64 *wp_bits)
+{
+	ALLOC_CACHE_ALIGN_BUFFER(u8, buf, 8);
+	u64 bits = 0;
+	struct mmc_cmd cmd = {0};
+	struct mmc_data data = {0};
+	int ret = 0;
+
+	ALLOC_CACHE_ALIGN_BUFFER(u8, ext_csd, MMC_MAX_BLOCK_LEN);
+
+	ret = mmc_send_ext_csd(mmc, ext_csd);
+	if (ret)
+		return ret;
+
+	if (ext_csd[EXT_CSD_ERASE_GROUP_DEF] == 0) {
+		ret = mmc_switch(mmc, EXT_CSD_CMD_SET_NORMAL, EXT_CSD_ERASE_GROUP_DEF, 1);
+		if (ret)
+			return ret;
+	}
+
+	cmd.cmdidx = MMC_CMD_SEND_WRITE_PROT_TYPE;
+	cmd.cmdarg = blk_addr;
+	cmd.resp_type = MMC_RSP_R1;
+
+	data.dest = (char *)buf;
+	data.blocks = 1;
+	data.blocksize = 8;
+	data.flags = MMC_DATA_READ;
+
+	ret = mmc_send_cmd(mmc, &cmd, &data);
+	if (ret)
+		return ret;
+
+	/* The data read from device, the last significant indicate the first addressed group */
+	for (int i = 0; i < 8; i++)
+		bits |= ((u64)buf[7 - i] << (8 * i));
+
+	*wp_bits = bits;
+
+	return 0;
+}
+#endif /* CONFIG_MMC_TMP_WRITE_PROTECTION */
+
 #if !CONFIG_IS_ENABLED(MMC_TINY)
 static int mmc_set_card_speed(struct mmc *mmc, enum bus_mode mode,
 			      bool hsdowngrade)
diff --git a/include/mmc.h b/include/mmc.h
index 4bda44ea220..488f5654ee5 100644
--- a/include/mmc.h
+++ b/include/mmc.h
@@ -106,6 +106,9 @@ struct bd_info;
 #define MMC_CMD_SET_BLOCK_COUNT         23
 #define MMC_CMD_WRITE_SINGLE_BLOCK	24
 #define MMC_CMD_WRITE_MULTIPLE_BLOCK	25
+#define MMC_CMD_SET_WRITE_PROT		28
+#define MMC_CMD_CLR_WRITE_PROT		29
+#define MMC_CMD_SEND_WRITE_PROT_TYPE	31
 #define MMC_CMD_ERASE_GROUP_START	35
 #define MMC_CMD_ERASE_GROUP_END		36
 #define MMC_CMD_ERASE			38
@@ -1049,6 +1052,30 @@ int mmc_send_ext_csd(struct mmc *mmc, u8 *ext_csd);
  */
 int mmc_boot_wp(struct mmc *mmc);
 
+/**
+ * mmc_user_wp() - temp write/clear protect user partitions
+ *
+ * The user partitions are write protected until clear command is issued
+ *
+ * @param mmc  - mmc device
+ * @param blk_addr - block address
+ * @param set_wp - 0 - clear, 1 - set
+ * @return 0 for success
+ */
+int mmc_user_wp(struct mmc *mmc, u32 blk_addr, int set_wp);
+
+/**
+ * mmc_user_wp_type() - Get the write protection status of a partition
+ *
+ * The return wp bits is in 64bits of 32 wp group
+ *
+ * @param mmc - mmc device
+ * @param blk_addr - block address
+ * @param wp_bits - pointer value to store return wp status
+ * @return 0 for success
+ */
+int mmc_user_wp_type(struct mmc *mmc, u32 blk_addr, u64 *wp_bits);
+
 /**
  * mmc_boot_wp_single_partition() - set write protection to a boot partition.
  *
-- 
2.43.0

