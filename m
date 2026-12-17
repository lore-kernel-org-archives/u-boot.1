Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D51606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 14:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0FqObuA2;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=cazztD0i
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0C6C582273;
	Thu, 17 Dec 2026 14:52:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XnCdBl7lDy4S; Thu, 17 Dec 2026 14:52:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F2E248226D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797519126;
	b=fx03O4Q+VxKu+P84AQFVwwLF3zU2RVeph99Tp5u3wRmiUWI86pKSkzsCDVbT651Xu2z1
	 kRaAeuorRw9owG+k9sTKICnT6/KBlqQ6Sfz+mR36uP3s4WYSbhNnZG+Qn0CQzlimL0/+9
	 ylQPiMji0+7cWKupgTUpQyWJ3MUKYbPrHvToOpzUdqDqEij7UzzRXszoGc1FBQ44EtOse
	 muCgZFAK34LK61NUGjUR2C2/0F2/ZqbPiJLeDfF701R2bib/fUNLHILHMAXHhnzifmP+M
	 CgFRoT2Jb+V5l/quy5NuStzLhOaWCskcBtxshuX1FCv7Laz2E5wpG5Pc5ZxTD2Nnv4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797519126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=GNoEzUGjadRgaZSJgoQstMbD7CT5vUR/IU6HVSWzTHQ=;
	b=lCJzRFpdDJYKkInNi0oPJDgbZLpftlgPCaZ0XUzj/frl4cQ7ac/bbmFEs2Rha6zKci0J
	 +Vu9Fzm4Tx1mB8KZdrzgef92McGNiQDRP4ObRqv4fFmttFA74cM6k5LcNGH8bUSSSVHST
	 yojmOGrIW/aUwjHSs3t+zxx9W4O6acUAZUqWSQdU0U7kXZyXS7t/6H3kjDQkoHxVj+IIB
	 tFbGEUjSNxotEWQL7xG410ewm1F7v8lG3tzYTGSqzHeZh40GQjBFg+KLR7tz3clnsUYr0
	 nm0E7aEkSs3F6m8huL5Cym7WgPP5o/ZSfRZ2OWKJqCULMHDAPs/4IpT8EI1bbzBRapg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797519126;
	bh=GNoEzUGjadRgaZSJgoQstMbD7CT5vUR/IU6HVSWzTHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0FqObuA2KFOw2jESQpBUa0enMu0Na3jOEuln8F6kBg0nYnehEm0PKSOnEW3Uqyw0W
	 EiMp1f4OJDgplEPDklBF15rAN9bsyeH8U2Du5nXHco7MS5XBwns8Fks5MyB2L8DKke
	 5RkvNy81Kny+N/oNDvEApsJKk02e1GKQ1i2YohTDgqbn20Z9MGwzvAuW+Jx9BtRgP1
	 ihV7xZoYxK3HYbq3C9iDKD5OKtLW5gK/VG05nImQDC/FPo70eLzRkX5om6DFscF1yE
	 Hj0VWI7VIa92twx/xMguvB2jkhOE/X8dBIPZrXh1E3ZyByc5UgcRL2qYE0scSMToBy
	 /hXkCk9UvIwTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F2E248226D;
	Thu, 17 Dec 2026 14:52:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 28E57105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:52:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 26A4F410EF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:52:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wGOwFA1-LHZI for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 14:52:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 381DC410ED
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:32::b"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:32::b;
 helo=mail-oi2-x0b.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=cazztD0i
