Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB89B60A380C
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 15:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iLTvk1l1;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JsQClG4n
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F75640B40;
	Thu, 10 Dec 2026 15:00:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NJtKy56N29UA; Thu, 10 Dec 2026 15:00:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A279540B2A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796914809;
	b=ntBNFQSmVVKkqYGy30fZ/zEUTAFfNwtv/HoS+6efOVK+XT9gwrV88/XRh0V+JhJnVcdg
	 hv+ktCx9DJ6DZ9bFImIEHAsMliH/1g96zW9vjIQlY7p9SzYx0BFYrnmEeAQINj+/36ONs
	 Sj2XPwCD4dd7Brxj+ZdkNuzKaeONM+CDmBDAPdGoL/2VsvDHc+zduK3pCulabQM3NbC4/
	 wEaXHWyZdzmJwvVYAyZOfKar6afn25J04ZZ7MCdQJatBwGHXvdVC42GaVTJdvK6VPiv00
	 MCmbfzq7q1aHdQosIv8gUwg5pMIOK0WbWQmN1zOaBkO7TKqM8N3f8dgBLzAP62QP9IQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796914809;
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
	bh=Gwh3S7G1qFiM9ke1z/j9mZELYCsBYrqC2LmiIdEEKB0=;
	b=SxQVMuhYjm2ja7x/gdQ1n0JH0Wwr5pHvfXHn7cCfKnIjcC3PQlaZQ0vgFZUpaVIXMBof
	 jj3oqRoiOdcvkTLfYBhUY+OlcxHJwjGuWcJxj5c2onzNY8EB3EPwwQEAYdTuCFfY/dlYd
	 FKYQ/sg7XdGGypLtmrs24EpjSYbIiRcTjoSMAi/1+vGPDxMF7JOhl7zVs5leIX3Ps1zuY
	 YeHkFSpSdvZpqro7DYAYhCrZIhI2sZz7ctZxMA9uwy4Q/yy+ZyU0LrgRLrWKlHsJhj4/U
	 OFWh3n6dArEhZ1RkHWqFY1y3jfirdCTG+3A3vPgOwGbjhQ50nNBxmTg7FoUqXrQsHzw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796914809;
	bh=Gwh3S7G1qFiM9ke1z/j9mZELYCsBYrqC2LmiIdEEKB0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iLTvk1l1vQb38rHx4rxDtMvlzCOg2I+3VpM7Qq9SRGcRc6w1dWpw8OjeOE4zwOTHJ
	 /uQOCezYW5oEVUhZHS6dXPMYucDilJco/eOQD8V50b51IRZtAifpkPi9SvUc/+uU8i
	 IQt7SlihCbTl98YrPtZ1iKBhL1LMChz297LtCmdLJU4rvyp8ONoVTrKuZ8ZdVM7/Rm
	 P0uXy+p5g9lSYoOshBvtjVteGl9JsAdU/wuVnwyHjNDG4de8GZ95hhCmoVtA5iV2mx
	 3GmOrmeaPVgJejyvm2gmxv2DlCIK3Qf2k6aipOPlFVtZliZVXmscycOKE1KGMOK6WI
	 ltM8l7igf/JPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A279540B2A;
	Thu, 10 Dec 2026 15:00:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 41534325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:00:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3E4D840622
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:00:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rEbWoN6dSrYt for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 15:00:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6BA76400E4
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=JsQClG4n
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6BA76400E4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:00:06 +0000 (UTC)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-4d113bb814eso1065410fac.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796914805; x=1797519605;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Gwh3S7G1qFiM9ke1z/j9mZELYCsBYrqC2LmiIdEEKB0=;
 b=JsQClG4nrb080OzPYL0mywq3QCvpKiaQ8g6h2qEfW2OT+u7aGhyT9R8f+6WuxW3l3k
 uVYfiufEl/wk6buzzMR4uzNchogfcrvfHNLP2E5HH+k09WAfr/qX7TsE341STJYsg9AL
 aD/3/hWJymy0viEO6qGcE3h2aOlvsOU0GDM1o7EOD3BqU/nrTvnqVFapyeOkBP4vFr6B
 +2fyOTCuBQf0B536BRvI9WnLJHrp3yYRUECVrNI6sJDJjpZZW7c6815g/1juGlMi948s
 w4OGezep2DAD983msmBs7bE8qnzyUZQJQt87afgPU3FnINuCHMy1ktBObFTrtxCziHmi
 yNrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796914805; x=1797519605;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Gwh3S7G1qFiM9ke1z/j9mZELYCsBYrqC2LmiIdEEKB0=;
 b=yJv/wITkxU6Fr0621upRoLiOfZy/ybQPJlx8ezFquH32BnrDzAMCsSvMHGkX9Uk9T6
 aTxISgjSEN7ACHFqtveFL1lTbJYX/HolpQEJcZ0OlX+qkR0sHEP0oI3f4sCbn4LHXCmU
 JnEvmwPD8Bpvge6DyrZfNQL9jx9VU+oSCghHsbIGGAHIhPBPWeMbEMYDX7UWk9z9TBb9
 SFI2OsUQXU1Vv23mcEyAXHdLywMSbkbhWJlC85WfU8zXxEBxTR1L19lhzG5/N82W4BK5
 VpDv3JMa29XjphFF9G/tIrlWk/gTLkNkl+5uNEIolsO88rNlzZr0yjDu1W8xevWP+woB
 SrHA==
