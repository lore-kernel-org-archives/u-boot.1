Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED0F606A33A
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 01:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qDEzQHLp;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Y+M622KR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C891C40726;
	Mon, 14 Dec 2026 01:17:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n7sQDBvKNL3W; Mon, 14 Dec 2026 01:17:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C719A40707
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797211047;
	b=VtEcms3vX+tDOJXaI8WERtH7mATU6wUf7hMsZGLkZOLuxDn2C+Ck1HsR4/IHD2J0OUeG
	 tqHRWCJ9nkuuk7eQoTQQCJFTcIyG0r+YS1uKauzfPl70LFMldWvmiuZxdEZLmQ1mmf6/Y
	 Wy1m0ciTveWR3K+AyfHsJb0TWzW5ggA+Skr9BCfOQ2+EWnWF2vOXwoSyGyoLZ66slSSSu
	 5BIp+E1A579T87faQXYL1LpZaXsTvvDtOHQfEw4rtaiKNAyE0EZA0hYW7paweGVa/YNBP
	 9YdUx4LVPe0BnrRBf9niAC5wvBm0Gxuujqf8WFQniIll2eRdpRmT4hP5bd3VOP5jEdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797211047;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=G0796gxaVdv6/HRL8WuxOANgW++niBYWXDoInV8aouM=;
	b=EMtNzFBnGDVxu7AMKWy9Mal3GsAeKDOm/TxWulAZea59wjtDKinJ4lnB28AGUk6bS+/b
	 rPrhTXsv5bCY+wD+RLoXhQEWgclVsGOgK/8RWMdzygQY+9umsx5qnFuuSnU/v4VrnSZnz
	 MN3ccIy/KpuXo6An9BdEYwMD15YU47DzsL3nZtVjsVCgpNhgCnMABlsUFzNUW31b1ql/R
	 CV/dFPuvxeylETU0R26jxih1eaebymgWLSmScZ4vfPiIIpb1auYE17HF1kAYhsDiVXbrD
	 /8mwvdpHp4JMZL/9vp0ZxrN5aCljso0wu3ELxFuAWefCcHkBW+1F9ZYjDy44eDooTwA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797211046;
	bh=G0796gxaVdv6/HRL8WuxOANgW++niBYWXDoInV8aouM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qDEzQHLptQ509uKVO/dL1857EMDk1XHmlAC8LaY0XAlCPE5wlOhUdXUfGIunlCEFi
	 NBxGDqb0SSUk/jNxQQJ9BTGeJqRGd3LxLaNYPkUs51t68B8TPD2t5CaESOcZOISlaS
	 9KiwqCBVtoTjzVVU/aQrAv07n8kIcQFF8AjetpkY6VqxSVn8pBEy7Khh9MnCHKwXiF
	 A9YuBdoQtlToWLGDIuHUdJJ47GNB0kCKOA8gP8veT9vHo+av5we0XjnAIMWHFkXxIN
	 8TQAbbzCTYqnUJbuS9uziZBUY5JNkgJb6+xXkg+CD+l/nOx3DiXf9Wv4e0VUw7XS/x
	 XPHeL+XLI1BvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C719A40707;
	Mon, 14 Dec 2026 01:17:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A4D33111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 01:17:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9603F400E6
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 01:17:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wq9TC3hzOu_4 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 01:17:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 00C024008D
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=212.227.15.18
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=Y+M622KR
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 00C024008D
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 01:17:22 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797211040; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:FNWG3+U5WBHc+q4uEL1MCRKM3GEW
 MgkV9BvYz88Gx/JZD+yHRbfREik3lwDFAYy0RidEHdF6SXRKGazvCfVgtxb7LrSaV3c/jMG6kTm
 QRu2bmxflommBHni6d84sX/95WQesLKb1zhqTh0TJKWoX95Tp9ZUVI4ub1SlMu2r5sHRBX4Q5VX
 JcYOeN2xxgmsEU/deRBaNsSEUkhDa4W0v+O8HW+iK411o8iOoUj7Z+1fItHMCLc5pwgrtym8Rob
 MpntOpKP5RPf+QChFZgRYhlTlRWCEtFpBNaSASml4bAXbopdKIzg8HBdgBqHvQn/4tTGbHWN56e
 66SYHlqfDGidlA==;
