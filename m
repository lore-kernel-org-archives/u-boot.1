Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95150606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 16:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BTPtPaCO;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=RYSBSFZy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D6F5605F7;
	Sat,  2 Jan 2027 16:52:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l51KOlx5iBNo; Sat,  2 Jan 2027 16:52:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A071A605E3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798908776;
	b=Jt1H8u3XISVkBO3DV/dvyCPZbrR7GtqrQ6fQkR+XrFXH35/rBdfZEM0LLPo/NgA2lYpI
	 VW41Ao3WIwKrC/xkz+g40zlFUqBsoIP9abb7IushKnbzT/xejeWfSHB2XKzLztAFBvEQW
	 BlKO4ebabcLHrnAqJf40HV6zrych3zz0sW9654INy/hh0iFJZce3eQBVqCkvZ2a2V8PU4
	 tQ2UB2Cml+lfbClAMEeJZ8Cu58sTVF9HRn+BRp49jH97l4GdFVgbcjWGBvPJDkrFta/bX
	 Jq9OAzcBR0/idcqbG0eRETD/34RchXZme7gvzxzlL69895cyfs5Hwrv65SFBGiFQVOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798908776;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=nWBSinshGGDJsuYyQpc9PLolFN1c1C4CIc1XrY8Wllo=;
	b=Vx5yua1FnXmpzhClgL1zut1RVuhvavMr08edd1mpB2u4Ik8zNc+Sv28SH3xjMjKaRLn9
	 AItLW3t+0m0M+RuMG8IfP0ME/1S5AVY6KOTDp2X8TP9OxK+FKyc/J66T5IRldv4w2wxhZ
	 WqyYNVVdFyxvcrExH7oImgUOiu8sTSL1eYISgJ5EbHDE8e44HjUQG6cQygOIaYYKWxPn3
	 luwOmojj085EuyKeTKPzFJqCKBaAoAmWP2sAsKmJCsE8F9kYIzKUbL66pX6u5PqUJUkqE
	 VThMOhTPtsVUhxlp9W3MTvKwYOP+ZFreAmOYPPv+PuWQ6yDMvuzMgGaUZgSemyCJnmw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=RYSBSFZy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798908776;
	bh=nWBSinshGGDJsuYyQpc9PLolFN1c1C4CIc1XrY8Wllo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BTPtPaCOJaVKUdntDJa6GrbkxxfdPWAgtuVEpsi17fbOxjkv3nnBX6uckKCWCco/5
	 aunO+JB00Otan/0ZtW1qcJ4bDM3WNVkaddT74bZUC45f9qFxAy8e3XDbrPbtQpN6DR
	 bnfNEeN1IN62GhbVaeqS7ll+ynnsfC2mjmNiy2ymN81QwmMsH/dJi66TVfhwMysmP9
	 LHtYxbeTpxB5mstCGq/bN1uVGQtZeOK5vV744moOtG17rCZPI4SCvcA1l4lGqc+Nkw
	 P/d3Bn3fDp+1fX1uaCpQD8emThehUY6jltcRFKouiiU9HxBkJvQDtKNUYksH1wdch9
	 jxxnKU+BV4kCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A071A605E3;
	Sat,  2 Jan 2027 16:52:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D6AD9D5D
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 16:52:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BC7C8605E3
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 16:52:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gNQi32hD-8Uq for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 16:52:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 10019605E0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=RYSBSFZy
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 10019605E0
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 16:52:53 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-70059e4dab6so4878108eaf.3
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 08:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798908773; x=1799513573;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nWBSinshGGDJsuYyQpc9PLolFN1c1C4CIc1XrY8Wllo=;
 b=RYSBSFZyFFaAClduGVhvw9XSTMK+BKLqwKY4F7wq2lluurMtTblL+pE8ov1/SLoNqz
 yLbCTza4blENuqJpYm7wj/g70KtgvEa6swYjgzrtwPhUVGP2CdeIZBCisfFBZmnkNb/A
 ogFelWyR8mCgC0Pzu+sVlk00N3O63eZzqDY8Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798908773; x=1799513573;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nWBSinshGGDJsuYyQpc9PLolFN1c1C4CIc1XrY8Wllo=;
 b=F85qinReuCxjxNQNFeBQS382WJHLhOS7hQ1i71E+hBbstAOutB54WjtgaHFo+oF+AU
 uM7cQxtXbx0W9pOLvkiWGNo0ho7/TsFNU++VxmNM1DHxYLS41k9bD5OjTIP+pedNCVE2
 Ya7Q2TtkUltK0wJM8/+RO7y/K5WdA3z1aAVnBFkDtNe80SqU71AMnESqv/uYVegReHE1
 nBzAxqpyKa9Yf4gRCQB6KBsuUzw4z2RSxBfzo0UpmEW2sbD3oqRQ9tv8YeMgZmVt2aDp
 9uIV2Ie56LBWuJVLQ3dRAYJ2xPIMty9JmAaUmYJpNj4XyFzBGV2wRDogSmJlxihtafNV
 dDhQ==
