Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDD2606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vhjTLc/2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oG6X++uP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D0ACE86179;
	Thu,  3 Dec 2026 17:09:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iXYbuY0fslEf; Thu,  3 Dec 2026 17:09:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9816786137
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796317795;
	b=rWYmoqxneT5mhASnBtLBbytHyk2cP900A+ePe76oOqQVa1jTbgbbQeqX74bq6RVqKzUu
	 111TfG+unMylFZijX1KSZrcQRMRBkBfbeIuhJ/cfC3g8dxJN26iOTK6ulEdZojT/sIabM
	 EVdXo8kcI7GO5/+T6/OMkUuqTosPwZy+EXBBQfFWmh+syd/QRLCLjE7wnOBHeBIc6unN8
	 Lw7bkcyH2hD5MzWKPsIeWGo7tvz0uJXqglh1JwxGGYCmw5+DJbMoMhMgos7DqO4DVBbCw
	 uPny8E7T52jbJgJm1AW33RtzfpXtryR/0ZVkm+h+RE1JDxLLQseb+lKIIftsWR/oP+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317795;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=oBqJOH4SXx+8WcaOkErM4xRQlpzZBb0qMa9kckva+ac=;
	b=BaUr9zZt5w594cAQZuRyI69LSZZSP/jncMYfYxDK/fDujK+aqI3man3Ubiyglbq9l/FH
	 C9NnFw00/540lNs0RaxNWpmC+zlxK4xXKdhMJH6VPtgYJeBpE8dorA/l/KeAWzTlfPSx/
	 yeWHDi4kQcsPuA3NdB+SFBY+5tSSg98t8xqAa/RTjlfMjMAWuRq+vLAA0Ujm2QeS6uk8X
	 60H4ncwaadVYjnp81WPnszQYDwscPNGhvLxF6i7DxxXqkXrh1eJRmwz+Pu0FO1Nk9VP9Y
	 /ZSF6W9FccjBHLc3O9C4doqpuzGUt+EOfBLiwjAaJ02LzqJURM1mnOv5xz23qNCqvyg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796317795;
	bh=oBqJOH4SXx+8WcaOkErM4xRQlpzZBb0qMa9kckva+ac=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vhjTLc/2QM2f3AGxqMKUxm5icecX2PO8V4vz4WOadlf+tcZRs5j6SDFVMZAQzvQii
	 rTStJ0nujA84vf4bsmmJNdqCKfbSedrAIPIzU5De/2kIqIHoU5OT8t+6OXjPaJL4p6
	 hAR/qBwe2FxR4gjU4p3fq2tRWXhBkXIUY0KP1bVrQYKqLuyqX1toWut3PhHPH8o/Sy
	 sEF3mH/FToj1DTLEnx+/Sn2mlPtFpIUYrK6ORr/wI+B5AjlS95Kfx8+lRnY56L3SQx
	 5+tiPw7BUl6vK3rKcb4DfdiPibCfZCsgVfuURMG5lUPvUuvNd4VTNtrsqqGjcvGsim
	 7zNhqaMM5KWzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9816786137;
	Thu,  3 Dec 2026 17:09:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 17079109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:09:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 073F840344
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:09:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N1auSUvohNKD for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:09:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A588C40060
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=oG6X++uP
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A588C40060
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:09:51 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c525857cddcso12973166b.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796317790; x=1796922590;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=oBqJOH4SXx+8WcaOkErM4xRQlpzZBb0qMa9kckva+ac=;
 b=oG6X++uPevPTpeD+eOl26oBnDtYKSlXJjRr0mFVLlNXXX5Tw1E0O9uK4/c92Xc+vOU
 xqxuEUVbuCQsOEsOckTAaSEUfeyN0zgWPzR0pnj5FtlllPubrp2PLvcOgWQgnUbUjzGU
 IBnSUQbGTnO+o1mFT+0geq0cO/IF4A1sjSYDuZJn714rUc8xzVzASv8ndWDueRobB2KS
 E5pNnM/IB0UGhr8X5EMaoQV5Kfqc6YJhJYDEyfD3MPbvkVTp4Ywe9mL3xcLO/kf3dQLy
 +LUYb0gaCFoqv2EieixVHtY6pM08dHumQnxd/VttrlhzYZNQxp07ve7RIe6lYJ/Qiyt8
 1XYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796317790; x=1796922590;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oBqJOH4SXx+8WcaOkErM4xRQlpzZBb0qMa9kckva+ac=;
 b=cnB+isqre54Enu/ito3h9v8kjulRBga6Rcx9Vr8bLSEtDs2u3mD2Ek4xLX037k7FAo
 O5d7qjKzS8JBYDBVdKg+ZAaLPepjmRjawE1W+J15wNK52Ugs86i3G1OmCmtY//kF4bvb
 fd+hJ0zVMHZP4WkrEuSWqqqol5QkV5xQTdT9xScSq2Rfv+BwOJwOjiLVRfQWTjwqGrSq
 i6VYsKlw3xc0qbzFBFZr5zk1WofzFeyEZRDUwYXmTw98QJGWdnPc8dVpS48kFtYp11NU
 n6w+FPKBPeSbQ5qMtneWBW7ojfY5OKaEptDh+kLf8RsGCO+FmWBKYLuqplmfT6lvbrv9
 49HA==
