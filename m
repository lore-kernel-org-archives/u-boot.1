Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8839606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VnzF6W4s;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F32fW0+/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 876E540B77;
	Wed, 16 Dec 2026 15:54:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PgiekCdrCSnr; Wed, 16 Dec 2026 15:54:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 58E1B40B1D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797436496;
	b=TPFKZ1cDnMMVKkJwAJy2Sgrw5/dTVqBGKig9+7z/GRb8faQPqIM7dMV85QurMAeAhz7p
	 uNi93Y7WilaAa+Uf2co//O6pSR5em85/dqgg5SNTbonTQ8FTRiVJtcJYIm2+cb17L6NNn
	 DiO741ZZNOikxSo08a6Ybh4ITtKaStpuWaKL0o8NI7j6vepNoIboMgLpIpyfj8c1FlhbV
	 mUuGZIylSi257wVHkhNwNsUWQGhntbnxln9vRgw8JOTDGPzcNSJmQbM3aM6Em/fS95Gf/
	 9KpRbvmsh27BOh3rj5g8gjsyAWxXqB75KnV8+t/Un1A+nZP8y6eM7aSq7TFA216ICXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436496;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Mime-Version:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8FfxoKObk68WRsry+NUktf/WIJHjBgW/3+JTrf2o4S8=;
	b=lyCD6fQUO0M4HCcLfWGsvGnKjLa9k18Ncs0oxr4/JnkYs8pviRRhRPQhdb7gr2ZINFAx
	 FvGhp2vJLSMjESp68U52QWVKJn2rTfW12ZFh/sj8Qi7XtRNFHsO1C+TIxj+9pAKRWlssL
	 +FLBygb9ANu4Mjr6434/5frvmGLImbuZ5i43v3ucNLar/Qkk6JF/NRU8poOCKy+Zuf1H1
	 irYYbhuZ/gn7p3d3XfVVbxvEalSWzIlBLCPsJ+NwBe1JvxFyqHlDk42WNDJSbr+FRouvO
	 55MppBdyqPMOUfOmH6GLLVN0BzXeZbEeoW3pp0SzFIe82mcPW35C482FehNBHN+WYIQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797436496;
	bh=8FfxoKObk68WRsry+NUktf/WIJHjBgW/3+JTrf2o4S8=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VnzF6W4s8ht+auq1ujsxkz/ihw2DHO5Zl9a6AF4gl2Me3JpJwYESKlRvDaHdgICzj
	 FArF/8doMOPClrSZa0H90qC5ydDimmYkIeZQ0ZsyIVucilh27UaH7xRjMpc+zgN7c5
	 7Yu2tBxdGFSYr8wLWdPO0NNaNMR9dJ7nPJWdOqHGQ0WD6NohD22ZwPGpwVChEfpb/h
	 ty2xdaJ4T5QUTs/0b27IKylg2Ud/WwnTyRTH6bWxGFHuFCME69G6PjcI3hMi9BR42F
	 TKZY+8wwZlZYZjEd0s04qGGoxlZmSRXEJX/Z75rhx8fnsfHyAYCqfSJZvYsUD8YsQX
	 AS9UGSlISeU4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 58E1B40B1D;
	Wed, 16 Dec 2026 15:54:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BC9AE1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:54:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AE2FF60AB3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:54:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 25pPzZtYmEH2 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:54:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5E3546066C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.bonnefille@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=F32fW0+/
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5E3546066C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:54:51 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 6885D4E419E2;
 Wed, 16 Dec 2026 15:54:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 339FD60887;
 Wed, 16 Dec 2026 15:54:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0475D103C1F7B; Wed, 16 Dec 2026 16:54:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797436483; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 in-reply-to:references; bh=8FfxoKObk68WRsry+NUktf/WIJHjBgW/3+JTrf2o4S8=;
 b=F32fW0+/roRyGK8Q75icnf5jbbGIH95riZ2m/ixeMzL8NaLpJbYK0JVV8cAfgI5+cd/nly
 ZQG8JdrMBxMbwTT5hj+u9Qv495XuZ8IlfK8ATtIUfONg/LdGkHNou+baUo643vp7HUCxYu
 AXIqbXHGDocrXxA6XaaYadJgEOkzfJMHe9mLakQj/Z4TnoKts5K4EDPURPhdrHiXylW0O0
 +oTh3+6fMTAVCU1blctoJZxemfAcbTrCI++2HF4ITO4s3vIg7GSpZk54MoVZ/pFwoKW86K
 MEp2FKGVgB1utUmCUwelO9iCb9nfVZc9/mG4UnbHkcjEbRENF5Tj7X0sMGMfLg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=3d6c934b1899c1543970ceaf1803e8c1c95735382a5824def25c58df3d01;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Wed, 16 Dec 2026 16:54:38 +0100
Message-Id: <DNMA1YQZF2F4.2L5LGSWLOH3X4@bootlin.com>
Cc: <u-boot@lists.u-boot-project.org>, "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>, =?utf-8?q?Miqu=C3=A8l_Raynal?=
 <miquel.raynal@bootlin.com>, "Alper Nebi Yasak" <alpernebiyasak@gmail.com>,
 "Michal Simek" <michal.simek@amd.com>, "Tom Rini" <trini@konsulko.com>,
 "Quentin Schulz" <quentin.schulz@cherry.de>
