Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9866606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 20:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JUaMto0t;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=bmqS7jSd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA27160AB0;
	Wed, 23 Dec 2026 20:57:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3z4qo_lsymse; Wed, 23 Dec 2026 20:57:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DA675606FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798059435;
	b=I9W97QcEyRYtmvoD57BYPmf6kwXYsOcNXbBC/bSaOrnLBekDbo4VqhthGKzZcTO/W6W/
	 iHw6PHUUtbGkL1qPB4fs5n4aINxz7IewaFJ0OZgME+/FEEG3sZb64YOaUVHvXfx02xb2v
	 7jb5OQiJmNev1DD+ycU/y6SDztrN9zR02hc2bHketTeNFj54PfVxc7MKTiDRxpX1TAnPU
	 Csqq+CKcWVi9bav/CBWu4wirCg8OBbYgFMBOZnv1z3ihfhzaq9QQWteEkahhBHoAbXAB+
	 ljzV8WvvEW3MfdCFmVbnu+jnIjbt6sWonPhsOlUB2nt9978iE8zRdpVH/mIxztm+4ig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798059435;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Mylt4TWjvbthWbF5R72xKfkk0X7+mOJ3u8/h8yH5G0g=;
	b=Ues56AIgT8Js0qi4a0/+PPNGGLARGqqR503EBkThq+HGmrEKPKE9cCp2qMiyxtBreoRZ
	 k1kqii7WLzgszQMp/rAdJf7XQeFGUxL+DtppddgI4gUcdhH/i5YLmCU+9Gkky6RKv3xod
	 O/OVKhYaNq0+g2V6rR7e+Muo73otPdhDd9eLq3Jp3riP0/sx96OfULaqOK/Eg1uNsd3iH
	 chSG6tCXMpdMjNiuJUJKxhwH2prtie2JLHutl+V4wUJm1KF6GoJQA5qb4Qa5WS9vZZxcT
	 5L5BVtX00Qm0VwJfarKt2MnWVcjTtytmHRQARZ5vJbi51VPS8VUG6Zr+b1a9ks36Ofg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=bmqS7jSd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798059435;
	bh=Mylt4TWjvbthWbF5R72xKfkk0X7+mOJ3u8/h8yH5G0g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JUaMto0tLHv3PFjCzYj0XXJhXRINBpg4Ll2OEnMz53Bz5ZEZOzmC/n0lZLsysgOQ6
	 5OPYwA9LbK+4RmkjJjpEGspnAr6nL9ETiz4X5l3pNw1SUWsLLmXr6De+BHeD/MZIU3
	 EcSPUKTZYkVoDTdYPdJqNISRV0l7njj+uut2ID53zmOuyfXFLUVQGsJXvhnYzvMtuB
	 tW42h07Wke1upeN1IsF5reL6IPkW4AW8v7iFgPKz1VrES2TVG8txjDHM5pId8N8eH3
	 lo46g2uXxQXT0Y1Lt7v6Xyg89iRa7zqIi9CoOzsxBVowCAWHA3e4ib6OqKFcpXbRPa
	 Eg9dT/15vUmEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA675606FD;
	Wed, 23 Dec 2026 20:57:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A785322D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 20:57:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8D0EF606FD
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 20:57:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yHkGTCgbVYpt for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 20:57:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8CD40606F5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=bmqS7jSd
Received: from mail-ot1-x335.google.com (mail-ot1-x335.google.com
 [IPv6:2607:f8b0:4864:20::335])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8CD40606F5
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 20:57:12 +0000 (UTC)
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-8665dbe1d36so1400324a34.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 12:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798059431; x=1798664231;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Mylt4TWjvbthWbF5R72xKfkk0X7+mOJ3u8/h8yH5G0g=;
 b=bmqS7jSdrbK/7kn9Rkejaoh+7e727mIt6Hy+84QkSrGjzCPSdLF3J2U/vvG2dkb3O2
 ZpO5SJEmTXPGmSTJXovznXa/abfAWlSROplC3djv6BUDxjrt1CbrR7xajdcknn9zHHyp
 dtJSmBXWBLrD9KYDuyKW0Ky4bKnRo2bRIs7Jc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798059431; x=1798664231;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Mylt4TWjvbthWbF5R72xKfkk0X7+mOJ3u8/h8yH5G0g=;
 b=00QkfDYCYXMdc+CuaZJHLQoVpsDml0U6V/Qu0kGxEAY1QE5YVRbHsTImwYP+KoONSr
 QvngYBzAA4PoaKSfNcJVTivsyIicT7E7j7vgCwgEbO+N3HmK2TdZ9VuKjYJEU+GoOtla
 PmJxYkVogBxuNN6MJpIigCh7TeobKErEax4/LmiqXU3QgJVcCqIieL4D5dGgXevqD5BZ
 5qPgFs4TzDb36q73VfHGIIVPJf/B5CTROTEbf+0h3Zx+0hTJZzZojEnyO0X5lV9aua4h
 QNOuITlk4juoAzMaahJooj+ERaj/WvSTdbNxU3J07wPhSXr094t9CGjaflEWDv3nrpC2
 1JTQ==
