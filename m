Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0A6606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 00:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TttDXIkM;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=RyjzC/yO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 915676FAF4;
	Thu,  3 Dec 2026 00:08:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qL2kEiUuNSxQ; Thu,  3 Dec 2026 00:08:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8CC366FAB0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796256513;
	b=MWK3QFR/PAZ0YeepUK7fACvjUkPE2G7qIj3zj61HeV6zooi2GKMBHtjV/MnMRqStlF7b
	 gaM+4WpR4zyy4wZaHQndRJmiKqnhxhaDb5eWZ1cpUQGFSn3ykhyYtzUiZqIw0zm4Gsx32
	 U3TZ06It5Sf7rWUiXI+rVX1zJYqLq1kCKCb4S/3Y8QyHHixKunMg8lr+qMsAHribyJVfm
	 f9SmjEgarc+mdRCOkhxCG0M0vgGjOTzZpMqzMFYdd2URrLgbon6dNDp+Lo6HYrEwas5WR
	 IpIM46avbmfRel3Fd+Xklu2Wbtn1FiH50G2vDYieuEm9LojYzjM4llTJaOiXUi8loIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796256513;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vvbR2TCr2O8nqXIyrGh3rWYcvHV2uX9j3e9a0QUVoUI=;
	b=BdQqYrKRqrLAOerOymcFzf635ZW2RCGvEN49fatmTcIbl2+i0TZkiUTGxLJvy4TbzlaF
	 A+H6Iz2CNU4AsRGZzspoI0f3gpolxf1p0pBDvVkQl1TmtjvT3F/G2f/t2AlZQZ95DDSlK
	 vP7H3oR74nIYxfdkraEkC6sT3XF6+ZjYxsDvSwPU+U2vSXUVK+r/i71ZcNRozDadl0anD
	 5CZ1d+ZV/7wGCF3bOZ1fX3JgNSOAjdjXaKtyMztB+7DATgV0eCe8OsYUgtHIfRijjtGfx
	 fUp3uaCdX1L6UVFEiKVYArAcdePeHCmvlKE7Z9YLKkml4Qve10lPDe6HTSVS+MbzhlQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796256513;
	bh=vvbR2TCr2O8nqXIyrGh3rWYcvHV2uX9j3e9a0QUVoUI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TttDXIkMBhBREwVr99qK0d8RkFow1GseC2UQpOlPxaTfOLmsHrfQiSc3IgY1egUUh
	 hFevTe3uePC5oUAOvGKKq1uY/VFcaKXR44a5RsRowYnnDLkJ2VS0IAHcTQHT/sN7R5
	 AzcyjAMsqo8S/vMFbNSgZl0D9gJc9PthG5cSw+NYM8L/8wB3nJIl60CdXh/uFLuIAA
	 eUx3Mtj4t10WRNj8WjGelGnUNtsR7Mwr1WDzIw+z/4slgVg35gc7W4NwLIf1rzvjF9
	 fOKDXemiQr7nJwN7B1AFzfTK8XvyZHPEeDzIM/X/Nzt2tlY8erCW0MjZVJgtMDmz9n
	 EdTrDaARCNrHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8CC366FAB0;
	Thu,  3 Dec 2026 00:08:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D50262C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:08:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BB231853DE
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:08:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mvsZg7ETvIcZ for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 00:08:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C780E852F4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::a"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::a;
 helo=mail-oo2-x0a.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=RyjzC/yO
