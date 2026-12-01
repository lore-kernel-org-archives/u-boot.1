Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A809A606A32D
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 15:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oKPFf2El;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=FvXTSQUf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 80B5C80D85;
	Tue,  1 Dec 2026 15:24:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n3iT79TS_epk; Tue,  1 Dec 2026 15:24:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 95EEE80CA2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796138670;
	b=l2RXawNurmYwCHGCIm35Py8ghoEy/r2SQY5GAnmNuJx38YlPnUeaTXquYUctZGhpp15m
	 bCNdITP7tehdoP6hrpSo6ab1cwF9CfbxzQ+6AoeXfmU7Qc0E0CzAD9uQC44OCisOWVgVa
	 QabC47/2WbAIlB0xVcOja/Vr7icUfo/fDqMt06dhy0D+6xa+8LsPQJhh9g0GCGknQyi81
	 uAPo3R1VzkMKyuA7yZNMuDD+nK2RCXC2IFtHKF9ubJTCMcxd6j7sE4M81IreoD/PBzN0n
	 G6UGGYz/qY5IHc3gGGAQQOwN3mH8FvhUQF6ixiul6wbJ6y0Z3W4g7VU1JFSmtxUZDcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138670;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=q3oBF37tIRUTRJJ5t23BcAMqyFSLNUmE9HwBO14YFOI=;
	b=ANESPe2jcOjH0idKZ9e+9WgPxgkiUalKts7WW/uCdrX5ikp24IeoV42epwS7vTc/HFhH
	 e5JruWmO9J7hK06xRIH+3NLIqP5SQwD/5bPL/kBJ1FRElFPmPRHzsTW/kA4LgdEnyN1Ni
	 dVLZAG1CeVyXbV1FTs8mHoaI/P5uB894t4kJGIHrHDwdT0btyORVox9ZeO4UEw4QRb7t5
	 3gA1k8/wrU/2cmuvMEVierbh0mqW5BEqTiEd0LXy0IKz1k23heEP59xV4SAPixqw1QR7u
	 MTQFwSC25cLiCDW0Dqy/eU0Cu780Drmp11mIGgCbTvy1rBPjo1PaXaCvSlt6bc9THrg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796138670;
	bh=q3oBF37tIRUTRJJ5t23BcAMqyFSLNUmE9HwBO14YFOI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oKPFf2El0ZeCHJ9TlBQSjqAyTpxzsFAWGGo+9XSphlKiJzOUSQ7/DLOTJuB7nRmUG
	 NOI7tPIzrP4u63yAORjxfIL8YOEpJ/BrtxpqwOB6oFfhj0ET/xtFdq8YzYo7Ff2IDm
	 NkiEa4YVtBr47GNO6uIJRz+OZYIgH1UpuijaSDZBGpJeMBZKVCL0D2ilwemVnBZ/nJ
	 bVtPViIE7tThAlsKw+2qR8Cr0pF0SKbQfuu/ShXMMdpIGg8cJpRSH2nr5JqQR+AV4k
	 7cRrRy1Zr6HWYmhFBr8surCF+zZmg1oCfqdXCid+gWyhLqN1KWLdOf+h1I5W9VVYT/
	 L3LCnLva3oblQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 95EEE80CA2;
	Tue,  1 Dec 2026 15:24:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E676C472
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:24:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CCD4B6081A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:24:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m755Xv2y7oWa for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 15:24:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 35DB26078E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=FvXTSQUf
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 35DB26078E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:24:26 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-71b0d330acfso8551047eaf.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 07:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796138666; x=1796743466;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=q3oBF37tIRUTRJJ5t23BcAMqyFSLNUmE9HwBO14YFOI=;
 b=FvXTSQUfvF/mc5LQCxZwue7bZm73EhKT7vSLQu1/AkgQ/Re6QTXAEJBcL57WMyG3vx
 TsXxhFfShumKCfCQL/JLhgL7RUM5EX1KqsVcabBKwBTRyXwUaeumEQdal3EBK367D2Y/
 2ishwgAd3lfJ21A1SLRTaQlfL/zjHmtBIavAk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138666; x=1796743466;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q3oBF37tIRUTRJJ5t23BcAMqyFSLNUmE9HwBO14YFOI=;
 b=XROhzYkQBZL5Khov0xeqo761CaCN2mwg3ZcPp1qtkp2y+mqFrGuRu55950fNqottfR
 Go5ph9pZfWCI7E+UUiiKmhgoTpxgt6sPjHDpXc3feX//BhN1qymN5fGQuOlyJ9R2QCCM
 8bIJYcvbBMXrf2YcaSs0vMyHpJwGDa5QYjgRJ4CDRpnjLryzeHvoceaxbFSQYn/bXHKH
 DicpZQKR++MSCmpXFAaZposzy4ndXc9zM41UzysLJVtTScLuwejlinXLYrN5ceoqotY2
 SI4H9dkWdI6+rsCJ2qdhCbmI0Fe9Gcss/TKiWSjSYKz7Q+TBloXzfHOGD31STlk7oQ2N
 EzUA==
X-Gm-Message-State: APuU4Z8rfjmB9B6nSAiU11Z6Q5w1jb72ytpOYybhLeuNbaXlniBE9vAd
 S1NQcgcwq6faOSyKe0JuarifbJVm2CCi45IK5prLjjw/2mSvDjdhsi5pHnoix/bvan0=