X-Gm-Message-State: AB4q+uFxqjynSMNUnJ224R4330Yi58rLHX5w5sNiYehNjyIJyGf8XRrr
 614y7cWdodF5QKgQyLKFVY3ZOSETMz2qyzEb9je5WiGpw0vMWWK+TJehAFRkJvqEFD8=
X-Gm-Gg: AZFdTZf3Bn8z/d+TUYRh4DmyTm+hwZ6T3dTcTKIVPuKxub2vM4mHzXJNYcBnZkwHHoa
 VdBpIM7GlfehwecOCHmAc1f+qLcZpVhUjSGY9gvQDDZRlogPFMBaraYRQpe2ToGKGlDVozKyZRz
 rgwQ5gg4wHC1fWt4rAqFULB1jb2OoRcNiw/iYiiSRVy9UpPG70H30arBSkeXTtjHFf3Bth8xeDb
 NjdVq5hVfUkCfK27M8P8SAkAsCwJLDvKoXX2EpnzNvGe1BKbR1UqD3fhbA4XS6M10i5NVCziKEL
 zlza6It9hTAAbdLr/S69g+g36mjSReuQoY3EMdeXlqqCYBm27WsrmvHc5CEGXcFAsjOdrGAPzBE
 j/weqRGjxub4LNf9nyzhgaxJDQc2Jk3dWfLWTZtnWj/d4B3p4Er/rNRzAvkLbmsOWXFZ/nxaPO7
 8JfGYZNm0/qlOYmY9iBKQkRct2fDiMcEgJqeguNao1aq5BkdeYjB4REXGmzY3EwCjxzJlHaHtWr
 nzY/f1HoC7lEmTLonoOa4rhH72EAWiRsb11aT1URZuCyFOj5u6FxnRUQiIZjqJvb1VUjU8P53GG
 ZoSvpUr3YtJulPX5s/7enV4hHWlZPUuK/kw3LLMJStga6mpJUntfomUSr2xTOe/pSDTQNcyGjI3
 1ZFMW/QfxYFfwgxJjc+fzLthkB351AsSXI9kdwLDl5F3tLhyI17uI2aOa78XjwOVVXlxQqv93sR
 CmK2xx/6oytOSGzUW+4AwrXSje1MYv2SKAd/60KBT0VQx5Ck30H7Xp
X-Received: by 2002:a05:6830:c:b0:866:8449:8175 with SMTP id
 46e09a7af769-8668449847amr4567037a34.27.1798059431310; 
 Wed, 23 Dec 2026 12:57:11 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8665512736dsm13402927a34.22.2026.12.23.12.57.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 12:57:10 -0800 (PST)
Date: Wed, 23 Dec 2026 14:57:08 -0600
From: Tom Rini <trini@konsulko.com>
To: Pranav Tilak <pranav.vinaytilak@amd.com>
Cc: u-boot@lists.u-boot-project.org, michal.simek@amd.com, git@amd.com,
 padmarao.begari@amd.com, Randolph Sapp <rs@ti.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 David Lechner <dlechner@baylibre.com>, Jonas Karlman <jonas@kwiboo.se>,
 Svyatoslav Ryhel <clamor95@gmail.com>
Subject: Re: [PATCH] boot: image-fdt: Skip FDT regions that are already
 reserved
Message-ID: <20261223205708.GA1601131@bill-the-cat>
References: <20261207043253.254780-1-pranav.vinaytilak@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="L4SDmnn5SghvdlTP"
Content-Disposition: inline
In-Reply-To: <20261207043253.254780-1-pranav.vinaytilak@amd.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--L4SDmnn5SghvdlTP
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 10:02:31AM +0530, Pranav Tilak wrote:

> lmb_init() already reserves the memory regions described by the control
> FDT. When booti or bootm is invoked with $fdtcontroladdr, the same FDT
> is processed again and its regions are reserved a second time. This
> causes lmb_alloc_mem() to return -EEXIST, and an error is printed for
> every region.
>=20
> Add lmb_is_range_fully_reserved(), which returns true when one
> reserved region covers the whole range and has exactly the given
> flags, and use it to skip a region that is already reserved.
> A different FDT still replaces the previous reservations, while
> genuine reservation conflicts continue to be reported as errors.
>=20
> Fixes: 623f6c5b6ab7 ("boot: image-fdt: free old dtb reservations")
> Signed-off-by: Pranav Tilak <pranav.vinaytilak@amd.com>

Solving the problem like this leads to test failures which also need to
be addressed:
https://git.u-boot-project.org/u-boot/u-boot/-/jobs/185407

--=20
Tom

--L4SDmnn5SghvdlTP
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayw1oQAKCRAr4qD1Cr/k
CvKQAP9LpFswBDTtwnUMMzIkPOESUhA36J7W2CZ/3SjBdiWgJwD/UT4wMFdSl3Aw
zYMOXXsGrL/2ocp+OVzbbsPDjJD7TgM=
=BYML
-----END PGP SIGNATURE-----

--L4SDmnn5SghvdlTP--
