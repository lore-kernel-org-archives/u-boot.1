Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F17606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 19:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QrF0u9Ca
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 111726071F;
	Thu, 17 Dec 2026 19:53:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CNdM8kNG8YZU; Thu, 17 Dec 2026 19:53:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 69D5460665
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797537208;
	b=I5StHxQaaUBMaF8JWZR1LgYn6Q4/ahVWAVz9i/AZzcT+7M4p8bcTF1TxEoRFdjmwNeVA
	 8aWX7KHfumjjGzVegZ7iDb2dYASzL+pLLdBngFJFXuyeP0b08rdwZDFfsD7cXfMhM5pYr
	 VImVKEybdKBfztRf5CToUamDl1g+qr2m6dtsXWtbqUmM4OKMDxdTZ4WWhKb4I7Nm11Ze/
	 FiE8rHx5zBUtuam9jUwmGW5cTrz8VlmRqckKl08D/gBv/AFilKuSX0UXEcSMGCDdXtmKM
	 nFoJLu4NWAtMkKK8ruSvmZJ4x8MBC/lCe/5VWD+JBy4tgIxwCdx9IB//RWrN1NdbsrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797537208;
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
	bh=UfEI9ToQs25tg1ZG8RFb7EevsktwNK4B7Q1osabfU3E=;
	b=iMcM+NWhhQEzyBTjA6mV4rFZAg1N0zYomGg0Tt5IfSb7Rac7b0U1qTwkKhG1N4reLqGT
	 8cp/iLNiV/HNbJPaeB/JXwIPQFT7uqfXz0Lv3sy/6n/deBxR4wrN3eRBZKA2SpWDqcv6+
	 ItC0x9THXGERwg8ORIA53OgH03y8b9OHSX0ol6+6A+erhLt0N84bjnuPVREkrNzfWYrA5
	 pM/huvKnyuPHJdVUfVqlLQ3lpbKuXGw3A4sGns56j2NBA6IWo4ioopS2MJm1hZIniZ8IE
	 brL0uZkgVCE+hXah56h+PYsSEYYxy6Do/wUcOlw+5Erggf6dRnyBBlaD5oiqcsJcZfg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797537208;
	bh=UfEI9ToQs25tg1ZG8RFb7EevsktwNK4B7Q1osabfU3E=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=QrF0u9CaxJg1BEg8fgg8rOo9a2c64WZUIf5V1JURuH5V3woesl/sakLtDfb7lsN6d
	 fh7aGbxNv71KkBPYYqfpM+d3y/EuRyYwhpihYE05DpBdZ0ludjwV8JtlmhMOPe5x91
	 CThlsPBDTA08hDFCYBQrD9ShoVj3qeX1Z3pF7/7x4p9HaaXxO7RW+Ki3w6ZwTzaBUn
	 d2Aa4SBsH5HY7FzedaGv9lmpuzGUbXzjS4ObzVjyDvMqvXEF2ZNUYt5rxhgiqSa/nq
	 DhAH5ThloplJEKxRumvnOJUZCnBHeb3OU/L/IHOPXc1MCrej9JP523RIBSpKlDdy/K
	 NelhYlFf0NmUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69D5460665;
	Thu, 17 Dec 2026 19:53:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DDF9ED7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 19:53:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CF23D40C00
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 19:53:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fxr8UVwaw1R7 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 19:53:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 82CE540BFB
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::704"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::704;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on20704.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::704])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 82CE540BFB
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 19:53:20 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0807.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 19:53:11 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 19:53:11 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH] spi: designware: Handle every chip select GPIO
Date: Fri, 18 Dec 2026 03:52:54 +0800
Message-ID: <20261217195254.1043404-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0014.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::23) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0807:EE_
X-MS-Office365-Filtering-Correlation-Id: 8406be84-ac5f-4e33-3a2f-08df5c7760f4
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|52116014|18002099003|38350700014|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: 564QjS0qwFE3QKpSAQSeA6/yfNwCX71vbmD/5CUHZo9FY6MzbpEuoeWVz5JndIIvo5bD+/jSOkir0yQtwgh3QbqUAHD1GrxCnfwwjeBMMyla1jc6hdNeq3/wgepR68yW02P5zUQW0sqgLaxJ/KzzMiIAKyxNPfpEcbz9cHTlplSAf6045+LSSaby3SGe889hH7D4BPj6FJ1Tc1rYQnwLzmxcBEOKLoKlXmdFWfss0AXsZNF9RQqfMyJSCz7OxI/1ex/rvqSO5xvg7+2LB09WSHYkCqodQqbOp2pD9o6syEzP86cwA9v3yI8CsgolJLUubY0ZZJiwXiFJzPT4D67FcuijT+sZYkqrJIvY5e22LUtoHlpqYJbSglEoGO4g1KzXaHpbJtMpJuJaiFnXfw0cRCwT64VtTAwr2KvWCgBgZoRo7M7gCdxyroYKagaNY15Egbn/6dieQsVggpodv8npO3f5mCq3mU3EyOMPpXPR4vb/JiI91t91NngB6Jf6az7VCPEAJpIFmcYOliBazBETO5plXQEKQSTvDRslPEI3Pn9O5we9nHfbEhMRJQNEif6C
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(18002099003)(38350700014)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hw7iv7P+CAYNEfGY/Hn/O3Aaw+oyI9pNOq7vJ2jQYDt2KDF6DMlHkoBqUTVm?=
 =?us-ascii?Q?gYA4Y/vq2JAbK9q+Shtdoeam1qUpu1wRCD1zNKNWL48fuM/6lwQahI2XbaK+?=
 =?us-ascii?Q?XAeTXSlZtrg0lLPJi/jWnvQGj1tbcnBgYJdLGU6CJ5rSp7r/9w04aUBRbsvs?=
 =?us-ascii?Q?jC84B5uyAyxx08sTImL8a5SCdAvNSHb6JeaYN7ZLsNvWfUiOedyidwzcZGco?=
 =?us-ascii?Q?qnqYxk5VsdPZqcKxRz9B6Ct5e/RBMUyXJ2UJsu8jSyjfk/KEZvOW6KyqhmQw?=
 =?us-ascii?Q?Sljozt5k5WC5F9GtrE3DDWh92eX0ETUV2sbji3Ma/eKfTsNbuxJsgkAj2whC?=
 =?us-ascii?Q?Xs13EqDTfbr026LE/EczZ6k1Z3ZVSxwPCeogz8a5AvHf+xCRJF0Wb7M5JNfE?=
 =?us-ascii?Q?TJjSjxa+J7qqukXYjyGUPVGph6bCRCdfIRLXYL6swywqy78WDz1ti42v1CHk?=
 =?us-ascii?Q?bm0kzZaFYiJbY+VxhK75ShhwcvZwTJEO2eOJM73nRXCy4XU+q7UHqLK2oCQx?=
 =?us-ascii?Q?mOXVY8gB4PdGtjts0iR6FpKuSA5bliTMTWwCtS932DgCS95rDf+GGPGG+TKh?=
 =?us-ascii?Q?dwCy9J3v1F3m0dVezArELBJ8ae2aHTjPV1e0WmonmCRoEpcnPJNo0g6MTj2E?=
 =?us-ascii?Q?qqceINwZQtL3iwjHEs0DqhyuHzXB66Ca6IAyB1TR1icKgIvPZEOWlV2KDnBV?=
 =?us-ascii?Q?q0Ko/K7Gv4y6KcTDfHa7v35YxryQHpsHwRJ5Z5XeuDHAPUT0cCeOKqvtOz/X?=
 =?us-ascii?Q?oJbMjI4tnrO5EhrjysGuFW2beasiX3UZtEEOerU2B42ZpKVtfJwZvAonKW4+?=
 =?us-ascii?Q?lNeS9SjtVgaVuYT7nEXsapre8gRhHSIfasI5enSqkbo4hDoH5CKQvImpxKVf?=
 =?us-ascii?Q?lRwStBVH6YPcAOXxMuC5QvTJ7+q+v5+qzG4y+Bd99elDoBq1juQfr7iEjJdN?=
 =?us-ascii?Q?Z+vvhrPM6du5wE3zPMfaP6IGSqmXSaOV4JiwLwig76vrabpCtAoPWxg3vmcy?=
 =?us-ascii?Q?uBIJLNoYcgHPlTzWnbwREFm39c5zvfAZxhol0WegS8NniDpIcuYi0G5XiUuk?=
 =?us-ascii?Q?2IfDy78NqqA1Bji7rbnXBbsdy0mqh53v0lKuEj0s4pzqvT+twnun94xTrw8Y?=
 =?us-ascii?Q?PvEOwPYPyeqi/FGzGGKJwb0q2l4Fr/TzuQtvW0LDdx2GpQ/STPfOEq8sEB6/?=
 =?us-ascii?Q?dxymkQIIBS+oyn7YT87bGfhCMKM08k2fhiq0szkfR7A9BZZjYGjvJHV1dME/?=
 =?us-ascii?Q?ofBGcppmUs8jjjdM++P3SdUJgnD98N2fRcqlQcx+X5Id/rOMYRH+96q99Q5n?=
 =?us-ascii?Q?4qDZAmGiK3MbXAP6iiAmJNVKjr9K0g7FZGiJxwOZWXxM9BbM6Fp8rK3vJ86Z?=
 =?us-ascii?Q?aRQePJz5mjpxoEkf0LeJi6r+wRVphP2rPeXhmQs+TpLeaNExyJ6kw/L/I/7b?=
 =?us-ascii?Q?PRlbwlicy1Q/F9lPCf8bD5EYDITcoYPqJ5FG6H/dU2SQNQfxS+VYZnu9Cf2d?=
 =?us-ascii?Q?9OhUd4/74uBBL+KISCRE8wn4VQpXZtwSnuGyLY/k6ShJh1sTMRXfqZaWCu4n?=
 =?us-ascii?Q?l7pL5UpZBKpH6IPsOlcUMDi+uAk0NYX03fxM7cUCWMHIxEnODkf2Dp48Fbw9?=
 =?us-ascii?Q?Eq6z1vw3xTT8beM+KCKJeqVHYwwyrCJZIEUIeTcFt7Gksz5R3EhmTiMbs41s?=
 =?us-ascii?Q?J8ZjAbJE/BEbdK1H2KuUlNQxU4qUxLVEVXGDoosbLVD/sfGkTwZVdolneYU1?=
 =?us-ascii?Q?kReMsCOU2EueTdwmEypsBqV5L1Qx2rI=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8406be84-ac5f-4e33-3a2f-08df5c7760f4
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:53:10.9096 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6lHFVMgZ+o5yPzs59pBxravyFoaQkeoMRx70hCLmm5oQAmDkyga1RC6ASBxvBSGg/r1I9HbQVKKxcedcDvfpDFDHwC7fWtdHoZIVg818oqM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0807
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

