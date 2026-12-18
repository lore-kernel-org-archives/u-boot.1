Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F5F606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 22:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w58H9/8R;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=XeC/ADcF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B9A3A82871;
	Fri, 18 Dec 2026 22:39:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UdrQ159Bnvm9; Fri, 18 Dec 2026 22:39:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CE88E827D8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797633551;
	b=Syw0olrFJiv8kfX4OdQiSfy3lfuhfGZ6ay95Y3gxD5QTWXNUEcCAU5S3MezIiZG5Ba88
	 fVS3t8j4jhq1YvCY/U3P5PkpqnsJ0/Rm5rk7djEWXQXevl7RLRIU+tWDmzHLsUWQpFgkk
	 dRJfPDhIZ3Mnsz0Wt7qlw33AuHv4mXCYVoBEVrlF0EznS4TF6xdu5DmpHVEuBSsbt/h7y
	 /HjvK1uhUMwEieqE/N3wSz3NDtaoOk8iTySIXLAqLRVg3VZd/Gq/TgZxTL3n/Fo+Z36Xa
	 i/BEGvefmlyX8PT73Ab/nzOZ3r9JaZFWI8Sa42f9pU3BLKm/bSR4yBnTsH+rJ6d6ZdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797633551;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wmwkof5avcBuZ82NxKNbSbidBFh8wIa3LT4vxHgFIno=;
	b=nX+egxr/DgwJPwlTETB8HOYoP4ebhRc3XjjgMxNPDppQsUzUrGzvNFj5Ak9JtJL7RpMk
	 RCxFn/AM92bN4ExqhhCCUIOJjrlkF0pRNCF7rdIsFy19Y9bmIREfmd5OrPE4HcAV5rpUH
	 1gJi5xdQhNdVYM8pj44PHKbL6whXFMfe7LqDrUhgQq0bYwwlc19i4rBAoJrzdxLqkLZ+K
	 UtJFfi55fMdCdCdpS9UMQW/iCoqsaH0ptWlTFGYni0xvPIy9CPavJUBMKasJPysMG7Agg
	 9oJWlCwJQGNehJYebkdotA2hK2xisPbXZipQfh0cudIDxjSI5hx3ydIzwOV577hEovw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b="XeC/ADcF";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797633551;
	bh=wmwkof5avcBuZ82NxKNbSbidBFh8wIa3LT4vxHgFIno=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w58H9/8RDd7Q4rMwJo1WHkj8Rxu3YzsiloHF526iQhKZ5onzLbYlnHmwVfLQ6yJCx
	 I3cBSI7kvjIgaw2uR+WKc+CRwz7Mbt5SQNJr4VVDSjusKqcZj7WOrZi0C7kmgM/BWd
	 L0Zd/pBCdDNzExugY3jtBSCmCrxhMH6Joopju/Bog4eUBHugqVi+6FIGzj4sXjVZ61
	 tblSHbBUeeeLFUzJIoEYPQOHPcNKMYC9XQCCp7SutiOaPF5/okHmaU5muEZTffFKZ+
	 Urvz7bNSxihQZyeSYMkReAmoJ8SP5Nj+RcnJwY+FVqWHOzCJGx5UvgZoQvhGhZDsFA
	 tiDlhmVj/iTGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE88E827D8;
	Fri, 18 Dec 2026 22:39:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E6F49DF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 22:39:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 44003827D8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 22:39:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id egUUP96kWB0o for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 22:39:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 15372823F4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::a"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::a;
 helo=mail-oo2-x0a.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=XeC/ADcF
