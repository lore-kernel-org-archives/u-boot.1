Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB14606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 19:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ofiNuz03;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=rOVht7qo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD6EE8085F;
	Tue, 15 Dec 2026 19:33:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2OtNMgbQ8QnM; Tue, 15 Dec 2026 19:33:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 74DD781F50
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797363236;
	b=ep8moYil52Ck0uKJuVWtR9BJ6M0O0xe+sZXwIjeSEsGB7++kxzBFrfQCTU+7xPTqSgy1
	 eT6n7H/oduRnQECUUTgiHAnqX1bf5unOImv/t35nSjLsF8f18phkSrGMT0WBQ3kNoe60K
	 HNXlSC2GLtPx6LzhYtq636ixdV7+xe5uM4GlII0elq7sMceGXjN5s/RvJSsX5RSuQ8HuJ
	 c5uy62ksFliSCOy52eeltz5Ez/sdzN5ZzuQbtuu/VYblAOzQefo2VjXqNLwgfKuRX/NPV
	 t95Hl5JyrV6hrgjmmLuQQ9zW2J41x288X6C+z6rHQzr/7jc2QfhVBPzQhNUadXAk3Qg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797363236;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ZR7RYXf6zPmUIdNfWmtSr61bAdRgrqj0WwNTQ7qUkOk=;
	b=csV9JLM7LlXQOv6WzZMGbYUk5fTUww6836yAsbB9VrTYpg98LSt9K0alKHgFbTM2ROWu
	 ZnXTctcwEe+bz+aFGCzsXj+nA6tM86deQ+uspIZdGzaiQF2T17PSld6OOKBQ9UX+PO35H
	 pf2JfkwSeBQ7zkXtVU3FoAAvHeAoiqVp3S3nwgXKbdY7oAZwbXT6zSq5s2k+fffRXcWkI
	 byhIhbQs6JTKiXMaa+YZy8BPyLnha+0gmvonGho29NHIIuYb+JmaYnqb4+kF8bBdJmO/K
	 F/SGA5QWm7ZPKTQp4aefTSpwzDQ4vt4/h8gjlClztWStzhNNMfLs2jTiXkj5Lsz66Gw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797363236;
	bh=ZR7RYXf6zPmUIdNfWmtSr61bAdRgrqj0WwNTQ7qUkOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ofiNuz03EO12B7SWJLdMbjaUf+AH4pM5gLImhqCaEU9f6wAs3nl9X3p3FDBiFbLZ/
	 SP6pOCtVtqThnwZ/S3eZrCwjWOK5cgFIQOiieyHkKjxhQUCUvhR9KP/U8txLptOvWH
	 +gtUzmDDZbKdSuYXJXnA544RTSXs9QEBM6aiozf+t3gNUc0elBPS7uCb918uN7fuh/
	 5K1ofM01pIJzG537dcLeDTWcYFvnkZ/v+B1li0eKGInUMQ29nUhO5XEILU0ceFwB0Z
	 5fiwmPwmkj2sv2W72Wlz/ux4lub8ElFhC/fnUkvjTY1A4j2hdeXk1GF8kiatoxCtqc
	 9p5Ob5IHL07Jw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 74DD781F50;
	Tue, 15 Dec 2026 19:33:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D0663372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:33:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B692F60DA4
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:33:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IoVu7CVi0--0 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 19:33:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A96876065A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::6"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::6;
 helo=mail-oo2-x06.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=rOVht7qo
