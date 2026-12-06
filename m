Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C08606A333
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Lhxmy9w8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kcwdLWqE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5F11E810E4;
	Sun,  6 Dec 2026 12:43:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nTZsvG_p7p8D; Sun,  6 Dec 2026 12:43:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CE841810D0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561008;
	b=YHmG4Eiiac/cXkF1QSwa9zDb8swHnfL2NE9BeU0vt5Fm4D+j0JaXUPsCp0MBpG9xzVdJ
	 BXJOJ5E/SWV0mqSYmqSRTfwE6FxQTNzcPnX5bG0hQDKCxDGAG/GPhrq3IEgFFA7TOCeaJ
	 J8+k9VYW3Tg0LIlbG7ESxF+o3nNuBraGYZEEf3+uJgLBQ+/veXmM3ic0Imxbd5gyoP/D5
	 F8qaF8uDXzLHljKD1/1JE2GAOItt4q+Igc2sovSkBmZcz3wAgUyhP+NFUYpoDHis2S1AX
	 YkztY6oQwu7CuIQ5Kfy6LgHbJqf8MKbmu1rCvMNh68BjMKt78yILEwhIYopsXT27Qtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561008;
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
	b=mAJkq6NQcXrPYMP7LwTJxj/7v80qGHlaL/l8nE5JT8qkLBCOLmcerR+QQlaLAsQzME/q
	 LizynnQQpkVBv4vsfshF+o8RsxPH8pIKmB5Kz1kTBdmrav6+QIl1h2Ia7AKIhgOti1UQR
	 ZUEP/HG3P6N3Qcotb9exZSibS2ORKLbDrtuQ8bCQTpjB56V3i0ra7f+S5CRJ16vXKFs1K
	 r7cJGo8TDTrtosAER4rlNumObku6D9ghrDrbx9Z/UPPMjjtOpXd4dj6ccwAjSdMZQjECK
	 UocONgZVbLA8sgT/9lNJBJ7tOT3UsIdmBNccd/hTu9xj01Q/Qmu9VaTWaj/t9Z1ABnw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561008;
	bh=o8s4a7hNdS3oVjmsyIH0/FvEKn798sVrZ8F27LIMz0A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Lhxmy9w8b4QsrB/c1LkUg3RptcP1UrmzJgxSZV/6Zw1holUmorzXNzUV87EmLFTp2
	 940bUUQcFLZFIJJkpFpSuECMEJe7hhRWNIQaZ7iAdf8w8rfMI1xu51YKFnTWulwkg2
	 O+3jeAIw5p3kA4kR1rDK8N52EtuZYgbBrIBtOqueQGuqzdlCH/cxtahJb9TMpFX3Hv
	 kEDnm5NXVXRDjWx4nrN/dA7rSUR1sQX8PkvCkx9dmNZ0ugfcgj69EnOe49lapfptXw
	 rB8a9P6BXA+W+QRjMK711FcF/mJBkgyURFP+si2b3ltIo6grLqd+PVNADcIhSXXvUx
	 XvCzxSGK+4msA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE841810D0;
	Sun,  6 Dec 2026 12:43:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A75376B
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0C7E64070A
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tMuEhtYvqOly for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 48B38406D8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=kcwdLWqE
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 48B38406D8
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:19 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-71bec1453ddso2330040eaf.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796560998; x=1797165798;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o8s4a7hNdS3oVjmsyIH0/FvEKn798sVrZ8F27LIMz0A=;
 b=kcwdLWqEaMpxP7ck8NyOHCTKKaImFMpnRF4vFmBHiQmu1egIwscGtFIGl+6sjaqApH
 mDjYMbTbDBoSkpXi6+lYwyJWAFHWWhOkjQckZxOv9yo6AtLQKdFlC7cm5Jr4XUQSTo2/
 jSna7dGFl4jtWSgihJSSf1IxFVKSrTtIG5/xwAHxcedLxdsvthhqDrGBJfXmyD7XC/kx
 qOd2S+Epk00sCdDxMlafzpRjkb4GJJQDZRT6QYXKisls2HaCZ50+9W4zjN4ankHTTI2D
 6k/GOAlmry6mwp1zibGlKtxlVxpma4LrhojrXAJj+MS3pHrm+wT2jRveiPyzrBgNlgna
 HLLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796560998; x=1797165798;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o8s4a7hNdS3oVjmsyIH0/FvEKn798sVrZ8F27LIMz0A=;
 b=vZVx0ZllzMON+URkK/sZtyWKEShkwxtJfLO2y40TdEcO5y+S3o6OQDP7cySuqbdzxa
 pbCQpYRhwQxTmmbQfoTGfe5vrOFiw/uUVrT/Rl8kR1krDwiVYE3ZEinmltFtbJQ8CQDc
 pv+gtJFs+YRYxg0A27rrZfRTFF+Dp0/5RKltDUqWeSpnAOxIOQMnknbJJWg9jnuqYgXP
 R/8o+1spubu6pWnCbMtA4/XdPlS5sYLvl1k0lUbB4hjM4giZ1fR8XPlQB8BUpdcK8R/8
 uBYPz6UZQsE5u+zruPGwQ57Sxdt91dI73ZGl+EI1A8uM1C/oEoEaUVLULc8HAvqld2CM
 v7Hw==
