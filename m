Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D3F606A333
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SI6olXis;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZbqDS9WV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C219A809A4;
	Sun,  6 Dec 2026 12:43:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GnUNgTunnc_W; Sun,  6 Dec 2026 12:43:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 06625812B4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561037;
	b=f5oQyfVBrQ36MKQZIy1XuLpMc5k8IHIJ7W5znGHkfOgM6LFdckq7gx+x4oiWLeR+fEB1
	 r8faYjMqsTWhqhDJce3lzafGAfIgC9Cn9rOuWbbqkPZ5zDNxiRLpfggTIjgOR5nfmUbrW
	 6FEJbtaJf4eLdR159UZld9KFo5tE1S9aaf5kW521shB27eCAbeae7WO8mDNJOuAUbYstd
	 Uu76C2CVnFu+eehCwjFjCiM/8jExn0OItVKLMpizQfv4TFekKXVLSA48rJVoY5kY9O+6M
	 NyGCmMazIfp54IwxYEBkom+nrH0B2m5wW7uChUJ/SstLtb3EUVkldHEQ5HkFxlvg2qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561037;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sUhEqAAvJP2DCgjVYk6bBhSHquLDgF6hOI6iggTqHtc=;
	b=ivR80vcZAaSp40ksk8Vl3+jbUwODD9CgdBWukDXcLs7eqXbhdpfJZhvq2dbamHuyErL1
	 gjw7quC3QTLiEBivrHOUZI9SbIF7g1nmCLty9l1DGLeq4PFMP9bsGgk8q2tNnStEirWuf
	 f3Sz9yorimw8d7JRy1PGtIQ92MH5efrEu0fdYZAFOMp7u2j8n2JYLG2CndmmbnCisqQNL
	 C/mlW18b7r1shy1ZC1OyOfLnJO+OwaOESTTXUYt4JougsiAE5Uk3R6XoDuSDroekfAmTe
	 MjQwH7xWLy4lWFYxVMyEo5L0UmKlFtIkDZqRmjCscpTHIfTp+fFPwAOIJlD6EOxXeng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561037;
	bh=sUhEqAAvJP2DCgjVYk6bBhSHquLDgF6hOI6iggTqHtc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SI6olXisd8myackZczJlmVaZpAKjbHkxgoO6Se9MkqYkfVA1KsjMxWxiVGaErIQwH
	 wqTDMBs364qMUh9S07W3rzDVccFvjw5VEod1F5vQ45mCgS8NZ3/bSITUp599LyJ873
	 Hkbv0jQNQlPzR1TFfMAjHbzkAecyz0HzPUWlDwGz8AnZ/GbwzoD2JGb0HonW+vXFy7
	 McNzoPym53uD3ZtHTQmvnkrUppj3W+ihnx8Mrf5NQ+J0tm+M0EN32jwktxznlxedwP
	 NQe4JrqkcDiJN3zSiVxbfAXJN7wTSOnoyq3eXoJ1JhgyCZBdLUnb/f06c2lVZdfiUq
	 toj8+7RqWFT5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 06625812B4;
	Sun,  6 Dec 2026 12:43:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7848436A
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6A4C9406E8
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SDYCBaFG7f_d for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4892E4074F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZbqDS9WV
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4892E4074F
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:40 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-71c03f0e077so257372eaf.0
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561019; x=1797165819;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sUhEqAAvJP2DCgjVYk6bBhSHquLDgF6hOI6iggTqHtc=;
 b=ZbqDS9WVW58YDCFlGYvRVnUowzkR7tUswZkzJ5BdPEQP2xmpwGaLO21INHgtgMK7yr
 v1g/pOi2Bn0XzaV+nGFuqj1tEF/ehtNMoASY9YYnxc9WXCIjBv+nrlFG/P8vJQEbsW+W
 d6fn/Q5lk0dZ6Q1s25vqjaqpjrTXg4wWxU0APMuBElWx6lpUJSKHZ8qMiax9nbd/EHj7
 gdQ+SSHTEO72HCHOaGV51EIL1LhVa3c+3zz3QfHLsWYf8okfrAkttStc5uLboxbM2RRu
 G7UCPMHXDsZo+kMwpQ3+smfux7pEEOWBq45Ic52MbDr40P2tgxUul2tzFc2it9cP6RZM
 bmMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561019; x=1797165819;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sUhEqAAvJP2DCgjVYk6bBhSHquLDgF6hOI6iggTqHtc=;
 b=XMDu6ENiVegHt63yLgWDwYJyt93Nr2rUj+T/TT08cbTL87pCYPk8HZYAIOk6t25v1B
 0YnGWJVWVXiXML2P9+JI+i3A6G2HmeOYdpf8gtZX6u1SDj6E4OWqIH/oLwha4kbLzsLR
 8g51FOESR/MvLPcG+t+MvMTvW41C2Bk+Ii07HZlKyZua2ZsR18LujbGoGq0TWM6PpvbI
 MmllzgovZqAXdLg2jVlV+RJm2m1CzlSmCwHd4WDDA9A1R6Q+rx7DOIYLI9xa0VS2U2iB
 zGTNcLzqA3AQQzXPH0rky2lFgrQ2Pfi7kGutZ7eD5mTFHZVkfHQ9afRTCe3ODyDYH61i
 9/tQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFgMUJwvqefEUrDusoQDgzyd4/PP1kD5bUsYuWBm20QnZQbrSnnLfoRhGxPBkVPllDrEZPdLiM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+FLTdqZtyq/8EN59TQXCfBBtJr4Oz4cusr4aKadLZauIE5u0be
 qdIb932dcGoS7uqMkyL4z+ka0CmWiRGyFIeDVQ/73MvzFpYJf+OAZ6rr
