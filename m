Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0C0606A327
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 19:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wTgx1Jl6;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=AetzRvD8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D4AC040C38;
	Fri, 11 Dec 2026 19:57:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0zf-g46sdfFM; Fri, 11 Dec 2026 19:57:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B9D2340BE9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797019055;
	b=lgWplAoLSZ0Twfic/FYWej+cWjGCytU/m7S5OLRDomRjZwk4WHAJq0T5rD/FgrM3HMIG
	 V2Z+ETiLX4kX/mPJGKpLDqVKViiWAALifGn/DvIuKIvH3sklwhrmdi5buSIrYnMHlujbc
	 kTDDdrCs/e/DEW/Xg97hlgQtMuoytBb3C6OMBjZ1IX3LtY4FGDV+7vFjHQm9KvFadchoK
	 xak3BC3LSKLeG5gsj58nKbjBnYVoilVHRZNKD2YHVdp4dCACGST86jApCTc5DMkIBPl39
	 cOcexeS3H+kpGxQcu8NNIbnMWbmrpdNohvrf2NL0Vc1ul3GSE1tiveyhRXYexSgozIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797019055;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=U4wSJ8jtpGEqtluxs0aFGFWsM2J8EjdOft5ZQRofb2c=;
	b=bEQ4b9g3FEc/GhEJbNNOOa24HSWTrhf+jDxj9Rgplp2GqGg3MKDeYfmRQFWCXeq7twya
	 TMh/tF4+c9TacDS8mOrhYxvChF7pwFRMFof5ZtA3wkQUf7cnvgMWCQqkoIRdtjI+WoTg2
	 H2RpRGsjgj3UsGBo0KXxnLOI4AMehdHh3x2hchxSnf2xXzxQFjk1H2UekNYzSd6tAVBxS
	 niaiC4d229KG8rhMlyrIXquzNxjApn1TYZs3hVZTXRB9939Gn8pWsE30nxjbLYgKEjr2t
	 E2dfKHHNDHyLaILGXYLXvtzoCyUtbDto34FkyxzfrDk2Vk8fOM+12A1Uezni76iI8vQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=AetzRvD8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797019055;
	bh=U4wSJ8jtpGEqtluxs0aFGFWsM2J8EjdOft5ZQRofb2c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wTgx1Jl6noUSU27mMU1VPgNouDZ6CyHBJo98v8BZlfQ6R1i8SnGyK+jw2xly5R+TJ
	 Xvj6cVExbkSQ+WwXyV3ZfW14v3SsUuJjiCZ0d5R4gXbZHXoaLYcUf5MK9fG4vOKlox
	 JVlgEys7C8BEu60XlnQNNvHZdG/XeYKXk1jtz4kiPsH2OjYwc0GeMheoCcXtf7Jnfy
	 z/ChhcgLt1PfG9ZADYtNr8uT2l3aDjRoZ/8ZoC+dleN7qtHQIrt4K/Q7JzcFxzKQoQ
	 ySlS+jz5SXgASWgqwyGIhJG9HRjziBgLTbJKRQGPxpDbv4MWTmW/Db5WiwWnOQoyir
	 Wam5PN7mxQfOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B9D2340BE9;
	Fri, 11 Dec 2026 19:57:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 055DD36A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:57:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EB01340BE9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:57:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vygk1fILRs4T for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 19:57:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 037C340BE5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::9"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::9;
 helo=mail-oo2-x09.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=AetzRvD8
Received: from mail-oo2-x09.google.com (mail-oo2-x09.google.com
 [IPv6:2607:f8b0:4864:31::9])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 037C340BE5
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:57:31 +0000 (UTC)
Received: by mail-oo2-x09.google.com with SMTP id
 46e09a7af769-8644561c590so80026a34.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797019050; x=1797623850;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=U4wSJ8jtpGEqtluxs0aFGFWsM2J8EjdOft5ZQRofb2c=;
 b=AetzRvD8YBCmDSR2/lLygoawYNsNpU4bZcd2l+tfzkq7gM4a0xzGqQbcUB48QXmuKT
 Zsp8gCetvy0fFcrBWs2oYXvPvXEd2iQamdczi5KoHI7g9rUePWInVn6Dko75xAfmU4v9
 TxgWZaTw1mNeRrdzGSYbJPQTXSw7LfTvCSZso=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797019050; x=1797623850;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=U4wSJ8jtpGEqtluxs0aFGFWsM2J8EjdOft5ZQRofb2c=;
 b=CAXbC9yPbEY/HKnIxIZOblhdEzWK1dt3HU9/kNXhZ6hdRYjO8bbXINhiPIBSuplGn9
 f/QKpOY6kIthSjSqqI5yxO+7xVSDt135MCIOZb7BnH60mJb7u8QVPd7RgVEPNjJSQ2lL
 DCbYoOG7GtZSUS+A6KeXzMx9u6Ba3MqLXmaC6g7HepYG/vIZwFEFRjWBLFNMGXr9pI0P
 nN5WxUIlosoZZ2KfhQ9KVR7lvrNCKC567A8qhL6zGtKlBE+SdULnZ2oQN281/zeHsA8J
 elchg/Whv7wA5aI/MBwo2CaEuiQX56DQ31nAv8hZ3W+IDZGWi+DNXiq/mHxBJunGUivf
 H6rw==
