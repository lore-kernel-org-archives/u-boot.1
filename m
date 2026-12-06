Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4A0606A68A
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=du/zatwP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aF2Y+nUA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 767D740710;
	Sun,  6 Dec 2026 12:43:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZOBOdJE1kCCE; Sun,  6 Dec 2026 12:43:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3971C4070A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796560999;
	b=oSCulnvjIx/uFbBQ+V6ME1oRYcFMkMf4Eqj0SxAC8KiQgfFHVv5Gw8Fal0WIggEqu4AG
	 lgDOC3H/UIxHXjE5kI5O9dxKFNB1bKhQXBA/HqJ7rLcIai2HvHjvzPBnqTUGVzNnH0XMU
	 98U+vEx7GYUnu7LEv7DmXjay/Y6vI5HUhD5qCJ/5HewL1kl7b2B4edsBszg0wuoS14I/O
	 nVzZQHHyKzlIEOXeY0wyN1C7+DaCbCFPzsGFylX5pBUJW4TIMiiLaP+Kh7M0ItbFzBSak
	 u/6acfRIMx9HHyTuxKZAWsOy6fuvqmVKd2fiWTGD/5lmrKDy70sgJ2xJrp50XyRayKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796560999;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EgCqxpxS4vwn8HaAbQqVTL4Vx+DVKJVg8e3vaVjfTsM=;
	b=X+nyEMgQS3v1w5roOcbyBPQ6saG64aLOZiGpSSLupzOW6o3LVXNhBprPBzBGMVe1c2Yq
	 d1JVSeFAV6ih//bUHjCgeUFivD2ncZYsNZhQHyZ/WujWCzN6o0/dBdnhnS0Rd+NiXVlDE
	 SyE5LkKpBZ631IVeab5/hw41VKmNUEFxDYQVuG7Ihd3rqGDaiPy2lJVrgFnW1LzYUd+Ea
	 Nxz3nSpD0mg0IB9qh/jEg+gdIjLPE3TxgJ4YJf45RScko0zoOvDKUF4KJfKBiCLFPnGQ0
	 cQ5KC1XLSMbcBzYkzUpHHtsO93gaA+Sq5O2k6utYSfgjICx8fal7UxsUAdIfZDlk+7Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aF2Y+nUA;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796560999;
	bh=EgCqxpxS4vwn8HaAbQqVTL4Vx+DVKJVg8e3vaVjfTsM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=du/zatwPYDekb+qIuIlrGMKw/3TcRMrZYCwCiZmfg8oqwogFe9GLsAWNrAqYkyoOK
	 FrEhAWkzkkG8xP9gxrmipD+6Zw0Inq3GKew4AdBu4XIfaD4v3ZAuq61K94lggQxlBh
	 tegX8lIZ25t9oZTCaOkitVPhlloaTV149a8fDe6AtFyZxLxtel+2VnO+SfoT5SuAd2
	 hRzg9GVVFkIUsdXYKKx56+ubkpQ8zuRBZFSlg3GbF0v6OZc8zStO1IcJ6IE5z54SXF
	 VTLIur+ydGogFGy8MWqmTFTVGnnHIdMtY8gCFJk17wKw4joByFMlmuNDMdfU/hScc9
	 opDggkf8hP2Yg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3971C4070A;
	Sun,  6 Dec 2026 12:43:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 33ECB36A
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E39AC406D7
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IonHYBysQo_h for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 89285406D6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=aF2Y+nUA
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 89285406D6
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:13 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-71b7b706946so1016004eaf.3
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796560992; x=1797165792;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EgCqxpxS4vwn8HaAbQqVTL4Vx+DVKJVg8e3vaVjfTsM=;
 b=aF2Y+nUAaopY2AzGxh40y4F6x2/FDvB4ES1WiIahg2ASRc2W7XDPLoO0sLptbwj+EX
 hy8nJEpCOJP+2bdMRQJGl93E9uSVtIoNUSlJjsotMX/g4gjx2A0P30NBHqgToXmQTiZX
 /FLLjU7tiYKy/9AQFh8Az3542HpTy+1/rd4dTI5bT6iko+AENV0CvcJvlbYOJFw01f/y
 PzYculWP/XvA9z+g2HiMJ1dXZUirLgLzw42ecFT1HECZisNag7R6HB2AMBSr8KZTyYxH
 biRvKSH/JdZS5Caf3hG/SE07Vy6fAIiwFtecjQG0AesfrT/x9z6t9Eo1681INuPmndZ3
 R9TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796560992; x=1797165792;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EgCqxpxS4vwn8HaAbQqVTL4Vx+DVKJVg8e3vaVjfTsM=;
 b=nV/AlAsjQ2pxU8DSHyf1G9ovLnocMUAI427+5KnhlrqoU8xVDQXez4yVsUtv4mossi
 RWsPsEgb7FJimx53Qo94yHtzbK8nwLNm1vMuqhqhnmoh5TXq3iqUGhrxMg59J6K9mh6E
 +6SdjlKPy1hrfM6Pgwy1oaObxsJdxm3iY0XcmJ6DXMRZdP/hsEKW+YBTZRnjTKfDfg1H
 sIdf4evOdQ0ngemtWHDkEHv+wCpNO8PDYMPJ2rlJ7jKlXAUDiGVGD9xyS7CRq4DNizVB
 Z7drHZU6FoDc16vviUPJPItsLxRm464YH7lW0g5CoIXlqYHu/wQfLd8SVfnubu2X723t
 F5Kw==
