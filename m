Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B674606A332
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 19:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yrkfnZT/;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=YImpd6fO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0624481ED0;
	Fri,  4 Dec 2026 19:13:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LAFAXJjURrUj; Fri,  4 Dec 2026 19:12:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 07C6780F9F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796411579;
	b=mZKjEjUQ3ZW23ZoEwPLketYrE4SvB/NFObrBkmL0iDmHR9QKIGlw+2GQr8IrtDKAl1ez
	 NpVZlLOmM3fl0Q0o8281bJf3pVZ5Ra0vAaZhxiZGkzHr1mY5mUagu6FB/WOaYDvpD54Fp
	 0Vb487AQavjDV/tFnLdEchwUEyigKgQQnLiknEWveTqgnbovAgQYxwv1TDs7xYu99lgZG
	 M2lJwwRzxj7KC00o0UdMCYodkSL2zHit9XxeG7T7p1PjzgFSBELNFqJ9Trw/5gQMn2x3Z
	 HBmXBrp46wnmPnZSSEZkzdyPS7PEDy8CbMR50jBlip73vuOln1k1PJUTIo2cV8m3sQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796411579;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=L5utjiQ7GNIDMDPpoY8N45vLENl/Z+exsewCVri+8+I=;
	b=Jf8vyFNge4DBXLKF7+v243SBFnnKlfJYE7gJdAYoOqWasOIzqJ6qrQVFJ6Bc9a5j7PrH
	 cWV5b6QfGNAGJUCYmTZ/k+l97k1pR2eN36mqC5ia2JnW9VoQLzpVKKqJNfz27qreJZovY
	 LV4Vu+eap4L8jZna944e1v2goff6ZP4cVg15gYjauUUFbqXFeBWCQahstV1Gb0MSDVbcM
	 dQyX3n1BjD1V8guMML/vR0t5B89YaeSVruau/IgkaKIUHT4DV7BjOj4VEChOQOhXtYyGA
	 g0XgqBP8fwbuWdQ6wuILZL3TndAf8WfQYhrjsmdktoKHoXcWUGrT6R4NdUMHFNRh5Gw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796411579;
	bh=L5utjiQ7GNIDMDPpoY8N45vLENl/Z+exsewCVri+8+I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yrkfnZT/kvEku2DR3JTyHusws8VAVpBwcuOwJkpaIy7x9E9oBwfTEGJMMcMa1Edn9
	 iDF9TVjdW1KmoNQQibQyeQnNSDQZZPcUV9b6ZcdlBeA6u5U4qm0yP3yrP8buAp8e4O
	 YiV98G/TGSwQSA7wo7cvot1JrRHZMyUBLaGR/SW1WHk4xLxFh/xLLRmxq+o/KwCzpw
	 Az7ro4BxIiHkV2WWeFvtC79lAjJfoee/AAr2cJXj12JiV1l7GxZP5A8YkGCxohzl91
	 loShtbCW7Gbh8114akXTyq/Jyx3WCnkAGeezwiZpSOdqXkVM5o7YxdajcHv2ZB+dip
	 nAaZEAz/+V+5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 07C6780F9F;
	Fri,  4 Dec 2026 19:12:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A00A6784
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8614B40068
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QjfO_Ge3emon for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 19:12:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 77423400E9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:30::8"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:30::8;
 helo=mail-oa2-x08.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=YImpd6fO
Received: from mail-oa2-x08.google.com (mail-oa2-x08.google.com
 [IPv6:2607:f8b0:4864:30::8])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 77423400E9
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:50 +0000 (UTC)
Received: by mail-oa2-x08.google.com with SMTP id
 586e51a60fabf-48f1c6a7779so750666fac.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 11:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796411570; x=1797016370;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=L5utjiQ7GNIDMDPpoY8N45vLENl/Z+exsewCVri+8+I=;
 b=YImpd6fOmOCUN3azIPdp5kIerFn804nea68+Wljsv0+jSGZ5mMGoXTfwZr0ylFN4BD
 bCP/4R8j5ww+m2PR6vXKbGK7fjmEaMFPwmbA37UXdXFu6s5xNyD0GDu5Dmwtat8bZiZQ
 CBH7FdW7V7Tpv4T5CPdhfATW4Jq8ItX3dfsSY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796411570; x=1797016370;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L5utjiQ7GNIDMDPpoY8N45vLENl/Z+exsewCVri+8+I=;
 b=W3QJGgNdzrQpuOIVIuHhYR0ujjXs2fnJNUNzHzgn9PYiiTP4vqqqKCJrvRj9lOXIoA
 jp8VTayfMcpF6HuxovFaXA/pAtvCCQ0+LZK0a6Cl4GG+F3B3b5H1cjqtDCzyIQ3kTijl
 QZvRADbJBWg8hwfzQXLJrvU+jLRj22fC27eeDA2wt1ZO9IyRfuMFN3YvlLlUj+2wglSc
 ifVxoEv2iJ6yPdOVPcVhwIz8JEFRnWwVhBH5A0YBvQIrK1dTHDkhAjXK0fk1/BFScm7A
 0+oQOZlszaY6gngbORh3DhmDRoS2rDflfBpAHRz6XBG15tyilJAMjkd/JcBVVytSELr4
 RMwQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG/msBR503eT63fRVs2Ed+dIhqkh2czuoplGfQ/9rlWx2g+Kzw9C3u1NsuQ8v7vlRiXh9Nna74=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/roaPOV6koFgtlQUWuqB8wBhIHSzYhWcaGAOh585RWIRPn+UXy
 0M427TNxjhyWFFavz5uHybwMGn+E/tYK8wSYgjtRgWkPgx6nM2VIyTmfywlNyjHoYW4=
