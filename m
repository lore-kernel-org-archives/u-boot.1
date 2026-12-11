Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36280606A33A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 16:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GTMhF1YN;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HnQDEKYk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0CE0340560;
	Fri, 11 Dec 2026 16:54:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7JAdabWYXBH9; Fri, 11 Dec 2026 16:54:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3B72A406AE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797008040;
	b=Mx8pLI08BMtGKNLveQsDD2RV5Ly8GGlO6LIRQD5+7W+JIXvZC3y5rGcftUuvAg5p7xN2
	 IWeBIgFkDAr428MLIPCC7qV99c4fnxBPkBX5ikn1W6C/edFxDw1yyvNQQNAidOg0rK7LS
	 3nPH3CkJLNv/DLQRA34mukrWRzKHHRyzkNaYkQK/tIdk2+sWSciHUv75LWFj9fCSd6wCI
	 hi2m/Aq9pBZr9J8UNc+nV8qLhmNbVUpzmEdQWQbR+tBnmzTwRmzLWYrtJngezeO9mwkEU
	 UKTGHj/IzKImkJYvevTNF1nGxlEmswRPNrOBHnvaLGm/7hdjFlTLUMQn6HzHqRA9qgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008040;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pAJOTFcnKsNxoFRp9gZIHrKhhDxMEVQ8hUCo/aEuBoU=;
	b=iWsmQX3Vo+mdYjgJTKE4S2CR9XK3RKb1QqIQX99SmUEMa/QMf3l7XR1Cj28ob7lD5XyE
	 6CThfrIMgcH+jemb/ZEKbp2pQXwdvwlwamfMSN4qz+2Oa1MifF0H8GTCwU5rtWHUcRP+w
	 IQieXqwq5SUmTrqf+l6DYVtYTAYEFjSxz75/3XOc0XXhdW7O3JvdjUwN+WcfZpRlpWLNM
	 o1F+TCtDKj2o3tx2QuUtTmcaospLmu8yYmVmKQjZ2I+T/9R52fb6biGX7lcjqhuB/gC8Z
	 yzoO/JfVSTrkatDWjAsqxZ0LA9375r8yWSeTRq/u0zpRDxEDl3ZYpVuNslSYgjLxySw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HnQDEKYk;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797008040;
	bh=pAJOTFcnKsNxoFRp9gZIHrKhhDxMEVQ8hUCo/aEuBoU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GTMhF1YNOUmhK3lkItUJhjcJLxvFdYfIAALr6ZyPbm3MXD/kTus+nYGyZQhRuaYX/
	 dJKHAVcGgGSECtVZsdcwP04QSSjlQEVzFfBHUYZDKS4SsYwsMTP+Fc6HuWOcLY3mrw
	 3sFv8F77jSKCy9cVqxiYWgSmSIFTTvTCjXfuVZd/29g/3YucuLmHdG/CvlB4+H+LN/
	 9Rc/peOR9WxrHw7xbya28YY/TRs+u6UGeWPIOyXW3zdzwfwuAKUcTe/PfPIlb/VHZ8
	 v7RKw+FpBtKUOrWcTTExmPBLhc9LPnItdRAx6sNK8dofFjVuoKWtEuvo1gomxCDZMS
	 sWCQEEdbEBdTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3B72A406AE;
	Fri, 11 Dec 2026 16:54:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 804172FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6623640554
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UDUY97w6MB9V for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 16:53:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ACCDB40560
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=HnQDEKYk
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ACCDB40560
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:53 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-6d290b10a35so521518eaf.2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797008032; x=1797612832;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pAJOTFcnKsNxoFRp9gZIHrKhhDxMEVQ8hUCo/aEuBoU=;
 b=HnQDEKYkMqp+Ag1yt1QjuybXaSKas/PouV7yaHTsItPD9V4RkkBgRMfD3AE13Hhubf
 wEGA6ojkTm+A0BRNBGk4VpySyiOur+KsWvE/snHmnSL5YMIAeaabes3tGF7wnvZ94lzn
 JbD2160dmJf04a77FxZABhZYhzEmVVl0onjxqsu0bIwpC7zvA8y7KlF/QCEiYaSoqZ/Y
 zkNIMWu27jKLISXBCtNVESVwHnfFylQhrD4g4WL69GuQSohlf1cDdFvKLXdTBPjMWCaN
 aMimiXxYsD4tdrEjdlfZVT18LV6TLlF2QEfwboHQ7qroaHUhrPrM2nzwlUgGFFvsUqa6
 vufw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008032; x=1797612832;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pAJOTFcnKsNxoFRp9gZIHrKhhDxMEVQ8hUCo/aEuBoU=;
 b=Om148xkCROm+UgtL8Qsc8t2xJ+Q5YtyQ2bhMbfsTS0Ud+I5jztfZCijDpjtNNikpu3
 MKjirrU4tv4KKRtRv6hcA9rQN67+vkzjmdcCtAPrAHWuztm5CeWxXUwCk9vHR0QvLOaK
 f33LGtonnpmIUNQ4ZGl8qraCm31AVmuf5svBepZ4/+mk3Kjrm5puwrqQi3JLCqRBDZUz
 kagDeezTqYvy0bJZTLrRZFYoso3JHVJFUkBy5LrUn3eO9C3ZUaX0FwyM0DC0xWGQwZtf
 nimLd6m2bS+6rlYdkIg1Q212d/s7FFRNfS0dfNs3XywOeN10pWELbZckr9EFFMAMLc6F
 2j3Q==
