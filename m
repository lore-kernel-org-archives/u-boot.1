Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1663606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fo46O+Pa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVkJHXV/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F00240741;
	Sun,  6 Dec 2026 12:43:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NRmO_d67OPw9; Sun,  6 Dec 2026 12:43:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D8DE540710
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561030;
	b=cSfegnx8gRO1jBjbudOHHvhjHGYTbXbxF8wX6PCJQaVbDrJKnSrrvt1ulMGMUyk+dQvV
	 nifKVOLAJcKunxTX3a0aqVdcNZtPe9Idcf3AKh+avW1u8ZuFfXnWZWPjqaM3J0HNsA5gs
	 +3BASCFUfkh1vHGwo6E7kPJf+nX03i8TNhS5fbq2mvXw8CtRk3wOLd50tUUMVhz+ystmo
	 SFD65orjernHhH8c/5nbzJE6jR/K/gz/Q1z/Rs65zQV21c7v6/MOZL8M3ZiUF7kWsMFBd
	 8jETlaPuny5Z3P7fAf9KODurcDB6DtvbNNcqyFlYr+zBCgucB5adIwPXuM8maQPXsZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561030;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=gK/U+/d+7Zfi86UI7WGjHY4tnyTUWJKnDd2oS4YSESk=;
	b=mKP8YDk2jLUtE/3r6XJaK9YXFXBXIj01Jog9kIcZauebsZ836iS7D3KajcPnB7nZ1/hS
	 0dffpKtIyi5iaivKAcMxm/NnwEn96debsWMF5zIMZdepmf5aAVDij11PvYjINt2VJd+FQ
	 NASAsf00kDqJe79vHgMXtbD3f+ZP9LvO2gJcftfJzfX9f79ZKPEQf7U/EBqJ1/dHozDNt
	 GDDeBM1Ms0weyYEwqoIfWOGuyZMGJUkKZzmByYgZ9nuySyOKhIPft4qRb5FHv2dAktL7V
	 LX8+rl02lAJDsbn62ylXY27vbbUx2W9Al/7/6JESdJs7xe9seBoSN1Msvmp/J79ooCA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IVkJHXV/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561030;
	bh=gK/U+/d+7Zfi86UI7WGjHY4tnyTUWJKnDd2oS4YSESk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fo46O+PastBnYxjRk///SVJWMRHhW2dLH9O0X5RDbJ/yzk7weh1otJXb1vvhqIlKN
	 iqHQPwVAawTUl3zpQGflV2kDRGDRv9NGavocpQcZKGo9+azvLjmG0AUn277y9IzQTp
	 r55KSDVke0f22gBq7IdZIimc/XfhH9YoSegcI/ZGabzFpZjMUMqffrAJZVAHibQDND
	 N6/DCul8MEoCVlpt9nPVBSeY7ZJT/9L54vSQC1+qXaLt0x9oXCLyGKP8cydIIA8zuH
	 EAeKsF2G9Pg7EI6P1VBiuGcw3zdyxID7NSOfhCZoqQpWNY+FSminFm8Aa20u6zCYAr
	 5mXpYOc4UT0lA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D8DE540710;
	Sun,  6 Dec 2026 12:43:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6DB6B7AA
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 540704073D
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0qFKlZNAfjb8 for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9857240735
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=IVkJHXV/
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9857240735
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:34 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-70bf1671c21so1243883eaf.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561013; x=1797165813;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gK/U+/d+7Zfi86UI7WGjHY4tnyTUWJKnDd2oS4YSESk=;
 b=IVkJHXV/px/KV4sftysT7iLpvsUYGcWQbrFU3Qzy2f5qdzE/pBZuw2AeOB5z7pTArs
 NXhSN1zMZbiEMMsYODtWPva3sfpr5MIqyAaQtoTeKpcDD/zEthUkMwtbAYohFw0yuexK
 3KE7pWU6vyWTPUCS5mkw/tHfR9BMGCNmkDMwW0xt6nTKAmAZAjZfYrc4scyMO9PCUs62
 ewu+IRIl+IAOnnZI7Gdgvbgp8h7cuTg+5vGSZklBNShac1pUuPfbtUsfoAJG3nUDMQKO
 x3ZkEjBqfxq5rKxpvxZOhZwE/VqQ5EuSJlJI1eFG3gSpqpzwgxgh8SmD49TQ05m/oUls
 mlgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561013; x=1797165813;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gK/U+/d+7Zfi86UI7WGjHY4tnyTUWJKnDd2oS4YSESk=;
 b=UwxLOvERvEH4AEMuXV6pKkBsebnM1mbCoJXLzl8DHTSGsefGGxISuEA9XE1r89HJQP
 KIvsU0cug9yW6UXz6p4P5cHP+tGD74j+Pff5Ghnx/Qyhc830gmOpaY++X+Z0VEgCVVtq
 vjEEr96Fog0AeGwtUbncz9SW84fY9GbTZDcMpVYpPWQzKreuPnM7NmcqV8GDE7W0L40n
 3Lvgxmp5869tgenyEnbvLfjqAePdSWwG1nmkeoi3FKasmS1pFT5mzvf3vpVG6OFGLfDz
 r7s3oFbOUzrPiBmVLOHROJS/4KSYzsv3hb0J3cb+1da1JYBK4x4x3+Ed8cFJ/zTsHql2
 9BUg==
X-Forwarded-Encrypted: i=1;
 AL+hErETO0/bVv0lmFq+o4gDakZ3dYGNNaKx+pBkxKWdOEnXlb1hFvxdHJj+FcQYNJw0t4I9UHBMBSo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/TGwV7iigaEFopG8W+ewTjejXHxi2kv/K6+WQYdT/3pwVxWsU5
 JbVjpAl/+A/OGzaIDfyIGp/z7SKDga91qmt9OJOq4WMHEL6W4q1Q5+FX
