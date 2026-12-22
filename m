Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05552606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 18:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qH4HDxHU;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=FYWtSEJ7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C4CD260A95;
	Tue, 22 Dec 2026 18:34:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kcnkTY0lu6Gj; Tue, 22 Dec 2026 18:34:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C5FD560A68
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964444;
	b=rGsdxkHIUKZgPo8SPm/P+BLtcYdtBM3d6QUrGLTbbelHDQYGWFOcxQF5DVht/g2XsuW0
	 MlHFxJORA8yA6hOh/5T0B4k62TxaCW3/Tlfbce/pcsdZWVUZLcSTA46hMQRi8Pzx0ggqn
	 YeHamIxgNJOZg93uSborvE3HXu36eoRBlrUwL1XawEjNZD1wVZzLX/rSNV5KKMjyXmzLt
	 mzNAHA623fMvnqsRIir6mqYHYF8b3d760GjpTqIyq8IZkG94NqRSW7gMv68ZZJyH9nMmX
	 O/YvQU6LXLmaBC+Uv6DzIgiRu61YqDCxvwfPhjIU0/pnzPveItxCYiNlHpLcnNrfg4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964444;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:UI-OutboundReport:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=To+j7Pv9nNiLemBL43JlShVPoKs9lnPVP8Tx3SChdYE=;
	b=PyeHfEEAvZ5rg+45eJBstZBbaU6r+IhZAeyiLI/xvO7aDmAmp6nynNH5ZquI8h4Qs5XA
	 Aitu0oVPy3I9GMecmJm6XpZOUM/WudHzdRNQ1x6jgcBrszOkL81nZnYnhC48JYh6GUS6k
	 MGc8Jdge/GJ0gpKaJdErAgJT13KqFH8KPf3NumDUD9I82sL57uNPqxWhpWOadwECeSfcY
	 qiF1Ep3UC1LoiI79po02HD0T62uiljZlr7X59GEknLMk4hZ+XMesTgz9e4f6eYNr2iO2n
	 9zb5Cf4rh0Tl/sIgluQFCIdd1EQM9NZdnRo9wqq3jskBNQN4pAV3eB0N1/k3+2OgZyg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797964444;
	bh=To+j7Pv9nNiLemBL43JlShVPoKs9lnPVP8Tx3SChdYE=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qH4HDxHU2SagzOno0cWOACfsOlmurFn/1H9oggPxh92Opu9gC1b5RFXJqT0u/8k22
	 XFPnkN18Fytzci1Niwckizm5MVRKUJf3s+EBlMMrSzmcTwVGcGL9C0cddfT2sJN6A+
	 ge10iRL6je/kICWQcQfoxRe4OUyC6w/CLlnsAFnma8g/ir7Ll2C9v5rOb/H1mEVmLo
	 AKk/bNOTocCxctranWWKPUQRpx0mmGP7153ILB7Hm3EVujqT9DN0codJaF4COQvnnJ
	 GTWE9oBujG/Ku/Jx2BBvht7fLXtRNm5Xh1OENf8SMI6wT5wOYOQVpDS5kacdsD+0tQ
	 Lb4KGnSq9HgQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C5FD560A68;
	Tue, 22 Dec 2026 18:34:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id ACBCA352
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:34:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 89A0B401E0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:34:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LS2Hlz7kiIgD for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 18:34:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 099A840098
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=212.227.15.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=FYWtSEJ7
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 099A840098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:34:00 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797964438; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:LYpLWlilmiYPiorSVDnGh/7bX4Fw
 mYKw/KO80aq4JoaOkH3JhAdeEuFxHCYF0xazhrGWYDCBcjGjgIE+nz0tiGP5mvN+agk4S0dgK+V
 /tmypEuB+CSjE0DaaAwzlCtQvdeREkZkXzXAuLY4OrxvB36zMFT6UKLGyTvo1zmOfDXYeZpfQJn
 hO3OJXyMzaj4aLg8I079nVM1ITMT8Yvpc1RL9LD7ugr7PD1fLGWIl+QOTRnhYfy5mCIX8NBKb1D
 31puRjcmolgQo9yaPgjljDxPPGQLAS4bTCtiUm6g5l5Hk6YjXa3bDIhSS7fyx9Q2jD5tidUPrfa
 NFjohQLuFjaUmg==;
