Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE88606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 18:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0yzUx9v6;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Z7bw9N5N
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B036C4043C;
	Thu,  3 Dec 2026 18:59:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DBY8g5glw1VR; Thu,  3 Dec 2026 18:59:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1D15A40B1F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796324347;
	b=p2zadDkaUuJVx0zE5QLP+VQ/Rpf9Pg9wLYs5bBa4KCbX27m4HPLoDDuyuR3pGzQk24DP
	 l6ajSHKscqn0pWff2qCSe17em34zUz3jYCyIOAKFFw8L8if8UKY/wrjOC215Mx/bVpO1c
	 AoZ8J+qBKRqZGpLIBuR50jyXTlpPHeJp+pr1eW0J0pGdWBYFoa9fXeZDBkc/LHeMTN132
	 /ZWtdB9Ik2CMq3ypbIgunYpKSxhJ09Pl2Hxo9PBUiFEhFMQEqTMjlvR16axyD/NkqEzek
	 tEivJh7ZV61mQHzI6odsfZ4wlpfe/nguYXGwx6TG+tfDBRhAbnoLmvPc3jrrrn9h/IA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796324347;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TNmcpoo41EY0dhebUlelSNvwRrvJXBfLoV49f5wnIeQ=;
	b=qRxvi15Kut9WyJOzJ7ZWEWc49ZNQZgf8G0scKi9VR5HSDFpXoktCevZqjQcZ6xbhLm5B
	 NEQWAoyRObDhHCSMM/JbLfUpPuU/sv88eqFbAZWV2ZCFwmAzFgL6gh8hbLCCHDGJdl1Rl
	 WZV2kZLO2oCLBGiaiuOgT6C2w6aRpkFGYtFBf3YQF2S35Y53fWtHWfZL9lqSMPhdaRfDi
	 X2bdVPthRz340JWO5UKnwVwgC6zappNplMDaw4DDrM+3/EcrhIkt0EOKHwk3EzPpUmTBo
	 LvnTGUgXxPCd726J77vmCbB1XgtotmS4zUUgrirBZn8gRIrpHvFLwYMlIXl/fMA2XVg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.tenstorrent.com;
	dkim=pass header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Z7bw9N5N;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796324347;
	bh=TNmcpoo41EY0dhebUlelSNvwRrvJXBfLoV49f5wnIeQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0yzUx9v6h7SP8TwEN2s8+xRes4HfInE4Iw2kSOA31vdbd2Lpa8FA85LXp2hjuOfir
	 d7pxcnva+uMJ2Y/79JsZibLyZMEYMdC43K2vJVFMIvOzsUhA3Fdrs58LTnjIBsdTYh
	 pKOQMJ/ZbNj+qwnGvuR6c9+fmFCcPtloyogyLp1Hm1fTjA3tc3dtw62HYtXhhnnzJy
	 7pJEPVVH4EkgclZYmjajy7n2hwBmwJyDQEwuUXNakc+hXLNG770/7jxl/d950RB/mg
	 L05HmnJMJAbejkSL+/GhIjmD3gUJK3tJJzwKDN407Ieyg3z1rJ+NEJhOuT8t4GBGKN
	 CY3lcY3TgygVA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1D15A40B1F;
	Thu,  3 Dec 2026 18:59:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D048A2C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:59:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C1FCA40AC7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:59:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y2SmsBV4te6D for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 18:59:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 217E740AC6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::112e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112e; helo=mail-yw1-x112e.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=Z7bw9N5N
