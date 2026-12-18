Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1381D606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZXk+CGA/;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=PON2lOU+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0EAD60FB7;
	Fri, 18 Dec 2026 18:03:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l1_OdjWfe22R; Fri, 18 Dec 2026 18:03:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2B76160FAC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797617037;
	b=UYjDF88s1B0p0e8/e3nzv65eHt+w1SWbdS1iVJkTH9J5AkxHhRWpDEWP81a8YNfVB5HP
	 8eKjXXVabgPXxJ8mxSTWitdTlBbBmfUWLSotWl0Rn7PBZfgZopXOt6wJiJe/10k1FkZKB
	 62WehutkodDHEx5As0qGljxk+WcFtdQWH2BCXaA0FbRRp3oH4jOv24hxtsm7pj9d8KK0U
	 hG/4U6DX5fcXUjOBVxiLRuq6+0FUC4oq0h8C/Ec0LhxDF9aXZj0+vcQgaXK7XaMlF8kf4
	 9FsdMwsCr/ekjjGmdrLOXVU3P77clcfaB+QXvGYyqbAic1byJZ0e9LbwLzBCbpQJJSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617037;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4hkLR6GnxSTrYmtKydl0qj5Wwer2XArdQJuQKA8dB+k=;
	b=rObwlkUYTwg0AHdLFNFwBSMSyn7uSXk15GxCEWvT6roAXsCr3zdQqS7LewSBK+KiUXUy
	 zFkAX0JmmvSxZ9TDNTxTocWrJFQKZ5GY6goBvJy0LrchTkAnSbC2HzpLBqS5uwb7Xaq3f
	 p9XO3g/rEWRk1G4g9zvznH3+fe15I/1uLPGQWZ/rUYgSJQKp8M8Bpx/nwLaWZX4Q0Olom
	 r1pcOHXfblyNOsIbyOpOlT4Q4iZGEOYx/kGqgIV5dOGRDtPE3b+FBUU3gD8UqremfB0SU
	 Z529NRoDkPrv9836AaPWwHPa84bnoKPPx0y02gSa785TwlmTonLBVto+v9G3nt7Q34w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797617037;
	bh=4hkLR6GnxSTrYmtKydl0qj5Wwer2XArdQJuQKA8dB+k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZXk+CGA/sWBCa+UA8STX1aV6C3HEY+DkZaAguxRu1EC4Xw2lUB6AlT2G33wYZOLb4
	 Dx9gw2YRx/DVnY4TrKN6ZEr1/fTzX/+SdN2gSVtrPOwyCLtCbDGje1gXOskR/BS4D+
	 sOxSXBkFPZ7qu6Qrfp2HOojpu1ssOhykoOeRAnMO+lGuiFDMPhLdyxoIs+Ow0xtx3h
	 bGawWawoUKt1veUK8NK6G20sAXBa6CfBU1cBuMRAd/+Gi7TL2BbqwzuF3o6PVLIFz4
	 YPmMg1cYVxc6Tiud8OxSXckN9kEFrNLe3vuphR1Z2OaZrUe6GAbPyttFarEBJAcku7
	 jBEK8xZODtsAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2B76160FAC;
	Fri, 18 Dec 2026 18:03:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 17E4A169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:02:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1531C81EAB
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:02:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id StCZEf8llsFd for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 18:02:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5D31881EBA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=PON2lOU+
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5D31881EBA
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:02:38 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-7255d0d41ccso1205672eaf.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797616958; x=1798221758;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4hkLR6GnxSTrYmtKydl0qj5Wwer2XArdQJuQKA8dB+k=;
 b=PON2lOU+XZBMD0Yr6fcVHl91hVWIX6NxhtAPbLsM4cpKVg7AmbT/PpciblQf1BcHUe
 xU+25tvBkjnouM3wgmVmmMFObhSLpHad3I34AnH2M3Mhvnc4SxAzNUXtLR53pDYIV3dp
 b+6sQbw2d5x1X4FhYWEoKM9wAym7yIOJWwYlw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797616958; x=1798221758;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4hkLR6GnxSTrYmtKydl0qj5Wwer2XArdQJuQKA8dB+k=;
 b=CNex+JptVcp75DDyVhf+mcVkqMCp+NuuBSKMXdwVcE4o3HTI+zBj4FtbKif4Prvnry
 zko5PHDfAaYeN5HyZfFLcZzpA96Xm8mn7p8hZwezl1dD6RCePSW5PtEsALMhtH3455u+
 fqlSI8iEqsNxMyhbmJhwzybe++nR1/stWe2SV4YEnt017RGEMXSzgVisqR+yNhpH92AL
 VCvGHByNrHjlrsmV49rJEE/LSzEMe/CCJVi8ENfzspXJOGVRVnjLBQ0EaP/nd+dQ+74O
 cQer2gHyqHa6XZTZfi7wkNghHyWbcGroBcijhTbbMEFHnMYbXXbtfMdcS0lJL0nae0AX
 +G4w==
X-Forwarded-Encrypted: i=1;
 AL+hErEd69lPzCoBfUr8dwl5JGZFAtjavfd9SO+5HeLgASAVv5djNuJhXIK5RU9jyEMCzItpEmPWQQ4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE+w+n/9sfSEKuBhbCheV6EgFyaKpl0hKC1viyDqRgNAChrir65
 6d3vwGV8NSpWi25ZKcrRu/m5WhS2I90hZ1U/4tnVFXygc0dAEP+LDsY4SZMzF3OIIxE=
