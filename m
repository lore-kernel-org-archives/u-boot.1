Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5BE606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 17:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wijwwSza;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=WzTp2Lz5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C101840AC9;
	Wed, 23 Dec 2026 17:07:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J38Uw7lBfajm; Wed, 23 Dec 2026 17:07:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B311740AFD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798045636;
	b=dEaIqmFI6fjJiEGEIGiMLXy+4aQtOlzboUgl6FNSXvFmF8WYreUw/7tX7pLrDskYmuHZ
	 U/xjQn/ExJrGduy0DXYEibmvU0pA4zFud3H8XECbT09igj+gw1ctLnbbiDyWtTl3DfKba
	 /P6ZrxLPvd36chSHpPqUm6nVj6/UR7S5Q3qnZoJ7yHlEBP3UTwWxZJ7x4+rtKGp9e5ndo
	 QICzYhUW8OFBmA4q5qE3h1D6UH0fbKM2usYoAfvdN4nc1Lhfci0aCSXaDQzHiNSvoGeVw
	 dBaRSfUunykal0v55F+yFGNWu7ByghsUdY2JnthXbwR1ZABV27L92mLpj2Dx9Kky6kA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798045636;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:UI-OutboundReport:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WOuLnA/gBFHLz0oDTCG/IEPl/Gh5P2AGCYGLkrsUrbM=;
	b=R/Amp45TMuI0DEGrmbAvO2TKdBZsyN0alQtuHdLu14hoz9e2Z8hpqFxBtOcJQ+MRw+kW
	 ym//DSrQ/g7idakjRO64N1eRqzrcC6m4AlSmBXaPK+Sh3SoicnbtjEl/BYu2oM9FB355h
	 62XtFptdB3p+R3a/M3QcQWx81E5WgWS9KinkmVnKKfdAUvYSFwPOhYmPhDyok3YYecoDQ
	 GUwm4A1FjbkePA0V8xmQLDCbG++S1ueoBDxvl1IeNZWiRuE+NrCjNKRV/gL6VlIFaCPxr
	 ISEOaNr1YPSYboAxPczvdXahCSCd2b775bE2mWA0f4qbgrc7KugMkC0GbXA9otXXtyw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmx.de;
	dkim=pass header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=WzTp2Lz5;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798045636;
	bh=WOuLnA/gBFHLz0oDTCG/IEPl/Gh5P2AGCYGLkrsUrbM=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wijwwSzavEIGu0liWA9RANKZasftM5LeWcwfdN7jL6hCGR2qjWf1AiG1tEU//QJin
	 KoHOIhJ0YVrKg3CY/wuIHA096/mPbg5m5r/qC1T+RfYhnoi2+YtN7U2gA1/0VK5pLd
	 kNlk0tyOStUHuKyEJXTaJeXUkk7eIl7xp/GJuWgFwECSA883uGr+CbXrY7c5IHaloX
	 gnnAeT+6GgTZW+jrcJFEEX8EKwCdlQGgmyZI+zBojIc7ivHiSqSKFdW2PN2wsDiK2v
	 l53TJ6wjB4671EQ/7C6npsdv9bwbQpgGTYAY2X/VxeIgATFH/gA5xuj69vkmoJ502O
	 8TELX1KtsTiRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B311740AFD;
	Wed, 23 Dec 2026 17:07:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 37EB01A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:07:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2920840AC9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:07:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BnxgJG-bDfkJ for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 17:07:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3CE4B40AFD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=212.227.15.18
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=WzTp2Lz5
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3CE4B40AFD
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:07:12 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798045630; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:B+5OJpFiM1y35sXAD8tHRq1ff9+B
 mbBE09qrS5cI4FTzMCqcBxbvMZbCPHSQauyz1jbGMj3qBktTwKMkVw929cENIN/e+OfocC4R5S3
 z5O3z9tOnGoEy1llrmcAHiNSx+xOmnTh+X3Mc+/bDeVIzwCj5MFNKeMPXXHJNPuYsQei8aPt6H+
 409u0BZ6fKssu/jHgil/j+2m1Km8WMkJUIy3vP9M4AuaCMc5nmmYIbDwzdlpvhISxIdGyHV9lNn
 aZDEtc4FKC+rkgkoFK5N3Tl/pyzH6AmhnAe6gG/aOakntQZZbf0vOzKSwWMoOqjQgPlnIpYHFKv
 6cx2F8E0gChsPg==;
