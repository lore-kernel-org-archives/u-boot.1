Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205A5606A68C
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 15:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=icBUtu8g;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Rk3fjprt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E39DC80DDC;
	Mon, 14 Dec 2026 15:07:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2XuHJEV-D_ty; Mon, 14 Dec 2026 15:07:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 23C6E80DD6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797260878;
	b=BBtwcmhFqaqdeR+C+r5xsA6gLn1ZAPr9SxP4ytjcMHaFrPsa1nBsMGIsIn5oijag8QbT
	 8ONtya0LlVC6muQTyk363Wa4npICfQHUe2C+ixQcpv6jW9aKxb0YOlA5gYqvigR3tiuch
	 y+E5yEf2GjgBzV9/8eYhwUZ99mKDgLxTkFUcRz9u07UjnqWTNquNo1dsUMkjBp3VV88ZA
	 rfh2t6HnxESs0nuKlXTSLIU/VIWxMY8p0pwRES0ps9XL7iGS8u8RA+pSdrHoaPZNltmzA
	 aas1I6CuOpLPLxNFiPXsg5ehecWfFAAcZQp+rAEtro8iOJZP3o5RyTEDA5pYYJgQ8vA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797260878;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=i9zjqcAHZgprYFk4XLYVKSLJmZJ1iJvCRdi5cDfCqjo=;
	b=h0xmxanq07sg8UiXigrlOaty1csrQ9IhsJpCUL4u5F8iSiMWW5B/Q2qZtQon717+U2LW
	 dOyC1uzLpMYSEa/qD9Qh2n47Ix6xieZxnja/H1YFOUYiSWi6j36z9koJ+JxPhUELjFLvi
	 ZdzkhF5wAZnRD12q1o7Kl7uyuw+QfvNeF8N+EMJ54r53hqLhlY3qmqvGtHTfVNFkCeOXt
	 CMhs2iRwuYH0gs6q3+pnv62LLbNtC1XyRDIvlD64c40MQ/sE/CDwMjsB54AmJCo9OJOLJ
	 KFcTGF4tM2AdkiiNAHFCcyn+y2oMR1/u/mpBQZjqHKZE2D3ePYGsUszlmwDdR2q2ejg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Rk3fjprt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797260878;
	bh=i9zjqcAHZgprYFk4XLYVKSLJmZJ1iJvCRdi5cDfCqjo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=icBUtu8g9RlN0Jn8wM5Db4p+8JOrhVkcJBHT9F3qFmvho0DInIx+RXGUmcgJCqdv6
	 +mwvXOXaOrgP62nf8NTDNWQIQ4iSEkyeKyPubLO8v4vu7wa86IIflfz1dRpBoAvzkn
	 x7c8qNXrvq2pPRpKThIQTX9lza+lWDSpxD7jljso4QvtdHppb6SsyvgK1tvr2ljzzU
	 +XZn2/MJu55tmtLF4/wloMY5z+k4m4UxGejxTJaFjF7S/kLPm1fkg2E2YfcK4KzpqA
	 eTtUEoM5aj4Cm72UnFicE2XLUn7qelemAMyQEu5MKW2nP2Krx1HO+DQC4m/HoftVdq
	 eH51+p9W8PlLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 23C6E80DD6;
	Mon, 14 Dec 2026 15:07:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 073C52DF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:07:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E10A680DD6
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:07:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0ImXGreOpYUi for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 15:07:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0C55680A83
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::36; helo=mail-oa1-x36.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=Rk3fjprt
Received: from mail-oa1-x36.google.com (mail-oa1-x36.google.com
 [IPv6:2001:4860:4864:20::36])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0C55680A83
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:07:54 +0000 (UTC)
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-4d37b7b345cso1702966fac.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797260874; x=1797865674;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=i9zjqcAHZgprYFk4XLYVKSLJmZJ1iJvCRdi5cDfCqjo=;
 b=Rk3fjprtkTjVMh63sTjpQmZDANQ09rHnx6q91gF4ZiBiWVg8JSq9/M6S4iAvXIg5U1
 C5Q/c+yflHg7rci8CO9aMgW/MdaPp7Ovg/+6ba3yeZYoMRxOGBR1mPKKjFYj2VUz64KI
 i/Rcd3LHhZKUwstX0l6xf7j82HkpEMzEN8S+4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797260874; x=1797865674;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=i9zjqcAHZgprYFk4XLYVKSLJmZJ1iJvCRdi5cDfCqjo=;
 b=xWyQVD8uWePc2b0H6XwxHF6IXXQEOepOgSYqallpLNA0T0nrSJc6HLPcFLyH/qHSf1
 NZi2NZZw/Zq3nriA8MN0kwv3g1qE7xxfJegD8m9WwuYtyJX7T7O8vUfJdUCiEcRdgDB4
 KMrcjiZnlGt5tseID1zDLZwySnrObbzbeKw4BEp251qpaAaZtjWnWd5PKMdI2L3XGw9D
 E53iS5nf/LF1yzabPUiZDybvHP5M8PVNZS1UK8BVU3iNfRLuQ9i+z3x/6U6Um1T2h1Mf
 SQVi9L+qH+WICwlOj4JZ7fyrrmf0EgbIczA3kmj7i7Q7Vyy0LLo9VER+cC6bH04hbKaO
 i4FQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFrkH0xqlLA8Xe9uFh+t7GdsBIFxfu/kImkuzWRZKP5aVFSG4i0oHRRV/9ZPLMICrL751WeKCk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF7QiTC9/PX8yFEIfT7/gj9/5SMU+YCS+Tcl2DlviTd+YQG1IeW
 aZDWmazjCuvuOHvluLDOm+BNDHDaBKzB5WDsVE3DgLeYuFJwwe09lB7jGvU0D7/2iJY=
