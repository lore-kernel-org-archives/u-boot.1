Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518A5606A31D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 01:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sqApbpUv;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=kKnwkzJu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 30FA760B7C;
	Fri, 18 Dec 2026 01:04:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fKXQPIhZ4bAA; Fri, 18 Dec 2026 01:04:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1265460B8C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797555862;
	b=E1I2MQ3FwKR42oOh6aRFMd799gALZxO7+L85FXhkIUxNX42McvmUPw0oMAUwFSO66Wh7
	 7PBd2KzHHVJF473+nkB8geJRkJV2gi+MgeJgmD8oEBD0xb1m7VCosyY3FzSCIHPczWp7+
	 lRZ/WotFfMWdEosf03SVK+wm1awOndzUdkQIiX2UEdHlTgXchZnn8/8w7IdglfMr6avhR
	 bSi4Uz6qlj3/GjSbbRehvL6Xuz+uAX8NmzgY0nw8+OQLIV3VVV2+a/Tw67Kvatq1cdpLw
	 ERS8eyS/Af6n0qJLLjX1qYGO8MFogeQzDQ8bTCAbaH1uFWy9022gMVu0MHR+cmmyK/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797555862;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=kfrLmKJCEg77o/K8Z6adv3wQPO5ax4jdBmCGvij4NWo=;
	b=ZbyPRVsxakX2NRbBsBdV0YzrAlSJe1qu8Q1ZSAdMXouuo1gCGdeAlrjLtUFWbOVFZENT
	 LTVAKENBVFRBTflw54pGuR6We2IAwsHMv0xRRGDuIEf8ALZXgGOfyW9X+fUhYl2LqX8xB
	 0ZvZ9mYsObE57k/dVHfClZAgjMvNoYxAM3Ng43Fl853MM19xo54hX8vGJYRkXIQGnhGj7
	 /wiYXgtSDZT+vus7WZCMNQ3Oozhu2xvVxdnPCPISZpLTzHE4A9Bwa6rScvYuNAMFVTLM5
	 dLJ5lgJaEJp2vFFCkQD4Tdk5q9zfIzNPkcW6zIKYqt6tZhnOTBpUUE+KPsGFnRlhnig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797555862;
	bh=kfrLmKJCEg77o/K8Z6adv3wQPO5ax4jdBmCGvij4NWo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sqApbpUvv0iRrK/S7rMBMNgbJejnSvO6M320dDmVnEdlnbQdzVTKEnOynaoXWHlR2
	 +Pe8tngdkI4EyDFcTa9MIqTz3pbE/cb0WhO01oUq+9tXLw6/5MZXWz2XudqNXVTPJn
	 263vY6vHZB+NdZB0cIQGxf1QLWxE9YWtJw/+5sBOfwWUKRfJC5sfs7VlwAyknNo9W2
	 yK7jm5md4OXI7DB5/qkUp4gIzYZpmJGGaYgN3lsQnQH/FnY52/58MDLVUXXzG+zD7/
	 0P0gZatYEe0WboMHyF6wpWx9MQHvuXMKTKCKj9NuR5XM7JKAyfSTIXmFMnOmL2gXh1
	 +UfmZ4OH8tevw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1265460B8C;
	Fri, 18 Dec 2026 01:04:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9430B2A8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:04:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 863C940CF4
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:04:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kBXQu_aOiBqJ for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 01:04:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8723340CF0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::2;
 helo=mail-oo2-x02.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=kKnwkzJu
Received: from mail-oo2-x02.google.com (mail-oo2-x02.google.com
 [IPv6:2607:f8b0:4864:31::2])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8723340CF0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:04:19 +0000 (UTC)
Received: by mail-oo2-x02.google.com with SMTP id
 006d021491bc7-721052c5f4cso257458eaf.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797555858; x=1798160658;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kfrLmKJCEg77o/K8Z6adv3wQPO5ax4jdBmCGvij4NWo=;
 b=kKnwkzJukBQ52Sy8X09csVuOEhNjGlGMR4uw+TQ5SAsSS0i817CjyPL5OjJPmeQW2A
 F44TMd7OirwgrlUJqEYK2AOGH1KoFXZTU3icnOSPiEF3r8oXbGw/amAytdQHYHrmEdlj
 lVL1nnE6M66vFurX5r0cfOakt0mGac4J5MOgA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797555858; x=1798160658;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kfrLmKJCEg77o/K8Z6adv3wQPO5ax4jdBmCGvij4NWo=;
 b=M2U8g+hG7/F1gIhUSy4aUfckOFQKSShpcWKcaFfQjVRRu7D+U/x8rqvS+3eIyZN9tZ
 JR9tGvSUf5PQJZy9iXqR5GMiWcKmfOI0bDZTy+vZVE5fK1+U7o62rzlCMDA7PyPy4RZ4
 bVlmfIqTRUUzXD6j1dykGevWDlaXAU5ffD0zGWOMCYDD2w1+r9RBACtCWugiXtzF0Oxq
 Gpjh7y0M8ip0Vn7OE75Kn/FFJxAca/7MwbWPj2ySboMLWjcddnCBtaCiCYMIFtwGr5Zc
 cjkXpg0vBgtwEceiV27Gpl8zw/E6suVyTpy5lrB96NWIaPHEfKJ4g53MkpXdo3CLYi3X
 oC3w==
