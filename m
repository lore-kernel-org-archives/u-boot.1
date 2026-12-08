Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E3A606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 21:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ME22H40x;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Mo547dR0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0C38C606A8;
	Tue,  8 Dec 2026 21:57:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mapJbUKfK_b5; Tue,  8 Dec 2026 21:56:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 40DDD60A8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796767019;
	b=I1sNlciBk1l/fh2A82vrahQMVO77W7xTeehGenrltaDbusCcCaGoPBA88QcmaiAvHxJX
	 N/TtYx2beqlKHZ0kP2GsfCU4od/l2QkKyeujhNHL92yo+HEODQtGvEbjXgrgyjdycXXY/
	 t9jnbgHrpJkogjOQDV/g5bemqgt9GtkATi2dosvK9ebGMF+1o+2dBHHigpMPefgr1P+T2
	 CxIHDJ34YAtPeuUojUFiRxcrDbdwXo/DoI1Hx2OeEL0j9XgANYhil0GaShcBvtKxXxG7y
	 mw8Kyun4O2A5JDRwt9QE28VPwzXXxWGe5oN/s1NRmc6oAJUDdKGnWNwl5DJMZ78tk9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796767019;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=yPRQKOj7dvZhUC2QSOdGOoUJ+DId0mhanu8hehk++EM=;
	b=TSgtsOtXIZzB/lmsAwCfUiS9xV25cXWo8Z9+KpHEf3GrvpfD3pIEotJVEBs0lwZV84xx
	 Xa5xgoAODW0pV9xNlYTVWh/uJQ0kuZSrW434gp6/+xK3yDiliumCfjPmWPIjdZA24z/PD
	 KVCvOKiwlxnSI7LgZf4gXDikHaZBoncixNW3QYZRvohtvbqDcjGjg4TPJf0ybO8Lc9IXz
	 U18CvkslHNwAX3+s0rDaCi+jWA4f/98OZT8lKogzIXEnDj8w7DONF4ew9+1qsSptLPlKW
	 4+kVBIVZcPk3Yi21zXYPqx+tRhYW+zv9VaDbVJDZW9HpKJe6nvP4eMG74tAgIhqaXWg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796767019;
	bh=yPRQKOj7dvZhUC2QSOdGOoUJ+DId0mhanu8hehk++EM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ME22H40xH0yhSm9ty0+Yo88Ba6nNEqW1wt7A9WH5iTYhYMHLpZ/gVVzXvi/8oTQQA
	 zfgFoFMpOxvOXwqLHhCLve1y/bq4JhNGsewug4DAXRsF6sX2PGocCsOLACggxf/6Q5
	 LwhEo61FQV4b4swDAqReLHBYbXrOhfMBqD+NH6zWtZH8uz+Esl0Tq2cEDCYCf5QJlf
	 1STy3xlJhsd/yzcbN7vGfnicykfQ6KwPWyeMxjEufo+R66rgv6ZSzV6c78aMzK8hMV
	 8oHC9Kq2duhhuGDzoJ6N344wdReBZEXt32Z6FVk86FyYk2y+rWylLISLU2CgKIsNOZ
	 yl5QIw7fZ55LA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 40DDD60A8D;
	Tue,  8 Dec 2026 21:56:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D808A25C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:56:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C9A4080D8A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:56:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pS2NRTH-VHWh for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 21:56:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 006D980D7C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=Mo547dR0
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 006D980D7C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:56:56 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-71b7b706946so72297eaf.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 13:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796767015; x=1797371815;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yPRQKOj7dvZhUC2QSOdGOoUJ+DId0mhanu8hehk++EM=;
 b=Mo547dR0CS0SjpSGnaeGYKTUOAD1hfYPPZPcuYcbKNH4RJgj5QgVVLXYwo55YLNOZ+
 TTPOP/N4SyiCl902AJ4/Bgy01oar5Sk8SuGKjgXAucgzkCz4I5sz5XTZmJNqIiu1eUan
 T7xvYXS/W08JeaO4gfNkcA2DaT2DdZeVz5pko=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796767015; x=1797371815;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yPRQKOj7dvZhUC2QSOdGOoUJ+DId0mhanu8hehk++EM=;
 b=remq7eja1KjQPBQk8zfRlPxwHXnmAu1Q2QhOOtw3LaglnivOVCqb6F2I7HUsxGDnHP
 ivgwUfVLwhEgchjsYsjMa/sQoKfrLM2BqB/WeMwjVA/iKXQ2Qs5zN4gn9K3RrS2Rr0ca
 g9UEq15AAFjszhflgCiSRgwhh4VcJ0hyfI/nI+shhCk3s4SCjDaqK5pBlMVeDLsCrkPJ
 rpcV6ItzvWUe2va5A8qycf7hU0nkPmlxcspRISLyUo9b8SMbcv5ZKnhxLCw1CsD2o7gP
 aNDponOONm14z+7xm/O1YYeEeUoMCQz89V04GAbJ+OJ2pKCo7hVcHDvzvKwp/J/n7LIJ
 DDXA==
