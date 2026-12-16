Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAAA606A687
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 16:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=S03E/kOj;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ReH3hxy9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 97C5B60B3A;
	Wed, 16 Dec 2026 16:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zcXy8X7FUD7w; Wed, 16 Dec 2026 16:57:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DE71760AF5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797440243;
	b=aEdCQmuWlquykt3PIkt8rcEetY1giG86kJGtp5qo56ZLiMxmsl8NeGNLkXTkgZIh1lXU
	 RaH2WKGHjHRN4jUgzRTQFHiiV7cWe+PiW8yOsb1qhH30mMSdW6UCjwce52OixnuBPt0xN
	 q01pZtC33Gq0/2+NGivCqz4lB8kXEMOAggv8aIog9lvVfT+LwR7RdYszJ2E70Hl6QSXMu
	 uphcgcha+O+nD7LnfB8Itiwl21SoNyg44FsPRoWMeRGnyTibqT5MA/rVOg5DNQBBTen1S
	 T5xGM+JT4G3JCZHXkfK4hrjrj4w39S2Ws0A8XvHaUl0srtDBaa2PLQ8BPJiqVJNmNWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797440243;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=k+SbBKffJiL+kjMJLgNEkeUjYoyclnJ7hV1mylQ/JWc=;
	b=UcpJIp7O3kUuJPU5Lr6EJyRXBMkcoOYpFA31LjrDlPJMpK6QTRUWZ7sF642dZHoEd1JJ
	 9RxwwiNhcUr2m+IAhZex34+OPFWm4pfqtWaE54WwV6Ux6zVqmjvZ8T47u7m2Y5LkXp9Dh
	 ejLzOzb0wIkREfJdGL/5RV90oX2l1373WBcSg3y0fx5cKqlJpq3L1o9XkXfIZ9we/fYyv
	 lhSvHseRnAUZWXBasYH7biM9mfnZtmklEPM8vucvtAk+OBcgiwrq3dcjby9VHbLAjn7Io
	 w2imI+dELClyoRIZD32aAbRbbIwIrsZFJdZjEmmeEtH85O6IHG+TRRbWSGGh9uBB53A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797440243;
	bh=k+SbBKffJiL+kjMJLgNEkeUjYoyclnJ7hV1mylQ/JWc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=S03E/kOjqH137uiDBN73igHPqNd+9wk/YFDZjkYIyL+/dBpp59H8nTRe04QJzH95J
	 XpmVwdJGcHVIhBfmzI0COiXuw62gxQ9rAQwwZ6WAHzUcrKXYe8Ys20CQqEoygfrifC
	 yUxySUcfCLMF8P3KG++RjYx9gbzmAK8JWfx3cWVCQhUxp05iESaAyYdYWglPhorEeI
	 Ydt5E/lXEYvuaUHouzYWIv2ZZpSazAxEtH33v+xjNh3q9ojM+FzQoOVW+nzD7zF9Di
	 vkkArmlzDyL+tDit3uh66orGI090aIyWPQRkjFjbmFXvfEA5cxCSZgI8M/Ju9rzIZE
	 dtkiaFAmbr7eg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DE71760AF5;
	Wed, 16 Dec 2026 16:57:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 441A02FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:57:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 34FAA4065A
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:57:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d7_VxbaJizIf for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 16:57:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 86D4D40150
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=ReH3hxy9
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 86D4D40150
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:57:20 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-70b875f6f13so1341153eaf.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797440239; x=1798045039;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=k+SbBKffJiL+kjMJLgNEkeUjYoyclnJ7hV1mylQ/JWc=;
 b=ReH3hxy9uxlPTWjURiFk7zmhOXDYIvWry+Dx7fL1PEZKW6/0s09jQi1RVLO6hOst0n
 FUdf2+dIt8fMKf1mFwTA0SHnnHnjsaG5ZrkKAvW+b8YKN++sjrd0ABSwPHJXQk72s/KY
 caMf9uiNrx9hZeTzygemDBbGHcOFN15GaqRFo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797440239; x=1798045039;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=k+SbBKffJiL+kjMJLgNEkeUjYoyclnJ7hV1mylQ/JWc=;
 b=ItwQnrhWDUy0YCjBzfZoGyCfJqF2kRD8J1WZgjdfjrgwVUBlDxiGjlOPmrNnfsUOPW
 h5Lcj8ipIlZGYgewg+l933c74iPFr0w2Fg8y3RyaGNp4DSZniFx8tinEqojx/QPBjzvk
 YWEfr6f8x9EG1sYMCFG3qRN+cgwMXJCkPJxRLtDc0U2OGe5V2a5feOVOlk52suaTt51K
 0dhNsDYY+KnYEBrya0OHZodHY9YfczI2eqsb5gQboL+KTwFzbrm6TT2sjvvsJWOStb/Z
 d23zO+s774vVsDCMHZZQM8Pxkl1vHNuDeFt5zSpmrehyLDB1jJi5ZWAdUMwSsNgCMDpk
 LtqQ==
