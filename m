Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD866606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 19:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wBgXpdxv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlPlS7w/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A30A140DFF;
	Fri,  4 Dec 2026 19:37:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PnE8cMHVQ1Cl; Fri,  4 Dec 2026 19:36:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 403BA40D91
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796413019;
	b=a4tH1hutFQfKV28ATVohgtvlQPpiluIMLVSP3+D+LUMjaecc2ntlfkkds6xLS3GihGu4
	 LiHsik70Q/zXFNuS6V6VjySxj1LQou65uQZCTZlyJD6k5cKPfGD5SsGF/NvecwsgsbOMl
	 wfCj8vRov/pbj4dnEHZvfKTobLs/WO52nqKAE+/cBD686vpw0s05oNm1PH04vlV43V7qg
	 T6B6ZpB7AGnqFf6bBuJJ67rkYnyQRv9v89BMwkqX/xyUcHSiPG8hK9Fs+j1uWlDYdRKER
	 jA7PJupJIrhN+Rjatd9vlvL7TnSYlx+Xt8vgQ1BC/X5mLne7cCQhqOGT/OczhuMhueA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796413019;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1Rez2WMLwiVGXpHlSk+vosozbqf3bUeWsKiEmeJydVE=;
	b=RHw943vnWgOav8NNLeJjUEnSnpYTHrT6Q+SE9iuCWzf7rIMKRsQYlFBJJnEZAevvRgVM
	 yU3EP/9AQq/KifQfh06slypahY26eXNvNbk02v+YTMLbzggP5B4jGY6E2HQYP3XIFTo0Z
	 v/BurM/kVle+2tLt5amBgC1nhFTP/0eVSVhYWf7pBURtO4Fd+7qD25qIKES+2EAEwNOdU
	 Mq7QZMUVVIbYOIKwrcNhQYx7o+EU3RGYOpek/htl6y3ny2IhxQQeoLpgL/W2NlJ2mAgqZ
	 gXQnAGKa4h8owTD5lilAeuGaEkttuYktr5ON0+3NyPK4tRUO/+hUFV/rV+mw0Fsj9mA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796413019;
	bh=1Rez2WMLwiVGXpHlSk+vosozbqf3bUeWsKiEmeJydVE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wBgXpdxv3CMn0NuylSX8Tjm0KD6rFmOWE+JpUBaWDYfbpIuUd3/Mrk+OxeWHJfF7X
	 v9A1Zi2z4vCBlw6cK4GFv066i6gjYH7DUPcIx+p1ZyogK2nqyBA1zgUo7ifs+8XRt4
	 2/X+1Lx4T/W2gr0Csob0NXNKFBu3bX08wkNRRDompGRtRNe3vJ56PmsrvrRhbxKLnS
	 escglOkgqOMzSXoscaI0Dm6Oj7maminNers2uRLJhqKTkjCwQcpwbAeNHBQXsvWgLs
	 Bt7h2oV1dEt7GTjvcN9feLgh6AlcEbYhSMpW+RcV8nuDV4iyauMHJ//gCMxcmwNtZQ
	 0+RQDuijjoqtw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 403BA40D91;
	Fri,  4 Dec 2026 19:36:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E4B82C7
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:36:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7016F607BE
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:36:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WvusBhBQBIqP for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 19:36:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7C2EF60791
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::a2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a2f; helo=mail-vk1-xa2f.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=rlPlS7w/
Received: from mail-vk1-xa2f.google.com (mail-vk1-xa2f.google.com
 [IPv6:2607:f8b0:4864:20::a2f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7C2EF60791
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:36:56 +0000 (UTC)
Received: by mail-vk1-xa2f.google.com with SMTP id
 71dfb90a1353d-5eae1276409so455155e0c.3
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 11:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796413015; x=1797017815;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1Rez2WMLwiVGXpHlSk+vosozbqf3bUeWsKiEmeJydVE=;
 b=rlPlS7w/4WXnqWSOriMW79NrpcEQ4GVUK24EWo3+tiHSgcJQ3AM+YwJPu+d0Lw4wtF
 iAZ/CXOh0SqELALLaufWoxzuNX1Gh35cKCxFN1lQhz7o+lvM9NU7uIFUetObQ/cF5SsU
 ZIwn7h6REFCSEC0YBWek2wfuLlAz/uv1ZqXzrQo5KkO0dfWMPSWl7EQfmVdYwTuilwsK
 Q1zosxn7FhFHxUG+fhD5rooUda08KfL5CSBFmNJ1I9HMc5Tzex0iEKtypsP1VwnmnfNF
 C6z0KOEaUIR29bgPYxPwknJnyjb4CJ5p9evhDWWRI0dT6HkkwllEkHXyX44Esi+tr1vU
 lvzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796413015; x=1797017815;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1Rez2WMLwiVGXpHlSk+vosozbqf3bUeWsKiEmeJydVE=;
 b=XTDhzO6UxfTF+jo/0QkeNMFIa7T7TPdZ5BL4PcpXe9gIeyl+JQHavhfzPqZHnvjhi1
 Vr6F/tVMoW9V21HL9Oe24dB9rzUS01vgR+KVO23pGWokdsvZ9jVgjcXazIK47ae+VjdP
 ZFO5K0Tw7aZ+hG/NaZqZKJ/VRaSPfBxrTazWciwKhDX162bMKwZN6vuCNNjTY3kz30IM
 j3SPn7qXBO/0Q99JTubTvatzONi4aRMs8/YY1D9nu/4rsNrXWAmW2E0/fHaQymFoY6+h
 JuPgTiP8GWJp+Uu324WArnVuNdxtt1VdOesyny50FnCVwFPBYhK8qI5rT+vINsEiQVev
 KbzQ==
X-Gm-Message-State: APuU4Z8TLC4Gupf0Z0fdZviRCOWjHatfcSkTrK6Q/w+Gep4dfAoccS4D
 74WFBNM9tiEf8nYQcAY51xsoY+Bhc6nvuVP1R9cWD0drZN+5E6PdjksDBJNsQJOtsqEZEzOP0Dh
 bDRjUyAvVXtdsGQWQlTrEcpdAejBxV+YYyahELY4=
X-Gm-Gg: AZFdTZfcbEJM8MajT4yjrmUHRN/qxOJGix86fdQEH0D7JNANIZUjKp7KIqirhicoL8e
 VwG6z0E3ZIcOeS39lZ2u6QxtfWMET3Yk8OwNpLDneyxr46P0NqfZYkBQo5T5sgrj2lmzAF6iy4R
 woF7PzOeGKsmwPZGFizm9CqXxJP5DXMInmUOn5B0muK+GJG10wlQBYXgU7wknEsm87bWj64UKwl
 9uQ+B8FHeVTSPzjcTAiOaJiXdULEiQvI+hA5vMuNlnTHKaC/nwobiAnxPRKEymCnrUriQ5dVi3V
 r7KO9SQ8grrPKUf5rHaoGTifZzrqGd4sDNykDoZsM940iGlrmVDgiSkQrtULgpdtNnPz7Cdqsmt
 NRoIP8VSE3ZMz6ScBz6toyEptDZtgzLjSwTnzvBo=
X-Received: by 2002:a05:6122:1348:b0:5f0:1a6d:df5c with SMTP id
 71dfb90a1353d-5f01cdfab1amr2971962e0c.1.1796413014818; Fri, 04 Dec 2026
 11:36:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204161628.1007595-1-marouene.boubakri@oss.nxp.com>
 <20261204161628.1007595-2-marouene.boubakri@oss.nxp.com>
In-Reply-To: <20261204161628.1007595-2-marouene.boubakri@oss.nxp.com>
From: Raymond Mao <raymondmaoca@gmail.com>
Date: Fri, 4 Dec 2026 14:36:42 -0500
X-Gm-Features: Aa3M54psvTg-8uq3utzql-3tNPf1xbjsVcB-6pLZHN02s-lvNTu-qAXVyTzvCPs
Message-ID: <CAMDkj5wqc=y+RgY6ZE9pe1aGfa67oWkd26UhPMx_1dNj0yYxCA@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] riscv: add OpenHW Group CVA6 APU on Digilent
 Genesys 2 board support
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maro,

On Fri, Dec 4, 2026 at 11:02=E2=80=AFAM <marouene.boubakri@oss.nxp.com> wro=
te:
>
> From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
>
> The CVA6 APU is the FPGA SoC built around the OpenHW Group CVA6 core in
> the CVA6 repository (corev_apu/fpga, release v5.3.0). It targets the
> Digilent Genesys 2 board and provides a CLINT, a PLIC, a 16550 UART, a
> Xilinx SPI controller connected to the SD card slot, a Xilinx GPIO
> block for the LEDs and a lowRISC Ethernet controller.
>
> Describe the SoC in cva6-genesys2.dtsi, shared by the two configurations
> of the core that the FPGA platform builds, and add a board device tree
> for each of them:
>
>   - cv64a6: rv64imafdc with the B, Zcb, Zicond and Zkn extensions,
>     Sv39, 1 GiB of DDR3
>   - cv32a6: rv32ima, Sv32, 128 MiB of DDR3
>
> The ISA extensions follow the core configurations of CVA6 v5.3.0 and
> match the Linux device trees for the board.
>
> The root compatible string "eth,ariane-bare-dev" and the "riscv,clint0"
> and "riscv,plic0" fallbacks are the ones the OpenSBI generic platform
> matches to recognize this SoC, so they are kept behind the compatible
> strings used by the Linux device trees for the board.
>
> Add the CVA6 CPU support in arch/riscv/cpu/cva6: the core has 16-byte
> cache lines, the DDR controller is set up by the FPGA design and the
> memory layout comes from the device tree. Add the board support and two
> defconfigs for each core, following the pattern of the QEMU and
> OpenPiton boards.
>
> The boot ROM parses the GPT of the SD card, copies the first partition
> to 0x80000000 and jumps to it.
>
> The *_spl_defconfig variants put the U-Boot SPL there and follow the
> standard RISC-V boot flow:
>
>   Boot ROM -> U-Boot SPL (M-mode) -> OpenSBI -> U-Boot (S-mode)
>
> The SPL loads u-boot.itb from the FAT file system on the second
> partition. The FIT image is generated by binman from
> cva6-genesys2-u-boot.dtsi and carries OpenSBI fw_dynamic (0x80100000),
> U-Boot proper (0x80400000) and the device tree. The SPL BSS and malloc
> pool live at 0x81000000, out of the way of the images loaded from the
> FIT. The CVA6 is single hart, so SMP support is disabled in the SPL.
>
> The plain *_defconfig variants build U-Boot proper alone, to be embedded
> in OpenSBI fw_payload placed in the first partition. U-Boot then runs
> from 0x80200000 (cv64a6) or 0x80400000 (cv32a6) and takes the device
> tree handed over by OpenSBI.
>
> Signed-off-by: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
> ---
>
> Notes:
>     Changes in v4:
>     - Rebase on u-boot/next
>     - Drop riscv,max-priority from the PLIC node: nothing reads it in
>       U-Boot or OpenSBI and the Linux device tree does not have it (Raymo=
nd)
>     - Drop the board_fit_config_name_match() override, so that the common
>       code selects the default configuration of the FIT (Raymond)
>     - Drop CMD_BOOTZ from the cv32a6 defconfigs, bootz_setup() is not
>       implemented for RISC-V (Raymond)
>

Thanks for the changes. It looks good to me. Please apply
'Reviewed-by: Raymond Mao <raymondmaoca@gmail.com>'.
Now I hand this over to the gatekeeper reviewers of RISC-V arch.

Thanks and regards,
Raymond

>     Changes in v3:
>     - Rebase on u-boot/next
>     - Enable BOOTSTD_DEFAULTS in the four defconfigs. v2 defined no defau=
lt
>       boot command, so U-Boot proper stopped at its prompt; it now runs
>       "bootflow scan" and boots through extlinux by itself
>
>     Changes in v2:
>     - Rebase on u-boot/next
>     - Sync the device trees with v2 of the Linux series: version the boar=
d
>       compatibles after the CVA6 release the bitstream is built from
>       (openhwgroup,cv{32,64}a6-genesys2-v5.3.0, openhwgroup,cva6-apu-v5.3=
.0),
>       replace clock-frequency in the cpu node by a clocks property and
>       document that the 50 MHz clock is the output of an MMCM without a
>       register interface
>
>  arch/riscv/Kconfig                            |   5 +
>  arch/riscv/cpu/cva6/Kconfig                   |  21 +++
>  arch/riscv/cpu/cva6/Makefile                  |   5 +
>  arch/riscv/cpu/cva6/dram.c                    |  20 +++
>  arch/riscv/dts/Makefile                       |   1 +
>  arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi    |   6 +
>  arch/riscv/dts/cv32a6-genesys2.dts            |  30 ++++
>  arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi    |   6 +
>  arch/riscv/dts/cv64a6-genesys2.dts            |  32 ++++
>  arch/riscv/dts/cva6-genesys2-u-boot.dtsi      |  47 +++++
>  arch/riscv/dts/cva6-genesys2.dtsi             | 168 ++++++++++++++++++
>  board/openhwgroup/cva6_genesys2/Kconfig       |  60 +++++++
>  board/openhwgroup/cva6_genesys2/MAINTAINERS   |  12 ++
>  board/openhwgroup/cva6_genesys2/Makefile      |   5 +
>  .../openhwgroup/cva6_genesys2/cva6_genesys2.c |  16 ++
>  configs/openhwgroup_cv32a6_genesys2_defconfig |  18 ++
>  .../openhwgroup_cv32a6_genesys2_spl_defconfig |  24 +++
>  configs/openhwgroup_cv64a6_genesys2_defconfig |  17 ++
>  .../openhwgroup_cv64a6_genesys2_spl_defconfig |  23 +++
>  include/configs/openhwgroup_cva6_genesys2.h   |  25 +++
>  20 files changed, 541 insertions(+)
>  create mode 100644 arch/riscv/cpu/cva6/Kconfig
>  create mode 100644 arch/riscv/cpu/cva6/Makefile
>  create mode 100644 arch/riscv/cpu/cva6/dram.c
>  create mode 100644 arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi
>  create mode 100644 arch/riscv/dts/cv32a6-genesys2.dts
>  create mode 100644 arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi
>  create mode 100644 arch/riscv/dts/cv64a6-genesys2.dts
>  create mode 100644 arch/riscv/dts/cva6-genesys2-u-boot.dtsi
>  create mode 100644 arch/riscv/dts/cva6-genesys2.dtsi
>  create mode 100644 board/openhwgroup/cva6_genesys2/Kconfig
>  create mode 100644 board/openhwgroup/cva6_genesys2/MAINTAINERS
>  create mode 100644 board/openhwgroup/cva6_genesys2/Makefile
>  create mode 100644 board/openhwgroup/cva6_genesys2/cva6_genesys2.c
>  create mode 100644 configs/openhwgroup_cv32a6_genesys2_defconfig
>  create mode 100644 configs/openhwgroup_cv32a6_genesys2_spl_defconfig
>  create mode 100644 configs/openhwgroup_cv64a6_genesys2_defconfig
>  create mode 100644 configs/openhwgroup_cv64a6_genesys2_spl_defconfig
>  create mode 100644 include/configs/openhwgroup_cva6_genesys2.h
>
> diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
> index 386241efd4a..adba603c8d1 100644
> --- a/arch/riscv/Kconfig
> +++ b/arch/riscv/Kconfig
> @@ -32,6 +32,9 @@ config TARGET_MILKV_DUO
>  config TARGET_MILKV_DUO_256M
>         bool "Support Milk-V Duo 256M Board"
>
> +config TARGET_OPENHWGROUP_CVA6_GENESYS2
> +       bool "Support OpenHW Group CVA6 APU on Digilent Genesys 2"
> +
>  config TARGET_OPENPITON_RISCV64
>         bool "Support RISC-V cores on OpenPiton SoC"
>
> @@ -119,6 +122,7 @@ source "board/beagle/beaglev_fire/Kconfig"
>  source "board/canaan/k230_canmv/Kconfig"
>  source "board/emulation/qemu-riscv/Kconfig"
>  source "board/microchip/mpfs_generic/Kconfig"
> +source "board/openhwgroup/cva6_genesys2/Kconfig"
>  source "board/openpiton/riscv64/Kconfig"
>  source "board/sifive/unleashed/Kconfig"
>  source "board/sifive/unmatched/Kconfig"
> @@ -135,6 +139,7 @@ source "board/xilinx/mbv/Kconfig"
>  # platform-specific options below
>  source "arch/riscv/cpu/andes/Kconfig"
>  source "arch/riscv/cpu/cv1800b/Kconfig"
> +source "arch/riscv/cpu/cva6/Kconfig"
>  source "arch/riscv/cpu/fu540/Kconfig"
>  source "arch/riscv/cpu/fu740/Kconfig"
>  source "arch/riscv/cpu/ast2700/Kconfig"
> diff --git a/arch/riscv/cpu/cva6/Kconfig b/arch/riscv/cpu/cva6/Kconfig
> new file mode 100644
> index 00000000000..0a999a55f40
> --- /dev/null
> +++ b/arch/riscv/cpu/cva6/Kconfig
> @@ -0,0 +1,21 @@
> +# SPDX-License-Identifier: GPL-2.0+
> +#
> +# Copyright 2026 NXP
> +
> +config OPENHWGROUP_CVA6
> +       bool
> +       select ARCH_EARLY_INIT_R
> +       select BINMAN if SPL
> +       select SYS_CACHE_SHIFT_4
> +       imply CPU
> +       imply CPU_RISCV
> +       imply RISCV_TIMER if (RISCV_SMODE || SPL_RISCV_SMODE)
> +       imply SPL_RISCV_ACLINT if SPL_RISCV_MMODE
> +       imply CMD_CPU
> +       imply SPL_CPU
> +       imply SPL_OPENSBI
> +       imply SPL_LOAD_FIT
> +       help
> +         OpenHW Group CVA6 application class RISC-V core, as integrated =
in
> +         the CVA6 APU FPGA platform. The instruction and data caches use
> +         128-bit (16-byte) lines.
> diff --git a/arch/riscv/cpu/cva6/Makefile b/arch/riscv/cpu/cva6/Makefile
> new file mode 100644
> index 00000000000..745306276ba
> --- /dev/null
> +++ b/arch/riscv/cpu/cva6/Makefile
> @@ -0,0 +1,5 @@
> +# SPDX-License-Identifier: GPL-2.0+
> +#
> +# Copyright 2026 NXP
> +
> +obj-y +=3D dram.o
> diff --git a/arch/riscv/cpu/cva6/dram.c b/arch/riscv/cpu/cva6/dram.c
> new file mode 100644
> index 00000000000..8a0bc132cc0
> --- /dev/null
> +++ b/arch/riscv/cpu/cva6/dram.c
> @@ -0,0 +1,20 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright 2026 NXP
> + *
> + * The DDR controller of the CVA6 APU is set up by the FPGA design, the
> + * memory layout is taken from the device tree.
> + */
> +
> +#include <fdtdec.h>
> +#include <init.h>
> +
> +int dram_init(void)
> +{
> +       return fdtdec_setup_mem_size_base();
> +}
> +
> +int dram_init_banksize(void)
> +{
> +       return fdtdec_setup_memory_banksize();
> +}
> diff --git a/arch/riscv/dts/Makefile b/arch/riscv/dts/Makefile
> index c588ce546bf..92801cc2bd1 100644
> --- a/arch/riscv/dts/Makefile
> +++ b/arch/riscv/dts/Makefile
> @@ -5,6 +5,7 @@ dtb-$(CONFIG_TARGET_ANDES_VOYAGER) +=3D qilai-voyager.dtb
>  dtb-$(CONFIG_TARGET_K230_CANMV) +=3D k230-canmv.dtb
>  dtb-$(CONFIG_TARGET_MICROCHIP_ICICLE) +=3D mpfs-icicle-kit.dtb
>  dtb-$(CONFIG_TARGET_QEMU_VIRT) +=3D qemu-virt32.dtb qemu-virt64.dtb
> +dtb-$(CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2) +=3D cv32a6-genesys2.dtb =
cv64a6-genesys2.dtb
>  dtb-$(CONFIG_TARGET_OPENPITON_RISCV64) +=3D openpiton-riscv64.dtb
>  dtb-$(CONFIG_TARGET_SIPEED_MAIX) +=3D k210-maix-bit.dtb
>  dtb-$(CONFIG_TARGET_XILINX_MBV) +=3D xilinx-mbv32.dtb
> diff --git a/arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi b/arch/riscv/dts/=
cv32a6-genesys2-u-boot.dtsi
> new file mode 100644
> index 00000000000..0ec9ec3c8a1
> --- /dev/null
> +++ b/arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi
> @@ -0,0 +1,6 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
> +/*
> + * Copyright 2026 NXP
> + */
> +
> +#include "cva6-genesys2-u-boot.dtsi"
> diff --git a/arch/riscv/dts/cv32a6-genesys2.dts b/arch/riscv/dts/cv32a6-g=
enesys2.dts
> new file mode 100644
> index 00000000000..3f6e80bd1d4
> --- /dev/null
> +++ b/arch/riscv/dts/cv32a6-genesys2.dts
> @@ -0,0 +1,30 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
> +/*
> + * Copyright 2026 NXP
> + *
> + * OpenHW Group CVA6 APU, 32-bit core (cv32a6), on the Digilent Genesys =
2.
> + */
> +
> +/dts-v1/;
> +
> +#include "cva6-genesys2.dtsi"
> +
> +/ {
> +       model =3D "OpenHW Group CVA6 cv32a6 on Digilent Genesys 2";
> +       compatible =3D "openhwgroup,cv32a6-genesys2-v5.3.0",
> +                    "openhwgroup,cva6-apu-v5.3.0", "eth,ariane-bare-dev"=
;
> +
> +       memory@80000000 {
> +               device_type =3D "memory";
> +               /* 128 MiB of DDR3, as configured for this core by the FP=
GA build */
> +               reg =3D <0x0 0x80000000 0x0 0x8000000>;
> +       };
> +};
> +
> +&cpu0 {
> +       compatible =3D "openhwgroup,cv32a6", "riscv";
> +       riscv,isa-base =3D "rv32i";
> +       riscv,isa-extensions =3D "i", "m", "a", "zicntr", "zicsr", "zifen=
cei",
> +                              "zihpm";
> +       mmu-type =3D "riscv,sv32";
> +};
> diff --git a/arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi b/arch/riscv/dts/=
cv64a6-genesys2-u-boot.dtsi
> new file mode 100644
> index 00000000000..0ec9ec3c8a1
> --- /dev/null
> +++ b/arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi
> @@ -0,0 +1,6 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
> +/*
> + * Copyright 2026 NXP
> + */
> +
> +#include "cva6-genesys2-u-boot.dtsi"
> diff --git a/arch/riscv/dts/cv64a6-genesys2.dts b/arch/riscv/dts/cv64a6-g=
enesys2.dts
> new file mode 100644
> index 00000000000..d2a534274fd
> --- /dev/null
> +++ b/arch/riscv/dts/cv64a6-genesys2.dts
> @@ -0,0 +1,32 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
> +/*
> + * Copyright 2026 NXP
> + *
> + * OpenHW Group CVA6 APU, 64-bit core (cv64a6), on the Digilent Genesys =
2.
> + */
> +
> +/dts-v1/;
> +
> +#include "cva6-genesys2.dtsi"
> +
> +/ {
> +       model =3D "OpenHW Group CVA6 cv64a6 on Digilent Genesys 2";
> +       compatible =3D "openhwgroup,cv64a6-genesys2-v5.3.0",
> +                    "openhwgroup,cva6-apu-v5.3.0", "eth,ariane-bare-dev"=
;
> +
> +       memory@80000000 {
> +               device_type =3D "memory";
> +               /* 1 GiB of DDR3, as configured for this core by the FPGA=
 build */
> +               reg =3D <0x0 0x80000000 0x0 0x40000000>;
> +       };
> +};
> +
> +&cpu0 {
> +       compatible =3D "openhwgroup,cv64a6", "riscv";
> +       riscv,isa-base =3D "rv64i";
> +       riscv,isa-extensions =3D "i", "m", "a", "f", "d", "c", "b", "zba"=
,
> +                              "zbb", "zbc", "zbkb", "zbkc", "zbkx", "zbs=
",
> +                              "zca", "zcb", "zcd", "zicntr", "zicond", "=
zicsr",
> +                              "zifencei", "zihpm", "zknd", "zkne", "zknh=
";
> +       mmu-type =3D "riscv,sv39";
> +};
> diff --git a/arch/riscv/dts/cva6-genesys2-u-boot.dtsi b/arch/riscv/dts/cv=
a6-genesys2-u-boot.dtsi
> new file mode 100644
> index 00000000000..be2f1226c2d
> --- /dev/null
> +++ b/arch/riscv/dts/cva6-genesys2-u-boot.dtsi
> @@ -0,0 +1,47 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
> +/*
> + * Copyright 2026 NXP
> + *
> + * U-Boot specific additions for the CVA6 APU on the Digilent Genesys 2:
> + * the nodes needed by the SPL and the binman description of u-boot.itb.
> + */
> +
> +#include <config.h>
> +
> +#ifdef CONFIG_SPL
> +#include "binman.dtsi"
> +#endif
> +
> +/ {
> +       cpus {
> +               bootph-all;
> +
> +               cpu0: cpu@0 {
> +                       bootph-all;
> +               };
> +       };
> +
> +       memory@80000000 {
> +               bootph-all;
> +       };
> +
> +       soc {
> +               bootph-all;
> +       };
> +};
> +
> +&clint {
> +       bootph-all;
> +};
> +
> +&uart0 {
> +       bootph-all;
> +};
> +
> +&spi0 {
> +       bootph-all;
> +};
> +
> +&mmc0 {
> +       bootph-all;
> +};
> diff --git a/arch/riscv/dts/cva6-genesys2.dtsi b/arch/riscv/dts/cva6-gene=
sys2.dtsi
> new file mode 100644
> index 00000000000..10b924bc48c
> --- /dev/null
> +++ b/arch/riscv/dts/cva6-genesys2.dtsi
> @@ -0,0 +1,168 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
> +/*
> + * Copyright 2026 NXP
> + *
> + * OpenHW Group CVA6 APU on the Digilent Genesys 2 FPGA board.
> + *
> + * The SoC description is shared between the 32-bit (cv32a6) and the
> + * 64-bit (cv64a6) configurations of the CVA6 core. The core specific
> + * properties and the memory size are set in the board .dts files.
> + *
> + * The root compatible string "eth,ariane-bare-dev" and the CLINT and
> + * PLIC fallback compatible strings are the ones matched by the OpenSBI
> + * generic platform to recognize this SoC.
> + */
> +
> +/ {
> +       #address-cells =3D <2>;
> +       #size-cells =3D <2>;
> +
> +       aliases {
> +               serial0 =3D &uart0;
> +               spi0 =3D &spi0;
> +       };
> +
> +       chosen {
> +               stdout-path =3D "serial0:115200n8";
> +       };
> +
> +       cpus {
> +               #address-cells =3D <1>;
> +               #size-cells =3D <0>;
> +               /* The CLINT mtime counter runs at half the core clock */
> +               timebase-frequency =3D <25000000>;
> +
> +               cpu0: cpu@0 {
> +                       device_type =3D "cpu";
> +                       reg =3D <0>;
> +                       status =3D "okay";
> +                       clocks =3D <&clk50>;
> +                       tlb-split;
> +
> +                       cpu0_intc: interrupt-controller {
> +                               #interrupt-cells =3D <1>;
> +                               interrupt-controller;
> +                               compatible =3D "riscv,cpu-intc";
> +                       };
> +               };
> +       };
> +
> +       /*
> +        * Core and peripheral clock. It is an output of an MMCM that the
> +        * bitstream configures for 50 MHz and that has no register inter=
face.
> +        */
> +       clk50: clock-50mhz {
> +               compatible =3D "fixed-clock";
> +               #clock-cells =3D <0>;
> +               clock-frequency =3D <50000000>;
> +               clock-output-names =3D "clk50";
> +       };
> +
> +       leds {
> +               compatible =3D "gpio-leds";
> +
> +               led-0 {
> +                       gpios =3D <&gpio0 1 0>;
> +                       linux,default-trigger =3D "heartbeat";
> +               };
> +       };
> +
> +       soc {
> +               #address-cells =3D <2>;
> +               #size-cells =3D <2>;
> +               compatible =3D "simple-bus";
> +               ranges;
> +
> +               clint: clint@2000000 {
> +                       compatible =3D "openhwgroup,cva6-clint", "sifive,=
clint0",
> +                                    "riscv,clint0";
> +                       reg =3D <0x0 0x2000000 0x0 0xc0000>;
> +                       interrupts-extended =3D <&cpu0_intc 3>, <&cpu0_in=
tc 7>;
> +               };
> +
> +               plic: interrupt-controller@c000000 {
> +                       compatible =3D "openhwgroup,cva6-plic", "sifive,p=
lic-1.0.0",
> +                                    "riscv,plic0";
> +                       reg =3D <0x0 0xc000000 0x0 0x4000000>;
> +                       #address-cells =3D <0>;
> +                       #interrupt-cells =3D <1>;
> +                       interrupt-controller;
> +                       interrupts-extended =3D <&cpu0_intc 11>, <&cpu0_i=
ntc 9>;
> +                       riscv,ndev =3D <30>;
> +               };
> +
> +               uart0: serial@10000000 {
> +                       compatible =3D "ns16550a";
> +                       reg =3D <0x0 0x10000000 0x0 0x1000>;
> +                       clock-frequency =3D <50000000>;
> +                       current-speed =3D <115200>;
> +                       interrupt-parent =3D <&plic>;
> +                       interrupts =3D <1>;
> +                       /* Registers are 32-bit wide and 32-bit aligned *=
/
> +                       reg-shift =3D <2>;
> +                       reg-io-width =3D <4>;
> +               };
> +
> +               timer@18000000 {
> +                       compatible =3D "pulp,apb_timer";
> +                       reg =3D <0x0 0x18000000 0x0 0x1000>;
> +                       interrupt-parent =3D <&plic>;
> +                       interrupts =3D <4>, <5>, <6>, <7>;
> +               };
> +
> +               spi0: spi@20000000 {
> +                       compatible =3D "xlnx,xps-spi-2.00.a";
> +                       reg =3D <0x0 0x20000000 0x0 0x1000>;
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +                       interrupt-parent =3D <&plic>;
> +                       interrupts =3D <2>;
> +                       xlnx,num-ss-bits =3D <1>;
> +                       xlnx,num-transfer-bits =3D <8>;
> +
> +                       mmc0: mmc@0 {
> +                               compatible =3D "mmc-spi-slot";
> +                               reg =3D <0>;
> +                               spi-max-frequency =3D <12500000>;
> +                               voltage-ranges =3D <3300 3300>;
> +                               disable-wp;
> +                       };
> +               };
> +
> +               ethernet@30000000 {
> +                       compatible =3D "lowrisc-eth";
> +                       reg =3D <0x0 0x30000000 0x0 0x8000>;
> +                       interrupt-parent =3D <&plic>;
> +                       interrupts =3D <3>;
> +                       phy-handle =3D <&phy0>;
> +
> +                       mdio {
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +
> +                               /* Realtek RTL8211E-VL */
> +                               phy0: ethernet-phy@0 {
> +                                       reg =3D <0>;
> +                               };
> +                       };
> +               };
> +
> +               gpio0: gpio@40000000 {
> +                       compatible =3D "xlnx,xps-gpio-1.00.a";
> +                       reg =3D <0x0 0x40000000 0x0 0x10000>;
> +                       clocks =3D <&clk50>;
> +                       #gpio-cells =3D <2>;
> +                       gpio-controller;
> +                       xlnx,all-inputs =3D <0>;
> +                       xlnx,all-inputs-2 =3D <0>;
> +                       xlnx,dout-default =3D <0>;
> +                       xlnx,dout-default-2 =3D <0>;
> +                       xlnx,gpio-width =3D <8>;
> +                       xlnx,gpio2-width =3D <8>;
> +                       xlnx,interrupt-present =3D <0>;
> +                       xlnx,is-dual =3D <1>;
> +                       xlnx,tri-default =3D <0xffffffff>;
> +                       xlnx,tri-default-2 =3D <0xffffffff>;
> +               };
> +       };
> +};
> diff --git a/board/openhwgroup/cva6_genesys2/Kconfig b/board/openhwgroup/=
cva6_genesys2/Kconfig
> new file mode 100644
> index 00000000000..5e49cad56d6
> --- /dev/null
> +++ b/board/openhwgroup/cva6_genesys2/Kconfig
> @@ -0,0 +1,60 @@
> +if TARGET_OPENHWGROUP_CVA6_GENESYS2
> +
> +config SYS_BOARD
> +       default "cva6_genesys2"
> +
> +config SYS_VENDOR
> +       default "openhwgroup"
> +
> +config SYS_CPU
> +       default "cva6"
> +
> +config SYS_CONFIG_NAME
> +       default "openhwgroup_cva6_genesys2"
> +
> +config TEXT_BASE
> +       default 0x80400000 if SPL
> +       default 0x80000000 if !RISCV_SMODE
> +       default 0x80200000 if RISCV_SMODE && ARCH_RV64I
> +       default 0x80400000 if RISCV_SMODE && ARCH_RV32I
> +
> +config SPL_TEXT_BASE
> +       default 0x80000000
> +
> +config SPL_OPENSBI_LOAD_ADDR
> +       hex
> +       default 0x80100000
> +
> +config BOARD_SPECIFIC_OPTIONS # dummy
> +       def_bool y
> +       select OPENHWGROUP_CVA6
> +       select SUPPORT_SPL
> +       imply SPL_CPU_RISCV
> +       imply SYS_NS16550
> +       imply DM_GPIO
> +       imply XILINX_GPIO
> +       imply SPI
> +       imply DM_SPI
> +       imply XILINX_SPI
> +       imply MMC
> +       imply DM_MMC
> +       imply MMC_SPI
> +       imply SPL_SPI
> +       imply SPL_DM_SPI
> +       imply SPL_DM_MMC
> +       imply SPL_MMC
> +       imply SPL_FS_FAT
> +       imply SPL_LIBDISK_SUPPORT
> +       imply SPL_EFI_PARTITION
> +       imply SPL_SYS_MALLOC
> +       imply CMD_MMC
> +       imply CMD_FAT
> +       imply CMD_EXT4
> +       imply CMD_FS_GENERIC
> +       imply CMD_GPT
> +       imply CMD_PART
> +       imply DOS_PARTITION
> +       imply EFI_PARTITION
> +       imply PARTITION_TYPE_GUID if EFI_PARTITION
> +
> +endif
> diff --git a/board/openhwgroup/cva6_genesys2/MAINTAINERS b/board/openhwgr=
oup/cva6_genesys2/MAINTAINERS
> new file mode 100644
> index 00000000000..2f6eddd63a5
> --- /dev/null
> +++ b/board/openhwgroup/cva6_genesys2/MAINTAINERS
> @@ -0,0 +1,12 @@
> +OPENHW GROUP CVA6 GENESYS 2 BOARD
> +M:     Marouene Boubakri <marouene.boubakri@oss.nxp.com>
> +S:     Maintained
> +F:     arch/riscv/cpu/cva6/
> +F:     arch/riscv/dts/cv32a6-genesys2*
> +F:     arch/riscv/dts/cv64a6-genesys2*
> +F:     arch/riscv/dts/cva6-genesys2*
> +F:     board/openhwgroup/cva6_genesys2/
> +F:     configs/openhwgroup_cv32a6_genesys2*
> +F:     configs/openhwgroup_cv64a6_genesys2*
> +F:     doc/board/openhwgroup/
> +F:     include/configs/openhwgroup_cva6_genesys2.h
> diff --git a/board/openhwgroup/cva6_genesys2/Makefile b/board/openhwgroup=
/cva6_genesys2/Makefile
> new file mode 100644
> index 00000000000..bbeee483181
> --- /dev/null
> +++ b/board/openhwgroup/cva6_genesys2/Makefile
> @@ -0,0 +1,5 @@
> +# SPDX-License-Identifier: GPL-2.0+
> +#
> +# Copyright 2026 NXP
> +
> +obj-y  +=3D cva6_genesys2.o
> diff --git a/board/openhwgroup/cva6_genesys2/cva6_genesys2.c b/board/open=
hwgroup/cva6_genesys2/cva6_genesys2.c
> new file mode 100644
> index 00000000000..70ed9377154
> --- /dev/null
> +++ b/board/openhwgroup/cva6_genesys2/cva6_genesys2.c
> @@ -0,0 +1,16 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright 2026 NXP
> + *
> + * OpenHW Group CVA6 APU on the Digilent Genesys 2 FPGA board.
> + */
> +
> +#include <spl.h>
> +
> +#ifdef CONFIG_SPL
> +u32 spl_boot_device(void)
> +{
> +       /* The boot ROM only loads the SPL from the SD card */
> +       return BOOT_DEVICE_MMC1;
> +}
> +#endif
> diff --git a/configs/openhwgroup_cv32a6_genesys2_defconfig b/configs/open=
hwgroup_cv32a6_genesys2_defconfig
> new file mode 100644
> index 00000000000..f9994efc209
> --- /dev/null
> +++ b/configs/openhwgroup_cv32a6_genesys2_defconfig
> @@ -0,0 +1,18 @@
> +CONFIG_RISCV=3Dy
> +CONFIG_SYS_MALLOC_LEN=3D0x800000
> +CONFIG_NR_DRAM_BANKS=3D1
> +CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=3Dy
> +CONFIG_CUSTOM_SYS_INIT_SP_ADDR=3D0x80400000
> +CONFIG_DEFAULT_DEVICE_TREE=3D"cv32a6-genesys2"
> +CONFIG_SYS_BOOTM_LEN=3D0x4000000
> +CONFIG_SYS_LOAD_ADDR=3D0x84000000
> +CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2=3Dy
> +CONFIG_RISCV_SMODE=3Dy
> +# CONFIG_RISCV_ISA_C is not set
> +# CONFIG_RISCV_ISA_F is not set
> +CONFIG_FIT=3Dy
> +CONFIG_BOOTSTD_DEFAULTS=3Dy
> +CONFIG_DISPLAY_CPUINFO=3Dy
> +CONFIG_DISPLAY_BOARDINFO=3Dy
> +# CONFIG_BOARD_INIT is not set
> +CONFIG_OF_BOARD=3Dy
> diff --git a/configs/openhwgroup_cv32a6_genesys2_spl_defconfig b/configs/=
openhwgroup_cv32a6_genesys2_spl_defconfig
> new file mode 100644
> index 00000000000..da7794de8b5
> --- /dev/null
> +++ b/configs/openhwgroup_cv32a6_genesys2_spl_defconfig
> @@ -0,0 +1,24 @@
> +CONFIG_RISCV=3Dy
> +CONFIG_SYS_MALLOC_LEN=3D0x800000
> +CONFIG_NR_DRAM_BANKS=3D1
> +CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=3Dy
> +CONFIG_CUSTOM_SYS_INIT_SP_ADDR=3D0x80400000
> +CONFIG_DEFAULT_DEVICE_TREE=3D"cv32a6-genesys2"
> +CONFIG_SPL_BSS_START_ADDR=3D0x81000000
> +CONFIG_SPL_BSS_MAX_SIZE=3D0x10000
> +CONFIG_SYS_BOOTM_LEN=3D0x4000000
> +CONFIG_SYS_LOAD_ADDR=3D0x84000000
> +CONFIG_SPL=3Dy
> +CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2=3Dy
> +CONFIG_RISCV_SMODE=3Dy
> +# CONFIG_RISCV_ISA_C is not set
> +# CONFIG_RISCV_ISA_F is not set
> +# CONFIG_SPL_SMP is not set
> +CONFIG_FIT=3Dy
> +CONFIG_BOOTSTD_DEFAULTS=3Dy
> +CONFIG_DISPLAY_CPUINFO=3Dy
> +CONFIG_DISPLAY_BOARDINFO=3Dy
> +# CONFIG_BOARD_INIT is not set
> +CONFIG_SPL_MAX_SIZE=3D0x80000
> +CONFIG_SPL_SYS_MALLOC_SIZE=3D0x200000
> +CONFIG_SYS_MMCSD_FS_BOOT_PARTITION=3D2
> diff --git a/configs/openhwgroup_cv64a6_genesys2_defconfig b/configs/open=
hwgroup_cv64a6_genesys2_defconfig
> new file mode 100644
> index 00000000000..ac4b0d8c92c
> --- /dev/null
> +++ b/configs/openhwgroup_cv64a6_genesys2_defconfig
> @@ -0,0 +1,17 @@
> +CONFIG_RISCV=3Dy
> +CONFIG_SYS_MALLOC_LEN=3D0x800000
> +CONFIG_NR_DRAM_BANKS=3D1
> +CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=3Dy
> +CONFIG_CUSTOM_SYS_INIT_SP_ADDR=3D0x80200000
> +CONFIG_DEFAULT_DEVICE_TREE=3D"cv64a6-genesys2"
> +CONFIG_SYS_BOOTM_LEN=3D0x4000000
> +CONFIG_SYS_LOAD_ADDR=3D0x84000000
> +CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2=3Dy
> +CONFIG_ARCH_RV64I=3Dy
> +CONFIG_RISCV_SMODE=3Dy
> +CONFIG_FIT=3Dy
> +CONFIG_BOOTSTD_DEFAULTS=3Dy
> +CONFIG_DISPLAY_CPUINFO=3Dy
> +CONFIG_DISPLAY_BOARDINFO=3Dy
> +# CONFIG_BOARD_INIT is not set
> +CONFIG_OF_BOARD=3Dy
> diff --git a/configs/openhwgroup_cv64a6_genesys2_spl_defconfig b/configs/=
openhwgroup_cv64a6_genesys2_spl_defconfig
> new file mode 100644
> index 00000000000..a5293c0ee82
> --- /dev/null
> +++ b/configs/openhwgroup_cv64a6_genesys2_spl_defconfig
> @@ -0,0 +1,23 @@
> +CONFIG_RISCV=3Dy
> +CONFIG_SYS_MALLOC_LEN=3D0x800000
> +CONFIG_NR_DRAM_BANKS=3D1
> +CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=3Dy
> +CONFIG_CUSTOM_SYS_INIT_SP_ADDR=3D0x80400000
> +CONFIG_DEFAULT_DEVICE_TREE=3D"cv64a6-genesys2"
> +CONFIG_SPL_BSS_START_ADDR=3D0x81000000
> +CONFIG_SPL_BSS_MAX_SIZE=3D0x10000
> +CONFIG_SYS_BOOTM_LEN=3D0x4000000
> +CONFIG_SYS_LOAD_ADDR=3D0x84000000
> +CONFIG_SPL=3Dy
> +CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2=3Dy
> +CONFIG_ARCH_RV64I=3Dy
> +CONFIG_RISCV_SMODE=3Dy
> +# CONFIG_SPL_SMP is not set
> +CONFIG_FIT=3Dy
> +CONFIG_BOOTSTD_DEFAULTS=3Dy
> +CONFIG_DISPLAY_CPUINFO=3Dy
> +CONFIG_DISPLAY_BOARDINFO=3Dy
> +# CONFIG_BOARD_INIT is not set
> +CONFIG_SPL_MAX_SIZE=3D0x80000
> +CONFIG_SPL_SYS_MALLOC_SIZE=3D0x200000
> +CONFIG_SYS_MMCSD_FS_BOOT_PARTITION=3D2
> diff --git a/include/configs/openhwgroup_cva6_genesys2.h b/include/config=
s/openhwgroup_cva6_genesys2.h
> new file mode 100644
> index 00000000000..cbeda7ee906
> --- /dev/null
> +++ b/include/configs/openhwgroup_cva6_genesys2.h
> @@ -0,0 +1,25 @@
> +/* SPDX-License-Identifier: BSD-3-Clause */
> +/*
> + * Copyright 2026 NXP
> + *
> + * OpenHW Group CVA6 APU on the Digilent Genesys 2 FPGA board.
> + */
> +
> +#ifndef __OPENHWGROUP_CVA6_GENESYS2_H
> +#define __OPENHWGROUP_CVA6_GENESYS2_H
> +
> +#include <linux/sizes.h>
> +
> +#define CFG_SYS_SDRAM_BASE             0x80000000
> +
> +/* Environment options */
> +#define CFG_EXTRA_ENV_SETTINGS \
> +       "kernel_addr_r=3D0x84000000\0" \
> +       "kernel_comp_addr_r=3D0x88000000\0" \
> +       "kernel_comp_size=3D0x4000000\0" \
> +       "fdt_addr_r=3D0x8c000000\0" \
> +       "scriptaddr=3D0x8c100000\0" \
> +       "pxefile_addr_r=3D0x8c200000\0" \
> +       "ramdisk_addr_r=3D0x8c300000\0"
> +
> +#endif /* __OPENHWGROUP_CVA6_GENESYS2_H */
> --
> 2.43.0
>
