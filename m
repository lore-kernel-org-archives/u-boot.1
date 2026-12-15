Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B19F606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xQbLZOIA;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aeWaFuvk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8CD0080D47;
	Tue, 15 Dec 2026 09:31:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x0z8AeodB1mr; Tue, 15 Dec 2026 09:31:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A9D6A80D1A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797327077;
	b=KGPynudGEoM4IZ18cmYnM+9tolOgrxwx973Xw9A90dPSAeWlsi3Y3DKFWF86rhkwMv1r
	 WnpKu8NnafFMmfQdu56+X78IBrvm6MnvIkjj95TCkewvNlvZ6rAdVKAnTB0mVKjLWoAmK
	 TwTdYkLl2clF98bPXtZYxZ1B7YGNsv6VKe/T8p1hGpcJsDFjM2Fy09cYrD7/v0U1hNVft
	 jj4jOHlZ75QSZI4NrkzbQDmJ89ylKzYgk6k8N5fasrm1Yp698axvAsaf14BcDHtfCtPp7
	 aYZjIGzhH2VP2yJTAWNpb8nyhmIvpsyTz6y8jg2mnN/rUv7Xv/76R4qYdhGmUCy3vWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797327077;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=LQD5ELW3O5Pk3SoQ6YNGum37RZLIc0Fg/98cfy56Ytc=;
	b=V6IRlREjJzjo/4R3fEyrlVP+SMWEFWPnUKFd6/Gu6UNI2+u1zvfmwm0pkm7/KgRffPoR
	 xqHcJ5HikjscbCP5b66f489n4XT5uK9v2zfNcKGYDMNSvQ6JGT/79M7X93s/TnsAeYkjo
	 04Cjy7vzG7EJwRtd4jz9jRKIP7b76hW025xept2yP7q7DmJYlFPtVqxvOAbjDLzMIJLAS
	 s5rhUD6EuN3vIkE9JAuP5NSMVAb9zyj9I4cL+0H9DyTvDVp6wlaFfz6hJpM+QT7Xta5Mk
	 9FPKAak8ixtH9H84RmqUBPHlEJmkmiDuI2N42cievWvAk/ectbS4giZSPxzbmUXuyKQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797327077;
	bh=LQD5ELW3O5Pk3SoQ6YNGum37RZLIc0Fg/98cfy56Ytc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xQbLZOIApDajLo/LRMNvugF06wuqMCQrm1ZvpjpDuW8ukFaKxAQxTxvE9RiG3bQgt
	 rqVgPqSRfXFJT2vRlwU1emS3mQerFz05Cd7TP98V96iqJhivQFkC0bOjrTlg0DjLDb
	 CuN0KrSzzxvkPHCg04jQKg9NJF+aOJtzaNYqunEtUvPFYMq9VaFoUBe3p/2cmU+z+q
	 2O4aU+xT17+scXnQseij2aRTGIgfHiZJQNrjY6zSconmJYMz1qoqc8p07t9B8G+wkn
	 zEcS46Tob0hJqQeiRAfpuOzs8PIsBqBSFdICJGI6FNq6dzhSOltup0JlqDtCR06/44
	 jXcCEiWkQSKqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A9D6A80D1A;
	Tue, 15 Dec 2026 09:31:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C02D825C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:31:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B1AF840627
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:31:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v69RxYcKirH6 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:31:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B4CE40623
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::530"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=aeWaFuvk
Received: from mail-ed1-x530.google.com (mail-ed1-x530.google.com
 [IPv6:2a00:1450:4864:20::530])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8B4CE40623
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:31:15 +0000 (UTC)
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6b8c60e0d39so561284a12.2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797327073; x=1797931873;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LQD5ELW3O5Pk3SoQ6YNGum37RZLIc0Fg/98cfy56Ytc=;
 b=aeWaFuvkApqHd7QiJNe5cGS/14G4ZxveSp0QVe2BJznwsMHOQ8UtOWpkhMiniW+S+R
 kBCvr2LlJzE2mSf8abJO+srUxHz6td6pROk4NPfbpwk00P1HA0jIxYEGxSai08yKvFXi
 S8BPqXPumVmZlJQc+SMd9ZVrduebQDewB4xJm1FEHVXpuljehD5Byiy19XG95PZz65oZ
 D8rlB7I3bsbkakw0CjKhgZlghveTYDBDhEqjXZ9QWx8N/2YRSckslF8bus8FOv8N4qKG
 YGpwduGj74W4AxMp9DmzORM0a5CGHFygR4RdCD+0EP9mZRQjevb4viVRPR/oj/7Gkh7y
 gVEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797327073; x=1797931873;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LQD5ELW3O5Pk3SoQ6YNGum37RZLIc0Fg/98cfy56Ytc=;
 b=WcKmpVMYNRnjqEsKaUzQ8BTIKbNNCwDsLJ7UOF0gIZg+H8qeEOWXPOspnxZ7b9yyFh
 85YDPNgbfus0eokAuY3Ni2tSC3Xl93BGbTaOr1kVCW55b5uwatnNXYpGyHWLC+udRnhd
 giS+JGrRfzj1XKpbbZZN5YpyUSFZUu9uvodsi+wS8MGjmeuGcl+mIeeJKJgCG0vCb5Su
 vg4Thk0CbsU4Q0KYKQcZvSHkdvpemUKrvx/he6UCNP9pe7/Xg8/JmDsSvHaWwWj3aG0x
 r3UjsLAb4ZAqbfXndA1RBS6Kg32oMkUQBbNaIgMBSz8L6WUdZLkDg7en1xvr9bm3ulSM
 FK4g==
