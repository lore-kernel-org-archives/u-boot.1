Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDC0606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 21:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RljeJbEb;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=EpGVvQTg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E5B3281FA2;
	Tue, 15 Dec 2026 21:18:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GZfGCyOi0Hi6; Tue, 15 Dec 2026 21:18:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4562481FA4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797369531;
	b=KMHD9j2G7JXfEScGvGR+XOaL35KI27EumGmC3yJhsoCOo062DFsvB74aswqDZsninHyt
	 lKVrsxjup5pgJo7fi+z735pm04/Q65MshWhC65Amx4nA4Axj7x+dibGBlQeDllf+a4+3A
	 yG3LNq1njWmU4CsDAyeT7gJn1ip+JecaMoloblQPCCWNf2lCF3TLnUM+qD1eRxt9BqAsO
	 KcFat+7EUOEQ1bg6AMfUNxeW10mRyf9+myoGv1UqxiWKF3XFiZc5GyiNkqetP3ZctZss4
	 oT89W3psVB1ImlMRolyxMXORjOeEqLaf3BQDScoCoIgNIGGQwGwYHaWF+nQfcrNeLjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797369531;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=XRvl88muvzHJPAiyvdH4jiTAhk9e591LUs0KxxujD9A=;
	b=Ld8V4kV32KmPSKczzzrM9ZJmPf5+av4Nij+43Z4aLHARmbWYJDcuJW08u/+XE3LhfDne
	 IKrdGdqKKaj6hC3pyaxiDX4hl8bhHeJGPQeoF7Y9A2aevlku4g5QPGoIpyPr7OT4QyaMF
	 nf5TtN1tiJc5VzFk3YsYZw2IcoT6M/RxMtji7Fy8nCNaO6it44UMzxxKD/JB5wtF+Gi+4
	 7QozNp+cz2i0lszAOJi1GP0at6BMdP5lvLeCt7Z+1Qt/2ySVw1Kr9H8YcAnYojXLCGwNr
	 XjV0R4IQH3voSWiZMb/LYvuKufmxwh2Q/l0zgO/HDdcXwGlryuPa/5VyVX8Lehw6JOQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=EpGVvQTg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797369531;
	bh=XRvl88muvzHJPAiyvdH4jiTAhk9e591LUs0KxxujD9A=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RljeJbEbkL247Pe5HMmXd8ZLNh4DymAxTT3yjhdhp/FZEayQCPo+yR8SlCDnXDwww
	 LXLhZBQP5X/8FvTduw+N0n9Dk2FPIm80qPVQ5Sgyj1290ipZgrtZRPz4lliXoqKeB0
	 GIt/PGIuGJ1PquFU1s65dSL/C+5Sd3PfTItRGNkwL1oPeP2O/BYmpvef7ZBuXc5PsC
	 m4Qg4E4SHUYeBW+kAxurlFGk2+hF5JkzI5G/nNmvlykiyI75GJLz7mgZLXA9SsQFiV
	 gIHugSxmcNLu8RZENwyniG2rOTQjo8nPUx+E07t/iaq+OOWngyCAHM2MDBmEy0CvSq
	 jEgvx55UxKaog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4562481FA4;
	Tue, 15 Dec 2026 21:18:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BE53372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:18:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3DC9F81FA4
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:18:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1GZhE_m8hXjY for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 21:18:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7D55E81FA2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::4"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::4;
 helo=mail-oo2-x04.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=EpGVvQTg
