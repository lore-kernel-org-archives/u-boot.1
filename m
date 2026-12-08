Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF19606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 09:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1NHxrXtL;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=HXrzWs2o
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C86680CEC;
	Tue,  8 Dec 2026 09:34:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x9h2Qp1gFyvE; Tue,  8 Dec 2026 09:34:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3CE7080C9F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796722476;
	b=OQgjdcA+hSonI7iWKi9LM2hRvlkfYP19xr9Q4obxX9EQ1qXobs06AGcbUjXeGEjtb1DO
	 UqyvISoPdVyZnQsZlHIDr6O0TBFtudXryelxut7ZUbxme7hZgbI98kRK9Ym+Cm2k9MEhe
	 E2Dcji8jNukiFJ6rUk2eUZLxzs+H5oHt+p/7slWBxHv92SyY223WqzFZyKP2NcuYDBbVb
	 Xte9RW8XofLLb25V6NSuyqJgFOMVutDdozWlgH94d1s0NJDJj8uqf+T7WwLsFexsFMt4z
	 w/R4aZYvs0Eup7z/akUYU03kDjOkYTRpYA9qlywX2FFtG4ZqwjknpnXjm6MsxhWffUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796722476;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QAIeLSlcyZWq+tHWD53kBePubNQWuSeQKc3dWqrmTdE=;
	b=edfINSgAKW2m+ltqeYlFGClrf7oi/qMN0XF3gzDSxWww8uod5GaskVrmRgHrJyRYMyVF
	 zqvd2nMKCA5wO70nkDdqNw6ArnGarLgYYjrtKnvGYc8ow6EshPc8cKCdNxl2PGFn6nthk
	 T1nL0w0L8dHQRsXQKyaOFWtpUjCqpiVCDRGXXzzfiFijqM6TCbfzH9JFEKa0GnMcM3u1w
	 vsD1qRayQT8bdLGCNqQud/j2vcbl8hBCLJN3vgonn/GdvrlwWj7Vv2PFqruQeXy27dQl+
	 KPlkluvgX7X0TeH7tZL7Bq4BD5R2wNa0UKxikXrnsCTERXCitDqn3qpDnSVYSiF6AHA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796722476;
	bh=QAIeLSlcyZWq+tHWD53kBePubNQWuSeQKc3dWqrmTdE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1NHxrXtLhEJGRyGlv5C+ShHnYKcFcNe7kXOELIKGnnl5E7tt8ZkQnUqNFHGL9RXqJ
	 qeFsSKkZbrmmtdOdKcBT7qMAYJCdZzTIwBh/ruj6hRn9xKEJh2b4esuJiyg9YCZzuG
	 LZvVTxQkJW/WPHoX8IYUnXofWeZsAfvqsrtQiKtWszjkP7tYruiHaUMTjtGmGCvZAw
	 0uxUJmOF0Os5EqwK7JPzzd68b7CoXsWKY1+4kb00vwO40ZcymQ+hzK1sGYPkRMvw6Q
	 18NGrQZxaftaxjg4jQx0W51u7ygBmMfs1JRhQUpzX2EA+7Pkung+8YYeYojexFCeYt
	 aLzl+yBLQ4q7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3CE7080C9F;
	Tue,  8 Dec 2026 09:34:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D4E0595F
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:34:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 73966400B4
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:34:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id agcs2pjR57Q2 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:34:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1A64640087
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b134"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b134; helo=mail-yx1-xb134.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=HXrzWs2o
Received: from mail-yx1-xb134.google.com (mail-yx1-xb134.google.com
 [IPv6:2607:f8b0:4864:20::b134])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1A64640087
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:34:32 +0000 (UTC)
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67be1e468a8so2735245d50.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 01:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796722472; x=1797327272;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QAIeLSlcyZWq+tHWD53kBePubNQWuSeQKc3dWqrmTdE=;
 b=HXrzWs2oYp9cioSmj1h1F7BuMLbsgpj0p4WX/88QYsFNyV4K52d/SaBkMDC2GbMcTw
 NW0wWnouVZK8jV9pKTjytmPdebR+hztv9dSL1FdK6cLWqcNMrJCnOXrhnhpYHKhub7gH
 AbI4kA+1BWxjTKyw7TkTWodmgknV7u1/qAZFo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796722472; x=1797327272;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QAIeLSlcyZWq+tHWD53kBePubNQWuSeQKc3dWqrmTdE=;
 b=o7vtIDyje61+DKST6Y8XWTliZQjKb4oxHqj1qq8aaWikIjXu0wgoh9ryFAg1Jsy2ZY
 9HuvOuDjoKigBB1+whdcsS6e13ijnSMQPrJMXAy07MguIUjo15JOY59SKLesU14XwqGd
 d8Ff3QXun/XiDeXSbsV7Ui44TMNGrXihGNEAgOktVBoOSdQ8rp3kY0kKq5mmZqjCu3jS
 vOdoOo4Bm8WptCZHtpnKyHC1OuJCmStQc3Iwqute418z4cd+Syxd3k6CI2Mmf4Y9VECW
 +jJEfOo3qJTZ+Kl0yV2PVYJfrqBcOYyZm3HueqRk1y+BAR9CDDRcgYsQasCHhOZQVDrd
 qtSw==
