Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51214606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MVMyA+nk;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Dbbv+W77
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1F63482272;
	Thu, 17 Dec 2026 22:58:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cmr2N5w_QoIN; Thu, 17 Dec 2026 22:58:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3ABF38225B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797548333;
	b=svcSqad8uV7hscyFeJehpY0t+jdLLaBT6wLERdsEwdVxWemxVypE4EC7R3YDnz+7mAHX
	 fnfknLRN9cGwqVNbGmWojawHYpcNVS7AP0NhcZXs5vmwGNG8FCrIKc3mDru28fJyWlsTd
	 e/k5o5oM3t4oLdrLSaKbc49Xrug+WrmOgkNZ42eBFClZa0mHkXe3aCWkT5H6WNd3RJC3G
	 sYMl4+0m+tcj8q0G0zxP8wxNx9CcWAPS9JHAqRb8Okh9Wvy38KShYMm3fxtWmoKz010m1
	 MsO68Q9XsEbPtTFhZi6jE1FdGhBevrg1/6KHvKIh5zqTXGatYMfRplOEu0D1B7RQCeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797548333;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=FxR+WZRW59smVsqo+vEGA+I4j3+vMU+UHP3zeGR9hHI=;
	b=LQ20/hdW5Q+AqKTtB+/alPI9catt4yIP1xlEEfuKYBdYlKwEDxSdgOJZWz9L1PONdrqY
	 +zmveOPP9E3kQDl0LwmB3Q6Kw01fXcdgUQnR5S/xJ7qJRgQfNgkdcAolBSayWziKUibFv
	 s+qDK/mwdA2uhNF77py9Cl4bcWW4doTvluJr/JMq8+wNO7vm51MlNgPK6hvFlcR7gvSlK
	 P5qM3sE3+kR9I86Gt9KobdRyq07U6cHUlMFCuOUqnCW5fp36I60j9V6FzHEI4VL/WnuJW
	 jJZbWqHLSYOjoIcwDrNEkEVAuU2HuNEu28FOsJf3tUD5d6+zwEiR3jm/wu/jilkT9ig==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797548333;
	bh=FxR+WZRW59smVsqo+vEGA+I4j3+vMU+UHP3zeGR9hHI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MVMyA+nkmfVIDWrCxae0LU+5pbU+I4N5ia9iDCuAP+3YhxDUbsbj5joHZUpEzslhH
	 j1toBmWHtATfUHmi1bP9AaB1l4e9uBDNfy5fskuF6XJWJo2qeUr1l9XzsnsSmqaYRY
	 i0BEiDbpJAe8fW518RvuuPiAnUB5o6uA38qw8kKLxW/bS3VE4dlrAG8PQh/Mu241Vn
	 spjLN9vi7hyD6yXnnyTTGOYPwejK2xp46+3AYmsXWlCMwKmc3i4+R9mJCk4BUFEOJF
	 QBBFffizYb0fDzJidloyTqLDqijYrlGD9Mj+R9CtJ9rYnnRi44u5zsZXRyJ60dE/9X
	 D/Q8k3Sb+1LKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3ABF38225B;
	Thu, 17 Dec 2026 22:58:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A016C6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:58:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 27A2A60BB9
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:58:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ICpoFwDgi1DS for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:58:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0807A60BB4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::4"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::4;
 helo=mail-oo2-x04.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=Dbbv+W77
