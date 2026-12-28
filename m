Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55B9606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 19:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0TVl9jz4;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=VIm0IsRQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 110DD40528;
	Mon, 28 Dec 2026 19:51:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7hnsg6YvLnwh; Mon, 28 Dec 2026 19:51:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 41BE4404FF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798487472;
	b=Nz8/r51IYZxvG5ajCXKkpSih04njPOKgQzTNY4WhefwHh3ATFutUTtJK4lW54/kWlzvO
	 fPJbNxRhP14bx9JIq1xKqGDneoAjBECzu+cTj3qyvgdozyFV6AY/A9DDPck3ZVSwvxAZ/
	 XBCLV9Bu7RTo9p5+dsLcO+339B+AadhvT5EgRZMST7V832RuPgmg82d0X4ngEYQ98dlFJ
	 aR9f1qu2c/QZ+fWwv+QR3ubtPW7VTjVn9A15RpsxWW6prqJJ1/T6Xpfp+TCrRLVb6l5cS
	 VJ+kuvF8Pd1c6ljctPf0y0VxyOObS1JuP1nSrLnsHfG03Iw6f2v5ksHaO47nsuBl9jA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798487472;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7OB3KiV2YRb0tLPginxugqJnkYiZ+aPW/3WmF+BAKM8=;
	b=aZ+kvNkeONtyf7x3aZVr6S+R1btlV8hd0GHELkq9ZrFwJ/pSgtn+vB0vWhNVHyPd7T0p
	 B67KvSf0KpzuqMqovaj65vUvC780DqSffw7Mml6hzSlKjoiAkav/HMlLDsNIUSN/s77+m
	 fZDA5H487wglK11e54LqcPn6I1ZxFOoYNJk949L0ZsKbkYVxgUWkkBHtwuls4oTyt08V9
	 It5LdgVGfatYOdmLK68vrX8QQRiwKE0/44LQjU0ajGtKI6xpT9ToyuPPBYdz4gIAwrgnC
	 GcoBggrfDox8V50vOyuMVVf+ue7UkkBtNno8+EDFkAeWghNa6Pee47HIx7tC9K8nFoA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798487472;
	bh=7OB3KiV2YRb0tLPginxugqJnkYiZ+aPW/3WmF+BAKM8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0TVl9jz4FHXicKbny+Qtph7cQ36mk5SUrPgV0CxRjeDPlU9/NdENQGdoZOUzywFbi
	 kqfPBXXZ+9fT7csoSeKlne72Z40/vZQwKlRTe2JjzTrEP/yYbVivjeVAqGQlbJJWYb
	 J0BdIYuWK8+39EXXCSYRoD4piYdRqzigVEZQYMgjqSt/BVI7lMO2ZZGLPZzoeuP9Hx
	 mBK50vGzodagLaGRRDv5HnL8flJCGklZOzttLgsVWQikBh22IWm6cDL1x0xW0Yamy/
	 YudWA7inQwNa2nrhtGhemoYk4fLaUE0BYt9j++hZXjJIqQkSa1wbed7WLRzKb4dtEz
	 vwiPZwChcgN9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 41BE4404FF;
	Mon, 28 Dec 2026 19:51:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 519A843
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 19:51:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4356F6061E
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 19:51:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L4-oMr_I4rxZ for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 19:51:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 44B3860614
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::31; helo=mail-oa1-x31.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=VIm0IsRQ
Received: from mail-oa1-x31.google.com (mail-oa1-x31.google.com
 [IPv6:2001:4860:4864:20::31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 44B3860614
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 19:51:09 +0000 (UTC)
Received: by mail-oa1-x31.google.com with SMTP id
 586e51a60fabf-523fa40cc10so2237086fac.2
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 11:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798487469; x=1799092269;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7OB3KiV2YRb0tLPginxugqJnkYiZ+aPW/3WmF+BAKM8=;
 b=VIm0IsRQfHzBH7ZCMwPNMYK1pepOcJv/SoHRU3k0wuiVU1eyJ3j62xv5PFguLrbVtX
 eUajouKmn6uKyHrFk01J+ePkNs32qeglG43rxHFB6g8FCaEIpSOrT07H/v3Bj0DsEHWi
 z4kKQIct3vOTZKf1yJIhaKjtONd5gOdDipo9E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798487469; x=1799092269;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7OB3KiV2YRb0tLPginxugqJnkYiZ+aPW/3WmF+BAKM8=;
 b=cLZ/a9wYxuhLzR2TqDod0DFBqTTdx39Lk5TcLocTXdXJ9swalCQonUpnVOcAfd4lvn
 OdPZsyplu6pao06yuLXB3ABd5+EBEEptCQ/cGkOMtHdGJc190v7ATJzl+d/WDi5ArhBE
 xBwTZBTFNNB16VeKzZ9tASU58bDqiuFk6uZ7sEkeWDW5KD7A01fJ9YWvz4TuWEUEL9AP
 da7QjZMsqOS8hjRsg+0VNBRIaatj3KFAFjWHS0NJPdE5BxZukidF387JcVNQaVVbI3Qi
 cX0JF27YmqGrk+fSnuJSzRtUK9ehHCoWq/IG3znhtN6LcGORtFD/twGzZBCd+qkXJdKv
 bxNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGPWlkOTdrvl0Yzo7NTmdwghAuS38jNeXmQKS9/adMXeMT2e62Gx+EUMJbCV9/5pWYpgZIBGQw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGDQWgnv7CdiHckAZGF5mNbnJ+zghYw/9qihlZ6DkJrszCCbKGg
 kJYvwK0BlczmWYUmeG89uTthkH4FftJMPTk8PX3QD7YC8WKAhwBZmOsUXRkbk+zePodaV4M1g5d
 CJJBVJSdLTg==
X-Gm-Gg: AZFdTZeMDMcOaNqyWdaZYCZ2epVqJGy7wlauH5UOOxgPl/o4KRDoJ8i3PMLe6puX/Ly
 tPhuX1VDrke+7eZIbz6GOLfBYtGFvzPvvjFFZSw4GiqcsqP0Dv2Y6sc3i1WwCEQGv+HPfNiR/JC
 zNPeuWMk/J7h0vOCX9WbSqYdcyIEwH6Xm4Wv3EAdYykzGKrPG1IsgTXSn0bDhOfxrW/wL0A+yKT
 fU3J6vpXJju5JihW7RXyJo5z7xqxH4fpjUtMmSXxy3657TdrfTHim8Qtaz5j4lcphpNlYdvl9n1
 V55i4qtzi8Ra5i1uBQ3bJ1zU5kCeWqaIYdaeR32Xx9jPnHOO+oJHmT3dMM67DpTYWfUNnspWelB
 zdSexlr8pbMS48kNUwy7U4bhXg3DMVkZEQCgE/AJWAWAwsqNAZ5TF8gbCjWTyWR4LJx1vZIdk3Z
 EdAunyXuNSuJ1yKO7bKMJq1cjbro+5Xv3K+w1GtYKu0z8Fyc15cy8H7LpY+diIGPLoI/4rrrHND
 isov089g1Vtd9hL59iB/Dgy8c/Lr2KUJDDLCNdgAXLycDo6WUuvyksF8DY1jHHnCLiGWozL47Bi
 YgYNyWw85+NSFiZwPJ5AGsuqi/gQv5hLrz04VTt9+e9wN0bgJeLKgQnKzoZRL/wKCAjVNWrM+lg
 rhxBhT0PNNJ9qqvq/cdyM8Fgm/iw+9zBHX9YPmZAayKyU8a7GnPkCWIVF5GkkLYMmyH94bljQPu
 z0J5awbIiRjiTj1Y5bRBXfFVy9MVRvfeFs2G8SycBcGzk71+t/i1hl
X-Received: by 2002:a05:6808:17a4:b0:580:4fb8:28db with SMTP id
 5614622812f47-589a3973370mr19201434b6e.49.1798487468730; 
 Mon, 28 Dec 2026 11:51:08 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58566e0f697sm19648274b6e.15.2026.12.28.11.51.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 11:51:08 -0800 (PST)
Date: Mon, 28 Dec 2026 13:51:04 -0600
From: Tom Rini <trini@konsulko.com>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Daniel Golle <daniel@makrotopia.org>, Sam Shih <sam.shih@mediatek.com>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Ye Li <ye.li@nxp.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Peter Robinson <pbrobinson@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 Alexey Charkov <alchark@flipper.net>,
 David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Carlo Caione <ccaione@baylibre.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 u-boot@lists.u-boot-project.org, openwrt-devel@lists.openwrt.org
Subject: Re: [PATCH v2 0/7] bootstd: Add a bootmeth for OpenWrt FIT images
Message-ID: <20261228195104.GQ7757@bill-the-cat>
References: <cover.1798086514.git.daniel@makrotopia.org>
 <B6437066-48F4-4A14-BA42-91294753D653@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="mu8SfriRpAJ36gMA"
Content-Disposition: inline
In-Reply-To: <B6437066-48F4-4A14-BA42-91294753D653@gmx.de>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--mu8SfriRpAJ36gMA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 08:48:44PM +0100, Heinrich Schuchardt wrote:
> Am 28. Dezember 2026 19:53:52 MEZ schrieb Daniel Golle <daniel@makrotopia=
=2Eorg>:
> >OpenWrt firmware images are FITs written straight to a partition. The
> >FIT holds the kernel, the devicetree and, for a regular image, the root
> >filesystem as a loadable of type filesystem, which Linux maps from
> >storage as /dev/fit0. So far OpenWrt boots them with board-specific
> >scripts in the environment.
> >
> >This series adds a bootmeth formalizing and enhancing the OpenWrt boot
> >convention. It is also the first user of imagemap, which was designed
> >with this bootmeth in mind. It aims to add the framework and a minimal
> >viable path to boot.
> >
> >It looks at the partitions of block devices, accepts those holding a
> >FIT and boots one through bootm with an imagemap, so that only the FIT
> >metadata and the images U-Boot needs are read. The only thing it
> >changes on the kernel command line is the root device: root=3D/dev/fit0
> >for a plain filesystem image, root=3D/dev/dm-0 for one using dm-verity,
> >both with rootwait, and nothing for an image without a filesystem.
>=20
> Hello Daniel,
>=20
> OpenWRT is a major user of U-Boot and aligning it with upstream U-Boot is=
 welcome. But I see a lack of information in this series.
>=20
> The cover-letter should not only mention what is done but also why.
>=20
> Could you, please, explain why OpenWRT cannot be booted with an existing =
boot method and what the benefit of the new boot method will be.


This is something that's been in the works for a long while now, I think
a link to the original series cover letters would be helpful here, and
also for v3.

--=20
Tom

--mu8SfriRpAJ36gMA
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCazK9oAAKCRAr4qD1Cr/k
Cow3AQCFq8zs8YKFptv7GAFeYbWcesokUa1GiEMC4aoVX0aBkwEAqugigys5+iIu
Qs3lCQxvU+h8pydPkOsP4PgK6vumiAc=
=2FkN
-----END PGP SIGNATURE-----

--mu8SfriRpAJ36gMA--
