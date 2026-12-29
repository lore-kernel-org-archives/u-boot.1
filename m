Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6503A606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 15:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JGaggUOV;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=E24oufLH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 297E780CFE;
	Tue, 29 Dec 2026 15:26:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3eITK5I_Nkjf; Tue, 29 Dec 2026 15:25:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3720280CB1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798557959;
	b=amfn3fu5f3CciWj5CWyUj6WzO64RAkPUJKhsUUgMeukDDAicHPqDeYW+D++ozSDbhMGd
	 rm7etb5SXYQUHG2+OmYd6SpODy+C/NF+Eoc0tJMEGSqMsmA6xpzqe8JUN8SyHWE0hAhsr
	 EowwPhl1V3Tp9hbTHwCeALps5t/9W1HVXTi6HRORbP8OVz/KgtKwAvVECOo9z5N1fEvq0
	 45YN3oXvK1Oead5gbkgD+6pL5M/9ePLP5pzAuYEGKjes/rIPFHzNbHJHl7jzoA/qq/+cH
	 Tly+8Oo2g2wFN3QJnv5MEZRpCc87t7zbZknyu7rrY6f6FQspXlog95mxKRw03mJX+yA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798557959;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=As/Bf5I1vrqMOV2btmpNImW5Tqdb8FqAoT2vkEiwJQU=;
	b=aRS23TVH1mClK6hv9Ntcdi7GQZfCvcpLj/zFar3C9VfFsa7XkanX/TLFuF/k//e6PKpD
	 jlJB5qvQeu1Rutk0b16I833hDVUh9QmXmEgu3Z2KgfLQd/a5QoL12Hkjuc/X3IZ+a47Q5
	 L3ZjPacWDCR8CmZehUGm0oHdFpgSlB5z7WvpKmjxqIq4iS6NaJifI59GPraQ0Q/XAVQbx
	 2nwvuyDGKSC66lXTl2yBoDRDAq6ekAHdhs099Zta2fFbqqc4YuHGAbklBj1nuJSMC5uZr
	 OE/Vjcru6jttAH7L80eVWL404ItuosSXudKeTG5zI4JY1U2QHMp3oEyHGB4XfL6lCxQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798557959;
	bh=As/Bf5I1vrqMOV2btmpNImW5Tqdb8FqAoT2vkEiwJQU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JGaggUOVLpgy6YP3DCapU7FYcspB/IeeHpn5o7D3ZE915HE4RekIsAp6OGBDqCQHt
	 ds6eWq5rSkSM34C7xCK4ovBKeCe+Nf5AlvQTiIQgQKLYa4fClvl34w65NFI20ntfDk
	 Qg4K7xQTHlqVxTHpE4Vma7h6yarHq0WdHHvx8yF8R9hKIBvEQByo66QDON5i5eqA4j
	 XDKF4mnKA73UoX23MPf1VOfmbm4vICPbmiugqntBlKdy7PcYrP68pN4ei9Lzey3QQa
	 RuiTfcrjOSREynLvUQ7jmloI1Cw2JkAPXvUVuJ1GUJBkZyVQKLzjIgHmiDlleAOzdl
	 ElopFiyxXGc6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3720280CB1;
	Tue, 29 Dec 2026 15:25:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BB54D49E
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:25:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B9124606F5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:25:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 98obBE5-euts for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 15:25:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 90A86606ED
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=E24oufLH
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 90A86606ED
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:25:56 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-75badb9eb0fso133159eaf.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798557955; x=1799162755;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=As/Bf5I1vrqMOV2btmpNImW5Tqdb8FqAoT2vkEiwJQU=;
 b=E24oufLH1yQ8GEEhWk42JoRWW+gt0ijKbUD00haKWLMwybXSt7SUwNRcXLEsf6+AT/
 bCKvAwOHq1ADCSbPLbTdni/iQqge/TusPvEVsrizwmj4pKsECiviGRwXr5aQrZZP9G1U
 Pfd80hxlpF5QQhCBWl5R6v+vlR6OH8tipozxI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798557955; x=1799162755;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=As/Bf5I1vrqMOV2btmpNImW5Tqdb8FqAoT2vkEiwJQU=;
 b=bJNpusOpv6Ult4CyaThheMyJzUlA1+oBGsou62WS61cYgSyWj89+MJPy/xX0xsJKzX
 D7PnYXpBvtMW6uazJ9woF1ycjxqe0fXaHooYOe9EknFkpiWDIVDFB/tTY0n+f+tPo6ny
 TqlPy9ynTjaZaAsmC7lzBdXd9jtBtb3Tk6sOpWpHd40hPiltrwyMfauPdqYZFkvKUdoa
 GxO8vJJnibROLZJO0QYHf19vrht/ug8MbNMkwcLGFbV97OBEP+DTaLiGmoyZoP0tx6FW
 MaISDzkBEDZGIhSrOOATIKRW3qH4Nbtg5xlXXv+O1gEhAiXfTvgT6ZhTldTFTq+lyB0i
 yotw==
