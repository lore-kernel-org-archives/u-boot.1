Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4D8606A33C
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 16:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jfRg7+ti;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=gOxOYVfz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 293E4608B9;
	Fri, 18 Dec 2026 16:16:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nUmeOPb9vv_y; Fri, 18 Dec 2026 16:16:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2084C606F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797610581;
	b=AswGrW0cyCdZnVjxyoUQFPZqTLcbWpeap1eygxcizaj4oWaE++SkxUDZqgSS9PC7r4Q9
	 Guyojt7NIyYrIJWofAblzIKCEvCG8kA3I4CAOp7I59b1FCxvLs3KcRDlHwl9C4fe79DeF
	 e3+uE07Dt21/MZy5lX1HseRpxLKjIwbUllCcqYWdLK+wU9Gpu9L7ATugo26FZ8N9zLb3b
	 oTBipW+Vqbm5vCttu+ZRJ/F6204ab/s0a33ITlaBc6N/j9j64Rp60Wo+MwLlpOGsMgoEu
	 lVhinDuoYr1YZxR1mmpdXJ+t5VZPyk8y3G1AWJdqYZ8Lgboq18w01qKz7NzmAVRMxIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797610581;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=GScBjEUfw/hr35sOMztNURKtinHcV9edkBpFwG7G2fI=;
	b=eKyTf2Qcug0fDh5ogEByGHqlnL2UWL0NEQ1DbWMG+lh0eXB/KjlEOV2DQDD7hoXrupDV
	 DvP9RBCQ6jLmkiuy7EZofJpzA0nC5Ja/AxzYEztMEop3rSy0ZZvVO+FPIuqDgL6SLGWEk
	 jJM+9tY5A2lQOu9YyG/C7kqNLPxoDHe/GXldg1yC4zhkLXm4az4lFjwuFpA+2UTk9ZC99
	 MYwrtuBhZqznVoibTZZR9NDIv9QOQgUSJf2a4Hjn3561vuoUgoVL5Fx+UbqvS6aX7d02/
	 aQSE6jqbXtBNy1mE6PXnx0xvZTrDSWFwMh6mUosuqTt+5K+UtuQU1fWHT+ZrH+9Btbg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797610581;
	bh=GScBjEUfw/hr35sOMztNURKtinHcV9edkBpFwG7G2fI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jfRg7+tih3hn02qvpxnyOZaUbfnPymkSWbBUzA19yefszZmE1D1YDN60YSlDVHWzl
	 8v5fxwTeLVd3WMDz0p2ZsdBEJ2DTTtkKzAMibVoOk0gkuWUQuDCj2i0rSaCHZenfIf
	 vkos83sJ84gJi6syyXs8gzk5lWvGTc060S1fTTAyj49mS4OI1K4ayKYV/bT3O+ilSs
	 aHEzTWW3lt4a5ymU2ptnAWstHU7CZyb6Z2nodEacl9LQJ3c7yTlz6Z0xbCJPZtB+K3
	 V6c8ZFdl5AhSOpD04NAF89ledYByXyYTRQZctk+ifwMiGQJBl087rZFD6n9QNXzJph
	 wEoMo98d+h4Dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2084C606F3;
	Fri, 18 Dec 2026 16:16:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D6182B1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:16:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E733B82333
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:16:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XUkl1A1KzEma for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 16:16:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0014681E68
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::6"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::6;
 helo=mail-oo2-x06.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=gOxOYVfz
