Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE407606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 14:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=D9X8MtpS;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=R4FojZb6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 38ABE406E3;
	Mon, 14 Dec 2026 14:38:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bkdRkHeymZ95; Mon, 14 Dec 2026 14:38:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2A08140689
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797259114;
	b=Us0g3653i7zb1xIDjLxFf28rHkgmIesPO4HcW5Xetkx+RTAoGxs67d2eYpGO7hUEm3nH
	 2c1LoHOEEsS22nMAdXpe7eatWWO0ZATgOjMy5cGLCFHhZq8Dd8wfHQLCQrxhwTBRh3glV
	 6iq/gj4kgWylYTEu9mmF/4x7EcF/GtoEwJAYU5iY8bIZVXnTHDBzgtCXdUMMgxP+M80/G
	 tIIln05yDWVD3fDRJ/xUt3AP/KaYiBUykmxIoYZ9Z+wcWGj+uej9Na54wMrZbdNj0eHvu
	 3COP7lK6F9BWTqZSimtL3ACzlz8jN0BZLmC1tu7A468tD2VDZENDBzIzAQ/FUvCeUGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797259114;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Pq7xPeP+D0jPwNAdy4PUFjEhJTF3oC6Wg37+uLeBCqs=;
	b=M1hTMk7C4OmgukZpFbiOTFMsCAN3tigd8TUL2LD/+GGwPR2EuK/SSt0Y4T+Dvr1/x6nL
	 Ovf5TvWoXESEF25AYzDGX9mz0I9WxYyry5C2DWosUZgOqdQRfS8/rnGJjlPglURr5NkZe
	 Z+KMlbIXvTSSa0kQKn2peyiC0apCSZB/X0ThGEZCB215EQL1kQARfLm/sFZohx3a+BwRc
	 UYnECvhcNtIfDsYN9rXqOSeAgb1qzS1XJc28Vp2FWpBE2ZccO/JCG/ZLKLtKqrST28CLR
	 sG5/9f1aP3TVn15cIg/qse5sz+6NvXTUVQDYSfHbkgZlEYEXk7rQiaOLja2XPKy4Grw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=R4FojZb6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797259114;
	bh=Pq7xPeP+D0jPwNAdy4PUFjEhJTF3oC6Wg37+uLeBCqs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D9X8MtpSQL+SUiVDw0BBkUKmxmAaNR66HP6PuQnj18CsG4ywMFWxPlTGBns6NaDcN
	 E1KU3ZS2VxbjMRHAQcjVFNHMP/grEL83x8vke5+jUCMfi9rgOqbNF896kdCSX7TuEK
	 Ay/0Pc0sEJjt+x110MUy/QTa7PJl2xDSy/VD5Ffb8HV77WN7FzJrccvez+hHrhm282
	 xOmjAXbGVCmQbq2FiB1N/CpGnFwiNSBhJlSH+J/91YwigbB79Bn6Hf1qEi1Dvnw5NM
	 uEcm8vXHyzSORiPaO2mQ8RaTfmX+QAsb595TPb2q342BlnAYAjnGqEIt43upvDPIz0
	 2ya2TzyiGg+9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A08140689;
	Mon, 14 Dec 2026 14:38:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9CC86778
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 14:38:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 825D640689
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 14:38:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AOJxovz7aoqF for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 14:38:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6E717405A2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::8"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::8;
 helo=mail-oo2-x08.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=R4FojZb6
Received: from mail-oo2-x08.google.com (mail-oo2-x08.google.com
 [IPv6:2607:f8b0:4864:31::8])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6E717405A2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 14:38:30 +0000 (UTC)
Received: by mail-oo2-x08.google.com with SMTP id
 006d021491bc7-71702e8143cso1132735eaf.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797259110; x=1797863910;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Pq7xPeP+D0jPwNAdy4PUFjEhJTF3oC6Wg37+uLeBCqs=;
 b=R4FojZb60cDKL7N1bbAd5mE7SP0Yw96pDhsQE2s5xPNvlgyvJStVk6E9fmiZHTmsKt
 r6NhweW9E/eW2Q1069fN+UAqoFEyRBdzQpJDjgY9dZ1HyGCBSECZ8SuCKlIPjYWjPzCo
 sUWdq++zd10uXYrIdwwDvaC297OH4j9ZHHPos=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797259110; x=1797863910;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Pq7xPeP+D0jPwNAdy4PUFjEhJTF3oC6Wg37+uLeBCqs=;
 b=xhdk4lOhpEc0I5MEoVEtuA7O6PQZGkoUY6GrG5NwvQRD8nVq2l8ytGvoXxYqOL3DUE
 bSG+0OCF33DXQbxDupZp5CKpS6rHm6+yrr34oAO6AwdRwDtEVd9sjK5MHWVKIxdlnBuG
 F1+cZ+ZdFv+bPFkRPMnIIiYOg7uhMRdSyJjxISDhiFcHnzKcLeACbiPgly74eAKpXWjO
 lsJDo6oJYfHwW7fORu0wHakycgHb7HbghgeEyxd9+TEXlZJsB2VR2AyFzPPrR/hDLLOB
 adIcmNMjil7ClDACvvx0MZi2+xBeRlOJ/22PHCdtpNTHnaWZEGB3tChFN8BfiksLhM5a
 ve3A==
