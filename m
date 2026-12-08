Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33273606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 18:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZAgQwY1s;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkyrzu8y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 06D794059A;
	Tue,  8 Dec 2026 18:02:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lVFU1SG2kFqj; Tue,  8 Dec 2026 18:02:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 490AD405C6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796752925;
	b=i6cx10QxXXkZnfxmvpkA7sFbNdC3djCLzmgEXiPidS+zZ9kaUvRZLTaqH0nZlKMsFn66
	 9k6i84ckqfzq2zvljs/CXI1Yk4yRgSa9nH/bBVI+5K1EwkavxMep03lARdADzXJX31r8l
	 z6Kwg06f7tMjA3ikg5UWTth+y7A5xCPqmCv8NCtS8SEyDXMId9lhYuBHrQEl3ceMxGI+9
	 AKcNLpApjpb0UwxT0Es8LZPWaTfMn0UF5Pb8XWCds5yp2kcW1dCL+htQsbYGf7us8/bnX
	 FuS0KA7uM7KFSMC0XYloLst4UbujBcA8sjLJYGhbhtAvd4GMVbSkMeziOgGUsRxwT6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796752925;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Qw/RLI1RCVFSSZfeEaPvnrEGErc5mOPZ+ls9VMt5Bag=;
	b=rfd01wTMGJX/ItlZScbOHMS1eYX1XmhlnktELB3i5wiX4kWjLOFmhN4tVxR6/H+/9tK+
	 MWlO+Ackh28SSmY1zFHumptb84Gcop1GsEb63Sl4f4dXBMbqORvN/q1uvzYSShJRuKWjg
	 NcyCcBV6eXXZG/Syyf6JAgouhU/JuzMu5HLh82peRXdn++cdMJxC1II8/fBd8GdO52zD2
	 jwaytkNCF2igkUFjpGk3TxQIZFNNyPUV/2JBEQD0Zo+lfkChats8Tv2wLS1kuc4qUFEyS
	 IGmu3NzUr5BWFK7wklTfwOnIEbUTgsJQQal19BADIqLMef+mv+xbFyrfu6xqZdjGE8Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796752925;
	bh=Qw/RLI1RCVFSSZfeEaPvnrEGErc5mOPZ+ls9VMt5Bag=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZAgQwY1sXo7nK9fbZcWQOOARFv+59lRKuQHmk4wYGfSglVryumqQQ4i/UYcWnh74K
	 M+x9wfLLoSd8JZ/9TH7QpSXyVBNWwO9fFFbbHizHA5xhH81pYSpV3/yy8tEXM5O6Yi
	 eQxZ75k/A1xAccSN81Z5YyxlGfgIt0mqeWQ4oSe3JHrc/FZDXszzrzakm3gYoWgazf
	 FeL1uSM6NMPsCHI3jW4nZ8XxIXpiSfT1LU5ZzEXX+ACPD6/xz9aUP+8OwmXHYHa6Np
	 Au10AZxK3cW5TqB10A2aHd94BthNFbzJBn6ryH5z0SFU0nPmlgoA429xlBESC8XTf2
	 5eyC80dxPdkpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 490AD405C6;
	Tue,  8 Dec 2026 18:02:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C344337D
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:02:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B4D0A80F44
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:02:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vDgNald630Xz for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 18:02:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B351780CDC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=conor@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=mkyrzu8y
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B351780CDC
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:02:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 242A240A4E;
 Tue,  8 Dec 2026 18:02:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63C181F00936;
 Tue,  8 Dec 2026 18:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796752921;
 bh=Qw/RLI1RCVFSSZfeEaPvnrEGErc5mOPZ+ls9VMt5Bag=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=mkyrzu8yEfSdzEenEla5JSTzlt5HwO5ZTyTA5hyH2XWp4LrBOU6Fc5llys1IRA1lW
 i665oQE46aGbfnzzO3VpbucSgowCkluYnmffcoXBGz1cnqjn83QRE41GlxKRiAUUOV
 WUAqKa3XI+EnpISbd15JKss5WE0ns9se5YILM3psY2stENfwkjzTRdG2Wqs5D9vOyq
 NrC/X1Hgm0lrNLrz8VBo7W/fMwHedbceRnxrvODWA7NRbIOKewSkKqh0gt6sdeCyVo
 kgLFpJuj+zy5P5yojn7IgkOyqE4AFe9Z2xURBm4k3PnwU90jha5i566SEqMNv9SZ7J
 ptVBuQeBBMXvQ==
Date: Tue, 8 Dec 2026 18:01:57 +0000
From: Conor Dooley <conor@kernel.org>
To: Jamie Gibbons <jamie.gibbons@microchip.com>
Cc: u-boot@lists.u-boot-project.org, Conor Dooley <conor.dooley@microchip.com>,
 Valentina Fernandez Alanis <valentina.fernandezalanis@microchip.com>,
 Tom Rini <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Yao Zi <me@ziyao.cc>
Subject: Re: [PATCH 1/6] configs: remove SYS_MEM_TOP_HIDE address
Message-ID: <20261208-hardening-carmaker-0571240f090f@spud>
References: <20261207102247.66878-1-jamie.gibbons@microchip.com>
 <20261207102247.66878-2-jamie.gibbons@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="Cq/6msW/mc5hPXSz"
Content-Disposition: inline
In-Reply-To: <20261207102247.66878-2-jamie.gibbons@microchip.com>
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

--Cq/6msW/mc5hPXSz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>

--Cq/6msW/mc5hPXSz
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhGFQAKCRB4tDGHoIJi
0uPAAPsGgAO6W75r4cqEz9AHTMaQY7xdKWBIyizqCfrKAwPN7AD+L6ffKWKxFyTL
tSLLdvNk1yz5stbMHtDfHitXByyWawU=
=r8FZ
-----END PGP SIGNATURE-----

--Cq/6msW/mc5hPXSz--