X-Gm-Gg: AZFdTZdjzGBspFNwNIOgpOK2VnOugm44sYfA8Fg49xB01nu958uA/yJSk34CyGmOO+d
 UDokCfqXeEgVeAi5SGsy1YatmiZyfr/4Jictr5kb0wL/jL1Ut3fano4EybJKrhYlZoaPdmMapFb
 pt+pJll1BLSy6iiTrf8JAaW+heDIH1+eLlAwdOMV0+CZljV77H75JF0pTH2iBvLtrHZ7ZgXQsXl
 xLnt8piAeMXM/CPHAiME4I/c01/PJvN88TUy6YwCxgJca93D/RTgX2WOnhr6CxghO/Mcjm6tjKP
 hxXJs8WW0m1EHS3BeYmYxQvVmzaP4w6uZhXIwlQd/WFU2+wUCdN9g8VrUT7DChVtJ1u1ihedGxa
 lDgVqbXJZ7KOxiIb6UZef5Ozr7BuUeY8a73gvVBbqDH9e0HbTYiQaLVXBzA4ZpCC8j/nvXMbe84
 FvU/sCwT9qf7tEC3gQVWzygVquFPffv+352p0lP2d7AwD+9jND2I+Bn/qgg8XST53lrOY58dWok
 d+NE8g5GrvTb13seg3ei8QLR8GfyA2CP6u1BSH6CTZiLIeO2W1ugMEOgkAEtgh5nrhrj8nzgaH5
 5ydkb4J5UYeMgich2vPNq47K8K6+7VbMoBYM/HD0DEAWZuWX6oWErkFfCd6bPuR+e6XKHYRP0an
 hfbrkNHmo4C66rZ1N7qbLVn1VhJRXooKlFfNKl9EodXWUs5LZtqctznUuSZIsT0C4Nozj230BP6
 NXly25JFAhg4TyUeKt3mJk3NjMhoYfZQ==
X-Received: by 2002:a05:6820:a097:b0:70d:9d05:de7 with SMTP id
 006d021491bc7-71b395c17cemr17926281eaf.33.1796138665683; 
 Tue, 01 Dec 2026 07:24:25 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b3806fc45sm24993964eaf.8.2026.12.01.07.24.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:24:24 -0800 (PST)
Date: Tue, 1 Dec 2026 09:24:22 -0600
From: Tom Rini <trini@konsulko.com>
To: Heiko Schocher <hs@nabladev.com>
Cc: U-Boot Mailing List <u-boot@lists.u-boot-project.org>,
 "Terry Zhou (Synaptics)" <terryzhou05@gmail.com>,
 Michal Simek <michal.simek@amd.com>
Subject: Re: Please pull u-boot-i2c
Message-ID: <20261201152422.GV3176972@bill-the-cat>
References: <2eaf99c4-2a71-ad07-7845-e1c223b7ac9e@nabladev.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="dQhlZnqSIR3FeQg1"
Content-Disposition: inline
In-Reply-To: <2eaf99c4-2a71-ad07-7845-e1c223b7ac9e@nabladev.com>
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--dQhlZnqSIR3FeQg1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026 at 05:27:03AM +0100, Heiko Schocher wrote:
> Hello Tom,
>=20
> please pull from:
>=20
> The following changes since commit 40bafcab3bea0511eb3925da2f0fdc1df9758e=
3d:
>=20
>   Azure: Move Qualcomm boards out of aarch64 catch all builds (2026-11-27=
 10:52:43 -0600)
>=20
> are available in the Git repository at:
>=20
>   https://git.u-boot-project.org/u-boot/custodians/hs/u-boot-i2c.git tags=
/i2c-updates-for-2027.01-rc4
>=20
> for you to fetch changes up to 999866bfa3868925334e97f1f811a5274bf17115:
>=20
>   i2c: designware: report aborted reads and writes (2026-12-01 05:20:53 +=
0100)
>=20
> ----------------------------------------------------------------
> i2c updates for 2027.01-rc4
>=20
> - i2c: mux: Inherit bus speed from parent when clock-frequency is missing
>   from Michal
>   fixes a mux channel probe silently lowering the upstream bus
>   speed to the default rate
>=20
> - i2c: designware: report aborted reads and writes from Terry
>   fixes an aborted write incorrectly returning success
>=20
> ----------------------------------------------------------------
> Michal Simek (1):
>       i2c: mux: Inherit bus speed from parent when clock-frequency is mis=
sing
>=20
> Terry Zhou (Synaptics) (1):
>       i2c: designware: report aborted reads and writes
>=20
>  drivers/i2c/designware_i2c.c       | 15 ++++++++++++++-
>  drivers/i2c/i2c-uclass.c           | 28 +++++++++++++++++++++++-----
>  drivers/i2c/muxes/i2c-mux-uclass.c |  9 +++++++++
>  3 files changed, 46 insertions(+), 6 deletions(-)
>=20
> To merge into your 'master' branch.
>=20
> Azure build is fine:
>=20
> https://dev.azure.com/hs0298/hs/_build/results?buildId=3D229&view=3Dresul=
ts

BTW, I've updated the gitlab setting for the i2c tree (you should do
this for your other trees), under Settings -> CICD so that the job
timeout is 4h, not 2h, so you can use the gitlab pipeline which is
quicker than Azure.

--=20
Tom

--dQhlZnqSIR3FeQg1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaw7mogAKCRAr4qD1Cr/k
CuojAP9aRYmskQWWBX8TEBYoLfysj5YHrR6eOt99xrAGOO9ooQD9G+BLv61qUSIi
Yr4LTAZA5o2xuIHK+UDUDWu9ruTVTgQ=
=nc6P
-----END PGP SIGNATURE-----

--dQhlZnqSIR3FeQg1--
