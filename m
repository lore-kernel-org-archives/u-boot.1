Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0F8606A33F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AXL2qN/b;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rr3Y+tGN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 602FC4064B;
	Sun,  6 Dec 2026 12:44:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tm_tq286L7mM; Sun,  6 Dec 2026 12:44:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6A3A94054E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561052;
	b=SC0Edmlj4y91eycv1Oq4jsfzq1cOnYKAPfLLIMuRLZnLExmnRC68NWbf7++/aCmmCtQf
	 68UZeUtSYUy0yUCir4kJdNPPa5Uke3Vm7f335VdrVr4eh6rSDClloDz9xCkS3+ZEaisYe
	 5FkAmKqkotJVvKozuCCzI59QrVhRYC+wSIGFuaX9OyrIXRdmciIsB6XDrmyOTpRjmXnlH
	 Zxe9OJCodUFwE27/Xe2M8dbC8a2M0h+zYS+FKy2DR1eAz43yqyv7wr7aBE/f9ODQfxnrc
	 HesB+sHiLtz5sWQh5zIEdZJst/5B0s2D75ZbcHKawHRQqYcn6ry9WLSl0HnVla0St/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561052;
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
	b=bM2sICnrtPeP3WE0+kKK3XOQ16NzehM+yRymGH5v0xGoS5TiXRMHkFl/9IQLjl7QB/yU
	 5/g8bIeCY3BmnMeo7aggVLrccalCayWAddqT3uQUeEPWd9DjeGgw5UMAONd+sIAUZeLKS
	 i0slnzLR0wTBRVDmNfaYYtojEKjUWB4edwVkPlwHexQc7DQpBsSmZb0cB/e7EPKvkfIof
	 oRNoOfL10giC9qd1JQVHRKxmwVRuDZX9gqf1SdyaWpVgHXS62600gHezbbPEgGHbyfc3f
	 Kqtla4/4yhh1g2XhHanpO4yQUWIKx9GyA+tgQTytVUqMbmY6mAcLEeqQHfXOdQiigaA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561052;
	bh=GgJjmHoMD4KpU8PZfbg8Al6wKXLBkPfsgxJqXpVVKE4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AXL2qN/b09Oot4RZiTZbHwNKUw+OVpuShY8d/FF/4wdpAwWGvvAhGhbzsuF7m7+oU
	 W0NpucrJoFDyhINJNwhDAvPbRAAD/P1WnEbDiykmxcbBG08p3MEq5DFFsh78Q1ToBD
	 UHzRYjjPftKe/6/Yt9synmGxThYNsdZVEALhrcY1iCnpkOAWVKvbrSaJu6pj2sBDYX
	 MFxTv+jnXTovfADatUh3D506vhe9b5rs3GjlznwEKWd30M0ijHmmTXYm40aVhc5eJ5
	 dZcren4LkbVy638+4SCUN3SzycUD47WCKqMor5CzzdktA201oNHcxLOsF+Cbel2f5D
	 itukuE1FOd1CA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A3A94054E;
	Sun,  6 Dec 2026 12:44:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C8D552FF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AF4B6400AF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zm7tHXgYW259 for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C300C4007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=rr3Y+tGN
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C300C4007C
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:49 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-702dedeb70dso1234036eaf.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561029; x=1797165829;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GgJjmHoMD4KpU8PZfbg8Al6wKXLBkPfsgxJqXpVVKE4=;
 b=rr3Y+tGNWg59IWAzELyChIC1O1dDk9MsW1v3WXJRLGYnjevEgHgc79rE67a5uqFZvE
 Zhv4BtD0ZhBmRifxA6oSd4I6ZiRyCrjzG2Htt6IIRhj4DimZdIF8r2cTjTfrCxQy9BR5
 3PQazXdFCb697MXTvz2gJoUPXSqyGGDuFwcJ2+FVw8qrDGjI8felejk7xeWGwv9eVN0v
 B8JF/OZSagi90BAOWQ7GGlLzFrp+eCX1PYMPUNXg5ZFc6J7nmM1sXXbgjM8mTTurBTEU
 Z1NDVkkD/uFgjxHQllWsYGM3rgnjsy/jggRqLQpfAzTfg167LIdtR0r8uCFs3mf2IFch
 xWiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561029; x=1797165829;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GgJjmHoMD4KpU8PZfbg8Al6wKXLBkPfsgxJqXpVVKE4=;
 b=ur90hHJSebbB/4ChMb65ez5VJ/59RfDjKRNgHVGDJD65qRx//MYXCAE+zkQXEy1jOB
 eeK4R7+i+Yb2I4pULSYLn8tlRSlReXd9hWu1gXfkWieA5yFblFiqD2eCsvayEvugM7fE
 t4bdK2oSzs1r5BN035eZEQ2PdjrQ2v5kn56ZO7Pr4FApMGljSUtDDd8nn8dGA1rZOaM/
 czH1P/ZX+Nf5wcJgkrqwyRAh0uNMr0Q+yJ9liHlY5zsK6XQBT+MyNVCY6062FjhZTTcx
 gS5kSV1P8Sh9Ujoysm4QkOwnH2dlVTl1k4FTY4LWo0HP0MOyBKsMhZGwqNKO/LwlMOHn
 r3jw==
