Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DC3606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=c/hSNmfF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tS9de3Cy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 744C84059A;
	Mon, 21 Dec 2026 14:25:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q1gGGYdwVL6h; Mon, 21 Dec 2026 14:25:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0C7D4405F8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797863115;
	b=f9mTmNC/OMHU19O3UnWvBTGrbaeIKplAYk10gxFwQVvQb5G2mAu2uzTznUttb42RDwFv
	 d/5872IgmfFdRpbe121zuROAfB3rDon9ilMr1+kSTQuA9hJTjNndAeL1tdPFnfPrzivWS
	 v4K8xEmhyxloXXo1wFj7c2b8UyJ3uDVyuox6QtsWgr/coyVITqpWC9XkuK077EQiem5k4
	 wGwGpiU9k+YVchjz6zerR+r1yHrdIID0lP1FxaqmYBbdJuomMOebfZlIoFOS+b7aqsqHx
	 Un2ySQVBIAX4CsZRy8+MiUVMRmnrJ3ApXSDUlTPFLmfn9PXHFbBzbFyP2doby9JURPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797863115;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fASlyplhZ2K606eZq8hndpUywCvB0DK2oKB7K8WMIek=;
	b=JpEz98c+z9lu/iaKchin+k+U9/Dk5+nwXD1m+KqZph2KKLdyU/o1pZwOjK3Hjex4s+Il
	 7TstAEu1eEgHN27jYqVWFDSf79xETLilTt2qO9+5UZI37rf8QBATlxTYmE4QiU7qM83Fa
	 3lf6ZHXqwvNp7OH08b87MXo2h5PS5NULSVtjR/HIJrWKYMHKFLu6YLlz1EZYiHc+3K5Lq
	 GcxmlZyTxgKVTbb5jpCcw+EV9dKF/o0rUsfwuRMRyrfls/ES1ukPc3AkT3u3BlCJQlSwy
	 IbjHjfCDltF1ELno1dfS+YE+f1dlKU36AybG1Dd6eSE5sZCGrMiIcU90T71lKBTp1qA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797863115;
	bh=fASlyplhZ2K606eZq8hndpUywCvB0DK2oKB7K8WMIek=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c/hSNmfFMqIWlxcOkN6WCYbwMz/UrsunGc300pQQmla84j3KqD8xwvn6prPwXu9Xb
	 vUhUFDCRFDUEdxaCB+UeGq1ek0S3IHgQCZdfwd4suJFCaTUSxT+oQOaSYp7fb7tH9z
	 R9Dvzy2IgAj6e1koDG1Nfs7bjUK3G454gXrZRF5yWFP8EV9zRxYDvdXxTkUIvpOXbe
	 AnQjWOdjArYxLyUrKiP4xL8v3Vfz5FyurG8k90lDfVuAxD3q+76iOy/J3/8Y0OWR23
	 qfk93MPaPRbZZHzDvXvkX6BSdSozmaV+FSH2yYdZQwp0APKozis0uwb282W/IKsz0h
	 M8AKgOvYYGVrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0C7D4405F8;
	Mon, 21 Dec 2026 14:25:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B94D30A
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 13:47:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1D3E980A87
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 13:47:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uUQsa3felmVY for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 13:47:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1EEE7809F6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::530"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com;
 envelope-from=krzysiek.sokolowski@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tS9de3Cy
Received: from mail-ed1-x530.google.com (mail-ed1-x530.google.com
 [IPv6:2a00:1450:4864:20::530])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1EEE7809F6
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 13:47:41 +0000 (UTC)
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6c7627eda34so4854920a12.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 05:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797860860; x=1798465660;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fASlyplhZ2K606eZq8hndpUywCvB0DK2oKB7K8WMIek=;
 b=tS9de3CyO0nQDYib64JAW6CnyBLMzXkwsgxmvmw07lCs6Ma2gkns1ZZI1i6PSOiJQN
 MC1afv0EQ1jO99MzyI9BvtpE5/64d8bZSCr5Vpubow69A4l+1DgcY05eP7vCEbfGzcSz
 e2g3VZHO2ke8KYAz7GjuRfwHR5GG5ZeqnQgB1pQ7xC9ry+/+iOmt8Q3VL4S5ib8UbcHn
 lMPKoUgd+r/GG15a/m6I5ncSPskBPrS8B3uSMTRfeBz8v6v+/tp9A3Zlv5vKh6vQBfCc
 bvAuFObuWC8uWIozn/BiuP6VQucNQdySXhzqcArUYxSaANd5gnx116JLFP/jCJU36AF4
 CFQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797860860; x=1798465660;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fASlyplhZ2K606eZq8hndpUywCvB0DK2oKB7K8WMIek=;
 b=vqZ11mpMhnjFvNrU1ccZbGOHjWd75sVPMsZTtCqeVieV0jaXC+9LK7rZ1OZ5grs919
 PkShfAJ0D4V8C1+kAgL9hSafVYr+C0D7uqx9H74OKG7cDadR1IXGZ+nLfl7ogOcw3XQF
 u5shq4ZrzTxDUxGTuugJiIbQEhUNYh1hR9z+sUwKv7caILPs2khlOkRBURNZLCeH5U/q
 72h/VRVmPsi7HqCNz1B4aPjghTDJ8epqFeKo4MeX7VgxJcZQ7JjqV6C/z40oTUjpDsAG
 CWEzsHQp8PXp2k5hhN3ORDzo/EjXapde+IVJ5f/ZcJ428qf5nD/vQ4UeubVjsUVVsKwM
 cKug==
