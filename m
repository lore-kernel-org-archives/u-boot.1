Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA18606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 09:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NcPJTr0B;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=L+FE2W9w
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 297784059C;
	Tue,  8 Dec 2026 09:33:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zF8_pp2RKYXH; Tue,  8 Dec 2026 09:33:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2AD474058B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796722404;
	b=d3DdI6mhBXg7t6VmXANHqhrpTw+WpxR/k2jTHpqDNq3w+j4lHjECQ4/mjFV3DpMptOjV
	 Jc9t34nvTymnZtyRC2cGk5sypk8tfHujsLW1vFP4GP7AgLgBIVDPNZLG6HxIVxQt7ym3q
	 byrFwhakZWr0vz9AGj1d9xXOk9DWOXAuXe/42bqToE5x63aIodx7cboOfiucffQdIpZJF
	 +c9JAl9Nu9Nk6eg2KvjQ7iFI555v48LJOtWbNNUuvPpz2oNMYUfLmSbo/Ofq/vAVL0umr
	 +pfzAu/E93yxj3ZCVoWcFdYSz7qojbmKO9dBltCN8U035mCL07ClUY/J7SMboCilQdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796722404;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XylTIzyg1OQFqLzPFXEJSeoYviGdLwHmHIQq2IeljPU=;
	b=OwKGDn+eThiqKRpkQ31OAFKh8CdryO6XGnH3Ndy8WEyB9wQRKABXJ0BeP8anHRwtt603
	 tBNsTrqPA42KazIkVfu+go76hbxd/PdoiGfRhIqPxst2H6l4nT6xmeUgp65s01kz4ULsw
	 z5Iu7sWJLwCPubBV1FWvb147Q6MQASolZ+U+YQqTgvq8WblSiFEjrdB5gJfnEbwVDvEDi
	 nBdNbfz5HpZbGoRgbsrssfFb9qasdTZGUgsTpHQ23s2zE3b70iLUTPBrHhzfARALX77il
	 1oZnH5eiJrkkhoRCwhXLzkY/Wi6BLtXv6duG7iuxURXe+XKYjfxrl3fWrUdMKhc1NYA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=L+FE2W9w;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796722404;
	bh=XylTIzyg1OQFqLzPFXEJSeoYviGdLwHmHIQq2IeljPU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NcPJTr0Bch6m2TywnZyp+grZL0FFDvsRQarwjjL1LD6PUTkh/39MwmacEFXpyKUMY
	 Uhebt7i7c4NTZuWEUWX7FISF92X9o2IS9JHye/7QknDCR7jNbmFgjMeKqHpba0PATJ
	 WW5vXgLqjDkaKI5yeo5DkOtT+BhQje20puM7v+mc4PDR+ieam2KxIRYBSPsIbUkNyO
	 t1uq5DNMk7yAKvXVmDLRWhnQG3cQuzdlhbf/Ne3nAOKYIGbHWiZcDI+7U3vT0MR0EN
	 OfaCoqtvHjWegZVEsRGQ+esp0qYa5TIJFiUqq+i5bX0sa48xdTkRKPJeLA5zOyyeN+
	 ZTKB+nYzFDZYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2AD474058B;
	Tue,  8 Dec 2026 09:33:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CDB87158
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:33:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B3DAE4058B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:33:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YHfWJMXUIuYK for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:33:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4E51C4058A
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112d; helo=mail-yw1-x112d.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=L+FE2W9w
Received: from mail-yw1-x112d.google.com (mail-yw1-x112d.google.com
 [IPv6:2607:f8b0:4864:20::112d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4E51C4058A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:33:20 +0000 (UTC)
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b4c685c751so34918097b3.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 01:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796722400; x=1797327200;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XylTIzyg1OQFqLzPFXEJSeoYviGdLwHmHIQq2IeljPU=;
 b=L+FE2W9w4NeBCo5BCqY6Dum8yyRAStzKguDzGphy/8RcoDpUbMKSaScVyH0XTf+5oX
 0mm9U9WEN4QEtPgd7tdLAeZczc0XXV8iIE3D+vcJPc47Xwv3Qcn1gV+pHRgzjjshstXu
 bDDJZvesxpnwdTmFX0tjiMsdJlxcTnOPMOtvc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796722400; x=1797327200;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XylTIzyg1OQFqLzPFXEJSeoYviGdLwHmHIQq2IeljPU=;
 b=LXoQlsU1PeO/G1Bj/u9Q8qPvO5O9EGqkabBB/LWvf27BPgBfa//S3s6HTjT+3YxIPS
 0/tuy7rqcFPIk+fUqUFkxfl/hkzMR9/lTCtSbXYzmN9RvlvGs4pzF7LLj5eW2bmiv6Wd
 BKTe27MSoR5a40NtcwnqDzBZ31Pkpzgu2bp1ZK6AqJWMFhH59RH29+2wj3kwqz9gJiW6
 493jojSz/IYy2NJL3BrHv+0UBV3qw3eEuJsix8gZy4A5WKQQ+uL5KC3VqpHMoAe7kMih
 Mtg3LHZn0FUfVTEP/p2zZUMQyqo2bWNloxtT5/ZvVL+GNjE2E3Re/gdAgcRFf8dGLvym
 5mlA==
X-Gm-Message-State: AB4q+uFZDYzJZpHOR6hAC2SgrYpxEuNSbyRihOUdoQjXzejA3Kdcw8Ly
 hl2N3t+YyJLRDO1E7Ath2YQz1cljWE5/qmlp/3J6ieYaFJV7gbyaOPrAc1YVVeOcuNKNhdwL3M7
 AALIwLlC18jLm1k6DqKJjKTP37/r3RU0dI8z44IHeZO/salK5nXJA9Ug=
X-Gm-Gg: AZFdTZdNiEKb1LRQ36EYv/tsypvgMAQnBsm8AzTlx7ZHS+QVR1AwQVwtkP7x3ddFhUb
 4NKqwPXEzDrHhdvr26gcrQE+NK6wIsRGlY9CXaa5yDt54nbH1DGrjsLc62oktLeDNML0eS+r7Q5
 xTK6pxd1G1vtaG4enXoxSy9I4YoMOi0XcdnGvh4Hf9zfIkaJDkjYbSqpa1r27yD5gwNGqY1/jlz
 m1C61e5K6Bj24WDE4mbUhlvCYBtoL3KpulE7QeItBi7MPiBTDcozXZgTXNdP3WdlrcU8IppDUoP
 hdl8VTwfJznajpwmDIYoFMLwYa4XPEgDOAHczUiaK9OcHlDG/frT10rnWpGL4YHIIQVQ643JAqF
 n/CpmHqZoNMgm8DqUJW6q3KmD9NG4WPR6hSaig5w2qvYk52iIMRXx8VOM11ScHuyYzw==
X-Received: by 2002:a05:690c:4cb1:b0:8b3:1324:a739 with SMTP id
 00721157ae682-8b6606629acmr48257157b3.44.1796722399885; Tue, 08 Dec 2026
 01:33:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165435.1402468-1-dario.binacchi@amarulasolutions.com>
 <20261207165435.1402468-3-dario.binacchi@amarulasolutions.com>
 <axewS94ept0rGJwW@parshuram>
In-Reply-To: <axewS94ept0rGJwW@parshuram>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Tue, 8 Dec 2026 10:33:08 +0100
X-Gm-Features: Aa3M54ot1uNj2WC88so0wcaVl7Bl9xybkxAQZZhsPH7cJ627EKF5FDqNtS0-onk
Message-ID: <CABGWkvrauNGvNAj=xg1z_XxZYOJuGy=uAU0NiF+Xuqih8o4W4Q@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] phy: dphy: Correct lpx parameter and its
 derivatives(ta_{get, go, sure})
To: Vinod Koul <vkoul@kernel.org>
Cc: u-boot@lists.u-boot-project.org, michael@amarulasolutions.com, 
 linux-amarula@amarulasolutions.com, Fabio Estevam <festevam@gmail.com>, 
 simon.holesch@bshg.com, Liu Ying <victor.liu@nxp.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vinod,

On Tue, Dec 8, 2026 at 8:23=E2=80=AFAM Vinod Koul <vkoul@kernel.org> wrote:
>
> On 07-12-26, 17:54, Dario Binacchi wrote:
> > From: Michael Trimarchi <michael@amarulasolutions.com>
> >
> > Upstream linux commit 3153fa38e38af5.
> >
> > According to the comment of the function phy_mipi_dphy_get_default_conf=
ig(),
> > it uses minimum D-PHY timings based on MIPI D-PHY specification.  They =
are
> > derived from the valid ranges specified in Section 6.9, Table 14, Page =
41
> > of the D-PHY specification (v1.2).  The table 14 explicitly mentions th=
at
> > the minimum T-LPX parameter is 50 nanoseconds and the minimum TA-SURE
> > parameter is T-LPX nanoseconds.  Likewise, the kernel doc of the 'lpx' =
and
> > 'ta_sure' members of struct phy_configure_opts_mipi_dphy mentions that
> > the minimum values are 50000 picoseconds and @lpx picoseconds respectiv=
ely.
> > Also, the function phy_mipi_dphy_config_validate() checks if cfg->lpx i=
s
> > less than 50000 picoseconds and if cfg->ta_sure is less than cfg->lpx,
> > which hints the same minimum values.
> >
> > Without this patch, the function phy_mipi_dphy_get_default_config()
> > wrongly sets cfg->lpx to 60000 picoseconds and cfg->ta_sure to 2 * cfg-=
>lpx.
> > So, let's correct them to 50000 picoseconds and cfg->lpx respectively.
> >
> > Note that I've only tested the patch with RM67191 DSI panel on i.MX8mq =
EVK.
> > Help is needed to test with other i.MX8mq, Meson and Rockchip platforms=
,
> > as I don't have the hardwares.
> >
> > Signed-off-by: Liu Ying <victor.liu@nxp.com>
> > Link: https://lore.kernel.org/r/20220216071257.1647703-1-victor.liu@nxp=
.com
> > Signed-off-by: Vinod Koul <vkoul@kernel.org>
>
> That looks incorrect

This is a U-Boot patch, not a Linux one. It is the port of Linux
commit 3153fa38e38a, with its original tags.

Thanks and regards,
Dario
>
> > Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> > ---
> >
> > (no changes since v1)
> >
> >  drivers/phy/phy-core-mipi-dphy.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/phy/phy-core-mipi-dphy.c b/drivers/phy/phy-core-mi=
pi-dphy.c
> > index 727c2b040520..79cab9125002 100644
> > --- a/drivers/phy/phy-core-mipi-dphy.c
> > +++ b/drivers/phy/phy-core-mipi-dphy.c
> > @@ -64,10 +64,10 @@ static int phy_mipi_dphy_calc_config(unsigned long =
pixel_clock,
> >       cfg->hs_trail =3D max(4 * 8 * ui, 60000 + 4 * 4 * ui);
> >
> >       cfg->init =3D 100;
> > -     cfg->lpx =3D 60000;
> > +     cfg->lpx =3D 50000;
> >       cfg->ta_get =3D 5 * cfg->lpx;
> >       cfg->ta_go =3D 4 * cfg->lpx;
> > -     cfg->ta_sure =3D 2 * cfg->lpx;
> > +     cfg->ta_sure =3D cfg->lpx;
> >       cfg->wakeup =3D 1000;
> >
> >       cfg->hs_clk_rate =3D hs_clk_rate;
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
