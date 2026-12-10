Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A7E606A32F
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cfo793oo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enXuLGyb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF8B960B78;
	Thu, 10 Dec 2026 23:09:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L1Jkj9IEI83k; Thu, 10 Dec 2026 23:09:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A40A460B79
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944168;
	b=bASXpvdzbzgrNql6OsawvwkbgzqJvQNDgLSUFf7Z9Fs1XHTDoKqERPBiVcnKyn3s6ULn
	 85gNu27vnK6Sl/Bb3/ESRKfQ0VL8MD+FxggSwUzCWXH6r1tn5fSEnkf89J3y3zIPgatJK
	 q2UtYDBfvMC2+uDIeAYGFSCzMunYOO59lWLiy+YODBK+A9DgGfcrERmJFNSJkRj8KJF9V
	 QLUtDMgWbYBmUAgDwbpnRTETJUruuziVqoHbfTGYoY6JHyNyNfrD31NFBHkvdNRbLVhox
	 nB8HPpiszFglcvKumHDVghrTCLncCfFvBz4z6Kh/s/47dveLzq0Wh1tEu/ZhdhTowGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944168;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4uaZG3r8p3WIExNiGQgGiiF9RsUglVzwbigNPBsrG5Q=;
	b=Z2JKDrEOIuCoYGQFud1qKg/WR5MD7RvbQcPkktsbBgOIMETYiHb0wH2pL/f6wQPx0TnG
	 SDJA8D2qMbJOwcSC62mbQKHkAFjn4WCQCkS72sAk9+rfrFJJpp3UgSezyEdZiy8xb+VBy
	 XjWyXUub77VpwhWJFVhwtzUe8AMNfFF6+aS4/LXh6IiC+t8afKD/QAy7vThf+BIrqnfrP
	 iPq/XEpAOajzEEoBBNHFESghsDF7ilA/r65vOT26bYGhHdrFXglZfV55I9QSMumNrIHp2
	 79Dri4NHXtoHKRQRgFXvrVZUshRRvelatn+ToPCcIfg1bPiGGVys/Ah1oQx/Qxyn43g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944168;
	bh=4uaZG3r8p3WIExNiGQgGiiF9RsUglVzwbigNPBsrG5Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cfo793ooItE+fhQZDmhsETLICRzehxjxErGg69RrJzOcr99VWCT7h2gXC8ev+rwLD
	 DcTnbLRZWlLYhzpwF20kxRB3z+wdiqNa1oUhozvLnrxZlvBtIa36HhR9bheAxrWot1
	 gxnGL+KveJj566pnebEHm5tNGUB2vCwmSf6OHWlPMmYKHOZIe5tMu2NtWnpoJJ2NMm
	 U73f2GFwwVkcmsqnxPDcTN2lcEACEt2OtM7lJ4m3iolfLHfLSOhHzcwrRNxGbw3AJ+
	 HVq7cp31pEw1VdvOTDYA9wDJkqqwSVVS8449b2/SzKmXm2lnGBWK5K6ouHggQp3XLm
	 +xHLw6Pj6Plhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A40A460B79;
	Thu, 10 Dec 2026 23:09:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 455F4426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 207F1812E4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6_lfsV6RGew6 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 41904812C9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2d; helo=mail-oa1-x2d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=enXuLGyb