X-Forwarded-Encrypted: i=1;
 AL+hErHLVru3nrmGQPvt8enEcwXyMM5CzcHfdlnz1Qk1RIN+CcqElhaMADCqQv2ij6Qx50UtqriqovE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8MHktq2HB4JWoLPfbxqwsm/ZLe77w1tBbxr8cgfLLQEXVvobgf
 hyeIkUKCzxFlXErc5JmLdVkqw8MDp03VocGyeJsk97Sdm3WOSlfOoyq0xSqhlvkg4zbIdQbMU8I
 NI/S3qlf65vz3YjACGaS2pp2RlbwBoHQ=
X-Gm-Gg: AZFdTZfv7Kwgyty6LUh40V2Ne8dwr5YpU4jDJ3ztNXopkkD4/8tMAmEQZjp0Fwfh3de
 qTiLN5xLG6GCjUucripkA0mL/bwNkSdBW6E1Hd0rcxsjUrqSt9LVaTJeYebArZVOpD+1KEs0b0q
 OMI+0JzhNTzWha/Q0P6q9dbJ8VolepshROAlBRHmgVjArsOSEkeoMzOePS1C3nYz1QYIPscQHqP
 CDRfZeiXZ4nskV97wYiRvo/szSwrRg01qXkZ9VgiBH3As13RqgTU/ZsAl9f0lNKd651QxTw+GKT
 Jszw6CT6ai6l2mfgKiWv2Q7ctn2V/uLMFlAaGHzkrISY1zGbgZXyC3fUzs5QWfFLHxS7y87c39W
 vymqOSQbK2n7aG6FfqbzqcNju4eCZz/e26e6JzA==
X-Received: by 2002:a17:907:3ea6:b0:c52:5860:87f6 with SMTP id
 a640c23a62f3a-c5258608854mr39307466b.22.1796317789973; Thu, 03 Dec 2026
 09:09:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de>
 <20261203-openssl-no-engine-v1-2-bf7928ad90ac@cherry.de>
In-Reply-To: <20261203-openssl-no-engine-v1-2-bf7928ad90ac@cherry.de>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Thu, 3 Dec 2026 18:09:38 +0100
X-Gm-Features: Aa3M54o5ez_mWJ0MmkqpAU47OLUnaBoA5A8UOlI3hdw4bvmFmcWrIJ-HiIdGA-Q
Message-ID: <CAC928HZHkdsPU6CZLN5-+H4oXcHNZfEibFQsVKUn3isoSzbY=A@mail.gmail.com>
Subject: Re: [PATCH 2/4] lib: rsa: drop support for engines when OpenSSL
 doesn't support them
To: Quentin Schulz <foss+uboot@0leil.net>
Cc: Philippe Reynes <philippe.reynes@softathome.com>,
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>,
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>, 
 Enric Balletbo i Serra <eballetb@redhat.com>,
 Mark Kettenis <mark.kettenis@xs4all.nl>, 
 Tom Rini <trini@konsulko.com>, Aristo Chen <aristo.chen@canonical.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Marek Vasut <marex@nabladev.com>, 
 =?UTF-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin,

