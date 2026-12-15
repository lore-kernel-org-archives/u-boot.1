Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51614606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 20:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vEM7OTdP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1ADA860DAD;
	Tue, 15 Dec 2026 20:08:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id znlpt0QdC54a; Tue, 15 Dec 2026 20:08:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C823360D95
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797365324;
	b=e8Kp/IFat5+lJ7056IZcnh3s+Fi4dRCob70k70QtEsJCR+OGAn5r8DhQt7WkIBBVDQ49
	 7jvZDRZQUPjaeXUwe0dqBeFWrscF80yUSuxlJrnHPBxknePRDgj8ZF9rUC3BYV9osAx+N
	 k2ZDE0nwf3pG7NwXiRY/BbSRH6nLiSKS1BUT/qcz3jnCVQjXrj6+4J5r8vtNudgSm6HsT
	 jteh4vPo/3PrME4UgaSQrdSgO+WeKAxfAffE2i4tpGwTpgNmontwDjFZxFtYb0c6385jM
	 z2lvKg9lJNl+2BA5EPcyYs0PWO/YZL+nP71p6yaL1hLuHw7toK2pdeONlJUuYmEaf5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797365324;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ch+QeotXttaz/FWDnLy7krebAVpqI+q+3rJKYEm8SHc=;
	b=qLoZNdMqQAH+Xl6WeHE8hOWnUwEzIZmTO6mLXpnqIeG1uRxmY20sinG53ecBxRk1oRXT
	 0GYq/fBpRi5h9RXhrG3aUMy3lHKUBh1jJxIR3yPRKhjL39Izc00Efk/BTO0X4WRMTiofW
	 cTQiSW4ghf21ywdUw9yJ44uNlbYBymsrHZu4N2HXl4BsogEew3XrSg9A/kFCvlAy0vomU
	 6Ffv3nppc5L7Xrw9zxN+Zp72KTP3GtoCs2KWSRkCUXBFrjG54lBbY6k4X3em3Kl9av5SW
	 27Jtm51CPxUbkYX+4Edf9bCR5joQRiU8byGHux3DjWbC5CG1bNG6x/8DHLcNls+8xbw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=sys-base.io;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797365323;
	bh=Ch+QeotXttaz/FWDnLy7krebAVpqI+q+3rJKYEm8SHc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vEM7OTdPqUt9oZMUbz+dyvuDs/bOSxvlJX9JmXkyyYF5G2rYRfBwhypEfO+RIuax5
	 R9FA+Clyi/QZX95PIch6+s9R0VPagCYA3fFlNwROT2qeJHvn7cJ+zy75b+/LDFULZh
	 tnI+P/cRxvgFomLuFrNSxsT4q/M9j35lXhSnm6jXlmoTxJySTPW9SpdKLqYd+GZDhY
	 MqB/pYQho8Iokq3sGzyVfm9zo24Ykb5Rj17ygiUvq1PRLzPi41W/nXuBjAmHpxCf5y
	 EF4lp7YLGdVnsEmCI+hyTp1Cp8ghpK0fbs+Us/i11pCPMn/UHPFpbt+GFmcSLKmT1f
	 9UdpZVKFWDNBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C823360D95;
	Tue, 15 Dec 2026 20:08:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id ACBD51A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 20:08:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AA36F60D95
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 20:08:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZIQJC8V_H-0n for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 20:08:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C75A960D94
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.233.101.22
X-Greylist: delayed 591 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 15 Dec 2026 20:08:40 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=sys-base.io
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.233.101.22;
 helo=leonov.paulk.fr; envelope-from=paulk@sys-base.io; receiver=<UNKNOWN> 
Received: from leonov.paulk.fr (leonov.paulk.fr [185.233.101.22])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C75A960D94
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 20:08:40 +0000 (UTC)
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
 by leonov.paulk.fr (Postfix) with ESMTPS id 766D33700F75
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:58:37 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
 id 8EF8CB8DE19; Tue, 15 Dec 2026 19:58:35 +0000 (UTC)
Received: from shepard (unknown [192.168.1.1])
 by laika.paulk.fr (Postfix) with ESMTPSA id 153B0B8DDE6;
 Tue, 15 Dec 2026 19:58:34 +0000 (UTC)
