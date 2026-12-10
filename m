Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EED0606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=U+7XrSrF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRIUkom4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0DEB481FE2;
	Thu, 10 Dec 2026 23:09:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L6OJB5DmjQ_g; Thu, 10 Dec 2026 23:09:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0D17481FD5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944174;
	b=gA1MbHsg0vKL5otG1vVO2h9G0tec+LtCODfT6vsazZlAIRE5aH1fTZDR6xdWXNFwbS0D
	 1OIp+HOoz7XDNT0j/MbaiRejb7EUMFUtVLl8e350MBR3ii/bPXtKiYhg6vHe01gFMSang
	 T8wZqmzDYuOGkAfoi3lLQ7Daq2yCYeXKQUP2afoX4zE6LSSb2byksZ4zPFk3l+fcFXm57
	 oshGl4I0rWyZoemLJsjhz25EKOJadOGMhtsG5nAxotSLsqU4IJpCDnJMD/nLmsDwRosJM
	 qk/WDxKtides8hbbOEvkjqI64GXtknTcmk6Tx7oEqlv3d9Vs6BPq5iiLxh52rBCsowA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944174;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=o8s4a7hNdS3oVjmsyIH0/FvEKn798sVrZ8F27LIMz0A=;
	b=h+5AeXUo1XZ+BtIZtnQHHDwpfFX8qi1ZkdY5gZjQ8yoN6gK4uI5w+CUUmFsYsK+OsQ4O
	 4+i8ULCz0rsskVehpBIsNNABSP4/XPU7VlglnzwqdIqgItfk8K7uIhCyJeoGrnDH6hXMI
	 v6En6TtJpmfmIw0PjC47VWWS7sWOJUmAddE0WlO0e8g27/J8qdeYBLySc5eSCWx3t7ouU
	 OiWbDf34Fz9iXQAIeT34mnHl9nn8zInpKq1fYOTDz4hvYruFRTX+1Me3ls9jqNpAOyucD
	 xm0msIAHyHuByoxt10mpUrlEXOlIg6lyx3GYIzy3ZrPwFLj2fMIRpdhu1ITkutFHoGA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944174;
	bh=o8s4a7hNdS3oVjmsyIH0/FvEKn798sVrZ8F27LIMz0A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=U+7XrSrFF+eNGzCP61aOVBRCeO6Nz0T8bzUr6CYmOZPhSEzeSId0JllKyyzP6FlHt
	 C/itwKsBUU18nqREAOErfAksOgk1RBus2032rXZ4+bd3kmDZcxMbH67W0LsVSnMcvO
	 65mXWN1RE0dbouotXr2bDOfm8R9XinsmCn28oKlT6vVr84whdEYThHJNOkOA7oHjyG
	 y6684AA8wy0Nj972TRXFUCc9VKv3Xk3cOGro1XpBAVIf3QS6ODA5s4D9Fk1FW4d0IW
	 upgbofOU/8XH24TZmCWziL0V9Rf9Hkhwx1VamJ65PA3EWtvCvyEH8w4fUeEvhEAZg/
	 aUKR7bmDWsdtg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0D17481FD5;
	Thu, 10 Dec 2026 23:09:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DF09D325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DCADD40C13
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7d_OhTbD8Xjp for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 71A9840AF0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=XRIUkom4
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com
 [IPv6:2001:4860:4864:20::2e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 71A9840AF0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:22 +0000 (UTC)
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-4ada9579947so123817fac.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944161; x=1797548961;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o8s4a7hNdS3oVjmsyIH0/FvEKn798sVrZ8F27LIMz0A=;
 b=XRIUkom4sOiFmPQrRNU7Sngnb6bywwI4lMHohk+5VQRvrHilEXRy4R+HLw/xuw7PPf
 nSZ7OcOk2COpyt8Lq+dWQudwETsSFde5xp0aAom6XctERWLr7BT17xQSiKaGHBn1pPwh
 LlINwF9lDEMiXHXqUlgEDTDchITL6Pbvj8mrW6RylFk6w5sxy7RT9z5V9wXsAEkB82bK
 8gateI3Wn1biKd/oKkSZkplmfIno77vCnIvH48G8Eujl+uL1m1FkSir8J+kgaOFUwboI
 48b6y2y5tw4iTKcgGwvJAzC3yRvl6dpLqjveUTacGQAJeR37E+U6TCqXJdyBwf6mWyIj
 KU5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944161; x=1797548961;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o8s4a7hNdS3oVjmsyIH0/FvEKn798sVrZ8F27LIMz0A=;
 b=hFohyQ650AWp8MnMb2l8pmhYZgfek4TlWvLZiUL8ZwSdBNzvtb17IXq98cXN9fGPPf
 utBp2oARuO5SUlWV9189EeVtjzQ4t+bFy0vO2QdSC4VcJXt7WL5aczJiJrSCZ+op1ZbF
 WeEhBHNGWBHN9gM5And1zTU7pOF2XblAzhrVPXFaLNTH5f2yru7RWow119Tcoiaz/rzN
 pQ5i5thydxCItw3UEk47b1Wlce+NuYL4cAgyq3PdT9lN5PiNFWbzwC4b/GdG7BGOTKY4
 XcbX8A804Hn1fnglBAIAhxjhe2iZenuvPmYmT97I+4R0sH2sI+LMpMU4mzX6RQSaH6kG
 nSKw==
X-Forwarded-Encrypted: i=1;
 AL+hErH7oEWb+E4HTt4tklZGMJMpOaJY0PqUbAN02s09xADqvCayjeHQ+J005rFJtg/7RLByOZXnWbg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9fEek6yxFvL5n2qUioqxMA09kJNhaQ3eKfavJ7bdEp2Csd3T8s
 1Dfg7ptwTtF+IPOTNgDQkhZnPxqhMGi0CcYTPfYwno75JmJZy7jqbwi2
X-Gm-Gg: AZFdTZcBrADmDx+nfnUAEUwdcnTlT2C0whehnb0kI2RMgG/MNM6PkSDJ8htG3ragSli
 AMtlalDI75zUXDqORgTL4YCe8P6HXcrYlOPRkMnUfPiqvAiLF2l0W8XFfghTEMTvtVdGXDmL7Oj
 G0TzcXzICGc/A9xbIgcMOOlS3rjEOkU15e7mfOD2toIfIaK/2aTOpiNJs4XgY3J8U6bsUCgZx76
 OxtOEv5M+L3SSvkqeQ0mKHIUCHebkXKN0h/uky4sRlQ/XV35cKlPkuby8wQFmTQzRxmmCkylXeE
 tANBELyTWjUpwVtShxQ/eTga5ZvGMCOjSQRrl0oAPPtH/Imxj+pFkyz5J8UBND8U2y1b+0JnZul
 ORYdRmUtVxIRjLh2fFcB99FIuTa/O8kP4Indm7y5LqKKTkLWXLa/5wbADzTWeu8zyLaRFN901dV
 FpDtmDVGaSSVx1bfWo66SKoHy0nZK/IwLDKOm5PhN+g9hYQTWurfWk+FdTStlVjiUKQf3PGQNKx
 dWs/XJXKlFkNMOrtD5dMgd6QgiPRoS14J9riktCDUn3OYdr/7HCvVPdWk0TGo6yHjPMEQMeVEYr
 drQPEm0maTGzn8Fkz5eyFDJwMv/JRDbxNT+AV/FW93n2+E5RVfRJtjgpfYpTwQ/msYCqeGUNIp/
 JVYe9aiXWlz2UAErzXqQXF4bbt8jO3k/Uv8uVvvycydDV/bqL59bBYTcsNGufxq0WrRLCnQgqh0
 Ssh2BWQy5hP3zZmPA/WAyICaMn0pM6b2vcFhsJT1iKwS87t5Mfn3v7dvLwDIt8Wlsz1+sl/Z81G
 oM=
X-Received: by 2002:a05:6809:75b:20b0:571:a186:d6bb with SMTP id
 5614622812f47-57fc6346b6cmr662819b6e.57.1796944161006; 
 Thu, 10 Dec 2026 15:09:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:09 -0700
Subject: [PATCH v2 07/29] mtd: nand: sunxi: report and recover from
 controller transfer errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-7-d1da81f81c67@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a command or ready/busy check fails, stop the transaction and
report the first error before counting the failed page. A nested
bad-block table access must not clear the outer request's error.

Before the next request, reset the controller, invalidate cached pages
and pending commands, and reset each die using mode 0 timings. Restore
the negotiated timings before allowing transfers again.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 284 ++++++++++++++++++++++++++++++++++----
 1 file changed, 254 insertions(+), 30 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 5c26167d8c7..1c70623f31c 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -130,6 +130,11 @@ struct sunxi_nand_chip {
 	int cmd_cycles;
 	u8 cmd[2];
 	u8 *user_data_bytes;
+	int (*read_oob)(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops);
+	int (*write_oob)(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops);
+	int (*erase)(struct mtd_info *mtd, struct erase_info *instr);
+	int (*block_isbad)(struct mtd_info *mtd, loff_t ofs);
+	int (*block_markbad)(struct mtd_info *mtd, loff_t ofs);
 	int nsels;
 	struct sunxi_nand_chip_sel sels[0];
 };
@@ -163,6 +168,9 @@ struct sunxi_nfc {
 	unsigned long clk_rate;
 	struct list_head chips;
 	const struct sunxi_nfc_caps *caps;
+	int io_error;
+	unsigned int io_depth;
+	bool recovery_failed;
 };
 
 static inline struct sunxi_nfc *to_sunxi_nfc(struct nand_hw_control *ctrl)
@@ -170,11 +178,14 @@ static inline struct sunxi_nfc *to_sunxi_nfc(struct nand_hw_control *ctrl)
 	return container_of(ctrl, struct sunxi_nfc, controller);
 }
 