X-Forwarded-Encrypted: i=1;
 AL+hErGQ1dEeabCoCSdbu9m8sBC1V/l2m430Ry247+SqH+xC3Eeaxx+hF5LPa/Mvfo34uFwh1AWo/lE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+IEPP0lUWDwxvPGwTLN00UiiVYDRJ6yP5j0XJu323BFGvHpXZz
 YkYHixag/qhhXuOz0XgepeTt5mQHufofBGJB/DGNt6zixYPrl7B8KyU6OHcHgcimrzo=
X-Gm-Gg: AZFdTZcePh+LiJaw0dabs69o+0SXLGUgTC0I3RdMFlX8X/wJ4q7GYeQjIOkVyZiZbYM
 j+Wn9DjfEw+Z0RdyZksUbj6B0xiK4ILyHwfFpBmZZENHqkB0+942/Bzxh/D826TQAeZ5xLLy6+t
 np5ttKaYOboUvuCa0L6aSgX7W0pDg2sOADCB9QS296q/UGmyW7t2F5nNnU3KVeZG4NcBBQ2OF5c
 E7kDHG3ddXkZ2jYIv5l57NY1s408hw+SuaeM+Dh3Je6GYWF9q9LTSrObMLxtx7YcY5u/G8h/IrE
 vgdKNvqT7qFnuAzWrj00Nvo5GMrc5qQaI/dY4L9o8bl1amqadO6ezvQRxfWF+ZXb0gt30FaD/cu
 Ge7fk0Ti/2kpJY9PAVf5Ic/Z//9Kp/sYiiplf5v4DQg/oM7uZeADRb5lOffJFd0rmC9DKwfPP0e
 QW6YRc0VzUeZfs7m5DmMUtHrDNrU1lUmGdm8m2aN+AZDp1EDMJTcbXJcyJ6vPTvVW5cbGwVx9s7
 4M7k+9BUs9YkuZz/7wrF310thlaw/KBAgnmnYMD5K8/P+YBk8oiFdaDgqCegg14UK6YoOamGx2U
 IYIgiLvtZAoW0AKtwDlWt3uZXD1zeAr7XIL3GAnXpus3le7lQesU2tKJzfAJyS8q4xfdPr75TZ2
 Y8pGptbdObNSDXQLDNvOz4b8mkcaK+pp51zywB0AT/TsSpIDjGvOWakf92hYKqBfd0kK7kR+Icg
 H3DU+eo57EDanFmOI+ebitKtAXi6IwJiWQU2Onc6ZWvAV562tDGf2V
X-Received: by 2002:a05:6820:4d02:b0:71b:89ce:bb78 with SMTP id
 006d021491bc7-71c5bf991dcmr1900eaf.43.1797019050489; 
 Fri, 11 Dec 2026 11:57:30 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c5ab3ceafsm247871eaf.10.2026.12.11.11.57.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 11:57:29 -0800 (PST)