Message-Instance: m=1; h=sha256: ZGrikTX11TLbYHru5C/zXyjEL2+GiDCVMMi92y2Xcac=:
 vGqlKmlKUfh82laqjigZIRJxvhajoeewOu3fDkMEmBk=, sha512:
 Z2iUrVT/xbGn40h532ymHCBcyq2FViH/vCaHV8KEUjC0oIJK7YKhU/z7g117QgMCMIPJrqtDnjCpoT6Ax/a6YA==:
 7z9yCUQaZ69W6/IEMv+TTImq2yH7PReioCzk7D5Z39HyqsEkQ1iFBTQ7bRLx69q3vcZvLepyzPHP4Rmn16XN2w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798045625; x=1798650425; i=xypron.glpk@gmx.de;
 bh=WOuLnA/gBFHLz0oDTCG/IEPl/Gh5P2AGCYGLkrsUrbM=;
 h=X-UI-Sender-Class:Date:From:To:CC:Subject:In-Reply-To:References:
 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=WzTp2Lz5x62EVehqdhtALuFNm9WBXkJNTq2evHHaq+CAT94lg+x02Hw1GNftOyaF
 qwY2vcbUGkCELVntQ47qqctDN9NEc3nwxdaefsaEVjQPgAmZmT88wDRcICtEZPYBf
 wF98PhObeVZXHco6wKNmqHqUJtHEy+E9JHQ5MD2PztVm0D/SjNlgtW1gQkSptYDtG
 paPnONRbBrBAfTLJHAhE9CqES6ugcQfg6Tm6Vmuh7R626onHjsthDD076vsC+nRqI
 NDItg7sZLaWR0Djz8+oK+0/85I3hzKyYi2XhGdjeC7NyQEb/l6mc/rUN6U8GDIZHy
 gUIxH5I63dtTVF9nSQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MRmjw-1xmLpK3yZO-00QsTt; Wed, 23
 Dec 2026 18:07:05 +0100
Date: Wed, 23 Dec 2026 18:07:02 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Frieder Schrempf <frieder@fris.de>, u-boot@lists.u-boot-project.org,
 Adriana Nicolae <adriana@arista.com>
CC: Tom Rini <trini@konsulko.com>, Raymond Mao <raymondmaoca@gmail.com>,
 Peng Fan <peng.fan@nxp.com>, Daniel Golle <daniel@makrotopia.org>,
 Casey Connolly <casey.connolly@linaro.org>, Vincent Jardin <vjardin@free.fr>, 
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Frieder Schrempf <frieder.schrempf@kontron.com>
Subject: Re: [PATCH 0/5] smbios: Add Firmware Inventory Information (Type 45)
User-Agent: Thunderbird for Android
In-Reply-To: <20261223-smbios-fw-inventory-v1-0-6adc9ce5b9e4@kontron.com>
References: <20261223-smbios-fw-inventory-v1-0-6adc9ce5b9e4@kontron.com>
Message-ID: <779F5137-ABED-4627-9956-228ECDBDCC62@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:h2tiQZFy0Q6X0uYJRGvZaSLHxDdRmT+xt0YvZ7aQNF3TXmvDKkj
 bvgwcs0XjoNLQUCKA+H7MctwXsw4tAOnmv2jpw49LPThbkoWdxz3Waa3oUHtk+QM7YVSaVm
 TlvIKBYEs2pS4wTeh40hUbXcM7DiLIbkAyhAsbqgTwb85N1h3UWXsdercI+2R/19m6b0Jfp
 Pm7iiGelCuVoDK8URdpMQ==
