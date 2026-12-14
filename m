Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E39F5606A336
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 14:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qngG256h;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=MGieqM6L
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4C7380E21;
	Mon, 14 Dec 2026 14:08:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uFmlmUyHyda8; Mon, 14 Dec 2026 14:08:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 78DD880E01
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797257321;
	b=I4fFGCxaVuUX+KBsgHgm4D8+wxI2N2goRvPx7CFkBoonF5EpiUM0iCBIe7x9qYHf8m8N
	 j3hu5bqLR2WtxPEAuF+x8f3Ved5+NCjICYy9dvB8qDFAZa9Y/Lo65rHSi8LiwwqZYyzJz
	 NYCpQ7vyCldL6d+Gf3J9iTksAkpRdHgg8eEHeepXT3AoD6FllZlge1+EK5eODPSyyxM3g
	 qomuzEB4v2Nf8PsxwOfgwBAU/LEdTJ5/px5YFKPZEfAQ40hZZg9raARinCCXaAjoVofWz
	 nCQtIqJjf9z0bavrkoypQRAvo/HZswtOpRiEPC5+RLvOu+SNRFqOfbNYdr10ceKmY6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797257321;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:UI-OutboundReport:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VrZxznKLtvIvARyY2e3cvz0d8Z3Y3EtX+/oMYUG6PG4=;
	b=MTSaqomm7YVHst+XDgyuKwlbZCojk3aYcRS7Ykk5cDJzMhm+Tr1feTe7y3JL4JlRNRu4
	 G4kRSjfaSPeLQinZy0yIjoC1zcfqLMAuln9A4mpPIqMZJr+DNwS/e8udp35WQVrb/xtBa
	 TX9MdXltbE/LQ6eeW/+EdXor8nyGODHIZopd5Hajqb1OB0xcoTrLlMKLE0YcC3Zlbq0L3
	 0F1r4l+LUywma+zOMzsXzj8UQ0RThPQBxexbNGbo6eDZWoJm4JBUKYGkVlw83TPAPFSu2
	 kzup1DqBcaJkaHg/+LGQ4FbX0Bjj2gwjcxx3tTVt5jFn7Xbqji3rny/YU5ZxJCNNx9w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797257321;
	bh=VrZxznKLtvIvARyY2e3cvz0d8Z3Y3EtX+/oMYUG6PG4=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qngG256hYbq4CFhcNPX8sA6gYf//W95NSeRRx9tERb9eryfIRCD4prXWLTYdntfj6
	 /Fe8ipQWh7b5yNtKGCFdLkjmGeVWeuH57v1yCLJaBbGs+YRSdOmOzF6B6xCpOOnQmg
	 Ol1/NrwbXfnzfEUUYWqaHQWtvoWzjsKhCTL1rFg/ROtPDsjE/VCO58o4Aq8WsoBEdk
	 UCQqkS+qf+L+aX4yUB5ZwavKKeB0F96UKFJuJhdzmdd7yNX5RxchvlZEJtbHftQQVv
	 LsdZAbnrsOGqsf+GOtn2JAdNxshP7r3M/6sAm6dYCTwvkFSzZ/QUOnLILVJhowTMv4
	 Y1wsAGht8ZZvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 78DD880E01;
	Mon, 14 Dec 2026 14:08:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1764D4AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 14:08:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EDD46405F5
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 14:08:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CTG3qtoZ0qso for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 14:08:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CDE5B405CE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=212.227.17.21
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=MGieqM6L
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CDE5B405CE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 14:08:36 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797257314; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:okdefNFxfRhLyvnmvoFmCjIEvUuX
 7CwZV1xZ0/YyJvOIRtHdGdxeIbRjwDDOUbE5axg3DHGOX2pyxIrrHbTWRXu4wSItoO6bCzMXIyu
 ZNEipRa/4Bx1QaMzme3YRWf4qNXWIYY3Q83mE9f4Y0e7Xx0kkDWUpK+y2SAVSziRmG3+rYMLhpZ
 SrYzv7kU7nBznqqUo5b+1JgVCnh3kY7/hhkSWFwJCOGlmm7NDmIqm8uU5l04SfxikmbySerfyHi
 pGHuVBpJ3IKsz3e7Vd3PBTqHoLpw0kgLsT/oerGA0cUP8AJWJw1ndQ9ST6g9yl9Mi0oUdY9Qrdv
 GgPZUiCobM3JDQ==;
