Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27859606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 18:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UJeW6JWM;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=JeTRlXsR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ECA9960A37;
	Tue, 22 Dec 2026 18:05:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YUMLwfISJPPD; Tue, 22 Dec 2026 18:05:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EF24E608D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797962748;
	b=V1mxlzsaPT5OU4kPtaWCtTf7JmPvIHisruWyMTiJC1HaWq6Eo5scnRPtdGKXgyM9lMG7
	 f7BBlCT8aczDhP+fb+kUFO4ocfVAYL8x+J4NBLFNL6+EWZLDNbFVq1YQ1IlikuS/bfAms
	 CyMaoUoRGCJokrjF6pGUhksbgVsItRu2uDYd8V48KUmNNuBOh9/mRNC2Oa9W3ExPE6lhv
	 ATOyq/PzB7GyhxesvR//KLzteIbq/yd7X3YBgdJCWfbOJNRnAceYLw72AZ3iP3VkjLI5M
	 dPE7Fzt+FVgwJC5L5AsRou6nNvQZXICpbIkcjSM0uajL76VQPTPfHTxMKKOKHfxevpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797962748;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BuhIv7b8tSEdD0P17HvKcciAyp9hz1+8BJ5BbHT/r8Y=;
	b=Pd2zLRNGZvG1iuezFtVX+HYJ4R8XHSWq0tEwH5vhHv013tRRWbRvFO8swbng6dTyAKyT
	 mMNJIlL+qId5U33ZBoRJhqmfjPgUKprgHlaQYevhZRPGpvJGpLLX67Z6HGly88GEalpZ6
	 P5aGM9jJ336SgpRW0a9Hz3j9MvjB11x4RZRc2aajGOO5t69ARNu1nhE6lgDUqQ1YuStEC
	 l9PlHTeIVr3ZmuBpcUewRlAD7U7yA1ZRQuYMXgrLzrkinj2dSxCohbx+Sdd3de9uEYUeF
	 EXxxtXDUyBXEaGkjqi6GtohzsgXn/UHDuMaR6phVSsw9EOT//DisiUZmY5/KG9s7RrA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=JeTRlXsR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797962748;
	bh=BuhIv7b8tSEdD0P17HvKcciAyp9hz1+8BJ5BbHT/r8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UJeW6JWMQMheufLhl7ngaR7HuywgBoyhrqoTYtH6nnF0IzYeJKzjnRmGEHnUJY8It
	 eM18t5ejaMJF7n7A1fxxWS2xLrYFIPLSR3MHYF3jSWF0wWHO4c88NPJB4iECjt8dkk
	 7othSzuW9rLJP0g/MPC0ik6vkg0eu6zwGUi6vKKJXKAY9RT74bh7Dr+MdPgx2rE4jy
	 Baq8kyiEawqdf56E8CGylHk1v66iI4ZBigVDLHSU1cjXdmsHy8keiuZ2FlV3fYg33F
	 ojiaK15R7iJc+DE9hrxO+n+b9YyQFNzeqYfA+jPeWky4GTkXfyxmTxXbjmXL36kJDc
	 6ypptt+bScIhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EF24E608D9;
	Tue, 22 Dec 2026 18:05:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C59835E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:05:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8E32C608D9
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:05:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NnS7dzTnMwsi for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 18:05:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 84D0B6087B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=JeTRlXsR
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 84D0B6087B
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:05:45 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-86652a70a63so656830a34.1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 10:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797962744; x=1798567544;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BuhIv7b8tSEdD0P17HvKcciAyp9hz1+8BJ5BbHT/r8Y=;
 b=JeTRlXsRsYzaSzR5LzWCgqLzVClnj+iVC8DLKtaj6fMIu7gC74tZ+n6fbWX0GWVedv
 GxQVLAg0ZXM18w/1eRWo+U4PzNASDjsdqi3EDpV0c9C41Th0DRwO9kch7TYaJBs643jT
 Po9r81Yjx3VEzNCqQg5lsO1wO7JaAVHGVZjpk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797962744; x=1798567544;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BuhIv7b8tSEdD0P17HvKcciAyp9hz1+8BJ5BbHT/r8Y=;
 b=QnA8T8toeiM9SpTob8gnc1+F339Zb4L0tNRueD2PQavFAagWZe5VijY2EACdct3hML
 zPDUsIcubFQAqsdMM+yrYbC0T1sRTb8Ssew/4mnkUSjZJ2dLESol7lz1B4xdEpA0kRWG
 0ZkMPBE+SHphcCqNoYWC05JrupBLtl2h9MGu+GcL0HGFr/Po9wo3mx000GaTFXvLZMPF
 zStfh7UTL0TO3PfHNIDJyhXa+XD3ucS3YNmq7Hrv5DhndDV0oaahuJXejhUk/FDCkBNq
 TvmazjyvRQrwkjspMSMdoMSMThAOHYKkMa3PKug5FpIuzSNLOoWqN2Ri6bOuD4XUBRPb
 mjNw==
