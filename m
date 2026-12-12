Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A915606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 08:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KTdgXnoK;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNkr5B64
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4025B81271;
	Sat, 12 Dec 2026 08:49:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Iu5cI8FuNtcX; Sat, 12 Dec 2026 08:49:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7907481216
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797065352;
	b=oQRQHn4ladk0QLh1KOJ/DyoQ7l6Ue1d+KCIx74FzbvEi4lfasMHLVu96LYimwZD5QUy3
	 ANi/yh6uX2Cel/JZwIDeGLKtA7CxMhlJHNUkJTMyOtvGhhpOsIODnljfaDZ4SfX59BSlz
	 kucs8FqEU1Oa828k30tLvt9LcW5LSp6j5Ft+84mUa1kanfBw2pvTtxfpInuKNkc4+abld
	 2LEJyPRcRQ+OY8VK1gU0T35xFrlsh6BBJ3PwPojGiMzOi+fMoU3waroI557wKRav1YyqX
	 M1Z9OhthCpcjRkfCggLrX4hqeamzYm+8/KMqPrOTafYwl0NAuVSJHAbNHYPMFeRMkIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797065352;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GFPTGNZDDVHA2NUJMnyiRanlJn395i3y/ltCzh04+z0=;
	b=Lku/MdZI5netFqVlCf1b2u6sWfTNlwBrNpD3T8xj/XQehGRMUa4ve8KbeXmnEGX9mNf7
	 T03rkj4S2MDl97/88wbO/05m1bYPn44smeqfSVBrQT9gxM89QvcJIMPW61k3Hi/Hz0LmA
	 zXO0eknqEdfMJeb/6BU7BFirqShKnmSrCuqu/WoBAOJ4GDPidsn0lCcIRcuhTsp7wTwkd
	 PMQK9QmYdvsio0STMqOGcFMEoBTRdBrAA2l6XxZeP6RfEdd3bvBOp/PfpwoN/O4kr8/Gi
	 Nr2+M5Eubb51RlgLn0JEitOax+pL2n7+YNK9GyDFycyjwbNYs9+rtWs4E4U7idNH6gg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNkr5B64;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797065352;
	bh=GFPTGNZDDVHA2NUJMnyiRanlJn395i3y/ltCzh04+z0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KTdgXnoKCknpyE2kOwjqCInql3bmV/0UNljtyb71/6zIRHs1SBBodbLwL6RaxPoiU
	 Ar2ROriXse1y/tTqErYp+pKYkYoto5tAjtgHmuA+kpn6pD40ip4vgwFCVzQdT3sz38
	 Km2er1ph5OQDD+Nu3lp1Smoq15GJvhaYJHvPLqxHybfXyzyyWUekeYiC9yxaoJ1aid
	 4yWAjWcfidtKh15GHbKO3YS/LlmPdPMUrBQiLIxCsNhEuasy+rjuiSltjo+5e6M8/r
	 ZwRzQ/P8Z4lL26QsXavtMzmDfhypVcqYa/Vv4bkqi86cK8ERxkXKumUpNHtmnisKs5
	 SyvDQvpN+NLrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7907481216;
	Sat, 12 Dec 2026 08:49:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 27ADEF3
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 08:49:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0D70F81250
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 08:49:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xhEUhrqPRkU6 for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 08:49:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2411F80FBA
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=PNkr5B64
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2411F80FBA
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 08:49:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B51CB612FD;
 Sat, 12 Dec 2026 08:49:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9DA91F00936;
 Sat, 12 Dec 2026 08:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797065346;
 bh=GFPTGNZDDVHA2NUJMnyiRanlJn395i3y/ltCzh04+z0=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=PNkr5B64gqG9bumnhzM52UpFwKl3HJNblzGEYbvK2FAiRTeR34KeAs8mJklZbfERZ
 STvaD7GoNa0TSfsFgp8NwLrHNn6Ghz3dgNzU9AQKoclVuLFt9VzN0hatp/9mSq7/yf
 9OgDR16MH12Q7j6rnr8RpYRvlghI5TmrHG5xSmOnZ8Bkmppn99F39h/Rc+D7MD/WJ3
 +B3lICqPhnG3jpB4LUY9QBtEK93yqrtTtjcTFCQwujjw8dIgWJBZAagQqq0B/zA6Vn
 Bh0QOHLPPJdmlpff3mbyL4VIVPdXfyqeal3hnEsubGZHUy5r4b2LdaoxHw8jZYvRfO
 KtDlggNboAubw==
