Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E12606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 15:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jZ1rl7Gs;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OGrVQMH7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F17A081F09;
	Thu, 10 Dec 2026 15:59:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kxVQnjbGRsSj; Thu, 10 Dec 2026 15:59:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2928F81F14
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796918347;
	b=Wk5niOuGa6n+ME82zKbWUkw1ADQsKda3Ip+ktTY28y+cEbcikfxKHs3Cq40KwZVA7Gun
	 SgQi1n3Ln9VyPxEbP0LnCHemA9q/xa2G91IQzBuWeb690as2HcCGwfv468gsEow+OfQVP
	 HTNgelitay9jgxgINk7tc3qZZ6FWWRabNtz/om7XAaufVdRQersHHyGchPgsUeVc4GZx4
	 sXZKqfDUeeU3djQUOnaG1okOI3pjHnTXV+7aY54kvy/CXtoWPl+r+0UmDZgN6/MWmx618
	 I/yBFEjQKAaiPRxHdb4VTCtRNCu90KKV4UGcr8mmCCqgY+2wLFZHCKxeJYNg0pYd1IA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796918347;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=cGFxBbMURpw1B26xI6PxDGikT6FwexofRtG1zXB2eTU=;
	b=HcvhGlgC/6ZCDvMtBdnmub/hFcDNdZlX/rK7zyKbQOxFJe06NTek1EW86mxy9aHcthF0
	 z3FdDpDZwMv6fXBTjb0h98Wls4qGqA4sq/2re5agHetq6VqFld18hSEe3eqTn8MHrHh89
	 3gwFvpe9Rg3/9hOZ7BiyTQa/l+UNoToHorI5QPQzlP8mdrayG0W06VxiXjj8YZQ6dVvmE
	 q0AEl2wMw89MMIkaCJb5qaYHkKck6PClYCkOI3Mw3tW1Q9JMUekP+n9y9bplcbSpc/e5S
	 4g1MxainwGF7JYV1vir7LRMpVzkyA0jWgd2h5nPvDNTq9YSwdICrpudXkBBFpJqg/9w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796918347;
	bh=cGFxBbMURpw1B26xI6PxDGikT6FwexofRtG1zXB2eTU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jZ1rl7GskinSoi9jDId95IN4tJ4T9ZcedXwLFPelb5N2c+heO1o9ahljqpN9r1/RU
	 JAeK23R0UuAq7rmsoUOl65eiagvrk3vdjbIy0vNl6INe9lPqhJlVtinA8jKzclSVJV
	 UrauUlSlVUF5q4wAzBmriXekDtAha/qorG5UPJjB9CpF9D1oDyGZwOcEyAfWtwVO6z
	 F9FWgeYgxkXTYOyLZBWPUdiYqh1bzTwbDIWgBoZN4wvt/3ZnLzt5pREnu92hwvMCwr
	 ZExK1wOHGevXDqWpKzf7tjv48Xh1i1f5xOu1E4t1Qmr19fcIO0HJf0VbG7lqotFeRy
	 qezPRsppYaF4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2928F81F14;
	Thu, 10 Dec 2026 15:59:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 40FAD372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:59:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2727460684
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:59:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1c0Z3BqhyMaH for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 15:59:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 525D260621
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=OGrVQMH7
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 525D260621
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:59:03 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-70b875f6f1fso2373395eaf.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796918343; x=1797523143;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cGFxBbMURpw1B26xI6PxDGikT6FwexofRtG1zXB2eTU=;
 b=OGrVQMH721NzRTyx3JbwSQ1ms+/Ys0zHWVVq7KuZ237XYetG/ts262tXyp/Cp5L0+/
 +/gsv6gyr4zql2w9K8CYQ6mJrcAsniJ46a7qyHuj363q2IVkExweHJZtruGrHxVT644L
 lJ1iDwPP87e3DiZumKa4d6BvyOQUC5q7FTwHp0y5lnilHROtZLYPvFlWSjaj4pxtAphP
 nq4upSdWtUttxGZIKc1xB4sDvWV+4rI4fx2Zy4YG+SnWrl2A/G2KBvccqQNDFhsQeOCE
 PseoummDlJOY+YcK/EWJyHkq/Ko+G3hxuX4QPYB6wtMm//6mDQw4Lpgbaj1p8ugOYZJB
 px+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796918343; x=1797523143;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cGFxBbMURpw1B26xI6PxDGikT6FwexofRtG1zXB2eTU=;
 b=h2dnyX64TKVb0LgMQ1FaD1SXVldu+DzgpqNWJhEkqSU9xGZGOAtjNQCn5suBJ7Qvy6
 4YmnWOv47zXMo+ZhC18Q6lJjVU38sa7R6L42Apve8NRqoi/vDFfRtgqAdrONou8GZ2qT
 vKJZSiwEzJIgVzOgZ1x1UEgS/sQCmpFBllOOV3EbibjBVj/dfAdKUrSyzF9skQ5Fbh5G
 5WzvDfLr1r3JfF9m+TD/nLwABc2RsivaUpPVOPs72up/zdRoDoMTYpkrKJ3wy0dNJM1K
 Wy2iAKE68gYsl/pkttzDTdJHkylNFdK0gypWhhJRfDFSJk573YF8yDQ/iLNI0FayxtbX
 X+jg==
