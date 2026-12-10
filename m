Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3747560A263A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 21:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=g0XqDkvm;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=n7IfKdEY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 074EC81F8E;
	Thu, 10 Dec 2026 21:04:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nScK6yIpo9Sg; Thu, 10 Dec 2026 21:04:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5266781F88
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796936690;
	b=gSOx212vI65tb2GSl8rdzV0fROWf4Jz8b+rA4UNsQ/mzVwRWqUKnonv4MxFAFWR6kCXD
	 Cq486EgxxiQW8siDU4b/YIg2HJ87yL+ZqL4lHU6hMOpa0iqA4hGlISPDJ64VqKUWhSjx5
	 odGtR1Mus+TpGon4oHtuN4HLkvWt4YotPNf97LNzMs4co/jShqQmq2l9a71eJ0ms+kKG4
	 msv48XeM0iADhZQ+4stIrCiC4ByWrz8cKJ7Fpsv57VVYRUqbH4fQP4YvTBqRdeSS74N4P
	 nfrPMYsY62KmxTpGZT7z/SjliwBmQWIIYwr+E6YfXzQ6EBNzIJ3IAoceyHoY8MA+2GQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936690;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=/1kbRGLqKVHqpZgyhO9FViOj7ZmLz1lRo1EfX8mUlco=;
	b=Jz3OiYk0y3TvZvESs0XnbjUh5L2r2XmFeWn/77j9VYpxqK2CNHhHsHxcU+TIWiAJxOvg
	 M+h2IZIKeOEkOWbzHkT1EesVjGh4OX4P2seLrqpRXq3PkEFWUYIDmrFp82rE5XKOvURlG
	 +6itSD7B8t6WL/xBKPKnJ7/dsCqZ7T3ep+wnvuJwNTzOi/SPmJ/885kEYQ4pjd6D97NXH
	 r6lC2UUXYEKSIAJKYhIXleAd2S6zLVSCyZtXrKniQmVEkPgugPIfSzTFdn3L8gtAlssEo
	 JNsHKjdqkHQnzGQWboTlSrn3e425UC0dPOkcxlllNMyB8eZc5FAdQvjDHLhKGEd4j+A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796936690;
	bh=/1kbRGLqKVHqpZgyhO9FViOj7ZmLz1lRo1EfX8mUlco=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g0XqDkvma1C6f0uxkmfosmdk8Zxd89yLj3FqQHNNCUwfSox5mOBul1C5B9FmZ2Iu4
	 LN+bVHFx2bzNX9StwDLId/Yp15swMMQTMWUUrYihQ0xwOUwr25RnLIWnfQtVYzdrbN
	 tJgIIS2lbWT+wqopythoeicCFq5FjLRDYW4u5sOgvHdR1CKzCQQrPjz2LQoxhoVAEd
	 +7+ZaG+C4zkbfEsL5kTv4l/Or1We+v5o2ZNYQtdkq23Mz5G921/jwSvIJzpZKpyWsB
	 fwuNtCFcMMH61nDAf0+Y3jqweyySi+4OIqQGzxLVqeyFdYFnXpakuGdOwbfq/xXtEJ
	 8eP0VfBwr6paQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5266781F88;
	Thu, 10 Dec 2026 21:04:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DEF12FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:04:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 842A260B44
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:04:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4_7j_KaX0m9x for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 21:04:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AF0CB60AFC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::229; helo=mail-oi1-x229.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=n7IfKdEY
Received: from mail-oi1-x229.google.com (mail-oi1-x229.google.com
 [IPv6:2607:f8b0:4864:20::229])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AF0CB60AFC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:04:47 +0000 (UTC)
Received: by mail-oi1-x229.google.com with SMTP id
 5614622812f47-57148b8ec14so119591b6e.3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796936686; x=1797541486;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/1kbRGLqKVHqpZgyhO9FViOj7ZmLz1lRo1EfX8mUlco=;
 b=n7IfKdEYXOWjI+viDfdD0kAeGKBC+mwurKLiLzJvDLsSfB2wb1me5JJnt6cEv36q4E
 YXL2G6dxA660/5tUDldqXWJ3fjZ8r85pqE+18TevMzQ2LMvNPDyV9cSYqCjajbO452yZ
 zuX1tF60Y1oX5rXLoWYHyz0ZuLLworK6qRoqw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796936686; x=1797541486;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/1kbRGLqKVHqpZgyhO9FViOj7ZmLz1lRo1EfX8mUlco=;
 b=JIfmlaWxx1s1arhb7pHDJGBRvTGskUooMbAtQg+kNa14YhxEGgrzg50lptvtY4j1dG
 c+DL1KlOelOzgG5fX6hwFWqoyRTuCmRkhCijqgmk/db25KROOvVvUnbu8LRnihHQLIlO
 E5jnS3ZagwWOoLiPkprXnVwL5dqg2d3EvsK3lYyyeM/fzFFu6+NPEk9zdczJgEl6nLwR
 e/CRw1YOxYt4UcWhtGsSvVrPfztXqfqGxHs47w9HyGioGWMnzYB5pJD2m6hSR+57CjLA
 vOW0UpDc1NFCwDduPjIzWCw+lJ61a4bv36OcbpuP138sUSJgyCQy4BgfRGua0Zyg2F+z
 EXng==
