Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF0F606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OgXwnT88;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPZyWiBs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B5CAB40794;
	Sun,  6 Dec 2026 12:43:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 26Jg-6BRoDhM; Sun,  6 Dec 2026 12:43:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8C1D140793
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561033;
	b=kKJo85c/czaoAwFzKCVWIdQuWOTwUi6dN2xcy5HrrXMNE9E3YKLPJKrwBVKUwdI8pQxA
	 M7Wtpy8LkxCrOU3GHIFR6BABQQ3O/EmAMprN9GqQF5ka6UQxrtzqtx+ixGYik0chPhzZ0
	 qB7ew9GnFry5D/+cv3/As1DUZcti4Zs1UGl6gfOP9Eh+0uu5miVmVtCiMaiQnwAdfRPee
	 ryxaSag+EDHhUV+gA0bXGus3TUAhbnPgSaEoCBa3SitSWYDyhTTZSLqF/h+Wpg7sgXsQ7
	 caYYermFJn9CcTZcGwb/nf8kK63Z/SwS3vUhtDd0SpOqtdtxbVWXpmVdxhvExL85PcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561033;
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
	b=jTiPb4MIxkftm6W5w9MB6Bmo/qpPFOdd69DjIQFfQ507RigEDIT/4Yhv3fOb5NDJblXq
	 shmfkoLg9isINYdgmvCbwrcv4fqBzSTtThPufNXUm4rd27fG3Bv6QpekONNdRFMk+15fZ
	 Xsu9cHGSEqJaQRnidoZeAlruLLejvXgtpNb6cBKdgKCCtB5tPZKi+SjlO+wFyYExgiRXd
	 Z3NbVtkMyn3DyFMMXaiHDUrzzNK018UHtviU9snY7Y9TSFoUBbTgXqLZYRRer9k3KI3mS
	 v6zGCWnppJLvZbGSijhvGkHhK3wBr0QPr01BWLkj43KeAxLWHsFwaHzKb5F/yCVc9+Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561033;
	bh=Cqg8U8982h3dU0AWWeQRJqZ4gFnp1BX7T4CEg5Q7UTY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OgXwnT88vnU0Xx8/FNCrUwuLT/kfVxFH1b6mxP+CcSFa92ruUMcGH3pK/ZhsN5+di
	 37Uym57Xt1bl1ZG7cVrAdYk0BkljG5+RNfjeL4fiW9YJiaiDhTPk6Cymc6bHkEGUrB
	 LwoQjvwXzkQClxCw7xpqs3S2N1azD2yNBX100wQHJetdnvHFeEA5NqbZiKbso5+4gf
	 yowXbgXwgsoYlJGRQ49OdQAWOZdvOUsSiqBvN/nOtE8DdjzBfSRgdsrAJhQ5qf47GJ
	 vsG+S9epDBrCblP35YBhm08qs58TRaHk6wr9Q+uaqIuAqTiupqoewOPL2IxZzp36hC
	 3qJsDLCjIEqdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8C1D140793;
	Sun,  6 Dec 2026 12:43:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D7B6B76B
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BD5CA400AF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2R5prGRTgtMH for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AEB764007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=SPZyWiBs
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AEB764007C
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:37 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-6b1afdf5196so1061707eaf.2
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561016; x=1797165816;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Cqg8U8982h3dU0AWWeQRJqZ4gFnp1BX7T4CEg5Q7UTY=;
 b=SPZyWiBsxSFj7rkdcHPxo7ON2IBX6wTCKm+9vuBDKwVYMt1nGR5Wo6upR7bSJk1OQ3
 eWfV7ov2VStp2z6y4Au6hg0j4z1DeizvtTW5jUWOxvDyyIg5p1Wk6u4ByPdqmzT1inSK
 G2lojN6QL/L0UupFmEdLjc1KrFGkdDMYY3LcBOjA/1U7byhePfQT26RHIIU/K/3suGw4
 b+ioTjSnsZWLc2BOm4MFh27tdCyanFjr2rMiPrhLTC/DGQANIWvxvfq5iWCndC+HhnFx
 gHsCkNWvDy21Np7g/CsglUIbGCi4fJpWLQX4Kix6E6OVNLwEx5mHLPriiA87SRMeEsQk
 enhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561016; x=1797165816;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Cqg8U8982h3dU0AWWeQRJqZ4gFnp1BX7T4CEg5Q7UTY=;
 b=Kuhk4lNCV3W6aTaEY+YTygYej6eiC8bIRJMaeAkjT02vxUrI9J0U5AwK39nlcJISNR
 U9pdA9jZCWn8T2mwg8LQKdRKukdMCiPzj0Zyww6ST3oeLKL4WobT8VqjtBIiny+Yf0sf
 HYPjtCE7Ocn1AtCTI35NpYhmfmMTVlUHJqsI0deSw8pUuDCsVlZGQArRyU9etUojMBgr
 LOVn1CfoH2Or1BXZrr/wnkYUuhLI6t3UMIQTMiUHlw6IrpMs2qLzLS0hnGaWIz2yHIhF
 MiJwIxqr1/gQmcpTvyL/Gg0Ayd0yFpIednEGUQuIo6gKnNi1UrjDsRIdaEj0+TNuCcB4
 9f8A==
