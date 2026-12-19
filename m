Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6671A606A334
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 17:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tUhjtt8k;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=CBAq/34A
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D193082180;
	Sat, 19 Dec 2026 17:21:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 58vSEt2e1lay; Sat, 19 Dec 2026 17:21:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A667B8216E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797700889;
	b=q9TfBzcEfdLB+9iGjaim4VAS2+f4cQnucbbl+g6htxmjmwhaVERWbP5XeGpAuWcZdpWq
	 95glpzGVeLvPjnhG/HM1d1Ejmfe9V2GURWylteB8BLbRA8XR7mV+xRi64J7ek0lpv+hD2
	 Tk/V+aJgQVsNBMB2j1eX/O8TGyyLtCfkE0sUnr6UoDMeEB2odHyoQWtQWaFBUjDiEVGba
	 qYNt1Z97IRdLEiBAKMuqvSR2sqqcDv0+oPfP6FXmmK05+D5AD86pJl1uuKd38oBChw4Mf
	 oTnqjWoKGS2B8ZGgrnRRveBpswvlBG5ucuZUgeWQ6dBh/uXKZ7frp/63Uwaj7GlIFzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797700889;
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
	bh=7gtFiKwRt4PXYIw0j9pPGwcYheMof3PATSPd8t3KEJw=;
	b=AtgHOE/+WWrhQY90bqe9jlhxJU0PIGbt0WlIZm1KE+C9oBiVgW56uIvFkNPqmCoD2ygA
	 mz6Q32SX6oNIzfvNXfA/dl2f79Ja3qgvRbD2mba9rv25vVdsLL+1c5N9vi+QmdTGLsIwR
	 Znqh8a6eEOaQVsf4qsIUZV/ebqBNCNyqJB71YGteHnZHE60Mimy1J63jKANGt50LXfrBC
	 twO18aiv0ip/AahvDYLUvWqxiB2V5sJc7BkfOA/1xfzl5LqWANZl3qTkiQSADTsjOSZR2
	 vYDjDFFhLaC51zmz/femVstmG/7mZA6tfF3wvvGVoNheUMCOPfJsDW6i3aD8pEVYJaA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797700889;
	bh=7gtFiKwRt4PXYIw0j9pPGwcYheMof3PATSPd8t3KEJw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tUhjtt8k8IDTvJLmLY0BUS+cHsp9maJj+zI+vtLdTeveM3+T1rto+xpRx+vIzDkzD
	 j6skp2vLza6K7N7sMaDspc0JwwAI0lHtdbIdU3vtJtrNIwMMr2sp9shHUe43xoDHfK
	 4/cU42EVKtHCyYJDM/7xsB9bCnpkDrCWlHixr+f3bNrczaz8VcF2IjoOI9WR5m+n49
	 XS+IrVds8jT/UG704Wr5FtYzYRiVPhRR5UJgyx/Mu38Xp6IJJ3mAUs+Qv4UhOomIGn
	 +D83yDDg5u408xvzNEVcNPd0A5DA0fO0vc0Xue0fogYerSyUHTyOEGmgHQgaMfT1jN
	 URq8fdMhTbU7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A667B8216E;
	Sat, 19 Dec 2026 17:21:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A829F364
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 15:54:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9959140074
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 15:54:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q2oRKilz18r4 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 15:54:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8AB3D40063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::;
 helo=mail-oo2-x00.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=CBAq/34A
Received: from mail-oo2-x00.google.com (mail-oo2-x00.google.com
 [IPv6:2607:f8b0:4864:31::])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8AB3D40063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 15:54:18 +0000 (UTC)
Received: by mail-oo2-x00.google.com with SMTP id
 006d021491bc7-71b2862dbeeso825283eaf.1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 07:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797695657; x=1798300457;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7gtFiKwRt4PXYIw0j9pPGwcYheMof3PATSPd8t3KEJw=;
 b=CBAq/34Ackl3YmRKsAshyBnw7BxwEb/apMmdSqEx7SXnU53WynpEJgMFK8u+1N0tZv
 5eTUpUfzPOrZhvMqbzIOVBOAxVfOQLOzerPMyUFbtjuokWaKXorghwLy19JCIP9VzNE5
 s1c3xTOP6s98J5AL4PYBO0SAQHG9G1tFD/1Fc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797695657; x=1798300457;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7gtFiKwRt4PXYIw0j9pPGwcYheMof3PATSPd8t3KEJw=;
 b=kReSd6PPTpd6ScPMFgyUCjTzfnOPyHkxmy+SoU1z8PVrKayLXpMAJsZSgRZze8OMP4
 mTrn68Q2JwLwVaVdM0FiRS2mKz63nV0nVwZOh/t2U+GEzSmBxdYNsu5KXLNLUzUpEfaj
 ZiqE3Mpk0I39mOgVO6t8NrAsBM++Di0xKotXjY4odprox1ja7h57ul82cmZk9WOahdgD
 R7LKBJGo4tGMzHjB+7mi8MlXJ0bs7JxaWICCgS4IUFcsnZmS8SDn+OaYGEUUq7TTF/+J
 9GU4wJe86ci/Sss5swFONewmNuswNtXtR2P2zdMr1RoggkJsn6Foi9RDpxUBSHBWN0tF
 /tKg==