X-Gm-Gg: AZFdTZdkVuQLlssgdqOcvQ+OprSBl9QwTL2Mvrj/QtoczJNmZJhqDPDu0eB0KjTDb64
 DZ86PWvIJfUc7Tt5SetthREFJ8jC/n63N2l/Q01LGVMiZRKUv6Y+mKZi2GjkoTe/dqCAODhIkGn
 bLTglG9QX+MCuqEs4WdG/ZI25ByZVGfzb8RS1KUZjc2L8JgauNFyEUbu50NlyxQn2RHLkG3bhhs
 u7HAg4ZY1/BJDlxhXfKUBLPyykrbjk/xXZJla7D2B53rgjtnJ9mJ+mFiFPXmT+oR5cYKBAy9KD0
 TF9SU9LbWZi9MIgRSbEVIWUiPy7OBVNFif+t9p1hm4ea+1/c4lYtZCBjPk9yEAWBsjlsYpbQ25W
 ipfO+txa9RYPfEUh9rqd20cn+oLEBCaHfY6Fll/aCocIA5e7lB63yCx8Kon2e6/ectC3q/uGPDe
 GBcY87JlDgOJTm9ThdoYXW2O6e25Ol1AI8lo2iaMJ2zkhsb7FSYs1T44LQLhEu8n6vUwm5TwRrk
 I5MUuKSp5QcOu2h1PWGCKc3IVe68qGK5q1JqN8dMxKAvRfOP8LPmbaq8eM8MvrMelI1oTWYPymo
 QKhFmNhGE/wI/70NvhjbmEXzHy7KkBRi86Eya3n4VoKRl1527zMjODDTgNpIAEawdZgxiEBM4fl
 4IBAKR6rA1VV9qxCzCsK7yz5oDom17yoLNsjsPkRRmIsSuiyMotyyeRZikpra7aVDf1yxopQMCX
 blQx14c1xL3GIOvJu+UgH1vhYRUtH3tQ==
X-Received: by 2002:a05:6808:199d:b0:573:b907:d555 with SMTP id
 5614622812f47-57f20423782mr3334964b6e.9.1796411569973; 
 Fri, 04 Dec 2026 11:12:49 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f1f6f714bsm2193883b6e.11.2026.12.04.11.12.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 11:12:49 -0800 (PST)
Date: Fri, 4 Dec 2026 13:12:46 -0600
From: Tom Rini <trini@konsulko.com>
To: Quentin Schulz <foss+uboot@0leil.net>
Cc: Philippe Reynes <philippe.reynes@softathome.com>,
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>,
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>,
 Enric Balletbo i Serra <eballetb@redhat.com>,
 Mark Kettenis <mark.kettenis@xs4all.nl>,
 Aristo Chen <aristo.chen@canonical.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 Marek Vasut <marex@nabladev.com>,
 =?iso-8859-1?Q?J=E9r=E9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: Re: [PATCH v2 0/5] fix build on engine-less OpenSSL
 versions/configurations
Message-ID: <20261204191246.GH3176972@bill-the-cat>
References: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="jZd3VKp0DN6p1XQj"
Content-Disposition: inline
In-Reply-To: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--jZd3VKp0DN6p1XQj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2026 at 07:52:57PM +0100, Quentin Schulz wrote:

> This fixes build issues on OpenSSL 4.x and later, and on some OpenSSL
> 3.x-based distros that did some tricks to "disable" engine support
> (Fedora 41 to 44). It disables engine support wherever unsupported, and
> fails hard if a user requests an engine through mkimage when it's built
> without support for it.
>=20
> This has been reported in multiple places already and patches have been
> offered[1][2][3]. I was not happy with them, so here's my stab at it.
>=20
> OpenEmbedded carries[4] a patch from our mailing list. With more and
> more distros switching to OpenSSL 4.x, I'm expecting we'll get more
> people to complain about this in the near future. Note that this doesn't
> add support for OpenSSL providers as that's orthogonal to fixing build
> issues. OpenSSL provider support will be added later on.
>=20
> If your distro supports building against OpenSSL with engine support,
> this series should not change anything. If it does, please report ASAP.
>=20
> I particularly dislike my (ab)use of the binman test suite to validate
> mkimage works as expected, regardless of engine support. I've taken this
> shortcut because we already have a proper signing infrastructure in the
> binman test suite and I wouldn't know where to start for handling this
> in the mkimage test suite instead. If anyone has a better idea, please
> tell :)
>=20
> I didn't test on FreeBSD as I've booted it for the first time in a VM
> today but buildman fails at finding a toolchain for building sandbox and
> I have no clue how to fix that. Tom, maybe you can help here?

Taking some hints from
https://freebsdfoundation.org/our-work/journal/browser-based-edition/freebs=
d-15-0/building-u-boot/
on what to install, I was able to build this series on FreeBSD but
building sandbox was another matter entirely. I've reached out to the
community for some help here and I expect we'll have a volunteer soon.

--=20
Tom

--jZd3VKp0DN6p1XQj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxMQqgAKCRAr4qD1Cr/k
CmfaAP9C58PeJ5i029mioL/L+7e3kY81fR9w/QVWowRlXdwd3QEA1gYBoudDwglq
ho8+qyTe44Vc3OMekvcM/5zJCNsuLA8=
=Ug7L
-----END PGP SIGNATURE-----

--jZd3VKp0DN6p1XQj--
