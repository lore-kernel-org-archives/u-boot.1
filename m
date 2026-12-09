Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0F6606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 18:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jBlOIuDn;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ox3Ylro8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9971160ACD;
	Wed,  9 Dec 2026 18:19:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YG3D-tfBGSQz; Wed,  9 Dec 2026 18:19:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9102560A6A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796840393;
	b=aFO3LPryJYvRwdlrqsp1GxLtSUR1sv+fdvCT6jug8MS66w423zR//Dy6UOYLgS7Damgn
	 WShnM9a//YR3sGZT0W/20MMewitI2JhpHJhMEdfDuSuoD+SvOA0PhrGkz7+f2K+FvwjFG
	 s2m1WKMjAVWzkhqDw6EEfbGJoT+BYfwrcfhoi6gyXanhey/oFbKrUQcwj8D7eQeTpZ+AM
	 am6biRvDHOz9mvX8OSKLkLH2PzIHXz6Mrm24kTBoF7cDpxC2viJaiuXvFJrMERsfh5wRn
	 J37OulhloKwVTF+Ddk//05n7YlW0lc7neZQBFw0D3kCHIx6DowVqGbW/SIf8impKW2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796840393;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=RVQpBetktdjLWMVCaTAX0YKc9w5e9zppXk+aPZmp7LE=;
	b=i705GxWNOJLOEBS2Px7WjYIymAZI9VXBKTP4oulx0NrqZzbxPtzvLA9GqdGGrFTn0Gnh
	 HHLQq8RN4bMEKveYLDDqjfOOAv5LpTt3zsjQimxxZID4myf2S7olYXz9sH6FL75OnH6rG
	 skpbFoejeinrtGOTsOhVYPJ7gqOK4+NkGKgQbJF8JsFXjiANFwVOumUx4YtAZ0SvLldoF
	 OCaxpEYLFSEBPI1tPT2o7QibrCzNR9vshEc3P3mLkQFeMTHjv+EA567xlHwHwlMqbNOSj
	 isdP/DVh6EWk2Jnlg+QRajKamsK8LIAT08BOnFD+QR7DPW9h/MAhCIqTm+RFXQZ+7MA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ox3Ylro8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796840393;
	bh=RVQpBetktdjLWMVCaTAX0YKc9w5e9zppXk+aPZmp7LE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jBlOIuDnO5pe89jPZcdAiXJ7o6weB4GrFA5HoPlJxAYhgDctDrnXc//xmql2CJJKR
	 Lh+Y1oP3iZrtnPxH6wrOo907eetszOBr2LXUoxQvCY3F1nGtwYSANolxpwlta9bJxF
	 KWNXZtqHLtDdfLBnKOI1epp7q6LMPTw7Ja8R53FoIfp+gn/7ikAR7Ihwsd2eUe+UqX
	 ZoviDspunm4t81A38UgaFpp0chamLGIf2pANvtnT+uPmGfluiHrSMvQuvIRXifuM7F
	 UM36NHWuG+wby94yD3I6tTXM7laDfZampW69PmrMtzAFGgR5vahPDuBsiJkdoqVEiX
	 urBgga7eZYjVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9102560A6A;
	Wed,  9 Dec 2026 18:19:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 39D4F1BF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 18:19:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1A8A060A6A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 18:19:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mxpvL4k17ZRy for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 18:19:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 06A7660A42
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:32::5"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:32::5;
 helo=mail-oi2-x05.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=ox3Ylro8
