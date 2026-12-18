Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2ACC606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 17:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j2jCu6Za;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=eN9524kA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D0F67822C0;
	Fri, 18 Dec 2026 17:50:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 48LC2pVvBUKL; Fri, 18 Dec 2026 17:50:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1239582367
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797616229;
	b=CqFFPHyN3vbl+1T5nt+YEU4IwBnKIN3lWUTab9hUL5t8EtV7d0+VKOdcKPVWtmsUYEJJ
	 dWowI5pzFhxLC8gI3TsQl27u6hxrsLA2thKnnkBuGSoMZN+/yqyKhpeuGiv6OmazXfCMr
	 1PX3OwTkVMl5fvzTMBlU+Tw/UkHj/sgQCTY835fXThJFD+51/69Uf8XeqQLI18SU3xjPJ
	 L292B1Y0ukG/5wFdRklehEA/hUhlhTOLbZpLh0ZIjXb4ElelccDeGTkm5S0cHLLmxUBRk
	 8LIqOBth5PDf4pYtntHLTiDNW2E7sBrqneIDLb0tsthprr72JtNZsuE3SZWqf9P0wGA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797616229;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7Z4yK3zl1QNQhj5z+ny3rwWnKKhIBAUTMizk8qZnmdU=;
	b=kyN6FS8HTE39FISNtXzPQuOGmt5Pl3g+TaIWVz46kQ9EMeW5ucleyz03DW8SJRdhXgNN
	 CakT/j48LeVxwiNLwLT6JLXjBU9j3wVVSetGDJpgSTVE37TN0fAjTv3ONlO92gLMDKifR
	 H0md/wSKWdmMI0fndNEC1zFRNoFMAT3HS5Y+kXq4ZzHDjetJdWsaEp8VQ08dncI5/eaLi
	 MJjjXfjcFfGb23hVinRQgcqpEqV8xVaQ0FUBxo/86TuM9JUja39Q/hhAT1zWK8CQ/ho6f
	 p60MAfnENfi6YD2Riu2BUFD5KjSqSLWeFaP1ylJ2M0u32Ou9Z+uo2KmjiUJBR2iqUKQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797616229;
	bh=7Z4yK3zl1QNQhj5z+ny3rwWnKKhIBAUTMizk8qZnmdU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j2jCu6ZaA319wzqhSeEqIJWjTcfaG0fU1uBIkh+1eZQ38tcZtGwpE5CA8f9L0M9dm
	 E7FuA1f4F3MT/qnt87ibJH7T50meEUNpiHjnyrwD2adu3haH60i6f/c2Hg33FkV65S
	 +kJ0wnMeRw9txYwyAw7Onf0nIJobPON5WJD9SJv1zrviZ+nj51Fwy7i73yJO0LCsUu
	 OgH+40kUfC4pf+PKYGvpWwoIjFwtrkUaIRtMRxAfMiCvL3y2tTlB0+10IKu2DZ6zAu
	 E3hSLdZVTrI8QNDIsqxNKkCZktFM3xOmFjOkiGfmEJ3L0EUvNIvu0u9hntXX/zZKRG
	 GxlFXdLQRhs+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1239582367;
	Fri, 18 Dec 2026 17:50:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DB33D364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:50:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CD1DD40FA8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:50:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id daeITUQK1exr for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 17:50:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0A58840C75
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::231; helo=mail-oi1-x231.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=eN9524kA
Received: from mail-oi1-x231.google.com (mail-oi1-x231.google.com
 [IPv6:2607:f8b0:4864:20::231])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0A58840C75
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:50:19 +0000 (UTC)
Received: by mail-oi1-x231.google.com with SMTP id
 5614622812f47-57148b8ec14so839290b6e.3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797616218; x=1798221018;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7Z4yK3zl1QNQhj5z+ny3rwWnKKhIBAUTMizk8qZnmdU=;
 b=eN9524kAZeJhAOy1TOlznoo7Qqq8KmBUodfNt+CATtL31QCKwRRgiJzJZiykLERW/q
 3mbKo6/vbSJ7CJaM5FWPeEfp7owO3ccYCf2wit7vBdB9v5K347uAc+MJfXJ70PyL1Jr2
 mlsfMSk2B+kulmem68kIQ/eAPEaODl3MSMQLA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797616218; x=1798221018;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7Z4yK3zl1QNQhj5z+ny3rwWnKKhIBAUTMizk8qZnmdU=;
 b=1yxLmpLiB6sZm4FnM2pEbYN5Kb2la6YadbWEw+REMDxJ0fz6ucUxz3LCM+6AOWnhD8
 WoN0H0WWq1rX51FolmeEfCDs+wT/nYzqK9+WC68z1fZoSqqF7Sruc6PkEvR58QjC4wWI
 TMnJSEs/X1aPsGNdLGZ/kT5A3t9ZtpLvojEzLsNRP7pb1OnNBp9xDlynbW5zjo/y+JZ8
 HUFlSqQbOYSwVG9PM8DndUY/z5tC/UotieMxezFLgqIotgaSAk15e8Ij6Gj5ZSx9H1Iq
 bumI67qhOi6ylY64UpWZ6daCutXPOjpwJ2gk1lPRIrsTgunesx1mCYs7p76pTZG7/sdM
 V2/g==
