Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE25E606A330
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 12:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aCiioV2D;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqR8twac
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A024C80DD8;
	Tue,  8 Dec 2026 12:50:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tLLBfEG1N_AA; Tue,  8 Dec 2026 12:50:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9EE8480DC8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796734218;
	b=lQ1fOKU4Lv/LUCHyQA5NgSoNKZZ1pL8WSkvjF8yFUZBcBR4hL3GIuW2rmoavhA9kWlcS
	 xX9lb0B3OJV87uwBTEztqWc5Hj35pmqTqu1lW0KydxbMTwdUFpGDdqTdSkSDE45HWgJbI
	 k6eBJQX8jlbwrQptv4azFQD/1vGFWz8AWV5CqmzHwS907gZwqZSqO+31BY9vaIWxJ3xQ9
	 zgitkdVJ1ybmawksB976Z6CXWVrfY3P0wlosgwdf2HSJ/LSGm9673vQQxuSkQFms9g6Oe
	 ebjZWL/xwyFpTB02HHKITTBvk2iy30hv296h+D/VrYTDXnYoNxNXBRg58cOkFjf1qOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796734218;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=AkuqTViqhK/A7t0zBXIPHA8xeiPnyg4aMMMBE/vh2oI=;
	b=hBHjpcadTjuR92/aV8GgO2q2UD6G4rOVQHJAPHEt5utmGzkoh1JKxGnVVIOO6nmfS8JB
	 QJQmsj2PpIFHMN2suXJ/DLUfrHM4DJczp6jo3xhQWW+aNsYReEUVr8hubgLfQEWv5yfM2
	 lCOr++qXpfANArxhqm1d9j9aQADX6uThp91/Iof02fan/z0f5shrJ6BKah4Cj0UEbOpkg
	 019KTS+nDqwI18FWQqjG6qE2TBi8/3KFigQD++/4y03k23c+bxtMqqNKmrYsLCFHGvJne
	 FBCe1MJI4zmFWD0skGptbN3RorUpUx0dyrVsCUsZSRa8D3GBiaa8OPgSF9iopD2NQrQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796734218;
	bh=AkuqTViqhK/A7t0zBXIPHA8xeiPnyg4aMMMBE/vh2oI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aCiioV2DhmVgMsAo1/GcxVnSvUrcASrcEFAhR65fDbFJtLbzzkKOj2y3BLf05xQC8
	 71izQIjnt4EGjxlTJOqz8lUa1Xav7OQkDC//ai22SUzuT9jmYdBbMhUYovO5E2lM9h
	 zdf4cXVxICBXslyGdzDTCyyAmnZoLjC3aOAK7qG7QaehSoMyCpqkdovScuHyk5TKtF
	 9inkY4JXIvSGqaSQ8L+LBgBJiOG+9NOmTKCOiVAWwSXQ3N8Txd2AbECOPTEbUfA02i
	 MkeLyJuXAjZ5lSp3Uolb+WXqcsVCKGuhi1vj85uSNPLKrgPnZhU64dotr1N53Z1bSD
	 814AZQ9RRrepg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9EE8480DC8;
	Tue,  8 Dec 2026 12:50:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A604E95F
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 07:23:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9169D406A1
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 07:23:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FKWpRAse0KRp for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 07:23:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 664FA4062C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=vkoul@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=fqR8twac
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 664FA4062C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 07:23:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D7F22408B7;
 Tue,  8 Dec 2026 07:22:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E71F21F0092B;
 Tue,  8 Dec 2026 07:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796714579;
 bh=AkuqTViqhK/A7t0zBXIPHA8xeiPnyg4aMMMBE/vh2oI=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=fqR8twackKhy+8MllE/Twp8/Z8Fb6GavRtgks5dwb4BJYIx/NK713JR7WkNoTm9E/
 +JEx8P6Lvr7UgoXh1Oh/JKj6XebvvCt599mmYq5BNv4JRQjYVqFb7HJWkv3RVJSGcO
 RPOmPcOfxA14t7mt96bXhoGKm7bYK0J8Li8LhAHf4y+I7KcFNlgbnoGyFD5NjdNzE4
 7LorO5VVS4+QHsGafrxLEnI6x3XawB6KeEcyY6cw1E4N+K03IFKhWsyRkSBnb9H5DE
 rh7bvgaiqTyuQIgC7kLZgfFl2zezUhPRQnOV8F87yBG4rm7hFouN3qqOxjIY+ClWrc
 SFozJxAAWlp4A==
