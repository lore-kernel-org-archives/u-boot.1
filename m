Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0C5606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gKlmPntr;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3u8puwc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 15570605DB;
	Mon, 14 Dec 2026 16:40:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id soac6YK8LBAJ; Mon, 14 Dec 2026 16:40:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 159BF605E9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797266427;
	b=ChLh+F2Er6kaxw+JZ3G+UBpu+23+I+F0Lp2HpKZ0ildrhffAVvEnXX5TlhQ4t0AHGK0X
	 JKwh0UjLtOKM0BRqCa1/RxRY5h7Vz97Da8XdxDXIpWHKarRvxyxeG4I2dAPVub+e614XJ
	 m/mXCk6WxxdfnAof/YqqkI+xXJVUm7NehQFt2OV1h5sYFD8paXFy4589rYlVv9S83ZxHt
	 6LQZfO00kp4+9dvCHZNPM6PLndG1ll1A4h8LswxCHxArMW5OJ+CAQZGgSD0yIbyB8E2SS
	 qMMjPhGmbR6gdQsLRpSUje9KrKNkxcth2zbqwv2DVJd1485TTnqMvi8dF4RXGXKtWUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797266427;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4Mz71TjMjbOf1o5yKW4wUFbhskWqb1lCr1+iOTemwbk=;
	b=p9JoRDqiLcHc36fUnVogO0DsN7Nax1X2M2u5ViMk2f7M+UVquVyfB5MCohSbFCalz5e9
	 J7sqEndyXBZRiE6a+BHS9BOV2PZPUoqCbdMrBz51346A6DjXhQMtXttYKiqTKQuCOAjTA
	 lx4+k9Zvu2QqWxe4tL9+DR7NT+kzN6gf0qzvh2T4IXE98wEf41GwrLCBtNimH3nrHQXr7
	 eREFQJUB8esRvXEiYFaCDyC/aSPSnNJG6zhUGCCUq0BgIEX5bmu4Icc0rJn9CI30sPhIV
	 G7qqQPIIZfeat9/VWr6XRfHDkFa/MxAEh9P6Sq9vDdEgo6GW6LniJunBj402KzukR8A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797266427;
	bh=4Mz71TjMjbOf1o5yKW4wUFbhskWqb1lCr1+iOTemwbk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gKlmPntr3ZYtaviRiNAER6FnyQgLlXbUx3ZJjiO1Hqnf1wU+/leg8Qw1XXSQa2kYU
	 yc4oazUVsp2YQkKfRbH0OGki8+3AegqBsYDDQf3falgYFGO4p8lxwaDLF55GKK4Cdq
	 Y+PRURlaoM2KgIiTHjMmvWhasBczBIMCcteLAVMTZFeGdm2Yrb1L+Hh39Dnt672DST
	 347b0L+nhPR85UCGiG4Bsmkaug9rzp+vke9jOUB6prCtqG4BssaDvOe5ECl2WUtvQi
	 hG94vOJll6tDEdtx/f4r4JPFZwZZKVAaf7Jhk3zmqQ0J9olyYk0yHLPYNY+dZb+o9/
	 lgKn5qAgiKXew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 159BF605E9;
	Mon, 14 Dec 2026 16:40:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C2D70D7
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:40:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B3A5C40697
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:40:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZQOtuSoD1wgf for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:40:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9298840631
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::92a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::92a; helo=mail-ua1-x92a.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=E3u8puwc
Received: from mail-ua1-x92a.google.com (mail-ua1-x92a.google.com
 [IPv6:2607:f8b0:4864:20::92a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9298840631
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:40:24 +0000 (UTC)
Received: by mail-ua1-x92a.google.com with SMTP id
 a1e0cc1a2514c-980c4258105so2076920241.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 08:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797266423; x=1797871223;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4Mz71TjMjbOf1o5yKW4wUFbhskWqb1lCr1+iOTemwbk=;
 b=E3u8puwcsOjofODxPlcG2sijwGzWpXWFsls0GWpPVFieVcxH31V+t+E1pmo2hh60k5
 lJQj7HSQCrUh8R/FWZEGFFjdyd4yxrqZtLpppMG8UdjV04yqX+840Idqtt4+mPfTBy1N
 S5E2+dicCGTbvOKG1MogagWim9FlK7qWKeseNVbcIT30ngWpxhbx25ACgy1oM4aR+Q+E
 zoOEg/X4ob0W+tVSoxMoQEINN4xhALy0+GpzyX6wHYI/XYUKHdGEV1zYqXsHlwnFkg3x
 omvv/P4ueQYiHABsho95qNDOeJi3BJCAmlRAdQ5xnSV5R6VwbUMOTk/ciQ8IB4M1L69x
 W25w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797266423; x=1797871223;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4Mz71TjMjbOf1o5yKW4wUFbhskWqb1lCr1+iOTemwbk=;
 b=FEObHua5DSP7hFmX50UwsgVkikBvQcY3lDiJ5sFokNO3MNdPCSvQdQLHcmu5CwkW6b
 p94hvqKlg19aBcoioPKqSbGSOKa5dHjxJLVa4TSGn0iDwPb7f7xKmrEaUoQk5rZSOJra
 5D09zQnf0sADAHOmgp6pJ9/a/8yBZDRl/hsrtAL4gDoETVtEdmoBqURe5DYU9kJQ4ped
 V1Ra6NL/bSPOfzhASj/EIY4Xp6lzJnDz7lHrp45GnLOTmGg50bytrMrqZl5OmaNstaTZ
 I49Q3j7NniTz6lp9eyJ2sP+GFJ1gKqVKSLAWEGYEIolAgeXwsKCJpJbthWoxaccuoPA8
 DvcQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHi1hnJe1FeSX8r/hR7xGXjfRq25giTQdKC+XqOBq9J1qraR4URgMeFNy+kccp2ITYC+c86lAs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEgwCNUG7VxIiNxtcWD6ZkG2xLTDmA34ZRM1kWiHJ9Wj2341aVz
 m/wJ117BewUuYyZz9Y4B5fsK0BEWnt/phFH6wXANtCBh3wwMqZPgccKgAj/Vmr988GPl4MgLOya
 j+2jFbcfWWzr4NrjtAQv4b7wnWP9V1lM=
X-Gm-Gg: AZFdTZdmvuSseKFHxYYJMICDDAwTlXv0vuhmYHMiqsoYkoJ0dnmsk/szsAWN6Hn15eD
 O17ULkG0jZoYTpcq/cCI+Ckyf5bXco9kovnS8Esg4YcRDPkYSZ801syrfhl01Sx+l+CHlFuljDh
 pvhNzl8Mztvg4Nbc8PXEJhhqaCfpH9BYm/qPNQZv2Nde5m+aU7I8i8D68yDCfjq9DGpeeZ5+Szv
 fc4PUBnotKJVFWtxSdCAxtCxaDuzgFA5PV19/j4MiUGtj/Ru3VcspjpHVY/rHWO/fgizgN4oPm/
 40TDfHxHBddUZOgjqVYHoQR+3+4iDA/YLaK0Bfh7GEr6DlqBnNvA/5Sc7/KgGdd9N+TkJp7rZsd
 QGGdNlU8BWqHNZAIFszMDsPw1WQOqBqlV5xGM6+ZEkyZ8tHBOUFx1bP25
X-Received: by 2002:a05:6102:41aa:b0:7c2:7a0:ae28 with SMTP id
 ada2fe7eead31-7db88d71192mr4680358137.30.1797266423089; Mon, 14 Dec 2026
 08:40:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <GV2PR04MB584179A52FB5AB12D8BEAF4F4988562@GV2PR04MB584179.eurprd04.prod.outlook.com>
 <20261208161853.GP3176972@bill-the-cat>
 <GV2PR04MB584179B40548C200285C6001DA88532@GV2PR04MB584179.eurprd04.prod.outlook.com>
 <20261211195726.GA3263933@bill-the-cat>
In-Reply-To: <20261211195726.GA3263933@bill-the-cat>
From: Raymond Mao <raymondmaoca@gmail.com>
Date: Mon, 14 Dec 2026 11:40:11 -0500
X-Gm-Features: Aa3M54qnXNrEfBmF2WMj66nSO37KEDkDky-5ev4vwAlSccTT9iVC2zTXkFGD4kM
Message-ID: <CAMDkj5zz0isqfdEcjw56ezG_e9xZSZVOoVD5s3e13dfRH-BfVg@mail.gmail.com>
Subject: Re: [EXT] Re: [RFC PATCH 0/4] crypto: add FIPS 204 ML-DSA verification
To: Tom Rini <trini@konsulko.com>
Cc: Ji Luo <ji.luo@nxp.com>,
 "ayoub.zaki@embetrix.com" <ayoub.zaki@embetrix.com>, 
 "ilias.apalodimas@linaro.org" <ilias.apalodimas@linaro.org>, 
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>, 
 "mkorpershoek@kernel.org" <mkorpershoek@kernel.org>,
 "sjg@chromium.org" <sjg@chromium.org>, 
 "marek.vasut+renesas@mailbox.org" <marek.vasut+renesas@mailbox.org>, 
 "pbrobinson@gmail.com" <pbrobinson@gmail.com>,
 "dlechner@baylibre.com" <dlechner@baylibre.com>, 
 "hs@nabladev.com" <hs@nabladev.com>, "xypron.glpk@gmx.de" <xypron.glpk@gmx.de>,
 "heiko@sntech.de" <heiko@sntech.de>, Xuegang Liu <xuegang.liu@nxp.com>,
 Ye Li <ye.li@nxp.com>, 
 Elven Wang <elven.wang@nxp.com>, Maximus Sun <maximus.sun@nxp.com>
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Sorry, I missed the earlier discussion on this.

I'm interested in picking up the MbedTLS side of this work
in my spare time.

As I did the initial MbedTLS integration in U-Boot, I'd like
to look into what it would take to move to MbedTLS 4.x and
TF-PSA-Crypto, and how we could make use of the PSA Crypto
API for FIT signature verification. I think some of this work could
be done independently from the availability of the public ML-DSA
API.

I cannot commit an ETA at this point, but I can start looking into
it and share my findings with the list.

Regards,
Raymond

On Fri, Dec 11, 2026 at 2:57=E2=80=AFPM Tom Rini <trini@konsulko.com> wrote=
:
>
> On Fri, Dec 11, 2026 at 02:39:01AM +0000, Ji Luo wrote:
>
> > Thanks Tom!
> >
> > Do you think if we can have an ETA for the target?
>
> No, I was mentioning it because it's the kind of work that having a
> corporation that can dedicate resources to solve the problem would be
> very helpful.
>
> >
> > BRs,
> > Ji Luo
> >
> > > -----Original Message-----
> > > From: Tom Rini <trini@konsulko.com>
> > > Sent: Wednesday, December 9, 2026 12:19 AM
> > > To: Ji Luo <ji.luo@nxp.com>
> > > Cc: ayoub.zaki@embetrix.com; ilias.apalodimas@linaro.org; u-boot@list=
s.u-
> > > boot-project.org; mkorpershoek@kernel.org; sjg@chromium.org;
> > > marek.vasut+renesas@mailbox.org; pbrobinson@gmail.com;
> > > dlechner@baylibre.com; hs@nabladev.com; xypron.glpk@gmx.de;
> > > heiko@sntech.de; raymondmaoca@gmail.com; Xuegang Liu
> > > <xuegang.liu@nxp.com>; Ye Li <ye.li@nxp.com>; Elven Wang
> > > <elven.wang@nxp.com>; Maximus Sun <maximus.sun@nxp.com>
> > > Subject: [EXT] Re: [RFC PATCH 0/4] crypto: add FIPS 204 ML-DSA
> > verification
> > >
> > > On Tue, Dec 08, 2026 at 02:38:44AM +0000, Ji Luo wrote:
> > >
> > > > Hi Ayoub,
> > > >
> > > > I'd like to revisit this RFC in light of recent reports of advances=
 in
> > > > AI-assisted cryptanalysis and the NSA's guidance urging U.S. Nation=
al
> > > > Security Systems to accelerate their transition to post-quantum
> > > > cryptography:
> > > > https://www.frontier-enterprise.com/nsa-advises-immediate-transitio=
n-t
> > > > o-pqc/ . This seems like a good time to revisit ML-DSA implementati=
on
> > > > in U-Boot.
> > > >
> > > > Has there been any progress on the series, or is the plan still to
> > > > wait for Mbed TLS support before deciding on the backend?
> > > >
> > > > Thank you!
> > > >
> > > > BRs,
> > > > Ji Luo
> > > >
> > > > MPU Software Android Team
> > > > NXP Semiconductor,lnc.
> > >
> > > The general plan is to be able to move forward with Mbed TLS (which I
> > think
> > > is generally viable now?), and some additional resources to help move=
 in
> > that
> > > direction would be much appreciated by all.
> > >
> > > --
> > > Tom
>
>
>
> --
> Tom
