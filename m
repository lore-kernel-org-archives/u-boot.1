Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DD9606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 22:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fXvXijtS;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dtUIZyUL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 02BFD60B05;
	Tue,  8 Dec 2026 22:26:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3a3e7f1ZiKBL; Tue,  8 Dec 2026 22:26:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DA0FA60B08
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796768783;
	b=MvybPutS1o4wk1QCf875eABEuwB3+a1LhM1QVXTvBfMIZQlzLfchUn9f4fZcIunfIBjb
	 hPaX5Q7tFSHog9WTujsNQXMHXcTFHQ8gMWZIPZsfgcGwtBAkrZSBDS4PCbw3yh1DSpdvc
	 ixRme5c4XQuqP3erpbe3fSGrlRDo+DJqzH06EvXQfQ9GHnxSUR3pnArZQrvmvQrifdEeG
	 y5aZwiCRAQF1qgC9XF5e4ntqgxjOi4bAUiADBhq8cwWj0zUTqyxz0xQjQLUmAgcraz7Rc
	 sNs6ID58eeiF+js7uW4U8QI3tUU8gtk6eDS21ohqjpRjauN5NQ3vykVfpv1WXIyDzTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796768783;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=0PAT5u8YUozFBqN3rREYptZykEGyHGfYeOK45p/ioaA=;
	b=YB10p5+sCehWgiMJiAKXYoNUVBr0TYP1mHuVo8lNkelMRO2fUT8YJXUEObRa1t+I7Mis
	 79RunZVUIjUgDoMfMTnKBRJ6+hed6xZik5oocjSQcl6LZOtfpd9lbkR/RUbvUmdbgbJzk
	 7+G2DXDQMLtle8dhOHN300Nat+9y1nQhKUxUDY07OOE45O6leqpFAy127X1WXybXCDcXE
	 lWIehSuSu97hXLi/madmNRkBtk2uCBIsazWATAaDisteaw/7wPTBAWFrbsiy5mFcb9L4F
	 MxUgf0yZTc40zXC8SUE8oVqvv54FY7wG6L8wTWR5mzSF77MPEOSROehXNMlMGe71GYQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796768783;
	bh=0PAT5u8YUozFBqN3rREYptZykEGyHGfYeOK45p/ioaA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fXvXijtSgJbQa3aw1fxttCb2zNFKFmv7vJxplFMKhGM4EmKrQKGhD9d4ylapDAn5C
	 lDc2tCP1+Ctwc1ps8p1r5MaUFqctDxu8FhNnMRPifEuzaiIA3goLWK02oeZlMxQWol
	 PmFs2WMxclyi6+mhkD5iIyuEHlyFnoty5GcnlLIirqEB0N1WMcEGh6UR42WWgXfRsR
	 IIics5xDPbZ8pdhonDoTFqZ5J5qrjhc59trHe02Uy8ZsNpKwx8Bd4KbnwlneMsaTAI
	 3XJ1huhzXhljur8sSw8sXXolulX2M6flJRxJYRKPaj+j8VR19G2zGwmifS/KdsyWk0
	 TGsn0wGqsJaUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA0FA60B08;
	Tue,  8 Dec 2026 22:26:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 35F1A18CF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:26:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2FDD8400E7
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:26:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0uu-_LcHdx1B for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 22:26:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 56978400F2
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=dtUIZyUL
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 56978400F2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:26:16 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-8479f46ecd8so81073a34.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 14:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796768776; x=1797373576;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0PAT5u8YUozFBqN3rREYptZykEGyHGfYeOK45p/ioaA=;
 b=dtUIZyULlQ0qbJq6yvxEOZR4BEH7MEAxk6qplFEhwBEEBpPAkH2Rlj6FoHTGI+6xiV
 3Inoja4Irs/elWO9w08ngbLlUXk/iX6iZR1YzjEs4xdiF0N2bOo3HBmYQ8AHUnPtdgQs
 XQGnZCwUS2+domSfU6+Nn7XR21hBAgbBa8zSvhmoZvtTKFgPJAidIKAp7pUZWFAxOayx
 DbiInypjcsnlyCK0qMcpqHy8ap6zAKUT+HH5ASGBjSMOI4vZ/Ak7qySu12mpbyRAfxek
 Iv1YjaqWZepDwWAApgyFGzZqCXJT7W5TPJHM94Gu2iC3zUYKOoVvcfzNWVKReHJXkvn7
 O0YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796768776; x=1797373576;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0PAT5u8YUozFBqN3rREYptZykEGyHGfYeOK45p/ioaA=;
 b=OvpUh9D/UJNlyOXb2sl3Wj++3TvqcRLuJynFwBuMH1JB+bLGa6rpUW5yfuZH8KgkXs
 9GmQbmBPZdM+AMXV72TBMw5AOwpYX3I85/i8z48o0SkPBUdMLWY2SHBxdPSrqdsgmTFj
 dNM3gX5QNpD91bTO++SAzTQ6gwWjAJ/avtVY2QADa6sNYU3Z20zant17sKLB2Am7Ljr2
 ODazZWSWq3+YFGT6K1IDVCCJzatcParXrPS8X95kSlZbd42fWXb1+YIFpHfR9PNqF6xD
 h1zohifwE6Wrvn1UeJu5KpO0ZHhAephSHNFANvYTTY/XA9wWGzR8Fg6D5xGBTEkK2pKT
 bEeA==
