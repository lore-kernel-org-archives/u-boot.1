Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80236606A337
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Dd9bjE+D;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENiEObqg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 55A2340776;
	Sun,  6 Dec 2026 12:44:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nzxOKP_aLZMY; Sun,  6 Dec 2026 12:44:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6F75740714
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561045;
	b=F07zg+PUy12zsuUXocLDlXGGa/qA4fnR2VfjUfE1y3NtKrGBFuNQz4/Vo5k+baia3Z8i
	 D+b4SkWPtRHUypJF4xtJH/jDLF7+0vH4u3lTMgjctn9JcszFCFrpf6pi6xB68DItI94bp
	 bW4IztWTD7zYZqBG97tCs3e/TFAs3GEiXumkROkW9gOOoesRhHgn9vqhkjgY8ieh0X2HV
	 bFG93Pms3CPmvGbEIiOsYQubo/TEjCJTFNN67OHou9AQgySGiMfhNjbW1Ug+Nd5hN0w6r
	 X4N0Dh2GmukFy964Jy5t0WvEbcfPrFTTr3GvA4n7gWY4MQ9keq0TPjNjJlgznq63ygA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=IPaMVC1mJLrIFMN/vwsobWFnZXCWjRWS63ohfwynFE8=;
	b=auCKXDsrmn6Nt5+32kIL+Qh3zXWQaEz7VUthw6+F3Tl+rHmWd74NkAxjiMLSiNhBdHad
	 8Dq+RVejW/Tf9GQTW3DisbDxNWin5wlkAhKvZb8uLkW4CykYrmNO7dfMChRj0pWukt179
	 V9rsqrUXXARrLVX4zMxqzSgOdZUCQnqtj9UBSC+zqlmeUjp9JfgWkfrX20ZUz5Bc5mKnX
	 JnOg1k+fIkNsauseN4W8W7g5hXlpVuD4gRZa4lMF5FLdn+yC3O5OH9f8cyG0Qh2GkMAu1
	 2c1Srq5RB6GR8ooBkcMVopEqbx27G0ANDcz0l8w63ZDN/avDBMUyQTiKhFK6vFt1fGQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561045;
	bh=IPaMVC1mJLrIFMN/vwsobWFnZXCWjRWS63ohfwynFE8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Dd9bjE+DWBgfsLK0WaMUhhopuFx0TmKUWliO1rPkgv/7uIE/Jehya52uvd53QZLWL
	 v3ZCcYitnrH/tguWtlr1Auw29lTn1bp4y5poKVcN6OVeRm415/26oCsmuYDBrBVKAZ
	 SfmWA7zYdmfCtJpaAsjDf/okGZ3QkuVBLor9gxrNbHmAT7+Gw031gHb9CKwYT6lbLI
	 QBuobABY2UB9eGfCRBePO6k3PJLX5uvVDcrhoqYdOJ4C7NO+DWR8A4NCaKb7+AB0Mb
	 JWXge3iVzPZpTgISPc79xVEytbV+8WIWY4A0awqoqxuTqKrkqc3rxZgSwnjFzut+yK
	 6Ur82MuazvPJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F75740714;
	Sun,  6 Dec 2026 12:44:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E4F176B
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3AACC8120E
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R_ARuEZQMSQx for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 44AE1810F9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ENiEObqg
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 44AE1810F9
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:45 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-71ac9e15640so1645559eaf.3
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561025; x=1797165825;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IPaMVC1mJLrIFMN/vwsobWFnZXCWjRWS63ohfwynFE8=;
 b=ENiEObqghXSfLOcagJgiRa6ulM05mL6a6RITJF/dSfguQRrm2ZtCGrMcRgyfeiGb2r
 Cj5Js2TGdAVl/a99+wV2tPyAH214e/tC1GQVQxDub5CDlRmcBK4YoQEWL+2m/CIFAaB4
 C0RbXLRR139rhUjNzGk3O3bysJOXyRbUnQfVQzBgW/wAOtJ/7LhaQKkgu4o06vg4e4J3
 WzZEgHP19W8wW0tMQiOtMCWqjYJkMEaO2tTKl3lpbOBBR0tKBfDiNrjDfr8k1PRFsoZe
 z+avRC6nSyS5ovoh61jA36tASCeicW5MIReoyMIipjAgNN1d09tvem4nY6q3vbaTIgA7
 OClA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561025; x=1797165825;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IPaMVC1mJLrIFMN/vwsobWFnZXCWjRWS63ohfwynFE8=;
 b=CMeVIrPnZHMVKsRgOkgvYOBEK+tAiT8TJXABgKn3UbX1v0tU1V7pOUhZL6gT4Srvry
 6RVitRAdskazuHND+Jgb44R9G/jZK8mQy5jeIlP47IeIgoDQF25tZZWr2ZlIzWheho9t
 JPVr6B2XPhhCpZwmZSyWpJch+RbikZbaq4+dk2Nq1t4Aw541xry14k8xakHnSDLjJ7tk
 auD3XDM3Xpnf1yOLggJKojvEmgz8/vyeqWglVqz6uxqnAxw6Tg5+z3Ome1Ueh/SG+vEv
 KVVKOUnnREy5AMFPpqG+6MGOoPS24Ok4/HH4MYZcu5CwlqkyfALygkfME+RnktPbiZu/
 f2Bw==