X-Forwarded-Encrypted: i=1;
 AL+hErHkezHJQk/Oe8D1zOkirueDiZFQbu2pfhfYBBTfXyxfCDqZC/3NQQkjfY2+w4vznzoWAHjU4Rk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/SsJ0FDZJ88BvWdjEQ0qRExNRPacbH/XlpGBMx2yKdt+EUQpSz
 WZKV/uHfePpnNb9pSTIn39fpgDx76GfoTJHX1pcjcgOTySQZBSMZDSmO
X-Gm-Gg: AZFdTZfK1+8ZfNF+Vvg9qvRJXFGsPHR6Yoz1s1NQTwolb5untayywXpzvcLCwGIuDRC
 GF/WyR467HQ0zg9GrwxIDGcRuL8nsUV5jigyiZd2F1vfc9tGTwmZBEDHOyQS1jLSz7j7qGmJrrq
 vjmPOsT2IPjEIE0Mb10YLZBoxJymg8zgvC2lpGX6ePJNRNJmC05Vq4N6EWtc5/Cue2xgu6neHBl
 EXi7ASs9UWIDToC4JC1wRjI5otBGkIjM1Me3hNc6zyVa+FHhXtDxJoR2lgIzdLWH+3bjheDnsh7
 Uyj8A7OenGZNlkIV/umQ+Cesld7W215JsHU3Tm7h3ApWB486D1NFMNFLzjiOvZL67Ds/mnWIES+
 VkxucORQalnJiMP7yIBOX7aEkzOj3wjuH4gT4t29C5H8fQTBfdcBIwT/iueMUX2LPShle5umm5F
 72VPKT6lhpqvV7ZrBBFa6X/jpoqkNyBGq7tY9um2iuZZr8L21hHx4r7PtFfGjjJtcJrNAluCi8c
 6UYA6ee7CsNiblC0pRkRU1OHCrfzU1nZA76faU/0MqmRvRdunLvRo7KuaOAzBnnatDjISWuT2BY
 zNtypypnixRNJt5hh/DXpjtdX33w5Jbw/NDWH9PuenJ1FTwt0ipgQTa80RtQQl6K5irtaE/nvJj
 CALdMhuIGpxlSeEbtIsTmLVEiOIF4li2aTUXw5Nz+iwmLQ7jkk8cJMACnTYInJ461YObKKwtz8s
 PeDi+YObuy5OtINV4eNXcMyD6KMuXY7gWv2VHK8/+rUUkWgYBZ39ZvAMQcuoRc9xYDQ4gzflyZq
 9Qh
X-Received: by 2002:a05:6820:858a:10b0:6c0:6199:8274 with SMTP id
 006d021491bc7-71bf21ac35fmr4365411eaf.63.1796560997995; 
 Sun, 06 Dec 2026 04:43:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:04 -0700
Subject: [PATCH 07/29] mtd: nand: sunxi: report and recover from controller
 transfer errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-7-0b50b0d379ec@gmail.com>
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

