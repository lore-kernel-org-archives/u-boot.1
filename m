Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC222606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 14:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w0h1goCu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYcXE3oT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 846DF40368;
	Sun, 27 Dec 2026 14:24:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1PC2sGv7aOA2; Sun, 27 Dec 2026 14:24:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6BB5D403B3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798381443;
	b=j2mYpnF+4LQUfL8vCPq8VD9eSR7T7yofj3Db0D6Ie+jiApKRsfrRi3LGViIuffLwx1Dw
	 VrrjiZQZDQfLRunKBFTUpvPB9VvkZJ9u0Mb4KoABXA2fGI4jb7gQx7dQx/75uhw+EaMSS
	 9tBITapMUn11Hgl39DullON2T+fwKdCHFBxB2PDchLTz0llwavN0anYV2n/ZvzDxwLrSt
	 DMrY/SdVmOGMeuTapVUjvDklOdlBrWVmBET+npdXDyIDzS5Ov4QHRlGmvA+47uLiZgZbL
	 paCtHP7ZH2uquv2K0HzT5zIgv0hoNweRiamCqT/uIIdbpqVKmA/8ECD7NbGLVm1RBEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798381443;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=U/ovOpzLDGAdJY8mYr2rzyiIBYK4cIZAqpG4UtoSQ1U=;
	b=akf+WzyRfWsy7UaswrbBXR7Cv0EeMolIUG371GyWB0cY40k3yfs6iHWBP0n3kHiBUpc+
	 juAokU9D6hhssk1Min7H3gMc3nPtquTPbreFKFOmca9N7OWLzywg5PZ5Mr2k4il6gILj9
	 7E7y4hQf+ISuk0jZWa1IZt+YZIrb7RqKRySFohjAEHP3G+QU+rJlAsum/RVH865WaEadl
	 MW3aeWw6kWZuAYXWDYSx8a2nQUf67Gr7MplEo17e/zPv14Ih0Wkl5sbx3q/tB+TVS70nD
	 RndB72eDAhB6SxJOZFjlTcytYbY+yqyQjP/Ok0s2lND+bIG5Eh0+Vu0iT4Q/uq8lehA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798381443;
	bh=U/ovOpzLDGAdJY8mYr2rzyiIBYK4cIZAqpG4UtoSQ1U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w0h1goCu9eqsQaPL4rylImJtuWOy6gdA7nXiJUEg/XOUjc/TUC/1ypTqVL9Q/ZL4d
	 Q4d+IvtfehHFIS3AN7VgSOiHWQdO49VgoYPle/dd2mdfB7IHHXOPdldKuuhldxEV2S
	 pIUeYfoQ3BmpnXnAN9wBhhl4wKkEgvXYPC2VrJ6KWM/pxJCEi+7cS5pa2DUb2zVS5d
	 8pVDrfnHpRYQs5CXgHRn9JyfKv4UGG0efwcK5TcoenYpKxzEJ4QabypTvXzCWpAFY3
	 UYg9gr/xIs25a266sSS30dfJkmfYP1JDCaonRT+j4bDBDuc9WmGvmZr9sRAeln9J1R
	 KYQXRNywZznUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6BB5D403B3;
	Sun, 27 Dec 2026 14:24:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D2C7345
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 14:24:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 89A3380897
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 14:24:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id geKf37JJRzqS for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 14:24:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 78DD980892
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1335; helo=mail-dy1-x1335.google.com;
 envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=nYcXE3oT
