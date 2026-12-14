Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBC3606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 15:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qnbRNB1S;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Egw81h2U
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C3FC60877;
	Mon, 14 Dec 2026 15:59:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nfHPCwedthae; Mon, 14 Dec 2026 15:59:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5C87F60726
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797263996;
	b=OlU467CcxPZ1X0tLI7eXmrQL8hivqk6InTT43Dq0XfpsTV801Xw5Yy24RyHFSfCnGIB9
	 /kd0fi1tGrl9afDUvlP+h3wqWbm+E6b3B2842k3CwUSjVn02NiLXa3Jbu70qecmBrPQXj
	 FTJ/1GhmcBG6P7TUZfUHwoB+lbfNbtbOmR1MZBZuzgPR2Z9oK5Jp5albTJs/WLRRC9eBD
	 c8LO3Lsr371neXUrTIBC/FWVn+2N7jqxgSGx4eRcvTTkxjvqjNOo4u6DATHF2knNDUNAi
	 39qP6rYe39N8UvKgKuTjwmvGV4w3JKGVjbRhMmjPICbuJ/HMGFgZptUirsgbSN1M4qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797263996;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jS83pdmmtFSR6KzbzrKM4S1A8Hk3Fu+JJtfm5QtV6jQ=;
	b=iIlLsRVSNnIDLH/3ryWR29cEiOcfirmHdYvQXP0c4et/KyXgbxldJ4lm+x2pMDGBI7PG
	 F82yeqkmmcY97N/n2lQdIU4wTeOIOtcgs368wTCWslzZMOcOQp8e4hfpuND4nfCf4VK01
	 1oLxSZcbt/B0Ri9oe088+dGCEixlpW40zdgbnAfZtU4K27zvw3XuvXF+iDEEu95ACDePX
	 bCKSO1RzeL3RseJyWT+kKHdMK/SAqwvYG4rmOk9zCK2u/gxgrfS/SrqqrzRbQq+1KzU+c
	 jWt8Sz1W1jUBu9Glcv96I3KBw4E653vQskiwwjvG21t7ocJeLI4+N8wj64JCWkDV73A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797263996;
	bh=jS83pdmmtFSR6KzbzrKM4S1A8Hk3Fu+JJtfm5QtV6jQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qnbRNB1Sr1sgAtLfobQBVoxwzP+9rcUbNMD8KLRLH1S/ZU04AtxPq80p0qkj0xlZu
	 Xwk8lYRG49p7CkBgTZQUdryPo/EbjYZcmWIHBHlemkJpDDt59YxmN2cADcYaIjlx8B
	 gMkTat+dBS9T5d4toSOzfYgp6t0Rd8/2l7fJDNXKjJtOvmDoX1K8MdhU7MxobmRbQy
	 j3FlsdJLz9kR9FpW7dlciWuSyr9GsKRcxwDBKeL3O3k+FfBFXsIlTLUJvMd6NVaGw/
	 CxILGGA7dSt9jYhOXM+ZbTdY8Y4OIJJuFQLRVjMEEBROfppBAaDrsBLuXAjRt7ibkb
	 cPLU66lWmStSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C87F60726;
	Mon, 14 Dec 2026 15:59:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B446D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:59:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2CAE440118
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:59:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F_K-rRs_zoxy for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 15:59:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BE7974008C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=Egw81h2U
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BE7974008C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:59:53 +0000 (UTC)
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so472020166b.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797263992; x=1797868792;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jS83pdmmtFSR6KzbzrKM4S1A8Hk3Fu+JJtfm5QtV6jQ=;
 b=Egw81h2U0VDhmvXSnSKjKlIhSeBbBlmVXQTyidgvtQ4uQnDv4T8a3CS8opok25bKf/
 0KM1v7+iTX1B7wOcwZTwm91s0WrKvIvK3s2P5wKn/v9xOV6hDUu09gpSkevHwtgdalpu
 CSKHsNKRcJ2yBaOv0gofhS5qZqiyRQqx/rxTd0xzDQCGOtsxzriN1Yc9ZLZIJVWsJDpb
 cxqNfeTK4BUb0Xw4bRTaDXuZPWmAI9mXa09D6JSJLUzi3DRMMyu3a/JVRE2FAJwP/JO+
 //Ei/o+vjBFLn1mOUIGKnqp+V2CSyecjkCSuNXsSkI9nO0n32AZf2XRs/OB5GKy+V+J/
 0K1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797263992; x=1797868792;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jS83pdmmtFSR6KzbzrKM4S1A8Hk3Fu+JJtfm5QtV6jQ=;
 b=qke1I1BOazBLhf8EBZlcQ10r8J5wd6E5z12eal7Gxi9nitaMKcI8DUWRwDT4logjVL
 SbnFbyysCC2uXiF4cNRQkPFrQoe/cZoOwdD46SSDnFlGR6+aFAaIVCEHjZy8bZB3Kgig
 WdQfNmavAu4dy6q2k3kEpwVVOo/ltGx5WOaqc/LjzjXuHVyWJb+P20JHRbOOYVLv9ZeP
 GNM6WnVzqWFh02n5xJ9z85J8dhDSZ7EqnQ8RY9VlJOG17/Pl94ALC8Nm27wqNLeL9rEk
 aeB5HhK2MZHJXqaGIpDiOX1KTU/fg1bNfFfCmXD+ZsI8VezaWTaSstPDceiynFmdJnRq
 MXyA==
