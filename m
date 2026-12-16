Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5053606A32E
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 16:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CJK75XIe;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=jwFGtgsp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD83660AB3;
	Wed, 16 Dec 2026 16:08:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zqmBDvmZDzC1; Wed, 16 Dec 2026 16:08:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DE42860884
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797437300;
	b=kdBB0KjsrGiejO2lgm7N0ExgpSKdUFsJYDBoCf3eZFsr5z4GD/CpqmZVsDauHxKNtXGj
	 VK0BthHQlr2O+SV3cNN0mLlUl9eafi2ZS1MsicZ2pF74jvkR1GbBiDpcejDlMNsFcEc2J
	 fNzid6PsIE4jy9oP+jcDXwQ/gMh/WHMIC9XlkUp2RktTtfS3eX1M6UVqOta0fkDfLi8AA
	 TevncHSzzPegfY6EkZLNRnJv0P2WyFL3rmYpKtgbI0+cQxgDNwb7spXBe7NmzYUGKhGDv
	 z/YV+d4yJgLfjn9R6bSGdf1LsjrHiN0Qyzv2g/ZHvsPcsk+7JKS2eIXj0GVMiy3xH1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797437300;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5J0oWGsxhh9JN0XQKJdxxe/1vWNRmAeGacTxAKuoD3Y=;
	b=lwvc1UwDWcKa7/Jd2C4A8EuZ1vRLSMyn2ITF14HcwGr6UZse6ysp+YNv51lu4cnsJLH3
	 C5VsMUNcGhEzppWacQEehOA0kCBX5oNQb0F1xWkHaiYA0mnfgCgZ7ndMGl2KzjFZbj+X2
	 WA4ExxD9v1SgtqqkjFsPHLKizKpavIeFn2wSjQXchLk4QYEi7ImBAIjCwWDtFR2JuxPZo
	 3jwJZnL5r8mGzJHjt94/eiFmzDRRRyRjpVqoMpiUtkXuvI+q2/Q2/0qD2WaLAylNU/7w6
	 k0Aktb70aUkGUKTNWj1gAbOXn4segzkyUueUapffLy6cvIAhRFEMgh7L3ujMrHghK2A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797437300;
	bh=5J0oWGsxhh9JN0XQKJdxxe/1vWNRmAeGacTxAKuoD3Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CJK75XIeG0wmqsIA/qXSBDcFjqucCvZy0e/Nj0T4/zyo7qd9fFCsl95AhWXdi6BAM
	 yrCv8EzekWCS0lv74Eqh00LkzUT1hX5fZ9ckALgi3tBpClcu1TbmMm6qKlrZ0Dr/5I
	 jhIXQWkvVP5Ye3ab4CuaAcO72V+BDQgA8Uw6VY+kiYguqE/zC1dEolIUFlU1a6c9cQ
	 /+DWWDcR35qSXSLMjQi0E+JCM4oHRAxNS7DF3KhO1txUU5Av/o4Pjfu88HKpN/acUo
	 35CBLZkwmdTPTiXkFau0wLGyoGP10DA/15kt+b9aM3WpJqdBW1Db2m6Vv9u2JGwY2O
	 aHlBHSEGMpPwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DE42860884;
	Wed, 16 Dec 2026 16:08:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C1C3D1BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:08:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B399A81E64
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:08:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0oh8mH3AYrsb for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 16:08:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B672A81E5D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:32::b"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:32::b;
 helo=mail-oi2-x0b.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=jwFGtgsp
