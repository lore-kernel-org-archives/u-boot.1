Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86303606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 16:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pYlQspHR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRXM60gs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B0A7D60698;
	Sun,  6 Dec 2026 16:58:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B2PHHkT4UsOM; Sun,  6 Dec 2026 16:58:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 480136064A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796576313;
	b=Lf2YAs8NrUwvMaw/H11WclxR6BiVNEpE0W9FxV0AInJPCjbPwa4BsgAGq7RLsEuQf6ig
	 J+Qp2gxR6yrOo2zw7fIqXEquvTTaM3QJumK+hxtffJdx16WdlcVRiM6nGz493wMEffa+l
	 8/RGsVPB2dUUXgLuL8VaWZQQYS21o4D2zg/sO6oiGKNYucpCnUKXFoSVGFVKAcBXOrpw0
	 cTkSDK/ucoVu6cm81hLKUg0e671shZMs2YMkTrdYuBUqOSiJJbBWcip/9+BpujzE0eH2m
	 xE6/LBKn7weBRq+1J1dZ/Rjea4L9hjAVrkeR2bMP4oojb9PzbD3SylXxIT6jfdqKv9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796576313;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=AGgC6KnNwcfrxsA1wnRqETVJpGuC8xyL8c5YqDIMM+Y=;
	b=h7bR1Wtp2y8NeXGF4sEgHaIKHW4f3lzzE8K6f6CZTolPnQiLFob2cInnoqJsZW2QcF++
	 K+DPZhLgGTwpS77tlIqpHHe5PRkl7yPGoL8eBRGCVqEhXwHVhCCaZ4cjJNhJ90RuzYz8V
	 RoVpumAQrlgfncfpsu8WgC4Y4Q4mh78FCKSsyHvM6pcbm1Ix1mD4Bq2Ohk9j9SQ+eFFlk
	 Ws+TQOT7d1gI2J2rtJz5AB1xIN8WE6tODzTt9Vm6SjqYb4sDSR5nUqAgLc5HRs41TRqpZ
	 fOjmA4ulwE/WkYG0ST/3iLSvqDD99IwWaOKL852xzvi0dmHlb71AMFNf3OdbDzMQpzA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796576313;
	bh=AGgC6KnNwcfrxsA1wnRqETVJpGuC8xyL8c5YqDIMM+Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pYlQspHRqJ9jGPbqLhiZYQjPVRE/xj5Yg+doeo1sXG8Lf8iO5qoKMGnMPSoq/tbfD
	 yhy+4W64aZrR813zQt4nMLVXN/XN/y+GfhABwULKt1f/WyGUpv2Tsa6Mj3tIIJZLu8
	 LELNwRhKU8/VT8qN7b2vsR3Vs+IGaeQrFWrGoEKXXhGg5zVrV72TUsYIloSejCD8Vu
	 fkyr61vbuFH3sEHz7QKjR6Yi1aYa+qMc7kAFFUCodJRpXZzdPW9fM1pr6wAFp8AD/x
	 gE0d1iFlTqXJ37lLcOQGJ7lmV6z5nSlGSc9ZXTTzpePJAqntjfkyTpIoVhZ95YwhB3
	 Y9p1v1US8TITA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 480136064A;
	Sun,  6 Dec 2026 16:58:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9246B2FF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 16:58:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 803D04069B
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 16:58:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KbI9Bj9HcZUA for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 16:58:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A4D1040698
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::630"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=yRXM60gs
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [IPv6:2a00:1450:4864:20::630])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A4D1040698
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 16:58:29 +0000 (UTC)
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c530a7692bcso165263866b.2
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 08:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796576307; x=1797181107;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=AGgC6KnNwcfrxsA1wnRqETVJpGuC8xyL8c5YqDIMM+Y=;
 b=yRXM60gsEA0S7sbjXELEW9w3NJXhXCAzH0X2zs//MOW4T9yJgV4lAIFBSyrFFpNojI
 +chJDju7Q/XngmINVwcSbjsLupCxCTcztf7e7bbR2QFPUBM2QJxTl4DxLKl7A1KxHow0
 OL1ErqidopiPyubQIJnLgkyJarkZx1rqabWfXeIkmG823sINCK7uwMdJlCc5pVb3BzR1
 OBMCtIdOzHwnLDHFsoAjn/2b9/7x6jmmp2uQOqkvBGCrdTsymkJf/kWZtvdIvyX51Sv+
 BToE8BXO3NNkb8hdD6awFYqUii8T+C/18xUsNOV3dKhNb96fe1JoswUxnv7hlJdwcooe
 S/lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796576307; x=1797181107;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=AGgC6KnNwcfrxsA1wnRqETVJpGuC8xyL8c5YqDIMM+Y=;
 b=oPE7DWcC2/vLmU8+AwPN1PX9TX+cR+/AhGl0ktXd9okKKgKmMg7Mnc0bfFLPn0B2Io
 EbR6ma7xHGGnB4hvY9/XQQ7oZp5kWFq87mFizOa0h0kszb75OzvWnizAnuiNluvr0XA9
 eCO5tju0NrHXarrUBTYnM0OpRYe+zHyk1vYN5fYWeZ1WqtMRJ7wWr4uoj56Cg938M00B
 AogKH30baSE6VMu3xZGoihk7SGTmFJSV5NhAs/LGkW1YtliEsWlLhQNpVsHWjEWlr/GV
 xrClSS/tWIRZFytWBh7HIlrFgH8Kue4K2It46OkUCdRst7duHQ0uMB7gCdUwwltm4aQE
 5kvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFMEjYFgbi/UASx83xiNNcst7VNm4wLHLVbs56J6ouP+F+fRj1egQt7gGDXexkgO+fswSjaBhc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+Mi8REzi4LXO2KvBi85Avlb4HrlBvTNPDXLpvq4Q8T6DL/Eoru
 G9U4ust+UW35SJfwcHP0BmJkdsxaY5WPj+mmnJ/NIcCAnvOJa8NhPbkcg16I5PaihlM3NfJyf9p
 LwkcUPfBiJn2f/5oBwvC2rPQHuK/b6E8=