X-Forwarded-Encrypted: i=1;
 AL+hErH1IiLAxr/y1UWLHVCMiSIIFJPhKILZfHwe3WucHGBWhbj7HVp7WenX3a/phY+I8E4UyugO8xQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8u2wxMKl+1Xaq8yov6BFnjj9SIhTRYZmsxGLczF7HVPcr+MNQm
 5VX9arQdqnLfEEDNL2jDHy0ewkB9kg8i5DQA/bOVqwR1VXoReM1Ph2tVbyCNaW2hqez3AGMuS6z
 MKagu+9FZnMg2zuRKM8IV96mCaoEnt96NT0pV/td4KYjbgl9KD3P6TzgRcw==
X-Gm-Gg: AZFdTZfaGptAGfd9rYcbY99DJyxjtZqowW1TA8MsrcrMe8F/erjtKWjaBgPo/ikwAPQ
 FoW0BZjsfO+eUneqWvkCmXUYxQ8vMvCny3rk+/e94dgipcD3GgCxVEX11vB075huzlsSLaX/+pL
 6bNNiSAtiFUdTjP76FJOkvsnaNXJaLCnfwCfxzuDlThhg8nMGdAfWQ9t+GJ1T/LZrvjmqla/h3U
 zHqgVmS0Bmg/F7NuJgL0Ojd0BemPDbH1oKbMWPuLbebR1ygIqjtCBqLd3cojvO9sd1XGWb7Gz7F
 gyNV/PSyBdg8AnyD4KzVmfNiMYUAO7qk0xqQbZkXc4/TFEIPvJvrCJwuF6xvveOvPT0BPOd0jiu
 npczi1PxOj4W5/56SDp4pzlI0EyOHxy0TW0tH2mHPjomP9KDGeSzMAdB85xdlbChvciHDKyjPkz
 PuzQGPqL85GhZ+6SV72xo6WB0GHZpBCgMjFsL35ex1xt6YtTPxMqdFDxC7644/3IuJiRoviWKfL
 jFOHw==
X-Received: by 2002:a17:907:7b8f:b0:c42:82ac:b6a9 with SMTP id
 a640c23a62f3a-c55edd79c47mr459959166b.29.1797263991681; Mon, 14 Dec 2026
 07:59:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
 <8d01f888-8e8f-4993-9564-ef533b5e76d6@gmx.de>
 <CAEHHSvbn51aN3edv-kfWY1=uVJCK7zT5vCv=HbfOF5hs1zFDtQ@mail.gmail.com>
 <20261214143827.GK3263933@bill-the-cat>
