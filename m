Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC26606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 01:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hEeEHeMd;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Dwsg3njE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 12B5F80E43;
	Mon, 14 Dec 2026 01:23:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M70g58DY-_xJ; Mon, 14 Dec 2026 01:23:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DE48980DF9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797211415;
	b=hwpbu9MgHKfjYAu5za9Fdba+gSKWg2MziUXnLB6qRYJk+1lTPN4ziGoik/NlPxmKnwuZ
	 eyPi6f99CwMVvI6lUF2MBJQBVvc/AwI91VJci93xNxwDHdwwD881tsLus5CcpreqLx8kc
	 wT2sf7E/0kMXKEOYqG+QjBCYD1xHcUV344IKSfgtXCDAC5mOWtSioGUgDmpBcALgYiBEE
	 NEE/f1I0nXDuNYRgxtXosLw/HhHXfykaLhY9i7wW3qhhXKtWx1GwBsLiza4wo2t1xgu95
	 D4EvCpicEzULpkakHjYz8Vr7ZU/pGA2Nqg5BLPMuJJp58PYV4aw2MiBsVMolph6OZmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797211415;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PJCPDPFSgjsZsgGx/Hnc1dn8wuaMYUu7MzyY1dt5mrE=;
	b=lOW3VQEhz2LAg8on57RiXOhJrdgclpVvEvc3leOffvzJouQRXVLQpdrX7oXCV+Eapotn
	 +3IlMHuVVK1K4hrLeAmnL5yb3Mr43TqaQT5KTWkfmTMX791OFYlz9LOGYJ6o/I4v7scTs
	 T/3UWPbpWFqTo+TgZPphcJWu0fDpdZv0xsibqo312Ilqv2b8oKAiL8Vqj0BaC3N4jaDf4
	 axgfF+MCBNLzCPgAgBtxrbHr9tEh52AbDElzfmEn1PUVMIgfzY1/RhWAGDMpqNrYMs/BI
	 qRXFkG8JXaky+BgD9hxCbZff/gE0eX+INUtmdPpS/3U7KzgEjuhuQGoj4y+DDZ4GGwQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797211415;
	bh=PJCPDPFSgjsZsgGx/Hnc1dn8wuaMYUu7MzyY1dt5mrE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hEeEHeMdVjI846bPmzhQsZleNsHr5exDimG3dFxP3dTuxORu+A21BGEV7+gt1i4rl
	 VkRfyASw5mmj807+3eGPQs50iRNDFBrzkDGFYnK8eLOY3U6zW2aR60mXMvA97ZyYjm
	 1bijBhOdiqCa5FO7Zv80hd6jHf6TOX9b30IcSrSzRaJ6yQ+phMqEM0YbZi0bfHE6pU
	 uv1YIG0eve4xhaeRtqCt8wOiSl7Da6rVR8OeIQFtPMBUPvC/y9aBZ4cfHt14sDPtue
	 9pfx0PyXjG+7gt7SqqKMtvhzPyLhk9j6NYnmDiis27v1vRkigk17cX+5ln8k3+gLe8
	 Xt8L19QJV7YAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE48980DF9;
	Mon, 14 Dec 2026 01:23:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EE6ED25E
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 01:23:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EBBD060683
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 01:23:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xMlSSa2d56hJ for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 01:23:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2F6EB60606
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=212.227.15.18
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de
 header.a=rsa-sha256 header.s=s31663417 header.b=Dwsg3njE
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2F6EB60606
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 01:23:30 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797211408; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:aGldeGIguSqu38cdnc7RnDx2VQLD
 Jxk6ZBoSK07IroS/7Hv5abAua0r65R7LXMt7AM1WxLHPiJ6EntSrD6QE9GoJQz9oLFSMYRBaQaA
 Gsi9IwiysE2qxh9c2Qjnwos97w6nuXFvk4Hz3/JORvZgzRq1qVs43lfJN4QFEN278Cqn/Hasoxz
 lB+QEuAAGoYXybpSvKAPb6nnTcYxIuoxbG5IQ3wdDSHoIATaZG3jeeEnP1FEkz3jOhz7R1UjfXI
 eQMArv1PRstWvNbroSS37CDW/heHBDtlsv9YZ75CQ3F7yU4p2z87di2IqdaI50zM49zT6i+C8ed
 LeDGdANNPFdVRw==;