X-Gm-Message-State: AB4q+uHAO9flHrWCqJLFgS9+gW01xGfjtHRoc1uDP8Ri7YNuQrvj0/yg
 3f3WaImI3skUaSOwQpeYoUy5jjjq42vnAwwTdRBrlgE/Fr9l4u/amzMuIr+VisicFjE=
X-Gm-Gg: AZFdTZeI2Fusz5YgkKLu147TG4DCscipITMeOmef5ibMDc5yVVLiSzb83bY81Cro3wr
 x6m+s2DtMHXt0AmLJDDKE8ovacbMY00cMElRF3L+dZcAZnNiz8ugNzIPeFNtQJWXuar9qtlUIKe
 hIZ0aQsyiFHkrhKMfzpQCFVWI9JlKDIfBXdrOwUbMTumpGoJOfvtDXUJUJZJj4bQroQ9UK2Tu6D
 zDqJAe0pZFDCfpHI5g3KsyCXYa0YvNFIVegw/XCuxmm5/4JhxNv/M9gsnrzfKq763AeONuhb9K8
 J/q7kSHwRlbmnfIYwdaz4hswFJ/UOb6GCn075ygxOawcEPkFgyI2W51SpgI/Hhz20NznfSfs4Xt
 U55GPiU2j0WxiMnwDcOilqjIkTADgnq2Hh+C7/bDRlzThyFXd7Q4dcKOk5OZF5uJ5FXoiw2cgQf
 3n9v9fx75abtEvMP3Awp1DwB5OBly+l7X/PBjw/7Lcjbx6EsB7/XtDu/5+KNpNqIJXyc8IMh8D6
 4CtmqDmQ4uhmzhbEYlYM/GZNDUDIqL73HZMenbDFsieF1D2te+tKjOLnC7ZAYKmXiSF8ait/J43
 FZI0PGuVYx8yjLisbIqao5NJVbpxvXhZJr/1++Diy0BpjT+6MsXJYL7dm/GW4PQZNkzMTsq0g4M
 58a1bMq9TuWI3Obo8NtiyqNeICy0lYHoonTlYt4Ec4xAIGvF+2DQeu2zHLGsg+u99hQmuxTnGOr
 XcS5+EuV+MT2MjFMU4haia/UWGUp9K4KvWiQxzYhdPifg4oGbOUJiw
X-Received: by 2002:a05:6820:c0d1:20b0:72b:2fc8:1364 with SMTP id
 006d021491bc7-73ac79c2c8amr12781620eaf.70.1798557955188; 
 Tue, 29 Dec 2026 07:25:55 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d202636sm29633792a34.21.2026.12.29.07.25.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:25:54 -0800 (PST)
Date: Tue, 29 Dec 2026 09:25:52 -0600
From: Tom Rini <trini@konsulko.com>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] doc: Update docutils version for building
Message-ID: <20261229152552.GR7757@bill-the-cat>
References: <20261223152257.1144829-1-trini@konsulko.com>
 <e786f58d-374e-4f49-9ced-270dc4a3a9b5@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="i/hRL7dNw95M4Tbh"
Content-Disposition: inline
In-Reply-To: <e786f58d-374e-4f49-9ced-270dc4a3a9b5@canonical.com>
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