X-Forwarded-Encrypted: i=1;
 AL+hErECGGSERg/A0Bxma4+4WwhN2KL3nzlOfgsYpZolKhXzUTUELZseQPxvq8BM3cMpF/l2u98PEOk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFsLl06dyvgvbgppDB6NdO3WKjdaPBwmj5JdBL7MOOGNkXgNniZ
 SMKxmoi05f+6jKGGgdjA90FFkBDZq49/G3R5rj2i7fYC+z9zYpB1V2Kk2QpRKImNtiU=
X-Gm-Gg: AZFdTZdRdWuy/ykg7sdH0m5HxXzatRpNI3M8mvoBgpSzyGaSIcUjj8vkKNlMkTd3o3q
 4n1dhb8dI6+d6zoWphw9RsK+09JBX1arl/RpKwmLx6+Rlvwal8l0UU8tiphrUj+cxW1EOEhaqY3
 eeFBeVylYTxVsh1a8F4pEQ1qW0H/JGHXs10U2UyTHXPecyoPTmruFfG0Qg2ARcWaBroNcqAXdnk
 VB4eXyi7J6zR9ua/p0EivE+kdQnPr1pijxxFwV1lDN8h5rcWnnDjPHHiQh5M9BHWeKRmOJkQ/0c
 9hhfygsaHvGYWOF5SOTyxTjlLJbzucm/ia4xH5W0kBpJk2hnqq6xPn9ikd2mNstnOz8pefaeB0h
 XTJhADcR8iH42+9gMlFWhuttOqudYZ0qCoEmMQ5pghsq9MuXZRLyEwXUBFXFLo9VBuCcKpUGwHr
 0BoAetTTK7+BniqlXzAmBTV4WJHUxvexcRD2dl5mHzctGzuWfW7zszzAsD4ucMDKTr+Loc7pxEH
 p5RVoCKpnTXaW/pmpBAHnq1h3mnyH7I2wyNBUJ4AQ2eiSwophVI//Sw8Uy8s+h/eFdaH3Ii2+TA
 IA6983MmMttzimbSw38S9rSWFvrcOvZKmM91QjFO+rvmsvE4rc0HkTA6EbrX/4OEUr2m5gDtB9N
 umvllXcXPXx7v1ULCWU4qlxzuz+WLQqSPrH51lt3rD+ZlQKpP/yqszsOpvAXhuWyQwids7xgMNZ
 D4KXRFX7j7HdzXJImqADDPvZzFnw4gW1E+5xAZj5qdnRkGhd/151ba
X-Received: by 2002:a05:6830:314a:b0:866:8c62:b45e with SMTP id
 46e09a7af769-8668c62b5bdmr1281478a34.23.1797962744067; 
 Tue, 22 Dec 2026 10:05:44 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab918sm11861368a34.6.2026.12.22.10.05.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 10:05:43 -0800 (PST)
Date: Tue, 22 Dec 2026 12:05:41 -0600
From: Tom Rini <trini@konsulko.com>
To: iav@iav.lv
Cc: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Simon Glass <sjg@chromium.org>, Marek Vasut <marek.vasut@mailbox.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 u-boot@lists.u-boot-project.org, Nia Su <nia.su@sifive.com>,
 Peng Fan <peng.fan@nxp.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Cole Munz <Munzzyy1@proton.me>, Boon Khai Ng <boon.khai.ng@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 =?iso-8859-1?Q?Jo=E3o?= Loureiro <joaofl@gmail.com>
