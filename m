Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DBD606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 11:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aVj2fR4H;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=NYp+x+5h
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C05F860AE1;
	Wed, 23 Dec 2026 11:09:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6DRJrgvgMxtw; Wed, 23 Dec 2026 11:09:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 132FD60AC8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024159;
	b=CSB9l+MGHDHVpFohP09hjAVhOyU9ItZsUPJHBLrcm2ZAE4UpgEpcHdb72IbkUKvIgQpP
	 jM/K84MgbncwD3ZJSPtZ5Dy1kYgG58g14O1bctV1sto+3SXp3sjh2usaWoc8pLJCHwNCo
	 vgC6GZRdz8jHPP3ZBbr13o0ekhV4VdG8Ao1Hp5KEg9+UOiD/hbr4BhWP2QlvhDJB8OZuz
	 2g4GyrZXlXC8F25ClxNR+NgZhkR+2ujCWMx/XLa/zbbIBFHBYQhcX+b0ArYEubwR9B5Zo
	 Z5R0iOnObusHsdaju7IHpU7EC4R/ElTGWToenQ622pznf/GWbBP8QsgjsTyOOrspGdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024159;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tmQ/jUGujKU4iknWMjRgLu/z2vBjXaC7KxAO5NAK+TI=;
	b=l+dPDB0Om8S/eIqsXm8GAnZVqUg9SsZyPTM4x5C3QPpe1pkNly2odYsbrnxD/XePCfWl
	 1kQZkzv8NqxXT1RNhhkppCTntia9vCqOwngHPFWRiJXD5enFbc/equFYKD9I2mFZSGcBz
	 NNwNFirjcud9KGyowComiphWOS3feAbJ5KdJ6ZidijJiU6UyjA+GrCq+8Ianox7LLWOrt
	 0lxbFn3cAgPqPwnlpfD3rhPy+mQVl+El+NLLPVJnsLzKXTO4PrHE9fgYtXR/4d5mkGqu0
	 ufHwN+2sYpN2OaDAkJcaTB4/utIwbcf4JJ7BYOWm0t5TiyikOLAnkWDp7a2OXN7/8mw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798024159;
	bh=tmQ/jUGujKU4iknWMjRgLu/z2vBjXaC7KxAO5NAK+TI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aVj2fR4Hb0VeAEVx0DUt2JyyHHc67qlJ56SjmOnx3EgbhIgxFv7cSiUVWVjHicEZ5
	 Q3oaxw3pd4zm7VkpyDvgMayhYmeFg0NiQbfEP5IV9OJRlkjXXfv4GKCqHb4J0jsn8D
	 v6Fy5+UY8zFZ8rQU4fCJt+XOayAoQ0AXhezR3OtUhj83v7UXrBDozYx23aMnrdcdEc
	 N0yT15XUyeOaqPJiFx0N5vGyHhtINd8DZ8WbOIi9QCwWj65C10ZLdhhNGcQn+AHCui
	 6EsGTNBZ8KeLep1rKC/+LCVRND/h0zJiTYmhtJj4HMUpW6fSjhkz3NytF2HCYWpcVa
	 GmsqqCSGfO3Nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 132FD60AC8;
	Wed, 23 Dec 2026 11:09:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 685392F5
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:09:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 59AB080EBC
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:09:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TPar7wpL9lMx for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:09:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7190380DEB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=217.194.8.81
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=217.194.8.81;
 helo=mail11.truemail.it; envelope-from=francesco@dolcini.it;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256
 header.s=default header.b=NYp+x+5h
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7190380DEB
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:09:10 +0000 (UTC)
Received: from francesco-nb (xcpe-178-82-167-143.dyn.res.sunrise.net
 [178.82.167.143])
 by mail11.truemail.it (Postfix) with ESMTPA id 5B7751FEFB;
 Wed, 23 Dec 2026 12:09:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
 s=default; t=1798024147;
 bh=tmQ/jUGujKU4iknWMjRgLu/z2vBjXaC7KxAO5NAK+TI=; h=From:To:Subject;
 b=NYp+x+5hr4iXXgqx3h/FXzoT1eREEECX8sfURnwiOvbl/8S6pO1Euh1kkf2dU2FqY
 qpPlc8ATKeJw5WtIUmYiHF5uOqxYb8Hx8nMcRCW61gHG1JXUNKD8di1ObVA7C82I4G
 SNOIfYpzPBB6e6xsQtbwhwAoLpDVLORuJEvdKpxRTzWJUQY5HDA5htOk9RoW1QRv3a
 W05iAOSD2X3BLLhY518pF6HAjVk88NJEHVhb2uyD/w/NcJwed/7dedZ3JN75nqqpWu
 X2eKmSw2dtNsial7qJxe/kyfpWGmISTO2HWik4Ju1TaGeO59S3UwWRZ1nutZG2Ev5K
 1FHLf2QEAThDQ==
Date: Wed, 23 Dec 2026 12:09:05 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: Matheus Barbosa <code@matheusmbar.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, linux-bsp@toradex.com,
 u-boot@lists.u-boot-project.org,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 Leonardo Costa <leonardo.costa@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Matheus Barbosa <matheus.barbosa@toradex.com>,
 Antoine Gouby <antoine.gouby@toradex.com>,
 Joseph Guo <qijian.guo@nxp.com>, Alice Guo <alice.guo@nxp.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
 Franz Schnyder <franz.schnyder@toradex.com>,
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
 Ye Li <ye.li@nxp.com>, Joy Zou <joy.zou@nxp.com>