Received: from mail-oi2-x0b.google.com (mail-oi2-x0b.google.com
 [IPv6:2607:f8b0:4864:32::b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 381DC410ED
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:52:01 +0000 (UTC)
Received: by mail-oi2-x0b.google.com with SMTP id
 5614622812f47-539edfadfa9so162671b6e.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797519120; x=1798123920;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GNoEzUGjadRgaZSJgoQstMbD7CT5vUR/IU6HVSWzTHQ=;
 b=cazztD0iOPb75cFG4xakU9ukE4RPRRMJfxGXluVAxmOrp0tmxgeYDojLnZGIE8CSoK
 gHcVx7ez6o4vcKECJtR2s7o9L81zz5JvO2zPhW5lj9CGTelOO5EUfUYktfQQs3FKM32u
 mX9a5svIQcnypd0nj/pvL9J60H5io2MSupTZ8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797519120; x=1798123920;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GNoEzUGjadRgaZSJgoQstMbD7CT5vUR/IU6HVSWzTHQ=;
 b=CKL/HKQ5zQFjWVMQF2CMVxhi2pNIxRKkwscr9eib6XIc3mrvPt934YyWm7EH/Poz2s
 01mm4Vb1v1uxwc2HjCgoe1S9+y1W4RTaD34/0OGJnb8A1u/wrUKNIdqTE+K2De4Dpabb
 xCna5JvcHv/fhPNY+Kr+rLGAnR8n2j2LWPIUAt9QrJJNxx61QF/PbYDzXcPjxtbphGBz
 n2Yxh/nEONRuo9c0lDMnr2hmHGqW9wfj86TJtKfVccbBxp0IwaSvc+GabycaUbGVAz8R
 96heAlZ4m2jvnkkeCeG2rhwOHCt5vBCOzPSqFTXtyWQcWsY8Cj1CClIXopPEZILMPgcR
 b9zg==
X-Gm-Message-State: AB4q+uG9I3BzRjcNdzcWFk+ifaJD+csjINnnYKOFpzNlgBNNYgZqVal7
 pJrwhnuiCtjB8HM4tUDGRU8m5i2Pbrrg/p3VHB14W6aGBAdQ7ZYVs6BHu50tHqjmn5g=
X-Gm-Gg: AZFdTZejNg49R2ekmpfz2SUmKltTrgAfHsNRVcNz9/KpFWiWLegESkqleXz8dgZb/dV
 t+a51F+kkLF5aE0BKqtsR36LA8zRcSENt5NFX8ZdOSKfJc8aJnEsslgcd409f/xPcIE0x1Z8pai
 6R54UgRAtLHhRRT4eRacAH0KayMj89AA68c4z8hIVo8m8RBNJBPtiXnpMHjhZ5S4t+22pgi0+Ir
 ot50VZtK3asKgpXynrlrYIR7dQVsuPv9QQW6TfoVkfzBGJPh5PrAgWBeCJtut09yIyyOUX0qeAS
 QoRm6OJ3ZmHmmBI9IekzRbeXBzGZHQKrR1gNVZG5EtlPw327XWvFX+N3tT5SRBiSaEbIAZwKLO+
 oTSWQP6PZ725H58NuZFLvy1wyU0XgI2XRvfuo7eSx33bRq8AjR5bLerAQM75qUTMTaBKAREYil4
 n5X6faVCq61WlDRz/dOu9Hj5wKSwrdlQo1v1R3Ls/uAbmRFfdnZ2l83L8XXiozUah9bO5miBaxE
 zZRMJHxKiC2rXcYzexpR81QRxCc6kNA5UTw2OKWjRn3efHIv7W8mrwwCmG4gjeNJE9zpkLCiMfv
 p1dvb0JIVsZYtl+B4weN5ZI4r9BauzU8uzgkZxP+vf4371yGssN8TocTx3ypxyDZk8tht/itl40
 usS0sTViCk99ke6dW6ltbn22KvL744Y15eRa6iy5hvTFVEyokTVK9fCQd9mw0GJRke8mQMxt8Fj
 m4jZ64pViKJAf2S0TLg2Be5JrOPzi/QdSCT6IRDIt98wIzEq3YOhFP
X-Received: by 2002:a05:6808:5088:b0:57f:86d1:6b39 with SMTP id
 5614622812f47-58272860089mr1483622b6e.13.1797519120569; 
 Thu, 17 Dec 2026 06:52:00 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a1193csm6985635b6e.2.2026.12.17.06.51.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 06:52:00 -0800 (PST)
Date: Thu, 17 Dec 2026 08:51:58 -0600
From: Tom Rini <trini@konsulko.com>
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: u-boot@lists.u-boot-project.org, Lukasz Majewski <lukma@nabladev.com>,
 Oualid Derouiche <oualid.derouiche@kontron.de>
Subject: Re: [GIT PULL] Please pull u-boot-dfu-next-20261216 into main
Message-ID: <20261217145158.GC3263933@bill-the-cat>
References: <xhkdb8q1ombwt.fsf@mkorpers-koolstof.csb>
 <xhkdb5wwsm9em.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="brqhcXLMwyVpSXR0"
Content-Disposition: inline
In-Reply-To: <xhkdb5wwsm9em.fsf@mkorpers-koolstof.csb>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--brqhcXLMwyVpSXR0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:30:41PM +0100, Mattijs Korpershoek wrote:
> On Thu, Dec 17, 2026 at 11:36, Mattijs Korpershoek <mkorpershoek@kernel.o=
rg> wrote:
>=20
> > Hi Tom,
> >
> > Please find the following PR for main.
> > If you judge this should go into 'next' instead, please feel free to do=
 so.
>=20
> And, the subject line is wrong. This should read:
> "Please pull u-boot-dfu-20261216 into main"

Got it, and enjoy your time off.

>=20
> Sorry about that.
> Mattijs
>=20
> >
> > Usb Gadget:
> > * ci_udc: Clear ep descriptors on probe to solve 'ums' command aborts
> >
> > CI:
> > * https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/pipelin=
es/2498
> >
> > As mentioned in the next PR, I'll be out the 2 upcoming weeks.
> > Happy holidays
> > Mattijs
> >
> > The following changes since commit 496cb67596cf83a0c75a9ccf138c6fb4069c=
730f:
> >
> >   Merge tag 'mmc-for-2027-01-rc4' of https://git.u-boot-project.org/u-b=
oot/custodians/u-boot-mmc (2026-12-08 11:55:32 -0600)
> >
> > are available in the Git repository at:
> >
> >   https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu.git tags/=
u-boot-dfu-20261216
> >
> > for you to fetch changes up to c398ca4d4a4369f5168ea72bfab6506fa2951869:
> >
> >   usb: ci_udc: Clear endpoint descriptors on probe (2026-12-14 10:57:16=
 +0100)
> >
> > ----------------------------------------------------------------
> > u-boot-dfu-20261216
> >
> > Usb Gadget:
> > * ci_udc: Clear ep descriptors on probe to solve 'ums' command aborts
> >
> > ----------------------------------------------------------------
> > Oualid Derouiche (1):
> >       usb: ci_udc: Clear endpoint descriptors on probe
> >
> >  drivers/usb/gadget/ci_udc.c | 2 ++
> >  1 file changed, 2 insertions(+)

--=20
Tom

--brqhcXLMwyVpSXR0
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayP3CgAKCRAr4qD1Cr/k
ChlrAP471ZxCAKN2kl+0fpMEN7dsl1TCDs3uX+BVRFDMNGrGCQEAsLjhIqe13YYt
WM1qGuIEPcqJY5MD0Y/MZer4whs55Q4=
=r914
-----END PGP SIGNATURE-----

--brqhcXLMwyVpSXR0--