--i/hRL7dNw95M4Tbh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 11:45:42PM +0100, Heinrich Schuchardt wrote:
> On 12/23/26 16:22, Tom Rini wrote:
> > The GitHub dependabot tool has reported a "high" and a "moderate" level
> > bug with this package. Update to the patched version.
> >=20
> > Signed-off-by: Tom Rini <trini@konsulko.com>
> > ---
> >   doc/sphinx/requirements.txt | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> >=20
> > diff --git a/doc/sphinx/requirements.txt b/doc/sphinx/requirements.txt
> > index 5b8d0143eeda..ec7a129f07c3 100644
> > --- a/doc/sphinx/requirements.txt
> > +++ b/doc/sphinx/requirements.txt
> > @@ -2,7 +2,7 @@ alabaster=3D=3D1.0.0
> >   babel=3D=3D2.16.0
> >   certifi=3D=3D2026.10.19
> >   charset-normalizer=3D=3D3.4.0
> > -docutils=3D=3D0.21.2
> > +docutils=3D=3D0.23.1
> >   idna=3D=3D3.10
> >   imagesize=3D=3D1.4.1
> >   Jinja2=3D=3D3.1.4
>=20
> Hello Tom,
>=20
> While the patch looks correct regarding the reported issues, further chan=
ges
> are needed for applying the patch to origin/master:
>=20
> https://git.u-boot-project.org/u-boot/custodians/u-boot-efi/-/jobs/187182
>=20
> ERROR: Cannot install -r doc/sphinx/requirements.txt (line 15) and
> docutils=3D=3D0.23.1 because these package versions have conflicting
> dependencies.
> The conflict is caused by:
>     The user requested docutils=3D=3D0.23.1
>     sphinx 8.1.3 depends on docutils<0.22 and >=3D0.20
>=20
> Sphinx 9.2.0 added support for docutils 0.23, cf.
> https://www.sphinx-doc.org/en/master/changes/index.html.
>=20
> The following seems to be the minimum diff:
>=20
> diff --git a/doc/sphinx/requirements.txt b/doc/sphinx/requirements.txt
> index 5b8d0143eed..4e64b0724ce 100644
> --- a/doc/sphinx/requirements.txt
> +++ b/doc/sphinx/requirements.txt
> @@ -1,21 +1,21 @@
>  alabaster=3D=3D1.0.0
> -babel=3D=3D2.16.0
> +babel=3D=3D2.19.0
>  certifi=3D=3D2026.10.19
>  charset-normalizer=3D=3D3.4.0
> -docutils=3D=3D0.21.2
> +docutils=3D=3D0.23.1
>  idna=3D=3D3.10
>  imagesize=3D=3D1.4.1
>  Jinja2=3D=3D3.1.4
>  MarkupSafe=3D=3D3.0.2
> -packaging=3D=3D24.1
> -Pygments=3D=3D2.18.0
> -requests=3D=3D2.32.4
> +packaging=3D=3D26.4
> +Pygments=3D=3D2.21.1
> +requests=3D=3D2.34.2
>  six=3D=3D1.16.0
> -snowballstemmer=3D=3D2.2.0
> -Sphinx=3D=3D8.1.3
> -sphinx-prompt=3D=3D1.9.0
> +snowballstemmer=3D=3D3.2.1
> +Sphinx=3D=3D9.2.0
> +sphinx-prompt=3D=3D1.10.2
>  sphinx-reredirects=3D=3D0.1.5
> -sphinx-rtd-theme=3D=3D3.0.1
> +sphinx-rtd-theme=3D=3D3.1.1
>  sphinxcontrib-applehelp=3D=3D2.0.0
>  sphinxcontrib-devhelp=3D=3D2.0.0
>  sphinxcontrib-htmlhelp=3D=3D2.1.0

Ugh, sorry, I thought I had pushed this through at least partial CI but
clearly I didn't. Lets hold off doing this to main, and just hit next,
with the larger upgrade of packages (which we should do generally from
time to time anyhow) ?

--=20
Tom

--i/hRL7dNw95M4Tbh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCazPQ/QAKCRAr4qD1Cr/k
CkMXAP9MXF0p7WVYlEoCnoJMFTcRQjp0rmeuwPPuJe7r5qWyBwEA5g9kHmFtKz4j
k8LIoyjjRgi00C6JW9wI7VygTgRE/gM=
=NHer
-----END PGP SIGNATURE-----

--i/hRL7dNw95M4Tbh--