X-Gm-Gg: AZFdTZdXrcnwlpHMiAtj5if3GJUZ/UGRTJjFySG6HPzPr5kaQIms4tw28AzwuWStM3q
 1baxPW37gbmYgdi3WUPrWcnG0d+8miG1jc8/A3NnVcRkX1kegrh2sUubUv5NjAalNdJ8l2zdNQN
 MuZZqVxzjVJOzLrId1DQLsgH0RsRJjDQkxsH3Cn+EXQUKx6tj6oazeG5AqzCjaLsXrd9TmYS4fe
 pAq76hN77QW7quuBht/5/pZRME8NuO5zFPpy/DIZ6k97WOTNAm9B/Gbm15fcY4FHZ0HVg8LFP++
 6iqggT0v2vLy8zYhR4ZMGxfRxy4qhyjaKuy02SksCP4Fmx+truSLm4wPMVUL6Jm4Z3TwNWk/7q3
 5QcX5ktf/dE5mqZHaimSxSqc9MW0XXcjbDam77E9HXT3+foDGLJBhiSJ2qH5OypGvDd29eag4ZZ
 4jxQtuAag/qg5tptb0xWP7ul8khWFsyZGrYIbiKGwz1HDnRiGdYvF2X4okD3H5PWl1iL8IL8VKV
 tOMpzb9USlvPaPWDVuG45WAJB4iEDHk+H/Wlw9PWl/iV5YbhszXVflhnR+0itX0bvSX4lD0TrcO
 JNlk5XTnakqauGl/jAB6MPxjCgAyAaxAqQCnE4vCnoBkMyU0GyRQXF51onAVeL9kqf9rS1G1lJ5
 OpHUVVX+iWLwWnm19s7EPiyaY2+R71syaE8xMGYFDctSYABWq6dDAXQKeFSzfNZQ6XsJK4B6MKI
 HwOTkaozxl+qn1SWcSXVZ1E5+GFwppRRd5yiAQ+4HkCLvnXJNW7MVE0Q==
X-Received: by 2002:a05:6820:1611:b0:71a:e6e4:5554 with SMTP id
 006d021491bc7-71bf1abc0damr6460270eaf.12.1796561019165; 
 Sun, 06 Dec 2026 04:43:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:19 -0700