X-Forwarded-Encrypted: i=1;
 AL+hErGBbSJBw3V95CkzFpTdgUVfJ4RBLWvfPlo2C+xSt5QPr23TB13ZG25koQujJqA/8vQvw5Vfj4Q=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/cZi2Bbv2ygnsEj4BbrGzUEKglffqqZn1tj/q89nmil6g/EQRV
 JEZJzhWwlEJRRbF6qPL0nsIAhM8g5PJMOlnVJbAKEeYWJsh6IHCYx1MF
X-Gm-Gg: AZFdTZdb3i+5wCjMBVl4152avsPV7fjsBD36UqdvanxIoKiJPkPSiHh+SeRXhNV4rLI
 YeEOdQCCEc1CFxm+aGxE+vc5NVxs3/0HMOHYwYQRMPXgCkPpKMuj+eGPuiGbEqRGnLn6mpCml3R
 oZOlcMnuX2TegI64d9wnOlOWZdupah8sZ2H1E3aa2YEi+BZcE4bG4boWqAEa64gHDG5yBiXYm/M
 R8/OsGvEwvy+v2x0wpBLCVx0L2bv0CyIQKpuyHXwZfW/TmJUZvu0qrYmdjzTjb8CzbJSAkZneT/
 PlsRVGmZxd3gldh7eIjsv9oRL6RWus9x3F/71/iOmDomgjsyA2LjN3QEn3BIeLJfH1FSbSP2t8c
 B81jr0usERfHTPu3p0WN5LS70utPKzv+czBz2oB0kSWMQNq+a1DZ+1C1m2hIT4TFWxh6N3IqUbh
 dmw+hWVnsMJAFioJpKOF/AowGqKknfrFwMZodGaifcqBj5Vrl4XxmBEn5PqcWIxVn2TRZJ+lb8A
 Nts8UAtn+irVmHaJpKX/R9PhaZIFw5Q+/739WbvebqAwdP3hqHAVzIWgxAAbKSSAL/xjTQ/vmrY
 MJy9PYY5f3rs6goPz8roIjsYP4imtCJBwIhm3t2hjWwLXFJAzJbMgacHaKQFW9Pt6kehsMEJxOz
 yvwr8mNbaHozJmvOg0L2hfZJMf/ZIRR+XRK4JMnQb96jvlrmEiWk5H1mQGLIE18nKE2+OuO53+T
 r1piAzlVuh5BXH5qj5HlapYxhlzQfN2niNic6XPwYbrF/9ElJzt96sOVc=
