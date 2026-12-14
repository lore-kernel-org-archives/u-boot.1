Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECD5606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 12:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uMEDCYmf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STi83OQS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2DF17406C3;
	Mon, 14 Dec 2026 12:00:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fETq1AjThYht; Mon, 14 Dec 2026 12:00:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6F98D4067A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797249651;
	b=de6yY4NFCf4VBhl7rlQj+xiW5Q7ysM2Jw23Z6jqNGzosacMHeSonD5ebqJZ/MHop6D6C
	 7TEFDH6y7/lnqYCBNp0Ug0KCI9xizuWPJpn8BN+kIsR4vO5YMpAj/NQXMBSSfnmMeUYgn
	 N0gmNzbh/mC5eChdUtqurYH8h1RwC31/NJABf1VNLShVZ0zsaxuLCeFuVHNASSRWodz7r
	 lMYpbK/vcVB8hZr5yJsdQ5ZR0BlGNDQOCzVk+dj+AndKDBnfPWI2INYQSfI7MqHHJa9WW
	 PI9n4r7Aa6EJSOOC7yTUJQc2S8HH88f1rVpc8uAQgQ652OeMlQqOloWZ0ZCgj9q7ISA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797249651;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KjCZcsBrWBOHKhYMp3cMOXGWyjXztjjgxkNC5FxcDVk=;
	b=jA549MQ/hM1ihC0bpImzfHbY9MQQtaEmB9qqTP6RDYtpgFBP/c2X9QTgC8VsY+jXg12a
	 9fZC7qbQkVBrU93rxAnTpQ13B5yuXef7/8RT7DZiADQ0U7S6cAl62rqVYN4tqNUFhalNk
	 gdmeMRS24/W9hrAUShf1Cy+NJnRacG8qoWlP13UYK5z0D3RWe3q91DcxllQV3X/JKEu1w
	 Pv7E0SnTsDvhqkOPv8SHu6SrgVIiOIFJiafkbPUgATPW34+ECN0mb8DSsXaPiU0+XotHP
	 OozM3P92TslvzuBYXpHIwFZayGB6taPRoTxyooZJLZn1a9N2Jgi/XQko7zXcQsqBNGg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797249651;
	bh=KjCZcsBrWBOHKhYMp3cMOXGWyjXztjjgxkNC5FxcDVk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uMEDCYmf4cbvMYL1itkjch07JOUDGCxM115G+Muz7X3JODf1KYfis1KhpAOEbkVcS
	 92xk/+pMIi7sCCvp2DAMtt/IiZs13rXqGhIRQx4X5HD1GLHVX6FxnyTnydJ4Q4Afjk
	 RQlZU7rGigobEPvjrLlH2CjQxV74++aaQMG6FsM11jNCLBqEj3m0ThfbQ2nO08U5Gx
	 oF2ydmVFY+EBwaxDwjtBUQGrnUQnMUV9mR3nFjfrZYaUY5YPi4SM6ln59Jx0IFSpoV
	 quLNpOy8zS6ZtovZvxlqFVtbtQET2zKfVUnZyHsuq/Zenk09J8PP4LH6UBJJu3uOyt
	 TIs+YawsVCcog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F98D4067A;
	Mon, 14 Dec 2026 12:00:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D21A5D7
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:00:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B82D380D80
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:00:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tpntPPi0QfHI for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 12:00:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8262B80D7D
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=ehristev@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=STi83OQS
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8262B80D7D
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:00:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 40AE362020;
 Mon, 14 Dec 2026 12:00:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 516E61F00936;
 Mon, 14 Dec 2026 12:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797249647;
 bh=KjCZcsBrWBOHKhYMp3cMOXGWyjXztjjgxkNC5FxcDVk=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=STi83OQSSY2F2r4YgCmEifd3Kb5FfpCfH8x/Fz7D15Ep1STMIqUyZCvgypawR3z1P
 qoDBaF075j2E6dkV0Bpt1YyC1TP7CJzkEu9P2FI+TW4XXB8iy9Bv9E6tskBVSLag4q
 MvpZXAZvkYaYwsBF+aqI0M1rINIlO5fptJ/nf0M3GAGH8ASnVE13soVHTzhUeZEeiq
 luRQUwIRDRgpa643WhU3rt7wfmWbuQUGSwXLfVyObdq4LemY1V2iJPCfea6unqdOcX
 OlgXTnkzWvMlraqEnnNlxKTDomnZdm8ItKPXyRGfuqiFzgelvHWIOXylhN2YHUdr8Y
 fyqWXY7Be0RTg==
Message-ID: <d5cc8d60-e202-402f-95bb-7d6b754d1975@kernel.org>
Date: Mon, 14 Dec 2026 14:00:14 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 06/15] mmc: atmel-sdhci: set GCK rate based on
 compatible
To: Robert Marko <robert.marko@sartura.hr>, trini@konsulko.com,
 lukma@nabladev.com, hs@nabladev.com, peng.fan@nxp.com,
 jh80.chung@samsung.com, tanmay.kathpalia@altera.com,
 jerome.forissier@arm.com, marek.vasut+usb@mailbox.org,
 u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr
References: <20261211133730.975206-1-robert.marko@sartura.hr>
 <20261211133730.975206-7-robert.marko@sartura.hr>
Content-Language: en-US
From: Eugen Hristev <ehristev@kernel.org>
In-Reply-To: <20261211133730.975206-7-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 15:36, Robert Marko wrote:
> In order to add support for LAN969x we need to set the GCK rate based on
> compatible instead of defaulting to 240000000 Hz as LAN969x uses only
> 100000000 Hz.
> 
> Signed-off-by: Robert Marko <robert.marko@sartura.hr>
> ---
> 
> Changes in v2:
> - Patch unchanged.
> 
>  drivers/mmc/atmel_sdhci.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
> index 0b265196f02..f3a030ffde5 100644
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
> @@ -119,7 +120,7 @@ static int atmel_sdhci_probe(struct udevice *dev)
>  	if (ret)
>  		return ret;
>  
> -	clk_set_rate(&clk, ATMEL_SDHC_GCK_RATE);
> +	clk_set_rate(&clk, gck_rate);
>  
>  	max_clk = clk_get_rate(&clk);
>  	if (!max_clk)
> @@ -163,9 +164,9 @@ static int atmel_sdhci_bind(struct udevice *dev)
>  }
>  
>  static const struct udevice_id atmel_sdhci_ids[] = {
> -	{ .compatible = "atmel,sama5d2-sdhci" },
> -	{ .compatible = "microchip,sam9x60-sdhci" },
> -	{ .compatible = "microchip,sama7g5-sdhci" },
> +	{ .compatible = "atmel,sama5d2-sdhci", .data = ATMEL_SDHC_GCK_RATE },
> +	{ .compatible = "microchip,sam9x60-sdhci", .data = ATMEL_SDHC_GCK_RATE },
> +	{ .compatible = "microchip,sama7g5-sdhci", .data = ATMEL_SDHC_GCK_RATE },

I remember the GCK is connected in devicetree, so it's better to request
the rate from the clock connected, through clock API.
is that possible ?

>  	{ }
>  };
>  