Date: Sat, 12 Dec 2026 08:49:03 +0000
From: Yixun Lan <dlan@kernel.org>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>,
 Dave Klotz <DaveWK225@protonmail.com>,
 Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 E Shattow <e@freeshell.de>, Lukasz Majewski <lukma@nabladev.com>,
 Tom Rini <trini@konsulko.com>, Guodong Xu <guodong@riscstar.com>
Subject: Re: [PATCH v3 04/13] clk: spacemit: k1: Add GPIO and AIB clock
 support in SPL
Message-ID: <20261212084903-GKA238707@kernel.org>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-5-linux.amoon@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261127103030.4647-5-linux.amoon@gmail.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anand,

On 10:30 Fri 27 Nov     , Anand Moon wrote:
> The SpacemiT K1 GPIO and pinctrl controllers require their functional
> and bus clocks to be enabled before accessing the controller registers.
> 
> These clocks are currently only available in U-Boot proper, preventing
> the GPIO and pinctrl drivers from enabling their clocks in SPL.
> 
> Move the GPIO and AIB clock definitions outside the SPL conditional
> and register them in the SPL APBC clock table.
> 
> This allows both controllers to enable their required clocks during
> early boot.
> 
> Cc: Dave Klotz <DaveWK225@protonmail.com>
> Cc: Eric Chung <eric.chung@riscstar.com>
> Cc: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
> Cc: E Shattow <e@freeshell.de>
> Cc: Yixun Lan <dlan@kernel.org>
> Suggested-by: Junhui Liu <junhui.liu@pigmoral.tech>
> Signed-off-by: Anand Moon <linux.amoon@gmail.com>

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
>  drivers/clk/spacemit/clk-k1.c | 29 +++++++++++++++++------------
>  1 file changed, 17 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/clk/spacemit/clk-k1.c b/drivers/clk/spacemit/clk-k1.c
> index 20b8595aa3c..646c81a2d60 100644
> --- a/drivers/clk/spacemit/clk-k1.c
> +++ b/drivers/clk/spacemit/clk-k1.c
> @@ -379,9 +379,6 @@ CCU_MUX_GATE_DEFINE(CLK_UART9, uart9_clk, uart9_clk, uart_clk_parents,
>  		    ARRAY_SIZE(uart_clk_parents), APBC_UART9_CLK_RST,
>  		    4, 3, BIT(1) | BIT(0), 0);
>  
> -CCU_GATE_DEFINE(CLK_GPIO, gpio_clk, gpio_clk, "clock-24m", APBC_GPIO_CLK_RST,
> -		BIT(1) | BIT(0), 0);
> -
>  static const char * const pwm_parents[] = {
>  	"pll1_d192_12p8",
>  	"clock-32k",
> @@ -499,9 +496,6 @@ CCU_MUX_GATE_DEFINE(CLK_TIMERS2, timers2_clk, timers2_clk, timer_parents,
>  		    ARRAY_SIZE(timer_parents), APBC_TIMERS2_CLK_RST, 4, 3,
>  		    BIT(1) | BIT(0), 0);
>  
> -CCU_GATE_DEFINE(CLK_AIB, aib_clk, aib_clk, "clock-24m", APBC_AIB_CLK_RST,
> -		BIT(1) | BIT(0), 0);
> -
>  CCU_GATE_DEFINE(CLK_ONEWIRE, onewire_clk, onewire_clk, "clock-24m",
>  		APBC_ONEWIRE_CLK_RST, BIT(1) | BIT(0), 0);
>  
> @@ -584,9 +578,6 @@ CCU_GATE_DEFINE(CLK_UART8_BUS, uart8_bus_clk, uart8_bus_clk, "apb_clk",
>  CCU_GATE_DEFINE(CLK_UART9_BUS, uart9_bus_clk, uart9_bus_clk, "apb_clk",
>  		APBC_UART9_CLK_RST, BIT(0), 0);
>  
> -CCU_GATE_DEFINE(CLK_GPIO_BUS, gpio_bus_clk, gpio_bus_clk, "apb_clk",
> -		APBC_GPIO_CLK_RST, BIT(0), 0);
> -
>  CCU_GATE_DEFINE(CLK_PWM0_BUS, pwm0_bus_clk, pwm0_bus_clk, "apb_clk",
>  		APBC_PWM0_CLK_RST, BIT(0), 0);
>  CCU_GATE_DEFINE(CLK_PWM1_BUS, pwm1_bus_clk, pwm1_bus_clk, "apb_clk",
> @@ -655,9 +646,6 @@ CCU_GATE_DEFINE(CLK_TIMERS1_BUS, timers1_bus_clk, timers1_bus_clk, "apb_clk",
>  CCU_GATE_DEFINE(CLK_TIMERS2_BUS, timers2_bus_clk, timers2_bus_clk, "apb_clk",
>  		APBC_TIMERS2_CLK_RST, BIT(0), 0);
>  
> -CCU_GATE_DEFINE(CLK_AIB_BUS, aib_bus_clk, aib_bus_clk, "apb_clk",
> -		APBC_AIB_CLK_RST, BIT(0), 0);
> -
>  CCU_GATE_DEFINE(CLK_ONEWIRE_BUS, onewire_bus_clk, onewire_bus_clk, "apb_clk",
>  		APBC_ONEWIRE_CLK_RST, BIT(0), 0);
>  
> @@ -672,6 +660,19 @@ CCU_GATE_DEFINE(CLK_TSEN_BUS, tsen_bus_clk, tsen_bus_clk, "apb_clk",
>  CCU_GATE_DEFINE(CLK_IPC_AP2AUD_BUS, ipc_ap2aud_bus_clk, ipc_ap2aud_bus_clk,
>  		"apb_clk", APBC_IPC_AP2AUD_CLK_RST, BIT(0), 0);
>  #endif
> +
> +CCU_GATE_DEFINE(CLK_GPIO, gpio_clk, gpio_clk, "clock-24m", APBC_GPIO_CLK_RST,
> +		BIT(1) | BIT(0), 0);
> +
> +CCU_GATE_DEFINE(CLK_AIB, aib_clk, aib_clk, "clock-24m", APBC_AIB_CLK_RST,
> +		BIT(1) | BIT(0), 0);
> +
> +CCU_GATE_DEFINE(CLK_GPIO_BUS, gpio_bus_clk, gpio_bus_clk, "apb_clk",
> +		APBC_GPIO_CLK_RST, BIT(0), 0);
> +
> +CCU_GATE_DEFINE(CLK_AIB_BUS, aib_bus_clk, aib_bus_clk, "apb_clk",
> +		APBC_AIB_CLK_RST, BIT(0), 0);
> +
>  /* APBC clocks end */
>  
>  /* APMU clocks start */
> @@ -1309,10 +1310,14 @@ static const struct spacemit_ccu_data k1_ccu_mpmu_data = {
>  #if IS_ENABLED(CONFIG_SPL_BUILD)
>  static struct clk *k1_ccu_apbc_clks[] = {
>  	&uart0_clk.common.clk,
> +	&gpio_clk.common.clk,
>  	&twsi2_clk.common.clk,
>  	&twsi8_clk.common.clk,
> +	&aib_clk.common.clk,
> +	&gpio_bus_clk.common.clk,
>  	&twsi2_bus_clk.common.clk,
>  	&twsi8_bus_clk.common.clk,
> +	&aib_bus_clk.common.clk,
>  };
>  #else
>  static struct clk *k1_ccu_apbc_clks[] = {
> -- 
> 2.56.1
> 

-- 
Yixun Lan (dlan)
