Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56E4606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 18:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=STqqRw+V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/C/q/xX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9CEB180D81;
	Tue,  8 Dec 2026 18:06:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nF5ganxSEWvt; Tue,  8 Dec 2026 18:06:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0628880FA2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796753213;
	b=FJxUbQbrvCTUKUkWcNqMqWPdqNkf/+lCDaud1wdVOIZ+5Pblf7oO2FXY8PCKV5N5W8h3
	 z3qeqXncF56uO3PzMd6zH2s6OiJOgE1Txfe6xL0ryGIEu4sCYidoxpndwLnVTPULVKUcg
	 JY/uWsrMKn9UBqKTPJIf3W70Lsc8ZhqusWDQ3Emt6a2JRFzzxxjLbbIia/no92uVAN/Vn
	 ce0ZBumPkghxeAtKqize5YGLWQPxS2fxQujeP7WlHJPTv/qzC7SnImpeyjxsicBRT6piV
	 ZmCzI8IxbvekDwwC7VgYjhMOGMC5nMAHZzQkMfdOyP+H9TDISUDSu1L4gM/cjlVFIqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796753213;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7VY5uzVXcPDk30lQoj7Ki+LdR7dBet8fSqpgh1ncY0Q=;
	b=rMOrkMSa5kXoibuDKQKlYVu9IRrNBDR2r4KizbW0WEqSpDr8X4sOB0eGup9cpKeGQNvR
	 h5OM74XkGqXmj+F1qVVg/3u4T+1XNapB8C5ZvvcFTtldPlEkmQqqaw7IwJlNE2rIygT5m
	 1ddf85L7Y9x/jbhq7b3/yFqZ/zxEMoLlw2QOnD3RqeRlnwJQAcKhB/hJUmfHzzQsppOQi
	 6KOliQlsfQsN1GwI9CupommlljM1jZw4DkF3LHbeRL20fzU22hPtycgnrUN26Kjb/IuaU
	 195NB1mL3xm4zC7/3DDFNdyJCItg8Jc1ce+1RcKwZe3DScdBqJpYxnu6jR+ba0KxYzA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/C/q/xX";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796753213;
	bh=7VY5uzVXcPDk30lQoj7Ki+LdR7dBet8fSqpgh1ncY0Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=STqqRw+V7tnN36HV21OTkgVKUivAtFDygyO3yLrVOQzJ/Z6GUBQGYMzao2hpjcoxB
	 Q6Id+JOfy/Yxu/Kv54UTMWjsy9FvohUlkF+8FxA2yaHlIAkzRiAxED56Y6aX7DIuvh
	 o8d8qeykTqxnhqOFwJKtN3zY6zAxNCNtZnmfPEYwZmq/7sir+viCw1DOri4BTIK9iS
	 5k4i0eFS0N1lOUDuRwrWFvIXz4FmoGk52rg6sK1sbXgxVy/syC/XuFU0SINnstP0FI
	 zWLqdBQRNQReaJoBSc4GkJPrjY/prCXnxV78dUun8zWMsP5mXH2+cOAdUK4ziXnrJ7
	 7wQcuCbIA0cKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0628880FA2;
	Tue,  8 Dec 2026 18:06:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 30E261BF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:06:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 22CAB80FA2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:06:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sMRUwzxQi19b for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 18:06:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 77B3380D81
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=conor@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=h/C/q/xX
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 77B3380D81
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:06:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D49FC41568;
 Tue,  8 Dec 2026 18:06:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2979E1F00A1B;
 Tue,  8 Dec 2026 18:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796753210;
 bh=7VY5uzVXcPDk30lQoj7Ki+LdR7dBet8fSqpgh1ncY0Q=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=h/C/q/xXPhiRUrtHy6A11YYqWmS2FfIrpuDY4vRAaxeXcKHrLTsld4/FIaYnTlVSU
 ahjkEwozrx2nZwyOj/XwMce7QfzULNKPBlmct/g3sGz6XrK84Em+itXT1cDwq1szFW
 bv9zNIi+0Fh9tLrwcQFI9dgIbZqHVbQxef87+JWD3YOuzyFrQvwNKecIu/SdkRpMrg
 Hw5R62eUigZJjENl6iGVO60aMIDcMcj200eCsOh6hX5CMJBYuh+vrBL3KsBt2PwkJF
 hH04q4CKaELTsRODkTkfLs01T2RyLYHNP3GzA70agErslgybHJSe05EreYw8ZLS+je
 wqgNInG5zrzZA==
Date: Tue, 8 Dec 2026 18:06:47 +0000
From: Conor Dooley <conor@kernel.org>
To: Jamie Gibbons <jamie.gibbons@microchip.com>
Cc: u-boot@lists.u-boot-project.org, Conor Dooley <conor.dooley@microchip.com>,
 Valentina Fernandez Alanis <valentina.fernandezalanis@microchip.com>,
 Tom Rini <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Yao Zi <me@ziyao.cc>
Subject: Re: [PATCH 4/6] riscv: cpu: mpfs: enable MPFS RNG support
Message-ID: <20261208-unexposed-mammogram-c071aba1a0a7@spud>
References: <20261207102247.66878-1-jamie.gibbons@microchip.com>
 <20261207102247.66878-5-jamie.gibbons@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="I4sXNG2DfYKEnxn9"
Content-Disposition: inline
In-Reply-To: <20261207102247.66878-5-jamie.gibbons@microchip.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--I4sXNG2DfYKEnxn9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 10:22:45AM +0000, Jamie Gibbons wrote:
> The hardware RNG is a SoC-level feature shared by MPFS devices, rather
> than a board-specific option. Imply the MPFS RNG driver and driver-model
> infrastructure from the common MPFS CPU Kconfig so that all MPFS
> configurations enable support by default.
>=20
> Keeping this in the CPU Kconfig avoids duplicating the settings across
> individual MPFS defconfigs and ensures future MPFS boards inherit the
> support automatically.
>=20
> Signed-off-by: Jamie Gibbons <jamie.gibbons@microchip.com>

> Signed-off-by: Conor Dooley <conor.dooley@microchip.com>

This shouldn't be here btw.
w/ it dropped
Acked-by: Conor Dooley <conor.dooley@microchip.com>

> ---
>  arch/riscv/cpu/mpfs/Kconfig | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/arch/riscv/cpu/mpfs/Kconfig b/arch/riscv/cpu/mpfs/Kconfig
> index 8667ee6df64..2f1855019f3 100644
> --- a/arch/riscv/cpu/mpfs/Kconfig
> +++ b/arch/riscv/cpu/mpfs/Kconfig
> @@ -33,3 +33,5 @@ config MICROCHIP_MPFS
>  	imply MPFS_MBOX
>  	imply MISC
>  	imply MPFS_SYSCONTROLLER
> +	imply DM_RNG
> +	imply RNG_MPFS
> --=20
> 2.43.0
>=20

--I4sXNG2DfYKEnxn9
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhHNwAKCRB4tDGHoIJi
0lHmAQChLhng87aLS5MA42SweAYsNT4konUQ78B7rITvG26CfAD+L7uh+3uB8EU6
1kwTSkVS23gSeVyMamZ7Ac4kXb4I4gA=
=tuZ/
-----END PGP SIGNATURE-----

--I4sXNG2DfYKEnxn9--