Received: from mail-oo2-x06.google.com (mail-oo2-x06.google.com
 [IPv6:2607:f8b0:4864:31::6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A96876065A
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:33:53 +0000 (UTC)
Received: by mail-oo2-x06.google.com with SMTP id
 006d021491bc7-71cb9ffaa52so71242eaf.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797363232; x=1797968032;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZR7RYXf6zPmUIdNfWmtSr61bAdRgrqj0WwNTQ7qUkOk=;
 b=rOVht7qo44Tsn65TOEhrI9Y7SzL6d8ngnOMctYj09+jvP6C6ApXWCNU/lX9foS5h7G
 jZb3M1amPUm4+nyrsy1u5IeuMygNWyiz9fqOi6NFfMOJ/HwY6L7bd5790KO0jp+8WlJ3
 qlStBWO0VKJrPqfiscScmcWfA2tJ6vlYtxOwA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363232; x=1797968032;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZR7RYXf6zPmUIdNfWmtSr61bAdRgrqj0WwNTQ7qUkOk=;
 b=zRCjG5/15x07rGLoSPu5XK0o/WMpvOGAyqYkMtSkwHQaWBbsTHFac8fYda2ftQate3
 hnYJhrmsuBCnENygRBh5T8M5HwbVs2YKgc1r9ajUR6K6B13XGsmJmYfhw1Bj0FxTtL7P
 p0NRMMeiPh1+bOv4nBFhJS1PsnaT5OX4Ujkqnu5Gpf+cloLXTPULVMWUo5I43sLgLZyt
 epZcm4zLfeoq3x26qVEVIKOO8PN1iIWqXMJDCJsFZoEUeWfYZ7CmquwftOBSYjDp2IfQ
 dhhMGJV5LzbpBtIBTsZ9ewWUGVFCWgnUR3ypSZZY47YvSVVGjyYAhQgWI+G/Hf6rIE7m
 XnCA==
X-Forwarded-Encrypted: i=1;
 AL+hErFuPHJs8hKxeFWvD+tSWhrBQIEq5HXak8u46tlxsWiTLKxZ57ksS5jteq4a/SM4Vc28ZWK65Ys=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGqjizo2Bc0kEsM4SSRZqx3sdK0YLUADqytHF3eY1L/SDQoH8YD
 mNHlWVQyp2EJMabruE0hF1guzHmS9veFY3lU9uRjjZAuYKzI1o7ayrXnpCw5S9YvH1Kyd600GHq
 2EN1BE2HSATfkpEU=
X-Gm-Gg: AZFdTZcnoxEB9w7BjgfN8pwJ+yLzwtYgrCBx5UzQ0OJn1AI9Vf/2OgYTaUNIEpPxYRS
 ANRWUBuZEF95sMLuplIvdzoHaYcEwaJvoDywaXRCb4KaaUtDwRvpy4wJZd8pK0L2Lk0knHSH/3S
 kjySePfozrom4Ve+G3NQyZQSEz/fvJFA9euq35ZJ45XCP7EiwLSlIb8IqbTE1WqnxC4sAuQNnRl
 oqiQwme/IEl8XLvOJzN9nu4ciariH4L6u6qmSev5zSKoRl1yn51ZI5IczZVePv0jbsKp7wu1HMI
 s9ddlfovj4U4I7Ihsjxe02xVJzNm6VS3JT6Lr5NMi2JVvn4EhPgpr1hhwBEGGioFmeL6x2ZMQS5
 p1vvzcikmpw9lAFO6ZqoUgQGsqg6X/fG9yEQBkxuYYosUl7Pw332eIpUE9dRI8fvZK4lisa7WPv
 8udMCsux4ROghHGefhlNHRYSeSxhUWOPJySiHiYPqJrwMy1Nj/NJ5XivZqBBnjQpc65I8gnMBgs
 YfO7lXnL87Ryt/syW5c8BMiDXTIwcgXt08lUxAS4kaX8kzoRS/5UusCQpF/ErUPdnzhLOm6eQP6
 RA6opUlOYQCFQjdsWV8qj0fsGLsxBPkd2+SQ6gHAT/0JgWmA4kB0z1waq04o4ZsPh7/VnSMdIul
 jKLdHUjB2QelyL58d56UT9YaUOKNlqoK3oYQPWwjyhz9SNwly8/fbhXuU3Nt/gPDmY0w56qEDC/
 exISH7bjmrDuJ1WmSoHsUM6dnL4vFB5H1gWe7TdPow1djYDrK60Baq
X-Received: by 2002:a05:6820:4088:b0:70b:9806:c916 with SMTP id
 006d021491bc7-71f68718e25mr95693eaf.51.1797363232256; 
 Tue, 15 Dec 2026 11:33:52 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa27185bsm2556679eaf.3.2026.12.15.11.33.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:33:51 -0800 (PST)
Date: Tue, 15 Dec 2026 13:33:49 -0600
From: Tom Rini <trini@konsulko.com>
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: Quentin Schulz <foss+uboot@0leil.net>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Jiaxun Yang <jiaxun.yang@flygoat.com>
Subject: Re: [PATCH 0/4] CI: skip fewer tests
Message-ID: <20261215193349.GQ3263933@bill-the-cat>
References: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
 <20261215171754.GP3263933@bill-the-cat>
 <eb0c23a9-09b8-4cd3-b8c1-50e10532ebb5@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="8KD+tTRGBFhuIxyf"
Content-Disposition: inline
In-Reply-To: <eb0c23a9-09b8-4cd3-b8c1-50e10532ebb5@cherry.de>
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--8KD+tTRGBFhuIxyf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 08:01:31PM +0100, Quentin Schulz wrote:
>=20
>=20
> On 12/15/26 6:17 PM, Tom Rini wrote:
> > On Fri, Dec 04, 2026 at 08:12:26PM +0100, Quentin Schulz wrote:
> >=20
> > > Our CI skips a lot of tests, this adds some back that are easy.
> > >=20
> > > It's mostly due to missing packages in the container image. Of course,
> > > the changes made in this series only apply once we have a new contain=
er
> > > image published to DockerHub and we update .gitlab-ci.yml to make use=
 of
> > > it.
> >=20
> > Thanks for doing the work here. Some of these are a little surprising as
> > I thought the squashfs tests were run already and more reliable. In a
> > few other cases:
> >=20
>=20
> Probably should ping the people who implemented this and see if they can
> help. I don't like it's flakey, it could mean we access uninitialized mem=
ory
> and that changes what the cmd prints for example.
>=20
> > [snip]
> > > =3D=3D missing defconfig with CMD_LOG enabled
> > > test/py/tests/test_log.py::test_log_format SKIPPED
> > >=20
> > > Then some others likely due to no board having a proper config set (t=
his
> > > is something related to the test environment for boards, haven't look=
ed
> > > into it yet, this likely involves u-boot-test-hooks or something):
> > >=20
> > > =3D=3D missing env__bootstage_cmd_file
> > > test/py/tests/test_bootstage.py::test_bootstage_stash_and_unstash SKI=
PPED
> >=20
> > These are ones that we test in the Sage lab, as I can enable them for Pi
> > (and in the case of bootstage stuff, configure appropriate memory
> > locations).
> >=20
>=20
> Ah, was only parsing .gitlab-ci.yml and had forgotten about
> .gitlab-ci-sage-lab.yml. Please ignore the CMD_LOG one then :)
>=20
> Do you have some hint at where to look for what would define those
> files/variables (speaking of env__bootstage_cmd_file as requested by the
> test suite for example, or anything else really).

It's currently defined at
https://git.u-boot-project.org/u-boot/u-boot-test-hooks/-/blob/main/py/sage=
/u_boot_boardenv_rpi_arm64.py?ref_type=3Dheads
and to be clear, I've said before that I'm not sure this is the best way
to do it, it's just how we're doing it now. I had expected private labs
to fork + branch because it ends up being lab details that need to live
somewhere. And some tests are easier to "fake" than others. The PXE ones
for example use the documented sample config files dropped in a server,
and the EFI stuff is already automated for QEMU CI targets. The kernel
one is harder, even with the FIT stuff there now merged upstream
(https://git.u-boot-project.org/u-boot/u-boot-test-hooks/-/blob/main/py/sag=
e/u_boot_boardenv_pine64_plus_na.py?ref_type=3Dheads
is the example of what I mean there).

--=20
Tom

--8KD+tTRGBFhuIxyf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayGWGgAKCRAr4qD1Cr/k
CmVbAPwL4dg9Z+IalPTBVrnQxj3Huk0Nb4Nr1jrtUTl7tGALagD/dxO8qJF+3fcs
FzqreNDkBNKhnKd3fSMCGRQ/vYM28gw=
=jcwN
-----END PGP SIGNATURE-----

--8KD+tTRGBFhuIxyf--
