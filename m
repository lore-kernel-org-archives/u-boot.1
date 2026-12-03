Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F05E606A33B
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ys6Uqgyo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnpuSn1x
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D6D7865C4;
	Thu,  3 Dec 2026 17:10:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l6kUq9UHh8dd; Thu,  3 Dec 2026 17:10:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 68C9F86179
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796317837;
	b=oeBuGGVreoygV9Jg4Dtl85UuzV/7tgUPUcMUlHhgPQxUBXg+rI+r15efyxSJ/mo108IK
	 uQE8L69dAdJgXkWeFRaL7Zex7xlCU0EHn8h7IyYED6wIFghsSyRePvNUYTFxg9+ZDZUpo
	 sYXZyKZOheHmnYRTYpii455W4rvhhkXJX9ennAMu73INLnBYU2reL8R2olqzBZeCB/pYJ
	 dsHZQtFLoSs4xze+nIH95YHz1bGf+aE82Hc0hJCW+1HWk4ZDvpsmQJvG8h0ED1BFQI7kh
	 TldsWeNKubb+5Q9SSAUMQQMUJKbW3UFllk38CuCwz7JOpo6zsMBphN/Fu6K8QTHaI2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317837;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=0yWqBcaCyspkiyeAyksJDQ7toSuM+H/l1/vlAKzzVgU=;
	b=RMFEG8e/Z1o2+MCfJYiWDR+l3llOhHSC6PMS75wkzbaZjdV4DFfaOFEYjI+MpWruAHkY
	 3cTgAsTAHiThuDydAPnI1aavnclw2PIa0wN6p5cU5GYnJ3D9TJHVbiHIMI5dymB3ptZbJ
	 QoRo74EmX7kHE6xnshQxMsdvBOFyrsPYbIJsFPnH1xwoh3FEbl9vOXQ1oUOn5iUp9Jhm2
	 MExdE34aFQ3ZLs9A+2kjRn6ecN1PfajdAdmMPvQGRSNtm3FTqzDoEP8iK2ZZH3O2SO036
	 d85sElsp5TVnHuUzYGiN4EsiDmoQMX+Jz8sE3w0VBGgNi7DkjpYVSzocccWIE+8hBmg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnpuSn1x;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796317837;
	bh=0yWqBcaCyspkiyeAyksJDQ7toSuM+H/l1/vlAKzzVgU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ys6UqgyoxP6Q7aXKcxFmOf5LxKWLuwOzz8N7no7nfQTn3meRsRGR077kV2Wzu9M+d
	 aYZng/zQ3LihjAFCPKaQxfa8o0DJXwIyHfevdyaJQWFMzV5hrg6fztmFS4cxdQhYfp
	 AOBQJ0L8wSHE9f/3adXj+UNsdSYFSCNN9oN8In3vJUw79xkbwh9GrFJQOzU8inTKXj
	 Ca57wqu9zkj+TBfvE2rS+j23dBFxAxsmHlYV2/cTZ3N48DXSZ8LmxSvLzWfEWMf4iR
	 6p8IgdKr0MWvsyLJUGLbR9+Q/Onb5kMWmDWpSCSXi1WR4kJlC8S5oIfm6CJdfIIyVY
	 VUuQc4nFyZJQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 68C9F86179;
	Thu,  3 Dec 2026 17:10:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3859E2C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:10:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1EBEE856BD
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:10:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7J3w0RgKouIH for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:10:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4253F86179
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=NnpuSn1x
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4253F86179
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:10:33 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c525857cddcso13092966b.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796317832; x=1796922632;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0yWqBcaCyspkiyeAyksJDQ7toSuM+H/l1/vlAKzzVgU=;
 b=NnpuSn1xDaqDKMIpdKlszdNEFwtTcRSWJcf4po6OWcxmi4uAeRCAHnPcTTiFc57U1P
 oGaiPvWtbWNFaa7TGpRft4qO0PvI2z+JNCMh/pnNNBxM77Xhii5wom/JeW6Txqniu7hY
 7kI7rlYmfNzqsgxa0Kwfp4xOnuXXMAfuStj1hZE2LIUcsbfoGGL9epDpxAFVBJe/Pg3z
 ozM/xVwaZDP462udnWNmHzs5Sc+ORuSLGg6GNifR5eOzNXJwut4wHF9Bul3kP1/19kUd
 vZzZTH+DdjPjm2ELuLuYHWj136gS0K+eFKHT+KS7hOWNsC6mzOXpGteNLkPaxs7pd9M8
 rVhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796317832; x=1796922632;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0yWqBcaCyspkiyeAyksJDQ7toSuM+H/l1/vlAKzzVgU=;
 b=tThBNKEGg+QbZwsxC2lFsK3cA/dVk5BmVOIZqvBOQ1nLUv31SmWSlQbSqIA0FJNPgx
 o+dUmA5yiPlsVNG/L1o5UtwBFZQaFceR613EJ9dJH1XKolwzzYUwIn4Z9kgG+zXYkP5G
 mMrsiG31n1NS5SXCMvPbWY1Gjc94eTGGY57dYvsCsHsS6Fy8tFzUQ6iIBqGvEfhRt6sB
 Rv8kU9MiUM28IxiXqyU7L/sTrFCVQlAgrS2mlKjlnW7ruep4XMQlbRYVNPyttGKxzrgT
 G/bVuYZD622MyIgWmvT4ODCOa/HFNcpKYjHsgaMJoKyda+1tJmZkchn++2YebVvGJx/5
 NUPA==