X-Gm-Gg: AZFdTZdOZTpuB71W+FbLj0CHhbYmOSvwyBpYG5R69zU/WDWPjJroyW8ltwmSbC3WzQc
 N7b32egubTysTdyVJwUycmmS9XEkIUftf+dkJCihRVhlncCqJt00OAz6i5bB2CTdbSGzVTuM6NP
 83156Gi+M1NogJAtYj4SYdjdfHJy8AEyEo0DTyTTkZmTThBdHzNPfmgx6UormmAc4L0/f1vsqVU
 NBU/8yfuLhR5gG/doeXJ+2V/Ha6e5CRGcQQ4pyij0P5ZlbCibhqw7buu3/3TAXp1WqrFTB7ys2i
 1f3oLCQzA3UxG5RrFdPzkkcbMTWm75Yd3+BKLtHLU79qLoqXA68OyOhF0yaPnhmWRn9OM8O6G8k
 sazKtgMubxVk5uGctTarEvFyiyOgmwoIEytfNtw==
X-Received: by 2002:a17:907:3d0c:b0:c55:4409:71cc with SMTP id
 a640c23a62f3a-c5544099034mr187670666b.24.1796576307185; Sun, 06 Dec 2026
 08:58:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-rk3568-sdmmc-clk-v3-0-8dc993f6078f@iav.lv>
 <20261203-rk3568-sdmmc-clk-v3-2-8dc993f6078f@iav.lv>
In-Reply-To: <20261203-rk3568-sdmmc-clk-v3-2-8dc993f6078f@iav.lv>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sun, 6 Dec 2026 17:58:14 +0100
X-Gm-Features: Aa3M54pvEqrAn-v8MD1nUKy3bmULyWBYn9bHyhgnrf_m8K5uPsD3v9e5RxGB91Q
Message-ID: <CAC928HYhrOfWEZi-ghxgbpOrBHoX3zu=fuUmWvUSuHYgr2Aq_g@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] rockchip: Move the dw_mmc clock doubling into the
 mmc driver
To: iav@iav.lv
Cc: Quentin Schulz <u-boot@0leil.net>, Jonas Karlman <jonas@kwiboo.se>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>, 
 Kever Yang <kever.yang@rock-chips.com>, Elaine Zhang <zhangqing@rock-chips.com>,
 u-boot@lists.u-boot-project.org
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Il giorno gio 3 dic 2026 alle ore 23:59 Igor Velkov ha scritto:
>
> From: Igor Velkov <iav@iav.lv>
>
> The CLKGEN unit of the Rockchip dw_mmc controllers divides the input
> clock cclkin by 2 to make the CIU clock, which the card clock comes
> from. Thirteen clock drivers make up for it by setting twice the
> requested rate. Those of RK3506, RK3528, RK3568, RK3576 and RK3588 do
> not, so there the card runs at half the requested clock: 25 MHz instead
> of 50 MHz in high speed mode.
>
> Request twice the card clock in rockchip_dw_mmc, as the Linux driver
> does, and let the clock drivers set and report the rate of cclkin
> itself. The thirteen drivers write the same CRU values as before.
>
> Linux does not double for rockchip,rk2928-dw-mshc, which RK3066 and
> RK3188 use. Their clock drivers did, so keep doubling for them.
>
> On ODROID-M1 (RK3568), reading 512 MiB from an SD card in high speed
> mode takes 22.3 s instead of 44.5 s.
>
> Signed-off-by: Igor Velkov <iav@iav.lv>