-static void sunxi_nfc_set_clk_rate(unsigned long hz)
+static int sunxi_nfc_set_clk_rate(unsigned long hz)
 {
 	void * const ccm = (void *)SUNXI_CCM_BASE;
 	int div_m, div_n;
 
+	if (!hz || !clock_get_pll6())
+		return -EINVAL;
+
 	div_m = (clock_get_pll6() + hz - 1) / hz;
 	for (div_n = 0; div_n < 3 && div_m > 16; div_n++) {
 		if (div_m % 2)
@@ -182,7 +193,7 @@ static void sunxi_nfc_set_clk_rate(unsigned long hz)
 		div_m >>= 1;
 	}
 	if (div_m > 16)
-		div_m = 16;
+		return -ERANGE;
 
 	/* config mod clock */
 	writel(CCM_NAND_CTRL_ENABLE | CCM_NAND_CTRL_PLL6 |
@@ -205,6 +216,7 @@ static void sunxi_nfc_set_clk_rate(unsigned long hz)
 	setbits_le32(ccm + CCU_AHB_GATE0, (1 << AHB_GATE_OFFSET_DMA));
 #endif
 #endif
+	return 0;
 }
 
 static int sunxi_nfc_wait_int(struct sunxi_nfc *nfc, u32 flags,
@@ -214,6 +226,9 @@ static int sunxi_nfc_wait_int(struct sunxi_nfc *nfc, u32 flags,
 	u32 time_start, status;
 	int ret = -ETIMEDOUT;
 
+	if (nfc->io_error)
+		return nfc->io_error;
+
 	if (!timeout_ms)
 		timeout_ms = NFC_DEFAULT_TIMEOUT_MS;
 
@@ -232,6 +247,8 @@ static int sunxi_nfc_wait_int(struct sunxi_nfc *nfc, u32 flags,
 	} while (get_timer(time_start) < timeout_ticks);
 
 	writel(status & flags, nfc->regs + NFC_REG_ST);
+	if (ret)
+		nfc->io_error = ret;
 
 	return ret;
 }
@@ -242,6 +259,9 @@ static int sunxi_nfc_wait_cmd_fifo_empty(struct sunxi_nfc *nfc)
 				 NFC_DEFAULT_TIMEOUT_MS) / 1000;
 	u32 time_start;
 
+	if (nfc->io_error)
+		return nfc->io_error;
+
 	time_start = get_timer(0);
 	do {
 		if (!(readl(nfc->regs + NFC_REG_ST) & NFC_CMD_FIFO_STATUS))
@@ -249,7 +269,8 @@ static int sunxi_nfc_wait_cmd_fifo_empty(struct sunxi_nfc *nfc)
 	} while (get_timer(time_start) < timeout);
 
 	dev_err(nfc->dev, "wait for empty cmd FIFO timedout\n");
-	return -ETIMEDOUT;
+	nfc->io_error = -ETIMEDOUT;
+	return nfc->io_error;
 }
 
 static int sunxi_nfc_rst(struct sunxi_nfc *nfc)
