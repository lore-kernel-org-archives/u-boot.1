Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5375F606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vE3gbLI7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgmXOXyM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2E3B281156;
	Sun,  6 Dec 2026 12:43:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7r1CCmU3eXq7; Sun,  6 Dec 2026 12:43:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 427BC809A4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561035;
	b=fa4WPfs1X7/l+q3M0CvpmKw2cScRFnYj/HfDPlcEAfIsrB1g2a/mZSOTie6XmhQeCx1h
	 eMJlyUvT0RbGs05x+S/PvNynrHVrYvCy/n+m+lBVR2xGw2Zx3+zAeWhCaT4aQkD6+Aztc
	 Ma18peS70QC6dU9MGYROH+Z/CzEOnEJZVsqoLPJmuMA3uP68fIhZCD2R9+lzXD3NsSMPf
	 Q6jb5lnpxgv3X6rpnG8kbF0hbLHSlr8xVV2XoZeTmffrVr8/f6YZPlr2tsWD02wS5phuS
	 TCuMWSezSUh4LcwetHiMbum7pmYRmsSbmGBAmQQfPA/ZD5b4Ug170IiNVh5tsGlBoFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561035;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0lYV9iOj6qUTCk8djCUWw+2NvN3ZXulYZiEh9KgCex4=;
	b=NwFr1egn8ac3QoE0AVAhpVI3gqfn6uhmmWOJnczGSTtlj8wlOMRdYrdQG3Lnpv1NjveX
	 jv67HqwcQwnqZ6nAS8Y5i9ncj1twyofFbhNIbLvQ6eycsv3tfHUvb69cVrRWQqz7Wc4Rl
	 ZmdCilpctv9BVp7Stfr7vrt41l/ypWmce8swZWeOGT51IIqHEoEs+Q6t6xo40bfzxXNWU
	 izfw61p63nk8cqFts9qbt2/Pw2jSoWPWA9L+iQptK419Rsuky6toPrid9IuKsW24Gbjfx
	 CxXuVj3++QXwLZxmJ9IttVX4y4VfmntfKoaHD9fnUpw93asiU6mqJ3msY50vCWqVA+Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561035;
	bh=0lYV9iOj6qUTCk8djCUWw+2NvN3ZXulYZiEh9KgCex4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vE3gbLI7QVCV7vWQxuCpNirNP11cIq5OYHTbGGIxLkkBsHs07hkZmjGvBSzKLZQ+k
	 YtsZfWal+bAWHtbXPb6Aeb/mHYT+AMuiRAlRq35xyEpiEI2TRrIuzEYqAtW2Zg5Eeo
	 hKtJvRGv80eYiE02KDvRUb/iveKOB8R6y2w1PiV7pfbJBlFlh2swXz/JFSlIWk3FmG
	 io3+Adklc90XIv4qbklG8jTPXmW/UpkB0x8VYtqV/7BoXzvRmqs6wbJ3alKEusU1Wc
	 o4Dof4QiTPfvbbOs57PhagQjAmGQYiaB1LVgoDml0WqWaisyS0hWiERHQNi9s7fy2Q
	 K+T3hWkq+UHIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 427BC809A4;
	Sun,  6 Dec 2026 12:43:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 217D17AA
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 112D140765
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DSN4XpH3kvi5 for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 032CC406F0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=dgmXOXyM
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 032CC406F0
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:38 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-71ab5e64742so1248568eaf.3
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561018; x=1797165818;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0lYV9iOj6qUTCk8djCUWw+2NvN3ZXulYZiEh9KgCex4=;
 b=dgmXOXyMOAet2ra4E4fN/tEHzsb8SDE1K1YZyg++oRQvwApT66A4wCTIT1RN6NuTb4
 sHAaX0g7KiuQJSG51GAoFettRpfhLjV8VlAdbxcupzIg2x+T3orVqo6PK62csLMknI4Q
 nnDp+MIqHBIY+aCnP1iEciMq2R5V0SFlV2Esqd0s0l6OewojAUHJiw6L3roNaz3pq73G
 TVm2Nu1+Clxab3bgcWv7S8DHh8d6StVQ5Pr7btH9DsYTzml355NLT5/pQChemn+SXYBq
 aaZPiylfpkWbXplnRaj0SugsIJOTIu1ft1dVa0bbMSWjHee3gJmaygD86Uy0p44pcN9C
 8loQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561018; x=1797165818;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0lYV9iOj6qUTCk8djCUWw+2NvN3ZXulYZiEh9KgCex4=;
 b=vpRbzPSlSaly2WaJ1kMZsG+CWxoiR9/2EHLHTRPF4hV5DYsBV+AKf48x/w39YGlcYu
 vhYS44BJtRBBQ4bWT9/sqvXKzdCeWSuVXYsVL7o7OvpRsYpn78RHA38lUbqfRWXSsDGr
 Kqcp+voR6bqCeaq+IBDPsBR0xCEmWp6/vjZO5TpDD9HVtkLrvocRKQu+hbu6GQZh29wm
 nV/BaNw/dgzwO6s4zPnyfMs7kkiBQGBxPe2tABalee6oyE+HbffoFG+1Vx4rl2fRpn7F
 q2fPpaqOXQajQ4BGPBOsCw9IJMCMZwmNtyzSAQk9NPgXoQc1whm+roivUhDvOu9H8Xs/
 hVyw==
