Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7D1606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 15:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=r4+6oGJq;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=swEzYV+Y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D9C6410F7;
	Thu, 17 Dec 2026 15:20:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i-fovWaPnOoq; Thu, 17 Dec 2026 15:20:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 83D404110B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797520822;
	b=lCJYeQS8mWYEOxzbZz8dgaQAt1hQ2Jsde5nEQdNEKkftZNoRuAuFB13Nae+8mVKfFtNO
	 9TuK90mnCcpmnACbXjrsUjLmwreKZuYPYKLDP2V85k4NdDuyeLN+wpGJiFxskStAGSNOT
	 zcWhjcHaWh2ORWAtmUmojuaCcTnhP4wb2HWI/UkmS/Og5GB3j634odAjV4pqB2xNufy5n
	 8BnRO0u1CDmg2VvrHvZ05ldazHk1W+BlrCAEaz+623esWu8rOgv71eAFcSv7tWHtTfSF6
	 O+vJbUuI4rnxHxrJsaTLzxaBuoa8PsbT30AU29qsF9WALfs8POabuKctYzLDgB7f+iA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797520822;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=uxzZtMGkJgBJ8wgi04Nd3Ak5oeLMLuwlLFNnnMDNnJ8=;
	b=amKcHAShV0Zrcc37dwbkrvANAh8dvfAJ2ruOIeE20VjW3ADGVWiB2nXlXsIqjz3jdVWe
	 KzzIxBOeId466GGIXllWEn0V73eez7jnl59O0Obes+wWlvkonK5wHvAA49ujKnK4KCtgD
	 5AIb/Qec5Rgf5SYEoogs/t/Amu/j70RzuiMDCi1L5VfxwTwx7IJrC9iFn3Hez6m2XvlOv
	 LDWNY54pWqJ6iSw3rbBsv5NImfLHI517TAAFPQtkfPRjehwZ9M5Ui+LADvEr9VYW1mInl
	 I/dP6y2B0a+VTToidkP2xvkeFkx1GuCTs4BuRho+E9vKgh1T8w9+8SH3JFK2BCSd6LQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797520822;
	bh=uxzZtMGkJgBJ8wgi04Nd3Ak5oeLMLuwlLFNnnMDNnJ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r4+6oGJqFxEeuNZOtWd+eUGhhPjq2r37dinyShikXQ8y3/sF1FOMKOXP7JtIvzWpE
	 kQQgnOTKQCFPHs24/izJi9HmXhXzBVo4YWSzxbmcggh0liw3L+ZBHAJ8rBQfT9iJE0
	 lC8V/lEDYJjLZNeY+sgYopNVlg+h4Imp/GReGpDcRKbxuxWY0Zn8XY4WynB0XamZxs
	 xeZ3iQe5jTAvCtIme4MXo4BqASrPoDPGFPgA1qlDwDGr0VoXk0SuvNTVs93cC1h/Jz
	 TtekUMb/Y5umR281fhYefPHerU51W4RPCeyuBtkVOYEefQu0+RW2KebCSatu5vceGM
	 llAYn6+5Oy7ow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 83D404110B;
	Thu, 17 Dec 2026 15:20:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 939D31BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:20:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7984282117
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:20:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZeWuLBEu0q6C for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 15:20:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BA391820D3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c32; helo=mail-oo1-xc32.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=swEzYV+Y
Received: from mail-oo1-xc32.google.com (mail-oo1-xc32.google.com
 [IPv6:2607:f8b0:4864:20::c32])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BA391820D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:20:19 +0000 (UTC)
Received: by mail-oo1-xc32.google.com with SMTP id
 006d021491bc7-721abbc688fso343882eaf.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:20:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797520818; x=1798125618;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uxzZtMGkJgBJ8wgi04Nd3Ak5oeLMLuwlLFNnnMDNnJ8=;
 b=swEzYV+YBsYZKNJDTeYqfaweOgKy+AUQbrqb3a+vU6n4MdeAPVsdjAX6nmC7+8IGJz
 K43rd/OK6kiy0cZs8f95YI2GsbBEVQRo576lA64kQwo8viQgJ8xzaniReSeWLXsMotMn
 3z50s3BrHO2V+r2L6w4ANm9EF59f7FBYFD1jg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797520818; x=1798125618;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uxzZtMGkJgBJ8wgi04Nd3Ak5oeLMLuwlLFNnnMDNnJ8=;
 b=whk84gge6wghyh6Vs+Dn67AKBwDZ24xMywJl6f/ZA3RUleblWFx40wPkoq4JwleBg+
 5E5S3InwudOvVfnpy+yRNpn6QQ9MGouUx/L9TEzOSXZUTbM+0txbL5vuqyBIH6Nc1T6t
 WaaTHIDX1QypiMhLWI8QjmhNu9uvhukucRFftjgg1SYbRgauRN3aWLl/1PDH5ePF//Tl
 xdWehe/mIaGwTjc6ka1FoK4qMhr3pJYECrL3T3V/qRdepbQ8m9eZYda7sVMpf779/wcb
 slf6C0Be3aEHD+1Sr4F52ELO+gNXenwWkX2rY7qEbL1aPB2qgSTyLxx2ywZBpU2V0R/9
 HxAA==
