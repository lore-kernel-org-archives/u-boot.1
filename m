Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69790606A31C
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 21:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MR7TpxdJ;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Uuw6GeGG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 372C860644;
	Mon,  7 Dec 2026 21:43:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q6-03R5mFouS; Mon,  7 Dec 2026 21:43:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6A3E760600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796679792;
	b=SDWAlzU13Tov531OUO1YwT64TDmUquvMMyGPZyO1dWxHEUq0SuX5RiQh4CftRPwKxQWc
	 SuS80HIZjKvTl4NTaR2ZvkLeftPnNqpfOOwlc8krCzX7EEPm+yFeGaL9PjMFG96SueOXm
	 ZgAK1V5cwr5pqLXAxBEQgm+HvbYQQmVtlesjXS56nIDcn10A19i+yMQ9WD+tIGaga5NN+
	 55ZzpbOtFy6BWCiunRGwhrQKtdKp2ZA19vaC44M7vpRE8m+a1g/mxlzYgvhkzvHR4671U
	 hrcifjzNM0Rj6Xg0ZmKRFz8gcbLDI5Asuv6/Mg6VgNbuyJiAxiEESBs54SYfLIyzADw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796679792;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=he7UBE/yXuketF7Wgy6TUqJqm36G/oIlDHS4EqteLAY=;
	b=sozwc2ReeuRBIUnqtgz11Dz/wIHRFnctgEkgQ3xZoqUz+wB4YUzSMVtKyp6O0E0Y201e
	 gwTp4s5SdPj4mA3zUiLpQDGiUzxGkJG1swulYfkQXaI2008Rfczt6od1zrOzvBN4K13el
	 stvShBOan5MSACYneAlVJTvMhPexnEqvNcIDSggOyeSaor+9sUoPrfGmtxwtTqLNqylmn
	 F6FW9jbS+2/kgo36gICOzwHEKR5q09iASQslUf8ic95VCD8LGlyh5lHE9r0m3lP3WgOVn
	 BhK+nu1znsqC0gwTSto5MQH8W8q4p16fdAZ/Tm+k+jBXQajz25Gc86ARq6TNEAzPITw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796679792;
	bh=he7UBE/yXuketF7Wgy6TUqJqm36G/oIlDHS4EqteLAY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MR7TpxdJAV7vjhtr1ZEcerl0Mb02ef/SLIFXKFWarqNlr0gDgUf/zRRhEVj6FvZN8
	 aCKqkfr4UENGenoe6dwlmvUwBUE8D3QfzNhi/zl8aXyW2kNVM5uUQwpjQVHPKquS4J
	 7y8ToL3pbpBgn+Ihl/Yegxx4kshIAdIPJY9HBQTPThH6cIwdDauiEwbSGusT/yLAmV
	 SRDRmEvvJMB3zY1hGsPXIpR84lmIXR50XssBqimdF2xsKe9jp9zShhLMJvqxtCROlk
	 Fs9b7hdl/a4HHdheMGs3olUj9f1PzrEA0AK3kRkWCaImKInUmrkA1xGe5unhCQHYqD
	 WpPSg72Qwm/FA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6A3E760600;
	Mon,  7 Dec 2026 21:43:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 135DC372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 21:43:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 04DC980934
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 21:43:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CxXbidIQy11p for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 21:43:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6C598808C8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=212.227.15.18
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de
 header.a=rsa-sha256 header.s=s31663417 header.b=Uuw6GeGG
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6C598808C8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 21:43:07 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796679785; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:UHcYUzWVTYsobBHuLobi4mm+S/RD
 yJJjep2Y7cbtTez6HdrMW/UwyWjYT/dp5fSDTJLbncsujONndWkWdhnq6OnlhhlUk4w7mMw/5jI
 6hhFvBv7KmAYpwiSzzY5GETDMbeH3aYe1cldn0sOGpww5VKqd6DSNZzksgpHBCV/IUqsTRuCCVx
 ESgOPNipwixhrxOdRvesZTGs1L+SOTUJ+meQlxjaqfzAZgCGn3rFJcXrYrP/Qqp8KRKkydF6ppq
 3HHUUeecHou1dUXAYgMNuuailyIt65c3AU/EpzbOQrudKGfkp7m7kjbfvyhMaDyRDgWeSRZWEnU
 6sTylrbro5u86A==;
