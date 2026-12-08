Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50ED3606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 17:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=J+sQ2S/k;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=JhlPCUFo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2377A80FB5;
	Tue,  8 Dec 2026 17:51:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id teeyWXXJzCpF; Tue,  8 Dec 2026 17:51:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6FB848100C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796752300;
	b=ildSWVcH+ynGy5Yd6LoUGTUA3FUVRKQYNCLn2sXHjnrtG6stDjgtu7CIQW5pRCOmz1qB
	 VzKZKyqkbUOkRqjWG9Qz4W5/HfJCQBYiuCOcxM5O29K8JB/H+31FrL++jPFzRAb3ttMzB
	 cGIjp4gCQWLvLgcN+LtiQuPZbjn1nDeSyWzGBHK+OvbYC6IpyrksIaokfFu8MgIWGUCLn
	 VKK4xexIZfp/V8f6w7WmxrLh0IRSfeVDrQaJQ4C+rPqLwS+waiaAjZgjxAABYZWQwmkR6
	 phX4SqipGLIRDDxMONasDgUpn/n4UPybjKx06W/jaEoJGMyEUlvwfRDCvwG7HeeWxjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796752300;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Yqs5mHYWEVxqKBLZE7Z/ZrxG9FmjT46T7ZajtNBtD5w=;
	b=e49uBLJjPD4mmV2dIFdnPcqazelmY09Olrg0OvVMdD69DBWfuxDFJofbEVvjvwjVUC7Q
	 ETI/tljve11gEZXIvKMhGHaos75cqzeoKawElpf9akDaDw6mnNOuU3GITHWX7sdbChTkZ
	 ouuBw1wgkTVbONVOqcaak2hFxBc4nJjtxv/dOoo1OOCWYvpKR1OUllMle/HTQhSEFKMFe
	 +1FYBTr9HdPQ/54DgQc3e9Bo/UcyQW+zkDXgC6JHMdmEb6Ah7Vm9zGJ0qMKeWqsmXEClg
	 xTmidQod0AwpiXGfiNABoK6x1s0qzG4zQcaj3cEcslcB79o6epMs3JuBiQP6L3/Sz5A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796752300;
	bh=Yqs5mHYWEVxqKBLZE7Z/ZrxG9FmjT46T7ZajtNBtD5w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J+sQ2S/kJUIuHpYWFMijw3J0+Wyh+s1BI+mWtXfc0KoLArE8L1eRlKPMUzQEAkiPQ
	 gFo0J0g4m9CZ4hLUeWNo38b5aSk7dUopQ+Ah1eKGi2yvfn2Bw7AK5WvfXPhHrrSKC5
	 vHzJzF22N59zWPfcRgfnnMC1a6+0YObMQ+daG/x+Vbzu8rmjRXStgOYP+6iUJ9PaNP
	 Ern2IJ7ioE2Af42lsLBOJ4MjkyU/RU89eMoecWornKi1umtcwqIIGLLtlEvoQ29Iw1
	 Bj9Kl4KtF893cZ+552DRZ936KqP25z/335wjR2iPFP342WiYkSe8dAwv+tb4tBd/Dl
	 vCPKVmWYDs43w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6FB848100C;
	Tue,  8 Dec 2026 17:51:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E0B272FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:51:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D2DFF606D9
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:51:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wTmdF96rrS-A for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 17:51:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 24A8E606CA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2b; helo=mail-oo1-xc2b.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=JhlPCUFo
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 24A8E606CA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:51:37 +0000 (UTC)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-71b47eede22so3016550eaf.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 09:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796752296; x=1797357096;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Yqs5mHYWEVxqKBLZE7Z/ZrxG9FmjT46T7ZajtNBtD5w=;
 b=JhlPCUFoG9gOmzd0UMHex/LivGbswjrAXCGFdDjCQz2fXiWjj95TleMTHT/2BHTW4y
 ZkNzijYEMhb7fPCADMTlNw8IUM0XAEADKfxinuw1jMD7FPfzzIOBEcQ31yCaliJBKlNt
 BpjmmIy9/FORfU9XvUZ2dsEvsAMETGrIjgwxs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796752296; x=1797357096;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Yqs5mHYWEVxqKBLZE7Z/ZrxG9FmjT46T7ZajtNBtD5w=;
 b=rXnxWl6Snib0YkstaFqUzX/pPzCaFBhuVGbo/FXutZ9NCTxMY4oiqygGaTYb7Gacpm
 h4ZAB76PZEjEPXzATEQIQk/ph1fVd89HGvGi6Tg05/4lm/t9iP6gXQpFJBxhh6MMbG6/
 AC/fhWURTKbIANWH4MkVi1PEB84JpsKhRLW+gGJzjIUrrzThk5fiRC6TubnmBg7on0Pq
 UPPAaXbuM5rO+r93bfWUZcJN7gpTfzJluzEXfaIU6pQlVMlXAC8s07aij/vHjcAwsN3b
 d3zto4BYaP7XVOdCHXvZnA9IFuKyELWRjDFVLUMp+RNBpSfpJUZeu+Yg2KTPUQLRVXde
 jqLw==
X-Forwarded-Encrypted: i=1;
 AL+hErHHSRMLlP3YMUa4lOerfPI8dV1fb3MyV4McILVO6T4iahj+8KGXOP4aEFRDjFKzfWjmOi634qQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9t7mk2/9awDBy3MpiU3rkpSZAyIeWY3u8f/zfdnnul9YqTr9g3
 aMvfsooocPXFC3BUms//zfcnv7QQ+pnIALzUZBb1EnTFR57VGzrUhImqq5DfevAYTiY=