Date: Tue, 15 Dec 2026 20:58:31 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Quentin Schulz <foss+uboot@0leil.net>
Cc: Philippe Reynes <philippe.reynes@softathome.com>,
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>,
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>,
 Enric Balletbo i Serra <eballetb@redhat.com>,
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 Marek Vasut <marex@nabladev.com>,
 =?utf-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: Re: [PATCH v3 1/5] lib: aes: remove unneeded OpenSSL engine header
 file include
Message-ID: <ayGb57nqoHgeaUyU@shepard>
References: <20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de>
 <20261210-openssl-no-engine-v3-1-8c7778864ed3@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="ExFhG2pc+UmrDkXl"
Content-Disposition: inline
In-Reply-To: <20261210-openssl-no-engine-v3-1-8c7778864ed3@cherry.de>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--ExFhG2pc+UmrDkXl
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Quentin,

Thanks for looking at this, it was indeed breaking my build!

On Thu 10 Dec 26, 22:54, Quentin Schulz wrote:
> From: Quentin Schulz <quentin.schulz@cherry.de>
>=20
> Nothing in this file makes use of OpenSSL engines, so this header is
> unnecessary and confusing.
>=20
> I'm assuming at some point, OpenSSL will remove this header file
> (OpenSSL 4.x doesn't support engines anymore but still has a stub header
> file), so anticipate potential breakage by removing this line.
>=20
> No intended change in behavior.
>=20
> Fixes: 7298e422504e ("mkimage: fit: add support to encrypt image with aes=
")
> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>

The approach of just disabling engines when not supported sounds very
reasonable to just fix the build issue while the Provider API series is
still in progress.

Reviewed-by: Paul Kocialkowski <paulk@sys-base.io>
Tested-by: Paul Kocialkowski <paulk@sys-base.io>

All the best,

Paul

> ---
>  lib/aes/aes-encrypt.c | 1 -
>  1 file changed, 1 deletion(-)
>=20
> diff --git a/lib/aes/aes-encrypt.c b/lib/aes/aes-encrypt.c
> index def33a3b3248..1d3a74fd16d2 100644
> --- a/lib/aes/aes-encrypt.c
> +++ b/lib/aes/aes-encrypt.c
> @@ -16,7 +16,6 @@
>  #include <openssl/err.h>
>  #include <openssl/ssl.h>
>  #include <openssl/evp.h>
> -#include <openssl/engine.h>
>  #include <uboot_aes.h>
> =20
>  #if OPENSSL_VERSION_NUMBER >=3D 0x10000000L
>=20
> --=20
> 2.56.1
>=20

--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--ExFhG2pc+UmrDkXl
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmshm+cACgkQhP3B6o/u
lQyQ4w//dS1TNpjjZVG9r/Nfwk8DaR13XpnXDgmSE3XMwfVIDjFX9WWVV9lrnRIx
W4xWaOjdJEIPjUqXEjtsr/7N4eRhXkWA4LH9hRtEOcCYYsLGbEZSAuTahZL06TR9
T/OIgNFiAYeLXasNwmD5uHpasCyy74UWJjbcnMxRslJk4N1JBrZnd5VJNjSmgS4o
pdHiJwf4uqnGAXXc/K2LjrPVzgTpCCF1/Kss4gI1E6/I5JVVlUDoh9KveQLIms9j
BQ6RxG5dUD76tJhupWi+RBa703igCW1WwAVjiRIul3083clGGV6O3g/k/xbP30qU
ylIVDLP8Z05xv9eXujEi5im2qQhCNrWkoVBDMAq4R6K0taYF4UViHnVm4WdYS9qv
cE+44x9/GVEbyulqmrHKhNaZfltqXDiMcBtIkrGFnO7uw21tXuUCGPa8tmSE6erd
f9+OA4ZYQplDAb1mwlWJ7MNc8V5sWJd1+TI+Wk+IzV6LvWJm05qTjl6JXpvewlcl
Edp3rplt0oDvXvQVaBg6qSxEkZy9NcOU+0w7fwv+GGP9lAM0gk2FNNyEGZdzpkjY
VLNCgdCM4TfFXtmOL4+jq5V5mAp1GQo1ElKbEGOjfJt8mq3ImnUFs4ewvFF8bNa9
HwtQhHF5S7nevlFVwvBrE77hEC/JrduRUBPy+Eb3xozDk2Kb8fY=
=1JH7
-----END PGP SIGNATURE-----

--ExFhG2pc+UmrDkXl--