Received: from mail-oo2-x06.google.com (mail-oo2-x06.google.com
 [IPv6:2607:f8b0:4864:31::6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0014681E68
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:16:16 +0000 (UTC)
Received: by mail-oo2-x06.google.com with SMTP id
 006d021491bc7-71d6618aa10so819050eaf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797610575; x=1798215375;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GScBjEUfw/hr35sOMztNURKtinHcV9edkBpFwG7G2fI=;
 b=gOxOYVfzTI2K6XRCtc0a7o/D2IQXP9S+xqfvp7CJ172/uYf+zGhB3Edcx0eedCHHFL
 OEdD/lmLqzEiEoS8bGsm/ERyQJ85LJEc5GdxWgFgwcWRwlwb0Ax7q6VYOgNx45h1uLu2
 ZSMAKBCIl3jh74EILtCv8969ZtkAvbButHcK8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610575; x=1798215375;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GScBjEUfw/hr35sOMztNURKtinHcV9edkBpFwG7G2fI=;
 b=elgMEcypksp6GDfEwfXIsI+fEipcK5TflpzGHMGAzI87Q0e3rdleYvHWt1Phy+R8yD
 QAtDtrAdXkBI90vveHbhm8//2+zAX3TVil2HBm7yLUXIZcvrl7PtNdHx9Ze2364x8mEJ
 bhlhP5ojL6+A6wL78hA/rrNhIPdwzazufc/62sXFdKKZzYOfKq3+zigQ1hzckcgRWNkm
 3du+LeXQxM9Rw2+lWG5WsBKq7lhrYstbrw6i7NK9m9qIRDNqwCIl36JITvI4Y8wmIm+N
 pCbSvxEP0+OuSPsOUtCcO4kkqBb0br+AYNCL+2x9GZGJUkxb6cIhjx/Y7JbPg6hzUqZS
 Ee/w==
X-Gm-Message-State: AB4q+uHyw52q47+2sGpY0VLyS3ERTgeYz3ao3W8Uyaswaj3zVSle8jym
 ju2IkBYTURuv47YcexF3/S6U/MpzQBLqmXqP8pLPfG3Z659+9IqVeZEG8olkQ2rpdgc=
X-Gm-Gg: AZFdTZdyneSP1ovQejn1fC/2XTHj03hVV78HEd6GqIqyAu4EKW16zCxZCV2JyDQBmDG
 ooGvidVwYpBgSHEE87Ob6inmw0JllE84OM0W7S3BeHThnu8Uzk1zZizXbEjCn+gvQTP1++f4Z/H
 uIDy8ulPeph0T4i1NYGoaQyR5xvry5YFudny/SxbNC3uW9mIq3nM3r0kqfpsoZpdGSXRroEt6yV
 36jnDsOUg3hLnx36VzPCcH7SquyDd7niQoN4hxe9OU5PcE4tx+oj3rgwmVH/nbPJoV4eqi8lBuM
 b/IzY6o2Ky8UBZdp/PL1ARFJcB2RGLy48UidNbnc7FJRGbsAUzQQbWHEX1XP4Xb4TEMeJZtwg8t
 EWJ83JNsuqa76WPMs85cV2aMG3gIX606fVyTwLOqjBcU82a8pyQ0hJqKgsSCY3iC26AncyZeSYU
 SMUfET2XBU/ZLl7HeCLaE8IY9HoByaUtRCdbG5Hvo8jf2Q83uXXBUvhUSIixhfjb1tTwGWtBneU
 FD7uMH12uEkQzEZO7Ve2mleS2/D6/9U1ySWD5NixTeCacVzVKWgf321rHihTloOwota3NjThPCH
 Uf3y3W7magshyNcTpw7R/cAPDUsByP47tqTvZTjJRgtSMkajDypAiwSDG25jTh8EQx33CTmxv0r
 6I0k3rwuxkaHyNRp3bq8lEwjy/js+NADRzzJCGg6LNygR5LUAOCBoj2SW8hqol8hxPDcueG5g6w
 DTP/G64nNBuMi2+MHZHNPqaeQqRWX7Tn6cLULaXfQr/6CX9Ehefej8+KgyZMC3D+BYUUkvpM8Jp
 w==
X-Received: by 2002:a05:6820:1889:b0:728:b3fe:18c8 with SMTP id
 006d021491bc7-72a285f8566mr1590349eaf.34.1797610575475; 
 Fri, 18 Dec 2026 08:16:15 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506b00782f0sm10846328fac.0.2026.12.18.08.16.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:16:14 -0800 (PST)
Date: Fri, 18 Dec 2026 10:16:12 -0600
From: Tom Rini <trini@konsulko.com>
To: Aristo Chen <aristo.chen@canonical.com>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v1 0/4] cmd: pstore: handle the dump records as Linux does
Message-ID: <20261218161612.GM3263933@bill-the-cat>
References: <20261128074801.11306-1-aristo.chen@canonical.com>
 <20261217221928.GA1236623@bill-the-cat>
 <20261217223612.GI3263933@bill-the-cat>
 <20261218072806.869652-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="uqmrnNYBxS9AG4C6"
Content-Disposition: inline
In-Reply-To: <20261218072806.869652-1-aristo.chen@canonical.com>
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--uqmrnNYBxS9AG4C6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 07:28:06AM +0000, Aristo Chen wrote:
> Hi Tom,
>=20
> On Thu, Dec 17, 2026 at 04:36:12PM -0600, Tom Rini wrote:
> > On Thu, Dec 17, 2026 at 04:19:28PM -0600, Tom Rini wrote:
>=20
> [...]
>=20
> > > This reliably fails on arm64 sandbox:
> > > https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181856
> > > https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181855
> > > https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181788
> >
> > OK, the disk full ones I should have spotted first, but,
> > ci-aarch64-runner2 is one of the OSU OSL runners and doesn't have the
> > general disk space problem from being shared with other projects.
> > Re-running again and
> > https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181933 is another
> > failure.
>=20
> Thanks for running it. The fault is in the test of patch 4.
> test_pstore_compressed_dump runs "pstore display dump" on records that
> hold about 24 KiB of text once they are decompressed, and sandbox also
> draws what it prints on its video console. On my x86 machine a sandbox
> run that loads these records and displays them takes 8.7 s, and 0.15 s
> with stdout and stderr set to serial only.
>=20
> The test log of job 181933 shows the command still printing the fourth
> record when the 30 s timeout of the test console ends it, with about a
> fifth of the text left.
>=20
> I can reproduce the timeout with a CPU limit, which is enough for now,
> so I do not need the contributor setup. Thank you for the offer. My
> arm64 runner is an Apple M4 machine, where this test passes in 15 s.
> With the container of the CI image limited to half a CPU there (docker
> update --cpus=3D0.5), the pstore tests that are already in the tree take
> about as long as in job 181933, the last one longer, and this test
> fails in the same way:
>=20
>                                      job 181933   M4, half a CPU
>   test_pstore_display_all_records       13.29 s          13.42 s
>   test_pstore_display_one_record         5.16 s           4.96 s
>   test_pstore_cut_dump_header            4.49 s           4.52 s
>   test_pstore_zone_layout               14.94 s          19.11 s
>   test_pstore_compressed_dump           timeout          timeout
>=20
> The same limit gives the same timeout on my x86 machine.

Ah, OK, thanks. And I wonder if there's not something to do to speed up
the graphics? The CI runners aren't M4-speed, but that does seem slower
than expected.

--=20
Tom

--uqmrnNYBxS9AG4C6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayVcSQAKCRAr4qD1Cr/k
CtTJAPkBQorichwPbzNOaHCBqRUAlGL92FrocybFIAg14dgVYgD/e9STBSdiqzNz
Tk6JzdI+vmamoSTIJVQ7pTS4BhRbswY=
=n1Gn
-----END PGP SIGNATURE-----

--uqmrnNYBxS9AG4C6--