Tested-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com> # PX30 evb eMMC

> ---
>  drivers/clk/rockchip/clk_px30.c   |  9 ++++-----
>  drivers/clk/rockchip/clk_rk3036.c |  7 +++----
>  drivers/clk/rockchip/clk_rk3066.c |  7 +++----
>  drivers/clk/rockchip/clk_rk3128.c |  5 ++---
>  drivers/clk/rockchip/clk_rk3188.c |  7 +++----
>  drivers/clk/rockchip/clk_rk322x.c |  7 +++----
>  drivers/clk/rockchip/clk_rk3288.c |  5 ++---
>  drivers/clk/rockchip/clk_rk3308.c |  9 ++++-----
>  drivers/clk/rockchip/clk_rk3328.c |  9 ++++-----
>  drivers/clk/rockchip/clk_rk3368.c |  6 +++---
>  drivers/clk/rockchip/clk_rk3399.c | 12 +++---------
>  drivers/clk/rockchip/clk_rv1108.c |  8 ++++----
>  drivers/clk/rockchip/clk_rv1126.c | 11 +++++------
>  drivers/mmc/rockchip_dw_mmc.c     |  5 ++++-
>  14 files changed, 47 insertions(+), 60 deletions(-)
>
> diff --git a/drivers/clk/rockchip/clk_px30.c b/drivers/clk/rockchip/clk_px30.c
> index d143a6b85ee..29f0fed9bc2 100644
> --- a/drivers/clk/rockchip/clk_px30.c
> +++ b/drivers/clk/rockchip/clk_px30.c
> @@ -528,9 +528,9 @@ static ulong px30_mmc_get_clk(struct px30_clk_priv *priv, uint clk_id)
>
>         if ((con & EMMC_PLL_MASK) >> EMMC_PLL_SHIFT
>             == EMMC_SEL_24M)
> -               return DIV_TO_RATE(OSC_HZ, div) / 2;
> +               return DIV_TO_RATE(OSC_HZ, div);
>         else
> -               return DIV_TO_RATE(priv->gpll_hz, div) / 2;
> +               return DIV_TO_RATE(priv->gpll_hz, div);
>  }
>
>  static ulong px30_mmc_set_clk(struct px30_clk_priv *priv,
> @@ -554,12 +554,11 @@ static ulong px30_mmc_set_clk(struct px30_clk_priv *priv,
>         }
>
>         /* Select clk_sdmmc/emmc source from GPLL by default */
> -       /* mmc clock defaulg div 2 internal, need provide double in cru */
> -       src_clk_div = DIV_ROUND_UP(priv->gpll_hz / 2, set_rate);
> +       src_clk_div = DIV_ROUND_UP(priv->gpll_hz, set_rate);
>
>         if (src_clk_div > 127) {
>                 /* use 24MHz source for 400KHz clock */
> -               src_clk_div = DIV_ROUND_UP(OSC_HZ / 2, set_rate);
> +               src_clk_div = DIV_ROUND_UP(OSC_HZ, set_rate);
>                 rk_clrsetreg(&cru->clksel_con[con_id],
>                              EMMC_PLL_MASK | EMMC_DIV_MASK,
>                              EMMC_SEL_24M << EMMC_PLL_SHIFT |
> diff --git a/drivers/clk/rockchip/clk_rk3036.c b/drivers/clk/rockchip/clk_rk3036.c
> index 274428f2b4b..43f35561249 100644
> --- a/drivers/clk/rockchip/clk_rk3036.c
> +++ b/drivers/clk/rockchip/clk_rk3036.c
> @@ -235,7 +235,7 @@ static ulong rockchip_mmc_get_clk(struct rk3036_cru *cru, uint clk_general_rate,
>         }
>
>         src_rate = mux == EMMC_SEL_24M ? OSC_HZ : clk_general_rate;
> -       return DIV_TO_RATE(src_rate, div) / 2;
> +       return DIV_TO_RATE(src_rate, div);
>  }
>
>  static ulong rockchip_mmc_set_clk(struct rk3036_cru *cru, uint clk_general_rate,
> @@ -246,11 +246,10 @@ static ulong rockchip_mmc_set_clk(struct rk3036_cru *cru, uint clk_general_rate,
>
>         debug("%s: clk_general_rate=%u\n", __func__, clk_general_rate);
>
> -       /* mmc clock auto divide 2 in internal */
> -       src_clk_div = DIV_ROUND_UP(clk_general_rate / 2, freq);
> +       src_clk_div = DIV_ROUND_UP(clk_general_rate, freq);
>
>         if (src_clk_div > 128) {
> -               src_clk_div = DIV_ROUND_UP(OSC_HZ / 2, freq);
> +               src_clk_div = DIV_ROUND_UP(OSC_HZ, freq);
>                 assert(src_clk_div - 1 < 128);
>                 mux = EMMC_SEL_24M;
>         } else {
> diff --git a/drivers/clk/rockchip/clk_rk3066.c b/drivers/clk/rockchip/clk_rk3066.c
> index f7dea7859f7..bfe6a7e8e7d 100644
> --- a/drivers/clk/rockchip/clk_rk3066.c
> +++ b/drivers/clk/rockchip/clk_rk3066.c
> @@ -275,7 +275,7 @@ static ulong rk3066_clk_mmc_get_clk(struct rk3066_cru *cru, uint gclk_rate,
>                 return -EINVAL;
>         }
>
> -       return DIV_TO_RATE(gclk_rate, div) / 2;
> +       return DIV_TO_RATE(gclk_rate, div);
>  }
>
>  static ulong rk3066_clk_mmc_set_clk(struct rk3066_cru *cru, uint gclk_rate,
> @@ -284,8 +284,7 @@ static ulong rk3066_clk_mmc_set_clk(struct rk3066_cru *cru, uint gclk_rate,
>         int src_clk_div;
>
>         debug("%s: gclk_rate=%u\n", __func__, gclk_rate);
> -       /* MMC clock by default divides by 2 internally, so need to provide double in CRU. */
> -       src_clk_div = DIV_ROUND_UP(gclk_rate / 2, freq) - 1;
> +       src_clk_div = DIV_ROUND_UP(gclk_rate, freq) - 1;
>         assert(src_clk_div <= 0x3f);
>
>         switch (periph) {
> @@ -488,7 +487,7 @@ static void rk3066_clk_init(struct rk3066_cru *cru, struct rk3066_grf *grf)
>                      PLL_MODE_NORMAL << GPLL_MODE_SHIFT |
>                      PLL_MODE_NORMAL << CPLL_MODE_SHIFT);
>
> -       rk3066_clk_mmc_set_clk(cru, PERI_HCLK_HZ, HCLK_SDMMC, 16000000);
> +       rk3066_clk_mmc_set_clk(cru, PERI_HCLK_HZ, HCLK_SDMMC, 32000000);
>  }
>
>  static ulong rk3066_clk_get_rate(struct clk *clk)
> diff --git a/drivers/clk/rockchip/clk_rk3128.c b/drivers/clk/rockchip/clk_rk3128.c
> index a07285593b5..f8bd32f9804 100644
> --- a/drivers/clk/rockchip/clk_rk3128.c
> +++ b/drivers/clk/rockchip/clk_rk3128.c
> @@ -314,11 +314,10 @@ static ulong rockchip_mmc_set_clk(struct rk3128_cru *cru, uint clk_general_rate,
>
>         debug("%s: clk_general_rate=%u\n", __func__, clk_general_rate);
>
> -       /* mmc clock defaulg div 2 internal, need provide double in cru */
> -       src_clk_div = DIV_ROUND_UP(clk_general_rate / 2, freq);
> +       src_clk_div = DIV_ROUND_UP(clk_general_rate, freq);
>
>         if (src_clk_div > 128) {
> -               src_clk_div = DIV_ROUND_UP(OSC_HZ / 2, freq);
> +               src_clk_div = DIV_ROUND_UP(OSC_HZ, freq);
>                 mux = EMMC_SEL_24M;
>         } else {
>                 mux = EMMC_SEL_GPLL;
> diff --git a/drivers/clk/rockchip/clk_rk3188.c b/drivers/clk/rockchip/clk_rk3188.c
> index d8b03e1d7ab..13d782a060d 100644
> --- a/drivers/clk/rockchip/clk_rk3188.c
> +++ b/drivers/clk/rockchip/clk_rk3188.c
> @@ -284,7 +284,7 @@ static ulong rockchip_mmc_get_clk(struct rk3188_cru *cru, uint gclk_rate,
>                 return -EINVAL;
>         }
>
> -       return DIV_TO_RATE(gclk_rate, div) / 2;
> +       return DIV_TO_RATE(gclk_rate, div);
>  }
>
>  static ulong rockchip_mmc_set_clk(struct rk3188_cru *cru, uint gclk_rate,
> @@ -293,8 +293,7 @@ static ulong rockchip_mmc_set_clk(struct rk3188_cru *cru, uint gclk_rate,
>         int src_clk_div;
>
>         debug("%s: gclk_rate=%u\n", __func__, gclk_rate);
> -       /* mmc clock defaulg div 2 internal, need provide double in cru */
> -       src_clk_div = DIV_ROUND_UP(gclk_rate / 2, freq) - 1;
> +       src_clk_div = DIV_ROUND_UP(gclk_rate, freq) - 1;
>         assert(src_clk_div <= 0x3f);
>
>         switch (periph) {
> @@ -454,7 +453,7 @@ static void rkclk_init(struct rk3188_cru *cru, struct rk3188_grf *grf,
>                      GPLL_MODE_NORMAL << GPLL_MODE_SHIFT |
>                      CPLL_MODE_NORMAL << CPLL_MODE_SHIFT);
>
> -       rockchip_mmc_set_clk(cru, PERI_HCLK_HZ, HCLK_SDMMC, 16000000);
> +       rockchip_mmc_set_clk(cru, PERI_HCLK_HZ, HCLK_SDMMC, 32000000);
>  }
>  #endif
>
> diff --git a/drivers/clk/rockchip/clk_rk322x.c b/drivers/clk/rockchip/clk_rk322x.c
> index 9b71fd863ba..f6651e0eb56 100644
> --- a/drivers/clk/rockchip/clk_rk322x.c
> +++ b/drivers/clk/rockchip/clk_rk322x.c
> @@ -238,7 +238,7 @@ static ulong rockchip_mmc_get_clk(struct rk322x_cru *cru, uint clk_general_rate,
>         }
>
>         src_rate = mux == EMMC_SEL_24M ? OSC_HZ : clk_general_rate;
> -       return DIV_TO_RATE(src_rate, div) / 2;
> +       return DIV_TO_RATE(src_rate, div);
>  }
>
>  static ulong rk322x_mac_set_clk(struct rk322x_cru *cru, uint freq)
> @@ -284,11 +284,10 @@ static ulong rockchip_mmc_set_clk(struct rk322x_cru *cru, uint clk_general_rate,
>
>         debug("%s: clk_general_rate=%u\n", __func__, clk_general_rate);
>
> -       /* mmc clock defaulg div 2 internal, need provide double in cru */
> -       src_clk_div = DIV_ROUND_UP(clk_general_rate / 2, freq);
> +       src_clk_div = DIV_ROUND_UP(clk_general_rate, freq);
>
>         if (src_clk_div > 128) {
> -               src_clk_div = DIV_ROUND_UP(OSC_HZ / 2, freq);
> +               src_clk_div = DIV_ROUND_UP(OSC_HZ, freq);
>                 assert(src_clk_div - 1 < 128);
>                 mux = EMMC_SEL_24M;
>         } else {
> diff --git a/drivers/clk/rockchip/clk_rk3288.c b/drivers/clk/rockchip/clk_rk3288.c
> index a4ff1c41abb..1a1afc532e4 100644
> --- a/drivers/clk/rockchip/clk_rk3288.c
> +++ b/drivers/clk/rockchip/clk_rk3288.c
> @@ -613,11 +613,10 @@ static ulong rockchip_mmc_set_clk(struct rockchip_cru *cru, uint gclk_rate,
>         int mux;
>
>         debug("%s: gclk_rate=%u\n", __func__, gclk_rate);
> -       /* mmc clock default div 2 internal, need provide double in cru */
> -       src_clk_div = DIV_ROUND_UP(gclk_rate / 2, freq);
> +       src_clk_div = DIV_ROUND_UP(gclk_rate, freq);
>
>         if (src_clk_div > 0x3f) {
> -               src_clk_div = DIV_ROUND_UP(OSC_HZ / 2, freq);
> +               src_clk_div = DIV_ROUND_UP(OSC_HZ, freq);
>                 assert(src_clk_div < 0x40);
>                 mux = EMMC_PLL_SELECT_24MHZ;
>                 assert((int)EMMC_PLL_SELECT_24MHZ ==
> diff --git a/drivers/clk/rockchip/clk_rk3308.c b/drivers/clk/rockchip/clk_rk3308.c
> index 97043b8693c..e23d0a12e27 100644
> --- a/drivers/clk/rockchip/clk_rk3308.c
> +++ b/drivers/clk/rockchip/clk_rk3308.c
> @@ -306,9 +306,9 @@ static ulong rk3308_mmc_get_clk(struct clk *clk)
>
>         if ((con & EMMC_PLL_MASK) >> EMMC_PLL_SHIFT
>             == EMMC_SEL_24M)
> -               return DIV_TO_RATE(OSC_HZ, div) / 2;
> +               return DIV_TO_RATE(OSC_HZ, div);
>         else
> -               return DIV_TO_RATE(priv->vpll0_hz, div) / 2;
> +               return DIV_TO_RATE(priv->vpll0_hz, div);
>  }
>
>  static ulong rk3308_mmc_set_clk(struct clk *clk, ulong set_rate)
> @@ -331,12 +331,11 @@ static ulong rk3308_mmc_set_clk(struct clk *clk, ulong set_rate)
>                 return -EINVAL;
>         }
>         /* Select clk_sdmmc/emmc source from VPLL0 by default */
> -       /* mmc clock defaulg div 2 internal, need provide double in cru */
> -       src_clk_div = DIV_ROUND_UP(priv->vpll0_hz / 2, set_rate);
> +       src_clk_div = DIV_ROUND_UP(priv->vpll0_hz, set_rate);
>
>         if (src_clk_div > 127) {
>                 /* use 24MHz source for 400KHz clock */
> -               src_clk_div = DIV_ROUND_UP(OSC_HZ / 2, set_rate);
> +               src_clk_div = DIV_ROUND_UP(OSC_HZ, set_rate);
>                 rk_clrsetreg(&cru->clksel_con[con_id],
>                              EMMC_PLL_MASK | EMMC_DIV_MASK | EMMC_CLK_SEL_MASK,
>                              EMMC_CLK_SEL_EMMC << EMMC_CLK_SEL_SHIFT |
> diff --git a/drivers/clk/rockchip/clk_rk3328.c b/drivers/clk/rockchip/clk_rk3328.c
> index 7701a9734ee..2daeae5ef33 100644
> --- a/drivers/clk/rockchip/clk_rk3328.c
> +++ b/drivers/clk/rockchip/clk_rk3328.c
> @@ -466,9 +466,9 @@ static ulong rk3328_mmc_get_clk(struct rk3328_cru *cru, uint clk_id)
>
>         if ((con & CLK_EMMC_PLL_MASK) >> CLK_EMMC_PLL_SHIFT
>             == CLK_EMMC_PLL_SEL_24M)
> -               return DIV_TO_RATE(OSC_HZ, div) / 2;
> +               return DIV_TO_RATE(OSC_HZ, div);
>         else
> -               return DIV_TO_RATE(GPLL_HZ, div) / 2;
> +               return DIV_TO_RATE(GPLL_HZ, div);
>  }
>
>  static ulong rk3328_mmc_set_clk(struct rk3328_cru *cru,
> @@ -490,12 +490,11 @@ static ulong rk3328_mmc_set_clk(struct rk3328_cru *cru,
>                 return -EINVAL;
>         }
>         /* Select clk_sdmmc/emmc source from GPLL by default */
> -       /* mmc clock defaulg div 2 internal, need provide double in cru */
> -       src_clk_div = DIV_ROUND_UP(GPLL_HZ / 2, set_rate);
> +       src_clk_div = DIV_ROUND_UP(GPLL_HZ, set_rate);
>
>         if (src_clk_div > 127) {
>                 /* use 24MHz source for 400KHz clock */
> -               src_clk_div = DIV_ROUND_UP(OSC_HZ / 2, set_rate);
> +               src_clk_div = DIV_ROUND_UP(OSC_HZ, set_rate);
>                 rk_clrsetreg(&cru->clksel_con[con_id],
>                              CLK_EMMC_PLL_MASK | CLK_EMMC_DIV_CON_MASK,
>                              CLK_EMMC_PLL_SEL_24M << CLK_EMMC_PLL_SHIFT |
> diff --git a/drivers/clk/rockchip/clk_rk3368.c b/drivers/clk/rockchip/clk_rk3368.c
> index 630253fbb1d..e1adbee4198 100644
> --- a/drivers/clk/rockchip/clk_rk3368.c
> +++ b/drivers/clk/rockchip/clk_rk3368.c
> @@ -195,8 +195,8 @@ static ulong rk3368_mmc_get_clk(struct rk3368_cru *cru, uint clk_id)
>         div = (con & MMC_CLK_DIV_MASK) >> MMC_CLK_DIV_SHIFT;
>         rate = DIV_TO_RATE(pll_rate, div);
>
> -       debug("%s: raw rate %d (post-divide by 2)\n", __func__, rate);
> -       return rate >> 1;
> +       debug("%s: rate %d\n", __func__, rate);
> +       return rate;
>  }
>
>  static ulong rk3368_mmc_find_best_rate_and_parent(struct clk *clk,
> @@ -258,7 +258,7 @@ static ulong rk3368_mmc_set_clk(struct clk *clk, ulong rate)
>         u32 con_id, mux = 0, div = 0;
>
>         /* Find the best parent and rate */
> -       rk3368_mmc_find_best_rate_and_parent(clk, rate << 1, &mux, &div);
> +       rk3368_mmc_find_best_rate_and_parent(clk, rate, &mux, &div);
>
>         switch (clk_id) {
>         case HCLK_SDMMC:
> diff --git a/drivers/clk/rockchip/clk_rk3399.c b/drivers/clk/rockchip/clk_rk3399.c
> index 6e87db18be0..b32fb2c0c6e 100644
> --- a/drivers/clk/rockchip/clk_rk3399.c
> +++ b/drivers/clk/rockchip/clk_rk3399.c
> @@ -730,24 +730,19 @@ static ulong rk3399_mmc_get_clk(struct rockchip_cru *cru, uint clk_id)
>         case HCLK_SDIO:
>         case SCLK_SDIO:
>                 con = readl(&cru->clksel_con[15]);
> -               /* dwmmc controller have internal div 2 */
> -               div = 2;
>                 break;
>         case HCLK_SDMMC:
>         case SCLK_SDMMC:
>                 con = readl(&cru->clksel_con[16]);
> -               /* dwmmc controller have internal div 2 */
> -               div = 2;
>                 break;
>         case SCLK_EMMC:
>                 con = readl(&cru->clksel_con[22]);
> -               div = 1;
>                 break;
>         default:
>                 return -EINVAL;
>         }
>
> -       div *= (con & CLK_EMMC_DIV_CON_MASK) >> CLK_EMMC_DIV_CON_SHIFT;
> +       div = (con & CLK_EMMC_DIV_CON_MASK) >> CLK_EMMC_DIV_CON_SHIFT;
>         if ((con & CLK_EMMC_PLL_MASK) >> CLK_EMMC_PLL_SHIFT
>                         == CLK_EMMC_PLL_SEL_24M)
>                 return DIV_TO_RATE(OSC_HZ, div);
> @@ -759,12 +754,11 @@ static void rk3399_dwmmc_set_clk(struct rockchip_cru *cru,
>                                  unsigned int con, ulong set_rate)
>  {
>         /* Select clk_sdmmc source from GPLL by default */
> -       /* mmc clock defaulg div 2 internal, provide double in cru */
> -       int src_clk_div = DIV_ROUND_UP(GPLL_HZ / 2, set_rate);
> +       int src_clk_div = DIV_ROUND_UP(GPLL_HZ, set_rate);
>
>         if (src_clk_div > 128) {
>                 /* use 24MHz source for 400KHz clock */
> -               src_clk_div = DIV_ROUND_UP(OSC_HZ / 2, set_rate);
> +               src_clk_div = DIV_ROUND_UP(OSC_HZ, set_rate);
>                 assert(src_clk_div - 1 < 128);
>                 rk_clrsetreg(&cru->clksel_con[con],
>                              CLK_EMMC_PLL_MASK | CLK_EMMC_DIV_CON_MASK,
> diff --git a/drivers/clk/rockchip/clk_rv1108.c b/drivers/clk/rockchip/clk_rv1108.c
> index e1b9ccf1236..72faa7907f0 100644
> --- a/drivers/clk/rockchip/clk_rv1108.c
> +++ b/drivers/clk/rockchip/clk_rv1108.c
> @@ -496,9 +496,9 @@ static ulong rv1108_mmc_get_clk(struct rv1108_cru *cru)
>         con = readl(&cru->clksel_con[25]);
>
>         if ((con & EMMC_PLL_SEL_MASK) >> EMMC_PLL_SEL_SHIFT == EMMC_PLL_SEL_OSC)
> -               mmc_clk = DIV_TO_RATE(OSC_HZ, div) / 2;
> +               mmc_clk = DIV_TO_RATE(OSC_HZ, div);
>         else
> -               mmc_clk = DIV_TO_RATE(GPLL_HZ, div) / 2;
> +               mmc_clk = DIV_TO_RATE(GPLL_HZ, div);
>
>         debug("%s div %d get_clk %ld\n", __func__, div, mmc_clk);
>         return mmc_clk;
> @@ -511,7 +511,7 @@ static ulong rv1108_mmc_set_clk(struct rv1108_cru *cru, ulong rate)
>
>         div = DIV_ROUND_UP(rkclk_pll_get_rate(cru, CLK_GENERAL), rate);
>
> -       if (div < 127) {
> +       if (div < 64) {
>                 debug("%s source gpll\n", __func__);
>                 rk_clrsetreg(&cru->clksel_con[25], EMMC_PLL_SEL_MASK,
>                             (EMMC_PLL_SEL_GPLL << EMMC_PLL_SEL_SHIFT));
> @@ -523,7 +523,7 @@ static ulong rv1108_mmc_set_clk(struct rv1108_cru *cru, ulong rate)
>                 pll_rate = OSC_HZ;
>         }
>
> -       div = DIV_ROUND_UP(pll_rate / 2, rate);
> +       div = DIV_ROUND_UP(pll_rate, rate);
>         rk_clrsetreg(&cru->clksel_con[26], EMMC_CLK_DIV_MASK,
>                     ((div - 1) << EMMC_CLK_DIV_SHIFT));
>
> diff --git a/drivers/clk/rockchip/clk_rv1126.c b/drivers/clk/rockchip/clk_rv1126.c
> index 39920d34b75..0c3bb64f468 100644
> --- a/drivers/clk/rockchip/clk_rv1126.c
> +++ b/drivers/clk/rockchip/clk_rv1126.c
> @@ -1016,11 +1016,11 @@ static ulong rv1126_mmc_get_clk(struct rv1126_clk_priv *priv, ulong clk_id)
>         div = (con & EMMC_DIV_MASK) >> EMMC_DIV_SHIFT;
>         sel = (con & EMMC_SEL_MASK) >> EMMC_SEL_SHIFT;
>         if (sel == EMMC_SEL_GPLL)
> -               return DIV_TO_RATE(priv->gpll_hz, div) / 2;
> +               return DIV_TO_RATE(priv->gpll_hz, div);
>         else if (sel == EMMC_SEL_CPLL)
> -               return DIV_TO_RATE(priv->cpll_hz, div) / 2;
> +               return DIV_TO_RATE(priv->cpll_hz, div);
>         else if (sel == EMMC_SEL_XIN24M)
> -               return DIV_TO_RATE(OSC_HZ, div) / 2;
> +               return DIV_TO_RATE(OSC_HZ, div);
>
>         return -ENOENT;
>  }
> @@ -1050,12 +1050,11 @@ static ulong rv1126_mmc_set_clk(struct rv1126_clk_priv *priv, ulong clk_id,
>         }
>
>         /* Select clk_sdmmc/emmc source from GPLL by default */
> -       /* mmc clock defaulg div 2 internal, need provide double in cru */
> -       src_clk_div = DIV_ROUND_UP(priv->gpll_hz / 2, rate);
> +       src_clk_div = DIV_ROUND_UP(priv->gpll_hz, rate);
>
>         if (src_clk_div > 127) {
>                 /* use 24MHz source for 400KHz clock */
> -               src_clk_div = DIV_ROUND_UP(OSC_HZ / 2, rate);
> +               src_clk_div = DIV_ROUND_UP(OSC_HZ, rate);
>                 rk_clrsetreg(&cru->clksel_con[con_id],
>                              EMMC_SEL_MASK | EMMC_DIV_MASK,
>                              EMMC_SEL_XIN24M << EMMC_SEL_SHIFT |
> diff --git a/drivers/mmc/rockchip_dw_mmc.c b/drivers/mmc/rockchip_dw_mmc.c
> index 7a72abaa38a..d15a6d753ef 100644
> --- a/drivers/mmc/rockchip_dw_mmc.c
> +++ b/drivers/mmc/rockchip_dw_mmc.c
> @@ -18,6 +18,9 @@
>  #include <linux/delay.h>
>  #include <linux/err.h>
>
> +/* CLKGEN divides the input clock cclkin by this to make the CIU clock */
> +#define RK3288_CLKGEN_DIV      2
> +
>  struct rockchip_mmc_plat {
>  #if CONFIG_IS_ENABLED(OF_PLATDATA)
>         struct dtd_rockchip_rk3288_dw_mshc dtplat;
> @@ -48,7 +51,7 @@ static uint rockchip_dwmmc_get_mmc_clk(struct dwmci_host *host, uint freq)
>         if (host->mmc->selected_mode == MMC_DDR_52 && host->mmc->bus_width == 8)
>                 freq *= 2;
>
> -       ret = clk_set_rate(&priv->clk, freq);
> +       ret = clk_set_rate(&priv->clk, freq * RK3288_CLKGEN_DIV);
>         if (ret < 0) {
>                 debug("%s: err=%d\n", __func__, ret);
>                 return 0;
>
> --
> 2.43.0
>
>
