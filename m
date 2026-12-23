Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A94A606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 15:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nqpI4Hyz;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=WSJNW93/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3807F60AD6;
	Wed, 23 Dec 2026 15:18:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X6wt9nPI88-B; Wed, 23 Dec 2026 15:18:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3E2E0606A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798039132;
	b=bJejF81PyHnI1a7cx8XZcQxCGFVOIVOG9t33gBm1UZWq0lNY4dkvHNql2XYCElNof84k
	 AY1Yd1dPZ+ofHilch6KEksw2jUBvfAeFdEFi+VnGoEZgEDNPoP1w3BBlnp8eVZ+z5nX40
	 ta8Mb151n3KaZJAaUZPi5rQcBecscB1f9+0BXUi5/J94upvOs9GsM5zIUwcXajxLlbS4J
	 g0GzikEZlpjrBx4lGEryvc1X9o1Q5HWz3mbIjfs7P/kSAojZNfkZ5/ZRADIpAfwpvGeaR
	 x8IMJ77FGPqkK6cLNjT9bqYjXxkE2Ts9WyCf33MJWG2dcPg0qAvXVieGteIZHpd1xLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798039132;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=S/5mOu8W/TZ3i/LEMSJCHqs15VbH1AY8hNfa3tt5zIA=;
	b=Pc+KIfMm7sPS85wVD+e8u5etP1tp6PrYJMXBG6KyFxdPgbebMmP84OEBspUHcar9aYf0
	 kIPdFptAfOv/Lzpbw7vButTSre8j2tAw37MW07JYESuuESJzQtvqUNC+9AjL8219D7JCn
	 RYfW98bCt4nFXAE1cSe1l2b9Rt3KbFPi9BNNEbeDUT6f71ldazi2PEPOnhO2FJ1ZhseVF
	 YoZPynfOWp+Djkz6hVam5s214QbydQ9U8nHMmiQb2rQUzouGR9goUHDFn89PzD0MXie0x
	 t1LXwPRyZ166M1kMkGe4hzSoAi8rtXJPDdjNmgrme10XQk96suVGFrHlHv9lt7Ede9w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798039132;
	bh=S/5mOu8W/TZ3i/LEMSJCHqs15VbH1AY8hNfa3tt5zIA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nqpI4HyzeOWmPgdr9XSjMRgGHkxYryCZCY3LrZ/TRNUEET/qtPMKUxbB2HFz+/WBO
	 HH7MSq3obhzqLBcuJWW1OLfJb59u1Md6x6d74Asr5PA3unL7A3IMlh4VDM/8El5u7T
	 aJ88OyicL30H/lh9dLIgOKjEiqGG6jUd922F9T/N3lcetdX55a70vtXE3W2hZ47Tc0
	 H/RW4xpcdCtmFiFBFrlPMNzb+6qsVBwAn1BX4Hg/ptmL7QubmXT1F7hNfuyXWo2+Z9
	 PIJJ7J94IG6IGM/VCV2JszxTzpisqg7Eo/XG2l6ddxl7buz0ODMCwFh8xJIDbgDF+c
	 qRCl56wz9Irvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3E2E0606A8;
	Wed, 23 Dec 2026 15:18:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B52F5105
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:18:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A6C2E80F51
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:18:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B9oQ7HkAyUUr for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 15:18:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 91B8680F3C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2a; helo=mail-oa1-x2a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=WSJNW93/
Received: from mail-oa1-x2a.google.com (mail-oa1-x2a.google.com
 [IPv6:2001:4860:4864:20::2a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 91B8680F3C
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:18:49 +0000 (UTC)
Received: by mail-oa1-x2a.google.com with SMTP id
 586e51a60fabf-5149d24348dso1446811fac.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798039128; x=1798643928;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=S/5mOu8W/TZ3i/LEMSJCHqs15VbH1AY8hNfa3tt5zIA=;
 b=WSJNW93/5ILZ47hY3qlj/tYEaOiR9vE8GTSf0eBtFQwYAVegPE+i0hhHwrtpg3OyX2
 HBRiFw9z5OlDvwsncedGmT0pvRqsaFJrKn3IDRy0Mj7w6dfDScVpzJcBCBI6V7sTLH6g
 NndCktr1wVJCSBfjSL/IqNlfPwiq/M1WHJpOU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798039128; x=1798643928;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=S/5mOu8W/TZ3i/LEMSJCHqs15VbH1AY8hNfa3tt5zIA=;
 b=KGqJYcA2A3gfPgiDYLqHcAQZjRHE2FJb7ACCIQML4Us1PVPyoeHhodv8Gt6XgB+ZEv
 HneJLXrQmMNgw1cgGe6N++aBB1y3r+8Q8SxiZvyPoD/ESKUoJam12QQoftlkwnsif5g8
 U/if2Yb/lVlXs/sKEkGam3H4tdnIC2UPeNSmxKr7uQy+rkj4mPe7hm8p83cgxfl2mQxi
 mZHfCmYdg+1rL/oIyn8sb7BHSqQ6anxo7FErA7w5DxE1/8+FnC9qsLWiSFHFk9sG9X36
 9AjJlktGgQFfLbluI19KyQDn+Uiuj22eHKrqMV6oP0d4PTTvuSyIyUAC9M2wovN6m01Z
 s4Yg==
X-Forwarded-Encrypted: i=1;
 AL+hErEWbD2kgUzDV0nr/5M+CwmVHURPMwLEmwrIUwodS1/h73YUZCrn6AZKE+at9X2E1frNiAE/vgQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHuAAIH5r0DKDjKJnECaiSU6j/Ip+X6wRoLwjVT1mw7NzSTXVf1
 Te4GPg0B/4yclNa4e391Ejk9CALLwJj7uUiB1X/CQsvR1IlTWjYBKLxtaVseeIuC2FE=
X-Gm-Gg: AZFdTZdOXrs04we62oqquM7MqFHbhfIeezqP4UeTHkShVIAmZn9qPmoehpejNw6sE92
 GzoiEv5+iVHoIky7SksTrEzKWeMl79YLJIg8WHV615lxjGzZzHM/AI7mL6vptD1e1Bqcy5e2ZD+
 IVDXBkUIq83/0oas0TpgpyzGfi0hXVU1viglvf5SCKSmRvEQRwdGpL7uJsLUWf5JxjcFX4VeBJ4
 TT3dAehrYbfR2mWe6Yt4o7ENFZTSKZk8azutepZnzu5bdYARSKkHkq4OP6hN+XBrCckocUs7D3l
 kQnqrh/WA5HEdmQK5590M6232ZYHa0MmZ2z/A6pBRKo7guhho9xljI4EHSpifkQF2KRVvPHlXGc
 wyLQd8xRpVGsBtOePTscdVdKcMntNofRLwt3Mguh+kc39tkTRwfzoruSyFmuJoiR0CBBQMjCZfu
 J7yIFn2DCaAF6bVYcQj1h2BEN3PgsOhlR4ooTmUo8SYv54nqmJf55AzB1u64fUWseQMWSaCByFt
 BlmLx0U1VGwMbaNPnqgLgGulpvulajJzW5sKGxOycQFQiCLRJdcfInToOhhJalQ6n/46gOSjGzw
 Csrd/YPtfmTrdvz2l1TFHNEwAtyxT+rt5jnC8ZdaAbYX33JE4K8pK1M4ahyEmYJw0tfF1V4+v5Q
 CPwNyRSXngiMftNp4WoeVB4q3WhprBEHUG9AI4p/2To2CM5PYM92lAKMfF2wvbeLGLUCr8+bcho
 YEzS+4YRtQmhkXDVPRBOrNaUWUtvWGg/t+FxJZ7+aKmg7tyLxyEoh8
X-Received: by 2002:a05:6870:5a89:b0:51e:a1ae:4bed with SMTP id
 586e51a60fabf-51ea1ae4e0fmr1675536fac.48.1798039128129; 
 Wed, 23 Dec 2026 07:18:48 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5120a18a2dcsm11879588fac.9.2026.12.23.07.18.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:18:47 -0800 (PST)
Date: Wed, 23 Dec 2026 09:18:44 -0600
From: Tom Rini <trini@konsulko.com>
To: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: iav@iav.lv, Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Simon Glass <sjg@chromium.org>, Marek Vasut <marek.vasut@mailbox.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 u-boot@lists.u-boot-project.org, Nia Su <nia.su@sifive.com>,
 Peng Fan <peng.fan@nxp.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Cole Munz <Munzzyy1@proton.me>, Boon Khai Ng <boon.khai.ng@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 =?iso-8859-1?Q?Jo=E3o?= Loureiro <joaofl@gmail.com>
Subject: Re: [PATCH v4] spi: sf: Probe a flash at the requested speed and mode
Message-ID: <20261223151844.GJ7757@bill-the-cat>
References: <20261222180541.GF7757@bill-the-cat>
 <20261223074807.1966916-1-peng.fan@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="yHqKil2yU57gkHkW"
Content-Disposition: inline
In-Reply-To: <20261223074807.1966916-1-peng.fan@oss.nxp.com>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--yHqKil2yU57gkHkW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 03:48:05PM +0800, Peng Fan (OSS) wrote:
> On Tue, 22 Dec 2026 12:05:41 -0600 Tom Rini <trini@konsulko.com> wrote:
>=20
> > On Mon, Dec 21, 2026 at 06:54:41PM +0000, Igor Velkov via B4 Relay wrot=
e:
> >=20
> > > From: Igor Velkov <iav@iav.lv>
> > >=20
> > > 'sf probe <bus>:<cs> <speed> [<mode>]' ignores the speed and the mode
> > > for a flash that has a device tree node: the probe, and with it the
> > > JEDEC ID read, runs at spi-max-frequency and in the device tree mode.
> > > The requested values reach the controller only after the probe, throu=
gh
> > > spi_set_speed_mode(), while slave->max_hz and slave->mode keep the
> > > device tree values. Without a mode, sf probe passes
> > > CONFIG_SF_DEFAULT_MODE, so after the probe the controller runs in that
> > > mode rather than in the device tree one. A mode given once also stays
> > > in the controller for later probes without one, since the bus still
> > > caches the device tree mode and the bus claim does not reprogram it.
> > >=20
> > > On ROCK Pi 4A the device tree sets spi-max-frequency =3D <108000000> =
and
> > > the flash does not answer at the resulting clock, at any requested
> > > speed:
> > >=20
> > >   =3D> sf probe 1:0 1000000
> > >   jedec_spi_nor flash@0: unrecognized JEDEC id bytes: ff, ff, ff
> > >=20
> > > Add _spi_get_bus_and_cs_at() to the SPI uclass. It probes a slave that
> > > has platform data with the requested speed and mode and restores the
> > > platform data right after the probe, so the slave keeps the requested
> > > values and the platform data stays as the device tree set it. With
> > > dt_mode it keeps the device tree mode. Add spi_flash_probe_at() on top
> > > of it and use it in sf probe with an explicit speed; without a mode
> > > argument the device tree mode stays. A speed above spi-max-frequency =
is
> > > honoured, as it already is after the probe. The other callers of
> > > spi_flash_probe() and _spi_get_bus_and_cs() do not change.
> > >=20
> > > With this change:
> > >=20
> > >   =3D> sf probe 1:0 1000000
> > >   SF: Detected xt25f32 with page size 256 Bytes, erase size 4 KiB, to=
tal 4 MiB
> > >=20
> > > Add a sandbox test for it.
> > >=20
> > > Signed-off-by: Igor Velkov <iav@iav.lv>
> > > Reviewed-by: Simon Glass <sjg@chromium.org>
> > > ---
> > > Tested in sandbox (the new test fails at slave->max_hz without the
> > > change, and at the controller mode with v2) and, with v3, on ROCK Pi =
4A
> > > with U-Boot proper chainloaded: sf probe 1:0 at 1 and 10 MHz detects
> > > the flash, without a speed it reads ff ff ff at the DT 108 MHz, modes=
 0
> > > and 3 detect it, modes 1 and 2 read ff ff ff. With v2, modes 1 and 2
> > > detect it, and the next 'sf probe 1:0 1000000' reads ff ff ff.
> > > ---
> > > Changes in v4:
> > > - Rebase on next (conflict in test/dm/sf.c), no code change
> > > - Add the SPI-NOR maintainers, missing in v3
> > > - Link to v3: https://lore.kernel.org/r/20261027-spi-probe-speed-v3-1=
-33e056720925@iav.lv
> >=20
> > FWIW, I was waiting until the RELR changes came in, as that saves us a
>=20
> What is RELR changes? Some compiler stuff?

Linker, but yes:
https://lore.kernel.org/u-boot/20261125074122.1965495-1-ilias.apalodimas@li=
naro.org/

--=20
Tom

--yHqKil2yU57gkHkW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayvmUQAKCRAr4qD1Cr/k
CqQYAP0WxY1xQxwwJVK8gwzsBK730hbpR8mC2ppxT2NfNfCkGgD/cUC8YNhSGITQ
78hsQVNGmtRsVQCtIe85UiDdg6cBMAs=
=bVTv
-----END PGP SIGNATURE-----

--yHqKil2yU57gkHkW--