X-Gm-Message-State: AB4q+uGK2/bVj5BRDUARd1HbJYKSTjvOhLQZP1+xsHgWI9Vaquc1om5a
 BMLyRoByVbVhPoizWbfuMG7dLi3SDA+OfvJcYiyemifQynErUnExZS/zvIQ5xBD/apA=
X-Gm-Gg: AZFdTZfqWHpHZTdHinW+NmARrbkCTt3rj6I6EOm3XkbOLKc+pipQNnW7/JCUys3NwRQ
 lbMi69Mu4Q3PYz4bBzW+ukuIt1VrER5OWdjVybMOnEPb2RmLlKl+iIy2ABOEF4VQMstOXWC7i0v
 mw3RDzDNGCJtBsCGl2rC5X3qNyn5RTijCPnrrgRwBpuJ2Ka52h79yjV/EWEWOJTYOzSn3xCVZuw
 iYq16h07ErgqkBtf2krTs5VwwS4AmLXNpKkTFQR2eyXnthwMHeY0BTsrDl5WISGFYss5o94FaNX
 AFIbMF0f2oir9aCEb90TO9YnNjEmF9mx/Wyh9N0YPLIoRjs6nFR4uRfGNBmJXlNWW4G4kfLpdU1
 6JgS6kwb1OjF54bpT8RH8ey8nT3T5F8e0GV3BKfNV7hwHEyKfQIXM5+O6n+67dNG1I/A6tKUgRX
 MahljKyEp0igtL0D6CLkfs4GHIM9yIxA7hTh50N0x7XELjVZyZ4HrtvV+vCyYzNSlGLC3nRrsw4
 Of2ImD9hgo/f7Pic7ZoFtMJB5YD6wG7camSQn3Ns4wpVUsTV72yEgJ1zOL1PSCqMwyY+v6dJvd5
 0f5bYqBDi8FF3Hg7MbQAjd9abPZzVSqYZ//WsOIrhIN3YwHFmpoKXDJYtKibOLDXFJ1vpsw3ARK
 KwKXTeR/ysQMj6hPzlxQo9EXjQv3itY80F7pfh+cBTRvj8ndrSzzmTTWHpQCiiGrgL+APNI9hJM
 0Q7IZhFnsgUX8t0cwRagMsQAOQnuva3zFWRPdykYZ5YaT80ePYbqZ/
X-Received: by 2002:a05:6820:1789:b0:71a:fcbf:2476 with SMTP id
 006d021491bc7-725d4f960d2mr2381762eaf.14.1797555858035; 
 Thu, 17 Dec 2026 17:04:18 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86618ab6da5sm7114516a34.0.2026.12.17.17.04.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 17:04:17 -0800 (PST)
Date: Thu, 17 Dec 2026 19:04:15 -0600
From: Tom Rini <trini@konsulko.com>
To: Raymond Mao <raymondmaoca@gmail.com>
Cc: u-boot@lists.u-boot-project.org,
 Philippe Reynes <philippe.reynes@softathome.com>
Subject: Re: [PATCH 02/25] mbedtls: Split the TLS and TF-PSA-Crypto
 configurations
Message-ID: <20261218010415.GL3263933@bill-the-cat>
References: <20261217222424.834621-1-raymondmaoca@gmail.com>
 <20261217222424.834621-3-raymondmaoca@gmail.com>
 <20261217225846.GK3263933@bill-the-cat>
 <CAMDkj5wjU=7Xc44t0N-y0wWNL7N4EFDq15VvuzxNDi8=d4YTdw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="HOCWIqyknpIKWjPT"
Content-Disposition: inline
In-Reply-To: <CAMDkj5wjU=7Xc44t0N-y0wWNL7N4EFDq15VvuzxNDi8=d4YTdw@mail.gmail.com>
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


