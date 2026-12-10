Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E007606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wdtKltlO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PPxHMhv7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 02A0581EA9;
	Thu, 10 Dec 2026 23:09:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 150Wsf6QSk_Y; Thu, 10 Dec 2026 23:09:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C4F3781E69
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944163;
	b=GLV8PTs1NX0/50rwTYbzziX7/BFzLShrAJg/BYGAzuxAyWj0I8OM3WV7WoD++DAm4kjf
	 VrzP/oDHSYqNgNK48f3Aj29cgAfJw82JeKoSQ1U9T6rgeVEKwsPrCOJ977A0zJ27wu3Ts
	 06yQndolNbZDkaqDqOU/VJKBL87X7rvrLqmcBR2W1qBruwq4ygj7P2u8QS2U+XC6kj9I+
	 C7l9sfmuCyzkvd2IkvESPm/nKwKc3pxUc0YORP4WhAmtgaYhiQhWhUtywzJyk4FVeYLik
	 FdgR2fPZ7E6T5YEJTZYPQA3odEryMdHzMXYAdkh5kj1Pi6GXpuHtdi6mn/xAnEPvSSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944163;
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
	b=dpPT9nbb1wv1kIbgB4VZrUF+dHJzfotZ+yvxEute6WRykYFxQvnX2zkno4VrCj0ShQxB
	 SywiUwdj5DBVrkokQN+rBxUgYrR3kAdovlRnnocC6Vd13aYQi/aVSwg/WOwkXvlkfPz5L
	 CEt6jOv14SwGFJ0WAS9oDcLN1M3k0KqpZiIjQxUcAnYCyC2seolMb8l1XuSgApL9eBe1b
	 gCmX6q2bUk8IgmKXwHjvPwz1Vi/rzR0QDhDrhPkZlUBJvHQMmC3yEXNAHKS1SE+/5DqPd
	 QSYNNfuXCY0oxvOeJBX7Ec9Y5TMPbvaLA6Y2K35awtKs+jWlHJXBMREEyusuwdZ8BUQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944163;
	bh=EgCqxpxS4vwn8HaAbQqVTL4Vx+DVKJVg8e3vaVjfTsM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wdtKltlOROWlWrV5woceaZy0vUd2tRhCAhUgUm4Sdp4ZDxkp2jztRep9hCJxY3qpW
	 7fqUJNKZlVhfg9LPEX2OexKZojTzBebOt71HBZL/ni1oJ5sce7ssqIK1NUIyussWuZ
	 0NwiXO1v1U9ar6Jk/K93fxwJ2JPOxoGt4HAinVXXpbcgzl73NddAE4K5GDyOJnuO9c
	 wqmqPJtSC8cfsh+IfMzncLaNWWdXQr7Dmv01DqhaGHSl3R1ooN/D0YSyZ0G8QcDV7V
	 0k3embkwHEVllRCxJAtZphw2WI/omlMN790tSMhEMTExUDMMR7o80uv+QA9ZOnwgn8
	 YuVGQo0BVLgmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C4F3781E69;
	Thu, 10 Dec 2026 23:09:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F102426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DB4AE60B64
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dlP709wrWqoZ for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C7F1F60B69
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=PPxHMhv7
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com
 [IPv6:2001:4860:4864:20::2e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C7F1F60B69
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:16 +0000 (UTC)
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-499f20c7054so112542fac.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944155; x=1797548955;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EgCqxpxS4vwn8HaAbQqVTL4Vx+DVKJVg8e3vaVjfTsM=;
 b=PPxHMhv7HCWvb+2Lqg2FKF7wXjoFnA4aMbA9cr1SMnH/gkduLWJXlfTNlI20lqzQ30
 yU1EVs7MfNEhYXd/CMVbMIY7HVbzCnpizjLnK9gtOU99+DuNLXka4YFPPCdoZeLJ4LfI
 NnXUKlxOxoI2wOAK2hxd+fmOhqUdejDnx+y+p5QEmie522TC5Z4JOxC1MPGD3emha2YF
 B1BCy2EwLVI4szkRqxncYuCM1Gy1mNufjVinrYMpdIOk3m0IKT/yKKC/Yvs/E9UTGSej
 2gi4BdDGReoN4olOV1RjDVFJA3nURJdSsGhswezq5W/9FaT0kw6CWHbuvpdvXpV1kWc5
 hl7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944155; x=1797548955;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EgCqxpxS4vwn8HaAbQqVTL4Vx+DVKJVg8e3vaVjfTsM=;
 b=XwRJzJMXS90YnRSJBwWbRQve4YZvGZdOqeXX8NakKHYtRNh0Gt16xyqxdhj9GJbrca
 yK4FwaX9whsEJOsfwR89YBzfXp7I54g4A0nKcUXEK1WXjyl2OZ3cOwlEGC6NKwn9TK8A
 anDPxyYWtOpkWPEdMGMIe7A69xdgkS15iYSSR/rZRk7CKdMnK2x5KG0YRar0Z88f/qAR
 4ocAbfPEHgXp9bVNnqSEkmaMxPjWg1hQTH31tjkTPpl0M6YnGKuWTtqAILMXpyYzioZX
 VPonrx+Ibv+uZIgk83nRFDlzD0jYBzeVRU8+mQ3kb8BcaPhtkpEYkgPLg0SvYYiQzptV
 fdRA==
X-Forwarded-Encrypted: i=1;
 AL+hErGWSa9m24NkSKcf/7QJ1a7fKbcIJE7WU/r1vY0cpONzk+SlRGRORz83IHUy4nbK7W6AJ/zBNuo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+cupmARZ1Yn8o8HpQeNRW0epgERVBnPp+g3thuGMMSxLMEHi9L
 z49qxSS66f04qTXmG6WFPuFcPjEUjlW8VDvf68E8CLRY8mbN+3mBH5jX
X-Gm-Gg: AZFdTZdpm1cffnvKiuJ6EviCDk8h8JlciKbjRx4RKinkNXaKIqQnvVg7kvqRO/WdeYf
 wBPsMee9XZ1GEoVj2XGbygZCjBtJ86OOgUIaRtwn6xm2ngu0IZYQ3rVdED//yjF6N2M9tblTH/S
 felCKVKr1pN/V+oJka8Hr0m94znLQln/EXTrlFyzWczLmabD06/ktf2lmbytypaZ6z/IMCHFyx0
 TK1xZ0XRouCSXe+a/cSj6oImH+0aKEz7YTxhRY6BMUCCXaVDtM5XGzvj026D5jhK1STIxlzUGWt
 vA4TX4byZkfkO3RmhF0F++0ktJlCfD7vxD4Wl13e4muTEiI7On1CCgSZUdBcH+Tw1Bwian2F30o
 fLz0EdaT9KcX24iUqspTCSFwcDTqCrLykGLcwZWxTXUlPqvRoskCBQXniqLPHU5N3GoSymxUJnp
 aT7UjMTeeNZtdg68mwMSWnT4YT+cO+K6R14ry3wGRyL3XYPu5JOl5LLDgNVlont9T0peoe8/asf
 eg1g+FL6O0iNxODISLQSwSCeyJbFUpM2FAPko/pTQ7rzbsFfmbhg7zaCMWkVuLzTQZy5Lq35yi4
 krXeKnnlJFcXlaLvpa8QnpVT4hscFJ0nMOF1bbMcm6bPtbcMbP0RzrjP9xJG2qYPsuSdc+/P/CD
 w5xtIduw5FB3M/Sxt+i3vOrlPz/dqlOLKY7N79vyuttH4UmRSw/wMrTsFP3bv7F8im1/uIMbjfP
 hTIkAhQW2CvUlwk901VjSVUC1v64M3SJhW88UJ2ICQ/SCDTpghYG5kbMZDGeTGE6atNGZ8C8QsB
 rs=
X-Received: by 2002:a05:6808:2217:b0:564:4f93:709f with SMTP id
 5614622812f47-57fc638489bmr903135b6e.67.1796944155379; 
 Thu, 10 Dec 2026 15:09:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:05 -0700
Subject: [PATCH v2 03/29] mtd: rawnand: sunxi: fix H6/H616 controller timings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-3-d1da81f81c67@gmail.com>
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

