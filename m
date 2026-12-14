Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315D3606A32D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 15:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SPPKnosd;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=XrwX4Xih
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C4C7480E98;
	Mon, 14 Dec 2026 15:11:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VSJhe2JeFPg3; Mon, 14 Dec 2026 15:11:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AB23D80E86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797261076;
	b=YHyBw52Pe50Dyfz9a/FrUMGjotP2Dh5JT8KCiIN8Cq3QFB9yyyBG3Vbjins4zzNz3nqb
	 MSXs2IxzrTo1z6NLmOQudf6iv8ibY6hprn9UP1jTrBDk4jxctxWpypwcXf/1foYO2pABG
	 Ya9TR9lG0Wh6eNBvkpRZbFBDFzWzvfYEZrSUKoKfHW4b5D+AJfSu06nuhpmEgyE3/WaFr
	 QjFJLShodeiKas1KgGadOAbpjVH20pP092GY70cKcM+2zQoEAmY0HDc1SKYkIIOu3ZIGW
	 5YyXil+qrUlaPTF9XuKazSjcrM3msTwEBiFOPQYMYWd18/THyoVNxLUNQeaNPwH0wbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797261076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SAaLJqokx+wbffs2M2Rv0UnuCFpfDlKfq8Jb/dVn7cI=;
	b=H9HOfypi07HcnZw/WL86hSKKG8e0NN2116ngYbGZ7+bZWEv0luRd2HyVYBmkMIh1nARc
	 yV+LWcf/b0GuPG5glwn/Xu2jPXzXwxPcB0jB/57ymqcgfHUaOTXzq4tkHWcNCp8PauXLd
	 iTfDSfCv5dMV7QsvDRsRyWkg++oxf7dyn/kUDVZiG2uoGqPLF1yXRyH0SgqdlOX0/ZKDn
	 jZxuPQZSqdN9zOThgh8/of3TD9o+J2kI/d9fpe+xcPqb6Wu755eUbiFJt21yLrnpRcf6F
	 qq3YPHqf2rArX9Zj+F+WTjF+UrBcJ4OQOgKMSgn+QfqP2WdZrUD/z8GVXVPehN1+B3g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797261076;
	bh=SAaLJqokx+wbffs2M2Rv0UnuCFpfDlKfq8Jb/dVn7cI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SPPKnosd/MnEEaoNzV8TvzEs1kjuRtcWcaWQNn8W5TQC4irB14hLxhu7eJ7ov1BDT
	 4HdBAmesSdkvteoFjIIn9SrkJeOyJFEWuXz2flkwCPLe//NStfRRi6TY7zSlLFKOFa
	 h8nvqPLubZuu3yDZMax1UW4UecXIW+Z7mxTlFIHk0y5wMK6vZzhvwtpWZN5K4+zZqz
	 uK+7Et5PsAmheUdkb5oF+DJpgtab3O8WiOdrQgZD6GvlyJsLqIvvCD5JvCG2ENnAHH
	 DZGwt41oiyslt7F1SXy4sq5nY/gMK8OR7F5+vRqPk9K3wRAE5nhMEUQJZbVHhGR+5F
	 qeq3MQZAP61Fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB23D80E86;
	Mon, 14 Dec 2026 15:11:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F961D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:11:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 01909607A0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:11:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lkP5XXBBEcLa for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 15:11:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2CBAD605F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=XrwX4Xih
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com
 [IPv6:2001:4860:4864:20::2e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2CBAD605F3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:11:14 +0000 (UTC)
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-4a77761ff8aso2301279fac.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797261074; x=1797865874;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SAaLJqokx+wbffs2M2Rv0UnuCFpfDlKfq8Jb/dVn7cI=;
 b=XrwX4Xih/IJNDbBfWGSM5eNFI/YuJIRDDmFylAENKHZ3i5EeHBfsVO6pYn8YrC754a
 dzJXODIV82mq2rbLtpZTxLqA8vde74+EepBjrkUX+MW5bFgQgn2rWijXqv/57iHg8/yW
 GJtYsG4D55wZpEE1RD8gsARQHrFaK65H+WjHo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797261074; x=1797865874;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SAaLJqokx+wbffs2M2Rv0UnuCFpfDlKfq8Jb/dVn7cI=;
 b=bilMbm69XXw6GqSnY1s+bjAzeRA+Jh+o98KepjeRXXDsO7Mt/CJ/qmEkY1O/7gpRby
 tl7zD3uTeEj6VlZMXNgDQkbZgb9KfgJLZAtQdoVf9Dz7B22DTKIPxfdYbBQLlzsAr/0q
 5KVI+mvXeyNXLypGVgeTCMOVuhOx3PefyWNHpdSREMzjov/lxtPAFgWXsaCTz0/E4750
 4hyUXK1VyrkQrAQtkrgns4O15azhmsjUtHdXh3XJUl36oWh0Tihfxsl67XbVv7uOtxO6
 vRnE+NLhBkdP0eZC4o1lPkeku/Pzi9ya4sqMs7EKek+72xgfCkjFtTZhUopyjstFW4Fq
 BOuw==
X-Forwarded-Encrypted: i=1;
 AL+hErHi/Xcea0ZKAab/xVwfK4AvnBL2N8ucLkKTyGzU2K+D14Iu+FfAvKq7/TGcGMXzeLx2rAHn4E4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF45u3Ul/iYLDx+SqndHVK+/uQ4IUjTILYJ/9PcpQlbPtl3hZlJ
 FhLvP+/Nc8v+86KhvqsMP9z4Txi+PDuLi04bwLoCDya7GUPRbNxgD9MQAN9gukz3GII=
X-Gm-Gg: AZFdTZdndmAi974jHWNiy3B1pCFR4RWqH7Ivwsu68dcYP6LQn949qJOaT9PKOpFe8tn
 BX9aePkDt6P2WSlCmSBWDsLuXPwwqtel5I+uV0Dfl6lKUjRnCeCyb1E59/USXdlV8gDqqi2+BPd
 TZUnUUApSszpytj/ft1dnHvUyzYoeu61KRzD0aB6Nzx3SlfNpG3SJwrFeKhWA5k71SJPVxWBkWn
 +2pbLaoVe1FdhLlB/6pdpNBBzFSl4f+MgsONG3gVAy2L9OHef+wMzXVZ/+MbnWIlUhLsCWwzWKo
 sf/bm399TPEwhig89b7N+8EXz5lZ3OE4wrhIf7AKr41OCa7iq45q7LB3xbvrhptAGVcBjZZcHYq
 lnuL58pr7TxGYvl1sVOfHG+CSUsbXsT9nsbHUdKeOMjCYTsUQpunK3Fcx5s0ZkZlwA6OwEza+XK
 7No6w5DbhUfJEDPhKg4jNBaNUH+GcFhhsucXOIo282YiK4+Xizxuy8pUln2NxtkWIUwKU3/ZuN1
 OnmzTbPjfjhzIDGw4ZnGydc68T2x8BXtIAuHbKmnGVDdqYTBH3dKyHtsRUKVQnYvqrqYkev840h
 dYi3lnGI/4KhEn8U6tXef72tvIKsptgSBPdpcYS6Flvekp9SlskrvoTZ1qdZA8nG6oggb1jzU5X
 5LgxMS+fuZh3LywW/GIsyhFPqo5fOYdlYTB3SDeZDZRZdzF6an7fHHag6usbldeILmnUC8FiapF
 qaWa+/h8z2U9XIw9qmUHL0cla9+qYDa44=
X-Received: by 2002:a05:6871:840d:b0:49a:84fb:a67e with SMTP id
 586e51a60fabf-502e7a8589emr2280297fac.19.1797261073683; 
 Mon, 14 Dec 2026 07:11:13 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4ff5b79c41dsm5535788fac.11.2026.12.14.07.11.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:11:13 -0800 (PST)
Date: Mon, 14 Dec 2026 09:11:09 -0600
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
Message-ID: <20261214151109.GL3263933@bill-the-cat>
References: <20261117122715.7983-1-ansuelsmth@gmail.com>
 <20261214150749.GA4157654@bill-the-cat>
 <6b2006bf.177f7ff3.2bc680.a568@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="hKG/MwZ4wk8P8rgE"
Content-Disposition: inline
In-Reply-To: <6b2006bf.177f7ff3.2bc680.a568@mx.google.com>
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


--hKG/MwZ4wk8P8rgE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 04:09:45PM +0100, Christian Marangi wrote:
> On Mon, Dec 14, 2026 at 09:07:49AM -0600, Tom Rini wrote:
> > On Tue, Nov 17, 2026 at 01:27:05PM +0100, Christian Marangi wrote:
> >=20
> > > This series mainly rework the FS loader to permit reading firmware fr=
om
> > > container that are not exactly a readable filesystem.
> > >=20
> > > Also splitting out the generic firmware loader infra from the
> > > filesystem-specific code will make adding new loader types easier.
> > >=20
> > > One scenario is when a firmware is shipped in a FIP container as
> > > a generic blob with an UUID.
> > >=20
> > > FIP are mostly used on ARM in the context of ATF.
> > > In such context U-Boot is loaded as BL33 and the PHY firmware
> > > can't be stored in the FIT image for the kernel as U-Boot should
> > > not depend on the presence of the kernel to correctly enable PHY
> > > for Ethernet port.
> > >=20
> > > To handle such case the PHY firmware is stored in FIP with a
> > > predictable UUID.
> > >=20
> > > One example is with Airoha 8811H firmware where the FIP can
> > > have a blob with UUID "d39d2cf2-9bd0-3ca7-93e9-e71b4f9250b2".
> > > (generated from command "uuidgen -n @dns --md5 --name en8811h.bin")
> > >=20
> > > With these example DTS entry:
> > >=20
> > > fw_loader0: fip-loader {
> > > 	bootph-all;
> > > 	compatible =3D "u-boot,fip-loader";
> > > 	phandlepart =3D <&mmc0 0>;
> > > 	partoffset =3D <0x100>;
> > > };
> > >=20
> > > mdio {
> > >   en8811: ethernet-phy@f {
> > >     reg =3D <0xf>;
> > >     firmware-name =3D "d39d2cf2-9bd0-3ca7-93e9-e71b4f9250b2";
> > >     firmware-loader =3D <&fw_loader0>;
> > >   };
> > > };
> > >=20
> > > And PHY driver using the get_fw_loader_from_node() and the
> > > common request_firmware_into_buf() it's possible to
> > > load the PHY firmware transparently by just declaring
> > > the required entry in the DTS.
> > >=20
> > > get_fw_loader_from_node() is implemented to actual get the
> > > loader from DT. This was something that was already in mind
> > > from when the FS loader was implemented but then it was
> > > never implemented in favor of a single loader per device.
> > >=20
> > > The first patch is a minor fixup for something that probably
> > > won't ever happen.
> > >=20
> > > The second one is a good reworking of the FS and FW loader
> > > moving the internal struct to a dedicated header. (this is
> > > really to enforce what drivers should use and what
> > > driver should not mess with)
> > >=20
> > > Then there is the request_firmware_size() new OP to get only
> > > the size of the firmware. Useful for case where the firmware
> > > size is not always the same and change across different version.
> > > (the patter might be get size -> alloc buffer -> get firmware).
> > >=20
> > > Then the FIP loader as a basic parser of FIP. This only
> > > read the FIP header, loop all the entry and search for a
> > > matching UUID. If nothing is found then no firmware blob.
> > > Very simple implementation.
> > >=20
> >=20
> > Can you please rebase this on -next? There's been some changes such as
> > commit 5bd0071f9f1272e665f1618a88b536f40dcfe24c
> > Author: Tien Fong Chee <tien.fong.chee@altera.com>
> > Date:   Fri Oct 16 12:40:33 2026 +0800
> >=20
> >     misc: fs_loader: Add QSPI RAW offset loading support
> >    =20
> >     Add support for loading data from a QSPI RAW flash offset through t=
he
> >     generic firmware loader. Consumers include the DDR calibration back=
up
> >     restore path, and optionally FPGA bitstream loading from QSPI.
> >    =20
> >     Signed-off-by: Tien Fong Chee <tien.fong.chee@altera.com>
> >     Signed-off-by: Chen Huei Lok <chen.huei.lok@altera.com>
> >     Reviewed-by: Tien Fong Chee <tien.fong.chee@altera.com>
> >=20
> > that need to be incorporated, sorry.
>=20
> Sure thing but I would love to have it integrated (if everything is good)
> in a timely manner as I can see the thing is getting expanded and reworki=
ng
> the rework might get problematic...=20

Sorry for the delay in merging it. I will pick up the next iteration
more quickly.

--=20
Tom

--hKG/MwZ4wk8P8rgE
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayAHDQAKCRAr4qD1Cr/k
CszqAP9MYBm4H9cWX7ipmnlT1zBLpdU6TLX8uQH9G3jbth6mOwEAtmNyw9waEaji
+rse4ZawslGGYQUrRyxA0lZljGwUtgk=
=lOs5
-----END PGP SIGNATURE-----

--hKG/MwZ4wk8P8rgE--