Message-Instance: m=1; h=sha256: wvppulSJbVt92s93ajyWtI4ghVBiljgQce9RLOz5+nY=:
 OegM50viu3ivA6/CfwhJK5UcHAR+ggCYsYPYwykhWDI=, sha512:
 aHD/tIn1/hAc8tAfXltioHTzui6yqY4n5R377/A+Zi86Z571AL+Np+OKHmnBmDgxoLbbwSCTaUkVYXj+gpv7gQ==:
 lqbboXd28g2uQZiNN8dUFD+y2iVqw62bmFp6wDAzbKaf4iOWFMKZSy6oYohLOKgDk/Jm9jwD50Xn5MfzTRrghg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797211408; x=1797816208; i=xypron.glpk@gmx.de;
 bh=PJCPDPFSgjsZsgGx/Hnc1dn8wuaMYUu7MzyY1dt5mrE=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=Dwsg3njEowWBHDK7sGw4EPl9CU3jbmRMU710ZittWUR6hfKd7tEbHhtviciPAgoz
 nsm78rLZdInwSXprRlWYYRCpAGU4LcB+/V/p8ekbBIOOMsqB7CVQSJkmkZdPQwxef
 dZz3w6RRu96BCKmp9t9YbEADpchbpFR/irYIks0WOGLIx9vobhy4ciSLC5k6MAaSs
 prpqr474iEvAW/a7AnO6o8x9N/Cby+tlwtEfIUZZPRn6cZavugnjoR74IVz/CTSWS
 KA/ztIMdfnQ46NOUgX9MSODqazS4QhcqHyApa6ge7lr8shY0YwJZaRk0p+Y2uBaIm
 8ziWLwocaPlRxqSe/A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M9nxn-1xX9UL10Cr-00FRvq; Mon, 14
 Dec 2026 02:23:28 +0100
Message-ID: <f447ade2-0a5f-44a6-9b5a-7dcb5d2d84ec@gmx.de>
Date: Mon, 14 Dec 2026 02:23:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH next v2] doc: uefi: Add Android GBL protocol documentation
To: Dmitrii Merkurev <dimorinny@google.com>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tom Rini <trini@konsulko.com>, Mattijs Korpershoek
 <mkorpershoek@kernel.org>, Ji Luo <ji.luo@nxp.com>,
 Ram Muthiah <rammuthiah@google.com>, Dmitrii Merkurev <didika914@gmail.com>,
 u-boot@lists.u-boot-project.org
References: <20261214001826.3159927-1-dimorinny@google.com>
Content-Language: en-US
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20261214001826.3159927-1-dimorinny@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:9UjHnu0Av9c9NB9pzzMuMT259k7yqk0cdwLJ5svNLJNoXH42DWu
 NSCmeOlSinjnJbo+7svhPhqaR15HmNsXPaaDvUJrkPAQeOO2RMgGxcnLK66e3tKHqkMk1HE
 yV6fnCI+UGx1VgNIrT36kmjbmlVw12vi65Rd0l3eeTojJAd0MrS1BA4z7k8L3B7KB6k6VC3
 cgqHIo8m7BKRGGNu4MYaw==
UI-OutboundReport: notjunk:1;M01:P0:rycu7qlaJUw=;wYJwhO+FjBgIuAJWqhkQ33/iZUv
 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
 TQcayL4FbdHYcQp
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 01:18, Dmitrii Merkurev wrote:
> Add doc/develop/uefi/gbl.rst with a short overview and the kernel-doc
> output for the Android Generic Bootloader (GBL) headers under
> include/efi_gbl/, linked from the UEFI and Android doc indexes, and
> register it under ANDROID GBL in MAINTAINERS.
>=20
> Link: https://android.googlesource.com/platform/bootable/libbootloader/+=
/refs/heads/gbl-mainline/gbl/docs/
> Signed-off-by: Dmitrii Merkurev <dimorinny@google.com>

Thank you for updating the documentation.

Acked-by: Heinrich Schuchardt <xypron.glpk@gmx.de>