X-Gm-Gg: AZFdTZdV3SUytxtogDV7LqprmiyUgpjH20RK5GyOpDEnWW2myik22ssppsIUabXRO1y
 M9PLbcmvxRdG+zpVK40uuBbOS1WqbUYgTV1KStTb/sLXiRezaYmZfAbejsid50o6KScAMnoCzgq
 kL2HWDh+L9Vp1aor7FPbo1Md+TqRlmcLB1sdLZ4cs5jhmwyw3IrZ+4jJVRAwDn8ib1x+2saJzDI
 mAnDxn2ocxPRYqSEmZNDI+euJXRdii5IkhqlSK5JfN/EXcD9OdjwNggYhiTOdZ+u0+66s4mPQH/
 EHoz/8O27vjcV95qWHRPKMVP0dFZLPyFOfWGRpp89m2ASxNVO7vYxHdOUAF5bsClNP5/NFxXg5t
 QD73LwOZrNWK7KIjGpn4bYjlH+CY/xfGufDiN7+lOIl/7nMwdolT0Lg8iRxuGuSxhW+x1QJEOPL
 A//aqTR3H5uzHEKfhKZUVCzXQfGZtJVj35QAJvQImaFUnIU8Wwgg6gxxQ/j70W1l0wNZzbIef8a
 KFuMaD0myhb86afpkrQ+kf/Cc8HhjychOKV2/Sitr7K9yU0dnCQp4L0idZMWooc0UrrdQERZEkj
 dVcAIQcJHFcAKz7GHrZ5U22/nE8pHlBOqMWqY1hEjxveeqkjrNOYeQjhujTPMk8GT7G40sU/x0c
 FRxlulSQt6oNDtBvA5fzmradWUKTGiNSR2FRoz9q0phmPk9Fc6fUxFqxt9QAdd/H+MeFrKkJXl0
 OYk+nsPGM1cqK/Cp+sUvm1g8qTLx0cC2fviA0PamDbm3fhChCAiI23
X-Received: by 2002:a05:6820:308b:b0:71b:d08a:504a with SMTP id
 006d021491bc7-725cec062f2mr3778692eaf.12.1797616957739; 
 Fri, 18 Dec 2026 10:02:37 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961dd837sm11765923a34.19.2026.12.18.10.02.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:02:37 -0800 (PST)
Date: Fri, 18 Dec 2026 12:02:33 -0600
From: Tom Rini <trini@konsulko.com>
To: John Crispin <john@phrozen.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Vignesh R <vigneshr@ti.com>,
 Adam Ford <aford173@gmail.com>, Alexey Charkov <alchark@flipper.net>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Andre Przywara <andre.przywara@arm.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Anton Ivanov <anton@binarly.io>, Aristo Chen <aristo.chen@canonical.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Charles Perry <charles.perry@microchip.com>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 David Lechner <dlechner@baylibre.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>,
 Guodong Xu <guodong@riscstar.com>, Heiko Schocher <hs@nabladev.com>,
 Honbo He <hehongbo918@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>, Linus Walleij <linusw@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Marek Vasut <marex@nabladev.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Michal Simek <michal.simek@amd.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Tomas Paukrt <tomaspaukrt@email.cz>,
 u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Yixun Lan <dlan@kernel.org>, Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: Re: [PATCH 14/16] arm: dvf99: add an SPL
Message-ID: <20261218180233.GS3263933@bill-the-cat>
References: <20261218132859.1113365-1-john@phrozen.org>
 <20261218132859.1113365-15-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="OLz1Rb7tIAyNfbND"
Content-Disposition: inline
In-Reply-To: <20261218132859.1113365-15-john@phrozen.org>
X-Clacks-Overhead: GNU Terry Pratchett
X-Mailman-Approved-At: Fri, 18 Dec 2026 18:03:50 +0000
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


--OLz1Rb7tIAyNfbND
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 02:28:57PM +0100, John Crispin wrote:
> The mask ROM loads a first stage of up to 16 KiB to the on-chip RAM
> at 0x08000000. It passes a table of ROM functions in r1 and the boot
> selector in r2. Add an SPL for that stage.
>=20
> board_init_f() sets up the regulators, the PLLs, the UART and the SDR
> SDRAM. The board supplies the core voltage, the PLL factors and the
> SDRAM values in a structure. The SPL framework then loads U-Boot
> through one of two load methods: the read function of the mask ROM,
> or the XMODEM receiver of the mask ROM. The boot order is flash, then
> XMODEM. If the mask ROM started from the UART, the SPL uses XMODEM
> only.
>=20
> The SPL has no driver model, to stay small: the binary of the first
> board is 4784 bytes.
>=20
> The register sequences follow Bootastic, the first stage of the
> vendor (GPL-2.0-or-later, DSPG Technologies GmbH). The source has no
> release tag; its Makefile names the version "master".
>=20
> Signed-off-by: John Crispin <john@phrozen.org>
[snip]
> diff --git a/arch/arm/mach-dvf99/Makefile b/arch/arm/mach-dvf99/Makefile
> index 6c438d0ad7c..40113f0aac4 100644
> --- a/arch/arm/mach-dvf99/Makefile
> +++ b/arch/arm/mach-dvf99/Makefile
> @@ -1,5 +1,8 @@
>  # SPDX-License-Identifier: GPL-2.0+
> =20
> -ifndef CONFIG_XPL_BUILD
> +ifdef CONFIG_XPL_BUILD

Since this is for SPL, we should use CONFIG_SPL_BUILD here.

--=20
Tom

--OLz1Rb7tIAyNfbND
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayV1OQAKCRAr4qD1Cr/k
Cnn1AQC+2Wf4POUHhQAOamIk0Zcgsq/PsfiWK8B0JQX+Y2wb9QEAkoY+KBF0OMl/
3IZ19lPXV+JRA2tbLthUw1CuC+pLSQs=
=GrNF
-----END PGP SIGNATURE-----

--OLz1Rb7tIAyNfbND--
