Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9769C606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 18:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E/bYcPWb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAmqyeY3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 676E4605DB;
	Tue,  8 Dec 2026 18:08:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5kFoZBs-RURj; Tue,  8 Dec 2026 18:08:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AF7CB606D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796753317;
	b=MsdoU/Jz8mojojBg0hgrd9BJKl+Nr+GI/vq1uaJ2ZQsGL+3lQdFACCCmeEDta1G0tB25
	 CF3PIawO6ckRCIo4JoIvU3+BDc5MvzGQFhVkRztTfR3czWhWC+47nwDBWfmCS9HJ6IZTR
	 IOcKThoFzkRUZ9bVi+GgGRYY39MgHLJ9hH+pzMv1pOcX/nlgXmgtQP0IBaGDNmOOzVBbe
	 5cT44ISm4xSd7xxqZ/I1Zczzv9teIo6pOEDu863cWKtPYdfMOKOaS2YxZ8Z91zzV5ZBBp
	 e/AA/JAX5iD2H7PfVqRaUuycP44CHOBNHn1LJ7YKJh/gMJEN1vWWfKRVFixey5kx/4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796753317;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=D8QG0bB3HhLddsW23KnCvMu4g1vW0JmvUa4sUR+3sUM=;
	b=HYcyPCtPHVz7SySJ2zZxEd5fsw68QNrSy2ry1ZGw8aaVHG8Md9cfyN04repnStd9Oo4j
	 jA6kKg6h2kGpZJhlijoM8i2uCvuSQaFEdTENSMZYfssNrLpO4hMTY1dFlYQRBL8u481Kc
	 uRCQoDuRvKNYviIoFVNR1Vmdx9s9jqBSqCJV3EzAI5Q/up5E1WNjiAYYuPFaq6Vt//AWR
	 zUA0LS+jdRUdyYBmTaCRITz38V67+oEYaF0x9zUWYEC8T3bXrPLWLqP0KpPtqsymWOHuN
	 apwyMbSZp9U/yr+JDWxaBwJ3Wi4l5FYQi5h1j51gy17KcwOrndJ3OVMklocQ/WUyHZQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796753317;
	bh=D8QG0bB3HhLddsW23KnCvMu4g1vW0JmvUa4sUR+3sUM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E/bYcPWbkdxXIKaJXe8hUUCjgnH15nuaaRlnQ5mkVFeH9PVI2fJwGQucEqLe/8DOV
	 Ia7qr7sdKmEHrRjO/vQphVgMT0Mjp5T75ovLvY2Oy63EumxYSjgYDaNwSyu+u6UkMa
	 nxnGKXNwN50Qd6Gg52N2MzNmSz7XOLlX9mdRuKbsU0YONyobssddVBEvDVUlUrY5fG
	 jX4b9Xr/WhGfbv9sdwHFo32fPfdiBkpuzX6mq9esrqXcGgkqruDTCh8vWkYcgYkW2w
	 qvwZu7ISf8o8bsaoVVLALcM0Cpz+/CpeZO8rVDz8wkai/FyJlTTg753Wbm1JFJRu2k
	 qxQt3eKsKLmNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF7CB606D9;
	Tue,  8 Dec 2026 18:08:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 879FE2FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:08:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 79CAB80AE3
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:08:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5RfZSZYNxelp for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 18:08:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E0ACC80A9A
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=conor@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=HAmqyeY3
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E0ACC80A9A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:08:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B50DE402CB;
 Tue,  8 Dec 2026 18:08:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96C51F00A06;
 Tue,  8 Dec 2026 18:08:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796753314;
 bh=D8QG0bB3HhLddsW23KnCvMu4g1vW0JmvUa4sUR+3sUM=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=HAmqyeY3DOwQqHIA8OIKA4brIjQcinoE/ZduU7eRZeRDhwuD+G71KbHNtA+JMYQuG
 nOO5S0I1z5WepPn16NygnW9iuZYWbSzHPYVELNNBURPIDX2qRKyj0xQNFXvpbqIIAU
 q6N7bqkeXqOYJ2TzuJ7sRSUndDhDoXsKIyNjabPjajrJNSbHXMO6OmeHj0bkwL+LbT
 rAagFdmMZASGseHByZDuZ8f3OSxynhJfZLyz3oCMAbkq63LC2J/k3k+N2FmbQN9WuM
 CZ7zdqBhkF/3PjQYcpeuGJKg0ZmV0+LbUCBdtAtV0BtoXaWGB8MWcSkLEhEmeAZkO2
 X5gpi4Zp4tCxw==
