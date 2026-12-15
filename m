Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301D6606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 23:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FO9firYo;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=XZ3tbuT7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC27540E74;
	Tue, 15 Dec 2026 23:35:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dm8GfIgB31rB; Tue, 15 Dec 2026 23:35:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EE53E40E22
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797377735;
	b=Y9df8Pg6hGrVRlA3g6CEOAwNmXjMXOB677+wVCvOnGNwPts11opr5towcPYHPdyIVUMu
	 IS2FkX7EPz0Rs03/1PiatOI67t4LDUu1r280cLaw9Dy39xJdy8rWrEXUQDhDRy9QZpj6e
	 RiCQt0VuK3wjHoC+ow127lB5jCCn58a7fLx8P7fgW5DDUbm4CE6TaextX1JEaaAVNKhkd
	 PkD3XyQCzcyv5E3XpikvUXuJ6oDmUi/7+4VzORA1XDlh8nt0rHG7S6E8H9vPdHWHYXDZC
	 SpsxxfWqj0XPTJM6X3wvVWM25arO877RnqGHkUYsWyyey/HD72K7/CmE54fk7dP4M4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797377735;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=IR4mAZt0zZexV0sWdLne4p6nrd5y2wNphBOrhgxE98E=;
	b=aO/dJUrGBDt/SJpxC1oVHVEphyaIf/H1L1/8NZHCT42m2e0/AkkdRfhOgKMLQuiFV53d
	 AmpYwpj76a8NiP6G/eXh2TZJoERX652MAYVdM+JGgjoR/JJsYRDamWX82AuiMcW8W9Zdl
	 dDcWeX+cUfplp0tW02on4lDHrF+6ZVZ+67qF8ONQpy2ZZiV+58fGKbM3QEmUhVbRWP8Ad
	 i48BMmK4W1SzOmumyhyhJ6lg555juRZuCWQd3XvzLk9fqSoyHQn2005mpw0DVSnDK5zqO
	 XBty2plyaJFDrg4LFHSIYBrtQN0kJDSyX5LMh8kdUKmoOG9t+DU1VcC2EArnsRw6DTg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797377735;
	bh=IR4mAZt0zZexV0sWdLne4p6nrd5y2wNphBOrhgxE98E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FO9firYoHX738PacW7vlUBGqDy7H1buORy7F8nOZgoJ3zpCKaUK7e0+PFMYmmLlL9
	 8iEXN5CsYlFmiRboM/sP+nNSE1i0/y+jkvsX173aLcqvq7ckdyYcQPynu0xmoFwIPv
	 Xrc63FDpGYgBxQAw162eA1NeFPakL2ffQlhULsdjOGM25c4Agr4J4fEFxNugf8ZbBp
	 XAI8k0xeSpnKlkWADGTESCEFwQAf9Yp/4mpCp9abNXTzkwkr57WNvfQqvl8+6uYgeI
	 feqyLGv+4qQ74RWXUkfiGLr24KK1kOQf0NQxIrUMba14FUcOLOuTzXrUNQYyLS7zLP
	 QlkmtWojxMNXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE53E40E22;
	Tue, 15 Dec 2026 23:35:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BB6F6372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 23:35:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ACB3C4066E
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 23:35:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lAPyVKVncC0R for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 23:35:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C1C2540664
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:32::9"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:32::9;
 helo=mail-oi2-x09.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=XZ3tbuT7
Received: from mail-oi2-x09.google.com (mail-oi2-x09.google.com
 [IPv6:2607:f8b0:4864:32::9])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C1C2540664
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 23:35:32 +0000 (UTC)
Received: by mail-oi2-x09.google.com with SMTP id
 5614622812f47-58050214aceso133087b6e.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797377731; x=1797982531;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IR4mAZt0zZexV0sWdLne4p6nrd5y2wNphBOrhgxE98E=;
 b=XZ3tbuT7xWQbL9I42nu/T+3xc858dk+D77kK9uXQpagOdb4FvXnh4KF3TD7FDNaq9h
 rgETLwGwNz+O7n8eVV8tq645zQHfsjzAuUtcO2PXAhmvUWu6a2vel2D5fJUq3JTI5G8Q
 vAdiLqTxILGK9Vjit7hVs2sLjz1IkXSyBocJ8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797377731; x=1797982531;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IR4mAZt0zZexV0sWdLne4p6nrd5y2wNphBOrhgxE98E=;
 b=AI8WUBSR9vAm5vNVFYZ7TmEHsvArjAT4cBqgum0oOB86IgWs2cFKibN1FQEd1AiAVH
 sb8V99eLe39rEYNRre2vp9rz6c7MbTjZzJ2/bGEuzYbO2nLHP92r1jzLLT40aktPE7XJ
 dHbRg1tZ2GjdzxQQy+YaPyl7WY7fjbmcWbOyVKLdZ/H+WMwmYrzAHK1shSIReiA8Zlse
 qwGlYgG9r69C1J8roXtF88pN/4z7Nx5EzMDlcX5fYAtlInMuR/xHvvbrbPOJnCyadX0C
 G1R+CHvwXC/d608dLqD7pB18rj/O0S0RiFo59vI+DtgAF0dnZ69iGAhBCaXyOE+imgKS
 b3eA==
X-Forwarded-Encrypted: i=1;
 AL+hErGYGqVoK+KqZu7B/fi5XBh/m7JxOjtSD3vnOlxL3sHLm91R+/QPFyEzCvQ3fSK1FtkepDLutfg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHnaK04TcjI0tCf9bj6oPPkQl3HWQEO8Gy9yqxdVhXTBfw7jqT4
 ePiExdBHSrxspxnjllJpWq/BDrygMXLAGaGaLIEdcDQTqWSGoB32aB4g3k7kpbtNv98=
