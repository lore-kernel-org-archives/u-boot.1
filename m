Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBD2606A31F
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 17:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mnOVHaCZ;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=LpazhWN0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 37B2D80EE7;
	Wed, 23 Dec 2026 17:08:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TjfowLNUDeF8; Wed, 23 Dec 2026 17:08:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 794A680DF9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798045700;
	b=W0RjPo0xqTBk/vOQnthCwQWm7po1k+MitycuN3NjmFpIVyDeJxcq89/NisMdmMPCqhbj
	 rMRKkf24xJWjR7GphnaZHpqK4/m3M2Fgez4cco9dtxFW+UgSjR8FtAqo8wtS1+/0xbkSM
	 mChySErdArCWnKjjVW9sKbziJz3xc5WPRSQiU6yvwoANKAVp8tc9mSVZrQqa8KJmf2tRa
	 irVcgCNAWDL1OTXKRIE3aEtcVk79b4NBLotu5MotnEO5vN7oZxgoYkvgXPr39LiyDy04A
	 FucRm4psNjze8yBCFPKmUvidsg9JGRAzK0pj5NbkQzYnijxtauA22B1r/eHEQmOP1xA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798045700;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1v0bH3f0YDdXK/bDSn99Nzrfgq7RdE2POPmUQEc5fqk=;
	b=qyZQkF+PhD7yCIr6nKh6EJyiNZNL4Q0Xb0KVdwop0vzZrcI5NEixDBUFcefvonFRUDUp
	 JO5JW7+Br1blYM9fL7CKuA8D96S3yrOBcBtrA0pPIsRLvMfNRiS6LigM00etpi7gbCXu7
	 mYvjzXZcmEMUjhhZrtkHICWIgB3c/hXArNG9cB7VeR3Gu19teCvOq1coM0fr7XhQKg84B
	 tFbLTw8bHOacHcrkBZb0iWSB4eGAxb/vl03N8i9mjuTYNU8TPZwcgiIJA68tefmZ7Jx3v
	 jE+96tkM0WkoBX5upssehXTig5qI1+QjpY1ZufcHnljT6af3GdpPv+VcDfP0KHGVW2A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=LpazhWN0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798045700;
	bh=1v0bH3f0YDdXK/bDSn99Nzrfgq7RdE2POPmUQEc5fqk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mnOVHaCZ2ee83hRUMg0Od7laX3L0sKW3M+BlGinL5/kOnrWcOS+HKeL81vbP+rOAl
	 9diIDKsqdjhaDr7mL9LzkjmXgB6BwdE8obHEKsUZvpCDnwrq3Q9h0SXGw6L+RioZlW
	 i2WOhCoUz14nVGJf+wSzog1YVmMZobEg8T0Y5P2sO15rxRtGLydJC0lEvwePHIosNw
	 gwdCpZrHmPk434/aYgLjec32fKbhOQgOEv+kg6em4qbeRqTtcsSjnIxsMSuWyPE8PV
	 RAnaIOi9obVo3ZEiqQCLOaa3FY98oMVfQf9nZGJUFX+LehECfpg4tRFzGw08qZ+BCU
	 6Y0WDNOPZ+o2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 794A680DF9;
	Wed, 23 Dec 2026 17:08:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B2AC0330
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:08:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9869A80DF9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:08:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xdhkI1inRIzS for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 17:08:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CCEFA80DDC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=LpazhWN0
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CCEFA80DDC
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:08:18 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-72fdbc0d8f7so1118927eaf.2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 09:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798045697; x=1798650497;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1v0bH3f0YDdXK/bDSn99Nzrfgq7RdE2POPmUQEc5fqk=;
 b=LpazhWN0BcdIIG19X3G0DEMM6H2yyzJwHYW1m2MdjIYIe/ofHVhhS76eOVtiDkcN2H
 cOaXWPMwyq8wwg7xiRzlQhpZseYtmpauHoCnGz71/MdOo2z/72prKVozZS03CkJ+l0lR
 vnpzlkKix6RO98U8ZFK9PePmprrPjKc/oEJ9A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045697; x=1798650497;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1v0bH3f0YDdXK/bDSn99Nzrfgq7RdE2POPmUQEc5fqk=;
 b=mG+thanuLjXXB2IzVhl3fXyqlhmHJDbRI9fa07B6fqGQhtdK/tgT1EXRyeHLiT/c5s
 hDa897kiNpYRt51vQQuix1j5d3PiUDQzoLtwG80tJ/sf8TLM44iPDgmGSc9EMGO9ibkI
 ikDV+09i5olpKToRTWsHHGYDwl9p2chCRAV4BXZ0ZCyW2gYThSQYoSQVpGncaej+Y1P1
 9B8XomIr+HCMGfKHXai638ye5999rDcC0kCGz9OhdWNZaQfADffArpH/mhxPsrHNzm9Z
 ohvpFsR4s8+/3Nak+clSanAYx5T7oYMKG8jea1fUz9JEm5bxwOSinQPQG3gpbG5og2qS
 3vbQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGw3Oc6sZkGosc7DPn3l6DxrJtzB4qBdgOn/g6Iutfe5yKr7xCBwpoh+uKWTEBobuK0KPeLJsM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEn4SOC5i9ZqlVZ35U9JnzS9wEE9WpRg5RBg6zSix5rpgKydN7W
 y1KyS4hlermcy1prGjXqgV0DllOACIXqw+dVU+rDdT6rQfRM8pugKxu3b1b7Tc12/lpllRLAu+r
 EfI1tZBLcVQ==
