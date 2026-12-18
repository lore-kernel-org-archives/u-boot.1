Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30EF606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iKfbP9an;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=QdsQmzsu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AD90F8236C;
	Fri, 18 Dec 2026 18:25:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cv1DEj2EcMks; Fri, 18 Dec 2026 18:25:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E118382365
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797618325;
	b=Chb/oLtIEh8qE8jU4PEI3YQzs1RkN1dwvXVhRyHRQcYdHLGuUQj/RTZ7Dxi+uqL2+/aB
	 0CeoMBxrOt3Pu+ss1dDPmhQIngS80DF6ah7u9tXDH0UNbxRUCWQtMw0lCfymrURuCOvgY
	 BuLDmFCBIF2p+GLnjt8JAlYbOcvzh5imlmP+p7Ltiaog9mTjigJBbg9a9slydQ46NTmfm
	 V9u6EUlwPsQaEExFwSmxzWvs+FnZJyuuLTSYO8ON1qvOQ1N+2yeCkoDZ8XAb8RYCNRJrW
	 F3ACImXswUgs7gFxdXwC83K3sYL+M2FZ+XXoFNnuApvGsyvD5BklExcjjLo6uxxwndg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797618325;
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
	bh=+2FNA8H+P7BFNFHEfiSXlo4h96rHVJ3afllLPtsQjLs=;
	b=eUybm4nnAKbMzIBjcoOiZdo5YvsDV661jR0yYT9RDvEhEV2H/vo7nj0gXVccA0dWt7iH
	 OqCQOP6RQtEUqb7pUqRRpu9wuDLLQTQTnQF5xatFsoHoo1vA0aWC6EYMQ8bRleUxtqnfQ
	 aqfBRor2BIDURau0NNxtDtTyDAYa7Lqa0XmTd3HmKjr/ZI4oCIYM9RqT5eltgPhM1WUGe
	 CBHlRbpqqnnB0vFHXBohmEy5A1vCuSYEW8/cQ/mMwdFiqSvYhddqvho6AhG2CfMZYw9Uk
	 GO/LcbiUKOJrubUFtwK/VAS4fUQ1z0e71wkjnZ4eVDc2Ftsx/KZzU9dnMUSrF8x0NeA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797618325;
	bh=+2FNA8H+P7BFNFHEfiSXlo4h96rHVJ3afllLPtsQjLs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iKfbP9an02Yda59GKWbicdBP5/Sy/lIdof//VFqMTmMaH41bgNq3YNw2hW627exjE
	 y17VjtxsWtB50djpZ9tncSY2I+M5H47Z3GmsKbc+sIu8PvGOMtpy74AO4jnDGnybdP
	 bzl8nn2XIJK0GLigzM+O2YidvAlQKFzX23QiiQJYkUqvv8IUdweb9AhBa4FR5emnO8
	 0T89VEunbJ2vlN+yeJfrf2Hw/xUF1kh4N5Xvo01b/DdTspF5TtnP4wxOnP9ZcVrYeC
	 bbodgGVJc4RdV8LJkPRPPxZiPohvTWfMD+U+RxDWUX1h5h1oETve+Ag65t1rxAh5gA
	 IuiOAYU8zi9dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E118382365;
	Fri, 18 Dec 2026 18:25:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E6927DBB
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:21:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CB38E40286
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:21:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GJO_uRrpGvvM for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 18:21:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DC0F040124
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=QdsQmzsu
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DC0F040124
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:21:42 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-71e022635e7so1217929eaf.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797618101; x=1798222901;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+2FNA8H+P7BFNFHEfiSXlo4h96rHVJ3afllLPtsQjLs=;
 b=QdsQmzsuTUXF6jJvEuhhyQ/4Hkh3vEq0nWYBAUZB+5/rK5dyMgBVFlnfYtsyMgiDv8
 4PmLhCwTK6Tq60lVfS6yJq8nwvLj+b98l2Ohir76gdhw3UdErONNfZNIE7i90iOlbsZ+
 VzUuMM7kkXkHLcE8zFKcJA/QTabbod+8nxS28=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797618101; x=1798222901;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+2FNA8H+P7BFNFHEfiSXlo4h96rHVJ3afllLPtsQjLs=;
 b=nfGL06iA3/qgfzUcpnYFzRxMfZLPDsn1qUsHC6gDFcMvxSnar3ghXtkSLfZgf3yxfo
 TgSJqv45lVLq7IZke1+vi5B6dbNHfBZuWgqRLzFTcqz/fCO8OjEx+Q+rsNv8SEc0mLmA
 AhfYX8yXhsfGKnKeL7d2ND9SQebrVrqOhbpN9gGZ8v63BnRIuD0PMzxmPOg3MMBgG+U9
 N4Y/iK0Z333XEgKaoW80L8x8qVv5ex8I5MfPRmT7rDViPKoPTKkI5UvjSayIZttdSyci
 R1NSUWtlaB4mEOJPDKsv2a5B4G5Zi/zi+hpVJHyZU196isTUALNrAHttLXXrgYMuDjW2
 pvcg==
