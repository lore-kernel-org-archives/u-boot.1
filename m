Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B610D606A336
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 16:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cineFvD/;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=OoLLnHgQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F39F860A90;
	Tue,  8 Dec 2026 16:19:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L8ZdIkriHIPt; Tue,  8 Dec 2026 16:19:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 28C0660867
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796746741;
	b=E6RrSaWhIhrE4T5vkQQlvf25BV5jfWWZJDn6sDRgHTUYB1CjC4VjbWDmnQGbMn+uyKnl
	 /VwyhmDMM6Y5ozgi3a4zkEonFig9mHScJ1TKRK7QmhI27yS6Otm40/kpZjipevT917v/U
	 gkxGqFTQ6KHpd1ue0Ij8yC5tCUnT6PaIZEmnmsiqX4EYrNNzeJF1r7fiNFFTqEIWAyJW0
	 N419sBUlWohtmG0ESDAmRUYeGh/C7KvQWexEL+0g5+V4AyHCe5mrbh+O73UsD+NdUHgkL
	 cxbPHmOP7E7WPkRI7c+w4qm51eii3Zic1nAUhDyGIL4nZbxjnF/IrDGQczy73qlb87Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796746741;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bTilbITYgNJQ6T4R19A0brrcvo4l+Ak1451367aFODQ=;
	b=brbzuE7wKrVloUOnt6oeQc1MGMvYu8jAinOcTHz66tYUKmTx0KDV1OVzxEUVtvJ2/Yck
	 f5ku4oPbMYfZ27mddiBIqQqdoi9RwsUYrM2zDU3SEmFzV2oZa7YIbSmaRN/16QKFrfz3u
	 TAhKdD8bxCU+aR5vbsVKaANfyJaYvDiAyplqRZvVSU4oKwDYZKLE5r0KqaFZr3Y5tIJUO
	 vbXzf5fRlkuZLeAe4T/H/IU2xwfdYPgDyfQOG6ePilSi6JO5kNHKtirIGYFw3/xMR/Whr
	 bbvVYHBKsqLpa7TsG60sm7LN9OAVHr+eYStmm7qbN1INttDknTi7Lz/Oz3xsQmuBt0g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796746741;
	bh=bTilbITYgNJQ6T4R19A0brrcvo4l+Ak1451367aFODQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cineFvD/RQC0Li+YX5dLLJeabLGEP/nhnAtUkCNcPRXJG6v1Or357FDOcAJiIdRvH
	 tNVJv36/7IXbg1lVIUSdgWWGhkLSCTqso/KMnsZDzHG0qNMKpOKl7/CCkfqbm14HZ+
	 Xk9jeaAkMqg/NiovdR4E7ydSFHJS7xWHHx+AtQ1AJs+UUvA9drJQ5uliBO8jEWOBBW
	 oCcEtTJ+hD4Tz8CSRReNclZg7j6TF5Yg0aikP+CBIjBhDcRdHWe8oDDiXk9tjmglV+
	 6DuwZM2IX3gFQ8XJn+1NP1B6Z4RBwSsVKwU3ZmEgLapcE3cXseAa5Hu428RohrPPH/
	 bIQ98HxqlgRug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 28C0660867;
	Tue,  8 Dec 2026 16:19:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BFDBF317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 16:18:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A297D405BA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 16:18:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mc2GP01FGNBa for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 16:18:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B6D91405C6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:30::8"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:30::8;
 helo=mail-oa2-x08.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=OoLLnHgQ
Received: from mail-oa2-x08.google.com (mail-oa2-x08.google.com
 [IPv6:2607:f8b0:4864:30::8])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B6D91405C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 16:18:58 +0000 (UTC)
Received: by mail-oa2-x08.google.com with SMTP id
 586e51a60fabf-48f1c6a7779so2545131fac.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 08:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796746737; x=1797351537;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bTilbITYgNJQ6T4R19A0brrcvo4l+Ak1451367aFODQ=;
 b=OoLLnHgQ8e4iejY4/MwsJa/kEtbtqS0AXDg1gRQkSi6T7v5NyVseldiZPlmdhOZhZM
 er3uZpWs/OK1VN/QJGJXKsVegvR3EGDWw+VGxhVD91CYRuqG45QdgTYhU8UZcnPMmUeS
 zCELDrWtC0KDm9L22J2c3zUaiOwbdq8nvhgDg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796746737; x=1797351537;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bTilbITYgNJQ6T4R19A0brrcvo4l+Ak1451367aFODQ=;
 b=l98WE1qCs6YEf+DCA55OUPbHbGFboRQnjmdF62PIf3PfQBysAbuoO6+YEayiU50djG
 TeWofLneRR7Q8nNMd79HLeaP1+EuabMyMhzVDFjx4l+4dWdOemGaPfwyAAeJDjFlmItk
 Edo1YfZ4A1kzlbnDRi9XvQpj58z2N76qe9BZj201EqC2GthkVbu2iH7jeFiwEhJ4VE3B
 nBy8OridpmpODgsFov+BU6qNOTNY2Ox//s2DF4E2Ewvca3PzmSTPJZTdYljsxvhO2Goh
 oCEk1xM419Hu9ZrodHHsHD+lfORFZdBacbRNyAMQZErN9w19xr4MQpS+5se8HZcTFLyp
 uuZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGFO+uY1ip1SV8IME32EeS3uWS6OCeqHvRDlva6wVbWSlA3wtt9uSfq+jJ8ATAtPQScFHCyu9o=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9INNeq7eAyV0MARjhRF9dX7Nh6daQR4ojOwYQcLRDcwS5e5upi
 ddRKjqOntO77CttbmYRa0oOr9a6dtQ8iI0zUoEvPh414ywjX72Zs5Do49+CgHWvoMhc=