@@ -280,6 +301,10 @@ static int sunxi_nfc_dev_ready(struct mtd_info *mtd)
 	unsigned long timeo = (sunxi_nand->nand.state == FL_ERASING ? 400 : 20);
 	int ret;
 
+	/* Stop the core's polling; the operation returns the latched error. */
+	if (nfc->io_error)
+		return 1;
+
 	if (sunxi_nand->selected < 0)
 		return 0;
 
@@ -298,6 +323,10 @@ static int sunxi_nfc_dev_ready(struct mtd_info *mtd)
 		break;
 	case RB_GPIO:
 		ret = dm_gpio_get_value(&rb->info.gpio);
+		if (ret < 0) {
+			nfc->io_error = ret;
+			return 1;
+		}
 		break;
 	case RB_NONE:
 	default:
@@ -317,9 +346,14 @@ static void sunxi_nfc_select_chip(struct mtd_info *mtd, int chip)
 	struct sunxi_nand_chip_sel *sel;
 	u32 ctl;
 
-	if (chip > 0 && chip >= sunxi_nand->nsels)
+	if (nfc->recovery_failed || (nfc->io_error && chip >= 0))
 		return;
 
+	if (chip >= sunxi_nand->nsels) {
+		nfc->io_error = -EINVAL;
+		return;
+	}
+
 	if (chip == sunxi_nand->selected)
 		return;
 
