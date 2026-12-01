Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4ED606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 19:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=t4T+cTF5;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=pYSsuv1M
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ABFF080F6F;
	Tue,  1 Dec 2026 19:13:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fvWsw--gQJVr; Tue,  1 Dec 2026 19:13:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D256980E19
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796152421;
	b=sLEWRLYUxTjIfXpiswxE/IRo97fEUNBnbQBPxM6JxDUdN1G2cYkBsGjsLWi5ei+4+2cz
	 cRmxg8zGjB4bxE3/b1+4/rU7ui3vzI5f15qRlFFzSPc1rt3L7pGT57UgluVke0ScxfoAy
	 Hmq4nvP1nobxTfc5burrN9Tyc7hrJB2SlhnjDvrTsnU4BrzxJ4w6cwce4vqnVwBZoS30m
	 RL0QU1LyEcFOSCMCYO655yWT+WuHqiAt9/B42x24jlKf52FSFgtcZJVdKmyw5J0ltSxRF
	 YDbccMjIoaWIXqx+lqZU9XFUK74fRQQnLYRcahBaHwE8Js0QkmTXzqC7qkVOIHG4hVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152421;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=D0PUL8y0zm/0TREQaR7jOTl3jDAHOIfIIKnfe1Y54/o=;
	b=gRzdvI9CKYiAYhO1mt7Wz9DXrxDVZf7/F2Xqd2LizdA8SryoF60XsewwaO9v6Q5KLRWq
	 l9EhlsQbIVDlcEXaaUOcCrmBBIIf7BTHi3Qws+qUv8YcMxMnXzEjstCPWxOYci0CV05rp
	 kedBCtr1lO4RPJHqZzsJ6iZwnZIBrkkWpmeoli4msZANW4wxC1UIyI5Df635RnQNsQzXP
	 ICseKWzAckLXdKVQP1BtXPPfhMIMy1iEVDXkXZLfUe4Kpr77gVQhy8TfvgkUICrKHDaa0
	 3YPiGJrbMv/XHkeJ+WMbQ9a2/wjpzM5y+bTsLhYYdFt0L3vRyDk7y1nc2fxIrFYUVng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796152421;
	bh=D0PUL8y0zm/0TREQaR7jOTl3jDAHOIfIIKnfe1Y54/o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=t4T+cTF5+PjmlTSi+fZqOPQyTePVqAmcT+/dECjayef1nwV5zDCk5Xt+O6lZXu5lq
	 BdnSIRFnYrcR+MPHwZBEj+Tbg+wZMPhavqan2hpi/yfnM9tgQOqT7hzAnfR91d/Mdo
	 qCbA+s5F6v4uiVpYkYUOw7FbHKRVzwUAeo3tontEB7Qm22SkLUXZncQr0j3IcULcXl
	 Cps5xlOD33ueMLRKubXKqhJwbDhZmal/hQ11/67LSBbNSpiIL+lIKqtTiYmZxbi4mL
	 DS5cyJm62YpDjD8mFh/j4sWgnUDM8tMm3pBU5Qj1XRtmNLOg0+lA/AFNvZX0h3zGkk
	 3e7XhGjfhpOXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D256980E19;
	Tue,  1 Dec 2026 19:13:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C88E1529
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:13:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B9C1A4067A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:13:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uMxp_rgJIiSe for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 19:13:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 38CAF40672
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::236"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::236; helo=mail-oi1-x236.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=pYSsuv1M
Received: from mail-oi1-x236.google.com (mail-oi1-x236.google.com
 [IPv6:2607:f8b0:4864:20::236])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 38CAF40672
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:13:37 +0000 (UTC)
Received: by mail-oi1-x236.google.com with SMTP id
 5614622812f47-4af81963f35so8587863b6e.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 11:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796152417; x=1796757217;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=D0PUL8y0zm/0TREQaR7jOTl3jDAHOIfIIKnfe1Y54/o=;
 b=pYSsuv1MHMO1z4MXiHpOGj4Vy6YSzoqc9+QWqPJIitHakuyJ9VgwNL46Db5ZvQ957d
 YzrXbJOA3Uuey1/J/PW87sPxhx5MJb0RX8PpQpR4m4R/PVWNRLKFYDqBqSV1WlTZr98N
 gaLiV95TyOVcjlUDTtZpvdGrCaajs0v6k33Q4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152417; x=1796757217;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=D0PUL8y0zm/0TREQaR7jOTl3jDAHOIfIIKnfe1Y54/o=;
 b=lpYr8lSiPYn7Y0itruOt67KVlix6HVBs67Bcnv8yhUF0fz9zvhxPEjG2/PdfXiphFM
 b7eK3KikNSnkGJCKjYp1Zz7JOVcdiTc5LT2TJ4zCktFklh6Suz+iIgg9+AU/WOKKOxCk
 vf3HfDbDyUsUBhVqXzFrj79ZJ71KsiqBCxZ6o0PScmtqM5Fy4ONmrhSs9IeRDIngmEAt
 hUN/QAiCLChCuQOJITBgz8eGWhdMf7jXKArkudSEceRsLJjtqV9LUUbzZWaEkRcu30Pf
 cpXHU+s+NLtt5fxDxj2vi5EHS4juGLiiN7y6EEx6akAmnhX5RuPjbQWnKPylfyngMgw+
 39VQ==