UI-OutboundReport: notjunk:1;M01:P0:SFVkk90eL70=;6pIhqpReKRDKLYsiMqVmRoHIPls
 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
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 23=2E Dezember 2026 15:16:46 MEZ schrieb Frieder Schrempf <frieder@fris=
=2Ede>:
>This series lets U-Boot describe the firmware components of a system in
>SMBIOS Type 45 (Firmware Inventory Information) structures=2E The
>components are listed in a new "firmware" node in the SMBIOS sysinfo
>node of the devicetree=2E This way, a board can also report firmware that
>is built separately from U-Boot, such as TF-A or DDR training firmware,
>and an OS or an update tool such as fwupd can read which versions are
>running=2E
>
>Patch 1 writes the Type 45 structures and documents the new devicetree
>properties=2E Patch 2 decodes them in the smbios command=2E
>
>The other patches fix issues found while using this on boards that boot
>with booti, bootm or bootz:
>
>Patch 3 reserves the memory of the SMBIOS tables in the FDT=2E Only an EF=
I
>boot marks them as reserved in the memory map, so the OS could overwrite
>the tables before it reads them=2E
>
>Patch 4 lets the SMBIOS sysinfo driver probe without cache information=2E
>Only armv8 provides it, so on all other architectures the driver failed
>to probe and the values from the "smbios" node were ignored=2E Patch 5
>adds a test for this on sandbox=2E
>

Type 45 firmware information would be most useful if

* separate parts of the firmware can be updated independently
* the information about the different firmware parts can be gathered at ru=
ntime and is not hard-coded in U-Boot=2E

If you are interested in a static SBOM, a document according to either of =
the following standards should be embedded into U-Boot:

* CycloneDX9, version 1=2E6 or higher
* System Package Data Exchange (SPDX)10, version 3=2E0=2E1 or higher

Cf=2E https://www=2Ebsi=2Ebund=2Ede/SharedDocs/Downloads/EN/BSI/Publicatio=
ns/TechGuidelines/TR03183/BSI-TR-03183-2_v2_1_0=2Epdf?__blob=3DpublicationF=
ile&v=3D6

It is not clear to me which scenario Kontron you are targeting=2E

Best regards

Heinrich

>Signed-off-by: Frieder Schrempf <frieder=2Eschrempf@kontron=2Ecom>
>---
>Frieder Schrempf (5):
>      smbios: Add Firmware Inventory Information (Type 45)
>      cmd: smbios: Print the Firmware Inventory Information
>      boot: fdt: Reserve the SMBIOS tables for non-EFI boots
>      sysinfo: smbios: Probe without cache and processor information
>      test: dm: Add a test for the SMBIOS sysinfo driver
>
> arch/sandbox/dts/test=2Edts                   | 25 ++++++++
> boot/fdt_support=2Ec                          | 36 ++++++++++++
> cmd/smbios=2Ec                                | 35 +++++++++++
> configs/sandbox_defconfig                   |  1 +
> doc/device-tree-bindings/sysinfo/smbios=2Etxt | 39 +++++++++++++
> drivers/sysinfo/smbios=2Ec                    | 19 ++++--
> include/smbios=2Eh                            | 30 ++++++++++
> include/smbios_def=2Eh                        | 29 ++++++++++
> lib/smbios=2Ec                                | 90 +++++++++++++++++++++=
++++++++
> test/cmd/fdt=2Ec                              | 16 +++++
> test/dm/Makefile                            |  1 +
> test/dm/sysinfo-smbios=2Ec                    | 45 +++++++++++++++
> test/py/tests/test_smbios=2Epy                | 22 +++++++
> 13 files changed, 384 insertions(+), 4 deletions(-)
>---
>base-commit: 904d52b8cc8ae5e7983fc2a328a1fde200702c93
>change-id: 20261223-smbios-fw-inventory-a8aad6cc130b
>
>Best regards,
>-- =20
>Frieder Schrempf <frieder=2Eschrempf@kontron=2Ecom>
>