Message-Instance: m=1; h=sha256: Mfn8aCzg7Q3qChUFlUHdYv2TYuHY3VtcQZdcRQISXY8=:
 ZY4L1/yAVY6fREU3WVNfBspZLqOB4gFIBaaltddWRXI=, sha512:
 upZDv+cRGDDmPyZoiO+wgsFirkgC+UTW2jsQJOjBJEVj4HI3xFTjAx4oaWYG8DUNBpvaWQSb6GRx4QSxQseuSA==:
 jVFE3NLLBibm06QnVXtu55V3uyfWVRoIq87cc16bz7lfRZKSZUgC7d+JWD5g6J6hW3vunZFFoSotcosXyuNiGw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797257314; x=1797862114; i=xypron.glpk@gmx.de;
 bh=VrZxznKLtvIvARyY2e3cvz0d8Z3Y3EtX+/oMYUG6PG4=;
 h=X-UI-Sender-Class:Date:From:To:CC:Subject:In-Reply-To:References:
 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=MGieqM6Lr2uvFCgKfuhK/AjqcBPDrTBIk1Bd+0ScjXxKTS66Edb3lczCWVZLdZrx
 v90kG4ZbV3HdCjFyEpi2hp4pnCxFMo/hBL5T+UYSsG5SW4niLxKiTjo7DmUrFJJDV
 HSsws2ncEdRbHRsLlPkG6pJleYQ3sIwwfaZL8Dl+ZQnCN2bOHjmAwpTTfucelMqJ+
 6aaYFlRx1jB4DkF8Bl6VbmXszAHeqEDa1ira6ZfIRVFI3E+Vx8v1ySwqrUfPZGU7H
 no584GPGT22qrPEOizCBDAimiWWFPfjb8LRI6L5rsO/bLD+kNRe5XPz0/gS/Q3R4s
 OsKPzqSoCENJsnAVEw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M5QFB-1xbjoi3iMP-001UfE; Mon, 14
 Dec 2026 15:08:34 +0100
Date: Mon, 14 Dec 2026 15:08:32 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Julien Stephan <jstephan@baylibre.com>
CC: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH 0/7] doc: fix building the documentation
User-Agent: Thunderbird for Android
In-Reply-To: <CAEHHSvbn51aN3edv-kfWY1=uVJCK7zT5vCv=HbfOF5hs1zFDtQ@mail.gmail.com>
References: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
 <8d01f888-8e8f-4993-9564-ef533b5e76d6@gmx.de>
 <CAEHHSvbn51aN3edv-kfWY1=uVJCK7zT5vCv=HbfOF5hs1zFDtQ@mail.gmail.com>
Message-ID: <90DCC006-F76D-4A92-997B-2A8A585F3F27@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:g/QrU1p7fx7g8kTpljxjvw95D5bVl9rhVwcee0QizwKq5hSBNIu
 24P466nkYZy1TmxMakgIZOTweN+lMilDfreMQatwNg3zCazcaXE7yyo6cLwfFmptw0JfgSO
 6GwDIeH0Fdz+Rz3IrTgdPPmhE0Uc5zX4yrweDOlnAVyJBHKYY8+NXVkWxUJ2c6HFzbtZiK0
 vphZ/V5x3w6UJEebtaYbg==
