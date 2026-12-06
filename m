Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADEC606A332
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wsINfaVL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5puaBiX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1155E4070D;
	Sun,  6 Dec 2026 12:43:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X19aC-9kwxUI; Sun,  6 Dec 2026 12:43:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4E516406E8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561018;
	b=OwCiiHviGc1vkxgC5+dK9d9zf95H5LZ27WiemC02b9t39gwEeDt9m5lC67UpYMfCKLkU
	 +IbWI67iubxHkejpOIRKX/gpq6hLrM5pwvjLFFi7GZfaVLCsqmhuRJuO13v+R+Jy4YQBn
	 OB6CIr4k7XiNvQ93JGWe8EMnRhKoiVDU3DG11uiRWB7e9FhryTbVJKM7mW1k4sLB/Fv10
	 0/SqYEX15+2UhIJ39BXWEKPRk7IDBHn5/jrZn98Rny2lyJ4+ITySRw+Wp0O16Do3ZSrB5
	 Tuo3e5WUyhrbpMYjiTECCl3yLOn1+s91mhrN7DDa6/XoIbFFhGiC3IK99E1cKWRN+IQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561018;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yjDvyLCWj46F1GOlOcHNsj+AQr3LoZ2At77/mk3uzEs=;
	b=WYfOT1OW54dxaOPzN9YWC6GnyigZKLzKzX4qds/SHotZe8U/AxairRSVjbQ5vSH0I+os
	 U9m7Olz8x03ZZ7ZNrU+2mawNMNhl/fyJnDXCYquiCm8mycdd2KzA1JWduM58bTcsotBEH
	 HoKWxfSAmTtpch+5PkkyWjZmWe6kTvz9Z4FTOaoFaEMAkk6PAp9nsb+zJvzfxPgw7OnWP
	 5PVq9nYAAcolvoAKvuRiSvwgKDLbQ3LvjvddDrTXS86G07PlU1SGHOEHN1e2BWeYmj8aV
	 iDXQz2wxA6S7VsNHwwT25QeuV7Hls7G5eY60+O3A0w/7h24flAPOOcBpheOP61o6+7Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5puaBiX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561018;
	bh=yjDvyLCWj46F1GOlOcHNsj+AQr3LoZ2At77/mk3uzEs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wsINfaVLmwBbyeVFCeR244GqZEG2UHPSIVM/FRX1IRlvRMfyd/UsDxMV9zI58x5Zo
	 4zzZxKBv8eG77syHaAXJtGR4lq0C6mcCiMtlWJX/zJIOATtRIgIy+0AQv9J646Vg6F
	 zL7+bpkWtKQcNpLqTpXK8rc/fZOWECc0soNCmjbpkh1R1wdFCPuASzvtmIfek4NapR
	 ogilPu/yjUCbHhuxCxVgZo+CE1ytao5dzeFDnTquQajeJHvsDeRWOPFCRSb7vvbsi6
	 LM/81TMG0aJ53k1d2i2KDyrnzuiBy7U2ARuZxJsNs0uFDmpEpt6UC5VmtRRJTwqtgL
	 +QEMzhNPMV1dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E516406E8;
	Sun,  6 Dec 2026 12:43:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 56936325
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 47F34406E5
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ozyT9JfL9B0u for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6AA33406E8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32c; helo=mail-ot1-x32c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=L5puaBiX
Received: from mail-ot1-x32c.google.com (mail-ot1-x32c.google.com
 [IPv6:2607:f8b0:4864:20::32c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6AA33406E8
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:26 +0000 (UTC)
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-86408192288so795645a34.0
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561005; x=1797165805;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yjDvyLCWj46F1GOlOcHNsj+AQr3LoZ2At77/mk3uzEs=;
 b=L5puaBiXOCOlkg0cyx2ENoskNOvy13vB60kub/pTEkV5GMAZHTnDvW2q2i2M0cR+Sh
 DTPV/FAfblfsNLWXH4c8jf1O5pZLqO+lGrhBXOOk5KTKxFxk2R0zQ00uk+UpVdkp/5Au
 UrOGjjaZ1QIGTeJ04snzkFXTuL/FYBw9axA2uGGyTmo2NkpXiOVolDonVVXaJSNVUUWM
 F6OJld1QsC50F+Bwj9nkX7MWvhjpiUtKg3kWa3UhXWRiXrh8lBVPK4D+mqRZ7ZqGuX7S
 1VnQYDctS/ZFflAZkXpoIr3q2G7/4HnSDyXcsjyIQqir5hEDO+YPdvRf2juEuHWUKrHn
 tedg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561005; x=1797165805;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yjDvyLCWj46F1GOlOcHNsj+AQr3LoZ2At77/mk3uzEs=;
 b=kGziDA/KqiUUpGs2zaP1AfjfF7Eegjat46cw2qmS7f9Q1RHV08znIBBe4KqSJnFs7g
 XHSSIyPn/OqLFAoVi1VLPhoJ65+u1JxFZL6qldq8O2E111XZgmB3WkISI/hyrcgCqWGk
 zTBuZNXu9790jduNx8xnVI/DtcqUs7zWhaGFCJWBYR12eaDILm6S9NOMW7m2bF28Jyha
 GkcneyfzMKroKhSO4xVCXUyOQScH+TmqwZqRhWDZLZiiWZhdlBi9km/b362G5kIxXN8b
 2hLpRsjZgzKRzV60pkotvaSQgb3g0fhlaRIQH3SM/hZNXOkixqUSH1vlmdPdeVew77Iu
 pvuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGaLVaMgZcbR0piPtXfdLsqwk+d7xLNz6cGl2w3HpWvVwSiaQFMP6wrMPJq1FuSD1AfMyYytqE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8Xun8JJybaijkAAU5CN6JqcBV1Ci992eD2cPJyG5D50YkbrEiX
 7jFXOKXtk1PKfhf6F7ecwL7sO82P4xZtGREV6js1iQCe/olZmGxK5V8S
X-Gm-Gg: AZFdTZeQU4kV2tAWOAMRt7aZL5tPrmjEMqDEueYsbdIdnmbWXgsiIO7dZn6BXQS0FHk
 H0K67EsUHCbEwQEa8AggDaez9f6h2oXX5cL6z7I7eUR0/QqOrOPaQGBwqH4lV5+1OfjvcRvlSur
 3YH8N2tqzLsQlRdsVQds5u1LAY4IhMJ8286DsQ0y633vfUR8+3BHpuBw7/vCHZMUAb0O336WF4U
 dyQrdek1HPnY8FG1rom3fIkbPNuXBZNivt7J4QiDHWIEA1r36q0QCLDIpvgpf0ZDgYGo/vOPYzE
 NXY8g1MhYNzwSf4BI08ykwY1jAh8p7d7clu9wKBcb3vIV7nO+9+SPgRQ2E/d2gdz85zZDImkdDH
 etlyuH8hMs/LtwoP/aSzGSW39yhbvCqMb2Q3c0PAi1IOumXIS33C+Gabpce2HHJWy/TU23nmZmj
 kzfYwRykB10LsvXTb89KWm7+uKH2Sm3pKJQ9r83SRvqB+AipeBBiKk1mYUSOjUjhhJ6vBvAvXCx
 LED9CTs4ypI/XTVO9Cf6zZjeBHzTkRWglMfYT9h1izt1WjohJlrX2VIJh1LiCOjIyd27ZVvNIoq
 0MisEq8nQfG0UdzyC2kgxVfeRTipuW1H9C2s+cwZvAV5va32F0OXF4ClGwX0skWO9HwhqUqHG90
 P1FCNajvxPw38bmqallIGk07X8NNyowwQMZedCHBmoalCDMfoUB6LJhClrUeT5PQP2Ewczd/OrL
 V+GUcT5La93LFx/U3XpnSJRrnkteFGoQCsCGkPGhb3o+BxCK9k5H3hDA==
X-Received: by 2002:a05:6820:8581:20b0:715:21d1:b73 with SMTP id
 006d021491bc7-71bf1ab8c28mr2923975eaf.3.1796561005276; 
 Sun, 06 Dec 2026 04:43:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:09 -0700
Subject: [PATCH 12/29] mtd: nand: sunxi: preserve the ECC result before
 reading spare data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-12-0b50b0d379ec@gmail.com>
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

Reading the spare area can overwrite the previous ECC command's status
and protected metadata. Snapshot both before issuing another command,
then return the corrected user bytes alongside the physical spare.

An uncorrectable step takes precedence over a pattern indication. Use
the physical spare for the erased-page check, and keep an all-zero step
separate from an erased step.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 05ca5c1559c..356dacfe08d 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1015,6 +1015,7 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 	int raw_mode = 0;
 	u32 status;
 	u32 pattern_found;
+	u8 protected_oob[SUNXI_NFC_MAX_USER_DATA_SZ];
 	bool bbm = !step;
 	int ret;
 	/* From the controller point of view, we are at step 0 */
@@ -1045,9 +1046,11 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 
 	*cur_off = oob_off + ecc->bytes + user_data_sz;
 
+	status = readl(nfc->regs + NFC_REG_ECC_ST);
 	pattern_found = readl(nfc->regs + nfc->caps->reg_pat_found);
 	pattern_found = field_get(NFC_ECC_PAT_FOUND_MSK(nfc), pattern_found);
-	if (pattern_found & NFC_ECC_PAT_FOUND(nfc_step)) {
+	if (!(status & NFC_ECC_ERR(nfc_step)) &&
+	    (pattern_found & NFC_ECC_PAT_FOUND(nfc_step))) {
 		u8 pattern = 0xff;
 
 		if (unlikely(!(readl(nfc->regs + NFC_REG_PAT_ID(nfc)) & 0x1)))
@@ -1056,30 +1059,24 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 		memset(data, pattern, ecc->size);
 		memset(oob, pattern, ecc->bytes + user_data_sz);
 
-		return 1;
+		return pattern == 0xff;
 	}
 
 	ret = NFC_ECC_ERR_CNT(nfc_step, readl(nfc->regs + NFC_REG_ECC_ERR_CNT(nfc, nfc_step)));
 
 	memcpy_fromio(data, nfc->regs + NFC_RAM0_BASE, ecc->size);
 
-	nand->cmdfunc(mtd, NAND_CMD_RNDOUT, oob_off, -1);
-	sunxi_nfc_randomizer_read_buf(mtd, oob, ecc->bytes + user_data_sz, true, page);
-	if (nfc->io_error)
-		return nfc->io_error;
-
-	status = readl(nfc->regs + NFC_REG_ECC_ST);
 	if (status & NFC_ECC_ERR(nfc_step)) {
 		/*
 		 * Re-read the data with the randomizer disabled to identify
 		 * bitflips in erased pages.
 		 */
 		if (nand->options & NAND_NEED_SCRAMBLING) {
-			nand->cmdfunc(mtd, NAND_CMD_RNDOUT, data_off, -1);
+			sunxi_nfc_read_column(mtd, page, data_off);
 			nand->read_buf(mtd, data, ecc->size);
-			nand->cmdfunc(mtd, NAND_CMD_RNDOUT, oob_off, -1);
-			nand->read_buf(mtd, oob, ecc->bytes + user_data_sz);
 		}
+		sunxi_nfc_read_column(mtd, page, oob_off);
+		nand->read_buf(mtd, oob, ecc->bytes + user_data_sz);
 		if (nfc->io_error)
 			return nfc->io_error;
 
@@ -1093,8 +1090,14 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 		 * The engine protects user_data_sz bytes of OOB data per chunk.
 		 * Retrieve the corrected OOB bytes.
 		 */
-		sunxi_nfc_hw_ecc_get_prot_oob_bytes(nand, oob, nfc_step,
+		sunxi_nfc_hw_ecc_get_prot_oob_bytes(nand, protected_oob, nfc_step,
 						    bbm, page, user_data_sz);
+		sunxi_nfc_read_column(mtd, page, oob_off);
+		sunxi_nfc_randomizer_read_buf(mtd, oob, ecc->bytes + user_data_sz,
+					      true, page);
+		if (nfc->io_error)
+			return nfc->io_error;
+		memcpy(oob, protected_oob, user_data_sz);
 	}
 
 	if (ret < 0) {

-- 
2.53.0