X-Forwarded-Encrypted: i=1;
 AL+hErHIqvmDfIdhmvPnAYEGAkDuD1toYF8nWVgQVcwswPwiIqLE/PkIIfymW7GLHqBcS8vAI0pM4nI=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9rB152fs05RE+zDWe5Sm3sfTiUieHgRNPhUuYlKcU9v1hHIjD5
 d0PPO6k+Db7WRVCdV6KDfVpjPNycAVGyxORP4SZaG73Ti+szbsv2+C+4/wpn20Vwc8+/9UizX0v
 E6z0l
X-Gm-Gg: AZFdTZfGXldtFpIDuLatEc42MdQR6YYSbZ+64sWNzhuYllNgVvRZvDK3/gA/VrpJmgS
 aFhYLP86SH+HcGRLvgJuWBPdzNm89qB3PVbPguWO4BamtJIxBr1efhr4CNNQ+jdeAmiAgQ4BRVv
 yJI8qfvIGAUbP0ThZB+ArnsTDG3iMy8lX4bYQ/uIYequGmOtLgvd0STAajBDpTlTLVjkogPeecu
 CrtDu6kQ/dP/oMoqNnyxuQHFnvTDl3OojNm1CXl8Ckt69BBtccEERwxJIYk0lAcgG7BOcjXQP8A
 Lb3eHcwH+/vCviJ+KT8ChKgeqAiJAaV7JCEhJaD700HYsrR/ZlXHfrYssNIlCuXI4gH3yGQ7hTT
 TCDbZlTC/uYOVvVZsV9JXCwP59gUlB8fs6OTj5xL4OJ1pX18wYCpfOcv+1STboeOX847onvfIET
 LAxp2ws5hmDZ/ky9QiIUDaug7OqkH4O827Ayewfs+fmNgv/UMlVeUeYKIum7bQLbbg5pCBljtzV
 p2UkGUQkEsZpspQnlu3BbGB6VjunWBQ5msTyLqLU1dAoYCEPlRy/O0dS3+HfgB/71q9g79WW1GZ
 D+621JmS1DLyrkgHEEnQXVAd5Q2FQI/hEQ==
X-Received: by 2002:a05:6830:6413:b0:863:6bf9:dde8 with SMTP id
 46e09a7af769-8643c350687mr525808a34.21.1796768775944; 
 Tue, 08 Dec 2026 14:26:15 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8643d952067sm381117a34.13.2026.12.08.14.26.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:26:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 4/5] binman: test: only run OpenSSL engine tests
 when engines are supported
From: David Lechner <dlechner@baylibre.com>
To: Quentin Schulz <foss+uboot@0leil.net>
Cc: Philippe Reynes <philippe.reynes@softathome.com>, 
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>, 
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>, 
 Enric Balletbo i Serra <eballetb@redhat.com>, 
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Marek Vasut <marex@nabladev.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261204-openssl-no-engine-v2-4-b93d0d3f1986@cherry.de>
References: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
 <20261204-openssl-no-engine-v2-4-b93d0d3f1986@cherry.de>
Date: Tue, 08 Dec 2026 16:25:50 -0600
Message-Id: <179676875092.2112139.301178629238382652.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2839; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=yZ0TGed897dG2Y12Z2ND1yvK6dhPfItV9rCglxM6TDo=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGIP7IuOvoq9CV/jZENpioBhSCNJPA49LC/4Qd
 jK/n2fWJouJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiD+xYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AcecH/3R+J6DSoVCa+n3Z9kQpfNO+XoR2I19rMF3XdhP
 iKQzy0Wa/6ekvGhb/JWR1BOTPDXcKKrTai7Kfac8WlivY06l+oJZn10vsuHsalh7k1qLO/nmomc
 fGNig2SzZXfiSg6MA5Z8PzpYY4b9VSBd2suUjpTeD+1wriDBUodMnIVc4I3gSfU6TPlLMnzEaYa
 kUhMMWaCNhaPK9mgJ9tSyhUVViv5aUCI9zoYSya1mNaJb86WsCHHnde7Sw6lmdhAHSFsB3mXipS
 97L4VMhjTzqeqdTCM9nzXMam86NACHI6DK28WUa3rmxSRTgUu3iiN20JDnswzKcksFW9Gm+vRvN
 71P4=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
>  tools/binman/ftest.py                        | 30 +++++++++++++++++++++++++++-
>  tools/binman/test/Makefile                   |  5 ++++-
>  tools/binman/test/openssl-engine-supported.c | 11 ++++++++++
>  3 files changed, 44 insertions(+), 2 deletions(-)
>
> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
> index 567ffa96b2b..73551929bc8 100644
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

Is this going to swallow other errors besides exit code of 1?

-- 
David Lechner <dlechner@baylibre.com>
