Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5C9606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 16:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uzn8en0v;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=T05PcBBE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 36221605A7;
	Wed, 16 Dec 2026 16:38:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UN4tWgM1aZhJ; Wed, 16 Dec 2026 16:38:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4C50D6088B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797439091;
	b=d9gN+zrkxdMu0wacrPTOEP0ecvvCpRpRPAuyGvVo27EiwXD/7RhabAgK6fmyVOXVMZ0K
	 0S9TkfAyxwHjPbnTGI1IEl5kabowNnQpeozxf7XjMTojgkGNE3742f9jXiZGu0Bp8gFvr
	 iDhI0IBg0WA+ZhQy9hweHguYAgPHOwAOSi844sPEF1vCvJCw7GWX1sFE7OUdr8IzUGxGG
	 y5Bitk5bv9ikyvfOP87wyWy1TAmN4QaWALBj20SWK8w7ZSNxPGHCTMx0PJWOpKFFcHVB/
	 Wn5/gET5838Z7Qu0a9q648FUW8kjLiiHlEkmymgfYaPZ9asKLLSZ8rd7nyQnzJRUOag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797439091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ktEm/sEeUABBvKcN9txvsixpVtCOhfvcXPOU7zCsNYM=;
	b=WznJ20T2HQeuajI4V2CBHURltxL9LwL7tMCgL57j85B+StNy5Wper/piDCHE1h4IjSMZ
	 JL50EqGXslVxAzyTu6niuFyPw6QFH41R6GKe8g3oCW1bhHHpvPNoanuq/ciFmKJrAQJGn
	 R3s46r53GtSYBUfgGwLPJ0IXKKPN+hx4gu8yM1AGUTzw9hWMUaJLcVdRCyC/YI2dvfhMA
	 H/awUHHPAJTl56C5Ef+k/yNZODDHKYalowhZlvdKSPPhBpausjoHO68S+DVdu2rpxw4Rt
	 FjFR+KQDo4oNfBOhlf+3tER2XZNX5ntq9h5vEhTuTjTtGaDn5Yh59EB4egmGmr6gMow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797439091;
	bh=ktEm/sEeUABBvKcN9txvsixpVtCOhfvcXPOU7zCsNYM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uzn8en0vuQcUlcK/5hviN7BXtqIMZ7whAoGkP48NrApF+tqxi+l1qt2pRDQh/0v51
	 lwwXGTRqXGad/17SW0b0oGQCacxAVNM8l7dqcIUqUjkdgNByVO6Auk2BcOCxjpugkw
	 +i9A5ZA4KCw5Xw3FJZKscDgmMoM7fZxNVVmBUjePw0l8otwUfYqQ5QhoB3AVdL7wQA
	 cLNWktMx+ARiuaKWziHG58Ye/Fnk4jZ8Acg8pPgc/GtZLnhDWf89o3wfeBXVdeW6yO
	 DpMkzlJ+7TKTM7dgGO++R3WmCdszrOfci3AzDDxICNTdIzyAP/Ou6uqYhJNfmphK1T
	 f8VoanaNByivA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4C50D6088B;
	Wed, 16 Dec 2026 16:38:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3550E25C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:38:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1A296405F3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:38:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QuzqNf8FfR92 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 16:38:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 16ED940150
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:32::7"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:32::7;
 helo=mail-oi2-x07.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=T05PcBBE