X-Forwarded-Encrypted: i=1;
 AL+hErH3JKK9jhtIhHgF4+Ziikh75KTWXoxS+kSbMi6XAC69L8wsQEZRtcDjy28LEpDf6tsn4Dpcs+0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+s557ER67NDmemF2y/a1HIsOT4r0AKZ+Pvxh3Qu/QHBFLY7m26
 BODaChIqO0htD3RVRK1le6F71I/Yi3DqvFN2BnWKJCAJqnV2392b7zserqgN5TUb0CY=
X-Gm-Gg: AZFdTZd+6lLzew2ZnQxYlrEiAwYxAKfkeFwyTh1AKKuikTaZD+ggJL9dYePs3cA5TtK
 Esbild1er05e0Q6+Pnb9D41wFhwUaGiONfuvH0d3Qzyq2tb0UMSMJSb0F7SBv/4DFUAj8Ellh2P
 6oVF5fWruAN8kXwJBHvW5hSE734FDPNAyWT8JlZGu17m1fGDIbG0912J2XwqAVbarsZWdyR/1Lw
 uCPY72kmW/ciTSGVjUbU11FKqldqIm4I/1uC3tBEiTKevJ1wSA0Q/ibjRIdxUirgUpZ/KOBd500
 Y72+eeRJ0ESc2oYF0jxYbb+gDu6MYmJLEky2AMz++JuyMdAQIw5ZlyGWkkcTM1SqgSPwkaUZHAq
 vJAb9jDabcE7me813Wf3hgRBHNJ/MRj3bf8e3zYvi21KzJV5eny+pBxtM2OaIwM7I33RaXLItTr
 VJrNRSW2kTA/3om/xLvRPRC7/TJhTHossCapzDMUFPn045G/Jwg2JL7Kcx0YgECdgU+l8EpYCXZ
 alJs5nOBXgdY/Rtv833hJ75elNxRhc2SUXb4dlWL6HOMl3+/FGnIC9YIxkGudx46XlaAZGRYb8t
 p1lKw/pSx12gA91qvFtDYbSO9VtcluonExbNEWSo3tTTyZbx63adad8rDKQT4PtsowSh3JdWi1d
 +P0cwwrTm33ZCdwT8GvllgfAqxlkucRlQILXeymYnf3vb7Lapp89eFboyB6CDVn6Er0iRpuK5Rl
 nLquvpbQhpu8mo0a95DsYPwN5gJAgjtw==
X-Received: by 2002:a05:6820:610:b0:71a:c8e6:6d75 with SMTP id
 006d021491bc7-71c29a4accdmr664849eaf.62.1796767015573; 
 Tue, 08 Dec 2026 13:56:55 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f4c1f0e648sm621078fac.16.2026.12.08.13.56.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:56:54 -0800 (PST)
Date: Tue, 8 Dec 2026 15:56:52 -0600
From: Tom Rini <trini@konsulko.com>
To: Julien Panis <jpanis@baylibre.com>
Cc: Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Jagan Teki <jagan@openedev.com>, u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Stefan Roese <sr@denx.de>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Adam Ford <aford173@gmail.com>, "Andrew F. Davis" <afd@ti.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Chris Packham <judge.packham@gmail.com>, Judith Mendez <jm@ti.com>,
 Sebin Francis <sebin.francis@ti.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Subject: Re: [PATCH 5/6] configs: am57xx: Switch to upstream devicetree