Message-Instance: m=1; h=sha256: RUTovwuTqoyXlYwerlkFQ+5NA0J6mReNVPNVOd+3nKI=:
 YuXrozwzoCOOXLRO+z1aDI7Rbn2lcKYf+ZMRWGQsZes=, sha512:
 g323X5CodtdOZoyG7dieWBgPEWgQdhrnECucI1SXAt3d9PPXI0sE44Yi+h0FddI1jdFrmWDgng1s74U3fS3HcQ==:
 OFgW/ppH+dNIHJhuClIchYdIEYzzMBVP0SBT/2LqbWDgDiVzz3uu7zj2Vwec06RdfblpEz+/pDxkDUnB7/zrhw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797964433; x=1798569233; i=xypron.glpk@gmx.de;
 bh=To+j7Pv9nNiLemBL43JlShVPoKs9lnPVP8Tx3SChdYE=;
 h=X-UI-Sender-Class:Date:From:To:CC:Subject:In-Reply-To:References:
 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=FYWtSEJ7QeuZ73jWRdUe4UkdgbQwVuCz3We0ztmePcVoBM5DMo5E39a7VKluzv/p
 8PEGzZO+9DZww2uJAqJKRR+YRwfgT43s40SebpNpHhMMuzEW2mjcN0z8UtmjqfpOw
 xdIj8M/jRGh5Qfox4OhTpPCpj28iQrNM2caWerxh/JqWuYdXPTy84uiM65XRR5yvL
 9q1ihg426bNmIhHvn4in8piOx3i9YI4tSEnble6RW7FenksE9YcAj2kcI3fyfGR5r
 U50y3gkKC7tgpdzGmfF068DTVt7vsUbnf8G6UyrnHTqv1+6d8FbuKhvatisYW8aD9
 mFzvrFLGVG+ZOTnDtQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N7R1T-1yRVPR2rkL-00zFYd; Tue, 22
 Dec 2026 19:33:52 +0100
Date: Tue, 22 Dec 2026 19:33:49 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Frieder Schrempf <frieder@fris.de>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
CC: Frieder Schrempf <frieder.schrempf@kontron.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Alexey Charkov <alchark@flipper.net>, Johan Jonker <jbx6244@gmail.com>,
 Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [RFC PATCH] boot: fdt: Add firmware ID and version to /chosen
User-Agent: Thunderbird for Android
In-Reply-To: <20261222130642.363748-1-frieder@fris.de>
References: <20261222130642.363748-1-frieder@fris.de>
Message-ID: <3D873483-B0D9-4748-92DF-6E82F2E1DB17@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:sN4oz9qJ0jZOV1CawBrbdTPZWfMJ62B8/Hxkq0raJ7uDVrhXXiO
 qtx1DRgHs902oN7gzy+l5y6VROAnronjlz02ntPVf/CfVeHydQDoJREKJIAQmNPSzI7Z3QS
 EmlaTR9iBDGtC2Dl/ZcuPrtf/BdjBqqRtyHImpZ3ukQe5G8ydrOJQZbzUuWJdYVU5RMmctl
 /hw+32dxmX/bX9r7bhN2w==
UI-OutboundReport: notjunk:1;M01:P0:3hTaiuQLPMQ=;5f17eNeWoKbRj61gHb4ARTkNd+M
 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
 DQPHk5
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

