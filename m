Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7D2606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 16:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OPHTj5Oj;
	dkim=pass (2048-bit key, unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=vDUPAAZK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9689E6071F;
	Thu, 31 Dec 2026 16:19:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L2bwEt3gP_kb; Thu, 31 Dec 2026 16:19:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 93EA8606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798733940;
	b=Bc1LCchV5lXHrRecj72cdppGid8ZUG+xLBaR3eK1FY3nQtzlZMJrAMc8j53KuRHDMd0c
	 jnO47E47BQN43fKZHBzud9Taj29d/6lMj3wO/HG3/6XUlDTJaPv8lh/v/ye1sjU7c8kon
	 emK1s52btdSOU4+AzV3ZQcLM1Bba9r769uyNak9xcMQqaDuP+PfNjBQtmAAqQf3gaACdu
	 48IdB/5zzHIazE0c+AA14sUMdnt3sQDgA0GNCqzRnpmG88niO+K9YRZck/qRoxVgK8ZJr
	 Tus5ahM69FYDMR5TAOOP5SwyGJt0j4TIN8HULswL0PV9hZ3F0lTiKGhyr7EM1Z+Z5gA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798733940;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=LEmfQxsN5ua3+haLlcUyHK9kZkG55BnXun9TutS+LxE=;
	b=HSJD60h2vlroOiuumLJ6DisaXCQ7MtOTN0ih2W29jOA/zIIX95r77c5OBlkMCLaQ8Gek
	 ByrG03ew51d8pvx8IAZGdlHnemk8UNQI9/8A4dqHdg/AjLqKXT4sp2ydml8z9cQn0LY8m
	 r9bmR9rXzRFwsRMwStuQ+50XqjhjPbxV49R0IMjMTX3jAYCPDNzAv0b98aPLkHt15n+ln
	 B5qnBapbAS4MHOR4fHfS9iMFgXogyn7SyEDBGvLDlXV1BuWVik8vtNwPPgykdt4xXHFf6
	 UFsdgcbkF9cz+fl5Gwk+IlaMdia56ZSm6km6tLmn7hqIZhk7Cekv5VKYqfZBOGGu4iA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=vDUPAAZK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798733940;
	bh=LEmfQxsN5ua3+haLlcUyHK9kZkG55BnXun9TutS+LxE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OPHTj5Ojq9C9RDUqSulEeTLx/PvXclruxvYf4N02Z2hpPS9YZGc61Ik7ydAchBS7/
	 7sgjHuPapx8v5Dp0ENK5mdMFgllpjQZsfVk8ddebF2ojt5xMO1xFTyrZeKn3sRQMks
	 prpc/kRbHKZJjrN+SQFRD0JNqlrAxya7CJJm29ip+HKwh9SZnLQxytQpoU4gK/unYI
	 cPCl3r5YW7/9po7zob94sorpMSwKqdM9R+W3GLAgl2ClETJjkfzFP+JtNDl2xNq7C2
	 jvwOhkRy1UV+orbyLHK2dVslXV51nx/UOmp2XqEMQ/UH0ZCmFX7Zm4e4VUuhb+Dr+6
	 bwppLkNWvdKkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 93EA8606EC;
	Thu, 31 Dec 2026 16:19:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BDDDC448
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:18:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AFC83606EC
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:18:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h9tIL3guqQlk for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 16:18:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 62D866061F
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256
 header.s=sartura header.b=vDUPAAZK
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 62D866061F
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:18:57 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so1082228166b.3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 08:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1798733936; x=1799338736;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LEmfQxsN5ua3+haLlcUyHK9kZkG55BnXun9TutS+LxE=;
 b=vDUPAAZKQOPuM446PJrVhme3ydF2eidcIOMBt8Sv4jQhc4yKo2PGUD6FgbXe38059y
 ulVjZy6HaOCDBq7zkzZ2zagDO1Y7cy31/Mqlokk1hMelJFPo8lGHyiy6H/wA+GzhhXiD
 dHDEUp/qbYnKIsCzlmhIQXRyz6HHvIk0Qw2NNKdMc9oxOWBzOB+AG7BCmYg6yxET5ALo
 6i4RkWqA8r+kX+34eDXivnJrO4obVrqVcFTLQmE8bmVyGTBtOq/23XnpIfHCtwgsN6Ap
 hMYakrStxOef/YnQcGbhou1VUA6iohg1TuHvpca5Q2gUj7k/GblElZrZpTjomk8+Zo2c
 vO/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798733936; x=1799338736;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LEmfQxsN5ua3+haLlcUyHK9kZkG55BnXun9TutS+LxE=;
 b=g7lqdoFZjP32vC+2JhdyyLONd32JNSifD9VHTUWMdoe7eAxcRIb1aZBGKOE7q6uAd9
 xnSL3VrD5QMfMi1uxeecALq6nKzTEAaUD5V78seVx2ubk9bDnlFDiRCs6wGTR1r2hhN+
 VPtuXlvB8R2k4k/IgZUU9FrAgAprxmiA5VUuyCU2Ck/IMWYnUl+VNJst/9ackP66pu6g
 3dtTa7wjf63HEVuMikx+zFt/mgq39b1gMlQdlBu6d1vr4IaEeRKeY2TrwO0O1uHBZgJx
 wRB6mZZR1nOT9SS8DSW6RLI/yp9IwZNcjoMgzI9QrFK9Ked/uLaRRgLEdrFgF60EiO4x
 4TWg==
X-Forwarded-Encrypted: i=1;
 AL+hErHy0Ts+FFaotq/RC81kX9x0xZ9Z27umenvfE6UJsdwEzXfyhL2DOk2gXy/AgmLUjeqPUemixpA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHROJ9KWZw+3b4RtzFUsYjP77hGxOyty9FM6Pk6kft/GXayUkqv
 lpIxJiBNXaIPSLeyIZk6CTjV4eQYv7xysKqiXWAmm6DxrmMqa85fj9wVvTLVWqmrxsdZfh3Fw4N
 T4ZUCawI/ZfNLpDD6j4+T//O5WubeAS+DHKjFB62tPQ==
X-Gm-Gg: AZFdTZdKeDNzio0w2h+l8TIZ6siT1x0nCQhuhILhMgLdcHDzEZwRVovJR74DAV570qX
 MipRJD1oV2/U7b/L6BlTamxydVW8IP3T7Cd7SbeHwmQg5C3aedxJc+aBY/5z0qKQs2aqwnDwHjK
 sitiBdvkvRlpaJ4hjSlNzbyExjdHozQk9WRVQEs1qDrIk5aQENA0+tBokipA5m/sEjn/JJxDUdg
 ZxDz4NLII21BAe0tf1XSy31Ufub8tKSqGdo1zKjurIIBMULiTv/aPgJmPBUwaDAWTpsH4rYouhS
 bm/rxNtzlKO462p5K3/68tdyD5Y91iBMB9jZwWt3FXXrjkj7JsXNVokeqSTr8R672bNZwTvr5x/
 aGEfIUUFV/HrcfMbq+REt4EQuYZjGxdgh0Xr9mIs9I4vyzN37dEiAH3kxxhSrQzQQsX/68umYA6
 dT/ZI8BwZbHEhdrPIL131w69r+DzwUobgJzdqSIAFzKs0H99c3NrxupH7h4WeKKTevz2LOWNRI7
 dk=
X-Received: by 2002:a17:907:c645:10b0:c5a:af4f:1c78 with SMTP id
 a640c23a62f3a-c5aaf4f4d5amr20713566b.20.1798733936178; Thu, 31 Dec 2026
 08:18:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224121002.254921-1-robert.marko@sartura.hr>
 <20261224121002.254921-8-robert.marko@sartura.hr>
 <e8635681-e979-4085-9d06-ee53f3bbb14b@kernel.org>
In-Reply-To: <e8635681-e979-4085-9d06-ee53f3bbb14b@kernel.org>
From: Robert Marko <robert.marko@sartura.hr>
Date: Thu, 31 Dec 2026 17:18:45 +0100
X-Gm-Features: Aa3M54r8sFkftwIUgEkbKBucU49t1qo2YRHGuK7tulRpVx1U3Tt0QZ9pwsX6KCI
Message-ID: <CA+HBbNHhtGaM=NsJQMjZnVQF+ZGpZrjdXX-Nmotb6Nf+VGVX1A@mail.gmail.com>
Subject: Re: [PATCH v3 07/13] mmc: atmel-sdhci: add LAN969x support
To: Eugen Hristev <ehristev@kernel.org>
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com, 
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com, 
 tanmay.kathpalia@altera.com, marek.vasut+usb@mailbox.org, 
 u-boot@lists.u-boot-project.org, claudiu.beznea@tuxon.dev, 
 luka.perkov@sartura.hr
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 2:44=E2=80=AFPM Eugen Hristev <ehristev@kernel.org>=
 wrote:
>
> On 12/24/26 14:08, Robert Marko wrote:
> > Allow the Atmel SDHCI driver to be selected on Microchip switch SoCs
> > and add the LAN9691 compatible.
> >
> > LAN969x provides the GCK rate through assigned-clock-rates. Leave the
> > rate override unset so each controller uses its device tree rate.
> >
> > Signed-off-by: Robert Marko <robert.marko@sartura.hr>
> > ---
> >
> > Changes in v3:
> > - Leave the LAN9691 rate override unset and use the rate configured
> >   by assigned-clock-rates.
> >
> > Changes in v2:
> > - Patch unchanged. ARCH_MICROCHIPSW is now defined earlier.
> >
> >  drivers/mmc/Kconfig       | 2 +-
> >  drivers/mmc/atmel_sdhci.c | 1 +
> >  2 files changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/mmc/Kconfig b/drivers/mmc/Kconfig
> > index b8735bb1f56..5d71740e172 100644
> > --- a/drivers/mmc/Kconfig
> > +++ b/drivers/mmc/Kconfig
> > @@ -596,7 +596,7 @@ config MMC_SDHCI_ASPEED
> >
> >  config MMC_SDHCI_ATMEL
> >       bool "Atmel SDHCI controller support"
> > -     depends on ARCH_AT91
> > +     depends on ARCH_AT91 || ARCH_MICROCHIPSW
> >       depends on MMC_SDHCI
> >       help
> >         This enables support for the Atmel SDHCI controller, which supp=
orts
> > diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
> > index 08d79d4e75a..10dd81420f4 100644
> > --- a/drivers/mmc/atmel_sdhci.c
> > +++ b/drivers/mmc/atmel_sdhci.c
> > @@ -168,6 +168,7 @@ static const struct udevice_id atmel_sdhci_ids[] =
=3D {
> >       { .compatible =3D "atmel,sama5d2-sdhci", .data =3D ATMEL_SDHC_GCK=
_RATE },
> >       { .compatible =3D "microchip,sam9x60-sdhci", .data =3D ATMEL_SDHC=
_GCK_RATE },
> >       { .compatible =3D "microchip,sama7g5-sdhci", .data =3D ATMEL_SDHC=
_GCK_RATE },
> > +     { .compatible =3D "microchip,lan9691-sdhci" },
>
> This is not in
> Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml ,
> So please add it there and have it reviewed, until then, this is NAK.

Hi Eugen,
The MMC support is pending in Linux upstream, binding is part of it
and has been reviewed:
https://lore.kernel.org/all/20260907132617.1198548-2-robert.marko@sartura.h=
r/

I will be sending v3 for Linux MMC as well shortly.

Regards,
Robert
>
> >       { }
> >  };
> >
>


--=20
Robert Marko
Staff Embedded Linux Engineer
Sartura d.d.
Lendavska ulica 16a
10000 Zagreb, Croatia
Email: robert.marko@sartura.hr
Web: www.sartura.hr