Subject: [PATCH 22/29] mtd: nand: sunxi: derive protected spare offsets
 from the page geometry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-22-0b50b0d379ec@gmail.com>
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

H6-class controllers assign protected bytes to the first ECC steps in
four-byte units, up to 32 per step. A10-class controllers always use
four bytes per step. Derive the prefix from these rules so there is no
per-chip array to allocate or walk when locating a step.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 95 +++++++++++++++------------------------
 drivers/mtd/nand/raw/sunxi_nand.h |  4 +-
 2 files changed, 38 insertions(+), 61 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 420864f7f30..4ff9d2bf22e 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -115,7 +115,8 @@ struct sunxi_nand_hw_ecc {
  * @clk_rate:		clk_rate required for this NAND chip
  * @timing_cfg		TIMING_CFG register value for this NAND chip
  * @selected:		current active CS
- * @user_data_bytes	array of user data lengths for all ECC steps
+ * @user_data_step:	maximum protected bytes per step, or zero for the fixed layout
+ * @user_data_total:	protected spare bytes on variable-length controllers
  * @nsels:		number of CS lines required by the NAND chip
  * @sels:		array of CS lines descriptions
  */
@@ -130,7 +131,8 @@ struct sunxi_nand_chip {
 	u32 addr[2];
 	int cmd_cycles;
 	u8 cmd[2];
-	u8 *user_data_bytes;
+	unsigned int user_data_step;
+	unsigned int user_data_total;
 	bool registered;
 	int (*read_oob)(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops);
 	int (*write_oob)(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops);
@@ -910,14 +912,14 @@ static void sunxi_nfc_reset_user_data_len(struct sunxi_nfc *nfc)
 
 static int sunxi_nfc_user_data_len_code(struct sunxi_nfc *nfc, int len)
 {
-	int i;
-
-	for (i = 0; i < nfc->caps->nuser_data_tab; i++)
-		if (len == nfc->caps->user_data_len_tab[i])
-			return i;
+	/* Each code counts four-byte words; larger codes are reserved. */
+	if (len < 0 || len > nfc->caps->max_user_data_len ||
+	    !IS_ALIGNED(len, USER_DATA_SZ)) {
+		dev_warn(nfc->dev, "Unsupported length for user data reg: %d\n", len);
+		return -EINVAL;
+	}
 
-	dev_warn(nfc->dev, "Unsupported length for user data reg: %d\n", len);
-	return -EINVAL;
+	return len / USER_DATA_SZ;
 }
 
 static void sunxi_nfc_set_user_data_len_pio(struct sunxi_nfc *nfc, int len)
@@ -933,12 +935,20 @@ static void sunxi_nfc_set_user_data_len_pio(struct sunxi_nfc *nfc, int len)
 	       nfc->regs + NFC_REG_USER_DATA_LEN(nfc, 0));
 }
 
