Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3901606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lWYCvQzo;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=usziXjpp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 78BBA8111A;
	Wed,  9 Dec 2026 16:51:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4KFQxIF6Vzes; Wed,  9 Dec 2026 16:51:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C519281114
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835119;
	b=j6ISOLipKiLthQf7zOAqZje5xrSVXxshMlt6Z8UYpqsvJ7pU/Y8dHu30Z4uRIGYTqZxN
	 E1FO+e5fQBi5yRTZ9EWrQC9bdr2QN3UtkMXvypvhVI8j9aVSddajmCTgtuxVRkv2Lyc/2
	 lhG/wsJ+1G3GnGZ4ol9KxOTWMzul8YFSuiTWIeLqpmfTtlPD5tQ7HINkwsNWEZyaY8LvU
	 lMMXh8PZXC5rePOIqBp3Ogv500WgwV8DY+LcZMrK2Tg0DHMyJQipKQq5KXucHA85KPosn
	 ARwkfal1XfGKmRXILpdrpsxFVwbkHOt1JdPndb3jcGuAffiALiPKsrLnzTXU3j3r5bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835119;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ry0zqYP4OKYCD/dwRPI1bwisMy1PEN+zSltNnoBQ9pg=;
	b=dgiXLc+K67Eypsxo8b43HIFTbqUxDK01iWrCGOJl0vTxfzOlJ1WcPXoaN9i7oa7IFO8Q
	 GOFFpPh7X1tPQTcMHkTRuRuYVmA1nK7jLvBOuyGfPoLPMDokLk7ncK+nm1dDgqldDwMqO
	 GA3WguqFZRYyjpkO298LR+Y3teEmpRvVNewT+/s2qCnTyKYhJmLCYdWYgibYEEyXKjssG
	 JEHN9JAXYPaMHBolSHnmibYOLfO4+vgx2IX7xw6MwjOUy8iTxkamDeRU05XKHpn+Fwtdk
	 CifB4GyDEyVgprl9FAciag/AXLrtqwPyRPnprFKG3BRsRoFjP2/3PBBMEjExxb6MHIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835118;
	bh=Ry0zqYP4OKYCD/dwRPI1bwisMy1PEN+zSltNnoBQ9pg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lWYCvQzoMQGrrMvTzRmXfyxaMacNCaJSzWTd6MTmg+Ear1C+/c9YE2qDdkSl16Z3Q
	 GraAuZBF69ZdDxEkBycpfIYUQpMU6pRaLSND8lgZmEV4AxuC3TNeCBgCWEkhhIjtLJ
	 HZp6dyJsvAII7u3Wb2w6eIW0yoe3qUAe1TI7UywKcSWf3zsqEGds3m1a0AyhJTCS9Z
	 ZZ4uQ/nuKDtma4zHc6yMs+zvCNErTJVT3zCV7JFM/9BwzfpaWtWEqSGDXl+ZPmwnZq
	 howzURACTdqx3QtCPw6zzSasB8YWxnL9o1uZDpdlrRM6MXaqxsazM53QmPGfvUHLAf
	 EEdv5irRuXitw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C519281114;
	Wed,  9 Dec 2026 16:51:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0AC8A4DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:51:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F07FA40582
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:51:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NIC88IUzsh7b for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:51:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1729A4057E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=usziXjpp
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1729A4057E
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:51:55 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-8629c7cc36eso739743a34.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 08:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796835115; x=1797439915;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ry0zqYP4OKYCD/dwRPI1bwisMy1PEN+zSltNnoBQ9pg=;
 b=usziXjpprxVZfYMc60nyGpM4qP0ikKoa768/Y5P+JbqW7rFKoOXa6HmPrQAFvEhs64
 D9b0kqu1SatJ7KM1njvH88eh2H06mBnbzfSRnbwbA3hpD5iC3pmgDHSWHIRRU+QmlfRJ
 gryj2uN0+TbmoIaXEnFGR3ioulPVaqJbVJeh0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796835115; x=1797439915;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ry0zqYP4OKYCD/dwRPI1bwisMy1PEN+zSltNnoBQ9pg=;
 b=dtDl6tKeIvUg8/dG3RCVo5XsQYHLOxIoD8mzjJchcYvT5cQga8bQ+52w6S2bxCbo/9
 FXdWkJRXUS+bRGBOHh2zvzQoCxiSRC/1tdOqchCe1zH8zuR5HY4zcGks/nIRCqHWLsNm
 0mY0zKHh+GzLtIP1xoZnDMoO3KPpXBkoip9sMgv9lJqU69QB9RmxosZ0WcoAyGr0+O29
 zGTo86MhYWrR8eyLfg+UOWxhUt7W21b/N7k9uMd5ES+S90UapaL6gaKlA+/pzdKl2Ayw
 /vrWxOU5teb1C/lsoO1VXSDl++qxCdWY6VmI1vly3q/puM9DJlVRo5avwjG9PrMOydBh
 SklA==