X-Forwarded-Encrypted: i=1;
 AL+hErEWTOp8yYOO9cjgr6Clzv48ocsQe8E+xBHnyFp9yiHvUiSeIaMsIYjv4A04Jacjsw4ruk84vts=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9ilTbbdWzVumDSHMwcPhm8BXXsXrDTPfVBunWdPdBYvUmIUJcx
 vW0L/OWl4TP8bpWG5RxUIf+HmT20rYXCi0tkppFFp9ey3IYyCeQTdfs5
X-Gm-Gg: AZFdTZdvg2K6Z71qQi6TYkvQV3+LjYDyob6Sm+Az/WG1ed25MJx+Z3VxlCkgomYhwdY
 XmR1D3dRrjbau79gA/347JE+4VIJiJe5tO7B5mHisFt02k8FjxhwQGQVCgerUB9oJePhm6HoLDs
 Hq+n4TByvNA/LbexznkEW9q0WOJBlsftauMVuAYsIPnc1dbZ9b5uVthSlrWyKAx6HJjQ+MdWvMN
 OJhYHwWTtRVjmHMvV5v9AupKUMEkLKPAeHVS9rKOcdADpITDcj7F6EdUVUjEm8uvxSV4ziOJcEq
 +hxZ31zdLhjD7QzwL+oQfNonr1tplWefh8FeIdd40RBPlEHDYMsw6xNQ9HkMaIgE4eeSA8LXNG/
 kt4CD5BgfgdpZGdIn31KLvC+4L2LBlummTWL3NQgnA7CWf/tEA4mb/vRGV3W1Iui2wrPvp4W3MQ
 mb8VmWFH90HWO5WKrOxLFxh8PxO3vys7Z2OTN8PI5d/gkb1heqcsMEWZ305btlfxX789t7mL5sz
 qIE0NEV79g+XJd+NIQGVm9AoM//pvKfPTkkydb7vNUBkEOIcZbGn+JI6b/ybj3NROw6uCXGIvBe
 GYgazqDyTM2tpc0rt7M09sFhfk+kRVkyDEips4ISO2TnXh42Wcv2WXZ5dJVFnxHdA5CYPzkMBQ5
 HcZs7LcGbajLvMxxqPok20dQ1wAO/NApTYqgV+HCvL1EoXAoIMV5ta0bl1qUInNyy3DRzDc5DUB
 InChie+696Tm+h4YoDjpJboPuONWNcnK8P3iDRsDuDYdu4d+Dcg2wt/Q==
X-Received: by 2002:a05:6820:1356:b0:71b:2e57:16ee with SMTP id
 006d021491bc7-71bf208b21amr6465931eaf.64.1796561024977; 
 Sun, 06 Dec 2026 04:43:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:23 -0700
Subject: [PATCH 26/29] mtd: rawnand: report maximum bitflips on OOB-only reads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-26-0b50b0d379ec@gmail.com>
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

A single corrected bit on an OOB-only read can cause MTD to report
-EUCLEAN even when the bitflip threshold is much higher. The NAND
core checks whether the total corrected count changed and discards
the per-page result.

