Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C3B606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 15:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BemMa60K;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=WPzJFBCa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 09B2480D86;
	Tue, 22 Dec 2026 15:20:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XcM4m4tcx3bT; Tue, 22 Dec 2026 15:20:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6BAC380C86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797952853;
	b=Dgz6OOLfQS34W0p6R65kcpQd2Pfgas4Zhk0EZRsoz0NAfJCDK8d/yMUMpgZUegRijmDx
	 M5NetddNv1w4UVsqgPwy44Pvz+UHRxsO6tI1kVZE91ESfYOzMcxQ44HuzVK88sTahkMTu
	 af3IpRfp6oEEHWPS2AIb/f0LePTNDTV7N1mlZ1mF69gPnbDB9rLJLQzRFJxkdUU9FRdkt
	 gqBJ4jrZurbTWXmfkpjYvJbCjm9KdYIGsx9j8+xSR6ey7OFsxPZqiHslYjQXF+rz92I3U
	 qHq8BbhhrgKEcGazBDTyolvdcbOPCtKqjYmJ3kDAc9lTOwuTpKUm7h3f9Yey/KtS5VA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797952853;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rlRhPDUyqK7q4Vyp+O2a6ontTe5oFPFHp5NfO3FP+Qo=;
	b=IEzFf4mQg0e65yHI/ps0lY2I0rroAPk4uBwFH+m+3pqbYvvqmCP82qLkVcfH0QN4mJv5
	 t92eHfsVuzS1++saWIfRrcEiEou/CzmqdkZlsnHn9VEXKXcUv1RbertMH/vUdkxLNnhnE
	 cczCPtxOFxGH8KOYGfYfMmkKoquszHUUmzQ+3SDxxoofOJsmIj4i+3KiYAy1mkYdIeJdN
	 +RZabwQZ+uBhQ5FmKFPT7iIeAFscTmIL5Xa8EE5zCSBIzyahN0Sydb/Op/kI+c6t1sBY7
	 AK5XVhXxibSmuFaxq6eyH154zjNRj2d0WMNfB4FRnI7yBuxoaL7bsLPuf72JAJx8psw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797952853;
	bh=rlRhPDUyqK7q4Vyp+O2a6ontTe5oFPFHp5NfO3FP+Qo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BemMa60KoE6nSfiD/G6HuRe0lAsjeJq6wu+ryNEvMOaEztw+9PVxn06Zr7J0BVJmG
	 arZutL8jXCHewjyRokSkei952pe4F/gzSPX9yWFFFUfICxMHgZqJ0QrYeIlHd/Itdb
	 vJOXEIKVZePL+PBCzPzEnJuJdqrqiiT/t1rkk9FEyITJ4ppH1sBOON/rIuaTXLgB4r
	 tZKofKPvcA7DPEIapuFa+W9s3/VPa0Z0icoTpRwXbDwKekAn30u+NpkHQf1MVlA6Tr
	 ftiqwWF6LseQqg75WUo2F3gsQlRCJGCUELYoySahYYa770LAgxSyubE47vYoOm04MR
	 r/TxQ96WHwgZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6BAC380C86;
	Tue, 22 Dec 2026 15:20:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B58BEF3
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 15:20:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A765160907
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 15:20:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mz-U8Gh4IQIc for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 15:20:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E4C2F608FD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=WPzJFBCa
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E4C2F608FD
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 15:20:50 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-7324cbf4783so610074eaf.2
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:20:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797952849; x=1798557649;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rlRhPDUyqK7q4Vyp+O2a6ontTe5oFPFHp5NfO3FP+Qo=;
 b=WPzJFBCaM8/bTQsxdjMExI8LbdlWztK5SYtcIuf2AIT7I9C+OChU8bwy/QZA4k8tgH
 TNo4zoBLzRRIz+kNpPGV95+xQvxOFoLR1iagAavfDd5B7UgOyogMaOhS984l3WEvqhYp
 TMsrol//ALelPajdRGcysnlQ7O1j6lBRB4VMA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797952849; x=1798557649;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rlRhPDUyqK7q4Vyp+O2a6ontTe5oFPFHp5NfO3FP+Qo=;
 b=X23rPEwL5MO6JHh6kgxwDKqWsSTNavlOlVp8R8QY7dODOT6eSvt2vMbK/UAkF0Mged
 EOMT9zhLdOfGhgxSh6dC+3jCZOBv1QKW18aspkI9Vx2f8jbzDVzrDAyy8sSlsnl1NzYV
 QVoPyMUjF6Cf9yJjWPigv3tD13SJ6ANq1KnqF0SC3Lmf1yrOWah3Cz8x2JwesChiNPPx
 tQRFCt9GseXKDnAWpmO8AU03epbxAIUDeL1S4TlP8VSg24hlRfg3pC6fA+nl9CRk9+b2
 I0pX9UU+Y67wvHUWB9k2ZQAutBLQQDQqsjLuXcUpzuTooQwNdolftHzRJfl6nEntr0kD
 4yPQ==
