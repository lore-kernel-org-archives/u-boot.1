Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E225606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 18:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jWGZFwT+;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=bBjr8Sg/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 238BA60D4B;
	Tue, 15 Dec 2026 18:31:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id znxnnqYiAwfB; Tue, 15 Dec 2026 18:31:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4F47760D77
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797359473;
	b=eqrGn2Hi8QWZinkaSgYwmnmcqEiX11Geg0wKvQEVudS4tO30F9GThzrrX9JMO6kuEQBO
	 f/RqpuPtnh79OLiiZ/ex0dCUA2jbaUKdTwK5ahs3TXFkillxcDjCiOJ/mQ9kE9PA1sDEH
	 kkMOZmwbKjoPK8bWWPpoKgdeEmECx+FnjKjFoyElK7BIw4fp2N55BspE4X1NpOKS6KKFk
	 OP0gTM8emcFoQNJHMEOvBtnPVDkymb1KsijS8vH4FmdMVqXkMwx6fit+7w0Z9cgz5PQzz
	 6ZRGaFiAyO2+cmO2xHUp97/ibHWB6Ju2DbUT8Y7YGZ+ZXux1Nh8Awh7A6mrjdtXHL7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797359473;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rL3VrzPyoA4gDFHVB+YJEI50x9UtP8k3si1WQ1ZJZts=;
	b=kSwCbLciCmpoJAXP1EhZRoIVTATzVZOw7QF2qNCPL+pQBp/5FVdrKYLudSr4JyTb0qhr
	 GW43jsy/NZu6yPxCIIOidvUe/xIfwWSJVJzEhOflYakhK+diHPudP7VwFtsA5OgKepeTr
	 ttv6h3VmbUBeibiNlu7E05HGx65Wu6BSd3GxChTRSXCeKK9qNfQUgf6Qr3OY8JpcrWr48
	 2+w5RnRo1K1NsAAx3unJeXap9AK8uiPBdPbReWETwZ/k8IDuhspGZo/93xlmm6GNIqlc1
	 PMwG/Qbuj8c6xkUxwu3TKKxRUlSqSqb94s3vQPZeKYXUXZAWJvmuriPGgHyaFzBmnzQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b="bBjr8Sg/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797359473;
	bh=rL3VrzPyoA4gDFHVB+YJEI50x9UtP8k3si1WQ1ZJZts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jWGZFwT+02Ziw5R7Nn/je4QuQS2Zp0Owzx3u4Y6sy5iUFR+761LKP90Dy5zDRlPAM
	 B/cYjiOlVTSryeRKo476nEBxLmtyabmVTX7xPGIkuLj/js30SsUS/PLnq8c8cSQ00s
	 XR/dpAL77L1APEQ5ChhNinengyADDwhKCVLrIh9KTcq2GwZevr1ghJVbgtFn/fRuh+
	 cb04oMuYd1Rw5pUtWQ82rQCmt40Xw8w4L3OWk6ERYLu+HRHUoCBnJ3RtWyWfO4r15Y
	 ZXeWPixI6jIOnSkmApUkolHnt/2H8fp6Jyuust/rrjwFQCvwBYEUkt8NOFmnhy2afl
	 8zeMzFkTrSusw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F47760D77;
	Tue, 15 Dec 2026 18:31:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 624ECD7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 18:31:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 486F660D77
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 18:31:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fFGhtm4ASbKP for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 18:31:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3EE6A60D70
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:32::7"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:32::7;
 helo=mail-oi2-x07.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=bBjr8Sg/
