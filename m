Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 869F6606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 10:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=k2M1nIit;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=fmG8oxgV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 448DC81220;
	Sat, 12 Dec 2026 10:10:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2VYDi9Ki1-eq; Sat, 12 Dec 2026 10:10:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 369B981223
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797070207;
	b=dBraUEt8O7YiBIrQHgIkvKK/uZW6Si47YLXzOafBR8KIelJzNNv8EHOaj7zXcMTGa2Qn
	 ezr4XIBAlN4/aQT+D7FRMWWhULqbUmgWbqIcKCWwRuzW1nH06WtOHvdUVdhcZwAn6Mwg1
	 tUae9r9pJi6KYABoi7dQ1r0uddBQZ/opMKMYoz+mTfT0p/fFIB8FcYYUMDOIoXc7xndxE
	 x+5Ch7w/uXZSDL8PSD4KoQArr5w6LmUj3lSxoUu7Dm4zWMQ305ezjgmGWSzBU/vtsVRDa
	 WmmZChzRzxp1ybNQkxeMMRrUVonCXW/8V3W+1bdUX4NDEIkJR4c4vxNpUh16uTVATMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797070207;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OxVQd25PnR53TqRCHsIsFs8tMMf6WdYVH45WcMExPVQ=;
	b=pd038gizxjR+mLW2qlHTcMV7ZaS6S1SeIs5i1eAMEgLY2uhhiEo0VN0uzH94YpkBngMW
	 iBag5Xy+qjYMOLhLqhvXCjZ/ujVG0jajDzqXRTa83aunkUc6yInPwePmlEzxXo3YlRfrK
	 EDetmydMSbek7QiC/K36R+APFe0mVRDtpThIqraRPg1r0JPLmPBnTc0kvdqqG2EDWxiwI
	 LnLMlN7USzYfBINBij5MFccILjCCZZ/z/w71JgmIKrs7a8Ftw0F9oef72meBDcP3j1txR
	 AX8dz5d2GT81nHwP5zaPv8oHVkhpqTZMLMy4XGiEbNtAGqycJ8Ax5baEcZ7NgdJRhNw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=ziyao.cc;
	dkim=pass header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=fmG8oxgV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797070207;
	bh=OxVQd25PnR53TqRCHsIsFs8tMMf6WdYVH45WcMExPVQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k2M1nIittQYtXCPPxdS0b+Cqj94hY8KI1LV/mcOMDo2tIlzcmVfTbjR4ZxQZfL0+t
	 SXtZpoDe1S9qT6uRS+j9iAWD9CsXn4doBftDwCihpcbuKhSQzg0+x99BElJpzMZtaF
	 wtKLIqJIbbANjo0/EXqFN2Gi3ND6sH+NV2UbZtOWVCDZ2ku3wLcPzrdbdc7flMl4N8
	 EQY4dHO31zdPq6mqCtnrWuLJ67cp0IjBfmQE4jFZ6NzV+DoqRAH8wgGoz1qQE91vLR
	 zHAP79bCFKU8FWC2PdjsnOHyD4q4vUCWBAU5HRcCYRwwUU+pc3y4c18KthosbjnL4x
	 ZJbdCSMt9k4GQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 369B981223;
	Sat, 12 Dec 2026 10:10:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E1FCA325
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 10:10:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C8BDA81223
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 10:10:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 08p1zAPvaOMR for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 10:10:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DDD0681220
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=fmG8oxgV
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DDD0681220
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 10:10:03 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=fmG8oxgV5QcZmuEHw4qTHmL1TskwnK8hvlHtu44anWyu78jd9bl/eDIvcLC9RuStT/Zai+v1Iq3nf1+PwAXUb5sXdIrSqEvwCCMwNzzEiKgFG5kWyLL5FQ6Qm0b169ax5M+icUFvY63ow97cIC4jZJSGfkD+7XB+6OIxNt9vvRw=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=OxVQd25PnR53TqRCHsIsFs8tMMf6WdYVH45WcMExPVQ=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179707019207055.417225975930705; 
 Sat, 12 Dec 2026 02:09:52 -0800 (PST)
