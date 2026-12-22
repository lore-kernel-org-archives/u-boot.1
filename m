Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA81606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 16:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YnVSvuF1;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=YzfkG4vZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3775D40685;
	Tue, 22 Dec 2026 16:00:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Lut-gbpqN1T; Tue, 22 Dec 2026 16:00:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 71E7340687
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797955229;
	b=XDBepXN67B9iieil+e97gzb20NKCnXZq7OI4QHsiE514eK+o1lnHPElzwgJ7o86aZb9k
	 Azk4WrSGdPBikZqcswt60upF/nlgJBIGVel3FEPMA61PafCaJjofj2cVeQI4Albcn6Fwk
	 c6hXmKZPFt/7vpoNLn7f8dnPWKBpLBhkAwSvubr+1l+s0+U58e4ASabVDDbx3/zVXLRVX
	 4Gm4hqKLLMqG6FIAP55XoH5YGB63FLherp6tOMZ7bUVwDAmb0un7kDL4L1HOZRtFh14VN
	 a62c3/Uln1jJglA2+Dmy0xGsfaiAfUX/HWBWRBf6yHlVIv7OnUTtCqdkZylgKiAdPFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955229;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+QqCfsfVsnx/CTWrexV4+K3XExO412T6nVgiDK6t38g=;
	b=QkC5yvIT0++4XNLuWW/qQ/LPQho1jwEbSPPAjQCpASy1f9VLyVfsjMzWy7NUrQYs38BX
	 9LmuYKgHim5YF3N/dBBmrTBP/lELWZp4fmBKWMTOnPJOqlrDwRr56MJQLfFP5WVfhNubZ
	 imsTw0fVMaWAiaMgyaMrvMiogM5eCBTaThWR5oDaCA/tRrfZwxPPszE7Trr9PbE0BrNc4
	 YS6VZ5Vt5cfsUFsVZOEfmxIR8+Vm1LxiZ+IZ6WYcf5u4kXNkzXPveIkVKgi9McZEdvetx
	 J+njpy1W/JO7iy58TeZDk1VJP1j7PFqgDuIP+J98FIdAWaoIOiGIpQbXmulMulObC3w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797955229;
	bh=+QqCfsfVsnx/CTWrexV4+K3XExO412T6nVgiDK6t38g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YnVSvuF1EZG2rQa/c3pVIJ5RKX9201wcIYey9MGzoABzB2A15OVixFPCba1lTDJkR
	 GkTdUIYwQITALuB+PQWKXO7mntIinYQW1g+4CeRUG986GuuGMjLpTWEBDncf51S0bI
	 HsOULiOi/3hHy9bxZrPzTd1ho2uDIlyGwdfLcdU/5aR64O0ZWR0rTjpMGDsSYIR8uu
	 pcicTx91/U6UzT+NqeDnS11I9+JpfsAuq0ma+aF1bzL1hAw4X4jCudxqat4aPk2gxK
	 q4l7OrqlM5qHtEAn3XdP9R8dUdIZBp+DsTp+7CNcYinnVhwh85AOkZiyFHVvUMrYWI
	 acsxjCqTJgkAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 71E7340687;
	Tue, 22 Dec 2026 16:00:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C9FE1105
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 16:00:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BB64D80DB1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 16:00:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wm_yybBArZ-z for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 16:00:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AD9E680998
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::30; helo=mail-oa1-x30.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=YzfkG4vZ
Received: from mail-oa1-x30.google.com (mail-oa1-x30.google.com
 [IPv6:2001:4860:4864:20::30])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AD9E680998
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 16:00:27 +0000 (UTC)
Received: by mail-oa1-x30.google.com with SMTP id
 586e51a60fabf-49429181ce9so526299fac.0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797955226; x=1798560026;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+QqCfsfVsnx/CTWrexV4+K3XExO412T6nVgiDK6t38g=;
 b=YzfkG4vZCWosRwic14KSsfGtqo0qcMPjbFu7wxwWM8gqKfRgLVY5/TmBGtfebGXbe8
 7RfyBsfYNug1ozFqPc9BETQnT+vFnr0CWpvsZ/SJE2IWO3Xhfg4SeLEqJzNcYZtl+49+
 4Gp5nZzgaA1OOqzJdD8q/ZaiI8Wyrbx9+zQm8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797955226; x=1798560026;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+QqCfsfVsnx/CTWrexV4+K3XExO412T6nVgiDK6t38g=;
 b=dvAYv09ky2WK6adgC0kYzRSEscOx6Ibj7sRY0eG0uLvqlN/JRKi8lukmOuawvXpy0a
 AIJYE0htTz+VMULx/kK9+H0MiLmhm3TMb9scDHpyi54rWKmc3DZNv5HrSi17vTQzohko
 ogPOHEm6+43XR48HLGeL7NHGbUkIPdi6OiaIGavN/WbLDO5LCCWiYkSRNUsz72ayWyrz
 jYNd1LJ4qpRinOmlqa9wwLkcTZRUeUdIbsJzPqbus6W0SnTy4YtNLTngcOyBA0qNaQy4
 kinnqCp704E9mKaFHNSQK7jrZIThtFEw5ErmnCkPaGyQDWGdlbz395rxE6GktzPl8bli
 Y0jQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG1m3ee052jib1nOHkrsYKyo9V+SbhR9oNkFe9qORfZWClE+qGYn7iVeIsUZjBRmpx0WxE1Q6c=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGon6CCkpnetAaWQkc7VkH52FmaBGCSxj5CHGIWGwwrqYZQzUWw
 7XXMXZCQfGgAFC0SKhm9PCvW8w+I8CFfSM6a+1gNLMCNA12Tq17lPmYykyNOOx/MvRs=