Date: Tue, 8 Dec 2026 18:08:30 +0000
From: Conor Dooley <conor@kernel.org>
To: Jamie Gibbons <jamie.gibbons@microchip.com>
Cc: u-boot@lists.u-boot-project.org, Conor Dooley <conor.dooley@microchip.com>,
 Valentina Fernandez Alanis <valentina.fernandezalanis@microchip.com>,
 Tom Rini <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Yao Zi <me@ziyao.cc>
Subject: Re: [PATCH 5/6] configs: microchip_mpfs_generic: remove RNG configs
Message-ID: <20261208-swell-backed-718bd31fc044@spud>
References: <20261207102247.66878-1-jamie.gibbons@microchip.com>
 <20261207102247.66878-6-jamie.gibbons@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="ctDCSby27Orvgt3Y"
Content-Disposition: inline
In-Reply-To: <20261207102247.66878-6-jamie.gibbons@microchip.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--ctDCSby27Orvgt3Y
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 10:22:46AM +0000, Jamie Gibbons wrote:
> RNG is now enabled in the MPFS CPU kconfig. Remove redunant RNG related
> configs.
>=20
> Signed-off-by: Jamie Gibbons <jamie.gibbons@microchip.com>
> Signed-off-by: Conor Dooley <conor.dooley@microchip.com>

Same here. I guess this comes from me applying it to our tree, but you
gotta drop them when going upstream.

Otherwise,
Acked-by: Conor Dooley <conor.dooley@microchip.com>

Cheers,
Conor.

> ---
>  configs/microchip_mpfs_generic_defconfig | 3 ---
>  1 file changed, 3 deletions(-)
>=20
> diff --git a/configs/microchip_mpfs_generic_defconfig b/configs/microchip=
_mpfs_generic_defconfig
> index 0a91dee022d..b39a7e2d7b6 100644
> --- a/configs/microchip_mpfs_generic_defconfig
> +++ b/configs/microchip_mpfs_generic_defconfig
> @@ -20,7 +20,6 @@ CONFIG_SYS_PBSIZE=3D282
>  CONFIG_DISPLAY_CPUINFO=3Dy
>  CONFIG_DISPLAY_BOARDINFO=3Dy
>  CONFIG_SYS_PROMPT=3D"RISC-V # "
> -CONFIG_CMD_RNG=3Dy
>  CONFIG_OF_UPSTREAM=3Dy
>  CONFIG_OF_BOARD=3Dy
>  CONFIG_OF_LIST=3D"microchip/mpfs-icicle-kit microchip/mpfs-sev-kit"
> @@ -29,6 +28,4 @@ CONFIG_ENV_OVERWRITE_ETHADDR_ONCE=3Dy
>  CONFIG_ENV_RELOC_GD_ENV_ADDR=3Dy
>  CONFIG_BOOTP_SEND_HOSTNAME=3Dy
>  CONFIG_DM_MTD=3Dy
> -CONFIG_DM_RNG=3Dy
> -CONFIG_RNG_MPFS=3Dy
>  CONFIG_SYSRESET=3Dy
> --=20
> 2.43.0
>=20

--ctDCSby27Orvgt3Y
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhHngAKCRB4tDGHoIJi
0vVTAQDuHTAslJAcwolYomr6W3ae3cmSvrDy8YT6qJnQbSWL4AEAzA26bV9+eMW2
Eh1dn+VYNm3v6/l+LtHE+iOPIPkTIQk=
=+074
-----END PGP SIGNATURE-----

--ctDCSby27Orvgt3Y--
