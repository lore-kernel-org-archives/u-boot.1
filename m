Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF91606A32F
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GlRW2wNY;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=DTjoykiD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0B91082267;
	Thu, 17 Dec 2026 22:54:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V3wWtrIhacYv; Thu, 17 Dec 2026 22:54:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5BFCE82243
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797548084;
	b=auNrGbSPJhzx6oeo42VDxAkgORJf/27+fW6lDJEIBYd+455RCdkogu7pLmyUQGkYP/jm
	 UDm9aCxELXT9u2ulHiOnnbLBdA+hZyGnLuGW3mCeftXqDLwL7a9cnVA3St1ONm4ogdbQ5
	 uv6w9vS516+vFyfQNk2ZOpaXPNC7HqjyX9CrBpGLmTocoVnBDmyjTLm2p8CHkn/72tm0P
	 laJFYn9z6e8gYZN8VRIm9imAp8AZ+B46YoUrfSLKaCHp3uCiWMeCoaCBm+04SkX+f+510
	 g+uGEqTfiTfGyKhlIwLXddmSEtGEGmcI3mZPQr+kVv95R/mf8kGgAFFi/CpAmGBSKLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797548084;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=CvJHhtelOdkXFTwUWxZwG6jtfOjEsMuz9Bjh15UhU4k=;
	b=JZX+4MtH3LHyhSnuODxT8eflPKRUW+mynrVaofYsJorae53XtTXRo859jGVk12PBh95l
	 cnYjzwl/w96eYhxwO1fc+SnFX1sz+eJeXvCej8jg2ucU3NHo3wC176/1PJ78Ll4wdzRnp
	 VIVTGXwpNbcioElA6/YcGWOJivU4JDUn7d0vNedB5lIzL32kkWcIa2/LtVGTICE2ytysp
	 Xbb5H7X4pCIZS4G7V32xyYFHeD7Y7JEtDyqgW1A0AQvY+5p3TuWy67ldAclDAa2trUU1j
	 sQr1QSsTsjWXxvuqes/FB7rULExWVbMtN3E5i7F11ujuo2Zv6AkNoc2iLS38u7v4Suw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=DTjoykiD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797548084;
	bh=CvJHhtelOdkXFTwUWxZwG6jtfOjEsMuz9Bjh15UhU4k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GlRW2wNYvsSSt7qLnMxy2YVhFQVuEXIGULSV3zFOg4g4suqOMCJX6qi2eGnPKfvme
	 q2RlsL4KEDidXcdwVPP1+fI9l8CWaVn1j7JkRQyFVoV312Q2EwaJUv4iPxoBb2d0Od
	 UHvI8ZSNfYVaoUY/adUVV3obfgOEu8BnIaNbw01fOAptBX5mlXISU3pJ2n5ziN7Hkx
	 sKMXIVCFB9LF0kIJh+9FJkvIdLFK8WchIcnsTfhl4LMPYdAZ6yYmvPUvG3aMvOosti
	 5pndb5NG71iT1j3h1S/Y2JziK2APnkwAm8cjqVfQSji6z6o+y9MwNcYDNdXxtbPtJk
	 knBo7Lx96sC2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5BFCE82243;
	Thu, 17 Dec 2026 22:54:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1FBC22A8
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:54:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0585F82243
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:54:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f5XNxdMGxg4A for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:54:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EB1888212F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=DTjoykiD
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EB1888212F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:54:40 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-8643e92736eso781426a34.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797548080; x=1798152880;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CvJHhtelOdkXFTwUWxZwG6jtfOjEsMuz9Bjh15UhU4k=;
 b=DTjoykiDDsSg7dS7xaKjXxRerBikayPZSxjK5M4ryShTKQrg7DdbdqDh8ic0DmP5g6
 QCmJckyEeWJktThaPZFGlvR7dZMcTYeRxYorhTMSG0AyEt8PchpMwBvfsmZ843LLtY+9
 Yu66dmhano5QkLs1/zc2VTzW55Ict3eFmUT6A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797548080; x=1798152880;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CvJHhtelOdkXFTwUWxZwG6jtfOjEsMuz9Bjh15UhU4k=;
 b=KoHomk8/yYiJMaw/bhaNvgzKOMw/12IJD3oeyx4FY0Wk7kvYNbP2KtdagEiNJFm/G/
 PQcCXI0koBdxOsvjnpXVLaSzNu8PPjY54rvLCWkM5FeUsz+TAiesqQd1KOdPkX/xH1Cv
 RnmoktbHwHvLQ7DRQKbrSCvzCeE+wGPuyTcR3DEN26DYJnG8etL6MrdDgkjhv0D48twh
 5wo0/1V0/yol2rrFrzOYWalNHe+sRIQZQ98dPTqj3ERRzgw5z3Qkxjkn2kn3+sykebkF
 dV5ZiHc0PVZOiQ5d19yDk9G4krt+CeQwuxZ2xVu/LQbtOw0Db3jcb4RJm78uiSqxKY9B
 MkJw==
