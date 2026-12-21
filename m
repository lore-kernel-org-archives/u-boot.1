Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3D9606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GYQrOQt5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ss11tHtp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 25876405A7;
	Mon, 21 Dec 2026 14:25:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9mkj04nGGLFT; Mon, 21 Dec 2026 14:25:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CC79F405B6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797863118;
	b=g9RNxa2Ut10WoCNLTpljhhBJH44w38QfyIJfCVSgB8ON5J0p55ENDVtgREU2Z2u1w2rk
	 atnPCwTuA5otIniDlUUspcS2JaSn/VJuACjg5HhjnKTmGWN+yfLqTvqRQnKdX+n70br84
	 9/0wtf/I8kfQ465q85Gs8oep0oUb+c2rykg9cByrNLwQd1gOnyl8ejaHyU7kZk0QdVDZX
	 3GVx9DpGpFIWSeZxHZNzyRNDN0uF71TN5XcX431sMl/pJzY/8WVmB4/2OZ6eqPHgFDzvC
	 RynSeizhu0L5w6/W/KdvWhIhLoYxB717wgd5nvLO/yDemFTxFGouAf16q+24uZDr0Tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797863118;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xTJexaNfvYj4jIZ5DzKBaq+AAmA05Urgi0xoe09vgr8=;
	b=HwJTL/WvDh34c7NWwRQx/OgFMN+zxbU1Y6xdktxK2AwCoWpRS5RNiXXI1hu4pMM3yvzS
	 G1sdL6hOfekS2WU0KOTum/6DsOeAMH0pefzwnnkOhtUpVnTdy/kDfxMJw7uWF8JrmQO0b
	 ZaElbdjoQTsEGhA10WfnUfllNdJbu+jT7Z4Ed6v7PsLe5eORfiflEkPP/By4SX7O8+vMg
	 wVN9oF0zjhafen/4PgAc76H4fSQIBvTtDYAwOqxelyxNtxea/FLpX8uPWl3QkQF+jU+V6
	 NPUMs5ZuNbDpbpNYtqDbh7VXeHL3zJeM4+DMW5vfIJFoS7Wi69wXMLreFAAIe1HrYXg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797863118;
	bh=xTJexaNfvYj4jIZ5DzKBaq+AAmA05Urgi0xoe09vgr8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GYQrOQt5e00b1uBSiPcQ+lPzeMCRANPK7JiyNxQRzHenXqJtj7FWFk39+Y2+zwiys
	 GLBBDMqH7ibVHcz0tq7vNGpv/lb/m11YVRMpjd0E6CbU+9CAnTJ30gsyJ/qeSDBjWJ
	 +zT4jn/6FhFCiipua+GcnrcfjGHBSAPjkJ/8gdxRHZDHbOLmjo4b7BSfEhb0ko2liL
	 Zf5s5ncSlYQg+PphBMr2XK4uY6e3uhKEAyJxUh8wk0jQ9sDIjDrxPzxx5Lb3J98duF
	 2bmQo20gpSmDgeGZcbNGUTF1HXy8TUSu4e58d6b1u8W6PlEGmayZtB7gs5xe/mC2uz
	 4Eq4cIdPzZBaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC79F405B6;
	Mon, 21 Dec 2026 14:25:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 94A4430A
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 13:47:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7AC0240120
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 13:47:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MTSmTQu4iI6W for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 13:47:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A9E0440103
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=krzysiek.sokolowski@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ss11tHtp
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A9E0440103
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 13:47:42 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c5588e01920so25981566b.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 05:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797860860; x=1798465660;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xTJexaNfvYj4jIZ5DzKBaq+AAmA05Urgi0xoe09vgr8=;
 b=ss11tHtpc4u7zV76bTQbihiBgTD7VhLWhdXvQwPQHaqtL1PGF/uWJworJ74UU//yMb
 lTdvD3ueV9XBtA6deUM+eQiPzDnFYcJsWetDWKESr/t5udWO3ZDt5aZZKItGlwNFVE3D
 TRXfCgmQyNUqrQiDaPihzNtqRHK9yN5fEsCQtYmWoec+5GJIwG9KDGoJSzkkIy6BbPnt
 eZeD9UQ/8Jc+Bg9HEPHeIW2hrrvnE1PV1OjqQ9UZw2UvLHG3SyVn05nGM6kb1+h6JdvE
 dA4jI1odHjcAacWH7zftJgoMnvo+MaIPdYqsJZiSzCfllQSm68CPGV54gtkPOQNoAz8q
 RY2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797860860; x=1798465660;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xTJexaNfvYj4jIZ5DzKBaq+AAmA05Urgi0xoe09vgr8=;
 b=bdpYGauv1m+mKzjfp4y7WBoCDDQRdOVi1EFNvHOCa7GtaF+gAIzsMni9iD5rqQQ2V2
 RO0ESCqcICuMxdycrENKodtKzKlSuyfX+zYBcuZOejmZfJfPNxZ6nEFY565Zlg+aaVJ0
 Qnw/goVz1brjZ7ulrpxGd2xbA0Emb+Mq+smHPHR1dEff3VeC3Ix63usgMhn4kcvPDbeb
 TiBJFZCBh5E4SUy6P5la1zjUbWSeuykSY5BlNgA5ezoGjuN91AaTcIhStFzGsjZzpBIR
 vKWi4Uw2yFa+paOSWY86nAL8UsWZntLFsZYWS0ztRZyFNHpE6+S0eFkEflxYL5Gip1bS
 28RQ==
