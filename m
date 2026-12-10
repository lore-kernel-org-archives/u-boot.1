Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AF6606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qrb6EIPR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfiSSACr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C1DF360B92;
	Thu, 10 Dec 2026 23:10:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2LcbA74x7ql0; Thu, 10 Dec 2026 23:10:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BA29360B77
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944214;
	b=KoS8vv0Mk+vLlEcCqgjQ9b1ELMSFT+FUDGf99+zwMWd4CXte6gjfv3FuBhWDn462JFKb
	 n7U6oR/aqR1K/ZEufVPl8NXKNf9f2eoYjeum2foIsFgoKEasNgB5rCtkrzwIaIFxjxAnR
	 5yU4bX9WOzbXHeNZYGyTCmfBvLvEL6gzLimX2dX9jXrxqPk8mOvedER9u3PGpu4y/MXrs
	 h7ksWX9CwawFyRmmGdquHq1a6DPYTS4dee2vZ4A5Kls9+ReanunnvWQ17vHA+JSKKel+X
	 Eg/s8P2N1Wfdf89h1pmhzpNd3iH7rG3O37V/9mYgU3B7w2aMgGaa5282KYbQYHt/j7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944214;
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
	b=AH/afOgxHP9or/WEjqsN7RtltnRY2BVTwkgT+oVAfOzLhd3O8peoBT9Ssq/u3ZTWhymR
	 GV/GSQwDbnJYBox35dEonuxwR2ntjFDjbv6wqWyWUzHOYE2NecrMToTF58jD5mT2HSBmP
	 TvpB2u/catWQ7xHOcynpCpZ9EJRpH6YosOt6h5uBvdl1k4ugCnG5cNN3ExlhwFuziDCiD
	 oOeh4DYhgNZwQEeLQesqosv6lwyUZVQR/eKHP6/giooxpAz1zfQkDOxTCMIYW6gIiiyfL
	 DRGJhSZD0uqCyyRtrh6ktmpFXwU1fVhwtLn22iNKzPgWONhRCk8xuowAkeMOIyCE87Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfiSSACr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944214;
	bh=IPaMVC1mJLrIFMN/vwsobWFnZXCWjRWS63ohfwynFE8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qrb6EIPRvWqNq+RaZ7/uh/jlc+2STMZ2UfEHrFU/lLq+6uU64z6XTTGOoen7E592e
	 ijlaWF8tX0aDJslvQY0djCVwn1Fozj4C12688ZJLH3gEw9sSE6ntK4GsJ7nUnC+BGQ
	 gqymmXguw6v98ZjhpetjvqrCdy5irlMuz3aVO2s6qFv2bWy0xpPzzX6sZLSonLKt9U
	 l0hJhW16RLOYN7Sbpnkkr61hB/E29pkwc3suZyxfc6j5hsSmTvLXkGwOyuZV90GhgW
	 6qsyuOWtVVfl/3/wygyyh51zn6if3Pkivm69Xq+JrEBceKz5n8h3aFyv1EhE4jkgqR
	 Q0Df24KL1/EgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BA29360B77;
	Thu, 10 Dec 2026 23:10:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 58D2E317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1691360B99
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pp331hz_2sst for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 21CC260B7B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::231; helo=mail-oi1-x231.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=HfiSSACr
Received: from mail-oi1-x231.google.com (mail-oi1-x231.google.com
 [IPv6:2607:f8b0:4864:20::231])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 21CC260B7B
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:47 +0000 (UTC)
Received: by mail-oi1-x231.google.com with SMTP id
 5614622812f47-57e47de950fso201125b6e.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944187; x=1797548987;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IPaMVC1mJLrIFMN/vwsobWFnZXCWjRWS63ohfwynFE8=;
 b=HfiSSACrghgnUcXLSisQ37prKtuhsBbJsInCB/ZIEZ+n4/O/sAbwEZxgLp8/+6NVs/
 ruAaf/NIKCAWagM7+2iCTRCivxtXP11t5VNpz5VF5KvMJDpJRIbhR7HS3nzCxurFiv5u
 35pRnDoslL8OFDtcvzPAX3TVMLzVWPswSq2P6zIf/vyUOiI/WSrtbm2vDo/aZlj3pKrY
 bqz0uIRzg/wvvE0l7ncfUR6jGay6skKj3VTF1Sd6Qt/qzmRYBSXhY8Uu6Udky+rEO4/f
 12TPS4KCRgDvD/nraYfLtsNUnL4FRrg11UgOKxb6dUbejOUZJEZxi8MBdtHk5OowzM4Z
 KSRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944187; x=1797548987;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IPaMVC1mJLrIFMN/vwsobWFnZXCWjRWS63ohfwynFE8=;
 b=I0A3bhek7SUw0PxNFj2nuUv1hWjya70Vstsu9yqugwKFn/4K/1bXyuqVdUoHegUPOn
 jeIiJaiFwZKYkv+76juR7o6vQlojZkridAuDN3d/ZR2nDqa75LqNWQdm9k0mmYTyS2fz
 6KEAjG9vERHDzycAgAin2+KT8j3vjYC/dSanZoTzFMKMMwFuD/HQAt9NvPg41AdrUv9O
 BjhHIpClOnV1KrAii4x7Nv7ZsR957Zm5KrvzS1w7KGB1NLrWPabyOEnpa+UxYeMgPvLL
 RUldoR0jyOtSlGokaRSpxhsf1GsjZNrAYFfK3rziy/1TFYB/rGmY1ZO+luWY0RbyS7qJ
 Pf/w==
