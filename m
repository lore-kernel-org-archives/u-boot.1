Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38ACE606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Qa2jiUgD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkoDVGfB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1265180E69;
	Sun,  6 Dec 2026 12:43:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C7t3xEbbuz8I; Sun,  6 Dec 2026 12:43:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 97A4C811F0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561022;
	b=g95FuKTbQaKEUv1gpkCuvTXX6FCbO/qeiZVLvWk5Ffqr6VYg3JelfPHDF5AqPtxTgI4E
	 nYrKVPAdriFOYGXEtcHApXsaUk9nGmFQ0UCraqivXXmJB9KeA/f3NR+ZKihNFAdLqxelB
	 cGJJYvsDHB0KfCjjo60JsLXiUopotE4g5SGkzvIUkynH7nY+ZJJ4NWTHMmhMHmzwNFZlx
	 keGaOERWuAv/dQbCfiG90+t26IPCN/m12xppduR6h6Ij/5bYamWVy8robsdyzGCj93pD9
	 aSxem0TFG+n1LdvTyRHDYEcVLUXrpHuQXBl2eoe29kY8u23c75X21bW3pIYosPKqUAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561022;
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
	b=tNThnUr/ITy8Ml1OCMaEHfxCd4TqAFiRdUcUD7p4ktRLJMwE43pg8/O9AAXmdVa0GHTJ
	 m8iuFihGQ0invCrGYiafiu3hKb3mxnjgN2Y8zukN6P2Ju6c4y7lvbVP4BgzSIJ8afRCMp
	 O0KLVxWnUQrSJPGYlbkSBA3KPJDXId6XDL9lJ1zyCI7D9CjkI1Xsbkd2JgHG5TxDeASMJ
	 SluBgK11lSr7B8sEqWEQf/RP62OzQSWUV0I5OJUAt7iLTUfHWedZHofzc/ndCoRXqkm5d
	 TB2UFLG77m5ltUqla3HBZj+HeQGAL0D7uvICZHAj4KrtGsFebvZo48+3+d0hIXUDj+A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561022;
	bh=imTrSpPzQ41sWDWLwrRE5GY1TS6BKvT9uUr09WVp59U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Qa2jiUgD383YXvqLMyiFoFLY/4rxH9v+hLy1fzs+RsynYjjqoELSE6dUcpyxRiFWX
	 9Ag7R5UguJ8AGTuLcIO9VV8Rn8f+1GGdLhhVgnycQOaqdzisKYZDUFw00kh/asWdsT
	 IqA+h7Zuf26/ophKNRKMucUiBnpyMSWaKVRGdDd/xsAqmgSRlkeSQLbl22scPIDyIP
	 axO0Q2mOgSQU2HJcgsnaw435jO5QmoxG0JFt/1y+Bdk2d3PtJBT/Eee8ZtQKt5Fdqv
	 jo2jK05DbA55VSJTw580KVZCO0u2tdtncQkDiAAJK1AEFFt08zw2L4CLE5cy5pULIi
	 Rk2Qgwbdfq7bg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 97A4C811F0;
	Sun,  6 Dec 2026 12:43:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F2DF2FF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 313564073D
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wD4S694sAo5v for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5488740732
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hkoDVGfB
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5488740732
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:29 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-71af0656bedso1285097eaf.0
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561008; x=1797165808;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=imTrSpPzQ41sWDWLwrRE5GY1TS6BKvT9uUr09WVp59U=;
 b=hkoDVGfBzUqwaJ1l85Z8nl8DqQp01rXAMI623UhgyLtvHeuiAsBppE30MNr/GfiwfM
 I1UcGlKF+McFDE7Vd/XcjipguiA5vxyzE0RmUyjbipSJFabU1HRPYSDzXk6+A7HOt8gM
 aHMWaiUVtmNGOZ4OWrA8iqs34kucQwMvojbO9AlQ/AfK4CQGv6SzvHGB1i8fheIO0mxO
 hC8A4Rdz1pBjs3g3zFQhYXKgDD3LGLU3uhZ6vF5TZ+0Am7Gu/6KJkBUaqH7QYFnMuDcH
 xNCc/epJJlvil1NVgsCnctvCenVUhgCsODzU0SBtQwBhxZjy+PWJOJ1B+xil0EnOzKWS
 u3OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561008; x=1797165808;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=imTrSpPzQ41sWDWLwrRE5GY1TS6BKvT9uUr09WVp59U=;
 b=ELKn3NOe7XKGlH0ygD0Fj294cu4ksf9fi7C8csUGfpFa4MrRxl7iZeSgsKce4fZ2rw
 l7gCy468iRn7jZNJf0fAjPAFhjFn5+PVMDVhD5uDGrmugd4MyoBZFmzFVXY4kJuNI7wa
 DsL7zAGudYQL3c6hACuVcMEO+A0B2bpJAK+xVD7dy+8OndKrOIXNwDAKyXmOe6J2HVm3
 wCMSuTRk6rR9Cnl5oYy7AFSRdQK6fVwrRxi+7NeWlXq5NmntGNQrtJZRdiKCwufwAG8m
 j4sojGhUz35N+bGZIR2GWI9veAOq0wlUrnLZk1+LHKnKLt3kLPfI05bPCT+n5ey0rOmT
 OvYg==
