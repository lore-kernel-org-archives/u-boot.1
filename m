Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13029606A685
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 16:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sTpXJyFb;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=pZ54KGdI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D5FF760AFC;
	Wed, 16 Dec 2026 16:57:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zed8DkHErmwH; Wed, 16 Dec 2026 16:57:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 23E8660AE5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797440236;
	b=LigouFHyAEpoPvTbeTsRNCl3X+SX0dGZWPWuVyc35qgZ3usNo7+p7ODSQqdCQ2brFVAu
	 g3z9X4lZR2ah31vTA32xrtWApQn41wjGjQCdnyVlRp/4TFU3+Ev61bl1R6xAxx+P5Z6Tw
	 AGMfZIHKXsifh051w9tscyfnSj72cgj8pVMI4sMC4/bUhYLQyhBMS23pNP54CFI5W8g4Y
	 UnzS9rFqY+sKQr/+c35/gz4GA6xowf2D7zABf1pYVzjUprCmuKD/RF/bJ5i4lj9QDgeIl
	 hHN4gJpKZmtsYsRS9iQyk/97DL0V1uoCTwQOH6mZSICUzACybNM1S2CAc+l6Dx4IV/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797440236;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=+e4OM0Y97+sU+d60Ib4vzn7VQtMZpFZgAYlue21qnfs=;
	b=nFWY/UMxt8DQsf5ngyzzJArtZjEYsEtGcqLhk4ffcFK2/PNhx25q3qHyVjAHolUkWjdR
	 Gcm9mGwk/W4qTf64s+6QgoX10p4g4X8W0pJb5TPBg71Lkhs/Ms09QJXwM2sVsEleswGjv
	 QOfbiCCsoV++aSTP1Z0YYFNALqgTKcOd12qgNDTEZVI5/ZrSmDXNwOFr/9lL//von7nnZ
	 aO9i8W/BsDRCeAQNsELlT2gDx/le+JCkmOSThN4BpCojXm33yhxMQ1GJjLX8Oc6y/dGvk
	 u4QbF5xwxn8izKrN5IjbnacvsoGvkejybyog2HamSFVglrvuZMACpumtgJFPb/6Gqcw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797440236;
	bh=+e4OM0Y97+sU+d60Ib4vzn7VQtMZpFZgAYlue21qnfs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sTpXJyFbI4RKxlAPTGPo94em1BSmLbP1uq+onPWf8xcgVL4l5qEvH8/fVRb+7h0OE
	 wkVOZjvK4S/Ia2aK0Z05lGdTrMwWJQapGcSgbjPYy72b+vy7suQMbDqPFVaB8+hiqr
	 6hXbqiwsWVZJtQFnxeQDGQqK+ISqatk4IXLqC3ba9iB7FsMeGvQljAg9r1CdU5JbC+
	 oXd5GsPz+o/Sl+pEesm+++kxXg55YAHUZhp7ccZxdJYFtiZUIEu0Wd1kmsTPT2aR07
	 6BByuN+Gq8JNj5K8DFssz5GNu+ZXdVlFOFK9SBIdRrOFSOHL8M7PffarPoZHB3RK66
	 ZMprf/C+rCS2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 23E8660AE5;
	Wed, 16 Dec 2026 16:57:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1382225C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:57:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EA0FF4065A
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:57:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z9SveuUoP_eb for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 16:57:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1888640150
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=pZ54KGdI
Received: from mail-ot1-x335.google.com (mail-ot1-x335.google.com
 [IPv6:2607:f8b0:4864:20::335])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1888640150
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:57:13 +0000 (UTC)
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-8652e4a214bso220739a34.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797440232; x=1798045032;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+e4OM0Y97+sU+d60Ib4vzn7VQtMZpFZgAYlue21qnfs=;
 b=pZ54KGdIywQnHSuV4CwMRuGNrhtEIGLof9jsqfM06nDIQRihPxXteJsWqEErqWKmPe
 NM9ZwYHx3UKq2WHzK2d9NF3T4RMm/Sb97568T1Gu4e4jDCKahMxONPf1h3Gqgs6fNFGz
 +CvzdZCHatD4M05Xw9SrnCsZ0CbLx4aedj+fA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797440232; x=1798045032;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+e4OM0Y97+sU+d60Ib4vzn7VQtMZpFZgAYlue21qnfs=;
 b=Q5kpjoIlQ3WwDh/Z5YNubVNj7r73ephLWvV2/JG0OqEQMF/OMje4eiRu35ms6g3M3j
 Ojx9hzbH+8MJN1QZ012/EPkwSrSaSTTg8+ytfSbq4lA/FSF6NFdnW6QP6XQoyCWCv7zZ
 FLWNa0bBoLd4k14KZcnWyf1b1r6TjPNx8ORBnP+fhBbbF85m7CJ+ddtjG3coXENCZlPM
 WyNGWC7t0puwQ8e1BT2Qmrh4iZtceNMG4y5j1yx300/fT2r4svQDW5HpYA6tUjZSaKEj
 cqDRaqTOVq8u5lzgBt3IShZQvDaDxZVR5+uhrLr+PA9FVw2W0UGVGghgUghmj0eAVIlW
 SEJg==
