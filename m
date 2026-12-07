Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABEF606A33E
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 14:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WtYSk+QU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DH1adAGN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F06F280E58;
	Mon,  7 Dec 2026 14:42:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YWwRD0DVi90w; Mon,  7 Dec 2026 14:42:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4EB2A80DE8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796654535;
	b=it0IIvNCC6yubqp7jSqfFKFBGVR1eWNtbXyY9Bwhekih9km3nD8rC37EojJxIALxbkP0
	 qmOB5ssB/XpEuX6h7xl+Rs5PdvCeiQy7rMSQdDxiTFyFIY3Qlg6KMxdjbu9lFESmPhPsf
	 JyRds6KswZw5mntSGS2LtTJG2oxnw5D9R6dXqf4LzFcPiMqkT72N/OJUUkcOir5kY0gKi
	 I9QDi1w/4XCEpUJ5N+qH1WnSGXrjjbj/eQLFyPMEGLJAyTCyIwKbajMNR495sQtsJVe7J
	 ZDTYNrAX0NdRK8zRZTKNsvqWkOfEZH7A0/KUuTL83/rgyEGhj62I7UVyzaXn0/VK5wg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796654535;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TRePCAapObmjHb865vUNGYBt0mEnKMklrfQ6Y6FfoVg=;
	b=bw7Au+BOMgqCc3f6J99C/z6AL8djML9Q0lJW5BBKQB+FdlvilTlT2Q7lhJGRQCZx/p8p
	 zJgQojPv4CTATx6DDpK/BZ47p76lIB6i9gkh5lTUMm/IWCjJIIXZ8m/hURCaarEQqG7Y5
	 U8L9ZcrFmwwTEAKF6yQ+fjUrPz+6ryoVdJnrbQpeaMKbrfCbWJnETj3OZIp2J60Bfk5AH
	 NFfR9bhD5n3+JtXaLX3MgwcPzEO6GqLwjN8MnHhRyUt7OKvLJmKvUFPTjLhkT3rOSejzk
	 XI3aqHTZHVDcHs5EtOBiXp6Idzedp2u8byLdDWv8Jd4Ee80mLXPxQJYkignmXS3npPg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796654535;
	bh=TRePCAapObmjHb865vUNGYBt0mEnKMklrfQ6Y6FfoVg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WtYSk+QULiWFtNSYcCIvjk4SxOqp/8XiBw+rAo+FgoCspLIVtYtIIGZFBjWc3TQH2
	 f5rCU30CbwhnZAUMkG/v0vkOHhPhciueSmIZ+Oo2Uq9atcvI0DkE+rsmucxq56rZDO
	 45vl3Kz0nPLfUt6EzHt4jSzhw9OXJa0L+LOj4cQskgXjrjYNn/9J6UZDe4HNwBCveL
	 wmjdQeMnRDTmYUeSWc/NcE1dl2iLFnN7zmdQ/WNk+eBfn3EB5+JaPT2UE9XxN1sKFy
	 kFOwg0XT6TUnFYUWbXb7cqk3TLCmde5WrHEGZVwA0zOhLQhHO+SWLHkNM7wZNyBAkq
	 vkSrX7rFJvc/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4EB2A80DE8;
	Mon,  7 Dec 2026 14:42:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 42B07372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:42:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 343554008B
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:42:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4RTi1Or_-km2 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 14:42:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8A7A940085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=conor@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=DH1adAGN
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8A7A940085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:42:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B47E40A0D;
 Mon,  7 Dec 2026 14:42:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 127BD1F00A13;
 Mon,  7 Dec 2026 14:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796654532;
 bh=TRePCAapObmjHb865vUNGYBt0mEnKMklrfQ6Y6FfoVg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=DH1adAGN34NjQA8JTNASPcV67eV3+P531Ru1hSxJ55L2nGROK5JFlXXjAGB8Ltqrz
 X8k9xIn88OKz+EZI68j2uYeT75EHoCQy7GIEwt31asLp+vfNGciIYp1UTQZqw2XzuG
 LPNIiDSqwjvcI86kV9aYmn2ZNa8l03D49tGqrD1EcEv41Co2R5508ZA3BFrnQlv7jG
 fndm9FX87hQz04lqeiELEBnSLXw1k2Z8UlLcQuUry/Tlmy60iH36hD3jbUi2sLCoD+
 CSk7oIk9oPAzg4jsHoAfAReyd925VNUopi0nSnJVWrdPZGaHyeTs6Fs6U+tQDWLfLq
 jBKvk9xMKHHFQ==
Date: Mon, 7 Dec 2026 14:42:08 +0000
From: Conor Dooley <conor@kernel.org>
To: Raymond Mao <raymondmaoca@gmail.com>
Cc: marouene.boubakri@oss.nxp.com, u-boot@lists.u-boot-project.org,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Tom Rini <trini@konsulko.com>, Yao Zi <me@ziyao.cc>
Subject: Re: [PATCH v4 1/2] riscv: add OpenHW Group CVA6 APU on Digilent
 Genesys 2 board support
Message-ID: <20261207-pursuable-confront-869388a34ff5@spud>
References: <20261204161628.1007595-1-marouene.boubakri@oss.nxp.com>
 <20261204161628.1007595-2-marouene.boubakri@oss.nxp.com>
 <CAMDkj5wqc=y+RgY6ZE9pe1aGfa67oWkd26UhPMx_1dNj0yYxCA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="ALHN3BAk0UjG3kj8"
Content-Disposition: inline
In-Reply-To: <CAMDkj5wqc=y+RgY6ZE9pe1aGfa67oWkd26UhPMx_1dNj0yYxCA@mail.gmail.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--ALHN3BAk0UjG3kj8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2026 at 02:36:42PM -0500, Raymond Mao wrote:
>=20
> Thanks for the changes. It looks good to me. Please apply
> 'Reviewed-by: Raymond Mao <raymondmaoca@gmail.com>'.

Please don't provide tags with odd formatting around them like this, but
instead provide them on a fresh line with no adornment, so that tools
like b4 etc can pick them up cleanly.

Cheers,
Conor.

--ALHN3BAk0UjG3kj8
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxbFwAAKCRB4tDGHoIJi
0k7sAP42h93CS7XO/ij7WU74lpNBrfWo2OcF+OK06yfqQ/EDoQEAu9L5n2wPPlWs
INjIMTd/apjF4xdIZ7/ffJv42sCfHwc=
=oAeM
-----END PGP SIGNATURE-----

--ALHN3BAk0UjG3kj8--