Received: from mail-oo2-x04.google.com (mail-oo2-x04.google.com
 [IPv6:2607:f8b0:4864:31::4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0807A60BB4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:58:50 +0000 (UTC)
Received: by mail-oo2-x04.google.com with SMTP id
 006d021491bc7-70399d7f076so507920eaf.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797548329; x=1798153129;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FxR+WZRW59smVsqo+vEGA+I4j3+vMU+UHP3zeGR9hHI=;
 b=Dbbv+W77/c6VaEoZzL63S7sCV+CgbK5lTxZ5Il7l44/82TQ8GlkQgbXzgB/ZmEMbdo
 UN2KouijKBXWEn5OS5r0pS7JVHcN/GcmXzN+3nu9ojPfeLDCJ6bM3f+E/zztSHNOARHd
 cHWocfd0lg9lSNvjQWibXrEpfiX1a4bMy2yOc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797548329; x=1798153129;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FxR+WZRW59smVsqo+vEGA+I4j3+vMU+UHP3zeGR9hHI=;
 b=X6wQXVbtPIyozSzGFTxx5XPz96WE6QJn66aY6x0Oa92LVrct/Q9xjDXCD6vIOqseeI
 TvPhQslpnHKlJyb7Bp147+WHs4h+djI/Y8jrH4EoeDzgC8MRbuVv5JqZX2cTGcJc1IGy
 jZN7RzgGtVj/oC4tJxukqnysWDx0GifuAbcoNtV4z56xibH1kKCF9y3r7jXHlXGPOGPo
 VxPEx6kCJ+Qja6A1DjBVWWQ4PI/Yelk6eS1nsFd5diPWpNZcefoUawgUPF6+Xmq/9Aec
 4PEt7BcnSIX8Okq7L0IkkCubkVafcvRlQ1CoCb5u/6STLwMZH3IJ0ZReIKiogJH7fB9Q
 kLng==
X-Gm-Message-State: AB4q+uEBJ0a8THBEh1STXcbcatWX1hDCU8JdPwZWoc+6IpMR0INgb8Uz
 Cy1aocWVhieIma0F2G07ccE6naST5uO8DoiYGHKjc/HF7OGnaWGMjYeUcFb2so1yEP0=
X-Gm-Gg: AZFdTZfkIvPF2I8atcjN2BQWA2nzWSf1+sf+qbdgCRDKvJEbJUGkleW6P2vQwIScGv9
 bbuBPKgCKdNyu2NJrLFY7kr7GJsqfrPedRYsWT8k8QXhQf/lQNIrWSlTTEQJ7HHlb94fMsQB+/i
 dBtKIElSB2lSS3AMSbRg52ksXl8yjxAU+oxHg+CateA7Y4uBu+2pfGlq65W0IJjj5wN3EShwSwj
 OJLidpYQ8vQooPmBA8eeuiuE9T0H13Ncehotdhoui5ZC4yAhb4USiGLBaXWsv/xdPgjACm7/9jT
 J+bm8Y5zmuwPiO3yQAxUNHDGkxN5w+40xsv0VHvVMLDBXcBkbO6R1jzUizirkoJrfRXCRYPfNs0
 fn3nt7rizmPlC0o5EfMImHuMMjDdc4vPIXqiG/48Lvk+bL0KsxOkavZi+UHwFod03IydOYa49Em
 akcSYBdviZMd1GylR6bn5gCX9F31YXVHF/BjX36LMZ/soMRQdxM+uyg2hIsCP/fA5uSmzdcPAWA
 d2uV4E2sdlwZofQG9kZwsD+JiRnqwb+8B30XjtxXynCg7RCh0vPgy0lCNtyupVwotZ9CM+nMANc
 /w6IQcuUEmAKnXkevXcIeJhOmxdEfTsltiOh2R6qPD+PskX4b1LOZPR606UA5ZiMsZI6yg/+RJC
 blUPdqQQXVEGJszsS3TPPorgBxYkgpxvF8J630bQvOw1+e1jHM48HVSdMZOZIACMEqsZCdIMbI5
 PKtgRck/U3iO48n7y117Ge6YQMYMHUtlGFAV0nUeP3qablzfghodJa
X-Received: by 2002:a05:6820:1997:b0:71d:f9da:c1e8 with SMTP id
 006d021491bc7-725dab68e19mr2426793eaf.81.1797548329433; 
 Thu, 17 Dec 2026 14:58:49 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86596146f07sm9931458a34.5.2026.12.17.14.58.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:58:48 -0800 (PST)
Date: Thu, 17 Dec 2026 16:58:46 -0600
From: Tom Rini <trini@konsulko.com>
To: Raymond Mao <raymondmaoca@gmail.com>
Cc: u-boot@lists.u-boot-project.org,
 Philippe Reynes <philippe.reynes@softathome.com>
Subject: Re: [PATCH 02/25] mbedtls: Split the TLS and TF-PSA-Crypto
 configurations
Message-ID: <20261217225846.GK3263933@bill-the-cat>
References: <20261217222424.834621-1-raymondmaoca@gmail.com>
 <20261217222424.834621-3-raymondmaoca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="vbRiDj++7Xee0zw9"
Content-Disposition: inline
In-Reply-To: <20261217222424.834621-3-raymondmaoca@gmail.com>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--vbRiDj++7Xee0zw9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 05:23:59PM -0500, Raymond Mao wrote:

> MbedTLS 4.1.2 delegates cryptographic operations to TF-PSA-Crypto
> 1.1.2. Select PSA algorithms and key types from the existing per-phase
> options. Keep the protocol and certificate options in the MbedTLS
> configuration and avoid enabling the upstream defaults.
>=20
> Use ephemeral ECDH for certificate-based TLS 1.2 connections. Static
> RSA and ECDH key exchange are no longer available. Keep the RSA key
> pair option needed for the X.509 signature OID table.
>=20
> The following patches update the build and callers. Apply the entire
> series before building configurations that use MbedTLS.
>=20
> Prerequisite
> ------------
>=20
> Before applying this patch:
>=20
> 1. Update the MbedTLS subtree
>=20
> Run the following command from the U-Boot source root.
>=20
>     $ GIT_CONFIG_PARAMETERS=3D"'merge.renormalize=3Dtrue'" \
>           tools/update-subtree.sh pull mbedtls mbedtls-4.1.2
>=20
> Enable merge.renormalize to avoid conflicts caused by the CRLF
> to LF conversion during the initial MbedTLS v3.6.0 import.
>=20
> 2. Import TF-PSA-Crypto and pre-generated files
>=20
> Starting with MbedTLS v4.0, the cryptographic implementation
> has been moved to TF-PSA-Crypto, which is maintained as a
> separate Git submodule.
>=20
> The official release tarball contains TF-PSA-Crypto and the
> pre-generated files missing from the Git tag.
>=20
> Download mbedtls-4.1.2.tar.bz2 to /tmp:
>     $ wget -O /tmp/mbedtls-4.1.2.tar.bz2 \
>           https://github.com/Mbed-TLS/mbedtls/releases/download/mbedtls-4=
=2E1.2/mbedtls-4.1.2.tar.bz2
>=20
> Remove the Git submodule entries and extract TF-PSA-Crypto and the
> required pre-generated files. Exclude the upstream test framework and
> unnecessary generated test and example files.
>=20
>     $ cd lib/mbedtls/external/mbedtls
>     $ git rm --cached framework tf-psa-crypto
>=20
>     $ tar -xjf /tmp/mbedtls-4.1.2.tar.bz2 --strip-components=3D1 \
>           --exclude=3Dmbedtls-4.1.2/tf-psa-crypto/framework \
>           --exclude=3D'*.generated.data' \
>           --exclude=3Dtest_suite_config.psa_boolean.data \
>           --exclude=3Dtest_suite_psa_crypto_storage_format.current.data \
>           --exclude=3Dtest_suite_psa_crypto_storage_format.v0.data \
>           --exclude=3Dtests/include/test/test_keys.h \
>           --exclude=3Dpsa_constant_names_generated.c \
>           mbedtls-4.1.2/tf-psa-crypto \
>           mbedtls-4.1.2/library/mbedtls_config_check_before.h \
>           mbedtls-4.1.2/library/mbedtls_config_check_user.h \
>           mbedtls-4.1.2/library/mbedtls_config_check_final.h \
>           mbedtls-4.1.2/library/ssl_debug_helpers_generated.c
>=20
> 3. Complete the subtree update
>=20
>     $ git add -f tf-psa-crypto library/mbedtls_config_check_*.h \
>           library/ssl_debug_helpers_generated.c
>     $ git commit --amend -s --no-edit
>     $ cd ../../../..

This belongs in the cover letter, but probably not the eventual merge
commit (and I'll ask you to send me a PR with it all, when the time
comes). The update needs to be done as the first patch to restore the
original codebase, the above to re-sync, and then this initial patch to
configure things as the starting point.

[snip]
> +#if CONFIG_IS_ENABLED(MD5)
> +#define PSA_WANT_ALG_MD5 1
> +#endif

Why define foo 1, and not just define foo?

--=20
Tom

--vbRiDj++7Xee0zw9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayRpJgAKCRAr4qD1Cr/k
CiFfAQCoxUx4/LmLBR0D/0hc3FUc+SJ4de43cAjStEOhzK2BUgD/VgtuH82vopIZ
T3XJRKww93RN7lD7u4vKF2dqM5ym1QY=
=/jWj
-----END PGP SIGNATURE-----

--vbRiDj++7Xee0zw9--
