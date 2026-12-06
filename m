Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F65D606A335
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bEkkDfSB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EuTicKhY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C0308122F;
	Sun,  6 Dec 2026 12:44:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id davuc77koi6C; Sun,  6 Dec 2026 12:44:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E80C781E90
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561043;
	b=sjtF9J1omEuU3ULgQoy2Z9jODVGTnHKFUlgfpHpYtRUmUNZPa0KD+mNWcE1eNVBAPOfM
	 x3v1eIjDEdB6VrWvFvmN2BpxBdw4pi3H9cu5A8taXmdfGHwb5ENZgURJvEK71YaGX8+0h
	 S/6iNgMdUOFQcINEqOhy0ioBGU2jmUPGcEwR3n4xFpF7LLieFW50zb1rx441KI/P+7nVc
	 ULY240fpL+Xe75h+THFYmFbtYMdIl1ce7Pnp6gr3t1r2TYZjVQXDbI9tAqoixxJKEHFDr
	 c3BLLj75E08bK6pF40a4xswH+qhzF2xnONYLdQTVVpo3UWZEpXXax1SkiB2NbvI2Y7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561043;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=p45GCDTn6P+DK9/chU2VPxM9Nj+4ThaJdALXOCYwvFg=;
	b=hsd0mmO5PQOH+RwidoDIykLWX2yq4bMTs1BrWEYxzUOkoAsvdkiLt7EPcB8zXltuqjGa
	 Rg/fNxL+gz6DpwVUgqdCsOj47YlU9WxF6hdAkRFqVsnyxI1ycz5xliNNnEtp5gfRujc39
	 +djTL1kggklfbmk/rzx8HxZdauNCjrDkylaOh9sZghuAKkgx1a6TN1vXcBpViUGkmOtT7
	 FEfmk7/A6/nxWjxYp0gijYl9FKVTjL1XvNhzwWiqPLr/zd6/e0ERCq4t4TuZcdjsvEk9L
	 3B5OlD1G2a1SGBRSqftjAUzDbqtkZ4UZkWuZvkHC+WVYdgkjtYbKldzM0m89sVpgBng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EuTicKhY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561043;
	bh=p45GCDTn6P+DK9/chU2VPxM9Nj+4ThaJdALXOCYwvFg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bEkkDfSBMife6eMiH5vaHV0qsXSnJimf/jcAdFTSYmfcaToh7oSR1HIvqnn013f7j
	 Ix475Xi473aq31G6XM5JkQ3Y8RKHOJ9BAID+1Ml3RGOpJWn5QfUkfTHMCd7ejsApWn
	 FjIc49e0tU2mQ6TJ8UGsjkXRWfsK9gXqbhciRk1v7UpPQ1OH8EIsZJEMo6FMxgW4Hm
	 z0ZpXMBM0UJ9FePFl66EYvu6MdVcjDuR44gtdKLtIzmWqpWusaGLelkMeSUqO0HPT/
	 q/rVUOcJptKuftkZBNbbZJPVAB2nMuVXlVs68Tk5ORpLfQyyCaAnFzPjxzm6ETjA9c
	 wGicazrOAaRug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E80C781E90;
	Sun,  6 Dec 2026 12:44:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 931C12FF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7941280EA9
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bouOILkFnQBO for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D39D58122D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=EuTicKhY
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D39D58122D
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:44 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-716d052dc23so1041669eaf.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561023; x=1797165823;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p45GCDTn6P+DK9/chU2VPxM9Nj+4ThaJdALXOCYwvFg=;
 b=EuTicKhY+Q8LzVFmx9ZUC799x+ulLTc0Yja7ompZsZ1ghgi2RHiQ29Rrf74HufQmpF
 ZSJ0b1mS/RzIR9iNeaByqfX+DRUCluU7sAsSxvFvLk+6N1SGtaLeg4ohPpb7tD2+E7RP
 zxzuq+Tv6lYW4bGa4eTjsT7GlQj2vb9VR0Jki5waxo74GtxTJ4fRYXVvY5Ov3ky7rtY2
 QlkLJtzt7F54DuSU9ZRlFdrvCkEQa31cowLvOSYj/5QUmUNf5v8zoxJ23hsT96EgFjEy
 78dKv1zXoNabK9oamtzW5va/5taB4M8RyCsMIt9YhfSY7QmtWcf1GzCKazGXDewZu+6L
 LEHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561023; x=1797165823;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=p45GCDTn6P+DK9/chU2VPxM9Nj+4ThaJdALXOCYwvFg=;
 b=EcFMJFwABWC6NR74zwytfwUcVjfuTWAEYroRp/lomnTcpRnNjYmMsZFJ5R5bqrVa49
 i8KeQddcazMbtIPWM+qpjEbeaPO72AreaKhJd+UzktquTC+GVrdcxHalSYYESx7oEcD0
 S04NFG9T9xnfBc6+W9w4kTvrT8djVuhgcVg3bWXR2TcQ4GhblqJX4GHJEVDv/cBifmeF
 E3IykbOAnXtu6c5K/lthYgdvsVWWYNxnM8nRgcfewNuxmsh+qfTfgzdY/6NPTUqkDnyK
 FQCOSKz3s5Vfw9Lkb1RSOwAx4tS9QtxVzxZ/8faLkW1x36n/ImDd1jjlDy0Ip5rPKC71
 5Epg==