X-Gm-Message-State: APuU4Z+cCY6SvebQP6jEL31+YxW5wKyXK5HObTLaLaLiQ3Llm1Sa++El
 c/Krk15osk1ha+O/QH3nkYqMnqmS77C+BELlLNHMfpOlUUJw8w4XiCc10h+7IQRMQJY=
X-Gm-Gg: AZFdTZffg8TprbG63eH9nWJOTfLxmQtmauNKuVybqTH2d9eIdG0AmiYWt0ErBSg+iWC
 W8UKt4r61Lig1FRf+6P69220YqWDI9RkEMvO9Ey6erbYUPYV587ooOLZ8Yf9AzwyTCDj87f9wGg
 f6FnNypuej6xMFU1CWwCBty4ok1oCJUzrgXjiYmG7aJQeYnGyNpJQVo/JWlTV6hNN1vovHegA8U
 JbOE8f8QgL+ce/rXjRf64tkkYuDGVhVzoWhPW1yz3+u/o6TikLxPhnvdMjN19q5Tw844Jn3h1bY
 1K/1YHI5ujA4UUUxMOEdB6C5ODwIvof3RVuHYAdRB7WhsBj6HV6KlhcT9JPc2vWCOkUuLrL7o80
 yivM5j+YHI5mebJY8MnMphd9AH1S9OkT0c7DNet0UxbHELz8qwjpO0avE1N7yATNZFZ8tvnodaA
 x+PTMcFYyhYdjhCoxPCL9DWmgSLWxwXX7P/XNKw3wBnAcUxKcUUQ8dNtIPUseFAH4nDY+5Zz++C
 qqgk+jvzXxqoote5jR6Dw+Ghk9CsU3ZPdGhT218qL47sEi0W6PE+iAst09Y1mXgV7cA3s9/uAbI
 M+5w0Wsrvd1+6onOQLjeQmlVLqhdEp6fDF44ri9/mpZETQJGrnvSreo=
X-Received: by 2002:a4a:d082:0:b0:71b:82fc:ad97 with SMTP id
 006d021491bc7-71c56fe6508mr563250eaf.54.1797008032314; 
 Fri, 11 Dec 2026 08:53:52 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:508b:5afc:8cc2:e618])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c507bcca3sm2137715eaf.9.2026.12.11.08.53.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 08:53:51 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Fri, 11 Dec 2026 10:51:54 -0600
