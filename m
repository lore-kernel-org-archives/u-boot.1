Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3C7606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 20:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LSMFKOTg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C232F81F59;
	Tue, 15 Dec 2026 20:08:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IxtiYhfKxdOZ; Tue, 15 Dec 2026 20:08:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4BEF681F35
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797365326;
	b=GmiHHz0I6w/6KmDXoz1u52t9JCLryqEhFZRTIm6nktADJ7tDILj4M7neBoGErCvFCua1
	 mq9HZNGBz8KcCsMMHvAaQASpXRewCWVdqmzmme82nvFqFw8KLRQZlhB2VkE2z980FzL/Y
	 ZUZ9R1V/Z/cbYUUjCkKyN9pmV39EmvQ1e5QhSgBN6/OlKcBZHTKh6nXJlbK+5oyHptAMm
	 bptmrS30bnM/LnfNzqvRTUOr0cU8fVWeAL6K1wArSBHGmqs46CO6MoPjNUyZVBva0T5WV
	 Ktes474tq3mASnPPyfpEy9Rt+iPNIJja6dv7f3ASzGNah6wkkpqC0xNOg9ajZQGP/vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797365326;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fLXlgaPPnQBEX51E/wN0z3UT8Ge+q5H/s+2i8Q51ddE=;
	b=QZmwtmfzg1ut6HAnXbk+8TgJtGLBsHlG5ilhKZpO7HXxtkDVDVkCutnj28TnSIxCIBxp
	 glZMsu2JYv0SyJgSy5RgWnBv+jjUU4dhC8DS8qQTCyVgihJAiibJ+gxOWGJ+/IgmR0/4Z
	 AUMlQTELO/gAA/Ex9rhJkr3p+Kl0URDr9llzXOkm4g2L79mIPdhsEQzgsJBQ/Xl0idyOG
	 01PqKPT76Pp0WGEmrFC/NyEOmKSSemuznWCf3O7DrehSHORuR2Fkm97bC081asNeyFPZ7
	 iIymtbInSRtgAc+PS62rA23Z2svnDJRJoje2QA2u7Xtyl2MhgKsVuS8R/KA3aLl0yXA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797365326;
	bh=fLXlgaPPnQBEX51E/wN0z3UT8Ge+q5H/s+2i8Q51ddE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LSMFKOTg4qul2UOyiETWTqA7R599gXo2mYyVrBc31oJhDb9CUXKCHowLhX2m3xo0x
	 zAYEv3CMvhYfIgV43ImxeJoy+lvoP/9epXnZy+knrw/0Z3tFOECcoUxPHYH242TaGe
	 1u02B5ln0BCepCjFXTqvIWN5LF/VWOzLQvWss1p6QhA0Ft5eIkw9/X7IqZV/S75mPh
	 axz99R3FH34ZR6d5hDnRPXfVga2HMpPp4EBUo0BleY8ybV2KYoFtGvFI344eJIfJtn
	 UNAr/XzQyEghRC2IoGb5w1wQG1ZTe2vAYapZCHEjmI9Bxv09ApJWdJN83O7aj7h/0r
	 YTOpT4WREt9qQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4BEF681F35;
	Tue, 15 Dec 2026 20:08:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 78E95372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 20:08:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 74D7740A85
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 20:08:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RLKl7RXmYnUW for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 20:08:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8F3EC406BC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.233.101.22
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.233.101.22;
 helo=leonov.paulk.fr; envelope-from=paulk@sys-base.io; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=sys-base.io
Received: from leonov.paulk.fr (leonov.paulk.fr [185.233.101.22])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8F3EC406BC
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 20:08:43 +0000 (UTC)
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
 by leonov.paulk.fr (Postfix) with ESMTPS id 83A1F3700F7B
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:59:35 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
 id 7D71EB8DE0A; Tue, 15 Dec 2026 19:59:33 +0000 (UTC)
Received: from shepard (unknown [192.168.1.1])
 by laika.paulk.fr (Postfix) with ESMTPSA id 116FFB8DDE6;
 Tue, 15 Dec 2026 19:59:32 +0000 (UTC)
Date: Tue, 15 Dec 2026 20:59:30 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Quentin Schulz <foss+uboot@0leil.net>
Cc: Philippe Reynes <philippe.reynes@softathome.com>,
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>,
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>,
 Enric Balletbo i Serra <eballetb@redhat.com>,
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 Marek Vasut <marex@nabladev.com>,
 =?utf-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: Re: [PATCH v3 2/5] lib: rsa: drop support for engines when OpenSSL
 doesn't support them
Message-ID: <ayGcIQTaV15F2zmo@shepard>
References: <20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de>
 <20261210-openssl-no-engine-v3-2-8c7778864ed3@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="BQX39xuZIw7YwKEn"
