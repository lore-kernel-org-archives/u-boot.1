Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D0C606A339
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 17:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Pibtjkav;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=qQJdUQeR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5034E605EF;
	Tue,  8 Dec 2026 17:46:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B7BELw0KO3-s; Tue,  8 Dec 2026 17:46:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 995D5606D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796752001;
	b=K/48ifSkXQdVE/Ri5nLJPEyw2pty7VYcEHKDrnMXzYR9qIknUzGERixMHEImz7bW7k/J
	 bsAkG5FTk3fKIACg2w6jtdp1m3gV//disIXx3PUMJXskPwgO/Fo9mX+THOe47I+tSZ5PC
	 /k+rYG8XXw7awxclZBRa4BmP0KqdnG3nYmLh/h9L8XVzYzMOQpzrTtgKyEB/KjMYov4eL
	 MVEiCzoEYSocnlws3LuCC/P5JELh3aFTT7Y91fnC50qfijhzaAWu19kf8rMpharl434jf
	 88D0LF6pPDbsncdW8tPb0JhFxYf8Ybm5dSGi7K9rLgxP6HrC2at10mF2kEEn0P/+sDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796752001;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LXHYzF+Kve7YWnXUzEgxOuNFBhjwSNBE0EGjQhTTv7I=;
	b=kNYeFaHpFNzlc+I6cdUCVvrjFEHOushsRzPGXXe8Un3gXxj41DXO/hzdm7he5yabg/Wv
	 +BWc0JVWTsdlG0ttA6GCkSK2BVAw0ND/SIon1yaa9dCUc7raiKawTgX3EdAATiqVx9/FW
	 E/+GPZxM0gjbm6FCyvnGxfagAhUvPw+3MH+uv3wJWYp7jBXhFI5wCiQ5OfgR9q+KTwVzY
	 1rZ9DyfLs+ZQQ+wyijLLyX0dgKK1F8+rcqKoUAHwOYBf9iyGnIRXQAkbBeco1KIVG8XQq
	 Tny/e4YmoCW20FcWZAYlNFwmVq6mHa8JqfDJWCaYPSA9UFUiylCYEEovKf+gweW243g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796752001;
	bh=LXHYzF+Kve7YWnXUzEgxOuNFBhjwSNBE0EGjQhTTv7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PibtjkavkMxSoZpO74u5fY4vZ9Q/2xBjg+1aYxSYmbudDPQS9vt7hWVzx6QVFCNK0
	 /E0HlkL1jd/DvR/dbfmMi0YiJekmrnctcNL9AVwT0ycpS//eWQB/ccEZLpi7Pd+rkF
	 Y/MMc/W3hYgTfl1eMaLGzPK+B8OoqsSeDLZFB+QshCfy13B33/9JgsE7g6N1oBLyB3
	 i6e146fptlV3ZYHYfH4bKXONummO4kSpf+Bv9JIvhGOQFecf8SGBUCjVzq/88eAo4g
	 iDNPEcjzK4554UZSYQQGNPUV2XB90fLZmSGg3ZJdAy0nXtUKGbqTjQJ4NGYKpYelII
	 0qZJcqyoMGfQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 995D5606D9;
	Tue,  8 Dec 2026 17:46:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 972E6325
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:46:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 87EAF80CF2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:46:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0xu-3X_x64EO for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 17:46:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C177B809BD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::236"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::236; helo=mail-oi1-x236.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=qQJdUQeR
Received: from mail-oi1-x236.google.com (mail-oi1-x236.google.com
 [IPv6:2607:f8b0:4864:20::236])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C177B809BD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:46:39 +0000 (UTC)
Received: by mail-oi1-x236.google.com with SMTP id
 5614622812f47-4ed6d69bdfaso7708b6e.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 09:46:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796751998; x=1797356798;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LXHYzF+Kve7YWnXUzEgxOuNFBhjwSNBE0EGjQhTTv7I=;
 b=qQJdUQeRM9Ada2KEYyvD9zzb4nCTPag+Rhq+xG2Hjn8MXPdZ2TPvfxXLDIEtEXbHC6
 uqBMp4dnFzSXQSU3dQuZy+kur7ZIBlifgcjaSnPMWGDz4tkr3nWELO4UsZKdGqxTWJUh
 ga6HjX1yUmCGjPY676UGAnvX0/OwOJhvSHhSU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796751998; x=1797356798;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LXHYzF+Kve7YWnXUzEgxOuNFBhjwSNBE0EGjQhTTv7I=;
 b=hXvvobgviQycnPlnstCObS5clhO2dGko8RRUivDQQvgUxg17iYpBPfgn1ZnKi+EbTB
 teC5ZBECRGaHHUPDmuMVL6RREvkVI4Plh050VKKc/AaWoBCfeUQrPCm1zshkkKMBtxUv
 We013BuQ7uHbvZBanVv+SXkJxi1G9F463QOTXqsZOpGb8OwTfoaiat27CR9NgY1irfsw
 BZ/bmkdIdxudPyv2q2ih8NpdTsxXf0x/SuOndQWHyPIkE/KUxepopYCVlH53RGveiKBJ
 nF55ax/28qB4X/Tc2iQNrg/QBV5tZN3fEmOqf7o+oKpOUVRMBcTP0tXGPk3/tkYxccV3
 MmPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEzAD3+orcGQvY+BWq3WGWW9aY6EvyRYuIpCZNTKqlYnb/2BtEfO2jqG+v+H8qcFa3Vt42hxPM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9DSxQn95Rsq5ZxHFsD/7yweF/Hn3K3QmQS5isfUwK68QuyqdvA
 mUv2ojOBp7hs8z9EfZ6HH72Oqhu31gkyyAvj9eM7EjjoROW3Te+eW98KzHiVXNg3ACg=