X-Forwarded-Encrypted: i=1;
 AL+hErHjMaGBA03ez3w0rVWRg2CXdHBJsnNYvO+lLyYkFA5cPXw87wXM+is2zxPGA5wWe3WMwyfp+oc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGIQPkbIhqQfWdTTGgJnfuMdvx4SE1VWfbPASJ7eC53D/Fio0Ie
 Ciqgv1sdZJ267DxQvMFi1c2owIVNiYUQ4Pakgy0Kkl2QOpVsvRpftDLRU/7cDcROCfM=
X-Gm-Gg: AZFdTZee/oWL45q6LXRej3LKl0vdN4vZg6THDgWvFyg4b1ZUoLkNjadZmhofvIwmBtM
 q6AOifgdlUHFKygI1esjE1QNPbKeu1+5HybQ8FkqqnBplD4HjOIwjU4jZlrBxnSpsmw7GFK2V8/
 aSevQNuFQRagALvlPPYNDOQaOaPhmLnR9ybspnuPj9+NO3LRfvJFAA6tvGlDom9KBGOXT89yq5w
 XZcEvf9n1Ls7aKTijfgYqyyqj/frkqQkSjOhX3OmfoQzXQp/RYhZ08AFDqpPsyP7mFSd0ShDDI0
 zlDliR4wpIUULZKVBgnURCM9o5d3ZvXHdtS+3asB4fY4wByeP2dm0QBvvLiLYw7wyXXm0K8S54D
 QDsHP3taxxevsGZA0dVrODDw/xboLmfzoJNkz5OKMaHp6B40wf2lyRVxUSWl9p8KQiyxLaaRfxH
 AdGW2ZXYP8lyUBipaC7jtFWHILzFsoV/HWa9J6FWQPTEPGFHsHQohU+ksPVa0ItPSG9pWW+s06S
 osdIiBEV+SpLaP0WeVboWW02XP6YmiPWIWjPvxc0aBetJNZFzjPehbmkUix9uu/+gITUwjMErV1
 Yv5X9BDtWIbs+KvKCyXcrEOKWfSKZNtgTunEc2h86HyM2NKBNIQWrgLcOXRvH+z8N2cSLaOro44
 d3aZjFSQ+IoApAW52KTlSosD9w52hF0sgioWHc7PT9VAxDs4eZ6rTw6UPatF/+Bw2+j0NcF0XR0
 daG14ic1xP2gcf67+YgSuI8I2AYwA8Ub9S3l9pUQWiRmvPUfipPhQb
X-Received: by 2002:a05:6820:2085:b0:721:dc1:db4f with SMTP id
 006d021491bc7-725dab69046mr4401085eaf.82.1797618101536; 
 Fri, 18 Dec 2026 10:21:41 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8659614673bsm12352412a34.6.2026.12.18.10.21.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:21:41 -0800 (PST)