X-Forwarded-Encrypted: i=1;
 AL+hErGZAMyPVAtZysovKhq3NfFooAs7eM4tPeORfM6P0VtY5VKhC9YIqTQwJeW6rUefLPAC+tJJTIE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z81mj+jSl4EeZBufzUHlZhy1kko/S2XQ56IkNUYJjYcwLqokVfI
 UXIpXJl+Bs2XrqkbLLTeQvihPkkRaAGv9s15jRkvlLk+vqrYui3q2xgE
X-Gm-Gg: AZFdTZdlUEwWzNjpPY8sW050RwDdglN9Dw0xjeCPFjTJ9qhNatMcnLkjIYcgngn4Dzt
 2aJmGHLvdkWJqdJiK/ZJODTmgkuzLuYlcx4kWR0nDbxExm/iz2KC5VFNXpjdDFTDTHRIMsa7gfI
 N7NGgAZQSdSLdN/Tjx13EWGntN4vK2SkyB7932DlYnN3Zp7JEe12w8GUe9jySyuAewl0U5tCnBK
 yWxp5PKCTXjceh8cSjCb1SMc00veT1MmOsE7laMlTlMBt4xugDpQNlxkdp9ojtHpDLtc2me521Y
 yovopB2yDAJjt/t7Ob2x1SB2W1bauwKsH18N+2NtOX8ZdY8rchiFqmHQEQFtHvNALcWoDn7M99I
 hWsXfK5NURvfTO5jrATjnxWaLr3PMKPzgHUcEvrRE0kwUZjE9o8/buV3l3v9TElCXZQk/iiV1Sc
 zK/zObH/BWsyisW6+tawdxzYAtVeeslqZydf3yK1eKXkBGXHwKIGPGJVkse8LUJG6mpxV4d/8AB
 dIAjV7O0dfTZI8/m2reW/qdh21QLROjremTbatgvYBiRm++CeV0NZX7m8OEZGT/BRua//buWNn5
 ddRMnuF0/3dVGnE7MX18ByyuJNki/0FiuhF5XY4eaeqcUuCaxVEbNThNYPsBERDaH8MKzcg2zw1
 hINCskcvRY+B9vXlmgPniPhhC06ukZ8OkUgu8dVG3/5/rfmPXBcKNWn5akosPnfohCs+UIHxUnA
 /DjFBegJI8SmalO8CZSmO4+H1oN9d4YJji1XUpBl5inhJnbb7Az50dzA==
X-Received: by 2002:a05:6820:55d6:10b0:716:cb30:8a47 with SMTP id
 006d021491bc7-71bf22d2c81mr4037272eaf.77.1796561023531; 
 Sun, 06 Dec 2026 04:43:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:22 -0700
Subject: [PATCH 25/29] mtd: rawnand: propagate ready timeouts through
 legacy NAND I/O
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-25-0b50b0d379ec@gmail.com>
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

When a NAND stays busy without setting FAIL, a program or erase can
report success. The default wait only warns about a busy status, and
several callers test the FAIL bit even on negative return values.
An errno such as -ETIMEDOUT has that bit clear.

Return a timeout from pin and status polling. Let the core record the
first error in the same latch as the sunxi controller so void command
callbacks stop the current transfer and the next request runs recovery.
Preserve the ECC result when a post-read wait succeeds.

