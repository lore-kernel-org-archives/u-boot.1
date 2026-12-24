Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0828606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 01:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=g6lkuRBX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgkJafJa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 25B8E60BA4;
	Thu, 24 Dec 2026 01:24:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1pmlEhpid0e5; Thu, 24 Dec 2026 01:24:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2953860B51
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798075461;
	b=roTqeKIWveXk5J4Z+xB2CcIFTL9PCjGnzjVOD/efUkXXPz9lhkkJQC4NX6PttRyOB9A/
	 g+FdndMRUNAFOwhP48uWBsobVTDch8YjTCPKbq4JxoMmvBv+vsv7k58y1MCk9V/s77PDF
	 k/30ph+3XotLFQXLdk0uBVjzxK/o57GUA78MELdf6twuLujGEJii2xuDimO8bQOXfUuwF
	 xIihgqaCAw2VFJrQPs5JHOk9KpXQb1nD+Rymn1M6ej6fqc3EuwvWLJ1/aaB2q0enhnotA
	 flis4ye9MiFy6wqxOL7HvyHCwrtOMAwGAr9WUB2Fia/f8w5j/O+RkbZht7iKD0z2fEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798075461;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J03r4KZpYiq4MROPoG7TyOx1NGQeyXT7z+0wQZPzkhQ=;
	b=sy4FNfUdtJqotcaZ7boLbUwbQEuGJAuyIxawuIYrbS9ie7zW4E85UpYE9pZo97ZUUbJK
	 qOscMBb7/FQUqQPnmTlp7njfKHJm6hr5vwikSAJMde3IQS7GdCUEO2EO3m71QtnBrmwNo
	 HPkkJJiRaii3HDVLtoBOOFJTdg5ojAXyvEc5rXkby7LZWBZS8itEXnxwFmV+hQlH1D0FO
	 c5MyfSWHVTxMgs1xu65Iea9HPNa/5yANz3INR0YeQDXPSLuu6P/4e0dcpjRhZIbXDQIfk
	 pkbuN9ux+CmwiaK15rVQUNcRC66QxU8U07HApYm2BMwPomb27firffNhECtLt3p06ig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798075461;
	bh=J03r4KZpYiq4MROPoG7TyOx1NGQeyXT7z+0wQZPzkhQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g6lkuRBXquWtfabYuyNnK3994g38daaOPXt5KLRY9pNPGKSAOwvSNIMxPy5v2F66Y
	 tuAjyUcncR9grBf1/ahDrmN5L2PfeKRLsLgMjZKHBV7fcuDVhECR4Z9LHhlwX9pDVN
	 72cZ1bjQj6NVCsXWY6BUFurm8tlFjRIC70+/OaGZ5p2SYHIsjdvmWNOGIP3GSwQh2u
	 63r8ZkR9Kr0dEs2KG6jx7+Z0DGJ9rGwzKYS9bzlIs3o7IWjrqczs3+i/CpifeiqUJc
	 eLxOVzHLclLy2tJ3ec2KOAOg8vGdcT8FR8h9wnXjoo0ScvP18pkdLY/6XlEZ4gw0SK
	 iE/yE7rSZJQog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2953860B51;
	Thu, 24 Dec 2026 01:24:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8F8C26C
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 01:24:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 75536400FF
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 01:24:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gqhxseyMUshz for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 01:24:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9777B4008F
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=MgkJafJa
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9777B4008F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 01:24:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 767A844123;
 Thu, 24 Dec 2026 01:24:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2D3A1F000D9;
 Thu, 24 Dec 2026 01:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798075457;
 bh=J03r4KZpYiq4MROPoG7TyOx1NGQeyXT7z+0wQZPzkhQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=MgkJafJaGteQu0mW21vvlqa8bfEy+D1IGka+Yh7Oy8Z+IV8UqmYPRX0XycLw1wuNY
 szWH8xadIQemn6JygIaO5tmd+0GO86NrPjPWkcW6y+WygL/RWIEzUnhe9g82TTTNwG
 LWoC82pD1bk2XHHzqDYQ4Me7zjq4wg105TZK1MIm3t67HQ8YEMNsftO4pQxln8yS6s
 PvVGcU14GJBlUBlDJ//4R/l9WGNcGV06F2ObGjxdqrkRBuQF05/ETj3bSFK1yp1lkW
 Ha/QHWQn620aNCvHFHycTirzPzRyZv3l7qt1xynQJbpGmmiBcWlYvoWVwZKoy3JMXe
 66X44LWZPiuyg==
