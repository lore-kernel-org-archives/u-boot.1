Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072E1606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=i1lnS0zB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1TshFiY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9EA9882075;
	Thu, 10 Dec 2026 23:09:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EeOekqzaPm1b; Thu, 10 Dec 2026 23:09:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A91A382020
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944188;
	b=tMzlSPAH5CygWHxZu8Fx2WnH22wni0FDiz5v/dRIGd9URcLAPvN0GnLhQ40p52nY12PC
	 3OljM9zTU6NxqjXJGbhqBOzzdUzldNqTu1fui1xNSWRpWR2Op+5nIhRKLPtJZ3O27e7X/
	 0Dq6n20WzWOEj4xh62NkKGTxkBsq7Ft/xFQJUbzp/mn4410gRYgXgC1G+zTNdQksG/lPI
	 boimlgZ1JVBRH6Z2DOZb4yCQ+PBoo4eP/2eCnBMrp1pHp8RdjxCTh9zKE6Efi1oEKKSci
	 WpXwNpZ9w1iWDtDn6y42L5+R8mQdvSeJYqBR/QfybouH9iOPn5xqIA/2F2/vaPTs7oA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944188;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=imTrSpPzQ41sWDWLwrRE5GY1TS6BKvT9uUr09WVp59U=;
	b=Z985TwuLIeGaLgThpcTslzwXD++HqoLxLfuo8aFKigSsN9uBv2v6Aeke5B1cTzrWli+I
	 VEmCsgY+kLpzmVQlulrD/nA/ABv+/tYElpWkJAxaIBHeZIJeM/sARZYQEi03kBHKYSOjq
	 ulEy1tQm6f4ZC3iCxOJ//aSGAtZ0vxigpBRdUtNMoNqUVtWx3l5+4aqX9HHUSIYoLYSFL
	 G5aprNRuteKOG+LzQxvraZ9aKW2CJHvM9J/pLaD09X8IhSqDoSLW3Z30SxJKoMB1eDY+O
	 Dzjoa8iYq8M8IGdzOjpQe5KeAf//GuBhD4WLNtLvVh2gsPg9Fmk3cxuzylnSRzerqBA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944188;
	bh=imTrSpPzQ41sWDWLwrRE5GY1TS6BKvT9uUr09WVp59U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=i1lnS0zBklC0j3IeieMjdn5Qsr1zMROjOMfKcHrXOxr+AAv4LeSBXkJK33oDrb9EA
	 dp1kHWWpCZ800akUR6ZCZadHd6ZgBC2C8kdJI6efjjMtW680eejRcGdg4Sr7vTM+je
	 RKUnzM8P4BrK+hzZ3uq0CYWWPuE+h07t65UgqcZdyBVvxfyRc8IhWvIBWFrEtghPSG
	 Pn4ISRZMKb3pYdMYLP+QFky9s5tzzSurYmOHJB4dAJyWngUXR4bvTz+41Lx8szfaz7
	 I/cF+fF+lUOqgkgwc+ECY8pV3ha73B+S1LO0rtQav/6rNQcRnT27ryb4HbjXQPYYMA
	 AvkR24zhlUgQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A91A382020;
	Thu, 10 Dec 2026 23:09:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EC32B778
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D1DCD40149
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TIymLoVmq0TC for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2426E40658
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22c; helo=mail-oi1-x22c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=L1TshFiY
Received: from mail-oi1-x22c.google.com (mail-oi1-x22c.google.com
 [IPv6:2607:f8b0:4864:20::22c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2426E40658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:31 +0000 (UTC)
Received: by mail-oi1-x22c.google.com with SMTP id
 5614622812f47-57e47de950fso201019b6e.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944171; x=1797548971;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=imTrSpPzQ41sWDWLwrRE5GY1TS6BKvT9uUr09WVp59U=;
 b=L1TshFiYHAOoJJzqjJk1roHnoHd7i37iJDHn4EqIt5VpQMVb5wlaFJhMMVOj0bzyTX
 MgFmkTBZor6CzLWrnoCXUMDbybehZpbixMgMQYtzBbUDFjk+e4ss+y+K8NlJXNwOt0LO
 iYDZ7/LDYQQQU85ieiCkQ45tTASs4VcNSfe7DeNR2vtWZMas4RLUb2ixf9dxKTZLMO9f
 VsRB40aW31rSl0P3NdiP2RuuUI7fLwGZoVBK16aKIcbo64tKAaa+L577Sj9Fv+JzJYgA
 sQY7IgPrqYqaGAEf6mpglmUb4LYTLdpvvvZq3g+v3kVG/kp/+J6MoDWQjYQBA9xinsmV
 +82w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944171; x=1797548971;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=imTrSpPzQ41sWDWLwrRE5GY1TS6BKvT9uUr09WVp59U=;
 b=dyw4quqcrHAxGk11v4Ac8pGwDAC2vweI451Yk2hVq5FevFOVHJHHXl96zOdkoYviL0
 nWfbhdEX32z+K228JPBB8i8nQobgh8Lu9wZ9JPElWFSfj7QOqaluB/Ho3ZtWarre+ftH
 zu5OSGH1Q3gsQN6cg5vKR07rxABxMC+tpdAWTiLzTPufKg/WslHWavhzkCpa8RLuW98X
 OnAqLYkLgYdGxQsai35LhJUHZd7ckHdaTYzbpWBCUNhV8Bj2vzkS85eA1PjxBx0jG21j
 +70Il8EkCxHuyXu5kHrsNsEG58+l7zTa/+idCGH+B1n/lMmXHJ86M/wRHLnpRRzkPPhg
 fACg==
X-Forwarded-Encrypted: i=1;
 AL+hErGE6zNsON8PzAYhC5UNaQaREJGPctq+NMnCPwI4krNS780soWjUVYghtaibZ8Rbz8lnHvjxIZo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z96svuYAnpP2b/Dx5+IcIxN0AjZYaEs9GPjS8X0pq59yNKCuDdE
 XpxgW6CyfrSl/pgYgip6ju8VJ1A3J/ouSuckPWbfcBVcmVntaPs+WC2v
X-Gm-Gg: AZFdTZdDiZD9gJ7wpQvmzesFm7gr4HD7W4btAGhaviSpIqGxOcRjGgDL4+5dSgfcn2j
 WYsm0cOj76mc0wuMjngrP0YWtC9UMHGzteC50KwgAKAmNNdPWG6mjjQqH5RcKJyJabi8Ycyjr+v
 kzQV186mc7AmECW734mwohMOoBXbpP4myOXYTmu5QdfPTw1ce1pI0HqZXuenqEbda/LiaqCmSkX
 W3V7GWAWn7bY0rqDp51/ne/aD0VvcvqQr2yAWQ9+K5ZnmtzvSZJCS5281joszuIA5TWIB9yg/01
 p6u8UOfqWIW++htHAQgSbAJFWJgIyXefIeAvou2C4q2Ec/Onyadgw67oMbJ3RgrJg+/mEcoZcnb
 j61InNdcpU3J+KaaMLeG3696CfIuM+9qxH5Ta75NadPZLkScL/Xqa4qO1pnW7DPIB6N2GQT7bpT
 XER/QwqJJWZpTFEI5Bf3z/p6SBOe1RZXuh/553swmL4odoDYHA84SbTIOs1guFmQef86G2q/tWm
 eL0HjpCtf7q/8J7B+Uzk09pMfH3mDOIQmSqyqJ6RBYgYcsvBI4EZPYRnBhaRTt/yx2cmbEhzG4p
 987W7cdtHUJtxVVoKKQvckIO2uCrIuwKutukuSgO67Po4bOYWmvdZtXTv+P/e8zODqBN2HDvbYb
 J1yakzgEWtoyg3kUalroBT3DuB3+zkG/bLmpayBXkzSuspQ+MIln66Po2YBN6gZzGjytbTSXEr0
 Du0ldgDihtnrc6Jd+tt8Vu+ZskQWavhTeQxAd39MPdezMPjiEizgt5usEtJgRP4CRxIH6ug/pW3
 cQ=
X-Received: by 2002:a05:6808:c298:b0:539:e1c7:c05d with SMTP id
 5614622812f47-57fc63080c7mr1000372b6e.49.1796944170868; 
 Thu, 10 Dec 2026 15:09:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:16 -0700
Subject: [PATCH v2 14/29] mtd: nand: sunxi: preserve the marker in ECC page
 reads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-14-d1da81f81c67@gmail.com>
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

A combined data and OOB read of an otherwise erased page can return 0xff
in place of a programmed bad-block marker. The erased-step helper counts
the marker as bitflips and fills the buffer, and the pattern shortcut
supplies synthetic spare bytes without reading the marker at all.

Exclude the two physical marker bytes from erased-step correction in the
normal hardware ECC layout. When a pattern supplies the data and OOB is
requested, read those bytes directly and track the resulting column
before continuing. A data-only pattern read needs no extra command.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index ee27bb1de99..fdaa3408252 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1005,7 +1005,7 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 				       u8 *oob, int oob_off,
 				       int *cur_off,
 				       unsigned int *max_bitflips,
-				       int step, int page)
+				       int step, int page, bool oob_required)
 {
 	struct nand_chip *nand = mtd_to_nand(mtd);
 	struct sunxi_nfc *nfc = to_sunxi_nfc(nand->controller);
@@ -1017,6 +1017,7 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 	u32 pattern_found;
 	u8 protected_oob[SUNXI_NFC_MAX_USER_DATA_SZ];
 	bool bbm = !step;
+	unsigned int marker_len = bbm && ecc->mode == NAND_ECC_HW ? SUNXI_NFC_BBM_SIZE : 0;
 	int ret;
 	/* From the controller point of view, we are at step 0 */
 	const int nfc_step = 0;
@@ -1059,6 +1060,13 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 		memset(data, pattern, ecc->size);
 		memset(oob, pattern, ecc->bytes + user_data_sz);
 
+		if (marker_len && oob_required) {
+			sunxi_nfc_read_column(mtd, page, oob_off);
+			nand->read_buf(mtd, oob, marker_len);
+			if (nfc->io_error)
+				return nfc->io_error;
+			*cur_off = oob_off + marker_len;
+		}
 		return pattern == 0xff;
 	}
 
