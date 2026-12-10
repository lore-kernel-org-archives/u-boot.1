Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BB4606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CwIQCrWf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9bvXA9l
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 32BF6812C9;
	Thu, 10 Dec 2026 23:09:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fSixG6Zmkjlg; Thu, 10 Dec 2026 23:09:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7E156812F5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944158;
	b=mgUihU5DIA1xhVSFxutv/BxBtb9M4svoEqWishqJyIM2PFo2g/l8Z35b3Sp3YwzT+HY/
	 I8RRVl0qHmTsG+Bi94ju6v4e7wWYqoYlbxdow41yrz7uON2YuQCu7hIqBGANlw5Fy1fSx
	 2LTUMzBVqWSYTXY0rozYiyhX3sI30FQz0d+7DyIRUIsJ6qnN/Rujf9HYOozQzYAWiiT6P
	 kZBvYYMbY4BaFcmJCWZcZ0uDwxeVvUlxDA7NO2pG78OF3N8jNQAw67Sxhme62OBZs3SVh
	 7VVTI3r9t+KU6iGz2haMhnCPEf/2rTSJ/UiYOI2YT+kQaaASnL57JL2Ntwa6K8WIVmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944158;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9kh1c4807QnWwZZWKNvXF4cIvC0gmoj4KnQpjl8gH7k=;
	b=mi3swz+Klqg0KxkgPoGySDBnPY5JOa+OdfUH1feM2AUaeJKyUraPPsuI7022py1dH9Dl
	 rZPbKQcPscNlrmFnTmcPmeTordZdUv74zNoBZSwhJl3FlG4mVADEjMMNG2OVdmVV102Sv
	 5GbTdjWMZjWRV3iNr2Al9MO/8c+8T+1Sz6IBiZ9a5J0izavDuUurANIpktqNcJfjiS3pm
	 r5OLrGoyCHpDFYGGsicAhUBMaaF8gBS+O1iSvYVnjJtNf2KwbAkBjVaQHaq4PVSDw1L6t
	 fHv+jGCyA/jxkjwOfT4IGw7wXDQyXzEAVU0zrTN5lqvgsMBPlgDkxjwmo6Oi+ThwEoQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944158;
	bh=9kh1c4807QnWwZZWKNvXF4cIvC0gmoj4KnQpjl8gH7k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CwIQCrWfGj2LBfEUgebwensKwbA79EelLfaPPh90tRYXec0in5uA3Bb4OEvi1AoJs
	 rKEsHMN3V8HlgSokusbyf9fw5vREJohYB5+9mkdmaN99iH4kbbiw4IUpiiVzQDp27e
	 QvlSat30PUV1kyRUOdMIB7TUaecRSj8LrI/rtogJoP5K+vVhY/UPnagg5ra8a70D+r
	 ToctRq7g8JKghVaB7T2NK8//sbgukHiIwB71eHfJZQEz8mG7pD2QwVZFyxKxqsmlGk
	 B5VlUyG137PS0o28zkPbfibZG6CiA8DU5rU1z5l22E0l+cTBDxhZsfGMt7jqscflX7
	 ruQGFu7ZFb25w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7E156812F5;
	Thu, 10 Dec 2026 23:09:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 63F76317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6189340658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TYxlX-1JoisL for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5CB4F40149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::230"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::230; helo=mail-oi1-x230.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=B9bvXA9l
Received: from mail-oi1-x230.google.com (mail-oi1-x230.google.com
 [IPv6:2607:f8b0:4864:20::230])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5CB4F40149
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:13 +0000 (UTC)
Received: by mail-oi1-x230.google.com with SMTP id
 5614622812f47-4d198f1a591so93556b6e.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944153; x=1797548953;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9kh1c4807QnWwZZWKNvXF4cIvC0gmoj4KnQpjl8gH7k=;
 b=B9bvXA9l9Rj58ItFhZYSZMX1hKxtuyYcF46/lFMVN2QT7PQdNdE8X0hcCaYwnzncC+
 hOCaVLSFgBxaiA8bMsWEtFZqkwOaQR9TFcEEQs+Vgfy+FnmmIfkjfQYP2sMGfl44ioVM
 gBwNjm2Xpy/Oi3wWQINjiiBebC2VpZYlr8ag1cKqnZ27Qm//RMQiEgweioGlQqUe6Xcr
 eYOR9OILxUQi7yQm2TJV+E2yHmqyRDV7bugd31TaWGv7gLKwpYYON47ul7TJAxJ6tu79
 I7X4RKrq1fWo49H53CIvVmbHuMY6xjLsSeK9Cyj2WuN0+rIMH1RI4GmA0X2rKrIh3YXi
 iJWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944153; x=1797548953;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9kh1c4807QnWwZZWKNvXF4cIvC0gmoj4KnQpjl8gH7k=;
 b=kOBTM0oNfCGrZ/usFKVmZEJBVdM+Kia1bzDldCOhKrZ6CeNxDMrmctdR6yuPjPYvKE
 3CnQh7bN1bLbdbKADBBY14A3wjo+30yJOISF6hRXdpYU7dntcxrFhZiroOWVWJLFqmzI
 eSXBp5aYNk1snpMDEnIz2CNiEE7FAa4spNdg7Hjd2LqbnADgeJziyK/u2Yfk9hGGvR7b
 +XnM+UrIPmcPxxz3o3CUbMrkXIhuiLy1WtYQJNbyqV/9hSex7qwNd3H9O0t6dKwPK5qW
 NuQ0gGwoN0vLVDFpV7xs7xW2JoQGEogcodXP25xH12Bq8ZnrV3rPoTq4x2ReajUE3nFt
 u5pg==