Received: from mail-oa1-x2d.google.com (mail-oa1-x2d.google.com
 [IPv6:2001:4860:4864:20::2d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 41904812C9
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:17 +0000 (UTC)
Received: by mail-oa1-x2d.google.com with SMTP id
 586e51a60fabf-48ed188ee81so119227fac.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944157; x=1797548957;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4uaZG3r8p3WIExNiGQgGiiF9RsUglVzwbigNPBsrG5Q=;
 b=enXuLGyb3+Qz6oFiIkBQpuy+9K5Ld4oyf/uFkYIXVLxq/0wiQ/tVhYnWP20HVXe189
 F65v4U6yan8BDbFZhW57MUnb65OQ4ozY2nfBHFJM8kFKqw6HlKEBvipcz1b84uhkVAgn
 Y0JMmfmipFBmRo0d4KeE9RIHsVh/XyX/67lxtqOG5+2SVvNmShTBWz66qWaSazt2aqrj
 3pSpbbTzxJkuy+WZX2Rw/+PfVliPYEV5zyYY/5XAbiucpcQo+C+rh3XsoG8565U+41iV
 wg2uYFGmtZYImeFFqP+ngc+XNpe9UABe1w+xD0ifuO9csX9ss/jAi253439WhfDlbmx7
 lsJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944157; x=1797548957;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4uaZG3r8p3WIExNiGQgGiiF9RsUglVzwbigNPBsrG5Q=;
 b=ElKbztBwJ7ECZPX9quzA0STH8ivN4ColMMfQwRgZP9HT95B7GqUcYd4kCA73pTtJug
 FLEkI79QmKhfybl5eGZIaF5/2YcHnAotDboXsz64qOAD2LrI4miCfQdkCQeEFSCQe75A
 0BfKFF6RGpG4aAZ5POcOSJH4/MJrNnIEaIRB/aK/GuY6FedYqHRMAMm5/GXQrI43uH+i
 qOCl959RDnX5g4l716DsoD6d0Lci3AbdmX6q+DppzCjth5qgfgoxqEFnUMhD0UA1KsCT
 IKJwqrQwuOnu8SfreSs2y3gE2vPCISjqq79uSeF8z7j57FatbwQmyNeRgBH3olflY64W
 8nOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEFptp461uzUTh+f+r6v2t9LPq+wrH0PlF6ZRrXRs100w/j8GInPfqv6bzLqttA3Rv0heZQNoE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/+nU19YohwmT3WuBadRXuZ3awWu4UafaUEuHp8MVT/AzRlfwAS
 zdu2FvZnflWiAxtlqqPCJAaixuhYnDG8wG+X7ERohY8MwmKkv8W2qeaX
X-Gm-Gg: AZFdTZfZn1+a/OyBWtV1fOwljAZS0+w/NyWBqVwmUWpMfiKgcyZ+Zpb8sSoT25AcooF
 JZwrdowLRiPILWG+uvyeUpS0UYCYiiXKQYqKuqttu2ORfzMMuIMcd5lJN8lpCYEh+s7gED0+ZrF
 Q8qP//oztpdbhF3/zlmByUeFtdGBS9vEzcPxXMMX7J+ThSmeiOAhY5JbWTLRS/5r1HBEqGdGYAx
 ynSMcHvtgpcZiy3HLLKkamvi5XVdeoWZnV2sp9+WMh5TaiTwTrhZaKEHq1zPp7Z6UFE4ZpK9t0L
 LqIWwArsE6C1qrQIcexueoGdWA+5fh3Y/wcLSgIHZAj82QULlMbIpPy69rDOm6ZKJ+jXoDvY3ir
 0DN1N5ob67U8bF2cBu/tqbaQitorL0ODNveyML7QPxO4lfyH5Kyz+UqiD6vp4FKGfV0XuUMKjkQ
 OMhn/WjDYnLyKHf5h3stGfJqS1EREV1WwTSp/e2zyyR64sCkHHEREHDhBjVESZdOlBn5FClGEPB
 IKZf8uOhSbl82GB3BlQIYUM2RtNus9pkpwnsjnPZcni4g3ivNtjSeX5/XGCW8Su7tPnXspLrFdn
 I+7QIkkdOOsRLYyhu3f0HQ6ZCHR3UflLBT7FgW7pGDZeV66bF1plWRiLL6OISBRjCV/IDc32c+a
 mXhwEAiGooOisoMLdTQf920ko2YjiVbAoPGw9a92o1iBIUoF92M0kJsVAJkgOFzOXm5fUb1BJ2T
 K1cNlTy2nC38aTtIXyLQUPB0d3ztwczhFTFcrJwbjCaLi0wqiOJva96I/qkhZZK9soq5yjPJYlt
 pU=
X-Received: by 2002:a05:6808:660f:b0:4e9:69e9:59c3 with SMTP id
 5614622812f47-57fc63d2650mr956671b6e.67.1796944156877; 
 Thu, 10 Dec 2026 15:09:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:06 -0700
Subject: [PATCH v2 04/29] mtd: rawnand: sunxi: validate and maximize ECC
 geometry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-4-d1da81f81c67@gmail.com>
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

From: Richard Genoud <richard.genoud@bootlin.com>

Choose the strongest supported BCH code that fits the requested page
when nand-ecc-maximize is set. Preserve the fixed layout's historical
BBM allowance so U-Boot and Linux select the same on-flash format. On
2 KiB pages with 120 spare bytes this selects BCH28 instead of BCH32.

Check page divisibility, controller step limits and the legacy layout
array sizes before populating them. Use the physical offsets for parity
and preserve the requested correction strength when moving from 512-byte
to 1 KiB ECC steps.

Signed-off-by: Richard Genoud <richard.genoud@bootlin.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 144 ++++++++++++++++++++++++++------------
 1 file changed, 101 insertions(+), 43 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 19443020366..5c26167d8c7 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1460,30 +1460,48 @@ static int sunxi_nand_chip_init_timings(struct sunxi_nfc *nfc,
 	return sunxi_nand_chip_set_timings(nfc, chip, timings);
 }
 
-static int sunxi_nfc_maximize_user_data(struct nand_chip *nand, uint32_t oobsize,
-					int ecc_bytes, int nsectors)
+static int sunxi_nfc_ecc_steps(struct mtd_info *mtd, unsigned int step_size)
+{
+	struct sunxi_nfc *nfc = to_sunxi_nfc(mtd_to_nand(mtd)->controller);
+
+	if (!step_size || mtd->writesize < step_size ||
+	    mtd->writesize % step_size ||
+	    mtd->writesize / step_size > nfc->caps->max_ecc_steps)
+		return -EINVAL;
+
+	return mtd->writesize / step_size;
+}
+
+static int sunxi_nfc_init_user_data(struct nand_chip *nand, u32 oobsize,
+				    int ecc_bytes, int nsectors)
 {
 	struct sunxi_nand_chip *sunxi_nand = to_sunxi_nand(nand);
 	struct sunxi_nfc *nfc = to_sunxi_nfc(nand->controller);
-	const struct sunxi_nfc_caps *c = nfc->caps;
+	const struct sunxi_nfc_caps *caps = nfc->caps;
 	int remaining_bytes = oobsize - (ecc_bytes * nsectors);
 	int i, step;
 
+	if (nsectors <= 0)
+		return -EINVAL;
+
 	sunxi_nand->user_data_bytes = devm_kzalloc(nfc->dev, nsectors,
 						   GFP_KERNEL);
 	if (!sunxi_nand->user_data_bytes)
 		return -ENOMEM;
 
 	for (step = 0; (step < nsectors) && (remaining_bytes > 0); step++) {
-		for (i = 0; i < c->nuser_data_tab; i++) {
-			if (c->user_data_len_tab[i] > remaining_bytes)
+		for (i = 0; i < caps->nuser_data_tab; i++) {
+			if (caps->user_data_len_tab[i] > remaining_bytes)
 				break;
-			sunxi_nand->user_data_bytes[step] = c->user_data_len_tab[i];
+			sunxi_nand->user_data_bytes[step] =
+				caps->user_data_len_tab[i];
 		}
 		remaining_bytes -= sunxi_nand->user_data_bytes[step];
 		if (sunxi_nand->user_data_bytes[step] == 0)
 			break;
 	}
+	if (sunxi_nand->user_data_bytes[0] < USER_DATA_SZ)
+		return -EINVAL;
 
 	return 0;
 }
@@ -1496,11 +1514,51 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 	struct sunxi_nfc *nfc = to_sunxi_nfc(sunxi_nand->nand.controller);
 	struct sunxi_nand_hw_ecc *data;
 	struct nand_ecclayout *layout;
+	const u8 *strengths = nfc->caps->ecc_strengths;
 	unsigned int total_user_data_sz = 0;
 	int nsectors;
 	int ret;
 	int i;
 
+	if (nand->ecc.options & NAND_ECC_MAXIMIZE) {
+		int bytes = mtd->oobsize;
+
+		ecc->size = 1024;
+		nsectors = sunxi_nfc_ecc_steps(mtd, ecc->size);
+		if (nsectors < 0)
+			return nsectors;
+
+		if (!nfc->caps->reg_user_data_len) {
+			/* Preserve the fixed layout's historical two-byte BBM allowance. */
+			bytes -= nsectors * USER_DATA_SZ + 2;
+		} else {
+			/* Reserve the complete user-data word containing the BBM. */
+			bytes -= USER_DATA_SZ;
+		}
+
+		/*
+		 * Once all user data has been subtracted, the rest can be used
+		 * for ECC bytes
+		 */
+		bytes /= nsectors;
+
+		/* and bytes has to be even. */
+		if (bytes % 2)
+			bytes--;
+
+		ecc->strength = bytes * 8 / fls(8 * ecc->size);
+
+		for (i = 0; i < nfc->caps->nstrengths; i++) {
+			if (strengths[i] > ecc->strength)
+				break;
+		}
+
+		if (!i)
+			ecc->strength = 0;
+		else
+			ecc->strength = strengths[i - 1];
+	}
+
 	data = kzalloc(sizeof(*data), GFP_KERNEL);
 	if (!data)
 		return -ENOMEM;
@@ -1543,13 +1601,20 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 	ecc->bytes = ALIGN(ecc->bytes, 2);
 
 	layout = &data->layout;
-	nsectors = mtd->writesize / ecc->size;
+	nsectors = sunxi_nfc_ecc_steps(mtd, ecc->size);
+	if (nsectors < 0) {
+		ret = nsectors;
+		goto err;
+	}
 
-	/* Use the remaining OOB space for user data */
-	if (nfc->caps->reg_user_data_len)
-		sunxi_nfc_maximize_user_data(nand, mtd->oobsize, ecc->bytes,
-					     nsectors);
+	if (nfc->caps->reg_user_data_len) {
+		ret = sunxi_nfc_init_user_data(nand, mtd->oobsize,
+					       ecc->bytes, nsectors);
+		if (ret)
+			goto err;
+	}
 
+	total_user_data_sz = 0;
 	for (i = 0; i < nsectors; i++)
 		total_user_data_sz += sunxi_nfc_user_data_sz(sunxi_nand, i);
 
@@ -1559,6 +1624,11 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 	}
 
 	layout->eccbytes = (ecc->bytes * nsectors);
+	if (layout->eccbytes > ARRAY_SIZE(layout->eccpos) ||
+	    nsectors + 1 > ARRAY_SIZE(layout->oobfree)) {
+		ret = -EINVAL;
+		goto err;
+	}
 
 	ecc->layout = layout;
 	ecc->priv = data;
@@ -1586,7 +1656,7 @@ static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 	struct nand_chip *nand = mtd_to_nand(mtd);
 	struct sunxi_nand_chip *sunxi_nand = to_sunxi_nand(nand);
 	struct nand_ecclayout *layout;
-	unsigned int total_user_data_sz = 0;
+	unsigned int off = 0, nfree = 0;
 	int nsectors;
 	int i, j;
 	int ret;
@@ -1603,38 +1673,23 @@ static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 	nsectors = mtd->writesize / ecc->size;
 
 	for (i = 0; i < nsectors; i++) {
-		if (i) {
-			layout->oobfree[i].offset =
-				layout->oobfree[i - 1].offset +
-				layout->oobfree[i - 1].length +
-				ecc->bytes;
-			layout->oobfree[i].length = sunxi_nfc_user_data_sz(sunxi_nand, i);
-		} else {
-			/*
-			 * The first 2 bytes are used for BB markers, hence we
-			 * only have user_data_len(0) - 2 bytes available in the
-			 * first user data section.
-			 */
-			layout->oobfree[i].length = sunxi_nfc_user_data_sz(sunxi_nand, i) - 2;
-			layout->oobfree[i].offset = 2;
-		}
+		unsigned int user_data_sz = sunxi_nfc_user_data_sz(sunxi_nand, i);
+		unsigned int bbm = i ? 0 : 2;
 
+		/* A zero-length entry terminates the legacy free-section array. */
+		if (user_data_sz > bbm) {
+			layout->oobfree[nfree].offset = off + bbm;
+			layout->oobfree[nfree++].length = user_data_sz - bbm;
+		}
+		off += user_data_sz;
 		for (j = 0; j < ecc->bytes; j++)
-			layout->eccpos[(ecc->bytes * i) + j] =
-					layout->oobfree[i].offset +
-					layout->oobfree[i].length + j;
+			layout->eccpos[ecc->bytes * i + j] = off + j;
+		off += ecc->bytes;
 	}
 
-	for (i = 0; i < nsectors; i++)
-		total_user_data_sz += sunxi_nfc_user_data_sz(sunxi_nand, i);
-
-	if (mtd->oobsize > ecc->bytes * nsectors + total_user_data_sz) {
-		layout->oobfree[nsectors].offset =
-				layout->oobfree[nsectors - 1].offset +
-				layout->oobfree[nsectors - 1].length +
-				ecc->bytes;
-		layout->oobfree[nsectors].length = mtd->oobsize -
-				(ecc->bytes * nsectors + total_user_data_sz);
+	if (mtd->oobsize > off) {
+		layout->oobfree[nfree].offset = off;
+		layout->oobfree[nfree].length = mtd->oobsize - off;
 	}
 
 	return 0;
@@ -1653,6 +1708,9 @@ static int sunxi_nand_hw_syndrome_ecc_ctrl_init(struct mtd_info *mtd,
 	ret = sunxi_nand_hw_common_ecc_ctrl_init(mtd, ecc);
 	if (ret)
 		return ret;
+	nsectors = sunxi_nfc_ecc_steps(mtd, ecc->size);
+	if (nsectors < 0)
+		return nsectors;
 
 	for (i = 0; i < nsectors; i++)
 		if (sunxi_nfc_user_data_sz(sunxi_nand, i) !=
@@ -1665,8 +1723,6 @@ static int sunxi_nand_hw_syndrome_ecc_ctrl_init(struct mtd_info *mtd,
 	ecc->write_page = sunxi_nfc_hw_syndrome_ecc_write_page;
 
 	layout = ecc->layout;
-	nsectors = mtd->writesize / ecc->size;
-
 	for (i = 0; i < (ecc->bytes * nsectors); i++)
 		layout->eccpos[i] = i;
 
@@ -1708,8 +1764,10 @@ static int sunxi_nand_ecc_init(struct mtd_info *mtd, struct nand_ecc_ctrl *ecc)
 		return -EINVAL;
 
 	/* If 512B ECC is not supported, switch to 1024 */
-	if (ecc->size == 512 && !nfc->caps->has_ecc_block_512)
+	if (ecc->size == 512 && !nfc->caps->has_ecc_block_512) {
 		ecc->size = 1024;
+		ecc->strength *= 2;
+	}
 
 	switch (ecc->mode) {
 	case NAND_ECC_SOFT_BCH:

-- 
2.53.0

