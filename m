Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4D9606A334
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cJEBXTQN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vnmBKaca
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2412E83A66;
	Fri,  4 Dec 2026 18:15:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zV4I_6d41Dbu; Fri,  4 Dec 2026 18:15:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 58D79839BF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408121;
	b=f5QaqFJef6+XPPk2QQRoxM7ETA7DcQREkqhtM8PN1AO1shS9KHGwB3qGbK5PQY01G6Cd
	 /KgSYfiKF54HHVd0u4VlRn0hVKtJ2FZoJ3sv5cxVuRY4MYkdxmftFk7NoGAVwS18CIQqV
	 FRV0+1ptM2/tujgywgJMD1kiyblG3qTXkzbTolyYCjrVlw6dANZ82Lw5wxkEcFosh5vtF
	 H68T3bzwem7Hm2MHHkx5Ialba68YjHyTGA1BF0+K7yVVTH4ptCwKfiWVDYFCms4zdKIuO
	 EBl7NEcqunwmEDVlvMDMVXGVfgqxb1tlYJwJklMCumxqz/4WRVsMv+Vhn1d8b+0Jnew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408121;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=M0r6xDFwtF4SLc7l+xBzBVrfAUVyD578u2dz5RLa3JU=;
	b=mxPMrUYLHmGjr9+IjDND6qWG+DaZC2MqcK58ho5+tzh77Z33IUE6YGwdzC+c1+GAl2lC
	 QXZ4YYRPOcAX6UtHdqW7urHNnyMUEiE5MuF0Gmvy2C5gN50D5Ciu5svTtWUFCgpXz7Fif
	 oUZE3ja6ELiENIcdzUi/4kfzOnCsnaB/ddRc9YIwClvK992A2KYJGkB0xQXMyhxTuMRfd
	 I5SUhkv2o2ORXZ7VJAJVmmIxAKatvwC5zDFHUY4TRXCRm0FXRT4PBUBzm4XGkgUI36hSW
	 JPOIkNFt4QBpuhdvR46xnzikDKu6E2XPVjKOZjntTg4gwh8vSSAglYnAsWUN7qchCAg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408121;
	bh=M0r6xDFwtF4SLc7l+xBzBVrfAUVyD578u2dz5RLa3JU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cJEBXTQNWNAAgylKJHio79VePm39dMchDoJp86rNiuor3kc27H8fb30QUXD4vPR7s
	 hcQ5bH17y2BZ/W7MgXdJiW2VbB9//7vanmvY50/m37097wcUMusrsioV43/p0Gt/nY
	 /+aFwG1Is4yoi+jcQYBHm7Xw5Y+RON3YelYklEMJK5XukKqdhyuNkJfQiI5DBnjG5W
	 uNzI0ejK+Beo/NOfctulb+H01bukLlW6znxAYu3ZNHi8ey8/UF0sPWH5ftgjE3XVlb
	 3vCoxzvIQ6FsKdIN3zZ+jge71F8MOcd2ifXGL7rgAEJB5OkNqKKgHslTiN0tALEXcZ
	 d9iWpLuReg09A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 58D79839BF;
	Fri,  4 Dec 2026 18:15:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D1C09A11
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B80C740EB2
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Al3a7IZEpl9W for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:03:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ACA4140EA9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=vnmBKaca
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ACA4140EA9
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:34 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so8903475e9.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 09:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796403812; x=1797008612;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M0r6xDFwtF4SLc7l+xBzBVrfAUVyD578u2dz5RLa3JU=;
 b=vnmBKaca/r0mnY7Qi6Dag98Z80RvGhx5ET97nDukzp945+Vxp5gQt4Tx6C+9/drV3e
 LcSFA1jzA+vfagvc8h8RLu5J0mT2LxZdqsxXQ6S1Ir0HYqmXD0eQbeUm/1aBuwHhcu+i
 MtDzTy+IVCkjwVGc7RYKgxpq8HMJEY/vjzncfTguu13k7f+cWgpo+QMcJWAryY1V0zxr
 j9vEUiQnL7fe81LNkcf2348a32MqRUcR9misSYjeMjUXW4RKyvKQespmkEv/arsa6myQ
 rIXf1wz86Gd5Q3Bb+o0cex7VKeVaJ5DLenWlZ07RIYW46YBcoWycoBShsPjgeg0GBVeb
 xh4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796403812; x=1797008612;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=M0r6xDFwtF4SLc7l+xBzBVrfAUVyD578u2dz5RLa3JU=;
 b=ADz2edmkQtxXJPYSdfShsKVMdUhLGw9BIqCF/vvbrNwLcuCqgoZNVOBXbj2iM1nPDR
 ir1k3QOdqXF0cEH2RI8se4trnncVvyKbsp4dHOSZ8We6fBb+TvU+tITgJL2bO25WVsju
 4ol3K5eXSXiVjDhm2fk5qHamWcSfOfFs+Kra7+L5eqNOvQi4y5YirIfsVSevIc+3JHCx
 uOEYbZ07+aWSoO0FI8t3Nmq/NAm4kT5THQvNgLQQwTPxCiD0zFHwaNMtO/uSk/42kSbI
 K9kbS2KydUfpMwGdPxR5qVP37p/IwDt6eSXs/1uvLJMIbY90+q3gKKPvazrjNdoSjSv9
 7lPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGbKslP8qXsFp0PdjwdohuacCtrXFsd6EE7Yt3bkrIyDGU7q+XZjLp1rft9u9LhgIPVUoRZBSw=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9k4QTMJ3ufB56WxXilM9Uz/Yy5J9amNX9Je8ewPWmq5jal+BO2
 dDg7msSNk4YtMfoTvo8/TNKje4kqQaXn8+Zw1/0sPXsdThgb6Fkk3iUq