request_gpio_cs() takes only the first cs-gpios entry, so a device on
any other chip select is never selected. external_cs_manage() also
selects the device by writing a logical 0, which on a GPIO flagged
active low drives the line high and releases the device instead.

Request every entry and drive the one of the device being addressed.
As in Linux, the active level comes from spi-cs-high on the device
rather than from the GPIO flags, so boards that describe their chip
selects as active high keep working unchanged.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/spi/designware_spi.c | 55 +++++++++++++++++++++++++-----------
 1 file changed, 38 insertions(+), 17 deletions(-)

diff --git a/drivers/spi/designware_spi.c b/drivers/spi/designware_spi.c
index 0df9a4f5abd..83211e3fb65 100644
--- a/drivers/spi/designware_spi.c
+++ b/drivers/spi/designware_spi.c
@@ -123,7 +123,7 @@ struct dw_spi_plat {
 struct dw_spi_priv {
 	struct clk clk;
 	struct reset_ctl_bulk resets;
-	struct gpio_desc cs_gpio;	/* External chip-select gpio */
+	struct gpio_desc cs_gpios[4];	/* External chip-select gpios */
 
 	u32 (*update_cr0)(struct dw_spi_priv *priv);
 
@@ -217,29 +217,40 @@ static int dw_spi_dwc_init(struct udevice *bus, struct dw_spi_priv *priv)
 	return 0;
 }
 
+/* The logical value that drives @gpio to the physical @level */
+static inline int dw_spi_cs_gpio_value(const struct gpio_desc *gpio, int level)
+{
+	return gpio->flags & GPIOD_ACTIVE_LOW ? !level : level;
+}
+
 static int request_gpio_cs(struct udevice *bus)
 {
 #if CONFIG_IS_ENABLED(DM_GPIO) && !defined(CONFIG_XPL_BUILD)
 	struct dw_spi_priv *priv = dev_get_priv(bus);
-	int ret;
+	struct gpio_desc *gpio;
+	int i, ret;
 
 	/* External chip select gpio line is optional */
-	ret = gpio_request_by_name(bus, "cs-gpios", 0, &priv->cs_gpio,
-				   GPIOD_IS_OUT | GPIOD_IS_OUT_ACTIVE);
-	if (ret == -ENOENT)
-		return 0;
+	for (i = 0; i < ARRAY_SIZE(priv->cs_gpios); i++) {
+		gpio = &priv->cs_gpios[i];
+		ret = gpio_request_by_name(bus, "cs-gpios", i, gpio, GPIOD_IS_IN);
+		if (ret == -ENOENT)
+			continue;
+
+		if (ret < 0) {
+			dev_err(bus, "Couldn't request gpio! (error %d)\n", ret);
+			return ret;
+		}
 
-	if (ret < 0) {
-		dev_err(bus, "Couldn't request gpio! (error %d)\n", ret);
-		return ret;
-	}
+		/* Start released, i.e. high: chip selects are active low by default */
+		ret = dm_gpio_set_dir_flags(gpio, GPIOD_IS_OUT |
+					    (dw_spi_cs_gpio_value(gpio, 1) ?
+					     GPIOD_IS_OUT_ACTIVE : 0));
+		if (ret < 0)
+			return ret;
 
-	if (dm_gpio_is_valid(&priv->cs_gpio)) {
-		dm_gpio_set_dir_flags(&priv->cs_gpio,
-				      GPIOD_IS_OUT | GPIOD_IS_OUT_ACTIVE);
+		dev_dbg(bus, "Using external gpio for CS%d\n", i);
 	}
-
-	dev_dbg(bus, "Using external gpio for CS management\n");
 #endif
 	return 0;
 }
@@ -484,11 +495,21 @@ __weak void external_cs_manage(struct udevice *dev, bool on)
 {
 #if CONFIG_IS_ENABLED(DM_GPIO) && !defined(CONFIG_XPL_BUILD)
 	struct dw_spi_priv *priv = dev_get_priv(dev->parent);
+	struct spi_slave *slave = dev_get_parent_priv(dev);
+	bool cs_high = slave->mode & SPI_CS_HIGH;
+	int cs = spi_chip_select(dev);
+	struct gpio_desc *gpio;
+	int level;
+
+	if (cs < 0 || cs >= ARRAY_SIZE(priv->cs_gpios))
+		return;
 
-	if (!dm_gpio_is_valid(&priv->cs_gpio))
+	gpio = &priv->cs_gpios[cs];
+	if (!dm_gpio_is_valid(gpio))
 		return;
 
-	dm_gpio_set_value(&priv->cs_gpio, on ? 1 : 0);
+	level = on ? !cs_high : cs_high;
+	dm_gpio_set_value(gpio, dw_spi_cs_gpio_value(gpio, level));
 #endif
 }
 
-- 
2.43.0