X-Forwarded-Encrypted: i=1;
 AL+hErGH5FQQhN2bOYBRslR8tbdR5R30dWeD50sHTTm7SegJek3LejjwRJ2KoKTjRccndlsRV7yOvX0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/mGjyUV7UEahTDtFQOzOgNP4TlrTPJf4mil52Q1bKSh1o2eLpO
 yTF+wpjd6WGLdxeBjwPyt5iKCUZS+yi82r4s1EXWeCx82UhbyXE0es4yNoyljIHvS+s=
X-Gm-Gg: AZFdTZfO7/TaDI+V5FT8rv5DwhBsB9jlcs7unboDRZ8aKvdAFTeS0LhiEPuuBhPsbB8
 LJONSTUoZaYXKALwbc71WXWcr1yQiKD+mGIS7YHb7rDoVW8qzzl0NwJPz2F4DWgeLsJIFLtVG3H
 W/eQQzgTXQUFihjW+Crw1ri62qLji0Vz93Z2ATJzueNf0sMcnjTtFnJfJ4Y1LAdrFPEqn5GbDH1
 J0yRdmTYmBQ5zXCG5AUB1IuHK1UHAq96ZxbrIwO7ki4A0QfgBaInaqHNuZBh/Tf2MRO/cl6SCxA
 9U/c/9hGrnHk2BahG1hZApw98XXii20boOw7opHUpPSQRunYmEww4ZXHWI3YOIxn4sSREGBUiVP
 PnsQNZXMRcUlUcs1jU70yZz0DyXVReEvP65jQWfrulQ8ZaXC4h73Y47iPM0esuy/HS1Z0zTYpqd
 T/9LIyM6ON8P/MwA6wb7mIZVO4nTULCuaFHw6gSKpXjX8XYuPgiYDHK7sjpuAyY39LE1w5DUMZU
 TL4eN80eQfUJSvN8GlEZhG9N5MbTK0y97dKpCe+bmgfqVZvM+Yki3R0TlIwiWnfJc/nYZFtvBhz
 H9aC/wI4EGmTz8Mb4gVGWbZW/Iv4bg5nEHxopCCSnT6uhnc5Zd1XCUB67vk5K6MfGUpwFEUWQTV
 l4aBCuwsm4PJZHaCf97fHgnjFWCW6Gzi9c/7ONZa76m2qK+Tf2zJYW1CVVUTKxHceZJAXa7q7gL
 kSMKf0HZ1wuVKdb/ixXrIa+lwkR0Xj3Jw=
X-Received: by 2002:a05:6820:3394:20b0:71b:e2fe:5af2 with SMTP id
 006d021491bc7-71c7a86c91emr483832eaf.78.1797259109878; 
 Mon, 14 Dec 2026 06:38:29 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c5dc29668sm8390619eaf.9.2026.12.14.06.38.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 06:38:29 -0800 (PST)
Date: Mon, 14 Dec 2026 08:38:27 -0600
From: Tom Rini <trini@konsulko.com>
To: Julien Stephan <jstephan@baylibre.com>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH 0/7] doc: fix building the documentation
Message-ID: <20261214143827.GK3263933@bill-the-cat>
References: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
 <8d01f888-8e8f-4993-9564-ef533b5e76d6@gmx.de>
 <CAEHHSvbn51aN3edv-kfWY1=uVJCK7zT5vCv=HbfOF5hs1zFDtQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="fScXn8105Cm2kpfu"