Content-Disposition: inline
In-Reply-To: <20261210-openssl-no-engine-v3-2-8c7778864ed3@cherry.de>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--BQX39xuZIw7YwKEn
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Quentin,

On Thu 10 Dec 26, 22:54, Quentin Schulz wrote:
> From: Quentin Schulz <quentin.schulz@cherry.de>
>=20
> OpenSSL 4.x has dropped support for OpenSSL engines in favour of
> providers.
>=20
> Fedora 41 through 44, still on OpenSSL 3.x, have "broken" OpenSSL engine
> support on purpose[1], by removing /usr/include/openssl/engine.h
> entirely from the openssl-devel package and moving it into a separate
> package openssl-devel-engine[2]. The trick though is that OpenSSL
> libcrypto.so is still built with engine support. So the breakage is only
> intended for users in the default configuration, when they want to
> compile an application that uses an engine, or an engine itself. Such is
> the case of U-Boot (an application (the host signing part) using
> engines).
> However, OpenSSL engine packages, such as openssl-pkcs11[3], can still
> be built on the Fedora infra and made available in the package feed,
> even when openssl-devel-engine is not installed on the user machine (it
> is only a build dependency after all). This adds to the confusion when
> we talk about "OpenSSL without engine support" in general.
> When the openssl-devel package is installed (but not
> openssl-devel-engine), /usr/include/openssl/configuration-<arch>.h
> defines OPENSSL_NO_ENGINE[4] so checking for that constant should be
> enough on Fedora 41 through 44 to cover the default case, removing
> support for building anything related to OpenSSL engines. Once
> openssl-devel-engine is installed, the condition[5] on the absence of
> the openssl/engine.h header file is unmet, thus OPENSSL_NO_ENGINE is not
> set by OpenSSL itself and thus it becomes possible to build code with
> engines on Fedora again (unless you define the constant in your code of
> course).
>=20
> OpenSSL 1.x-based and OpenSSL 3.x-based (without the trick from Fedora,
> and without OPENSSL_NO_ENGINE set) distros should not change in behavior
> (or at best, simply build again, without engine support).
>=20
> When rsa-sign.c is compiled without engine support, requesting an engine
> from its API will hard fail. This is to avoid silently signing with a
> local key if one somehow matches the internal name used in the engine
> (via -k). Using -N when no engine is supported is expected to fail in
> all cases.
>=20
> [1] https://fedoraproject.org/wiki/Changes/OpensslDeprecateEngine
> [2] https://src.fedoraproject.org/rpms/openssl/c/e67e9d9c40cd2cb9547e539c=
658e2b63f2736762
> [3] https://src.fedoraproject.org/rpms/openssl-pkcs11/blob/f41/f/openssl-=
pkcs11.spec#_28
> [4] https://src.fedoraproject.org/rpms/openssl/blob/f41/f/openssl.spec#_4=
56 lines 456 through 469
> [5] https://src.fedoraproject.org/rpms/openssl/blob/f41/f/openssl.spec#_4=
58
> Reported-by: Eddie Kovsky <ekovsky@redhat.com>
> Reported-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>

Reviewed-by: Paul Kocialkowski <paulk@sys-base.io>
Tested-by: Paul Kocialkowski <paulk@sys-base.io>

All the best,

Paul

