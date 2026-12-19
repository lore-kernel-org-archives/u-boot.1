Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C03A606A334
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LNLdxQdE;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYp/Pnmi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 989E240B37;
	Sat, 19 Dec 2026 09:48:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B3fFP7-mY0ZV; Sat, 19 Dec 2026 09:48:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 31701406E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673692;
	b=mjYG7z2DTPocmHTwJietvZBfnv7zUPy58EagjkkrEP1nU5wYGQ4zr/lPM/1XF7zPmBQi
	 Nna2Bua3LObLvNrAqnmAbd7O7C+Q3cMzXsdSZFTG5FfK+RI5xHqZxT+TlzDVE6hJiYnrZ
	 7txUzo+RLhOUO34PE/QBojebRtcNGSIOeTHQgspLV2PTqVS9dGJ2fZqAjs75TgCRntBHD
	 qFURgT5mDIU/7z5axhubcGC1lToo+eQITLlqvcD5+etDkX7/3rZkYLD6+0gq2j2D0EetF
	 ldDRwgt3KWHMBor8A1Oi3U66FhprkoJLucXYF7/QPD7ex+UMDeUtOx7Dz7Fv0vyj7/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673692;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=VShXF/djnZfCIcdu9oZr0czkKEi6IBz6Xn1aLy56sdY=;
	b=RbLhQ3JjCcaCtEb92yhhMa9O5EagRtH5PEpymy6O1hPP8lKOerQ7cU0BRa58zoId61Lu
	 wre8QTDM4Za3/XWpABCqBjVqc0BatM5HTvLr0HfN3lMGSp38cQiR2MFARVCKyymCLnMLy
	 IIi/vjfSBPnN2ySs61VzQCkcJBiSmkavRsprCD7vAHRjSIvzyYC9DXla0HNCiqK0fqjUX
	 ZDbS+iX+YrGXg4Tke+TF5HX4Ohbgr5K1tsqCWTHvemoY8FMMG6ADd4TvPxN+EQny7Nq93
	 Ka2HnigZDF576yOUq6gjfocxplzZTyx15VIiWkwpBOEf6c/WXpknJvzr2ZwGqxGxZJw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673692;
	bh=VShXF/djnZfCIcdu9oZr0czkKEi6IBz6Xn1aLy56sdY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LNLdxQdENcXA5RPdPUkRmQgwhzZC3TOWu8SXlxwoxo5FH9n3EoAN+TamyH16lZeTy
	 2sDR8BWJkwaosiKcFPGQATFwEx1xfx30Isxt37Pip3rv+oXV8bNo6y3bKYG9594/hg
	 INrZ/1WjPqXs/iTZm/FIGoucdkelTyRts2VO0X7v1IRQIVpoL8WHLr1kq+ylp+d6AQ
	 G3/5/slbT4sQc5ukTVhSIT2IgxVUtGVy3VRpscGZWN0QnHnh1v6/7N1vNBfbPFgAwc
	 Mxvf6T/MiMlA9YaMfjHK/9RjR/dWm4+G29oh5RjnCqXYWFHu/HwTau4wksjRJhVPYQ
	 pFBjGYCI7Obmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 31701406E2;
	Sat, 19 Dec 2026 09:48:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E283E4E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:48:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4B22140087
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:48:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9LXRanSQC4Jp for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:48:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C0D9140063
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=lYp/Pnmi
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C0D9140063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:48:08 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c598f0c533fso117331466b.0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797673687; x=1798278487;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=VShXF/djnZfCIcdu9oZr0czkKEi6IBz6Xn1aLy56sdY=;
 b=lYp/PnmiKjX8eqKfCVbJSiz+YZ1xjMy6fJ37ixdE1Wic4I6rReLiGsUJMvOLpCIKiv
 0MJb0nXWMTksGudWVeBX45fMCg18RaC54ysoH/8766PjlGhfMPoJQ8pbP+xF97ED3Uyk
 CTLzPWkhlHNja+VOzovBqQxFo/a1f/+IrPlEdIvI8CFMkeCwo9QxsH4vC+V3TkTcVsNZ
 WGzd6QNHFxFiGAbyoaOVRHzzxdpQvnlmonraksRdOooWAyEIaM2EQLlDrNhyF6VKjgdU
 RRrZj8zUHbygX9mRsWxa2CxzWoDcE67CJctF2gvCGB/JUxJvE9GWI0UhWtgZPMTkMUNt
 0oAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673687; x=1798278487;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VShXF/djnZfCIcdu9oZr0czkKEi6IBz6Xn1aLy56sdY=;
 b=aDzUSptiEW4Dr2bGDzLEDz1JvOJKo12qvGbPBauvV8rvAG000t5+0IfQv4qL3KA+Hm
 ZF4bt9evsWbFkYXvcorzK2WAD8UCxDP2+4eN1YzaWmR7fWW6VosqBY8oh514FnLue43H
 tvC+wZT6L5waICJzwt0/1LQc3Y79cE0oQjEWcATRh3yPZDaKCIRHVcjCqFUuId9diMCO
 JfLANTuMoyPUm8Z4aqBsqyvLreFsNi56UPipu++5ZZAZuzyNOx01ctVEMrrgM/RKrwLm
 DLJIaDNcV7vuqr7lq52IVDVc8+5NWqmlnMMNeARPZ4i3jWiQYn9j1gj4b9jU8igNZjZ5
 XTPA==