Date: Fri, 11 Dec 2026 13:57:26 -0600
From: Tom Rini <trini@konsulko.com>
To: Ji Luo <ji.luo@nxp.com>
Cc: "ayoub.zaki@embetrix.com" <ayoub.zaki@embetrix.com>,
 "ilias.apalodimas@linaro.org" <ilias.apalodimas@linaro.org>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 "mkorpershoek@kernel.org" <mkorpershoek@kernel.org>,
 "sjg@chromium.org" <sjg@chromium.org>,
 "marek.vasut+renesas@mailbox.org" <marek.vasut+renesas@mailbox.org>,
 "pbrobinson@gmail.com" <pbrobinson@gmail.com>,
 "dlechner@baylibre.com" <dlechner@baylibre.com>,
 "hs@nabladev.com" <hs@nabladev.com>,
 "xypron.glpk@gmx.de" <xypron.glpk@gmx.de>,
 "heiko@sntech.de" <heiko@sntech.de>,
 "raymondmaoca@gmail.com" <raymondmaoca@gmail.com>,
 Xuegang Liu <xuegang.liu@nxp.com>, Ye Li <ye.li@nxp.com>,
 Elven Wang <elven.wang@nxp.com>, Maximus Sun <maximus.sun@nxp.com>
Subject: Re: [EXT] Re: [RFC PATCH 0/4] crypto: add FIPS 204 ML-DSA verification
Message-ID: <20261211195726.GA3263933@bill-the-cat>
References: <GV2PR04MB584179A52FB5AB12D8BEAF4F4988562@GV2PR04MB584179.eurprd04.prod.outlook.com>
 <20261208161853.GP3176972@bill-the-cat>
 <GV2PR04MB584179B40548C200285C6001DA88532@GV2PR04MB584179.eurprd04.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="HD/VTdZiKNCmdkLA"
Content-Disposition: inline
In-Reply-To: <GV2PR04MB584179B40548C200285C6001DA88532@GV2PR04MB584179.eurprd04.prod.outlook.com>
X-Clacks-Overhead: GNU Terry Pratchett
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--HD/VTdZiKNCmdkLA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 02:39:01AM +0000, Ji Luo wrote:

> Thanks Tom!
>=20
> Do you think if we can have an ETA for the target?

No, I was mentioning it because it's the kind of work that having a
corporation that can dedicate resources to solve the problem would be
very helpful.

>=20
> BRs,
> Ji Luo
>=20
> > -----Original Message-----
> > From: Tom Rini <trini@konsulko.com>
> > Sent: Wednesday, December 9, 2026 12:19 AM
> > To: Ji Luo <ji.luo@nxp.com>
> > Cc: ayoub.zaki@embetrix.com; ilias.apalodimas@linaro.org; u-boot@lists.=
u-
> > boot-project.org; mkorpershoek@kernel.org; sjg@chromium.org;
> > marek.vasut+renesas@mailbox.org; pbrobinson@gmail.com;
> > dlechner@baylibre.com; hs@nabladev.com; xypron.glpk@gmx.de;
> > heiko@sntech.de; raymondmaoca@gmail.com; Xuegang Liu
> > <xuegang.liu@nxp.com>; Ye Li <ye.li@nxp.com>; Elven Wang
> > <elven.wang@nxp.com>; Maximus Sun <maximus.sun@nxp.com>
> > Subject: [EXT] Re: [RFC PATCH 0/4] crypto: add FIPS 204 ML-DSA
> verification
> >=20
> > On Tue, Dec 08, 2026 at 02:38:44AM +0000, Ji Luo wrote:
> >=20
> > > Hi Ayoub,
> > >
> > > I'd like to revisit this RFC in light of recent reports of advances in
> > > AI-assisted cryptanalysis and the NSA's guidance urging U.S. National
> > > Security Systems to accelerate their transition to post-quantum
> > > cryptography:
> > > https://www.frontier-enterprise.com/nsa-advises-immediate-transition-t
> > > o-pqc/ . This seems like a good time to revisit ML-DSA implementation
> > > in U-Boot.
> > >
> > > Has there been any progress on the series, or is the plan still to
> > > wait for Mbed TLS support before deciding on the backend?
> > >
> > > Thank you!
> > >
> > > BRs,
> > > Ji Luo
> > >
> > > MPU Software Android Team
> > > NXP Semiconductor,lnc.
> >=20
> > The general plan is to be able to move forward with Mbed TLS (which I
> think
> > is generally viable now?), and some additional resources to help move in
> that
> > direction would be much appreciated by all.
> >=20
> > --
> > Tom



--=20
Tom

--HD/VTdZiKNCmdkLA
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxxVnwAKCRAr4qD1Cr/k
CsyCAP0biDghBkA6fVu2XMwHGXuyscPQZz+MVwmGgSL/83nKEAD/Yqz7Sr9/txPd
wU0HapuawOWmX1GGrp2Icv8S7iU69Ak=
=WuiN
-----END PGP SIGNATURE-----

--HD/VTdZiKNCmdkLA--
