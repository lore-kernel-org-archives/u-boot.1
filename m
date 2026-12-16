Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD184606A324
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=izA6qZ6/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrFUfT9w
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F52D6084E;
	Wed, 16 Dec 2026 12:52:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rBxULlTETqE9; Wed, 16 Dec 2026 12:52:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E3CD160A8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797425574;
	b=Yo4B5SXROjdpc1PtwdPrEy9P6gW9oZoSewxXiZcMWboHPmhilKejxL8tpiiiHnzkZ3HJ
	 RXmI29TfkCdB8O7yWCuccS6Bg2nZ5Y6NYFKF0KLG4czyvx42p9T3q543RIA0afnYhE+i5
	 31Z4MTZ2k0lNNQo0IqRqCnJiOIhnZnLArVbNtuOlTyAOJEPRCCzjoN7v+x0c49Z9JUUjJ
	 qac9+tBh+77AQLryRQ6dCmCecMmOpa4EaXSzajD2BE4jloEzdThn7AJgSUTjPtYMEHWa3
	 G01lxwPPxF7slyvYwEBgLEaz9roPdULJzazAZGWReRrWnUZ8EPLx0ojg32NZcK1aoYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425574;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OPe95Sx41BHMY4S0n3TzbK7umS1iA7Xf4fG+8JPMCJI=;
	b=rI+D0ahAQkdVGyyd8iKhxtSOL8m4bjZdAtUgCv39KaHu01EWDKMskAYDNd9/oGrowB9e
	 Oldze2VUVMA+NYaD8fcN2V0z/kdHla47vrtbcmIpIVjh5wK/RCM82siE7+9SMHPi0uAF2
	 wfkJYNoejODpDI2EJUApQDg6n9v5szHtV84PiLjd7LxenC7nDxa2bLa3Af9tk7wtW2ao7
	 iW2t9XkXt4CXVDEKuLtwbCmoU7l0SEjd096aA6NWa08osjyxEXoaTC4ESzOQx1uGxUrlM
	 rGxc0g6LhTb8wR6EBpDk4RHBUv4zC6l+x+MAJLb4jscA9ZBBBHamCzYK2J6gPgt2bfA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797425574;
	bh=OPe95Sx41BHMY4S0n3TzbK7umS1iA7Xf4fG+8JPMCJI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=izA6qZ6/CWwK/ANvSmDUOgO32AIUJlf/WyG373foloyKcZoL9ek3IVnFFB+H9RtVo
	 j1r/xjvfheO3SDgW9mQilq5U4P2hmQzMq+FhNYqcQrs+Y8+bwTyXX7oiOWpgpYxGhm
	 v7AzOetHO7TrICRVJjuTpWy10Ft9Rm2oFTvCDmn+jM0uRwGq14xvytWldVz5GbkCbB
	 NEdN4/kFHVlKpOnjRoCWoNqvHwQAc9TRpC8rZJGtbKDp+7OI2xQUf/VeEc2c8vFGTo
	 cCIbBG+Z0k54o6f7koAgXP5LY1G4Wy3P5RqG/ggvv6AaeH0BsGdINs5vLPjKpimLya
	 UbcDrq7yCvw7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E3CD160A8D;
	Wed, 16 Dec 2026 12:52:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 50214372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:52:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 426F040F6B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:52:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 25cSqkWvSOch for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:52:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A134740F06
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=nrFUfT9w
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A134740F06
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:52:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BD28C44487;
 Wed, 16 Dec 2026 12:52:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279621F01566;
 Wed, 16 Dec 2026 12:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797425570;
 bh=OPe95Sx41BHMY4S0n3TzbK7umS1iA7Xf4fG+8JPMCJI=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=nrFUfT9wIK/8IGm5CFL59P0m37IC1beW992OF6a9pzTKOsEO3bAWaunqHZutAqxYv
 YfHaMCdNFynaqHS4ifqiD116SWS2qKNQU/2ml0WsriXD91MXHT37a5kjt1ro9xLDkw
 eBg4+xi0PS2+pdCHd6dsu0tuSaFowGGWzOqMEr7cTq6kwpw3hlnKvPGyMRaEqKK2QL
 DCGh8ONlAhhPOM1I2KOQrd0Dto9KDQJNV7CkhkulWbIR5rdd+HnqaeovInencINUD5
 0POCpzCLf629U3xnBW3GcU/rnk0JvXnWJcSLwniXTpnfYLiVA/AfFExDLjgVoG8+I7
 lR2iboElfCiwQ==