X-Gm-Message-State: AB4q+uH9n+9Q07xmuZVEv5TL6ddVBtMlCjj03/2qO+RJHhvrbdcKsG/t
 G+33gmk7BOPprF6GdKkZ9iKdjGxuwz45ddGW+UonqHrNbEay4PDLFB7i/U87gDV9xhA=
X-Gm-Gg: AZFdTZcjwlxTrqbladnG3TFF857WMXyHBPwmY2oG6L1qGiADfhygDhRuM5/OByLDgaP
 U9ztQ4hJBe6jc2NJjR9iCHbNMTP/627aoP6Kp6vnOJU+Q1dA7SFvhmCx5nVMBZHHVZ9jHkAkWqX
 EUHu+707r18x/hHzfuTppUBw+xMT0mxzYX+KrbM2vBFTfHuMORMGgY9drgWNJeoM1YolL+yjT+l
 VkIDjukGbBCUcqnWEPgeq2pau5DPReiGCWNSrwwYPvGicS2zNzhIGpP6selFATb7APJP4h0HVvA
 fsW0+fsrhQH4YIvAUWlS4OaCAfrV1+BCLlk441MmaylkDchiwmkyC5hLpcG83V7EFUbTdIB4qhe
 VjiJb9hinP+6J1xo0Yqf1bqJ1z5sDR5K8+ir8GHzLewawx573naZzt2KtfC5pGL085G/uocG2p5
 IsrDe7IKlr4YHKKXyejt5wodg5PyOGfxdb6tgKrOV+Lz5sJ8YqiJmT3ztbjN2eWHYOdR/Iz6Imx
 rCTlomx/HMSFbCMSmA6yY1BduP1336Lv5g/IGct5jSuJCGx4Oc7cSdLuEB2TovStn4oQZ9T4Stc
 QuFXzqHh1XwGbF9pP555y3O4/bzvS3gBGMZzbey/gI/jeIJ7nA2SX6OgS2JT541Zg6mkVEkAjC0
 uuyHdAd76zIH1GF5VL30nc1tGRevxKgBKDktpJnIXxGRJtsOWks5fbjrE30OibSJIb9eA6uW+uG
 NAb8DmLcopB4LjXoiNZhResm9fz9ZwssHIK1JwEuqkx+dHT/FtbL+xhHN0TS0jxPypgvrd5PUSA
 A==
X-Received: by 2002:a05:6820:55da:20b0:71b:e2fe:5af3 with SMTP id
 006d021491bc7-71f6e4f7c74mr1944124eaf.66.1797440239222; 
 Wed, 16 Dec 2026 08:57:19 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa3ea9a8sm5624915eaf.14.2026.12.16.08.57.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:57:18 -0800 (PST)
Date: Wed, 16 Dec 2026 10:57:17 -0600
From: Tom Rini <trini@konsulko.com>
To: Behzat Erte <berte@netbsd.org>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH RFC 1/6] fs: ffs: Add read support for BSD FFS
Message-ID: <20261216165717.GZ3263933@bill-the-cat>
References: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
 <20261213-bsd-ffs-v1-1-13c5c8d1240c@netbsd.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="ojidNCz2oTaf+0eX"
Content-Disposition: inline
In-Reply-To: <20261213-bsd-ffs-v1-1-13c5c8d1240c@netbsd.org>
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


--ojidNCz2oTaf+0eX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 10:23:36PM +0100, Behzat Erte wrote:

> Load kernels and EFI loaders directly from NetBSD FFS and FreeBSD
> UFS partitions so boot files need not be copied to a separate volume.
> Use the superblock magic to select the inode layout and byte order.
>=20
> This revisits the NetBSD u-boot-ffs project discussed on port-arm
> on 23 February 2018 (msg004650).
>=20
> Signed-off-by: Behzat Erte <berte@netbsd.org>
[snip]
> +#define UFS1_MAGIC	0x011954
> +#define UFS2_MAGIC	0x19540119
> +#define UFS2EA_MAGIC	0x19012038
> +#define UFS_ROOT_INO	2
> +#define UFS_NDIRECT	12
> +#define UFS_NINDIRECT	3
> +#define UFS_DIRBLKSIZ	512
> +#define UFS_PATH_MAX	1024
> +#define UFS_MAXSYMLINKS	8
> +#define UFS_IO_BUFSIZE	65536
> +#define UFS_FLAGS_UPDATED 0x80

It's good to document magic numbers, and so:

[snip]
> +		mount.inode_size =3D mount.v2 ? 256 : 128;
> +		mount.ptr_size =3D mount.v2 ? 8 : 4;

There's a few more places in the code where there's numbers that should
be defined, or if they're a size, SZ_... used instead.

--=20
Tom

--ojidNCz2oTaf+0eX
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayLC7AAKCRAr4qD1Cr/k
CsuwAP0WZU44qTipbXrjPxfmv+bBtJ2XLkE/HhZhhgkj/UwerwD8CRkhyjuUvbtp
9ERI2ZGZMqDl1fndtsaIgSh4NevCQgE=
=m3KY
-----END PGP SIGNATURE-----

--ojidNCz2oTaf+0eX--
