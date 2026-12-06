Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA2C606A321
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=W5KqCY+E;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2akJYdM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6FF1E80D98;
	Sun,  6 Dec 2026 12:43:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5s9Z1Herycgf; Sun,  6 Dec 2026 12:43:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7F9D780D9D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796560994;
	b=TVRBPEf1EjQHy//z5f7TlhrNiLZotz1D8VeslFxA3PcLXGKnzA47LzFs+SFKCfh/KM59
	 esXBTXCJlcI66Hw5AgeZxppzIolinn+X5awsBfIDdsQgdqA1u6KFnEAiFpqOn1a2s5wmD
	 9uW0x29s69hXrhh4ScFyX0Z0C90GH+54xvzIX3HjNoBryLEinA4KyAz/9qzAAx2jbPYKI
	 k/uEKjmMxWzZwjLdWi5TOHxNhCpkcYr/HPfUk8p2JtPlEaLuNz3SqcVT3lvBllzngN45/
	 yXjJut37OilHELByedP53T5Y3O2/hHiZrF7KSn39lQSa/Cw826MFT8ZLXlainSJnNmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796560994;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=X5raHxFXq2QG5KVFPWVdWL7Nl7bjeh1cGKtw1W01u44=;
	b=L4YiOnWubW+myJZ6wG+T5DwEFVTqPzhRxOBud6Ye0A8nkMCVYEcUCiuhnjuSNKke8MZQ
	 4qmJ4Q//qgY3qqU/rsdveqW5xrEdXav/w3+D3jiDW4TE1I47143LsGfnPmrLGh/E1MOHY
	 SqFLEl+F+J8mgQpnTEPep1SQbwXFphmb3la5Nli9r6Rf6qAUpn5wu3p+WfDczdAugVVoz
	 7sXKyXekRquuMZ5d/R15ZPkGGXeACSRHJGSud2aaH/EcFnKONZVoDtv3miYkBgGrI0daJ
	 LT8GQVH3SY+RyT6GAWlW0OP/ahFqSFrUbItMrjliZxdHe4Cn4KP8ra3md3r4Fpo4Wag==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796560994;
	bh=X5raHxFXq2QG5KVFPWVdWL7Nl7bjeh1cGKtw1W01u44=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W5KqCY+EJIE4PfD6tnbGqAXHP+x3vcL1U04BcaEDY5O9Fer3f9cyEkXSXLEcK3vsn
	 /lx2SmrQx6xQlWUBby9TXxJhG6TJmGS4F8unuVGYaZSYRk2HgQyzc72GZYVMDDGlIE
	 jHC0mV+VLZpFdECF1yfXCDykGKII9JIPp1o04a6vrmsKxYDyAUMN1VwZ+/bYFrrGN1
	 MwBXZZo+4whTHXOGivA6G22DJ+jMuGHOmh9byYtstMfpMMwMdJdYW0Da2ITH0Uwpdy
	 RU/IJVdfJHwHJmt2kqYn/ZZHaIUlOiX1QLhvNZTBZ99uypzU334b1oiVRo3vqnM3bR
	 U+VOMw4zqzhAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7F9D780D9D;
	Sun,  6 Dec 2026 12:43:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 98119325
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 85C8D6061F
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f7wabX2tReTA for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 617276061C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=i2akJYdM
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 617276061C
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:10 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-70b875f6f13so2087210eaf.0
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796560989; x=1797165789;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X5raHxFXq2QG5KVFPWVdWL7Nl7bjeh1cGKtw1W01u44=;
 b=i2akJYdMy/rrX1H+PM7u/zWV0yBQtBsyts/JHqBgZXOq2FnA1lZKmwfz7aRdiOKFvB
 kLaB5e6RP4Qt2DJYJjBJXzRmvr6cOhSrguv8f1ICsgLL9zW8+Um+jrfmxKzz0Z8PanAO
 tz6K9wIdrKvFnzOKyHYL8qIc176ic8AAhRxvQxUJklrsWN9Q9ocYQF1NX8S0eoht4j2m
 4DFYVAaPFxJv5qrSsuXCIdzpPDxaE/7eDIw5kkU7nxLuIVzcHL/lZo5TdICo44K183mF
 acSgs3I1UmeXF9z9I0X6jgv2XfzivkdtMaUVMuSB/yMyho2Czi00BJjCDa1U04kMkyPI
 NkdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796560989; x=1797165789;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=X5raHxFXq2QG5KVFPWVdWL7Nl7bjeh1cGKtw1W01u44=;
 b=MDLW0NkYbrq+M0WmrtI2P286tpOkoUwDZl/rQ0HOGQChUJHNZHAcHmCLuOySqHcoua
 xTz0Ws0+AHCT+Glvsb447lgTWeWDTIptzgsWyaVU9aHbjPY/SHDu57jcmvrSS6/FhWT6
 jdYHFLk7qjZ4EleEmP/dPz5eE3uMsXb559JBSC/ugc0pMPTU6JrKeT6ARVZ9tKSGQB1+
 AK6oXTtuPQsJoyA2tTIhPiusSflBVHJp/beQNi+5dh6ABoDZppkXyJwWPvJPydcpUBJp
 YL6ISvaIFkoF7fASv7eKZ3YmemLZ5d0cDlxgL5nPFRfTp9gFPH+arIFbE8vCbGYKRxx1
 ycHw==