--HOCWIqyknpIKWjPT
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 06:13:20PM -0500, Raymond Mao wrote:
> Hi Tom,
>=20
> On Thu, Dec 17, 2026 at 5:58=E2=80=AFPM Tom Rini <trini@konsulko.com> wro=
te:
> >
> > On Thu, Dec 17, 2026 at 05:23:59PM -0500, Raymond Mao wrote:
> >
> > > MbedTLS 4.1.2 delegates cryptographic operations to TF-PSA-Crypto
> > > 1.1.2. Select PSA algorithms and key types from the existing per-phase
> > > options. Keep the protocol and certificate options in the MbedTLS
> > > configuration and avoid enabling the upstream defaults.
> > >
> > > Use ephemeral ECDH for certificate-based TLS 1.2 connections. Static
> > > RSA and ECDH key exchange are no longer available. Keep the RSA key
> > > pair option needed for the X.509 signature OID table.
> > >
> > > The following patches update the build and callers. Apply the entire
> > > series before building configurations that use MbedTLS.
> > >
> > > Prerequisite
> > > ------------
> > >
> > > Before applying this patch:
> > >
> > > 1. Update the MbedTLS subtree
> > >
> > > Run the following command from the U-Boot source root.
> > >
> > >     $ GIT_CONFIG_PARAMETERS=3D"'merge.renormalize=3Dtrue'" \
> > >           tools/update-subtree.sh pull mbedtls mbedtls-4.1.2
> > >
> > > Enable merge.renormalize to avoid conflicts caused by the CRLF
> > > to LF conversion during the initial MbedTLS v3.6.0 import.
> > >
> > > 2. Import TF-PSA-Crypto and pre-generated files
> > >
> > > Starting with MbedTLS v4.0, the cryptographic implementation
> > > has been moved to TF-PSA-Crypto, which is maintained as a
> > > separate Git submodule.
> > >
> > > The official release tarball contains TF-PSA-Crypto and the
> > > pre-generated files missing from the Git tag.
> > >
> > > Download mbedtls-4.1.2.tar.bz2 to /tmp:
> > >     $ wget -O /tmp/mbedtls-4.1.2.tar.bz2 \
> > >           https://github.com/Mbed-TLS/mbedtls/releases/download/mbedt=
ls-4.1.2/mbedtls-4.1.2.tar.bz2
> > >
> > > Remove the Git submodule entries and extract TF-PSA-Crypto and the
> > > required pre-generated files. Exclude the upstream test framework and
> > > unnecessary generated test and example files.
> > >
> > >     $ cd lib/mbedtls/external/mbedtls
> > >     $ git rm --cached framework tf-psa-crypto
> > >
> > >     $ tar -xjf /tmp/mbedtls-4.1.2.tar.bz2 --strip-components=3D1 \
> > >           --exclude=3Dmbedtls-4.1.2/tf-psa-crypto/framework \
> > >           --exclude=3D'*.generated.data' \
> > >           --exclude=3Dtest_suite_config.psa_boolean.data \
> > >           --exclude=3Dtest_suite_psa_crypto_storage_format.current.da=
ta \
> > >           --exclude=3Dtest_suite_psa_crypto_storage_format.v0.data \
> > >           --exclude=3Dtests/include/test/test_keys.h \
> > >           --exclude=3Dpsa_constant_names_generated.c \
> > >           mbedtls-4.1.2/tf-psa-crypto \
> > >           mbedtls-4.1.2/library/mbedtls_config_check_before.h \
> > >           mbedtls-4.1.2/library/mbedtls_config_check_user.h \
> > >           mbedtls-4.1.2/library/mbedtls_config_check_final.h \
> > >           mbedtls-4.1.2/library/ssl_debug_helpers_generated.c
> > >
> > > 3. Complete the subtree update
> > >
> > >     $ git add -f tf-psa-crypto library/mbedtls_config_check_*.h \
> > >           library/ssl_debug_helpers_generated.c
> > >     $ git commit --amend -s --no-edit
> > >     $ cd ../../../..
> >
> > This belongs in the cover letter, but probably not the eventual merge
> > commit (and I'll ask you to send me a PR with it all, when the time
> > comes). The update needs to be done as the first patch to restore the
> > original codebase, the above to re-sync, and then this initial patch to
> > configure things as the starting point.
> >
>=20
> Thanks for the quick response. Yes, you are right - This part should
> be moved to the cover letter. Will do it in v2.
>=20
> > [snip]
> > > +#if CONFIG_IS_ENABLED(MD5)
> > > +#define PSA_WANT_ALG_MD5 1
> > > +#endif
> >
> > Why define foo 1, and not just define foo?
> >
>=20
> TF-PSA-Crypto defines PSA_WANT_* macros with a non-zero value
> when the corresponding cryptographic mechanism is enabled [1].
> This allows them to be used in both #if and #if defined()
> expressions. I'm following the same convention as the upstream
> psa/crypto_config.h [2].

OK, something else for the cover letter then, thanks.

--=20
Tom

--HOCWIqyknpIKWjPT
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaySGggAKCRAr4qD1Cr/k
ClDiAP98xXcW/DeoYhH6PsiynHz8TEBQAYJY9wMVd0Z3hjzbQQEA4ApK9cP4tsgF
SWK+SpElK0/YSrsZCBU5I+Dk15gTlwQ=
=TndZ
-----END PGP SIGNATURE-----

--HOCWIqyknpIKWjPT--
