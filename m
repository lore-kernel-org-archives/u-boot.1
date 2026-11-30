Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7655606A32D
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 10:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KIWxOxRb;
	dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=j2vttjhH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9BC58405E2;
	Mon, 30 Nov 2026 10:16:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cfS3iHkmrbUC; Mon, 30 Nov 2026 10:16:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C50F640562
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796033790;
	b=PB3LkNm6H9ktA94fyd2dygWAINtYamRIOCy2h0mcPA/InNuQit9rLBDJbNkad0ajLQFN
	 YDMUcB+CiFAms+0CHOOkKQePxmkE9Tb3fd1wnTvlgpLQeBQPvb5Fi/pQW4/7skOaUbV1p
	 AwuqXf3iVA7qzxaz0HVtS0kKhqQlOKK+9MA/hVUp3xXaD+j/+CC/pxjrrENNbLwiPFUsv
	 JDpQsud7g5i3Vi7VjSvvb7neeiX1pGc9hckXDfT0btB+74oKCgyp7xqRHDngo8wo+i1YH
	 4z9830bRFqJINqkMLSd4MU3CvV24xVRMj861hoJJcwTnEHaezfB7CHIT5zYGy+lAmGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796033790;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KN+rWOVOFLxnEDvPNmBeigrlTyVJV8ay+L9Q46RklKw=;
	b=Ggztq7PM1NGiCiw4mQ8gnKlAF6y94KT8v1U+H8A8GVQuvPPIliqLHgBCKFoKx/zxfcgN
	 eLfwLWg7ClTFW8/pPtnzddq79nTEk3bmTBLeKgznrvi1gsKiWVLoFLDLkUXqdtKCSrxFE
	 vjw/4wYmkkiEpWdUXH13+8vTof9wn0kpWvNoJ1YiQpAd2Ley+6bHfuYtp+H9ckD0rlNKZ
	 neTCA6zzVN+hxY4GdojmMfp15U7iZ+mvnRb+ovcHh8T6vbxEuzR1KFqlPwqKOrySyJ6Mh
	 Q1/h7KkEjMJhIvHrf9Ks27uH5J2urqxJ2KrUaDUUEYwwlnjsIirH5VR57hQGiNgx6LQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796033790;
	bh=KN+rWOVOFLxnEDvPNmBeigrlTyVJV8ay+L9Q46RklKw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KIWxOxRbl2R90Rgw7wOhbH6EGbixbb3Wsy4I8G+Qmb2TmGtglVT8wQrOySMhml6VM
	 fxkQNm2mb9FmvAFqaEw9Xi3FBfLK8mJyKoQuiGYbJfOWIHb7n/mGi716n1BQrD1ddc
	 nnB/qSTcc823YI1hp7sasoOe85/Y2NAgFtuCEKGYIwJykvT7zap1rJZ9WG+uFkt5NP
	 lxa7jV3ORk7WcDIClamuDKmTIin6yXaOIp1LD6kgwS2yN8Nxc1BrsU6rX/tBRukdCX
	 KV7wQByYRYoNwyW9J8Wo+vUU4KFVGPTdypOIvRLraQ2P5XnM9kM1wHOA4ZB9lxSDv7
	 JXWHVmsaYvHig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C50F640562;
	Mon, 30 Nov 2026 10:16:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 55C36712
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:16:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 538F040072
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:16:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A_vwtrYkfzpV for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 10:16:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9A72540064
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com;
 envelope-from=advaitd@mechasystems.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=mechasystems.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com
 header.a=rsa-sha256 header.s=google header.b=j2vttjhH