X-Forwarded-Encrypted: i=1;
 AL+hErHyiSmlDs1ed7sZKlRkP/enZNT6sWXbptUMKQNtfvNb02yU6RVdzOLoSr1LPGU1Dy6byglQUBA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHSCtMW/piVa5p6MV6xKFLFdTt5tRgr+mMJdtxR1KlnjpqIwdvK
 Xwlf1NHZC+R/87tTBuMNowvT4xGNreNC6mn/GE6hnB8sy47gNdv/ZAjEqMhi4QTSZAk=
X-Gm-Gg: AZFdTZf1vyIb1lGiDOat4ZvcayzwlgoDzbQGCWHJEmXWzQoC6qi5aq2VLf4i41P5pdN
 PXybQcqB35QF9QhZ5QL1hPdNdh6gxb55+RBajTD3mG+q+/zxqkB5MTA+tOEXPqQYMsvgAvEAMaG
 zf7zNN62Uop6N77TZsEsNoaLCzhNuAuJiDLxZFpIaqXrUShPLtfmweeGEB+ethucQCYZVRze+jL
 UPSwxEUNfOTGUsJy9oI3hd2h0IjGOulL1FCBfzoeAre26pbFkfeGI1ZtQ1QXWrlGr+81JrZPDgA
 rw09QDztaEQPM+glznrwgdJwJHrEihkTPLEqnm3v7PuJgIGTmO31OPJgzApjNhUenp80O8BCnxT
 VGhnhfT7bgZt2qbAxNyt9a8ZMqJcdabcT0SPhms+4i2JSTVmsPhr0hP7MzavLcf6BApXcqTUQBe
 J+EdAUzRnVPW2FBYdMWOuab2k59h3OirCaOM0SlNi9S75fXVZPmtjoYgI3a8RSlTXoN1K0Qq2GD
 HsegVrEE+sKJnrCOr5X/qwlgSgltRNZ2xoaTujjFvjDSi0xQrl5FAEoCeQEAXj7UpbmDv1jn9pR
 9E8PvihkB7C/ap0PyedX2KQhjnl7eRK53ssZ/1N+SbV6YhdnurMdjCOOdrC7mS29gspqxS8KNFi
 A8PQDN990Bc6k8NRiQdn0cNcafN8CmEzoqY8eWmRRhSzJtXelbbzyibP5f3+n1GjhWCqnoz+efK
 JUPGDIh7mAvAB940p74p/c0t4aiuLQDKALByQqRstEIBYvut00PkG3