@@ -342,7 +376,9 @@ static void sunxi_nfc_select_chip(struct mtd_info *mtd, int chip)
 		writel(mtd->writesize, nfc->regs + NFC_REG_SPARE_AREA(nfc));
 
 		if (nfc->clk_rate != sunxi_nand->clk_rate) {
-			sunxi_nfc_set_clk_rate(sunxi_nand->clk_rate);
+			nfc->io_error = sunxi_nfc_set_clk_rate(sunxi_nand->clk_rate);
+			if (nfc->io_error)
+				return;
 			nfc->clk_rate = sunxi_nand->clk_rate;
 		}
 	}
@@ -420,7 +456,7 @@ static void sunxi_nfc_write_buf(struct mtd_info *mtd, const uint8_t *buf,
 
 static uint8_t sunxi_nfc_read_byte(struct mtd_info *mtd)
 {
-	uint8_t ret;
+	u8 ret = NAND_STATUS_FAIL;
 
 	sunxi_nfc_read_buf(mtd, &ret, 1);
 
@@ -456,10 +492,10 @@ static void sunxi_nfc_cmd_ctrl(struct mtd_info *mtd, int dat,
 		if (!sunxi_nand->addr_cycles && !sunxi_nand->cmd_cycles)
 			return;
 
-		if (sunxi_nand->cmd_cycles--)
+		if (sunxi_nand->cmd_cycles > 0)
 			cmd |= NFC_SEND_CMD1 | sunxi_nand->cmd[0];
 
-		if (sunxi_nand->cmd_cycles--) {
+		if (sunxi_nand->cmd_cycles > 1) {
 			cmd |= NFC_SEND_CMD2;
 			writel(sunxi_nand->cmd[1],
 			       nfc->regs + NFC_REG_RCMD_SET);
@@ -486,14 +522,158 @@ static void sunxi_nfc_cmd_ctrl(struct mtd_info *mtd, int dat,
 	}
 
 	if (ctrl & NAND_CLE) {
+		if (sunxi_nand->cmd_cycles == ARRAY_SIZE(sunxi_nand->cmd)) {
+			nfc->io_error = -EINVAL;
+			return;
+		}
 		sunxi_nand->cmd[sunxi_nand->cmd_cycles++] = dat;
 	} else if (ctrl & NAND_ALE) {
+		if (sunxi_nand->addr_cycles == sizeof(sunxi_nand->addr)) {
+			nfc->io_error = -EINVAL;
+			return;
+		}
 		sunxi_nand->addr[sunxi_nand->addr_cycles / 4] |=
 				dat << ((sunxi_nand->addr_cycles % 4) * 8);
 		sunxi_nand->addr_cycles++;
 	}
 }
 
+static int sunxi_nfc_recover(struct sunxi_nfc *nfc)
+{
+	struct sunxi_nand_chip *chip;
+	int ret;
+
+	if (nfc->recovery_failed)
+		return -EIO;
+
+	ret = sunxi_nfc_rst(nfc);
+	if (ret)
+		goto failed;
+
+	writel(0, nfc->regs + NFC_REG_INT);
+	writel(NFC_CMD_INT_FLAG | NFC_DMA_INT_FLAG | NFC_RB_B2R,
+	       nfc->regs + NFC_REG_ST);
+	list_for_each_entry(chip, &nfc->chips, node) {
+		chip->nand.pagebuf = -1;
+		chip->selected = -1;
+		chip->cmd_cycles = 0;
+		chip->addr_cycles = 0;
+		memset(chip->addr, 0, sizeof(chip->addr));
+	}
+
+	return 0;
+
+failed:
+	nfc->recovery_failed = true;
+	dev_err(nfc->dev, "NAND controller recovery failed: %d\n", ret);
+	return ret;
+}
+
+static int sunxi_nand_chip_reset(struct sunxi_nfc *nfc,
+				 struct sunxi_nand_chip *chip);
+
+static int sunxi_nfc_get_io_error(struct nand_chip *nand)
+{
+	return to_sunxi_nfc(nand->controller)->io_error;
+}
+
+/* The legacy NAND callbacks cannot return command and buffer I/O errors. */
+static int sunxi_nfc_begin_io(struct mtd_info *mtd)
+{
+	struct nand_chip *nand = mtd_to_nand(mtd);
+	struct sunxi_nfc *nfc = to_sunxi_nfc(nand->controller);
+	struct sunxi_nand_chip *chip;
+	int ret;
+
+	if (!nfc->io_error) {
+		nfc->io_depth++;
+		return 0;
+	}
+	/* BBT operations can call back into MTD within an erase/marker request. */
+	if (nfc->io_depth)
+		return nfc->io_error;
+	ret = sunxi_nfc_recover(nfc);
+	if (ret)
+		return ret;
+	nfc->io_error = 0;
+	list_for_each_entry(chip, &nfc->chips, node) {
+		ret = sunxi_nand_chip_reset(nfc, chip);
+		if (ret) {
+			nfc->io_error = ret;
+			return ret;
+		}
+	}
+	nfc->io_depth++;
+	return 0;
+}
+
+static int sunxi_nfc_read_oob(struct mtd_info *mtd, loff_t from,
+			      struct mtd_oob_ops *ops)
+{
+	struct sunxi_nand_chip *chip = to_sunxi_nand(mtd_to_nand(mtd));
+	struct sunxi_nfc *nfc = to_sunxi_nfc(chip->nand.controller);
+	int ret = sunxi_nfc_begin_io(mtd);
+
+	if (ret)
+		return ret;
+	ret = chip->read_oob(mtd, from, ops);
+	nfc->io_depth--;
+	return nfc->io_error ?: ret;
+}
+
+static int sunxi_nfc_write_oob(struct mtd_info *mtd, loff_t to,
+			       struct mtd_oob_ops *ops)
+{
+	struct sunxi_nand_chip *chip = to_sunxi_nand(mtd_to_nand(mtd));
+	struct sunxi_nfc *nfc = to_sunxi_nfc(chip->nand.controller);
+	int ret = sunxi_nfc_begin_io(mtd);
+
+	if (ret)
+		return ret;
+	ret = chip->write_oob(mtd, to, ops);
+	nfc->io_depth--;
+	return nfc->io_error ?: ret;
+}
+
+static int sunxi_nfc_erase(struct mtd_info *mtd, struct erase_info *instr)
+{
+	struct sunxi_nand_chip *chip = to_sunxi_nand(mtd_to_nand(mtd));
+	struct sunxi_nfc *nfc = to_sunxi_nfc(chip->nand.controller);
+	int ret = sunxi_nfc_begin_io(mtd);
+
+	if (ret)
+		return ret;
+	ret = chip->erase(mtd, instr);
+	nfc->io_depth--;
+	return nfc->io_error ?: ret;
+}
+
+static int sunxi_nfc_block_isbad(struct mtd_info *mtd, loff_t ofs)
+{
+	struct sunxi_nand_chip *chip = to_sunxi_nand(mtd_to_nand(mtd));
+	struct sunxi_nfc *nfc = to_sunxi_nfc(chip->nand.controller);
+	int ret = sunxi_nfc_begin_io(mtd);
+
+	if (ret)
+		return ret;
+	ret = chip->block_isbad(mtd, ofs);
+	nfc->io_depth--;
+	return nfc->io_error ?: ret;
+}
+
+static int sunxi_nfc_block_markbad(struct mtd_info *mtd, loff_t ofs)
+{
+	struct sunxi_nand_chip *chip = to_sunxi_nand(mtd_to_nand(mtd));
+	struct sunxi_nfc *nfc = to_sunxi_nfc(chip->nand.controller);
+	int ret = sunxi_nfc_begin_io(mtd);
+
+	if (ret)
+		return ret;
+	ret = chip->block_markbad(mtd, ofs);
+	nfc->io_depth--;
+	return nfc->io_error ?: ret;
+}
+
 /* These seed values have been extracted from Allwinner's BSP */
 static const u16 sunxi_nfc_randomizer_page_seeds[] = {
 	0x2b75, 0x0bd0, 0x5ca3, 0x62d1, 0x1c93, 0x07e9, 0x2162, 0x3a72,
@@ -691,6 +871,15 @@ static void sunxi_nfc_hw_ecc_disable(struct mtd_info *mtd)
 	       nfc->regs + NFC_REG_ECC_CTL);
 }
 
+static int sunxi_nfc_finish_io(struct mtd_info *mtd, int ret)
+{
+	struct sunxi_nfc *nfc = to_sunxi_nfc(mtd_to_nand(mtd)->controller);
+
+	if (!nfc->recovery_failed)
+		sunxi_nfc_hw_ecc_disable(mtd);
+	return nfc->io_error ?: ret;
+}
+
 static inline void sunxi_nfc_user_data_to_buf(u32 user_data, u8 *buf)
 {
 	buf[0] = user_data;
@@ -862,6 +1051,8 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 
 	nand->cmdfunc(mtd, NAND_CMD_RNDOUT, oob_off, -1);
 	sunxi_nfc_randomizer_read_buf(mtd, oob, ecc->bytes + user_data_sz, true, page);
+	if (nfc->io_error)
+		return nfc->io_error;
 
 	status = readl(nfc->regs + NFC_REG_ECC_ST);
 	if (status & NFC_ECC_ERR(nfc_step)) {
@@ -875,6 +1066,8 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 			nand->cmdfunc(mtd, NAND_CMD_RNDOUT, oob_off, -1);
 			nand->read_buf(mtd, oob, ecc->bytes + user_data_sz);
 		}
+		if (nfc->io_error)
+			return nfc->io_error;
 
 		ret = nand_check_erased_ecc_chunk(data,	ecc->size,
 						  oob, ecc->bytes + user_data_sz,
@@ -1033,8 +1226,8 @@ static void sunxi_nfc_hw_ecc_write_extra_oob(struct mtd_info *mtd,
 }
 
 static int sunxi_nfc_hw_ecc_read_page(struct mtd_info *mtd,
-				      struct nand_chip *chip, uint8_t *buf,
-				      int oob_required, int page)
+					  struct nand_chip *chip, u8 *buf,
+					  int oob_required, int page)
 {
 	struct sunxi_nand_chip *sunxi_nand = to_sunxi_nand(chip);
 	struct sunxi_nfc *nfc = to_sunxi_nfc(sunxi_nand->nand.controller);
@@ -1057,7 +1250,7 @@ static int sunxi_nfc_hw_ecc_read_page(struct mtd_info *mtd,
 						  &cur_off, &max_bitflips,
 						  i, page);
 		if (ret < 0)
-			return ret;
+			return sunxi_nfc_finish_io(mtd, ret);
 		else if (ret)
 			raw_mode = true;
 	}
@@ -1066,9 +1259,8 @@ static int sunxi_nfc_hw_ecc_read_page(struct mtd_info *mtd,
 		sunxi_nfc_hw_ecc_read_extra_oob(mtd, chip->oob_poi, &cur_off,
 						!raw_mode, page);
 
-	sunxi_nfc_hw_ecc_disable(mtd);
 
-	return max_bitflips;
+	return sunxi_nfc_finish_io(mtd, max_bitflips);
 }
 
 static int sunxi_nfc_hw_ecc_read_subpage(struct mtd_info *mtd,
@@ -1097,12 +1289,11 @@ static int sunxi_nfc_hw_ecc_read_subpage(struct mtd_info *mtd,
 			oob, oob_off + mtd->writesize,
 			&cur_off, &max_bitflips, i, page);
 		if (ret < 0)
-			return ret;
+			return sunxi_nfc_finish_io(mtd, ret);
 	}
 
-	sunxi_nfc_hw_ecc_disable(mtd);
 
-	return max_bitflips;
+	return sunxi_nfc_finish_io(mtd, max_bitflips);
 }
 
 static int sunxi_nfc_hw_ecc_write_page(struct mtd_info *mtd,
@@ -1128,16 +1319,15 @@ static int sunxi_nfc_hw_ecc_write_page(struct mtd_info *mtd,
 						   oob_off + mtd->writesize,
 						   &cur_off, i, page);
 		if (ret)
-			return ret;
+			return sunxi_nfc_finish_io(mtd, ret);
 	}
 
 	if (oob_required || (chip->options & NAND_NEED_SCRAMBLING))
 		sunxi_nfc_hw_ecc_write_extra_oob(mtd, chip->oob_poi,
 						 &cur_off, page);
 
-	sunxi_nfc_hw_ecc_disable(mtd);
 
-	return 0;
+	return sunxi_nfc_finish_io(mtd, 0);
 }
 
 static int sunxi_nfc_hw_ecc_write_subpage(struct mtd_info *mtd,
@@ -1165,12 +1355,11 @@ static int sunxi_nfc_hw_ecc_write_subpage(struct mtd_info *mtd,
 						   oob_off + mtd->writesize,
 						   &cur_off, i, page);
 		if (ret)
-			return ret;
+			return sunxi_nfc_finish_io(mtd, ret);
 	}
 
-	sunxi_nfc_hw_ecc_disable(mtd);
 
-	return 0;
+	return sunxi_nfc_finish_io(mtd, 0);
 }
 
 static int sunxi_nfc_hw_syndrome_ecc_read_page(struct mtd_info *mtd,
@@ -1198,9 +1387,9 @@ static int sunxi_nfc_hw_syndrome_ecc_read_page(struct mtd_info *mtd,
 
 		ret = sunxi_nfc_hw_ecc_read_chunk(mtd, data, data_off, oob,
 						  oob_off, &cur_off,
-						  &max_bitflips, !i, page);
+						  &max_bitflips, i, page);
 		if (ret < 0)
-			return ret;
+			return sunxi_nfc_finish_io(mtd, ret);
 		else if (ret)
 			raw_mode = true;
 	}
@@ -1209,9 +1398,8 @@ static int sunxi_nfc_hw_syndrome_ecc_read_page(struct mtd_info *mtd,
 		sunxi_nfc_hw_ecc_read_extra_oob(mtd, chip->oob_poi, &cur_off,
 						!raw_mode, page);
 
-	sunxi_nfc_hw_ecc_disable(mtd);
 
-	return max_bitflips;
+	return sunxi_nfc_finish_io(mtd, max_bitflips);
 }
 
 static int sunxi_nfc_hw_syndrome_ecc_write_page(struct mtd_info *mtd,
@@ -1235,18 +1423,17 @@ static int sunxi_nfc_hw_syndrome_ecc_write_page(struct mtd_info *mtd,
 
 		ret = sunxi_nfc_hw_ecc_write_chunk(mtd, data, data_off,
 						   oob, oob_off, &cur_off,
-						   false, page);
+						   i, page);
 		if (ret)
-			return ret;
+			return sunxi_nfc_finish_io(mtd, ret);
 	}
 
 	if (oob_required || (chip->options & NAND_NEED_SCRAMBLING))
 		sunxi_nfc_hw_ecc_write_extra_oob(mtd, chip->oob_poi,
 						 &cur_off, page);
 
-	sunxi_nfc_hw_ecc_disable(mtd);
 
-	return 0;
+	return sunxi_nfc_finish_io(mtd, 0);
 }
 
 #define SUNXI_NFC_TIMING_STEPS 4
