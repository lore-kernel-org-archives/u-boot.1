Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E8F606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 18:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=b+dGD++o;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bt4+D9hr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BA55E80FA2;
	Tue,  8 Dec 2026 18:02:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uLkkUI1LhhwL; Tue,  8 Dec 2026 18:02:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1F41C80F44
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796752938;
	b=MecC0Df+6VVhyeSHd+DHHh+OMR5QDi44zjFShOH6F/gL4tB2RY6VEBlTYNQlb46ozqlg
	 uvLUFYGq4z7DNvpBJC8h4HHo3JHz907lwntQTX8EVfedb/3XfCA+II99wEIkBwKUK0LR2
	 E9TaSJH9XpMFsT7xKCXv1TTe8fIaagvTpAkUTRQpaAiTwPwXTTcrXXqJ8kGWcKECn14zl
	 /onNANEKIT/uhA8ua3oM5PSTLQpqVNK1PSGEF6LJmZjyJWNBlb4foQgma+fJFfvIb164X
	 CjYvXJ4UDeR3c5HmcsuNOO3ZMxVhJgSzTT71oTOaWNzCqWuIz4n6VL+9haM2VxVzsMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796752938;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=DNtCKBQ0x9VQjQ0vFsnZuJ6Y8ZAfiKpWR6i/HYHppSU=;
	b=DArPCqf6O2Iygu+q4xijxjrnLXT8fH+MZ/o0v+W3++uyH3ntIGLIj/zoauKSbsn+mkwT
	 kHzh4DzbkAm2u5xt+QFdoG6btc9r7AgE7y/I/F8KSvS/7yUns1H5Qkx7BXCkOf9LGTAuZ
	 CKkzKRbLYmlnAwqmw/n1WsKZFqYoTmzd+zC85/LuiW5wjkwZ5J+854ayQ9DE9w9NHrSuQ
	 ZZixWpFYGjoGNcKkN1TuJfKTF9isRV3RRJqkfRvlZmLMdDhbAWKqG2xULBV6sPMfxsZHe
	 1YNO/OXiJTunG/XkbTnp1xz7OXoIV0tdqBgqwiM0B0iNURBaRd+sr4/EqJ2/ihcqi6Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bt4+D9hr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796752938;
	bh=DNtCKBQ0x9VQjQ0vFsnZuJ6Y8ZAfiKpWR6i/HYHppSU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b+dGD++oGnldvhVGm2OLVOv31RbFbyxIyIJ7XF9zo1MEExWHLic0kbjEBPmKUeqt8
	 PZrkV8yyj+ix2LPPwentF4rquGJRo3M/9z7FWV38n87azmVqbUHksAoznSVl1pHL9n
	 rXlcCHXmATmlhayzOC0edW5CrxQhv1cuGW9M9uqvSsr18wIPFPVzkxKM9qtS4mJ722
	 OH3xz93UNjxOnhUpaZ487I3T4AUNhykeQomzJcxKVFGIwti7aPjB3oXppr1bnQkxNw
	 LYgIDP3jWoInOk1ISnFJJID1xRZO4YbktPNVxdblGvnxGuKwVt0yYgJRWTahi6PLMi
	 MIWIG9PfNN+iQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1F41C80F44;
	Tue,  8 Dec 2026 18:02:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 459B3317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:02:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4376E80F44
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:02:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QmhQNWylszYD for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 18:02:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A14A480CDC
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=conor@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Bt4+D9hr
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A14A480CDC
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:02:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D57E1444E5;
 Tue,  8 Dec 2026 18:02:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E8281F0092B;
 Tue,  8 Dec 2026 18:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796752935;
 bh=DNtCKBQ0x9VQjQ0vFsnZuJ6Y8ZAfiKpWR6i/HYHppSU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Bt4+D9hrQsXLb4FcOp0bkXW/XzxJtLBSsCDeAqeWqWqxpRVafR1ybWcQlhY65oqTJ
 hUZH+geL9Ln3Www7z6u87vLbPVkgZdsO45CpnoxIqPgTVYRoMfwa5FJ7BEXmcpbkE9
 sjNmLwCavdRCTnyzncipdie6cn8fQBSB6ILtgxfFSkr6nmbXRMdvGiWzHTuGqs2Nsm
 bcc19/G51zbMzSK+IXLyXIYZn2KEIiwDTw5oaFHJBT6KIJObBrWpABy9uFUCtnVkfY
 jr2IhklFIyKDIe7y1o3UFYmi8WNpZiLbPz0MFffSOSxe508hPxPN8tGrQ6UR8Hgc4D
 cr8u7NBUlCF5w==
Date: Tue, 8 Dec 2026 18:02:12 +0000
From: Conor Dooley <conor@kernel.org>
To: Jamie Gibbons <jamie.gibbons@microchip.com>
Cc: u-boot@lists.u-boot-project.org, Conor Dooley <conor.dooley@microchip.com>,
 Valentina Fernandez Alanis <valentina.fernandezalanis@microchip.com>,
 Tom Rini <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Yao Zi <me@ziyao.cc>
Subject: Re: [PATCH 2/6] riscv: dts: remove dtb build for Microchip Icicle
 target
Message-ID: <20261208-lining-skilled-adb725004694@spud>
References: <20261207102247.66878-1-jamie.gibbons@microchip.com>
 <20261207102247.66878-3-jamie.gibbons@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="KTmhaVte94cV31ef"
Content-Disposition: inline
In-Reply-To: <20261207102247.66878-3-jamie.gibbons@microchip.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--KTmhaVte94cV31ef
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>

--KTmhaVte94cV31ef
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhGJAAKCRB4tDGHoIJi
0twXAQCTLRZHcyzhKUQOGvKSeyZlMyWqMp9MH2+R8U+St3K+PgEAnyKVnT2+GYQX
g7QMIYiWRBALk7diU8hk6tNjOGPNNgE=
=buY/
-----END PGP SIGNATURE-----

--KTmhaVte94cV31ef--