Message-ID: <20261208215652.GU3176972@bill-the-cat>
References: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-0-c4a23003593e@baylibre.com>
 <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-5-c4a23003593e@baylibre.com>
 <20261201194740.GX3176972@bill-the-cat>
 <dedadd51-51c6-46eb-b0f2-9134e4683dd4@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="vHu0Uj+r5LP9FNmQ"
Content-Disposition: inline
In-Reply-To: <dedadd51-51c6-46eb-b0f2-9134e4683dd4@baylibre.com>
X-Clacks-Overhead: GNU Terry Pratchett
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--vHu0Uj+r5LP9FNmQ
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 07:05:19PM +0100, Julien Panis wrote:
> On 12/1/26 20:47, Tom Rini wrote:
> > On Tue, Dec 01, 2026 at 05:51:26PM +0100, Julien Panis (TI) wrote:
> > > From: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>
> > >=20
> > > Switch to OF_UPSTREAM using the upstream devicetrees instead of the
> > > uboot ones.
> > >=20
> > > Upstream has all devices below simple-pm-bus and ti,sysc nodes, so a
> > > few more drivers are needed and omap5-u-boot.dtsi needs some fixups.
> > > ipu1_rst and ipu2_rst don't exist upstream.
> > >=20
> > > Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
> > > Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
> > > ---
> > >   arch/arm/dts/dra7-ipu-common-early-boot.dtsi |  8 -----
> > >   arch/arm/dts/omap5-u-boot.dtsi               | 49 +++++++++++++++++=
+++++++++++
> > So what is the plan to upstream arch/arm/dts/omap5-u-boot.dtsi content?
>=20
> The #ifdef CONFIG_OF_UPSTREAM block in that file has three kinds of chang=
e:
> - bootph-pre-ram on the prm_* nodes and on OCP2SCP1:
> =A0 =A0 bootph-* is a standard dt-schema property now, so I think these c=
ould go to the Linux DT.

Yes, please.

> - The ocp2scp nodes rewritten with compatible =3D "ti,omap-ocp2scp", "sim=
ple-bus":
> =A0 =A0 > U-Boot has no driver for "ti,omap-ocp2scp". That is why the fil=
e overrides the compatible,
> =A0 =A0 adding "simple-bus" as a fallback. This could be removed by addin=
g a small bus driver in
> =A0 =A0 drivers/bus/, with a match table for "ti,omap-ocp2scp".

The "simple-bus" compatible is valid in the kernel, could we upstream
that instead?

> =A0 =A0 > For the two different paths ("/ocp/ocp2scp@4a080000" for local =
VS "&l4_cfg / segment@0
> =A0 =A0 / target-module@80000 / ocp2scp@0" for upstream), I don't know wh=
at could be done TBH.
> =A0 =A0 Any idea ?

I would assume drift from original proposal to how it's in the kernel,
and U-Boot needs to adapt.

> - /delete-property/ assigned-clocks on l4per_clkctrl:
> =A0 =A0 U-Boot has no driver for the DPLLs feeding abe_24m_fclk. This is =
a U-Boot limitation and
> =A0 =A0 should stay U-Boot-side, according to me.

Why do we need to delete them, rather than ignore it?

> > And, are there am57xx platforms not using OF_UPSTREAM after this? If
> > not, we should make sure it's an imply at the OMAP54XX level, and so
> > drop the ifdefs. If there are other platforms, can we CC those
> > maintainers and see if they can easily move to OF_UPSTREAM on top of
> > your series? Thanks.
> >=20
>=20
> After this, "dra7xx_evm", "dra7xx_hs_evm" and "dra7xx_hs_evm_usb" still u=
se dra7-evm
> local DT. So we can't simply imply OF_UPSTREAM for OMAP54XX and drop the =
#ifdefs yet.
> According to board/ti/dra7xx/MAINTAINERS, the maintainer of the dra7xx bo=
ard is Tom. ;-)

I might have access to one GP still, so please just convert them as
well, they're just more TI ref platforms. Thanks!

--=20
Tom

--vHu0Uj+r5LP9FNmQ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxh9HAAKCRAr4qD1Cr/k
CpCVAQDhmAb8TpPm6iDhhNZ867VNTgM0b5zT+jwXydzLAT8IhwD/ZpwQ7LaIBrW1
XW302xYFBL1slYl3iytGQ2mOqrnITgY=
=wXef
-----END PGP SIGNATURE-----

--vHu0Uj+r5LP9FNmQ--