X-Forwarded-Encrypted: i=1;
 AL+hErEmjnhpXrh2redGEmiuSu/t/gNtjBIZnXVop6aDE7bsHcury0Ll2lK970oYB5mPaV8lr67VW84=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z84RlrgZtiObQeQ6MCJhjho06ORwTvZ1t+eWDXLFIxmXxXSiyUV
 iZb4Neb4pbklV8Ng1jnm7c27mjLHtvFMKVpl2qOAZjCLDdbL4enLrSFuLRDdiNza9ADZgcBaFpq
 hoSPqAwkOlZTQoKRF75ObBU54hlUus6XbgTp0
X-Gm-Gg: AZFdTZcEq5EUIV3LBQTzGgSPhzxtQR73WQya4Jl87vZWpywpB4ukkL0xRm+mI9S2eJA
 jL9M/q2t2JdqvtRl+GhTwv5wsqL+1oTBzGWKUBBypIVyRjhHaobKOsj8weQGHMFxRedBj+aqmU0
 VQkCj6V1YBA9DwO/I4byWgmCyUX7/JJutDY4Vn4Teo31TorM12n5SfEaCFM2lOvkUcTmQN6Z/CY
 olYrlo2zw5J3z8z+WFhZBvmIGxhlSQ5fNfPd/Uv9Z8mHN/JhPa644I7c1bIonSe8uNabp9hQDSQ
 EtwNMSytjqcWN9+e923/3/adQwAOVi8zu3S1dU+MLUeu2fpZT3fSJLOtau0sQPiJrpl2zDmRzxE
 sLYV2uMBjZpcomX053LJOzKJqqRqixVapSExn3A==
X-Received: by 2002:a17:907:3c86:b0:c52:4ce6:5e58 with SMTP id
 a640c23a62f3a-c524ce65f3cmr200885866b.38.1796317831842; Thu, 03 Dec 2026
 09:10:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de>
 <20261203-openssl-no-engine-v1-3-bf7928ad90ac@cherry.de>
In-Reply-To: <20261203-openssl-no-engine-v1-3-bf7928ad90ac@cherry.de>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Thu, 3 Dec 2026 18:10:19 +0100
X-Gm-Features: Aa3M54rQeoiByMRqcaqpLq6IRLJCeUjxxU9Wy247lgMxAVUtGgaO511Jtqq04fY
Message-ID: <CAC928HYC9Z-s0ExOk91jcux3NskMz=3FRcLUezo0gJMtYVwtzQ@mail.gmail.com>
Subject: Re: [PATCH 3/4] binman: test: only run OpenSSL engine tests when
 engines are supported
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin,

