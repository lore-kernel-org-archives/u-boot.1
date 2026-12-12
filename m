Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB78606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 10:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cAvCqYgS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=QfBZtorS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BCB2281E93;
	Sat, 12 Dec 2026 10:41:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pDc3CsB-aM3Z; Sat, 12 Dec 2026 10:41:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 214528120B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797072083;
	b=Hv4KQGP4jKvSmxGqHPTrvaNWAHLA6FsNovsWsSpiYlnRBIsKdCCFgDTvC7UneDvJ1owF
	 tqSFG8hL02u2R5qRUyYp/r7dRx4diD/MErnRU+sW1eZGKgmUkInvYW8Kohv6jZOEFnrq9
	 FZKAPd0Dc4eVCs2279iWLZAnu7Q/EapTL8+Uc8JKUQgmhPhl4B1QLuHmPke9txvFFssfR
	 3e+DLG5DCa1u+2E0DOpxG7S+sFgzJa/B/mGkQWVrlV4Pw9cnFeItnDqtp5AvVyi0TGt52
	 kZPmLV0o+KYsSptPJQu+37oiiro4bbDl/+hLjacrUYEcs/CPUD6e3zpoCPRrxyIlV+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797072083;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LRM1hDT+gxdiQBaJYQLqasWCV6RbCTlxZi+1GZjvjx8=;
	b=WVGMVYuu/6hLNp91epnv04Jc0K8vMzhM+XksmOAmubgjFFAkLkSSC95lCRJL8Ib52Esd
	 mOtH15E3qh4iXu9NskOELWRxRl+rW312avKW+xYTl7fdYWxwujiPgwZxOdUYkvPeyRu+c
	 8HO3jed4vFSSDTiXvqeAFikrvwZlzkdsmLx9MF2ESs8UrVc3keDLM64u8MNgoLtP9X9yg
	 LPRppq0INjrG+i0iukmPzjVY+LjBR9OKy4/8dLD01bLoQZ9v44aQ9DIY+nFPsLcujHtd8
	 wnsIpqbg6tYgLugM3GxJzguHfCVN6gTq19cLIBblsBHZpuA5PelYJda9H4Bd2k4p4eA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=ziyao.cc;
	dkim=pass header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=QfBZtorS;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797072083;
	bh=LRM1hDT+gxdiQBaJYQLqasWCV6RbCTlxZi+1GZjvjx8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cAvCqYgS5/6qg4fKHLjHVKxYsWq4k4Ya2WGSaRaUnLlk96oDjo8r4Nz/tR/ihBjNK
	 rgaPPV1elBITghdHaWCuaqxNWx6SO32uoNzFEb4KFdvu0RyYYvFioHz1j/tPr2744Z
	 nWfvqYUBWyuw9Gg6FcMWNpZo7Z9kTi5dv5a66i56r4gl7wt7NgynhObULc5esC2QSn
	 PW8t3FLN3tZlD2zBDkV3nOCQivsURnooSaJTJNYXet8uJIGQQZoQh8V3nF6rHxqoH2
	 VDV7Bwby8UHfwRNbrEpksU1z+Dt6HbpsXa3w9lOHCmEKtuEuDx6ca7JOTCmdeAgVxr
	 7/PJ4suMde5OA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 214528120B;
	Sat, 12 Dec 2026 10:41:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F83436A
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 10:41:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 915BB8120B
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 10:41:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i8YrBv3be8Ta for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 10:41:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 942998102F
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc
 header.a=rsa-sha256 header.s=zmail header.b=QfBZtorS
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 942998102F
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 10:41:20 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=QfBZtorSVldvlMWtzFsXHK5kUlpQKIU4c3TklUqImhdjLfL6qFmRlpD2BsebD5AiYQAFAhQWn37Oqd+6vYJQyYBUoLjSNHN3J2+ckazOzAdQKUrmX1R8HYBWd8NlLdIvoF+BM+aXSKKQuDy6u0Aznfzro1eiyiQdPVEuYp/QrbE=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=LRM1hDT+gxdiQBaJYQLqasWCV6RbCTlxZi+1GZjvjx8=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797072071181853.5454964466328;
 Sat, 12 Dec 2026 02:41:11 -0800 (PST)