X-Gm-Message-State: AB4q+uEuwtdq5fWbNUvaVo62Y3f7IhbqZe2AeuUSYFjo/n9e3W0zABTu
 fpyXO3EUioWVfTOAoFBlrbiElaIM6ux8oUBj8tztdytfvbbH9vLU4oPaLq06SdnXO3ssk9FOG8A
 eyEO+lmdJliw8+HGH1wNfkp0CeagBbwkNUMfRCVYe3w==
X-Gm-Gg: AZFdTZfuSVaUe8mmpeVFR1m16aF/VtLgqsOUxyBD5nh7fi7/lFMLikA2RK7Rfvj1o8L
 uhlDUiYjQJfUlpKMcuWwsVrjXHjsdZEL+jB1d+F34cIvuSw4MQThwv+grpukWkEsqbEhkchudop
 sk5CImcRJV7AnBCzEVxt08ZAr/sA/ZvDrftJtaGij6gbOedOLxQuYP9epGxgBPKRJKKG2FpG4VC
 KkdNker8mm2VN/fiGZu2PciGkMg6i37/UpmaJDY2CdQ1gZkcOmDos06fWj+/G+5ve4bx+rMsyjC
 Z3OEzr+QKE689EeZpYzYf3Q7oAY6lk29KJL2ugMq4gvIOgyO+V6Hqz7rAz+yZ3l3+67F21R+6Fo
 7cSUOm82YE3KHz5inFibrX3Amtd83QI/0BH5DWTcI0f8/pg3zfhUuXmK6dAYH3HIKBqcrW/YPD2
 pxXmTFdP9HE/4=
X-Received: by 2002:a05:690e:4846:b0:67c:2674:ec65 with SMTP id
 956f58d0204a3-67f6ec8cb14mr2752912d50.59.1796722471730; Tue, 08 Dec 2026
 01:34:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165435.1402468-1-dario.binacchi@amarulasolutions.com>
 <20261207165435.1402468-4-dario.binacchi@amarulasolutions.com>
 <axewbPj1lYJOhGjm@parshuram>
In-Reply-To: <axewbPj1lYJOhGjm@parshuram>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Tue, 8 Dec 2026 10:34:19 +0100
X-Gm-Features: Aa3M54rBdLHCpfOOA2V_gcMPSFfhZKEOIldiNGoeAVTbFHkv7_52Q4nH1C1uA1Q
Message-ID: <CABGWkvrxgOrhgY126xbj_5S+Xd4hPwPEuBhrRP-Fvph6BwdjzA@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] phy: dphy: Correct clk_pre parameter
To: Vinod Koul <vkoul@kernel.org>
Cc: u-boot@lists.u-boot-project.org, michael@amarulasolutions.com, 
 linux-amarula@amarulasolutions.com, Fabio Estevam <festevam@gmail.com>, 
 simon.holesch@bshg.com, Liu Ying <victor.liu@nxp.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <narmstrong@baylibre.com>, 
 =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Jerome Forissier <jerome.forissier@arm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Tom Rini <trini@konsulko.com>, u-boot-amlogic@groups.io
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 8:23=E2=80=AFAM Vinod Koul <vkoul@kernel.org> wrote:
>
> On 07-12-26, 17:54, Dario Binacchi wrote:
> > From: Michael Trimarchi <michael@amarulasolutions.com>
> >
> > Upstream linux commit 9a8406ba1a9a29.
> >
> > The D-PHY specification (v1.2) explicitly mentions that the T-CLK-PRE
> > parameter's unit is Unit Interval(UI) and the minimum value is 8.  Also=
,
> > kernel doc of the 'clk_pre' member of struct phy_configure_opts_mipi_dp=
hy
> > mentions that it should be in UI.  However, the dphy core driver wrongl=
y
> > sets 'clk_pre' to 8000, which seems to hint that it's in picoseconds.
> >
> > So, let's fix the dphy core driver to correctly reflect the T-CLK-PRE
> > parameter's minimum value according to the D-PHY specification.
> >
> > I'm assuming that all impacted custom drivers shall program values in
> > TxByteClkHS cycles into hardware for the T-CLK-PRE parameter.  The D-PH=
Y
> > specification mentions that the frequency of TxByteClkHS is exactly 1/8
> > the High-Speed(HS) bit rate(each HS bit consumes one UI).  So, relevant
> > custom driver code is changed to program those values as
> > DIV_ROUND_UP(cfg->clk_pre, BITS_PER_BYTE), then.
> >
> > Note that I've only tested the patch with RM67191 DSI panel on i.MX8mq =
EVK.
> > Help is needed to test with other i.MX8mq, Meson and Rockchip platforms=
,
> > as I don't have the hardwares.
> >
> > Tested-by: Liu Ying <victor.liu@nxp.com> # RM67191 DSI panel on i.MX8mq=
 EVK
