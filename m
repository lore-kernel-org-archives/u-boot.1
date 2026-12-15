Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F52606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 11:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Fqtxz2jf;
	dkim=pass (2048-bit key, unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=xBzkJxDz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2932C405C2;
	Tue, 15 Dec 2026 11:12:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6-4E5GHUb0hq; Tue, 15 Dec 2026 11:12:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 60532405CD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797333162;
	b=miV+jkMPDfZl76X6LebAHRfFNdg/SlgA2NZMCJ6Qd5SH2fVBobiVRDabyjZBEwxWW7z9
	 qswJgcs4bNbbZTZPd/ctqNvhIe5ibnqifzaAROSqDzBk+gSzpflq5CXBC0lXcJYW2SNlu
	 LatLc6RRQh1UIFiRqiRzIxk18sOTqv9J1w3nMd3qe2KtgRgJCTPlKJ4nEGm4Mc/JyiAzD
	 3vUcz8eBwXt7MGvy/TsXULeHuafz0jjuJXDPB8HFC6Bh0QxP/xzRec/RmfGVnW3Gelc6T
	 dKqaf2uCFJ8iNuVsB72/iJdaiJHLr1fWFT3DK6N2DTBmM3KJVZC692H0xe8vNeDXaog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797333162;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YJH2EPJ8sIX7rmCZQa0Nom5KpcSi7yzzE9ZsEV/B7wo=;
	b=i4gYnWbFjFHyHLgZlZdLrURWW40qjl6btsWSft/nxAP6DjS/7MbgymdJhuMWhU5hTsu/
	 LWz7974qiw46PzPhFSKHuITf7S+K5muUCb3NyZnM8Qcg5J3OhaVLwxHratTGaH9QeucJm
	 vevfP/67Ezj0VfKnNmlesjymrcc8eXC7pfug+2SDYhvord4RZg01bftBp0BBYzJagf2FK
	 PNUO1AF3LkEF+c7IldZrQhzs6c5mhlRQITFy3zcUiY3HNY29XuDl69K2YCQ657LedqInI
	 pnWM+qhi8+Et1CYVdASIPyHSq9z0tgZiPyvpMfo7NL465NuTPTqNqUM3j9PbdZGtgeg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797333162;
	bh=YJH2EPJ8sIX7rmCZQa0Nom5KpcSi7yzzE9ZsEV/B7wo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Fqtxz2jfExAvOs9e4B9g4Isfm0E/OygB/qwWKzlhT6uM8QaXUmUmFPson/qp0Fz29
	 UI6l2F2GY68RggiMz6rPiNowrJeQDhdh97OBfP9CvuhR5i4PS2rEtCB23Kl8afi+d7
	 eHtDiC1fmJckqEpSdwdNfna63D5ghjamy3ByAMfrK+MnBfoA/9UQNkQApZcxIEJfGh
	 O+sgV4e5iurX3JxCUDyFV8nw53cvrrpMtOPACOiwpLCG7sflO5jyOTVNHjYsCP5kMw
	 7EHQKtrz0MfLbHEk+wB0AaT3oRaqoPFu5E+YPl9eWirkONhL4SJKnfHQ2JHMY60U7O
	 +XTMgqXbmBX4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60532405CD;
	Tue, 15 Dec 2026 11:12:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B71D13C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:12:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 51169402F6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:12:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E8I__FiwAf_Y for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 11:12:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 298314031E
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::52b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256
 header.s=sartura header.b=xBzkJxDz
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com
 [IPv6:2a00:1450:4864:20::52b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 298314031E
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:12:39 +0000 (UTC)
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6b47c1a3c74so674415a12.3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 03:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1797333158; x=1797937958;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YJH2EPJ8sIX7rmCZQa0Nom5KpcSi7yzzE9ZsEV/B7wo=;
 b=xBzkJxDzxw7IUEKAIvkE2u9ZF5HUnk+tUfI7DFnhpizaBnYvVo9lauWANKx8+uksrl
 9o2ymgNeiSiLbhJsMwJ/lvnT6yyRDMHut9dYkyvTREZCMo+371+bxDPlKBzPhAO1Yl0o
 Xepx6o0Ok6KFb+rW6H3s3XvBQLVcXJ1dg+odMb8LGLfFOWpzzFtbhy2OYCTNwf0N6j2h
 CUP336H/OxzkTNwJyyN5EINcABRrv1VoqcHY2ejtU5GZaPT2rJbJwAOvpS12I3fOREwh
 h6Y0zsempP36Y6IitV6xSbKdj0SZ5DAjxZQXQr6CP+DEo406wAo9lPC/ZX6g3J9geQyF
 1Siw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797333158; x=1797937958;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YJH2EPJ8sIX7rmCZQa0Nom5KpcSi7yzzE9ZsEV/B7wo=;
 b=AueWusWYiQKYBp/8YXKOlG1W/DwMRJr4OfOsGDmy43/ADc6vSaYaU4TZ+7MtX9ABeD
 VN5FIoXS0clCz87cEyxnvI8Dt3CtcARznomR91Z6ObJk+l6zSDhuHb2du+7pTbSUJsZV
 +7xFTZNEapm5rkSxaGEIp5OQ07kmSW5LpGXaPaUAk6lufT37+SemUb3Lq8KtTXmZrUoN
 oMtn9zp9+6lOYEqMLNLOhEMjxPSELxN6cqGmPn0ixxNPG2186xDSPHc/DWIbGfdAiUVo
 TTX+HVV50wBcebPkSaPqAt6lMR1JF4kNOcFC6nw/uNcODSE0mvpqejqGQzdfbeHkrgps
 ywBg==
X-Forwarded-Encrypted: i=1;
 AL+hErEWOTvkQZspcq6NKenboaPxb8GsVnBOudVEMUKIvKvo5kapfqmqRohsuHCLmUbQNVN9lkDz1kY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGgqPN1zf6M26tdAfkkcAzBMe8fPKxvW6u1dqSufNkgNIqHAqjk
 htCbzkzqoKhnkb1gzKcmB0/RP7mEzLZPA53gMry1H8FQgTSABro8nvqqrgxSa6294RdR0Y6FK3t
 4RaveylVleLeDhymx5FJgoeXbCB8w/HTpWayqa4BLZ+rHYvdiPDOXsYw=
X-Gm-Gg: AZFdTZcxy8VgQgtrz7tyu5cxATznsTkvixu6S7HvgGtQ2glaR7N0EsL2YN9atSozUIR
 LKcCK0RIeXCkUeK4sEm7s6T84vuzLmZ2fodOcJ6CFze2g8v/zGjaczU27aPW5tl1YOK+piY/gaw
 rE6h5Buoo5p8S+e++z1/knjIE1APjoddyWLYe6Fmg/szoa4AQnbuXzuUs2HxZtNw35FB0t0YhGh
 KTlHQK3p1xDuM/V5DAbnzL8C3zeiyVW5fyobopB9prnLjOqvl2TXZF2raAGF0GarTvhvWZ82rR3
 E1HpVQiEoc/yMt1Bc7abYK67WUaTN1r+rFVsx9+rgQ89NDZF3PdqQVJuvDDi1+Im/18NNePaKF7
 SXxo19d81/5pCpFCiK0cFTeoz+i9HmU2uFolX7RefwXtR8IIo8++BfBp2xBw9vV8AiOEXJPJUye
 mHA7hmkOt1WCnu9jc7kfnRg5rH2piyS9pENimyEJ4=
X-Received: by 2002:a05:6402:1f0d:b0:6c6:953e:427d with SMTP id
 4fb4d7f45d1cf-6c7f9ec0c4amr1086434a12.8.1797333157695; Tue, 15 Dec 2026
 03:12:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211133730.975206-1-robert.marko@sartura.hr>
 <20261211133730.975206-8-robert.marko@sartura.hr>
 <2d1fac84-e07c-4656-8e3d-0a4542ceca3c@kernel.org>
 <CA+HBbNHH5tz3BNqc=oP6EkqHjzaTDM9+x3e1tV0OyBHL2f6yKw@mail.gmail.com>
In-Reply-To: <CA+HBbNHH5tz3BNqc=oP6EkqHjzaTDM9+x3e1tV0OyBHL2f6yKw@mail.gmail.com>
From: Robert Marko <robert.marko@sartura.hr>
Date: Tue, 15 Dec 2026 12:12:26 +0100
X-Gm-Features: Aa3M54rNOjnooGGvO7VddR6MGUQNyoHbs3OOp2qaLDEuVaOjG8YqHs9V-4RqY20
Message-ID: <CA+HBbNGxuU4_mvxJ1ipk9NqsOPyu_53x_v2XDC2SNNL_SU8onQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/15] mmc: atmel-sdhci: include arch specific clk.h
 only for AT91
To: Eugen Hristev <ehristev@kernel.org>
Cc: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com, peng.fan@nxp.com, 
 jh80.chung@samsung.com, tanmay.kathpalia@altera.com,
 jerome.forissier@arm.com, 
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org, 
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:43=E2=80=AFAM Robert Marko <robert.marko@sartura=
.hr> wrote:
>
> On Mon, Dec 14, 2026 at 1:04=E2=80=AFPM Eugen Hristev <ehristev@kernel.or=
g> wrote:
> >
> > On 12/11/26 15:36, Robert Marko wrote:
> > > Microchip LAN969x will not include any arch specific clk.h, so in ord=
er to
> > > support it only include <asm/arch/clk.h> when AT91 is selected.
> > >
> > > Signed-off-by: Robert Marko <robert.marko@sartura.hr>
> > > ---
> > >
> > > Changes in v2:
> > > - Patch unchanged.
> > >
> > >  drivers/mmc/atmel_sdhci.c | 2 ++
> > >  1 file changed, 2 insertions(+)
> > >
> > > diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
> > > index f3a030ffde5..2b6d64d1425 100644
> > > --- a/drivers/mmc/atmel_sdhci.c
> > > +++ b/drivers/mmc/atmel_sdhci.c
> > > @@ -8,7 +8,9 @@
> > >  #include <dm.h>
> > >  #include <malloc.h>
> > >  #include <sdhci.h>
> > > +#if IS_ENABLED(CONFIG_ARCH_AT91)
> >
> > This is weird.
> > It is not recommended to include conditionally. The header should
> > include conditional stuff inside , if AT91 or otherwise.
> > if it's a dedicated at91 header it should maybe be under some a generic
> > header, or it is a generic header , in which case it must not be
> > included conditionally.
>
> It is an AT91-dedicated header that is currently shipped under the
> mach-at91 itself.
> If you look at it, it's not meant to be shipped as a generic header as
> it exports parts of
> mach clock symbols, or helpers that are used for non DM support for AT91.
>
> So, I am open for ideas that would allow compiling on non AT91 machs.

I guess we could ship an empty clk.h in mach-microchipsw but that
seems like a bit of a waste.

Regards,
Robert

>
> Regards,
> Robert
>
> >
> > >  #include <asm/arch/clk.h>
> > > +#endif
> > >  #include <asm/global_data.h>
> > >
> > >  #define ATMEL_SDHC_MIN_FREQ  400000
> >
>
>
> --
> Robert Marko
> Staff Embedded Linux Engineer
> Sartura d.d.
> Lendavska ulica 16a
> 10000 Zagreb, Croatia
> Email: robert.marko@sartura.hr
> Web: www.sartura.hr



--=20
Robert Marko
Staff Embedded Linux Engineer
Sartura d.d.
Lendavska ulica 16a
10000 Zagreb, Croatia
Email: robert.marko@sartura.hr
Web: www.sartura.hr
