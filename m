Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FB1606A33B
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YPQTODGe;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=SjuM6Vtg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CCD50808D8;
	Wed,  9 Dec 2026 16:52:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id md3LxKdOMRWC; Wed,  9 Dec 2026 16:52:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2C48B8096C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835160;
	b=lSA3skvwmQBM/3BQWZWLylZ3akPx57PsVsJ1P9WGA/E1Ks8Y9C0yV4QaGJ8kVVDouFat
	 Ym+9B2BZt5WK2NmLzteE7605KBrjk4KyCgyoJwMN16h6BhkgasSYMh2j4DQiOxaBWt8+6
	 sm97axelfWgejs0WrUv3iwtug6oiWGgV69Y90Y/wM3RyxAU1Bv7ABplKu0nGls4/fGJNB
	 5SYNdu1CnRdy6PjbWus0EjaWEzBIIVQ4jwHf5bGMwSkGDY9M7+mFJkKuE7zT5/uwmxVuo
	 ysyDoy/cILdF7AqztDqDOXLgc4tLwT9SGzl7oRBZ3S1FSKTw4UX2jrE+HbkUm/iwNtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835160;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mkLynzH+PnfuezbLuTONEbwaX1oA93p6XDFzaKpUZOQ=;
	b=QVYRA4P6Od8dgEK+nW1BGZ66EIE0wOwBZw2PSVJkylFcl1e2RCspl/Us6j1BIW/FZpY7
	 t561W0lM32w5tl7Q/4bPikdn/MeHIFCLDWs7+5tMTZfbZmtDSYq5nuoBox5fIKWgzarAP
	 0cnRK8ecA/YZVu11qJEGkEWkqQD7fwqJP3mcAxaCs8Ze4z2uz44yq4oESB2cHqxmah5sx
	 q89Pm1la+8L8etzMaejYG8VYuCeiH0dKLhBpdv6or6NXtAdH+KM+C6qkBbzDSS5sH7R7P
	 JVISUVQuY93dp5Rr4VqXj+KjV/jQIA5f7vTORNySEVXchyCOLCoUY0OJfvizzvJ10RA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835160;
	bh=mkLynzH+PnfuezbLuTONEbwaX1oA93p6XDFzaKpUZOQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YPQTODGe5ILwnDhwxB+cugiEp/uGs5q3z2Qsmu5WHGuqIETzL3F7wCWHeLp93rVcw
	 5oc8szMrEsoMArAIdHTzujnFGMUf51QeFszy56kjSap6OeTznqOF2YzHTAoMvl++YF
	 kIPIi0+kZFzXqStjv4hE5G4FBifiLMBTmkwi0z8788wFsUigluYql7Muj9MhUYJA3F
	 E2/Mp4g6Z5jAc9F1+2P+8CIYkYyDOXhZGYpthvwWgc3QRU1dHMI+rLFE7azd4uAasC
	 km3dmMOe7B5fuBowCXELc/bVRrp2sgrzmy60NEaT8ye3zUhphJELNV/iOhvjgmqKSz
	 vMqu81E802zHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2C48B8096C;
	Wed,  9 Dec 2026 16:52:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C60029E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:52:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AC05E40582
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:52:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vF4yTCKam5XX for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:52:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 05A7D4057E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=SjuM6Vtg
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 05A7D4057E
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:52:37 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-71ad099391dso492108eaf.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 08:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796835156; x=1797439956;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mkLynzH+PnfuezbLuTONEbwaX1oA93p6XDFzaKpUZOQ=;
 b=SjuM6VtgkmlvCbnmHhnbMxwSXFeI8ugyyDiwGHE5PBJqoT63bfBgWyjcYSvlr2DAt6
 JLSctNJZNCbhD3AAMSEa/odyoqCBXbhzVD2t0wXkFbjibQs7N4FK3pgKK0I+gIYT+8QY
 SU7QHfrxjkhlCjyAPajbr07nuShtRGGOPVUAI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796835156; x=1797439956;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mkLynzH+PnfuezbLuTONEbwaX1oA93p6XDFzaKpUZOQ=;
 b=sXzCbojlRJO2kBNvTcuihoaDFIO4xBhUOD/O3RYxjX11+udB2vyQ5s7clHugJCC5tR
 7dbknHeDA+IjRA4XABbRpFWEPq7UO3r07pP4qscgXcvKbM+XggXKXFsqepyEtJOBQ2DD
 t9x5tVobrOBWkuvLZVr1+82mUaxwWtSb3kcDXLkgogfc7s2V9qa0agRfYycU47OeAf76
 rId3zuZbn9zfVGRvJENPd+g30zKcCHAjR7lQxTjUt13WzlRHFNIlcClJbg4IGkv5nLJ1
 S5DnMBJBGXYBIMfaz02dXWsO5F56Hn5c8u7I746rkZYvJ/oVmu/tlTVmuy9dtpPlH+5L
 DFyw==
