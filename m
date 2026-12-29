Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654C8606A689
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 17:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FaO2S9jC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcYUHA5G
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3C20880E27;
	Tue, 29 Dec 2026 17:33:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9XgDVyjIBR-K; Tue, 29 Dec 2026 17:33:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 71B3D80E4A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798565634;
	b=dopaF5VSdhryBLUpMs/34V9W8tuK33Fib6bbZ+LgmllPJeNOnu6H7zSjtHuA6ed0gLNx
	 HlYf9K3qvw/ICOkoSS8HQ7iC8+OjwcwB5ryEkM6nvfAO2ugRY5SJNnK/6t7SScVirkYz4
	 inuC+ZC8ZBNez8v+2punwIx/yhx5ZzbZco5+wQEklJlhkD3Y81Q8iHn8HN7c9ELP0PrSM
	 nTkb24MrXoQCBgt1M6S2CBpEzAPdtxLBlAf2Ur0IA6qkzsG/hvEPoT2zPwunpFb5ZkFDE
	 R0upfX+a4zLLoNSziE6iJmlYPmMzkPgDH4QaGXL4f4VcCrOCwQ85P/YFumDXzVYlTjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798565634;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OoVKJyg8GFBQhqxKCSyx5EjLh8F041ojW+L7q+ZSuOU=;
	b=ccm2la0agJh44EiZ4O2oWOBFq+9X4OWT8sVvIMj0yWxmPCrBCyEqgd0snAxoH5X8VbAg
	 bVob1Y4z4U5vVa6mJt776gd7JGAC6bnvkMus+xxPPor8ePVwCK3nIiv8yPiZP+f+bsTlM
	 rSh+bIRf8hTzV5eSxa2cdBgE91ruADuqb0S54KArIKTZ1Ol8o9ppFo6GvtNAg1LfpkAp0
	 Rg3Q6gk06TBYZ7qnhrCX2Cmm0ynjLgW5z1qfNhfVuTnFjUVZ59TYbdzzZlGeoN4EM45Ue
	 y4YLJCT1MZ5vgCk4oAO2xDebmhx/GKCUrcDnunDMFAqI6aobn0MnoHqFcQkv84pFiXA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798565634;
	bh=OoVKJyg8GFBQhqxKCSyx5EjLh8F041ojW+L7q+ZSuOU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FaO2S9jCbO13kXxTpEQUMen7DChFmHAOFi38G/uTmbkn2/JM4rf6pIvxGXDEEUTNM
	 csgJWZON2zRNzTq3rkUk6rZU832wVCW96PGxM/HQsfzn0HIDzDIMcPgIN01jsToXoR
	 XLJOA43FJ4/Gy/S15DSW8eNRy6GlI59zKJcmqCTbEkrgt9lk2SmZqVtVVI1TkSWsM1
	 vBfE0kzwpMGoJE5KVBx5qmgGAAqW0UiZeDL+BbaiV9pj+PLyM03NW9EpY51ovHpee8
	 yM29IagGI8RtPPGXl2DL72X4dKhME/lYDUidwxr7x0kmml+AwSSxBTsb/5QMLhNv1+
	 e00LYALVVE2eg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 71B3D80E4A;
	Tue, 29 Dec 2026 17:33:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 83A0B1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6984B401A1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wm0qfR5TOsM0 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 17:27:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 53821401D1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::633"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com;
 envelope-from=krzysiek.sokolowski@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=zcYUHA5G
Received: from mail-ej1-x633.google.com (mail-ej1-x633.google.com
 [IPv6:2a00:1450:4864:20::633])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 53821401D1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:12 +0000 (UTC)
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-c525b413cceso1055165766b.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798565230; x=1799170030;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OoVKJyg8GFBQhqxKCSyx5EjLh8F041ojW+L7q+ZSuOU=;
 b=zcYUHA5GPXgniRC9e2q0i36lBhrIupFe/xOTmObaa7cgQ0Ls4ge0TGSxr/9i3BqtcN
 fkhmxUnQCmrUZW8thtiWyRCQdrUjDNX6gNRXKMcgum/GPEFnJO2L3kpMZAINa27v8eWZ
 E/97ZZnSfgcxqfg+RL44wHn+U41tLOygvBElhC7QtKAqT4G2yxIiHiqUqB84JovWwoyI
 rlykyNGmFTA41j/9Lg0ww9vgV/GsbvmWKhGCG+Z/veD3RjQFqRREnV1icZGNjhH3VH4o
 rsO1d2cQc1ZvyG9T/a8EoRJ3TQpKtc7jaNwTU0I/5cRzu8/JCLc67DvL5qmxFGkEM/+c
 eeYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798565230; x=1799170030;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OoVKJyg8GFBQhqxKCSyx5EjLh8F041ojW+L7q+ZSuOU=;
 b=ncL5H7Ix+6QoySzV+mpyI1oncJvqbsh7q71tNKeiAP1jCJwAP6LfPSve/TOhrKw/Z7
 WF449RBVgGurex2bF8LY0aYpHssX1/a+ZGj/ubvBFZiBoBfYlRj63k+zUVHT1u+SKiJE
 y8+62WpOFJQDpDd2B2ZpaDDmfXrgIv42EcRxLuh/+HvMLfEQXSDn+BiPSdUQ9qwgqwtZ
 ixSy15KwT4xfOW3/z+m7/hR1nZ+Guh0SPEEF/JV6T7PxOhxzlyakyF09QQbUaf0lubNJ
 CHUfFoIMZ4tCXjyAfxKmkdBhOJLN772xC/3yuSu7EalwcR8w8gik9F11eHvd3+bFmSPJ
 CNEA==
