Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AB4606A339
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 17:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=N5jkTX1v;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=PW92Y25v
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 812CF60907;
	Tue, 22 Dec 2026 17:30:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JAhAo8Mins5d; Tue, 22 Dec 2026 17:30:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B8E73608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797960604;
	b=BEJ+n7JdaPF9YlE5hXm6Yr0pGFOe6nCu5E7kdplY4l0gLZORXhU1JnKomI6vCvUy2lwH
	 qF3asliBDoIZJB0YgTWibBwMXKUPGo0QLYkB7bTcMQM70jBec1e7bFiy3onRoxgxspQjW
	 5B8uJkaxeq5PVo42nRcocufgMCeM2Bc5+cvO4AJl1DC8sNk5WTSfDS16Av60CD/LUbbU0
	 454u9fPqKjc2v+DVD3ijvreC6w9E4z7l4CXCSNObbDRzLygm1fIDi+HcYp/U+6OgSW2Z2
	 8REmPV6iE3WC9CrGv9+69EaZaNBvWoeI7V5D92wtafQ7AjaT6HW2fZbateb9gXX8yFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797960604;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2HwPOC19Ho/nT8rcjWpgIMjCDghapdR9NOt5cCg/HIg=;
	b=q+X5ZB++xxKxcA0UyiTMKq62MDf2X8mX/K228uJ2YspoLu/3J9z6KyNNoP6XDGaVFY3X
	 dZUvHl4KDKuOQjh6M+j6SUacm9E9UahsqYI6bLQEgPs086rj3D3ZS0m5J6Pw7JluRXaVN
	 1lS4Qsinvxr4+kk3jLRxkHH3fMQRQUVzcr4f7I4VUGLH2VNqjqc8+kJBESUJ77smlwTAy
	 1nDLacNcQKsrXhgy3LbkKIZBxl5Jf5g1/3RM4oSEmmC/tHHKiMdIMUUNfyb7Rb3voc7K8
	 rggpYXrI1SY1+rTfOd7F6RK6TYnSnG9QYpIPtI91YdDkoMxCNIoqdDL5gPvKYBfnjmA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797960604;
	bh=2HwPOC19Ho/nT8rcjWpgIMjCDghapdR9NOt5cCg/HIg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=N5jkTX1vxTdcrEw8nvIP2Hs1ZPXrdknz9oT1n33oIuK1H1xWjVWUj1gBf2CwjH8jp
	 VkJSTxlLxXUzGuctgXbuXiZwW0asgk4WM+yLtU28r/BmJ7j2206pUyb0RikZ+3CREQ
	 bZEFyRowGQQr433GtpP5lVJZr9F8iQbxt72nXYYC2vtmJFkiU4ETv/bfTcSpDu7uPv
	 fnFTxk45452p0hOnzZrd0fIECf7pLrjcO7JHcIG+6JGn0dU47aCUljoGi0d/my9mYK
	 Bkk13wU/aPPkx8O9oK0KspYZxtZXUItlcrcqFFuK+8bElXLIkgbX9akKDEPkFlB3SW
	 R2NdapleP3YVA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B8E73608D2;
	Tue, 22 Dec 2026 17:30:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A9E71A6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 17:18:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3080C40655
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 17:18:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KaZtYolfrknp for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 17:18:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 54A9E40635
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22f; helo=mail-oi1-x22f.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=PW92Y25v
Received: from mail-oi1-x22f.google.com (mail-oi1-x22f.google.com
 [IPv6:2607:f8b0:4864:20::22f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 54A9E40635
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 17:18:03 +0000 (UTC)
Received: by mail-oi1-x22f.google.com with SMTP id
 5614622812f47-4c5d8c7f326so371331b6e.1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 09:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797959883; x=1798564683;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2HwPOC19Ho/nT8rcjWpgIMjCDghapdR9NOt5cCg/HIg=;
 b=PW92Y25v3jTv8T14KiedDamGgbQLaHoIBjlS4xkwlw4xnynsrmSLSBtWg7zqTmqstR
 VbghDoaIBN84Mv8bd+JJR6pSlq7aSnseMMzTn87g+hbzuQYht1lAxuMtNVz83BlPpkNo
 5P3XhRrgKnJeRjjG4AhX6gAfklFpWUamxSArQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797959883; x=1798564683;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2HwPOC19Ho/nT8rcjWpgIMjCDghapdR9NOt5cCg/HIg=;
 b=Tctf5bKNwDxpxGedn5DK/R9e2qxkRYgvmkHkmUkZGrGXe+EbrEOnD+F+cAAFSnJEng
 E+AFdmRqKMWCxJJdnLMuBtOqUJuSxRov3hgPgYEv5JLfkhOiLVZOtoaS94qfrfm9m9vj
 7JXBviJQYVLwjIx3xVGAGlFyN3HlKTeoIWml/zzovBO2l1rwftwsSgSIGlJA0MdbnSXd
 S77TcsO4RsWz+ICNFILpQlwN+FqgYGEAPLpogOvEdtEuzxzLbuu/3XOxd/yOZWyHaLEe
 mwQQy68CjcZtJNMP0LxjAGdYSD53QaZ06xp/K6W6lbvAOSFQpZTKpbGbVaONTvObDGTq
 1iDw==
X-Forwarded-Encrypted: i=1;
 AL+hErFwDZiVQ7v6ja8vzLg8lPIqJWu6GnLJlX8qCg3jQR/y7DeWTYkcVUoOVI91YvshMau06eO0L60=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHu19SP+4mgigMWbiHYlSn+h9Zurf2KyBCvhEaPMwLFRin0Pf6S
 CqH+/i4/Wiq3cU20JVRX34Q3S7KhffkW5Jh0Yja63hrFotlHETVpyDrtMllwNjSGUnI=
X-Gm-Gg: AZFdTZdpcEqnnhqNUPvnu/PtJdOk2Gir34RsGQpL/CT+uusnvYD0Of620kPbriXgvtB
 cmslDhx5GXsKAm25B6x+tx9NFOiCmAje0J3voM9nLnLWn2/a5V2Bv52hCuCV5e7mjFOdosBa3e8
 15Rb8TX6kdx0vfgMdvCWJV2XdScVl9B0fez3e3jLLQbSRyDuYrlA75E6GWbqTup+nUtTV4tVnlu
 X+l0VM35xakqt9Fkf1ty+dd6sbF6yJu8nZxRwh+XuMZVSqXfCY7hdIuryaeCongwM8xAvmVuHID
 Ra7bBRV1fRol1+c+m/L2aW2ePU3z0SnOhu6raE/HP+r49gt0/UMkAhrDQZ2E0ORxxkj/qT7HoTu
 GU2IgM7XwnOW2GU33sh/HOBLDgMROlkQs+WqG1eextI8R35+yvoNhdcQKe5C7tgbjg435x+TJge
 4+uyQxQkf6hxamUiLvhkCXQepZ6cCgFaJXtJBbreGIJ09Jk6M7RCnpChVzSaanvvxjEPV5F6TlY
 VRgkuNRN2TW1azMVF8HFPCMXveeO4sBm33Cv4rrodQ/FUfc8eIRilqND6i91d0HA1KjQYCv6yjl
 vZDJiGHqIaIHykWE/35x+rddZoVMh/K52lhCb03t9+JbguJ2hHLCyEfCytiDnVKqIejQOgWkvLk
 wSsvHd8Axned8HApmgV4BSTqIa+K3ebHiMwQi+GSgGnO7J88TM+3pfFKH/F7wtbRwhmU41cEZ+a
 ja1oMZtZkErA68HFc2ZQPtuSYnmbzVFV3j57lW+gngdI91X68+btlJ
X-Received: by 2002:a05:6808:c234:b0:587:a8d9:c7cf with SMTP id
 5614622812f47-5899dfcababmr2404710b6e.40.1797959882736; 
 Tue, 22 Dec 2026 09:18:02 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58566aebd81sm7197931b6e.14.2026.12.22.09.17.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:18:02 -0800 (PST)
Date: Tue, 22 Dec 2026 11:17:58 -0600
From: Tom Rini <trini@konsulko.com>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Peng Fan <peng.fan@nxp.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Alexey Charkov <alchark@flipper.net>, Michal Simek <michal.simek@amd.com>,
 "Lucien.Jheng" <lucienzx159@gmail.com>, Ye Li <ye.li@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 "Maxin B. John" <maxin.john@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 =?iso-8859-1?Q?Jo=E3o?= Loureiro <joaofl@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Charles Perry <charles.perry@microchip.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v14 02/10] misc: fs_loader: reorganize and split to FS
 loader and FW UCLASS
Message-ID: <20261222171758.GA786081@bill-the-cat>
References: <20261221082921.77478-1-ansuelsmth@gmail.com>
 <20261221082921.77478-3-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="GXl/XiHYLDh+aamg"
Content-Disposition: inline
In-Reply-To: <20261221082921.77478-3-ansuelsmth@gmail.com>
X-Clacks-Overhead: GNU Terry Pratchett
X-Mailman-Approved-At: Tue, 22 Dec 2026 17:30:03 +0000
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


--GXl/XiHYLDh+aamg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 09:29:11AM +0100, Christian Marangi wrote:

> In preparation to the introduction of variant of the FS loader,
> reorganize and split the driver to generic fw_loader UCLASS and
> specific fs_loader function. Create a dedicated directory for the loader
> and move the internal structs and functions to a dedicated header file.
> While at it also drop some redundant check and rename some variables as we
> are updating the code for the UCLASS rework.
> Doc are renamed and updated to a more generic name and for the new UCLASS.
>=20
> This will permit to reuse all the property and logic of FS loader
> with container that are not exactly a readable filesystem.
>=20
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
[snip]
> -/**
> - * fw_get_filesystem_firmware - load firmware into an allocated buffer.
> - * @dev: An instance of a driver.
> - *
> - * Return: Size of total read, negative value when error.
> - */
> -static int fw_get_filesystem_firmware(struct udevice *dev)
> -{
> -	loff_t actread =3D 0;
> -	char *storage_interface =3D NULL, *dev_part =3D NULL;
> -	char *ubi_mtdpart =3D NULL, *ubi_volume =3D NULL;
> -	int ret =3D 0;
> -	struct device_plat *plat =3D dev_get_plat(dev);
> -
> -	if (CONFIG_IS_ENABLED(ENV_SUPPORT)) {
> -		storage_interface =3D env_get("storage_interface");
> -		dev_part =3D env_get("fw_dev_part");
> -		ubi_mtdpart =3D env_get("fw_ubi_mtdpart");
> -		ubi_volume =3D env_get("fw_ubi_volume");
> -	}
[snip]
> +void generic_fw_loader_env_info(struct fw_loader_env_info *info)
> +{
> +	info->storage_interface =3D env_get("storage_interface");
> +	info->dev_part =3D env_get("fw_dev_part");
> +	info->ubi_mtdpart =3D env_get("fw_ubi_mtdpart");
> +	info->ubi_volume =3D env_get("fw_ubi_volume");
> +}

We don't preserve the check for ENV_SUPPORT here and so both socfpga_n5x
and socfpga_n5x_vab fail to build.

--=20
Tom

--GXl/XiHYLDh+aamg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayqwvgAKCRAr4qD1Cr/k
CrcCAP4owb1N10T/sF7HCrB2BhdE2CzlG0RTdwbjA4VBEsI1CgEA2zLl7fBRUUUF
fZzcJ0wBXJS24xf4uU55JNDVOUTuMAc=
=54t4
-----END PGP SIGNATURE-----

--GXl/XiHYLDh+aamg--