X-Forwarded-Encrypted: i=1;
 AL+hErEY4Pz4UYkGZoAulz+Ao8O2BOzP/uhBOI79wvWwFSEiQOnjeVbigpz6XipN0zEsrNyLsROqUxY=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9nR1H+F/FPfWbrjwUUreM5xBMUHGWc8+zUGAAImJuKAFST07aV
 p8JKmmTXaB3p8LHsWwEHiwAcqhDdEoWq+jHvJ6XCip/0fiz/JnE0WR3GerejT0xSHHHunTwrVjw
 S2qTLqG7agQ/B
X-Gm-Gg: AZFdTZfZ+TaOi1LVfxge+/xM3JxAAPH2ewMBv/P1BLJ5/487TsV6eMlx/fs6k7W8f59
 WgZ9eU8vqOER71nzbZAcIaaGgeJfeVyk/tzBftGwXM6nwqndpsmloGIqEukOtyNUAXwVVr0Uzkj
 sVqcOY+tDj4G1WBxkOpH7gU3HRc1DaOuDtRInYnPnJKN0zPHnuO9q5+7cCs/p4pIQNrIiiGH5Yc
 pUgHf4WmYZRL8YHob4fB6N5W5+Ru9uAx2tr9rVMAEPBnrdP6D8LUYdwLNayHl6+duM9WvFxC1il
 zu2OKy2kbKYaJOIgWD5v9hmc96BhsoWrdCVGFkE8SX/Sw0X9nW4qt+t9tVShs4WCHadbsD9dDGd
 2UwIuUjNb31QXKH9AV0GoR5GrnRfr4vALFaaiLmROT0KVR3lyaKhkfmJxSWXxU610XCotz5D9AJ
 toAuY9qPRA6WH4lL8J2n9HbibzwVLwgViS11s5LWdrGSjWg1iRq1FsTvnJPi5aXIUZQ61zqIZOe
 yYH9KMBFHlaNk+JSYq91zmrc9Zx7NUspKGj/r/7ugY6+086UiyWaE96X53VXoCYTnFrLnoAQIFn
 Xh0z/uJpb/YO1Tbq+tIZkCJeHRVs0xad3DY7KinX9QDAGVHCOv34rn7MoPR+XoscrYRJnFcipti
 2ITcKuuUHaSEKu/7OUxbgt1uSfJ4dpGjYBc5Taq2W7eXMiionFyyD6AAm4sda1oF11id368r7iR
 dEk2WEU6LgLg9oqZ7SaC9FHWkNOotvng==
X-Received: by 2002:a05:6820:a509:20b0:71b:40c:9d5c with SMTP id
 006d021491bc7-71c29bafb8bmr1727423eaf.29.1796835156639; 
 Wed, 09 Dec 2026 08:52:36 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8643d997c2dsm2528447a34.24.2026.12.09.08.52.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:52:36 -0800 (PST)
Date: Wed, 9 Dec 2026 10:52:33 -0600
From: Tom Rini <trini@konsulko.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Aaron Williams <awilliams@marvell.com>, u-boot@lists.u-boot-project.org,
 Naveen Mamindlapalli <naveenm@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Bharat Bhushan <bbhushan2@marvell.com>, sgoutham@marvell.com,
 George Cherian <gcherian@marvell.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Stefan Roese <stefan.roese@mailbox.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Paul Cercueil <paul.cercueil@bootlin.com>,
 thomas.richard@bootlin.com, gregory.clement@bootlin.com
Subject: Re: [PATCH 0/6] arm: octeontx2: Add Marvell CN10K SoC support
Message-ID: <20261209165233.GW3176972@bill-the-cat>
References: <20261209100931.71325-1-maxime.chevallier@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="TFy5wLeUTeysJjAi"
Content-Disposition: inline
In-Reply-To: <20261209100931.71325-1-maxime.chevallier@bootlin.com>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--TFy5wLeUTeysJjAi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 11:09:24AM +0100, Maxime Chevallier wrote:

> Hi,
>=20
> This series introduces support for the Marvell CN10K series of SoCs.
> It's based on ARM Neoverse N2, and shares some of the Octeon TX2's boot
> sequence. The main differences are the platform identification, that's
> done based on compatible instead of MIDR registers, and the memory
> layour that's slightly different than OTX2.
>=20
> This series allows reaching a prompt and booting a kernel, but doesn't
> include support for networking, which will come later.
>=20
> This was developped based on the work from Marvell engineers
> Naveen Mamindlapalli and Subbaraya Sundeep, who will co-maintain the
> CN10K support.
>=20
> The devicetree comes from TF-A, so we don't have any in this series.

Since the device tree comes from TF-A, shouldn't bloblist be enabled for
passage of it? Thanks!

--=20
Tom

--TFy5wLeUTeysJjAi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxmHUQAKCRAr4qD1Cr/k
Ct+NAQDctsTVxoH+/NkXZb+7JDFnrWXOruZsF5R+LBPGZjWHIQD9G+0RK4Iut2ls
UhPEDONITuMDCBJuoDE1LwvG7fGyXQE=
=u8eg
-----END PGP SIGNATURE-----

--TFy5wLeUTeysJjAi--