Date: Tue, 8 Dec 2026 12:52:51 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, michael@amarulasolutions.com,
 linux-amarula@amarulasolutions.com,
 Fabio Estevam <festevam@gmail.com>, simon.holesch@bshg.com,
 Liu Ying <victor.liu@nxp.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH v4 2/3] phy: dphy: Correct lpx parameter and its
 derivatives(ta_{get,go,sure})
Message-ID: <axewS94ept0rGJwW@parshuram>
References: <20261207165435.1402468-1-dario.binacchi@amarulasolutions.com>
 <20261207165435.1402468-3-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207165435.1402468-3-dario.binacchi@amarulasolutions.com>
X-Mailman-Approved-At: Tue, 08 Dec 2026 12:50:15 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07-12-26, 17:54, Dario Binacchi wrote:
> From: Michael Trimarchi <michael@amarulasolutions.com>
> 
> Upstream linux commit 3153fa38e38af5.
> 
> According to the comment of the function phy_mipi_dphy_get_default_config(),
> it uses minimum D-PHY timings based on MIPI D-PHY specification.  They are
> derived from the valid ranges specified in Section 6.9, Table 14, Page 41
> of the D-PHY specification (v1.2).  The table 14 explicitly mentions that
> the minimum T-LPX parameter is 50 nanoseconds and the minimum TA-SURE
> parameter is T-LPX nanoseconds.  Likewise, the kernel doc of the 'lpx' and
> 'ta_sure' members of struct phy_configure_opts_mipi_dphy mentions that
> the minimum values are 50000 picoseconds and @lpx picoseconds respectively.
> Also, the function phy_mipi_dphy_config_validate() checks if cfg->lpx is
> less than 50000 picoseconds and if cfg->ta_sure is less than cfg->lpx,
> which hints the same minimum values.
> 
> Without this patch, the function phy_mipi_dphy_get_default_config()
> wrongly sets cfg->lpx to 60000 picoseconds and cfg->ta_sure to 2 * cfg->lpx.
> So, let's correct them to 50000 picoseconds and cfg->lpx respectively.
> 
> Note that I've only tested the patch with RM67191 DSI panel on i.MX8mq EVK.
> Help is needed to test with other i.MX8mq, Meson and Rockchip platforms,
> as I don't have the hardwares.
> 
> Signed-off-by: Liu Ying <victor.liu@nxp.com>
> Link: https://lore.kernel.org/r/20220216071257.1647703-1-victor.liu@nxp.com
> Signed-off-by: Vinod Koul <vkoul@kernel.org>

That looks incorrect

> Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> ---
> 
> (no changes since v1)
> 
>  drivers/phy/phy-core-mipi-dphy.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/phy/phy-core-mipi-dphy.c b/drivers/phy/phy-core-mipi-dphy.c
> index 727c2b040520..79cab9125002 100644
> --- a/drivers/phy/phy-core-mipi-dphy.c
> +++ b/drivers/phy/phy-core-mipi-dphy.c
> @@ -64,10 +64,10 @@ static int phy_mipi_dphy_calc_config(unsigned long pixel_clock,
>  	cfg->hs_trail = max(4 * 8 * ui, 60000 + 4 * 4 * ui);
>  
>  	cfg->init = 100;
> -	cfg->lpx = 60000;
> +	cfg->lpx = 50000;
>  	cfg->ta_get = 5 * cfg->lpx;
>  	cfg->ta_go = 4 * cfg->lpx;
> -	cfg->ta_sure = 2 * cfg->lpx;
> +	cfg->ta_sure = cfg->lpx;
>  	cfg->wakeup = 1000;
>  
>  	cfg->hs_clk_rate = hs_clk_rate;
> -- 
> 2.43.0

-- 
~Vinod