X-Received: by 2002:a05:6808:2382:b0:568:d66f:6327 with SMTP id
 5614622812f47-582723444d0mr4538464b6e.51.1797616218596; 
 Fri, 18 Dec 2026 09:50:18 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043cf5f1bsm9443718b6e.3.2026.12.18.09.50.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 09:50:18 -0800 (PST)
Date: Fri, 18 Dec 2026 11:50:13 -0600
From: Tom Rini <trini@konsulko.com>
To: John Crispin <john@phrozen.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Vignesh R <vigneshr@ti.com>,
 Adam Ford <aford173@gmail.com>, Alexey Charkov <alchark@flipper.net>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Andre Przywara <andre.przywara@arm.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Anton Ivanov <anton@binarly.io>, Aristo Chen <aristo.chen@canonical.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Charles Perry <charles.perry@microchip.com>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 David Lechner <dlechner@baylibre.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>,
 Guodong Xu <guodong@riscstar.com>, Heiko Schocher <hs@nabladev.com>,
 Honbo He <hehongbo918@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>, Linus Walleij <linusw@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Marek Vasut <marex@nabladev.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Michal Simek <michal.simek@amd.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Tomas Paukrt <tomaspaukrt@email.cz>,
 u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Yixun Lan <dlan@kernel.org>, Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: Re: [PATCH 00/16] arm: add the DSP Group DVF99 and the Grandstream
 HT813
Message-ID: <20261218175013.GO3263933@bill-the-cat>
References: <20261218132859.1113365-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="T7VMsKRxuFnfsl2a"
Content-Disposition: inline
In-Reply-To: <20261218132859.1113365-1-john@phrozen.org>
X-Clacks-Overhead: GNU Terry Pratchett
X-Mailman-Approved-At: Fri, 18 Dec 2026 17:50:28 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--T7VMsKRxuFnfsl2a
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 02:28:43PM +0100, John Crispin wrote:

> This series adds the DSP Group DVF99, an ARM926EJ-S SoC for IP phones
> and analogue telephone adapters, and a first board, the Grandstream
> HT813. The vendor ships U-Boot 2012.04.01 with a first stage of its
> own. This series uses neither: after the mask ROM, all code is U-Boot.
>=20
> The mask ROM reads an image from offset 0 of the SPI NOR flash, or
> from XMODEM if the flash holds no valid image. The image has a header
> with the size and the CRC32 of the payload, and the payload can have
> at most 15764 bytes. The SPL is that payload. It uses the SPL
> framework without driver model, starts the PLLs and the SDRAM, and
> loads U-Boot with the read and XMODEM functions that the ROM exports.
> U-Boot carries the same header. Patch 13 adds it as the mkimage type
> "dspgimage", and binman writes the two files of the board.
>=20
> The drivers are clk, reset, sysreset, serial, pinctrl with GPIO and a
> spi-mem driver for the QSPI controller. The timer is an SP804; patches
> 1 and 2 fix two defects of that driver that this board shows.

Very interesting. I see this is adding docs which is good, and I'll give
everything else a quick look over.

> No device tree and no bindings exist for this SoC, so the series adds
> a dtsi with the nodes that U-Boot uses and text bindings for them.
> Support for the board in OpenWrt is ready and I will push it to
> OpenWrt.

So what are the future plans for the device tree and bindings? They
can't just top at U-Boot, they need to be pushed up to the kernel.
Thanks!

--=20
Tom

--T7VMsKRxuFnfsl2a
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayVyUQAKCRAr4qD1Cr/k
CirEAP4ov5E+GD5bAUpwjHFGtHFS4w9r8PSiI2sBvWslioHyTQEA6MaEhutvdDow
1/B27XmJhsM3U1Maiu8xgv3SNTECFwY=
=gqrD
-----END PGP SIGNATURE-----

--T7VMsKRxuFnfsl2a--