X-Forwarded-Encrypted: i=1;
 AL+hErEWJh/thmyB2LN6FTcoMeWZmAPYswMeEVL1NaBV2Cml3NaEVA1BZhpYTYFsA/JN3q9oOJ8OAwg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8xq+lB7Ihxh0aWj0b25qoFAGszRr90j8b+Pzr5ptX0AbRq2kno
 A/Wl1rU9/BJBmPsy0aEL7QJfBuRXLEX7eI6xbcZgNRxL/hxNSPeCYocl
X-Gm-Gg: AZFdTZcf8Eqmh0bO16p+c/rWMNeC3RmKBkU/wHw4s5rPLp7SmIepZI9IqeMK/+JmM3y
 AVgtvkygje1NGvKQRWD4srRq8xzNkaI9CAyzlcyR25wV6S9fIJY44tUjUbA82hvnb5WqlCG4Ro+
 MubSYOEgv8WTUfXhTSZ92VwfJAcDQZEJB9zTkMLyPyMdy4QiK9X2wxuUXdkfrn++MxKrt1kA/n6
 5fLyb/5YSfcA0E3iiRGsZl3Qbj2hX4k5US+8w980IA6eaJ2fGruH8i/SDtfqJmYqAyk1dBfL+DP
 eut4nda9qerW+nJAi3KqJ7c3WUclqvG6nCGtgiNKcfgIXW627S67olpB5Pax0NkExIBUF7UpcER
 am2z0fi+f3Mb1WRqPRAZfb1+LiVanG4Bx4/RFKleNv6igMhsrPyiyFSk3Z6GC9vy2obuN6pZ+tk
 jkAzJQtL/SOTxUtW8t1Z8KXF387aK66El+hDmhiGjWnBSF+6j45y6VWUbWpyzwVT4k/fXr4ZnTW
 /9+WQNR9e6VjfLb1wWRh6T0ma7RhI5PIim5Dxqp5ebqe2CR489aLboglELfXxtPMi2owCrE/vl/
 xS1FTz0/SmIrhYNVrE+KJOwpLsViwHbKQSK3SlfO8kBBnjhNgcuVqOb2dyuuxYTq1dkBkmN5ENG
 S37lefKP3Xu0/IEjFKjOxcuesO7qUZOcQ59+6C4ZTAJMqg7+EWIYqZ4/m7vsx59+tBf6rN5Q0Qy
 krPLmT6k9nhuMnKyLU8dsoPCD209DjC94xWcgVqeAo3y2RgKFqKi1xIrwwMwyNh5tMzHnvqOYZ5
 vM=
X-Received: by 2002:a05:6808:c136:b0:573:7a6b:f32c with SMTP id
 5614622812f47-57fc630fa1dmr1106483b6e.50.1796944186869; 
 Thu, 10 Dec 2026 15:09:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:28 -0700
Subject: [PATCH v2 26/29] mtd: rawnand: report maximum bitflips on OOB-only
 reads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-26-d1da81f81c67@gmail.com>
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

