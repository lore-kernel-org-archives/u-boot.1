Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A0F606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 09:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kOIeA1BU;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=W9AzfQn4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AAAAA80BD7;
	Mon, 30 Nov 2026 09:46:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k-90r4zXSLO1; Mon, 30 Nov 2026 09:46:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D2A5B80BB7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796031967;
	b=kPNdwyf83vCB0nSzncv1L0dRTuxIuQu8gP0LE8i/Cv+SW7PbmUsAZ9dzs0ip6zThiQXU
	 mSWWU37YIGtVjSRJ0/hJgjmKKbGqqxepRV8llgsvAW+vdOuGikwbH7r8mS+EG5wSRqZKs
	 6hWeD2k+EtQS0TmyWdMbgQ9GafM6/4KalNjlAtykS8aVzIrwGq2Lj0DHmP+W9KO3BMuQH
	 2dSBlbJCK5PIp2DnZnfRloG695709/h6GneKA7IvvNCsCLBpzZncKpSCHTycrVcP1BTke
	 NPzfG1hh2AE9LEmbHOKKC7LQI0MGxl+icjsT9shT+y3rk9MoHOFFQVLK1kxqzJzM+9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796031967;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wEMW4uG/G82ocFVrsYTdD7V/647fAzTY6jNZ7+LVFd0=;
	b=r+77LnTz1fUHbsp9Hm37njIbJNaZHPBkK/4AqqGJ0Fze+N5jPkRKGDUIXHXjfRtdCToT
	 Q7FapRSE3ddOWA7HU5Nk9d0QDRP/lLO0ZQpRLXonOVmXjjJQmvs++iK2RhNejNkrt4l8v
	 x7NKll8xg2pAt4UX4Ns5ZOTI8OlLWV6TK77gZv+HLuHH0h9iG8t3Br1pm+6/M30TmcP5p
	 Kj1B63ctpzMxDToRdwtI1q9A3hmtlpTz2Qdp7qYliE/XF8WbSqaC1ntZTNn7BpEiVeqG+
	 TD2qgL/+9Dw2JYSvEqGY9nHI8WrXveouWDtijj7qE4l+nbUaE2dW0Ajf/8RipwD2f0Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796031967;
	bh=wEMW4uG/G82ocFVrsYTdD7V/647fAzTY6jNZ7+LVFd0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kOIeA1BU/F5NvvMGH530VAi8gpaAB0AYDDlM/9rk8dc+BRPAZIQAAQ2SMb2IPMAC7
	 OFf8cIUs450P51r47lhv2bSDTsFGCtO36aJzexCC9ZWsa64tRRjjd/FIYXcZXe9aZb
	 2uEcRUv7n4jJNmUZ3nggsO1BOMVuAoNBEWtRWgD5AlRkCD8jgEyciH8HeYiYDsdLD2
	 66QZ3jwkkT8W7QoNhRp9EXFKXwdrssgIFgC4KnUP2vmHxieuN2tT+Oc35D2R5SVjIL
	 rcm+WelVn9CBlsswaB4fOBRMvhMbfp4k9BNOAeh+ByDALrsHexpWedrP7Qc4ceMyuF
	 PsALLNfufMcKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D2A5B80BB7;
	Mon, 30 Nov 2026 09:46:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 042D0712
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:46:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D5D6340122
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:46:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h6ILJxslIEnQ for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 09:46:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D7FAB40064
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=W9AzfQn4
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D7FAB40064
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:46:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D9E1D10CF42; Mon, 30 Nov 2026 10:45:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796031957;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=wEMW4uG/G82ocFVrsYTdD7V/647fAzTY6jNZ7+LVFd0=;
 b=W9AzfQn4mJf1CZS+ciUbT7k5G2xSTO/nlCb+cj9HT9tOcmaY1jSAhmsGVbLjiHiYDtvRz1
 8jMznbNfyq0rX4uE9DIPr3QyXlw93nksFkr4sh7ruRVYifLuihmpgkG1V5J5wnrGIUvyg9
 AvTNHk3/CzYJsyTQM5raesh0sHc8s6LgFTISftTRuEJcYyb2OkpNcLyWcfef1UxbnpxAxP
 fQJhCS/xXnH7jo4Z/BP5TftmrZ3h8i1J3XSjDpR6mPfpHVx+f0kSAug4ixBX0XXRN9R+Nt
 hlIPHAeIZXGWyHocpuyoKOYrmMLgLqXEaJ55BdSK9/CMoSUlPQH8VvUIbmFMlA==
Message-ID: <9ca0cee2-3028-9c93-bd9d-66dafefc9985@nabladev.com>
Date: Mon, 30 Nov 2026 10:45:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH v2] i2c: mux: Inherit bus speed from parent when
 clock-frequency is missing
Content-Language: en-US
To: Michal Simek <michal.simek@amd.com>, u-boot@lists.u-boot-project.org,
 git@amd.com
