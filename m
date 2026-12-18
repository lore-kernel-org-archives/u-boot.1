Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E9A606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AnYW818V;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=FjgCzW9P
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB7988235F;
	Fri, 18 Dec 2026 18:15:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Ziri0OiAAcy; Fri, 18 Dec 2026 18:15:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 20F6D82345
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797617739;
	b=NMchI3xv6dk5xBmqkHgMZrZVWCakohInfz99U3siniKQDTqVnNbMGLIok93s2ahHkPNm
	 uEZQeGO+Ivlb5uxNYVpEl/f43R14XnQwKP1AsOTfWb6qbMuGwKZ3KfKcfLrJSTchbx4ki
	 rC0fdRYyA2kOvE8UQZiZ+hiCwq6oz3ikwuInZJx1wteqDbb7C09H9oaSM4UpBZYwZWDeW
	 kLnpzNVR7bE7tMJsSpw+vB8SOhJu91ZLa5unf2sz6dQ4oDB4tCHofo1qLoqlSQhpzeO8e
	 OKgn8x4N0V5WOAqSUIDnGa3hOeLgwo+166+wk3QvZEMvfc2PfZ/dXq0DaYcAim+edIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617739;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=8Z1/yZiABn/RcTIRN1FrsarNDgya69WH9wQWmIbKxpk=;
	b=jNH4F3zSLFj+vrrXrHuk+KFTTWuO8tt4kmIrRzBystODW1NayXP0o9Iu1ZaJpbYwB62v
	 T8S+1Bt1I0gPd4nMFQWhCh0al7sDBppKnu81cD3q0oT5gO03Wf99SPja+ivst3KG85bcU
	 UvqWNWZkktA7QvWR8FbFcp6vqkIAgvLztpC0xd0A+tWjMqKgbwkSsa/x64SWFrlVx4kgH
	 od6hjoi7yxZGUY5eBwOqoeJpjuDXafPjW0mCg0PHATQuJEWT1EBm+mBlb0Zq+zsLyDSBG
	 CbvlIgLEh0b3Y675V7jbQdrxLTGYpoWh7eQsCeQ8ZSEJz/6nAY501D22YgmJcv+kyVA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797617739;
	bh=8Z1/yZiABn/RcTIRN1FrsarNDgya69WH9wQWmIbKxpk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AnYW818VVJyccPSJ55OLQTJ6ql4jgmzdLTXzZmqjDbd3YW9UUzZa/pg1N7Ztki3eQ
	 4Ikotqd/RMZD1ep9JtpWH2/rYEUbWh4nwKKZsTGruYjNbcEjDbViQTur3zHiZYJ7cB
	 bGuue5sSwsNgtjuO969+sKemWE9fD3TTQS5ostRLwnH+bqbUrktTzNZffkgrZLCMVi
	 ybLD1hbiiLor0jH72i6J3h9/iECzC8zAgmzeyycqVidpFvi3/oiCbmUIAmz8pBf/Sf
	 wXZLkz5KhmU6MYoAw6tq8JUvViO7+nm2AhfzFVQoYSvmtytQ5xVBn+cT3su9aHryu6
	 ujYquxewMElKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 20F6D82345;
	Fri, 18 Dec 2026 18:15:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E7473D7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:15:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E4E85606BF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:15:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wLbZvC30XfTi for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 18:15:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4EA4D6066F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::236"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::236; helo=mail-oi1-x236.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=FjgCzW9P
Received: from mail-oi1-x236.google.com (mail-oi1-x236.google.com
 [IPv6:2607:f8b0:4864:20::236])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4EA4D6066F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:15:36 +0000 (UTC)
Received: by mail-oi1-x236.google.com with SMTP id
 5614622812f47-4b28d7c729fso1364446b6e.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797617736; x=1798222536;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8Z1/yZiABn/RcTIRN1FrsarNDgya69WH9wQWmIbKxpk=;
 b=FjgCzW9Pz7UOWLIIcpmhLJplIbjnCVqlIb2J7ddVQutR9S6Srh53C2PTz+jKQFGYZn
 AwEI9Lz00j6z/R68HAssY+9dxDlOtauvkgHRpptm9xdnjTgm7xve5eikqXC7C1WvzVJR
 G+syzb9WKcbj6MNrHIoAcVS7cK9i+Yqftd5bU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797617736; x=1798222536;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8Z1/yZiABn/RcTIRN1FrsarNDgya69WH9wQWmIbKxpk=;
 b=WkpYaY7D1j6ygm+ZxJqO7QxN/yRefQi8MFSbD7xC6Owu2YHy7s57QTg2TlS1rZUmiV
 W0Xu4HFN+tftxd7pZNVObdSbcBNq2A/d1vzq2S9SOQ1GWKbjKJcs1aFqYgcysD1PbCZm
 jsOy/nanjNZZQ68Dkio+s3eFFDfqacl03js1mxH6DPNR52Od1r/XyRF2O0NqVI3mwVeN
 VZCGuwv6pW0DcUReO/nMH8mJarR5DmH0pmpsqx4LS36rUAF19QGYXUsZ1Ja7dSLOred/
 kJRSIttuWbHUz9o6ZKiC/Wu5VO249CyIcegpyUgW55twmRL+oLoS1lGwN6thhjfXLO8D
 t0uA==
