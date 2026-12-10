Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A172606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KH6wF4oD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iA+cC3XO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E2CD982130;
	Thu, 10 Dec 2026 23:10:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W9tY2YACsaAt; Thu, 10 Dec 2026 23:10:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B06558211F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944219;
	b=DT63GjNcW2X482cOugqbaWIMVmaPh8wOzVBrfBaMS4xUL9KpDo4IQpzXBkzvRtgYknmC
	 L99Kdekw+vyq1AaRNBSu7cMpAahSo98IYtPPHo5lpmeCY2DVoWqYQm4tl76pG9GnQX5KE
	 YQgZG0U+SkX+7A7VfSeWdDVDV6eQumFnIAscIy+by7veekcd2Teo2kcdtS5sc6nO5q+56
	 fWCLrD0VyAfMFd0zrO5y/AMfJsvKIKsupxQ77tO20Xsgc2rxmbdvJdFu4k2Ld3+AkJIg9
	 ovKn5yeAMb6W2BqhtHZCrXsG1JdcnCWvR/9xrphXxqEoC4jVinl+E5HWhlu6SZq//EA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944219;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GgJjmHoMD4KpU8PZfbg8Al6wKXLBkPfsgxJqXpVVKE4=;
	b=U0Mt0YOtvXXwZPebR9+ua8qEKzexwfccRqVG+9mrWDaysGfMPsxn7nzlFPDfYo97fw2f
	 /JJ8siOmI+U/rYRHRVGRPa3tMCUOOKPfZp0J7ocm1ggi1dDqAPVNLcfmkIgB56zZcBfyp
	 RdhaqcFAN+hoEVdwjv5o/4Yp01MNmSuyeUugjBcbCAylhYFbsmbychOu3Oru1QQ7XP2pv
	 AOy5MBek6GDdOgt2Z5At0br/hlYhPBR+l6PQfqWcSX4xtYosgADpku6e4A3kLZHbeC/jm
	 dkAB+O46nEhZ69q87Pc5r5lA90A/yu0qH28krfYGH/iviUwzbI04Xa0+lC/nGz8ZqgQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944218;
	bh=GgJjmHoMD4KpU8PZfbg8Al6wKXLBkPfsgxJqXpVVKE4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KH6wF4oDifK/QajYW5PO4/UBPxiWKu1aW3mqtDE7O1TkBhvhg+pyGsi0OD1SEwnf2
	 tjtlCng/c10wdkph9EoL0TXHrb7R4pam8j4nHGdbUs5dMnF71LP2mvwam5UvGjHupN
	 +iHe0tLCpdLyynmePtlfSFL1Pkpt/2zHR1TcdgR3KGUp1zySaOuc/aL0sZJnjRrWb0
	 tvb5NtlVYD7Idu1/Kq5Z483MbGVStrPImZas693um1SICzvTAkusE1AHkKItwOYAuU
	 LTtsJ6zPHPD0r+MdxTeLvZlEQBSD06cBRU0PQsCFP0Ztbm0z5l2VG6W6Jks8rS0a6s
	 FP70HObSgrQ9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B06558211F;
	Thu, 10 Dec 2026 23:10:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B1A2778
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0CB3940658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id La0JTKXNl6St for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 204D840149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=iA+cC3XO
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 204D840149
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:51 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-70b875f6f1fso447862eaf.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944191; x=1797548991;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GgJjmHoMD4KpU8PZfbg8Al6wKXLBkPfsgxJqXpVVKE4=;
 b=iA+cC3XONJA8P9Ma80mz1sU8kyH/NCn3QOPX2ImekjTgVVroowKd0oUMwn2SAEQHIJ
 oibI/fpT4OKrEeSIh+PMqiq/6O1qbuYvZ7ARfEIwfniJ49qgzHoVeoIMdsSVBy7aNOJX
 4/sRHbH2GUNpD9B7Sh9ul6wE+euVNoCZZfpUpFXkGZXwy07wq5cyDesMVtsdLUs0WkaS
 Q7RBhAVqRCISVd6MMIMh55gmTM69ZTSwplnTTcgu05Pp+Df9JDxf0FOZZ/Uvx7POKlIq
 th7byZElvksWte8mcDLXJSTWx7HajbEU2utQYOYaMD9qixL/KDwPFLTCHRWBm6vt9J6r
 bC5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944191; x=1797548991;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GgJjmHoMD4KpU8PZfbg8Al6wKXLBkPfsgxJqXpVVKE4=;
 b=PT2dZRku2obSeBVitsKoaJIxFx2h9bU8bQLurFUnxeU+oUqdgz+0V866T1BPDR3W7L
 Sv0l3M1qkcf25SM5TRojFMZU8RfImA9wiGhg3hIrTLvJz6TWMnsA63Q3wOjM0pBG0YcL
 WjC/szIkDzkEwhufn6noIqm4HQEnO2o+qxpqARk4H/HSv+CuvEurRwDfZjp/+U9ctOqJ
 q1Z/ETFs+D5M1+T84knkTrHk08/yBadkSmdx4nAnQ+M+XdQT2h8AM52wiLVrHKaJMiD4
 txirUS3MbmX980uyjOErC3ZWawzltALntU3ShMOt4e7VCbXEvA8vi0F64dRUXkbm0anU
 FxMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFu5DUsNfx8aShilRthZvpjASgNBNpCEXhLmsQkQmy2tbFDQ3BSthrr69gcOdcyaeyhd7F3FUc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8sNc9rCF/EpqJDANmY36FwOvfVDD2ITIn/915reXz18/7UWWr3
 VKeAONMorCMj08DqDWVds+m9w8yecatf3pNXZW/+7QorR/RVa9XCewYp