Subject: Re: [PATCH 2/3] binman: btool: bootgen: support the zynq architecture
From: "Thomas Bonnefille" <thomas.bonnefille@bootlin.com>
To: "David Lechner" <dlechner@baylibre.com>, "Thomas Bonnefille"
 <thomas.bonnefille@bootlin.com>
X-Mailer: aerc 0.22.1.r9.g5e9b9a0a
References: <20261211-zynq7000-signature-v1-0-bc41c11c41fa@bootlin.com>
 <20261211-zynq7000-signature-v1-2-bc41c11c41fa@bootlin.com>
 <179736405685.353028.17236827177305965798.b4-review@b4>
In-Reply-To: <179736405685.353028.17236827177305965798.b4-review@b4>
X-Last-TLS-Session-Version: TLSv1.3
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--3d6c934b1899c1543970ceaf1803e8c1c95735382a5824def25c58df3d01
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hello, thanks for the review

On Tue Dec 15, 2026 at 8:47 PM CET, David Lechner wrote:
>> The bootgen bintool always builds a ZynqMP BIF, hardcoding
>> destination_cpu=3Da53-0 and a [pmufw_image] partition.
>> Zynq-7000 SoC doesn't have a PMU nor an a53 core.
>>=20
>> Create two different BIF files depending on the SoC (Zynq/ZynqMP).
>>=20
>> Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
>> ---
>>  tools/binman/btool/bootgen.py | 19 +++++++++++++++----
>>  1 file changed, 15 insertions(+), 4 deletions(-)
>>
>> diff --git a/tools/binman/btool/bootgen.py b/tools/binman/btool/bootgen.=
py
>> index f740381b704..ffa0ccd89da 100644
>> --- a/tools/binman/btool/bootgen.py
>> +++ b/tools/binman/btool/bootgen.py
>> @@ -48,12 +48,15 @@ class Bintoolbootgen(bintool.Bintool):
>>          the same: load bitstream, bootstrap u-boot.
>> =20
>>          Args:
>> -            arch (str): Xilinx SoC architecture. Currently only 'zynqmp=
' is
>> -                supported.
>> +            arch (str): Xilinx SoC architecture. 'zynqmp' bundles the S=
PL
>> +                together with PMU firmware into a signed boot image. 'z=
ynq'
>> +                (Zynq-7000) creates a signed FSBL/SPL boot image withou=
t any
>> +                PMU firmware.
>>              spl_elf_fname (str): Filename of SPL ELF file. The filename=
 must end
>>                  with '.elf' in order for bootgen to recognized it as an=
 ELF
>>                  file. Otherwise the start address field is missinterpre=
ted.
>> -            pmufw_elf_fname (str): Filename PMU ELF firmware.
>> +            pmufw_elf_fname (str): Filename PMU ELF firmware. Only used=
 for
>> +                'zynqmp'; ignored for 'zynq'.
>
> It looks like more than just this one parameter is ignored for 'zynq' (fs=
bl_config,
> auth_params and keysrc_enc). Should we document those too? Also wondering=
 if we
> should just ignore them or have a warning or raise an exception if they a=
re given
> for 'zynq' rather than relying on someone reading the docs to find that o=
ut.

I agree, image signing and secure boot in general is probably not something
people want to take lightly and raising an exception if pmufw_elf_fname is
provided for zynq is probably the best choice.
It would avoid someone to missign their image.

>>              psk_fname (str): Filename of the primary secret key (psk). =
The psk
>>                  is a .pem file which holds the RSA private key used for=
 signing
>>                  the secondary secret key.
>> @@ -107,7 +110,15 @@ class Bintoolbootgen(bintool.Bintool):
>>          _auth_params =3D f"[auth_params] {auth_params}" if auth_params =
else ""
>>          _keysrc_enc  =3D f"[keysrc_encryption] {keysrc_enc}" if keysrc_=
enc else ""
>> =20
>> -        bif_template =3D f"""u_boot_spl_aes_rsa: {{
>> +        if arch =3D=3D 'zynq':
>> +            bif_template =3D f"""u_boot_spl_rsa: {{
>> +            [pskfile] {psk_fname}
>> +            [sskfile] {ssk_fname}
>> +            [ bootloader,
>> +              authentication =3D rsa] {spl_elf_fname}
>> +        }}"""
>> +        else:
>> +            bif_template =3D f"""u_boot_spl_aes_rsa: {{
>>              [pskfile] {psk_fname}
>>              [sskfile] {ssk_fname}
>>              {_keysrc_enc}
>
> We are aiming for 100% test coverage, so we will want a test added for th=
is new
> branch.

Ack, I'll do that for v2


--3d6c934b1899c1543970ceaf1803e8c1c95735382a5824def25c58df3d01
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTQT2V0EKPIM2RnVpHcsfBJI7PEOgUCayK0PgAKCRDcsfBJI7PE
OgtdAP4ynUef7RaYzXbLgUJKPpceH1LDxU+Ybe10J6dP8j2b0QD+I5KFwwYFEuPQ
kgVHkJffH6Lqy0Xh3oWu4l+VQCj36wI=
=xPmF
-----END PGP SIGNATURE-----

--3d6c934b1899c1543970ceaf1803e8c1c95735382a5824def25c58df3d01--