Return the maximum correction in any ECC step across the pages read,
as for data reads. Let MTD apply the threshold and report uncorrectable
ECC failures and I/O errors separately. Return zero from the MXC
spare-area reader, which copies bytes without reporting corrections.

On LPC32xx MLC, five means the four-bit decoder failed. Count the
failed step and still copy its spare bytes for bad-block marker scans.
Report real corrections only, and use the raw page reader for raw OOB
requests so the decoder cannot change the bytes or the ECC statistics.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/lpc32xx_nand_mlc.c | 38 ++++++++++++++++++++++-----------
 drivers/mtd/nand/raw/mxc_nand.c         |  2 +-
 drivers/mtd/nand/raw/nand_base.c        | 10 ++++-----
 include/linux/mtd/rawnand.h             |  3 ++-
 4 files changed, 33 insertions(+), 20 deletions(-)

diff --git a/drivers/mtd/nand/raw/lpc32xx_nand_mlc.c b/drivers/mtd/nand/raw/lpc32xx_nand_mlc.c
index 7779e63fa5d..d344dd8502a 100644
--- a/drivers/mtd/nand/raw/lpc32xx_nand_mlc.c
+++ b/drivers/mtd/nand/raw/lpc32xx_nand_mlc.c
@@ -301,7 +301,7 @@ static int lpc32xx_read_page_raw(struct mtd_info *mtd,
 		}
 		/* if NAND stalled, return failure */
 		if (!(status & ISR_NAND_READY))
-			return -1;
+			return -ETIMEDOUT;
 		/* copy first 512 bytes into buffer */
 		memcpy(buf+512*i, lpc32xx_nand_mlc_registers->data, 512);
 		/* copy next 6 bytes at front of OOB buffer */
@@ -312,6 +312,20 @@ static int lpc32xx_read_page_raw(struct mtd_info *mtd,
 	return 0;
 }
 
