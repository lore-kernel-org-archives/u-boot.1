Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCC9606A32C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 17:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wBVitTK1;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=GsYpMPfm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A38CF81EE9;
	Fri,  4 Dec 2026 17:41:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4Vz_xh1UGums; Fri,  4 Dec 2026 17:41:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9DF9381E5B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796406092;
	b=ef3wYdlL0ZWHWkqCKpxITcRPsnrHJZ8tmOpJkNL7QPZuEjki/e57iq1HqDPWC04Qz7Bt
	 XOBR8LlBcVxIVnv+RPYZkuC0Dn2eP472ZxLaFA95SaUcfS937zdkZY82ivhusJRNZOy3I
	 Ex1t/nEKTjK3imIImEDdrRYTk5uyZpOAb92NjbJIWpHYkKDo+vgbiXMpWfoKAn30feCsT
	 9OEAFscV7fJhr4Be1iXb5/a0EGMq7djY6IaqeyP+1KWCzF/hcgKeLQGAefpLzTMqDq+xi
	 Xiv8YvA+LK2u7gzoYp+54YBkIPyvCfmnXLlCNsq/gZrBrchjJpqiXA4pIZvx1DHgL5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796406092;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rFZrn+32xjkrc1GxoEMG5JVzEyBxyvwnMWIoKb1fwOY=;
	b=DzU4MROAT/gm06+ls5Q5BOe45kWtdielE77TYusDNQSSef2IVKij23ERjWC/kfuOsL/X
	 FvaIuI/4/PQy0xhAVB46GSBz8rbjM6Un3YKm1/lhDaVSZaTuISsEVxBcr/C/r5B+1y+kd
	 Wfjft7wQgOma9jweP0nJAy4tmtEW9DNtsxZ7x2f633xO3XuUUpLNgzhRN8oGLWkJhM97z
	 tTANuXLrHgxDuc0BGBmyruXpf5spxC6h1DwIhIaZ+EhQa5WUrUfxuaSCOXpQPGGzlBmYL
	 A9LKGvbY/ywx5oPvNI6Gz7sZpnKGcRdM8jZ0Q2mPeVApLMXtZ/MjUs/Tkz4ozwgblWw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796406092;
	bh=rFZrn+32xjkrc1GxoEMG5JVzEyBxyvwnMWIoKb1fwOY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wBVitTK1UAjNHTGIV1CRhgk8Wqa7Hvq6s7f4uj4tkD3FRV7poKtc6tJVu63lGtK9p
	 AX+HC2961LCYKgBE96dyQiSi86VKWWNIObihLSwk+ly9lmsbMxmdxR4seuPft/EHiK
	 WcE9JbuSeExQQLUInPA9N4cfd/LaENsZh+FUT39IYn3HhLI/VduG8IIO4OcE1gaEb2
	 ZggdrZ26HrAAlc3cVEnGuDKSHPRMXJmlzOqpuPZNOKQkdU2PZlQXakhe70iEDZ1Rlg
	 P1BIcvhekk64f0zs1SGGCPP6ldtZSdpaHpTPfgvXtjdq3LP35Wm9bNTONHhfs6EjG1
	 HYhVEMsgoBDnA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9DF9381E5B;
	Fri,  4 Dec 2026 17:41:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 81794784
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:41:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 66F70607ED
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:41:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id akP3UBbX34wM for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:41:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3ED3A607EA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::233"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::233; helo=mail-oi1-x233.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=GsYpMPfm
Received: from mail-oi1-x233.google.com (mail-oi1-x233.google.com
 [IPv6:2607:f8b0:4864:20::233])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3ED3A607EA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:41:28 +0000 (UTC)
Received: by mail-oi1-x233.google.com with SMTP id
 5614622812f47-4e4a4d77e5bso1637896b6e.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 09:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796406087; x=1797010887;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rFZrn+32xjkrc1GxoEMG5JVzEyBxyvwnMWIoKb1fwOY=;
 b=GsYpMPfm1pUDcKs7l8lOnu1vhToF3P4P/pI1hBLvbsCxczR0AN38lPNEf4XQcSn2y4
 Q2VRJ0lzK63PLkxEH7gaQlFSMa1CqFwCE0ODqvl1AyIVYnmj2cGr0e36AD+BjeZAx7Cm
 OlcoQysMfqPdw8n5/19AcEu/T8zatO4bQVwlk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796406087; x=1797010887;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rFZrn+32xjkrc1GxoEMG5JVzEyBxyvwnMWIoKb1fwOY=;
 b=cXdQBVP6tpanbKvMYqBksTE9wmZZBUfjy8y4Ws17XlGvcMTxO/WFzspDQcqzshTctN
 q9iJFzaUYy2Jkv3QSDQdnAucyMQzYRn8Od6L9TydluB2gAqpcwLXKUYZgUgek+v5UdsV
 SqXJRAXkbGcrvflkjU6T/Csfyxv3rlrXpYmKgtn9kt5SS1B1iJ2j3RPvjqUieglvtPju
 TBOkMl56DyPTd9ECggTvwgZRlyK35m/MqlrYVRQ/Bar/Zehso/FVqsB3YKxswvBucnEl
 s/6WUKJy5fcrA3wfy1kUE9vTes72DRtFTVpQ4i90WTKYDnCN1wWmOEMveBhcFsZbkokw
 x9xQ==