X-Forwarded-Encrypted: i=1;
 AL+hErHJyGR545rHjtreA+Spo6mXvpHykC+gvBu5UgKPBIXVOrbn2du+NivhxnzxYCskAXGv547lTZo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z84vyOKPqPX0Z80I181XJaDvaniTaD2SYa/LtG6SgF7mwWzZugl
 xgBYK26stXteJPr/+Cma/apGT4BdAc37kjf9n1+YLApClko5cJ0PSRp9
X-Gm-Gg: AZFdTZeuHWQblhz7jwNKvv8fU77Ba+Yol7ebR3w/ons4kvt0/uH1Mug9BTDngQiEn4i
 dSczRYwF9n4WERqw6J8/0ECPszYwYcRjsUXQAiA6CZ8lIYlf0a5wOj7jK7qK0xf+3pzaXKl5w2t
 jvv+8Zi3tq5D7yKaM9/RtWPXIhEQOs96wZ8lURhM/QSyQJ6kvyXKtEcNXF4Iy6utWiyZc6vLvdO
 xM0/J+ZrBBDD6udmS36aqgIyrlvBVwX+6FC/URLqlkSCtLqqVTLxLZFY72GG3KvHG3DeLtWWBe0
 K58OoBmSsuMamSn4CKh7be1hWz/tMYb+BZtPt4dDr/Lc9Nql+6RRoGOlzrMvqXAd2Mgz/drtm5d
 2wJ+ZyrCrPf2j3XPrqk31whHOsB8tu+BIEWMaaKtfVaQ8Y/lDvkU40MYHjHCOd0RJrQSDkrf1gg
 C8Pj3md+y9fvzU/z/dEUdIA+PYdm12Z4mY12I/OjtmpDRcaLI8MIXy7CClWxhxIhC2x8rsWguG9
 nSN3l1kBZX/uAqL3atbf79L3mpBN+rEA5ElRdww/tYb7JVUREPMahJ8O/ch9lfs5TtXsW75StEB
 t0YKUJxLD6MlFPV/0PZq9B/7BjPLVSchNbeJKQye2qzLVgVAOK6aUQXBrNxm79wfGFFrrWu/as8
 nKrQG9nAksT+sWXZG9afH5bwLOL96Ns2HeT5PCJvv7ZpndYy0Fut6mQkEpWPcVhJxQDdVUYQckl
 Kx8frjDl/Tx+MqvPeFwgX/SrufrnImXlC27qh6bEExWwCbfdzcP7sjaJbFTI8ER0m0V5RPiLBUA
 WY=
X-Received: by 2002:a05:6820:1355:b0:71a:f228:3230 with SMTP id
 006d021491bc7-71bf208b3c5mr5937435eaf.38.1796561016319; 
 Sun, 06 Dec 2026 04:43:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:17 -0700
Subject: [PATCH 20/29] mtd: nand: sunxi: finish scanning chips before
 registering MTDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-20-0b50b0d379ec@gmail.com>
References: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
In-Reply-To: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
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