Message-Instance: m=1; h=sha256: lMZ54Hy2/ZXodkwt/I6EYG06RXC+tih/LPbbKI+3QOg=:
 ZSw71W/+9DivWvS2iiCj/YIwNRVk6JEEomsX+ge24KE=, sha512:
 fKFzDZwGDkoxmRZppug1eSf5c99gD8pWHjIrr9QJfJw+p2HPmbtZKQl2eoWSSY7Wd2TGVssRUWPtEbLG0Au7zw==:
 vXIG75ro09hen8IUoiInIVssNe4QWy8o+I2Iudh9v8TH8Su30pdfIop9eDGLRSnvxJyPARCtPihGlAIBlwXVCA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796679781; x=1797284581; i=xypron.glpk@gmx.de;
 bh=he7UBE/yXuketF7Wgy6TUqJqm36G/oIlDHS4EqteLAY=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=Uuw6GeGGkwzqeAwEctjd3CdWS4HUqLaP8nh7cWDa5BdddT40eACP8DclQhMSre89
 cQjIxFshnFnvIbMxcwb3Cg6u/LDuKpm0uT2h0HapWzBDcBri+GtzR1oJu3NU4HmCX
 9hfPLbUCk705m/ZbHxImtcWGAwpeS34Rzysu271mg4Vid/7iPM4X5aOYR9AQkcw/t
 sVrWF0gCmtVlV4RChHQdBnYoEL2JYHcdgwP3JDlF3N2HgYjC6i8s28DVmobqCI93s
 l3X1t1k1JLCX0EpWc2NtRyfTLf/t21TXuIPJtW/UgdHFhbh2/Ze4pY95JdgbzGwPx
 u+D0Oavu5rPp6AwY4A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M4axg-1xZ2ah1O6w-00BbWz; Mon, 07
 Dec 2026 22:43:01 +0100
Message-ID: <1a4c3805-a804-4d7f-be6a-da1b3a8ff682@gmx.de>
Date: Mon, 7 Dec 2026 22:42:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 17/20] efi: LoongArch: Implement everything
To: Yao Zi <me@ziyao.cc>
Cc: u-boot@lists.u-boot-project.org,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Tom Rini <trini@konsulko.com>
References: <20261207180800.860744-1-me@ziyao.cc>
 <20261207180800.860744-18-me@ziyao.cc>
Content-Language: en-US
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20261207180800.860744-18-me@ziyao.cc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:7LGXhhWDc7ke7RCqgpLrTRAQlObmOQs44u/dJXSL9+7vNuIVcbE
 tYce1SU+NJ321jkzKngtG/7iHMfVBhv3oydjnrTN39e43c60TRrZBZ0J4SyPRLojtZRJ2a1
 opOQJCcAgNZrtRYwMZ2k2khwjLTebPJkttYMt0TGWMt9qIwHlGCrm46jHlpanmezuS+jfCM
 nEbGHe5kNJv4TF0gc64pQ==