X-Gm-Gg: AZFdTZdQxo7YGBs9sO4R1IRkLKAaM4RZEA7dtPufVN5vp3eP4HTFSyzVt+d6TaOkrhB
 kgKNw8aAnBkNNLC8D6DJdeHTXbEP4JlPLFE5/to9lJdtDr1gZAFbSGEvBEer3JYd84ax6DuC4hy
 V2x/NzdoDvpBjpsif0ncM3uCl2y6pYErav1Z0HQxINRJVN1bKAm0B4iHh/2qF69SusrSZTJad8W
 jgkz1EG+KA/CdsPaGrh/e9Blx4RY8obWwComIk8Sc35D5QZorIvgc+tw+hZ/mE75PSfdbP26dae
 IrjXd+eJ5wSGqvkLjoq20+WL8K4QtMpCTLYcFKtC55IOe8JWwkYZpI4vGsz7vjA/y5ljKOisIe0
 MHzhEhwXL3X+P4HDDoXk8hLpwzB55rjSlm5PTgzo4n9N2ASyEWvk3CLs4xdfgIDIOIyPWHtrK7l
 TIup3ifyE9/japLXSxgpR7orF0p+dpexyuYk7IjqBnu1RPDCRaVNW78PSg247hC1zQ+5Gy1LF74
 9I7jdDRbQdhB7w1cModKf2axMUxtV997GEoV7V3c8pm78RMfQvniMyxiLAFb2VjFugmxUai6N7I
 MCCvyuhnG8wGa6nl1n+jqLvGkwyXmnT5hqZbH5LGJCHagXhuGfAcByX73GJOl6bq4cH+IFfTv1Y
 HwOGDIOZ7S2XelgyrDtCeRNWgAT6FOGrKyb0daPunO1PZaDUNhKDf9xiNclUMNUgIO/Qf3WLEfH
 24Xs7yzoIuzWevBIFeCiOmoqu1cm+hgQ==
X-Received: by 2002:a05:6870:220a:b0:475:a1ec:9623 with SMTP id
 586e51a60fabf-4e3d70e7e03mr12067165fac.37.1796746737364; 
 Tue, 08 Dec 2026 08:18:57 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f4b41f1c74sm19100fac.0.2026.12.08.08.18.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 08:18:56 -0800 (PST)
Date: Tue, 8 Dec 2026 10:18:53 -0600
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
Subject: Re: [RFC PATCH 0/4] crypto: add FIPS 204 ML-DSA verification
Message-ID: <20261208161853.GP3176972@bill-the-cat>
References: <GV2PR04MB584179A52FB5AB12D8BEAF4F4988562@GV2PR04MB584179.eurprd04.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="Z3V0q9NAmgOqqGs8"
Content-Disposition: inline
In-Reply-To: <GV2PR04MB584179A52FB5AB12D8BEAF4F4988562@GV2PR04MB584179.eurprd04.prod.outlook.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Z3V0q9NAmgOqqGs8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 02:38:44AM +0000, Ji Luo wrote:

> Hi Ayoub,
>=20
> I'd like to revisit this RFC in light of recent reports of advances in
> AI-assisted cryptanalysis and the NSA's guidance urging U.S. National
> Security Systems to accelerate their transition to post-quantum
> cryptography:
> https://www.frontier-enterprise.com/nsa-advises-immediate-transition-to-p=
qc/
> . This seems like a good time to revisit ML-DSA implementation in U-Boot.
>=20
> Has there been any progress on the series, or is the plan still to wait f=
or
> Mbed TLS support before deciding on the backend?
>=20
> Thank you!
>=20
> BRs,
> Ji Luo
>=20
> MPU Software Android Team
> NXP Semiconductor,lnc.

The general plan is to be able to move forward with Mbed TLS (which I
think is generally viable now?), and some additional resources to help
move in that direction would be much appreciated by all.

--=20
Tom

--Z3V0q9NAmgOqqGs8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxgt7QAKCRAr4qD1Cr/k
Ch8DAP9WRVcRvngdz8aOsuTkRLbkPb4WW6lYE89tmNz81bCddwD+ORO6o1Zlmvrf
Vm0Fg0Ux9Z3JOp8zuGvhOO0PmewApAI=
=B/J0
-----END PGP SIGNATURE-----

--Z3V0q9NAmgOqqGs8--
