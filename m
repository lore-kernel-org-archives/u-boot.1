Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE90F606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 13:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=07ZtLzd0;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=C4uik3Fk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 20553404F7;
	Mon, 14 Dec 2026 13:53:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RvK54ELVixSh; Mon, 14 Dec 2026 13:53:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6288F403D6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797256397;
	b=OdYkhRXJtQsTCBlaORbJZ9VaHbEgeYqu6s6ftdIS5qoP9F7FMzuRb7/RMpm+VSnTvibR
	 AKWVbE20RYEfdHaCmOnO2N/L7REm/bJyb7NtqAq3x1xMs5CSLbEHEZ4wK3kovIhLtqbQM
	 Erepf2w9QpEic31DaXcCfpNNPMHRofWZcNFCNXv4pRuU2pnWj52EAvCbx8C9mgbg9VOw7
	 OrCT15+2x/z4QWemiHkY8cWcsXPkHVCE/5RWXR6jf+corzdjAViwoKTXWZVj6BVNecHlU
	 0rZkMZUcn1690ea4zWLBg5NPrtKQUQDXbyjEw6P7qrx7CktHiRAwJvw1GtEtwNHV2aA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797256397;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=RN2dB5JhzTWQO+B+9artIo2uN/bvduBhHBMbCnSqdOU=;
	b=YffDvmyFf4E+PP7X2cOgR8Vq/Rq25bbnSxcSLyVDK7PEd1M2y1JaeM5uyJKK4Lt+hQS8
	 oYu8+d+T/OMHd+ZVtVYvH9fUW7Z86B6wn3gjG6njJ1ub6KtBu3KFUNgO4P61T8I2DLpcZ
	 RQriIya6dar/J1jXpRbZIjJWV0rr2hwvcXNSqPbNQNPVcFDp5iyUdRLcnyQQoFXNb2AQl
	 EcQ5G2Gcrh6+KA2U5zH1pKOzFV00Bz78Bp88J9Uj28dZAdW2+KO0z/Jo6deiw7XzrmH25
	 clCqiLHfm5sNewoq1COV7nL9b6heVlzKwlexGjVPJqAUDoY095LwBj/Mr4fXBy62SLQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797256397;
	bh=RN2dB5JhzTWQO+B+9artIo2uN/bvduBhHBMbCnSqdOU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=07ZtLzd0IOHHQM3YR73U7jVFLRp3YGt81NjCrKd0BZpIXUhO3MIc4xDhRWGdZ43Q9
	 X7wrM3TqI/3bjXZ2xKRoe6Dct9OrE/CDxSV40qlpV7vzgWuR3H8bzDHbK7OcilA6i9
	 fHsw7ZyAgvdt993fBAF3wkbnvpAoyPI+dTCKeFyLljeekVL4VYzm1H0o6iS/Cah/oa
	 Q+AgvAVVivGayNDdEz98VtuQdvoIT/NxcmA0Stul8T2bFtgaQWT/8E74zriK9gg3yy
	 UT0ZeitofOj1gSLpkYD3GG4TvdOUtndsbKD/5UaYn296UXujseNo4zLgygvq4FMCty
	 H+horRAWEmajA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6288F403D6;
	Mon, 14 Dec 2026 13:53:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 60AC5111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 13:53:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 52BFB60726
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 13:53:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5qTxPB6SbEyB for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 13:53:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E5B14605EF
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=C4uik3Fk
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E5B14605EF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 13:53:14 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c559e9bf774so498241666b.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 05:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797256392; x=1797861192;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RN2dB5JhzTWQO+B+9artIo2uN/bvduBhHBMbCnSqdOU=;
 b=C4uik3FkZwiK5XCo0LG4gDmZ3fK9NNKQadcBzc+UJenN96urG/2XHuV+o1gX+KNKDn
 j0C5m+qt2SNFCGHE0/J36aRY9ZvOrK4EQn307j6+idhVepS24TRpQBhocMo01utQxijY
 Oiz80Ab6F/twcjOhbHFw7wX1EkhtyD9vDnDYN9uWj5PJj6MN8DpKHvnuFIidZrkBXA+Y
 59Pd1qZx34jEFGzFiy7aV+vceUqt8kkO/5YbbtLAIkaq6gYV8BCfchP0F74Gv1W13asp
 tcm6tlV9GNp74RTmL3cJKqAlCg+pgZXqKiCaXaxPYO0ACDC4V4RZP3YPPnYf+Q2Z4dFD
 4c7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797256392; x=1797861192;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RN2dB5JhzTWQO+B+9artIo2uN/bvduBhHBMbCnSqdOU=;
 b=nBQ6pIJ0ZF0zt8C/2gjONBjtqTHTPkAH4pPVU3x/1KlfWD6+zam7jD5RvYiuqzzfhZ
 04x/lQMFGVvcrECldNYM1oNtBNQ4wDc0761CclZgbizbHhsH8g56Olyt3Iw1TRRoegC9
 FMTQex/8s05MzGXB8B3aJkufuDC/jrIppFmVTxNTJdZZpOEqKA9LD+65rwHbUB80JC+G
 xOXgMoJBpBNoLJK97LpjdQdYiBcG5DJGMRH8ZSZNkfmrbKlyuQW0aCLxG/7tYYlNM154
 zQL/ZCJ9P7asbxXEonuw5Cc0NFU8/sIR/YnKyoiBqe15I7YW1kQztQr/CwAJ8EXhFdo3
 vsHg==