X-Gm-Message-State: AB4q+uFWjngHMjr3DyDyaCet6eK1BPY51Tkfk5E94JTnJ6m1i8wr9Pr8
 1Jl/wUFi4xuI7iG+/Z5DxNwUjul6FdLkPvsmt7A/+7JG9shgsKapDCV8OnOtGEpZiQBc8jIfTtv
 LDmpe1qDHXGFD
X-Gm-Gg: AZFdTZd5AxhD2XKpzHm5B65yup/BvO1g9juFw1BSXWHz9XEFpVGUBVm20SPAi8rRAy0
 QXfwbeNkcoMcQwlxH2JYDc2GeqbsAJR1zxOf1lRZua+oFEtvm4wPSMWeNWzvtC0zd2uoqRBrtEO
 eGEtxOB2nIH22uEkwHMaGq2ZsdR/Tk7bVYZPccQyYOgFqHF81BK7DcjVBpPypd2QmsZaXbjm2CM
 0XrW9qpx5lFUK5dqkKibjcWYmlGKWy9D0euR+KLr+n/4B30CsIfOxKg6dOUe8lin3WWEXaQXhKz
 UPV1ubDjCIf/WqDT9vm0Yf5YUrVRV4Mm5eUdo7DH41GdNOXBsx0pkvTYS007tRn1Mu2NqNPB7Nv
 jcBezt46JfCfIMCErj0zfVs1kcYWUar4PMotaD4uG6jHOULDEkMGxPBwgWLqRbWmR0tdI2T5ncA
 DHDZjeBDDupa4TiR/lzrRf+fH2X4yLwDhSkKcV//G+lElxFVPgueMMijqhky7qGk6odKqcPfwYU
 mUNQD8Xzfoz5nCH+KUgZyT6w4VZgMPB3AQbZXXEXC78G0xJRu9AAw4etXxngvra2XyUZpwbYHZj
 2RjEtL9DFygOvOwacN80f6iz3AGhtiKLeTO/PFAB6WTSP4Sltrh2isZFlx6DTtQ4LE8p1n9iASt
 KBMr+0+658y0wyBGXfDW29Q7n6/Ojpo4vmFUY3Si62kp6k2eneIrqC3GXb4Rsgn49OGiGwjiBqj
 ROcPpj6DkBnM/R/u8mwG1/IvEFKmEdHHjbD4Cn9qtotwrZCSbOoHli
X-Received: by 2002:a05:6830:10c1:b0:864:46e2:1a3d with SMTP id
 46e09a7af769-86628255e19mr403469a34.26.1797440232525; 
 Wed, 16 Dec 2026 08:57:12 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961dd837sm5988987a34.19.2026.12.16.08.57.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:57:12 -0800 (PST)
Date: Wed, 16 Dec 2026 10:57:10 -0600
From: Tom Rini <trini@konsulko.com>
To: Behzat Erte <berte@netbsd.org>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH RFC 0/6] Read and write BSD FFS filesystems
Message-ID: <20261216165710.GY3263933@bill-the-cat>
References: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="x8V0YmmZDCxe+Rid"
Content-Disposition: inline
In-Reply-To: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--x8V0YmmZDCxe+Rid
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 10:23:35PM +0100, Behzat Erte wrote:
>
> Hi everyone,
>=20
> I first posted an FFS patch to NetBSD port-arm in February 2018.
> Eight years later, I finally found time to revisit it and add write
> support.

I'm glad to see this kind of contribution, thanks for posting it.

> Patches 1-3 let U-Boot load files directly from NetBSD FFS and
> FreeBSD UFS partitions. Patches 4-6 add optional support for creating
> and updating regular files. The series applies to next. To test file
> positions above 4 GiB on ARMv7, please also apply the separate patch
> "fs: Keep 64-bit file positions and sizes on 32-bit targets".
>=20
> The sandbox tests use makefs for both byte orders. The CI image
> needs a rebuild to pick up makefs from the Dockerfile change.
>=20
> I tested an earlier version on an Orange Pi Zero. I loaded BOOTARM.EFI
> from the NetBSD root partition and ran 307 writes on each of three
> volumes (FFSv1, FFSv2 and FreeBSD UFS2 with SUJ). I also cut power
> once during a 32 MiB write to the SUJ volume. On a copy of the card,
> FreeBSD 14.4 recovered the first 2,228,224 bytes of the file. The
> existing test files retained their hashes.
>=20
> Would you keep the FFS commands alongside the generic commands?

Yes, this is reasonable.

> I'd also appreciate feedback on the SUJ handling and the order in
> which the driver releases fragments when a file grows.

I'm not sure anyone else is really in a position to provide feedback
here in the project, as that sounds like a FFS specific kind of
question. If you've covered it in tests, and the tests reliably work
that's a good starting point.

--=20
Tom

--x8V0YmmZDCxe+Rid
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayLC4gAKCRAr4qD1Cr/k
CtKHAP9R9cwEKN6MF0F2zDEjmYzXkjtS/H/JDy7vlnAb3rdB2wD7BV+hlmvDG36R
ZiK78lrWR+ljzAhEK2DNlnFtqEV2eQY=
=EGlE
-----END PGP SIGNATURE-----

--x8V0YmmZDCxe+Rid--