X-Forwarded-Encrypted: i=1;
 AL+hErHZuxdXox8Ju3RGu/eg/JWtRYWLykuCv/H2ItoReJsi2KgDe6b1MxDQgRCdLlqvQO6w0AW2OAw=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9Kwznk5EZXOFYkbrB/1we1ttrnAqbg5ds+imV602l/ZFwqYKDG
 eeAY2WKfAhhJI4FefL7XhrXj6mvujMfNtau8yQ6EXCDc1aXj42pEHXZG
X-Gm-Gg: AZFdTZfIq0HOfmFezMCyJsxbTjmpv6VUrLadE7Kwt/JOTNIwHc3oZaj8kPTi9fuJGWz
 hwLwVed1+qTEnQotlMqEFYAvE7mq/1HSuTEabXbQ4A3+vxYRH3WAsi45MB2kD+nf0HnZGSup/oA
 RxTurNBZX2soXcRFmhZ/2P4pcqcLlgDnd0+NaXHrZSHCtbmb8uWRSSVVv5Y56wqWsZf1mdV4pQW
 os9Z+GhLqeIDJw5HobUXcBWpj1Xje/hQNr6TfzjU+qU1PX6HYpZg2th7UWRGIxNCM0fta1LiAaW
 MfVBP8tLGVsQ9cGwHp6axQgeWnx3nHS+njqqc2Yb/F6Cx5baTOf9uIqRrkiZUEzpmwQ53MopNdC
 OCDj7WoAbyP++vKIjQ9a65o1gfq1oDufpAu/kxsn+ttPtwl+X5UH42L4kOoH7uDagiCtlF4lqLY
 vVltUdxS+Ty4XWqE7201tqoNoDC9aRN5dkkIobgyi4fMzdEHchYUnZB6UrwJg91KapuDvb3N9LV
 9pyWezEQ8aBslYrrljjBBiZzCxt82fHYaES27uQRaqGPPxc9n8S/i/lrnlKZfL5BBxJXs1BFIQj
 05UAsuRaI6oqSvwzLvWnmRG4Z49ofcncKT0K+Z7S5HvTgBOQsv+kzjm2LAP5tCbfQXnEn4TdBzc
 S0OOcZiFPxKCN9bi8SNdBfUS4F0BJ0m1MCViC1h1G+I+um49nxS+2AiGHFhnB51ABnAYnnR36mb
 kIKfzn/4jqGS6fQUQ+8dCFizQJhwjpzkVveaq1ei67NniYEFoQyDT/lQ==
X-Received: by 2002:a05:6820:151a:b0:71a:faf1:737f with SMTP id
 006d021491bc7-71bf1ac3575mr6431072eaf.12.1796560989114; 
 Sun, 06 Dec 2026 04:43:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:42:58 -0700
Subject: [PATCH 01/29] mtd: rawnand: sunxi: group the controller timing tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-1-0b50b0d379ec@gmail.com>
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