X-Gm-Message-State: AB4q+uEuWiLAvELg+PhcZuMpReNeir4892LiGSe6TFYB7Crj1ZbUk0er
 VkFO2oLL9/+BEzzO4+r551DlCzzT4kIZCvdybXVofaQDyFFGD4zl02gMcV3RPN3h
X-Gm-Gg: AZFdTZeIQJ7k6L6ty2D5GnMgcbPGYldcFEsG/Q0nGZuzKRU1b0C6NtKandurNCMdcdb
 uK1+Ebb/5kmINyrrzP5ROQxmPZlWiv91kC6quwCndA9KkOpHvlbcKRiw76dPdvTG2IMUxrCFp3T
 bYBweLOVkxu9AQ5w8rfhjfpVKt6D2ESD4qv1cEKsq41slBYjNSBFINkX+o39IJdKirWzjmBmWnF
 7m7bDpe8YS0eOFhq8pk3KUoSl2VHXVu9Bvcr9OsXsNep+L4cHNiMMNAnScK9NqyrDndbRYHMmjV
 guODOxt1dXjrFqio5pgOGoByA/IqgpObOAmOw0gMz9awSIa3zSw+jWCVrES8OvWsnqrTTzfSxmf
 r5dlThiYyVdStn3lQcSQAUXkRhiTKQbjErZ7/njngbnF3klgFxy6DjZM+0lJAIUSTTFQ7ns79j3
 8Xp7DgoKcwjTf9FDUenz7stt/GsFdzr1JXFt6VJv9civWXki25XBmF6MAvdFv9BZT8Qmv3Zz5H6
 i7GEeerhnL888w398mw9HSBNiYzIjNoeNlCbOJfnkHx3XCm+XCCxqqZq6UOUrwJ2VwA7jvQyRxu
 NF1C7vpQnYEiivzImU+Y3U73FH10KfpsGPcKtZEWO7kZ3nOC6oR3w6b6Ud0=
X-Received: by 2002:a17:906:794b:b0:c55:5ed1:4583 with SMTP id
 a640c23a62f3a-c59e126e26dmr1806866b.7.1797860860366; 
 Mon, 21 Dec 2026 05:47:40 -0800 (PST)
Received: from [127.0.1.1] ([195.136.82.49]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce44824a0csm1772349a12.20.2026.12.21.05.47.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 05:47:40 -0800 (PST)
From: =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Date: Mon, 21 Dec 2026 14:47:22 +0100
Subject: [PATCH 2/2] clk: rockchip: rk3128: handle the SD card clock IDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-rk3128-clk-v1-2-78efd49b3acf@gmail.com>
References: <20261221-rk3128-clk-v1-0-78efd49b3acf@gmail.com>
In-Reply-To: <20261221-rk3128-clk-v1-0-78efd49b3acf@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797860858; l=1611;
 i=krzysiek.sokolowski@gmail.com; s=20261028; h=from:subject:message-id;
 bh=VBume34JdKaDGHm++QiizBTJkNFSmGTIPv+eMgifR50=;
 b=UN2LBuxTV+6iFuQY7ATfne0TxQpNW8GlJmv4j+vLM3xgEBqb/ZQQBYQy/K29ffnyY62RZ+NV5
 Gr/nVMJ9tEhB3rLk77clZZCR3YrDyhRmshvQDwcaf4Fr3eLvFQcPHqa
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rockchip_dw_mmc sets the rate of the controller's second clock
("ciu"). For the SD card controller that is SCLK_SDMMC, but
rk3128_clk_set_rate() passes only HCLK_EMMC to rockchip_mmc_set_clk()
and returns -ENOENT for the rest. rockchip_dwmmc_get_mmc_clk() then
returns 0 and dwmci_setup_bus() fails with -EINVAL.

rockchip_mmc_get_clk() and rockchip_mmc_set_clk() already handle
HCLK_SDMMC and SCLK_SDMMC. Pass both IDs to them in set_rate and
get_rate.

Tested on a Powkiddy A12 (RK3128), which loads Linux from the SD card.

Fixes: 9246d9e54194 ("rockchip: rk3128: add clock driver")
Signed-off-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
---
 drivers/clk/rockchip/clk_rk3128.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/rockchip/clk_rk3128.c b/drivers/clk/rockchip/clk_rk3128.c
index 80d33c68e..654bf18a1 100644
--- a/drivers/clk/rockchip/clk_rk3128.c
+++ b/drivers/clk/rockchip/clk_rk3128.c
@@ -500,6 +500,10 @@ static ulong rk3128_clk_get_rate(struct clk *clk)
 	switch (clk->id) {
 	case 0 ... 63:
 		return rkclk_pll_get_rate(priv->cru, clk->id);
+	case HCLK_SDMMC:
+	case SCLK_SDMMC:
+		return rockchip_mmc_get_clk(priv->cru,
+				rkclk_pll_get_rate(priv->cru, CLK_GENERAL), clk->id);
 	case PCLK_I2C0:
 	case PCLK_I2C1:
 	case PCLK_I2C2:
@@ -533,6 +537,8 @@ static ulong rk3128_clk_set_rate(struct clk *clk, ulong rate)
 					      clk->id, rate);
 		break;
 	case HCLK_EMMC:
+	case HCLK_SDMMC:
+	case SCLK_SDMMC:
 		new_rate = rockchip_mmc_set_clk(priv->cru, gclk_rate,
 						clk->id, rate);
 		break;

-- 
2.55.0