+static int lpc32xx_read_oob_raw(struct mtd_info *mtd, struct nand_chip *chip,
+				int page)
+{
+	int ret;
+
+	ret = nand_read_page_op(chip, page, 0, NULL, 0);
+	if (ret)
+		return ret;
+
+	/* The raw page reader uses the page cache as its data buffer. */
+	chip->pagebuf = -1;
+	return lpc32xx_read_page_raw(mtd, chip, chip->buffers->databuf, 1, page);
+}
+
 /**
  * lpc32xx_read_oob - read out-of-band data
  * @mtd: mtd info structure
@@ -323,11 +337,8 @@ static int lpc32xx_read_page_raw(struct mtd_info *mtd,
  * but nand_base.c will turn Mode(3) into Mode(0), so let's use Mode(0)
  * directly.
  *
- * ECC covers in- and out-of-band data and was written when out-of-band
- * data was blank. Therefore, if the out-of-band being read here is not
- * blank, then the ECC will be false and the read will return bitflips,
- * even in case of ECC failure where we will return 5 bitflips. The
- * caller should be prepared to handle this.
+ * Writing a bad-block marker after the page was programmed can invalidate
+ * its ECC. Record the failed step but still copy the OOB for marker scans.
  */
 
 static int lpc32xx_read_oob(struct mtd_info *mtd, struct nand_chip *chip,
@@ -351,14 +362,14 @@ static int lpc32xx_read_oob(struct mtd_info *mtd, struct nand_chip *chip,
 				break;
 			udelay(1);
 		}
-		/* if decoder failure, count 'one too many' bitflips */
-		if (status & ISR_DECODER_FAILURE)
-			max_bitflips = 5;
-		/* keep count of maximum bitflips performed */
-		if (status & ISR_DECODER_ERROR) {
+		if (!(status & ISR_CONTROLLER_READY))
+			return -ETIMEDOUT;
+		if (status & ISR_DECODER_FAILURE) {
+			mtd->ecc_stats.failed++;
+		} else if (status & ISR_DECODER_ERROR) {
 			err = ISR_DECODER_ERRORS(status);
-			if (err > max_bitflips)
-				max_bitflips = err;
+			mtd->ecc_stats.corrected += err;
+			max_bitflips = max(max_bitflips, err);
 		}
 		/* set read pointer to OOB area */
 		writel(0, &lpc32xx_nand_mlc_registers->robp);
@@ -573,6 +584,7 @@ void board_nand_init(void)
 	lpc32xx_chip.ecc.write_page = lpc32xx_write_page_hwecc;
 	lpc32xx_chip.ecc.write_page_raw = lpc32xx_write_page_raw;
 	lpc32xx_chip.ecc.read_oob = lpc32xx_read_oob;
+	lpc32xx_chip.ecc.read_oob_raw = lpc32xx_read_oob_raw;
 	lpc32xx_chip.ecc.write_oob = lpc32xx_write_oob;
 	lpc32xx_chip.waitfunc = lpc32xx_waitfunc;
 
diff --git a/drivers/mtd/nand/raw/mxc_nand.c b/drivers/mtd/nand/raw/mxc_nand.c
index 2182fb6c628..e23c8af1a09 100644
--- a/drivers/mtd/nand/raw/mxc_nand.c
+++ b/drivers/mtd/nand/raw/mxc_nand.c
@@ -432,7 +432,7 @@ static int mxc_nand_read_oob_syndrome(struct mtd_info *mtd,
 		host->col_addr += chip->ecc.postpad + chip->ecc.prepad;
 	}
 	_mxc_nand_enable_hwecc(mtd, 1);
-	return 1;
+	return 0;
 }
 
 static int mxc_nand_read_page_raw_syndrome(struct mtd_info *mtd,
diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index cdb0aa7b8ec..84a0af68cfb 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -2670,7 +2670,8 @@ static int nand_do_read_oob(struct mtd_info *mtd, loff_t from,
 {
 	int page, realpage, chipnr;
 	struct nand_chip *chip = mtd_to_nand(mtd);
-	struct mtd_ecc_stats stats;
+	unsigned int ecc_failures = mtd->ecc_stats.failed;
+	unsigned int max_bitflips = 0;
 	int readlen = ops->ooblen;
 	int len;
 	uint8_t *buf = ops->oobbuf;
@@ -2679,8 +2680,6 @@ static int nand_do_read_oob(struct mtd_info *mtd, loff_t from,
 	pr_debug("%s: from = 0x%08Lx, len = %i\n",
 			__func__, (unsigned long long)from, readlen);
 
-	stats = mtd->ecc_stats;
-
 	len = mtd_oobavail(mtd, ops);
 
 	if (unlikely(ops->ooboffs >= len)) {
@@ -2716,6 +2715,7 @@ static int nand_do_read_oob(struct mtd_info *mtd, loff_t from,
 		ret = nand_read_status(chip, ret);
 		if (ret < 0)
 			break;
+		max_bitflips = max_t(unsigned int, max_bitflips, ret);
 		len = min(len, readlen);
 		buf = nand_transfer_oob(chip, buf, ops, len);
 		readlen -= len;
@@ -2740,10 +2740,10 @@ static int nand_do_read_oob(struct mtd_info *mtd, loff_t from,
 	if (ret < 0)
 		return ret;
 
-	if (mtd->ecc_stats.failed - stats.failed)
+	if (mtd->ecc_stats.failed != ecc_failures)
 		return -EBADMSG;
 
-	return  mtd->ecc_stats.corrected - stats.corrected ? -EUCLEAN : 0;
+	return max_bitflips;
 }
 
 /**
diff --git a/include/linux/mtd/rawnand.h b/include/linux/mtd/rawnand.h
index d941de23cc2..a0c3b125a70 100644
--- a/include/linux/mtd/rawnand.h
+++ b/include/linux/mtd/rawnand.h
@@ -607,7 +607,8 @@ static const struct nand_ecc_caps __name = {			\
  *		requirements.
  * @write_oob_raw:	function to write chip OOB data without ECC
  * @read_oob_raw:	function to read chip OOB data without ECC
- * @read_oob:	function to read chip OOB data
+ * @read_oob:	function to read chip OOB data; returns the maximum number of
+ *		bitflips corrected in any ECC step, or a negative error
  * @write_oob:	function to write chip OOB data
  */
 struct nand_ecc_ctrl {

-- 
2.53.0

