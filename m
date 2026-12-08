Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9725606A33E
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 12:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tT/o5JZh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gK8DYvWZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4CBC560658;
	Tue,  8 Dec 2026 12:50:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZnMskgybaXjc; Tue,  8 Dec 2026 12:50:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3C724605E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796734220;
	b=UH0cYisoFmXoM8lHQKM2XAR6EaO/Q5tSr3PUvYw4QfeRvUvAuiC0iOhd6QsDmpUtU4gz
	 otII8fn96rzfWaQHW6Wz2UwIJW5Qrhoh29xrU8RCAtU68PGuD5E2xv4fkdDZ+1bWesdpQ
	 +U2F5bs5w0LjhtbqiEVctbgJ42E2VbT9uv71q6MddhcZtU488Ox300TG5XzvoecXclNLz
	 2VZAtlsRZMRMtgWESTJi8gVWZDQLSippbPzHh5+FIYSx1AidjMGXt2vOAEDQ+yO0DPo+z
	 eh0K5t5jUkxfqNl5gj0+Lra/Jux6ToArIps7IEjLvbFhctTM7zctIoTmUmwV7OAlhRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796734220;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bDhrqXZJF0Oarr9vKQzgde4anpRHG5SwMLkunGEma+U=;
	b=MRNEkH2Pd21JQ1tXxk6MFQGilF3kWV9O9LN45dR/lgPvtbwqW+3jzhnytWcGBF5v6w6v
	 JM1JeMGBaRB/mxZ6u6TjSW6Q2F753r1ayXPZ6pVPiKM8TJHH/dwj06tMOEqsW0K+LsEoL
	 tvpJNxZvCgQIVhundF8SuHvA/+zwycXaDD4BGgc9FsgogI6OAyGzeaV/vyJwoQgLpnOCc
	 4SbsmGF/ekGGQAHZsaUlToLSPIHm6IBgzc5Obtng5cyG+O+G8fo6LOODbHemNE3g+3vCV
	 z1t5uLk2tiWGhwFnyVJPx0nW99Lmur0vsKgjNiyodqIKCqrGkwiFGFzj4eGUpykrguQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gK8DYvWZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796734220;
	bh=bDhrqXZJF0Oarr9vKQzgde4anpRHG5SwMLkunGEma+U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tT/o5JZhXoPDLtDQpJO30op+t41zGQA960Nf2yLAoRVCh5vzl86nsgN5FjH2YqrCH
	 O5dIpQkljax3xdNeBB7nrgFGAXy/ZsO64FBYo226K2isBjBzcIp7bU3Dmogk5eWn5T
	 1QgdwROGb42sqCbzdOjhxQAY8FWJiV78U8uq+ryHiexPtztoO5mP+fHzMxF6btYjSY
	 F4zWGUHVVoN3tu55yORN9kFIeEveRwBo6GnDQEIkL2ckkYdawuu1ri5ybE3QVopA4V
	 CwATr9UW83KSKrgLl3b1OzFSSIqV5j+XKZ88OReq/Nu5D2F44PQkiJTlL0LvJW285z
	 xPUHAH/d30BNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3C724605E5;
	Tue,  8 Dec 2026 12:50:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D0F8C109A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 07:23:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C30AA60659
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 07:23:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i4vrpmgWQtqM for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 07:23:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AFAA860633
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=vkoul@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=gK8DYvWZ
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AFAA860633
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 07:23:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2A11361210;
 Tue,  8 Dec 2026 07:23:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA3471F00936;
 Tue,  8 Dec 2026 07:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796714609;
 bh=bDhrqXZJF0Oarr9vKQzgde4anpRHG5SwMLkunGEma+U=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=gK8DYvWZQUjS68KWDd5PVsDgDuVVkm/1gl3wtmoXWjyCIKg6WcgyPYGuUk0iAZ7n+
 AsGe7g/czonCx5x0Eps4xMDpKEUxZecW82aZ4vRG0tCfxKCDAEGu2enjcVVGo71tmA
 COqYU3bB9luAKvEepn+h4r4M9bramPfPDOgS4d6/Ae2Sdaajc48zxIfnYKWkhkYGL7
 2UpGmvvaQMfdp6AE54o2RRy4M+oXr/tjLRvLiyX/yh7D9R7QY8k9IorPyCLiIJ/F0y
 kGqJ1SAMEPsmrAgjjCFRwujwBS7MsjcM299V0dDQa9YjkDTm2HYi6r2Del/vpr0Z2Z
 QKFQ/6TwSqGZA==
Date: Tue, 8 Dec 2026 12:53:24 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, michael@amarulasolutions.com,
 linux-amarula@amarulasolutions.com,
 Fabio Estevam <festevam@gmail.com>, simon.holesch@bshg.com,
 Liu Ying <victor.liu@nxp.com>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <narmstrong@baylibre.com>,
 Guido =?iso-8859-1?Q?G=FCnther?= <agx@sigxcpu.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Tom Rini <trini@konsulko.com>, u-boot-amlogic@groups.io