X-Gm-Gg: AZFdTZetZ9ZEGn27aNONYOZIfUVzIKTgKrPT2uwiCv00I1Pip0MV753MiJPlxkbGxwT
 vZXhDScehJ8SmEjq/O5/9kpI1ck5K0X2bBT0ScsvkcT7OpFgqc8EcPgsoMkjjEzKdWdukFghii8
 vDFFFTtJ9QqF3Hf04s6VbOa66jv2voewBTASD19TxT/zIMdRfI5qTGgMXGnaGFCb/WY5CtXCZRw
 TRGzt+4ARO3IJBYQRtH4lUAadlYgAwoBpiMzPrp/7AAsLOW0Lbningr3vtcwfkYhaHYqd64pZHH
 rqWogfx4ABgkxR09JCd+DWN7U2Q4hAtYbdT4EvXAN6Rldqtdol7ch7cGOKlCZzrnavXfpNwmnPA
 nhM9D+lOv5xk7/N9n50FEjwg3Cedeg34mhNeCHPSccJTRXXfkrMnjKllRmqEmJxaFwsNrQUnNij
 2qzI2/f6luAcWuinQjPNuWQ+Ejnpk/CYvzKvoVpxmFqU5IvodCGXKiSxb9cPNfbBQZekUdvOtG8
 g6WxEN7K2V8TyiU3vwGF1YuGhpeB3RCLoqBLsaJ0n3MCy8+dDzRctmcDDOkYRQI5eIdh6IXehib
 ZqGCRFMm8iR/CHy7IzCngFTZeCmdMd7UPhkJwCDCTS3uDdUOAgdiFAxDIQpSmneisJFTymvUQIA
 BJF108uZJGBemny+njnq6iHkGLlPPSuKeZdnFBVl9dQlFJ4OamdmYAk6TfjZ/69O7Tz6VehxJ4o
 qeUa+z2Lo52ITXdGPY9yRJWOhJKpq/imi2ktv0zgKhTwCmXc77LKIv
X-Received: by 2002:a05:6820:c0d1:20b0:72b:2fc8:1364 with SMTP id
 006d021491bc7-73ac79c2c8amr3622699eaf.70.1798045697358; 
 Wed, 23 Dec 2026 09:08:17 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e60c2a91dsm10096664eaf.1.2026.12.23.09.08.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 09:08:16 -0800 (PST)
Date: Wed, 23 Dec 2026 11:08:14 -0600
From: Tom Rini <trini@konsulko.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Joao Marcos Costa <joaomarcos.costa@bootlin.com>,
 Richard Genoud <richard.genoud@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v2 0/2] fs/squashfs: Fix reading on big-endian systems
Message-ID: <20261223170814.GA1526398@bill-the-cat>
References: <20261209223915.33811-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="LuEYkFGkSFx1biUx"
Content-Disposition: inline
In-Reply-To: <20261209223915.33811-1-pepe.schlehofer@gmail.com>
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


--LuEYkFGkSFx1biUx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:39:13AM +0200, Josef Schlehofer wrote:

> Richard noticed in the v1 review that the compressed fragment path
> passes the raw fragment size to the decompressor. That is not about
> byte order, so it is now a separate first patch. Patch 2 is the
> big-endian fix from v1 without that line.
>=20
> Patch 2 conflicts with patch 2 of the 64-bit division series [1] in
> sqfs_read_nest(). I will rebase whichever of them goes in second.
> Patch 1 applies on top of that series as is.
>=20
> Patch 1 was tested on sandbox under valgrind with a crafted image.
> Before, inflate() read past the fragment buffer. After, the load fails
> with an error. Valid images still load. Patch 2 was tested again on
> qemu-ppce500 and qemu_arm as in v1.
>=20
> Changes in v2:
> - New patch 1 (Richard)
> - Patch 2: no longer changes the fragment size passed to the decompressor
> - Rebased on v2027.01-rc4

Can you please rebase on the next branch? Thanks.

--=20
Tom

--LuEYkFGkSFx1biUx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayv/+gAKCRAr4qD1Cr/k
CpGYAP97IWpnHqc1JQLtPk/VFclCGKuCefW219UYMuJ7qweUoAEA6tcq+y8aE/Kt
Kb461yk89Ud8Nf1eBaPvPaffnh9UVAY=
=sDmI
-----END PGP SIGNATURE-----

--LuEYkFGkSFx1biUx--
