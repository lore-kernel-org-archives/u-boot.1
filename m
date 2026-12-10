Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FFC606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qLAC7uh6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3mYwFZF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 279FC60B98;
	Thu, 10 Dec 2026 23:09:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NZV_-kAOG7As; Thu, 10 Dec 2026 23:09:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5BA3760B7B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944191;
	b=NKTU/kqMNAAyLeMyY/KFcsNj+k+OWlOvuROeEJFKUFwoyr1Rhhs2bVkN3QIVLFVIweUE
	 Wo+DZORc9bOBCa8VdMFM+G2jOahAxN+Wk1kzi6cpD2MKAX7MrmPmrSRejuIzeDGA61meO
	 VTVC3cxByftZA5N1YnX+1eUEAMtUF5HyxkXTS2We3fwxipoeiblctnArloSepgeyVrK8h
	 DB5RFEjB6gizM/U8LuoGIRfY2eNEVUJNK6Fua5dGjHszdiHvwwZgsnAND/+hB849ROYTk
	 qzEEB7egf/8u+8bX95JbBJlMz04NpcEzt0MOMiaYyHVsehb3+mwMOGJ1FP0OK2v+lag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944191;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ge5CEWBfjtW2pGQyE0KyyFbzxmQZiUiXrQufg/gMg2g=;
	b=SwuafgABrOJG1+a74b1rCNM041YpdLJFZnybnhEWJqekXuuGL1jRcVJbunFq23c30HUY
	 ynfpsnrGaS3Y29Jmc66fuOsLGOEL/b/gTkrv+4w2REmrLtMRxC6hS07Gi45bZC8GFeDYb
	 WB0b/RnHalGY6XC4N6FZOkMJFLeYyr7/jgs78G2I3699lPf/hxbMg4kGM9KETb2A3/hVV
	 TubotrIPqf7OvD7MmgrJAa8R/LaN8s5lWkeZYmB7CpK/wfYZCA2CFkte7RGK6hJgQAxdh
	 QLN//9S6ZK3kAXqbPlSP+gQ7R3Ivgd9/TpVrd/BN8Tb0m71TGYN1lyb9LEs6ptGgU/g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944191;
	bh=Ge5CEWBfjtW2pGQyE0KyyFbzxmQZiUiXrQufg/gMg2g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qLAC7uh6/jzci+KXcvfXX1oqJKHvLyOn4i8S2wd3DX032umzGzlvg3x3AP7rZ6ezc
	 bmQPCXIyulW1l9HKRorOO1zDu60WTVSl4M/twoN/rSDcpvPmrp+2aqlaSgeERKGKFk
	 DFTd3e5Jzw56VVoZ5jpW2anwQ0VtvrjkQH/Jn43iaiM6PlnBn0NeQmMqbKxlEMzw78
	 7h5r+Txv/rrAov5KihcN6NVN+NxZmQezxL+fEkOYAagDmw/C6Cm4DBAax+dbCqV4fX
	 GBfewstM7JSwcNo7Lnd2T/dbQYb42e9iCQBelqygTKOXXi17XpkRTA74YimVhiKaPo
	 PEFXhChzVVZ6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5BA3760B7B;
	Thu, 10 Dec 2026 23:09:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D5E6325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1F62440658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dpo7IHrYbPpU for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 60C8540662
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::233"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::233; helo=mail-oi1-x233.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Y3mYwFZF
Received: from mail-oi1-x233.google.com (mail-oi1-x233.google.com
 [IPv6:2607:f8b0:4864:20::233])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 60C8540662
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:33 +0000 (UTC)
Received: by mail-oi1-x233.google.com with SMTP id
 5614622812f47-4d198f1a591so93861b6e.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944172; x=1797548972;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ge5CEWBfjtW2pGQyE0KyyFbzxmQZiUiXrQufg/gMg2g=;
 b=Y3mYwFZF1qLywdl3v9N2athvIY4FpYDqxzHZ6ny20Ieui1pyACDHneyIIKqBDO/wTO
 EBPVz4hL3CxqsvsUgIbBH8NU2GEsSfvwc/w95zm41cS3TuIhUKrXITI9AGjSdv0g+lxl
 EjCkg+rxNoBKNmC/pnHabZ767mc4gqc6klYCn67LGDsoiQT11Jd116asKoXgmRYLZosq
 iYEWerV+02MDOywdV3fDq4nZiv2HCqSJC8yWNDdBCoy2CjfaeO00Drhb6UL5aXQYK2xg
 hY5/cytLsbKlqyKiwNPDG5ixGsrCG20Q4Y5eHWMpsdFs4UCcTGAJre4ZVJmi0EKN8ABj
 TXhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944172; x=1797548972;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ge5CEWBfjtW2pGQyE0KyyFbzxmQZiUiXrQufg/gMg2g=;
 b=WelBJ48m/fu5ih1WW1JPUm+Nfrtz5sc7wzGroX+dm36V3+dH5yaP2abSPHFwhynLh5
 /TpNZR4F26QkZPL2zRXCpWMBiAvtS8aISvXXrUDR3b53qElgCpski9RlWMPBo54KrRZd
 p0HkENkCqm1E/Byfm7XO47ynbwXDX5fJeNjgMFgbKyfqrJYUS6I2KqTjle01dN2cW/Va
 T4E6T7X4PfbVXtFEMCSPq1fs64+ZmJJaeo5zX/4QDs60ur09AfErxZFZaXAI/V6fZPYV
 cE8k+1i5BHFwwKGqi9P0rqmJ4vKPC+Q+KFZ9UjjDlYyLpMZZQ0IkcY8pnreFKABCpVl4
 c4mg==