X-Forwarded-Encrypted: i=1;
 AL+hErFsOPARdedwGmYPVbvu07p6WqK3nyHTr1x00PLzeYqhrc22XE18PvTbhPCAjL88VPcmdHjD+LM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHRhmayhvU6UsyyxpIYn9UJwTjX5sizFmrga5sLiGx7dKDSD2dC
 pNOsGo03NPR0cqmAfvwtHgUIsDA8wgS9pEoA9Dv9o40fUNweEZYiMvv27eeEkHMxSZSRdxOljtS
 ROB4w2ZEtEd++yzn5MFY3xg8/Uw8bo8ytWrxJKGIZHw==
X-Gm-Gg: AZFdTZd6Nl+57JaSmYallZuLR0AJTsef1teTtMvzfg9ukFY82twXiRLTmWqfehToiDB
 9050XqC49ZGdbMNdx9LihYlKItutSZk/pFjV2MrVyjRt2ZcuAXHirniCIa/1YYUPDE5zEBhdgg1
 BCxoR9kVBITNUUA6kSerePvig+Ce2+JXxyasPbci6M4e/0d+LTM63Efr7DDxjNZpgvRh98WRRqW
 UEn2/4wSgZ8gPOkVtlu2g9zBFjRC0fSQhupga6pHsCJEi4jsMLaheHnKgbpViuq1ZjaP5tdYTM4
 vtVnMKCyiczxKft9LN1fUJy2K1/IzfIj5GAvtsKqVuViuKIck9q8SNJXtqCofAfVoS9vNnhZ6Hz
 u8/QrsHv7qiZ/bQY0mtzYmMQbG17iGLgYc6ZIduy1BDYgwvW/v9Bn0w2Ygg4MVBXu2MmYRAjcIa
 PdfaqgmEbfDlrTbPfUDMZ8Bi44U+58zY0+e5k6cAXuyx94cut0KpzG44OB
X-Received: by 2002:a17:907:d25:b0:c55:4409:71b8 with SMTP id
 a640c23a62f3a-c55f397df86mr397846466b.20.1797256392467; Mon, 14 Dec 2026
 05:53:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
 <8d01f888-8e8f-4993-9564-ef533b5e76d6@gmx.de>
In-Reply-To: <8d01f888-8e8f-4993-9564-ef533b5e76d6@gmx.de>
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 14 Dec 2026 14:53:33 +0100
X-Gm-Features: Aa3M54qmDxYomvmqJRlC6ZyF4NaG3dae7OQHUTQCxV3drSI20LFpLBETjxyy6Qg
Message-ID: <CAEHHSvbn51aN3edv-kfWY1=uVJCK7zT5vCv=HbfOF5hs1zFDtQ@mail.gmail.com>
Subject: Re: [PATCH 0/7] doc: fix building the documentation
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,LOTS_OF_MONEY,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heinrich,


Le lun. 14 d=C3=A9c. 2026 =C3=A0 02:17, Heinrich Schuchardt <xypron.glpk@gm=
x.de> a =C3=A9crit :
>
> On 12/8/26 16:53, Julien Stephan wrote:
> > Trying to follow doc/build/documentation.rst, I encountered several
> > issues:
> >
> > - htmldocs fails because autodoc cannot import the pytest modules.
> >    The doc says to install doc/sphinx/requirements.txt, but CI also
> >    installs test/py/requirements.txt. Fix it by adding
> >    test/py/requirements.txt.
> >
> > - pdfdocs fails on deeply nested lists and SVG images.
> >
> > - the texi2pdf workaround fails on the SVG logo.
> >
> > - recent Perl versions warn about an operator precedence issue in
> >    kernel-doc.
> >
> > This series fixes all these issues, and silences the fancyhdr warnings.
> >
> > While at it, also refactor the documentation page to avoid duplication.
> >
> > Tested with Sphinx 8.1.3 and TeX Live 2026, using the following command=
:
> >
> >   $ make cleandocs && make htmldocs KDOC_WERROR=3D1 && make infodocs &&=
 make pdfdocs && make texinfodocs
