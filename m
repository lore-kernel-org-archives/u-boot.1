Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86D2606A32C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 11:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=exy+Exqu;
	dkim=pass (2048-bit key, unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256 header.s=s2025 header.b=FkDNbZv3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7983660816;
	Fri,  4 Dec 2026 11:10:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wMTvA1rItRV7; Fri,  4 Dec 2026 11:10:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A622A60650
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796382642;
	b=RnCAJ7A6Zz4EV6AjGey78q4T8ANWGzBBL+xjm+2tmwRErXvkh16diK8OnXL1C6hHWFTM
	 MqSoAWr2jv21mdjXAc5xTWZL1uLvlo0p/Ma8gjZdTnKm4dPK/5LEdNRicnVbkpfXLRg0g
	 dx7STJI81UWKHuqXfxESRbKeuFJ8kLy63xqZ6Ak3ZW1Jkozz2IeZAOD9VXtM85toKyjjD
	 ER/09dp9PNm9jDPWo8ACAlDd8rlqx6hWR9hp5+FqOfn2ym9zEEZPql9XSh4hGiA4fhbQR
	 hhqUnBDEnILIIG6bnUs6U8obs0QKDcVUyrc4dVT5I7biiUzi5puM7BAOi1GXtURh5wQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382642;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qoIXvi9uoYEVgHiHhjiqySx11S9cxfvVXpevTXPwCLo=;
	b=oyUngyHWZUXjK6PXGeiwavHGKQvzUddqOXwMVFQ/K4HdZ16Q1WwdFdO0KzEL7vzbDil+
	 bT3r0Ntyolch4fSd4rUYDXsmefwKB0ASaVY0UIohY4zRLOkecurMveBels0f7ls3jLANP
	 A+kjISFpq4KexW7TX7lc77CHPZjBQpF+pUzUA3sIYwJY6+hjcroRrPEpdq3EKQPWXhhSc
	 KeO2wGiG+jhW/jDogMpbX4mpZealTsJVKkmrGtEsa+4akRQjnKB26uS4j+AoM5h8N6wjd
	 1zastrN/7oq0S38nYtbYa+yxA2lVnLXZFeD1JdHNlqK/SSSvq9rd//ILQ9WWG0KuBzQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796382642;
	bh=qoIXvi9uoYEVgHiHhjiqySx11S9cxfvVXpevTXPwCLo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=exy+ExquLgdzgBsKkDSxKzIhzcd3Nu8v5mwsIKVcDFm9x6nHLmCH3yT1wBqbYsvk6
	 oroY93iFjZYzuFluN19HOkcRaFurFqcd3Ef7JrYuTMGJRRwva46ByXf6qnKYkvbC/2
	 nTmiJGiikgQM4nsQy2ELKMA5fMQ+6RyVWtSeb+FVIMg0IKRmYac5/L8IanRJKcJaSD
	 mvvmWq+px3Q1FXrANw/NKvRGXyG2osDCL/KEXCUd/Om4IzegpNI+vxo/tF/slpJtfl
	 ENJfWDd2dEf/OdlLPj2tIqFgV6b/8epgGp0kTrvJrrCAzrjECUENyy1bqGj3CyX0xG
	 ANtsLdAJiO1aQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A622A60650;
	Fri,  4 Dec 2026 11:10:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 281A59BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 11:10:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0AB8B40BEE
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 11:10:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bq7IqRFKeT-A for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 11:10:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C1FD540C08
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=116.202.128.144
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.202.128.144;
 helo=freeshell.de; envelope-from=e@freeshell.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=freeshell.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256
 header.s=s2025 header.b=FkDNbZv3
Received: from freeshell.de (freeshell.de [116.202.128.144])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C1FD540C08
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 11:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=freeshell.de;
 s=s2025; t=1796382612;
 bh=qoIXvi9uoYEVgHiHhjiqySx11S9cxfvVXpevTXPwCLo=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=FkDNbZv3y/sVOqwRETh1DIoeJEGHH9w3s4zlEoGk5G9hUVUhNbHOEfWIpj9X2bJuk
 9WdRS/tCsemzEsbk9O4Grgb6b3QF89GmvaY1BYg6KY1KQqNgvUE8cpKLAgkO31iiHf
 nnbmS6yKa0CcSryqv+0q1sOV5rcwuGrhjIHkIaU9LG/tLdW5NjM9IeM6fheCaxKLhQ
 cJST7c6n5yqHUM0o8jP0+9TL8z+bK2lzaReFQqHcEoyn8nZ9B3agxeLTO+VOxMD1tB
 iL009GuAfam2glHDIkkYVAusRKU/39oH1DnWr2aI+NuPX8a3PcURFcJzyg+eOpgk4e
 Y57i0n5eeXIPQ==
Received: from [IPV6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc] (unknown
 [IPv6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc])
 (Authenticated sender: e)
 by freeshell.de (Postfix) with ESMTPSA id 0F0E5B22013A;
 Fri,  4 Dec 2026 12:10:10 +0100 (CET)
Message-ID: <c8bd8b8a-b0cc-4a87-989d-e8007874620e@freeshell.de>
Date: Fri, 4 Dec 2026 03:10:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] riscv: Mark M-IMSIC and M-APLIC nodes as reserved in
 DT passed to next stage in S mode
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, Yao Zi
 <me@ziyao.cc>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Tom Rini <trini@konsulko.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