Received: from mail-oo2-x0a.google.com (mail-oo2-x0a.google.com
 [IPv6:2607:f8b0:4864:31::a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C780E852F4
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:08:30 +0000 (UTC)
Received: by mail-oo2-x0a.google.com with SMTP id
 46e09a7af769-862ac6a951dso5836346a34.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 16:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796256509; x=1796861309;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vvbR2TCr2O8nqXIyrGh3rWYcvHV2uX9j3e9a0QUVoUI=;
 b=RyjzC/yOyzN64ZfVnwPAY9ayYTkjGPCGizgRIuB5/RJJeHCW43Ar7wqPxZ/+hj3pGa
 cSaJo4iUFwymIfniOfojt/+8+ALQxHq+M3S2J2p7UKh5SGocytKxuPxGYuFBzct4uAQY
 LH0/h1okoqN3T6z0Eijac9PzSZ0ksxY8pN07A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256509; x=1796861309;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vvbR2TCr2O8nqXIyrGh3rWYcvHV2uX9j3e9a0QUVoUI=;
 b=uSW1yDQgKdClmaW+UeIiaiaoDD4KW152wpsmhLlvco7Ok2HGRUQUWEhvyylVfYeEGo
 4XKZuqxdCxcaIFTW431/rSRDoz8dvlRgPGPchvJ/+zSGuJ5jZ7rm0+fnrqLrHjQde0fW
 yD3Y1ghlCaTT2DNi43R8fbkhEW5Dviy/X/O7pkJ4TQazd7MDqXvLaJMOrhP1rmFAIm9c
 JiI3RMH5+tHTo1pJuT+N5X9K5vjLiRSo8pYQGg5K16NNaTd7l4jAr8nQhl12MtCBZqva
 6uTaT3C0Zkx1OThnu3IxHwN6mIsP82EbrhjWl5kkkzv1zfVB1NADKOP1JXPx6cvRpnKS
 lz+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFtiwlhpFqRCaSQ/QYszRYcVt03dYr/hBc2Ele3ZvtWy16IUt7wYExj4zkyK3JX/DvL3GGb5XI=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9U7KPyzgvaru0gwhJZ6AoRoK/6QDnlpH+l6uriJKTxK53O5FhB
 Fy6ikcERLBpt/6hzjYUvVIuryY7okJ3mP2oOwQ6cX4rPeT2EngJV0FlXtYdJwraCBgI=
X-Gm-Gg: AZFdTZeAQMFbmhld4DmWVhAtDmk/fCP8qSSIbIWQxHqWFd9PPxDHGdziAqlXhamy8Rc
 J6nKbSt+REGl2USqUGtHc5y3CgtsXmK1d7SBXQZ2BihxlQUzVGICBGEpic+O8u1ZSIjZNrfmhqU
 hZsFM2MM+vZgZr7MnzPVeW6eo6t8g5hcGblDgGYnoB+yG+hIhfZqU/GVCNd7N2aBwEiC97onk7E
 LFZMKJaERTQi7dFxiRXv4TOzUbvPaTB0R5SMRaOlvsml/8gnrhKXPxzR3rGqylFf3nU3ZhFtesO
 ltRbcMUtXmnMWLCPktyyeFKJbw/qjEatj/J1EeCToNQYJMj+D1zw/cye8PdM94X+bXK7ftOU+0u
 hzuzyTlDGW/k0F5DWd5/Suaj8XdoCC4ljwzdKmm9/lq9c1N5+BoPnDmTYYvmHpImEOKJYHGJvUg
 6sw8mnLh47vxk/9AwhNu4QHtR9H7lvjZotHCgteGpaSeIH6vP4t+9f8vIThqkXN61MYOHmRPfm/
 9wyIfeFsBqUdyi3HVw2l85iHOYyE6fcAbffqSB/zCWeccEZ7CuRvuvBatQ4T5pKfHnmhCY3XsMp
 8ywGxxIEv0SGSZtq2Eu93a9tSu1ED4zFrT6EL+lmTkS0LL4ux+Y6IfggB+ngc7/Yrzh95qxOTPX
 7zIYBXz5AZ+o1DUjDV8qqnutra4hylx6KlVgOzy4RLv03JLYdsY6GvXpnOS+Q0E/vFgBqR6naNH
 3jQ9IYPrhC8WNZGwfsPUqhnt/pvcJqgks=
X-Received: by 2002:a05:6820:16ac:b0:6f8:728d:cb4 with SMTP id
 006d021491bc7-71b392aab12mr33816853eaf.3.1796256509369; 
 Wed, 02 Dec 2026 16:08:29 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bbfc14667sm7714963eaf.5.2026.12.02.16.08.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:08:28 -0800 (PST)
Date: Wed, 2 Dec 2026 18:08:26 -0600
From: Tom Rini <trini@konsulko.com>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org, Vignesh R <vigneshr@ti.com>,
 Ssunk <ssunkkan@gmail.com>, Jeffrey Yu <jeyu@issi.com>,
 Shiji Yang <yangshiji66@outlook.com>,
 Boon Khai Ng <boon.khai.ng@altera.com>,
 Flaviu Nistor <flaviu.nistor@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Siddharth Vadapalli <s-vadapalli@ti.com>, Anshul Dalal <anshuld@ti.com>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Johan Jonker <jbx6244@gmail.com>
Subject: Re: [PATCH v2 0/2] SPI/NOR Flash Fixes
Message-ID: <20261203000826.GZ3176972@bill-the-cat>
References: <20261021-spi_fixes-v2-0-78af1e8c8c3e@oss.tenstorrent.com>
 <CAEev2e_EZa5JxAS_vD9qUBmp3r_U2y5sNgWDYUu98Zmd6pE4GQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="Jo041SOWphn+6TD6"
Content-Disposition: inline
In-Reply-To: <CAEev2e_EZa5JxAS_vD9qUBmp3r_U2y5sNgWDYUu98Zmd6pE4GQ@mail.gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Jo041SOWphn+6TD6
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026 at 02:53:16PM -0600, Anirudh Srinivasan wrote:
> Hi Tom,
>=20
> On Wed, Oct 21, 2026 at 8:37=E2=80=AFPM Anirudh Srinivasan
> <asrinivasan@oss.tenstorrent.com> wrote:
> >
> > Adds a new Micron NOR Flash Device ID and a fix to the Designware SPI
> > driver to not try dual/quad/octal modes.
> >
> > Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> > ---
> > Changes in v2:
> > - Change datasheet link to use Link: <url>
> > - Update DESIGNWARE_SPI kconfig entry to pick SPI_MEM
> > - Link to v1: https://patch.msgid.link/20260803-spi_fixes-v1-0-33f36e76=
4104@oss.tenstorrent.com
> >
> > ---
> > Anirudh Srinivasan (2):
> >       mtd: spi-nor-ids: Add variant of mt25qu256a chip
> >       spi: dw: Add supports_op function to reject unsupported transfer =
modes
> >
> >  drivers/mtd/spi/spi-nor-ids.c |  2 ++
> >  drivers/spi/Kconfig           |  1 +
> >  drivers/spi/designware_spi.c  | 14 ++++++++++++++
> >  3 files changed, 17 insertions(+)
>=20
> I was wondering if you could pick this series up. It's been sitting for a=
 while.

Does this apply cleanly on the next branch? Thanks.

--=20
Tom

--Jo041SOWphn+6TD6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxCy7wAKCRAr4qD1Cr/k
CuMqAQDxPG05kpyrU9xMnKEg8okyizNa0Jd944aHEkZcCnLGhAEA/cSwVdOK7k42
47i5UP3VYlY91RDS3oQrNr6TpTdEVgw=
=nx22
-----END PGP SIGNATURE-----

--Jo041SOWphn+6TD6--