X-Gm-Gg: AZFdTZf/TXfnFszVfkGf50jw7JnwKsRKsoUAN9G+wPxpvlD0ZlcQOseJZtmrGyCu8gd
 Da984FErsKh/NTDWWn/NebqtOmsJTFV8FhRpApl2QTDrZTdDvyeiNx12DNOIzniiw1xemuIMTRy
 KiEGeqevnfGDUnAI0vye5NKHyFB+zA2v2QQ+DBwMeOlsqkkX7NKb4n+XFOCKs6eG6ese5+5ZzWF
 W+3Scqhn1tyAUMTdJNei1Pj4QzbDew3YMCGOPIlCn+sg27xwUruEY3aWSd9IBHSeCYZ3ftUN5mQ
 JmSAaXbn/jKUROEbcc28JyEnwJ9TLNjM5AaVnKF42ixoV5M6ycSX58XyoLROJ1yepJlLIlO2do1
 +/jds80clZMS0u+ec4+mVEo4cP9Nds+XVAemhASP4yQaNjtUg627FlyU9Db2LHodr4J6XBFsw5b
 Il2ZtDhfnA8MJNm/bskuXQ2SnqoYqu9ZbVpuOOO1p3rhysX6mO7HSGy8RvK8yZBVLMEMMLUrqd/
 YnU8Nacnf5+UiD9LvyzklLyA4YtRY0zekMtlhHKXhsmcgMa1e8wOtBLUObQQa/WbClhftZNPXzO
 b64BYonC0xO2oCzo2zhCarrAol8lAfthFZuetUHHxIODMucaF5/63RkakXTSrYGH6aQDFUsvtVS
 4R5utfbpoowx9S0GMbmNpqq3Ckp4PxpNyXHYj7fxlIE5nAcSuXEB4zPK2417mPGhyt8p85dps/f
 p6n2PhP0tKqP6YL/Gl6zbeFhg2D7TmbMhk9cNGv1EnEhI3/OI0jXOD960bM4eU5+JT/STlGaWp3
 g==
