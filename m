Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F21606A33F
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SApBPuVg;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ZSh38dGe
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 978D882345;
	Fri, 18 Dec 2026 18:14:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QLaF1RFFyF3k; Fri, 18 Dec 2026 18:14:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DBF9282351
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797617691;
	b=lip+C7MjH75ZyexnWKMZVazNxyznIkfucCa/8nyLi7h2J0IwbzxrVyHRFuq1ZesmpoSa
	 5IEKbrARuBjCLntR/YVj+ML856RYIfLRCy3mrxd3CSVNmK/8GL+4CSbmlwGNq58DfdV6g
	 XivMjvQ1EtHGyz/jBlIQUakRUduRk3VxqHIpMR+LH6c4py9uSXv2/22WTac5vBbxIMMsY
	 sd3p/TLmX6s6XSxZPO2y/YnXi9DlaQqUuL1tyHGMHvVPCHMbcSHteTsBrq8Z1P5RWa6W0
	 c0+KZKAinmHU5zDOcA/DBQsjXPZtjDg9RcSF4v1DMrgOWSSR7inA8vKNSK6GtFSWslw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617691;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=QbtZJnz59uq89PBWtIYukK4t+PBmg9i88t9UAw4ZMm0=;
	b=kDrx1V5zcGjeKKI+0vekRY5C+w35FvBajlpK7RKdpZJidRqrekKJvfLWrluwKtE8fkjp
	 HvIY6ke9j1sWQrgTVepOA2B02PplOn3Th70G+CP6G48uCNPNKzG5PWCpHJDULUsJNCVxW
	 LT7Z6UBNbkcKLAMoVDJwpGtE0Uqm+iHN1DT0xiw7P05h/fXUFwd+KgQQz1SkGE58LgvwY
	 5udVVe8FDN247e3pnwXxNtXC1uAMgWkUiRPhvLXBZ4H3NIaF5qtvzq27HTbwr5BrBvIld
	 wWIY/BzbPCphcSdi0KZT3rO6a27IkoNV0SxkxvMcBsK2hKTmAMQkHr6EWTUuHe6NpdA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ZSh38dGe;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797617691;
	bh=QbtZJnz59uq89PBWtIYukK4t+PBmg9i88t9UAw4ZMm0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SApBPuVg2H+9ssHHkoeJSb562m4Y1bVFhDE3zuTyImbefsiwREbQErDD1JsmAECcB
	 7uiDIKNqXZNlTNGsKqkaXLBLmyx5N389metzglyJgNpxHylWqyIsbK5POKPI0Z1XAy
	 2w7piTkBoNCpdDzR6VKRw16fay+lvDvVcYLjQaUI/+7ZIxUUXFHtbHiaHtSA4QM+ne
	 AxAVY7FUDtmzroMzEIg3/pk5DrmIqJXzeJ3nqy8JFNJqWTJb/w26aNL2X6AxzYRzYO
	 K/eFNDT6dqdsP5WoCW0xFfutVgS96bHwj3sIarWU1EByuaqAM1Q7+faFRliJsm27Ph
	 F38QneEQuKrLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DBF9282351;
	Fri, 18 Dec 2026 18:14:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2CA4B25C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:14:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8851A82351
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:14:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nTIsnS8fmXyU for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 18:14:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DA12882345
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::329; helo=mail-ot1-x329.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=ZSh38dGe
Received: from mail-ot1-x329.google.com (mail-ot1-x329.google.com
 [IPv6:2607:f8b0:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DA12882345
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:14:47 +0000 (UTC)
Received: by mail-ot1-x329.google.com with SMTP id
 46e09a7af769-865799869e1so1441148a34.3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797617686; x=1798222486;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QbtZJnz59uq89PBWtIYukK4t+PBmg9i88t9UAw4ZMm0=;
 b=ZSh38dGe6waWyJIAefAeGZblG8l1tQF3/ppt0TUYROzlw7ojObXs2w4xSU8AN3zNz+
 XzrYdjkR+XvU8+LgI9zlxpZsZxJhgIc+9KksFIoicnUvciMa92p6DFXrhyPCtJgpYha9
 In6PLnVDdhCnWFQwqSvchPfvlzYY6AA8KIIYk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797617686; x=1798222486;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QbtZJnz59uq89PBWtIYukK4t+PBmg9i88t9UAw4ZMm0=;
 b=dpXQU0xqmk5RSQYeMqbxDKtctbX7vx+i7CrZyOSlk+xJ9td/DYIak8q6qxjBaLcyZ2
 6MtKusa1WjADuXNipH/pLoVw91mx2bEDbXGLeoKQA84S95OdHuGPphl2x6WKRdA3UJXv
 T61hXEkEIk10Xcgq6/8/C/fMtTL9/LVDIbfbRrk3+uY1mJAK2uYY8BWbjX15ZIdF1NX7
 a5QZ87EwR9NgvP9bgbxxX7Xt/MN2iOzJrmUEcFapRpRDTW/6XbPkc/G4ZndNrEFcFqbz
 TMy7lK1sEbRD6n+iQdb3dDfpzZyRCA6QigywUfgZsMPyRoB6DOECOI0V2UNyeDha1RL1
 JQoQ==
X-Gm-Message-State: AB4q+uGwRRUpPsyAgMQYrwQpNfT8pr91mIoki6wqqiY5AftLmf0Iz9jd
 2RnNp7X77ArY0m7t4tGTfICMP3nQuuQfBaNJK8RjKsJbtK2BmbihB1ecUXzUUIemADo=
X-Gm-Gg: AZFdTZdix3Zgeyd2Auik4TCK2ixN/FnTgCelBQkjGuXx8afmQ4y7hb2XYIBK6Z0QK3b
 0A1K+XdKVDWnph00y2QqV3ytUQYG1V87SOGN5kt8/PTlfiTVt3Vr/s3hu49pvYndOOkc/Pvubm9
 dMwb/KUuFo4QMNuRAJob8NAC3E26wl4CipRUjotP5utFCSfHsrN0SH2gp3Eij6qG+vYsEIRNBTa
 b63yvoPhav4VdzYPSEt0kcROYsI8HIAuAll1FfCdogNk/4YSegRA8F3qVZND4+716sxQIBIlYEA
 8CenJ9iFASFZuv7I2+aF4Q0O2qvpImfE7fIvAdCrJGm6C56pLay4MAsHLxRmWB/hVzLl0fYuMXo
 r3Z3hq18wSmqsEjhjeKWdd7VdBg/S/1cQZkmYzizy7fQI+oB7I5EVBr4WBdyoNB4BzTzjCYfhTe
 Gk9yFJAJBHHQXd//JKyvn44PBhMMoeFXo3YCs9CGBasPs5M+DY0yiozl7f5IpjtGFXRNCqSBPHf
 +6Z8sYgf+HLOc6Yq7gyirLNvrLGopeXOc7yb7dizQRXOsA5kog0poSXSnhO5TO41revM7nhspzp
 YJrQ7SqDKyHhL6GrFdW2lf65mRFKCcJ/Tvf0W6+AaTUWZsT/whkW6kuNttdCxicY4ALrINnvirh
 gUmpk2kBBbLKVAaA17NY9tYupak2UOc5WA+a7+uY+gBudX8nIENt/BHw/bZTXMNS6xMWm5C3ZzS
 xVDHFHj8rcsWP/Jgw5oJjJ8Q1xSNpJegZPbXBzuqt3t5w6vRL+n8re
X-Received: by 2002:a05:6830:4c03:b0:84e:4a6e:5ced with SMTP id
 46e09a7af769-866304bc520mr5301787a34.19.1797617686560; 
 Fri, 18 Dec 2026 10:14:46 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8659614673bsm12334047a34.6.2026.12.18.10.14.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:14:46 -0800 (PST)
Date: Fri, 18 Dec 2026 12:14:44 -0600
From: Tom Rini <trini@konsulko.com>
To: =?iso-8859-1?Q?Cl=E9ment?= Le Goffic <clegoffic@baylibre.com>
Cc: u-boot@lists.u-boot-project.org,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Fiona Klute <fiona.klute@gmx.de>
Subject: Re: [PATCH v4 1/8] env: Kconfig: Only offer CMD_ERASEENV with an env
 driver that can erase
Message-ID: <20261218181444.GU3263933@bill-the-cat>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-1-65d35a7f7e67@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="y3F5dDKFFpxXz/E/"
Content-Disposition: inline
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-1-65d35a7f7e67@baylibre.com>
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


--y3F5dDKFFpxXz/E/
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 10:47:48AM +0100, Cl=E9ment Le Goffic wrote:

> CMD_ERASEENV can be enabled with any environment location, but only some
> env drivers implement the erase operation. With a driver that does not,
> such as the flash, NAND or FAT one, the command is built in and only
> prints "not possible".
>=20
> Add a hidden ENV_SUPPORTS_ERASE option that env drivers select to say
> they support the "env erase" command. The drivers that implement erase
> select it, and CMD_ERASEENV now depends on it, so at least one of the
> enabled locations can erase.
>=20
> Signed-off-by: Cl=E9ment Le Goffic <clegoffic@baylibre.com>

Reviewed-by: Tom Rini <trini@konsulko.com>

--=20
Tom

--y3F5dDKFFpxXz/E/
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayV4EwAKCRAr4qD1Cr/k
CrxQAP43m5LgZHEyHnJppIZBp5ztiuKFLiTFuEds0vrYR+kmzwD+I+8XahIfwlNX
xxduSt3uzoxpcGztxgm1z73CKn1VLgo=
=RcqL
-----END PGP SIGNATURE-----

--y3F5dDKFFpxXz/E/--