X-Gm-Message-State: AB4q+uFUIydgppxftj+1AxuPXOSN/97JrUn93ZQZaO5CIwoMeMwDQvJE
 smIzSxOrTCOmOBuIl+2+E4j+wau46mJ07+JoZa2fspTz4kcfEe6H3agK3vDTHiZHSkw=
X-Gm-Gg: AZFdTZd2SXMJDnl+MwS1GAuNmEH4dfShzGMJwGpty8sQxyT8YwmwXPZxi0HEos6ZfA6
 JVJkTj1DWH7DtRS7vqo4YXaSrGhil0juKTRfjdfuLUNabm4jnPve1OaBhKTkenmYq9VipMAvl/3
 W9WhZKYZbJP2lvFq6f+Zhzc49Ky59XXIP099/sgqE45H9OtNWtCaPeQHWku0YmdqoE4nKoftk46
 ScubxeXZstFyFMgyoA9wi6MhDvj9KUKsHayPJTEBZrhsp1RMrjvz+0fWYD0FBrqNkCSeobZUU00
 oxLPMYCZPt/NKjeCgb4tPJXiq/13OE8NTvXPnfUBibyK0gwc4pqcHfzHRZKvuI8Qh8C32XSte9w
 ZcX8l3EQel11V1CU7BbxC3naWsnwL3UCzTmiHcfMWO9Nf9qYlw/HGOKocOw+u3lVvDs8jiZZVwc
 M/r4rpTqMKFzXATfz1/G1Yzi02Nz0OjssRWRVNTQTjXOtBbMgvsLswUYGvRU8nRKvwoL8nZDqZB
 NTRuHYQyvnyVqYk5JeQIuanc0OQwZr6BlPcHnRbHtuLNyWq7CIM0C1dyHCK/WhQVx0diQivZqbv
 Ty2F0jM9Mfaf4jpZjG1b+Z2Csnfl2PNcZQTGGw1ZJXeNCOSMbHT8qB4dH6Hx+8gu0jG+gfO3Gfc
 szzUHwqf7RM9Ikam3LB0MBOO/vA1GRv5Hvyfbg8FYo1gU4PR/cJ3QgZlBUcNvCuIGqvOYSMJIUs
 I9ENNiM8bqR8eaIO+WltOyaZw/ERh11ACHMSw6PjOQDn9Cqb9Ogyo=
X-Received: by 2002:a05:6820:81d1:b0:76b:cf45:ae72 with SMTP id
 006d021491bc7-76bcf45b01fmr863732eaf.56.1798908772940; 
 Sat, 02 Jan 2027 08:52:52 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e683e6f57sm32240681eaf.6.2027.01.02.08.52.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 08:52:52 -0800 (PST)
Date: Sat, 2 Jan 2027 10:52:49 -0600
From: Tom Rini <trini@konsulko.com>
To: Daoen Zeng <daoen.zeng@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Raymond Mao <raymondmaoca@gmail.com>
Subject: Re: [PATCH] lib: Kconfig: Add the missing TPL_MD5 option
Message-ID: <20270102165249.GA7757@bill-the-cat>
References: <20270102143238.64914-1-daoen.zeng@gmail.com>
 <20270102153902.GZ7757@bill-the-cat>
 <20270102155000.77938-1-daoen.zeng@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="ICtVzw1gGJD9MNCt"
Content-Disposition: inline
In-Reply-To: <20270102155000.77938-1-daoen.zeng@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--ICtVzw1gGJD9MNCt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Jan 02, 2027 at 11:50:00PM +0800, Daoen Zeng wrote:
> Hi Tom,
>=20
> On Sat, Jan 2, 2027, Tom Rini wrote:
> > Do you have another use case for this? The VPL code is going to be
> > removed soon, and not all symbols are supposed to have all permutations
> > of TPL/SPL/VPL defined, but rather only when needed. Thanks.
>=20
> Yes, I'm working on U-Boot support for the ArtInChip D213ECV, a
> RISC-V SoC, which I plan to submit upstream.
>=20
> On this platform, TPL initializes DRAM and loads SPL from SPI NAND.
> The vendor boot image format includes an MD5 checksum, which TPL
> verifies before transferring control to SPL. This requires md5_wd()
> to be available in TPL.
>=20
> I used sandbox_vpl_defconfig only to reproduce the Kconfig issue
> with an existing upstream configuration.
>=20
> Would you prefer that I include this patch in the upcoming ArtInChip
> support series?

This is fine then, thanks for explaining.

--=20
Tom

--ICtVzw1gGJD9MNCt
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCazkrWgAKCRAr4qD1Cr/k
CpAEAP49LcjVpsYtK30u7NBCTdDenxs2PFDOKs5wG/X/Pfz+rgD+JzyQe5pDcQlV
eI0AV33Kk24bOkhHDEsTLAd/eGCDPgI=
=dvcQ
-----END PGP SIGNATURE-----

--ICtVzw1gGJD9MNCt--