Received: from mail-pf1-x42a.google.com (mail-pf1-x42a.google.com
 [IPv6:2607:f8b0:4864:20::42a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9A72540064
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:16:28 +0000 (UTC)
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8a594d313a3so6705664b3a.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 02:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mechasystems.com; s=google; t=1796033787; x=1796638587;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KN+rWOVOFLxnEDvPNmBeigrlTyVJV8ay+L9Q46RklKw=;
 b=j2vttjhHVdCmsGP6f4p6fh8W8t/oAfRQ1/Ik6PE95Mt6v3BQSMfVLNIY3E5FSzSXSo
 6tDNpPsLr3zF6bu24w2GbLCdFKY5N48oVAPrCyDwF/ZAkodLRxbxd/rmG+IGP8xRDTxM
 4W6P2LMWVWpyUjcYwc75PgB7kpJ8fF3t+dP467j/xXuRPYz5dC/e1sfB00MacgILiCQU
 bKCaeE2NhpwZRRZWGDG+M+d4DW302J3o9B70ylWeeu4FgYKbpdQ5dSuzx9OGd2tCd7Sj
 zmuG190g0c8X6skyuZ3nH2EaXCGK2GAO+ONSw/e9/x6NclHYhZvcNLWKV8JqG7AYV1Lc
 eRpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033787; x=1796638587;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KN+rWOVOFLxnEDvPNmBeigrlTyVJV8ay+L9Q46RklKw=;
 b=F6R791eL6iKf9Aw1EbcsHzAIia4VYn70Dl2myfGiG9t2+Glv+EJzptkpUCidJZ7mAF
 j2hwKlehGCVLp6C1BTs/YoflllTR77qZZnyn+OylJg2T9/LFqk7ynCBb82Srq4FflFI4
 in66EOz08D2T1ljVLwZBS7TFr6WURjUn6LZ3Nppmai3MOKVtFnHbmk8VfQkSySDlCSSe
 pidKN4mtNsVvX/U9nHOXrIPijgfvyLVWSQlsfCH/9Ir9ZJufMv5o0XuQA2PvBZFZYSoZ
 JLEwKpDB4vjWsOBr8WOTC6NerI0njD15jThojheO0mkNj0McOU1mS543r9DrDTTQMWrp
 wmSw==
X-Forwarded-Encrypted: i=1;
 AL+hErH7yP4ByJ2hBH9SF7VtaRnIfOAd1pqwxyxVP72LJ1uZlPDKWevUyzVB9Powmj5hoSWYPPhVjOc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+duGx1aeucOIbAk03JwfZyBwhSeCMoi5Ndy47XS6fTngM35Hvh
 b1zgF8kGU59CLjadbkl39rfuKGWnhdnYsCW5sMZFb31BqQRau/37N8+AswL7Bf+WXqM=
X-Gm-Gg: AZFdTZeNnT3QPGZwm4/y02FL3OrgIoZcE8DYoD4l6Mmz25S4aP15aGQigj8nw2jIw7G
 Ey2JZsSqWTw8W4Y/ALGE4rJlwMlNIv4Bn1N8f2Q2KgCRBbu5h0TmcFSUv2dNweMT2AQy3DFQxQE
 DYM/4O3cI5O+c+V2HzhSNTUfdcLQfDStVwZ1ELAhgGC26MkcDsJ81XFnarTmqixhEuYHUULZaV1
 n3neQ6XCO9Q+dyPoJUC33mLqEBdwLgXXivTzu/hqAQ3/VLUewXcsgfFYfaCfatYxegSk39Gi1Pv
 t3zGpKbZJOcCwkw2TNNxxiKvKJv/pWoom29VPk70sX6xtcdJOLsCtnc9i7HNhPr+ogLPrDi1T4K
 UDbepSCp9rjH8a6IM5ulSJ8mFmBFacNpHUiE8rwvUBTuY+GKVHbJh71gSUQcIjVA2FK5lKMIkm3
 o6Z9CtmKuChHcmskuyY+7iRuPqi58Lvt7NnH0B8Iz+3RGCxMNRmyVpgZgg66c5brKp4rpgr7rpi
 hRZtYJpgx39KxEV+UvOSlyuwEFBny/+R22L980rTBErqo+gE5iV/8zehqoDP3sOetY2eoIWdjo1
 VYOb4crNKpyX2nplryIh4Spzjz4=
X-Received: by 2002:a05:6a00:600e:b0:851:8baf:5b26 with SMTP id
 d2e1a72fcca58-8c87bdb43c5mr32481940b3a.14.1796033787429; 
 Mon, 30 Nov 2026 02:16:27 -0800 (PST)
Received: from [192.168.1.227] ([2a09:bac1:36e0:1a10::2a7:a0])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cf5bsm17511282b3a.52.2026.11.30.02.16.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:16:27 -0800 (PST)
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Mon, 30 Nov 2026 15:45:30 +0530
Subject: [PATCH 3/3] power: domain: imx8mp-mediamix: add LCDIF1 and MIPI
 DSI1 domains
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-imx8mp-mipi-dsi-pd-v1-3-5f4fe604564f@mechasystems.com>
References: <20261130-imx8mp-mipi-dsi-pd-v1-0-5f4fe604564f@mechasystems.com>
In-Reply-To: <20261130-imx8mp-mipi-dsi-pd-v1-0-5f4fe604564f@mechasystems.com>
To: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 Tom Rini <trini@konsulko.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Peng Fan <peng.fan@nxp.com>, Marek Vasut <marex@nabladev.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Advait Dhamorikar <advaitd@mechasystems.com>
X-Mailer: b4 0.14.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mediamix driver only handles the LCDIF2 domain used by
the LVDS path. Add the LCDIF1 and MIPI DSI1 domains so that an
LCDIF1 -> MIPI DSI pipeline can be powered, including releasing the
MIPI PHY reset in BLK_MIPI_RESET_DIV.

The reset and clock bits follow the Linux imx8m-blk-ctrl driver.

Signed-off-by: Advait Dhamorikar <advaitd@mechasystems.com>
---
 drivers/power/domain/imx8mp-mediamix.c | 61 +++++++++++++++++++++++++++++++++-
 1 file changed, 60 insertions(+), 1 deletion(-)

diff --git a/drivers/power/domain/imx8mp-mediamix.c b/drivers/power/domain/imx8mp-mediamix.c
index 66ea5d8e60c..5d30d4f33fa 100644
--- a/drivers/power/domain/imx8mp-mediamix.c
+++ b/drivers/power/domain/imx8mp-mediamix.c
@@ -15,14 +15,19 @@
 
 #define BLK_SFT_RSTN		0x0
 #define BLK_CLK_EN		0x4
+#define BLK_MIPI_RESET_DIV	0x8
 
 struct imx8mp_mediamix_priv {
 	void __iomem *base;
 	struct clk clk_apb;
 	struct clk clk_axi;
+	struct clk clk_disp1;
 	struct clk clk_disp2;
+	struct clk clk_phy;
 	struct power_domain pd_bus;
+	struct power_domain pd_lcdif1;
 	struct power_domain pd_lcdif2;
+	struct power_domain pd_mipi_dsi1;
 };
 
 static int imx8mp_mediamix_on(struct power_domain *power_domain)
@@ -32,9 +37,21 @@ static int imx8mp_mediamix_on(struct power_domain *power_domain)
 	struct power_domain *domain;
 	struct clk *clk;
 	u32 reset;
+	u32 mipi_phy_rst = 0;
 	int ret;
 
 	switch (power_domain->id) {
+	case IMX8MP_MEDIABLK_PD_MIPI_DSI_1:
+		domain = &priv->pd_mipi_dsi1;
+		clk = &priv->clk_phy;
+		reset = BIT(0) | BIT(1);
+		mipi_phy_rst = BIT(17);
+		break;
+	case IMX8MP_MEDIABLK_PD_LCDIF_1:
+		domain = &priv->pd_lcdif1;
+		clk = &priv->clk_disp1;
+		reset = BIT(4) | BIT(5) | BIT(23);
+		break;
 	case IMX8MP_MEDIABLK_PD_LCDIF_2:
 		domain = &priv->pd_lcdif2;
 		clk = &priv->clk_disp2;
@@ -78,6 +95,10 @@ static int imx8mp_mediamix_on(struct power_domain *power_domain)
 	/* Release reset */
 	setbits_le32(priv->base + BLK_SFT_RSTN, reset);
 
+	/* Release MIPI PHY reset */
+	if (mipi_phy_rst)
+		setbits_le32(priv->base + BLK_MIPI_RESET_DIV, mipi_phy_rst);
+
 	return 0;
 
 dis_lcdif_clk:
@@ -99,8 +120,20 @@ static int imx8mp_mediamix_off(struct power_domain *power_domain)
 	struct power_domain *domain;
 	struct clk *clk;
 	u32 reset;
+	u32 mipi_phy_rst = 0;
 
 	switch (power_domain->id) {
+	case IMX8MP_MEDIABLK_PD_MIPI_DSI_1:
+		domain = &priv->pd_mipi_dsi1;
+		clk = &priv->clk_phy;
+		reset = BIT(0) | BIT(1);
+		mipi_phy_rst = BIT(17);
+		break;
+	case IMX8MP_MEDIABLK_PD_LCDIF_1:
+		domain = &priv->pd_lcdif1;
+		clk = &priv->clk_disp1;
+		reset = BIT(4) | BIT(5) | BIT(23);
+		break;
 	case IMX8MP_MEDIABLK_PD_LCDIF_2:
 		domain = &priv->pd_lcdif2;
 		clk = &priv->clk_disp2;
@@ -110,6 +143,10 @@ static int imx8mp_mediamix_off(struct power_domain *power_domain)
 		return -EINVAL;
 	}
 
+	/* Put MIPI PHY into reset */
+	if (mipi_phy_rst)
+		clrbits_le32(priv->base + BLK_MIPI_RESET_DIV, mipi_phy_rst);
+
 	/* Put devices into reset and disable clocks */
 	clrbits_le32(priv->base + BLK_SFT_RSTN, reset);
 	clrbits_le32(priv->base + BLK_CLK_EN, reset);
@@ -160,20 +197,40 @@ static int imx8mp_mediamix_probe(struct udevice *dev)
 	if (ret < 0)
 		return ret;
 
+	ret = clk_get_by_name(dev, "disp1", &priv->clk_disp1);
+	if (ret < 0)
+		return ret;
+
 	ret = clk_get_by_name(dev, "disp2", &priv->clk_disp2);
 	if (ret < 0)
 		return ret;
 
+	ret = clk_get_by_name(dev, "phy", &priv->clk_phy);
+	if (ret < 0)
+		return ret;
+
 	ret = power_domain_get_by_name(dev, &priv->pd_bus, "bus");
 	if (ret < 0)
 		return ret;
 
-	ret = power_domain_get_by_name(dev, &priv->pd_lcdif2, "lcdif2");
+	ret = power_domain_get_by_name(dev, &priv->pd_lcdif1, "lcdif1");
 	if (ret < 0)
 		goto free_bus_pd;
 
+	ret = power_domain_get_by_name(dev, &priv->pd_lcdif2, "lcdif2");
+	if (ret < 0)
+		goto free_lcdif1_pd;
+
+	ret = power_domain_get_by_name(dev, &priv->pd_mipi_dsi1, "mipi-dsi1");
+	if (ret < 0)
+		goto free_lcdif2_pd;
+
 	return 0;
 
+free_lcdif2_pd:
+	power_domain_free(&priv->pd_lcdif2);
+free_lcdif1_pd:
+	power_domain_free(&priv->pd_lcdif1);
 free_bus_pd:
 	power_domain_free(&priv->pd_bus);
 	return ret;
@@ -183,7 +240,9 @@ static int imx8mp_mediamix_remove(struct udevice *dev)
 {
 	struct imx8mp_mediamix_priv *priv = dev_get_priv(dev);
 
+	power_domain_free(&priv->pd_mipi_dsi1);
 	power_domain_free(&priv->pd_lcdif2);
+	power_domain_free(&priv->pd_lcdif1);
 	power_domain_free(&priv->pd_bus);
 
 	return 0;

-- 
2.56.1