Received: from mail-oi2-x07.google.com (mail-oi2-x07.google.com
 [IPv6:2607:f8b0:4864:32::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 16ED940150
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:38:08 +0000 (UTC)
Received: by mail-oi2-x07.google.com with SMTP id
 5614622812f47-4b39374fab5so742806b6e.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797439087; x=1798043887;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ktEm/sEeUABBvKcN9txvsixpVtCOhfvcXPOU7zCsNYM=;
 b=T05PcBBEdqOUTJdGL3mzVS/wNdkFaLWnO/f3fhY7o+R1IFrv7u9wnl3xl5VeDbwxsX
 3mwmIXGkY9W2M2zCSQl4701SEtmDWAzu1QfWmSYIRfGAEbQ6lj0u0/5nEAZM3bA8wbvC
 XhXAJHicwql+XUAiqDZpSQlhGPwNeukwOfvZA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797439087; x=1798043887;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ktEm/sEeUABBvKcN9txvsixpVtCOhfvcXPOU7zCsNYM=;
 b=JO909LP738xA7jl2uCQxnUK/u2FfgilLl81zSR2Y0jvb11WeImSmTZ1lJ4Ud4z3n2s
 RkXn0ReVyw0t5wfRmD7KCMGzcqqB0cEELTO9a7zb1mxuBV9N+iMd4My0Oy2XGdhI9oes
 DLlc/dNt9DDJoW+qdzrqOHnwNk43G8aBJcmtM9xju5UtQNLwuJo8OBXfnn+E8udas9RG
 VHaJUJYVTyjc97+pweo/l0/HcJa3f6esbqUcsZdV7mkOZEKyBP6n/yosYVBV8fB+Go37
 EFLnmMPh2VYERP94k3NavvjbIQQbmVdOQZOK8PhPsWxz9P4YjfnJy84F1OFyBJAPuiOB
 7oTw==
X-Gm-Message-State: AB4q+uEn1pIIFW4Gk71LXKgKLQSK6qAaa+j3Y+bayJmeUiMMdQGR+SmN
 O+H3JY4d5jHxiyHzJ1ZoDZxRJduWa33Q1EaMTB2J6P4DsOqNVWJtN+YNln7yzqf3Vvc=
X-Gm-Gg: AZFdTZfxKkjb/QxH2HcZQB2LpeiAiVtnNVgLQD5n4rpIWbo48EYo40VbzISYp7L/dSh
 LFwx9DtCSJYswAdjE83xTjJqMTMDG5M+s+JDS2zJjQ3kJR2h8z+qE53Y4beUkRVfW8WXzzad17K
 pRwtKPWYpThwjjz2j74SbUu9FyeGb7putlUkXw8h71rsZ+26d8WXh+gaFbJ4q9YjZ1qsmtEo6Gp
 re5ajLiOJ3S2lB6V6Idy2UxpvxKNHlT3xu+IskAWnpPYahQjMKuBJsU2wXK2kGzpW0vdzvS/FhT
 5u0gdwKziYCwTiYofQGXnTeagPXEpoulKif5OdTW3VcgNdNP97YCXs/d3tBttdyfWJIs9kjs6FV
 qCi9xyOjeNoRHozVuJ5/c1ETxgTGfz8kLdud+OMgj4iAQxGHBZ/KWpNv0NavYodcA510cK8FEyB
 jOzMuGofpHQqiIzyzJzpwOZ7jhX7TaZ+m5GyjWyEX32zPq//fHQTxWGy81nDOJtaBrlf2O0NgfK
 z7PEYehZyU5rBnGU6yRGUlQimzeSl+I9Hn3gv7hDU/S6Vo1MNdl1j2O3bfeE4jtEacSGKVSJDhi
 r8eVhU26vXWoLVkBn3B/pzNRi82QVa9sqRPpNWxTfWPbG/MBR/CFvqYuHCemqY6w1S4CTS8c/7Q
 GuCcbH2VzKgAmOpSQGJPhWoTwfH64YoWrnkTHKoyhbgbF1Bp0K36iSyw2bxlHwE3iwrcd1/0UYE
 y3BVqffg397y3kOozeGGVN8X0sNsxiKr9joxhpY2W/obOeXxfYrPrb
X-Received: by 2002:a05:6808:1508:b0:572:5cdf:78d4 with SMTP id
 5614622812f47-581f2238a8dmr3062104b6e.66.1797439087559; 
 Wed, 16 Dec 2026 08:38:07 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa1730bsm5580673fac.3.2026.12.16.08.38.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:38:06 -0800 (PST)
Date: Wed, 16 Dec 2026 10:38:04 -0600
From: Tom Rini <trini@konsulko.com>
To: petr.hodina@protonmail.com
Cc: u-boot@lists.u-boot-project.org,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Alexander Martinz <amartinz@shiftphones.com>,
 Guido =?iso-8859-1?Q?G=FCnther?= <agx@sigxcpu.org>,
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>
Subject: Re: [PATCH v2 00/18] expo: Add menu section headers, wrap-around and
 colour control
Message-ID: <20261216163804.GX3263933@bill-the-cat>
References: <20261215-b4-expo-colours-v2-0-1e92e78a87d6@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="+w3jEUNRJIioFXU+"
Content-Disposition: inline
In-Reply-To: <20261215-b4-expo-colours-v2-0-1e92e78a87d6@protonmail.com>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--+w3jEUNRJIioFXU+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 02:16:23PM +0100, Petr Hodina via B4 Relay wrote:
> This series extends expo with a few things a menu-driven UI needs:
> - section headers in menus
> - optional wrap-around when moving past the first or last item
> - control over colours
>=20
> Colours can be set for the background, the highlight, boxes and text obje=
cts
> including RGB values via a new video_rgb_to_colour() helper.
>=20
> Each change is opt-in and leaves existing behaviour unchanged, and each
> comes with a unit test in test/boot/expo.c. Drawing and layout also follow
> the rotation of the display, and the new calls are described in
> doc/develop/expo.rst.
>=20
> These are prerequisites for the phone boot menu which I sent earlier and =
am
> currently refactoring to use expo. So it's split out here to ease review:
>=20
> https://lore.kernel.org/all/NlOWu7YfEood1y_dXWzpWRLsMbAPbeVaGxRJ2tfzoYVnA=
_cNMxZgfBlUX3nZMgiuOPjZanYAWFkYQjn14S487oMfoRpmTcAaiNKg7jcWf08=3D@protonmai=
l.com/
>=20
> Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>

Thanks for the series. Would you be interested in being the listed
maintainer for the expo code, now that Simon Glass is no longer part of
the project?

--=20
Tom

--+w3jEUNRJIioFXU+
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayK+aAAKCRAr4qD1Cr/k
ChUCAQCGlvAw4tSB79sU6bmTscoqmeH7jREEkBuUP9mOrEcdFQEApRAt82V7oix2
RzSEBvBvNUhA8TAKN15JWUqBGbSy8QA=
=cxs1
-----END PGP SIGNATURE-----

--+w3jEUNRJIioFXU+--