X-Gm-Message-State: AB4q+uFCWcWnh/hm+NeV5bDpv1OOohxsdoM8x9iGM56Oxo69bJtaxkwe
 FYFZ98zWwKkguc8Fse7K/jcLUbQm0MZSUoUgeB2rnSI3otemn2ZqltxSZYcce8oAn90=
X-Gm-Gg: AZFdTZc303pe9AM9L8Kfe+zCj927yml0LNKpIuPUIfm1swCuOrcaoF8UUY3lWI669Fj
 8XSHkopXI7Pm/lp6JopHrwJDs3EfFW2y2IKcu5lM5C7q8Ern5OE6wNiePSnP4H2BYYnyFM7uj8F
 swEy9WrPRmimfcBQOui7qpQ0fs7Mvat3poZpExhU9uqzSuSrlU2jwTJZ9hDNdRji4VIsirkcYWP
 nuAU4taIEK3ugB8+QRQ5ibCx1BDXjglcLBx5M3sXKuurGq82V3fKqpOC3nZcUbTUHqXau3MH47M
 gUUCR7pwyZuJBwAtQvXdDgdOXg/Iu1wKcj4taWNb/zidR8t1fW5SEEmrITE4fW/KU93qAsiWtQ7
 jR1/J4pFMTz9/QCiqbbECbZIIJhUQYxi94kbUazhJazp9pGXuLq7qlk0cCPVBSGwwn3M17ejkfP
 k3hOH3QpWpX/20EvD4swqjzOAZg+PwL2lJkt22xfBrphd2j9JMIBSG/LIaYGr7Mglfr3W/0VbrR
 iK7qaXhKmahvg2wTf0oTB5sWcYPPfXjECaASY2B51By8sXor3Ad60eSFiwvCQeBTMUbQfp11UWH
 08zx378ZBIcs31rJBnd60lJ0nekjoUy9BeRtJioSlRiavKapWxwKubB8r9dHY3lMh0cvkM/gx81
 DGLh8/Z/S/H9S2r8VBhJJv9epuDMtKLIYKfd+VG9OsCqE+0+T4ZtZupFzYAfpt2yk5mCXuhpphm
 I9Lwltpi40t3HPakhlzGCkknjBF1+9yLTa13DnE5i8W/yGyiwjC7x3Tq09DjGkFNZGwIt0/eDwZ
 g==
X-Received: by 2002:a05:6830:440c:b0:864:4c2b:1439 with SMTP id
 46e09a7af769-86630503ad4mr2753878a34.27.1797548079919; 
 Thu, 17 Dec 2026 14:54:39 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865920d84f2sm9796592a34.2.2026.12.17.14.54.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:54:39 -0800 (PST)
Date: Thu, 17 Dec 2026 16:54:37 -0600
From: Tom Rini <trini@konsulko.com>
To: phodina <petr.hodina@protonmail.com>
Cc: u-boot@lists.u-boot-project.org,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Alexander Martinz <amartinz@shiftphones.com>,
 Guido =?iso-8859-1?Q?G=FCnther?= <agx@sigxcpu.org>,
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>
Subject: Re: [PATCH v2 00/18] expo: Add menu section headers, wrap-around and
 colour control
Message-ID: <20261217225437.GJ3263933@bill-the-cat>
References: <20261215-b4-expo-colours-v2-0-1e92e78a87d6@protonmail.com>
 <20261216163804.GX3263933@bill-the-cat>
 <UXFXl6ddjBeUoWMjVFJcJJjU5PxVmxV9X9vS-dL0jxMPVEd6KAyrHHjVMhRp8oJzO87-t_btDERqAenMcY2guzCHS3PLuOPIq-lAJSani6w=@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="kzJQyf0rpftZTQEO"
Content-Disposition: inline
In-Reply-To: <UXFXl6ddjBeUoWMjVFJcJJjU5PxVmxV9X9vS-dL0jxMPVEd6KAyrHHjVMhRp8oJzO87-t_btDERqAenMcY2guzCHS3PLuOPIq-lAJSani6w=@protonmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--kzJQyf0rpftZTQEO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 10:16:23PM +0000, phodina wrote:
>=20
>=20
>=20
>=20
> On Wednesday, December 16th, 2026 at 5:38 PM, Tom Rini <trini@konsulko.co=
m> wrote:
>=20
> =20
> > Thanks for the series. Would you be interested in being the listed
> > maintainer for the expo code, now that Simon Glass is no longer part of
> > the project?
> >=20
> > --=20
> > Tom
> >=20
>=20
> Hi Tom,
>=20
> yes, I'd be interested in being listed as maintainer for the expo code.

Thanks! Please send a patch for it.

--=20
Tom

--kzJQyf0rpftZTQEO
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayRoKQAKCRAr4qD1Cr/k
CoF6AQD0qo2FfdPRoO7brHMj2CryEQmWguKoXl1QEjWIMpmNxAD/RZOYT71AKRFY
1Wk/xp5I4wnomCB5Stq9p7mmP9LAFAE=
=3cfW
-----END PGP SIGNATURE-----

--kzJQyf0rpftZTQEO--