Date: Sat, 12 Dec 2026 10:09:42 +0000
From: Yao Zi <me@ziyao.cc>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>, Yao Zi <me@ziyao.cc>
Cc: u-boot@lists.u-boot-project.org,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH v8 08/20] LoongArch: CPU assembly routines
Message-ID: <ax0dZgHDCOMPzGZY@pie>
References: <20261207180800.860744-1-me@ziyao.cc>
 <20261207180800.860744-9-me@ziyao.cc>
 <72d01287-9f86-4d71-9b5c-65cff7bb9aab@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <72d01287-9f86-4d71-9b5c-65cff7bb9aab@gmx.de>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.49.42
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:02:33PM +0100, Heinrich Schuchardt wrote:
> On 12/7/26 19:07, Yao Zi wrote:
> > From: Jiaxun Yang <jiaxun.yang@flygoat.com>
> > 
> > start.S for initialisation, smp_secondary routine for
> > a spin-table like interface for secondary cpus.
> > 
> > Signed-off-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
> > Signed-off-by: Yao Zi <me@ziyao.cc>
> > Reviewed-by: Simon Glass <sjg@chromium.org>
> > ---
> > 
> > Changed since v7
> > - Explicitly disable paging and setup memory access types on entry
> > - Remove setup of direct mapping window
> > - Don't invoke enable_caches() from start.S, cache operations aren't
> >    really supported with this series
> > 
> > No changes since v3
> > 
> > Changed from v2
> > - Add copyright to cpu/cpu.c
> > - Drop unnecessary includes from cpu/cpu.c
> > - Drop "resetting..." message from reset_cpu()
> > - Fix misleading comment about t1 in start.S
> > - Remove "move sp, s0" after board_init_f_alloc_reserve from start.S
> > - Clean up whitespaces in start.S
> > 
> > Changed from v1
> > - Replace t6, which is volatile across C function boundaries, with s5
> >    to hold relocation offset in start.S
> > - Fix typo "CLear" in smp_secondary.S
> > ---
> >   arch/loongarch/cpu/Makefile        |   4 +
> >   arch/loongarch/cpu/cpu.c           |  17 +++
> >   arch/loongarch/cpu/smp_secondary.S |  55 ++++++++++
> >   arch/loongarch/cpu/start.S         | 166 +++++++++++++++++++++++++++++
> >   4 files changed, 242 insertions(+)
> >   create mode 100644 arch/loongarch/cpu/cpu.c
> >   create mode 100644 arch/loongarch/cpu/smp_secondary.S
> >   create mode 100644 arch/loongarch/cpu/start.S

...