X-Forwarded-Encrypted: i=1;
 AL+hErHHYoafD/8nzrkykunKybS4xfEN78qwc3uGTMkOuXZJJrPRPn9gva/lz6JKWdgQz5lNSZeQVZM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFIADxafzjn8LhkrltyY415cX1K8/31hlMoD5Krzr5NmW450jrU
 ixL6PVFJbonh1dYeywjkaJKwM/qSugPFAPxLJSkRlOTK3lkNbkuzke2pkGdjDcHJif/LIPxvjF1
 bxb7j
X-Gm-Gg: AZFdTZf1KS0nVKT9U+ggA5I1vAmryBrO3lCMrUHXnjmH4V57W0Bkuv/w7YE7HM3PkRA
 sZrqkLqQsl7O8MRe8WF6ARy/lkghgOooAPbD3YQlsgyYVYPjOiqIOxxofl4hsikpOHDRYyqjMxD
 aH1lyjfuN+I9IpOfaLqg2rZcixF1yQXNrJPW8aHJ3VyneLUdh4NHKt1lqH361CQ3kZZqTJHIRwV
 5rVQ4rdphKMAbd1urHw8EwtoNy9zdbOF72JCbUTpVdv7QrNsGkRwZy99Ls3MjjHOcBeB7m56PnF
 WbKeaPfZYGogXOG4p0lxFELTYyEgArvlUmjIXDD8JVYet7e+DqZ/o9TA8tYaIH0BhVyf74fApTP
 fUk5+FYXDwu+2/VXHhuYq7rFi1+1syQP0qBCWjeS3aRGkxzyvkLqiYjwYLpNHyTDsBOYkcsLQFw
 N9bWuxd87q4zfNgBCpTzBkMv+t7AHzzNcstjwTvCv5JJcb0Ioe84M5D8zdWVd+w2Z6PmizV4cMR
 86cdjw8kD42c9t/LdDP2Hnc9CMdcm8ISLQskm28E64wMbDJHTNejHYIwk/KuhWmC+botyIRLHyj
 PWiOba311R9RmVcAY+QDvSODyVbVJbEqiP0dEx96DKG6YdpHrOdQcsc=
X-Received: by 2002:a05:6870:c251:b0:4b5:c71c:925e with SMTP id
 586e51a60fabf-4f7ade25065mr2207220fac.24.1796914805425; 
 Thu, 10 Dec 2026 07:00:05 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:4094:27eb:fcd5:65b7])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f4c0f3398fsm4478236fac.10.2026.12.10.07.00.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:00:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 4/5] binman: test: only run OpenSSL engine tests
 when engines are supported
From: David Lechner <dlechner@baylibre.com>
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: David Lechner <dlechner@baylibre.com>, 
 Quentin Schulz <foss+uboot@0leil.net>, 
 Philippe Reynes <philippe.reynes@softathome.com>, 
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>, 
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>, 
 Enric Balletbo i Serra <eballetb@redhat.com>, 
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Marek Vasut <marex@nabladev.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <480ac45f-fac8-4cfb-93db-7acc6c96a3b3@cherry.de>
References: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
 <20261204-openssl-no-engine-v2-4-b93d0d3f1986@cherry.de>
 <179676875092.2112139.301178629238382652.b4-review@b4>
 <480ac45f-fac8-4cfb-93db-7acc6c96a3b3@cherry.de>