-static u8 sunxi_nfc_user_data_sz(const struct sunxi_nand_chip *sunxi_nand, int step)
+/* Earlier ECC steps take their full share before later steps use any bytes. */
+static unsigned int sunxi_nfc_user_data_before(const struct sunxi_nand_chip *sunxi_nand,
+					       unsigned int step)
 {
-	if (!sunxi_nand->user_data_bytes)
-		return USER_DATA_SZ;
+	if (!sunxi_nand->user_data_step)
+		return step * USER_DATA_SZ;
 
-	return sunxi_nand->user_data_bytes[step];
+	return min(step * sunxi_nand->user_data_step, sunxi_nand->user_data_total);
+}
+
+static u8 sunxi_nfc_user_data_sz(const struct sunxi_nand_chip *sunxi_nand, int step)
+{
+	return sunxi_nfc_user_data_before(sunxi_nand, step + 1) -
+	       sunxi_nfc_user_data_before(sunxi_nand, step);
 }
 
 static void sunxi_nfc_hw_ecc_get_prot_oob_bytes(struct nand_chip *nand, u8 *oob,
@@ -963,15 +973,12 @@ static void sunxi_nfc_hw_ecc_get_prot_oob_bytes(struct nand_chip *nand, u8 *oob,
 		 * contained in 32 user data registers, but not at a specific
 		 * offset for each step, they are just concatenated.
 		 */
-		unsigned int user_data_off = 0;
+		unsigned int user_data_off;
 		unsigned int reg_off;
 		u8 *ptr = oob;
 		unsigned int i;
 
-		for (i = 0; i < step; i++)
-			user_data_off += sunxi_nfc_user_data_sz(sunxi_nand, i);
-
-		user_data_off /= 4;
+		user_data_off = sunxi_nfc_user_data_before(sunxi_nand, step) / USER_DATA_SZ;
 		for (i = 0; i < user_data_sz / 4; i++, ptr += 4) {
 			reg_off = NFC_REG_USER_DATA(nfc, user_data_off + i);
 			user_data = readl(nfc->regs + reg_off);
@@ -1129,13 +1136,7 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 static int sunxi_get_oob_offset(struct sunxi_nand_chip *sunxi_nand,
 				struct nand_ecc_ctrl *ecc, int step)
 {
-	int ecc_off = step * ecc->bytes;
-	int i;
-
-	for (i = 0; i < step; i++)
-		ecc_off += sunxi_nfc_user_data_sz(sunxi_nand, i);
-
-	return ecc_off;
+	return step * ecc->bytes + sunxi_nfc_user_data_before(sunxi_nand, step);
 }
 
 static void sunxi_nfc_hw_ecc_read_extra_oob(struct mtd_info *mtd,
@@ -1743,30 +1744,16 @@ static int sunxi_nfc_variable_init_user_data(struct nand_chip *nand, int nsteps)
 	struct sunxi_nand_chip *sunxi_nand = to_sunxi_nand(nand);
 	struct sunxi_nfc *nfc = to_sunxi_nfc(nand->controller);
 	const struct sunxi_nfc_caps *caps = nfc->caps;
-	int remaining_bytes = nand_to_mtd(nand)->oobsize - nand->ecc.bytes * nsteps;
-	int i, step;
+	unsigned int oobsize = nand_to_mtd(nand)->oobsize;
+	unsigned int parity = nsteps * nand->ecc.bytes;
+	unsigned int available;
 
-	if (nsteps <= 0)
-		return -EINVAL;
-
-	sunxi_nand->user_data_bytes = kzalloc(nsteps, GFP_KERNEL);
-	if (!sunxi_nand->user_data_bytes)
-		return -ENOMEM;
-
-	for (step = 0; (step < nsteps) && (remaining_bytes > 0); step++) {
-		for (i = 0; i < caps->nuser_data_tab; i++) {
-			if (caps->user_data_len_tab[i] > remaining_bytes)
-				break;
-			sunxi_nand->user_data_bytes[step] =
-				caps->user_data_len_tab[i];
-		}
-		remaining_bytes -= sunxi_nand->user_data_bytes[step];
-		if (sunxi_nand->user_data_bytes[step] == 0)
-			break;
-	}
-	if (sunxi_nand->user_data_bytes[0] < USER_DATA_SZ)
+	if (!nsteps || oobsize < parity + USER_DATA_SZ)
 		return -EINVAL;
 
+	available = min(oobsize - parity, nsteps * caps->max_user_data_len);
+	sunxi_nand->user_data_step = caps->max_user_data_len;
+	sunxi_nand->user_data_total = round_down(available, USER_DATA_SZ);
 	return 0;
 }
 
@@ -1789,7 +1776,6 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 	struct sunxi_nand_hw_ecc *data;
 	struct nand_ecclayout *layout;
 	const u8 *strengths = nfc->caps->ecc_strengths;
-	unsigned int total_user_data_sz = 0;
 	unsigned int nfree = 0;
 	int nsectors;
 	int ret;
@@ -1882,16 +1868,14 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 			goto err;
 	}
 
-	total_user_data_sz = 0;
 	for (i = 0; i < nsectors; i++) {
 		unsigned int len = sunxi_nfc_user_data_sz(sunxi_nand, i);
 
-		total_user_data_sz += len;
 		if (len > (i ? 0 : SUNXI_NFC_BBM_SIZE))
 			nfree++;
 	}
 
-	if (mtd->oobsize < ecc->bytes * nsectors + total_user_data_sz) {
+	if (mtd->oobsize < sunxi_get_oob_offset(sunxi_nand, ecc, nsectors)) {
 		ret = -EINVAL;
 		goto err;
 	}
@@ -1914,9 +1898,6 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 
 err:
 	kfree(data);
-	kfree(sunxi_nand->user_data_bytes);
-	sunxi_nand->user_data_bytes = NULL;
-
 	return ret;
 }
 
@@ -2141,7 +2122,6 @@ static void sunxi_nand_chip_cleanup(struct sunxi_nfc *nfc,
 	kfree(nand->buffers);
 	kfree(nand->data_interface);
 	sunxi_nand_ecc_cleanup(&nand->ecc);
-	kfree(chip->user_data_bytes);
 	kfree(chip);
 }
 
@@ -2424,10 +2404,6 @@ static const u8 sunxi_ecc_strengths_h6[] = {
 	16, 24, 28, 32, 40, 44, 48, 52, 56, 60, 64, 68, 72, 76, 80
 };
 
-static const u8 sunxi_user_data_len_h6[] = {
-	0, 4, 8, 12, 16, 20, 24, 28, 32
-};
-
 static const struct sunxi_nfc_caps sunxi_nfc_a10_caps = {
 	.timings = &sun4i_a10_nfc_timings,
 	.layout = &sunxi_nfc_fixed_layout,
@@ -2459,8 +2435,7 @@ static const struct sunxi_nfc_caps sunxi_nfc_h616_caps = {
 	.pat_found_mask = GENMASK(31, 0),
 	.ecc_mode_mask = GENMASK(15, 8),
 	.random_en_mask = BIT(5),
-	.user_data_len_tab = sunxi_user_data_len_h6,
-	.nuser_data_tab = ARRAY_SIZE(sunxi_user_data_len_h6),
+	.max_user_data_len = SUNXI_NFC_MAX_USER_DATA_SZ,
 	.max_ecc_steps = 32,
 };
 
diff --git a/drivers/mtd/nand/raw/sunxi_nand.h b/drivers/mtd/nand/raw/sunxi_nand.h
index 74c7282a4a8..001b28e4368 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.h
+++ b/drivers/mtd/nand/raw/sunxi_nand.h
@@ -212,7 +212,8 @@ struct sunxi_nfc_user_data_layout {
  * @pat_found_mask:	ECC_PAT_FOUND mask in NFC_REG_PAT_FOUND register
  * @ecc_mode_mask:	ECC_MODE mask in NFC_ECC_CTL register
  * @random_en_mask:	RANDOM_EN mask in NFC_ECC_CTL register
- * @user_data_len_tab:  Table of lenghts supported by USER_DATA_LEN register
+ * @max_user_data_len:	Maximum programmable user-data bytes per ECC step
+ * @user_data_len_tab:	Table of USER_DATA_LEN encodings used by the SPL reader
  *			The table index is the value to set in NFC_USER_DATA_LEN
  *			registers, and the corresponding value is the number of
  *			bytes to write
@@ -236,6 +237,7 @@ struct sunxi_nfc_caps {
 	unsigned int ecc_err_mask;
 	unsigned int ecc_mode_mask;
 	unsigned int random_en_mask;
+	unsigned int max_user_data_len;
 	const u8 *user_data_len_tab;
 	unsigned int nuser_data_tab;
 	unsigned int max_ecc_steps;

-- 
2.53.0