X-Gm-Message-State: AB4q+uGcvCngDtF8saN0OBxwr/SoH+D5C7vhawk+ZpWFx2DGE3Bh0oHC
 Soq5O2NF34ydEau4dkOOllKJ/tRyult0gx30jm59ks6c64H2+SD0NtGg
X-Gm-Gg: AZFdTZeYIHFUPhbpjc6KlkK+GbFqVh1zl32PGK21RsBuerxcDOw2HXVeuwj4JCfST3U
 jfObkYeNHwliO9NCS7XU9wi45B8PnUynHxnr0QiE4ffkibYuBh0sgrgRWb4s6hxiFFhKakporif
 KhYDaqS37JtRaHixRVJTrxrCY2EVnPyRfgeaZdhgo1QApdViLP3V8w5Oe8EXCOjvAOds19HAub/
 q/mZKhj8QUJ/E2hW+9XoFviGCtk4kcxrTQhI2wnG990DBqBUiO7JYispF+tzDYtvW8fnVjxB33n
 6hiOambfFDDiqqhot7JTI2TxMmlajwh67PQmLE1IqmsasuIQxOKMam98Q13oDdfQhRrI4VDGRWr
 3NDIZtp1Ev/vH8aXyrjQVs/6do9rhDShBpsK5CwNPXlYSdu+M/YeK7Vpnw26dPz1sr1docuEDMV
 qU8z4450Q6UkzVuKhnaUGZd+yMbChWWQUmu5buYGcoOz1LBoRRzc49cJVBwsZcJf2B5hBdJq7OF
 AGD3KsmNkU9lO412iGF8dJh1kho+oj24TXyvy8VpOjoxxvNUlgrAb05ctAfs2hLW5J2UQiPMWQg
 Ll1xBrQjveopVuB9/6Oz2I019zA025sPH1pXePzdy9M0YsZyF9cmb+tHrkx2MCtdJbYj8juRfyk
 OCawm
X-Received: by 2002:a17:907:3d55:b0:c52:490d:70e0 with SMTP id
 a640c23a62f3a-c59ea80ee3cmr1312702766b.37.1798565230029; 
 Tue, 29 Dec 2026 09:27:10 -0800 (PST)
Received: from [127.0.1.1] ([195.136.82.49]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6374fdsm879135866b.62.2026.12.29.09.27.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:27:09 -0800 (PST)
From: =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Date: Tue, 29 Dec 2026 18:27:02 +0100
Subject: [PATCH v2 2/6] clk: rockchip: rk3128: time out if a PLL does not lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-rk3128-clk-v2-2-77bba1e6501c@gmail.com>
References: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
In-Reply-To: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Pablo Mazzini <pmazzini@gmail.com>, 
 =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798565228; l=3391;
 i=krzysiek.sokolowski@gmail.com; s=20261028; h=from:subject:message-id;
 bh=LjkZLwHlOz1C0YGTbTkUbqQsscP1VOYNz2FVH9M2aTs=;
 b=aQ41Sn9wzqJRVysL1fEUuCMJZTjIle2DnOIpkHzBnAK6N3zCRAXoI18qnc84sTFgqJa9Ih7WK
 0kTUQ+UIth3C5TGTl7IHkGBYfK65Ken/VfSpRJlfOBJ6Uix9dikSkyT
X-Developer-Key: i=krzysiek.sokolowski@gmail.com; a=ed25519;
 pk=qeeCHf+lXP5Q+6LakjbiVVxxcDVYb7Op1WMfhoaK2T0=
X-Mailman-Approved-At: Tue, 29 Dec 2026 17:33:45 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rkclk_set_pll() waits forever if a PLL does not lock. Give up after
1 ms, like the Linux driver, and return -ETIMEDOUT. Pass the error on
from rkclk_init(), the clock probe and the VOP clock setter.

Tested on a Powkiddy A12 (RK3128), booting from the SD card, also from
a cold power-on. The timeout itself was not triggered.

Signed-off-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
---
 drivers/clk/rockchip/clk_rk3128.c | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/drivers/clk/rockchip/clk_rk3128.c b/drivers/clk/rockchip/clk_rk3128.c
index ab40ff851..291a1cbf8 100644
--- a/drivers/clk/rockchip/clk_rk3128.c
+++ b/drivers/clk/rockchip/clk_rk3128.c
@@ -41,6 +41,7 @@ static int rkclk_set_pll(struct rk3128_cru *cru, enum rk_clk_id clk_id,
 			 const struct pll_div *div)
 {
 	int pll_id = rk_pll_id(clk_id);
+	int timeout = 1000;
 	struct rk3128_pll *pll = &cru->pll[pll_id];
 
 	/* All PLLs have same VCO and output frequency range restrictions. */
@@ -69,8 +70,11 @@ static int rkclk_set_pll(struct rk3128_cru *cru, enum rk_clk_id clk_id,
 	rk_clrreg(&pll->con1, 1 << PLL_PD_SHIFT);
 
 	/* waiting for pll lock */
-	while (!(readl(&pll->con1) & (1 << PLL_LOCK_STATUS_SHIFT)))
+	while (!(readl(&pll->con1) & (1 << PLL_LOCK_STATUS_SHIFT))) {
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