Received: from mail-oo2-x04.google.com (mail-oo2-x04.google.com
 [IPv6:2607:f8b0:4864:31::4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7D55E81FA2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:18:47 +0000 (UTC)
Received: by mail-oo2-x04.google.com with SMTP id
 006d021491bc7-70399d7f076so447651eaf.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797369526; x=1797974326;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:to:from:date:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XRvl88muvzHJPAiyvdH4jiTAhk9e591LUs0KxxujD9A=;
 b=EpGVvQTgvbeqkZ/gLWAOs2MH3IX3Tfrrt1SJPSpMshB1YYFlOzexY2a9gZTG+gwQSw
 xFsPE+xPU+9kQsEB60/dYMh6LFSvvSC5Y3nrcOfohDAie7xDGDt3LHn+/25XaHAbxlqQ
 m4+5OZDWfub6iKPb7x6RsY2i0943dhWYzNijE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797369526; x=1797974326;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XRvl88muvzHJPAiyvdH4jiTAhk9e591LUs0KxxujD9A=;
 b=HuzZJ2E74wm/k6uMO3oSRZXGAHCbjirDCrCmQ9cKZo+Uqqtpi7Q1R+smClis3lVXiJ
 nGxUsAFTYskcPs/O4+/+/rQoj2qJgEaVnGLg8iP7crPoxVy0tQSi7whUN7IsVZFlEozz
 1mtNFmnRc569gPQfho/xGE54X2YCaaFmSUSxMVwYWW3wgzjzx8XcXL2eDqDOYfvCYgHO
 SxyBH4KziKYERGEg3LWkcASPNsYV8WpFK/sYhMtwqJoA5AWfaocBnduj6vQuERx03Arx
 +V2sXCdHa8e/f+VWjo5p2H1q+d5WmKauoUMod08HNz6Qbw617llkksb1k3CJUIPryaKB
 1U3A==
X-Gm-Message-State: AB4q+uGLWaM0vb+3IOURtsSmqoRwA84DHxGnpAbYfNd6/MiQBJCZU/bc
 QJfao5X84ivo0cvkIJDVHHJ7/R+2MvOWEIURNwLaMXoEg0ozn9QG1Pw4bDvGSBlHHnYafy2al0E
 Sgv37WAzVdMADXIA=
X-Gm-Gg: AZFdTZdHK8tYK5g+0YjbAG62yqyZDEI4e+RW+FyLTXp16YT5zgcpXEcdF7+4uJf9Wy4
 J5Ewjky7uoMUuv/Ph6MwSGEtztJdPre76+Ygny3VErTN2G9y/GLMsHd31kFQn7y5xV3kRRoPY0U
 Ow8WSjBJicQiLjf9QqrFPfBCodI/Y6k+T3hvA61owXd4vtRBD5c6QImOMnmbZROqXiqm9iwPLF5
 HXiOgBj1dqi6kWv7GUkqbOaKz41rHCnjP1THse+IiJJiiTA5kYsmEk1p4hKqec0LDHodAcUX0CT
 8pWP9iB5vKnTxFQb1emJWN/LFJfgwCxcISJQ4pN/wgzS9gspXCjQMrAdby3wCpFa0oFM94A31cd
 qgVOsJf28xADIBXqpOARwdee51MAAe6vSJHeeVlm/EfdbUgwyLjmSc/e/P9grWZaX9lVRPgyW39
 38vyoyaJmgBOIOBpbAh96Ys/rKJkM/anNO4Ksrow5Zb493IM+NSAuPCQ+Ia+eNWld2KjYl3mT15
 JyFJgEY+CuBw3orFx2fN5573DZLyzIY7D3eZ/iqTpJPLrT7R7kr+fiN5IkdN6JzpMkJIHMtWAkK
 +J6Qsr/yWtye+fSBNb4ctioeeHxIao6WqV6PHEQQGbGHELr6mQgfcRTLyegShAbB3CCm1AT3a2/
 PiRkP7up8PU5mwWj9cUo10nZici8Z+74cS1nNo5M4mERe4eD4EqTIdPfqxL6aC4ZyN0tpXa5bV1
 EpVwb8uvJCrePeuaO6tyBBxXufKnEnkEQ=
X-Received: by 2002:a4a:ee0a:0:b0:71a:e0e8:bbeb with SMTP id
 006d021491bc7-71f6df27d8bmr401312eaf.88.1797369526495; 
 Tue, 15 Dec 2026 13:18:46 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa3eab85sm2547946eaf.13.2026.12.15.13.18.45
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 13:18:46 -0800 (PST)
Date: Tue, 15 Dec 2026 15:18:44 -0600
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v2 0/4] Dockerfile: Minor robustness updates
Message-ID: <20261215211844.GS3263933@bill-the-cat>
References: <20261125134317.2479815-1-trini@konsulko.com>
 <20261127162927.3545062-1-trini@konsulko.com>
 <179736894441.528351.12638161152936819377.b4-ty@konsulko.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="+G0fH1dANrCQXxV3"
Content-Disposition: inline
In-Reply-To: <179736894441.528351.12638161152936819377.b4-ty@konsulko.com>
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


--+G0fH1dANrCQXxV3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 03:09:04PM -0600, Tom Rini wrote:
> On Fri, 27 Nov 2026 10:26:25 -0600, Tom Rini wrote:
>=20
> > Hey all,
> >=20
> > As part of rebuilding our containers for CI again, I found two types of
> > problems we need to solve, to make building them more robust. First, it
> > is possible that our toolchain downloads from kernel.org mirrors can
> > fail and we weren't catching that. Switch to setting our SHELL to bash
> > and set pipefail so that any of these class of errors will be caught,
> > and for kernel.org specifically add retries.  Second, we should be
> > cloning only exactly what we need when building qemu and grub as they
> > are big repositories and doing a full clone and checkout is both
> > wasteful and can timeout. A future cleanup would be to switch these to
> > building via tarball instead (and any future cherry-pick fixes can be
> > downloaded and piped in).
> >=20
> > [...]
>=20
> Applied to u-boot/next, thanks!
>=20
> [1/4] Dockerfile: Set SHELL to in turn set pipefail
>       (no commit info)
> [2/4] Dockerfile: Make downloading toolchains more robust
>       (no commit info)
> [3/4] Dockerfile: Be more polite in two git clones
>       (no commit info)
> [4/4] Dockerfile, CI: Update to the latest Ubuntu 'Noble' build
>       (no commit info)

For all of these just now, yes, they're in next, I just had the wrong
branch checked out, at the moment, so no commit info.

--=20
Tom

--+G0fH1dANrCQXxV3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayGusAAKCRAr4qD1Cr/k
CpP/AP91c4F8oTgM3URBm3GLNJFrdJ+9tFUfpyFtfM94x1BmJgD7BEOjjTFaO//8
00MLVUZrx7COFu8uQOuUMHdUlofCGQQ=
=Dvw3
-----END PGP SIGNATURE-----

--+G0fH1dANrCQXxV3--