Content-Disposition: inline
In-Reply-To: <CAEHHSvbn51aN3edv-kfWY1=uVJCK7zT5vCv=HbfOF5hs1zFDtQ@mail.gmail.com>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--fScXn8105Cm2kpfu
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 02:53:33PM +0100, Julien Stephan wrote:
> Hi Heinrich,
>=20
>=20
> Le lun. 14 d=E9c. 2026 =E0 02:17, Heinrich Schuchardt <xypron.glpk@gmx.de=
> a =E9crit :
> >
> > On 12/8/26 16:53, Julien Stephan wrote:
> > > Trying to follow doc/build/documentation.rst, I encountered several
> > > issues:
> > >
> > > - htmldocs fails because autodoc cannot import the pytest modules.
> > >    The doc says to install doc/sphinx/requirements.txt, but CI also
> > >    installs test/py/requirements.txt. Fix it by adding
> > >    test/py/requirements.txt.
> > >
> > > - pdfdocs fails on deeply nested lists and SVG images.
> > >
> > > - the texi2pdf workaround fails on the SVG logo.
> > >
> > > - recent Perl versions warn about an operator precedence issue in
> > >    kernel-doc.
> > >
> > > This series fixes all these issues, and silences the fancyhdr warning=
s.
> > >
> > > While at it, also refactor the documentation page to avoid duplicatio=
n.
> > >
> > > Tested with Sphinx 8.1.3 and TeX Live 2026, using the following comma=
nd:
> > >
> > >   $ make cleandocs && make htmldocs KDOC_WERROR=3D1 && make infodocs =
&& make pdfdocs && make texinfodocs
> > >
> > > Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> >
> > Hello Julien,
> >
> > Thank you for improving documentation building.
> >
> > Unfortunately with your patches applied building the documentation
> > failed in the Gitlab CI:
> > https://git.u-boot-project.org/u-boot/custodians/u-boot-efi/-/jobs/1748=
76
> >
> > 2026-12-13T16:54:07.409996Z 01O resolving references...
> > 2026-12-13T16:54:09.349053Z 01O processing u-boot.texi: failed
> > 2026-12-13T16:54:09.351704Z 01E
> > 2026-12-13T16:54:09.351707Z 01E Extension error:
> > 2026-12-13T16:54:09.351708Z 01E convert exited with error:
> > 2026-12-13T16:54:09.351709Z 01E [stderr]
> > 2026-12-13T16:54:09.351710Z 01E b"convert-im6.q16: unrecognized color
> > `context-stroke' @
> > warning/color.c/GetColorCompliance/1057.\nconvert-im6.q16:
> > non-conforming drawing primitive definition `stroke' @
> > error/draw.c/RenderMVGContent/4456.\n"
> > 2026-12-13T16:54:09.351712Z 01E [stdout]
> > 2026-12-13T16:54:09.351713Z 01E b''
> > 2026-12-13T16:54:14.473522Z 01E make[1]: *** [doc/Makefile:73:
> > texinfodocs] Error 2
> > 2026-12-13T16:54:14.473966Z 01E make: *** [Makefile:2783: infodocs] Err=
or 2
>=20
> Oops, sorry for that!
> From my debugging on the
> trini/u-boot-gitlab-ci-runner:noble-20251013-23Jan2026 image:
>=20
> $ convert -version
> Version: ImageMagick 6.9.12-98 Q16 x86_64 18038
> $ convert -list format | grep -i svg
>      MSVG  SVG       rw+   ImageMagick's own SVG internal renderer
>       SVG  SVG       rw+   Scalable Vector Graphics (XML 2.9.14)
>      SVGZ  SVG       rw+   Compressed Scalable Vector Graphics (XML 2.9.1=
4)
> $ convert doc/develop/pics/spl_after_reloc.svg /tmp/out.png
> convert-im6.q16: unrecognized color `context-stroke' @
> warning/color.c/GetColorCompliance/1057.
> convert-im6.q16: non-conforming drawing primitive definition `stroke'
> @ error/draw.c/RenderMVGContent/4456.
>=20
> Noble's ImageMagick 6 is built without librsvg (even with
> libmagickcore-6.q16-7-extra installed), so it falls back to its own SVG
> renderer, which doesn't support SVG 2 features such as the

Is this true for "Resolute" / Ubuntu 26.04 as well? We do need to bump
the CI images up relatively soon. Otherwise, as Heinrich says later,
inkscape seems the reasonable path forward.

--=20
Tom

--fScXn8105Cm2kpfu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCax//XwAKCRAr4qD1Cr/k
CsqnAQDgcuGdk/MT6dd6/xENwnbTmjfqAOSinHVGdRv6rPIalwEAjsQXpYo+qL0u
Ol5/0AxgZPS7gUMpK9E/vJWghveruA8=
=AVcJ
-----END PGP SIGNATURE-----

--fScXn8105Cm2kpfu--
