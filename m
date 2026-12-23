Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6D6606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qF3aRMHO;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aDSltNfx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4101780998;
	Wed, 23 Dec 2026 12:52:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ojEXURqfrFaZ; Wed, 23 Dec 2026 12:52:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 97B7180DEB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798030356;
	b=BSlFb8k3cdb1mLEchMf8GGuXbIZuBAcBbX6wrcFth2ydLLfw+XTr+6OUw352VovU7bfI
	 gx0IwWk/wa+tqovz88udCKQFnWeAIHuuWjWFO4CxlT/X60ah3gPD90YqMq52910g9JD6j
	 OaNcWfzxM6l9FB+Gfe07QZeE+KYl80BWb0CMucYbfeiZJVPuWFaFpHGufnD9hz6M0/pvS
	 kYNCqsBUMzjP1Y1wtApugsHuKCykvkxOGE8Y3WSKY4MdSPb0p9H60y4nBwj2jNmCn4Q6i
	 nWudzujN2lo0dWM46PjEoZUtODFG1ShWZMKY+AEfIYF7KkYzEuGVoz+6BKmmHyAbSwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798030356;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qX0jIDhVo6I3qVm19xGX0quHYtlc4Pu/K5f6GciYiiQ=;
	b=jVIxfVUwYXJFFQiGLyPYKqheWX0xsS3tZj8mI+vcALkkRsfgNm4W8yvYxjeLEgrcddne
	 y98Rcgjy/+JYK933pcWe1pOz6UO3xQu4d877StFwBnvAngwsgCTUiYv2/9TXdQBeweIKj
	 mbWyiDhjx13/DwRM6n470sUi04IgDGIRvljrsXZVHuTPS2oi+8NDHXhRe+s7mLEJ9/24o
	 p9OXr4MRiDI4UllJqTBBxGqerz4+CMI/SCd75njXQi9drTQHok2eaCsAzj7MmGAtvWJeT
	 1ytGOGXKj5V4pyekg5kGcqIF789TZ30SFlbV6mc614IGf0ZOwhrYP8BZZWC81nOp/zA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aDSltNfx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798030356;
	bh=qX0jIDhVo6I3qVm19xGX0quHYtlc4Pu/K5f6GciYiiQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qF3aRMHOoS41zH3zTQQx2oxfbzDf07fNShTOn6NSR10o88LZsgeJqqHkO+7cHrXKw
	 MWKlAPzybGMAMmPeXg1Swc+/QLEry1dtlu6okYYFh7BrZExs8hA05IZoQaTmDiSk1/
	 9ffqVfcSz5ww533fI3STo4AQ6vulCSVwVXprYwnI6oys3WKx/ZaI85qIhA3qTzUJvJ
	 Sh7UTExoNZmxyyriZhgERkNkO7hx5G//oBo2EAQdIqOqAXlogWrS4GVveuKnSMnfPl
	 7B5Lj9I881lLKXBNWTLFq0eMDxPKgcGZlr7uVCEhpF/W9jlwYV4i8WOVPAvE1CFlu1
	 DnfUMk3XaNwRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 97B7180DEB;
	Wed, 23 Dec 2026 12:52:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 611251A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 12:52:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5284780DEB
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 12:52:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CwuAYX3T_uO1 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 12:52:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D1C5780998
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12c; helo=mail-yx1-xb12c.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=aDSltNfx
Received: from mail-yx1-xb12c.google.com (mail-yx1-xb12c.google.com
 [IPv6:2607:f8b0:4864:20::b12c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D1C5780998
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 12:52:33 +0000 (UTC)
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-6820c83584cso1663724d50.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 04:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798030352; x=1798635152;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=qX0jIDhVo6I3qVm19xGX0quHYtlc4Pu/K5f6GciYiiQ=;
 b=aDSltNfx35rZCPoDB8pNFwhYNe63qZbbz6n55V8UvR7uPylinClAD8pLhXFA0foBV8
 /aDq/n+ZbwkuJcq9o7hp1FLIkcPOPoACUR4+PK36OaMVvI3ymSE16lG+tRMUdqzKKgND
 5sMz2REmmZr/j0hl49wyDz5nWbUYkIHuG1wb0AsELt2qQu4aylvb2iK9BSuc7zTjqRXp
 P+gTtuAkFDYETLS5IX+vXNOmyF1s9xTsS39ftkG+h0gkc/xsgBYytRaPdeK2vqhSYKMr
 X4arqcqwcn1MRTcs0nuC/MRLe1sAhxUXN4SY18B3CqegJkRxPHkfI3KZXbAgnm3LhA9O
 iAbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798030352; x=1798635152;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qX0jIDhVo6I3qVm19xGX0quHYtlc4Pu/K5f6GciYiiQ=;
 b=0xPpsPko7fgeMrmZyW9zrO0r16iasgknQW6ulULV3Ju4agLVQvx/yV5UcrTXDK7pui
 qLxkkSYv93Gz8ACPRpF9zEFAGCxJLwPAiuxBqIBGTmv/Wb/lPm8UD6dCqjFHNW4pcmky
 +eQdrR6YaaU3psYy0Cuqc36QoFaohdf9m07Z9wZSkBfhskMTRC9+99Db8nu+MeHjZkfL
 i2vQjgit2Kl3pcyV8MbZ9mUhRKK9NAfdgS9V1p0iRHuYuNUo7wQv8kVqrHrdu8oepmxL
 ZM8mqRD6HNuialFenhTMUqjHFrUApU1s5726AQM0JDDBjyeFvVhkJSzxJ6MRcIeWpS38
 B4XQ==
X-Gm-Message-State: AB4q+uG1VYiKrIwegGymhn/28D9zJ50Upt0iVDp+UWG9ZqgDntmsTw0B
 LEwSzFB4ZM8IUipkSnJGC8/chfMFivBIwZl9ek5mh1hV2/Z9MXKgN2ApAYxPGhfDhXg3hADKQoy
 cZJM5F4vS1bRwMLzzkoQji0e1eocF7ZEAd65S1WzXiQ==
X-Gm-Gg: AZFdTZd/Y1uUJxTPVBlGg/XYMZ9UEtaOzDzJosx1Z8sgdZ778hCieI70PgmC7NXrLGx
 DQxLSZtTwu1oZmuuDfdZ6HzqLL/0ETRXEQoCItPBWevXarSDlruk4goOt4kRqHT7FKtqA5fisS0
 UiecyR6LMnd/pvw7f+N1lDlnDZFBs50ruEMATAsv6G03AkICK5oTsOC0/lmquH1XG+YBPl1d5Ap
 TO+spedsMOQkFCsiDvub492EuGqO7mWrpl8mwF5pnBYihLUGVAHfaMSijh06kzEUoYysxk7IRbX
 vrgxdIWDluQH7uJ/skXiRcG1tsdlS1eKC8bo4B4Wpyw7nzzp2VvMNKb5naGu1yRFKZO0v+HS0fr
 fA354SlmmBFQjrFp3k13sAo+cp18okNdgsU8VhIXkZ07Eyz109v2hsivBhtPzJqmmOLPwb+3YIm
 Bh+d4mg8MUDY8hZhIDeoO3q3Hk2mSyxoHfNdNE+iJGSnypfl8zf6kXFXwAULjSNm87SzhP8Zceh
 f0JpeLsP2Xmei07rWbSG7IYCedobxsYWT2Nh2DfNygNdKNeLhHiZX3bS+mHF7nEBPGC0KponPgz
 NOepFJMGcnoJBw2yjfo3Dtg2ACiICjtjmr0SVR7huNZYW0/DlvS603FeuhI4en0yjzgqStP1N4M
 c/IyA+3R9+rZ0X9FSMJBPz8eiVHYnEFWIyWWGTcqASBfJld3ToJKBBybL8Buw1NvjklRpt669GG
 8U1AF6M+DhRmjSBzqfT9VntZO9kpPkdfl7c5YG4a8Bb5NFQejrziT8bY1uAsz1Bfgap5LigjonF
 efvgEWn2bJ64UUd9A==
X-Received: by 2002:a05:690e:1389:b0:680:3e15:f1b3 with SMTP id
 956f58d0204a3-6820eb1f72amr1482018d50.31.1798030352035; Wed, 23 Dec 2026
 04:52:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1794221712.git.harsimransingh.tungal@arm.com>
 <CAC_iWjJJdWmZGE-bn+NZhY6Uf9PVkpVLB4i+Oj+mMtLz0MAxSA@mail.gmail.com>
 <8bb573ac-5f36-419a-9075-4a0da94bb351@arm.com>
In-Reply-To: <8bb573ac-5f36-419a-9075-4a0da94bb351@arm.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Wed, 23 Dec 2026 14:51:55 +0200
X-Gm-Features: Aa3M54oz6bOp0WK-4brh_ih6n18MzJKvsfES58nKR-0kLlzRJdE970gyRT0tsFo
Message-ID: <CAC_iWjKqaUn-2FCGDZD59NC=yDYnRk+ay88fZ4DYn=2XvMQqDQ@mail.gmail.com>
Subject: Re: [PATCH v7 00/22] arm64: FF-A runtime transport for EFI variables
To: Harsimran Singh Tungal <harsimransingh.tungal@arm.com>
Cc: u-boot@lists.u-boot-project.org, 
 Abdellatif El Khlifi <abdellatif.elkhlifi@arm.com>,
 Tom Rini <trini@konsulko.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Simon Glass <sjg@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harsimran,


On Wed, 23 Dec 2026 at 12:52, Harsimran Singh Tungal
<harsimransingh.tungal@arm.com> wrote:
>
>
>
> On 16/11/2026 20:00, Ilias Apalodimas wrote:
> > Hi Harsimran,
> >
> > The CI is broken on this one
> > https://git.u-boot-project.org/u-boot/custodians/u-boot-tpm/-/pipelines=
/2063
> >
> > We are already in v7 and skimming through the patches I found more
> > things that will break EFI runtime. I'll add comments in the patches
> > later this week. We are on v7 and I'd like to start making the
> > patchset smaller. You need to break this down and send a series of
> > patches that are already reviewed/acked (the ff-a arch parts?) so we
> > can move it forward.
> >
> > Thanks
> > /Ilias
> >
> Hi Ilias,
> Thanks for your feedback.
> Apologies for delayed response. I will address all the review comments
> on v7 and send the new patchset soon for review.

If its not too much trouble can you rebase your patchset on top of
[0]. I expect to merge this once Heinrich finishes his review.


[0] https://lore.kernel.org/u-boot/20261219094219.1582403-1-ilias.apalodima=
s@linaro.org/

Thanks
/Ilias
>
> Thanks
> Harsimran Singh Tungal
>
> > On Tue, 10 Nov 2026 at 11:58, Harsimran Singh Tungal
> > <harsimransingh.tungal@arm.com> wrote:
> >>
> >> Hi all,
> >>
> >> This series adds FF-A runtime transport support so EFI variable runtim=
e
> >> services can communicate with the secure world after ExitBootServices(=
).
> >> It also extends tests, documentation, and Corstone-1000 configuration =
to
> >> validate the runtime path and keep boot-time behavior aligned with the
> >> runtime flow.
> >>
> >> Changes in this series:
> >> - Add EFI runtime-safe memset helper and FF-A runtime transport suppor=
t.
> >> - Add runtime-safe FF-A direct-message handling and ExitBootServices s=
etup.
> >> - Implement FF-A runtime communication in the EFI variable TEE backend=
.
> >> - Enable EFI runtime SetVariable(), GetVariable(), GetNextVariableName=
(),
> >>   and QueryVariableInfo() over the FF-A transport.
> >> - Add sandbox FF-A runtime transport tests.
> >> - Extend EFI selftests for runtime variables and enable bootefi selfte=
st
> >>   on Corstone-1000.
> >> - Document the FF-A runtime transport and runtime-variable selftest fl=
ow.
> >>
> >> Testing:
> >>
> >> Tested on Corstone-1000 FVP with the Trusted Services SMM Gateway SP.
> >> The instructions to build and run the Corstone-1000 FVP are available =
at:
> >>
> >>   https://corstone1000.docs.arm.com/en/corstone1000-2026.05/user-guide=
.html
> >>
> >> The SMM Gateway SP provides the MM variable service and exposes the MM
> >> Communicate endpoint over FF-A direct messages.
> >>
> >> The EFI runtime variable selftest was run in two phases. The setup pha=
se
> >> creates a non-volatile runtime variable before reset. On the U-Boot
> >> prompt:
> >>
> >>   corstone1000# setenv efi_selftest 'variables at runtime setup'
> >>   corstone1000# bootefi selftest
> >>
> >> Then reset the Corstone-1000 FVP and run the verify phase. The verify
> >> phase checks that the variable is available after reset, then exercise=
s
> >> the runtime get/set/append/delete paths. On the U-Boot prompt after
> >> reset:
> >>
> >>   corstone1000# setenv efi_selftest 'variables at runtime verify'
> >>   corstone1000# bootefi selftest
> >>
> >> Both phases completed with Summary: 0 failures.
> >>
> >> Additional testing:
> >> - Tested the OP-TEE/non-FF-A QEMU setup by booting Linux through U-Boo=
t
> >>   EFI and mounting efivarfs successfully.
> >>
> >> Changes in v7:
> >>
> >> Address Ilias Apalodimas's review comments:
> >> - Rebase the series on top of U-Boot main.
> >> - Fix per-patch buildability of the runtime variable patches.
> >> - Move the u16_strsize() runtime annotation before runtime callbacks a=
re
> >>   installed.
> >>
> >> Link to v6:
> >> https://www.mail-archive.com/u-boot@lists.u-boot-project.org/msg09457.=
html
> >>
> >> Link to v5:
> >> https://mail-archive.com/u-boot@lists.u-boot-project.org/msg05824.html
> >>
> >> Harsimran Singh Tungal (22):
> >>   efi_loader: add runtime memset helper
> >>   arm-ffa: store boot-discovered runtime data separately
> >>   arm-ffa: add runtime-safe FF-A SMC wrapper
> >>   arm-ffa: add runtime direct-message support
> >>   arm-ffa: reuse direct-message helper at boot time
> >>   arm-ffa: enable runtime context at ExitBootServices
> >>   arm: cache: keep range maintenance available at EFI runtime
> >>   efi_loader: add MM SP status mapping for FF-A variables
> >>   efi_loader: make MM transport selection runtime-safe
> >>   efi_loader: make FF-A MM SP notification runtime-safe
> >>   efi_loader: make FF-A MM communication runtime-safe
> >>   efi_loader: reserve FF-A shared buffer for runtime variables
> >>   charset: mark u16_strsize() as __efi_runtime
> >>   efi_loader: enable TEE runtime SetVariable() over FF-A
> >>   efi_loader: enable TEE runtime GetVariable() over FF-A
> >>   efi_loader: enable TEE runtime GetNextVariableName() over FF-A
> >>   efi_loader: enable TEE runtime QueryVariableInfo() over FF-A
> >>   corstone1000: enable bootefi selftest
> >>   efi: selftest: add runtime variable tests with non-volatile storage
> >>   test: dm: add sandbox FF-A runtime transport tests
> >>   doc: arm64: document FF-A runtime path for EFI variables
> >>   doc: bootefi: note two-phase runtime variables selftest
> >>
> >>  arch/arm/cpu/armv8/cache.S                    |   8 +
> >>  arch/arm/cpu/armv8/cache_v8.c                 |  20 +-
> >>  arch/sandbox/include/asm/sandbox_arm_ffa.h    |  16 +-
> >>  configs/corstone1000_defconfig                |   3 +
> >>  doc/arch/arm64.ffa.rst                        |  88 +-
> >>  doc/usage/cmd/armffa.rst                      |  11 +
> >>  doc/usage/cmd/bootefi.rst                     |  31 +
> >>  drivers/firmware/arm-ffa/Kconfig              |  11 +
> >>  drivers/firmware/arm-ffa/Makefile             |   4 +-
> >>  drivers/firmware/arm-ffa/arm-ffa-runtime.c    | 294 +++++++
> >>  drivers/firmware/arm-ffa/arm-ffa-uclass.c     | 114 +--
> >>  drivers/firmware/arm-ffa/arm-ffa.c            |  16 +-
> >>  drivers/firmware/arm-ffa/ffa-emul-uclass.c    |  49 +-
> >>  include/arm_ffa.h                             |  16 +-
> >>  include/arm_ffa_priv.h                        |  22 +-
> >>  include/arm_ffa_runtime.h                     | 191 +++++
> >>  include/efi_loader.h                          |   3 +
> >>  lib/charset.c                                 |   2 +-
> >>  lib/efi_loader/Kconfig                        |   4 +
> >>  lib/efi_loader/efi_runtime.c                  |  20 +
> >>  lib/efi_loader/efi_variable_tee.c             | 780 ++++++++++++++---=
-
> >>  .../efi_selftest_variables_runtime.c          | 715 ++++++++++------
> >>  test/dm/Makefile                              |   3 +-
> >>  test/dm/ffa.c                                 |   6 +-
> >>  test/dm/ffa_runtime.c                         | 123 +++
> >>  25 files changed, 2031 insertions(+), 519 deletions(-)
> >>  create mode 100644 drivers/firmware/arm-ffa/arm-ffa-runtime.c
> >>  create mode 100644 include/arm_ffa_runtime.h
> >>  create mode 100644 test/dm/ffa_runtime.c
> >>
> >> --
> >> 2.43.0
> >>
>
> IMPORTANT NOTICE: The contents of this email and any attachments are conf=
idential and may also be privileged. If you are not the intended recipient,=
 please notify the sender immediately and do not disclose the contents to a=
ny other person, use it for any purpose, or store or copy the information i=
n any medium. Thank you.
