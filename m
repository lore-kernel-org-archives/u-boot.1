Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69761606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 17:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HnWrFN6U;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=LyRxtu4Z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4583660AF6;
	Tue, 15 Dec 2026 17:18:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kG-Dc5MvuJRf; Tue, 15 Dec 2026 17:18:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 82565608BB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797355080;
	b=emYKTo7SotTSYwIEl05UvTj2uuASxeTXj/GADa7HD2EsafQxZD9WvmyHPJgLzyu+Pz0Y
	 rnyw/IomcPcowz/vUf6El85LWDYa5I+8NpCxV/cqZ0MhxdEcUc+zRigYG1cjadyXPqw3V
	 uEQW0ZfsUSYCuBNSuwFyrbRAClgiQFZ9t8LLLKdxzcEfxuTTXqszQdkxGYt8qzP5bF0fH
	 lhEiPsGyppWgP9skikd1pzMoC46aw//287ks3uEbpxYsT+j7/129iZ5F+0CfHIbYheXsn
	 FvKUFllj7Si3+p7homaBfU2Hf31M+YU6/bIo0tVgRqgkANSHncGx4whfY+bpZAWsOVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797355080;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=mK/VgZA0S78ajGRL6SiBfb4HmDYrJHMZtvAczJThWqI=;
	b=JH6QPCvCByA/0avSw0aA/M9W48WkKHwX9ZehYcrj7xTxeQSpINYHRDOcFV7Kupz8ecJe
	 ikriQFSaTEVEM1y06F8Ai1NsdDFcdW/Pbgn/tFeOUfapbn0Cdz1YJZFXAtFKoJVxTjqLi
	 TM+Db4sQ2zx+uNPYLz1HEh4RVIceHYheyPPEaH7bYvSjgTFvQi3u4Tcy+R1YOS1Ke4oYx
	 uVEgOBs9xMaG+ZEZ2FMsFs47t4gJDKrh7FUhP1dCoBjN3kGxrclkJ4/8U6qDZnQuCVkYF
	 r9dxar+EMnxhprG7ZHbG5teBxpHMcyKcSm5+y1Cn/7mofqb/onK/CJ4V6nZA0KbUQ9A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797355080;
	bh=mK/VgZA0S78ajGRL6SiBfb4HmDYrJHMZtvAczJThWqI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HnWrFN6UPlgsErrkql1y4fiIb0tAULcMwXM2aUt0JJzxHU/psSsADAG4bzLn4J4Tr
	 ws2HJxJcWcDnu85OoBe8SBgzGiZi/6PjZMC4r1xVzt4duubzdcBlPOKWhtS6kqF1ni
	 /j+b9R6PcD2IdoO8V2IotsHPaKYAtBmq/VhJSMpXKm0DyeSE3WYEMsrOPRjNn38glH
	 eEWtOvq8vLXkv2Vu+2zpIdwT/G93KlVEdLH8iCcP1xPb4tlbv5olWe8Ta3BrID8iKB
	 pxSXWX7oitmJu3Cg5+G/hn6KN/qCN5ly7IT+gePnRuDEGHGup4Yinz/L6pac8vXN1y
	 RxIbv3wqR9+bw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 82565608BB;
	Tue, 15 Dec 2026 17:18:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AD1A5F3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:17:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9ED2640580
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:17:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kkpjout-S2TD for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 17:17:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DA9794057D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=LyRxtu4Z
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DA9794057D
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:17:58 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-71ad099391dso675426eaf.3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797355077; x=1797959877;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mK/VgZA0S78ajGRL6SiBfb4HmDYrJHMZtvAczJThWqI=;
 b=LyRxtu4ZFloVK0TbZcHsa71jmlg6KTn0hkHPtI8hXDyMutCJN/kc2Cu/344pJrxBGZ
 0+KzsUxyYjFrJLdBG3rOP+jzVLirQ3Zo7qVziGkMt/Kvh1VdUI73bHCnJCMru2WG4Q3w
 JtbgM5iA1rwKOhav2ZCci/dTP5S/9qTmzk14k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797355077; x=1797959877;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mK/VgZA0S78ajGRL6SiBfb4HmDYrJHMZtvAczJThWqI=;
 b=aCkFdX5xANRB0U88pmPsGDJnvUU+hCMCtptfyq47ZCWpoTc1RZRaEY6u80TyOL7B/B
 J9ot5tO+5nbhK+MpZpH+9/u+DsoIv1TDy+ZRQqo0mYoWFyEuUx5GQBMY5Vx7Y+r9xuDH
 F3hlOP9/ITzbFfSY6aBxV8iZedJirGGQon7wivisW7WUyR1iYvAl9E0quoDsPM0lxeub
 3tSgfwTNsTPXgqohgRkXkda3fhCvbYdq9vUQ7T1l3gETN6lKUnhR3TH+Qe3Gi/HCzS0+
 EcjMoJh2Y9b0ICuiIHzQEtd9MN54Z3h/c+Ps8Mdvm37E6aU56VhEVbd9V4mLJIhA7kbu
 OE1w==