X-Forwarded-Encrypted: i=1;
 AL+hErHMPLBt9QauPyCQG7UTJLcwnxYcpOmdMgUUj1AW+RHHfgVl6+eaPP8NF6xd3sx58NkLMKs/rGQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/Xct2AYDOxjt9WhG5HR85ibh54NE64t/vVZfJwdLISSZh4isPI
 VDR8L7rCpLI65ABzf1xZ/c60xcJUHKdc1z+Oh90Xe2M+UXlkDEFTf73M
X-Gm-Gg: AZFdTZdVLVkQrZKk81q6jRkky6hREzpC1TVNwNTudFoYUfP4rB4o7BfYXU2L9c2XHeP
 HtSB7C+IgiyigP02mWeET+Vo+6I1frXvcm+U+st66BNvfcWbWFL+DcSrm9KmC0kmenZhKWmn5+4
 hTp9GOV44qFlnFrTvuDOnz1VjLgM62/9LEg3IH6MDw69SzegjPrCpENVaMI+Z0VoX4oMXR57djT
 ILHUHsPcheQr5ibrCxI53dUsXkgMNxN3Jlssg4YRef2T85hX4ThjopFXO7qA0M1L/OVSJk+Oi2n
 JmHufHJGGa0G+iOWJyq5RgGJ7zohOId/opyz3SUtEDhGA5qDlTscRw9CUy5fNVeeqJ+XWWxeTyS
 nfOhl1WLh9PX89RH/ALhI7UWF7dnBbRjYKpGRPUHqlUNECUOH0xp6rby7RVp6MAv4EkQ6fcLNqg
 uvxoVkId2U8nQL3km6emGRabVG7sbr9X1rl8ncC/VpQfgJpKgdeO8lYC1LeGl5Ykeoj0moHFNU0
 6jwEDG47gYatMWrU1OFl6x/gNlF+gquMSxDhdCyCIkjFO8qAjtm9TIm2O7xGK6KgI8HnvE/qY+l
 0UHkiBhOnNRMre7tCeUjYtR8h/srmvFodoMEoSYlqnmcwwVt6fj9l13j8g+5CIQjl6/RbuWY0UZ
 u7G6l1nKI3xdldSs7Ppm6sgwW5GzgYVWnWm8+rt03TJRhV/HFkOvCVIfL6REJhQfv3cp+fNvv2x
 QB1UWUHRQZ9ss5Tck/gEmWHbbjnZsUUKbD2zCmq2qI22+l+1Wat3AzejzxCmcZ/mSdOcD3KtYI7
 Y0=
X-Received: by 2002:a05:6808:1782:b0:55c:928:69d1 with SMTP id
 5614622812f47-57fc62f3f20mr991833b6e.56.1796944152906; 
 Thu, 10 Dec 2026 15:09:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:03 -0700
Subject: [PATCH v2 01/29] mtd: rawnand: sunxi: group the controller timing
 tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-1-d1da81f81c67@gmail.com>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the existing tWB and tRHW lookup tables into the controller
capability data. Both compatibles select the same tables for now, so
the clock and register values stay unchanged.

Link: https://git.kernel.org/linus/9f2e033754c6c023150f184b4e72bbcc5d6eea13
Reviewed-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 23 ++++++++++++++++++-----
 drivers/mtd/nand/raw/sunxi_nand.h |  2 ++
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 49748fddf80..1705441e570 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1249,8 +1249,18 @@ static int sunxi_nfc_hw_syndrome_ecc_write_page(struct mtd_info *mtd,
 	return 0;
 }
 