X-Gm-Message-State: APuU4Z8/XzNZ5/e/VaC2KYMCItaQzGBZVNHWV1Qv7WiG4jH2hmFmSQCw
 HFVjW5Woc8ckSokGME+wztvWjMipbU9TkjBywcZ76Gd1xYN0bRJFa8rvhMY4WFiINfE=
X-Gm-Gg: AZFdTZfJvcYqSgfcsQqs6Fbc0MlxM8EARYjrucqb0O4X2xf2KRdVMN2o5+myydqdinZ
 2C37bvobXCNVfKy9lpOOpU/cvFcA+4FVRRWAiv/G09b8cvyBsg9YCHyRtNIMRjm2deprQMmY7vU
 jCjGeD/seNQxDWYdfpHNXcDQZx8OFNL9RNQ4O7Rc6KXtEFcT+j027gPsGBVSf/FwsYXPtkKJPEW
 gGwMMLNoOKFtEwulq8wgmhr7T2p8Gitvoz+JIWDkDxEP+h7ylSsNh3TQgUc18jAkUVjwAdeqenG
 2QEiK5amuKcUNiLH0D6mqALpEsxBKGn3p21RIoZG1QaTh5emiPM3SM2gOSyswY1hzOTT/PhTOha
 Xvufz/7wXzXbautZKmdsLIaTieu3DbNYNb+lEAG6BPOok5opCF42XxSfcx0/N9UfRZA3KgleybT
 yyavGty2l6XHryEfaiJxfBbb7UfETiYgP7bwvoqbbiL45m9t6sk+Ipavgop9Ejhw5uBMhxl0xSW
 7qs9/OpV0uRc2YQRl5fRtCtZNxKjkXFdz1bah10Da5ovD2j21cJQUlr9h7VMLGZeMLgniDGyQj+
 1QKGz582rewVeMpb4DjkG2PHYp3rg6Ljap7z9WfMSMGmmh+PY/ubWwpbBglHLlbGeNtOd6V//kd
 0brFAHRM0x0iKkGJdZ3fzR3JuBZnm+fqkFdfd5oTgHFU35JQy2gklHViEMt/zzw01GMUXNerlpA
 p7jD4SL3htZ5c/w+N6D+kBnKJFOmKm2NDHpvIgpg4sKnwpS4JX1iya
X-Received: by 2002:a05:6808:19a4:b0:503:8f9d:f11a with SMTP id
 5614622812f47-57fc625ae94mr701033b6e.29.1796936686382; 
 Thu, 10 Dec 2026 13:04:46 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc9546f0csm55145b6e.15.2026.12.10.13.04.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 13:04:45 -0800 (PST)
Date: Thu, 10 Dec 2026 15:04:42 -0600
From: Tom Rini <trini@konsulko.com>
To: Guillaume La Roque <glaroque@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Moteen Shah <m-shah@ti.com>, Anshul Dalal <anshuld@ti.com>,
 Alexey Charkov <alchark@flipper.net>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Johan Jonker <jbx6244@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH 0/4] patman: remove the modules buildman still uses
Message-ID: <20261210210442.GC3176972@bill-the-cat>
References: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="2/zzr6HveiFU7jIY"
Content-Disposition: inline
In-Reply-To: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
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


--2/zzr6HveiFU7jIY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 02:40:00PM +0100, Guillaume La Roque wrote:

> patman has been maintained outside the tree as 'patch-manager' since
> v2026.07. What is left in tools/patman is a stub plus a frozen copy of
> the commit-parsing modules, used only by buildman.
>=20
> Patch 2 makes buildman read the commit list straight from git, patch 3
> fixes stale references and patch 4 removes the modules.
>=20
> I hesitated to remove tools/patman entirely. For now I kept the stub,
> which only tells users to install patch-manager, as it has shipped in
> just two releases (v2026.07 and v2026.10). Should it stay a while
> longer, or would you prefer it removed in this series as well? I can
> send a v2 doing that.
>=20
> The patman references in doc/CONTRIBUTE.rst, sending_patches.rst and
> .patman-defaults are kept: they are about the external tool, which
> still works.
>=20
> Tested: buildman -t passes at each patch and buildman -n -b lists the
> same commits before and after. The other tool tests are unchanged.

Thanks for the cleanup. I think a standalone follow-up to drop the
patman references themselves is a task for me, post v2027.01. I'll leave
the reviews to the people that speak better python than I.

--=20
Tom

--2/zzr6HveiFU7jIY
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxsT5wAKCRAr4qD1Cr/k
Cl1CAP9LFH0jHI1gsjf1x1o3D/iJXK9fCwJ7+CvxEEnp5p9q2QD+NYGVen4AgsZW
l6cejWYndBJF/9qNCiQZcEpalFBRnAY=
=sPoW
-----END PGP SIGNATURE-----

--2/zzr6HveiFU7jIY--