Am 22=2E Dezember 2026 14:06:40 MEZ schrieb Frieder Schrempf <frieder@fris=
=2Ede>:
>From: Frieder Schrempf <frieder=2Eschrempf@kontron=2Ecom>
>
>The /chosen node tells the OS the U-Boot version (u-boot,version), but
>not which firmware release U-Boot is part of=2E A firmware image also
>contains components that are built separately from U-Boot, such as TF-A,
>DDR training and trusted firmware, and a new release of any of them
>leaves u-boot,version as it is=2E The OS has no other way to read their
>versions=2E
>
>An update system needs to know whether the running firmware is the one
>an update was built for, and whether it is new enough=2E
>
>Add the options FDT_CHOSEN_FIRMWARE_ID and FDT_CHOSEN_FIRMWARE_VERSION=2E
>If set, U-Boot adds them as u-boot,firmware-id and
>u-boot,firmware-version to /chosen=2E Both are empty by default, so that
>builds which are not part of a firmware release do not claim one=2E
>
>Tested with the sandbox fdt_test_chosen, with both options set and with
>both empty=2E

If you are using UEFI, the different updatable software parts should be de=
scribed in the ESRT table=2E

Could you, please, elaborate on your use case=2E

Best regards=20

Heinrich

>
>Signed-off-by: Frieder Schrempf <frieder=2Eschrempf@kontron=2Ecom>
>Cc: Tom Rini <trini@konsulko=2Ecom>
>Cc: Heinrich Schuchardt <xypron=2Eglpk@gmx=2Ede>
>Cc: Ilias Apalodimas <ilias=2Eapalodimas@linaro=2Eorg>
>---
>Use case: an A/B update system (RAUC) checks before installing a bundle
>that the running firmware is the release the bundle was built for (same
>ID) and new enough (SemVer precedence)=2E Firmware built outside a releas=
e
>sets neither option and is reported as unreleased=2E
>
>Some related existing interfaces which do not fit:
>
>  - u-boot,version / CONFIG_LOCALVERSION: describes U-Boot only and does
>    not change with the other components of the image=2E
>  - The firmware-version node (doc/device-tree-bindings/firmware/
>    firmware-version=2Etxt): holds the lowest supported version of
>    incoming EFI capsules per image GUID, not the version that is
>    running=2E Our boards boot Linux with booti through bootstd and get
>    their firmware by other means (factory, uuu, RAUC)=2E
>  - SMBIOS: no kernel reads the SMBIOS tables from the DT=2E
>---
> boot/Kconfig       | 22 ++++++++++++++++++++++
> boot/fdt_support=2Ec | 21 +++++++++++++++++++++
> test/cmd/fdt=2Ec     | 12 ++++++++++++
> 3 files changed, 55 insertions(+)
>
>diff --git a/boot/Kconfig b/boot/Kconfig
>index f251fd3acbe=2E=2E7ad68b30227 100644
>--- a/boot/Kconfig
>+++ b/boot/Kconfig
>@@ -2019,6 +2019,28 @@ config OF_STDOUT_VIA_ALIAS
> 	  incorrect when used with device tree as this option does not
> 	  exist / should not be used=2E
>=20
>+config FDT_CHOSEN_FIRMWARE_ID
>+	string "Firmware ID in the device tree's /chosen node"
>+	default ""
>+	help
>+	  Name of the firmware release that this U-Boot is part of, for
>+	  example the name of the project that builds and releases the
>+	  firmware image with all its components=2E If set, U-Boot adds it as
>+	  the "u-boot,firmware-id" property to the /chosen node of the
>+	  device tree passed to the OS=2E Leave it empty for builds that are
>+	  not part of a release=2E
>+
>+config FDT_CHOSEN_FIRMWARE_VERSION
>+	string "Firmware version in the device tree's /chosen node"
>+	default ""
>+	help
>+	  Version of the firmware release that this U-Boot is part of=2E Unlike
>+	  "u-boot,version", it covers the whole firmware image, including
>+	  components that are built separately from U-Boot, such as the
>+	  secure monitor and other firmware blobs=2E If set, U-Boot adds it as
>+	  the "u-boot,firmware-version" property to the /chosen node of the
>+	  device tree passed to the OS=2E
>+
> config FDT_FIXUP_PARTITIONS
> 	bool "Overwrite MTD partitions in DTS through defined in 'mtdparts'"
> 	help
>diff --git a/boot/fdt_support=2Ec b/boot/fdt_support=2Ec
>index 2941df55996=2E=2Eb5abb563712 100644
>--- a/boot/fdt_support=2Ec
>+++ b/boot/fdt_support=2Ec
>@@ -395,6 +395,27 @@ int fdt_chosen(void *fdt)
> 		return err;
> 	}
>=20
>+	if (*CONFIG_FDT_CHOSEN_FIRMWARE_ID) {
>+		err =3D fdt_setprop_string(fdt, nodeoffset, "u-boot,firmware-id",
>+					 CONFIG_FDT_CHOSEN_FIRMWARE_ID);
>+		if (err < 0) {
>+			printf("WARNING: could not set u-boot,firmware-id %s=2E\n",
>+			       fdt_strerror(err));
>+			return err;
>+		}
>+	}
>+
>+	if (*CONFIG_FDT_CHOSEN_FIRMWARE_VERSION) {
>+		err =3D fdt_setprop_string(fdt, nodeoffset,
>+					 "u-boot,firmware-version",
>+					 CONFIG_FDT_CHOSEN_FIRMWARE_VERSION);
>+		if (err < 0) {
>+			printf("WARNING: could not set u-boot,firmware-version %s=2E\n",
>+			       fdt_strerror(err));
>+			return err;
>+		}
>+	}
>+
> 	if (CONFIG_IS_ENABLED(GENERATE_SMBIOS_TABLE)) {
> 		/* Inject SMBIOS address when we have a valid address=2E
> 		* This is useful for systems using booti/bootm instead of bootefi=2E
>diff --git a/test/cmd/fdt=2Ec b/test/cmd/fdt=2Ec
>index f0b35cc3bb7=2E=2E3813d880fcd 100644
>--- a/test/cmd/fdt=2Ec
>+++ b/test/cmd/fdt=2Ec
>@@ -1297,6 +1297,12 @@ static int fdt_test_chosen(struct unit_test_state =
*uts)
> 		ut_assert_nextline("\tsmbios3-entrypoint =3D <0x%08x 0x%08x>;",
> 				   upper_32_bits(smbiosaddr),
> 				   lower_32_bits(smbiosaddr));
>+	if (*CONFIG_FDT_CHOSEN_FIRMWARE_VERSION)
>+		ut_assert_nextline("\tu-boot,firmware-version =3D \"%s\";",
>+				   CONFIG_FDT_CHOSEN_FIRMWARE_VERSION);
>+	if (*CONFIG_FDT_CHOSEN_FIRMWARE_ID)
>+		ut_assert_nextline("\tu-boot,firmware-id =3D \"%s\";",
>+				   CONFIG_FDT_CHOSEN_FIRMWARE_ID);
> 	ut_assert_nextlinen("\tu-boot,version =3D "); /* Ignore the version str=
ing */
> 	if (env_bootargs)
> 		ut_assert_nextline("\tbootargs =3D \"%s\";", env_bootargs);
>@@ -1325,6 +1331,12 @@ static int fdt_test_chosen(struct unit_test_state =
*uts)
> 		ut_assert_nextline("\tsmbios3-entrypoint =3D <0x%08x 0x%08x>;",
> 				   upper_32_bits(smbiosaddr),
> 				   lower_32_bits(smbiosaddr));
>+	if (*CONFIG_FDT_CHOSEN_FIRMWARE_VERSION)
>+		ut_assert_nextline("\tu-boot,firmware-version =3D \"%s\";",
>+				   CONFIG_FDT_CHOSEN_FIRMWARE_VERSION);
>+	if (*CONFIG_FDT_CHOSEN_FIRMWARE_ID)
>+		ut_assert_nextline("\tu-boot,firmware-id =3D \"%s\";",
>+				   CONFIG_FDT_CHOSEN_FIRMWARE_ID);
> 	ut_assert_nextlinen("\tu-boot,version =3D "); /* Ignore the version str=
ing */
> 	if (env_bootargs)
> 		ut_assert_nextline("\tbootargs =3D \"%s\";", env_bootargs);

