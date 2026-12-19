Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265A4606A32D
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 00:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iXoIhjdq;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ZXFJ0bs3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89B006101B;
	Sat, 19 Dec 2026 00:06:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q4sbccVXf2RN; Sat, 19 Dec 2026 00:06:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CDED760FF5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797638805;
	b=qnTHn4jKUW3Qv1+EXcGR5hJm25G5/F0ShyShM1YoqzqbFYT6+IQx9GULGnIhgflosBj1
	 Jrqb+B7fsw1cLaYVw5qS6W7To8wb4zGfNBFT1m8l8gZbw+d4MQNWrsv/hfMOGEu3fxS2F
	 4v09ulKJNH3iUQ6itn1b39cfzhqQ1QnBIYgGlP7iIyjeWn5x+UKNkPbFLT83zZZCmucT7
	 p5QF9kFAgrIpFYWzHEMQn7sDCEsuyzTRHj+k6hMDM1U7eNlr7vMQdfripY/ntendEEPaf
	 h26cI7eOSyin+dSGxRqLzuJq3PUS2ccPh2ltoupRnkpeYVViUjPmeQLNj50IXMNWVpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797638805;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=hLiYH8x7JNtYYPeSheCbSZuMcup6+6ZTBgqSzS8yTgQ=;
	b=T8F4xhvmtug1UrOIGg2m753FMNyMwsODNgP4HPTRYjNuwjk1h95OsKajOpCidQYtI+ja
	 Y/IWXDW2nY9YvCRiPiB0hvSU1a49Mrk1M303PiiTgJeoKs/xNBEVLA6pDSuAGBEtIFlRH
	 na/rXIbKCBS7AGttN2BYhxc1QSo89jGqZ592NVvjaWK9urcvw8BjSuTrodo5LZCytOseQ
	 d0YlESxPP8NFBRcON6D6mDzYaP4U31f4qvL+985cF/wefr9IoTPx0BYAW4FdKPgQuC7/b
	 LMBVzU3NyV5eFDtHONRfrA9VyKJ1htEpipWV8gxW/s0AiIY1rVINbI4K28QwqOTm1hg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ZXFJ0bs3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797638804;
	bh=hLiYH8x7JNtYYPeSheCbSZuMcup6+6ZTBgqSzS8yTgQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iXoIhjdqX3KeWBIcg/vGPjI+fgfg/i2rc9q01ZSuqy1RSDCfz+4KogcmzmCX9OZ5o
	 7pr2NX2KHD2wh+3IxV4NJSAFj0AQIkW7TpX3b4JKjKZ5GS1SjY1l1eTCRlf/b6M4yY
	 ReDpfxU647BMFmfqJm2RuNLo1nA4oew///s2NTzg46URq11VCtLdPZfjdA3GNcPNxl
	 LpRqHu51nDBp40/flUNx5LTJmcbUokMyjuMM98sD8Q9iHbzLR5IAoupVxpe2Hxmxgz
	 JboMe4IBwXuEtMAS23+hCqqLIzSyvSjZX4qv/DHRa0mJJqCu6D4Dg9DKETWvIj+S5P
	 /2Pb1kirTCOqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CDED760FF5;
	Sat, 19 Dec 2026 00:06:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C1E38364
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:06:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A824060FF5
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:06:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tpXpyOA-aDt6 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 00:06:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CBBC960AC8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22e; helo=mail-oi1-x22e.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=ZXFJ0bs3
Received: from mail-oi1-x22e.google.com (mail-oi1-x22e.google.com
 [IPv6:2607:f8b0:4864:20::22e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CBBC960AC8
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:06:42 +0000 (UTC)
Received: by mail-oi1-x22e.google.com with SMTP id
 5614622812f47-58420540a10so491856b6e.3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797638801; x=1798243601;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hLiYH8x7JNtYYPeSheCbSZuMcup6+6ZTBgqSzS8yTgQ=;
 b=ZXFJ0bs3w79szcFzWMgp/UgfBytAJL0gQZD7NFbYaGlFMFSdqfdnh0OkpRgpNRQDDl
 1m4ELRQXgvw/NnxZhz72ckMRApdwOoffQa9zoeMfcA0K8FRNmF6vjfCDzRkrN0P7P6tV
 0S88y1xfxgFwpwT/gFhZB2UwDt/p4Ur4Sy3mQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797638801; x=1798243601;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hLiYH8x7JNtYYPeSheCbSZuMcup6+6ZTBgqSzS8yTgQ=;
 b=QUCEJ+kfGk/zV3oN1+l9Qhrr03xd0hQK6VTUx8CdRFvEtDvwjqGEuEU0yooC0w9L4z
 hyp5zaCiolI2S2e0mqHJ7H0WV0VElJaDy5mdmkolDHWVWWPUv1N5u/wRTZQTazfqlrQq
 dNCrlanE3I0CgiSbbp4hEICB27pBpHDfEVZxYq5StrPkvvxRJ71xU3aTRg4niH8RJL/W
 LpxMpThwTHHZCXk9dfB59SdodvDos139W0hxtAubxHJl2H0TDbDJwdh7i8Hj+bKONuhn
 08Sbo5aWt8YjG/+qU9mNYlON4XZ66PREA4irz2Ct6xC95QHCY60TqVkLnKwVIp8aE1Gd
 Bp8g==
X-Gm-Message-State: AB4q+uGdIaK8dBKBSMuTBQHUayzInqY0Wm4FErJKIVqDDlyE/B2F6kSK
 M+nQADMZ+tbJmSZGVs8b/MSWpUygmCL300ihIFUYpGvK+UAj8zficCKKrnIFdFBxoeQ=
X-Gm-Gg: AZFdTZdmR8w962bg3M9TZ7JkZDfWd6jPzUJgZ3CizII4dMLOJVjoE10qz68oBZDOFwC
 0rusYYOA/QfQdovvRpGxwHPEa1Mw7xfMY9Id30ERQkLIq5COcQlHjJBucQxKNwN1VXptVzHpXFZ
 VCdKC1YZSOh1ig0v48yiWG0gHySkKm27L3juMtOis5z7UqrdG5OV6kW3M7cQvc4U8fXVL4+mAU7
 ni+HN+oNXcNyxAqLUu98CEvHfJCwgAttjLguSPgszSg59KxrtFi8eqND0yk/96R6Vmm153tU+ye
 MO2LdGwdaUr0aYs29DNbmqt7TQV5HDd8BvScz40gYXu5H9aHGCdEShLDQmHjRgHRyRi/YAXaWcI
 8YU+vwTo6wOeLeC9v4NsF8NTDO6lilQvCM5CtBCqa/kJbw9ljXJeqE+YRdbdGvQxjqjv6XzSfWY
 dlkyLj1Q0ocR4NpSwyQd6NYsvV/0FrQhyCqQW8llvSoJ0PmjXsZs20Y4VsiBDTUmW5C4N3JJNsd
 QDwuFSFo1wxio1lbLWBRdDAntr5B8XZLndAcXlzODZXnHvsv1TFDe5idPhTfQ7I/kyamr3e3rdt
 2h/P2MUK9YfNbRNzBgfVgYitD8wz3ZQU4e+rXkCVAmIwK2BMlp6XZWVUaD88b/Wmm5kbLMWuiKn
 FJsNLTg835DYxGfwH7Vy52e0x2Bqn27wjSi/z1mj1htMmXGx4Z0PEEEubOIUuoFFnpBBoEGoBSW
 P3KRyOyoK18q7z+HHuJsYc4tSbsjJ6EptWxg+DZYyCppObleLRv+C3SbeNYRxA3hZ8rNhTY5+SG
 g==
X-Received: by 2002:a05:6808:3c47:b0:4f5:4eb5:1cd3 with SMTP id
 5614622812f47-58542e18906mr257084b6e.61.1797638801385; 
 Fri, 18 Dec 2026 16:06:41 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58562d3f3ecsm32324b6e.2.2026.12.18.16.06.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 16:06:40 -0800 (PST)
Date: Fri, 18 Dec 2026 18:06:38 -0600
From: Tom Rini <trini@konsulko.com>
To: Ferass El Hafidi <funderscore@nura.eco>
Cc: u-boot@lists.u-boot-project.org, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Alexey Charkov <alchark@flipper.net>,
 Casey Connolly <casey.connolly@linaro.org>,
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>,
 =?iso-8859-1?Q?J=F6rg?= Sommer <joerg@jo-so.de>,
 Johan Jonker <jbx6244@gmail.com>, Denis Mukhin <dmukhin@ford.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Subject: Re: [PATCH v2] block: add legacy block support for XPL
Message-ID: <20261219000638.GA1927641@bill-the-cat>
References: <20261128-legacy-block-tpl-v2-1-e8afd56d6aa7@nura.eco>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="GddtM/bMyhLbcP4C"
Content-Disposition: inline
In-Reply-To: <20261128-legacy-block-tpl-v2-1-e8afd56d6aa7@nura.eco>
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


--GddtM/bMyhLbcP4C
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 08:52:22PM +0000, Ferass El Hafidi wrote:
> Legacy block support is only selectable for SPL. However it is
> useful in TPL/VPL too, where the full block driver (with DM and whatnot)
> may not fit.
> Add a TPL_LEGACY_BLOCK kconfig option to enable legacy block support in
> TPL. Note that it is hidden in menuconfig (just like the SPL variant).
> Also do the same for VPL.
>=20
> Reviewed-by: Tom Rini <trini@konsulko.com>
> Signed-off-by: Ferass El Hafidi <funderscore@nura.eco>
> ---
> As I've been working on some TPL support for Amlogic I noticed that I
> could not choose the legacy block driver (while I could choose it for SPL=
).
> Given we only have 44K available, DM is a tight fit there so I'd rather n=
ot
> enable it where possible to save space.
>=20
> Adding the ability to select the legacy block driver in TPL seemed like
> a good option for the same reasons it is already available for SPL
> builds. And indeed it works just fine there too.

Unfortunately this leads to sandbox_vpl not linking, so the logic isn't
quite right.

--=20
Tom

--GddtM/bMyhLbcP4C
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayXKigAKCRAr4qD1Cr/k
Ck4wAQCeGQYc5FunyFD7aN2aDoQMgw2xbCfhze40os858dm1tgD+IF803oogcCBP
xYDoPjlSHk8VdASVo4wrOjXPqt6Ymwk=
=COIF
-----END PGP SIGNATURE-----

--GddtM/bMyhLbcP4C--
