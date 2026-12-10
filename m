Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB64606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cAJL3ku3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCQPoiDt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3AF0882030;
	Thu, 10 Dec 2026 23:10:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SHXn645Xwavz; Thu, 10 Dec 2026 23:10:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D1718820C8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944201;
	b=gg5ihSEk7LWpSw9sKCMrJDDd2iYU1T4S9lRgRb1QG4JJBP7AixA9onEHka6pWdRjkETd
	 HvbBmeD8yJFtBk0PRILjWLUhAkHh/0HJ8/Tg4ovYVcSWPhav/4UD8GzCp21d1+FZrCaYc
	 8woiI9cS6dJ+X6ajbzNVmumOj+Gzj4lWiG5k+f5uK67xTT773g4f8Aerfzvtw3DTb1ujC
	 Mnv8VpRidrryGSh3qKJXwwSvlUo0PgHHpBPSigJzefbJjAwfwIHXPUcrKgdQqotVynD27
	 JXvAfMIR5j88bjQT4lZF9pl2UifFsX3n0WQ1laBvy12WR/nZDIuVpVRkR0X9YSkooIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944201;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Cqg8U8982h3dU0AWWeQRJqZ4gFnp1BX7T4CEg5Q7UTY=;
	b=VVV9xvBvdyY1P59md8TCclPH+GtfAGpMxhLO98LiETChG1L5DOUBNBp9JyZpROYewLsh
	 wo0LuzCdy15JtLtQ+pU2iBTed8SgVkJIyosOkVK1JEV4nqfEfsxnaujkrVwXSYNdYDF0I
	 WKvpOu1JbOFd22D9c6DRlM5ub4URwka+NumC/CoPBGLoxz3vUIFew/43xNR9l3ak/DjwI
	 5UK2f3St3Nq3xTjsKRNoougoYgXgCFKVqPxaaef4JUrvVtOLJxLpd7w8RFPQPPIKXn8ch
	 bTmaFyGzhfRw5fbHRd6EqSnsYcHeWw5kidbEPeC0kyGe7rgL7tWCZNkY6owSEfZw09g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCQPoiDt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944201;
	bh=Cqg8U8982h3dU0AWWeQRJqZ4gFnp1BX7T4CEg5Q7UTY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cAJL3ku3t57IF5Gf9ouZJX8v58Tp3UrmgqlmPuQ5DX4njIGEwOhmBD3d4CscxPXBl
	 vAWpQCOm0J7ovvAmWju7TZcpvLcZqCTsJixJLbmQ37GVaKFNx1osWDpxwtl3TeAn0N
	 q29Zvm44utp9RKN1o01UN+KIZO8cVNPIiCCUKs/qsTMFmXkin5ZJAH9q8dxBsuZnI2
	 NbSV+Vd0EdR34oBgDBw7mbDj4pqDrx7MiVAIfo2K0G/vSmnCHUyC0o/Td1z577TE/2
	 DX3HmH0E7wuJM/hoELGZdmA5WoihtgSycxEVjuEnp5P8u4VyUV7jxbUcj5g1zDNM4p
	 1gXZhH0lwB1tQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D1718820C8;
	Thu, 10 Dec 2026 23:10:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C56C317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5CD018203D
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kJbITO9Ar39f for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6E13282031
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=eCQPoiDt
Received: from mail-oa1-x2b.google.com (mail-oa1-x2b.google.com
 [IPv6:2001:4860:4864:20::2b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6E13282031
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:40 +0000 (UTC)
Received: by mail-oa1-x2b.google.com with SMTP id
 586e51a60fabf-490d838b425so112290fac.3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944179; x=1797548979;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Cqg8U8982h3dU0AWWeQRJqZ4gFnp1BX7T4CEg5Q7UTY=;
 b=eCQPoiDt782OgKcXlsozp36ISPOZNsG95ee6+Pzb7i6IMzMQKy8RGBmH6r9dXX4Nuk
 q7H6zT4eQYQWreZqhEPyPnaKzAjDMA/m7ekQCUUHKe4OoNuxYLdKuL0zu6eFCa5Qzrjh
 qf7XU7764cjJS+gZbZ4lfpYdsRQYIN/toudbQXKgkf7NPNA3OOSkMWs6/WJbbqT91Jgp
 Ivb0wJ7+/kajnI9X2BssuL3F7dplwocol3/X2KxTgMA3q7Y3Ls/HoIEN4SAFXWueb0NE
 fu/VtOGCPasn1FmI93j/dlt4wyUk3YGuGsVNo6TjMD759ZSsZOK3/iizS6N/vMmSVzTv
 jBdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944179; x=1797548979;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Cqg8U8982h3dU0AWWeQRJqZ4gFnp1BX7T4CEg5Q7UTY=;
 b=s9SyLGax6ds3HQBwr1bFehk8Yhn8xqVEIcw4rzkBXP93DEAg514TsrJoxRNUcNQ0O+
 HfwfeQzi6B/3HYeQB9Xe25BfnlQQ6AhmMX79+vfRKTrigSK2YryIhxiEbxtLjoWqCBCD
 vbrKwjmz69ta3H4qHesFfOxpfgUCTZwxZqQTE4XGb/QUIOxOnneNxglVH2Pev9yJ8Ruu
 +YtavlH1r2GbCmWS2CkwZIYr6+SFv2mLn3dvWBtMG1sAYglSAQIFpV0N7BVJmAhrKuN7
 r5MRRm4EC9XV07ccKJ5XvkmbYI7KDXu/xsxObAAD6PFIgfZVqtL8aVGiZYjPbM159eBr
 OBRg==
X-Forwarded-Encrypted: i=1;
 AL+hErFLHvQwZKMh5e+uANjJ7qjWmv4fb8gdeUSQSEq6nS33LTGy00zQ7otqYGNjBD8hEAFBi4/bxAM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF7z3ssIMVi1hNW0GUxeFy6UScV43Vt/biV3NOZvmHUBPhYb2sD
 VxzDgS6Fkb1YPkbG+MuKdZIf+MIe8F+Il0zx7+fUpUaht3Ngr6LEjF+p
X-Gm-Gg: AZFdTZcj4mdrzx13KR9L+WXZKFktL3X6J80zMmRnswszM/gmT3GnizcFGpel2JpTDrf
 VWDrilFgSW54dK49oWZlHaXXGffFnjgrecre3Awh2TTomhHFGCNneC6yMXUccjPSou2+0FcZEjW
 jKDEotwbD+5QJrk7sh1K6KH/Hn4vHrDjZFtNubeBkjrB5I2SyMa77G9oO0B+WOKim1Gb3RJWjcK
 Fc/a6FvEK7vgqWJMcQdX7z3ddaQGrDWI693JnvBYgnwchVyC7hDv+LcQQAApvCum/UzkzwjVYQ8
 uO6M1Sl/ES8QJ88D1HSaRFqjODlpisGoA49Cx2QhTTELMLbXqYjRMGl+ZZmGjfoSMnnDUR1Owlo
 iBUC5877WFpR23VN9VfylTBgZjWUNga0M3a/tRNbgpUwbll2JiIah6+swsloG7UwkE7GAStJK8v
 /jiasUsDgNBTXDgTXL24jPV91djubdrjaDQdQDWV9g2V/PJSKJ5uI8IuY0cq5XZUKsTRzi6jis+
 XQeiXSmiKuMacwp350qwLhQXfYmCEHVZLNkNAGOJJXk4yblD77McDlinXXStUmxzPMEizfMqT1v
 mwFKOzAEfwaOiSCAilgw2hNJhccfPfnsZMj50k/iwmhBLE8qGZRtIEvZMAo3M5z+amQSQewjZjY
 Apls6SbUoVfLVap7OJC4aJkZxEwVrzkvlsr6h8sjd2Yd1ypa1vx4is2Befo5+SpNGTmEYqoKN1C
 U5i4D1eFRLk7LBbIEEnMpNKnM3Cq6eGdCZ+O3k27ATxg1G405NWaIYN6xFG+TZuOGdPcpxNO4mD
 +Q=
X-Received: by 2002:a05:6809:9:10b0:4c4:3997:ef2f with SMTP id
 5614622812f47-57fc614ee75mr705540b6e.17.1796944179173; 
 Thu, 10 Dec 2026 15:09:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:22 -0700
Subject: [PATCH v2 20/29] mtd: nand: sunxi: finish scanning chips before
 registering MTDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-20-d1da81f81c67@gmail.com>
References: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
In-Reply-To: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
To: Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Stefan Roese <sr@denx.de>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Cc: Andre Przywara <andre.przywara@arm.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Eugen Hristev <ehristev@kernel.org>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, Michal Simek <michal.simek@amd.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A failure probing a second NAND chip can leave the first accessible
after the controller has been released. Scan all enabled chips before
registering any MTD, and unwind earlier registrations if a later one
fails.

Take chip-selects and ready/busy GPIOs from each chip's node. Track the
buffers, ECC state and GPIOs the driver owns so that probe failures can
release them. Honor errors from described clock and reset providers
while preserving legacy configurations that program their gates
directly.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 142 +++++++++++++++++++++++++++-----------
 1 file changed, 103 insertions(+), 39 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 99fbd5c9a01..00f438a031f 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -40,6 +40,7 @@
 #include <linux/kernel.h>
 #include <linux/mtd/mtd.h>
 #include <linux/mtd/rawnand.h>
+#include <linux/mtd/nand_bch.h>
 #include <linux/mtd/partitions.h>
 #include <linux/io.h>
 
@@ -130,6 +131,7 @@ struct sunxi_nand_chip {
 	int cmd_cycles;
 	u8 cmd[2];
 	u8 *user_data_bytes;
+	bool registered;
 	int (*read_oob)(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops);
 	int (*write_oob)(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops);
 	int (*erase)(struct mtd_info *mtd, struct erase_info *instr);
@@ -168,6 +170,8 @@ struct sunxi_nfc {
 	unsigned long clk_rate;
 	struct list_head chips;
 	const struct sunxi_nfc_caps *caps;
+	struct reset_ctl_bulk resets;
+	struct clk_bulk clocks;
 	int io_error;
 	unsigned int io_depth;
 	bool recovery_failed;
@@ -1668,7 +1672,7 @@ static int sunxi_nand_chip_init_timings(struct sunxi_nfc *nfc,
 			mode = 0;
 
 		feature[0] = mode;
-		for (i = 0; i < chip->nsels; i++) {
+		for (i = 0; i < chip->nand.numchips; i++) {
 			chip->nand.select_chip(mtd, i);
 			ret = chip->nand.onfi_set_features(mtd,
 						&chip->nand,
@@ -1734,8 +1738,7 @@ static int sunxi_nfc_init_user_data(struct nand_chip *nand, u32 oobsize,
 	if (nsectors <= 0)
 		return -EINVAL;
 
-	sunxi_nand->user_data_bytes = devm_kzalloc(nfc->dev, nsectors,
-						   GFP_KERNEL);
+	sunxi_nand->user_data_bytes = kzalloc(nsectors, GFP_KERNEL);
 	if (!sunxi_nand->user_data_bytes)
 		return -ENOMEM;
 
@@ -1897,18 +1900,16 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 
 err:
 	kfree(data);
-	devm_kfree(nfc->dev, sunxi_nand->user_data_bytes);
+	kfree(sunxi_nand->user_data_bytes);
 	sunxi_nand->user_data_bytes = NULL;
 
 	return ret;
 }
 
-#ifndef __UBOOT__
 static void sunxi_nand_hw_common_ecc_ctrl_cleanup(struct nand_ecc_ctrl *ecc)
 {
 	kfree(ecc->priv);
 }
-#endif /* __UBOOT__ */
 
 static int sunxi_nfc_hw_ecc_read_oob(struct mtd_info *mtd, struct nand_chip *chip,
 				     int page)
@@ -2040,7 +2041,6 @@ static int sunxi_nand_hw_syndrome_ecc_ctrl_init(struct mtd_info *mtd,
 	return 0;
 }
 
-#ifndef __UBOOT__
 static void sunxi_nand_ecc_cleanup(struct nand_ecc_ctrl *ecc)
 {
 	switch (ecc->mode) {
@@ -2050,11 +2050,14 @@ static void sunxi_nand_ecc_cleanup(struct nand_ecc_ctrl *ecc)
 		break;
 	case NAND_ECC_NONE:
 		kfree(ecc->layout);
+		break;
+	case NAND_ECC_SOFT_BCH:
+		nand_bch_free(ecc->priv);
+		break;
 	default:
 		break;
 	}
 }
-#endif /* __UBOOT__ */
 
 static int sunxi_nand_ecc_init(struct mtd_info *mtd, struct nand_ecc_ctrl *ecc)
 {
@@ -2104,8 +2107,32 @@ static int sunxi_nand_ecc_init(struct mtd_info *mtd, struct nand_ecc_ctrl *ecc)
 	return 0;
 }
 
+static void sunxi_nand_chip_cleanup(struct sunxi_nfc *nfc,
+				    struct sunxi_nand_chip *chip)
+{
+	struct nand_chip *nand = &chip->nand;
+	int i;
+
+	if (chip->registered)
+		nand_unregister(nand_to_mtd(nand));
+	for (i = 0; i < chip->nsels; i++) {
+		if (chip->sels[i].rb.type == RB_GPIO)
+			dm_gpio_free(NULL, &chip->sels[i].rb.info.gpio);
+		nfc->assigned_cs &= ~BIT(chip->sels[i].cs);
+	}
+	if (nand->badblock_pattern &&
+	    (nand->badblock_pattern->options & NAND_BBT_DYNAMICSTRUCT))
+		kfree(nand->badblock_pattern);
+	kfree(nand->bbt);
+	kfree(nand->buffers);
+	kfree(nand->data_interface);
+	sunxi_nand_ecc_cleanup(&nand->ecc);
+	kfree(chip->user_data_bytes);
+	kfree(chip);
+}
+
 static int sunxi_nand_chip_init(struct udevice *dev, struct sunxi_nfc *nfc,
-				ofnode np, int devnum)
+				ofnode np)
 {
 	const struct nand_sdr_timings *timings;
 	struct sunxi_nand_chip *chip;
@@ -2119,6 +2146,8 @@ static int sunxi_nand_chip_init(struct udevice *dev, struct sunxi_nfc *nfc,
 	if (!ofnode_get_property(np, "reg", &nsels))
 		return -EINVAL;
 
+	if (nsels % sizeof(u32))
+		return -EINVAL;
 	nsels /= sizeof(u32);
 	if (!nsels || nsels > 8) {
 		dev_err(dev, "invalid reg property size\n");
@@ -2133,7 +2162,6 @@ static int sunxi_nand_chip_init(struct udevice *dev, struct sunxi_nfc *nfc,
 		return -ENOMEM;
 	}
 
-	chip->nsels = nsels;
 	chip->selected = -1;
 
 	for (i = 0; i < nsels; i++) {
@@ -2158,19 +2186,22 @@ static int sunxi_nand_chip_init(struct udevice *dev, struct sunxi_nfc *nfc,
 		}
 
 		chip->sels[i].cs = tmp;
+		chip->nsels++;
 
 		if (!ofnode_read_u32_index(np, "allwinner,rb", i, &tmp) &&
 		    tmp < 2) {
 			chip->sels[i].rb.type = RB_NATIVE;
 			chip->sels[i].rb.info.nativeid = tmp;
 		} else {
-			ret = gpio_request_by_name(dev, "rb-gpios", i,
-						   &chip->sels[i].rb.info.gpio,
-						   GPIOD_IS_IN);
-			if (ret)
+			ret = gpio_request_by_name_nodev(np, "rb-gpios", i,
+							 &chip->sels[i].rb.info.gpio,
+							 GPIOD_IS_IN);
+			if (!ret)
 				chip->sels[i].rb.type = RB_GPIO;
-			else
+			else if (ret == -ENOENT)
 				chip->sels[i].rb.type = RB_NONE;
+			else
+				goto err_free;
 		}
 	}
 
@@ -2208,8 +2239,14 @@ static int sunxi_nand_chip_init(struct udevice *dev, struct sunxi_nfc *nfc,
 
 	mtd = nand_to_mtd(nand);
 	ret = nand_scan_ident(mtd, nsels, NULL);
+	if (nfc->io_error)
+		ret = nfc->io_error;
 	if (ret)
 		goto err_free;
+	if (mtd->writesize > NAND_MAX_PAGESIZE || mtd->oobsize > NAND_MAX_OOBSIZE) {
+		ret = -EINVAL;
+		goto err_free;
+	}
 
 	if (nand->bbt_options & NAND_BBT_USE_FLASH)
 		nand->bbt_options |= NAND_BBT_NO_OOB;
@@ -2231,6 +2268,12 @@ static int sunxi_nand_chip_init(struct udevice *dev, struct sunxi_nfc *nfc,
 		goto err_free;
 	}
 
+	nand->buffers = kzalloc(sizeof(*nand->buffers), GFP_KERNEL);
+	if (!nand->buffers) {
+		ret = -ENOMEM;
+		goto err_free;
+	}
+	nand->options |= NAND_OWN_BUFFERS;
 	ret = nand_scan_tail(mtd);
 	if (nfc->io_error)
 		ret = nfc->io_error;
@@ -2250,37 +2293,46 @@ static int sunxi_nand_chip_init(struct udevice *dev, struct sunxi_nfc *nfc,
 	mtd->_block_isbad = sunxi_nfc_block_isbad;
 	mtd->_block_markbad = sunxi_nfc_block_markbad;
 
-	ret = nand_register(devnum, mtd);
-	if (ret) {
-		dev_err(dev, "failed to register mtd device: %d\n", ret);
-		goto err_free;
-	}
-
 	list_add_tail(&chip->node, &nfc->chips);
 
 	return 0;
 
 err_free:
-	kfree(chip);
+	sunxi_nand_chip_cleanup(nfc, chip);
 
 	return ret;
 }
 
 static int sunxi_nand_chips_init(struct udevice *dev, struct sunxi_nfc *nfc)
 {
+	struct sunxi_nand_chip *chip;
 	ofnode nand_np;
 	int ret, i = 0;
 
 	dev_for_each_subnode(nand_np, dev) {
-		ret = sunxi_nand_chip_init(dev, nfc, nand_np, i++);
+		if (!ofnode_is_enabled(nand_np))
+			continue;
+		if (i++ >= CONFIG_SYS_MAX_NAND_DEVICE)
+			return -EINVAL;
+		ret = sunxi_nand_chip_init(dev, nfc, nand_np);
 		if (ret)
 			return ret;
 	}
+	if (!i)
+		return -ENODEV;
+
+	/* Publish only after every chip has completed initialization. */
+	i = 0;
+	list_for_each_entry(chip, &nfc->chips, node) {
+		ret = nand_register(i++, nand_to_mtd(&chip->nand));
+		if (ret)
+			return ret;
+		chip->registered = true;
+	}
 
 	return 0;
 }
 
-#ifndef __UBOOT__
 static void sunxi_nand_chips_cleanup(struct sunxi_nfc *nfc)
 {
 	struct sunxi_nand_chip *chip;
@@ -2288,20 +2340,14 @@ static void sunxi_nand_chips_cleanup(struct sunxi_nfc *nfc)
 	while (!list_empty(&nfc->chips)) {
 		chip = list_first_entry(&nfc->chips, struct sunxi_nand_chip,
 					node);
-		nand_release(&chip->mtd);
-		sunxi_nand_ecc_cleanup(&chip->nand.ecc);
 		list_del(&chip->node);
-		devm_kfree(nfc->dev, chip->user_data_bytes);
-		kfree(chip);
+		sunxi_nand_chip_cleanup(nfc, chip);
 	}
 }
-#endif /* __UBOOT__ */
 
 static int sunxi_nand_probe(struct udevice *dev)
 {
 	struct sunxi_nfc *nfc = dev_get_priv(dev);
-	struct reset_ctl_bulk rst_bulk;
-	struct clk_bulk clk_bulk;
 	int ret;
 
 	nfc->dev = dev;
@@ -2317,25 +2363,43 @@ static int sunxi_nand_probe(struct udevice *dev)
 	if (!nfc->caps)
 		return -EINVAL;
 
-	ret = reset_get_bulk(dev, &rst_bulk);
-	if (!ret)
-		reset_deassert_bulk(&rst_bulk);
+	if (CONFIG_IS_ENABLED(DM_RESET) && dev_read_bool(dev, "resets")) {
+		ret = reset_get_bulk(dev, &nfc->resets);
+		if (ret)
+			return ret;
+		ret = reset_deassert_bulk(&nfc->resets);
+		if (ret)
+			goto err_reset;
+	}
 
-	ret = clk_get_bulk(dev, &clk_bulk);
-	if (!ret)
-		clk_enable_bulk(&clk_bulk);
+	if (CONFIG_IS_ENABLED(CLK) && dev_read_bool(dev, "clocks")) {
+		ret = clk_get_bulk(dev, &nfc->clocks);
+		if (ret)
+			goto err_reset;
+		ret = clk_enable_bulk(&nfc->clocks);
+		if (ret)
+			goto err_clocks;
+	}
 
 	ret = sunxi_nfc_rst(nfc);
 	if (ret)
-		return ret;
+		goto err_clocks;
 
 	ret = sunxi_nand_chips_init(dev, nfc);
 	if (ret) {
 		dev_err(dev, "failed to init nand chips\n");
-		return ret;
+		goto err_chips;
 	}
 
 	return 0;
+
+err_chips:
+	sunxi_nand_chips_cleanup(nfc);
+err_clocks:
+	clk_release_bulk(&nfc->clocks);
+err_reset:
+	reset_release_bulk(&nfc->resets);
+	return ret;
 }
 
 static const u8 sunxi_ecc_strengths_a10[] = {

-- 
2.53.0