Received: from mail-oi2-x0b.google.com (mail-oi2-x0b.google.com
 [IPv6:2607:f8b0:4864:32::b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B672A81E5D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:08:17 +0000 (UTC)
Received: by mail-oi2-x0b.google.com with SMTP id
 5614622812f47-53c4858eb76so916857b6e.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797437296; x=1798042096;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5J0oWGsxhh9JN0XQKJdxxe/1vWNRmAeGacTxAKuoD3Y=;
 b=jwFGtgsp7xTZDjBO3+zkOXffA9m6EUg76uD61AXGkc8F6/0f/1wd5jIbHbKGZNE53R
 R4v5YnGQBDkoia9aLl0KZWAiIOyHDPnm70uB7Dc2YefdioO6Sn+zBseqeQRDmrJ6ZHV+
 Cq+XdyXuNFpnNPChoSZ8HHNOS6QeET+mJCsZ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797437296; x=1798042096;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5J0oWGsxhh9JN0XQKJdxxe/1vWNRmAeGacTxAKuoD3Y=;
 b=PczLP5HNVJCku0Wr+Rn//oDdkgXr9j+qyEAPNthBdboaxBxNQ3A1vZv8WlEiQ7a3PQ
 mj6tnz4x/mgn4RpC4j/idFlX5EFHlSBSjLwQ7XWFpatJgjaYuBw41um8wZSbzS8dWDH9
 bLp2iFAl2Q+3XSvnQODMrQJicbclBJhVnE05eESPwsXsR78XEtAw+8HyVBdZtUsX+nMj
 2h8LbMUAc5w5RgqGpPJnOaU42G6g3aAd2fhE50OQ0ZxXovOlLil2hysSpzFpmWMiboJA
 6tN4FE4AIrSwzNHvPtbOvmkEBKkVGzmbekuEGISrC6mCd8O6Y5UvzSoTnA2J4cAE5nkV
 fw4g==
X-Forwarded-Encrypted: i=1;
 AL+hErEWpuB9VNod6DmBY5zaPXyDYkthsoWeInW2c2/XLbkcBCKmw+/0gHvCeH9ClEiA/CzqWFlo0OI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHQ7GlxoMJtVdqHC9JnLLrO6dA+PQnsY16iF60Q1zAm9IR/H02r
 puTUO/HCcmYrvilYdBSRnoHaMCoheiLse5lBrfF5QpnecMJZ7fvJWZDS9PcqbfX5M5w=
X-Gm-Gg: AZFdTZdgERxhqxWaC4UCXJaTwavLEUw4EcnzcJ5zSbBllczMsqhdD2upOJVOLrobWj5
 1rEwu5dyJy2tcCs96sxdywSxpEAhFlhUuB+/alivL1VCfqXvQ07T2P+oeuBNxW8nV+Q/NJOuLVk
 a61W4hIJrfCtCOTD7IBtbmSTjJzDNZASQz9wIB/WDt9u0rb0rOATwGCACWU3vYuL+nMnanMIV4m
 1y/S5mUokF8foLXiaxeEKuUwLyTW3YzvhvPuYOwAMcnEAcW4FZH90tWrusQM/TPUuV3GIDfUh49
 +PJ9quy8jw8lZPHFCJXLgiwOsCkJkDI6gwYLDrlIpInq0918ONWH5jxwvyyCTWGEp5Oj9F74Xj9
 ntI5dM/GJcUtqeH0fjuDvhh5lVhjMg2RI9dzJV29jyE++MnMeOwPURMeQS7mxdNpnVNo9OVmtoZ
 /VI12sUfPrj3fqs+BmbyL3/r1VuzoHpNH2Gct2miOQueSXNnBY/sN+oFpwuSPKSZXE9LLqyGunR
 YpoPT9d4kPQQmZZvUYZJS9i79ouRknOmcfrGPdrU0nYjs6+bFCDGRIv1ktLrkCaYritG6oS2BXR
 yQCaDJgc7JTZtMXEa0XUTdNoZa2gbDkwz3reObmsjVHBQtsRppO3Q7XPGk+IhGyj0U1wceT0K6q
 4pCA5XNVIZUHhJwR1HQbKj6Mye6lWskANx5IUKkijvmLQTUg73dcLBt/R48VYpRBoNpgAs0JAlo
 EHjGU9bSum2eIsTaFlonJHpVOl2AfHzZFi4dq6g5C2JbHjjp2JzaHE
X-Received: by 2002:a05:6808:2212:b0:573:52b1:bb00 with SMTP id
 5614622812f47-582426b5737mr2162432b6e.39.1797437296083; 
 Wed, 16 Dec 2026 08:08:16 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043e90b5dsm4482455b6e.12.2026.12.16.08.08.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:08:15 -0800 (PST)
Date: Wed, 16 Dec 2026 10:08:12 -0600
From: Tom Rini <trini@konsulko.com>
To: Boerge Struempfel <bstruempfel@data-modul.com>
Cc: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 u-boot@lists.u-boot-project.org,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Raffaele RECALCATI <raffaele.recalcati@bticino.it>,
 Simone CIANNI <simone.cianni@bticino.it>,
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 Utkarsh Gupta <utkarsh.gupta@nxp.com>,
 Stefan Bigler <stefan.bigler@securiton.ch>,
 Heiko Schocher <hs@nabladev.com>,
 =?iso-8859-1?Q?B=F6rge_Str=FCmpfel?= <boerge.struempfel@gmail.com>
Subject: Re: [PATCH] configs: imx6dl_mamoj: disable SPL_CRYPTO
Message-ID: <20261216160812.GW3263933@bill-the-cat>
References: <20261216-bst-main-mamoj-spl-crypto-v1-1-0f1c8823dc76@data-modul.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="5XIx5t1dh9UiUvxG"
Content-Disposition: inline
In-Reply-To: <20261216-bst-main-mamoj-spl-crypto-v1-1-0f1c8823dc76@data-modul.com>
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


--5XIx5t1dh9UiUvxG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 04:19:29PM +0100, Boerge Struempfel wrote:

> The SPL of imx6dl_mamoj has less than 200 bytes left below its size
> limit, so even small changes to code it uses, such as the ChipIdea USB
> gadget driver, push it over.
>=20
> FSL_CAAM implies SPL_CRYPTO, which links the CAAM job ring driver into
> the SPL. Nothing uses it there: the SPL device tree has no CAAM node,
> and the job ring is only set up by arch_misc_init() and the dek_blob
> command, both in U-Boot proper. Disabling it saves 4992 bytes of SPL
> and leaves U-Boot proper unchanged.
>=20
> Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
> ---
> This frees room in the SPL for the ci_udc fix series [1], which pushed
> imx6dl_mamoj over its SPL size limit in the u-boot-dfu CI.
>=20
> Build-tested only, as I don't have this board: the SPL shrinks from
> 61161 to 56169 bytes, while U-Boot proper and the SPL device tree stay
> byte-identical. With the ci_udc series on top, the SPL is 56433 bytes
> in the CI container build.
>=20
> [1] https://patch.msgid.link/20261211-bst-main-ci-udc-dequeue-flush-v2-0-=
c75ce51f8abc@data-modul.com

Based on the analysis, shouldn't this be a more broad fix? Or are there
use cases for this on other platforms?

--=20
Tom

--5XIx5t1dh9UiUvxG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayK3aQAKCRAr4qD1Cr/k
CppYAQCIEWtF8FZjpuI8vKMHoywZ1lPOPY3oiFLzK9eY/SYZmQEA8m7jfPN6YkRz
cEhxPGl1bzoENbGGQ5jZGau2eGNLaAo=
=2weo
-----END PGP SIGNATURE-----

--5XIx5t1dh9UiUvxG--