X-Forwarded-Encrypted: i=1;
 AL+hErEL2oREi7GMYUfiOxVdvgLUyjjsjyFGpVHjTkct+w7UpqLtiEMQQ393WXzAE6xFD0SSRqxZHQc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8pZk5T6JqsiLsyqAi4RWnLWGVsoAkfr0XmoQoreJzIflhaeTYq
 CWu37oIr0hrjsTahFwN4xsEgVqSuiQG8qsdMhkwvKLSIAsOYlxYcuQdh4jwMgRfP
X-Gm-Gg: AZFdTZe69OIeia/owrAlYA6R7brmPgluvJBWtof69IW6Y6irWzNgVZBlFxjlaltNGTj
 Q7m4NsMmI1ljS/gezM7h3134AAITrQ5MbK8LeuY3W4IoRfsyG83SgaVtoR3VWtGJiX6sEYmZzWr
 0cwS+w3NZhcmfvY1BKnQLpnw0rIh9PEj0K2UZnf7qv5ELj9HBv0URspH1ZPDgIUHPp4Q/X27x7m
 iZdBvdrXTGvin0wbUSYs7KFLn8paNxJ9SpdPLvNDEbjhpcXCBIh7y9UVzXzXBJyLgH5mlfO09YU
 HfsgS/0AF2RZKqjzQWatYQso9gZ5bdeA2TtTTn1jMYmuU4zwE4wO6w8oZBlk3k5FzP41Rot5cmS
 ULSRcLV3rrRX1nVPHKSds7zMlziFR2C/JDLPsJTJEVLs3eA8FxpGZ4xEoJcFFt8883u38cOJ1aD
 5IT7so6NAlw4ig00cfMfhUJY9QFUEQeOheuYrYu3rvIGEAnC5KlZrGXldIVAQAtKH7mxA8vjcPF
 UFPoaeL/1RW0tBgcJBJZdaKMnk72p4d7raLyTvkfohQCHDnNXlCdgjznzSqizBTZupDBqUXOLKG
 u6ePew7UVY6bUQiu7WHa159elmmnuvjFh8fOITYgpSADfxI6j5P4ft7LHUH3l3jSh16zRn81qUb
 xw32hbZ9q6DEdd6SlvyVPvfOyGwkDSjz9qPRV9ZKMIS20Vl3qerZE0GoK13+LpvTseBLDC2LHKY
 FM/kbBxXQkir9xcB4iR75M4C35kJ9r1e+Nf9VOe5W6EenxvWStP/C02w==
X-Received: by 2002:a05:6820:1629:b0:6fc:4051:d2d7 with SMTP id
 006d021491bc7-71bf2063399mr6562458eaf.38.1796561028722; 
 Sun, 06 Dec 2026 04:43:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:26 -0700
Subject: [PATCH 29/29] mtd: rawnand: apply the OOB read offset to the first
 page only
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-29-0b50b0d379ec@gmail.com>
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

