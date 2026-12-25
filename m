Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55EC606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 13:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YSM3vBzv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKKTuTcV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9E2B380E27;
	Fri, 25 Dec 2026 13:49:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JJSNW1r0QHKX; Fri, 25 Dec 2026 13:49:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C7BBD80DFF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798206563;
	b=hzvUZ+WEGmO7lzIv4qEhcibK/tL9gDAP0H3989oxkmOzOlN1ErjrDcMr4AhyokNaGo60
	 x3qY1B5G362KwfFKjdT0dNskuujpwJpRhlVKY3yc5zRQxWkQn/jLkU5v4CgNicUDK2Yzg
	 GELQdpnFBOa71XRyFqHomawVqKNZD/Pp1i6KPXRTVYxd+JDU2pHQ0A9fy9BL3VCDSq54R
	 W7VklDLUi1vBBACjyGZnPSy/II7qbrUAdcAHMje+S2LbD2tfP5LRmzCUnWUXFjMo21Q2T
	 vzBSTOwbDqlyzUA7ZndFLRFnG707H5/5lnEq6SVDFfpSZpIi+AftdXsaPk58lOpiYVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798206563;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xQ5zmnmFib8f/Yf+bKZqk5z6KH4HA4w8kDPOuL4gku0=;
	b=OucOQT+6qG4JabAd1tsQ1FFccW7O2a1sU/xpawWJWb6tQpQKmVC+kom9bykLXK5mMkcu
	 lTH+XzsRMX+bGS2d+1HvRlwQjBp32AfQhoQEWH9DumiaTzgTpVSAym3Ru1McQxgCLDigV
	 MakL4mkLiFsWEiPAp7i0LbVyJSXVETvkAhrwQtnksIWj3wCKeohIJmk1np+im55Ubqwmm
	 zCWJWOfvy77yt8GbPilUsIJYAwp+IcBOI34K3fMHVSLj6H94vNqVPmdlNPzT66Kk65qL+
	 Ha5dP3FyRP9aMBFwQ4Eiwpi0esmaSrqgVe1+wcr3YzPUHaytNYzBzdGVW8Onk4te8UQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798206562;
	bh=xQ5zmnmFib8f/Yf+bKZqk5z6KH4HA4w8kDPOuL4gku0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YSM3vBzvi4mV0cKXOI4cnEt4PMj60bYlN/9hNuTC5rwu46N4RYr1Pw3SejCy2yTOI
	 NPlmWuiyJk39FQiQOjnTwQLrsqN8pNPhqVldspGI2eVxej4E+hBA90iTZBkFeMlwLj
	 Sw+26k28k4DompABwdkcaebqtg0woaiQupiapMbaNh9zsp0xTKvJd9elo1bW/qQttR
	 BInViF+TEhBXqDk7fY7gbZUhJxgrfehib/zTtht+AbFKWEe+ohQkmJatDxKlGflkyz
	 U6JmYE/6LPAdAi1UeE+/b9Mppmco8oQB6JuuNhUTfOIL/iiDfxWq91FihfloMakcWY
	 gVmDVgtQgQXfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C7BBD80DFF;
	Fri, 25 Dec 2026 13:49:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 17BC0389
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:49:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F1B576063E
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:49:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BcqmbPWt3YiB for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 13:49:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 349B8605DF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=ehristev@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=hKKTuTcV
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 349B8605DF
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:49:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9C2C0600B9;
 Fri, 25 Dec 2026 13:49:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63CC81F000D9;
 Fri, 25 Dec 2026 13:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798206556;
 bh=xQ5zmnmFib8f/Yf+bKZqk5z6KH4HA4w8kDPOuL4gku0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=hKKTuTcVsZq1RBaNu2VZRzJTECaMDXf61S8jcbUBkfjk2tSYhX1o+DodlCWIJhzrq
 5eAdTHLP3Q6/S3wNfy45x44VJyPesG4BasXUeyxtp+thRSB/iEnNtzz5IW9hNyoBZJ
 rTTD4mHPcfDhJKuLRm3ZGSAJZppAcbH5HBtK3Yw1n4PgeQFHlXgIn6z/hRDIVXCFZT
 mh/MgJF9rM2Mcwodw/hMcEEcG0Jg726obwB/6hiRq/+QDSemxFvgpO5zSZ+nX4aaq9
 cDP73zrXRi8+d1iPBK6G6rWMisJUea/DEv34sq0kyd19IURiRQUl4x2LsltsriEh58
 gGyhkAJ1smwZA==
