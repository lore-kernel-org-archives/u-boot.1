Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13916606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=V/42R+Dd;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VMrRt1ix
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD23980CEE;
	Tue, 15 Dec 2026 09:24:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u_bmp6BAw9DH; Tue, 15 Dec 2026 09:24:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E51DA80CC2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797326678;
	b=oNr68q4VPiR8jUilNbrbuwKWSX0oBCH4SQC3PCFZxnmJx2xYlg+Mt2tcuPb/CB4eXZni
	 0eq0QrvSceG/3Y1xs2CdZyUSsyE423JkIrJiWsYFqyHabBM2ArHmwY2vG/NNxi7JY9zyZ
	 tkLJSLUFImugAgyfGT33RPpZgkswiG7cbb2n/FFYDw1P0FwAUb1gTE54GRY/nSh58ZFy5
	 qkBw7qsZvOEWfRv71yKWsRSLalCQuHOrYLeyRe8SA4M2DFu/G98+x0JqtuW1jiGmtCFbN
	 UgiI1Hezyhip1eoGlTKJf4iuUUPwzmVz41CPscM7g+nFsn2PuRxH+6prTx3hohNRaVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797326678;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=trfmKLatQpTaDXrswpqC5MOq93A0FktZy/8OsJmFPDk=;
	b=Zp5yAm+jhEAeEAUYOIYSiYissxuIhc6EYEsze+4EH/eVdZ6pFcTqV7rFcXpAkBkMnhg+
	 w+3skSUdDHbCCpZkPzL9PRF9bMD506zS61HpcdDdEs10p82ZCH7gtQtF7TBnXMZoflkjp
	 rpTaVuN3oecFyFtsJdIR7TCC3SfTMDQG3Iv2xF2v+tukM6LVpXtlDNoj2eP61frUE9eTA
	 Kt7eMcm79In94mvQkXzHteOm2V9A7TtIAOHHHfyZp6E/zAqXQBrw5QDc1Hu/Uv4GVechC
	 IQynTEBwrNT51cDsgf+UpDaezl1SofRFeu3uBzgxdGBug3W/JLgK0ZKpCIxPcySwbDw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797326678;
	bh=trfmKLatQpTaDXrswpqC5MOq93A0FktZy/8OsJmFPDk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=V/42R+DdGVD+vqm06J0hp2UxMKMddH8gEiZgQ0F6sG/HIUpU9RcIWIG0xf0T9k1Ot
	 QJMFmSABBvcdA+x2fL5n2BJUFFTfjPK0rPZDQnOlVCeBcofS9p7UItWd3889zsuTNd
	 5WQz1u52GlaL8YV/1GyHz5CvY2o+hTtmPBBRgINB0k4v7qrdo2H/IB5yKQtcoXVtNO
	 QA48nxGzJ3vWGhMrFHWoiOm/ecQV0nQtouYNJ7CWgOCu6U05nQnhvD4KuuYTqVdN1/
	 tuBVgauTyvyc0yxmhE48030ITg/tp27Hf7dGmbOMe1aYGUUKTHqE3bN2yqC2NvysRK
	 /OftYTce1OZdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E51DA80CC2;
	Tue, 15 Dec 2026 09:24:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 637DF364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:24:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4967C40652
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:24:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RLy69y6IxkOC for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:24:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A448A405C6
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=VMrRt1ix
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A448A405C6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:24:33 +0000 (UTC)
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c521de65d01so96335066b.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797326671; x=1797931471;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=trfmKLatQpTaDXrswpqC5MOq93A0FktZy/8OsJmFPDk=;
 b=VMrRt1ixuJqAeF6f9XOO9yiO9dXRIpN8hq3QdkptO2T0Gz/0tQ4g9iJYE8pvsWtqNL
 +yNTjkns/5/JCFTpHRyRLyCkI5OfPp4q5EXsJAcuXRvzsvroXNtdzZ1+X2MuhKr8YrSf
 Y9zQFiugd034IiARYBmZlnahI9ETKY3Ehb4A7sRrZYXx6uC1BgFu4F62hqxof47i/ag/
 k8sLFExYJ8BJs4TQ+UXH6g006yUAGPz/5cjWGnspopQEfLkV9b3KHIyt2VU9i3avp3+A
 HNcPWqCpTlHyPjPWpnKUCivEXQqV9kJmYKfIkkf6sY5FN/02Nx3Q/QW36obgeTvcS9Fd
 dLVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797326671; x=1797931471;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=trfmKLatQpTaDXrswpqC5MOq93A0FktZy/8OsJmFPDk=;
 b=QtZsqD5mpcxHrpqopsyJSLyn4xOKWR/jG/zaFoJHK1H0BnujgZOujyUuR89S8UjZlF
 VAqUDpvb/DLxAW5EmRYTiFkrlr7h0Q1uOMBK4yUAw9DTh859yTN8jXQnGugcOLKAhNe6
 ma+wvLWe7sxZrEIS4N4sQiYiFlVXNPCAG/AVZr8pxIWlOr9Y3eiuNaJRiiSq6ayzzkeX
 T6GzZLpP2hFAtvaDR3rDj8BoQAfAIhvp4IEkrmZkGhYXDKmLaRFNYlGNkYVVbqraqrj9
 6xhVhKwCOW/2TZiHx/+DU0psIgKLJ+e2JQr4++sFFfveeys55T4BVHK3XCf5EigEg61b
 9oFw==