Received: from mail-oi2-x05.google.com (mail-oi2-x05.google.com
 [IPv6:2607:f8b0:4864:32::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 06A7660A42
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 18:19:50 +0000 (UTC)
Received: by mail-oi2-x05.google.com with SMTP id
 5614622812f47-5725b4210ffso392197b6e.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 10:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796840389; x=1797445189;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RVQpBetktdjLWMVCaTAX0YKc9w5e9zppXk+aPZmp7LE=;
 b=ox3Ylro8LP7MM1v0nfXl0yceKZ4jTNW4r2TCI7bmQFIr+XoesbnXYIO8PPd5ZwW4PK
 hdi3XvQlTML2ZH2vGii/WTJ7X+oacp59aeGuujKqTFhV9I/IvMixg3KZVOhf5SScdWkw
 qUHnesKZEGRQYEtjEtahSkMJy6xeGhCkFpQMY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840389; x=1797445189;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RVQpBetktdjLWMVCaTAX0YKc9w5e9zppXk+aPZmp7LE=;
 b=g+EpZxGvODTW7mwDrt/e9L6ulYJlu9se+bvHbsCw3VadqjDSJs1Kyj7bSklCV31AGj
 sPm2rVt/BfMK/swTJjMIloqFvQ7YHjBoyopROIW4WDNUAWGovRg0Wv1e77zBGEJGhMC6
 pRFgcv/jipnKmEFVw/TAvkwCG0BytK2rFXFaTOsx+Be+TcBF9COaxVTy2hWgbsaKBuu1
 diZxg+cvoiVt7S6YIVHaFVtJ/yDXKh/LS/Ip+4ku7fVqH9mTWd/tnHtJOQ/OqTXaam0R
 k4VHz+mdrHbmBgoo14PPb+aFC+RRWxwIfYkIxDTtEcg7tgm616XqovKEvZ27cI7G/O4K
 G42Q==
X-Gm-Message-State: AB4q+uH1UgfRfXanhMX3OrEmH6IezrPbWUU2pjB/r3cmK2hSda0R+BMw
 PAMKDve5trF/qu1ifH+mXNsyJczoQHK1S4pxt/2u4yoCiON7mw68my4XrshACSyJnIM=
X-Gm-Gg: AZFdTZdwOR9RtTRXGWvLK18nrPtLTNYHYMGNc1eC4/mVF70M9aFNhtMlQR4Rgtmyiwz
 TZVjVLzf7Sor42aLXb2Mrqq7GoeoX8mplPul2RSkwQ+YADV+QXdpSQJBtNxdiC2as8/LOB9Gak5
 F9WCbxF+hbgcbWX+LBk2N5w2ZxjGejOLu317mmXQ8wpbu5b3pgpr/kX2KgDJYOG3Iv+MNk82vbf
 yRPrFaJX78wDEIGX/VFqcmn60bhP55TF/DhszM163liSHWGqXWTwyaXaIlOdZf6ata1Aq0sT9+1
 uUNzCpn8C7bnT6tcpxF9jqhPdXQkFUKoQOrfBsGqQXkCTBn3gX4skJXs+AMABy/IHbcUdfWYuUS
 SbFSQOJRCqQfYxbQl78jZtAJxpA25WIvDwMYLsSLN3O9X4Bl3JeS6jzu8m/VGpplDIjjou1S55e
 GtcMW++tIT2NFL5nL7BxtCt6ctboYw3n0zhdpOzWOa8ZXS0Fw8RjQ6uH3ggBSzxEX/i4FjERpXF
 bZYSjnrIVLBcM0kGxurQqRUa7cxDJ+3zimTDfEM07vtThMhvP0Dbq2KbxEsgE4luHjERHbZ7KNq
 zZEH5eQR6Hy5ntMlx9fZjSTdFBfM0bt7Sh0OOd3j/agDQHiGrzLpBQz6XEXDg1VlE9oOJhAw0kR
 UaYRlaeju7bIJCu9Nre7QC3afdi8OgCgs8LaDhRxcQr8OakZqh6lEvd6bbc6ea6b1uhWWiby3nq
 GU3f31MPk4UHlImA00QV23lY9Po/4Egpw=
X-Received: by 2002:a05:6808:190c:b0:4f5:20:d847 with SMTP id
 5614622812f47-57f93df41cfmr3265320b6e.36.1796840389165; 
 Wed, 09 Dec 2026 10:19:49 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f9609a09bsm2108095b6e.14.2026.12.09.10.19.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:19:48 -0800 (PST)
Date: Wed, 9 Dec 2026 12:19:46 -0600
From: Tom Rini <trini@konsulko.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>,
 Markus Niebel <Markus.Niebel@ew.tq-group.com>,
 Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Quentin Schulz <quentin.schulz@cherry.de>
Subject: Re: [PATCH RFC] test: Add more tools tests to CI
Message-ID: <20261209181946.GX3176972@bill-the-cat>
References: <20261123-ci_more_tests-v1-1-52e9984f42cb@linaro.org>
 <20261205155426.GA2656162@bill-the-cat>
 <a14cc0aa-4533-4036-a968-d6c0cf1d76e2@linaro.org>
 <20261207163158.GJ3176972@bill-the-cat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="1/GO5qS2QI8cvHqa"
Content-Disposition: inline
In-Reply-To: <20261207163158.GJ3176972@bill-the-cat>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--1/GO5qS2QI8cvHqa
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 10:31:58AM -0600, Tom Rini wrote:
> On Mon, Dec 07, 2026 at 02:53:21PM +0000, Andrew Goodbody wrote:
> > On 05/12/2026 15:54, Tom Rini wrote:
> > > On Mon, Nov 23, 2026 at 03:19:18PM +0000, Andrew Goodbody wrote:
> > >=20
> > > > 'make check' runs various tools tests that were not being run by th=
e CI
> > > > scripts. Add the missing tests to the CI scripts so that CI will be=
 a
> > > > complete super set of the local test runs such as by 'make check'.
> > > >=20
> > > > Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
> > > > ---
> > > > This patch is in response to Tom asking what is tested by 'make che=
ck'
> > > > that is not tested by CI. This is the simple answer that shows what
> > > > tests are not being run by CI. This does not claim to say whether t=
hese
> > > > tests are actually useful or not.
> > > > ---
> > > >   .azure-pipelines.yml | 4 ++++
> > > >   .gitlab-ci.yml       | 4 ++++
> > > >   2 files changed, 8 insertions(+)
> > >=20
> > > Unfortunately, today on next this now fails in CI:
> > > https://git.u-boot-project.org/u-boot/u-boot/-/jobs/165564
> > > https://git.u-boot-project.org/u-boot/u-boot/-/jobs/165565
> > > and it looks generic enough I expect Azure to fail too.
> > Broken by
> > Commit 654a4823ee79 "board: tqma6: add support for variants with i.MX6D=
P/QP
> > CPU"
> >=20
> > It is missing a file
> >=20
> > $ cat configs/tqma6qp_mba6_uuu_defconfig
> > #include <configs/tqma6qp_mba6_defconfig>
> > #include <configs/tqma6_mba6_uuu.config>
> > $ ls -al configs/tqma6qp_mba6_defconfig
> > -rw-rw-r-- 1 andrew andrew 126 Dec  7 11:34 configs/tqma6qp_mba6_defcon=
fig
> > $ ls -al configs/tqma6_mba6_uuu.config
> > ls: cannot access 'configs/tqma6_mba6_uuu.config': No such file or dire=
ctory
>=20
> Ah, OK. Adding the commit authors to fix the missing file. But, any
> ideas on how to make this a fatal error intentionally, in the future?

And very frustrating right now:
https://git.u-boot-project.org/u-boot/u-boot/-/jobs/170547
Which is how it should have always been failing but only fails on this
runner (which is Fedora under the hood, but, it's a container, that
should not matter at all).

--=20
Tom

--1/GO5qS2QI8cvHqa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxmbtwAKCRAr4qD1Cr/k
ClUJAPwK56GidqeQ0OYz34CgU8HYZT1pu9jeGPcrDA19nkRdegEAiAZXDC+40KFQ
eoKP4TjBfccyNL3E4rc5uUkJwH7UAgc=
=sepx
-----END PGP SIGNATURE-----

--1/GO5qS2QI8cvHqa--
