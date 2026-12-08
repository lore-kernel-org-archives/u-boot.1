Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF69E606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 18:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hkkj5GY4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XD+14DuV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87E3E60668;
	Tue,  8 Dec 2026 18:06:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N1xxeaGPCZNy; Tue,  8 Dec 2026 18:06:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DCD3E606D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796753179;
	b=kTvNXadC7Vf+7kge1DGm+e2kyWn4ZFpy0zDvNP1GyxHMF//R6CgtPYBPWklL5p7XFAbK
	 +7wOgqQGM7tAP8NC0SRyFgNi0JY1quo2uGgxw1visXDGmugtvDQm5AOaC3nylD5hs7nbf
	 58XM7Bry/X5IdlnmAcTbgTVpICtO1aYpQNPlIXCsN5T1k+u50a3TBmdwNGm24/5JjCwOg
	 D5VLErDV0EK3K0fx9dE8L4nY7oeGwYdclZYTIja48ax6Sqe9WoMiHTiLCkccBGfEcN/qN
	 S1HGg1BHwp7gPPzWS7we6J/DFWfIK9b26vM2SGFWXQnCARPQGG99cBrZ8Kz6JMtoJsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796753179;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=eL0TS2rucx8U/BVQmqjFvBhj78wuAJCxYKpDAdrndxY=;
	b=CWqMxobx3VYfaWDV1MP2jNF4ewgds/QwbHlku4aP1pofy8Je/UEUMefHXppq+2jHO9zB
	 6nKVxdpP0nGTRT0uObRDF+E+3GUU28OqE0W5nmV8/58OPxqoVu0EOHnEcs4ipAbq74Dq/
	 w9k0M6w+BlmcSOzNzlvLtiS5ftKeNW9O5YcNw+h/xg7IhmhmxklH+ajLaRWAc7I35xiFa
	 gtmRqpl8Uiggd7wthH9n+hmsdUuwHlr3BfYsoGjW3qjhncSYTzZCToih3+AneNvV/WKVF
	 97n6jvdbbaTB9qavXdYICG/Jh1lwiYChcOgbRdVpg4di+yj5nNqPhe7yLNnnBU3exOg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796753179;
	bh=eL0TS2rucx8U/BVQmqjFvBhj78wuAJCxYKpDAdrndxY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hkkj5GY4mFHzF9c6IxIYU2xdHA1c6GaYdwGizKAEf+r8GmckqBjMD3a4F299+YIB+
	 ljyUx+jGCITSCth/cKe69VSqL6BIpsCFlp3h8wBE3wj09eAu2SfRUTpv4BOFDtyExg
	 gYzQDaasysJovWhYFOQyQjXeHri2KLSJHRSLft+FpciKq/hqmRqfpcTPlmDifSHzQP
	 1ixlfP7E3948DeHkRLvr46/QCCJOHS+MQUPpJ2QEKfNIPuOKwFBq1Dr6iHB8hQ/+pg
	 fvLe6BV/nJB2gHhZLUdgBuDGoWdPVcz5UGOUwDrvRVhdQUwSKUMOLL14NiohI4bkCI
	 09qV5+H4O+gHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCD3E606D9;
	Tue,  8 Dec 2026 18:06:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D4B5325C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:06:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BAD6D80FA2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:06:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9rSuPG9X_Nnf for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 18:06:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2A5AA80D81
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=conor@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=XD+14DuV
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2A5AA80D81
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:06:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 42AE140521;
 Tue,  8 Dec 2026 18:06:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8097B1F0092B;
 Tue,  8 Dec 2026 18:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796753176;
 bh=eL0TS2rucx8U/BVQmqjFvBhj78wuAJCxYKpDAdrndxY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=XD+14DuVjjROI1aK6tZPzMM8ejZGgIr73YwPDEnn1CTuH13zOlglZDmqktzrAXtdJ
 I2QxYjkTJ5qsJiOyxDxv8uBz164iWmqkx0LlidIVyj+OQfn0mn+OXDamPio5d7cyVz
 7lwj6M7xCDXnDMRnOZYhd5UHE69YWW88F6tm+9k1EJFyhdcnTAswJdCDXOjw7f+5TS
 GC6M+1ji+LW1FqKJMK5gf0ZBt6shT7ERRA/C+sUuWwInZNJI64NRCkcAUUaIlxZ7yV
 dRxWpdMAPFeOVOiBEvvjzguJpEXE1vmiK/hfQjQBwrYBp73+9uebfk0LtgaUXUCElj
 qhlsEGEgbGHnw==
Date: Tue, 8 Dec 2026 18:06:12 +0000
From: Conor Dooley <conor@kernel.org>
To: Jamie Gibbons <jamie.gibbons@microchip.com>
Cc: u-boot@lists.u-boot-project.org, Conor Dooley <conor.dooley@microchip.com>,
 Valentina Fernandez Alanis <valentina.fernandezalanis@microchip.com>,
 Tom Rini <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Yao Zi <me@ziyao.cc>
Subject: Re: [PATCH 3/6] board: microchip: mpfs_generic: add system
 controller config ifdefs
Message-ID: <20261208-ethically-grain-9ae1108c7849@spud>
References: <20261207102247.66878-1-jamie.gibbons@microchip.com>
 <20261207102247.66878-4-jamie.gibbons@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="1bi3j6Elx5ulo8WY"
Content-Disposition: inline
In-Reply-To: <20261207102247.66878-4-jamie.gibbons@microchip.com>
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--1bi3j6Elx5ulo8WY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>

--1bi3j6Elx5ulo8WY
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhHFAAKCRB4tDGHoIJi
0iViAQD0OpdBqOeLFuNmyhQEhUde5zn7IA3992bYdDoZ17+0uQD/S5mWBBRtg7Eg
YVWmOSo9RlBhVtRU0qE1nu2xqwxDEAw=
=Z9JM
-----END PGP SIGNATURE-----

--1bi3j6Elx5ulo8WY--