Subject: Re: [PATCH v4 3/3] phy: dphy: Correct clk_pre parameter
Message-ID: <axewbPj1lYJOhGjm@parshuram>
References: <20261207165435.1402468-1-dario.binacchi@amarulasolutions.com>
 <20261207165435.1402468-4-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207165435.1402468-4-dario.binacchi@amarulasolutions.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07-12-26, 17:54, Dario Binacchi wrote:
> From: Michael Trimarchi <michael@amarulasolutions.com>
> 
> Upstream linux commit 9a8406ba1a9a29.
> 
> The D-PHY specification (v1.2) explicitly mentions that the T-CLK-PRE
> parameter's unit is Unit Interval(UI) and the minimum value is 8.  Also,
> kernel doc of the 'clk_pre' member of struct phy_configure_opts_mipi_dphy
> mentions that it should be in UI.  However, the dphy core driver wrongly
> sets 'clk_pre' to 8000, which seems to hint that it's in picoseconds.
> 
> So, let's fix the dphy core driver to correctly reflect the T-CLK-PRE
> parameter's minimum value according to the D-PHY specification.
> 
> I'm assuming that all impacted custom drivers shall program values in
> TxByteClkHS cycles into hardware for the T-CLK-PRE parameter.  The D-PHY
> specification mentions that the frequency of TxByteClkHS is exactly 1/8
> the High-Speed(HS) bit rate(each HS bit consumes one UI).  So, relevant
> custom driver code is changed to program those values as
> DIV_ROUND_UP(cfg->clk_pre, BITS_PER_BYTE), then.
> 
> Note that I've only tested the patch with RM67191 DSI panel on i.MX8mq EVK.
> Help is needed to test with other i.MX8mq, Meson and Rockchip platforms,
> as I don't have the hardwares.
> 
> Tested-by: Liu Ying <victor.liu@nxp.com> # RM67191 DSI panel on i.MX8mq EVK
> Reviewed-by: Andrzej Hajda <andrzej.hajda@intel.com>
> Reviewed-by: Neil Armstrong <narmstrong@baylibre.com> # for phy-meson-axg-mipi-dphy.c
> Tested-by: Neil Armstrong <narmstrong@baylibre.com> # for phy-meson-axg-mipi-dphy.c
> Tested-by: Guido Günther <agx@sigxcpu.org> # Librem 5 (imx8mq) with it's rather picky panel
> Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
> Signed-off-by: Liu Ying <victor.liu@nxp.com>
> Link: https://lore.kernel.org/r/20220124024007.1465018-1-victor.liu@nxp.com
> Signed-off-by: Vinod Koul <vkoul@kernel.org>

And this...

Can you fix these, post on phy ML as well

> Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> ---
> 
> (no changes since v1)
> 
>  drivers/phy/meson-axg-mipi-dphy.c | 2 +-
>  drivers/phy/phy-core-mipi-dphy.c  | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/phy/meson-axg-mipi-dphy.c b/drivers/phy/meson-axg-mipi-dphy.c
> index 3f89de19970b..fb10ccca6ac1 100644
> --- a/drivers/phy/meson-axg-mipi-dphy.c
> +++ b/drivers/phy/meson-axg-mipi-dphy.c
> @@ -237,7 +237,7 @@ static int phy_meson_axg_mipi_dphy_power_on(struct phy *phy)
>  		     (DIV_ROUND_UP(priv->config.clk_zero, temp) << 16) |
>  		     (DIV_ROUND_UP(priv->config.clk_prepare, temp) << 24));
>  	regmap_write(priv->regmap, MIPI_DSI_CLK_TIM1,
> -		     DIV_ROUND_UP(priv->config.clk_pre, temp));
> +		     DIV_ROUND_UP(priv->config.clk_pre, BITS_PER_BYTE));
>  
>  	regmap_write(priv->regmap, MIPI_DSI_HS_TIM,
>  		     DIV_ROUND_UP(priv->config.hs_exit, temp) |
> diff --git a/drivers/phy/phy-core-mipi-dphy.c b/drivers/phy/phy-core-mipi-dphy.c
> index 79cab9125002..27cff85709d9 100644
> --- a/drivers/phy/phy-core-mipi-dphy.c
> +++ b/drivers/phy/phy-core-mipi-dphy.c
> @@ -36,7 +36,7 @@ static int phy_mipi_dphy_calc_config(unsigned long pixel_clock,
>  
>  	cfg->clk_miss = 0;
>  	cfg->clk_post = 60000 + 52 * ui;
> -	cfg->clk_pre = 8000;
> +	cfg->clk_pre = 8;
>  	cfg->clk_prepare = 38000;
>  	cfg->clk_settle = 95000;
>  	cfg->clk_term_en = 0;
> -- 
> 2.43.0

-- 
~Vinod