X-Forwarded-Encrypted: i=1;
 AL+hErHHO/sM3CceNRNuAfkfM7pShn/CQhJ2hrTqBV/1b5JRNzVojjPogYARHi8b9fPuuOPChiQGOi0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9+4fYnyR/Z6hcz36yVKgfeyuRXh3fKbWcRipeMHvJG8nWevINq
 pbTAkI7vfRqPjnsRhC93Hc3LbXc7iejEz2RvSAuwTuI4a6hPw6ua/HMpCP33Mo/VvI4=
X-Gm-Gg: AZFdTZf1Qz6XdVtJHVI+U+GKpZjwBGKdYvrBkoGyDjS3XaUJFTmd68Ec09tm7IZ84kR
 tURrWaM94ERidrXbvtlsrl0jM5Pu6W0vIicJzoFkjInag2CtGTwqOmhc/Ah+lAk+chjBwEL5GrH
 gyxSbMtKUh1qNFUXBjFbaSwtq50/qw2bLy1EKXHn+dHRhSz/fUtHKx2hfXc6nbFClEBrKhW7Fdu
 +lr1MbqwklAkKpzetDKiT/e4yHblD5iECkOCWvCLbsoqWPllnpPbvSBONYyvt/ATrVVh3A7CpHt
 wjXzrKFw+8ccoGyENwbUFirwNHgYX9XJGPJ0oi0xb83SKcO22OoOBRBSwzmmFpIWWfmgrvhvuve
 wTh8cAG/FWHaqsduk69YEkh/55dSqLPeeT+ps0HOhNMz5fNTNmNrhf5l52+pawNthUTIrlUTInV
 Bmnc8nYL0dX2//y/sjmpYiwJ9nwPBxt9mwJatt+clMJkCexEDp0Ik/aUPeCWCHEdHgDY2jFnrZm
 a0o422QiXoAsn/waDyRm44pJASosIalf7K/+z8NiC9bokO2go09kqHoMm8Nj8Iy0IROR+i+Lv45
 JEvgqNJcL+PY4L8UpD/28hfYfRD05N274T6EQxpVqrYudV9RoZAxHbn7iEW9auJd6gz5FnWz5Uq
 s0zA=
X-Received: by 2002:a05:6820:c751:b0:71a:ce08:baeb with SMTP id
 006d021491bc7-71c29a718b6mr3949442eaf.49.1796918342695; 
 Thu, 10 Dec 2026 07:59:02 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:4094:27eb:fcd5:65b7?
 ([2600:8803:e7e4:500:4094:27eb:fcd5:65b7])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2acb87bfsm5858601eaf.9.2026.12.10.07.59.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 07:59:02 -0800 (PST)
Message-ID: <dcc2e3d2-e555-49b6-af1d-4a1fe25300e2@baylibre.com>
Date: Thu, 10 Dec 2026 09:59:00 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/5] binman: test: only run OpenSSL engine tests when
 engines are supported
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: Quentin Schulz <foss+uboot@0leil.net>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>,
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>,
 Enric Balletbo i Serra <eballetb@redhat.com>,
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Marek Vasut
 <marex@nabladev.com>,
 =?UTF-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>
References: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
 <20261204-openssl-no-engine-v2-4-b93d0d3f1986@cherry.de>
 <179676875092.2112139.301178629238382652.b4-review@b4>
 <480ac45f-fac8-4cfb-93db-7acc6c96a3b3@cherry.de>
 <179691479641.2112139.5718633180679715286.b4-reply@b4>
 <e957a38d-80db-44b0-8e66-11895abd66e4@cherry.de>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <e957a38d-80db-44b0-8e66-11895abd66e4@cherry.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 9:29 AM, Quentin Schulz wrote:
> 
> 
> On 12/10/26 3:59 PM, David Lechner wrote:
>> On 2026-12-09 19:04 +0100, Quentin Schulz wrote:
>>> Hi David,
>>>
>>> On 12/8/26 11:25 PM, David Lechner wrote:
>>>>> We have tests making use of OpenSSL engines, and they depend on engines
>>>>> being supported by OpenSSL at build time both for compiling our dummy
>>>>> OpenSSL engine but also for mkimage to be able to make use of engines
>>>>> (via lib/rsa/rsa-sign.c).
>>>>>
>>>>> This is an issue because OpenSSL engine support has been deprecated in
>>>>> OpenSSL 3.x and is removed in OpenSSL 4.x. This is an even bigger issue
>>>>> because Fedora decided starting f41 it'll not ship openssl/engine.h
>>>>> anymore by default (one needs to install openssl-devel-engine) so the
>>>>> binman test suite will fail when attempting to compile our dummy engine
>>>>> or when trying to sign with a PKCS11 OpenSSL engine.
>>>>>
>>>>> There's a bit of a dependency issue because *technically* Fedora (41-44)
>>>>> still supports engines even though it declares it does not, it just
>>>>> discourages you to *build* software with engine support (you need to
>>>>> install openssl-devel-engine to work around this). So you *could*
>>>>> theoretically use engines for signing FIT images, provided you have a
>>>>> lib/rsa/rsa-sign.c (via mkimage) compiled with support for engines.
>>>>> Considering we build tools in CI just before running the binman test
>>>>> suite and that I'm assuming people will follow this to run the test
>>>>> suite (I do), I made the decision to have mkimage and binman come from
>>>>> the same U-Boot tree and thus trust what Fedora tells us is possible or
>>>>> not by having a small tool follow the same ifdefery we have in
>>>>> lib/rsa/rsa-sign.c to gate engine support.
>>>>>
>>>>> Note that I know binman tests isn't the right place to test mkimage, but
>>>>> the signing infrastructure already exists so I'm abusing it right now
>>>>> for that purpose, until we figure out a better way to test signing with
>>>>> mkimage (without needing to run the binman test suite).
>>>>>
>>>>> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
>>>>> ---
>>>>>    tools/binman/ftest.py                        | 30 +++++++++++++++++++++++++++-
>>>>>    tools/binman/test/Makefile                   |  5 ++++-
>>>>>    tools/binman/test/openssl-engine-supported.c | 11 ++++++++++
>>>>>    3 files changed, 44 insertions(+), 2 deletions(-)
>>>>>
>>>>> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
>>>>> index 567ffa96b2b..73551929bc8 100644
>>>>> --- a/tools/binman/ftest.py
>>>>> +++ b/tools/binman/ftest.py
>>>>> @@ -8472,6 +8472,13 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>>>>>               OpenSSL Engine"""
>>>>>            if not elf.ELF_TOOLS:
>>>>>                self.skipTest('Python elftools not available')
>>>>> +
>>>>> +        ossl_engines_path = TestFunctional._elf_testdir
>>>>> +        try:
>>>>> +            tools.run(ossl_engines_path + '/openssl-engine-supported')
>>>>> +        except ValueError:
>>>>
>>>> Is this going to swallow other errors besides exit code of 1?
>>>>
>>>
>>> I don't think so? tools.run() raises on all non-zero return code as
>>> returned by Popen.wait(). See tools/u_boot_pylib/tools.py:run_result(),
>>> tools/u_boot_pylib/command.py:run_pipe(). What are the other errors you
>>> worry about? This binary can only return 0 or 1.
>>>
>>> Cheers,
>>> Quentin
>>>
>>>
>>
>> I was wondering what happens, e.g. if `openssl-engine-supported` does not exist.
>> Probably not likely to happen in practice though.
>>
> 
> I can add:
> 
> ossl_engine_supported = TestFunctional._elf_testdir + '/openssl-engine-supported'
> 
> if shutil.which(ossl_engine_supported) is None:
>     self.fail(f'Could not find {ossl_engine_supported}')
> 
> (not tested) before the tools.run(ossl_engine_supported) to catch this issue.
> 
> Cheers,
> Quentin

I would not add an extra check just for that. It isn't the only odd thing
that could happen.

