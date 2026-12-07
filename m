Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67051606A32D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 23:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rCyseGhY;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ongEZGny
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 07A454061F;
	Mon,  7 Dec 2026 23:54:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Aa2Z9ZOie01w; Mon,  7 Dec 2026 23:54:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C61D94058A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796687670;
	b=UeBr9T2ZxszM/KvJVvbVDA/ex88ZNdRkwv3rOa7Eoylw/jv7UtsgJutsxHH/R6JnmsM+
	 e0ZdacMulKOPqKuOWSR6p3Mp4jHURsobfRzHssV2j1Q5afbAYkop1Paj8nIIe9s+nJUD0
	 i22hafSNPtYcxxEDGAqddHxL+3Ode+Fbo3bNuT+/JSLcvmLWkE0CI8p+QXqjYtlQpwzty
	 oGPdRenr/YCJ4C0cnP6z8whZffXRKKBhMyTvAmLTgC4m0OHb/x5bXSdGzwZQJmjJGqzTw
	 XVjriAwwdQUyrcBTfLCfJ2ASgrKjJuIUHePqPwb/pXrgD55hFKT2BUB6RuqKji4SX2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796687670;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ve58lpHUpESSYn9vgvxBhpxGJ8K3PU9GdLtv2FmdJxY=;
	b=iOGgJ/QBgprJiV5a1f9UVyOu/6X46eS47gm6Ku1whzmw7v03wnDlG1H6hzVrthSHDSPw
	 GccnQA/+lReErLvDts/CtbCfL6GfoFIpGHETpefYNx6cz+usldF/F4oqOQVqgIGHL9Idr
	 nLa9gIaFIh8dmDYzh8VvInD66EahkPRvgYyxaqd0L4ETC70ybTfR+AA1ybwkkfqq7NFeK
	 U1AYoZ8Xi4+Jnva4pVWKESteaP7+d0Cw9RF3GE++GQ5Y7hlbCUu9QHqttNwsUGO6wY4mM
	 Lb2s03WF2kdXW90yLcJJWiUTMvhJBHw+FwJDlWYW7ic3wqzecJBL59Zcy/+1XRalikg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ongEZGny;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796687669;
	bh=Ve58lpHUpESSYn9vgvxBhpxGJ8K3PU9GdLtv2FmdJxY=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=rCyseGhYtwzL8+Lu29LnD9OuvhrbhtCS0L52sowcH2xOOTUKfu1KLsyl4G2BEnxdN
	 bpEfyGAp8uoeSq7cOzSUZL99hwc0tVO0vO8xU6ZDqfPA/906GW68UXuWcTPce8ON32
	 PhjJlqG2eSqeClLLEwQNA2HVQvzX6+yRYKDVA8MlVJHDxH7m9xkMnCI829GNDPFhmt
	 cz6I4y6losNRNu1T5Pf1TFeNImQNeJcjSXzpzENmQyflnEI6NZRcrCgRa2GM0Q0jpw
	 DxtFD2PamaXdQdLa6F6iF1ILEfLSNkfojmCVYQUPgDskfaoQ2iq4S0fEI0q0VyCFKP
	 douSDiHu3uUtw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C61D94058A;
	Mon,  7 Dec 2026 23:54:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A0781C6
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:54:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E44DA4058A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:54:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Whbf3CzQw_L7 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 23:54:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EAE5540589
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:32::7"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:32::7;
 helo=mail-oi2-x07.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=ongEZGny
