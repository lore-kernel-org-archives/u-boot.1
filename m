Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B672E606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 22:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JuhYCke0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkVxNdD+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 768C16F972;
	Wed,  2 Dec 2026 22:40:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TzaoGIlfl2un; Wed,  2 Dec 2026 22:40:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 475086F8C5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796251253;
	b=J5J2MtKB4KB6Lx0zNTQtq+h/OcMzEgdMgiCtx/yL0Ki/1eiJcQCD+vqCPOJ93v3avFEv
	 dDqCFikwp66FcDdNK+1964ueEwMWzfF2Q9rUsPAii54CzaoDKQHrmw0Fre9IGI/kGliMz
	 Qp6PrM+tYU5iYX+5BuKhK1/I+kVppPwAKc+Xnj4hkZek09JJkgrT70OUPnHSO5LIttdvy
	 fhN4X/s6u+tdZjMRwTWqimNde0vKNkf/37tXtqg/xjxsDsAK6tVoPhLg3skG8oP/Qzkxi
	 H+xWh/2RSKzsMe4Hk+kAqtWa4cUBvtvOQnOrYRULBiLKN6KirNeGl+qKLXLzvonixpw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796251253;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6A8dcAAri04imMwySvzLLcom7SptPM/QSecyr5BekYo=;
	b=nQ9J4C1/dnU0j81pIfWyRK67/FMIErTq6Rt1BS3rdLkJu8HLx0B41IqcjqHymboIvB1i
	 vz6p0B4hEbCBW2aSHA3GgWbIS5ycRJctDNqUJRdylZEB+xVVvehaKdOoXE9Z+tHy5b5Wy
	 xlLSOW84TEZLnQUZql7j3DLK+yILeGRLEkSxgx3mSu2PNCZGNYVJ6Y4D9cUeDbLv1YZWx
	 kOYdc4/wRsK3QivjpXQZF/IF4gx143zos24ZaPh26eAtXsls5typDrVsw8iSRA+rt8uA4
	 qUsBE8mp/ZI9jbSDlXdsQbeWYSLqm1DBD4jIo9WsHYgndfQf/2k5Sfc1xk0Iv25VMwQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796251253;
	bh=6A8dcAAri04imMwySvzLLcom7SptPM/QSecyr5BekYo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JuhYCke0+31M4dMiU99QFlLP56SaiqfL+UyQA7Fg7yhjSLQwMD9El1P+bMIpR+xNI
	 rIJ6ztQEdaPg7C6MpDmyox60MHXiWyFjA7UrA40g/XQVe8tiyaamSd9NdCdq/R1uWP
	 DC8ogbjRbHbO6FqHjy6n0STRwKtStaT+6uKRMGRw4x/m1aZ1OIjAHWdZE6SSKL0v6t
	 qycK+46AVQGL6JeuQxScBu0nitTU77tQ75qB+48xUMbn22MzPKmep8liNMF7FoWbSH
	 6Ftmx7cumQ/2gKmE/xpnexK4OERWG6dktwpU8d3Lm6W2llvB7dNtU46L2MAZlIcdLD
	 PIh+ElaG+hgjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 475086F8C5;
	Wed,  2 Dec 2026 22:40:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6ACE639B
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:40:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 50D1886EE4
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:40:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wkl9A6Scb9Lh for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 22:40:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A07986EE3
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::a2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a2a; helo=mail-vk1-xa2a.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LkVxNdD+
Received: from mail-vk1-xa2a.google.com (mail-vk1-xa2a.google.com
 [IPv6:2607:f8b0:4864:20::a2a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1A07986EE3
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:40:48 +0000 (UTC)
Received: by mail-vk1-xa2a.google.com with SMTP id
 71dfb90a1353d-5eac7220e9cso5514681e0c.3
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 14:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796251247; x=1796856047;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6A8dcAAri04imMwySvzLLcom7SptPM/QSecyr5BekYo=;
 b=LkVxNdD+SRJD5bvDVN8Qu72e5l9ppeoAO282Izb+woeqTPDeZTILOXRRiu10kEL1fJ
 BIhjNohkZ9KM8FgP8hPWMlJlYJqbcOudlzELz0pdVERCsUurZveoA+4JhkRzw96fU6mY
 2gdcFwnAdbYTX/sGrAPyPrlk1YSpsKCRF0gpFdBuP24WBh1q4gV4zn2sFhUFjn2l6674
 bWkCe4sLfXSX9EugYHgrb0Lz9rAoOgQMHgQ1VRMDjGuADXkP1AB/qDngNjIfMnSZ9nrO
 wZnk+v2AFb9YsQFyU6nLWiptzg/uLNioWkO/wOoJFjhQWcIfz6cItcrRKwXklbyAzRSY
 BHtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796251247; x=1796856047;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6A8dcAAri04imMwySvzLLcom7SptPM/QSecyr5BekYo=;
 b=fAccJLtWWpPfkTAl3HnqtRFKlAAlzUcJ+MbvyyjqHIrNDDYn9B9fZyE9h4OUZv8lRM
 KdXGdnEbP6zFrA83OxSM6Bhqd7masPNhRDOys22spbw59nadZS4JIuqNNRCCH1PMbQKY
 yfaA95LpKkHBfPpXIYxzc+oXZU1+bkPKJdFj5tSeN8Eqck/Ja6eWEq4TuJriNw8z5L4Y
 EncdOI14XyqeffKKM2vExX0pjdEhsqqCdbmAG0SD0ZCichNEu/KRC9ZdI5i1slEQ/bev
 C/k11uIxogcvMtuhUzU1Q3CforKh0Ra0UGjdQHlw8L6X7agYfBtZ0HmpAoHo8fVm0oun
 22xA==
X-Gm-Message-State: APuU4Z+m5MVFGLjJbd4CCavYASeJN50eqKjkKKu1jTP5BB8jzBlxVk1u
 mPeIyyVkJHmQXU47mkOaD8Lv4a677VDdpjcFcqZmcZoJ3YiKxMQDO9Fbxk3AwMIg4W6nlHHi11B
 iY8HFuhUXmcDqEs4wY3em/sOjS9IJ+RM=
X-Gm-Gg: AZFdTZf3Dohxi1ueMspa+9P7yQxaX2qNnHV2bn/n2wnspK0TcHZEPsqa6X8SVjzPxu0
 /ejyFWMmvQZQxWoQe40DqyMK+McAud86YqhOaMbJHZvmsNNTHtm901tB/d3hCUKTTBSNg0lY8xQ
 DahGrOEQ/PhYDneaT/zpHnxrGgPk/ZP3O+XVslyWmMkPmfzXhUQt7oc5kRq5nc/rON0tEH5J98F
 MMtgRq4Mro3uO1K3EgP0hD6ub+AtK5WJWpBDM1iChy+9TVdN8eMwImzY63nXBPkqRPAYUw7HDBN
 tpJSXNaRfyZD3G0Pcdlv3a3lA782vgHCENimqQUMQBEnC6f904Q6addkyNqd1TL/wsegclguoxh
 8Sb+aTHFrnKg4CwYPzxkCpzld1jKtgzwMTPFUBkJStV7mP7zzu63oSx2X5q4=
X-Received: by 2002:a05:6122:7ca:b0:5ea:fae8:e69e with SMTP id
 71dfb90a1353d-5ee8aefbc08mr30115611e0c.11.1796251247446; Wed, 02 Dec 2026
 14:40:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129014817.986989-1-marouene.boubakri@oss.nxp.com>
 <20261129014817.986989-3-marouene.boubakri@oss.nxp.com>
In-Reply-To: <20261129014817.986989-3-marouene.boubakri@oss.nxp.com>
From: Raymond Mao <raymondmaoca@gmail.com>
Date: Wed, 2 Dec 2026 17:40:36 -0500
X-Gm-Features: Aa3M54rHXgwEsLpq0PzXXOhkulj_Q5mg7twi9gP0hn__aR72zznWJ8TMANHGR8Q
Message-ID: <CAMDkj5yDJZ4FwtKqwm1=E1q5hpgzavHw77utrMb5tjWAdaUf0g@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] doc: board: add OpenHW Group CVA6 APU on Digilent
 Genesys 2
To: marouene.boubakri@oss.nxp.com
Cc: u-boot@lists.u-boot-project.org, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>,
 Yao Zi <me@ziyao.cc>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maro,

On Sat, Nov 28, 2026 at 8:34=E2=80=AFPM <marouene.boubakri@oss.nxp.com> wro=
te:
>
> From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
>
> Describe the two boot flows, the memory layout, how to build U-Boot for
> the cv64a6 and cv32a6 configurations and how to prepare the SD card.
>
> Signed-off-by: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
> ---
>
> Notes:
>     Changes in v3:
>     - Booting section: replace the example log by one captured on the boa=
rd,
>       which boots Linux through standard boot and extlinux instead of
>       stopping at the U-Boot prompt, and document that OpenSBI does not
>       print its banner by default
>
>     Changes in v2:
>     - None
>
>  doc/board/index.rst                     |   1 +
>  doc/board/openhwgroup/cva6_genesys2.rst | 179 ++++++++++++++++++++++++
>  doc/board/openhwgroup/index.rst         |   9 ++
>  3 files changed, 189 insertions(+)
>  create mode 100644 doc/board/openhwgroup/cva6_genesys2.rst
>  create mode 100644 doc/board/openhwgroup/index.rst
>
> diff --git a/doc/board/index.rst b/doc/board/index.rst
> index cc1d181a8e1..e307ce53a64 100644
> --- a/doc/board/index.rst
> +++ b/doc/board/index.rst
> @@ -45,6 +45,7 @@ Board-specific doc
>     motorola/index
>     nvidia/index
>     nxp/index
> +   openhwgroup/index
>     openpiton/index
>     ouya/index
>     pegatron/index
> diff --git a/doc/board/openhwgroup/cva6_genesys2.rst b/doc/board/openhwgr=
oup/cva6_genesys2.rst
> new file mode 100644
> index 00000000000..bbea96f10d3
> --- /dev/null
> +++ b/doc/board/openhwgroup/cva6_genesys2.rst
> @@ -0,0 +1,179 @@
> +.. SPDX-License-Identifier: GPL-2.0+
> +
> +CVA6 APU on Digilent Genesys 2
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +
> +CVA6 is an application class RISC-V core maintained by the OpenHW Group.=
 The
> +CVA6 APU is the FPGA SoC built around it in the CVA6 repository
> +(https://github.com/openhwgroup/cva6, ``corev_apu/fpga``). It targets th=
e
> +Digilent Genesys 2 board and provides a CLINT, a PLIC, a 16550 UART, a X=
ilinx
> +SPI controller connected to the SD card slot, a Xilinx GPIO block drivin=
g the
> +LEDs and a lowRISC Ethernet controller.
> +
> +Two configurations of the core are supported:
> +
> +* ``cv64a6``: 64-bit core, ``rv64imafdc``, Sv39 MMU, 1 GiB of DDR3
> +* ``cv32a6``: 32-bit core, ``rv32ima``, Sv32 MMU, 128 MiB of DDR3
> +
> +Boot flow
> +---------
> +
> +The boot ROM of the CVA6 APU parses the GPT of the SD card, copies the f=
irst
> +partition to DRAM at 0x80000000 and jumps to it. Two boot flows are
> +supported from there, selected by the defconfig.
> +
> +With the ``*_spl_defconfig`` variants, the first partition holds the U-B=
oot
> +SPL::
> +
> +    Boot ROM -> U-Boot SPL (M-mode) -> OpenSBI (fw_dynamic) -> U-Boot (S=
-mode) -> Linux
> +
> +The SPL loads ``u-boot.itb`` from the FAT file system on the second part=
ition
> +of the SD card. This FIT image is generated by binman and contains OpenS=
BI
> +``fw_dynamic``, U-Boot proper and the device tree. The SPL runs OpenSBI,
> +which in turn starts U-Boot proper in S-mode with the device tree taken
> +from the FIT.
> +
> +Memory layout::
> +
> +    0x80000000  U-Boot SPL
> +    0x80100000  OpenSBI fw_dynamic
> +    0x80400000  U-Boot proper
> +    0x81000000  SPL BSS and malloc pool
> +
> +With the plain ``*_defconfig`` variants, the first partition holds OpenS=
BI
> +``fw_payload`` with U-Boot proper embedded as its payload::
> +
> +    Boot ROM -> OpenSBI (fw_payload) -> U-Boot (S-mode) -> Linux
> +
> +U-Boot is then entered at 0x80200000 (cv64a6) or 0x80400000 (cv32a6) and
> +uses the device tree handed over by OpenSBI, which is the one the boot R=
OM
> +provides.
> +
> +Building
> +--------
> +
> +SPL variant
> +~~~~~~~~~~~
> +
> +Build OpenSBI for the generic platform first and point ``OPENSBI`` at th=
e
> +resulting ``fw_dynamic.bin``:
> +
> +.. code-block:: bash
> +
> +    cd <opensbi>
> +    make CROSS_COMPILE=3Driscv64-linux-gnu- PLATFORM=3Dgeneric
> +    export OPENSBI=3D<opensbi>/build/platform/generic/firmware/fw_dynami=
c.bin
> +
> +Then build U-Boot for the 64-bit core:
> +
> +.. code-block:: bash
> +
> +    make openhwgroup_cv64a6_genesys2_spl_defconfig
> +    make CROSS_COMPILE=3Driscv64-linux-gnu-
> +
> +or for the 32-bit core, with a 32-bit OpenSBI build:

Could you please add the build command for RV32 fw_dynamic.bin (just
like above one for RV64)?

With this change, Reviewed-by: Raymond Mao <raymondmaoca@gmail.com>

Regards,
Raymond

> +
> +.. code-block:: bash
> +
> +    make openhwgroup_cv32a6_genesys2_spl_defconfig
> +    make CROSS_COMPILE=3Driscv32-linux-gnu-
> +
> +This produces ``spl/u-boot-spl.bin`` and ``u-boot.itb``.
> +
> +OpenSBI payload variant
> +~~~~~~~~~~~~~~~~~~~~~~~
> +
> +Build U-Boot proper alone:
> +
> +.. code-block:: bash
> +
> +    make openhwgroup_cv64a6_genesys2_defconfig
> +    make CROSS_COMPILE=3Driscv64-linux-gnu-
> +
> +or ``openhwgroup_cv32a6_genesys2_defconfig`` with a 32-bit toolchain. Th=
en
> +build OpenSBI ``fw_payload`` with ``u-boot.bin`` as the payload:
> +
> +.. code-block:: bash
> +
> +    cd <opensbi>
> +    make CROSS_COMPILE=3Driscv64-linux-gnu- PLATFORM=3Dgeneric \
> +        FW_PAYLOAD_PATH=3D<u-boot>/u-boot.bin
> +
> +The default payload offsets (0x200000 for RV64, 0x400000 for RV32) match
> +``CONFIG_TEXT_BASE`` of the two defconfigs. The resulting
> +``fw_payload.bin`` is written to the first partition instead of the SPL.
> +
> +Flashing
> +--------
> +
> +Create a GPT partition table on the SD card with:
> +
> +1. a raw partition starting at 1 MiB holding ``spl/u-boot-spl.bin``, or
> +   OpenSBI ``fw_payload.bin`` with the U-Boot payload
> +2. a FAT partition holding ``u-boot.itb`` (SPL variant only), the kernel
> +   image, the device tree and an ``extlinux/extlinux.conf`` for the stan=
dard
> +   boot flow
> +3. the root file system
> +
> +For example:
> +
> +.. code-block:: bash
> +
> +    sgdisk --clear \
> +        --new=3D1:2048:4095 --change-name=3D1:spl \
> +        --new=3D2:4096:69631 --typecode=3D2:0700 --change-name=3D2:boot =
\
> +        --new=3D3:69632:0 --typecode=3D3:8300 --change-name=3D3:rootfs \
> +        /dev/sdX
> +    dd if=3Dspl/u-boot-spl.bin of=3D/dev/sdX1
> +    mkfs.vfat /dev/sdX2
> +    mount /dev/sdX2 /mnt
> +    cp u-boot.itb Image cv64a6-genesys2.dtb /mnt
> +    mkdir -p /mnt/extlinux
> +
> +With the following ``/mnt/extlinux/extlinux.conf``::
> +
> +    label linux
> +        kernel /Image
> +        fdt /cv64a6-genesys2.dtb
> +        append root=3D/dev/mmcblk0p3 rootwait console=3DttyS0,115200
> +
> +Booting
> +-------
> +
> +Connect to the Genesys 2 UART at 115200 baud and power on the board. The=
 SPL
> +loads ``u-boot.itb`` and runs OpenSBI, which does not print its banner
> +unless ``CONFIG_SPL_OPENSBI_SCRATCH_OPTIONS`` is changed. U-Boot proper =
then
> +runs the default boot command, ``bootflow scan``: standard boot finds
> +``extlinux/extlinux.conf`` on the FAT partition and boots Linux::
> +
> +    U-Boot SPL 2026.10 (Nov 29 2026 - 01:00:51 +0100)
> +    Trying to boot from MMC1
> +
> +
> +    U-Boot 2026.10 (Nov 29 2026 - 01:00:51 +0100)
> +
> +    CPU:   openhwgroup,cv64a6
> +    Model: OpenHW Group CVA6 cv64a6 on Digilent Genesys 2
> +    DRAM:  1 GiB
> +    Core:  19 devices, 13 uclasses, devicetree: separate
> +    MMC:   spi@20000000:mmc@0: 0
> +    Loading Environment from nowhere... OK
> +    In:    serial@10000000
> +    Out:   serial@10000000
> +    Err:   serial@10000000
> +    Net:   No ethernet found.
> +    Hit any key to stop autoboot: 0
> +    Cannot persist EFI variables without system partition
> +    ** Booting bootflow '<NULL>' with efi_mgr
> +    Loading Boot0000 'mmc 0' failed
> +    EFI boot manager: Cannot load any image
> +    Boot failed (err=3D-14)
> +    ** Booting bootflow 'mmc@0.bootdev.part_2' with extlinux
> +    1:      linux
> +    Retrieving file: /Image
> +    ...
> +    Starting kernel ...
> +
> +The EFI boot manager is tried first and fails, which is expected as the =
SD
> +card holds no EFI application. The kernel image is then read over SPI, w=
hich
> +takes some time during which nothing is printed.
> diff --git a/doc/board/openhwgroup/index.rst b/doc/board/openhwgroup/inde=
x.rst
> new file mode 100644
> index 00000000000..fe70360e1df
> --- /dev/null
> +++ b/doc/board/openhwgroup/index.rst
> @@ -0,0 +1,9 @@
> +.. SPDX-License-Identifier: GPL-2.0+
> +
> +OpenHW Group
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +.. toctree::
> +   :maxdepth: 2
> +
> +   cva6_genesys2
> --
> 2.43.0
>