UI-OutboundReport: notjunk:1;M01:P0:hPgyBjxCGPQ=;0M0tC9ka3UlFX7jGxvRt7atqWXU
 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
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 14=2E Dezember 2026 14:53:33 MEZ schrieb Julien Stephan <jstephan@baylib=
re=2Ecom>:
>Hi Heinrich,
>
>
>Le lun=2E 14 d=C3=A9c=2E 2026 =C3=A0 02:17, Heinrich Schuchardt <xypron=
=2Eglpk@gmx=2Ede> a =C3=A9crit :
>>
>> On 12/8/26 16:53, Julien Stephan wrote:
>> > Trying to follow doc/build/documentation=2Erst, I encountered several
>> > issues:
>> >
>> > - htmldocs fails because autodoc cannot import the pytest modules=2E
>> >    The doc says to install doc/sphinx/requirements=2Etxt, but CI also
>> >    installs test/py/requirements=2Etxt=2E Fix it by adding
>> >    test/py/requirements=2Etxt=2E
>> >
>> > - pdfdocs fails on deeply nested lists and SVG images=2E
>> >
>> > - the texi2pdf workaround fails on the SVG logo=2E
>> >
>> > - recent Perl versions warn about an operator precedence issue in
>> >    kernel-doc=2E
>> >
>> > This series fixes all these issues, and silences the fancyhdr warning=
s=2E
>> >
>> > While at it, also refactor the documentation page to avoid duplicatio=
n=2E
>> >
>> > Tested with Sphinx 8=2E1=2E3 and TeX Live 2026, using the following c=
ommand:
>> >
>> >   $ make cleandocs && make htmldocs KDOC_WERROR=3D1 && make infodocs =
&& make pdfdocs && make texinfodocs
>> >
>> > Signed-off-by: Julien Stephan <jstephan@baylibre=2Ecom>
>>
>> Hello Julien,
>>
>> Thank you for improving documentation building=2E
>>
>> Unfortunately with your patches applied building the documentation
>> failed in the Gitlab CI:
>> https://git=2Eu-boot-project=2Eorg/u-boot/custodians/u-boot-efi/-/jobs/=
174876
>>
>> 2026-12-13T16:54:07=2E409996Z 01O resolving references=2E=2E=2E
>> 2026-12-13T16:54:09=2E349053Z 01O processing u-boot=2Etexi: failed
>> 2026-12-13T16:54:09=2E351704Z 01E
>> 2026-12-13T16:54:09=2E351707Z 01E Extension error:
>> 2026-12-13T16:54:09=2E351708Z 01E convert exited with error:
>> 2026-12-13T16:54:09=2E351709Z 01E [stderr]
>> 2026-12-13T16:54:09=2E351710Z 01E b"convert-im6=2Eq16: unrecognized col=
or
>> `context-stroke' @
>> warning/color=2Ec/GetColorCompliance/1057=2E\nconvert-im6=2Eq16:
>> non-conforming drawing primitive definition `stroke' @
>> error/draw=2Ec/RenderMVGContent/4456=2E\n"
>> 2026-12-13T16:54:09=2E351712Z 01E [stdout]
>> 2026-12-13T16:54:09=2E351713Z 01E b''
>> 2026-12-13T16:54:14=2E473522Z 01E make[1]: *** [doc/Makefile:73:
>> texinfodocs] Error 2
>> 2026-12-13T16:54:14=2E473966Z 01E make: *** [Makefile:2783: infodocs] E=
rror 2
>
>Oops, sorry for that!
>From my debugging on the
>trini/u-boot-gitlab-ci-runner:noble-20251013-23Jan2026 image:
>
>$ convert -version
>Version: ImageMagick 6=2E9=2E12-98 Q16 x86_64 18038
>$ convert -list format | grep -i svg
>     MSVG  SVG       rw+   ImageMagick's own SVG internal renderer
>      SVG  SVG       rw+   Scalable Vector Graphics (XML 2=2E9=2E14)
>     SVGZ  SVG       rw+   Compressed Scalable Vector Graphics (XML 2=2E9=
=2E14)
>$ convert doc/develop/pics/spl_after_reloc=2Esvg /tmp/out=2Epng
>convert-im6=2Eq16: unrecognized color `context-stroke' @
>warning/color=2Ec/GetColorCompliance/1057=2E
>convert-im6=2Eq16: non-conforming drawing primitive definition `stroke'
>@ error/draw=2Ec/RenderMVGContent/4456=2E
>
>Noble's ImageMagick 6 is built without librsvg (even with
>libmagickcore-6=2Eq16-7-extra installed), so it falls back to its own SVG
>renderer, which doesn't support SVG 2 features such as the
>stroke:context-stroke used in the arrow markers of
>doc/develop/pics/spl_{before,after}_reloc=2Esvg=2E My workstation has
>ImageMagick 7 built with librsvg, so I didn't hit this locally=2E
>
>Patching the SVGs doesn't converge: after fixing context-stroke, the
>internal renderer fails on font-family:'Liberation Sans', used by 9
>SVGs, and other files use similar constructs=2E
>
>I see three options:
>
>1=2E Install inkscape in the CI image=2E ImageMagick then delegates SVG
>   decoding to Inkscape (svg:decode delegate in Ubuntu's delegates=2Exml)
>   and all images convert, with no code change=2E Here is a run on the
>   MediaTek custodian tree with inkscape installed manually [1]=2E
>   Downside: a rather large dependency, and an image rebuild=2E
>
>2=2E Install librsvg2-bin in the CI image and add a small Sphinx hook
>   converting SVG with rsvg-convert directly (PNG for texinfo, PDF for
>   LaTeX), bypassing ImageMagick for SVG:
>
>   $ docker run --rm -it -u root -v /tmp/svgtest:/tmp/svgtest
>trini/u-boot-gitlab-ci-runner:noble-20251013-23Jan2026
>   # apt-get update -qq && apt-get install -y -qq librsvg2-bin > /dev/nul=
l
>   # rsvg-convert --version
>   rsvg-convert version 2=2E58=2E0
>   # rsvg-convert -f pdf -o /tmp/svgtest/out=2Epdf /tmp/svgtest/spl=2Esvg
>&& echo PDF OK
>   PDF OK
>   # rsvg-convert -f png -o /tmp/svgtest/out=2Epng /tmp/svgtest/spl=2Esvg
>&& echo PNG OK
>   PNG OK
>
>   Downside: some new code, and an image rebuild=2E
>
>3=2E Only convert images for LaTeX=2E CI and make infodocs behave
>   as before: SVG images are left out of the texinfo output with
>   a warning, no error=2E texi2pdf on the texinfo output stays broken
>   on the logo, as it is today, which was what patch 5 tried to fix=2E
>
>Which way do you want to go? Another solution I didn't think about?
>
>[1]: https://git=2Eu-boot-project=2Eorg/u-boot/custodians/u-boot-mediatek=
/-/jobs/175531
>
>Cheers
>Julien
>
>>
>> Best regards
>>
>> Heinrich
>>
>>
>> > ---
>> > Julien Stephan (7):
>> >        scripts: kernel-doc: fix precedence of negated pattern match
>> >        doc: build: install test/py requirements to build the document=
ation
>> >        doc: pdfdocs: instruct LaTeX to cope with deeper nesting
>> >        doc: pdfdocs: adjust \headheight for fancyhdr
>> >        doc: convert SVG images for LaTeX and texinfo
>> >        doc: build: use pdfdocs to build the PDF documentation
>> >        doc: build: factor out the Python environment setup
>> >
>> >   doc/build/documentation=2Erst | 74 ++++++++++++++++++++++----------=
-------------
>> >   doc/conf=2Epy                 | 10 ++++++
>> >   scripts/kernel-doc          |  2 +-
>> >   3 files changed, 47 insertions(+), 39 deletions(-)
>> > ---
>> > base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
>> > change-id: 20261208-fix-doc-building-1f5df6a7afca
>> >
>> > Best regards,
>> > --
>> > Julien Stephan <jstephan@baylibre=2Ecom>
>> >
>>

As Inkscape is the default for Sphinx I guess we should add it to Dockerfi=
le=2E Tom regenerates the CI images from time to time=2E

Please, make this a separate patch to preceed the series=2E

Best regards

Heinrich