X-Gm-Gg: AZFdTZeXtziXv7PhC6c56rKLL1ptw9MEA/g6mDAXLfj3ezXoLOFmS2XQxv2o5VQiBf3
 IEEMOH8RS7nfq3GEly8FsD5sjcNCcxOepb2qbUyu2KvyVlsgUrSzNWa2o2vzzfBxHx0KylJgvX1
 bJzI6Qx3nFEHJCYoiokUvfMw5p9f3HoAymZyFBZoNh9B1eF6PSr9Ewx2Cq9yqLp89OJBJiRSVO0
 ioMa3Xb9vrgoZTK/pEPt+Ia0PRLN2YHy2BMxmKYJwrazu9Ii/HPLQPKS755cRYjPCcfsj/DHqSs
 zUhyM85WwAcmoxSp/XnIx0cLOHhmhe0HXNnXwtnZUo2sBU/2Rs+YNehx7DwA/jgnwileCl2wCTt
 uJILsHHHYved4VIPrDLZEfEfMrcpiwGitpJ7+I5kc8wWQ7FrobZfnxfTEdvvZNpFXurA0io/eMS
 ooFBa3ZAmLplZQgc+tnF2E0WZXOSAW8Tf6YEHZN+F3zmWMv0bO1ljc9+KtSSs4dWBwhJUNYUbtP
 K45ZvrTXTWyAl6tSvq6zkIccng07LRvdVWzppHyVSQvSo2whTBJoCZJprw3nkEP2YIS/2r/JVqU
 iDrcZPpxMf1DA/f7CMwsqoBAeFMaVQuJ54wzXQ0pfNhvz1HneDdYZSLzOc0HvyNNjAAHsl8HmLF
 QnleKnZZpUztGCm+Nv3J9ddBluI8q45xrJYiaLaSRKOwcLWKkuBuDc2/bXrPfF3m7kgNpPje5Cf
 SA6EsmdJ++fjh//NiGo5vYkhz/HDjWaak=
X-Received: by 2002:a05:6870:7021:b0:4ad:5a7a:f7e8 with SMTP id
 586e51a60fabf-4fe247bcce7mr6688442fac.3.1797260873603; 
 Mon, 14 Dec 2026 07:07:53 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4ff5b79c41dsm5528447fac.11.2026.12.14.07.07.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:07:52 -0800 (PST)
Date: Mon, 14 Dec 2026 09:07:49 -0600
From: Tom Rini <trini@konsulko.com>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Heiko Schocher <hs@nabladev.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Alexey Charkov <alchark@flipper.net>, Michal Simek <michal.simek@amd.com>,
 Vincent Jardin <vjardin@free.fr>, Martin Schwan <m.schwan@phytec.de>,
 "Lucien.Jheng" <lucienzx159@gmail.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 =?iso-8859-1?Q?Jo=E3o?= Loureiro <joaofl@gmail.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Yao Zi <me@ziyao.cc>, Peng Fan <peng.fan@nxp.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 James Hilliard <james.hilliard1@gmail.com>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v12 0/9] misc: fs_loader: reorg and split to FS and FW
 loader + FIP loader