-static const s32 tWB_lut[] = {6, 12, 16, 20};
-static const s32 tRHW_lut[] = {4, 8, 12, 20};
+#define SUNXI_NFC_TIMING_STEPS 4
+
+/* Internal NDFC clock cycles for timing field values 0 to 3. */
+struct sunxi_nfc_timings {
+	s32 tWB[SUNXI_NFC_TIMING_STEPS];
+	s32 tRHW[SUNXI_NFC_TIMING_STEPS];
+};
+
+static const struct sunxi_nfc_timings sun4i_a10_nfc_timings = {
+	.tWB = { 6, 12, 16, 20 },
+	.tRHW = { 4, 8, 12, 20 },
+};
 
 static int _sunxi_nand_lookup_timing(const s32 *lut, int lut_size, u32 duration,
 		u32 clk_period)
@@ -1274,6 +1284,7 @@ static int sunxi_nand_chip_set_timings(struct sunxi_nfc *nfc,
 				       struct sunxi_nand_chip *chip,
 				       const struct nand_sdr_timings *timings)
 {
+	const struct sunxi_nfc_timings *nfc_timings = nfc->caps->timings;
 	u32 min_clk_period = 0;
 	s32 tWB, tADL, tWHR, tRHW, tCAD;
 
@@ -1338,8 +1349,8 @@ static int sunxi_nand_chip_set_timings(struct sunxi_nfc *nfc,
 		min_clk_period = DIV_ROUND_UP(timings->tWC_min, 2);
 
 	/* T16 - T19 + tCAD */
-	tWB  = sunxi_nand_lookup_timing(tWB_lut, timings->tWB_max,
-					min_clk_period);
+	tWB = sunxi_nand_lookup_timing(nfc_timings->tWB, timings->tWB_max,
+				       min_clk_period);
 	if (tWB < 0) {
 		dev_err(nfc->dev, "unsupported tWB\n");
 		return tWB;
@@ -1357,7 +1368,7 @@ static int sunxi_nand_chip_set_timings(struct sunxi_nfc *nfc,
 		return -EINVAL;
 	}
 
-	tRHW = sunxi_nand_lookup_timing(tRHW_lut, timings->tRHW_min,
+	tRHW = sunxi_nand_lookup_timing(nfc_timings->tRHW, timings->tRHW_min,
 					min_clk_period);
 	if (tRHW < 0) {
 		dev_err(nfc->dev, "unsupported tRHW\n");
@@ -1944,6 +1955,7 @@ static const u8 sunxi_user_data_len_h6[] = {
 };
 
 static const struct sunxi_nfc_caps sunxi_nfc_a10_caps = {
+	.timings = &sun4i_a10_nfc_timings,
 	.has_ecc_block_512 = true,
 	.nstrengths = ARRAY_SIZE(sunxi_ecc_strengths_a10),
 	.ecc_strengths = sunxi_ecc_strengths_a10,
@@ -1959,6 +1971,7 @@ static const struct sunxi_nfc_caps sunxi_nfc_a10_caps = {
 };
 
 static const struct sunxi_nfc_caps sunxi_nfc_h616_caps = {
+	.timings = &sun4i_a10_nfc_timings,
 	.nstrengths = ARRAY_SIZE(sunxi_ecc_strengths_h6),
 	.ecc_strengths = sunxi_ecc_strengths_h6,
 	.reg_ecc_err_cnt = NFC_REG_H6_ECC_ERR_CNT,
diff --git a/drivers/mtd/nand/raw/sunxi_nand.h b/drivers/mtd/nand/raw/sunxi_nand.h
index 1b2c514852d..ad696e8cf1c 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.h
+++ b/drivers/mtd/nand/raw/sunxi_nand.h
@@ -185,6 +185,7 @@
  * NAND Controller capabilities structure: stores NAND controller capabilities
  * for distinction between compatible strings.
  *
+ * @timings:		Controller-specific timing characteristics
  * @has_ecc_block_512:	If the ECC can handle 512B or only 1024B chuncks
  * @nstrengths:		Number of element of ECC strengths array
  * @ecc_strengths:	available ECC strengths array
@@ -207,6 +208,7 @@
  *			number of user data registers
  */
 struct sunxi_nfc_caps {
+	const struct sunxi_nfc_timings *timings;
 	bool has_ecc_block_512;
 	unsigned int nstrengths;
 	const u8 *ecc_strengths;

-- 
2.53.0