X-Forwarded-Encrypted: i=1;
 AL+hErFeHCu6MtG9c3n26RjfNhug42IyRuyb8nCfiPJBS1rqYHlz+t6+fJdAyNxJExsxyHmaIk7lEfc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHNhK8ZIxaNFcMG5E02vY/tQi+Pa15vruh7/ZfAjNhm1jmHdD0y
 mnXJRplYSFVtfmXxudxkQVYWUAjPA34WZ8gW5PDTVEaAAlHnAGjl6HkP9iW90XVLo3i7HaQ2uT+
 xpvJ/eYIyq7pbeYV6w71Zv/jo5McYTiM=
X-Gm-Gg: AZFdTZeYmQMAqVOwWuZvJTJNRpk2RokkfkZ3RJ9ZKDZ5Ge4ZR6cZwt9uYmFu9TDyftI
 TFkGEDEknjvoGI6rn0d+R6Qfv2wct7IuND/0zYILzCL8Nv8YGN0M+KfEDtZdgSpfR2Xf8rCFOz3
 Hqi1hy8C5SeFFODdV6u9I1DIZ2hj2wO4I8HA1Pr2ZElNydezkZ8KzOi1ttD3nQOzM07XKHOOY0T
 UVZmWMkcJfj7Zm8PPnx/X1hS13yF2Ug77IEzjgGpQv7JTVJlDJq91yNOnWaI66hM9YL0Sk8CYva
 ZfY/zhLxm4YQ4ABUDH5RPfLWQ1gRlwBC0k6PZ1Kyp4jTsRiJkROLbLymln2Wd3zoIMLrFNN3Puw
 Yf5dJKkhmsP1FbllWK9HQhY+fdl7JL/aatXhdfGQ4USiyvi34SozFqLWM
X-Received: by 2002:a17:906:4fc5:b0:c56:63d8:a020 with SMTP id
 a640c23a62f3a-c599c77148bmr55150466b.48.1797673686375; Sat, 19 Dec 2026
 01:48:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261002-config-v1-0-11bb20983682@gmail.com>
 <20261002-config-v1-3-11bb20983682@gmail.com>
 <888f4840-7c54-4b24-85a0-b3cb645a94bc@0leil.net>
 <CAC928HZwf5yv0MTp42sFtZoMyW+ug44PFyE6HWftHQJb+CXXPw@mail.gmail.com>
 <f98899ac-148b-4256-a7c7-5ff23f535dd9@cherry.de>
 <CAC928HZzCScUNwCng5bEv_=yepf5z5i=eS2+D7yn3FpqGDd6uw@mail.gmail.com>
 <02f2ac16-6b4e-4b93-86f7-df202af21af9@cherry.de>