References: <20261203-mimsic_maplic_fixup-v4-1-41acf30f9b68@oss.tenstorrent.com>
Content-Language: en-US
From: E Shattow <e@freeshell.de>
In-Reply-To: <20261203-mimsic_maplic_fixup-v4-1-41acf30f9b68@oss.tenstorrent.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anirudh,

On 12/3/26 08:56, Anirudh Srinivasan wrote:
> When U-Boot is running in S mode, the DT passed to the next S mode stage
> can either be the bundled in DT U-Boot and the previous M mode stage
> use, or be loaded by U-Boot from some boot media. In the former case,
> the M mode stage can fix up the DT to disable the M-IMSIC and M-APLIC
> nodes on an AIA system (for example, OpenSBI does this fixup). These
> controllers are to be managed by M-mode software, so this is done to
> prevent S mode software from trying to probe them.
> 

The way it reads now (in my point of view) is as:

"M-IMSIC and M-APLIC controllers are to be managed by M-mode software,
and so enforce any M-mode M-IMSIC and M-APLIC nodes are effectively
status 'reserved' in S-mode U-Boot with a fixup to the received control
Fdt from preceding M-Mode software (e.g. OpenSBI). Enforce again this
same fixup when entering the next S-mode kernel to prevent S-mode
software from trying to probe them."

Is my reading of this an accurate description of the fixup after your
changes?

> This fixup doesn't happen in the latter case because U-Boot loads a
> fresh DT from boot media. Add a fdt fixup to do this, marking these
> nodes as reserved. This gets rid of prints like this during linux boots.