UI-OutboundReport: notjunk:1;M01:P0:mE/8MM3kxU0=;89AoDUOzZxW9wlyAbUzw0Q7Aao6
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
X-Spam-Status: No, score=-19.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 19:07, Yao Zi wrote:
> From: Jiaxun Yang <jiaxun.yang@flygoat.com>
>=20
> Implement crt, relocator, linker scripts, and handling of PE relocation
> IMAGE_REL_BASED_LOONGARCH64_MARK_LA. Wire things up in Makefiles and
> Kconfig. The relocator originates from gnu-efi project.
>=20
> Signed-off-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
> Signed-off-by: Yao Zi <me@ziyao.cc>
> Reviewed-by: Simon Glass <sjg@chromium.org>
> Acked-by: Ilias Apalodimas <ilias.apalodimas@linaro.org> #for the efi lo=
ader bits
> ---
>=20
> No changes since v6
>=20
> Changed from v5:
> - Remove unnecessary settings of extra-$(CONFIG_*) in
>    arch/loongarch/lib/Makefile for EFI applications
> - Whitespace/empty line clean up
> - Localize the temporary variable used only by loongarch in
>    efi_loader_relocate()
> - Fix grammar nits in the commit message
>=20
> No changes since v4
>=20
> Changed from v3
> - Read addend from Rela entry when processing relative relocations in
>    reloc_loongarch_efi.c
>    - This has been submitted to gnu-efi upstream[1]
>=20
> Changed from v2
> - Mention IMAGE_REL_BASED_LOONGARCH64_MARK_LA handling in the commit
>    message, explain the instruction sequence in comments
> - Mention the origin of reloc_loongarch_efi.c
> - Fix typo in copyright of crt0_loongarch_efi.S
> - Clean up whitespaces in crt0_loongarch_efi.S
> - Fix SPDX identifier for reloc_loongarch_efi.c
> - Drop the meaningless branch for DT_PLTGOT in reloc_loongarch_efi.c
>=20
> Changed from v1
> - Replace obsolete macro __loongarch64 with __loongarch__ and
>    __loongarch_grlen
> - Support relocation of IMAGE_REL_BASED_LOONGARCH64_MARK_LA
>=20
> [1]: https://github.com/ncroxon/gnu-efi/pull/109
> ---
>   arch/loongarch/config.mk                 |   4 +
>   arch/loongarch/lib/Makefile              |   8 +
>   arch/loongarch/lib/crt0_loongarch_efi.S  | 182 +++++++++++++++++++++++
>   arch/loongarch/lib/elf_loongarch_efi.lds |  76 ++++++++++
>   arch/loongarch/lib/reloc_loongarch_efi.c | 101 +++++++++++++
>   lib/efi_loader/Kconfig                   |   2 +-
>   lib/efi_loader/efi_helper.c              |   3 +
>   lib/efi_loader/efi_image_loader.c        |  33 ++++
>   8 files changed, 408 insertions(+), 1 deletion(-)
>   create mode 100644 arch/loongarch/lib/crt0_loongarch_efi.S
>   create mode 100644 arch/loongarch/lib/elf_loongarch_efi.lds
>   create mode 100644 arch/loongarch/lib/reloc_loongarch_efi.c
>=20
> diff --git a/arch/loongarch/config.mk b/arch/loongarch/config.mk
> index 7c247400e361..bae4566e9b62 100644
> --- a/arch/loongarch/config.mk
> +++ b/arch/loongarch/config.mk
> @@ -21,3 +21,7 @@ endif
>   PLATFORM_CPPFLAGS	+=3D -fpic
>   PLATFORM_RELFLAGS	+=3D -fno-common -ffunction-sections -fdata-sections
>   LDFLAGS_u-boot		+=3D --gc-sections -static -pie
> +
> +EFI_LDS				:=3D elf_loongarch_efi.lds
> +EFI_CRT0			:=3D crt0_loongarch_efi.o
> +EFI_RELOC			:=3D reloc_loongarch_efi.o
> diff --git a/arch/loongarch/lib/Makefile b/arch/loongarch/lib/Makefile
> index 9eb9662066a5..d67cfa9ed18c 100644
> --- a/arch/loongarch/lib/Makefile
> +++ b/arch/loongarch/lib/Makefile
> @@ -12,3 +12,11 @@ ifeq ($(CONFIG_$(SPL_)SYSRESET),)
>   obj-y	+=3D reset.o
>   endif
>   obj-y	+=3D setjmp.o
> +
> +# For building EFI apps
> +CFLAGS_NON_EFI :=3D -fstack-protector-strong
> +CFLAGS_$(EFI_CRT0) :=3D $(CFLAGS_EFI)
> +CFLAGS_REMOVE_$(EFI_CRT0) :=3D $(CFLAGS_NON_EFI)
> +
> +CFLAGS_$(EFI_RELOC) :=3D $(CFLAGS_EFI)
> +CFLAGS_REMOVE_$(EFI_RELOC) :=3D $(CFLAGS_NON_EFI)
> diff --git a/arch/loongarch/lib/crt0_loongarch_efi.S b/arch/loongarch/li=
b/crt0_loongarch_efi.S
> new file mode 100644
> index 000000000000..ba3d9b4ad71d
> --- /dev/null
> +++ b/arch/loongarch/lib/crt0_loongarch_efi.S
> @@ -0,0 +1,182 @@
> +/* SPDX-License-Identifier: GPL-2.0+ */
> +/*
> + * crt0-efi-loongarch.S - PE/COFF header for LoongArch EFI applications
> + *
> + * Copyright (C) 2024 Jiaxun Yang <jiaxun.yang@flygoat.com>
> + */
> +
> +#include <asm-generic/pe.h>
> +#include <asm/asm.h>
> +
> +#if __loongarch_grlen =3D=3D 64
> +#define PE_MACHINE	IMAGE_FILE_MACHINE_LOONGARCH64
> +#define PE_MAGIC    IMAGE_NT_OPTIONAL_HDR64_MAGIC
> +#define IMG_CHARACTERISTICS \
> +	(IMAGE_FILE_EXECUTABLE_IMAGE | \
> +	 IMAGE_FILE_LINE_NUMS_STRIPPED | \
> +	 IMAGE_FILE_LOCAL_SYMS_STRIPPED | \
> +	 IMAGE_FILE_LARGE_ADDRESS_AWARE | \
> +	 IMAGE_FILE_DEBUG_STRIPPED)
> +#else
> +#define PE_MACHINE	IMAGE_FILE_MACHINE_LOONGARCH32
> +#define PE_MAGIC    IMAGE_NT_OPTIONAL_HDR32_MAGIC
> +#define IMG_CHARACTERISTICS \
> +	(IMAGE_FILE_EXECUTABLE_IMAGE | \
> +	 IMAGE_FILE_LINE_NUMS_STRIPPED | \
> +	 IMAGE_FILE_LOCAL_SYMS_STRIPPED | \
> +	 IMAGE_FILE_DEBUG_STRIPPED)
> +#endif
> +
> +	.section	.text.head
> +
> +	/*
> +	 * Magic "MZ" signature for PE/COFF
> +	 */
> +	.globl	ImageBase
> +ImageBase:
> +	.short	IMAGE_DOS_SIGNATURE		/* 'MZ' */
> +	.skip	58
> +	.long	pe_header - ImageBase		/* Offset to the PE header */
> +pe_header:
> +	.long	IMAGE_NT_SIGNATURE		/* 'PE' */
> +coff_header:
> +	.short	PE_MACHINE			/* LoongArch 64/32-bit */
> +	.short	3				/* nr_sections */
> +	.long	0				/* TimeDateStamp */
> +	.long	0				/* PointerToSymbolTable */
> +	.long	0				/* NumberOfSymbols */
> +	.short	section_table - optional_header	/* SizeOfOptionalHeader */
> +	.short	IMG_CHARACTERISTICS		/* Characteristics */
> +optional_header:
> +	.short	PE_MAGIC			/* PE32(+) format */
> +	.byte	0x02				/* MajorLinkerVersion */
> +	.byte	0x14				/* MinorLinkerVersion */
> +	.long	_edata - _start			/* SizeOfCode */
> +	.long	0				/* SizeOfInitializedData */
> +	.long	0				/* SizeOfUninitializedData */
> +	.long	_start - ImageBase		/* AddressOfEntryPoint */
> +	.long	_start - ImageBase		/* BaseOfCode */
> +#if __loongarch_grlen !=3D 64
> +	.long	0				/* BaseOfData */
> +#endif
> +
> +extra_header_fields:
> +	LONG	0
> +	.long	0x200				/* SectionAlignment */
> +	.long	0x200				/* FileAlignment */
> +	.short	0				/* MajorOperatingSystemVersion */
> +	.short	0				/* MinorOperatingSystemVersion */
> +	.short	1				/* MajorImageVersion */
> +	.short	0				/* MinorImageVersion */
> +	.short	0				/* MajorSubsystemVersion */
> +	.short	0				/* MinorSubsystemVersion */
> +	.long	0				/* Win32VersionValue */
> +
> +	.long	_edata - ImageBase		/* SizeOfImage */
> +
> +	/*
> +	 * Everything before the kernel image is considered part of the header
> +	 */
> +	.long	_start - ImageBase		/* SizeOfHeaders */
> +	.long	0				/* CheckSum */
> +	.short	IMAGE_SUBSYSTEM_EFI_APPLICATION /* Subsystem */
> +#if CONFIG_VENDOR_EFI
> +	.short	0				/* DllCharacteristics */
> +#else
> +	.short	IMAGE_DLLCHARACTERISTICS_NX_COMPAT
> +#endif
> +	LONG	0				/* SizeOfStackReserve */
> +	LONG	0				/* SizeOfStackCommit */
> +	LONG	0				/* SizeOfHeapReserve */
> +	LONG	0				/* SizeOfHeapCommit */
> +
> +	.long	0				/* LoaderFlags */
> +	.long	0x6				/* NumberOfRvaAndSizes */
> +
> +	.quad	0				/* ExportTable */
> +	.quad	0				/* ImportTable */
> +	.quad	0				/* ResourceTable */
> +	.quad	0				/* ExceptionTable */
> +	.quad	0				/* CertificationTable */
> +	.quad	0				/* BaseRelocationTable */
> +
> +	/* Section table */
> +section_table:
> +
> +	/*
> +	 * The EFI application loader requires a relocation section
> +	 * because EFI applications must be relocatable.  This is a
> +	 * dummy section as far as we are concerned.
> +	 */
> +	.ascii	".reloc"
> +	.byte	0
> +	.byte	0			/* end of 0 padding of section name */
> +	.long	0
> +	.long	0
> +	.long	0			/* SizeOfRawData */
> +	.long	0			/* PointerToRawData */
> +	.long	0			/* PointerToRelocations */
> +	.long	0			/* PointerToLineNumbers */
> +	.short	0			/* NumberOfRelocations */
> +	.short	0			/* NumberOfLineNumbers */
> +	.long	0x42100040		/* Characteristics (section flags) */