In-Reply-To: <02f2ac16-6b4e-4b93-86f7-df202af21af9@cherry.de>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sat, 19 Dec 2026 10:47:54 +0100
X-Gm-Features: Aa3M54o4wKi-nZQ7vOz30NS9ldTVTo-n-YBF_wcW8FC8y4l3mahOD3wUL8-ksew
Message-ID: <CAC928HZyOxVRAZbYKaVMpLRDgExpPW_PnqLWKJqEZuRjC-oeUA@mail.gmail.com>
Subject: Re: [PATCH 3/4] arm: rockchip: Avoid BSS SPL config options when
 unneeded
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jonas Karlman <jonas@kwiboo.se>,
 Johan Jonker <jbx6244@gmail.com>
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin,

Il giorno lun 14 dic 2026 alle ore 19:40 Quentin Schulz ha scritto:
> Hi Massimo,
>
> On 10/17/26 11:02 AM, Massimo Pegorer wrote:
> > Hi,
> >
> > Il giorno ven 16 ott 2026 alle ore 10:00 Quentin Schulz
> > <quentin.schulz@cherry.de> ha scritto:
> >>
> >> Hi Massimo,
> >>
> >> On 10/14/26 8:22 PM, Massimo Pegorer wrote:
> >>> Hi Quentin,
> >>>
> >>> Il giorno mer 14 ott 2026 alle ore 18:25 Quentin Schulz
> >>> <u-boot@0leil.net> ha scritto:
> >>>>
> >>>> Hi Massimo,
> >>>>
> >>>> On 10/2/26 6:36 PM, Massimo Pegorer wrote:
> >>>>> The configuration options SPL_BSS_START_ADDR and SPL_BSS_MAX_SIZE are
> >>>>> guarded by SPL_HAS_BSS_LINKER_SECTION and SPL_BSS_LIMIT options in the
> >>>>> common/spl/Kconfig file where they are originally defined. Addition of
> >>>>> a second config statement without 'depends on' guard causes these two
> >>>>> options to be put in the configuration even when the guard is not
> >>>>> selected, which is unneeded and sounds wrong.
> >>>>>
> >>>>
> >>>> I'm sorry, I don't understand the issue. Can you clarify or provide a
> >>>> way to reproduce the issue? Multiple definitions of the same Kconfig
> >>>> symbol are "combined" as far as I know so this shouldn't be an issue.
> >>>
> >>> The reasoning is almost the same I've tried to explain in [1]. Sorry if it
> >>> sounds like ancillary changes. But in this way qconfig tool is more effective
> >>> and helpful.
> >>>
> >>
> >> OK, so I *really* do not want to start doing this, especially if we
> >> don't have anything to make sure we don't do the same "mistake" again in
> >> the future. I'm sure there are *tons* of other symbols with a similar
> >> issue. I was under the impression that Kconfig would simply merge
> >> symbols of the same name, but this behavior seems to indicate there's
> >> some additional gotchas (or bugs). It'd be nice to know if upstream
> >> Linux suffers from the same issue or not. If not, then it's likely
> >> because we are far behind Linux for the Kconfig we use. If it is, then
> >> maybe it's a bug the Linux kernel isn't aware of and we/they should fix,
> >> or the documentation isn't clear enough on how we can specify additional
> >> information by "redefining" the symbol.
> >>
> >> There could be some issue depending on the parsing order for the
> >> symbols, I think there's an importance for which symbol gets parsed
> >> first before it is "redefined".
> >>
> >> Can you try to reproduce with the Linux kernel? Does anyone have an idea
> >> on how to tackle this issue maybe?
> >
> > My two cents: I think this is quite intrinsic to the flexibility of Kconfig
> > language: IMO, it is a powerful language, but not strict enough to avoid
> > headaches and not-so-expected results sometimes. As stated in [1]:
> >
> > "A config option can be defined multiple times with the same name, but every
> > definition can have only a single input prompt and the type must not conflict."
> >
> > Therefore, there is nothing special in the first definition, compared to the
> > next ones, except for the config option type initialization. With or without
> > an input prompt. On the other hand, regarding the if/endif sections, [2] states
> > that "the dependency expression of the if statement is appended to all enclosed
> > menu entries". In other words, it is exactly like having a "depends on TPL"
> > attribute under each of the config options in the if/endif TPL section.
> >
> > Having a single definition of each config option can help, but with some
> > trade-offs, as you have already outlined. I remember an email from Tom about
> > this point but I can no longer find it. Moreover, each reverse dependency, e.g.
> > "select FOO" lines, can break the game [3]: "select should be used with care.
> > select will force a symbol to a value without visiting the dependencies. By
> > abusing select you are able to select a symbol FOO even if FOO depends on BAR
> > that is not set." And "imply FOO" lines, in some ways, too.
> >
> > [1] https://docs.kernel.org/kbuild/kconfig-language.html#menu-entries
> > [2] https://docs.kernel.org/kbuild/kconfig-language.html#kconfig-syntax
> > [3] https://docs.kernel.org/kbuild/kconfig-language.html#menu-attributes
> >
> > To make the game even more puzzling, note that there are several nuances of
> > dependency: we can build and run with TPL_LDSCRIPT and without TPL, therefore
> > someone may be wonder why TPL_LDSCRIPT should depend on TPL. There are build
> > time dependencies, run time ones, and logical ones (this is our case, here), and
> > just one way to convey all of them at configuration level.
> >
> > If I am wrong, I would be happy to learn something new, of course.
> >
>
> I eventually came to the same conclusion.
>
> > That said, I do not understand what exactly it is that you *really* do not want
> > to start doing.
> >
>
> I don't want to start maintaining a list of dependencies in multiple
> places. Nobody will remember and it'll keep breaking. I was about to say
> that nobody really should read the .config and use the defconfig
> instead, but then I had to dig deep into the database from qconfig.py
> last Friday and I was upset by the same things as you: there are things
> in there that shouldn't be there and make finding boards with a specific
> config unnecessarily harder (and error-prone).
>
> I think we should try to reduce the number of redefinition of symbols,