X-Gm-Message-State: AB4q+uEcWpd8rn2j02IzXXs25XxXnCTPrWgC4PfS6Rxp/4CQs94h0DFm
 sTQUj2qVUc/I2mWINzIa/8SmIV5VpK2EFGUn+WNVf25h56qsxpzLfqrA7W3oT+xA
X-Gm-Gg: AZFdTZfBIu3jD/xxhNRsgJfuAqZ3ReFJdbkUCohBJ57N7nLkDB1S2pby7qcwU1VMsq0
 UuCauuHWsl9k2rjJAU0TiIvIMEHvrQJTh4XtrG5CN01Z39ISZNObjDnb6os4dONPJ5gSPT6H0O/
 1C+4IZI1/A/U/CZOYXE3WZquEl1KP+/X/da/WnfW7Pcd7qFRZlGhTs67Rqo0WrjrmbJ0f1G1BG8
 YJp5+nH19DlVv5CJrwjaKTL2xImMBOMlOtKpE8Qhf7hOCDkHOHV3M21aa/8fR1c9l7KFLmNx1qx
 dRUkTxicBj/vcyqv4Ju/+DBKgowsH2kioF0JS0KLXC5pf/ZHL0FMwalr8wpW3M30zP9BPdmLqfB
 XLpMOc6yQc9GFPZxE98RDGrkApnrepfxHrVBrXZ+M5G+ldViBfVDpzG8mnIBlWuYNWmE+hqhDCn
 m19bC587Y/DwVNP4Bcxz2V8Yx1NfCHZCLRAD1pVTEXQ6zR25EyynclbvXy1ugOckepDRZmSrE+1
 kQHtdLAH/PsB5tRpjRRDYWvkmZMcudK2u2R1nt+oKH6IwtCB7hjsq+1iy3A7SKiNdjr6s6HYoGk
 3Hlgh4ZxeeFudyAHuVzNO3NDcuhQZHmvgE82O2TjBgXMpOJ6j3oMwmZvKso=
X-Received: by 2002:a05:6402:42c8:b0:6c6:682a:6556 with SMTP id
 4fb4d7f45d1cf-6ce649877bbmr3777563a12.27.1797860859807; 
 Mon, 21 Dec 2026 05:47:39 -0800 (PST)