> 
> [    0.000000] riscv-imsic: interrupt-controller@a0000000: no parent irqs available
> [    0.000000] riscv-imsic: interrupt-controller@a0000000: failed to setup state (error -22)
> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@a0000000 ((____ptrval____)), parent (____ptrval____)
> 
> [   10.727605] platform cc000000.interrupt-controller: deferred probe pending: platform: supplier a0000000.interrupt-controller not ready
> 
> Reviewed-by: E Shattow <e@freeshell.de>
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
> Changes in v4:
> - Mark nodes as reserved instead of disabled
> - Added blank lines for readability
> - Check if APLIC/IMSIC nodes are enabled before reserving them
> - Reorder node disabling blocks so that APLIC-only config is disabled at the end
> - Checkpath warning about fdtdec_get_is_enabled() can be ignored as we aren't modifying
> the live DT that u-boot is using
> - Link to v3: https://patch.msgid.link/20261119-mimsic_maplic_fixup-v3-1-e028e28fb958@oss.tenstorrent.com
> 
> Changes in v3:
> - Reword commit title to say M-APLIC/M-IMSIC and drop references to M Mode to avoid any confusion
> - Link to v2: https://patch.msgid.link/20261119-mimsic_maplic_fixup-v2-1-e29e04bf1b76@oss.tenstorrent.com
> 
> Changes in v2:
> - Rename riscv_aia_mmode_aplic_imsic_fixup to riscv_aia_mimsic_maplic_fixup
> - Drop most references to OpenSBI/Linux in commit message and just use M-mode/s-mode software
> - Link to v1: https://patch.msgid.link/20261118-mimsic_maplic_fixup-v1-1-52dea8f39779@oss.tenstorrent.com
> ---
>  arch/riscv/lib/fdt_fixup.c | 94 ++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 94 insertions(+)
> 
> diff --git a/arch/riscv/lib/fdt_fixup.c b/arch/riscv/lib/fdt_fixup.c
> index 6dfd1a2d5b8..09b6e122cb2 100644
> --- a/arch/riscv/lib/fdt_fixup.c
> +++ b/arch/riscv/lib/fdt_fixup.c
> @@ -117,6 +117,93 @@ int riscv_board_reserved_mem_fixup(void *fdt)
>  	return 0;
>  }
>  
> +/**
> + * riscv_node_handles_mmode_external_interrupts() - Check if interrupt controller handles M-mode
> + * external interrupts
> + * @fdt: Pointer to the device tree
> + * @offset: Offset of node in DT to check
> + *
> + * Return: true if controller handles M-mode external interrupts IRQ_M_EXT (11), else false
> + */
> +static bool riscv_node_handles_mmode_external_interrupts(void *fdt, int offset)
> +{
> +	int i, len;
> +	const fdt32_t *interrupts_extended = fdt_getprop(fdt, offset, "interrupts-extended", &len);
> +
> +	/*
> +	 * Each entry is <phandle irq>. The phandle points to a riscv,cpu-intc
> +	 * node, whose DT binding sets #interrupt-cells = <1>, so each entry is
> +	 * 2 cells.
> +	 */
> +	if (!interrupts_extended || !len || len % (2 * sizeof(u32)))
> +		return false;
> +
> +	for (i = 1; i < len / sizeof(u32); i += 2) {
> +		if (fdt32_to_cpu(interrupts_extended[i]) == IRQ_M_EXT)
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
> +/**
> + * riscv_aia_mimsic_maplic_fixup() - Mark M-APLIC and M-IMSIC nodes in DT as reserved
> + * @fdt: Pointer to the device tree in which nodes are to be fixed up
> + *
> + * On RISC-V AIA systems, M-mode software manages the M-APLIC and M-IMSIC.
> + * If S-mode U-Boot loads a device tree from boot media, the DT nodes for these
> + * could still be enabled, so fixup the DT to mark these nodes as reserved before passing
> + * it to the next S-mode stage.
> + *
> + * Return: 0 on success or error otherwise.
> + */
> +static int riscv_aia_mimsic_maplic_fixup(void *fdt)
> +{
> +	int offset, err;
> +
> +	/* Mark M-IMSIC in APLIC-IMSIC configuration as reserved */
> +	fdt_for_each_node_by_compatible(offset, fdt, -1, "riscv,imsics") {
> +		if (riscv_node_handles_mmode_external_interrupts(fdt, offset)) {
> +			if (fdtdec_get_is_enabled(fdt, offset)) {
> +				err = fdt_setprop_string(fdt, offset, "status", "reserved");
> +				if (err < 0)
> +					return err;
> +			}
> +		}
> +	}
> +
> +	/* Mark M-APLIC in APLIC-IMSIC configuration as reserved */
> +	fdt_for_each_node_by_compatible(offset, fdt, -1, "riscv,aplic") {
> +		int len, imsic_offset;
> +		const fdt32_t *msi_parent = fdt_getprop(fdt, offset, "msi-parent", &len);
> +
> +		if (msi_parent && len >= sizeof(fdt32_t)) {
> +			imsic_offset = fdt_node_offset_by_phandle(fdt, fdt32_to_cpu(*msi_parent));
> +			if (imsic_offset >= 0 &&
> +			    riscv_node_handles_mmode_external_interrupts(fdt, imsic_offset)) {
> +				if (fdtdec_get_is_enabled(fdt, offset)) {
> +					err = fdt_setprop_string(fdt, offset, "status", "reserved");
> +					if (err < 0)
> +						return err;
> +				}
> +			}
> +		}
> +	}
> +
> +	/* Mark M-APLIC in APLIC only configuration as reserved */
> +	fdt_for_each_node_by_compatible(offset, fdt, -1, "riscv,aplic") {
> +		if (riscv_node_handles_mmode_external_interrupts(fdt, offset)) {
> +			if (fdtdec_get_is_enabled(fdt, offset)) {
> +				err = fdt_setprop_string(fdt, offset, "status", "reserved");
> +				if (err < 0)
> +					return err;
> +			}
> +		}
> +	}
> +
> +	return 0;
> +}
> +
>  #ifdef CONFIG_OF_BOARD_FIXUP
>  int board_fix_fdt(void *fdt)
>  {
> @@ -165,5 +252,12 @@ int arch_fixup_fdt(void *blob)
>  	if (err < 0)
>  		return err;
>  
> +	/* Mark M-IMSIC and M-APLIC nodes as reserved when we're not in M-mode */
> +	if (!CONFIG_IS_ENABLED(RISCV_MMODE)) {
> +		err = riscv_aia_mimsic_maplic_fixup(blob);
> +		if (err < 0)
> +			return err;
> +	}
> +
>  	return 0;
>  }
> 
> ---
> base-commit: 83b1ec64ede9998566e6a82b22848c20a33f4aff
> change-id: 20261118-mimsic_maplic_fixup-051bd38d0985
> 
> Best regards,
> --  
> Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> 

-E