X-Forwarded-Encrypted: i=1;
 AL+hErFkKyiX7wgFmgwEf3ba+pdKh+iFBPXXsP4Xchu3ErHvpmDcyrRd5pcHa6hZIw8EYcSkv+oR2v0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFUI96+bFvGlPymOCoBQUv0oUJTYP9hoWPKtbuQ1pm4Nud9o7Tc
 CPSgC9aFQBVYtZHQM56gcMGIXLSogEv+SvWIyjJ7/yr7oBLUXHOPuFjF
X-Gm-Gg: AZFdTZeGethtbAI8B+34uJsMDYkrJtaO1GgzZVUoubb22bAKDnZjddkh6mzBwa9Qgv/
 JBzcXhWzKsFo4nym6GNaGCYVfJTGB9xp58L/KITzKvad9YQONpWh5CeERctgiJKi3ueCFvlDdJV
 QcTJ0ZBJ6OpdAWC9QIrCQDgkHwa6IBvo0SUYs/WK5/tQcBZl0pk3sDlAnPjmIkgD511eYUIpIq1
 0BSRyS2yzErgMQ7pOWoP0i8AnvAW0s9kQytg+ExnDggqKL0/bKTA+f0tnr2Xj2Aq1CXhhHUkPo6
 XzUaWtavNU1+9jR++Ux9lkX7NBAGxJlRNEa+hRIVc1ei5uNVTz/X1Ir6fTE2kWuboapuO0uqj+q
 b94ZvyKeN9Zmm+c0p52wyjyK8KouduGyIDczdfs3aBErCY6CrUjaGuWr2RF4f+WfCU4OstmkC6X
 oMl+QUoZi16VODEy45hLzNghKs1cnA5YbL+pILysuU3sAmZQXSGPU4LqOMS4IOBpEWVyce58RSm
 u1d68iltQEbJSUpG34Gvr8Nfm6mu+W0aBos+CBnnna0M6HStyXCxss/5W2gdwpaXb3M09aq+9NN
 2OzeUewWo0aqCZUg0XYNBw4Rb3O/S5wF3GnrQpBGgOpgjPsHYcFi7CIN+kNyehDwfOEJ/DoABRF
 1uJ7AzZsKD0IuuwAXsSaXZ2k515/v94g7xXRTuapTKj/lZyKrDmFrQ3fAzOQ2JFBnZEKgmySmg6
 P3mWkWqw4IcN+uGOcrZnYWZ5G4pNlH4EMVCeDP7+pe7TWrK4+EnU8PFw1TVCitdJanmm98ssO/8
 YUG
X-Received: by 2002:a05:6808:c101:b0:576:4595:9837 with SMTP id
 5614622812f47-57fc62b71afmr1111101b6e.46.1796944172249; 
 Thu, 10 Dec 2026 15:09:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:17 -0700
Subject: [PATCH v2 15/29] mtd: nand: sunxi: reserve the terminator in the
 free OOB layout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-15-d1da81f81c67@gmail.com>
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

The legacy NAND core looks for an entry with length zero after the last
free section. Counting ECC steps instead of actual sections can leave no
terminating entry when there is a free tail, or reject a valid layout
when several steps carry no user data.

Count the sections the selected layout will publish and reserve space
for the terminator before filling the table.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index fdaa3408252..b6d6ded5ae3 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1767,6 +1767,7 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 	struct nand_ecclayout *layout;
 	const u8 *strengths = nfc->caps->ecc_strengths;
 	unsigned int total_user_data_sz = 0;
+	unsigned int nfree = 0;
 	int nsectors;
 	int ret;
 	int i;
@@ -1866,17 +1867,28 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 	}
 
 	total_user_data_sz = 0;
-	for (i = 0; i < nsectors; i++)
-		total_user_data_sz += sunxi_nfc_user_data_sz(sunxi_nand, i);
+	for (i = 0; i < nsectors; i++) {
+		unsigned int len = sunxi_nfc_user_data_sz(sunxi_nand, i);
+
+		total_user_data_sz += len;
+		if (len > (i ? 0 : SUNXI_NFC_BBM_SIZE))
+			nfree++;
+	}
 
 	if (mtd->oobsize < ecc->bytes * nsectors + total_user_data_sz) {
 		ret = -EINVAL;
 		goto err;
 	}
 
-	layout->eccbytes = (ecc->bytes * nsectors);
+	layout->eccbytes = ecc->bytes * nsectors;
+	if (ecc->mode == NAND_ECC_HW_SYNDROME)
+		nfree = mtd->oobsize > layout->eccbytes;
+	else if (mtd->oobsize > layout->eccbytes + total_user_data_sz)
+		nfree++;
+
+	/* nand_scan_tail() also needs a zero-length terminating section. */
 	if (layout->eccbytes > ARRAY_SIZE(layout->eccpos) ||
-	    nsectors + 1 > ARRAY_SIZE(layout->oobfree)) {
+	    nfree >= ARRAY_SIZE(layout->oobfree)) {
 		ret = -EINVAL;
 		goto err;
 	}

-- 
2.53.0

