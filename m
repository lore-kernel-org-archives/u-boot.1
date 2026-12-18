Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB88606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uvWGgEca;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=DpjgjhFw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 93D4C606F1;
	Fri, 18 Dec 2026 18:03:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x3VtfduviesW; Fri, 18 Dec 2026 18:03:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B97E3606E9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797617031;
	b=L1sC1P130jGCtj/qZInOIieqtfP/N09+2CwKXl0TlbcQVMyuwbDVm1YuHjJFRZ14TvFa
	 hFc7B+RtE/o5WHSFfsNSrjGFFXJPw2kAZjxismzUgcsInb6gRs4abPdbvpXjEvXzSaYqC
	 nUTCr6itL1EqQcabHpubCnzqv1Qg865+QoO67TzX0EN612o9KhGAxLyLstbPWjGh0TTFo
	 P4jz5UQYbxttheZZHlTWukQfc9qvpuriNPGZixht26mxsL11YU76HZNVynw1zksgEvXf5
	 aTd5hHxmAxFEbSM6zF7/pr8LTdGPD/ayJsX5Eb6NFzvoRrsdWA1EtXlJpoREdKV28vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617031;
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
	bh=fSNCNBIgxP0TAxahfvw1aeJmcmIovI6kLlsf7IDmJaA=;
	b=CCx6iGGpW6jcE7jLBxpkZB1w491scHV0+QiYxTX5abYwtsXSsF+3RwnFDvPKHiBIRGio
	 tGN+2JcHaTHL/woIGBtlCKe9lp+vb7QBxKPZe7UI0Bl4twK7G64xePCFRXGeIJRfHDC6D
	 XpdjbsxN2J/VaIEB4btJWs33uciKUqMixVwDdJkvBLtvtl9lUZzF4y3e8KPgq81sfah8I
	 ru3Zqgn+k03w38xFz2mS1A/Mi0/cA+H23Y3HA89g5ypKZIAJ+xLoTsxGpGu1n15u6YJMT
	 Hf7oumjsGqlC58cvDHaC9BSXYctuRogGUOlAgcBwpYf6PVJmbtz/uoTRcioKYfRpTLQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797617031;
	bh=fSNCNBIgxP0TAxahfvw1aeJmcmIovI6kLlsf7IDmJaA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uvWGgEcadxVJETh4+xFBNRr2/i0SfKTLkRp2r7QFf/2baOpeBEGn7VhiNOS9PhnM4
	 m57EbnVfaUoslpZjc8obKQojXwJOd6H2DSkdE6TZ5Tqg81PrY7RbdjC4Y1NSrjBP76
	 GeJDZj3Z9EyVvLpoiKptL4Na6mzLQVGPPzNo7y7c/oITWTTmd4MEYrpaBg/HSJV+nU
	 29jKipH8ZCJ7QCMFb4/B8cGPyGPa8PkuiOKGpc00s7wd3+XA6Kmoj0y57/ox2LUsIa
	 lftVdYRsCi8ZbkcuQEZU1gYoxCbJOwH/Mg+iDVMBIyfXtLxRdUrOfkYWoe55CQs44S
	 4DMW4tnfDin1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B97E3606E9;
	Fri, 18 Dec 2026 18:03:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 01730169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:56:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DBC5382317
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:56:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ue59sLzACHQC for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 17:56:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2592582312
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2c; helo=mail-oa1-x2c.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=DpjgjhFw
Received: from mail-oa1-x2c.google.com (mail-oa1-x2c.google.com
 [IPv6:2001:4860:4864:20::2c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2592582312
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:56:40 +0000 (UTC)
Received: by mail-oa1-x2c.google.com with SMTP id
 586e51a60fabf-46556b9e02cso727875fac.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797616600; x=1798221400;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fSNCNBIgxP0TAxahfvw1aeJmcmIovI6kLlsf7IDmJaA=;
 b=DpjgjhFwVSQqRVJdFF30TJpe1QdVsdPGzZAPQ1AsDt6dLvUuouQGvSwiF8tvlGmJZG
 DweGKLSmlZ2Tnpfrzf8msQTJG92H1IS9CS3qkhs1B4d5ZtVVvrpZ9MXuQ7HUN0iVpm6a
 +sqUrRAGwrFqmBeGaGtP7WHQjIIw6twaLNaCM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797616600; x=1798221400;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fSNCNBIgxP0TAxahfvw1aeJmcmIovI6kLlsf7IDmJaA=;
 b=J4Tz0gVPmqCo+IzUjLprIPTA3vGOm9sAxUj5HZVcie6rsTGSXCtAe6omJ8g0/XLl38
 y+e47hD0H/UFqLS+XmFG5rWqkFmj/fFm1Fh4ulBk64BCQgjLiSM4t9Ft6bSWFZ+4l+JW
 oX0vFJRwyZAsT5N3QFzrbhUYrhfkXogLpxxRaShTupDgmlNCUx8RosEKU/049yK7QpJR
 gW0/1zQPftNd/ysdT5/HvzA1ZekY0bavd6fNaDm10nGtQb9rM+680EIrTVji/ZAqnFrR
 1BetKZD/lBuzsh63dEcO1oN3tMg8ujeDqo2pIE+Q6sQ2qeU5aEpuKM3UdRn1K3bvteck
 DQ6A==
X-Forwarded-Encrypted: i=1;
 AL+hErFssQVJwSrSDyxVocrcMYZGLUKrQOxm2J8kAPsTAd93gqPdBQjSULOekFb0Whqe9f3obLqPO1E=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGXiFJQAucAhIOs2czZA7ayBuOPYir/8H+suqgENKM7f/aZr+d6
 iAp27oaKmhaTptEUTpe6nuWnWR47DmEpdaNYI4NxzlG+DktORNLR57KnzI6lNGlKmEI=
X-Gm-Gg: AZFdTZdQCLjAM/0aD/LgeLjHWhoMZVpXDC4TjagLkpT7SQ59D4HsISXotIoBaZ+EDf1
 qRMIVxFUtu0YvzH1D+32VF0/QGsI/NaxF0mWk/dNo4Kgt3OVl6Y+dBPxyH3W4yk5dLVcCxGweZP
 Jw6/pDYUlQkfsbxDAKHzYvK6kIZIRBolTW4CIP44tXTLSm89Kt7WAoPUzY6hvEjXLskmt9wxoIi
 iiRFuaZO6A+SKXfYnsUbSCWWA/i4dO+ZeAqzYVKxDu5r9nSmo8zSCNuz/P4lVZwaW2xuKYTunuo
 0f+bMk4QYE+JDF4nFqOFqcfRPX66JIrsUUziZF1bn4oWzWkrVW5v7WCNiXnnjbVJ6Otme1mIR6J
 /ebgqa96TuWsOCYu7hAYWwsqqG551l0reM4ViTnNT5JgU5eE8e4i+oZZ5fFaIVT7iH7ccwYhjlv
 PAVc2XiEXKLGnnE0e466n25c+g2udlQv1d0b2MhEyowqM3Q+ZbzJek1r4l2gTMNsgfVsoSJpEC4
 aacSzYV567OK0bvyVkTYakPZwpb/xJq03pTNeKFkGAXkSM/LmRWC7zV9OiJfg+BSDiYlIdwfeRn
 IX7HSt3j9jrWPDL/7L1xx10aRpDg4CKERc4Lapiv6x6RUuDJ8FRbcYmDQ6Z2CFs+lC2M/gunmgR
 4rrAMHQZPlZtvNrywE1YR35eUOtH5m5vyQ7G99CZDDIXeutcGcwOHsSwf/Q4Rvzv9JQ7GueFUWp
 FXOpRSelX4czuoEb4d2W6pGICTZiSM3Ha1EIE5sFdyK6ZdEl2Uj7jbLKtLlH3Qy00ZPYq5GTN15
 w==
X-Received: by 2002:a05:6870:e088:b0:451:ca58:626e with SMTP id
 586e51a60fabf-51114adeb7amr339646fac.8.1797616599667; 
 Fri, 18 Dec 2026 09:56:39 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa180basm11159640fac.4.2026.12.18.09.56.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 09:56:39 -0800 (PST)
Date: Fri, 18 Dec 2026 11:56:35 -0600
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
Subject: Re: [PATCH 04/16] arm: add the DSP Group DVF99
Message-ID: <20261218175635.GP3263933@bill-the-cat>
References: <20261218132859.1113365-1-john@phrozen.org>
 <20261218132859.1113365-5-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="0fk2ZEVi8thLs1vS"
Content-Disposition: inline
In-Reply-To: <20261218132859.1113365-5-john@phrozen.org>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--0fk2ZEVi8thLs1vS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 02:28:47PM +0100, John Crispin wrote:

> The DVF99 is an ARM926EJ-S SoC of DSP Group for IP phones and
> analogue telephone adapters. Its mask ROM loads a first stage of at
> most 16 KiB from its boot device or from the UART to the on-chip
> RAM.
>=20
> Add the architecture symbol with the options that every DVF99 board
> needs, the CPU information and the memory setup from the device
> tree.
>=20
> U-Boot proper skips lowlevel_init(): the SPL sets up the clocks and
> the SDRAM. The SPL skips the CP15 setup too, because it calls
> functions of the mask ROM and must keep the state that the ROM left.
>=20
> Signed-off-by: John Crispin <john@phrozen.org>
[snip]
> +ARM DSP GROUP DVF99
> +M:	John Crispin <john@phrozen.org>
> +S:	Maintained
> +F:	arch/arm/mach-dvf99/

This directory is caught by the N that follows.

> +F:	doc/device-tree-bindings/*/dspg,*
> +F:	drivers/serial/serial_dspg.c
> +F:	include/dspg_image.h
> +F:	include/dt-bindings/*/dspg,*
> +F:	tools/dspgimage.c
> +N:	dvf99

--=20
Tom

--0fk2ZEVi8thLs1vS
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayVz0gAKCRAr4qD1Cr/k
Ci8bAQCs2yL3s2jDzgl5GZggJD6eaJaqGu1s3Qa/vMoTpW8B4gEAq3MgjCoLxKJY
DdsHX2Ql8DNbSJANKfSq07eccbUPbwc=
=Zv1u
-----END PGP SIGNATURE-----

--0fk2ZEVi8thLs1vS--