X-Received: by 2002:a05:6808:350b:b0:588:9171:c766 with SMTP id
 5614622812f47-589a31470b9mr2176075b6e.28.1797955226402; 
 Tue, 22 Dec 2026 08:00:26 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58565cad355sm7029738b6e.5.2026.12.22.08.00.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:00:25 -0800 (PST)
Date: Tue, 22 Dec 2026 10:00:23 -0600
From: Tom Rini <trini@konsulko.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org,
 Naveen Mamindlapalli <naveenm@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Bharat Bhushan <bbhushan2@marvell.com>,
 Suneel Garapati <sgarapati@marvell.com>,
 George Cherian <gcherian@marvell.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Paul Cercueil <paul.cercueil@bootlin.com>,
 thomas.richard@bootlin.com, gregory.clement@bootlin.com
Subject: Re: [PATCH] mtd: spi-nor: macronix: add mx25um51245g
Message-ID: <20261222160023.GC7757@bill-the-cat>
References: <20261222141512.1520740-1-maxime.chevallier@bootlin.com>
 <87mrpx75o1.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="yDNZRjNBNzAnFarW"
Content-Disposition: inline
In-Reply-To: <87mrpx75o1.fsf@bootlin.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--yDNZRjNBNzAnFarW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 03:26:22PM +0100, Miquel Raynal wrote:
> On 22/12/2026 at 15:15:11 +01, Maxime Chevallier <maxime.chevallier@bootl=
in.com> wrote:
>=20
> > Add support for the mx25um51245g Macronix flash, a Octal SPI NOR flash
> > with 64MiB of storage. It's the same family as the mx25uw51245g already
> > supported.
> >
> > This was tested on Marvell CN10K CRB, however the controller doesn't
> > support DTR here, so this capability only comes from what the datasheet
> > says.
> >
> > Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
> > Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
> > Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
> > Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
> > Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > ---
> >  drivers/mtd/spi/macronix.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/drivers/mtd/spi/macronix.c b/drivers/mtd/spi/macronix.c
> > index 9ca55fc4f99..3676399f47f 100644
> > --- a/drivers/mtd/spi/macronix.c
> > +++ b/drivers/mtd/spi/macronix.c
> > @@ -48,6 +48,7 @@ static const struct flash_info macronix_nor_parts[] =
=3D {
> >  	{ INFO("mx66uw2g345g",   0xc2843c, 0, 64 * 1024, 4096, SECT_4K | SPI_=
NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
> >  	{ INFO("mx66um1g45g",    0xc2803b, 0, 64 * 1024, 2048, SECT_4K | SPI_=
NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
> >  	{ INFO("mx66uw1g45g",    0xc2813b, 0, 64 * 1024, 2048, SECT_4K | SPI_=
NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
> > +	{ INFO("mx25um51245g",   0xc2803a, 0, 64 * 1024, 1024, SECT_4K | SPI_=
NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
> >  	{ INFO("mx25uw51245g",   0xc2813a, 0, 64 * 1024, 1024, SECT_4K | SPI_=
NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
> >  	{ INFO("mx25uw51345g",   0xc2843a, 0, 64 * 1024, 1024, SECT_4K | SPI_=
NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
> >  	{ INFO("mx25um25645g",   0xc28039, 0, 64 * 1024, 512, SECT_4K | SPI_N=
OR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
>=20
> Soon (once Bastien's work will land) this won't be needed, but for now
> it is, so:
>=20
> Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

On that note, I think I'd rather see further review / testing of that
series, so it can be in v2027.04 instead?

--=20
Tom

--yDNZRjNBNzAnFarW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayqekwAKCRAr4qD1Cr/k
CpGrAP4ydQLOFVlB7dQYUJRteFdxz8HzdaMZOQMcaPs7XHcuGQD9HwDSdId/B+tQ
6tBgWaUZZq7K3ksh6dFJK1INdid1NAQ=
=tSE+
-----END PGP SIGNATURE-----

--yDNZRjNBNzAnFarW--