Subject: Re: [PATCH] board: toradex: add initial support for OSM iMX91
Message-ID: <20261223110905.GB134517@francesco-nb>
References: <20261221-add-osm-imx91-b-v1-1-07f58c3713c4@toradex.com>
 <20261223081729.2061832-1-peng.fan@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223081729.2061832-1-peng.fan@oss.nxp.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Peng,
thanks for the review.

On Wed, Dec 23, 2026 at 04:17:27PM +0800, Peng Fan (OSS) wrote:
> On Mon, 21 Dec 2026 14:07:39 -0300 Matheus Barbosa <code@matheusmbar.com> wrote:
> 
> > From: Matheus Barbosa <matheus.barbosa@toradex.com>
> > 
> > Add initial U-Boot support for the Toradex OSM iMX91 SoM, mated with the
> > OSM Development Board.
> > 
> > The device tree files are copied from linux-next (next-20261217). The
> > board will be moved to OF_UPSTREAM once dts/upstream is synchronized
> > with a Linux version that includes them.
> > 
> > Link: https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx91
> > Link: https://www.toradex.com/products/carrier-board/osm-development-board
> > Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
> > ---
> > This patch depends on the OSM iMX93 support patch, which adds the
> > shared DTSI files:
> > https://lore.kernel.org/all/20261218-v1-osm-imx93-add-support-v1-1-bed4b7bd030e@toradex.com/
> > 
> > checkpatch complains about lpddr4_timing.c but since it is auto-generated,
> > it is better to keep it as is.
> > ---
> >  arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi |    5 +
> >  arch/arm/dts/imx91-toradex-osm-dev.dts         |   22 +
> >  arch/arm/dts/imx91-toradex-osm.dtsi            |  303 ++++
> >  arch/arm/mach-imx/imx9/Kconfig                 |    6 +
> >  board/toradex/osm-imx91/Kconfig                |   36 +
> >  board/toradex/osm-imx91/MAINTAINERS            |   15 +
> >  board/toradex/osm-imx91/Makefile               |    9 +
> >  board/toradex/osm-imx91/lpddr4_timing.c        | 2000 ++++++++++++++++++++++++
> >  board/toradex/osm-imx91/osm-imx91.c            |   13 +
> >  board/toradex/osm-imx91/osm-imx91.env          |   21 +
> >  board/toradex/osm-imx91/spl.c                  |  107 ++
> >  configs/toradex-osm-imx91_defconfig            |  153 ++
> >  doc/board/toradex/index.rst                    |    1 +
> >  doc/board/toradex/osm-imx91.rst                |  116 ++
> >  include/configs/toradex-osm-imx91.h            |   17 +
> >  15 files changed, 2824 insertions(+)
> > 
> > diff --git a/arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi b/arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi
> > new file mode 100644
> > index 000000000000..525806221a9a
> > --- /dev/null
> > +++ b/arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi
> > @@ -0,0 +1,5 @@
> > +// SPDX-License-Identifier: GPL-2.0-only OR MIT
> > +/* Copyright (c) Toradex */
> > +
> > +#include "imx91-u-boot.dtsi"
> > +#include "imx93-imx91-toradex-osm-dev-common-u-boot.dtsi"
> > diff --git a/arch/arm/dts/imx91-toradex-osm-dev.dts b/arch/arm/dts/imx91-toradex-osm-dev.dts
> > new file mode 100644
> > index 000000000000..ec5e701fb275
> > --- /dev/null
> > +++ b/arch/arm/dts/imx91-toradex-osm-dev.dts
> > @@ -0,0 +1,22 @@
> > +// SPDX-License-Identifier: GPL-2.0-only OR MIT
> > +/*
> > + * Copyright (c) Toradex
> 
> Year is missed.

Year is not required legally, and as Toradex we are fine with the file
being like that.

See for an interesting blog post on this topic,
https://daniel.haxx.se/blog/2023/01/08/copyright-without-years/

> > +static int power_init_board(void)
> > +{
> > +	struct udevice *dev;
> > +	int ret;
> > +
> > +	ret = pmic_get("pmic@32", &dev);
> > +	if (ret == -ENODEV) {
> > +		puts("No pmic@32\n");
> > +		return 0;
> > +	}
> > +	if (ret != 0)
> > +		return ret;
> > +
> > +	pmic_reg_write(dev, PF9453_BUCK2OUT_STBY, PF9453_BUCK2OUT_STBY_650MV);
> > +
> > +	pmic_clrsetbits(dev, PF9453_CONFIG1, PF9453_RESETKEY_TIMER_MASK, 0);
> > +
> > +	pmic_clrsetbits(dev, PF9453_RESET_CTRL,
> > +			PF9453_PMIC_RESET_WDOG_B_CFG_MASK,
> > +			PF9453_PMIC_RESET_WDOG_B_CFG_COLD);
> 
> Better add error return check for above three.

When I reviewed this patch I considered this, but I do not see what we
can do with that information.

There writes not working means either a bug in the code (i2c driver
broken, for example) or a bug in the HW. In none of these two situation
the user can do anything with it. And there is no actual wrong behavior
in the code ignoring them (no NULL pointer dereference or anything like
that).

The board works correctly even without this PMIC configuration changed,
so it does not make sense to halt the boot.

With that said we could still add some debug prints, if we consider that
in real life this might ever fail and help someone debugging (I do not
think so, but maybe I am wrong).

Francesco

