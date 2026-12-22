Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6D8606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pM86a/lD;
	dkim=pass (1024-bit key, unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=BfuPRVTf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C1823403E4;
	Tue, 22 Dec 2026 19:39:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YjpfpUKKBfhg; Tue, 22 Dec 2026 19:39:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ED1D640619
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797968348;
	b=eHT/qaSlMp7aM4VNLb7HFtW6WGDF+ble9jScvQb8foQeZe8a2cN2ePb8hE6MIONMGm+L
	 R83J9BrjxxzD/+4CvFd0RBfZEg2cp4NnHu/mMApw8AD8+MspNXvzCS/0D+GHdMN9fZZUM
	 zIhYEEjwNhM+EYg7qc2yswg7uSea7uDRljIVVhVG6z5yktH1FLIezlxZ+WDATGlSzm4mp
	 XJ8Cg2jkqcWaZIYT8ZEyJQq/lz3ai/PHaKm2KMiC9TvMjMcphZyKcnEkMVth3ibbZoYUS
	 1OHBLRCi20VXvu24acUkOsU5YAxcm7UMJ6xVbcbDAUNqhkIUpZTQiqlA929kezbIjrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797968348;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1AV6pA1iA2sBryj6oB7UYgpb63r3tuF43qDAmVK65Js=;
	b=l+SMecKaeajqMP86LiOO58tXIxKj01wB42D4nSRb8OJTRxaau9eCw6wrgSl6MO8JmkDQ
	 Dzy5MxDenRjoSlO4O5Iii9rLWWr78XL6kAWEqMhvb9B/LMtlf5oShyYJnxKg5NtQOgFm4
	 1rUBOJaUH+uU1GgWeionXedYLm+MsOIiYPs4Ul0cvvVvz4SHXjtH33cYH7qEtBqzp4NQh
	 Jn942YqulgrYiDP3lMk6/3K7DWlOKaEUdftvDzoZHLAxHOiEgBwshFCB4AS6J7uJ8sWHW
	 /8sTp5arR+z49ddBnnm3bUBPOR0UrA8g58D1SH+nTXUNgtcZDLCpJeIEVAxc0uDWasg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797968348;
	bh=1AV6pA1iA2sBryj6oB7UYgpb63r3tuF43qDAmVK65Js=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pM86a/lDP52BzrjCu041PJOMxsXSXuxHdto8XsAeHXK+rsuOg6C2vAyDRkE+0fGLO
	 82imKufKFlM6cCxI2aR7WaJfMadcWS0HKN7C8IgJ+byDgBiWUvz2k95aYYWQ1Y48vI
	 laO3vheXLejhd6D98hZgiMHnmcROT8GcI5VBVKsxE+/qrMQ8L+/hoGeFYIG8lgeuDM
	 ekghKHmRF2kWkGmvjTzXerVY5LojNpj8n3CvfchtfNRdneSMh1Rrw+GlprwFpt1ynP
	 zTo09PWgjxjhOf1YTZqauEdr5rFEJQmAojr0SHc0nYcafp9HoNSedx/SeVY/uC/EPG
	 S95DAE8MmNHUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ED1D640619;
	Tue, 22 Dec 2026 19:39:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B974175
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:39:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9ED1F400B8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:39:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eXyOVwBZXPhy for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:39:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BC8E140098
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=BfuPRVTf
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BC8E140098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:39:04 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=BfuPRVTf43HaypyXqvoZ1ew356UTkwF3S3im/P/BN819/CWsNBgcB32WBBozsCXYWcoJf0RtSF54FdyFUifYYCEEgeyhBKy9zpB+rztPfO4/nUhb1hwKSdGr7LH+pSVQmwlnaVNob5xYDAAsyfQtxOi4VbglvJceAnwFH5ap0xc=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=1AV6pA1iA2sBryj6oB7UYgpb63r3tuF43qDAmVK65Js=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797968322212385.19954855853143; 
 Tue, 22 Dec 2026 11:38:42 -0800 (PST)
Date: Tue, 22 Dec 2026 19:38:33 +0000
From: Yao Zi <me@ziyao.cc>
To: Zhouqi Jiang <luojia@rustsbi.com>, u-boot@lists.u-boot-project.org
Cc: Yixun Lan <dlan@kernel.org>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Yao Zi <me@ziyao.cc>,
 Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Kongyang Liu <seashell11234455@gmail.com>,
 Huan Zhou <pericycle.cc@gmail.com>, u-boot-spacemit@groups.io,
 contact@rustsbi.com
Subject: Re: [PATCH] riscv: spacemit: k1: Synchronize instruction fetch
 before handoff
Message-ID: <ayrQv2-auM44kkqw@pie>
References: <2092ED2014B02E76+20261222115338.1530096-1-luojia@rustsbi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2092ED2014B02E76+20261222115338.1530096-1-luojia@rustsbi.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.951.36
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 07:53:38PM +0800, Zhouqi Jiang wrote:
> The K1 override of cleanup_before_linux() returns without synchronizing
> instruction fetch. Reusing an executable address can therefore cause
> the hart to execute stale instructions when starting an application
> via go or booting Linux via booti.
> 
> On a K1 MUSE Card running OpenSBI v1.9, do_go_exec() in S-mode
> returned stale results in all 4096 trials. With the Linux entry point
> deliberately primed after relocation, booti also ran stale code.
> With fence.i, all 4096 trials returned the new result, and Linux
> reached userspace.
> 
> Call invalidate_icache_all() before handing off control, as the generic
> RISC-V implementation does via cache_flush(). This works in both
> S-mode and M-mode.

Is this patch generated by LLM? Anyway, this description is too detailed
for a commit message, and the second paragraph should be moved below the
"---" line.

> Fixes: 1cd239f44438 ("riscv: spacemit: bananapi_f3: initial support added")
> Signed-off-by: Zhouqi Jiang <luojia@rustsbi.com>
> ---
> 
> On hart 0, I rewrote two instructions at 0x2700bc. Substituting
> a 32-bit nop for fence.i reproduced both failures. I also
> confirmed both on the RustSBI 0.4.2 branch at commit 4ad51418.
> 
> I primed the Linux 6.6.63 entry with code returning 85, then
> restored the Image header. Without the fix, the kernel entry point
> returned 85 instead of starting Linux. With fence.i, Linux ran /init.
> 
>  arch/riscv/cpu/k1/cpu.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/riscv/cpu/k1/cpu.c b/arch/riscv/cpu/k1/cpu.c
> index 41a4a1b95..c10400d36 100644
> --- a/arch/riscv/cpu/k1/cpu.c
> +++ b/arch/riscv/cpu/k1/cpu.c
> @@ -3,7 +3,11 @@
>   * Copyright (c) 2024, Kongyang Liu <seashell11234455@gmail.com>
>   */
>  
> +#include <cpu_func.h>
> +
>  int cleanup_before_linux(void)
>  {
> +	invalidate_icache_all();
> +
>  	return 0;
>  }

Simply move to the generic, weak version of cleanup_before_linux()
should solve the issue cleanly.

> -- 
> 2.43.0
> 

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