> ---
> Changes in v2:
> - Drop the lib/uuid.c GUID name entries and test/lib/uuid.c unit test so
>    GUID names are added later behind each protocol's Kconfig switch.
> - Drop patch 1/2 (already applied to next as commit d0935e582480).
> - Add the upstream gbl/docs/ specification directory link and note
>    production protocol requirements (Boot Control and AVB).
>=20
> v1: https://patchwork.ozlabs.org/project/uboot/patch/20261124211914.3088=
229-3-dimorinny@google.com/
>=20
>   MAINTAINERS                |   1 +
>   doc/android/index.rst      |   3 ++
>   doc/develop/uefi/gbl.rst   | 100 +++++++++++++++++++++++++++++++++++++
>   doc/develop/uefi/index.rst |   1 +
>   4 files changed, 105 insertions(+)
>   create mode 100644 doc/develop/uefi/gbl.rst
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9fe9534d1f1..411a8c371c2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -125,6 +125,7 @@ F:	test/py/tests/test_android/test_avb.py
>   ANDROID GBL
>   M:	Dmitrii Merkurev <dimorinny@google.com>
>   S:	Maintained
> +F:	doc/develop/uefi/gbl.rst
>   F:	include/efi_gbl/
>  =20
>   ARC
> diff --git a/doc/android/index.rst b/doc/android/index.rst
> index 225d6f125a9..ac04f6944a6 100644
> --- a/doc/android/index.rst
> +++ b/doc/android/index.rst
> @@ -12,3 +12,6 @@ Android-specific doc
>      boot-image
>      fastboot-protocol
>      fastboot
> +
> +See also :doc:`../develop/uefi/gbl` for the UEFI protocols used by the =
Android
> +Generic Bootloader (GBL).
> diff --git a/doc/develop/uefi/gbl.rst b/doc/develop/uefi/gbl.rst
> new file mode 100644
> index 00000000000..40d77304df4
> --- /dev/null
> +++ b/doc/develop/uefi/gbl.rst
> @@ -0,0 +1,100 @@
> +.. SPDX-License-Identifier: GPL-2.0+
> +
> +Android Generic Bootloader (GBL) Protocols
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +Overview
> +--------
> +
> +The `Android Generic Bootloader (GBL)
> +<https://source.android.com/docs/core/architecture/bootloader/generic-b=
ootloader>`_
> +is an open-source UEFI application (``gbl.efi``) from the Android Open =
Source
> +Project (AOSP) that standardizes Android and Fuchsia boot, Android Veri=
fied
> +Boot (AVB), A/B slot selection, and Fastboot across architectures.
> +
> +``gbl.efi`` runs on top of UEFI platform firmware (such as U-Boot's UEF=
I
> +subsystem) and relies on standard UEFI Boot/Runtime Services alongside =
a set of
> +stabilized GBL-defined UEFI protocols for board- and SoC-specific opera=
tions.
> +For development builds of GBL, all custom GBL protocols are optional so
> +firmware can implement them incrementally. Production builds require th=
e Boot
> +Control and AVB protocols.
> +
> +The canonical upstream protocol specifications are maintained in AOSP u=
nder
> +`gbl/docs/
> +<https://android.googlesource.com/platform/bootable/libbootloader/+/ref=
s/heads/gbl-mainline/gbl/docs/>`_
> +(starting from `efi_integration.md
> +<https://android.googlesource.com/platform/bootable/libbootloader/+/ref=
s/heads/gbl-mainline/gbl/docs/efi_integration.md>`_).
> +
> +Protocol Summary
> +----------------
> +
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +Header                            Revision  Purpose
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +``efi_gbl/avb.h``                 1.0       Android Verified Boot board
> +                                            callbacks, lock state, roll=
back
> +                                            indices, and persistent val=
ues.
> +``efi_gbl/avf.h``                 1.0       Vendor DICE handover and
> +                                            Secretkeeper key for Androi=
d
> +                                            Virtualization Framework (A=
VF).
> +``efi_gbl/boot_control.h``        1.0       A/B slot queries and active=
-slot
> +                                            updates, one-shot boot mode=
, and OS
> +                                            load handoff.
> +``efi_gbl/boot_memory.h``         1.0       Platform boot and preloaded
> +                                            partition buffers.
> +``efi_gbl/debug.h``               1.0       Fatal error notification pr=
ior to
> +                                            system reset.
> +``efi_gbl/fastboot.h``            1.0       Vendor Fastboot variables, =
staged
> +                                            payloads, and OEM commands.
> +``efi_gbl/fastboot_transport.h``  1.0       Custom Fastboot transport c=
hannel
> +                                            (e.g. USB or serial).
> +``efi_gbl/os_configuration.h``    1.1       Android bootconfig and kern=
el
> +                                            command line fixups, device=
-tree
> +                                            and overlay selection, and =
FIT
> +                                            configuration selection.
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +
> +Common Definitions
> +------------------
> +
> +.. kernel-doc:: include/efi_gbl/common.h
> +
> +Android Verified Boot Protocol
> +------------------------------
> +
> +.. kernel-doc:: include/efi_gbl/avb.h
> +
> +Android Virtualization Framework Protocol
> +-----------------------------------------
> +
> +.. kernel-doc:: include/efi_gbl/avf.h
> +
> +Boot Control Protocol
> +---------------------
> +
> +.. kernel-doc:: include/efi_gbl/boot_control.h
> +
> +Boot Memory Protocol
> +--------------------
> +
> +.. kernel-doc:: include/efi_gbl/boot_memory.h
> +
> +Debug Protocol
> +--------------
> +
> +.. kernel-doc:: include/efi_gbl/debug.h
> +
> +Fastboot Protocol
> +-----------------
> +
> +.. kernel-doc:: include/efi_gbl/fastboot.h
> +
> +Fastboot Transport Protocol
> +---------------------------
> +
> +.. kernel-doc:: include/efi_gbl/fastboot_transport.h
> +
> +OS Configuration Protocol
> +-------------------------
> +
> +.. kernel-doc:: include/efi_gbl/os_configuration.h
> diff --git a/doc/develop/uefi/index.rst b/doc/develop/uefi/index.rst
> index e26b1fbe05c..ddee5d40877 100644
> --- a/doc/develop/uefi/index.rst
> +++ b/doc/develop/uefi/index.rst
> @@ -14,3 +14,4 @@ can be run an UEFI payload.
>      u-boot_on_efi.rst
>      iscsi.rst
>      fwu_updates.rst
> +   gbl.rst
>=20
> base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a

