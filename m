Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42F0606A338
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WK61Lg3h;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2UoQAZv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B91880E45;
	Sun,  6 Dec 2026 12:43:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rH-VvRCRjQiE; Sun,  6 Dec 2026 12:43:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CC9EA80E5E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561004;
	b=Imd4J64gW+UHggSFsBJaMipfMuZreSCpEEcEOgD5o5hQRNF6crdXpYheBSKPdzsayW8n
	 Tzxn0z+pY2BV+c4FL6dxNoXx/2zi1DUG+NTVyOX0/4nrgeCBJ3aJ1EVcFXs4v7y6fgdlL
	 cVKka2wNOfzbVD1s6N3vOt0nr3HDztimNWp9DN7+KfvU+1Ag+9AmTV4KUeukjr7O+x28G
	 mCL44m/udHZMsHpnqhDD2P+cHyLLyE0MpdvsFB2TrPE2o13Onz/CudXoa8arUzqka2FG2
	 fgX8azVSft0HGq32MuNqshMDVAiT1APYDwTwqwukizYUQo91CVaJBd70D6J18Ea53mw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561004;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VTsGaU7rTFK3pkCP04grcS/9uz4rnuMnCt/MdNIIH7E=;
	b=JGqan6ahMBehZO1wqeMowDC8BfGQt7vYHq85htauBzQEbkk0EaAho9J4gjLWx7cBL0DQ
	 id9iNqLtYg2VzjBYOIG2MpUl7PpHl43xzQ5Lxqe97OoXvh86DhCKQIFyzARrNIop92+X2
	 mmSls0kR2wCEk7GAFe0/bzdl6mRpQPSgcAuvXjbNglZUzyxjh+UmoZ2L/I9mk+0fmvi0A
	 L4kbifiS+pURkPVYe+SdceVHQUc3sLsWSF+FYOsBpZAbb0JUYXBmeUf7ivIUAOEDowfs8
	 qjbllSLnkwn/HuI26N3d6AowHuZJW2jiFKioi9VKJuJKkqUzMETo7GbydBBD2bEe11w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561004;
	bh=VTsGaU7rTFK3pkCP04grcS/9uz4rnuMnCt/MdNIIH7E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WK61Lg3hjX5A48qCXhSkDIG9CDvEw2iX9L0J3flkNOgzK39fcZsedT6ciAbzzoTGq
	 bzamyFrys3x4z7kZ8LTpuNnL62TcWyfhBpeAdtwQXGGdGszRbHf7yqpGFEQumQQK0A
	 6+YiRZzZx8Cdnzw6L6AdKNNIv37d+08JarIvBUJBYDCyS02+JtFt3pNb78lDUp0BNu
	 06sB17y+GC9JnsRMZz8vOSZQCRs3wN+eLywm0V0WUNBZmuWRxq9+xB8dIXyaxb+IMx
	 N1l+JN8y9qLe+39LiVAf6MKNJl3Os/bxJF5XCVp6x5L96GG91HcgzuuDxf9PEN+qI4
	 ktCMWeQeNK8/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CC9EA80E5E;
	Sun,  6 Dec 2026 12:43:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 83BE0325
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 755E74070A
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5epqj0AaaKTu for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2898E406D7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2b; helo=mail-oo1-xc2b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=W2UoQAZv
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2898E406D7
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:15 +0000 (UTC)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-71aea92f666so1368323eaf.2
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796560995; x=1797165795;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VTsGaU7rTFK3pkCP04grcS/9uz4rnuMnCt/MdNIIH7E=;
 b=W2UoQAZviBnSi5QUEwYubyL0pvcE6KAhos/ldZ9lbFNz2fM4bbkNozwmVxbcFYt3IV
 4G3nqVdKs1mf4pLFgX9xvNOS87VIFUEaWvrDCjj3ALzJ9N1lm1f5vQ693RNCtHqAsjb9
 krLkbnYbj+1mZP3Ut7+yULwPlvHDNjskwOtqMhDeWjPeSzHvEewzyCnwzlBV1VHnSNz8
 qh1ljgUBOX34agZ6kmGK+A4f95CBLUD9NWVbTWIXghPcKrDOBylqTP5g8hdJw1H1qxfb
 vUTdkfYNkB5bf34sduk7/WIpUMsZZ7jBWCo7duLr2jB2YKjJ+S7qxsTp8gJrrdCEbkMH
 yXcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796560995; x=1797165795;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VTsGaU7rTFK3pkCP04grcS/9uz4rnuMnCt/MdNIIH7E=;
 b=zVLj+zbVC3lbaYAkfV/85ezxXa6RwaPK2zuHaotKuBAiASEUFs47kANS5IFW41/rER
 HVERVlnUsp9dyZFILByAbBtEuL0cqHfT9PzOeqlt8Nf625X5Jm6ZZE3r8t6h29mvB/9B
 k5ExRiulcrc1n4u1EW+f+MEQZueTM+t9+V+y1PJFauHCf8qn8acWmLh/lrYdkXx6TCk3
 FN904x4YNK8T8SCDKe5djvRGgL2NSz9KXbh2f6KdGGvmmXfF3IU9GK7BaNDu8S9M6Xkj
 SPf3IixG+dCUE49QDLnjPBl1aGwrAeiZ9DCFk1dxqvOxkR2VrqBy5TPbPPnEpmE+tEY9
 moKw==
X-Forwarded-Encrypted: i=1;
 AL+hErE7I21JFYwiIFjSojdoGGApS1VOu19oJUihTfG9hvHjavNp2XjMW4MtPpSA5aSaLEywHlpTwc4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+5v+j+2SbyH/vsiteZ4+bfroma/yMKJJxBN4vecYmFAeA34Dym
 1q1H2t8kRCva1cOBoAvxEIoTo9yRsUwnNQ0C/JJNYNojciWbni25yKFb