X-Gm-Message-State: AB4q+uHVvL7xkJ2/N843Di1BHrKWXpUYKWS56oJNil5ww5zn7tr/GPi8
 mdcNwSs5MC34S6viT0N3oIcG9c7eYQtgThIjNI0/oOIhtoxIGQok43ZkUp7HkxFITWc2yd6Dhl2
 si+hPKpnvJanT
X-Gm-Gg: AZFdTZeUD9Nl7VxiYVfQ/3Jvf2B+819kmJ+dSiFpZVRKLxpWWLrHM0hHRQBZGJ/y2nr
 21yPDxLhzH4CrXPBqdVzl94e9A5ZAHHY7r9gGUGrt7P1KEETutJWV3wVMGLSc5xFMnbGIvIks/+
 e00z1El1oLHeoUkx37AOb8IMrFwYcoVkfzVg/qcJ5j0Tt5nx1ooeYN0+IJ9DpP3g3ndU0apj+RG
 rpIYEkCqAJy6O2bK9GlGEY0RV5ZMJ7dBzS6RdUpsncotiVjvuEDgV6ei8rP1tuaT8RDACB7cMgv
 6ig8LffVnYB+G6A9l7QVfG+xXGkx46POSw3svUBIRI4aZpAbFbic2KUlBNaJmTh2yY42OjbnGEN
 uul0RhPJhSGdZtjCJfhpPaMtH9VdUveETR9Jp2NVIlFfQ6sljKJaACew9r5j6911raK5V9ZxJYk
 Qt3z2cXDrfuvJBIEAYXZkk/l36SvtfsY8of60G1w8ZTTKayZ5wOU0Td7lH1Xca2a3AzDjL69C0E
 6JZISUGsCiIKG/yQ7hWy7iVTvB3tcW8qGm2gL2/FsA84QK5WmRaXpyFuted3QMT9TvoHE+f6Vyw
 0qwPf7bhoJSswFtnS1rfY6j5crGlqTsL/hOPShpHkQYSMcBIkyXlijuX9BkydkHH4PxkaHLn4cL
 3XthXfqxhTC9KYzpVEcH/ipoDc4YX8/81w3pUI990+NWPlp/qZIDr3V3+xtZ7zNIIRizKGrzJjc
 6k2EVMSvPclL0vFu+PgLGVY+AnCYQmVKQixj+V+uymjpbR/qAFKgru
X-Received: by 2002:a05:6820:1994:b0:6f9:91c9:4e5e with SMTP id
 006d021491bc7-725d9183c74mr1233216eaf.47.1797520818215; 
 Thu, 17 Dec 2026 07:20:18 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa271841sm8498507eaf.4.2026.12.17.07.20.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:20:17 -0800 (PST)
Date: Thu, 17 Dec 2026 09:20:15 -0600
From: Tom Rini <trini@konsulko.com>
To: Behzat Erte <berte@netbsd.org>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH RFC 3/6] test: Exercise FFS reads on sandbox
Message-ID: <20261217152015.GE3263933@bill-the-cat>
References: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
 <20261213-bsd-ffs-v1-3-13c5c8d1240c@netbsd.org>
 <D5OpLtiriPLpRxzM9MYotjNHxvgPAlOacnrX2dpofh7A4O8VcTpI6wWRzzzTn0nsywKx0UK0j6BZ9UT8PtQlBA==@protonmail.internalid>
 <20261216165722.GA3263933@bill-the-cat>
 <6a8dd971-c2aa-4a04-a090-b3b349a61622@netbsd.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="na08N4h9VUJ1PvR7"
Content-Disposition: inline
In-Reply-To: <6a8dd971-c2aa-4a04-a090-b3b349a61622@netbsd.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--na08N4h9VUJ1PvR7
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 09:01:19AM +0100, Behzat Erte wrote:
> On 12/16/26 17:57, Tom Rini wrote:
> > On Sun, Dec 13, 2026 at 10:23:38PM +0100, Behzat Erte wrote:
> >=20
> > > Use a non-zero partition offset to catch disk-relative reads.
> > > Check both byte orders and a read crossing the direct block boundary.
> > >=20
> > > Enable CMD_FFS in sandbox and install makefs in the CI image so
> > > pytest can build the test volumes instead of skipping the tests.
> > >=20
> > > Signed-off-by: Behzat Erte <berte@netbsd.org>
> > > ---
> > >   MAINTAINERS               |  1 +
> > >   configs/sandbox_defconfig |  1 +
> > >   test/py/tests/test_ffs.py | 83 ++++++++++++++++++++++++++++++++++++=
+++++++++++
> > >   tools/docker/Dockerfile   |  1 +
> > >   4 files changed, 86 insertions(+)
> >=20
> > Can we integrate with test/py/tests/fs_helper.py and then
> > test/py/tests/test_fs/ as well please?
> >=20
>=20
> Sure, I'll add FFS image creation to fs_helper.py and move the
> read and write tests under test_fs/ for v2.

Thanks. That should also let us make use of a bunch of existing
filesystem tests for common features.

--=20
Tom

--na08N4h9VUJ1PvR7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayP9pwAKCRAr4qD1Cr/k
Csb8AP49VCc/2vI6UXYygeX3ckTg2OVE6cFH1+nPcLiucNYHRwEAmWthIyfTEuKn
3+qW+/746MAA5/7tAa5T0MLvhN6IcAY=
=n3m/
-----END PGP SIGNATURE-----

--na08N4h9VUJ1PvR7--