X-Gm-Gg: AZFdTZe8htl8IZ7ZV8HKSqajDkwcf1lxwoELKhhJ4H3Qdwq8Levojba3G4eEeM4kg64
 9hY3r26QhzK7vPDoAnISnzpAVi9BHeQwkrecdlC/9a+x/P4h1gxPvyTuDTv3xyBWRejlM04sdlu
 v3UhS4Wbxw+ptk+159hnVPuIPF/tBDcUl/VJXCCNM7pd7zKzh+qG0aX0be1TNYRQatNEUSLKUzP
 lNmr3R1OrItyObzZrkpA1BpMR7yXFvPyjc7Wz8cXwOdxPyLpc/AlSQK6tRdv5wjrgwCCELvHpqs
 N1MTrRJdSnor1LUDY6w6bdrt3svh6dbt7WuG0DpJlvu4+zPZxk7HVdGt4ZJEmpx8UFVsWFmhiKX
 dbL8mlcTE6AYIy+6ZeJ/mLth1pJ6x/jH/Zx8w/xQWruX/mrsm46ymsQ7O6nCub2omTM2har4vGj
 gtykO0PhS1/hNy4Z80ThvBwz+NzbaKA54RI+TZgMC285B+3vVJbwWAzTkjufSgdPCr2/PDOeOwD
 zwy5AC/klJQhn8kwALZ93YAWgbpfVDsBT7Q6gWWYllM7kAXgWABA4GOCAZCMrzryAqiI1WonFri
 61nrH7nBqKIOGmHio6IUTH+OWU64sHEBMOFB36lHTUINdgk6Ls9W60kuohhAt1SEc1IS3D7rbOS
 5d1C05wCdbgqVnhS9xpUMY42TNOWX0TJMD0XNOkuHudH9cikqV9dyOIz9PdP/DDrzH9rkhcrjYL
 w8hF3sIhWYwSPQ3PUqks5E3uM52zRiQV7+y0JECEdL8MozAobkLjQWuw==
X-Received: by 2002:a05:6820:1518:b0:71b:7b50:2694 with SMTP id
 006d021491bc7-71bf206fab4mr6068193eaf.23.1796561013329; 
 Sun, 06 Dec 2026 04:43:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:15 -0700
Subject: [PATCH 18/29] mtd: nand: sunxi: use the ECC page path for normal
 OOB access
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-18-0b50b0d379ec@gmail.com>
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

An OOB-only read can return the physical spare bytes instead of the
corrected metadata returned by a combined data and OOB read. Likewise,
writing spare bytes directly does not generate their BCH parity.

Use the hardware-ECC page callbacks for normal OOB requests. Supply an
erased data buffer for OOB writes and confirm the program once, after
the page callback succeeds. Keep raw requests on the direct spare path.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 47 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index cc167e89c63..99fbd5c9a01 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1910,6 +1910,49 @@ static void sunxi_nand_hw_common_ecc_ctrl_cleanup(struct nand_ecc_ctrl *ecc)
 }
 #endif /* __UBOOT__ */
 
+static int sunxi_nfc_hw_ecc_read_oob(struct mtd_info *mtd, struct nand_chip *chip,
+				     int page)
+{
+	int ret;
+
+	ret = nand_read_page_op(chip, page, 0, NULL, 0);
+	if (ret)
+		return ret;
+
+	chip->pagebuf = -1;
+	return chip->ecc.read_page(mtd, chip, chip->buffers->databuf, 1, page);
+}
+
+static int sunxi_nfc_hw_ecc_write_oob(struct mtd_info *mtd, struct nand_chip *chip,
+				      int page)
+{
+	int ret;
+
+	chip->pagebuf = -1;
+	memset(chip->buffers->databuf, 0xff, mtd->writesize);
+	ret = nand_prog_page_begin_op(chip, page, 0, NULL, 0);
+	if (ret)
+		return ret;
+	ret = chip->ecc.write_page(mtd, chip, chip->buffers->databuf, 1, page);
+	if (ret)
+		return ret;
+
+	return nand_prog_page_end_op(chip);
+}
+
+static int sunxi_nfc_read_oob_raw(struct mtd_info *mtd, struct nand_chip *chip,
+				  int page)
+{
+	return nand_read_oob_op(chip, page, 0, chip->oob_poi, mtd->oobsize);
+}
+
+static int sunxi_nfc_write_oob_raw(struct mtd_info *mtd, struct nand_chip *chip,
+				   int page)
+{
+	return nand_prog_page_op(chip, page, mtd->writesize, chip->oob_poi,
+				 mtd->oobsize);
+}
+
 static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 				       struct nand_ecc_ctrl *ecc)
 {
@@ -1933,6 +1976,10 @@ static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 
 	ecc->read_page = sunxi_nfc_hw_ecc_read_page;
 	ecc->write_page = sunxi_nfc_hw_ecc_write_page;
+	ecc->read_oob = sunxi_nfc_hw_ecc_read_oob;
+	ecc->write_oob = sunxi_nfc_hw_ecc_write_oob;
+	ecc->read_oob_raw = sunxi_nfc_read_oob_raw;
+	ecc->write_oob_raw = sunxi_nfc_write_oob_raw;
 	ecc->read_subpage = sunxi_nfc_hw_ecc_read_subpage;
 	ecc->write_subpage = sunxi_nfc_hw_ecc_write_subpage;
 	layout = ecc->layout;

-- 
2.53.0