Received: from mail-yw1-x112e.google.com (mail-yw1-x112e.google.com
 [IPv6:2607:f8b0:4864:20::112e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 217E740AC6
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:59:03 +0000 (UTC)
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-8b0d126f631so860407b3.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 10:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796324343; x=1796929143;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TNmcpoo41EY0dhebUlelSNvwRrvJXBfLoV49f5wnIeQ=;
 b=Z7bw9N5NpokShFA/A3gzZ8dcvs6QxG/kVZQczdljOLptpuzAHYsv9ka7sXldjyNpil
 s67u4df0t+23g94dJTT9H7nAB7SHmy7yS9b3ipY4UZdc4GrriAlBrG1RGqxFSp9SGO5X
 ueTwau9wFTSaSU1qwj3nWt7fPhIPqp0w8mNAfqNRrII2psThJXiyESvPHJMPjusw3Tei
 gQB65DEbfBb1WtD+qwaQMdb76KUYkVva3nEcqFG/+GI2v+szcE0HS2gFz4SirvBS/fh+
 UTe918b/BDCWE9d8275ir6b0BENVFHWiQKLzRTtNWv5AAp265ONt7BZh2oi2bG/aOxnf
 DOqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796324343; x=1796929143;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TNmcpoo41EY0dhebUlelSNvwRrvJXBfLoV49f5wnIeQ=;
 b=BDDyQmnukBllBLCVGTPrEv1TaaD/fS5Qv9vw4QlnESHJNq3JbCh73hHw0PlZpcaW0m
 8OdcFMD9TzaEeO/knTnVSJG6+Me4srLLYvOcHXFhZvDfb91kci82n9vbtsmpPHoGlWf0
 IkhZIFwjoUNSyA1z6V5CPU2X8+p/aOdLa/RGp3p8utym6e4fqWjnpZ3M/v1Qf9N/LjKD
 h3O5av2vVnonOQf0om9+jXvfkDw1fHGWB83HFFd//Ygzo7HhnvfICokhJ78Qpb0Q850/
 AWLRcqRNkOP13ojGQgrGOVnHU+dKXfzsd5UxeO8//nq+HgBWQSSmjPxfyJLnPioleLxR
 DAjg==
X-Gm-Message-State: APuU4Z9VOre9oudrlXSgYU2J7mIfGva4Vv3tJ50KA7FGJHMoFESwoai1
 AgsBB88fFnVZqM6aZZWfVD725972RB7svgygKVnV7OPb4yffxJeuyFeYUpV/7/0TVm4=
X-Gm-Gg: AZFdTZdj3v/FfloVu1qQNfGuNp6A3F6J8sdTfsmnK4LGLyQOJAGBmAeKTUdTW45ciFD
 RKD3Q+DEZ9+6MIaMU8raXl4gQ2CzBi8/ywEsPfoHhKxhuvkTYB4nAKfyUQk73T3G44gL0ii4FK8
 VarbU1LY4gj9xKsLUSYBR2X6WQjQkpTAkrFD+PyF/jCUQGNe1JUQAB2mlmndFhpyCuuC33wf+eH
 qMnHnBK8oBKIlEDQeSSTVLAuA7IXlGOeO+ykAoykNhUoKeX4kJ0pPXrO6FPXx68jhOndlAKJ2ir
 iRsrTYEQldwM3ti6OhvmaEqR3foUw+TEfcS5fEuQRbr047ISFlBxFmH6V88FZZ2+kz0sjjnepZs
 UHf0Fx1qbAxNiGoP227f1hkCTP5AfU9EQJ4mknLFA2oLxlQxTcacQYm+veJcyqH1NSrC89LQ6Cc
 fWVfgtXNKIEogm38kxx4rSbpUhAZE9u/VH5caMdFLauGg9WgCuOhzXz7wKesJDzKiJEc+B1E1zz
 fqlRdi3xmR9zdMuyHXXKlu+pr7EtHjMwnNrxS8orW7OJpePhNxRh8YD7IW/1xoGEiY/po5Sp+5f
 hkRQFza8dA71yeIAZw0B04xauNB+SuOdOkiSpfKU+hzDDtga/qyrcttqKea/TC5wqqwx
X-Received: by 2002:a05:690e:128a:b0:675:47ba:2183 with SMTP id
 956f58d0204a3-67df44205a0mr22902128d50.53.1796324342669; 
 Thu, 03 Dec 2026 10:59:02 -0800 (PST)
Received: from toolbox ([12.55.13.134]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52028c7f5sm178504197b3.12.2026.12.03.10.59.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 10:59:02 -0800 (PST)
Date: Thu, 3 Dec 2026 12:58:46 -0600
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Romain Caritey <romain.caritey@microchip.com>
Cc: u-boot@lists.u-boot-project.org, Leo Liang <leo.liang@sifive.com>, 
 Tim Ouyang <tim609@andestech.com>, Yao Zi <me@ziyao.cc>,
 Tom Rini <trini@konsulko.com>, 
 charles.perry@microchip.com, mamemaria.mbaye@microchip.com
Subject: Re: [PATCH 0/4] riscv: support running U-Boot proper at any address
Message-ID: <cpe2tvkbqafdvnyxituelarhabmj722lm66utngeutihyxyeb4@ope6uxyvtisq>
References: <20261117235433.3601945-1-romain.caritey@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117235433.3601945-1-romain.caritey@microchip.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 17, 2026 at 03:54:09PM -0800, Romain Caritey wrote:
> U-Boot proper on RISC-V must currently be loaded and run at
> CONFIG_TEXT_BASE. This series adds a POSITION_INDEPENDENT option, as on
> ARM, so that it can be run from another address, for instance when the
> previous stage does not load it at a fixed place.
> 
> This is needed for the Microchip PIC64 SoC [1], which has two
> clusters running U-Boot from different addresses. With this series, a
> single U-Boot build can run on both clusters, instead of one build per
> cluster with a different CONFIG_TEXT_BASE.
> 
> Patch 1 replaces la by lla in start.S. With -fpic, la loads the address
> from the GOT, which only holds the right value once relocations have
> been applied.
> 
> Patch 2 adds a checkriscvreloc build check, modelled after
> checkarmreloc, to make sure only R_RISCV_RELATIVE relocations are
> generated. This is the case for every configuration with -static -pie.
> 
> Patch 3 moves the .rela.dyn processing to a subroutine and drops the
> unused symbol-based branch, so that it can be called twice.
> 
> Patch 4 adds POSITION_INDEPENDENT, INIT_SP_RELATIVE and
> SYS_INIT_SP_BSS_OFFSET: start.S fixes the relocations for the run-time
> address before any C code runs, including board_init_f_alloc_reserve()
> and harts_early_init(), and computes the early stack pointer from
> __bss_start. The first hart to enter _start applies the relocations,
> the other harts wait for it to be done.
> 
> Note on Kconfig: POSITION_INDEPENDENT, INIT_SP_RELATIVE and
> SYS_INIT_SP_BSS_OFFSET are now defined in both arch/arm/Kconfig and
> arch/riscv/Kconfig, with the same meaning but different dependencies.
> I kept them per architecture to keep this series contained to RISC-V.
> They could be unified in a shared place (for instance a common Kconfig
> with per-architecture dependencies) as a follow-up, if preferred.
> 
> Tested on QEMU virt with OpenSBI fw_jump (S-mode) and in M-mode, with
> 1, 4 and 8 harts, using qemu-riscv64_smode_defconfig and
> qemu-riscv64_defconfig + POSITION_INDEPENDENT:
> - loaded at CONFIG_TEXT_BASE (no fixup needed),
> - linked at 0x80400000 and loaded at 0x80200000,
> - linked at 0x0 and loaded at 0x80200000,
> - M-mode linked at 0x80100000 and loaded at 0x80000000.
> All reach the prompt; bdinfo, env and bootefi hello behave as with a
> non-PIE build. A harts_early_init() calling through a function pointer
> in .data, which crashed with the fixup placed after it, now boots.
> Builds without POSITION_INDEPENDENT are unchanged.
> 
> Also tested on hardware, on a Microchip PIC64 HPSC [1] board in
> unified mode with 8 harts.
> 
> Romain Caritey:
>   riscv: start.S: use lla instead of la
>   riscv: check that only R_RISCV_RELATIVE relocations are generated
>   riscv: start.S: move .rela.dyn processing to a subroutine
>   riscv: add support for POSITION_INDEPENDENT
> 
>  Makefile               |  10 +++
>  arch/riscv/Kconfig     |  35 +++++++++
>  arch/riscv/config.mk   |   5 ++
>  arch/riscv/cpu/start.S | 163 +++++++++++++++++++++++++----------------
>  common/board_f.c       |   3 +
>  5 files changed, 152 insertions(+), 64 deletions(-)

Trying to build this series (qemu-riscv64_smode_defconfig with
CONFIG_POSITION_INDEPENDENT=y added to it) with a distro toolchain
(gcc-riscv64-linux-gnu v13 from ubuntu 24.04) doesn't seem to produce a
relocatable build. The checkriscvreloc makefile target fails.

u-boot contains unexpected relocations: R_RISCV_64
R_RISCV_RELATIVE
make[1]: *** [Makefile:2522: checkriscvreloc] Error 1

$ readelf -r build/u-boot | grep -i RISCV_64        
0000802010d0  00bd00000002 R_RISCV_64        0000000080201118 efi_runtime_services + 0         
000080201108  001800000002 R_RISCV_64        0000000080201108 efi_events + 0                   
000080201110  001800000002 R_RISCV_64        0000000080201108 efi_events + 0                   
0000802dd648  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802dd680  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802dd6b8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802dd6f0  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802dd728  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802dd760  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802dd798  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802dd7d0  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802dd808  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802dd840  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802dd878  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802dd8b0  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802dd958  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802dda80  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802ddab8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802ddaf0  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802ddb28  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802ddb60  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802ddb98  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802ddbd0  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802ddc08  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802de050  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802de088  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802de670  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802de6a8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802de6f8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802de730  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802de768  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802f3bf8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802f3c30  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802f3cd8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802f3d10  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802f3df0  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802f3e28  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802f3e60  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802f3f08  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0        
0000802f3f40  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                    
0000802f3f78  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                    
0000802f3fe8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                    
0000802f4058  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                    
0000802f4090  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                    
0000802f4100  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                    
0000802f41a8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                    
0000802f4218  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                    
0000802f4288  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                    
0000802f42f8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                    
0000802f4368  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                      
0000802f43a0  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                      
0000802f4410  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                      
0000802f4448  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                      
0000802f4480  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                      
0000802f4560  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                      
0000802f4598  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                      
0000802f45d0  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                      
0000802f4608  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                      
0000802f4678  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f46b0  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f46e8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4758  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4790  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f47c8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4918  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4950  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4988  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f49c0  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f49f8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4a30  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4a68  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4aa0  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4ad8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4b10  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4b48  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4b80  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4bb8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4bf0  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4c28  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4c98  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4d08  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4d40  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4d78  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4e20  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4e58  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4f00  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4f38  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f4f70  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f5018  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f5088  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f5130  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f5168  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f51a0  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f51d8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f5210  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f5248  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f5280  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f52b8  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f52f0  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802f5328  00f500000002 R_RISCV_64        0000000080220e7c cmd_always_repeatable + 0                                        
0000802ddc98  007000000002 R_RISCV_64        000000008020ce80 eficonfig_process_quit + 0                                       
0000802ddce0  007000000002 R_RISCV_64        000000008020ce80 eficonfig_process_quit + 0                                       
0000802ddd40  007000000002 R_RISCV_64        000000008020ce80 eficonfig_process_quit + 0                                       
0000802e2e58  00c800000002 R_RISCV_64        00000000802a78a8 efi_block_io_guid + 0                                            
0000802e2e60  00c800000002 R_RISCV_64        00000000802a78a8 efi_block_io_guid + 0                                            
0000802e3040  002e00000002 R_RISCV_64        00000000802e3040 efi_obj_list + 0                                                 
0000802e3048  002e00000002 R_RISCV_64        00000000802e3040 efi_obj_list + 0                                                 
0000802e33a0  00bf00000002 R_RISCV_64        00000000802a78f8 efi_global_variab[...] + 0                                       
0000802e33b8  00bf00000002 R_RISCV_64        00000000802a78f8 efi_global_variab[...] + 0                                       
0000802e3430  00bf00000002 R_RISCV_64        00000000802a78f8 efi_global_variab[...] + 0                                       
0000802e3448  00bf00000002 R_RISCV_64        00000000802a78f8 efi_global_variab[...] + 0                                       
0000802f3ce0  002b00000002 R_RISCV_64        000000008020b44c do_bootd + 0                                                     
0000802f3d18  002b00000002 R_RISCV_64        000000008020b44c do_bootd + 0                                                     
0000802f4098  010400000002 R_RISCV_64        00000000802125c6 do_dhcp + 0                                                      
0000802f4df0  00d900000002 R_RISCV_64        0000000080228548 do_reset + 0                                                     
0000802f5170  004100000002 R_RISCV_64        00000000802125be do_tftpb + 0

This error comes up even when I don't enable
CONFIG_POSITION_INDEPENDENT.

Builds with newer gcc 16 based toolchains don't have this issue.

> 
> [1] https://www.microchip.com/en-us/products/microprocessors/64-bit-mpus/
> 
> 
> base-commit: 6201222134cd704b5717211fc917e2ca6263577a
> -- 
> 2.47.3
> 