X-Forwarded-Encrypted: i=1;
 AL+hErEFbO9KXyMk4LWuvJkpCzUGrZVjMek3YV0lb2N8CrmatpwmMO1oCXZVL9DwbDW4CQ9LsKvuggE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG1RU3mRrcYcuBPKBtt+qL/O6zzZHJZKWCNd4UW3MGf6ybF2Bb6
 UP2zqjwdHOjVBkRr1cN000PImdp9kuJbiF+SUknFTj+eWYGJkbC9N8QU+7djRHNxiGs=
X-Gm-Gg: AZFdTZdKhylzhYz4p5m+Rm5sjlfMq9L/Akam9BBF8JlxzPAqZ9FPq6WQBpjKe8xTLZ4
 PmVLpL9KWNxenoajx2vLtcZSRlhhvJFtaTpw75NI+OidoV6Onue4g60xf4CkcQrAXTgpQZ0LnkF
 4qX0hWDKoKNV2OnLXwhaLbBfQN1GgAUJiiVZq4qJL8ZoqPGz8F87kzjPUihK+q3DnJKqGTQ9tAF
 sWfuV3mSA1FnZeDdVioBLJfaIAtlBOLfh2R9+ODlY3dAtovWSxnwtDqcTOeZmxCN2N9D5XQxL+D
 adZFE/INjBITKOVsCsJXajR+doMGHwHtRh28GK+Pf3xt8YF7gYGLhltVBHHYzgooc/GcGZTWUYD
 BnuEDrUo5mtAZGwhT/y8zQCC6xvhb9NI1Us7lgXVrUiMVQYAv18dNZopocG9nSucu/aNHVPxqn1
 xBcUi1YkgzmjYIj60MJhEoNk0Jpya0EUlsajwZpmiHHwZL3I9Q2qmC/Ay0p9xrimobIKIbT0sC0
 1aXqBOYE7PJw7pycAQwYIwa8XRE7cWSXYzLwctd0phEsIGNxYKglZShOK/r1Ip45Z8TjXSKw5pc
 q7sgbqeSyygvZ2j7HMip7qAOTnYcnc41rBd7ldEY/cwCU1sPU9PznIdgeQmlob4loB0GeITFQBA
 JuKb01En2tKVNuc5MlBmb0aGpn9hoLnNphAqU2BbNqbhtP7xfmZas5DBj5xqpwd0ldZNtMpFN0W
 T8dp0jN/C330VH9/Q/3nzrXTEsLrqiZo2aUymj+l6ImtVfszktkkWK
X-Received: by 2002:a05:6820:f0b:b0:715:2787:e1e3 with SMTP id
 006d021491bc7-72ede24b6c1mr1133055eaf.14.1797695657154; 
 Sat, 19 Dec 2026 07:54:17 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e60e175bbsm1735857eaf.2.2026.12.19.07.54.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 07:54:16 -0800 (PST)
Date: Sat, 19 Dec 2026 09:54:11 -0600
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
 =?iso-8859-1?Q?Jo=E3o?= Loureiro <joaofl@gmail.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Pranav Sanwal <pranav.sanwal@amd.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Raymond Mao <raymondmaoca@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>, Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Patrice Chotard <patrice.chotard@foss.st.com>, Yao Zi <me@ziyao.cc>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Charles Perry <charles.perry@microchip.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v13 00/10] misc: fs_loader: reorg and split to FS and FW
 loader + FIP loader
Message-ID: <20261219155411.GA2164076@bill-the-cat>
References: <20261214183418.1308958-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="lH0LZkC9/3UVNUwp"
Content-Disposition: inline
In-Reply-To: <20261214183418.1308958-1-ansuelsmth@gmail.com>
X-Clacks-Overhead: GNU Terry Pratchett
X-Mailman-Approved-At: Sat, 19 Dec 2026 17:21:28 +0000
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--lH0LZkC9/3UVNUwp
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 07:34:01PM +0100, Christian Marangi wrote:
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
> This is being CI tested on [0]
>=20
> [0] https://github.com/u-boot/u-boot/pull/884

So, I found two problems. One problem is, Azure "allyesconfig" job is
not failing, when it should fail, and I need to look in to that. The
second problem is that this fails to build on sandbox, for allyesconfig,
and you can reproduce this with:
$ yes 0 | make allyesconfig oldconfig all -j$(nproc)

In file included from include/linux/libfdt_env.h:13,
                 from include/linux/libfdt.h:6,
                 from include/fdtdec.h:17,
                 from include/dm/ofnode.h:11,
                 from include/dm/device.h:13,
                 from include/dm.h:13,
                 from drivers/misc/fw_loader/fip_loader.c:10:
drivers/misc/fw_loader/fip_loader.c: In function =E2=80=98blk_read_fip_toc_=
entry=E2=80=99:
include/linux/kernel.h:159:24: error: comparison of distinct pointer types =
lacks a cast [-Werror]
  159 |         (void) (&_min1 =3D=3D &_min2);              \
      |                        ^~
drivers/misc/fw_loader/fip_loader.c:164:27: note: in expansion of macro =E2=
=80=98min=E2=80=99
  164 |                 to_read =3D min(desc->blksz,
      |                           ^~~
cc1: all warnings being treated as errors

--=20
Tom

--lH0LZkC9/3UVNUwp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayaooAAKCRAr4qD1Cr/k
CkWXAP9sTabl6vTp5glLRQAvX/6sijh7GOddceRfIbZ4E0uO1QD/ZiimT8CcU2yr
q4x4tC8tjPIfMpyV8rNrlNhOBhsLwAY=
=qYz1
-----END PGP SIGNATURE-----

--lH0LZkC9/3UVNUwp--