Date: Sat, 12 Dec 2026 10:41:00 +0000
From: Yao Zi <me@ziyao.cc>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>, Yao Zi <me@ziyao.cc>
Cc: u-boot@lists.u-boot-project.org,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH v8 17/20] efi: LoongArch: Implement everything
Message-ID: <ax0kvFPKr5ZR53Ly@pie>
References: <20261207180800.860744-1-me@ziyao.cc>
 <20261207180800.860744-18-me@ziyao.cc>
 <1a4c3805-a804-4d7f-be6a-da1b3a8ff682@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1a4c3805-a804-4d7f-be6a-da1b3a8ff682@gmx.de>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.71.5
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:42:55PM +0100, Heinrich Schuchardt wrote:
> On 12/7/26 19:07, Yao Zi wrote:
> > From: Jiaxun Yang <jiaxun.yang@flygoat.com>
> > 
> > Implement crt, relocator, linker scripts, and handling of PE relocation
> > IMAGE_REL_BASED_LOONGARCH64_MARK_LA. Wire things up in Makefiles and
> > Kconfig. The relocator originates from gnu-efi project.
> > 
> > Signed-off-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
> > Signed-off-by: Yao Zi <me@ziyao.cc>
> > Reviewed-by: Simon Glass <sjg@chromium.org>
> > Acked-by: Ilias Apalodimas <ilias.apalodimas@linaro.org> #for the efi loader bits
> > ---
> > 
> > No changes since v6
> > 
> > Changed from v5:
> > - Remove unnecessary settings of extra-$(CONFIG_*) in
> >    arch/loongarch/lib/Makefile for EFI applications
> > - Whitespace/empty line clean up
> > - Localize the temporary variable used only by loongarch in
> >    efi_loader_relocate()
> > - Fix grammar nits in the commit message
> > 
> > No changes since v4
> > 
> > Changed from v3
> > - Read addend from Rela entry when processing relative relocations in
> >    reloc_loongarch_efi.c
> >    - This has been submitted to gnu-efi upstream[1]
> > 
> > Changed from v2
> > - Mention IMAGE_REL_BASED_LOONGARCH64_MARK_LA handling in the commit
> >    message, explain the instruction sequence in comments
> > - Mention the origin of reloc_loongarch_efi.c
> > - Fix typo in copyright of crt0_loongarch_efi.S
> > - Clean up whitespaces in crt0_loongarch_efi.S
> > - Fix SPDX identifier for reloc_loongarch_efi.c
> > - Drop the meaningless branch for DT_PLTGOT in reloc_loongarch_efi.c
> > 
> > Changed from v1
> > - Replace obsolete macro __loongarch64 with __loongarch__ and
> >    __loongarch_grlen
> > - Support relocation of IMAGE_REL_BASED_LOONGARCH64_MARK_LA
> > 
> > [1]: https://github.com/ncroxon/gnu-efi/pull/109
> > ---
> >   arch/loongarch/config.mk                 |   4 +
> >   arch/loongarch/lib/Makefile              |   8 +
> >   arch/loongarch/lib/crt0_loongarch_efi.S  | 182 +++++++++++++++++++++++
> >   arch/loongarch/lib/elf_loongarch_efi.lds |  76 ++++++++++
> >   arch/loongarch/lib/reloc_loongarch_efi.c | 101 +++++++++++++
> >   lib/efi_loader/Kconfig                   |   2 +-
> >   lib/efi_loader/efi_helper.c              |   3 +
> >   lib/efi_loader/efi_image_loader.c        |  33 ++++
> >   8 files changed, 408 insertions(+), 1 deletion(-)
> >   create mode 100644 arch/loongarch/lib/crt0_loongarch_efi.S
> >   create mode 100644 arch/loongarch/lib/elf_loongarch_efi.lds
> >   create mode 100644 arch/loongarch/lib/reloc_loongarch_efi.c

[...]

> > diff --git a/arch/loongarch/lib/crt0_loongarch_efi.S b/arch/loongarch/lib/crt0_loongarch_efi.S
> > new file mode 100644
> > index 000000000000..ba3d9b4ad71d
> > --- /dev/null
> > +++ b/arch/loongarch/lib/crt0_loongarch_efi.S

[...]

> > +	/* Section table */
> > +section_table:
> > +
> > +	/*
> > +	 * The EFI application loader requires a relocation section
> > +	 * because EFI applications must be relocatable.  This is a
> > +	 * dummy section as far as we are concerned.
> > +	 */
> > +	.ascii	".reloc"
> > +	.byte	0
> > +	.byte	0			/* end of 0 padding of section name */
> > +	.long	0
> > +	.long	0
> > +	.long	0			/* SizeOfRawData */
> > +	.long	0			/* PointerToRawData */
> > +	.long	0			/* PointerToRelocations */
> > +	.long	0			/* PointerToLineNumbers */
> > +	.short	0			/* NumberOfRelocations */
> > +	.short	0			/* NumberOfLineNumbers */
> > +	.long	0x42100040		/* Characteristics (section flags) */
> 
> Hello Yao,
> 
> IMAGE_SCN_ALIGN_1BYTES should only be used for object files according to the
> PE-COFF specification and not in executables.
> 
> Please, split the remaining value into
> 
> IMAGE_SCN_MEM_READ | \
> IMAGE_SCN_MEM_DISCARDABLE | \
> IMAGE_SCN_CNT_INITIALIZED_DATA

Okay, this make sense.

[...]

> > diff --git a/arch/loongarch/lib/elf_loongarch_efi.lds b/arch/loongarch/lib/elf_loongarch_efi.lds
> > new file mode 100644
> > index 000000000000..050e5a52a0b3
> > --- /dev/null
> > +++ b/arch/loongarch/lib/elf_loongarch_efi.lds
> > @@ -0,0 +1,76 @@
> > +/* SPDX-License-Identifier: BSD-2-Clause */
> > +/*
> > + * U-Boot LoongArch
> > + *
> > + * Modified from arch/riscv/lib/elf_riscv64_efi.lds
> > + */
> > +
> > +OUTPUT_ARCH(loongarch)
> > +
> 
> Why did
> INCLUDE lib/efi_loader/elf_efi.ldsi
> not work for loongarch?
> 
> Is there something wrong in the include?

It'll probably work. This port was originally written in 2024, before
this script existed. I'll try to switch to it in the next version.

> Maintaining a single layout for all architectures would preferable.
> 
> Best regards
> 
> Heinrich

[...]

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