I totally agree on this point.

> project-wide. It is however a bit nasty to shove all our
> Rockchip-specific stuff in the Kconfig file where the symbol is
> initially defined, but maybe that's for the better in the end?
> What I don't like about it: many people will be in Cc of those patches,
> and they don't necessarily need to be (at the same time, they would then
> be aware of our (potential mis-)use of them, so general awareness
> increases), you'll get in Cc of many patches for the next 6 months if
> you change a high-traffic Kconfig file and I hate that for me (so for
> contributors, even more), potentially very big amount of dependencies in
> the original definition. For Rockchip, I would like to see us move away
> from redefinition, but I'm not sure whether it's desired at the
> project-level or worth it.

Clear. I do not see any solution, and I suspect there is none that can avoid
all the disadvantages you stated. With tristate (boolean in the end), we can
use 'select'/'imply' (but they have their drawbacks). But with string/number,
we have only 'default', which can be used only in the option definition or
redefinition.

Note that there are also non-trivial semantic aspects related to the
alternative approaches. In v2 [1], the new patch puts the following
statement under the SPL_BSS_MAX_SIZE config option definition:

        default 0x8000 if ARCH_ROCKCHIP

But to be strictly compliant with the pre-patch situation, I would have written:

        default 0x8000 if ARCH_ROCKCHIP && ROCKCHIP_COMMON_STACK_ADDR

