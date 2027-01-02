Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C324606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 15:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ei4RlIOn;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=HTL0TL/n
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D95C8808AE;
	Sat,  2 Jan 2027 15:39:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1q37ja_7s1Tn; Sat,  2 Jan 2027 15:39:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 27D0A80892
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798904349;
	b=mVuqnBEZv+fqAko5E2PE7/EGgK1i7YxGWiTNbwqCe9zn2xmZbM+8l+W06OsuIph2CFLP
	 +FrnmyHeq7qNLmNwwaxU9kHTlG1PLKKk3u2zFfIDeXLcskdS4p1TBYJN8aZhIn04IQARf
	 A6PRsBLIGfzBp3LHcMjuzlB4ehFyyFpS4rgRZxqHBqHtOnFr9DdkPjPtHQYJEsPpcRboA
	 /mHRJf7Ahm7BTun5f3UTXtYSfT8nhOUakV8hLOoo/kln+Yi2X4UZ6+2nyDCmOc5gYa+23
	 agA9nhKsryBHn7GT1VvB0e/PLxWMFXIU7HtDaq9p8S8wnWacO0XEWCGIT5drelL9Dag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798904349;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=fkVpJ3vOPwJMH+05izMd8x8aWfq3oCguN+HOApJkFCg=;
	b=a9qtvXk5/6dLjWX3cC4kVu9hYhZUgWlVcUxxcCGO6F1+yH8wRj8BZpIr3ni1pnz+H+zi
	 NhlO+z9Dp5rYL7MJZkp0EDFLSAbGMT2dXrLiiy+wTEtI43qwJnBVGGmDuZ/aFXW/JkKos
	 Cktj4yNFxpHXd0qv3G1wBlxD/QeqwcDZUsXxfZIpw0c8X8Og1iM+knxc915fWHbKTZgNq
	 nxULgV8YCPOMmDCBITLr6kTK0K5YZS5HUa/H+zldq1vdOmTiBe07ord/kY7dU2nmCXsud
	 z4yyI9SsGh7WQq+faiAozn4ecT1IHZCgu7CkSOnhRbXWAh9iM5LYdNhLh9xgG+MgYBQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798904349;
	bh=fkVpJ3vOPwJMH+05izMd8x8aWfq3oCguN+HOApJkFCg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ei4RlIOn/onTHYfG6HxDypfxXzsQMaeC8P1abTy5IghsfwBSVJDyp7bWAvTM0cE2t
	 SGcsHU5e5nmUo8YBuiilnm+gbBgWlBO4PcjhYGI4eK7C3zab/GvsXMOWRI+mz5Y5W9
	 MgJUQS6goMa5878d9wxaRObmh7exLiqNRaXYphaPlo6D25Tas9V0+R6tfxZ/OIT2dn
	 Y9l7TcjLEqMCs2RvKj7SSAwVaOblR3r1FFI+O520zC+Z0bO8u/RyqFnw8GSum5I32j
	 6pNtytEOb1eucY6FCswKLxPEtc6jeWhgZsisvPb4ykWWL3tMCMxVeiAe8aP45Eg4av
	 ePAld0wqbSn4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27D0A80892;
	Sat,  2 Jan 2027 15:39:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 94ECC3D9
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 15:39:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7AA3A40081
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 15:39:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HJjI7q3lOAA0 for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 15:39:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B311B40073
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2d; helo=mail-oa1-x2d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=HTL0TL/n
Received: from mail-oa1-x2d.google.com (mail-oa1-x2d.google.com
 [IPv6:2001:4860:4864:20::2d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B311B40073
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 15:39:06 +0000 (UTC)
Received: by mail-oa1-x2d.google.com with SMTP id
 586e51a60fabf-526bb00d4easo4248878fac.2
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 07:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798904345; x=1799509145;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fkVpJ3vOPwJMH+05izMd8x8aWfq3oCguN+HOApJkFCg=;
 b=HTL0TL/naqQsmU70K85nGVRLZeIEGhnTDFe5ymLo7IHqD8bcVAonFpxhRHjJ4+mEDA
 Ht5dUo0dBHwq8oKrcyRfI+ycz1Ej1ZIYmOlSkKljeKJAuFya/Hz8ja065KO/ojQhfggi
 IDL9sSOaHFmtzmKeN2EXiiuzIEWGb09Pbc4P0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798904345; x=1799509145;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fkVpJ3vOPwJMH+05izMd8x8aWfq3oCguN+HOApJkFCg=;
 b=PJfiHYn/ty/GcOzDqdqJJemS9anJ5a+kFpafRv0mHRc0clZKxzMHRKohPTupnBY9eT
 ZlQK7xnkjt+U51EnPJxq9Vr7jH1ZNQtKYwxBgBKgyG8+gVPwcIkgy7XfGmG7e+w0TMkP
 Ie4Ict7Qpe3ymslnwz93iCE0W76domS/mjb+W5ZTtOwkvglCLcQe1r39kDIHV4JDxIbT
 v/ZrsKI2FCdQvmzSnsVd7CWbRSUmm6u5RdK+DaRXbuYf8uOekiwnHTZj6GyI/QRqJuOu
 1zS5Tm3m4Ta2lQsjAIjzEYp2yLz/+Bd+bGO48+Xx3QDjIZVwtiEhf0Vyx6GUh1PjxtmK
 NhTg==
X-Gm-Message-State: AB4q+uHEqxh6CQkTsGNKyCPweeLjc8Y3fH1JIOH0kM5dzanjwCUuRpbI
 uk5+jWUBjeNUACXG91msNTea1ocO+vpTkciER0IEC6CQPIxPdb897EEZaWecgXY3IB8=
X-Gm-Gg: AZFdTZczAiaJUumSjyCwjzSZMIASszNyoQrZYrCUF9KN/z4+mIJILxTDgvdSz5rAx5y
 avS4ZL7eyPAv0mefwQizk+H7jSuTtvyQTPr2L+rG3ttjeL0wSJChufy9LgI/p1vxKDkcdwvN4mL
 xQPtH1pKL77OMbVNv5g5PRS2u31pTyGCRntEF2MYQ5QHR+OuV0P4Mta1/Yl6sHwikeTQL8kKeLO
 1nHG9Q6rEAOLAQaaSMqvt91NgrORT7LJWrpLPmJmUaNtUvMZJIP+47DSwCUEOwiipXo1KK2Imyk
 lZjDgGVPSQVKYeUtQjURCkzxz+Is5Gd7VRi5+316RzQ0B4wKIZ/E3ZQ32W649l0LIpjnzJE53wQ
 Mh4cy70puBI01t2B+Cq7zekRo0wGBle0NNMpcu2qCKtXAM214vgIkjFcigVH9tiU4CEFjeY1jUf
 6qWXDNOxF49ZawaY5ZbwcHqtuKkkIFkt5Ch/eMtagHr+iep/2d1MXv2WtAObCEFIINmdJEKO7lL
 y+T5GBgqW+JmZLXK9eEZl/nA5I9F0DZFXOKXN+f4xUrnr8H4UvVEt5gb2Xg/Hu9tWKVNTyfhJ6X
 jZRM1NRcfbZbIfF7jew+2Eig6Qp4HZHLxNYMdNRC4WjzDi5UTp49Q3aPi/njaknFvbL0N2T4Rrk
 iOBXhLzBIs8sj6uWds9ChNEbTIeeO835fmLILa1W9GDNxHMHa065bZh3neRNFddqeLcUWueDugC
 JvBwRFmC4dLodiyT4+bJIxzd+ZoXYGjJwYohjQ2SpaR/eBQg9IBBs=
X-Received: by 2002:a05:6808:538f:b0:4fb:ac9b:b06a with SMTP id
 5614622812f47-5899d0adc3dmr30140354b6e.48.1798904345501; 
 Sat, 02 Jan 2027 07:39:05 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5290ea024a9sm18971745fac.13.2027.01.02.07.39.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 07:39:04 -0800 (PST)
Date: Sat, 2 Jan 2027 09:39:02 -0600
From: Tom Rini <trini@konsulko.com>
To: Daoen Zeng <daoen.zeng@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Raymond Mao <raymondmaoca@gmail.com>
Subject: Re: [PATCH] lib: Kconfig: Add the missing TPL_MD5 option
Message-ID: <20270102153902.GZ7757@bill-the-cat>
References: <20270102143238.64914-1-daoen.zeng@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="zYs+kMn4kpPZYSaL"
Content-Disposition: inline
In-Reply-To: <20270102143238.64914-1-daoen.zeng@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--zYs+kMn4kpPZYSaL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Jan 02, 2027 at 10:32:38PM +0800, Daoen Zeng wrote:

> Both TPL_MD5_LEGACY and TPL_MD5_MBEDTLS depend on TPL_MD5, but
> Kconfig never defines it. As a result, TPL code that calls md5_wd()
> fails to link even when a board requests CONFIG_TPL_MD5=3Dy.
>=20
> With sandbox_vpl_defconfig, enabling TPL_MD5 and running olddefconfig
> drops the setting instead of selecting TPL_MD5_LEGACY.
>=20
> Define TPL_MD5 alongside SPL_MD5 so the existing Kconfig rules select
> the MD5 implementation for the chosen TPL hashing library.
>=20
> Signed-off-by: Daoen Zeng <daoen.zeng@gmail.com>
> ---
>  lib/Kconfig | 7 +++++++
>  1 file changed, 7 insertions(+)

Do you have another use case for this? The VPL code is going to be
removed soon, and not all symbols are supposed to have all permutations
of TPL/SPL/VPL defined, but rather only when needed. Thanks.

--=20
Tom

--zYs+kMn4kpPZYSaL
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCazkaEwAKCRAr4qD1Cr/k
CmXdAP9TGLhO/L0Uuwf8ec31uUV2RbHi9E80ag6Za9PiSm3EkgD9FCKM2G7o6U7c
0+TUYYDUzoQ/KIQrzrmo+n4CVyYMpQk=
=G/4M
-----END PGP SIGNATURE-----

--zYs+kMn4kpPZYSaL--