Decode waitfunc errors before testing status bits. Use the common
program-confirm path where drivers previously issued the same command
and decoded the status themselves. Preserve erase errors and the failing
block address at the MTD interface.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/atmel/nand-controller.c |   7 +-
 drivers/mtd/nand/raw/davinci_nand.c          |   8 +-
 drivers/mtd/nand/raw/denali.c                |   6 +-
 drivers/mtd/nand/raw/mxc_nand.c              |   6 +-
 drivers/mtd/nand/raw/mxs_nand.c              |   7 +-
 drivers/mtd/nand/raw/nand_base.c             | 184 +++++++++++++--------------
 drivers/mtd/nand/raw/nand_util.c             |  17 +--
 drivers/mtd/nand/raw/sunxi_nand.c            |   7 +-
 drivers/mtd/nand/raw/zynq_nand.c             |   8 +-
 include/linux/mtd/rawnand.h                  |  10 +-
 10 files changed, 108 insertions(+), 152 deletions(-)

diff --git a/drivers/mtd/nand/raw/atmel/nand-controller.c b/drivers/mtd/nand/raw/atmel/nand-controller.c
index d6e940d4a90..9a1b859fa05 100644
--- a/drivers/mtd/nand/raw/atmel/nand-controller.c
+++ b/drivers/mtd/nand/raw/atmel/nand-controller.c
@@ -857,11 +857,8 @@ static int atmel_hsmc_nand_pmecc_write_pg(struct nand_chip *chip,
 		dev_err(nc->base.dev, "Failed to program NAND page (err = %d)\n",
 			ret);
 
-	status = chip->waitfunc(mtd, chip);
-	if (status & NAND_STATUS_FAIL)
-		return -EIO;
-
-	return ret;
+	status = nand_wait_for_completion(chip);
+	return ret ?: status;
 }
 
 static int
diff --git a/drivers/mtd/nand/raw/davinci_nand.c b/drivers/mtd/nand/raw/davinci_nand.c
index d4daf06b8de..cc2044facfa 100644
--- a/drivers/mtd/nand/raw/davinci_nand.c
+++ b/drivers/mtd/nand/raw/davinci_nand.c
@@ -394,13 +394,7 @@ static int nand_davinci_write_page(struct mtd_info *mtd, struct nand_chip *chip,
 		goto err;
 	}
 
-	chip->cmdfunc(mtd, NAND_CMD_PAGEPROG, -1, -1);
-	status = chip->waitfunc(mtd, chip);
-
-	if (status & NAND_STATUS_FAIL) {
-		ret = -EIO;
-		goto err;
-	}
+	ret = nand_prog_page_end_op(chip);
 
 err:
 	/* restore ECC layout */