X-Received: by 2002:a05:6820:3503:20b0:71a:e5a4:1880 with SMTP id
 006d021491bc7-71bf20a64f3mr3923205eaf.84.1796560992051; 
 Sun, 06 Dec 2026 04:43:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:00 -0700
Subject: [PATCH 03/29] mtd: rawnand: sunxi: fix H6/H616 controller timings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-3-0b50b0d379ec@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On H6/H616, an A10 delay encoding of zero for tADL or tWHR programs no
delay, even when the NAND requires one. The clock calculation also
treats command and address setup and hold as one internal clock,
although T1-T4, T7 and T11 take two.

Select the H616 delay tables and setup-cycle count from the controller
capabilities. Check the read access time before using the faster clock:
without EDO the controller samples after one clock. For example, ONFI
mode 3 permits a 15 ns half-cycle but data need not be valid until
20 ns after RE# falls.

Fixes: f163da5e6d26 ("mtd: rawnand: sunxi: add support for H6/H616 nand controller")
Link: https://git.kernel.org/linus/15a3cbce32994141252bb4ecfe3ff3a5d22d0b4f
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 52 +++++++++++++++++++--------------------
 1 file changed, 26 insertions(+), 26 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index baea6dd2c41..19443020366 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1253,6 +1253,8 @@ static int sunxi_nfc_hw_syndrome_ecc_write_page(struct mtd_info *mtd,
 
 /* Internal NDFC clock cycles for timing field values 0 to 3. */
 struct sunxi_nfc_timings {
+	/* Internal clock cycles for T1-T4, T7 and T11. */
+	u8 setup_cycles;
 	s32 tWB[SUNXI_NFC_TIMING_STEPS];
 	s32 tADL[SUNXI_NFC_TIMING_STEPS];
 	s32 tWHR[SUNXI_NFC_TIMING_STEPS];
@@ -1260,12 +1262,21 @@ struct sunxi_nfc_timings {
 };
 
 static const struct sunxi_nfc_timings sun4i_a10_nfc_timings = {
+	.setup_cycles = 1,
 	.tWB = { 6, 12, 16, 20 },
 	.tADL = { 7, 15, 23, 31 },
 	.tWHR = { 7, 15, 23, 31 },
 	.tRHW = { 4, 8, 12, 20 },
 };
 
+static const struct sunxi_nfc_timings sun50i_h616_nfc_timings = {
+	.setup_cycles = 2,
+	.tWB = { 28, 44, 60, 76 },
+	.tADL = { 0, 12, 28, 44 },
+	.tWHR = { 0, 12, 28, 44 },
+	.tRHW = { 8, 24, 40, 56 },
+};
+
 static int _sunxi_nand_lookup_timing(const s32 *lut, int lut_size, u32 duration,
 		u32 clk_period)
 {
@@ -1290,24 +1301,17 @@ static int sunxi_nand_chip_set_timings(struct sunxi_nfc *nfc,
 {
 	const struct sunxi_nfc_timings *nfc_timings = nfc->caps->timings;
 	const unsigned int last = SUNXI_NFC_TIMING_STEPS - 1;
-	u32 min_clk_period = 0;
+	bool edo = timings->tRC_min < 30000;
+	u32 min_clk_period;
 	s32 tWB, tADL, tWHR, tRHW, tCAD;
 
-	/* T1 <=> tCLS */
-	if (timings->tCLS_min > min_clk_period)
-		min_clk_period = timings->tCLS_min;
-
-	/* T2 <=> tCLH */
-	if (timings->tCLH_min > min_clk_period)
-		min_clk_period = timings->tCLH_min;
-
-	/* T3 <=> tCS */
-	if (timings->tCS_min > min_clk_period)
-		min_clk_period = timings->tCS_min;
-
-	/* T4 <=> tCH */
-	if (timings->tCH_min > min_clk_period)
-		min_clk_period = timings->tCH_min;
+	/* T1-T4, T7 and T11 all last the same number of clock cycles. */
+	min_clk_period = max(timings->tCLS_min, timings->tCLH_min);
+	min_clk_period = max(min_clk_period, timings->tCS_min);
+	min_clk_period = max(min_clk_period, timings->tCH_min);
+	min_clk_period = max(min_clk_period, timings->tALS_min);
+	min_clk_period = max(min_clk_period, timings->tALH_min);
+	min_clk_period = DIV_ROUND_UP(min_clk_period, nfc_timings->setup_cycles);
 
 	/* T5 <=> tWP */
 	if (timings->tWP_min > min_clk_period)
@@ -1317,10 +1321,6 @@ static int sunxi_nand_chip_set_timings(struct sunxi_nfc *nfc,
 	if (timings->tWH_min > min_clk_period)
 		min_clk_period = timings->tWH_min;
 
-	/* T7 <=> tALS */
-	if (timings->tALS_min > min_clk_period)
-		min_clk_period = timings->tALS_min;
-
 	/* T8 <=> tDS */
 	if (timings->tDS_min > min_clk_period)
 		min_clk_period = timings->tDS_min;
@@ -1333,10 +1333,6 @@ static int sunxi_nand_chip_set_timings(struct sunxi_nfc *nfc,
 	if (timings->tRR_min > (min_clk_period * 3))
 		min_clk_period = DIV_ROUND_UP(timings->tRR_min, 3);
 
-	/* T11 <=> tALH */
-	if (timings->tALH_min > min_clk_period)
-		min_clk_period = timings->tALH_min;
-
 	/* T12 <=> tRP */
 	if (timings->tRP_min > min_clk_period)
 		min_clk_period = timings->tRP_min;
@@ -1345,6 +1341,10 @@ static int sunxi_nand_chip_set_timings(struct sunxi_nfc *nfc,
 	if (timings->tREH_min > min_clk_period)
 		min_clk_period = timings->tREH_min;
 
+	/* Without EDO the controller samples data one clock after RE# falls. */
+	if (!edo)
+		min_clk_period = max(min_clk_period, timings->tREA_max);
+
 	/* T14 <=> tRC */
 	if (timings->tRC_min > (min_clk_period * 2))
 		min_clk_period = DIV_ROUND_UP(timings->tRC_min, 2);
@@ -1405,7 +1405,7 @@ static int sunxi_nand_chip_set_timings(struct sunxi_nfc *nfc,
 	 * output cycle timings shall be used if the host drives tRC less than
 	 * 30 ns.
 	 */
-	chip->timing_ctl = (timings->tRC_min < 30000) ? NFC_TIMING_CTL_EDO : 0;
+	chip->timing_ctl = edo ? NFC_TIMING_CTL_EDO : 0;
 
 	/* Convert min_clk_period from picoseconds to nanoseconds */
 	min_clk_period = DIV_ROUND_UP(min_clk_period, 1000);
@@ -1987,7 +1987,7 @@ static const struct sunxi_nfc_caps sunxi_nfc_a10_caps = {
 };
 
 static const struct sunxi_nfc_caps sunxi_nfc_h616_caps = {
-	.timings = &sun4i_a10_nfc_timings,
+	.timings = &sun50i_h616_nfc_timings,
 	.nstrengths = ARRAY_SIZE(sunxi_ecc_strengths_h6),
 	.ecc_strengths = sunxi_ecc_strengths_h6,
 	.reg_ecc_err_cnt = NFC_REG_H6_ECC_ERR_CNT,

-- 
2.53.0