In-Reply-To: <20261214143827.GK3263933@bill-the-cat>
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 14 Dec 2026 17:00:12 +0100
X-Gm-Features: Aa3M54o90F3Bcz0r67_18GqpoZb7gm7MQzqettx86NK-AxvCcKtfAF4O6YH9ttU
Message-ID: <CAEHHSvZgO0xyfQ4diD+00qpDaP_af_eDod-T-j6-b_q9A5mwNw@mail.gmail.com>
Subject: Re: [PATCH 0/7] doc: fix building the documentation
To: Tom Rini <trini@konsulko.com>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, u-boot@lists.u-boot-project.org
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le lun. 14 d=C3=A9c. 2026 =C3=A0 15:38, Tom Rini <trini@konsulko.com> a =C3=
=A9crit :
>
> On Mon, Dec 14, 2026 at 02:53:33PM +0100, Julien Stephan wrote:
> > Hi Heinrich,
> >
> >
> > Le lun. 14 d=C3=A9c. 2026 =C3=A0 02:17, Heinrich Schuchardt <xypron.glp=
k@gmx.de> a =C3=A9crit :
> > >
> > > On 12/8/26 16:53, Julien Stephan wrote:
> > > > Trying to follow doc/build/documentation.rst, I encountered several
> > > > issues:
> > > >
> > > > - htmldocs fails because autodoc cannot import the pytest modules.
> > > >    The doc says to install doc/sphinx/requirements.txt, but CI also
> > > >    installs test/py/requirements.txt. Fix it by adding
> > > >    test/py/requirements.txt.
> > > >
> > > > - pdfdocs fails on deeply nested lists and SVG images.
> > > >
> > > > - the texi2pdf workaround fails on the SVG logo.
> > > >
> > > > - recent Perl versions warn about an operator precedence issue in
> > > >    kernel-doc.
> > > >
> > > > This series fixes all these issues, and silences the fancyhdr warni=
ngs.
> > > >
> > > > While at it, also refactor the documentation page to avoid duplicat=
ion.
> > > >
> > > > Tested with Sphinx 8.1.3 and TeX Live 2026, using the following com=
mand:
> > > >
> > > >   $ make cleandocs && make htmldocs KDOC_WERROR=3D1 && make infodoc=
s && make pdfdocs && make texinfodocs
> > > >
> > > > Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> > >
> > > Hello Julien,
> > >
> > > Thank you for improving documentation building.
> > >
> > > Unfortunately with your patches applied building the documentation
> > > failed in the Gitlab CI:
> > > https://git.u-boot-project.org/u-boot/custodians/u-boot-efi/-/jobs/17=
4876
> > >
> > > 2026-12-13T16:54:07.409996Z 01O resolving references...
> > > 2026-12-13T16:54:09.349053Z 01O processing u-boot.texi: failed
> > > 2026-12-13T16:54:09.351704Z 01E
> > > 2026-12-13T16:54:09.351707Z 01E Extension error:
> > > 2026-12-13T16:54:09.351708Z 01E convert exited with error:
> > > 2026-12-13T16:54:09.351709Z 01E [stderr]
> > > 2026-12-13T16:54:09.351710Z 01E b"convert-im6.q16: unrecognized color
> > > `context-stroke' @
> > > warning/color.c/GetColorCompliance/1057.\nconvert-im6.q16:
> > > non-conforming drawing primitive definition `stroke' @
> > > error/draw.c/RenderMVGContent/4456.\n"
> > > 2026-12-13T16:54:09.351712Z 01E [stdout]
> > > 2026-12-13T16:54:09.351713Z 01E b''
> > > 2026-12-13T16:54:14.473522Z 01E make[1]: *** [doc/Makefile:73:
> > > texinfodocs] Error 2
> > > 2026-12-13T16:54:14.473966Z 01E make: *** [Makefile:2783: infodocs] E=
rror 2
> >
> > Oops, sorry for that!
> > From my debugging on the
> > trini/u-boot-gitlab-ci-runner:noble-20251013-23Jan2026 image:
> >
> > $ convert -version
> > Version: ImageMagick 6.9.12-98 Q16 x86_64 18038
> > $ convert -list format | grep -i svg
> >      MSVG  SVG       rw+   ImageMagick's own SVG internal renderer
> >       SVG  SVG       rw+   Scalable Vector Graphics (XML 2.9.14)
> >      SVGZ  SVG       rw+   Compressed Scalable Vector Graphics (XML 2.9=
.14)
> > $ convert doc/develop/pics/spl_after_reloc.svg /tmp/out.png
> > convert-im6.q16: unrecognized color `context-stroke' @
> > warning/color.c/GetColorCompliance/1057.
> > convert-im6.q16: non-conforming drawing primitive definition `stroke'
> > @ error/draw.c/RenderMVGContent/4456.
> >
> > Noble's ImageMagick 6 is built without librsvg (even with
> > libmagickcore-6.q16-7-extra installed), so it falls back to its own SVG
> > renderer, which doesn't support SVG 2 features such as the
>
> Is this true for "Resolute" / Ubuntu 26.04 as well? We do need to bump
> the CI images up relatively soon. Otherwise, as Heinrich says later,
> inkscape seems the reasonable path forward.
>

Hi tom,
I tested on 26.04 [1] and same issue: imageMagick 7 is also built
without librsvg support, so sending a new series to add inkscape to
the dockerfile.

[1]:  https://git.u-boot-project.org/u-boot/custodians/u-boot-mediatek/-/jo=
bs/175684/viewer

Cheers
Julien
> --
> Tom