Received: from mail-oo2-x0a.google.com (mail-oo2-x0a.google.com
 [IPv6:2607:f8b0:4864:31::a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 15372823F4
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 22:39:07 +0000 (UTC)
Received: by mail-oo2-x0a.google.com with SMTP id
 46e09a7af769-8654beabcaaso1009035a34.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797633546; x=1798238346;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wmwkof5avcBuZ82NxKNbSbidBFh8wIa3LT4vxHgFIno=;
 b=XeC/ADcFXwFq+kOCtBLU9jWOytCgMuLj68TuQZFsQFpyCSDU9g8nk/hGAcVxTYVA/e
 zrRLbm/zHCAZHfNq7G6re1O/ciV/4JSrwPyIgphT/MexzxV+eOkQWfWnkpstPf0uXlH+
 kT8WlUV76kbkMT1MYvyJPRwNMOMWGtdPegG1U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797633546; x=1798238346;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wmwkof5avcBuZ82NxKNbSbidBFh8wIa3LT4vxHgFIno=;
 b=Vp0VgCgCFmh0v5dGl1NcWrjhZhzgpQSQuhZUExx7sKZUy4np/zBcSt1ckjVChLRmzu
 uEbtorf9Yme+Jv6BkXUrMxQO2OS0ZEhI7/aLxEqRvdBIMb8/ShutSKaPoQzzzRqzUNcu
 /Z7jcOWarBrNcX0WkAYlX1cXbm8M1y0dsIuOU+cHh9K3IQVQOlIidnlQI8UkyrJ45ouL
 QBsNZJAj+wZoeePNzVhIrIL4DTVk7NwmhOkMcfvfABYAKq/E1khgBqRMwJuk4CpDfDXW
 NWVqWu7cm4i8uC1pQsAE0LW3dOQbcjmRBDIPDnIfcXP0RjobiUGJUASXTWOquKDpkfWR
 bCFg==
X-Forwarded-Encrypted: i=1;
 AL+hErE61mHauIgz46C07LJWbrdVqVgKD8FkL14FcrN8dGo0orX4UQraUXrolnd0iHRvU4GR7bx14y4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHXitkIxnXyMn/NrRnApTIaAzKeB2sMvENMd40eqM/c8q4yO07s
 HoY5LDSzz45sfzKZUu43CQCxXK/E6jCiDkV4nPzocUWZv8wUXlRZT1PxUlihOSHvX24=
X-Gm-Gg: AZFdTZeukDH1wuOL/mz9cvX6Dh7G9kO0S8JfpCPRqOqzUrV6h+G1QgkmYhLkoo49tQN
 kORD7UoYIM3vL5Vn3cX05cKkND200w/Qpe9clTlaGoHKjiv3Tm6ONzTMNHAemiu01Dxdju0rKUj
 U4CJimqaHfMDJioQ6VNFq9duNUyDTWqIngmsj26974xuc6NBTYX/UoT73jVisK5LFnTQDE9EpMk
 xnsMbWrH+MEO/CcXCOI8r126XjkkZUXcR/MM/TkwQGV3xiftR/S/1VOIFZwYd5hsf7kBqo0vhcL
 F9v4/poQVYVEdxUuC1GhOoKYDFplISjva6GtahhCMsuxIVKRM0/K7KF/I89LOP1sRH/iPPbNutm
 VeVp20VpV8YGgvQgCoyQINQo0DMQHglnyEQvDM9aH5qUTP8eOTKGWIZxmV5tdUEnogKoLXwE/Y3
 BZPmVAcyzJgvr5jnaWgmuVlfaTfGQc/2YrO78vqBaXDREkB6wEmEt0qgaGzGaXEEKTWXEnd/5DC
 n3BKvoqDngZrFVk/mm7zfoaYGcLAvycV+X6TeKXGKndN850vn14zux3XFstaC2zUvwxHHa4pXrh
 s82AYffjI6BaScU2CH5bxt2TmCj6pFukOgG7HNCSHgObBEgfmfg0VyAcKFA9Xjl1VvZa3QoIXZG
 T+D4XIM/bPrhKOLzteGZoIXXxtZjvBSK45jbqTj/nD6+CoCxVxewteSYCWxwQZZ8Tt14/j8eX3R
 8UOIXaTi+Z2gxfo3Dxnhqac/l+pgIikXVXNRW4oMqJUbxs48FrujlN
X-Received: by 2002:a05:6830:4486:b0:822:6f0d:d04d with SMTP id
 46e09a7af769-8664ba3503emr119697a34.16.1797633546221; 
 Fri, 18 Dec 2026 14:39:06 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865920d8692sm13095641a34.3.2026.12.18.14.39.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 14:39:05 -0800 (PST)
Date: Fri, 18 Dec 2026 16:39:03 -0600
From: Tom Rini <trini@konsulko.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>,
 Pranav Tilak <pranav.vinaytilak@amd.com>
Cc: David Lechner <dlechner@baylibre.com>, Randolph Sapp <rs@ti.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v1] boot: fdt: Handle already reserved memory in
 boot_fdt_handle_region()
Message-ID: <20261218223903.GA1650642@bill-the-cat>
References: <20261213092209.113995-1-clamor95@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="wZDMitGlnkHOmDJL"
Content-Disposition: inline
In-Reply-To: <20261213092209.113995-1-clamor95@gmail.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--wZDMitGlnkHOmDJL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 11:22:09AM +0200, Svyatoslav Ryhel wrote:

> This fixes the same issue described in commit 5a6aa7d59133 ("boot: fdt:
> Handle already reserved memory in boot_fdt_reserve_region()"), with the
> only difference being that boot_fdt_reserve_region() returns void and
> therefore does not block the further boot process. However, error messages
> still remain.
>=20
> Fixes: 623f6c5b6ab7 ("boot: image-fdt: free old dtb reservations")
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  boot/image-fdt.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/boot/image-fdt.c b/boot/image-fdt.c
> index b2065404a55..439b658d8c5 100644
> --- a/boot/image-fdt.c
> +++ b/boot/image-fdt.c
> @@ -112,7 +112,7 @@ static void boot_fdt_handle_region(u64 addr, u64 size=
, u32 flags, bool free)
>  		ret =3D lmb_alloc_mem(LMB_MEM_ALLOC_ADDR, 0, &rsv_addr, size,
>  				    flags);
> =20
> -	if (!ret || ret =3D=3D -EFAULT) {
> +	if (!ret || ret =3D=3D -EFAULT || ret =3D=3D -EEXIST) {
>  		debug("   %s fdt memory region%s: addr=3D%llx size=3D%llx flags=3D%x r=
et=3D%ld\n",
>  		      free ? "free" : "reserve", ret ? " failed" : "",
>  		      (unsigned long long)addr, (unsigned long long)size, flags, ret);

Pranav, does this also solve the problem you fixed with
https://lore.kernel.org/r/20261207043253.254780-1-pranav.vinaytilak@amd.com=
/ ?
Or Svyatoslav, do you prefer that other patch instead? Thanks!

--=20
Tom

--wZDMitGlnkHOmDJL
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayW2AwAKCRAr4qD1Cr/k
CvD+AP42zvbAUAoHfnoOJFfoMg0uKTyauXPTAPQ+Z036HsC+DAD8D2GboLGBzNXA
kWh3iQoLNQfTs5k0ide7DlDixijihgI=
=MYPU
-----END PGP SIGNATURE-----

--wZDMitGlnkHOmDJL--