Received: from mail-oi2-x07.google.com (mail-oi2-x07.google.com
 [IPv6:2607:f8b0:4864:32::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EAE5540589
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:54:26 +0000 (UTC)
Received: by mail-oi2-x07.google.com with SMTP id
 5614622812f47-5734e8b3f03so174538b6e.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 15:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796687665; x=1797292465;
 darn=lists.u-boot-project.org; 
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Ve58lpHUpESSYn9vgvxBhpxGJ8K3PU9GdLtv2FmdJxY=;
 b=ongEZGnysXN/Ngya/cQ8NHMhz2UxuHApyDrG1shuQ60GYW9bI1fN/ttQ099OBiJYVj
 7YbDycQviRvVlM1EoQ/lxYKD4fEYIjAtVx5YDX0dYWauyxu5uYSzM85urF1BUt++ggBF
 8mlH1fUMI5RBUO9XGWTkUC2aaLCXOmojtBogQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796687665; x=1797292465;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ve58lpHUpESSYn9vgvxBhpxGJ8K3PU9GdLtv2FmdJxY=;
 b=dzdnsbhpoeIzwWPe8krlA7u6iuDz3gOkwwzmLHl15a3frqCbrSSTPLqx1OZnZlWliO
 8fpPPsClC7SH47oslirOWrnr+SeLXl8Kl2zXr1/pluoFVgEM+NPne6NE0rAcP4Rmy1jp
 vrwdXiZlDbTVKuUMVbcVBGLU3rdzuzGDR+r7RnOeM2xA0HOxk9g1jze86NMhxzN9lU0J
 FejOqfU0d17nBo+IqL0UdW76d+2S2B1OjRIlN3Ld8ce3Lxh+akqxZ0Uj66/rcSl+c0xN
 qWo1VIb/3NQPechgrBVeFu4gj/zQPwuCbaC/CS5lPutu8ZJyWe34i9yhWFXhir02sR65
 0Vnw==
X-Gm-Message-State: APuU4Z8AiLbwdaL74NVg9yFG9IDCbKSAuXvJA/H8pECOdvqrS+MjYSsj
 3hr48KI9Xio8n1SDLRqBoJWAaYDI78XYkvPoA1vdYe4pyJCbJ13CXAiyHsaBJ5xBmkE7JYZTl2r
 hi/ACdonjK8VMrTU=
X-Gm-Gg: AZFdTZcrEWzMjMSsMIveu4II2YALPs+XgE2kU4PtrmDFaizSmbnI3qD/jO9m+GAIA3L
 CG59PIwegnK3VE5PPn6FV4D0sYORVlS2gJcqr5BOEenYw9TmYZW0jKe9elplF61tYQKiFA73is7
 6zTHWilbgBFZRrUSWIW85BlbBMvlwPp7IPYQpDA/dotLFutkERZchToiqknwWNPn58XW7IjJsJZ
 qc1KgVfAG4o7hs5wTPYGOFbYsFG3tUVtxBxMfZM5Qt65FsoxIHbtxPHmamrvPx9jVeffrItf6/4
 qr6xFsfnMB6goBuWSbd4w5iO/Xy0L7hjqvL3j0tx2flmb5UowTMi9GAsVcV7nSdYhQkq+p6Tbbc
 MO3VOfI6LGgeXY20bY/mcgh2cKQR8DL99HDEFfgidRIe+vEc5NaTC6Su+UlM+fhpV6Z1XdWCg0r
 4sILfD3Gl9bK6NskV5A6BGcGazCp6EEUZA9iR83dczJ9WvgDWAhvveMqSwiYEXa4xDB5jqqt1mz
 Th+jszQH8Djhq0fPnXFusorXc2q7ytyGYHBWyyoN44n/JPGYXsRyO9dDjpqejKGAHfHgqpc9w8o
 w9h/U+twsalhy/8TydOyOGccP2bKCzzJJePrAoWpmFDOXp2c0KMhFHXH+n35LZiewtUJ48TAc4c
 qbbZKWBjUDzTGUAkAlHVuQiIrU8muaScKbwvme4uaE4girMawUtgJTm/38UmVm73H/vFTWYHOsG
 w040GHeXOuq2HO/ohf+RUOFoVkDF6wfg==
X-Received: by 2002:a05:6870:ec8e:b0:48f:a8b6:19d3 with SMTP id
 586e51a60fabf-4f1e37c5839mr962275fac.2.1796687663950; 
 Mon, 07 Dec 2026 15:54:23 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3a6e3dff4sm8542948fac.2.2026.12.07.15.54.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 15:54:23 -0800 (PST)
Date: Mon, 7 Dec 2026 17:54:21 -0600
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Cc: u-boot-custodians@lists.u-boot-project.org,
 u-boot-board-maintainers@lists.u-boot-project.org
Subject: [ANN] U-Boot v2027.01-rc4 released
Message-ID: <20261207235421.GN3176972@bill-the-cat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="qW/nz4gaO/l/8+Uk"
Content-Disposition: inline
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--qW/nz4gaO/l/8+Uk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hey all,

It's release day and I have tagged and pushed things out. I'll update
the next branch and push that as well shortly. And I want to note that
while the commented out part of our release doc had this coming out next
week, I had made a mistake, and today and then two weeks from today are
the dates for rc4 and rc5.

To repeat what I said in the last release email again, we are asking for
help on a code of conduct and also forming a Technical Steering
Committee. I appreciate the feedback we've gotten thus far on a code of
conduct and I suspect the next steps are figuring out how to answer the
harder questions about enforcement. As for the TSC, I'm hoping for more
feedback still. Please see the threads at:
Code of Conduct:
https://lore.kernel.org/u-boot/20261103172036.GS3309461@bill-the-cat/

Technical Steering Committee:
https://lore.kernel.org/u-boot/20261103172044.GT3309461@bill-the-cat/

At this point in both the release cycle and the overall global calendar,
we are firmly in bug-fix only mode for the main branch and everything
else should be for the next branch.

We're continuing with a community meeting following the release and the
calendar link is
https://calendar.google.com/calendar/event?action=3DTEMPLATE&tmeid=3DNjh0Zm=
kzajgyNnZtM3FvMmM1azkzOTAxdXJfMjAyNjEwMjdUMTUwMDAwWiA4OWJlN2I4MTMxMzZiZWMwN=
mE4M2RlNGRhNTk3NDVmMGFiZDExYzFiODM2MDYxYWUwNmMxYzdkYmNkMThkZjQxQGc&tmsrc=3D=
89be7b813136bec06a83de4da59745f0abd11c1b836061ae06c1c7dbcd18df41%40group.ca=
lendar.google.com&scp=3DALL
The meeting details itself are:
December 8th, 2026. 9am (GMT -06:00)

Video call link: https://meet.google.com/hir-pkrc-ngg
Dial: (US) +1 636-707-2454 PIN: 996 784 524#
More phone numbers: https://tel.meet/hir-pkrc-ngg?pin=3D1444832752708

In terms of a rough changelog:
- Platform updates for Raspberry Pi, NXP Layerscape, STM32 and Renesas
  R-Car.
- Fixes in our networking, fastboot, USB, and i2c subsystems / drivers.
- A few mailmap / similar updates.

I continue to plan to do an rc release every two weeks and the final
release will be 04 January 2027.

Thanks all!

--=20
Tom

--qW/nz4gaO/l/8+Uk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxdHLAAKCRAr4qD1Cr/k
CsStAPwIKUj/5vx9LxHx/8jB5zVAFiotY3iUACmkKrzMgMHPHAD/XFRzkuT36iyq
HDwpG/JMngPc69TN5TJS48JVPZzr/w4=
=Ro2u
-----END PGP SIGNATURE-----

--qW/nz4gaO/l/8+Uk--