However, since 'default' is just a "soft" setting that the user/defconfig can
override, and since the change has no effect on interested configurations
(.config), I preferred to simplify it and make it easier.

>
> I tried:
> diff --git a/arch/arm/mach-rockchip/Kconfig b/arch/arm/mach-rockchip/Kconfig
> index 5146713ae070..ce1db2883f02 100644
> --- a/arch/arm/mach-rockchip/Kconfig
> +++ b/arch/arm/mach-rockchip/Kconfig
> @@ -867,3 +867,10 @@ config SPL_STACK_R_MALLOC_SIMPLE_LEN
>
>   endif
>   endif
> +
> +config TEST_SOMETHING
> +       bool "Test something"
> +
> +config TEST_THIS_OR_THAT
> +       bool "Testing stuff"
> +       depends on TEST_SOMETHING
> diff --git a/arch/arm/mach-rockchip/rk3588/Kconfig
> b/arch/arm/mach-rockchip/rk3588/Kconfig
> index 841ae490e85a..7008c9fe75c5 100644
> --- a/arch/arm/mach-rockchip/rk3588/Kconfig
> +++ b/arch/arm/mach-rockchip/rk3588/Kconfig
> @@ -451,3 +451,7 @@ config SYS_CONFIG_NAME
>         default "rk3588_common"
>
>   endif
> +
> +
> +config TEST_THIS_OR_THAT
> +       depends on !TEST_SOMETHING
>
> and with menuconfig, the only dependency is on !TEST_SOMETHING, so we're

Maybe I misunderstood, but to be honest, I see the opposite: the "Testing stuff"
option appears in menuconfig only after selecting "Test something", therefore it
seems like the only dependency is on TEST_SOMETHING, the first one. However,
this is a "pathological" case that does not reveal the effective behaviour
because there is nothing else except the depend statement in the redefinition.
Try this slightly different example which helps:

config TEST_SOMETHING
        bool "Test something"

config TEST_THIS_OR_THAT
        bool "Testing stuff -> select A"
        depends on TEST_SOMETHING
        select TEST_SELECTED_A

config TEST_SELECTED_A
        bool "Testing selected A"

config TEST_SELECTED_B
        bool "Testing selected B"

And in the rk3588/Kconfig:

config TEST_THIS_OR_THAT
        bool "Testing stuff -> select B"
        depends on !TEST_SOMETHING
        select TEST_SELECTED_B

As you can see, selecting "Test something" causes "Testing stuff -> select A"
to appear and "Testing stuff -> select B" to disappear, and vice versa when
deselecting "Test something". Moreover, once "Testing stuff -> select X" is
selected, in one case this causes TEST_SELECTED_A to be selected too; in the
other, TEST_SELECTED_B is selected instead.

In the end, it is a little bit more complicated: it's not replacing, and the
parsing order is relevant, but only partially. It is like the following
definition apply:

config TEST_THIS_OR_THAT
        bool "Testing stuff -> select A" if TEST_SOMETHING
        select TEST_SELECTED_A if TEST_SOMETHING
        bool "Testing stuff -> select B" if !TEST_SOMETHING
        select TEST_SELECTED_B if !TEST_SOMETHING

And for option attributes like "prompt" and "default" the first (this
is why order is not
irrelevant) statement whose condition is satisfied wins.

Apart from all that, have you had a chance to look at the other patches in the
second version of my series [1]?

[1] https://lore.kernel.org/all/20261123-config-v2-0-be23de2a81f5@gmail.com/

Thanks. Best regards,
Massimo

> essentially replacing the whole thing except the prompt and the type,
> when we are redefining a symbol, aren't we? If that's actually the case,
> then I find redefinition unnecessarily dangerous as the actual behavior
> will depend on the parsing order of Kconfig files I assume (and if we
> move symbols around like I did for CONFIG_NET_LEGACY for example, one
> more thing to think about and test for).
>
> @Tom, do you have an opinion on that maybe?
>
> Cheers,
> Quentin