X-Gm-Gg: AZFdTZcHtPsVfJ4ArQhJtYtfi7UGfebsNdbZLU+Aheo+IPQ+OHSnSN7LaNP70TbfowM
 y2/xkQImXkgi91CFKVv8G04c5zHJcvDcLlxBuAldBqlS14jLrLHD+YqtYfyOPKvpTR+TffNbkZU
 MWRsAImj5lvcg3X6hO0rw88ZvosB+fteaa2EhBUF2/ekPbXGEbACSs64PyvLgWM23SCslWRAfZ+
 54qm43D7HGJCWCi0z3pN1Iioppo5io7yDXAZQ6c7Px/23WSqhHRo3wI9DtmSdCfwgyFEjJeuTNa
 v0tZN7kpNX+csJVTZJux8nLeJERQUYMgL1xFNVoUcfXFzoF0HzFzEfSdHyEpn4mvS2nXZhLqXsX
 O5l/CP0h5+v+Hgok20qQYxXwx89UJRJFo3rimP77NeQT5Gpnael6EY3lO8pWaSC00kHFTyantpW
 FVzUFvlcUGxHBaMBI8CWlGAXQkdQdj1yOc6SRMXzbBvJWt/jftBkhCnMK78dTqG/3SNcSgx7NJY
 BJTTkRumast0gm9TltqwkxLk5ATmLolAMqfEJYFyXR0YDnB+dDsdCEnHd5aaaoGwvyNvik2U0Kh
 bL3Q/QokGYONX+EABdNTVeFDxUsgYELoNqXv5d5WWgaBL6il24BJVPu83jStzn9dBpsgUBmFq7k
 z3afSKOEH/e3N/QCST5/JvpUvW60aox95PMg8FgL3pG8XBDFJZdJVYnn2MDgp6y15ZzQaZ6GErp
 lCUevsTwSsHvRM0pUNr4Vyd3cjYYEAh375Ry4t3L7oE6n7QtmNKzPm
X-Received: by 2002:a05:6820:1ca7:b0:716:f261:d8c0 with SMTP id
 006d021491bc7-71ffb3f40e5mr256958eaf.2.1797377731177; 
 Tue, 15 Dec 2026 15:35:31 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa146602sm3115250eaf.1.2026.12.15.15.35.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:35:30 -0800 (PST)
Date: Tue, 15 Dec 2026 17:35:28 -0600
From: Tom Rini <trini@konsulko.com>
To: Teng Wu <gigadevice2025@gmail.com>, Stefan Roese <stefan.roese@mailbox.org>
Cc: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org, teng.wu@gigadevice.com
Subject: Re: [PATCH] mtd: spi-nor: gigadevice: Add support for GD25/GD55
 series flashes
Message-ID: <20261215233528.GA604801@bill-the-cat>
References: <c03010a7d5ab426f875a75ae23c586cd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="Vsk4ATb9jSMBs4Eb"
Content-Disposition: inline
In-Reply-To: <c03010a7d5ab426f875a75ae23c586cd@gmail.com>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Vsk4ATb9jSMBs4Eb
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 04:46:55PM +0800, Teng Wu wrote:

> Add flash_info entries for the following GigaDevice GD25/GD55 series
> SPI NOR flashes:
>=20
>   - gd25b512mf  (64 MiB,  3.3V, 0xc8401a)
>   - gd55b01gf   (128 MiB, 3.3V, 0xc8401b)
>   - gd55b02gf   (256 MiB, 3.3V, 0xc8401c)
>   - gd55f01gf   (128 MiB, 3.3V, 0xc8431b)
>   - gd25lb512mf (64 MiB,  1.8V, 0xc8601a)
>   - gd55lb01gf  (128 MiB, 1.8V, 0xc8601b)
>   - gd55lf01gf  (128 MiB, 1.8V, 0xc8631b)
>=20
> Also enable SPI_NOR_HAS_LOCK on the existing gd55lb02gf (0xc8601c)
> entry for consistency with the rest of the family.
>=20
> Link: https://github.com/WT-886/DATASHEET
> Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
> ---
>=20
> Tested on ASPEED AST2700 EVB (U-Boot 2027.01-rc3, aspeed_spi_smc):
> verified sf probe, sf update, and SPI boot across the GD25/GD55F series
> (e.g. gd25b512mf, gd55b01gf, gd55b02gf, gd55f01gf, gd55lb02gf,
> gd55lf01gf).
>=20
> Corresponding Linux SPI NOR patch series:
> https://lore.kernel.org/linux-mtd/6377b02c698e42e9b1ffcb92d4d4b367@gmail.=
com/
>=20
>  drivers/mtd/spi/gigadevice.c | 37 +++++++++++++++++++++++++++++++++++-
>  1 file changed, 36 insertions(+), 1 deletion(-)

So this makes gardena-smart-gateway-mt7688 too large to link. Any ideas
Stefan? Thanks.

--=20
Tom

--Vsk4ATb9jSMBs4Eb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayHOvAAKCRAr4qD1Cr/k
CoCNAQD/IM4OEzSz4jlLxR/bAgLlcQtQwUaAkfSIkABpnIOvhQD/YY8+524FWcdB
y7d1hAPHDDc2eu1it4c2A7wUlu34CQo=
=xgrF
-----END PGP SIGNATURE-----

--Vsk4ATb9jSMBs4Eb--