> ---
>  include/u-boot/openssl-engine.h | 11 +++++++++++
>  lib/rsa/rsa-sign.c              | 21 ++++++++++++++++++++-
>  2 files changed, 31 insertions(+), 1 deletion(-)
>=20
> diff --git a/include/u-boot/openssl-engine.h b/include/u-boot/openssl-eng=
ine.h
> new file mode 100644
> index 000000000000..976ea5aa887c
> --- /dev/null
> +++ b/include/u-boot/openssl-engine.h
> @@ -0,0 +1,11 @@
> +/* SPDX-License-Identifier: GPL-2.0+ */
> +#ifndef __U_BOOT_OPENSSL_ENGINE_H__
> +#define __U_BOOT_OPENSSL_ENGINE_H__
> +
> +#include <openssl/opensslconf.h>
> +
> +#if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE)
> +# define OSSL_ENGINE_SUPPORTED
> +# include <openssl/engine.h>
> +#endif
> +#endif
> diff --git a/lib/rsa/rsa-sign.c b/lib/rsa/rsa-sign.c
> index 0e38c9e802fd..6d689509484f 100644
> --- a/lib/rsa/rsa-sign.c
> +++ b/lib/rsa/rsa-sign.c
> @@ -19,7 +19,7 @@
>  #include <openssl/err.h>
>  #include <openssl/ssl.h>
>  #include <openssl/evp.h>
> -#include <openssl/engine.h>
> +#include <u-boot/openssl-engine.h>
> =20
>  static int rsa_err(const char *msg)
>  {
> @@ -101,6 +101,7 @@ err_cert:
>  static int rsa_engine_get_pub_key(const char *keydir, const char *name,
>  				  ENGINE *engine, EVP_PKEY **evpp)
>  {
> +#ifdef OSSL_ENGINE_SUPPORTED
>  	const char *engine_id;
>  	char key_id[1024];
>  	EVP_PKEY *key =3D NULL;
> @@ -156,6 +157,10 @@ static int rsa_engine_get_pub_key(const char *keydir=
, const char *name,
>  	*evpp =3D key;
> =20
>  	return 0;
> +#else
> +	fprintf(stderr, "rsa-sign compiled without engine support\n");
> +	return -ENOTSUP;
> +#endif
>  }
> =20
>  /**
> @@ -230,6 +235,7 @@ static int rsa_engine_get_priv_key(const char *keydir=
, const char *name,
>  				   const char *keyfile,
>  				   ENGINE *engine, EVP_PKEY **evpp)
>  {
> +#ifdef OSSL_ENGINE_SUPPORTED
>  	const char *engine_id;
>  	char key_id[1024];
>  	EVP_PKEY *key =3D NULL;
> @@ -292,6 +298,10 @@ static int rsa_engine_get_priv_key(const char *keydi=
r, const char *name,
>  	*evpp =3D key;
> =20
>  	return 0;
> +#else
> +	fprintf(stderr, "rsa-sign compiled without engine support\n");
> +	return -ENOTSUP;
> +#endif
>  }
> =20
>  /**
> @@ -327,6 +337,7 @@ static int rsa_init(void)
> =20
>  static int rsa_engine_init(const char *engine_id, ENGINE **pe)
>  {
> +#ifdef OSSL_ENGINE_SUPPORTED
>  	const char *key_pass;
>  	ENGINE *e;
>  	int ret;
> @@ -371,14 +382,22 @@ err_set_rsa:
>  err_engine_init:
>  	ENGINE_free(e);
>  	return ret;
> +#else
> +	fprintf(stderr, "rsa-sign compiled without engine support\n");
> +	return -ENOTSUP;
> +#endif
>  }
> =20
>  static void rsa_engine_remove(ENGINE *e)
>  {
> +#ifdef OSSL_ENGINE_SUPPORTED
>  	if (e) {
>  		ENGINE_finish(e);
>  		ENGINE_free(e);
>  	}
> +#else
> +	fprintf(stderr, "rsa-sign compiled without engine support\n");
> +#endif
>  }
> =20
>  static int rsa_sign_with_key(EVP_PKEY *pkey, struct padding_algo *paddin=
g_algo,
>=20
> --=20
> 2.56.1
>=20

--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--BQX39xuZIw7YwKEn
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmshnCEACgkQhP3B6o/u
lQzpcQ/9E5RxsqDCLA1jEZzAMeio8c4/ahCZITbjDYfP+pbdWhCig9rjpjTRqQhI
39B+LaG06kmSQUYkl5Pijkk+vSCS40Dcrtq2XasNYRVx9fqrMFnTiOLG89u/Xad+
/LP3Wk4OqnAzGubzsVeCDhcr21sdK5X+x6PXsHcbGGwAjmQ6Zf4bgUX9JCgRDso8
8ryQzXd6ykbBr7vbv5SRUZf64X5bqE0C9e6ZWpWNNRUwoSpjbMmipkBE486frPPH
pazOw4Ffsgc/4ChkgQfcBQAoqhGmfxoGbMzU2jljMLli3au/2xAOZqOXaE2Yei84
EL+MptOwNR6kQd2w3c1rXCoQMeBUl+EIOiTi6Jxpb0sQel/x2UyqNZ5avxX5jrOh
ZoCKMZrcmO2WRTQGHUKPffynudSC8eFRWl7P5jJRuLtuK4mUqIwDJqg04C5pqRhC
gsiDHt8TL7CQWU7k4ipi5jTmkNI20PS+gGDcJwznwqTGqfB5klWOrzL4pCNHknxH
FnlUo7IKbiaFlB7QkY7lHa2ZiFxujUjGzIEuW4W3Sj/BbQET+IilBeZL/EU1N4zQ
lbRyYe9Y5Uy2pqTDaFR/R2NcJSsmErjdlzFdGiTXBPYzXJFR4hvkco6MxEhbo3Tt
rGvnnEnLcijsA1xQpS/rzUbukUO+csEXLSveZX9M3ZFEQeH19f0=
=EKMQ
-----END PGP SIGNATURE-----

--BQX39xuZIw7YwKEn--