Received: from mail-dy1-x1335.google.com (mail-dy1-x1335.google.com
 [IPv6:2607:f8b0:4864:20::1335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 78DD980892
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 14:24:01 +0000 (UTC)
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38af265f23cso10035618eec.1
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 06:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798381440; x=1798986240;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=U/ovOpzLDGAdJY8mYr2rzyiIBYK4cIZAqpG4UtoSQ1U=;
 b=nYcXE3oTaDBXIa1GgSbb6dY0Tj1VJFRixWzhmt1WOx5WW2jhfFwvwmZZCpMESSNTxE
 Gy2cWf58shsJTvvGONmkq4zk3QwjA6zQxzm9y4aIUF4rKmZ7NCtvIjlz69ucq46hs9fc
 J8LLIbh3T2v2jXOx32Pj01OZMT5s425Spv5JRwgu7e1E12IrvJaPyRZr8D8oZo2eDVfp
 gi8uqGASYGDgxaqvRzsS2jOVLqIJKANsxmsRhjCZMsIPd3IC2J5ffQZ2MCOMEdf+4ptt
 Mt8543vP8KvFyw779pJbLCVL5CKKOWxMC0yBbB2R5s8DRx5hdOjITsXBWgRagqkO1LYM
 9KKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798381440; x=1798986240;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=U/ovOpzLDGAdJY8mYr2rzyiIBYK4cIZAqpG4UtoSQ1U=;
 b=VJKlgmgLdUzYRpdAIwJ1EcL8HFZvNYZoyWTlqeKo/Mhxbz7VE81tL7KqpjdoC1+Alx
 EgotyZXWVGVGAgjIyBZzqG4MMjezRjIcfjLsUbhA4LUKA3fgpTw1AK+OcJWqdN9HqnhO
 EMfYn7yPSwsRtzVzhhaHiIbkRqGVNFAmKjBl9a3VWYBeFHyStGtIsm1L4Euk4kQdrNLY
 1yyiRIML4LD/UKS8cQ56NAFtell9yqI+ro+whHr4FzgK0FBmMxBVydN35mEqa7hIXDKd
 i3k/YfVpYgGxqzb2INLQtyLwrXYebpc54oeFOrCwawT+QAbr6T8X2kxP6HwqiHHjjx10
 mifQ==
X-Gm-Message-State: AB4q+uFRCP6UaZBMws/FN511BK/139rN2JErSONcoklra3bq9mZ+j9Q/
 Xhr0rueG4H8By/H5xZd7Ae5R1lW6rcei9BXJbjyKKm9tDTzmDVXVbDK+ls/I+NZoqbbwJCDbx/x
 RL9vZ3lL/xPRVGo0NRvynOr/sNGqV0Sg=
X-Gm-Gg: AZFdTZcpWQWiQVY5fifjxJ6pTYsMooDQHY3hH++g86E9dEbKtbMHE//Z0v+d2V+O4IK
 npeWMQb1CmTBNabfDyDZzCySDRITLMz+pdv/F2amqhx3wz4eug+vYWwue5qRiGxYdjioz6BNDKa
 Xk1p0MCo/RyS6zBgn6zBWldBXFBrH7n6oILw4oSnatR7IPfspsx+xaq1Xh4YlNSB/CTnZwWdhuo
 npYD785dJb1tmQXqMoz5a/KQkEj0YBI4435h+WrkUICy6xQx1BTxr4WTOUO0MF9KUF1Nw6Kw8X1
 jaOqCCCyNVKp2+6NSfwM3XqlXIsk+YyYY3GIc2932sUdC08rrDpeUpM4VYTjSw2h3R66kZRHajE
 SF0MC30ugn9mrFGaJcwuo975lqclpYtbUBPTLsilMRUxtoc6QpRKbSUOeFy4q8CDd9IkYjPG8cE
 PxFPTGnmk9N8JQYTDGf3nMn6kAWRXqqFNVZjyDQoIBsgWAthLxNSyy4YlVjn0F+wViQEAiXdBk
X-Received: by 2002:a05:7300:80d6:b0:387:474a:c46c with SMTP id
 5a478bee46e88-38b1834725fmr25062601eec.12.1798381440205; Sun, 27 Dec 2026
 06:24:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
In-Reply-To: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 27 Dec 2026 16:23:48 +0200
X-Gm-Features: Aa3M54p56-uuAAqeKJZR5jdalBavqaTLcQGRxHygJ5ZFFRrG0aUX_0JVtse3ITA
Message-ID: <CAPVz0n1f4zuQGwda7Go_9BVQwFEFPGkJ7hVqNXep+YVCNfi7Aw@mail.gmail.com>
Subject: Re: [PATCH 0/8] ARM: tegra: LP0 warm boot fixes for Tegra20, support
 for Tegra30
To: jerome.berclaz@proton.me
Cc: u-boot@lists.u-boot-project.org, Ion Agorria <ion@agorria.com>, 
 Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thierry Reding <treding@nvidia.com>,
 =?UTF-8?Q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Peter Geis <pgwipeout@gmail.com>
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=D1=81=D1=80, 23 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 21:5=
6 Jerome Berclaz via B4 Relay
<devnull+jerome.berclaz.proton.me@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On LP0 (deep sleep) exit, the Tegra boot ROM restores SDRAM from the
> PMC scratch registers, then runs the warm boot code that U-Boot
> prepared, which restarts the CPU at the kernel's resume address.
>
> On Tegra20 this path did not work with a mainline kernel. Patches 1-4
> fix it:
>
> - the PLLM entry of the PLL table had the wrong register layout, so
>   SCRATCH2 held CPCON =3D 0 for the boot ROM (Tegra30 has the same
>   entry and gets the same fix);
> - the warm boot code wrote to the values of the flow controller
>   registers instead of their addresses;
> - the encrypted warm boot image was built from the wrong source
>   layout, so the boot ROM of ODM production secure devices rejected
>   it;
> - only SCRATCH2, 4 and 24 were filled. The NVIDIA downstream kernel
>   filled the rest itself, which mainline does not, so the boot ROM
>   found zero SDRAM timings.
>
> Patches 5-7 add the Tegra30 warm boot code (based on NVIDIA's L4T
> U-Boot), share TEGRA_LP0 between both SoCs and pass the warm boot code
> to Linux with the "nvidia,lp0-vec" property of the PMC node, which
> Linux needs to enter LP0. Patch 8 enables LP0 on the Tegra20 and
> Tegra30 boards that have the AES engine enabled.
>
> Tested:
> - Microsoft Surface RT (Tegra30, ODM production secure, encrypted and
>   signed image): LP0 suspend and resume, waking by RTC alarm, power
>   button and lid.
> - LG P990 (Tegra20, not fused): LP0 suspend and resume, waking by RTC
>   alarm and power button.
> - Every patch builds without warnings for seaboard, surface-rt and
>   star, and the series for all boards of patch 8.
>
> The series is based on Svyatoslav Ryhel's Tegra tree
> (https://codeberg.org/clamor-s/u-boot, master at c4bfc9b4b1b): the
> Tegra30 warm boot code reads the SDRAM sets of the BCT through the
> BCT layout of "ARM: tegra: Refactor BCT patching process", which is in
> that tree.
>
> Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
> ---
> Jerome Berclaz (8):
>       ARM: tegra: clock: fix the Tegra20 and Tegra30 PLLM register layout
>       ARM: tegra20: warmboot: fix the flow controller register writes
>       ARM: tegra: warmboot: encrypt the header fields and the copied code
>       ARM: tegra20: warmboot: save the PLLX and SDRAM settings for LP0
>       ARM: tegra: move TEGRA_LP0 to the common Kconfig
>       ARM: tegra30: add LP0 warm boot support
>       ARM: tegra: pass the LP0 warm boot code to Linux
>       ARM: tegra: enable LP0 on Tegra20 and Tegra30 boards
>
>  arch/arm/dts/tegra30-microsoft-surface-rt.dts   |   4 +
>  arch/arm/include/asm/arch-tegra/warmboot.h      |   5 +
>  arch/arm/include/asm/arch-tegra20/tegra.h       |   1 +
>  arch/arm/include/asm/arch-tegra30/sdram_param.h | 196 ++++++
>  arch/arm/mach-tegra/Kconfig                     |  10 +
>  arch/arm/mach-tegra/dt-setup.c                  |  68 +++
>  arch/arm/mach-tegra/tegra20/Kconfig             |   5 -
>  arch/arm/mach-tegra/tegra20/clock.c             |   4 +-
>  arch/arm/mach-tegra/tegra20/warmboot.c          | 327 +++++++++-
>  arch/arm/mach-tegra/tegra20/warmboot_avp.c      |   4 +-
>  arch/arm/mach-tegra/tegra30/Makefile            |  10 +
>  arch/arm/mach-tegra/tegra30/clock.c             |   4 +-
>  arch/arm/mach-tegra/tegra30/warmboot.c          | 774 ++++++++++++++++++=
++++++
>  arch/arm/mach-tegra/tegra30/warmboot_avp.c      | 273 +++++++++
>  arch/arm/mach-tegra/tegra30/warmboot_avp.h      |  92 +++
>  configs/endeavoru_defconfig                     |   1 +
>  configs/grouper_defconfig                       |   1 +
>  configs/ideapad-yoga-11_defconfig               |   1 +
>  configs/mot_defconfig                           |   1 +
>  configs/n1_defconfig                            |   1 +
>  configs/ouya_defconfig                          |   1 +
>  configs/picasso_defconfig                       |   1 +
>  configs/qc750_defconfig                         |   1 +
>  configs/star_defconfig                          |   1 +
>  configs/surface-rt_defconfig                    |   1 +
>  configs/transformer_t20_defconfig               |   1 +
>  configs/transformer_t30_defconfig               |   1 +
>  configs/x3_t30_defconfig                        |   1 +
>  include/configs/tegra30-common.h                |   6 +
>  29 files changed, 1779 insertions(+), 17 deletions(-)
> ---
> base-commit: c4bfc9b4b1b55c00e15a1761a178fe65de0f8abe
> change-id: 20261223-tegra-lp0-8746af0d4ed4
>
> Best regards,
> --
> Jerome Berclaz <jerome.berclaz@proton.me>
>

So far LGTM. I will pick it for testing. If all goes fine it will get
into upstream.

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