Il giorno gio 3 dic 2026 alle ore 10:57 Quentin Schulz ha scritto:
> From: Quentin Schulz <quentin.schulz@cherry.de>
>
> We have tests making use of OpenSSL engines, and they depend on engines
> being supported by OpenSSL at build time both for compiling our dummy
> OpenSSL engine but also for mkimage to be able to make use of engines
> (via lib/rsa/rsa-sign.c).
>
> This is an issue because OpenSSL engine support has been deprecated in
> OpenSSL 3.x and is removed in OpenSSL 4.x. This is an even bigger issue
> because Fedora decided starting f41 it'll not ship openssl/engine.h
> anymore by default (one needs to install openssl-devel-engine) so the
> binman test suite will fail when attempting to compile our dummy engine
> or when trying to sign with a PKCS11 OpenSSL engine.
>
> There's a bit of a dependency issue because *technically* Fedora (41-44)
> still supports engines even though it declares it does not, it just
> discourages you to *build* software with engine support (you need to
> install openssl-devel-engine to work around this). So you *could*
> theoretically use engines for signing FIT images, provided you have a
> lib/rsa/rsa-sign.c (via mkimage) compiled with support for engines.
> Considering we build tools in CI just before running the binman test
> suite and that I'm assuming people will follow this to run the test
> suite (I do), I made the decision to have mkimage and binman come from
> the same U-Boot tree and thus trust what Fedora tells us is possible or
> not by having a small tool follow the same ifdefery we have in
> lib/rsa/rsa-sign.c to gate engine support.
>
> Note that I know binman tests isn't the right place to test mkimage, but
> the signing infrastructure already exists so I'm abusing it right now
> for that purpose, until we figure out a better way to test signing with
> mkimage (without needing to run the binman test suite).
>
> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
> ---
>  lib/rsa/rsa-sign.c                           |  1 +
>  tools/binman/ftest.py                        | 30 +++++++++++++++++++++++++++-
>  tools/binman/test/Makefile                   | 13 +++++++++---
>  tools/binman/test/openssl-engine-supported.c | 12 +++++++++++
>  4 files changed, 52 insertions(+), 4 deletions(-)
>
> diff --git a/lib/rsa/rsa-sign.c b/lib/rsa/rsa-sign.c
> index 82dd161155ee..c64344946ea3 100644
> --- a/lib/rsa/rsa-sign.c
> +++ b/lib/rsa/rsa-sign.c
> @@ -19,6 +19,7 @@
>  #include <openssl/err.h>
>  #include <openssl/ssl.h>
>  #include <openssl/evp.h>
> +// Keep ifdefery in sync with tools/binman/test/openssl-engine-supported.c
>  #if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE) && !defined(OPENSSL_NO_DEPRECATED_3_0)
>  # define OSSL_ENGINE_SUPPORTED
>  # include <openssl/engine.h>
> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
> index 567ffa96b2b4..73551929bc84 100644
> --- a/tools/binman/ftest.py
> +++ b/tools/binman/ftest.py
> @@ -8472,6 +8472,13 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>             OpenSSL Engine"""
>          if not elf.ELF_TOOLS:
>              self.skipTest('Python elftools not available')
> +
> +        ossl_engines_path = TestFunctional._elf_testdir
> +        try:
> +            tools.run(ossl_engines_path + '/openssl-engine-supported')
> +        except ValueError:
> +            self.skipTest('OpenSSL does not support engines')
> +
>          entry_args = {
>              'of-list': 'test-fdt1',
>              'default-dt': 'test-fdt1',
> @@ -8483,7 +8490,6 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>          self._MakeInputFile('dev.crt', data)
>
>          test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
> -        ossl_engines_path = TestFunctional._elf_testdir
>          # Make OpenSSL find our dummy-rsa-engine engine
>          with unittest.mock.patch.dict('os.environ',
>                                        {'OPENSSL_ENGINES': ossl_engines_path}):
> @@ -8545,6 +8551,17 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>          softhsm2_util = bintool.Bintool.create('softhsm2_util')
>          self._CheckBintool(softhsm2_util)
>
> +        # Technically, if we get an mkimage from the distro built with engine
> +        # supported, instead of building it ourselves, and there's a pkcs11
> +        # engine package available for that distro, this test should pass and
> +        # not be skipped. This corner case is however difficult to detect so we
> +        # just skip this test for now.
> +        ossl_engines_path = TestFunctional._elf_testdir
> +        try:
> +            tools.run(ossl_engines_path + '/openssl-engine-supported')
> +        except ValueError:
> +            self.skipTest('OpenSSL does not support engines')
> +
>          try:
>              tools.run('openssl', 'engine', 'dynamic', '-c', 'pkcs11')
>          except ValueError:
> @@ -8620,6 +8637,17 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>          softhsm2_util = bintool.Bintool.create('softhsm2_util')
>          self._CheckBintool(softhsm2_util)
>
> +        # Technically, if we get an mkimage from the distro built with engine
> +        # supported, instead of building it ourselves, and there's a pkcs11
> +        # engine package available for that distro, this test should pass and
> +        # not be skipped. This corner case is however difficult to detect so we
> +        # just skip this test for now.
> +        ossl_engines_path = TestFunctional._elf_testdir
> +        try:
> +            tools.run(ossl_engines_path + '/openssl-engine-supported')
> +        except ValueError:
> +            self.skipTest('OpenSSL does not support engines')
> +
>          try:
>              tools.run('openssl', 'engine', 'dynamic', '-c', 'pkcs11')
>          except ValueError:
> diff --git a/tools/binman/test/Makefile b/tools/binman/test/Makefile
> index 783bb4f62cd0..81a303ad2434 100644
> --- a/tools/binman/test/Makefile
> +++ b/tools/binman/test/Makefile
> @@ -37,7 +37,7 @@ TARGETS = u_boot_ucode_ptr u_boot_no_ucode_ptr bss_data bss_data_zero \
>         u_boot_binman_syms u_boot_binman_syms.bin u_boot_binman_syms_bad \
>         u_boot_binman_syms_size u_boot_binman_syms_x86 embed_data \
>         u_boot_binman_embed u_boot_binman_embed_sm elf_sections \
> -       elf_sections_tee blob_syms.bin dummy-rsa-engine.so
> +       elf_sections_tee blob_syms.bin dummy-rsa-engine.so openssl-engine-supported
>
>  all: $(TARGETS)
>
> @@ -89,8 +89,15 @@ elf_sections: elf_sections.c
>  elf_sections_tee: CFLAGS += $(LDS_EFL_SECTIONS_TEE)
>  elf_sections_tee: elf_sections_tee.c
>
> -dummy-rsa-engine.so: $(SRC)fit/dummy-rsa-engine.c
> -       $(CC) -fPIC -shared -lcrypto -lssl -o $@ $<
> +openssl-engine-supported: $(SRC)openssl-engine-supported.c
> +       $(CC) -fPIC -o $@ $<
> +
> +dummy-rsa-engine.so: $(SRC)fit/dummy-rsa-engine.c openssl-engine-supported
> +       if ./openssl-engine-supported; then                     \
> +               $(CC) -fPIC -shared -lcrypto -lssl -o $@ $<;    \
> +       else                                                    \
> +               touch $@;                                       \
> +       fi
>
>  clean:
>         rm -f $(TARGETS)
> diff --git a/tools/binman/test/openssl-engine-supported.c b/tools/binman/test/openssl-engine-supported.c
> new file mode 100644
> index 000000000000..08527ca9cf88
> --- /dev/null
> +++ b/tools/binman/test/openssl-engine-supported.c
> @@ -0,0 +1,12 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +#include <openssl/opensslconf.h>
> +
> +int main(void)
> +{
> +// Keep ifdefery in sync with lib/rsa/rsa-sign.c

Is it possible for a binman test source file to include a U-Boot header file?
Or is it avoided by any design rule? If possible, I would move the definition
of OSSL_ENGINE_SUPPORTED and related ifdeffery into a new dedicated header file
to be included by both rsa-sign.c and openssl-engine-supported.c as well, to
assure what the comment states.

Regards,
Massimo


> +#if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE) && !defined(OPENSSL_NO_DEPRECATED_3_0)
> +       return 0;
> +#else
> +       return 1;
> +#endif
> +}
>
> --
> 2.56.1
>
