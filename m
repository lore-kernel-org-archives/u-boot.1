Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CF5606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 18:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FWDqBUGK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMJ1YfQb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8EFE280DB8;
	Tue,  8 Dec 2026 18:09:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yFnCKGxtj_tq; Tue,  8 Dec 2026 18:09:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F062480D84
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796753395;
	b=JDdCra8tAXYE8E//14E/l2xWg/2NA/HcsswRAq9zK0xfbDiOSAUd2ydHmjxoW6ZFOar6
	 eDg/RUOQ1861dwKI7tC9woSrt2XI59cAkbUtlAlKXCzc2dWwotRbx4xUQNdjN2J2fvebZ
	 RY/2G/uR23q7CSFu9Hjy9bnzGNGhwjKySFqnDc/E0ihYRTbwXW4vuH0F2WvZpzcAfSv9s
	 2V103z4O2F/aCPHXIyVqzAfyniR+WdKGb5yzEk++3tZNHB8e7vaLZNkQig2URPL1ydtCQ
	 +ywItMUuwJIncdRitimsZSW5Db+tCkAZrMyXwYNxVW461EHj9Owins3/0t0ZUVL3k3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796753395;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=u13ccmb8jz/AGknpwvYfDzgGLhbxsNYdku2ySGvnaH4=;
	b=UaIpEbVNRz3GD8YTBpsJKW0+CQYyQNtJGYlq3kup0HWaZKHXBtWdEmpGYnSzcwNGpBg+
	 BwsFrWTTKsnkSh9InU+uwF/3z3khYA7M7hgIj1HjXJ9CT/ZLujAMFY4lqtcsEYyzRANiP
	 rvdXjbUYif0uqfQLS/I5al/7mP5YhNwZunp9Wn+sxU40cLkmbsFCMEb1OTfZN4qiSDft1
	 xESr0kAJL6VzXtb0gckCJixY/GSpm1Kk8r4Iy/qDgq/g1noh1R1h7l/ZRbH6OvPdfpIlM
	 C14CAqzguBocHu8E3UDjH3PWy/On0dxC6riduSd52gMHaJHkoNxlEpxqkObO8GdV+8A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMJ1YfQb;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796753395;
	bh=u13ccmb8jz/AGknpwvYfDzgGLhbxsNYdku2ySGvnaH4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FWDqBUGKuQRNrzo/0l644lLcqbwn/hD/R8DwmIVvFsjJPMJ02ybjNe+v1m4DPmOlf
	 l0xkr1h6m3oi2WCaMeFSKifgYeBou+cG/GcBINIxvbihdLCZdJ6KaGtCGTklFg6ZIc
	 dsHY+SdhlXW9Z5JTBitbrThUW6NpWoq02K+hxODfq1HUNpc2kOaofL8OU2Rb+FUeTD
	 /OJHHV7rha/DquLO8UTKSgcl3L/rp93EmJmCb/+y0wFuGkNodf2rGN3iDMww2+QOrr
	 bCQQevYdoEOjrAfI6WaAAC7B/2z0CKDaHOocXVDLaa6QB7DHe2smBgTY7Z21TNPkW4
	 YVr12FJJ8atKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F062480D84;
	Tue,  8 Dec 2026 18:09:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3294D25C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:09:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1832F80D84
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:09:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1V3lrAtwmSvE for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 18:09:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 90BB480C9A
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=conor@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=LMJ1YfQb
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 90BB480C9A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:09:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BA09C41FBF;
 Tue,  8 Dec 2026 18:09:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 078F21F0092B;
 Tue,  8 Dec 2026 18:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796753391;
 bh=u13ccmb8jz/AGknpwvYfDzgGLhbxsNYdku2ySGvnaH4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=LMJ1YfQbs0IjHvzccZ/GXn6ZSXLDcrMDHNwZBcJ0DZeJua4RZjmicQol6ju3Elq4w
 isEG92bLDSmMPZp2qJnb0kLs/4zavONu8GwK2oXqoWnFyYKg2LptMancwDqe1aYDCz
 HnZj4emy7+fE0K7lbLD+AD6zbzKKLThMq1I9zvRk+QNEPdfxGFUQiXP/iLWPSh10zy
 9YPihhZWw+bng/jPLZ5/E2gcskQFyUU79xoFSgg4wfQ0jTHqBZiIR9ZdOAC7Oq5IDQ
 2RAWs0AOaKdlXqWzXtToulCbju/mw6Z95fhjilbMZ/QKmo/1BltKNztkrydLzFY+9y
 x/zvgRSe8YYDg==
Date: Tue, 8 Dec 2026 18:09:48 +0000
From: Conor Dooley <conor@kernel.org>
To: Jamie Gibbons <jamie.gibbons@microchip.com>
Cc: u-boot@lists.u-boot-project.org, Conor Dooley <conor.dooley@microchip.com>,
 Valentina Fernandez Alanis <valentina.fernandezalanis@microchip.com>,
 Tom Rini <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Yao Zi <me@ziyao.cc>
Subject: Re: [PATCH 6/6] configs: microchip_mpfs_generic: enable MMC I/O
 voltage switching and UHS support
Message-ID: <20261208-vertebrae-overpass-d47d2695d4d1@spud>
References: <20261207102247.66878-1-jamie.gibbons@microchip.com>
 <20261207102247.66878-7-jamie.gibbons@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="IN/RH9m7yzkem6AG"
Content-Disposition: inline
In-Reply-To: <20261207102247.66878-7-jamie.gibbons@microchip.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--IN/RH9m7yzkem6AG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>

--IN/RH9m7yzkem6AG
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhH6wAKCRB4tDGHoIJi
0p1YAPkBXAgEazatsIlLqHKZW4qNptw48W4ebTFXCtOt0lw74AEA4/nrMsos6MUD
NwgsBVquQ4Oqr8hKeoxlvvLcL4ojuAA=
=ZJa5
-----END PGP SIGNATURE-----

--IN/RH9m7yzkem6AG--