X-Gm-Gg: AZFdTZdsKcpszQLJvJGsKARec4V+o9qyNuEJE2B4vvt8LUodp8qRy6wKOEo5T5zg4Tf
 iprEROanXEtk6QJI4+wLdQOipX0ytkkL6cLa9xGAYqI4o35S9oN8INL54ISCFH1YC95WqdcnnQX
 vHpLSS27EbQIueFueICkweHCEaklI5JCcXl1YilFrcLFT0ZSC/5del378sqa2OGBQURKPBQSmOb
 0ubEhSbsfw6+asy+Awz+7UQ2K1SXezCSyPbRlDdVMp6LFKrUw6Y5AAMLYDZXhj6qNeYuAbfY3xb
 k4I9iXEw+poVAWb4eRANIujOdtEehzYa/AHDYFFlRcCUYEl049K3DAMm0ulrrR/Hxkd5O0RioV4
 HwKge1SU7OT5G+U65ft6PPeTs4QB5VGwN8krVjsvtE4fBuc+QnWpFuU8f2JtzofemFVCtb6ntW0
 2GHBH1eFGYaohyqW/dv3GT3JuCVFdpCCOCmiIIk8dHQ63LIhKbDxglsxwR11A4ghfqZsZ0XGsQN
 /z3Sv7dDm1jXkHPrRYov3L3xoV13EMMtXnD1/9/Cpi7LaAzQXZak5FyHAw9D0iy5G4lZ5+PU1S9
 BmSag8nuwbtJdx5HKkokXuTuH79SGM0zMYdad+f/Im06aTv8pLjDvjvHbibVsu5b6qFg3OODqiB
 7IeJq+FFBmBzJ0MVHf2803zkztzn0wlTap1lq5xD1xZ7p5PWeZGMJ942HowONKrsbhHpUS6YQ0X
 oHTk1e9+Y/oc4JYoHuiMlnh3jhBD0dHO4ZQGN63Hx91VtTXUfAGc6yQDmtVh7gxPX6UaqY4lfBl
 ILIRFoq2NRF2/JdBS/fZdog
X-Received: by 2002:a05:6808:c2aa:b0:4d6:90f4:48b7 with SMTP id
 5614622812f47-57fc63855dcmr1055634b6e.57.1796944190817; 
 Thu, 10 Dec 2026 15:09:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:31 -0700
Subject: [PATCH v2 29/29] mtd: rawnand: apply the OOB read offset to the
 first page only
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-29-d1da81f81c67@gmail.com>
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

An OOB read starting partway through a page can copy beyond its spare
buffer in PLACE and RAW modes. In AUTO mode it can skip free bytes on
later pages and report more bytes than it copied. Both read paths
reuse the initial offset but budget a full page for every iteration.