X-Gm-Gg: AZFdTZfXMNdOQ8fzX8stOI/keP7w4CXfei0LHNhG6q4rZQmAXuyyAaoKrFITuVFMVLh
 NrAvbAJTYJnGG909mkUcmGQhO/4ufs4Kl9KFuz0HRpEjjAqx6sJO3L3zlgN3KsLbtJGwHRqTHt0
 HeA4Qzu0ckJnRQ3ZCUvo9rpemVgAro6/hT6wdj+WeQaDi/Rnc5MPgVEpNRHv2+dlDe4psitULnv
 B0DV89pLjc+9zBj5yDBs1lwqfO+s6SQehRzy5Jj4IFVwmCdJVfgVLXtkRGDDmu3i//olwcXAG7p
 7FvipBJ8KzlFjAsYp8CyZ2k7gHJBUhkXnTnmcRNiFNb7LLxVacJkVN4r+XPBnAfdCQCj54hk+ym
 PgWThUxiwPPlSFnOeOTTrEC7yDjH6FBRwm0nddUTzR25CkyFFcSg+NOmQGGc1y2OFMDAso4QJBN
 2qlUk0FCCRDdr02e9wkNo36mHcXetnQcGVVfIVc8KMQE3HnoRwimpy/zojd9+yMiQabOBEG61lY
 rE9F1GitrXAhaKHOf0H5PK+o5Muo9kD1lGLUIfPOVqp5UpIbqI0PVKeDkOinFvLtUJMprGs5Vgu
 oSBDfBFKIXm43lEeFyiRiKZIAGXMH0sVW85ddeNI1kW6P/q9h9SsI+v35eNFo6WKpy/uYZ9MOWX
 JqVGrCDe+7KolkxkKC+faHy4JBPYSMKEG92sit3ODoLBjhypq7k+WFRMxzwvARzWXNfnlIB0d+L
 ELiFILFnQ+JInDNaULm//I56Ogj+ujCBU=
X-Received: by 2002:a05:6808:5389:b0:57f:daa:9b5c with SMTP id
 5614622812f47-57f93b4221bmr126227b6e.8.1796751998174; 
 Tue, 08 Dec 2026 09:46:38 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f1f664f91sm10693433b6e.5.2026.12.08.09.46.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 09:46:37 -0800 (PST)
Date: Tue, 8 Dec 2026 11:46:35 -0600
From: Tom Rini <trini@konsulko.com>
To: "Julien Panis (TI)" <jpanis@baylibre.com>
Cc: Stefan Roese <stefan.roese@mailbox.org>, Peng Fan <peng.fan@nxp.com>,
 u-boot@lists.u-boot-project.org, Judith Mendez <jm@ti.com>,
 Sebin Francis <sebin.francis@ti.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>
Subject: Re: [PATCH] phy: ti-pipe3: Fix parsing of syscon offset argument
Message-ID: <20261208174635.GQ3176972@bill-the-cat>
References: <20261208-ti-pipe3-phy-args-v1-1-3ab537f1c374@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="C2Q8fuJ1p3v2bkrI"
Content-Disposition: inline
In-Reply-To: <20261208-ti-pipe3-phy-args-v1-1-3ab537f1c374@baylibre.com>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--C2Q8fuJ1p3v2bkrI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 12:55:22PM +0100, Julien Panis (TI) wrote:

> Since commit 6184a9b10670 ("phy: ti-pipe3: Use device API for DT
> parsing"), get_reg() calls dev_read_phandle_with_args() with a NULL
> cells_name and a cell_count of 0. In that case cell_count is the fixed
> number of argument cells, so args_count is always 0 and the
> syscon-phy-power and syscon-pllreset properties are always rejected:
>=20
>   pipe3_phy phy@4400: syscon-phy-power: missing args
>   Failed to get PHY1 for usb@10000
>=20
> This breaks USB3 and SATA on DRA7/AM57xx boards.
>=20
> The binding has exactly one argument cell, the register offset in the
> syscon. Pass a cell_count of 1.
>=20
> Fixes: 6184a9b10670 ("phy: ti-pipe3: Use device API for DT parsing")
> Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>

Is this a problem before or after we switch to OF_UPSTREAM? I'm trying
to see if this belongs in v2027.01 or not, thanks!

--=20
Tom

--C2Q8fuJ1p3v2bkrI
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxhCcAAKCRAr4qD1Cr/k
Cr2eAP4q+pOT9LRW1Y/gY7sho/GwylkV21urRgoQDBZs3LQikgEAhNpUz+e7KCVL
8xyxdbrPIEZ7Nm55ix19mGYnShBq1wk=
=ja3R
-----END PGP SIGNATURE-----

--C2Q8fuJ1p3v2bkrI--