X-Gm-Message-State: APuU4Z+tT8SACSSUbxFgHV1xm30PKY4ffJVHH0fq50qu1BhpucPBmpsl
 D1JU6oFnI6M2okdlDJ/6QmXIOULgZzdnhO7AC9y2Tc6wU1nlQMxLfoQufO4EIRzXVR5PuBu82UZ
 3PjaqkKqLblkn
X-Gm-Gg: AZFdTZdxqysjqVE3fEZJ+pD2pk31hsnYvKQbOGvAONYh4zQzGXhKjpojPHQc4wn6RUU
 UyPHkXQZOnvGs83AsHU94vGhdTR5ZEdJTOjKTQMG9v1eWMJeF1w8IwQcldBkFU35ZkQ1mPfUdEJ
 jmi+FEkbGZg9f+XQIiB/tAVDS5NFbPR6BJ2ICb/Jm3LwG5QAvVFoLUrFu8GpGWHKFlJ89CYp0k/
 uvHwZhMR4BgyHLU7zHsrWJ3WQJJ0RrOKHR5ZVRKkLmWOkSpItob97f/AxloMuqSTXO1/CRxP5XV
 JziCJHlWkw5u22WpGalK2+pRYTcH908GBWcRN7RkT0HhvJ3r9p/dt+rJYYyrej39teIEU0Y+qcN
 0lPYEiGVCr1MNF7M2WvaxR+sd7K7hwcj/CIAK5ZFVV9W3X34VU9afkbEYhzDAJpCd6TT24V+XiL
 dDLzevPZBM5R9ttQbFPCV0v/Z145NDLnRbWXjS81FZ77SL+uy+tOl08vdsgWK/3J5Y5RFwPwFDi
 zg32EQpeXdO4HVg+ugnj4SCVQgDNytA6OBpLa6AlBNkp9PnZT+q8nr9uL/bMk1p+pafIwJDPx3a
 f8kVDPRBP+C/YPS3ptYFvqHCdqjXz2L0v92tPnNsERfz7PedwzhW3YRW00OV2cYI4WmOjc4XwS1
 C6s6yIfI6/3wQ3fmnmC3xWol0omd2cr2XPGk3h5b3v/Ym4GiHw4/08mZwZ/UwCUWz/8nOJh4pI2
 dsmogeJVNY0stH+EL+LF8mPDleQHLJIg==
X-Received: by 2002:a05:6808:50a7:b0:573:8745:a983 with SMTP id
 5614622812f47-57a0a937f38mr41634719b6e.27.1796152416896; 
 Tue, 01 Dec 2026 11:13:36 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a347636b9sm28658875b6e.7.2026.12.01.11.13.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:13:36 -0800 (PST)
Date: Tue, 1 Dec 2026 13:13:34 -0600
From: Tom Rini <trini@konsulko.com>
To: Jerome Forissier <jerome.forissier@arm.com>
Cc: u-boot@lists.u-boot-project.org, nd@arm.com
Subject: Re: Please pull net-next-20261201
Message-ID: <20261201191334.GW3176972@bill-the-cat>
References: <85939ff4-15f1-42c1-9ecf-b7f861c99d3d@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="mbmu5wmeQz2XSKcy"
Content-Disposition: inline
In-Reply-To: <85939ff4-15f1-42c1-9ecf-b7f861c99d3d@arm.com>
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
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--mbmu5wmeQz2XSKcy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026 at 04:30:10PM +0100, Jerome Forissier wrote:
> Hi Tom,
>=20
> The following changes since commit 8e939402ab242b02e50cea8b98c51cb4c51546=
fc:
>=20
>   Merge tag 'u-boot-imx-next-20261125' of https://git.u-boot-project.org/=
u-boot/custodians/u-boot-imx into next (2026-11-25 14:52:00 -0600)
>=20
> are available in the Git repository at:
>=20
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-net tags/net-ne=
xt-20261201

The tag is currently missing.

--=20
Tom

--mbmu5wmeQz2XSKcy
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaw8cVgAKCRAr4qD1Cr/k
Cp4jAQCsmwcWXDcR62NTVR/draBBhLTBeObbhm86iprmhCo3jwD/S0yB9lIazzxW
BQsffKZ+m91Qx/y2UHAmHPMHBer3sgM=
=9X4w
-----END PGP SIGNATURE-----

--mbmu5wmeQz2XSKcy--
