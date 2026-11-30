Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7D3606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 11:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RePFq8+h;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekrcOgXU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0B03F606E9;
	Mon, 30 Nov 2026 11:21:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D6t9BsBM1b8S; Mon, 30 Nov 2026 11:21:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 506D8606D3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796037714;
	b=CPYNhsi0GX2xKYgf2FLTr5IQ2Rb2klq+MRHOWlaaF5SouQNvizTbWi0qtPPOMQLrFQNg
	 ZlTbNgtLKbkB/u7Wyo6b+qPeMcQ7FtKW4phfkB9aj5wxc4HhhsDfWdHgfieVkWg+pfOe6
	 VkEC75d9UlBYf8uBJzJwSwo6YCbIFsTj32qM9TCYcdxiRDhIL73X/mtRcc5ZtvmIje9o3
	 0uZn1u32JY7Bk000txtEFj9VTGfLTdiPuopAvuEcEWSd6REFaYM1k0wX8r/hveBzx1xhb
	 wh286ESd0Nvjq2sSlWdo3feooUW1HHqHGs/p2+eCkIqx/30s86qDO5uuXNK7shBHqhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796037714;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0j9ujiVtRV19HL7Vt9e4tw7Relk3m9wNy/XpCOLPgcA=;
	b=UMPT1FvWkGrlIzC3F2qzPkApGEkiQkBVzy2MexxAnpfTgkeJ6coPlo9/rCagGLVw2Y89
	 AwlecQ0sFRvHVybYrQfarHcAWM7LL3pOECct1pXLBZwAvPiC9YjH01L7oCrJvpkTMs5Gb
	 h+VWv5NZza8sUpMic5Kan0NFtVshhtbo1pnDSZzzcTrAZo5BWBkgFq+JMwbqSEKv5RMHC
	 FFzL04h9J+vXQb2moj/uc+TKXMt8f3rdUpA/nS2zY6qdxc8xj0mFP9xuCt5SzCVfpgnZH
	 j8cS0Pm8PkGlHwjqfCHr5Y3MDqKU8xJcsjk6uOPCpjzkzHtiYExH6JDrFFoti8t4Jxg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekrcOgXU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796037714;
	bh=0j9ujiVtRV19HL7Vt9e4tw7Relk3m9wNy/XpCOLPgcA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RePFq8+hlwfoKhcuF3gHRPqrYElEQaESFruh1/n/B4jTsTVmTucsW0gNHBxd88SX6
	 VDZ5Eb0AuS/Mq9KJdvrAgVgQpgFGBUxSRsXA2a/ItYnk8Mn51oQGbYDWQO7jr8NNjO
	 XZ6BKuSTYBlvARxBJeyQcA0V+5mkUvQGmi2MyTOTHQjOg9BZSRR5hfV7JxM4JagEc+
	 NqrAvbmKlNdAGDCmK5/IRd4QrX+3PDwHiB9RrHOulZBzQ+MR6rx6YaBloaB+3nDHgU
	 UfC7Vv55d+TZ/3+R2gud3ksgrejWRRRr81D+jJw4/28IlDWXDIl/3OL3S7qnjggURr
	 r1V9UXvFXzdbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 506D8606D3;
	Mon, 30 Nov 2026 11:21:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C663A11
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:21:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6E08D606D3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:21:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oOyPLAL8IZhD for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 11:21:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B1ABF606CB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ekrcOgXU
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B1ABF606CB
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:21:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 21B5660F7C;
 Mon, 30 Nov 2026 11:21:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E78AA1F0089C;
 Mon, 30 Nov 2026 11:21:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796037708;
 bh=0j9ujiVtRV19HL7Vt9e4tw7Relk3m9wNy/XpCOLPgcA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=ekrcOgXUZSZmlpVeuymB8zLSUph5rQ1detcZQwJun0xKtq3yJSLb/ckPFQsUTDQLx
 FHpZGQ2TPEiVKHTvtfMEDUoul+qs5sjivyNwctKvgJmX1raKFaKQz51slwlhT6/2/L
 hUkFLKCgDfQuLKH3t0VaNt88y6OFsgqhUHIO2eEwlHdvRWHQDwSc7uoVh8jLy6/FEr
 z2wYusWVIiVct9KcpAHT2thRwMcR43Ilslvub+su1hvIcEfZUupcFaaIt7lwvv+wl/
 xGxEADfMiqgAUKsrlp1j3cAgujbwcJ+e+X5geQ212x8oXdG+wO0Am0paIs4c18PgGv
 75GxRGQS5b/Fw==
Date: Mon, 30 Nov 2026 11:21:45 +0000
From: Yixun Lan <dlan@kernel.org>
To: E Shattow <e@freeshell.de>
Cc: Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Tom Rini <trini@konsulko.com>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] board: spacemit: k1: rename configs/k1.h to
 configs/spacemit-k1.h
Message-ID: <20261130112145-GKD27669@kernel.org>
References: <20261130093922.98034-1-e@freeshell.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130093922.98034-1-e@freeshell.de>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 01:39 Mon 30 Nov     , E Shattow wrote:
> There are multiple vendors with a "k1" product so let's prefix this
> global include filename with the vendor name.
> 
> Signed-off-by: E Shattow <e@freeshell.de>

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
>  board/spacemit/k1/Kconfig               | 2 +-
>  board/spacemit/k1/spl.c                 | 2 +-
>  include/configs/{k1.h => spacemit-k1.h} | 0
>  3 files changed, 2 insertions(+), 2 deletions(-)
>  rename include/configs/{k1.h => spacemit-k1.h} (100%)
> 
> diff --git a/board/spacemit/k1/Kconfig b/board/spacemit/k1/Kconfig
> index 1c615f89b641..cca78b3bba7e 100644
> --- a/board/spacemit/k1/Kconfig
> +++ b/board/spacemit/k1/Kconfig
> @@ -10,7 +10,7 @@ config SYS_CPU
>  	default "k1"
>  
>  config SYS_CONFIG_NAME
> -	default "k1"
> +	default "spacemit-k1"
>  
>  config TEXT_BASE
>  	default 0x00200000
> diff --git a/board/spacemit/k1/spl.c b/board/spacemit/k1/spl.c
> index 50f9f399a0f6..48f9dbc6f7b0 100644
> --- a/board/spacemit/k1/spl.c
> +++ b/board/spacemit/k1/spl.c
> @@ -9,7 +9,7 @@
>  #include <clk.h>
>  #include <clk-uclass.h>
>  #include <cpu_func.h>
> -#include <configs/k1.h>
> +#include <configs/spacemit-k1.h>
>  #include <dm/device.h>
>  #include <dm/uclass.h>
>  #include <i2c.h>
> diff --git a/include/configs/k1.h b/include/configs/spacemit-k1.h
> similarity index 100%
> rename from include/configs/k1.h
> rename to include/configs/spacemit-k1.h
> 
> base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
> -- 
> 2.53.0
> 

-- 
Yixun Lan (dlan)
