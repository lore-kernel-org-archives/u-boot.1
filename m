Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3C4606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qnv6j5+p;
	dkim=pass (2048-bit key, unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=CdOmuBUc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DB9404125C;
	Thu, 17 Dec 2026 13:35:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DOpKZlVJ4e1v; Thu, 17 Dec 2026 13:35:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2EC5341256
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514477;
	b=S08i5RDNQIFIGn2gEoF2AZ9Rnp6TpW9bvzUbLb2olpvbliSfYETOSKrEuDbuoCgAfG1A
	 /IFwtcP8LyKhAa49MXRovi/mZexNNXKp8PaA0/XzmufreYmCzfUM4OCkm0VpfHefCAmRq
	 ARS0QNZ+h3dIRAktx/pwlotf/PUkqkSmfScZHqyG4/Crx4rhhOExeknh5IdINVdH19WQ/
	 TVADBRo5j99+3iWSGNADU/KuJOnJHO/jzAfHUDL1NLp/ds0rmpHRPbh8+cHTCH/JCOFeY
	 XaX5hKhh2vDqabQ9iPCWD8TmFFRrE7Iv8G2VdHstOl5CkJRo4hDgczogkeyLMGzgS3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514477;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KDygQI2f35fEAWWPWmX0FLZckQIewlnexNhviyXqSFY=;
	b=CW09McpBM+mpIaBGth7Kx9plvQK5YGX8U1J9ZiK2EcPnnHZaP5wj/Bs7mqkZwQ2dQhtu
	 PpZqYK7RI+6H856YNW8RdCiqgAQkkz/ckK/PK0QlOANi1mEcD/dcItvIaIo3pNMcjTZ/d
	 jhbBwYskX2itIo50uxouVA1TGP/rdY9br4VwA8XOYANCVjHv3Ic/u5LorQamzT0VFdxsd
	 Dy6gg0EErOjQmH/sWwgxkMeekcc7L0OFCvgjmVmHClvhZwP1/U4J3vhlWvj3bSfWAQjUl
	 HWz22Dksezm2FiJ2r5YvGbYIQLhNV/4FKPeX04GTAaqwpLJs+TGsWnIrMYClodoXqHw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514477;
	bh=KDygQI2f35fEAWWPWmX0FLZckQIewlnexNhviyXqSFY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qnv6j5+pRnrEMcoqI3SeKWSp1Ue2NlFcARQPItWhQmlkQAt4T0Sr0xpUKfrZ/qm0M
	 TmtsauCkDTxbLEwNDtm/lMRlTcU+DNgLT8WURUKU4fHXx8uQyuYmQFy1gumkYscDP8
	 Q3tJ4qjPaS/6g2qHnve3F/lTjgK3HyTJgiONujRh6bKMdzrrLh01NR9kXIr0dnT8s0
	 UW2XQXDW4eIi/3RwT6eKGcm7B2/9x3shjTR4Y68UTdQy/klQ4EeHecqwZf/7uon1RU
	 B6gKMIbLB+dSqeLxKDHwZpspSwKJp31UQb+uUDVaKugbTqgf1cD0EXGBMQQbwnUZe4
	 8FhjNJfMmCbvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2EC5341256;
	Thu, 17 Dec 2026 13:34:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 03C5BD3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:34:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 01C6D60F33
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:34:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uWAEj6BOmQ3H for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 13:34:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C86C160F2D
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256
 header.s=sartura header.b=CdOmuBUc
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C86C160F2D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:34:18 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c553eed3da8so111648966b.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1797514456; x=1798119256;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KDygQI2f35fEAWWPWmX0FLZckQIewlnexNhviyXqSFY=;
 b=CdOmuBUcnaJ8eb7mrRXNehOpRuCgHhsqkAfIJjmSuH88LZSXXu6aWLbOSMn6dbzFIa
 1Bi/CXDDPuV9vCZgW8lxo7iijimInSYihxg+I4fgflEy70/LH9x65u5exPZKNkYgLNqT
 jNCI/WbUKnpwjsC3xTVAHJ6I414TYf9TQq0W7Mrv9mjvYcbcKhuo0W+lEEpW1V3bOCiz
 1orxv7wvu4trmQ6wyHIkSa4c39CbmkJZtxB/mGhJF1By7Mga+NmtYC/JvHZcFIqwTO7y
 Wrbv1kVDIlfd6dDPG8XfIKGr2gx5A+GLqwdArb517uDHrDLNxBuPAAjBVNbnhE5DX+La
 NGfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797514456; x=1798119256;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KDygQI2f35fEAWWPWmX0FLZckQIewlnexNhviyXqSFY=;
 b=2LcHKMtVWXvt0mLOj7shqcVpNXPNmOSvJhsB/4Q52wVs+1YnJAehQq/vQnbzyAEz84
 Cd3UyG47d+6+4LtBz+hUbKjj0djtbh17tS3FxuFLu5Jv6NDraLxJNnwBFJwrwxAq+PlV
 xY+sWUJdTkuTAQ+3VXTar5kccOv/rigmUSrdIOMS8FpwfKmeGYHplnFTWTL1m4/itJ+b
 LHHpUqhqBXyzzrrcMlY5I4YkgJMnvL8LlWSVJob07RxpxaWzvzesHi9gyIpCnJlR0orQ
 l3rqjUhuvEMmW9vS91MwTtyYTWdDMDT2sXAw1hZ6F9qfe+umBtYPkIxqTku1cjUGuj/s
 sFAw==
X-Forwarded-Encrypted: i=1;
 AL+hErFUg0gG77/ZukPvS4BIgW7KpMa6ViqPAZFVmxLlWTIIOn9DURK+zZjzcAHXssscuTffOmgvJi4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uELYLba5L406oEMJDFpA1nGxCBLYVt3bvnvjsaPTEsbE+SBimiK
 kW66Ell3ixXz6d/1dnDyAdJIogYj7ZOx1RH4LMzn2cqEOdSbdxTL5BBPLuBanyRWa88s7KS8kjx
 FyrnaOwhBo15s99BFi18u5UG9By00YSXQHEdQfx5gog==
X-Gm-Gg: AZFdTZctMaYHjA3ziIUzmm0gWoZDWM/AaVFmJYkC0y9KWDs5ZPvtjPyrLjg72FGctt2
 V/AnVvVSjyoYKGm6SJ8BsHaRS59zqi8lC8KKJfG6e1/5YV5MmUnrkP3B/4UsVIRj/o+gatJXL4E
 kp1WFnjFTl0aVHsiF3+xXKw0Ftv7h5zUpEg+DU7ldWpmGEhDxjyymULr9QjQdpf854xkJZGHUQA
 vS7/GllbytVWATDmFkCmHIZn9KyQgR21WUXxzn2E5ipErp0vhBbFtDoK6xvn4vIjTJNMlu30zNE
 hGU0y0H5pKZAqncAZj+g9Gfga/ZrtreMLdx3THxcL0+YhY5Df6IKuMFa7kNYOJdgB/bOsUmPpby
 rsWidyH9In4vCKFdy9oz2+7apWSbtZRC0O6ySMs6jqwxcPTOOG3QaWTHqGIyws+O7KkiFzQH8jI
 ncgKOm413boMA83eRheVfiRVwCmaTG2TsP7DCiGMqHkBfBhYsLme2L87p0kiwsyMFKgVVdpZWP/
 vw=
X-Received: by 2002:a17:907:f509:b0:c55:a2bc:f868 with SMTP id
 a640c23a62f3a-c56a37a8b34mr144509866b.48.1797514455405; Thu, 17 Dec 2026
 05:34:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211133730.975206-1-robert.marko@sartura.hr>
 <20261211133730.975206-8-robert.marko@sartura.hr>
 <2d1fac84-e07c-4656-8e3d-0a4542ceca3c@kernel.org>
 <CA+HBbNHH5tz3BNqc=oP6EkqHjzaTDM9+x3e1tV0OyBHL2f6yKw@mail.gmail.com>
 <CA+HBbNGxuU4_mvxJ1ipk9NqsOPyu_53x_v2XDC2SNNL_SU8onQ@mail.gmail.com>
 <b8fd850f-337e-4eff-a2d8-ed60bfef139c@kernel.org>
In-Reply-To: <b8fd850f-337e-4eff-a2d8-ed60bfef139c@kernel.org>
From: Robert Marko <robert.marko@sartura.hr>
Date: Thu, 17 Dec 2026 14:34:03 +0100
X-Gm-Features: Aa3M54qfNamoTvmaIB3XuoIyh4E5kkAgLmIcegzBXP1BledAGRwLldfTYbuJyV0
Message-ID: <CA+HBbNFEideQP6E6ru8-22fPzCMR3TWR4C1tTomeBV5+B5e-QA@mail.gmail.com>
Subject: Re: [PATCH v2 07/15] mmc: atmel-sdhci: include arch specific clk.h
 only for AT91
To: Eugen Hristev <ehristev@kernel.org>
Cc: Claudiu Beznea <claudiu.beznea@tuxon.dev>, trini@konsulko.com,
 lukma@nabladev.com, 
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com, 
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com, 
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 10:33=E2=80=AFAM Eugen Hristev <ehristev@kernel.org=
> wrote:
>
> On 12/15/26 13:12, Robert Marko wrote:
> > On Tue, Dec 15, 2026 at 11:43=E2=80=AFAM Robert Marko <robert.marko@sar=
tura.hr> wrote:
> >>
> >> On Mon, Dec 14, 2026 at 1:04=E2=80=AFPM Eugen Hristev <ehristev@kernel=
.org> wrote:
> >>>
> >>> On 12/11/26 15:36, Robert Marko wrote:
> >>>> Microchip LAN969x will not include any arch specific clk.h, so in or=
der to
> >>>> support it only include <asm/arch/clk.h> when AT91 is selected.
> >>>>
> >>>> Signed-off-by: Robert Marko <robert.marko@sartura.hr>
> >>>> ---
> >>>>
> >>>> Changes in v2:
> >>>> - Patch unchanged.
> >>>>
> >>>>  drivers/mmc/atmel_sdhci.c | 2 ++
> >>>>  1 file changed, 2 insertions(+)
> >>>>
> >>>> diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
> >>>> index f3a030ffde5..2b6d64d1425 100644
> >>>> --- a/drivers/mmc/atmel_sdhci.c
> >>>> +++ b/drivers/mmc/atmel_sdhci.c
> >>>> @@ -8,7 +8,9 @@
> >>>>  #include <dm.h>
> >>>>  #include <malloc.h>
> >>>>  #include <sdhci.h>
> >>>> +#if IS_ENABLED(CONFIG_ARCH_AT91)
> >>>
> >>> This is weird.
> >>> It is not recommended to include conditionally. The header should
> >>> include conditional stuff inside , if AT91 or otherwise.
> >>> if it's a dedicated at91 header it should maybe be under some a gener=
ic
> >>> header, or it is a generic header , in which case it must not be
> >>> included conditionally.
> >>
> >> It is an AT91-dedicated header that is currently shipped under the
> >> mach-at91 itself.
> >> If you look at it, it's not meant to be shipped as a generic header as
> >> it exports parts of
> >> mach clock symbols, or helpers that are used for non DM support for AT=
91.
> >>
> >> So, I am open for ideas that would allow compiling on non AT91 machs.
> >
> > I guess we could ship an empty clk.h in mach-microchipsw but that
> > seems like a bit of a waste.
>
> That is one way yes.

I went that route for now to not block the LAN969x support, so v3
currently just adds an empty header.

Regards,
Robert

>
> Another way would be to get rid of the clk.h from this driver. clk.h
> inside mach apparently is a hardware/platform specific implementation
> that needs to be removed anyway. The SDHCI driver should not need any
> platform specific, all mach specific should be derived from DT and
> specific clocks should adhere to clk framework (and/or including CCF -
> common clock framework).
>
> I added Claudiu, maybe he has another opinion on this.
>
> Eugen
>
> >
> > Regards,
> > Robert
> >
> >>
> >> Regards,
> >> Robert
> >>
> >>>
> >>>>  #include <asm/arch/clk.h>
> >>>> +#endif
> >>>>  #include <asm/global_data.h>
> >>>>
> >>>>  #define ATMEL_SDHC_MIN_FREQ  400000
> >>>
> >>
> >>
> >> --
> >> Robert Marko
> >> Staff Embedded Linux Engineer
> >> Sartura d.d.
> >> Lendavska ulica 16a
> >> 10000 Zagreb, Croatia
> >> Email: robert.marko@sartura.hr
> >> Web: www.sartura.hr
> >
> >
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