diff --git a/drivers/mtd/nand/raw/denali.c b/drivers/mtd/nand/raw/denali.c
index 39cb641e0b3..fc8b2d7db9a 100644
--- a/drivers/mtd/nand/raw/denali.c
+++ b/drivers/mtd/nand/raw/denali.c
@@ -749,16 +749,12 @@ static int denali_write_oob(struct mtd_info *mtd, struct nand_chip *chip,
 			    int page)
 {
 	struct denali_nand_info *denali = mtd_to_denali(mtd);
-	int status;
 
 	denali_reset_irq(denali);
 
 	denali_oob_xfer(mtd, chip, page, 1);
 
-	chip->cmdfunc(mtd, NAND_CMD_PAGEPROG, -1, -1);
-	status = chip->waitfunc(mtd, chip);
-
-	return status & NAND_STATUS_FAIL ? -EIO : 0;
+	return nand_prog_page_end_op(chip);
 }
 
 static int denali_read_page(struct mtd_info *mtd, struct nand_chip *chip,
diff --git a/drivers/mtd/nand/raw/mxc_nand.c b/drivers/mtd/nand/raw/mxc_nand.c
index 0750b38f708..2182fb6c628 100644
--- a/drivers/mtd/nand/raw/mxc_nand.c
+++ b/drivers/mtd/nand/raw/mxc_nand.c
@@ -553,7 +553,7 @@ static int mxc_nand_write_oob_syndrome(struct mtd_info *mtd,
 	struct mxc_nand_host *host = nand_get_controller_data(chip);
 	int eccpitch = chip->ecc.bytes + chip->ecc.prepad + chip->ecc.postpad;
 	int length = mtd->oobsize;
-	int i, len, status, steps = chip->ecc.steps;
+	int i, len, steps = chip->ecc.steps;
 	const uint8_t *bufpoi = chip->oob_poi;
 
 	chip->cmdfunc(mtd, NAND_CMD_SEQIN, mtd->writesize, page);
@@ -568,9 +568,7 @@ static int mxc_nand_write_oob_syndrome(struct mtd_info *mtd,
 	if (length > 0)
 		chip->write_buf(mtd, bufpoi, length);
 
-	chip->cmdfunc(mtd, NAND_CMD_PAGEPROG, -1, -1);
-	status = chip->waitfunc(mtd, chip);
-	return status & NAND_STATUS_FAIL ? -EIO : 0;
+	return nand_prog_page_end_op(chip);
 }
 
 static int mxc_nand_write_page_raw_syndrome(struct mtd_info *mtd,
diff --git a/drivers/mtd/nand/raw/mxs_nand.c b/drivers/mtd/nand/raw/mxs_nand.c
index fecf1f5ba91..5ed8ae24071 100644
--- a/drivers/mtd/nand/raw/mxs_nand.c
+++ b/drivers/mtd/nand/raw/mxs_nand.c
@@ -1095,13 +1095,8 @@ static int mxs_nand_ecc_write_oob(struct mtd_info *mtd, struct nand_chip *nand,
 	/* Write the block mark. */
 	nand->cmdfunc(mtd, NAND_CMD_SEQIN, mtd->writesize, page);
 	nand->write_buf(mtd, &block_mark, 1);
-	nand->cmdfunc(mtd, NAND_CMD_PAGEPROG, -1, -1);
 
-	/* Check if it worked. */
-	if (nand->waitfunc(mtd, nand) & NAND_STATUS_FAIL)
-		return -EIO;
-
-	return 0;
+	return nand_prog_page_end_op(nand);
 }
 
 /*
diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 4a93eb0eca3..cdb0aa7b8ec 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -546,28 +546,48 @@ static int nand_block_checkbad(struct mtd_info *mtd, loff_t ofs, int allowbbt)
 #endif
 }
 
+static int nand_io_status(struct nand_chip *chip, int ret)
+{
+	return chip->legacy_io_error && *chip->legacy_io_error ?
+		*chip->legacy_io_error : ret;
+}
+
+/* A legacy cmdfunc cannot return a timeout to its caller. */
+static int nand_latch_io_error(struct nand_chip *chip, int err)
+{
+	if (chip->legacy_io_error && !*chip->legacy_io_error)
+		*chip->legacy_io_error = err;
+
+	return nand_io_status(chip, err);
+}
+
 /**
  * nand_wait_ready - [GENERIC] Wait for the ready pin after commands.
  * @mtd: MTD device structure
  *
- * Wait for the ready pin after a command, and warn if a timeout occurs.
+ * Return: zero when ready, or a negative error.
  */
-void nand_wait_ready(struct mtd_info *mtd)
+int nand_wait_ready(struct mtd_info *mtd)
 {
 	struct nand_chip *chip = mtd_to_nand(mtd);
 	u32 timeo = (CONFIG_SYS_HZ * 400) / 1000;
-	u32 time_start;
-
-	time_start = get_timer(0);
-	/* Wait until command is processed or timeout occurs */
-	while (get_timer(time_start) < timeo) {
-		if (chip->dev_ready)
-			if (chip->dev_ready(mtd))
+	u32 time_start = get_timer(0);
+	int ready;
+
+	if (chip->dev_ready) {
+		for (;;) {
+			ready = nand_io_status(chip, chip->dev_ready(mtd));
+			if (ready < 0)
+				return nand_latch_io_error(chip, ready);
+			if (ready)
+				return 0;
+			if (get_timer(time_start) >= timeo)
 				break;
+		}
 	}
 
-	if (!chip->dev_ready || !chip->dev_ready(mtd))
-		pr_warn("timeout while waiting for chip to become ready\n");
+	pr_warn("timeout while waiting for chip to become ready\n");
+	return nand_latch_io_error(chip, -ETIMEDOUT);
 }
 EXPORT_SYMBOL_GPL(nand_wait_ready);
 
@@ -578,26 +598,29 @@ EXPORT_SYMBOL_GPL(nand_wait_ready);
  *
  * Wait for status ready (i.e. command done) or timeout.
  */
-static void nand_wait_status_ready(struct mtd_info *mtd, unsigned long timeo)
+static int nand_wait_status_ready(struct mtd_info *mtd, unsigned long timeo)
 {
-	register struct nand_chip *chip = mtd_to_nand(mtd);
+	struct nand_chip *chip = mtd_to_nand(mtd);
 	u32 time_start;
+	u8 status;
 	int ret;
 
 	timeo = (CONFIG_SYS_HZ * timeo) / 1000;
 	time_start = get_timer(0);
-	while (get_timer(time_start) < timeo) {
-		u8 status;
-
+	for (;;) {
 		ret = nand_read_data_op(chip, &status, sizeof(status), true);
+		ret = nand_io_status(chip, ret);
 		if (ret)
-			return;
-
+			return nand_latch_io_error(chip, ret);
 		if (status & NAND_STATUS_READY)
+			return status;
+		if (get_timer(time_start) >= timeo)
 			break;
 		schedule();
 	}
-};
+
+	return nand_latch_io_error(chip, -ETIMEDOUT);
+}
 
 /**
  * nand_command - [DEFAULT] Send command to NAND device
@@ -890,7 +913,6 @@ static void panic_nand_wait(struct mtd_info *mtd, struct nand_chip *chip,
  */
 static int nand_wait(struct mtd_info *mtd, struct nand_chip *chip)
 {
-	unsigned long timeo = 400;
 	u8 status;
 	int ret;
 
@@ -903,36 +925,38 @@ static int nand_wait(struct mtd_info *mtd, struct nand_chip *chip)
 	ndelay(100);
 
 	ret = nand_status_op(chip, NULL);
+	ret = nand_io_status(chip, ret);
 	if (ret)
-		return ret;
+		goto out;
 
-	u32 timer = (CONFIG_SYS_HZ * timeo) / 1000;
-	u32 time_start;
+	if (!chip->dev_ready) {
+		ret = nand_wait_status_ready(mtd, 400);
+		goto out;
+	}
 
-	time_start = get_timer(0);
-	while (get_timer(time_start) < timer) {
-		if (chip->dev_ready) {
-			if (chip->dev_ready(mtd))
-				break;
-		} else {
-			ret = nand_read_data_op(chip, &status,
-						sizeof(status), true);
-			if (ret)
-				return ret;
+	ret = nand_wait_ready(mtd);
+	if (ret)
+		goto out;
 
-			if (status & NAND_STATUS_READY)
-				break;
-		}
-	}
+	ret = nand_read_data_op(chip, &status, sizeof(status), true);
+	ret = nand_io_status(chip, ret);
+	if (!ret)
+		ret = status & NAND_STATUS_READY ? status :
+			nand_latch_io_error(chip, -ETIMEDOUT);
+out:
 	led_trigger_event(nand_led_trigger, LED_OFF);
+	return ret;
+}
 
-	ret = nand_read_data_op(chip, &status, sizeof(status), true);
-	if (ret)
-		return ret;
+/* Legacy waitfuncs return a NAND status byte or a negative errno. */
+int nand_wait_for_completion(struct nand_chip *chip)
+{
+	int status = chip->waitfunc(nand_to_mtd(chip), chip);
+
+	if (status < 0)
+		return status;
 
-	/* This can happen if in case of timeout or buggy dev_ready */
-	WARN_ON(!(status & NAND_STATUS_READY));
-	return status;
+	return status & NAND_STATUS_FAIL ? -EIO : 0;
 }
 
 /**
@@ -1261,15 +1285,10 @@ EXPORT_SYMBOL_GPL(nand_prog_page_begin_op);
 int nand_prog_page_end_op(struct nand_chip *chip)
 {
 	struct mtd_info *mtd = nand_to_mtd(chip);
-	int status;
 
 	chip->cmdfunc(mtd, NAND_CMD_PAGEPROG, -1, -1);
 
-	status = chip->waitfunc(mtd, chip);
-	if (status & NAND_STATUS_FAIL)
-		return -EIO;
-
-	return 0;
+	return nand_wait_for_completion(chip);
 }
 EXPORT_SYMBOL_GPL(nand_prog_page_end_op);
 
@@ -1291,7 +1310,6 @@ int nand_prog_page_op(struct nand_chip *chip, unsigned int page,
 		      unsigned int len)
 {
 	struct mtd_info *mtd = nand_to_mtd(chip);
-	int status;
 
 	if (!len || !buf)
 		return -EINVAL;
@@ -1301,13 +1319,8 @@ int nand_prog_page_op(struct nand_chip *chip, unsigned int page,
 
 	chip->cmdfunc(mtd, NAND_CMD_SEQIN, offset_in_page, page);
 	chip->write_buf(mtd, buf, len);
-	chip->cmdfunc(mtd, NAND_CMD_PAGEPROG, -1, -1);
 
-	status = chip->waitfunc(mtd, chip);
-	if (status & NAND_STATUS_FAIL)
-		return -EIO;
-
-	return 0;
+	return nand_prog_page_end_op(chip);
 }
 EXPORT_SYMBOL_GPL(nand_prog_page_op);
 
@@ -1437,19 +1450,11 @@ int nand_erase_op(struct nand_chip *chip, unsigned int eraseblock)
 	struct mtd_info *mtd = nand_to_mtd(chip);
 	unsigned int page = eraseblock <<
 			    (chip->phys_erase_shift - chip->page_shift);
-	int status;
 
 	chip->cmdfunc(mtd, NAND_CMD_ERASE1, -1, page);
 	chip->cmdfunc(mtd, NAND_CMD_ERASE2, -1, -1);
 
-	status = chip->waitfunc(mtd, chip);
-	if (status < 0)
-		return status;
-
-	if (status & NAND_STATUS_FAIL)
-		return -EIO;
-
-	return 0;
+	return nand_wait_for_completion(chip);
 }
 EXPORT_SYMBOL_GPL(nand_erase_op);
 
@@ -1470,17 +1475,13 @@ static int nand_set_features_op(struct nand_chip *chip, u8 feature,
 {
 	struct mtd_info *mtd = nand_to_mtd(chip);
 	const u8 *params = data;
-	int i, status;
+	int i;
 
 	chip->cmdfunc(mtd, NAND_CMD_SET_FEATURES, feature, -1);
 	for (i = 0; i < ONFI_SUBFEATURE_PARAM_LEN; ++i)
 		chip->write_byte(mtd, params[i]);
 
-	status = chip->waitfunc(mtd, chip);
-	if (status & NAND_STATUS_FAIL)
-		return -EIO;
-
-	return 0;
+	return nand_wait_for_completion(chip);
 }
 
 /**
@@ -2304,11 +2305,18 @@ static int nand_setup_read_retry(struct mtd_info *mtd, int retry_mode)
 	return chip->setup_read_retry(mtd, retry_mode);
 }
 
-static int nand_io_status(struct nand_chip *chip, int ret)
+/* Keep the ECC result if the optional post-read wait completes. */
+static int nand_read_status(struct nand_chip *chip, int ret)
 {
-	int err = chip->get_io_error ? chip->get_io_error(chip) : 0;
+	ret = nand_io_status(chip, ret);
+	if (ret < 0 || !(chip->options & NAND_NEED_READRDY))
+		return ret;
+
+	if (chip->dev_ready)
+		return nand_wait_ready(nand_to_mtd(chip)) ?: ret;
 
-	return err ?: ret;
+	udelay(chip->chip_delay);
+	return ret;
 }
 
 /**
@@ -2396,13 +2404,7 @@ read_retry:
 			else
 				ret = chip->ecc.read_page(mtd, chip, bufpoi,
 							  oob_required, page);
-			if (ret >= 0 && (chip->options & NAND_NEED_READRDY)) {
-				if (!chip->dev_ready)
-					udelay(chip->chip_delay);
-				else
-					nand_wait_ready(mtd);
-			}
-			ret = nand_io_status(chip, ret);
+			ret = nand_read_status(chip, ret);
 			if (ret < 0) {
 				if (use_bufpoi)
 					/* Invalidate page cache */
@@ -2711,15 +2713,7 @@ static int nand_do_read_oob(struct mtd_info *mtd, loff_t from,
 		else
 			ret = chip->ecc.read_oob(mtd, chip, page);
 
-		if (ret >= 0 && (chip->options & NAND_NEED_READRDY)) {
-			/* Apply delay or wait for ready/busy pin */
-			if (!chip->dev_ready)
-				udelay(chip->chip_delay);
-			else
-				nand_wait_ready(mtd);
-		}
-
-		ret = nand_io_status(chip, ret);
+		ret = nand_read_status(chip, ret);
 		if (ret < 0)
 			break;
 		len = min(len, readlen);
@@ -3526,7 +3520,8 @@ static int nand_erase(struct mtd_info *mtd, struct erase_info *instr)
 int nand_erase_nand(struct mtd_info *mtd, struct erase_info *instr,
 		    int allowbbt)
 {
-	int page, status, pages_per_block, ret, chipnr;
+	int page, status, pages_per_block, chipnr;
+	int ret = -EIO;
 	struct nand_chip *chip = mtd_to_nand(mtd);
 	loff_t len;
 
@@ -3588,7 +3583,9 @@ int nand_erase_nand(struct mtd_info *mtd, struct erase_info *instr,
 		status = chip->erase(mtd, page & chip->pagemask);
 
 		/* See if block erase succeeded */
-		if (status & NAND_STATUS_FAIL) {
+		if (status < 0 || (status & NAND_STATUS_FAIL)) {
+			if (status < 0)
+				ret = status;
 			pr_debug("%s: failed erase, page 0x%08x\n",
 					__func__, page);
 			instr->state = MTD_ERASE_FAILED;
@@ -3609,11 +3606,10 @@ int nand_erase_nand(struct mtd_info *mtd, struct erase_info *instr,
 		}
 	}
 	instr->state = MTD_ERASE_DONE;
+	ret = 0;
 
 erase_exit:
 
-	ret = instr->state == MTD_ERASE_DONE ? 0 : -EIO;
-
 	/* Deselect and wake up anyone waiting on the device */
 	chip->select_chip(mtd, -1);
 	nand_release_device(mtd);
diff --git a/drivers/mtd/nand/raw/nand_util.c b/drivers/mtd/nand/raw/nand_util.c
index dd79bfdb5de..c595891bbd5 100644
--- a/drivers/mtd/nand/raw/nand_util.c
+++ b/drivers/mtd/nand/raw/nand_util.c
@@ -219,7 +219,6 @@ int nand_erase_opts(struct mtd_info *mtd,
 int nand_lock(struct mtd_info *mtd, int tight)
 {
 	int ret = 0;
-	int status;
 	struct nand_chip *chip = mtd_to_nand(mtd);
 
 	/* select the NAND device */
@@ -237,13 +236,8 @@ int nand_lock(struct mtd_info *mtd, int tight)
 		      (tight ? NAND_CMD_LOCK_TIGHT : NAND_CMD_LOCK),
 		      -1, -1);
 
-	/* call wait ready function */
-	status = chip->waitfunc(mtd, chip);
-
-	/* see if device thinks it succeeded */
-	if (status & 0x01) {
+	if (nand_wait_for_completion(chip))
 		ret = -1;
-	}
 
  out:
 	/* de-select the NAND device */
@@ -314,7 +308,6 @@ int nand_unlock(struct mtd_info *mtd, loff_t start, size_t length,
 {
 	int ret = 0;
 	int chipnr;
-	int status;
 	int page;
 	struct nand_chip *chip = mtd_to_nand(mtd);
 
@@ -378,14 +371,8 @@ int nand_unlock(struct mtd_info *mtd, loff_t start, size_t length,
 
 	chip->cmdfunc(mtd, NAND_CMD_UNLOCK2, -1, page & chip->pagemask);
 
-	/* call wait ready function */
-	status = chip->waitfunc(mtd, chip);
-	/* see if device thinks it succeeded */
-	if (status & 0x01) {
-		/* there was an error */
+	if (nand_wait_for_completion(chip))
 		ret = -1;
-		goto out;
-	}
 
  out:
 	/* de-select the NAND device */
diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index dfe3616b69d..63e15265f13 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -578,11 +578,6 @@ failed:
 static int sunxi_nand_chip_reset(struct sunxi_nfc *nfc,
 				 struct sunxi_nand_chip *chip);
 
-static int sunxi_nfc_get_io_error(struct nand_chip *nand)
-{
-	return to_sunxi_nfc(nand->controller)->io_error;
-}
-
 /* The legacy NAND callbacks cannot return command and buffer I/O errors. */
 static int sunxi_nfc_begin_io(struct mtd_info *mtd)
 {
@@ -2197,7 +2192,7 @@ static int sunxi_nand_chip_init(struct udevice *dev, struct sunxi_nfc *nfc,
 	nand->select_chip = sunxi_nfc_select_chip;
 	nand->cmd_ctrl = sunxi_nfc_cmd_ctrl;
 	nand->read_buf = sunxi_nfc_read_buf;
-	nand->get_io_error = sunxi_nfc_get_io_error;
+	nand->legacy_io_error = &nfc->io_error;
 	nand->write_buf = sunxi_nfc_write_buf;
 	nand->read_byte = sunxi_nfc_read_byte;
 
diff --git a/drivers/mtd/nand/raw/zynq_nand.c b/drivers/mtd/nand/raw/zynq_nand.c
index ca1aff25a52..74d01274946 100644
--- a/drivers/mtd/nand/raw/zynq_nand.c
+++ b/drivers/mtd/nand/raw/zynq_nand.c
@@ -467,7 +467,7 @@ static int zynq_nand_read_oob(struct mtd_info *mtd, struct nand_chip *chip,
 static int zynq_nand_write_oob(struct mtd_info *mtd, struct nand_chip *chip,
 			     int page)
 {
-	int status = 0, data_width = 4;
+	int data_width = 4;
 	const u8 *buf = chip->oob_poi;
 	unsigned long data_phase_addr = 0;
 
@@ -482,11 +482,7 @@ static int zynq_nand_write_oob(struct mtd_info *mtd, struct nand_chip *chip,
 	chip->IO_ADDR_W = (void __iomem *)data_phase_addr;
 	chip->write_buf(mtd, buf, data_width);
 
-	/* Send command to program the OOB data */
-	chip->cmdfunc(mtd, NAND_CMD_PAGEPROG, -1, -1);
-	status = chip->waitfunc(mtd, chip);
-
-	return status & NAND_STATUS_FAIL ? -EIO : 0;
+	return nand_prog_page_end_op(chip);
 }
 
 /*
diff --git a/include/linux/mtd/rawnand.h b/include/linux/mtd/rawnand.h
index cdf90532fea..d941de23cc2 100644
--- a/include/linux/mtd/rawnand.h
+++ b/include/linux/mtd/rawnand.h
@@ -46,7 +46,7 @@ int nand_scan_tail(struct mtd_info *mtd);
 void nand_release(struct mtd_info *mtd);
 
 /* Internal helper for board drivers which need to override command function */
-void nand_wait_ready(struct mtd_info *mtd);
+int nand_wait_ready(struct mtd_info *mtd);
 
 /*
  * This constant declares the max. oobsize / page, which
@@ -821,8 +821,9 @@ struct nand_manufacturer_ops {
  *			low 8 I/O lines
  * @write_buf:		[REPLACEABLE] write data from the buffer to the chip
  * @read_buf:		[REPLACEABLE] read data from the chip into the buffer
- * @get_io_error:	[OPTIONAL] report a latched error from the legacy I/O
- *			callbacks without clearing it
+ * @legacy_io_error:	[OPTIONAL] controller-owned error latch shared by the
+ *			legacy callbacks and core waits. The driver clears the
+ *			first error only after recovering the controller.
  * @select_chip:	[REPLACEABLE] select chip nr
  * @block_bad:		[REPLACEABLE] check if a block is bad, using OOB markers
  * @block_markbad:	[REPLACEABLE] mark a block bad
@@ -927,7 +928,7 @@ struct nand_chip {
 	void (*write_byte)(struct mtd_info *mtd, uint8_t byte);
 	void (*write_buf)(struct mtd_info *mtd, const uint8_t *buf, int len);
 	void (*read_buf)(struct mtd_info *mtd, uint8_t *buf, int len);
-	int (*get_io_error)(struct nand_chip *chip);
+	int *legacy_io_error;
 	void (*select_chip)(struct mtd_info *mtd, int chip);
 	int (*block_bad)(struct mtd_info *mtd, loff_t ofs);
 	int (*block_markbad)(struct mtd_info *mtd, loff_t ofs);
@@ -1374,6 +1375,7 @@ int nand_prog_page_begin_op(struct nand_chip *chip, unsigned int page,
 			    unsigned int offset_in_page, const void *buf,
 			    unsigned int len);
 int nand_prog_page_end_op(struct nand_chip *chip);
+int nand_wait_for_completion(struct nand_chip *chip);
 int nand_prog_page_op(struct nand_chip *chip, unsigned int page,
 		      unsigned int offset_in_page, const void *buf,
 		      unsigned int len);

-- 
2.53.0