X-Gm-Gg: AZFdTZfxLPk20jl8U4z98ESd3yhpNP2B6oE9jTWd5yp9WL+C/uQEGNlZbTFeLTEdsWB
 TSXbMccNErZ7b2ngXa2c6ZSwAwIurExugtiR7h8tc/cmIUbB85iZuXKVPQXJhQk14oNf026rJhC
 L5dJeegYfzlgPJXSQmBkDKcX4LexHSCiYuOrEHOCFSqoocBAH4NkClh2+soO2c7GAxzhYiSiKOy
 Sgo5/Xn5bhuC3vJicyTSfTBzQZHQ9h/3n9GeQaH+EVoD4/bSEavEHWf+iR5d2C36cI31v885RWB
 9fivuNgBO2icUHbqRdaYrSkJ9CxmU49vJh9sKPq8UJkND4sn5L2wRVY4MoFowNGpwj88efPsvTJ
 st550nHHsu7m0yTsYJYufUtQQPRIcknfzWorL8yQMRrwUtFWzqQw1mkBifWDz3saoSPtuKiVDGY
 KDz+vOk3VCyDIlbjdXM7N3Hv0J6XQ0PLQxKzZGTffUAe7TccDvBRe9r6RwJANYpkChMRyzQXN3z
 GyMXNXXZaIhONbfq+vIhGP5RfK/Ok1dYAL3ai64rc6CTf9y+VPg95uahh62iKMGVrPqkv9lWR5y
 XJefErrefGVHbgQWU1MnXA/NkssR7cmIJwuewba1019E461+Q6BW8tY3DA0i0cVjWUJg+qH+oL/
 sJcK4oPtRj7cL
X-Received: by 2002:a05:600c:37ce:b0:4a8:9a2f:d27 with SMTP id
 5b1f17b1804b1-4bbeb8e95f1mr51937405e9.25.1796403812152; 
 Fri, 04 Dec 2026 09:03:32 -0800 (PST)
Received: from [127.0.0.1]
 (smal-20-b2-v4wan-173097-cust1152.vm20.cable.virginm.net. [77.97.36.129])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a089sm124705105e9.1.2026.12.04.09.03.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:03:31 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Fri, 04 Dec 2026 17:03:23 +0000
Subject: [PATCH 2/5] mtd: rawnand: sunxi: Base EDO on the real clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-sunxi-nand-fixes-v1-2-b84f63a15fb2@gmail.com>
References: <20261204-sunxi-nand-fixes-v1-0-b84f63a15fb2@gmail.com>
In-Reply-To: <20261204-sunxi-nand-fixes-v1-0-b84f63a15fb2@gmail.com>
To: Richard Genoud <richard.genoud@bootlin.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Hans de Goede <hdegoede@redhat.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796403805; l=4442;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=+RRlMD9LfFX+IPvJ/sShwnNkslUwjgaGgk4jlBHQRLM=;
 b=5E92VXI9qNvwb+pK3j/aJN6mLm7yrl86NvbTM22rZAD8cKFvhDTzDVRVqtjgpzzEh4VSxIV9F
 SfOFVBMk7ZeAWQueRaWMOrGATi4wNHurUjgBIZDhgxcC0SaRXh1ng9J
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Fri, 04 Dec 2026 18:15:16 +0000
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

sunxi_nand_chip_set_timings() turns on EDO mode, where the controller
samples read data on the next RE# falling edge, when the timing mode's
tRC_min is below 30 ns. But the controller's read cycle is two clock
periods, and the clock is set by the slowest of all the timings it has
to meet: the CLE, ALE and CE# setup and hold times each take a single
clock, so the clock is often much slower than tRC_min alone allows.