X-Gm-Gg: AZFdTZfvfEiaoFxcXvWLwZ2h0dAguwXjgk0iK89J8EXUO/L1e1FBxcF6DMvNPyziTof
 fys0WDBWHELn3Kzz0PBBce5UreTzBGzToQwo0cIW78sVSBBweZwrsQDTwNuObOl3nJmJGDLLiNM
 Gp+HsK9DzRB3NJblE5ftmbZoGVZSYJ6RTOx+gF9sn5E7qDAs5JbHzIFijehZ4dhaPSA3SDoY1kH
 A6STM78+P3Z8Dot7Fo0RH3NF2Uioc19NVKvZYEN02V9enofyikhUq/P0u9JN7wWbtOzHeUjzqPb
 N3cryxu+bpJrxDRV3iFrQwW2K/Px0al4+o2VVRmPIaASrUhgC/DGmUaSnIb7DQyByjrrbHv/Tvh
 fYtUiIy3d7Vx6sIf8KwVKZGV4yGZeMelPuOjwSXkJFrQmINWf0lkJhGGctmOKmLGsNZ/dLTNTXl
 KzhKfBiWfbEFGem5x4Pd353RGh+hPJja2yYst4UO4YHVFJP7eW4llMVbKVdWTMYa0GF2iAbTCwp
 DM4orDY6wt0ujEg9/837SYmhcm9nY4/jzzLdLOK8eivsitZqBG6+iB2Mobg4y6rR95DGwyBmXAS
 vGUGPCq/yH01/CZ7W46TxX1kZUnJo8+J8AAGZ2xzyIhyikAIX8A0ylmfITfRAuCgUYlqsZElHF2
 YP3fHHRgp8+/Tlz8W1TzY24UYn7BMA3q6UTAtpO6rjoC8O3j2K/abY7ub1XSQ5bZFOgSFx2o0W1
 kQiyNkH4V5F3WCA3u7jT44B20hJ+KlxQ==
X-Received: by 2002:a05:6820:338a:20b0:717:da:ba3e with SMTP id
 006d021491bc7-71c29738e7amr204306eaf.19.1796752296593; 
 Tue, 08 Dec 2026 09:51:36 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef0ce888sm12914488eaf.4.2026.12.08.09.51.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 09:51:36 -0800 (PST)
Date: Tue, 8 Dec 2026 11:51:34 -0600
From: Tom Rini <trini@konsulko.com>
To: Julien Panis <jpanis@baylibre.com>
Cc: Stefan Roese <stefan.roese@mailbox.org>, Peng Fan <peng.fan@nxp.com>,
 u-boot@lists.u-boot-project.org, Judith Mendez <jm@ti.com>,
 Sebin Francis <sebin.francis@ti.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>
Subject: Re: [PATCH] phy: ti-pipe3: Fix parsing of syscon offset argument
Message-ID: <20261208175134.GR3176972@bill-the-cat>
References: <20261208-ti-pipe3-phy-args-v1-1-3ab537f1c374@baylibre.com>
 <20261208174635.GQ3176972@bill-the-cat>
 <743460aa-6770-4ca4-b66b-814795420650@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="iHK0N89Q/zn85Cet"
Content-Disposition: inline
In-Reply-To: <743460aa-6770-4ca4-b66b-814795420650@baylibre.com>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--iHK0N89Q/zn85Cet
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 06:50:50PM +0100, Julien Panis wrote:
> On 12/8/26 18:46, Tom Rini wrote:
> > On Tue, Dec 08, 2026 at 12:55:22PM +0100, Julien Panis (TI) wrote:
> >=20
> > > Since commit 6184a9b10670 ("phy: ti-pipe3: Use device API for DT
> > > parsing"), get_reg() calls dev_read_phandle_with_args() with a NULL
> > > cells_name and a cell_count of 0. In that case cell_count is the fixed
> > > number of argument cells, so args_count is always 0 and the
> > > syscon-phy-power and syscon-pllreset properties are always rejected:
> > >=20
> > >    pipe3_phy phy@4400: syscon-phy-power: missing args
> > >    Failed to get PHY1 for usb@10000
> > >=20
> > > This breaks USB3 and SATA on DRA7/AM57xx boards.
> > >=20
> > > The binding has exactly one argument cell, the register offset in the
> > > syscon. Pass a cell_count of 1.
> > >=20
> > > Fixes: 6184a9b10670 ("phy: ti-pipe3: Use device API for DT parsing")
> > > Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
> > Is this a problem before or after we switch to OF_UPSTREAM? I'm trying
> > to see if this belongs in v2027.01 or not, thanks!
> >=20
> =A0There is no link with OF_UPSTREAM. This issue was already there before.

OK, thanks, I'll give a bit more time for review before grabbing for
main.

--=20
Tom

--iHK0N89Q/zn85Cet
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxhDpQAKCRAr4qD1Cr/k
CtgQAQD4TU4bQuo910KGEHWNM9ABDOGMDsqX00fZqZ7h+97Y+gD+IdKwa7gByZkw
AVpLJgFYDwP/+Oyg+3DmzTHsbQpKCwc=
=aVVo
-----END PGP SIGNATURE-----

--iHK0N89Q/zn85Cet--