X-Forwarded-Encrypted: i=1;
 AL+hErH2R+BMd3/7cu13a8OMmOBAL5L7CG4paXJxR6lnjjGt27+XRp5F6PVuTyfRZAfHoLsQ13IyWVs=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8xPYNOspr4y6R2JNiyDESsWEfKaNWt5xsRB4irT0FP93uTEFxM
 Jei7kFUUGRZ0jeOGoxGbjhE+x4EEa9P20yHVKJD/AiMuAYCARFE0AG1Z
X-Gm-Gg: AZFdTZfyFZ1sYPHIyhTVKA1Bn5+uOl/VDtCY1HhEqXvAJWUwlew41ICaqgdZGucaeuc
 HRHftVw7ouk+vRczaEpdugJYtf7yAdHpglsxvHvEtaLUduYa8IYMmijM21wFbImkaHj2j3XL0Ev
 ZN8wG6Rker8tIycp/RZydNK1RtkDxrVftpduoAok2RGxDlgXh+aRWUCr+NNTwyiSs0jEGaj0aSe
 I1Mo91Ls52KkIKmDbQwS5KN1LJtngRYgkFYnsXx0ypBozeujv0FCf5gn1Q3e4xSEm0VEnBBgHmH
 mIdMiq49pFfLSf3SBGT7cEOej7JDO3Wyyv+pYhuz+h/HG+zMqfaggXVOXua/mpXrvMi9MIeltg8
 iVfwoiSezKA9BWkMoPOpAUPCrTg/TY7QzWIuwUJMqxNq1Da2KNVg+5MpC6Y1T4PteFwRgQCbkOK
 T7T6JaJWtfIsLUz9RF6MPdKv3WXqfKvo6Zh7SY6t6DKWbNYJ2Z9JJpvZFB9cmJuJ1Wrrd9FauS0
 bQaACZB6Xh4P7kD47GnvrRNd1OGAbhyftx7+016gkgbLRk5bvB8K66RJcDw6D+DWD46PJzYY5vO
 eDa1qIzicWZQVa+Tj+tvh78+3JV39N2+YTs4W7Zet+wPqLQDpuJA3IkGf51pMadmdgN/7QezZ3g
 Gr1VhCWJ0lYYBVYUFZgQqm6FM4nK9BbcjQAdFSoqAAR1EepB27l5OtrBuJeCToKRHCxXk1HjQLO
 1/BGvh/5dUsS+DayKCC9IlYholCcxqFeNs1w/aQ0fiJBFUZYryXjKzBA==
X-Received: by 2002:a05:6820:c751:b0:71a:efbe:ef21 with SMTP id
 006d021491bc7-71bf1acf6f1mr4566144eaf.5.1796561008118; 
 Sun, 06 Dec 2026 04:43:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:11 -0700
Subject: [PATCH 14/29] mtd: nand: sunxi: preserve the marker in ECC page reads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-14-0b50b0d379ec@gmail.com>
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