Limit the first transfer to the available bytes after the offset,
restart at offset zero on subsequent pages, and advance oobretlen by
the bytes copied. Use the same transfer routine for OOB-only and
combined reads; retain the original request offset across chip
boundaries and on errors.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/nand_base.c | 116 ++++++++++++++++++---------------------
 1 file changed, 54 insertions(+), 62 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 6a5640a6e16..38b9ded862e 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -2236,49 +2236,48 @@ static int nand_read_page_syndrome(struct mtd_info *mtd, struct nand_chip *chip,
 /**
  * nand_transfer_oob - [INTERN] Transfer oob to client buffer
  * @chip: nand chip structure
- * @oob: oob destination address
  * @ops: oob ops structure
- * @len: size of oob to transfer
+ * @ooboffs: starting offset within this page's available OOB
  */
-static uint8_t *nand_transfer_oob(struct nand_chip *chip, uint8_t *oob,
-				  struct mtd_oob_ops *ops, size_t len)
+static int nand_transfer_oob(struct nand_chip *chip, struct mtd_oob_ops *ops,
+			     unsigned int ooboffs)
 {
-	switch (ops->mode) {
+	unsigned int avail = mtd_oobavail(nand_to_mtd(chip), ops);
+	u8 *buf = ops->oobbuf + ops->oobretlen;
+	unsigned int i;
+	size_t len, bytes;
 
+	if (ooboffs >= avail)
+		return -EINVAL;
+	len = min_t(size_t, ops->ooblen - ops->oobretlen, avail - ooboffs);
+
+	switch (ops->mode) {
 	case MTD_OPS_PLACE_OOB:
 	case MTD_OPS_RAW:
-		memcpy(oob, chip->oob_poi + ops->ooboffs, len);
-		return oob + len;
-
-	case MTD_OPS_AUTO_OOB: {
-		struct nand_oobfree *free = chip->ecc.layout->oobfree;
-		uint32_t boffs = 0, roffs = ops->ooboffs;
-		size_t bytes = 0;
+		memcpy(buf, chip->oob_poi + ooboffs, len);
+		ops->oobretlen += len;
+		return 0;
+	case MTD_OPS_AUTO_OOB:
+		for (i = 0; len && i < ARRAY_SIZE(chip->ecc.layout->oobfree); i++) {
+			const struct nand_oobfree *free = &chip->ecc.layout->oobfree[i];
 
-		for (; free->length && len; free++, len -= bytes) {
-			/* Read request not from offset 0? */
-			if (unlikely(roffs)) {
-				if (roffs >= free->length) {
-					roffs -= free->length;
-					continue;
-				}
-				boffs = free->offset + roffs;
-				bytes = min_t(size_t, len,
-					      (free->length - roffs));
-				roffs = 0;
-			} else {
-				bytes = min_t(size_t, len, free->length);
-				boffs = free->offset;
+			if (!free->length)
+				break;
+			if (ooboffs >= free->length) {
+				ooboffs -= free->length;
+				continue;
 			}
-			memcpy(oob, chip->oob_poi + boffs, bytes);
-			oob += bytes;
+			bytes = min_t(size_t, len, free->length - ooboffs);
+			memcpy(buf, chip->oob_poi + free->offset + ooboffs, bytes);
+			ops->oobretlen += bytes;
+			buf += bytes;
+			len -= bytes;
+			ooboffs = 0;
 		}
-		return oob;
-	}
+		return len ? -EIO : 0;
 	default:
-		BUG();
+		return -EINVAL;
 	}
-	return NULL;
 }
 
 /**
@@ -2333,9 +2332,8 @@ static int nand_do_read_ops(struct mtd_info *mtd, loff_t from,
 	int chipnr, page, realpage, col, bytes, aligned, oob_required;
 	struct nand_chip *chip = mtd_to_nand(mtd);
 	int ret = 0;
-	uint32_t readlen = ops->len;
-	uint32_t oobreadlen = ops->ooblen;
-	uint32_t max_oobsize = mtd_oobavail(mtd, ops);
+	size_t readlen = ops->len;
+	unsigned int ooboffs = ops->ooboffs;
 
 	uint8_t *bufpoi, *oob, *buf;
 	int use_bufpoi;
@@ -2362,7 +2360,7 @@ static int nand_do_read_ops(struct mtd_info *mtd, loff_t from,
 		if (ret)
 			break;
 		schedule();
-		bytes = min(mtd->writesize - col, readlen);
+		bytes = min_t(size_t, mtd->writesize - col, readlen);
 		aligned = (bytes == mtd->writesize);
 
 		if (!aligned)
@@ -2445,13 +2443,11 @@ read_retry:
 				}
 			}
 
-			if (unlikely(oob)) {
-				int toread = min(oobreadlen, max_oobsize);
-
-				if (toread) {
-					oob = nand_transfer_oob(chip, oob, ops, toread);
-					oobreadlen -= toread;
-				}
+			if (unlikely(oob) && ops->oobretlen < ops->ooblen) {
+				ret = nand_transfer_oob(chip, ops, ooboffs);
+				if (ret)
+					break;
+				ooboffs = 0;
 			}
 
 			buf += bytes;
@@ -2490,9 +2486,7 @@ read_retry:
 	}
 	chip->select_chip(mtd, -1);
 
-	ops->retlen = ops->len - (size_t) readlen;
-	if (oob)
-		ops->oobretlen = ops->ooblen - oobreadlen;
+	ops->retlen = ops->len - readlen;
 
 	if (ret < 0)
 		return ret;
@@ -2672,17 +2666,17 @@ static int nand_do_read_oob(struct mtd_info *mtd, loff_t from,
 	struct nand_chip *chip = mtd_to_nand(mtd);
 	unsigned int ecc_failures = mtd->ecc_stats.failed;
 	unsigned int max_bitflips = 0;
-	int readlen = ops->ooblen;
-	int len;
-	uint8_t *buf = ops->oobbuf;
+	unsigned int avail = mtd_oobavail(mtd, ops);
+	unsigned int ooboffs = ops->ooboffs;
 	int ret = 0;
 
-	pr_debug("%s: from = 0x%08Lx, len = %i\n",
-			__func__, (unsigned long long)from, readlen);
+	pr_debug("%s: from = 0x%08llx, len = %zu\n",
+		 __func__, (unsigned long long)from, ops->ooblen);
 
-	len = mtd_oobavail(mtd, ops);
+	if (!ops->ooblen)
+		return 0;
 
-	if (unlikely(ops->ooboffs >= len)) {
+	if (unlikely(ooboffs >= avail)) {
 		pr_debug("%s: attempt to start read outside oob\n",
 				__func__);
 		return -EINVAL;
@@ -2690,8 +2684,8 @@ static int nand_do_read_oob(struct mtd_info *mtd, loff_t from,
 
 	/* Do not allow reads past end of device */
 	if (unlikely(from >= mtd->size ||
-		     ops->ooboffs + readlen > ((mtd->size >> chip->page_shift) -
-					(from >> chip->page_shift)) * len)) {
+		     ops->ooblen > ((mtd->size >> chip->page_shift) -
+				    (from >> chip->page_shift)) * avail - ooboffs)) {
 		pr_debug("%s: attempt to read beyond end of device\n",
 				__func__);
 		return -EINVAL;
@@ -2716,12 +2710,11 @@ static int nand_do_read_oob(struct mtd_info *mtd, loff_t from,
 		if (ret < 0)
 			break;
 		max_bitflips = max_t(unsigned int, max_bitflips, ret);
-		len = min(len, readlen);
-		buf = nand_transfer_oob(chip, buf, ops, len);
-		readlen -= len;
-		if (!readlen)
+		ret = nand_transfer_oob(chip, ops, ooboffs);
+		if (ret || ops->oobretlen == ops->ooblen)
 			break;
 
+		ooboffs = 0;
 		/* Increment page address */
 		realpage++;
 
@@ -2735,8 +2728,6 @@ static int nand_do_read_oob(struct mtd_info *mtd, loff_t from,
 	}
 	chip->select_chip(mtd, -1);
 
-	ops->oobretlen = ops->ooblen - readlen;
-
 	if (ret < 0)
 		return ret;
 
@@ -2760,6 +2751,7 @@ static int nand_read_oob(struct mtd_info *mtd, loff_t from,
 	int ret = -ENOTSUPP;
 
 	ops->retlen = 0;
+	ops->oobretlen = 0;
 
 	/* Do not allow reads past end of device */
 	if (ops->datbuf && (from + ops->len) > mtd->size) {
@@ -2780,7 +2772,7 @@ static int nand_read_oob(struct mtd_info *mtd, loff_t from,
 		goto out;
 	}
 
-	if (!ops->datbuf)
+	if (!ops->datbuf || !ops->len)
 		ret = nand_do_read_oob(mtd, from, ops);
 	else
 		ret = nand_do_read_ops(mtd, from, ops);

-- 
2.53.0