Subject: [PATCH 4/8] pinctrl: mediatek: mt7988: add the sdcard pin group
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mt7988-bpi-r4-v1-4-92c9dd8019d9@baylibre.com>
References: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
In-Reply-To: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
To: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Sam Shih <sam.shih@mediatek.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2243; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=FKKwJ/SAjGgupJRzJMOo2h0Wqlv8KDXEr3zeYUqQpnQ=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrHCqDfs1OJJHSj7lLpR6I+UyJMKdfPcIPsB0x/
 MSnLZjXE86JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxwqgxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AYZUH/33slEkBNSDUeMYDHyuqcXddSKe1hGkLBRLCDMa
 OA/Vn1D3vZyJwKnapqZw+PlS3ZO6HudkBJBZCRNWvvA7gOCz+/RFxftbayif7lRqGPjSfeCIw+p
 XiVBHh+nx8gWJ2HcaLUuDgc48e0YWt4Rpo4erSZEA9ftNOLZ09o+/2cqsHR0+1VQA6gTiqFPzoq
 OXPQiTZs4slZZedq3MjCBvNifPLfVHfbbnfYogiECyKK5caMUyZTeaApogD+Xx9Kzjr3EYEsoZV
 m41YXNj/61nmaK78WOKZbdRAP7Ct+qvUpbcS6ZdnwsnnQ/LO/hQo0Gqqv1CZ4nmZkPuCL9/5FQY
 SSPQ=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the sdcard pin group to the flash function, as in Linux.

The upstream Banana Pi BPI-R4 SD card overlay muxes the MMC controller
to the SD card slot with this group. Without it, the controller stays
on the eMMC pins and finds the eMMC instead of the SD card.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 drivers/pinctrl/mediatek/pinctrl-mt7988.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mt7988.c b/drivers/pinctrl/mediatek/pinctrl-mt7988.c
index 43982d7a859..a85d42f5f50 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mt7988.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mt7988.c
@@ -942,6 +942,9 @@ static const int mt7988_emmc_45_pins[] = {
 	21, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37 };
 static const int mt7988_emmc_45_funcs[] = { 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5 };
 
+static const int mt7988_sdcard_pins[] = { 32, 33, 34, 35, 36, 37 };
+static const int mt7988_sdcard_funcs[] = { 5, 5, 5, 5, 5, 5 };
+
 static const int mt7988_emmc_51_pins[] = {
 	38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49 };
 static const int mt7988_emmc_51_funcs[] = {
@@ -1100,6 +1103,7 @@ static const struct mtk_group_desc mt7988_groups[] = {
 	PINCTRL_PIN_GROUP("tops_uart1_1", mt7988_tops_uart1_1),
 	PINCTRL_PIN_GROUP("udi", mt7988_udi),
 	PINCTRL_PIN_GROUP("emmc_45", mt7988_emmc_45),
+	PINCTRL_PIN_GROUP("sdcard", mt7988_sdcard),
 	PINCTRL_PIN_GROUP("emmc_51", mt7988_emmc_51),
 	PINCTRL_PIN_GROUP("2p5g_ext_mdio", mt7988_2p5g_ext_mdio),
 	PINCTRL_PIN_GROUP("gbe_ext_mdio", mt7988_gbe_ext_mdio),
@@ -1197,8 +1201,8 @@ static const char *const mt7988_pmic_groups[] = { "pmic", };
 static const char *const mt7988_wdt_groups[] = { "watchdog", };
 static const char *const mt7988_spi_groups[] = { "spi0", "spi0_wp_hold",
 	"spi1", "spi2", "spi2_wp_hold", };
-static const char *const mt7988_flash_groups[] = { "emmc_45", "snfi",
-	"emmc_51" };
+static const char *const mt7988_flash_groups[] = { "emmc_45", "sdcard",
+	"snfi", "emmc_51" };
 static const char *const mt7988_uart_groups[] = { "uart2", "tops_uart0_0",
 	"uart2_0", "uart1_0", "uart2_1",
 	"net_wo0_uart_txd_0", "net_wo1_uart_txd_0", "net_wo2_uart_txd_0",

-- 
2.53.0