X-Gm-Message-State: AB4q+uG1ha4CAHsf0FbNE63rpe9PVW+60Giro8xx31iiqmCM/MO3WPBM
 heQf/9zIbchX5xHIw1rtcwGGE4eJmB1ffcKJAxUhPKRxuzDkeMO4c5K3VuCy9WR9SQmMpsMqxpM
 LLaf4Sk4ckcUM7NLxmItmuRl19rJYdYLRhFKF5eXxWw==
X-Gm-Gg: AZFdTZcq1jSXEtxdZYaTp6dhBFV5JYIvZy6LrJLCv0qAtkJeJeOudY8fcA7ncs9WTEy
 166WAMWTbRhWV+/KJ0MdFdvc2hVMu1/KaVN+3CBaoJh+MKSQnnQTgJXqTShiNz6+3/+EiQfSVu6
 H7w0BhdSgEDVieRMClFh7qDIWOXXPzeTyo3n2rkMW5lPAFikXzibNFRIbuFWQzUqIS26G/NgKOQ
 UQqkwshUWDRHhsduLXybnTihwPGDW1HeWmNQ9/FjJY9AVdeybzqT/cMWdSo7K7rGXtEuo9oDhhY
 b8WbaisRERRWUigKPcKiHm37tV3NV583qeLXTT4p1PuDllyzyAgzL0ekWL9fmzfYblG1xeDLhVa
 Ybj98trcC2BNuR3z9meMJoGz+1KFPIKY2nVR2/7oZW9aj62fF/utuAdin5IbCCU8iT1c+7RVa2N
 ygAwpEh22xUmYuBAF0t2uhgQWLjGP1DXj4YkcYAbJ+vSfM9J9hGJdVj91a
X-Received: by 2002:a17:907:73c1:b0:c51:2064:1958 with SMTP id
 a640c23a62f3a-c55f36462bfmr576284366b.2.1797327073332; Tue, 15 Dec 2026
 01:31:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
 <20261214-fix-doc-building-v2-5-6c7ed0f476f6@baylibre.com>
 <16a47ab9-7334-42a1-b81e-9e8ad77908c9@cherry.de>
 <CAEHHSvZnax=KeSex1QEiDsZ_eS5r7ajPJ4CQ85x=U_c+D5pGbw@mail.gmail.com>
In-Reply-To: <CAEHHSvZnax=KeSex1QEiDsZ_eS5r7ajPJ4CQ85x=U_c+D5pGbw@mail.gmail.com>
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 15 Dec 2026 10:31:34 +0100
X-Gm-Features: Aa3M54pk4fI7lY6cuVPYUs9prAI_poW2OOKeU3oXtmFqfBvcNwxuk7RX-nIIpFE
Message-ID: <CAEHHSvbUcQ9KObTy=ocv7zv1vfc6EfUJq2HH=DKPcgNBK78sVA@mail.gmail.com>
Subject: Re: [PATCH v2 5/7] doc: convert SVG images for LaTeX and texinfo
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le mar. 15 d=C3=A9c. 2026 =C3=A0 10:24, Julien Stephan <jstephan@baylibre.c=
om> a =C3=A9crit :
>
> Le lun. 14 d=C3=A9c. 2026 =C3=A0 17:09, Quentin Schulz
> <quentin.schulz@cherry.de> a =C3=A9crit :
> >
> > Hi Julien,
> >
> > On 12/14/26 5:04 PM, Julien Stephan wrote:
> > > LaTeX cannot include SVG files, and kfigure only converts the images
> > > of its own kernel-figure and kernel-image directives. Many pages use
> > > plain image directives with SVG files, so pdfdocs fails with:
> > >
> > >    ! LaTeX Error: Cannot determine size of graphic in
> > >    boot_diagram_am62.svg (no BoundingBox).
> > >
> > > The texinfo output has the same problem, making texi2pdf fail on the
> > > logo:
> > >
> > >    u-boot.texi:10089: Could not find image file
> > >    u-boot-figures/u-boot_logo_with_text for pdf.
> > >
> > > Enable the sphinx.ext.imgconverter extension, which converts such
> > > images using ImageMagick (already listed as a documentation
> > > dependency) for builders not supporting SVG. The HTML output is not
> > > affected.
> > >
> > > Also list inkscape in the documentation dependencies, needed by
> > > ImageMagick to convert SVG images unless it is built with librsvg.
> > >
> >
> > In yocto-docs, we use sphinxcontrib.rsvgconverter instead (it needs to
> > be >=3D2.0.0 and I highly suggest using >=3D2.1.0 instead, due to
> > https://github.com/missinglinkelectronics/sphinxcontrib-svg2pdfconverte=
r/pull/34).
> > This allows to depend on rsvg-convert only, which is provided by
> > librsvg2-bin. From our image, you go from 133MiB added with inkscape
> > (with --no-install-recommends, otherwise 178MiB) to 7MiB. Can you test
> > with that instead please?
> >
>
> Hi Quentin,
> Awesome, thank you for the hint! It indeed works [1].

Oops forgot the link to the run:
[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-mediatek/-/jobs=
/176297


> I'll update this series and the series updating the Dockerfile.
>
> Do we also want to add make pdfdocs in the CI to catch such build regress=
ion?
>
> Cheers
> Julien
>
> > Cheers,
> > Quentin