X-Forwarded-Encrypted: i=1;
 AL+hErEJ2BYZ+SnNy3Szez1CODxolZxqUL5pQPKdmjrmx7rW3DNkxh5stbfHM+OiSR8tdbICoQ1jJ30=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9/7mXYhYIL3yHrsPUm4qKAS60WV7vW+IhNraRsTObBY14pNZVS
 hm4eDD9GH4vVEybuVs0V4p4GLUbdJRTIwapacKFNs+5ooxrjIcQ3o9zc
X-Gm-Gg: AZFdTZffiYVRu2wPXfklMUMcJGEU6kJi7QTSWWuV05BHs+/MY8MXM/vVFa9jMOn/pj9
 Hh2wLOZVRsLJbS8bfuchh2CT8a+xgmQdpsk+iS7fVDgG+hcvBraiVJBzDy7v30J5WATY8OR/NfG
 bMzKlUWEQOV4RH0jhElmkO4T87Y89osJF5xXc7vp/Ss9G/9jSH7gi0vnpvGW1GaCGid2sLxIB+p
 qKSSdMh7tewAh3ohMtjk2ageAAOaaj0M+p+qL/sxl4+BT7OKdfYHdUIZfgOdrhE4iZkVvsxq55Y
 Hc8VOoluJB2bixnYjOOe/jGl/CGaHer1e+a4Kk1+dzj20IuslHRQoT1cTSVWQqAj1G2mJ9hudhR
 rCXEfY68ruJzvzXIzD42cPUN5/FJzWfdDcKiIFguDGcy3EolHW/PQGQgkRIImSO4XYVLRFlgxiS
 L6t9rCtXeBZMcsLeuJGJT7f1r+zXR+xTlMwiCCOVGps0t//txekH1R9WtaaKeIg6tkKMJemnPwk
 7KrUgWGQQu4J3UjotFpbTwGfbtKSLAI66PkHiRPt+tWpQeJzbh1wv8ssZ7jN8eINb7dmBVVQhuk
 Ltl2GKvRaWB3YRQMa0CtO+zPNZ7dcZN14HOxRzYf992fRDQ2TmCFsBcIbFSJ3fK/fudAPCzeJ4c
 7L2KUavrDjAOYpZpSkgXtMW1ZWYhlDFbazn0CgfUj5cJPd5oMUTo9Xz93lBBlTMM2ZLKk9UoNIq
 Q6O6KefAiDX5nvS9xqulgKAROyMrcOBCaeXQfSOWDAf6ZofLp4ssOo21c=