X-Gm-Message-State: AB4q+uEmH+//bsHhx8fU1ocedJYq2unJJ5lPM29VgOZdzoZHh1NZMM2t
 MuygxcvdBMD8H2zZXxcFcsTxVj3COzB1JLw5CY+Ou93SQ9AeoR7WyGeWmk+VWejhHsw=
X-Gm-Gg: AZFdTZewmofSdFXY/pIa6IQRjG0Yt+MLverDjX4Vz2koW0LLdd5pzOvl4QZdu7EMNtV
 QmqesiPOAw0AkfNoO9i0S+y3P3CEXkdGE0e2zn4UAElVMvSDg+/QJBzJaAMaGnuWWOtKRATcwPN
 +qXu3k/Gsu2QsD37bQc+dvRjzQ7NL7I8LV85eoFySB8SHJ0VaFNUMg1Fker2lAagSFIQOcSLYdJ
 3XoniQEghei0iegu2G4290bs81bE9LtsnPpBZSZNO5mBsFQf9qj6NuL8SW4fKLquefS9f14gAqT
 yWAtZl4Ebz+3Zd63NZ63Zpqhb39wB+owo2ZsgVXmzS4s/l2p9ub/PfYCsg9MlfkGLRHDKPOUl+P
 cao+63LnWwEw3DDsGowgETT8sFv8YC09Ab9qQrilQ+m4dOFYYaa5bMsiwvMqAIv7rJG0LzOuy8d
 0uRLjdPk8ZC5KTtHcMZ172aK/zSP8/zl8Jxi8AegHLqE1olFbvNrxz2YmtmarSTYGp+NtVup5H2
 2QCOwVdTAqbLaCrCkSadffejKpmBW+Lpwp7jpV62yZ+ya51soSIDlo0vDBCXo2+SPq7qSPSy4aC
 jKMwMdcjdcS2aOnbab52h/946fCyu5Tiiw4w/WgDY8Iiwf6h6wu3J1SrsEvGRGyk0MXXum9+KAa
 jCBQ6qKxh5gEtp1slE1+PiDlsY9wRCHVU7duQbeVdH0vi9nArzh8BYQRlfpx0kBAqPz/25wlkOs
 EU0qTBeTIHRfyHny8YRGMW+8OVuLnGxMNHVizzptujXvy0gch+ifTE7k4MZN1MB08XT6Yy51l9d
 Q==
X-Received: by 2002:a05:6808:6616:b0:55b:f88d:919f with SMTP id
 5614622812f47-58273de8b4bmr4656520b6e.53.1797617735963; 
 Fri, 18 Dec 2026 10:15:35 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043d4c39bsm9418221b6e.9.2026.12.18.10.15.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:15:35 -0800 (PST)
Date: Fri, 18 Dec 2026 12:15:33 -0600
From: Tom Rini <trini@konsulko.com>
To: =?iso-8859-1?Q?Cl=E9ment?= Le Goffic <clegoffic@baylibre.com>
Cc: u-boot@lists.u-boot-project.org,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Fiona Klute <fiona.klute@gmx.de>
Subject: Re: [PATCH v4 3/8] env: flash: Define the redundant copy pointer in
 every build
Message-ID: <20261218181533.GW3263933@bill-the-cat>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-3-65d35a7f7e67@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="zs19i4Vy9armETwZ"
Content-Disposition: inline
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-3-65d35a7f7e67@baylibre.com>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--zs19i4Vy9armETwZ
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 10:47:50AM +0100, Cl=E9ment Le Goffic wrote:

> flash_addr_new only exists with CONFIG_ENV_ADDR_REDUND, so code built
> for both layouts has to test that option with #ifdef.
>=20
> Also define it without a redundant copy. A static pointer with no
> initializer is NULL, so such code can test the pointer instead.
>=20
> Signed-off-by: Cl=E9ment Le Goffic <clegoffic@baylibre.com>

Reviewed-by: Tom Rini <trini@konsulko.com>

--=20
Tom

--zs19i4Vy9armETwZ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayV4RQAKCRAr4qD1Cr/k
CvJgAPwNHqnG0Mx2XpU3QDOXmA1fQ6XBFp/MbvqH9J2nsjzY6AEAguyTnVar5MgQ
Mojm19OastOR4tZIJHbrNrGpPl9SRAY=
=t2D0
-----END PGP SIGNATURE-----

--zs19i4Vy9armETwZ--