X-Forwarded-Encrypted: i=1;
 AL+hErEOFb6UTkFTiwncVXgmY/g/n0D/2mzve8akHyg16oW1TWJk+R1Hya3fcLAFEMP6EzS9EuyIAAk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9DHR8bUcPd5iatdansDfej0ppxI5q7FjryXL9CQbTUdQTMwPhB
 NMdUg01118Wf8x/jibC+igY4AOb5Pd+fK8KoxWQUqj6cVNBCxrc4/pxLPzt1gO9TMz9ErM8OZEY
 JtfjNub1M9h5i
X-Gm-Gg: AZFdTZddnDshT6GOkp8ASj13/t7SEJEDSve/71elilSVU7N7p/4AFL1bZ8tyVgfG8r9
 4TchCAygMEtlhyPOr77fW9BaWFC/pyYlOtz6KDkH4pFX8VGW1Rq2ndU6DuhAE39OEbymOhMe8fb
 gNMAZPhLJB1TfH4Wn2U98cBo0rPkNbdJmuFNQlB3Z4p1aki+hfzPoykTXv0zF00zXky/9bDEyc3
 PWRiANSVBs7xctaSoDwwuFD3uN2PsSM1ApND+nec22yGKfXnbIbl7OL1IewqM8jGD9oawqQa2hC
 ssFw8zOWdMawoP/4YZk1RMwHFWEhYJIdkOlHG7keZPL1pj6IPiO8Bz5o5ZZ2GwO9iKf3gxfi08m
 3vYHZv7958Bv8hecd44yxNFqFJMcUYO3Y8VWJ8OmzLxJxkurrHOFcymwfje9V0zjo+EpKzAiz0f
 RuCfPsG8WACF+nTulRjcBrHjdyQZVLouYjtXxISw7UC+/tnQMeLmmXGULdfLbaAe6YvKnWxNN7F
 8q1LQQ9kjuh5+BmhhYzlYJtlKqyXPvmyQrJMmlKhJUZZwJNWG/wmQWvKXh05+ZEiUBxNzRVN+52
 1mSEHniRSAWSUzyUNp1mvRTXUA8V+fBzUO5wsvOSmpPKddPBXvWv9b1VMksgEbHjI1cyF0qqH5F
 sjsMJdksj0eJepuc3IENEHzqbLBzIyuxoYfvgxHp9B8v4YjGJ4y4lr1g60JtvsR64JFtrbVqLcN
 8ldCx1Ka4R+lfVlyH+dMAAOAAPG5AToQ==
X-Received: by 2002:a05:6830:2b0b:b0:862:bda5:b876 with SMTP id
 46e09a7af769-8643c2e5ae2mr2689225a34.12.1796835114710; 
 Wed, 09 Dec 2026 08:51:54 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8643d9987f6sm2864596a34.25.2026.12.09.08.51.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:51:54 -0800 (PST)
Date: Wed, 9 Dec 2026 10:51:51 -0600
From: Tom Rini <trini@konsulko.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Aaron Williams <awilliams@marvell.com>, u-boot@lists.u-boot-project.org,
 Naveen Mamindlapalli <naveenm@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Bharat Bhushan <bbhushan2@marvell.com>, sgoutham@marvell.com,
 George Cherian <gcherian@marvell.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Stefan Roese <stefan.roese@mailbox.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Paul Cercueil <paul.cercueil@bootlin.com>,
 thomas.richard@bootlin.com, gregory.clement@bootlin.com
Subject: Re: [PATCH 6/6] configs: add octeontx2_cn10k_defconfig
Message-ID: <20261209165151.GV3176972@bill-the-cat>
References: <20261209100931.71325-1-maxime.chevallier@bootlin.com>
 <20261209100931.71325-7-maxime.chevallier@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="V6ahMjPFaQpbNo19"
Content-Disposition: inline
In-Reply-To: <20261209100931.71325-7-maxime.chevallier@bootlin.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--V6ahMjPFaQpbNo19
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 11:09:30AM +0100, Maxime Chevallier wrote:

> Introduce a defconfig for the CN10K. The UART is initialized by TF-A,
> and uses PSCI reset.
>=20
> Tested on a CRB106-1U (CN10KA).
>=20
> Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
> Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
> Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
> Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> ---
>  board/Marvell/octeontx2/MAINTAINERS |  7 +++++++
>  configs/octeontx2_cn10k_defconfig   | 29 +++++++++++++++++++++++++++++
>  2 files changed, 36 insertions(+)
>  create mode 100644 configs/octeontx2_cn10k_defconfig

This should be folded in to 5/6.

--=20
Tom

--V6ahMjPFaQpbNo19
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxmHIAAKCRAr4qD1Cr/k
CmJEAQD5FplnV+FhrGV6nX4lFFZarUyYDwdGa1cx1ZXC90hjUwEA+29TOy4v1HN2
oksorEeRX1jfl/ESp2w0CM/rLP+RGwo=
=XeZ0
-----END PGP SIGNATURE-----

--V6ahMjPFaQpbNo19--
