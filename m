Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5954606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 20:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K9f5keKK;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=lzQ2RFaG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6A73360A8D;
	Tue,  8 Dec 2026 20:04:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fRIv5scryNkQ; Tue,  8 Dec 2026 20:04:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9C0CA606CF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796760288;
	b=CXu0wqjgYy3I5nIq21aic4Lc11NrFwtEjxkoMIn7+ZJ8oarnpfbYTYfRDn1J5d63efZ0
	 26KkWMQACSkXFSF9YyS+94vAfleXDJuv8fXEyfq7cycPh1pZ+wsc0kwWcI90EfbpF/iM8
	 NAsZC/xUu/wOXC0KrdfhJUeGuZR7Lb3tbDDd3H3RdpALulNkvt2Q+VfsnRe7M4WtnZzBC
	 LRLBKEB4wKQUVYbsu7ei1OTZ8S/72rAoe0lUtGEOjyc9likPdiFacX3/b2U1xuRKBo4pK
	 Duxr0IEx6EnG+KT2VThGhuUz3WZ8qznVXPSfu4Rf7bC/khdOqel9MW+PjMqzF/ch8Ww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796760288;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=NGS5Lt9/pAlDJocvH7QIHX/y2Heekca51QZna4dR5Hc=;
	b=GRUgw66AXmfmHQVyVnxhthFBQWBrP920HKoMFtktYfesDw8w9r71JCk/kQi+SZFWkMYV
	 McnBe03hFhktZnwKbpdObsbjY0Pz83xmRJX/iqok/MT/k0nVojd4z3PUy2UgflCH2fl4K
	 CbHBMetY0REQWGl2hjRLELCx/K9gLH12tp4GjCu97TP5zNk6VzqcG1LfVRqKwHNhJHASL
	 z2Sy4G+NCv1u89+HmwD30YAt++d1K71zB686Br3pGYvlWrLilGCWLB24UnwJtjXz4KP6L
	 kzfjCXt3aIP1tzP2A/ekPdb+2fDiic80BZJG2irKoNZiPDObvrqrO9WTBHEZBjBcxNA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796760288;
	bh=NGS5Lt9/pAlDJocvH7QIHX/y2Heekca51QZna4dR5Hc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K9f5keKKzJ2zq9/JQUj2fjSkn0XpdhDck+S0ezMYStiPHr8TrZ1HvR83Gkrxj3Xtp
	 tSk42BXRYrXD3ywTG+JCtplsg6xPDue5ysJTvRgUed+GGTslQEOXveMtAoa3BhOk92
	 4QXYyPFYHcy303+xbItvpwNEKfivvShXQgiGwGW8N+/k7mwGbbQkATeQNnoxvF6vcn
	 yUfKaSuJ/WBxw28P3zOrwn7GYeQwFyPkwiLfOK7+Iy+bFAKJCzI2OeY6k/Cy38zHvx
	 0NTkbkqr+8D//GTZ364ymK62ve0b9Ovy77tgxhYIwYVYIzmb64FN6C9j7hmLjnbPW7
	 PG4hJSHASsy9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9C0CA606CF;
	Tue,  8 Dec 2026 20:04:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 29FF81C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:04:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1B99C810A0
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:04:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QIGRz5HB4gAp for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 20:04:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 541578109A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::235"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::235; helo=mail-oi1-x235.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=lzQ2RFaG
Received: from mail-oi1-x235.google.com (mail-oi1-x235.google.com
 [IPv6:2607:f8b0:4864:20::235])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 541578109A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:04:45 +0000 (UTC)
Received: by mail-oi1-x235.google.com with SMTP id
 5614622812f47-57ed36fe509so63316b6e.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 12:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796760285; x=1797365085;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NGS5Lt9/pAlDJocvH7QIHX/y2Heekca51QZna4dR5Hc=;
 b=lzQ2RFaGMz/tXXkMafowVSK9QKO7t5i7cq3N/ISq6YPsBSh+8ROKtiNLxNT2m695O4
 GRmofBQ9b0/QwPJoGxdjNcBoEJSVpayNaj6pdzFymV835pYMSeyfwPXQTUJZeQCQhfwz
 8oXEelP912x5uIC+8o0errEx9/rbLbVHBf3Zo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796760285; x=1797365085;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NGS5Lt9/pAlDJocvH7QIHX/y2Heekca51QZna4dR5Hc=;
 b=OWH0YPEK2Ctqo8Kxg0smgDTUCe/k32oqBtpzuMGhBOcNOECDaCcYJ4nM1y65IydaOY
 zXbaNp46+DPb5yDBSdoEvip9lGKuC82cGIZg2Pef9pttnUUkwA7U+oQn8x8TsiJDHzWG
 J7OYt43zuRwYYqpc5IQxNLWG7ynlpc/GHNpN3QFM49vFDQhvcCCfIOrxWt7BYqjTncZA
 X3eughq1y0wyS8xxWYaVoV63C6tVftPsswFLZ8VFMnt8AWwnNnLNGmdxg9kXv9QK+FPK
 tKz4A1D5vVO9gShdu+wUkGDtXSOdgVqmuGUMLgjNsdWZiSPFpQnbLtp1hie8AGDSEz0T
 Qplg==
X-Gm-Message-State: APuU4Z9dDp5X1PN8aRW7+VrHnp9GtVKzI/C95KZ1RU7EgzUFZva+Ha/w
 ey5Nklxp+5VrCxKArZqFNZmelip9u7QwRoZKfEwq6xhZo5oHR8mnm9os6cWY6YroVAM=
