Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A61606A333
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 15:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=C7RNFmWZ;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=POD8eFFg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 355736066B;
	Sat, 19 Dec 2026 15:19:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FsZOyrGuK6YC; Sat, 19 Dec 2026 15:19:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7650A60638
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797693573;
	b=VmcQrr233C8NN+/WTsGisGRr8SuPHfC/GxQopV7/CNGqrpMesU4psSSQwt+gq4TV8XO9
	 X72qAHiMSKr9nts1Vj8MaVKn741S+qe9agyR1bMMwbiXNIxeermTdUQ3YI4hsqb5hasmH
	 Evfr7fC+BGVHnSczLlR1Cn/9M3qfwva980EoWz3KDoOuM6xKkYrPTNofB86j9/nTnsRw1
	 k+QwkUoddQ1rLGH7qDDl/T2jQULPh6J5MBI/efuZ+qaVzU4d3CiXCptdXk2s5IjwxtCDd
	 8dsctKlULidNmSwTqtsd/t2m+tl5bYdlAeHyL2DZ5RC9jSpzQ1sunDRYBhEl1dopuRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797693573;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=u/Qyw8O5qpBgYEWCJcKfuh2AbWwhZNeA+rpE/r8sBa0=;
	b=sAYWJR6X82rYac1Y7DPO4y9MqtcOdwo5R8PFQlQp99jHVvXGC71u3ZdG3x1+3/apJoky
	 tjheili/fNEbh/h8LmIHn6gk8WoM8k3ZQvVLXsYb47gChDQ7QyR52H9AIH6z+bMr0JyxW
	 2qkWwmnBycuT6nZcL3r8CpydgbH45jjEZER1uhdMFWsyX/9lirWB0qR1AoLyyfl8oS1AS
	 xSzNSPCpMJaB2AKjghGZOVL/RK0lZIg888lnnUHA0tNWVZ4m+IIeV9998rOpgiLixWkoG
	 L+yhgIk9jClDfCL5vBnipcoDctO5jAT5ub7kuH2ywjeZ4ZrD8I29gaNCiyE+NQuW9mg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=POD8eFFg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797693573;
	bh=u/Qyw8O5qpBgYEWCJcKfuh2AbWwhZNeA+rpE/r8sBa0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=C7RNFmWZ73T3gGnLIwDDHRftJk/EhNSQEtQQCtTOKu14TG1N689P2mCb+9pWxsHtR
	 17fD25MZkB+LsHbB0z7yXrkXXN1zun4jVqohWJGkAVw4h6007kqRn6rPHVkLDM73A3
	 sOPw7mqLaE9vEBhrRQ0ed/h6PiVMBu7NeMSQXu8D7EIYoQQWKWThZrd2G2vy8tuSGZ
	 KjUTnBpO6X1NS/59aXi5J5xpFi+9qxnPXZnvnoNuAO5GEcudw7Aba7lmmUBRVdKTTJ
	 eSEG/vMB6fnbyokV4N/oSenJHfbdvL7oX2undvin2/wdhghe2VqwqUq15DwQcUcY3j
	 LGYH/kPD5wcXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7650A60638;
	Sat, 19 Dec 2026 15:19:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B37B63499
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 15:19:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A3CB960638
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 15:19:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xKE27XeRE0YN for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 15:19:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E862360631
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32f; helo=mail-ot1-x32f.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=POD8eFFg
Received: from mail-ot1-x32f.google.com (mail-ot1-x32f.google.com
 [IPv6:2607:f8b0:4864:20::32f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E862360631
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 15:19:31 +0000 (UTC)
Received: by mail-ot1-x32f.google.com with SMTP id
 46e09a7af769-8661bde0190so1980546a34.0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 07:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797693570; x=1798298370;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=u/Qyw8O5qpBgYEWCJcKfuh2AbWwhZNeA+rpE/r8sBa0=;
 b=POD8eFFgS0/VARq++kYVO77ZEgR/JfQtNhig4zLwXqoDETLXc3iuANRMrunYZcq6QS
 UWMVF5pbETq4/x0V4ecZYZDKA/Wntg5PcqK629TNCU4mDzMb4tbwwREYlT7ngxnHBdPB
 93TGYGC9vSWrC+MT7Yt9IV34aSEFtAsIbNxPE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797693570; x=1798298370;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=u/Qyw8O5qpBgYEWCJcKfuh2AbWwhZNeA+rpE/r8sBa0=;
 b=D4OPlyxaVqqSnIpvQz2ize6/uXjcPIV2givXMurfoCK9eepggZQOGZsRSFnQo+g5K8
 txPVPwHllAfDOb53E7kI1xruw1l8ourv2gQ3hoXSo4a8oXTk5r137H1UJPKRiDkEAekN
 v08+KJnWs2fab+BQWOZkSZznfloxA+YTcyNtvOgRNg/HIKVHORQmjw0MDoCZA865P/7/
 Bk+/CNbjaM4rrEsXaHghOH9RIKQsuNRXZekoqEJmcZwL7ua1eifnpm2J7fAsXWOe2Uod
 yibR4PAKIOhMV565A3XGwQ8wYp6BV8mDDkPxElPw6/MUFx/MQKiQuWkzhPReXKCjVIq6
 R2AQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEgM+vgDnnVV2dLSd/CxboWTReYG2LvmMLgVzbG4u7bB5GQkHwmY4msZn9/dMnQVBau1gOOwgo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGv+cv5l1K+UdWihB7uayFJHhDgbUZ4bhg/7BJj2NcO32ujONoR
 K5qel+K6NH7UyZuJTFF7WIwDorUNb+elKcEunanEg13VTyoCcn3NlFO6f7C/qzv8iUc=
X-Gm-Gg: AZFdTZfJRgz2x3/HxTJjVQcz+q8Yh8vSHUrnAM4VaDFXNGCfHPCIG0JoN/1Pq6YHTs9
 0wIZSS+1t5Tlkc/zbZoBS9glCbkfAtfPzF9VRzWktLiWEbW8/7x11YIOAL8mMvNOCE4SuzkGKiR
 TKjjPZwSLSxxlEd54WgV6veCHlBoQKYbYJW1I9yL8cq6/KHZ+irM02dEDdoPPKj6qOpZu++lwgA
 M8exoPTN+uKSD5dToQZEzeH2sguCe4hzABo3OXK1KKC+eEoMuXmnk5b9WnSWYmiS7T/xXbLHrWK
 2RFlyGroh/XB4Tr9hz0QNO8uaQuXT5/+m0FUZqJSI3k1wxHbTi8U8jHSDo89QpMcaT0i9wWNUgW
 lXvz8eT9d3dWcZAA0dOh6UHz9nczLzYJDIT62ziiTrFnUxD+yOJ5D8SlYsMa5hTTXb9adttA8ep
 v/sYoxN3jiHgpJGxHmhjjpPLtASe1dAqpZOMuf6/11nQFITkZ0B6CUkTXGRBYoyIGyG+m2Vnkb4
 mv+xiWhIvPNofogRckVqJYZD+y8F8Ms2RZ9c3jVrvdG5tMV41RKHlOWkcMZ+eFzwMVvP6GsYPNj
 BhLVa6UM7JfyqkLiwt/f4Ufz7zcpGRphSLc1KFacYCSlMzIymiHJdSibhYmWvPhifMLavWLWiAI
 ZNtX1vsP6oftNA+xACDRZ7EHWH2g4OEB02EonSZYd9Gn/c82sUeb0GXSI6x3ETluz4J6ZmfnnOh
 G/BGQYkE+XXLJm1UhUnkImifoEhekUtcxAV6vrKK6BiroD4JYc8qaB
X-Received: by 2002:a05:6808:130d:b0:582:3f78:8def with SMTP id
 5614622812f47-58541960565mr1668639b6e.18.1797693570673; 
 Sat, 19 Dec 2026 07:19:30 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5120ac5503fsm2125714fac.12.2026.12.19.07.19.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 07:19:29 -0800 (PST)
Date: Sat, 19 Dec 2026 09:19:27 -0600
From: Tom Rini <trini@konsulko.com>
To: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 hristian Marangi <ansuelsmth@gmail.com>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH 0/4] arm: airoha: an7583: dts and defconfig fixes
Message-ID: <20261219151927.GA3263933@bill-the-cat>
References: <20261208090012.3602409-1-mikhail.kshevetskiy@iopsys.eu>
 <179769183544.2134190.6265583701798192101.b4-ty@konsulko.com>
 <424763e9-e70f-4cc4-ba9d-5c5b9b678456@iopsys.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="eRP6i6+jo6iQYBo/"
Content-Disposition: inline
In-Reply-To: <424763e9-e70f-4cc4-ba9d-5c5b9b678456@iopsys.eu>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--eRP6i6+jo6iQYBo/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 06:15:47PM +0300, Mikhail Kshevetskiy wrote:

> > Applied to u-boot/next, thanks!
> is it possible apply patches 2 and 3 to u-boot/main or too late for it?

I've cherry-picked those two to main. For future reference, it's better
to do separate series, and note that they're fixes that should be in the
main branch, once the next branch is open. Thanks.

> > [1/4] configs: airoha: an7583: enable position independent code
> >       commit: 4453b284fc085cc8e2368c0c9e034ca7d2d9e05e
> > [2/4] configs: airoha: an7583: disable ENV_IS_IN_MTD to avoid boot panic
> >       commit: 1dc8a7a77bc807281cf5edafb7b1d60cf4242ef7
> > [3/4] arm: dts: an7583: fix scu node compatible
> >       commit: 1a293251b72548c13a9a6ecd71c70aa526677f1e
> > [4/4] arm: dts: an7583: pon/eth pcs nodes should be disabled in the com=
mon dtsi file
> >       commit: cc235603985374249bb43fb455671abaa538fc22

--=20
Tom

--eRP6i6+jo6iQYBo/
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayagfAAKCRAr4qD1Cr/k
CjcaAP0TVDMmjN83gU55LIGhnQHbVGsAuw4IgodkW4Chv2p3VQD/RpOprRsk7pEo
to/Z26I/5CZsXMHTu/gVALkdWXYbDAM=
=T0am
-----END PGP SIGNATURE-----

--eRP6i6+jo6iQYBo/--