Hello Yao,

IMAGE_SCN_ALIGN_1BYTES should only be used for object files according to=
=20
the PE-COFF specification and not in executables.

Please, split the remaining value into

IMAGE_SCN_MEM_READ | \
IMAGE_SCN_MEM_DISCARDABLE | \
IMAGE_SCN_CNT_INITIALIZED_DATA

> +
> +
> +	.ascii	".text"
> +	.byte	0
> +	.byte	0
> +	.byte	0			/* end of 0 padding of section name */
> +	.long	_etext - _start		/* VirtualSize */
> +	.long	_start - ImageBase	/* VirtualAddress */
> +	.long	_etext - _start		/* SizeOfRawData */
> +	.long	_start - ImageBase	/* PointerToRawData */
> +	.long	0			/* PointerToRelocations (0 for executables) */
> +	.long	0			/* PointerToLineNumbers (0 for executables) */
> +	.short	0			/* NumberOfRelocations  (0 for executables) */
> +	.short	0			/* NumberOfLineNumbers  (0 for executables) */
> +	/* Characteristics (section flags) */
> +	.long	(IMAGE_SCN_MEM_READ | \
> +		 IMAGE_SCN_MEM_EXECUTE | \
> +		 IMAGE_SCN_CNT_CODE)
> +
> +	.ascii	".data"
> +	.byte	0
> +	.byte	0
> +	.byte	0			/* end of 0 padding of section name */
> +	.long	_edata - _data		/* VirtualSize */
> +	.long	_data - ImageBase	/* VirtualAddress */
> +	.long	_edata - _data		/* SizeOfRawData */
> +	.long	_data - ImageBase	/* PointerToRawData */
> +	.long	0			/* PointerToRelocations */
> +	.long	0			/* PointerToLineNumbers */
> +	.short	0			/* NumberOfRelocations */
> +	.short	0			/* NumberOfLineNumbers */
> +	/* Characteristics (section flags) */
> +	.long	(IMAGE_SCN_MEM_WRITE | \
> +		 IMAGE_SCN_MEM_READ | \
> +		 IMAGE_SCN_CNT_INITIALIZED_DATA)
> +
> +	.align		12
> +	.globl	_start
> +	.type	_start, @function
> +_start:
> +	PTR_ADDI	sp, sp, -(3 * LONGSIZE)
> +	LONG_S		ra, sp, 0
> +	LONG_S		a0, sp, (1 * LONGSIZE)
> +	LONG_S		a1, sp, (2 * LONGSIZE)
> +
> +	move		a2, a0		/* a2: ImageHandle */
> +	move		a3, a1		/* a3: SystemTable */
> +	la.local	a0, ImageBase	/* a0: ImageBase */
> +	la.local	a1, _DYNAMIC	/* a1: DynamicSection */
> +	bl		_relocate
> +	bnez		a0, 0f
> +
> +	LONG_L		a0, sp, (1 * LONGSIZE)
> +	LONG_L		a1, sp, (2 * LONGSIZE)
> +	bl		efi_main
> +
> +0:	LONG_L		ra, sp, 0
> +	PTR_ADDI	sp, sp, (3 * LONGSIZE)
> +	jr		ra
> +	.end	_start
> diff --git a/arch/loongarch/lib/elf_loongarch_efi.lds b/arch/loongarch/l=
ib/elf_loongarch_efi.lds
> new file mode 100644
> index 000000000000..050e5a52a0b3
> --- /dev/null
> +++ b/arch/loongarch/lib/elf_loongarch_efi.lds
> @@ -0,0 +1,76 @@
> +/* SPDX-License-Identifier: BSD-2-Clause */
> +/*
> + * U-Boot LoongArch
> + *
> + * Modified from arch/riscv/lib/elf_riscv64_efi.lds
> + */
> +
> +OUTPUT_ARCH(loongarch)
> +