Date: Thu, 24 Dec 2026 01:24:14 +0000
From: Yixun Lan <dlan@kernel.org>
To: Zhouqi Jiang <luojia@rustsbi.com>
Cc: u-boot@lists.u-boot-project.org, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Yao Zi <me@ziyao.cc>,
 Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Kongyang Liu <seashell11234455@gmail.com>,
 Huan Zhou <pericycle.cc@gmail.com>, u-boot-spacemit@groups.io,
 contact@rustsbi.com
Subject: Re: [PATCH v2] riscv: spacemit: k1: Use the generic
 cleanup_before_linux()
Message-ID: <20261224012414-GKA2177@kernel.org>
References: <D2E094145C5CB5F5+20261223121442.1725277-1-luojia@rustsbi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <D2E094145C5CB5F5+20261223121442.1725277-1-luojia@rustsbi.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zhouqi,

On 20:14 Wed 23 Dec     , Zhouqi Jiang wrote:
> K1 overrides cleanup_before_linux() with an empty function. This
> skips the fence.i needed to fetch newly written instructions when
> go or booti reuses an address previously executed by the same hart.
> 
So previously we didn't hit this, because no one wrote to that
address before which used by "go or booti"?

> Drop the override so the generic RISC-V implementation synchronizes
> instruction fetch via cache_flush().
> 
I think the generic implementation - cache_flush() is better then
your v1, which takes care of both i-cache and d-cache ..

> Fixes: 1cd239f44438 ("riscv: spacemit: bananapi_f3: initial support added")
> Signed-off-by: Zhouqi Jiang <luojia@rustsbi.com>
Looks good, with

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
> Changes in v2:
> - Drop the K1 override in favor of the generic implementation and
>   move the test results below the commit message, as Yao Zi suggested.
>   https://lore.kernel.org/u-boot/ayrQv2-auM44kkqw@pie/
> 
> On a K1 MUSE Card running OpenSBI v1.9, I overwrote two instructions
> on hart 0 and called do_go_exec() in S-mode. The empty hook gave
> stale results in all 4096 trials. The generic hook gave none.
> 
> After booti relocated Linux 6.6.63, I primed the entry point with
> a routine returning 85 and restored the Image header. The old code
> returned 85. With the generic hook, Linux reached /init.
> 
>  arch/riscv/cpu/k1/Makefile | 1 -
>  arch/riscv/cpu/k1/cpu.c    | 9 ---------
>  2 files changed, 10 deletions(-)
>  delete mode 100644 arch/riscv/cpu/k1/cpu.c
> 
> diff --git a/arch/riscv/cpu/k1/Makefile b/arch/riscv/cpu/k1/Makefile
> index bad4f4cf4..6f523735b 100644
> --- a/arch/riscv/cpu/k1/Makefile
> +++ b/arch/riscv/cpu/k1/Makefile
> @@ -3,4 +3,3 @@
>  # Copyright (c) 2024, Kongyang Liu <seashell11234455@gmail.com>
>  
>  obj-y += dram.o
> -obj-y += cpu.o
> diff --git a/arch/riscv/cpu/k1/cpu.c b/arch/riscv/cpu/k1/cpu.c
> deleted file mode 100644
> index 41a4a1b95..000000000
> --- a/arch/riscv/cpu/k1/cpu.c
> +++ /dev/null
> @@ -1,9 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0-or-later
> -/*
> - * Copyright (c) 2024, Kongyang Liu <seashell11234455@gmail.com>
> - */
> -
> -int cleanup_before_linux(void)
> -{
> -	return 0;
> -}
> -- 
> 2.43.0
> 

-- 
Yixun Lan (dlan)