For ONFI mode 4, tRC_min is 25 ns, so EDO gets enabled, but the 20 ns
tCS limits the clock to 50 MHz, a 40 ns cycle. With EDO the data is
then sampled 20 ns after RE# went high again, while a chip only has
to keep driving it for tRHOH after that edge: 15 ns in mode 4, and on
the Hynix H27UCG8T2ETR-BC. The read can sample a bus that is no
longer driven.

Decide as the Linux driver does in sunxi_nfc_setup_interface(): from
the clock the controller actually gets, use EDO if the cycle is
shorter than 30 ns or if tREA is longer than a clock period. To know
that clock, move the divider computation out of
sunxi_nfc_set_clk_rate() into sunxi_nfc_clk_dividers(), which also
returns the resulting rate.

Fixes: 4ccae81cdadc ("mtd: nand: Add the sunxi NAND controller driver")
Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 56 ++++++++++++++++++++++++++++-----------
 1 file changed, 41 insertions(+), 15 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 6a4113d342f..7df41812ff4 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -170,19 +170,36 @@ static inline struct sunxi_nfc *to_sunxi_nfc(struct nand_hw_control *ctrl)
 	return container_of(ctrl, struct sunxi_nfc, controller);
 }
 
+/*
+ * Dividers that give a NAND clock of at most @hz from PLL6. Returns the rate
+ * they actually give.
+ */
+static unsigned long sunxi_nfc_clk_dividers(unsigned long hz, int *div_m,
+					    int *div_n)
+{
+	int m, n;
+
+	m = (clock_get_pll6() + hz - 1) / hz;
+	for (n = 0; n < 3 && m > 16; n++) {
+		if (m % 2)
+			m++;
+		m >>= 1;
+	}
+	if (m > 16)
+		m = 16;
+
+	*div_m = m;
+	*div_n = n;
+
+	return clock_get_pll6() / (m << n);
+}
+
 static void sunxi_nfc_set_clk_rate(unsigned long hz)
 {
 	void * const ccm = (void *)SUNXI_CCM_BASE;
 	int div_m, div_n;
 
-	div_m = (clock_get_pll6() + hz - 1) / hz;
-	for (div_n = 0; div_n < 3 && div_m > 16; div_n++) {
-		if (div_m % 2)
-			div_m++;
-		div_m >>= 1;
-	}
-	if (div_m > 16)
-		div_m = 16;
+	sunxi_nfc_clk_dividers(hz, &div_m, &div_n);
 
 	/* config mod clock */
 	writel(CCM_NAND_CTRL_ENABLE | CCM_NAND_CTRL_PLL6 |
@@ -1281,6 +1298,7 @@ static int sunxi_nand_chip_set_timings(struct sunxi_nfc *nfc,
 {
 	u32 min_clk_period = 0;
 	s32 tWB, tADL, tWHR, tRHW, tCAD;
+	int div_m, div_n;
 
 	/* T1 <=> tCLS */
 	if (timings->tCLS_min > min_clk_period)
@@ -1378,13 +1396,6 @@ static int sunxi_nand_chip_set_timings(struct sunxi_nfc *nfc,
 	/* TODO: A83 has some more bits for CDQSS, CS, CLHZ, CCS, WC */
 	chip->timing_cfg = NFC_TIMING_CFG(tWB, tADL, tWHR, tRHW, tCAD);
 
-	/*
-	 * ONFI specification 3.1, paragraph 4.15.2 dictates that EDO data
-	 * output cycle timings shall be used if the host drives tRC less than
-	 * 30 ns.
-	 */
-	chip->timing_ctl = (timings->tRC_min < 30000) ? NFC_TIMING_CTL_EDO : 0;
-
 	/* Convert min_clk_period from picoseconds to nanoseconds */
 	min_clk_period = DIV_ROUND_UP(min_clk_period, 1000);
 
@@ -1396,6 +1407,21 @@ static int sunxi_nand_chip_set_timings(struct sunxi_nfc *nfc,
 	 */
 	chip->clk_rate = 1000000000L / min_clk_period;
 
+	/*
+	 * ONFI specification 3.1, paragraph 4.15.2 dictates that EDO data
+	 * output cycle timings shall be used if the host drives tRC less than
+	 * 30 ns. Decide on the clock the controller actually gets, as Linux
+	 * does: the setup times often make it slower than tRC_min alone would,
+	 * and EDO with a long RE# high time samples the data after the chip
+	 * may have stopped driving it (tRHOH). Also use EDO if tREA is longer
+	 * than a clock period.
+	 */
+	min_clk_period = 1000000000L / sunxi_nfc_clk_dividers(chip->clk_rate,
+							       &div_m, &div_n);
+	chip->timing_ctl = 0;
+	if (min_clk_period * 2 < 30 || min_clk_period * 1000 < timings->tREA_max)
+		chip->timing_ctl = NFC_TIMING_CTL_EDO;
+
 	return 0;
 }
 

-- 
2.56.1