Why did
INCLUDE lib/efi_loader/elf_efi.ldsi
not work for loongarch?

Is there something wrong in the include?

Maintaining a single layout for all architectures would preferable.

Best regards

Heinrich

> +PHDRS
> +{
> +	data PT_LOAD FLAGS(3); /* SHF_WRITE | SHF_ALLOC */
> +}
> +
> +ENTRY(_start)
> +SECTIONS
> +{
> +	.text 0x0 : {
> +		_text =3D .;
> +		*(.text.head)
> +		*(.text)
> +		*(.text.*)
> +		*(.gnu.linkonce.t.*)
> +		*(.srodata)
> +		*(.rodata*)
> +		. =3D ALIGN(16);
> +		*(.dynamic);
> +		. =3D ALIGN(512);
> +	}
> +	.rela.dyn : { *(.rela.dyn) }
> +	.rela.plt : { *(.rela.plt) }
> +	.rela.got : { *(.rela.got) }
> +	.rela.data : { *(.rela.data) *(.rela.data*) }
> +	_etext =3D .;
> +	_text_size =3D . - _text;
> +	. =3D ALIGN(4096);
> +	.data : {
> +		_data =3D .;
> +		*(.sdata)
> +		*(.data)
> +		*(.data1)
> +		*(.data.*)
> +		*(.got.plt)
> +		*(.got)
> +
> +		/*
> +		 * The EFI loader doesn't seem to like a .bss section, so we
> +		 * stick it all into .data:
> +		 */
> +		. =3D ALIGN(16);
> +		_bss =3D .;
> +		*(.sbss)
> +		*(.scommon)
> +		*(.dynbss)
> +		*(.bss)
> +		*(.bss.*)
> +		*(COMMON)
> +		. =3D ALIGN(512);
> +		_bss_end =3D .;
> +		_edata =3D .;
> +	} :data
> +	_data_size =3D _edata - _data;
> +
> +	. =3D ALIGN(4096);
> +	.dynsym   : { *(.dynsym) }
> +	. =3D ALIGN(4096);
> +	.dynstr   : { *(.dynstr) }
> +	. =3D ALIGN(4096);
> +	.note.gnu.build-id : { *(.note.gnu.build-id) }
> +	/DISCARD/ : {
> +		*(.rel.reloc)
> +		*(.eh_frame)
> +		*(.note.GNU-stack)
> +	}
> +	.comment 0 : { *(.comment) }
> +}
> diff --git a/arch/loongarch/lib/reloc_loongarch_efi.c b/arch/loongarch/l=
ib/reloc_loongarch_efi.c
> new file mode 100644
> index 000000000000..72acfe525c3f
> --- /dev/null
> +++ b/arch/loongarch/lib/reloc_loongarch_efi.c
> @@ -0,0 +1,101 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/* reloc_loongarch.c - position independent ELF shared object relocator
> +   Copyright (C) 2018 Alexander Graf <agraf@suse.de>
> +   Copyright (C) 2014 Linaro Ltd. <ard.biesheuvel@linaro.org>
> +   Copyright (C) 1999 Hewlett-Packard Co.
> +	Contributed by David Mosberger <davidm@hpl.hp.com>.
> +
> +    All rights reserved.
> +
> +    Redistribution and use in source and binary forms, with or without
> +    modification, are permitted provided that the following conditions
> +    are met:
> +
> +    * Redistributions of source code must retain the above copyright
> +      notice, this list of conditions and the following disclaimer.
> +    * Redistributions in binary form must reproduce the above
> +      copyright notice, this list of conditions and the following
> +      disclaimer in the documentation and/or other materials
> +      provided with the distribution.
> +    * Neither the name of Hewlett-Packard Co. nor the names of its
> +      contributors may be used to endorse or promote products derived
> +      from this software without specific prior written permission.
> +
> +    THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND
> +    CONTRIBUTORS "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES,
> +    INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF
> +    MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
> +    DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT OWNER OR CONTRIBUTORS
> +    BE LIABLE FOR ANYDIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY,
> +    OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO,
> +    PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR
> +    PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
> +    THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR
> +    TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF
> +    THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF
> +    SUCH DAMAGE.
> +*/
> +
> +#include <efi.h>
> +
> +#include <elf.h>
> +
> +#if __loongarch_grlen =3D=3D 64
> +#define Elf_Dyn		Elf64_Dyn
> +#define Elf_Rela	Elf64_Rela
> +#define ELF_R_TYPE	ELF64_R_TYPE
> +#else
> +#define Elf_Dyn		Elf32_Dyn
> +#define Elf_Rela	Elf32_Rela
> +#define ELF_R_TYPE	ELF32_R_TYPE
> +#endif
> +
> +efi_status_t EFIAPI _relocate(long ldbase, Elf_Dyn *dyn)
> +{
> +	long relsz =3D 0, relent =3D 0;
> +	Elf_Rela *rel =3D 0;
> +	unsigned long *addr;
> +	int i;
> +
> +	for (i =3D 0; dyn[i].d_tag !=3D DT_NULL; ++i) {
> +		switch (dyn[i].d_tag) {
> +		case DT_RELA:
> +			rel =3D (Elf_Rela *)
> +				((unsigned long)dyn[i].d_un.d_ptr
> +					+ ldbase);
> +			break;
> +		case DT_RELASZ:
> +			relsz =3D dyn[i].d_un.d_val;
> +			break;
> +		case DT_RELAENT:
> +			relent =3D dyn[i].d_un.d_val;
> +			break;
> +		default:
> +			break;
> +		}
> +	}
> +
> +	if (!rel && relent =3D=3D 0)
> +		return EFI_SUCCESS;
> +
> +	if (!rel || relent =3D=3D 0)
> +		return EFI_LOAD_ERROR;
> +
> +	while (relsz > 0) {
> +		/* apply the relocs */
> +		switch (ELF_R_TYPE(rel->r_info)) {
> +		case R_LARCH_NONE:
> +			break;
> +		case R_LARCH_RELATIVE:
> +			addr =3D (unsigned long *)
> +				(ldbase + rel->r_offset);
> +			*addr =3D ldbase + rel->r_addend;
> +			break;
> +		default:
> +			break;
> +		}
> +		rel =3D (Elf_Rela *)((char *)rel + relent);
> +		relsz -=3D relent;
> +	}
> +	return EFI_SUCCESS;
> +}
> diff --git a/lib/efi_loader/Kconfig b/lib/efi_loader/Kconfig
> index d9667fbd7242..ec9d4f1c6f17 100644
> --- a/lib/efi_loader/Kconfig
> +++ b/lib/efi_loader/Kconfig
> @@ -7,7 +7,7 @@ config EFI_LOADER
>   			SYS_CPU =3D arm1176 || \
>   			SYS_CPU =3D armv7   || \
>   			SYS_CPU =3D armv8)  || \
> -		X86 || RISCV || SANDBOX)
> +		X86 || RISCV || LOONGARCH || SANDBOX)
>   	# We have not fully removed the requirement for some block device
>   	depends on BLK
>   	# We need EFI_STUB_64BIT to be set on x86_64 with EFI_STUB
> diff --git a/lib/efi_loader/efi_helper.c b/lib/efi_loader/efi_helper.c
> index bc48e265b901..641b001a9a16 100644
> --- a/lib/efi_loader/efi_helper.c
> +++ b/lib/efi_loader/efi_helper.c
> @@ -44,6 +44,9 @@
>   #elif HOST_ARCH =3D=3D HOST_ARCH_RISCV64
>   #define HOST_BOOTEFI_NAME "BOOTRISCV64.EFI"
>   #define HOST_PXE_ARCH 0x1b
> +#elif HOST_ARCH =3D=3D HOST_ARCH_LOONGARCH64
> +#define HOST_BOOTEFI_NAME "BOOTLOONGARCH64.EFI"
> +#define HOST_PXE_ARCH 0x27
>   #else
>   #error Unsupported Host architecture
>   #endif
> diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_imag=
e_loader.c
> index fb5a464508e9..b6011711b8e6 100644
> --- a/lib/efi_loader/efi_image_loader.c
> +++ b/lib/efi_loader/efi_image_loader.c
> @@ -19,6 +19,7 @@
>   #include <crypto/mscode.h>
>   #include <crypto/pkcs7_parser.h>
>   #include <linux/err.h>
> +#include <linux/bitfield.h>
>  =20
>   const efi_guid_t efi_global_variable_guid =3D EFI_GLOBAL_VARIABLE_GUID=
;
>   const efi_guid_t efi_guid_device_path =3D EFI_DEVICE_PATH_PROTOCOL_GUI=
D;
> @@ -231,6 +232,38 @@ static efi_status_t efi_loader_relocate(const IMAGE=
_BASE_RELOCATION *rel,
>   					return EFI_LOAD_ERROR;
>   				}
>   				break;
> +#elif defined(__loongarch__) && __loongarch_grlen =3D=3D 64
> +			case IMAGE_REL_BASED_LOONGARCH64_MARK_LA: {
> +				uint64_t tmp;
> +
> +				if (virt_size - offset < 16) {
> +					log_debug("relocation address out of bounds\n");
> +					return EFI_LOAD_ERROR;
> +				}
> +
> +				/*
> +				 * Apply an offset to a 64-bit immediate loaded
> +				 * by four instructions, lu12i.w, ori, lu32i.d,
> +				 * and lu52i.d.
> +				 */
> +				tmp =3D FIELD_GET(GENMASK(24, 5), x32[0]) << 12;
> +				tmp |=3D FIELD_GET(GENMASK(21, 10), x32[1]);
> +				tmp |=3D FIELD_GET(GENMASK(24, 5), x32[2]) << 32;
> +				tmp |=3D FIELD_GET(GENMASK(21, 10), x32[3]) << 52;
> +				tmp +=3D (uint64_t)delta;
> +
> +				x32[0] &=3D ~GENMASK(24, 5);
> +				x32[0] |=3D FIELD_PREP(GENMASK(24, 5), tmp >> 12);
> +				x32[1] &=3D ~GENMASK(21, 10);
> +				x32[1] |=3D FIELD_PREP(GENMASK(21, 10), tmp);
> +				x32[2] &=3D ~GENMASK(24, 5);
> +				x32[2] |=3D FIELD_PREP(GENMASK(24, 5), tmp >> 32);
> +				x32[3] &=3D ~GENMASK(21, 10);
> +				x32[3] |=3D FIELD_PREP(GENMASK(21, 10),
> +						     tmp >> 52);
> +
> +				break;
> +			}
>   #endif
>   			default:
>   				log_err("Unknown Relocation off %lx type %x\n",