> > Reviewed-by: Andrzej Hajda <andrzej.hajda@intel.com>
> > Reviewed-by: Neil Armstrong <narmstrong@baylibre.com> # for phy-meson-a=
xg-mipi-dphy.c
> > Tested-by: Neil Armstrong <narmstrong@baylibre.com> # for phy-meson-axg=
-mipi-dphy.c
> > Tested-by: Guido G=C3=BCnther <agx@sigxcpu.org> # Librem 5 (imx8mq) wit=
h it's rather picky panel
> > Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
> > Signed-off-by: Liu Ying <victor.liu@nxp.com>
> > Link: https://lore.kernel.org/r/20220124024007.1465018-1-victor.liu@nxp=
.com
> > Signed-off-by: Vinod Koul <vkoul@kernel.org>
>
> And this...
>
> Can you fix these, post on phy ML as well

Same here, it is the U-Boot port of Linux commit 9a8406ba1a9a, so
nothing to post to linux-phy.
Sorry for the noise.

Thanks and regards,
Dario
>
> > Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> > ---
> >
> > (no changes since v1)
> >
> >  drivers/phy/meson-axg-mipi-dphy.c | 2 +-
> >  drivers/phy/phy-core-mipi-dphy.c  | 2 +-
> >  2 files changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/phy/meson-axg-mipi-dphy.c b/drivers/phy/meson-axg-=
mipi-dphy.c
> > index 3f89de19970b..fb10ccca6ac1 100644
> > --- a/drivers/phy/meson-axg-mipi-dphy.c
> > +++ b/drivers/phy/meson-axg-mipi-dphy.c
> > @@ -237,7 +237,7 @@ static int phy_meson_axg_mipi_dphy_power_on(struct =
phy *phy)
> >                    (DIV_ROUND_UP(priv->config.clk_zero, temp) << 16) |
> >                    (DIV_ROUND_UP(priv->config.clk_prepare, temp) << 24)=
);
> >       regmap_write(priv->regmap, MIPI_DSI_CLK_TIM1,
> > -                  DIV_ROUND_UP(priv->config.clk_pre, temp));
> > +                  DIV_ROUND_UP(priv->config.clk_pre, BITS_PER_BYTE));
> >
> >       regmap_write(priv->regmap, MIPI_DSI_HS_TIM,
> >                    DIV_ROUND_UP(priv->config.hs_exit, temp) |
> > diff --git a/drivers/phy/phy-core-mipi-dphy.c b/drivers/phy/phy-core-mi=
pi-dphy.c
> > index 79cab9125002..27cff85709d9 100644
> > --- a/drivers/phy/phy-core-mipi-dphy.c
> > +++ b/drivers/phy/phy-core-mipi-dphy.c
> > @@ -36,7 +36,7 @@ static int phy_mipi_dphy_calc_config(unsigned long pi=
xel_clock,
> >
> >       cfg->clk_miss =3D 0;
> >       cfg->clk_post =3D 60000 + 52 * ui;
> > -     cfg->clk_pre =3D 8000;
> > +     cfg->clk_pre =3D 8;
> >       cfg->clk_prepare =3D 38000;
> >       cfg->clk_settle =3D 95000;
> >       cfg->clk_term_en =3D 0;
> > --
> > 2.43.0
>
> --
> ~Vinod



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