Date: Fri, 18 Dec 2026 12:21:37 -0600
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
Message-ID: <20261218182137.GY3263933@bill-the-cat>
References: <20261218132859.1113365-1-john@phrozen.org>
 <20261218175013.GO3263933@bill-the-cat>
 <56845cc9-4650-41e8-93cf-8e38dd23dd7d@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="l5RLCNlSQICGN+Aj"
Content-Disposition: inline
In-Reply-To: <56845cc9-4650-41e8-93cf-8e38dd23dd7d@phrozen.org>
X-Clacks-Overhead: GNU Terry Pratchett
X-Mailman-Approved-At: Fri, 18 Dec 2026 18:25:22 +0000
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


--l5RLCNlSQICGN+Aj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 07:16:12PM +0100, John Crispin wrote:
>=20
>=20
> On 18.12.26 18:50, Tom Rini wrote:
> > On Fri, Dec 18, 2026 at 02:28:43PM +0100, John Crispin wrote:
> >=20
> >> This series adds the DSP Group DVF99, an ARM926EJ-S SoC for IP phones
> >> and analogue telephone adapters, and a first board, the Grandstream
> >> HT813. The vendor ships U-Boot 2012.04.01 with a first stage of its
> >> own. This series uses neither: after the mask ROM, all code is U-Boot.
> >>
> >> The mask ROM reads an image from offset 0 of the SPI NOR flash, or
> >> from XMODEM if the flash holds no valid image. The image has a header
> >> with the size and the CRC32 of the payload, and the payload can have
> >> at most 15764 bytes. The SPL is that payload. It uses the SPL
> >> framework without driver model, starts the PLLs and the SDRAM, and
> >> loads U-Boot with the read and XMODEM functions that the ROM exports.
> >> U-Boot carries the same header. Patch 13 adds it as the mkimage type
> >> "dspgimage", and binman writes the two files of the board.
> >>
> >> The drivers are clk, reset, sysreset, serial, pinctrl with GPIO and a
> >> spi-mem driver for the QSPI controller. The timer is an SP804; patches
> >> 1 and 2 fix two defects of that driver that this board shows.
> >=20
> > Very interesting. I see this is adding docs which is good, and I'll give
> > everything else a quick look over.
> >=20
> >> No device tree and no bindings exist for this SoC, so the series adds
> >> a dtsi with the nodes that U-Boot uses and text bindings for them.
> >> Support for the board in OpenWrt is ready and I will push it to
> >> OpenWrt.
> >=20
> > So what are the future plans for the device tree and bindings? They
> > can't just top at U-Boot, they need to be pushed up to the kernel.
> > Thanks!
> >=20
>=20
> I have various Snom and grandstream devices already working and can make =
voip and xmpp calls.
>=20
> most devices are uboot locked and have no serial output, while trying to =
SPI-NOR clamp a device to dump the flash I somehow destroyed the flash and =
found that the SoC has a bootrom that accepts xmodem upload.
>=20
> so now using the oldest trick int he book short pin 5 and 6 on spi-nor or=
 2 and 3 on parallel-nor during power-on and you get xmodem

Good times with old hardware, fun!

> I know that upstream has been dropping some older armv9 targets so I am n=
ot sure if they will accept this target but I can try

They should, yes. Device trees and bindings, certainly, as that's part
of the deal for being the upstream source of them, for projects which
rely on them, they don't have to otherwise be used in the kernel. The
kernel support itself, I cannot vouch for.

--=20
Tom

--l5RLCNlSQICGN+Aj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayV5sQAKCRAr4qD1Cr/k
CvO5AQDSRCXK4iJJSXnSrdeMo/b+FqAnCU6IUt4tYTm+SEOGkAEA7GquNg4vwMQc
quxZhP0rDLBeWGVw823QeSUgaBW5YQI=
=CPUT
-----END PGP SIGNATURE-----

--l5RLCNlSQICGN+Aj--