Message-ID: <20261214150749.GA4157654@bill-the-cat>
References: <20261117122715.7983-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="G4WOh81cW93H7dhi"
Content-Disposition: inline
In-Reply-To: <20261117122715.7983-1-ansuelsmth@gmail.com>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--G4WOh81cW93H7dhi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 01:27:05PM +0100, Christian Marangi wrote:

> This series mainly rework the FS loader to permit reading firmware from
> container that are not exactly a readable filesystem.
>=20
> Also splitting out the generic firmware loader infra from the
> filesystem-specific code will make adding new loader types easier.
>=20
> One scenario is when a firmware is shipped in a FIP container as
> a generic blob with an UUID.
>=20
> FIP are mostly used on ARM in the context of ATF.
> In such context U-Boot is loaded as BL33 and the PHY firmware
> can't be stored in the FIT image for the kernel as U-Boot should
> not depend on the presence of the kernel to correctly enable PHY
> for Ethernet port.
>=20
> To handle such case the PHY firmware is stored in FIP with a
> predictable UUID.
>=20
> One example is with Airoha 8811H firmware where the FIP can
> have a blob with UUID "d39d2cf2-9bd0-3ca7-93e9-e71b4f9250b2".
> (generated from command "uuidgen -n @dns --md5 --name en8811h.bin")
>=20
> With these example DTS entry:
>=20
> fw_loader0: fip-loader {
> 	bootph-all;
> 	compatible =3D "u-boot,fip-loader";
> 	phandlepart =3D <&mmc0 0>;
> 	partoffset =3D <0x100>;
> };
>=20
> mdio {
>   en8811: ethernet-phy@f {
>     reg =3D <0xf>;
>     firmware-name =3D "d39d2cf2-9bd0-3ca7-93e9-e71b4f9250b2";
>     firmware-loader =3D <&fw_loader0>;
>   };
> };
>=20
> And PHY driver using the get_fw_loader_from_node() and the
> common request_firmware_into_buf() it's possible to
> load the PHY firmware transparently by just declaring
> the required entry in the DTS.
>=20
> get_fw_loader_from_node() is implemented to actual get the
> loader from DT. This was something that was already in mind
> from when the FS loader was implemented but then it was
> never implemented in favor of a single loader per device.
>=20
> The first patch is a minor fixup for something that probably
> won't ever happen.
>=20
> The second one is a good reworking of the FS and FW loader
> moving the internal struct to a dedicated header. (this is
> really to enforce what drivers should use and what
> driver should not mess with)
>=20
> Then there is the request_firmware_size() new OP to get only
> the size of the firmware. Useful for case where the firmware
> size is not always the same and change across different version.
> (the patter might be get size -> alloc buffer -> get firmware).
>=20
> Then the FIP loader as a basic parser of FIP. This only
> read the FIP header, loop all the entry and search for a
> matching UUID. If nothing is found then no firmware blob.
> Very simple implementation.
>=20

Can you please rebase this on -next? There's been some changes such as
commit 5bd0071f9f1272e665f1618a88b536f40dcfe24c
Author: Tien Fong Chee <tien.fong.chee@altera.com>
Date:   Fri Oct 16 12:40:33 2026 +0800

    misc: fs_loader: Add QSPI RAW offset loading support
   =20
    Add support for loading data from a QSPI RAW flash offset through the
    generic firmware loader. Consumers include the DDR calibration backup
    restore path, and optionally FPGA bitstream loading from QSPI.
   =20
    Signed-off-by: Tien Fong Chee <tien.fong.chee@altera.com>
    Signed-off-by: Chen Huei Lok <chen.huei.lok@altera.com>
    Reviewed-by: Tien Fong Chee <tien.fong.chee@altera.com>

that need to be incorporated, sorry.

--=20
Tom

--G4WOh81cW93H7dhi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayAGQQAKCRAr4qD1Cr/k
ChI3AQCRW4iKTK8NcBFuf49IzDKJOKYcCBmiWPr3cM1TX6VRCQEAu4MHiWrgRY0m
SSkOsgAcXOuSHqWOCvCBKiPC3E94UAU=
=gec8
-----END PGP SIGNATURE-----

--G4WOh81cW93H7dhi--