> > diff --git a/arch/loongarch/cpu/start.S b/arch/loongarch/cpu/start.S
> > new file mode 100644
> > index 000000000000..60db1cad5e0e
> > --- /dev/null
> > +++ b/arch/loongarch/cpu/start.S
> > @@ -0,0 +1,166 @@
> > +/* SPDX-License-Identifier: GPL-2.0+ */
> > +/*
> > + * Startup Code for LoongArch CPU
> > + *
> > + * Copyright (C) 2024 Jiaxun Yang <jiaxun.yang@flygoat.com>
> > + */
> > +
> > +#include <asm-offsets.h>
> > +#include <config.h>
> > +#include <elf.h>
> > +#include <system-constants.h>
> > +#include <asm/addrspace.h>
> > +#include <asm/asm.h>
> > +#include <asm/loongarch.h>
> > +#include <asm/tlb.h>
> > +#include <asm/arch/entry-init.h>
> > +
> > +#define BOOTCORE_ID		0
> > +
> > +.section .text
> > +.globl _start
> > +_start:
> > +	/* Allow arch specific setup code for MCSR stuff */
> > +	entry_setup
> > +
> > +	/* Disable interrupt, enter direct addressing mode */
> > +	LONG_LI		t0, CSR_CRMD_IE | CSR_CRMD_DA | CSR_CRMD_PG	| \
> > +			    (MAT_SUC << CSR_CRMD_DACM_SHIFT)		| \
> > +			    (MAT_CC << CSR_CRMD_DACF_SHIFT)
> > +	LONG_LI		t1, CSR_CRMD_DA				| \
> > +			    (MAT_SUC << CSR_CRMD_DACM_SHIFT)	| \
> > +			    (MAT_CC << CSR_CRMD_DACF_SHIFT)
> > +	csrxchg		t1, t0, LOONGARCH_CSR_CRMD
> > +
> > +	/* Configure reset ebase */
> > +	la.pcrel	t0, exception_entry
> > +	csrwr		t0, LOONGARCH_CSR_EENTRY
> > +
> > +	/* Branch out for nonboot core */
> > +	csrrd		t0, LOONGARCH_CSR_CPUID
> > +	andi		t0, t0, CSR_CPUID_COREID
> > +	LONG_LI		t1, BOOTCORE_ID
> > +	bne		t1, t0, secondary_core_loop
> > +
> > +/*
> > + * Set stackpointer in internal/ex RAM to call board_init_f
> > + */
> > +call_board_init_f:
> > +	PTR_LI		t0, (SYS_INIT_SP_ADDR & STACK_ALIGN)
> > +	move		sp, t0			/* save stack pointer */
> > +/*
> > + * Now sp points to the right stack belonging to current CPU.
> > + * It's essential before any function call, otherwise, we get data-race.
> > + */
> > +
> > +call_board_init_f_0:
> > +	/* find top of reserve space */
> > +	PTR_LI		t1, 1
> > +	PTR_SLL		t1, t1, CONFIG_STACK_SIZE_SHIFT
> > +	PTR_SUB		a0, t0, t1		/* t1 -> size of one CPU stack */
> > +	bl		board_init_f_alloc_reserve
> > +
> > +	/* Set global pointer to u0 ($r21) */
> > +	move		u0, a0
> > +	bl		board_init_f_init_reserve
> > +
> > +	bl		probe_caches
> > +
> > +#ifdef CONFIG_DEBUG_UART
> > +	bl		debug_uart_init
> > +#endif
> > +
> > +	move		a0, zero		/* a0 <-- boot_flags = 0 */
> > +	la.pcrel	t5, board_init_f
> > +	jirl		ra, t5, 0		/* jump to board_init_f() */
> > +
> > +/*
> > + * void relocate_code(addr_sp, gd, addr_moni)
> > + *
> > + * This "function" does not return, instead it continues in RAM
> > + * after relocating the monitor code.
> > + *
> > + */
> > +.globl relocate_code
> > +relocate_code:
> > +	move		s2, a0			/* save addr_sp */
> > +	move		s3, a1			/* save addr of gd */
> > +	move		s4, a2			/* save addr of destination */
> > +
> > +/*
> > + *Set up the stack
> > + */
> > +stack_setup:
> > +	move		sp, s2
> > +	la.pcrel	t0, _start
> > +	PTR_SUB		s5, s4, t0		/* s5 <- relocation offset */
> > +	beq		t0, s4, clear_bss	/* skip relocation */
> > +
> > +	move		t1, s4			/* t1 <- scratch for copy_loop */
> > +	la.pcrel	t2, __bss_start		/* t2 <- source end address */
> > +
> > +copy_loop:
> > +	LONG_L		t5, t0, 0
> > +	PTR_ADDI	t0, t0, LONGSIZE
> > +	LONG_S		t5, t1, 0
> > +	PTR_ADDI	t1, t1, LONGSIZE
> > +	blt		t0, t2, copy_loop
> > +
> > +/*
> > + * Update dynamic relocations after board_init_f
> > + */
> > +fix_rela_dyn:
> > +	la.pcrel	t1, __rel_dyn_start
> > +	la.pcrel	t2, __rel_dyn_end
> > +	beq		t1, t2, clear_bss
> > +	PTR_ADD		t1, t1, s5		/* t1 <- rela_dyn_start in RAM */
> > +	PTR_ADD		t2, t2, s5		/* t2 <- rela_dyn_end in RAM */
> > +
> > +6:
> > +	PTR_L		t5, t1, PTRSIZE		/* t5 <-- relocation info:type */
> > +	PTR_LI		t3, R_LARCH_RELATIVE	/* reloc type R_LARCH_RELATIVE */
> > +	bne		t5, t3, 8f		/* skip non-RELATIVE entries */
> > +	PTR_L		t3, t1, 0
> > +	PTR_L		t5, t1, (PTRSIZE * 2)	/* t5 <-- addend */
> > +	PTR_ADD		t5, t5, s5		/* t5 <-- location to fix up in RAM */
> > +	PTR_ADD		t3, t3, s5		/* t3 <-- location to fix up in RAM */
> > +	PTR_S		t5, t3, 0
> > +8:
> > +	PTR_ADDI	t1, t1, (PTRSIZE * 3)
> > +	blt		t1, t2, 6b
> > +
> > +
> > +	/* Update exception entry */
> > +	la.pcrel	t0, exception_entry
> > +	PTR_ADD		t0, t0, s5
> > +	csrwr		t0, LOONGARCH_CSR_EENTRY
> > +
> > +clear_bss:
> > +	la.pcrel	t0, __bss_start		/* t0 <- rel __bss_start in FLASH */
> > +	PTR_ADD		t0, t0, s5		/* t0 <- rel __bss_start in RAM */
> > +	la.pcrel	t1, __bss_end		/* t1 <- rel __bss_end in FLASH */
> > +	PTR_ADD		t1, t1, s5		/* t1 <- rel __bss_end in RAM */
> > +
> > +clbss_l:
> > +	LONG_S		zero, t0, 0		/* clear loop... */
> > +	PTR_ADDI	t0, t0, LONGSIZE
> > +	blt		t0, t1, clbss_l
> > +
> > +
> > +/*
> > + * We are done. Do not return, instead branch to second part of board
> > + * initialization, now running from RAM.
> > + */
> > +call_board_init_r:
> > +	bl		invalidate_icache_all
> > +	bl		flush_dcache_all
> > +	la.pcrel	t0, board_init_r        /* offset of board_init_r() */
> > +	PTR_ADD		t4, t0, s5		/* real address of board_init_r() */
> > +/*
> > + * setup parameters for board_init_r
> > + */
> > +	move		a0, s3			/* gd_t */
> > +	move		a1, s4			/* dest_addr */
> > +	move		s0, zero		/* fp == NULL */
> > +	jirl		ra, t4, 0		/* jump to board_init_r() */
> > +
> 
> Nits.
> 
> Applying: LoongArch: CPU assembly routines
> .git/rebase-apply/patch:278: new blank line at EOF.
> +
> warning: 1 line adds whitespace errors.
> 
> Please, avoid empty lines at the end of files.
> 
> Best regards
> 
> Heinrich

Sure, will remove it in v10.

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