Received: from [127.0.1.1] ([195.136.82.49]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce44824a0csm1772349a12.20.2026.12.21.05.47.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 05:47:39 -0800 (PST)
From: =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Date: Mon, 21 Dec 2026 14:47:21 +0100
Subject: [PATCH 1/2] clk: rockchip: rk3128: wait for the PLL lock bit to be set
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-rk3128-clk-v1-1-78efd49b3acf@gmail.com>
References: <20261221-rk3128-clk-v1-0-78efd49b3acf@gmail.com>
In-Reply-To: <20261221-rk3128-clk-v1-0-78efd49b3acf@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797860858; l=3708;
 i=krzysiek.sokolowski@gmail.com; s=20261028; h=from:subject:message-id;
 bh=CwnH+6mLAX73P0Sx+2SaFoLpaFN9o3jxpg7qCs1TFXU=;
 b=lSIkeJh5BmV0zpGyh8L9l/Wr0RDtLsl20KsWNmF+PMrshu0HV7Dz6OHOVTa/mNl690W72IjnS
 ylxYKRpLfpiA8cRzFwzOsKSMP6XgoNioRdanvRinunZCQI3y55r8z44
X-Developer-Key: i=krzysiek.sokolowski@gmail.com; a=ed25519;
 pk=qeeCHf+lXP5Q+6LakjbiVVxxcDVYb7Op1WMfhoaK2T0=
X-Mailman-Approved-At: Mon, 21 Dec 2026 14:24:59 +0000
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

PLL_CON1[10] (LOCK) reads 1 once the PLL has locked (RK312X TRM,
section 3.9.2). rkclk_set_pll() loops while the bit is set, so it
returns at once while the PLL is still unlocked, and it would spin
forever if the PLL locked before the first read.

Wait for the bit to be set instead, give up after 1 ms, and return the
error from rkclk_init(), the clock probe and the VOP clock setter
instead of ignoring it.

Tested on a Powkiddy A12 (RK3128), booting from the SD card, also from
a cold power-on.

Fixes: 9246d9e54194 ("rockchip: rk3128: add clock driver")
Signed-off-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
---
 drivers/clk/rockchip/clk_rk3128.c | 31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/clk/rockchip/clk_rk3128.c b/drivers/clk/rockchip/clk_rk3128.c
index a07285593..80d33c68e 100644
--- a/drivers/clk/rockchip/clk_rk3128.c
+++ b/drivers/clk/rockchip/clk_rk3128.c
@@ -41,6 +41,7 @@ static int rkclk_set_pll(struct rk3128_cru *cru, enum rk_clk_id clk_id,
 			 const struct pll_div *div)
 {
 	int pll_id = rk_pll_id(clk_id);
+	int timeout = 1000;
 	struct rk3128_pll *pll = &cru->pll[pll_id];
 
 	/* All PLLs have same VCO and output frequency range restrictions. */
@@ -68,9 +69,12 @@ static int rkclk_set_pll(struct rk3128_cru *cru, enum rk_clk_id clk_id,
 	/* Power Up */
 	rk_clrreg(&pll->con1, 1 << PLL_PD_SHIFT);
 
-	/* waiting for pll lock */
-	while (readl(&pll->con1) & (1 << PLL_LOCK_STATUS_SHIFT))
+	/* LOCK is active high; allow up to 1 ms for the PLL to settle. */
+	while (!(readl(&pll->con1) & PLL_LOCK_STATUS_MASK)) {
+		if (!timeout--)
+			return -ETIMEDOUT;
 		udelay(1);
+	}
 
 	return 0;
 }
@@ -139,8 +143,9 @@ static int pll_para_config(u32 freq_hz, struct pll_div *div)
 	return 0;
 }
 
-static void rkclk_init(struct rk3128_cru *cru)
+static int rkclk_init(struct rk3128_cru *cru)
 {
+	int ret;
 	u32 aclk_div;
 	u32 hclk_div;
 	u32 pclk_div;
@@ -152,8 +157,12 @@ static void rkclk_init(struct rk3128_cru *cru)
 		     APLL_MODE_SLOW << APLL_MODE_SHIFT);
 
 	/* init pll */
-	rkclk_set_pll(cru, CLK_ARM, &apll_init_cfg);
-	rkclk_set_pll(cru, CLK_GENERAL, &gpll_init_cfg);
+	ret = rkclk_set_pll(cru, CLK_ARM, &apll_init_cfg);
+	if (ret)
+		return ret;
+	ret = rkclk_set_pll(cru, CLK_GENERAL, &gpll_init_cfg);
+	if (ret)
+		return ret;
 
 	/*
 	 * select apll as cpu/core clock pll source and
@@ -234,6 +243,8 @@ static void rkclk_init(struct rk3128_cru *cru)
 		     NANDC_PLL_SEL_MASK | NANDC_CLK_DIV_MASK,
 		     NANDC_PLL_SEL_GPLL << NANDC_PLL_SEL_SHIFT |
 		     3 << NANDC_CLK_DIV_SHIFT);
+
+	return 0;
 }
 
 /* Get pll rate by id */
@@ -417,7 +428,7 @@ static ulong rk3128_saradc_set_clk(struct rk3128_cru *cru, uint hz)
 
 static ulong rk3128_vop_set_clk(struct rk3128_cru *cru, ulong clk_id, uint hz)
 {
-	int src_clk_div;
+	int src_clk_div, ret;
 	struct pll_div cpll_config = {0};
 
 	src_clk_div = GPLL_HZ / hz;
@@ -439,7 +450,9 @@ static ulong rk3128_vop_set_clk(struct rk3128_cru *cru, ulong clk_id, uint hz)
 	case DCLK_VOP:
 		if (pll_para_config(hz, &cpll_config))
 			return -1;
-		rkclk_set_pll(cru, CLK_CODEC, &cpll_config);
+		ret = rkclk_set_pll(cru, CLK_CODEC, &cpll_config);
+		if (ret)
+			return ret;
 
 		rk_clrsetreg(&cru->cru_clksel_con[27],
 			     DCLK_VOP_SEL_MASK | DCLK_VOP_DIV_CON_MASK,
@@ -558,9 +571,7 @@ static int rk3128_clk_probe(struct udevice *dev)
 {
 	struct rk3128_clk_priv *priv = dev_get_priv(dev);
 
-	rkclk_init(priv->cru);
-
-	return 0;
+	return rkclk_init(priv->cru);
 }
 
 static int rk3128_clk_bind(struct udevice *dev)

-- 
2.55.0