X-Received: by 2002:a05:6820:c0db:10b0:71b:cd75:e9f9 with SMTP id
 006d021491bc7-71bf207170dmr4303025eaf.23.1796561017747; 
 Sun, 06 Dec 2026 04:43:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:18 -0700
Subject: [PATCH 21/29] mtd: nand: sunxi: select the protected OOB layout
 from match data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-21-0b50b0d379ec@gmail.com>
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

ECC strength selection and page setup must agree on how much spare
space the controller uses for protected data. A10 needs four bytes
per ECC step and historically reserves two more bytes when maximizing
strength. H616 reserves the first four-byte word for the bad-block
marker, then assigns the space left after parity to the ECC steps.

Select the reservation and optional setup together from controller
match data, as in Linux. Keep the selected strengths and byte positions
unchanged so existing media can be read with the same layout.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 48 ++++++++++++++++++++++++++-------------
 drivers/mtd/nand/raw/sunxi_nand.h | 11 +++++++++
 2 files changed, 43 insertions(+), 16 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 00f438a031f..420864f7f30 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1726,23 +1726,34 @@ static int sunxi_nfc_ecc_steps(struct mtd_info *mtd, unsigned int step_size)
 	return mtd->writesize / step_size;
 }
 
-static int sunxi_nfc_init_user_data(struct nand_chip *nand, u32 oobsize,
-				    int ecc_bytes, int nsectors)
+static unsigned int sunxi_nfc_fixed_min_user_data(int nsteps)
+{
+	/* Preserve the ECC strength selected with the legacy BBM allowance. */
+	return nsteps * USER_DATA_SZ + SUNXI_NFC_BBM_SIZE;
+}
+
+static unsigned int sunxi_nfc_variable_min_user_data(int nsteps)
+{
+	/* The first protected word contains the bad-block marker. */
+	return USER_DATA_SZ;
+}
+
+static int sunxi_nfc_variable_init_user_data(struct nand_chip *nand, int nsteps)
 {
 	struct sunxi_nand_chip *sunxi_nand = to_sunxi_nand(nand);
 	struct sunxi_nfc *nfc = to_sunxi_nfc(nand->controller);
 	const struct sunxi_nfc_caps *caps = nfc->caps;
-	int remaining_bytes = oobsize - (ecc_bytes * nsectors);
+	int remaining_bytes = nand_to_mtd(nand)->oobsize - nand->ecc.bytes * nsteps;
 	int i, step;
 
-	if (nsectors <= 0)
+	if (nsteps <= 0)
 		return -EINVAL;
 
-	sunxi_nand->user_data_bytes = kzalloc(nsectors, GFP_KERNEL);
+	sunxi_nand->user_data_bytes = kzalloc(nsteps, GFP_KERNEL);
 	if (!sunxi_nand->user_data_bytes)
 		return -ENOMEM;
 
-	for (step = 0; (step < nsectors) && (remaining_bytes > 0); step++) {
+	for (step = 0; (step < nsteps) && (remaining_bytes > 0); step++) {
 		for (i = 0; i < caps->nuser_data_tab; i++) {
 			if (caps->user_data_len_tab[i] > remaining_bytes)
 				break;
@@ -1759,12 +1770,22 @@ static int sunxi_nfc_init_user_data(struct nand_chip *nand, u32 oobsize,
 	return 0;
 }
 
+static const struct sunxi_nfc_user_data_layout sunxi_nfc_fixed_layout = {
+	.min_user_data = sunxi_nfc_fixed_min_user_data,
+};
+
+static const struct sunxi_nfc_user_data_layout sunxi_nfc_variable_layout = {
+	.min_user_data = sunxi_nfc_variable_min_user_data,
+	.init_user_data = sunxi_nfc_variable_init_user_data,
+};
+
 static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 					      struct nand_ecc_ctrl *ecc)
 {
 	struct nand_chip *nand = mtd_to_nand(mtd);
 	struct sunxi_nand_chip *sunxi_nand = to_sunxi_nand(nand);
 	struct sunxi_nfc *nfc = to_sunxi_nfc(sunxi_nand->nand.controller);
+	const struct sunxi_nfc_user_data_layout *user_layout = nfc->caps->layout;
 	struct sunxi_nand_hw_ecc *data;
 	struct nand_ecclayout *layout;
 	const u8 *strengths = nfc->caps->ecc_strengths;
@@ -1782,13 +1803,7 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 		if (nsectors < 0)
 			return nsectors;
 
-		if (!nfc->caps->reg_user_data_len) {
-			/* Preserve the fixed layout's historical two-byte BBM allowance. */
-			bytes -= nsectors * USER_DATA_SZ + 2;
-		} else {
-			/* Reserve the complete user-data word containing the BBM. */
-			bytes -= USER_DATA_SZ;
-		}
+		bytes -= user_layout->min_user_data(nsectors);
 
 		/*
 		 * Once all user data has been subtracted, the rest can be used
@@ -1861,9 +1876,8 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 		goto err;
 	}
 
-	if (nfc->caps->reg_user_data_len) {
-		ret = sunxi_nfc_init_user_data(nand, mtd->oobsize,
-					       ecc->bytes, nsectors);
+	if (user_layout->init_user_data) {
+		ret = user_layout->init_user_data(nand, nsectors);
 		if (ret)
 			goto err;
 	}
@@ -2416,6 +2430,7 @@ static const u8 sunxi_user_data_len_h6[] = {
 
 static const struct sunxi_nfc_caps sunxi_nfc_a10_caps = {
 	.timings = &sun4i_a10_nfc_timings,
+	.layout = &sunxi_nfc_fixed_layout,
 	.has_ecc_block_512 = true,
 	.nstrengths = ARRAY_SIZE(sunxi_ecc_strengths_a10),
 	.ecc_strengths = sunxi_ecc_strengths_a10,
@@ -2432,6 +2447,7 @@ static const struct sunxi_nfc_caps sunxi_nfc_a10_caps = {
 
 static const struct sunxi_nfc_caps sunxi_nfc_h616_caps = {
 	.timings = &sun50i_h616_nfc_timings,
+	.layout = &sunxi_nfc_variable_layout,
 	.nstrengths = ARRAY_SIZE(sunxi_ecc_strengths_h6),
 	.ecc_strengths = sunxi_ecc_strengths_h6,
 	.reg_ecc_err_cnt = NFC_REG_H6_ECC_ERR_CNT,
diff --git a/drivers/mtd/nand/raw/sunxi_nand.h b/drivers/mtd/nand/raw/sunxi_nand.h
index 8ff111c0820..74c7282a4a8 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.h
+++ b/drivers/mtd/nand/raw/sunxi_nand.h
@@ -184,11 +184,21 @@
 /* H6/H616 support at most 32 protected user-data bytes per ECC step. */
 #define SUNXI_NFC_MAX_USER_DATA_SZ 32
 
+struct nand_chip;
+
+struct sunxi_nfc_user_data_layout {
+	/* Space to reserve before choosing the ECC strength. */
+	unsigned int (*min_user_data)(int nsteps);
+	/* Optional setup once the parity length is known. */
+	int (*init_user_data)(struct nand_chip *nand, int nsteps);
+};
+
 /*
  * NAND Controller capabilities structure: stores NAND controller capabilities
  * for distinction between compatible strings.
  *
  * @timings:		Controller-specific timing characteristics
+ * @layout:		Protected user-data layout used by the NAND driver
  * @has_ecc_block_512:	If the ECC can handle 512B or only 1024B chuncks
  * @nstrengths:		Number of element of ECC strengths array
  * @ecc_strengths:	available ECC strengths array
@@ -212,6 +222,7 @@
  */
 struct sunxi_nfc_caps {
 	const struct sunxi_nfc_timings *timings;
+	const struct sunxi_nfc_user_data_layout *layout;
 	bool has_ecc_block_512;
 	unsigned int nstrengths;
 	const u8 *ecc_strengths;

-- 
2.53.0