X-Gm-Message-State: APuU4Z8PrLm04wPp6LB+pMOkFtvtG08hOytBsdkS0/84lcuDE6nfc6bN
 Jz8zT0ZCWolubl5xFiCK7XCbDE65iBfromLkbaacO365CpkL/2qiOCaOPUKsOCaU8zU=
X-Gm-Gg: AZFdTZfDNLtag9eByKQXuI8hbCJg7vEAYXU+34OOgCHVwmnc/KCBPIsFi8AqZj4q+0b
 jOyXLDJpZpc68kWDk/mjJUPiT4qLEl3B9Kc2VSfKcUHPg1h+QM6ThnkrVLPdM/xKLt23aTp8lqj
 fC/UopGXX8qGbiRSohuz7+t9/dK9dJ0lOKdcbdqCjteMkuR18E/u5Oq0KagsQbHTSvp5ImXrSX4
 QG8nrVN7xNjrMJcpUjRf8xhfTgXVQeMbI0bUTwwSbQHOGid2++awxQkpbUQdYoInU1ZIfF4xbHc
 fEhPH3Neo9/5644P/DMPKxGgR4kZkMUHJUJerzqPVznGz9nn3Vs/wtMtRYhvxMlgeHMgvtilAwZ
 FZLvOdpVRBw32kLXhKa8N3z7aHAzVhXM3WMw7K28OQUy67HdtSzW1ohE1JWrFR02M7Gdemele9Q
 9AhgkFg+g4FUuj5YgpRwGtij8mzxN0847yWY5JYQSjNjPnw6M15xSnhLFaIizmutu/Vhk37sXol
 MX1fLudpYJ6jDWBS67srocnlKv8syQ8Sen64F73zDlA0zWyMNU8YScF/pmBexuAsVp27retHagX
 rE5IvBlfggLjti5vG5QORWjYxnh46mWnVXUsy5Ue3Pck2YdtonmICXlBvQf/dCODK4n4GSPcc6J
 goZZZ8df/kdq8l6XdTTFuELjb4D7K5D2Zpo5bDheLDEzY0xUwuRdvpf8S/NOyCx/wLiCtJUvEvN
 +HWJTU/AWTIzL4Fi6JOfMI7GXT9F2IQA==
X-Received: by 2002:a05:6808:bc1:b0:573:9bd:3ff8 with SMTP id
 5614622812f47-57f20858abcmr2034687b6e.33.1796406086826; 
 Fri, 04 Dec 2026 09:41:26 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f1f66752csm2005117b6e.3.2026.12.04.09.41.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:41:26 -0800 (PST)
Date: Fri, 4 Dec 2026 11:41:23 -0600
From: Tom Rini <trini@konsulko.com>
To: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Daniel Golle <daniel@makrotopia.org>,
 Quentin Schulz <u-boot@0leil.net>
Subject: Re: [RFC PATCH] boot: fit: Accept Rockchip 2017.09 signature layout
 per key
Message-ID: <20261204174123.GG3176972@bill-the-cat>
References: <20261204023749.159339-1-congthanh.ml.2509@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="L14R3pmimcy/tFwa"
Content-Disposition: inline
In-Reply-To: <20261204023749.159339-1-congthanh.ml.2509@gmail.com>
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


--L14R3pmimcy/tFwa
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2026 at 09:37:49AM +0700, Nguyen Cong Thanh wrote:

> Rockchip's U-Boot, based on 2017.09, and its mkimage sign a FIT
> configuration over the nodes listed in hashed-nodes and leave only the
> "data" property out, so data-size and data-position of external data
> are signed. Leaving only "data" out is what U-Boot itself did in 2017.
> The verifier has left data-size and data-position out since
> commit c522949a29d4 ("rsa: sig: fix config signature check for fit
> with padding"), data-offset since commit 8edecd3110e6 ("fit: Fix
> verification of images with external data"), and mkimage has done the
> same since commit 0abe3323f506 ("mkimage: fit: Fix signing of configs
> with external data"). Rockchip's mkimage also adds /configurations to
> hashed-nodes, which U-Boot's never did, and since
> commit 2092322b31cc ("boot: Add fit_config_get_hash_list() to build
> signed node list") the verifier builds the node list from the
> configuration instead of reading hashed-nodes.
>=20
> The two layouts now hash different bytes: a FIT with external data
> signed by Rockchip's mkimage does not verify in U-Boot, and a FIT with
> external data signed by U-Boot's mkimage does not verify in Rockchip's
> U-Boot, whose loader for FITs in a boot partition takes external data
> only. A board that moves from Rockchip's U-Boot cannot boot
> the FITs it already holds, for example in A/B slots.
>=20
> Add FIT_SIGNATURE_ROCKCHIP_2017, and TOOLS_FIT_SIGNATURE_ROCKCHIP_2017
> for fit_check_sign. A key in the control devicetree with
> signature-layout =3D "rockchip-2017" checks configuration signatures in
> Rockchip's layout: the node list built from the configuration, plus
> /configurations, with only "data" left out. The bytes hashed are a
> superset of the ones of the current layout. The FIT never selects the
> layout, each key gives one layout with no second try, and hashed-nodes
> is still not read, so the signature must cover every image the
> configuration references, as in the current layout: Rockchip's mkimage
> signs only kernel and fdt when sign-images is not given, and a FIT
> whose configuration also references a ramdisk is then refused. A key
> with another value is refused. The property is read only on keys with
> required =3D "conf", the keys that check configurations; keys without it
> and image signatures are not affected. SPL has no such option and
> refuses a key with the property.
>=20
> With required-mode =3D "any" and required =3D "conf" on both keys, a
> board can hold the old key with the property and a new key without it,
> so a slot signed either way boots while the slots move to the new key.
>=20
> Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
> ---
> I used Claude to investigate the issue and draft the patch and commit
> message, and Codex to review the patch.
>=20
> RFC, three questions before tests and documentation:
> - Is a path for Rockchip's layout acceptable at all, given that it only
>   serves boards moving off Rockchip's U-Boot?
> - Is the key in the control devicetree the right place to declare the
>   layout, and is signature-layout a good name? An earlier version
>   tried the Rockchip layout after a failed mainline check. I dropped it:
>   the FIT then chose which check ran, and the first error was lost.
> - If the direction is fine, v2 adds test_vboot.py cases, among them a
>   Rockchip-signed FIT whose configuration references a ramdisk left
>   out by sign-images (refused), and a section in
>   doc/usage/fit/signature.rst.
>=20
> The case behind it: an RK3566 gateway with A/B slots, each holding a
> FIT signed by Rockchip's mkimage (external data), moving to mainline
> U-Boot. Re-signing the slots for mainline first does not help: until
> the bootloader is replaced, Rockchip's U-Boot refuses them. A FIT
> carrying both layouts could not be made with the stock tools either
> (re-signing with mainline mkimage -F broke the Rockchip signature).
>=20
> Tested on next (b087acc3a357):
> - boot/image-fit-sig.o with W=3D1, before and after: sandbox with the
>   option off and on, generic-rk3568 (arm64) with it on; no warnings.
>   Full sandbox builds with the option off and on, and a tools-only
>   build with it on: no warnings.
>   The sandbox builds had EFI_CAPSULE_AUTHENTICATE off, as efitools is
>   not installed on the build host.
> - fit_check_sign from this patch, with throw-away RSA-4096 keys: k1
>   signs with Rockchip's 2017.09 mkimage, k2 with this mkimage, both with
>   external data at 0x1000. Control devicetree with k1 marked
>   "rockchip-2017", k2 unmarked, required-mode "any":
>     Rockchip-signed (k1)                     verified
>     mainline-signed (k2)                     verified
>     mainline-signed with k1 (marked key)     refused
>     Rockchip-signed, data-size changed       refused
>     Rockchip-signed, a config property
>       changed                                refused
>     Rockchip-signed, hashed-nodes =3D "/"      verified (not read)
>     k1 marked "foo"                          k1 refused
>     k1 unmarked                              Rockchip-signed refused
>     k1 without required =3D "conf"             Rockchip-signed refused
>     Rockchip-signed without sign-images,
>       config also refers to a ramdisk        refused (Rockchip's
>                                              verifier: verified)
>   Rockchip's own fit_check_sign still refuses both mainline-signed FITs.
> - test/py -k vboot on sandbox (37 tests): all pass with the option
>   off and on. The host has Python 3.10, so filelock 4.1.0 was used in
>   place of the pinned 4.2.10.
> - An earlier version (the retry one) ran in U-Boot loaded over USB on an
>   RK3566 board: with verify=3Dyes and the release key required, it booted
>   a slot FIT signed by Rockchip's mkimage. This version has not run on
>   the board.
>=20
>  boot/Kconfig         | 19 +++++++++++++++++++
>  boot/image-fit-sig.c | 43 ++++++++++++++++++++++++++++++++++++++++---
>  tools/Kconfig        |  8 ++++++++
>  3 files changed, 67 insertions(+), 3 deletions(-)

Thank you for being upfront about your LLM usage. Please look up the
threads from when bringing some sort of compatibility for these images
was previously discussed. The most likely best path forward is some
intermediate migration tool.

--=20
Tom

--L14R3pmimcy/tFwa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxL7PwAKCRAr4qD1Cr/k
Cs3xAQDOOIeNbemCCDKqmlhR2sDuiLYcaMzAm671jiJ24YFbmQEAp8QM6tx4+els
F9agQg4jRxurD+6EiWfuLDo3uFnkvwc=
=/H+3
-----END PGP SIGNATURE-----

--L14R3pmimcy/tFwa--