@@ -1080,8 +1088,9 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 		if (nfc->io_error)
 			return nfc->io_error;
 
-		ret = nand_check_erased_ecc_chunk(data,	ecc->size,
-						  oob, ecc->bytes + user_data_sz,
+		ret = nand_check_erased_ecc_chunk(data, ecc->size,
+						  oob + marker_len,
+						  ecc->bytes + user_data_sz - marker_len,
 						  NULL, 0, ecc->strength);
 		if (ret >= 0)
 			raw_mode = 1;
@@ -1280,7 +1289,7 @@ static int sunxi_nfc_hw_ecc_read_page(struct mtd_info *mtd,
 		ret = sunxi_nfc_hw_ecc_read_chunk(mtd, data, data_off, oob,
 						  oob_off + mtd->writesize,
 						  &cur_off, &max_bitflips,
-						  i, page);
+						  i, page, oob_required);
 		if (ret < 0)
 			return sunxi_nfc_finish_io(mtd, ret);
 		else if (ret)
@@ -1319,7 +1328,7 @@ static int sunxi_nfc_hw_ecc_read_subpage(struct mtd_info *mtd,
 
 		ret = sunxi_nfc_hw_ecc_read_chunk(mtd, data, data_off,
 			oob, oob_off + mtd->writesize,
-			&cur_off, &max_bitflips, i, page);
+			&cur_off, &max_bitflips, i, page, false);
 		if (ret < 0)
 			return sunxi_nfc_finish_io(mtd, ret);
 	}
@@ -1419,7 +1428,7 @@ static int sunxi_nfc_hw_syndrome_ecc_read_page(struct mtd_info *mtd,
 
 		ret = sunxi_nfc_hw_ecc_read_chunk(mtd, data, data_off, oob,
 						  oob_off, &cur_off,
-						  &max_bitflips, i, page);
+						  &max_bitflips, i, page, oob_required);
 		if (ret < 0)
 			return sunxi_nfc_finish_io(mtd, ret);
 		else if (ret)

-- 
2.53.0