X-Gm-Message-State: AB4q+uEObwZvsWLj3nHDNgNozzR1dBEi6coi8tuQsfp5sHWZ3LGh2sbB
 UrSfUBXX9gGmCacmvOknNoQ3ZMm05oUBQlOFK4v3f/wOXVrdg1wUMwOMJtVSkHUXzYU=
X-Gm-Gg: AZFdTZfHTGa/qeGBqVn7NNg8B01BHKMdiLEwIDiJNnxXGutCHCwNQKWI70EHG2PcwuR
 j5KpAcaoomaV0LYaAsL29KlvPAQNFKyZJO/UQ/QkoQUsDSZwQVxXCh2wZDQaCMvf1gwK4oR56mn
 NZs6/zl97ylJNELWbcFMsxOJiL/ZGcTClHFXdfYC8Lp0YEQYd7KgcOdrrbfXlW3ThPWyqre9jdN
 cnFYDUyABKhaxy7eEuJL45CuS+I25LHIUv+ZK9l6T4BcKajzjKiD8iYOeo3E5FaFdXuZ4jKbPP/
 86d6gV6+H0nK/39puqVvvsMuhV7KJ9rAlzgtV6/bJbVp2xFlVpA6JmO+UUq9FmIApt9NOq63ji/
 H0huuKoL/LqBFDoQkSNO+s3/J9ZDNkfCVylvX/VW++8Yp0+iD9aEaR94yeXABMF/lZ96vT8b3Sl
 TKAPekO3ZHaxt9hKEl9sgZ1MiICGuTloxLgToOYCFjnhcBD1wqTx1CtUkDljoGATWS9eBKLp0S4
 xEURpt39b1a7goBTkLXKm3j2aea2IJp76JRgwUTSAeT+QAiGGzPIMb0v9W7+JntjPcTEVcFeyFF
 GFcDf1H+5appdKIKRTlD9R+EzxX8WXEDkLyQCaLYTJau395LFrJhABrBBXuosy9hgssbis6Fvk6
 9P4We9oy785kauJgbUYLYy/h3hqr5gEdvLP9bPPqm4hT18xxDapdKsGl6pvrZ20ibJ24mgG5Hj1
 HLtznFfxF8aSGMu2ZQbFas3gWuhuZXLy93YpAcqna4mH0jtxMLh8kH
X-Received: by 2002:a4a:e0c5:0:b0:71a:ef4a:8693 with SMTP id
 006d021491bc7-71dfa0ea744mr1795304eaf.21.1797355077412; 
 Tue, 15 Dec 2026 09:17:57 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa3ea9a8sm2260228eaf.14.2026.12.15.09.17.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 09:17:56 -0800 (PST)
Date: Tue, 15 Dec 2026 11:17:54 -0600
From: Tom Rini <trini@konsulko.com>
To: Quentin Schulz <foss+uboot@0leil.net>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Quentin Schulz <quentin.schulz@cherry.de>
Subject: Re: [PATCH 0/4] CI: skip fewer tests
Message-ID: <20261215171754.GP3263933@bill-the-cat>
References: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="w7qyc3J/SMJsEyvW"
Content-Disposition: inline
In-Reply-To: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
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


--w7qyc3J/SMJsEyvW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2026 at 08:12:26PM +0100, Quentin Schulz wrote:

> Our CI skips a lot of tests, this adds some back that are easy.
>=20
> It's mostly due to missing packages in the container image. Of course,
> the changes made in this series only apply once we have a new container
> image published to DockerHub and we update .gitlab-ci.yml to make use of
> it.

Thanks for doing the work here. Some of these are a little surprising as
I thought the squashfs tests were run already and more reliable. In a
few other cases:

[snip]
=20
> =3D=3D missing defconfig with CMD_LOG enabled
> test/py/tests/test_log.py::test_log_format SKIPPED
>=20
> Then some others likely due to no board having a proper config set (this
> is something related to the test environment for boards, haven't looked
> into it yet, this likely involves u-boot-test-hooks or something):
>=20
> =3D=3D missing env__bootstage_cmd_file
> test/py/tests/test_bootstage.py::test_bootstage_stash_and_unstash SKIPPED

These are ones that we test in the Sage lab, as I can enable them for Pi
(and in the case of bootstage stuff, configure appropriate memory
locations).

> =3D=3D suspecting missing env__efi_helloworld_net_http_test_skip
> test/py/tests/test_efi_loader.py::test_efi_helloworld_net_http SKIPPED

I thought we did test this in CI on some platforms, but I guess it's
only Azure we do the hoops for a python-based http server. Mailing list
archive may explain why it's not in Gitlab? But it's also done in Sage,
where we also do some other network tests (and a kernel boot test).

--=20
Tom

--w7qyc3J/SMJsEyvW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayF2PwAKCRAr4qD1Cr/k
CpkVAQCcqRxU1ZFCW+iuNbP5fmHnFp4eFesTlm5Ab9jv6i+ygQEAmfdv6RBPkMTn
4Kr/kUR+KQ4wK9AhiK5JzZn5D7BpmwA=
=bAgX
-----END PGP SIGNATURE-----

--w7qyc3J/SMJsEyvW--