Message-Instance: m=1; h=sha256: n/pFmywYUithycKqcFjl0qOfL8m1x+vZLlm3/ADKE6E=:
 W4KCvCjoHvqEFpu7UVJtK0HzcpDNAHxdHkG/qvJTMX8=, sha512:
 l4GY24cMr2a6WLblWAH2dDpom0/8ftAjlKhkaADydH4aIyKyMzJhJa+Sfrxug9v2C0YYnZwD75VkFMphnK3UQg==:
 mJ+Hs3F/pw4UU8L1aW3riT0N2MLPyTPTCSZhDUgbU/np+3E2x64mhBiORTCH+zVQSsnzimMKruEXYtZBnk8cdw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797211040; x=1797815840; i=xypron.glpk@gmx.de;
 bh=G0796gxaVdv6/HRL8WuxOANgW++niBYWXDoInV8aouM=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=Y+M622KRdwSTK8kGzt/SrZDXLiznz4ptmaR21aglLLLbxvqIjw/f67Wgg5NSQGjA
 A1czuAxqYK7ttu+Isf/8HoJrzS8JimjUd4kiQfFE6M3z8cWozCw4nXLI0rfQGnFsi
 8YrvKfSjZqvVboy6+GakzA+udYq6/cNTfeCN9pEnb3kgS3p8+NtSI3HDHtJQLyX0R
 FAHVxwZR2iKL/Gf7fmR6/fMeIJ17crmo1b0cTN6BXOBfAEjil2U7pFHODUfgncrOf
 3u/0iepnoDeLCfjcRezxrlmznTHlXUlrEgUZqpPJTFwbJLLapaXgBq2GU/EM7CPAJ
 9vzzmDSMIJR+y7dsiA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MatVh-1y9EEW3Wo7-00cNYj; Mon, 14
 Dec 2026 02:17:19 +0100
Message-ID: <8d01f888-8e8f-4993-9564-ef533b5e76d6@gmx.de>
Date: Mon, 14 Dec 2026 02:17:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/7] doc: fix building the documentation
To: Julien Stephan <jstephan@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
References: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
Content-Language: en-US
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:t4RI0jvCag8/avnPSEIb4vtxvX+HH95vn+PZMtPEiZ1ZEf54RZB
 IqAqdl4e7yjjEXsVZoc9SwVrU/sLClrNxMoF3nO3FkIeP6nxUzDMaFY0aimCp45mYHcTylT
 e6LTyhb5dzWU3bDCG1hHidOk24MTpAkIkS3mCTagOBG+P49GacDGUsHgWRYRJhSyHeFbCQf
 h2x3UjOYU8DymsYJn7Y2g==
UI-OutboundReport: notjunk:1;M01:P0:cpWRsX+zQpI=;mtVBta+7xN+FjJ2oaofNopr4thX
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 16:53, Julien Stephan wrote:
> Trying to follow doc/build/documentation.rst, I encountered several
> issues:
>=20
> - htmldocs fails because autodoc cannot import the pytest modules.
>    The doc says to install doc/sphinx/requirements.txt, but CI also
>    installs test/py/requirements.txt. Fix it by adding
>    test/py/requirements.txt.
>=20
> - pdfdocs fails on deeply nested lists and SVG images.
>=20
> - the texi2pdf workaround fails on the SVG logo.
>=20
> - recent Perl versions warn about an operator precedence issue in
>    kernel-doc.
>=20
> This series fixes all these issues, and silences the fancyhdr warnings.
>=20
> While at it, also refactor the documentation page to avoid duplication.
>=20
> Tested with Sphinx 8.1.3 and TeX Live 2026, using the following command:
>=20
>   $ make cleandocs && make htmldocs KDOC_WERROR=3D1 && make infodocs && =
make pdfdocs && make texinfodocs
>=20
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>

Hello Julien,

Thank you for improving documentation building.

Unfortunately with your patches applied building the documentation=20
failed in the Gitlab CI:
https://git.u-boot-project.org/u-boot/custodians/u-boot-efi/-/jobs/174876

2026-12-13T16:54:07.409996Z 01O resolving references...
2026-12-13T16:54:09.349053Z 01O processing u-boot.texi: failed
2026-12-13T16:54:09.351704Z 01E
2026-12-13T16:54:09.351707Z 01E Extension error:
2026-12-13T16:54:09.351708Z 01E convert exited with error:
2026-12-13T16:54:09.351709Z 01E [stderr]
2026-12-13T16:54:09.351710Z 01E b"convert-im6.q16: unrecognized color=20
`context-stroke' @=20
warning/color.c/GetColorCompliance/1057.\nconvert-im6.q16:=20
non-conforming drawing primitive definition `stroke' @=20
error/draw.c/RenderMVGContent/4456.\n"
2026-12-13T16:54:09.351712Z 01E [stdout]
2026-12-13T16:54:09.351713Z 01E b''
2026-12-13T16:54:14.473522Z 01E make[1]: *** [doc/Makefile:73:=20
texinfodocs] Error 2
2026-12-13T16:54:14.473966Z 01E make: *** [Makefile:2783: infodocs] Error =
2

Best regards

Heinrich


> ---
> Julien Stephan (7):
>        scripts: kernel-doc: fix precedence of negated pattern match
>        doc: build: install test/py requirements to build the documentati=
on
>        doc: pdfdocs: instruct LaTeX to cope with deeper nesting
>        doc: pdfdocs: adjust \headheight for fancyhdr
>        doc: convert SVG images for LaTeX and texinfo
>        doc: build: use pdfdocs to build the PDF documentation
>        doc: build: factor out the Python environment setup
>=20
>   doc/build/documentation.rst | 74 ++++++++++++++++++++++---------------=
=2D-------
>   doc/conf.py                 | 10 ++++++
>   scripts/kernel-doc          |  2 +-
>   3 files changed, 47 insertions(+), 39 deletions(-)
> ---
> base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
> change-id: 20261208-fix-doc-building-1f5df6a7afca
>=20
> Best regards,
> --
> Julien Stephan <jstephan@baylibre.com>
>=20