Subject: Re: [PATCH v4] spi: sf: Probe a flash at the requested speed and mode
Message-ID: <20261222180541.GF7757@bill-the-cat>
References: <20261221-spi-probe-speed-v4-1-3647dfdfba49@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="7/R/dkDAmu1oAvCc"
Content-Disposition: inline
In-Reply-To: <20261221-spi-probe-speed-v4-1-3647dfdfba49@iav.lv>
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


--7/R/dkDAmu1oAvCc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 06:54:41PM +0000, Igor Velkov via B4 Relay wrote:

> From: Igor Velkov <iav@iav.lv>
>=20
> 'sf probe <bus>:<cs> <speed> [<mode>]' ignores the speed and the mode
> for a flash that has a device tree node: the probe, and with it the
> JEDEC ID read, runs at spi-max-frequency and in the device tree mode.
> The requested values reach the controller only after the probe, through
> spi_set_speed_mode(), while slave->max_hz and slave->mode keep the
> device tree values. Without a mode, sf probe passes
> CONFIG_SF_DEFAULT_MODE, so after the probe the controller runs in that
> mode rather than in the device tree one. A mode given once also stays
> in the controller for later probes without one, since the bus still
> caches the device tree mode and the bus claim does not reprogram it.
>=20
> On ROCK Pi 4A the device tree sets spi-max-frequency =3D <108000000> and
> the flash does not answer at the resulting clock, at any requested
> speed:
>=20
>   =3D> sf probe 1:0 1000000
>   jedec_spi_nor flash@0: unrecognized JEDEC id bytes: ff, ff, ff
>=20
> Add _spi_get_bus_and_cs_at() to the SPI uclass. It probes a slave that
> has platform data with the requested speed and mode and restores the
> platform data right after the probe, so the slave keeps the requested
> values and the platform data stays as the device tree set it. With
> dt_mode it keeps the device tree mode. Add spi_flash_probe_at() on top
> of it and use it in sf probe with an explicit speed; without a mode
> argument the device tree mode stays. A speed above spi-max-frequency is
> honoured, as it already is after the probe. The other callers of
> spi_flash_probe() and _spi_get_bus_and_cs() do not change.
>=20
> With this change:
>=20
>   =3D> sf probe 1:0 1000000
>   SF: Detected xt25f32 with page size 256 Bytes, erase size 4 KiB, total =
4 MiB
>=20
> Add a sandbox test for it.
>=20
> Signed-off-by: Igor Velkov <iav@iav.lv>
> Reviewed-by: Simon Glass <sjg@chromium.org>
> ---
> Tested in sandbox (the new test fails at slave->max_hz without the
> change, and at the controller mode with v2) and, with v3, on ROCK Pi 4A
> with U-Boot proper chainloaded: sf probe 1:0 at 1 and 10 MHz detects
> the flash, without a speed it reads ff ff ff at the DT 108 MHz, modes 0
> and 3 detect it, modes 1 and 2 read ff ff ff. With v2, modes 1 and 2
> detect it, and the next 'sf probe 1:0 1000000' reads ff ff ff.
> ---
> Changes in v4:
> - Rebase on next (conflict in test/dm/sf.c), no code change
> - Add the SPI-NOR maintainers, missing in v3
> - Link to v3: https://lore.kernel.org/r/20261027-spi-probe-speed-v3-1-33e=
056720925@iav.lv

FWIW, I was waiting until the RELR changes came in, as that saves us a
bunch of space on arm/arm64, and I think v3 pushed one platform just
over the edge on link size, while being an entirely reasonable change /
fix to otherwise make.

--=20
Tom

--7/R/dkDAmu1oAvCc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayq79AAKCRAr4qD1Cr/k
CjaAAQDZnOcNGr2y21v6kGBPZDThyU8LZopRa6Up9Ol7jWsF8QD/cjqjvyGu7GuU
dohQBv87kWKpTmlhenmvvyoa92ZFTwk=
=t3s8
-----END PGP SIGNATURE-----

--7/R/dkDAmu1oAvCc--