Date: Thu, 10 Dec 2026 08:59:56 -0600
Message-Id: <179691479641.2112139.5718633180679715286.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3567; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=iB9KURhQQev5qOeHfYjzrCVIiDALeTq7OKwSnVfX49U=; 
 b=kA0DAAoBwswgAf8Bj8AByyZiAGsavmzIFYu97Pf65Rij8+jIgBboF27Wjx1qg2ivPLOMmPIMJ
 okBSgQAAQoANBYhBOwY2Z5iDoPWnNhomMLMIAH/AY/ABQJrGr5sFhxkbGVjaG5lckBiYXlsaWJy
 ZS5jb20ACgkQwswgAf8Bj8BPaggAg78euFI4Pl0hyxU9mfla5knEANrr6TnjuvzNLnOeN7Lxt/y
 SvVOOuR5Fd8mhAUVpPQNAwzWjcfgaqADM/4qMyK9qmUrgFD7Tm3DBG+A5JLYOgDxwbCuthQhaeB
 B+WKPkDErj8sFjx57wR82Lqix84zn7YN0qnnvPFEcF/8RWW5xuR1Ef31Tr8hDPvB+O3QMoIjIDM
 RYtVfOpv+0cumbNBkHN29BgAy+TGe+A8riE0s9bF0BasKtxAwJNm4tDBYQjE1X1+6nAYLFeuXbi
 OuY0n/VBAmEhzze0IKvQys5XgijZBTkELDPzs6VPC3QJr07o3sYxotswIsZ0yVvwEzBp8w==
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 19:04 +0100, Quentin Schulz wrote:
> Hi David,
> 
> On 12/8/26 11:25 PM, David Lechner wrote:
> >> We have tests making use of OpenSSL engines, and they depend on engines
> >> being supported by OpenSSL at build time both for compiling our dummy
> >> OpenSSL engine but also for mkimage to be able to make use of engines
> >> (via lib/rsa/rsa-sign.c).
> >>
> >> This is an issue because OpenSSL engine support has been deprecated in
> >> OpenSSL 3.x and is removed in OpenSSL 4.x. This is an even bigger issue
> >> because Fedora decided starting f41 it'll not ship openssl/engine.h
> >> anymore by default (one needs to install openssl-devel-engine) so the
> >> binman test suite will fail when attempting to compile our dummy engine
> >> or when trying to sign with a PKCS11 OpenSSL engine.
> >>
> >> There's a bit of a dependency issue because *technically* Fedora (41-44)
> >> still supports engines even though it declares it does not, it just
> >> discourages you to *build* software with engine support (you need to
> >> install openssl-devel-engine to work around this). So you *could*
> >> theoretically use engines for signing FIT images, provided you have a
> >> lib/rsa/rsa-sign.c (via mkimage) compiled with support for engines.
> >> Considering we build tools in CI just before running the binman test
> >> suite and that I'm assuming people will follow this to run the test
> >> suite (I do), I made the decision to have mkimage and binman come from
> >> the same U-Boot tree and thus trust what Fedora tells us is possible or
> >> not by having a small tool follow the same ifdefery we have in
> >> lib/rsa/rsa-sign.c to gate engine support.
> >>
> >> Note that I know binman tests isn't the right place to test mkimage, but
> >> the signing infrastructure already exists so I'm abusing it right now
> >> for that purpose, until we figure out a better way to test signing with
> >> mkimage (without needing to run the binman test suite).
> >>
> >> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
> >> ---
> >>   tools/binman/ftest.py                        | 30 +++++++++++++++++++++++++++-
> >>   tools/binman/test/Makefile                   |  5 ++++-
> >>   tools/binman/test/openssl-engine-supported.c | 11 ++++++++++
> >>   3 files changed, 44 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
> >> index 567ffa96b2b..73551929bc8 100644
> >> --- a/tools/binman/ftest.py
> >> +++ b/tools/binman/ftest.py
> >> @@ -8472,6 +8472,13 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
> >>              OpenSSL Engine"""
> >>           if not elf.ELF_TOOLS:
> >>               self.skipTest('Python elftools not available')
> >> +
> >> +        ossl_engines_path = TestFunctional._elf_testdir
> >> +        try:
> >> +            tools.run(ossl_engines_path + '/openssl-engine-supported')
> >> +        except ValueError:
> > 
> > Is this going to swallow other errors besides exit code of 1?
> > 
> 
> I don't think so? tools.run() raises on all non-zero return code as 
> returned by Popen.wait(). See tools/u_boot_pylib/tools.py:run_result(), 
> tools/u_boot_pylib/command.py:run_pipe(). What are the other errors you 
> worry about? This binary can only return 0 or 1.
> 
> Cheers,
> Quentin
> 
> 

I was wondering what happens, e.g. if `openssl-engine-supported` does not exist.
Probably not likely to happen in practice though.

-- 
David Lechner <dlechner@baylibre.com>