@@ -1460,6 +1647,29 @@ static int sunxi_nand_chip_init_timings(struct sunxi_nfc *nfc,
 	return sunxi_nand_chip_set_timings(nfc, chip, timings);
 }
 
+static int sunxi_nand_chip_reset(struct sunxi_nfc *nfc,
+				 struct sunxi_nand_chip *chip)
+{
+	const struct nand_sdr_timings *timings;
+	int ret, i;
+
+	timings = onfi_async_timing_mode_to_sdr_timings(0);
+	if (IS_ERR(timings))
+		return PTR_ERR(timings);
+	ret = sunxi_nand_chip_set_timings(nfc, chip, timings);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < chip->nand.numchips; i++) {
+		ret = nand_reset(&chip->nand, i);
+		if (ret || nfc->io_error)
+			return nfc->io_error ?: ret;
+	}
+
+	ret = sunxi_nand_chip_init_timings(nfc, chip);
+	return nfc->io_error ?: ret;
+}
+
 static int sunxi_nfc_ecc_steps(struct mtd_info *mtd, unsigned int step_size)
 {
 	struct sunxi_nfc *nfc = to_sunxi_nfc(mtd_to_nand(mtd)->controller);
@@ -1894,6 +2104,7 @@ static int sunxi_nand_chip_init(struct udevice *dev, struct sunxi_nfc *nfc,
 	nand->select_chip = sunxi_nfc_select_chip;
 	nand->cmd_ctrl = sunxi_nfc_cmd_ctrl;
 	nand->read_buf = sunxi_nfc_read_buf;
+	nand->get_io_error = sunxi_nfc_get_io_error;
 	nand->write_buf = sunxi_nfc_write_buf;
 	nand->read_byte = sunxi_nfc_read_byte;
 
@@ -1923,11 +2134,24 @@ static int sunxi_nand_chip_init(struct udevice *dev, struct sunxi_nfc *nfc,
 	}
 
 	ret = nand_scan_tail(mtd);
+	if (nfc->io_error)
+		ret = nfc->io_error;
 	if (ret) {
 		dev_err(dev, "nand_scan_tail failed: %d\n", ret);
 		goto err_free;
 	}
 
+	chip->read_oob = mtd->_read_oob;
+	chip->write_oob = mtd->_write_oob;
+	chip->erase = mtd->_erase;
+	chip->block_isbad = mtd->_block_isbad;
+	chip->block_markbad = mtd->_block_markbad;
+	mtd->_read_oob = sunxi_nfc_read_oob;
+	mtd->_write_oob = sunxi_nfc_write_oob;
+	mtd->_erase = sunxi_nfc_erase;
+	mtd->_block_isbad = sunxi_nfc_block_isbad;
+	mtd->_block_markbad = sunxi_nfc_block_markbad;
+
 	ret = nand_register(devnum, mtd);
 	if (ret) {
 		dev_err(dev, "failed to register mtd device: %d\n", ret);

-- 
2.53.0