Date: Wed, 16 Dec 2026 12:52:48 +0000
From: Yixun Lan <dlan@kernel.org>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>,
 Leo Yu-Chi Liang <ycliang@andestech.com>,
 u-boot@lists.u-boot-project.org, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>,
 Michal Simek <michal.simek@amd.com>,
 Nikita Shubin <nikita.shubin@maquefel.me>,
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>
Subject: Re: [PATCH 3/6] riscv: spacemit: k3: spl: Enable Zicbom cache
 maintenance
Message-ID: <20261216125248-GKC284469@kernel.org>
References: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
 <20261216-k3-fastboot-v1-3-52556f105a5f@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-k3-fastboot-v1-3-52556f105a5f@pigmoral.tech>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Junhui,

On 13:09 Wed 16 Dec     , Junhui Liu wrote:
> harts_early_init() already enables the hardware I-cache and D-cache,
> but generic RISC-V SPL does not call enable_caches(), leaving
> zicbom_block_size at 0 so flush_dcache_range() and
> invalidate_dcache_range() are no-ops.
> 
> Enable CONFIG_SPL_BOARD_INIT and call enable_caches() from
> spl_board_init() after BSS is cleared, so Zicbom cache operations are
> initialized in SPL.
> 
> Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
>  board/spacemit/k3/spl.c       | 7 +++++++
>  configs/spacemit_k3_defconfig | 1 +
>  2 files changed, 8 insertions(+)
> 
> diff --git a/board/spacemit/k3/spl.c b/board/spacemit/k3/spl.c
> index 7d03baca0c5..1022a39a8ea 100644
> --- a/board/spacemit/k3/spl.c
> +++ b/board/spacemit/k3/spl.c
> @@ -6,6 +6,7 @@
>  #include <asm/arch/spl.h>
>  #include <asm/global_data.h>
>  #include <asm/io.h>
> +#include <cpu_func.h>
>  #include <display_options.h>
>  #include <dm/device.h>
>  #include <dm/uclass.h>
> @@ -116,6 +117,12 @@ int spl_board_init_f(void)
>  	return 0;
>  }
>  
> +void spl_board_init(void)
> +{
> +	/* Initialize Zicbom block size for SPL cache maintenance */
> +	enable_caches();
> +}
> +
>  u32 spl_boot_device(void)
>  {
>  	u32 mode = readl((void __iomem *)K3_BOOT_MODE_REG) & K3_BOOT_MODE_MASK;
> diff --git a/configs/spacemit_k3_defconfig b/configs/spacemit_k3_defconfig
> index b06c3273151..f84f209660d 100644
> --- a/configs/spacemit_k3_defconfig
> +++ b/configs/spacemit_k3_defconfig
> @@ -41,6 +41,7 @@ CONFIG_SYS_PBSIZE=276
>  # CONFIG_BOARD_INIT is not set
>  CONFIG_SPL_MAX_SIZE=0x40000
>  # CONFIG_SPL_BINMAN_UBOOT_SYMBOLS is not set
> +CONFIG_SPL_BOARD_INIT=y
>  CONFIG_SPL_I2C=y
>  CONFIG_SPL_DM_SPI_FLASH=y
>  CONFIG_SPL_DM_RESET=y
> 
> -- 
> 2.56.1
> 

-- 
Yixun Lan (dlan)