X-Gm-Message-State: APuU4Z9nKYFoZ2IRPIHOXcM75GZKRrKcCJ/vMiapM+Ae11/qEXBCsBmk
 TJR09PljU0Bnptg3qe/7+yb6fO9xRfgXW1eHj9GskB6IBNp1oXMZIMAbHpz0gf5zntnwG8OTH7c
 J6MOopzDmf/Pa71wo6M/IYFZiye0gCm18KNJZcx8Ijw==
X-Gm-Gg: AZFdTZcBQHmGMpbopeyo91mogPdl+c13UXtrM72F85236dMgxYiFSehEKqlq0oSd8Go
 IICJKg7+RvpWjPusXjC8LDzA2OA3unTuyM2VQz88hXbGnw/VD9hI714lDFip0yRyUn0HrfgkE7E
 QPYzuBYekt+JXhD3algeAsuvNknypsVYPPcLhbVIlF0KJ1zFUX7NZ6/glOO87oiTRVVvC5kqWxf
 3qN1zVGvTTdTc+OyezlPKy+hUO58jL/GvQFSKJs9JoI1KDbBAEo+YLnpGhbAtxmd4mokpK051KY
 8UymtGVejWHn6dsbyQdQ48wk0n4McuvyW6s9NKza0cN9NF1jB0UtQyPAWK7lltWJIgo7IyAwpTt
 lH3Nj/YqFtlr9EOKlfhhlxsvKwhZYsa9UC/jZlgl+vVonHADbxOkEnf/Gu5fwgRQYY3/44dRDZV
 z+fesovk2q/aN4HDRBhQRi7979WOHwjqd5XnWhTo3DD/nT+BZ8YfQ+MWjI
X-Received: by 2002:a17:907:7b8c:b0:c55:901b:3c00 with SMTP id
 a640c23a62f3a-c564b32095fmr131554266b.36.1797326671229; Tue, 15 Dec 2026
 01:24:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
 <20261214-fix-doc-building-v2-5-6c7ed0f476f6@baylibre.com>
 <16a47ab9-7334-42a1-b81e-9e8ad77908c9@cherry.de>
In-Reply-To: <16a47ab9-7334-42a1-b81e-9e8ad77908c9@cherry.de>
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 15 Dec 2026 10:24:52 +0100
X-Gm-Features: Aa3M54rFuCqE-BXbVQNQM1KIwBsEODyxMYkJl3FCIWIdEW2I0vY7M1PLqCjljw4
Message-ID: <CAEHHSvZnax=KeSex1QEiDsZ_eS5r7ajPJ4CQ85x=U_c+D5pGbw@mail.gmail.com>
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

Le lun. 14 d=C3=A9c. 2026 =C3=A0 17:09, Quentin Schulz
<quentin.schulz@cherry.de> a =C3=A9crit :
>
> Hi Julien,
>
> On 12/14/26 5:04 PM, Julien Stephan wrote:
> > LaTeX cannot include SVG files, and kfigure only converts the images
> > of its own kernel-figure and kernel-image directives. Many pages use
> > plain image directives with SVG files, so pdfdocs fails with:
> >
> >    ! LaTeX Error: Cannot determine size of graphic in
> >    boot_diagram_am62.svg (no BoundingBox).
> >
> > The texinfo output has the same problem, making texi2pdf fail on the
> > logo:
> >
> >    u-boot.texi:10089: Could not find image file
> >    u-boot-figures/u-boot_logo_with_text for pdf.
> >
> > Enable the sphinx.ext.imgconverter extension, which converts such
> > images using ImageMagick (already listed as a documentation
> > dependency) for builders not supporting SVG. The HTML output is not
> > affected.
> >
> > Also list inkscape in the documentation dependencies, needed by
> > ImageMagick to convert SVG images unless it is built with librsvg.
> >
>
> In yocto-docs, we use sphinxcontrib.rsvgconverter instead (it needs to
> be >=3D2.0.0 and I highly suggest using >=3D2.1.0 instead, due to
> https://github.com/missinglinkelectronics/sphinxcontrib-svg2pdfconverter/=
pull/34).
> This allows to depend on rsvg-convert only, which is provided by
> librsvg2-bin. From our image, you go from 133MiB added with inkscape
> (with --no-install-recommends, otherwise 178MiB) to 7MiB. Can you test
> with that instead please?
>

Hi Quentin,
Awesome, thank you for the hint! It indeed works [1].
I'll update this series and the series updating the Dockerfile.

Do we also want to add make pdfdocs in the CI to catch such build regressio=
n?

Cheers
Julien

> Cheers,
> Quentin