X-Gm-Gg: AZFdTZf2G/7CJvNRrktF7aS81tV9/IOEfHk6fT5FldzHzMHRSyusO94ofWJubm2L11b
 Uylc+ywrzMj2cIiT1QM/Jl9nRjwK3Q89MU5unihNvJHFp/WMhv4Oz3olbg8f5SKgmwB0CH98KOi
 4AwOU9yolOgohkLDnRF92Y9KvO0nOvZIjjtw2KjBCUIdfRdhn2uB6c4HOy46vgFUDaktVWn4oJo
 xXC3C8Lo43vDMuwGPTkVbJf5+5dA66YoIrKvhG+8T6GGDKfQqZHsH7DYgkIcGnPEcHwvxcdMSpZ
 ijXDdZDgvdM5v7Ot8wtbfEXC6ZBBKzfN1XCPtlfg0qv7HVs2cj/Ih0EalyZWTOTa/zIi1lIi8JY
 dy05FzBRziIBKlZX1NwUoXItVcjEtlzsMN3xbPaXX7otZ5oMRht7LlN2xnyUJ6J+G/IJEKAqKX3
 OnwgHIetBo8B1ELvzD5HMsgaS2NwlZ86eiWeOvYeE2Ucr+wziwgqgSG+lwyY2s0cQFtVIvciQ4Q
 jzfzZGWKA5zDcqPLrlKP8jzMBjiEUkNha5DsPgyL2Lbq4BymnvC8Ky7SBRRLe1xoeuCJrZpaOlO
 0iOAmTvcTYhRhvWwoQG6hUuXRgWaboZYJf73YEZm2lTfYTz6liIaYdPentu7tVwA5tJk6jUcsz1
 HKMV1aM3Lxut6xMClYjjzU0N1xFYtRKVY46ij9+EoC8ugz0ph9srZkpbO8UMli0oQYab/XYIYVG
 WEfd4Pke24c+S6VP1+yxdS/MMGhM6hFEU=
X-Received: by 2002:a05:6808:14ca:b0:573:b33c:1e6a with SMTP id
 5614622812f47-57f93e39b58mr404838b6e.12.1796760284940; 
 Tue, 08 Dec 2026 12:04:44 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f4c230c5cdsm438742fac.17.2026.12.08.12.04.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:04:44 -0800 (PST)
Date: Tue, 8 Dec 2026 14:04:42 -0600
From: Tom Rini <trini@konsulko.com>
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] arm64: renesas: Reduce size on Renesas R-Car Gen3
 Salvator-X(S) again
Message-ID: <20261208200442.GT3176972@bill-the-cat>
References: <20261124142648.947401-1-trini@konsulko.com>
 <3dc6575e-792a-4e51-83fa-fcb64ff880c5@mailbox.org>
 <20261124182201.GU3176972@bill-the-cat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="nc4Gr9GQvW7+HVkD"
Content-Disposition: inline
In-Reply-To: <20261124182201.GU3176972@bill-the-cat>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--nc4Gr9GQvW7+HVkD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:22:01PM -0600, Tom Rini wrote:
> On Tue, Nov 24, 2026 at 03:51:32PM +0100, Marek Vasut wrote:
> > On 11/24/26 3:26 PM, Tom Rini wrote:
> > > To save even more space, as it is an issue again, disable the expanded
> > > help text for commands.
> > >=20
> > > Signed-off-by: Tom Rini <trini@konsulko.com>
> > > ---
> > >   configs/rcar3_salvator-x_defconfig | 1 +
> > >   1 file changed, 1 insertion(+)
> > >=20
> > > diff --git a/configs/rcar3_salvator-x_defconfig b/configs/rcar3_salva=
tor-x_defconfig
> > > index 50bfa1853241..3a51886fcf2b 100644
> > > --- a/configs/rcar3_salvator-x_defconfig
> > > +++ b/configs/rcar3_salvator-x_defconfig
> > > @@ -31,6 +31,7 @@ CONFIG_BOOTCOMMAND=3D"setexpr dloadaddr ${loadaddr}=
 + 0x200000 && setexpr dloadadd
> > >   CONFIG_DEFAULT_FDT_FILE=3D"r8a77951-salvator-x.dtb"
> > >   # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
> > >   CONFIG_SYS_EEPROM_PAGE_WRITE_DELAY_MS=3D10
> > > +# CONFIG_SYS_LONGHELP is not set
> > >   CONFIG_CMD_DFU=3Dy
> > >   CONFIG_CMD_MMC=3Dy
> > >   CONFIG_CMD_PCI=3Dy
> >=20
> > Where did this show up ?
>=20
> When merging the rc3 tag in to the next branch.
>=20
> > I don't want to disable longhelp, that is a really bad user-facing chan=
ge.
>=20
> I disagree. I'm not sure there's a case where users are relying on
> longhelp and don't have access to the internet to verify syntax of
> something. Your DFU patch also resolves the issue, so I'm happy to
> reject my patch.

So, with trying to merge -rc4 to next, we hit this problem again. Maybe
lwIP needs to be turned off on this platform?

--=20
Tom

--nc4Gr9GQvW7+HVkD
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxhi0QAKCRAr4qD1Cr/k
CuSvAQD9YsMuMfmy8b+kbzEV8PqKSkMpy/VF9tuoN1QP5GjWQQEAvXQwCoYroyRm
3k7rAB/0dqqZdK1DzyYFPBzI9BFrkwU=
=dMgy
-----END PGP SIGNATURE-----

--nc4Gr9GQvW7+HVkD--