> >
> > Signed-off-by: Julien Stephan <jstephan@baylibre.com>
>
> Hello Julien,
>
> Thank you for improving documentation building.
>
> Unfortunately with your patches applied building the documentation
> failed in the Gitlab CI:
> https://git.u-boot-project.org/u-boot/custodians/u-boot-efi/-/jobs/174876
>
> 2026-12-13T16:54:07.409996Z 01O resolving references...
> 2026-12-13T16:54:09.349053Z 01O processing u-boot.texi: failed
> 2026-12-13T16:54:09.351704Z 01E
> 2026-12-13T16:54:09.351707Z 01E Extension error:
> 2026-12-13T16:54:09.351708Z 01E convert exited with error:
> 2026-12-13T16:54:09.351709Z 01E [stderr]
> 2026-12-13T16:54:09.351710Z 01E b"convert-im6.q16: unrecognized color
> `context-stroke' @
> warning/color.c/GetColorCompliance/1057.\nconvert-im6.q16:
> non-conforming drawing primitive definition `stroke' @
> error/draw.c/RenderMVGContent/4456.\n"
> 2026-12-13T16:54:09.351712Z 01E [stdout]
> 2026-12-13T16:54:09.351713Z 01E b''
> 2026-12-13T16:54:14.473522Z 01E make[1]: *** [doc/Makefile:73:
> texinfodocs] Error 2
> 2026-12-13T16:54:14.473966Z 01E make: *** [Makefile:2783: infodocs] Error=
 2

Oops, sorry for that!
From my debugging on the
trini/u-boot-gitlab-ci-runner:noble-20251013-23Jan2026 image:

$ convert -version
Version: ImageMagick 6.9.12-98 Q16 x86_64 18038
$ convert -list format | grep -i svg
     MSVG  SVG       rw+   ImageMagick's own SVG internal renderer
      SVG  SVG       rw+   Scalable Vector Graphics (XML 2.9.14)
     SVGZ  SVG       rw+   Compressed Scalable Vector Graphics (XML 2.9.14)
$ convert doc/develop/pics/spl_after_reloc.svg /tmp/out.png
convert-im6.q16: unrecognized color `context-stroke' @
warning/color.c/GetColorCompliance/1057.
convert-im6.q16: non-conforming drawing primitive definition `stroke'
@ error/draw.c/RenderMVGContent/4456.

Noble's ImageMagick 6 is built without librsvg (even with
libmagickcore-6.q16-7-extra installed), so it falls back to its own SVG
renderer, which doesn't support SVG 2 features such as the
stroke:context-stroke used in the arrow markers of
doc/develop/pics/spl_{before,after}_reloc.svg. My workstation has
ImageMagick 7 built with librsvg, so I didn't hit this locally.

Patching the SVGs doesn't converge: after fixing context-stroke, the
internal renderer fails on font-family:'Liberation Sans', used by 9
SVGs, and other files use similar constructs.

I see three options:

1. Install inkscape in the CI image. ImageMagick then delegates SVG
   decoding to Inkscape (svg:decode delegate in Ubuntu's delegates.xml)
   and all images convert, with no code change. Here is a run on the
   MediaTek custodian tree with inkscape installed manually [1].
   Downside: a rather large dependency, and an image rebuild.

2. Install librsvg2-bin in the CI image and add a small Sphinx hook
   converting SVG with rsvg-convert directly (PNG for texinfo, PDF for
   LaTeX), bypassing ImageMagick for SVG:

   $ docker run --rm -it -u root -v /tmp/svgtest:/tmp/svgtest
trini/u-boot-gitlab-ci-runner:noble-20251013-23Jan2026
   # apt-get update -qq && apt-get install -y -qq librsvg2-bin > /dev/null
   # rsvg-convert --version
   rsvg-convert version 2.58.0
   # rsvg-convert -f pdf -o /tmp/svgtest/out.pdf /tmp/svgtest/spl.svg
&& echo PDF OK
   PDF OK
   # rsvg-convert -f png -o /tmp/svgtest/out.png /tmp/svgtest/spl.svg
&& echo PNG OK
   PNG OK

   Downside: some new code, and an image rebuild.

3. Only convert images for LaTeX. CI and make infodocs behave
   as before: SVG images are left out of the texinfo output with
   a warning, no error. texi2pdf on the texinfo output stays broken
   on the logo, as it is today, which was what patch 5 tried to fix.

Which way do you want to go? Another solution I didn't think about?

[1]: https://git.u-boot-project.org/u-boot/custodians/u-boot-mediatek/-/job=
s/175531

Cheers
Julien

>
> Best regards
>
> Heinrich
>
>
> > ---
> > Julien Stephan (7):
> >        scripts: kernel-doc: fix precedence of negated pattern match
> >        doc: build: install test/py requirements to build the documentat=
ion
> >        doc: pdfdocs: instruct LaTeX to cope with deeper nesting
> >        doc: pdfdocs: adjust \headheight for fancyhdr
> >        doc: convert SVG images for LaTeX and texinfo
> >        doc: build: use pdfdocs to build the PDF documentation
> >        doc: build: factor out the Python environment setup
> >
> >   doc/build/documentation.rst | 74 ++++++++++++++++++++++--------------=
---------
> >   doc/conf.py                 | 10 ++++++
> >   scripts/kernel-doc          |  2 +-
> >   3 files changed, 47 insertions(+), 39 deletions(-)
> > ---
> > base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
> > change-id: 20261208-fix-doc-building-1f5df6a7afca
> >
> > Best regards,
> > --
> > Julien Stephan <jstephan@baylibre.com>
> >
>