Message-ID: <3d07b387-7eb2-4a13-967a-38e0f109afad@kernel.org>
Date: Fri, 25 Dec 2026 15:49:07 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 06/13] mmc: atmel-sdhci: make the GCK rate override
 optional
To: Robert Marko <robert.marko@sartura.hr>, trini@konsulko.com,
 ilias.apalodimas@linaro.org, lukma@nabladev.com, hs@nabladev.com,
 peng.fan@nxp.com, jh80.chung@samsung.com, tanmay.kathpalia@altera.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr
References: <20261224121002.254921-1-robert.marko@sartura.hr>
 <20261224121002.254921-7-robert.marko@sartura.hr>
From: Eugen Hristev <ehristev@kernel.org>
Content-Language: en-US
In-Reply-To: <20261224121002.254921-7-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/24/26 14:08, Robert Marko wrote:
> Allow the compatible match data to provide a GCK rate override.
> Keep the existing 240 MHz override for AT91 controllers.
> 
> When no override is supplied, use the rate configured by the clock
> framework. Read the actual rate and enable the clock in either case.
> 
> Signed-off-by: Robert Marko <robert.marko@sartura.hr>
> ---
> 
> Changes in v3:
> - Make the GCK override optional. Preserve 240 MHz for the existing
>   AT91 matches and let zero match data preserve the configured rate.
> 
> Changes in v2:
> - Patch unchanged.
> 
>  drivers/mmc/atmel_sdhci.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
> index 0b265196f02..08d79d4e75a 100644
> --- a/drivers/mmc/atmel_sdhci.c
> +++ b/drivers/mmc/atmel_sdhci.c
> @@ -96,6 +96,7 @@ static int atmel_sdhci_probe(struct udevice *dev)
>  	struct mmc_uclass_priv *upriv = dev_get_uclass_priv(dev);
>  	struct atmel_sdhci_plat *plat = dev_get_plat(dev);
>  	struct sdhci_host *host = dev_get_priv(dev);
> +	u32 gck_rate = dev_get_driver_data(dev);
>  	u32 max_clk;
>  	struct clk clk;
>  	int ret;
> @@ -119,7 +120,8 @@ static int atmel_sdhci_probe(struct udevice *dev)
>  	if (ret)
>  		return ret;
>  
> -	clk_set_rate(&clk, ATMEL_SDHC_GCK_RATE);
> +	if (gck_rate)
> +		clk_set_rate(&clk, gck_rate);
>  
>  	max_clk = clk_get_rate(&clk);
>  	if (!max_clk)
> @@ -163,9 +165,9 @@ static int atmel_sdhci_bind(struct udevice *dev)
>  }
>  
>  static const struct udevice_id atmel_sdhci_ids[] = {
> -	{ .compatible = "atmel,sama5d2-sdhci" },
> -	{ .compatible = "microchip,sam9x60-sdhci" },
> -	{ .compatible = "microchip,sama7g5-sdhci" },
> +	{ .compatible = "atmel,sama5d2-sdhci", .data = ATMEL_SDHC_GCK_RATE },
> +	{ .compatible = "microchip,sam9x60-sdhci", .data = ATMEL_SDHC_GCK_RATE },
> +	{ .compatible = "microchip,sama7g5-sdhci", .data = ATMEL_SDHC_GCK_RATE },
>  	{ }
>  };
>  
I am not very fond of this. The macro is already there and used
unconditionally. This is because all the devices that implement this
controller have this clock and the rate is configured in the same way.
Now we have two options: Either your LAN969 *is compatible* with the
current binding, in which case you need to have the same clock
configured in the same way, or, it is a bit different, (e.g. the clock
is missing) in which case we need to see the binding to understand the
clock requirements. However the binding does not yet exist, so please
add the binding to the kernel documentation first, and after that we can
understand how to deal with this.
For now, NAK.