Cc: Tom Rini <trini@konsulko.com>
References: <8b492db4abfec0da73d421c9e290a03629e7444c.1796031232.git.michal.simek@amd.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <8b492db4abfec0da73d421c9e290a03629e7444c.1796031232.git.michal.simek@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Michal,

On 30.11.26 10:33, Michal Simek wrote:
> Every i2c mux channel is a UCLASS_I2C device, so i2c_post_probe() reads
> clock-frequency from the channel node. Channel nodes usually do not
> describe it and the I2C_SPEED_STANDARD_RATE fallback is propagated via
> i2c_mux_bus_set_bus_speed() to the upstream controller. That silently
> lowers e.g. 400kHz configured on the controller to 100kHz as soon as
> any device behind the mux is probed.
> 
> Keep using clock-frequency when it is present on the channel node but
> otherwise take the speed from the upstream bus without reprogramming
> the controller. Add get_bus_speed() to the mux bus to report the speed
> of the upstream bus which also handles nested muxes.
> 
> Signed-off-by: Michal Simek <michal.simek@amd.com>
> ---
> 
> Changes in v2:
> - Check parent (Heiko)
> 
>   drivers/i2c/i2c-uclass.c           | 28 +++++++++++++++++++++++-----
>   drivers/i2c/muxes/i2c-mux-uclass.c |  9 +++++++++
>   2 files changed, 32 insertions(+), 5 deletions(-)

Thanks for the fast fix!

Reviewed-by: Heiko Schocher <hs@nabladev.com>

I pick it up and start a new CI run ... I think it should go into
2027.01 ... as it is a fix...

bye,
Heiko
> 
> diff --git a/drivers/i2c/i2c-uclass.c b/drivers/i2c/i2c-uclass.c
> index bb32ebd9981f..fa9eb5f258d1 100644
> --- a/drivers/i2c/i2c-uclass.c
> +++ b/drivers/i2c/i2c-uclass.c
> @@ -729,14 +729,32 @@ static int i2c_pre_probe(struct udevice *dev)
>   static int i2c_post_probe(struct udevice *dev)
>   {
>   	struct dm_i2c_bus *i2c = dev_get_uclass_priv(dev);
> +	struct udevice *parent = dev_get_parent(dev);
> +	u32 speed;
> +	int ret;
>   
> -	if (dev_has_ofnode(dev)) {
> -		i2c->speed_hz = dev_read_u32_default(dev, "clock-frequency",
> -						     I2C_SPEED_STANDARD_RATE);
> -	} else {
> -		i2c->speed_hz = I2C_SPEED_STANDARD_RATE;
> +	/* An explicit clock-frequency always wins */
> +	if (dev_has_ofnode(dev) &&
> +	    !dev_read_u32(dev, "clock-frequency", &speed)) {
> +		i2c->speed_hz = speed;
> +		return dm_i2c_set_bus_speed(dev, i2c->speed_hz);
>   	}
>   
> +	/*
> +	 * A mux channel without clock-frequency inherits the upstream
> +	 * bus speed instead of forcing the default rate onto the controller.
> +	 */
> +	if (parent && device_get_uclass_id(parent) == UCLASS_I2C_MUX) {
> +		ret = dm_i2c_get_bus_speed(dev);
> +		if (ret < 0)
> +			return ret;
> +		i2c->speed_hz = ret;
> +
> +		return 0;
> +	}
> +
> +	i2c->speed_hz = I2C_SPEED_STANDARD_RATE;
> +
>   	return dm_i2c_set_bus_speed(dev, i2c->speed_hz);
>   }
>   
> diff --git a/drivers/i2c/muxes/i2c-mux-uclass.c b/drivers/i2c/muxes/i2c-mux-uclass.c
> index 7f4eb914af2e..1a00f79764ef 100644
> --- a/drivers/i2c/muxes/i2c-mux-uclass.c
> +++ b/drivers/i2c/muxes/i2c-mux-uclass.c
> @@ -169,6 +169,14 @@ static int i2c_mux_bus_set_bus_speed(struct udevice *dev, unsigned int speed)
>   	return ret ? ret : ret2;
>   }
>   
> +static int i2c_mux_bus_get_bus_speed(struct udevice *dev)
> +{
> +	struct udevice *mux = dev->parent;
> +	struct i2c_mux *priv = dev_get_uclass_priv(mux);
> +
> +	return dm_i2c_get_bus_speed(priv->i2c_bus);
> +}
> +
>   static int i2c_mux_bus_probe(struct udevice *dev, uint chip_addr,
>   			     uint chip_flags)
>   {
> @@ -213,6 +221,7 @@ static const struct dm_i2c_ops i2c_mux_bus_ops = {
>   	.xfer		= i2c_mux_bus_xfer,
>   	.probe_chip	= i2c_mux_bus_probe,
>   	.set_bus_speed	= i2c_mux_bus_set_bus_speed,
> +	.get_bus_speed	= i2c_mux_bus_get_bus_speed,
>   };
>   
>   U_BOOT_DRIVER(i2c_mux_bus) = {
> ---
> 

-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