X-Gm-Gg: AZFdTZfJ/8CQ1EbcSjOJ18fCxbFMYSPFpLh5wSYzmOWaMZIaxulwKuLmF1xBMxyQnxg
 kH/7xGSCiR+G2S7HJgOAjWASQfmfjjv/K80/hR6DnvGAkU+WFWOT936F1WvroMvxQ8V8lqIVvic
 ytVKB/x+gkFyE54SzQ6m7i7mbnGs9DEQSHoey5y4mFWadjD1/1uWqy7Cn6Yl2fZJPYxMSN3tr56
 nrkO7Q858d5umiSOY7lAaAD/33St6Eif+Ki5Eo+15pkdp96FmVJippquagaAhIqn4CskSxpfODP
 7y9B5X0DFrUsiYFpx5vAjTfm2w9fVj6maWvTe904EKb/fT1e0Uf/d6OjUuankRoQTif91ttpcKd
 gBKNNGZzBpfkq8xt7hlVNpU+s3AzhwAypsd2QEvqjva+XMIKX+HvhpxZnL+h5dwE97+gYXHG+XP
 f70sd+8s4zO1989fmN7Jwi54dB0srsRk28dVzs+HYus/O6RO4okRK8g/0aPejSNjqLJYVm44IjY
 N6uoxkkiTyqKWpmmxM/Tg6yVEqTKni0yKJrqHcjgpJSbdN9l/GPHLNUToGoqCY6cAXJdJt7GLlR
 8+dvzXjExz74u92zyr0xWznzzRmns+I1iKff6Vn+5tEHPPxSSlD7GEipfTi3NhC/qV2PAaUaiAo
 sJd6771rzsnPn6/+MnTFEoDtnycQh0lfhuOmH/a0evvGddJPoVRrw7FjLBblkMfLSpLPfBKCOiL
 VFm5KLKRfG4K0zLHmfrhU0P9hWXF+74t43nhO732pOc2TLosNQrDdSXRZLO9fzRlXETQrOYUbSi
 kU=
X-Received: by 2002:a05:6820:1c88:b0:6b3:752a:53c9 with SMTP id
 006d021491bc7-71bf1ad6fabmr6116423eaf.2.1796560995023; 
 Sun, 06 Dec 2026 04:43:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:02 -0700
Subject: [PATCH 05/29] mtd: rawnand: account OOB bytes after each completed
 page
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-5-0b50b0d379ec@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a multi-page write fails, the returned OOB length includes the
failed page and pages never attempted. On read retry the OOB pointer
also advances before the core knows whether it will retry the page.

Count write metadata only after a successful page program and publish
the actual total. Copy read metadata only after the retry decision.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/nand_base.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 7271b6989da..2790aa10e27 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -2409,16 +2409,6 @@ read_retry:
 				memcpy(buf, chip->buffers->databuf + col, bytes);
 			}
 
-			if (unlikely(oob)) {
-				int toread = min(oobreadlen, max_oobsize);
-
-				if (toread) {
-					oob = nand_transfer_oob(chip,
-						oob, ops, toread);
-					oobreadlen -= toread;
-				}
-			}
-
 			if (chip->options & NAND_NEED_READRDY) {
 				/* Apply delay or wait for ready/busy pin */
 				if (!chip->dev_ready)
@@ -2444,6 +2434,15 @@ read_retry:
 				}
 			}
 
+			if (unlikely(oob)) {
+				int toread = min(oobreadlen, max_oobsize);
+
+				if (toread) {
+					oob = nand_transfer_oob(chip, oob, ops, toread);
+					oobreadlen -= toread;
+				}
+			}
+
 			buf += bytes;
 		} else {
 			memcpy(buf, chip->buffers->databuf + col, bytes);
@@ -3249,6 +3248,7 @@ static int nand_do_write_ops(struct mtd_info *mtd, loff_t to,
 
 	while (1) {
 		int bytes = mtd->writesize;
+		size_t oob_bytes = 0;
 		uint8_t *wbuf = buf;
 		int use_bufpoi;
 		int part_pagewr = (column || writelen < mtd->writesize);
@@ -3275,9 +3275,8 @@ static int nand_do_write_ops(struct mtd_info *mtd, loff_t to,
 		}
 
 		if (unlikely(oob)) {
-			size_t len = min(oobwritelen, oobmaxlen);
-			oob = nand_fill_oob(mtd, oob, len, ops);
-			oobwritelen -= len;
+			oob_bytes = min(oobwritelen, oobmaxlen);
+			oob = nand_fill_oob(mtd, oob, oob_bytes, ops);
 		} else {
 			/* We still need to erase leftover OOB data */
 			memset(chip->oob_poi, 0xff, mtd->oobsize);
@@ -3288,6 +3287,7 @@ static int nand_do_write_ops(struct mtd_info *mtd, loff_t to,
 		if (ret)
 			break;
 
+		oobwritelen -= oob_bytes;
 		writelen -= bytes;
 		if (!writelen)
 			break;
@@ -3307,7 +3307,7 @@ static int nand_do_write_ops(struct mtd_info *mtd, loff_t to,
 
 	ops->retlen = ops->len - writelen;
 	if (unlikely(oob))
-		ops->oobretlen = ops->ooblen;
+		ops->oobretlen = ops->ooblen - oobwritelen;
 
 err_out:
 	chip->select_chip(mtd, -1);

-- 
2.53.0