X-Gm-Message-State: AB4q+uHbrZaiIsDA9T21mNGvuq4/GmMyI+HVV11fdG6Sucyx4FTCDl7i
 IphQ8NszMNp4ykib/valfpqm/P2baDFMcqC54+EyVPQVxONkl/K4KwdOukZDjHPtNUI=
X-Gm-Gg: AZFdTZfIS5Qh38cfmc81SOAsTwEujH32W7HncrW8YJfJzswQiOGXhe0tNIRBm6vKTaH
 U1f/vAuv5JhR7iTS9tdhMIl04Vtgy48uim+4nlDG04I3BvI/8BCI+PKYtNtzlx2nplgjadoSuAG
 bsqjdUefZ19mS8fZ3PhoD2OyQPRedWf8OhR4jA6sfbCKIaZ3raGq92pPylO3m6KcwSYn/zqo6QG
 QFD2VT+/pLgQ3BNRdrfS/wI3JBR7ceE0VDdf74oT2YP+YaJ7sOs/BUiMN9VSWlGMfhug31W/1hs
 S7CDha3t9AUzjCOGSy2UU0nWZmaAWYM8i0v0dWoELpfn0xUMlN1w1Ja+QqJvjX56Dtd0rguLTRl
 X8ZrSz3q7PGMGDfhspWk6uHx/tpwapNtt3CzwyZXhV//TB5h4+GDQbDshIFYGRzHFfDOu+SiTGC
 KZfWpL3As12DjKCQiEdGLJFCxmTeJfJe/n1nIaS8GdL+KnXOdNHbXktACfV/OZvP+8KDeD6LA94
 eL5WISzcXw8HsNT7zYrTlzDYQ22y6Sr76lgWLJfyplM0nJ1qQP5BatITXlVEgRoRGa74RNeJ7cY
 esSrJJFvXU5NOxTSDMRjgWzAw1v7BFY43w/l7HUrxSsGoxzG6k/Fdoek7NQKYHi1thFb3ZICguZ
 hIECNjR/KKQC3rXyXi3PnBVFt0h/9LL3A+geV1H5x77uXR1VuJyBhf9eECulmA6073QqEh4gFRp
 AH7o4AILj4PutUxxjT3eGe1Jn2buUAGJHAZAUpIc5vusU+aOGG1mZk
X-Received: by 2002:a05:6820:a298:10b0:727:f320:2101 with SMTP id
 006d021491bc7-73ac400294emr1384163eaf.29.1797952849323; 
 Tue, 22 Dec 2026 07:20:49 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e60e175bbsm7939792eaf.2.2026.12.22.07.20.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 07:20:48 -0800 (PST)
Date: Tue, 22 Dec 2026 09:20:45 -0600
From: Tom Rini <trini@konsulko.com>
To: Joshua Yeong <joshua.yeong@starfivetech.com>
Cc: u-boot@lists.u-boot-project.org, charles.perry@microchip.com,
 leo.liang@sifive.com
Subject: Re: [PATCH 1/2] firmware: rpmi: Allow RPMI in SPL
Message-ID: <20261222152045.GB7757@bill-the-cat>
References: <20261222074929.485294-1-joshua.yeong@starfivetech.com>
 <20261222074929.485294-2-joshua.yeong@starfivetech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="oYqQucUiwYMXqhRJ"
Content-Disposition: inline
In-Reply-To: <20261222074929.485294-2-joshua.yeong@starfivetech.com>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--oYqQucUiwYMXqhRJ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 03:49:27PM +0800, Joshua Yeong wrote:

> RPMI_SHMEM builds the shared memory transport for SPL and U-Boot proper
> alike. With an SPL in M-mode and U-Boot proper in S-mode, only SPL may
> use it: after SPL the queues belong to the SBI implementation, and
> U-Boot proper goes through SBI MPXY.
>=20
> Add SPL_RPMI_FIRMWARE and SPL_RPMI_SHMEM, so that each phase selects its
> own transport.
>=20
> Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>

Reviewed-by: Tom Rini <trini@konsulko.com>

--=20
Tom

--oYqQucUiwYMXqhRJ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayqVSgAKCRAr4qD1Cr/k
ClzDAP96qOlIvKNBb7tk1PiwGYGvVck5EGuAYYyyvoYBQhWXsAD/RKtsxNOHov1N
/FxwU86BCW81h4+AzCETWDYt5+9biA8=
=fB8z
-----END PGP SIGNATURE-----

--oYqQucUiwYMXqhRJ--