Il giorno gio 3 dic 2026 alle ore 10:57 Quentin Schulz
<foss+uboot@0leil.net> ha scritto:
>
> From: Quentin Schulz <quentin.schulz@cherry.de>
>
> OpenSSL 4.x has dropped support for OpenSSL engines in favour of
> providers.
>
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
>
> Now, the user may still want to disable building against deprecated API,
> which they can do by defining OPENSSL_NO_DEPRECATED_3_0 constant which
> removes all ENGINE API from the header[6] so we need to handle that case
> as well.
>
> OpenSSL 1.x-based and OpenSSL 3.x-based (without the trick from Fedora,
> and without OPENSSL_NO_DEPRECATED_3_0/OPENSSL_NO_ENGINE set) distros
> should not change in behavior (or at best, simply build again, without
> engine support).
>
> When rsa-sign.c is compiled without engine support, requesting an engine
> from its API will hard fail. This is to avoid silently signing with a
> local key if one somehow matches the internal name used in the engine
> (via -k). Using -N when no engine is supported is expected to fail in
> all cases.
>
> [1] https://fedoraproject.org/wiki/Changes/OpensslDeprecateEngine
> [2] https://src.fedoraproject.org/rpms/openssl/c/e67e9d9c40cd2cb9547e539c658e2b63f2736762
> [3] https://src.fedoraproject.org/rpms/openssl-pkcs11/blob/f41/f/openssl-pkcs11.spec#_28
> [4] https://src.fedoraproject.org/rpms/openssl/blob/f41/f/openssl.spec#_456 lines 456 through 469
> [5] https://src.fedoraproject.org/rpms/openssl/blob/f41/f/openssl.spec#_458
> [6] https://github.com/openssl/openssl/commit/d43788bd207dd7e9ff0feb9dc981496b217809bb
> Reported-by: Eddie Kovsky <ekovsky@redhat.com>
> Reported-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
> ---
>  lib/rsa/rsa-sign.c | 24 +++++++++++++++++++++++-
>  1 file changed, 23 insertions(+), 1 deletion(-)
>
> diff --git a/lib/rsa/rsa-sign.c b/lib/rsa/rsa-sign.c
> index 0e38c9e802fd..82dd161155ee 100644
> --- a/lib/rsa/rsa-sign.c
> +++ b/lib/rsa/rsa-sign.c
> @@ -19,7 +19,10 @@
>  #include <openssl/err.h>
>  #include <openssl/ssl.h>
>  #include <openssl/evp.h>
> -#include <openssl/engine.h>
> +#if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE) && !defined(OPENSSL_NO_DEPRECATED_3_0)
> +# define OSSL_ENGINE_SUPPORTED
> +# include <openssl/engine.h>
> +#endif
>
>  static int rsa_err(const char *msg)
>  {
> @@ -101,6 +104,7 @@ err_cert:
>  static int rsa_engine_get_pub_key(const char *keydir, const char *name,
>                                   ENGINE *engine, EVP_PKEY **evpp)
>  {
> +#ifdef OSSL_ENGINE_SUPPORTED
>         const char *engine_id;
>         char key_id[1024];
>         EVP_PKEY *key = NULL;
> @@ -156,6 +160,10 @@ static int rsa_engine_get_pub_key(const char *keydir, const char *name,
>         *evpp = key;
>
>         return 0;
> +#else
> +       fprintf(stderr, "rsa-sign compiled without engine support\n");
> +       return -ENOTSUP;
> +#endif
>  }
>
>  /**
> @@ -230,6 +238,7 @@ static int rsa_engine_get_priv_key(const char *keydir, const char *name,
>                                    const char *keyfile,
>                                    ENGINE *engine, EVP_PKEY **evpp)
>  {
> +#ifdef OSSL_ENGINE_SUPPORTED
>         const char *engine_id;
>         char key_id[1024];
>         EVP_PKEY *key = NULL;
> @@ -292,6 +301,10 @@ static int rsa_engine_get_priv_key(const char *keydir, const char *name,
>         *evpp = key;
>
>         return 0;
> +#else
> +       fprintf(stderr, "rsa-sign compiled without engine support\n");
> +       return -ENOTSUP;
> +#endif
>  }
>
>  /**
> @@ -327,6 +340,7 @@ static int rsa_init(void)
>
>  static int rsa_engine_init(const char *engine_id, ENGINE **pe)
>  {
> +#ifdef OSSL_ENGINE_SUPPORTED
>         const char *key_pass;
>         ENGINE *e;
>         int ret;
> @@ -371,14 +385,22 @@ err_set_rsa:
>  err_engine_init:
>         ENGINE_free(e);
>         return ret;
> +#else
> +       fprintf(stderr, "rsa-sign compiled without engine support\n");

This fprintf() in rsa_engine_init() is probably enough, as the other three
functions are never called when rsa_engine_init() returns error. Therefore
the fprintf() call can be dropped from the other functions.

Regards,
Massimo

> +       return -ENOTSUP;
> +#endif
>  }
>
>  static void rsa_engine_remove(ENGINE *e)
>  {
> +#ifdef OSSL_ENGINE_SUPPORTED
>         if (e) {
>                 ENGINE_finish(e);
>                 ENGINE_free(e);
>         }
> +#else
> +       fprintf(stderr, "rsa-sign compiled without engine support\n");
> +#endif
>  }
>
>  static int rsa_sign_with_key(EVP_PKEY *pkey, struct padding_algo *padding_algo,
>
> --
> 2.56.1
>