Received: from mail-oi2-x07.google.com (mail-oi2-x07.google.com
 [IPv6:2607:f8b0:4864:32::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3EE6A60D70
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 18:31:09 +0000 (UTC)
Received: by mail-oi2-x07.google.com with SMTP id
 5614622812f47-57cc80785e0so336138b6e.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797359468; x=1797964268;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rL3VrzPyoA4gDFHVB+YJEI50x9UtP8k3si1WQ1ZJZts=;
 b=bBjr8Sg/0Hdv93jRFMiLz/iPbnQKT4JeMud3UDcHEapyULEa5iYvvv+Zw8qacOOaqQ
 lFWxIOERHVG00AAjLcg6l7edxf0BW11dOwyR+XWbtz2MDnIsfMH+z4JSEcuQnKy8hUqp
 PoruoRehggl7IRmUjmx+WsG5AQjLbcPL3rca8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797359468; x=1797964268;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rL3VrzPyoA4gDFHVB+YJEI50x9UtP8k3si1WQ1ZJZts=;
 b=M/rS8kpLsVm9XnSGOHpTXJmCDO1L3lrT3RquljP0kTdL4IsBVX2ybrftf00FIfVeua
 r9ekdKvOWmhnGPLnuc1TYUcDoHpbTwjVCXuoINgQICyTPIurGSyI+hDe6LgOC8MD8WTg
 +F4Rmr9lpqqm1Q51s5ZWD+xtWNwm15meWfMBaK5ZMVdBGXFKLOP1hV3tt8x1JoXusyJX
 sJ0pHNaCfn9hRvV9UFuKDzvql4E1Cb4OhW5LXraAVDUOPwz4m6nq/aNziJo3ZJ1m9QKz
 NQfJHykRG3OWVW0kjkw3scWn4a8YgdkLttqk1S4NX8x0H9dg1hzzP85hcXll8JtfNrLD
 t1MA==
X-Gm-Message-State: AB4q+uFHjdVPH1vmacKm+t1SLR3B4CHbvFOSXHChnXUvyxNImmZt1zTw
 ZC/VlRzWOVx7yi1OnB0lXRsDxobfYx90ePBY1gFND9QiQ3tqC4obiad2ueoocJa7eUw=
X-Gm-Gg: AZFdTZc9uoP7lALq4UC4aYmTrVW0lPzhdo9H2D14GyTeCy9miZhTwbMXc6wFHc3pZKM
 rvLmL+F3UAEFkmDtBUmxSCyJXmUYqVwQVPgSBdzgeHVmaqflqzXewnxE3DgGIh3gDTEig4arn6U
 ue67um8s3Rewqdxw1cWkgjdA0QJZrpdo2e4oBWK/bKbcCVvmwapIpyM/Rq9bmfnwp9lH0S/nWDa
 xOnH7Xr7LckctlzLrLThIfP8MXJ5yPsqaUMv2ryW976IrtAvZ3IWywSdJI/l/V7UZeANFibdmSG
 Oj3xjHZHzz+D4jjvOc4IU4xNT2VKajHMV9++g+uUyHF0PPushpbt4ukcWxobh5JcQdDD+ehiLJT
 vl167soWqshYq6JwXy53s2SmctyBUZKnbL4AoKELaTH0WDVnUS7WBsotuaLdh3tvy467AkrwF3Q
 1faHyM0BnLKBhmjFiPs5ZpYOfUhwmPtfEprUPZTQwbnopamzNBkWpr+1d+uhMOckd8XsG6Gn/r4
 uIOiqx8PfAx6cYAcsBxLt376Rx1Crb+XvFSztKCDGz25kipBLpXSgLaOriOO0Aj3BLdtEz77nty
 MqeOtTX20umM1c51KKScaE0l3soIwgIcyhAuSCYdsJkzCn5RsKq829qYCNGxXkfxA+UpdG9dNM/
 pP6d0rhiay6jbwAroOSaG90dZ22yu6YHtEeNlKbDeBHCDF3f2ZfBQdlomNIft6LDrDK1GMq2SNO
 BS2LWvXFfyD0NUE4b1v7Y9NMgir71mPgI=
X-Received: by 2002:a05:6808:6d81:b0:57e:b862:3857 with SMTP id
 5614622812f47-581e586380bmr494282b6e.24.1797359468374; 
 Tue, 15 Dec 2026 10:31:08 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043d496c0sm1780394b6e.7.2026.12.15.10.31.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:31:07 -0800 (PST)
Date: Tue, 15 Dec 2026 12:31:05 -0600
From: Tom Rini <trini@konsulko.com>
To: Peter Robinson <pbrobinson@gmail.com>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v2] Makefile: Move PLATFORM_LIBS outside the the
 whole-archive region
Message-ID: <20261215183105.GA307974@bill-the-cat>
References: <20261123095029.3014205-1-pbrobinson@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="MDut/B0FwoUvqnMo"
Content-Disposition: inline
In-Reply-To: <20261123095029.3014205-1-pbrobinson@gmail.com>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--MDut/B0FwoUvqnMo
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 09:50:24AM +0000, Peter Robinson wrote:

> The LTO link passes $(PLATFORM_LIBS) (-lgcc) inside the --whole-archive
> region, forcing every libgcc.a member to be linked. On AArch64 this pulls
> in members needing libc symbols U-Boot lacks (__getauxval, abort, stderr),
> so the link fails, e.g. on p3450-0000. Place $(PLATFORM_LIBS) after
> --no-whole-archive, as the non-LTO link already does, on both the main
> Makefile and the XPL Makefile as they both exhibit the same issue.
>=20
> Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
> ---
>=20
> v2:
> - Also Update Makefile.xpl
>=20
>  Makefile             | 2 +-
>  scripts/Makefile.xpl | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)

This brings in a handful of failure to links, with the easiest to see
one being:
https://git.u-boot-project.org/u-boot/u-boot/-/jobs/177737

But the whole list is much larger and in=20
https://git.u-boot-project.org/u-boot/u-boot/-/jobs/177731

--=20
Tom

--MDut/B0FwoUvqnMo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayGHZQAKCRAr4qD1Cr/k
CswGAQCb1i8pEbLamW4/3Pdc+Q7mT7T2Nlbdp4zp46yF2ixdjAD/WgL9d3iZpgh6
BHQmMgyrNm/mz+Qhwqp0/SL+YPvdSQc=
=zpIj
-----END PGP SIGNATURE-----

--MDut/B0FwoUvqnMo--
