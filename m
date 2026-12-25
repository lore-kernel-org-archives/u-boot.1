Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147F2606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 13:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LZrM/8fh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb4usDTg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 856286064A;
	Fri, 25 Dec 2026 13:44:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TPUKSjNnLKre; Fri, 25 Dec 2026 13:44:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D4D406063A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798206252;
	b=Cra90wVNBPkyBkQFZNDpApZE8YT8n6Jd1zc3LQNJzlSEY+TF66nisYOrAs6xzN7Jy9Ei
	 MN4Jc2ag+Ve1rQdoMDCYg/qc20/gRv4VTjGxNyTh9K+vyztaE+6MsOOZ3rd0vzQx5B7u8
	 laqXjtp68vAZJybwPuU/o2taGqhKTlplZQc+QWTHc1Dt+CxGOK15TvmDaUcV/b8uBzQbb
	 Lbk+7yGRDPaYWg4Uvj/dpaVrknm8vVgDZYxlHVpZ1MNLkbKyUuMVxA5ZNV5rBeDyo5Bul
	 eEQwofnehyMkuw4y7VUanenfpq4KHPcsAYzdk1fmUlrqMAtyqtE2i3rPT55LN8IkRZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798206252;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=pWRw9iHdGVSYrhR+AFA33UufOVK1VDf6I6+cMqkdGV8=;
	b=eF5czgc0N/jMfchWmRHuY80XnUdrLnnylAdxhgTWwez99nlN7SyJEKQ+ndxVpcl79eMx
	 xkd7JEpo3cffoGLMp2gDHpPxj5DjwnHzEC87xKacyzerO1O8sm3AKNyrCyVz1r/H66Whg
	 8Rrr6pBKr1EstVp/WjEmmWCPGr85Hinm9xGGGty2tFYMGkbaOO6ummQ3zuWRJyKmeCjvF
	 MUtUP4b8wlkSFZTzW5ETeL+VoD9o+yuVmB80hfOEFdTUXebBWyb/uzsNep2opcFI/y+hp
	 1B5a6AA4+HTyPnmU/az0fXvcocNzLKXOZuPk8cCNRfsUUIeDaLzT+MLpWlrrWjEd/oQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb4usDTg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798206252;
	bh=pWRw9iHdGVSYrhR+AFA33UufOVK1VDf6I6+cMqkdGV8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LZrM/8fhzgzwPo9+i3OQ+qCo4ApFXaMeIk7uOOkCCguxtG3T05QsIGx3ijCudxcNa
	 UQwDTZZ/v7fY9L6CZhovoUhFMc8c7heBsCKGMBl3wMeheYzLl4v99QysNLcg4wF664
	 rSlNvQHHSgN8Aqq0iDlhceNjLku9PwzHHewG7LtbLKC9eaF2WSzKHAkYfAITtgNTik
	 VOJUy17RJXcZhGTVgK3+2AE6zQYfcDAftfL2nmNtfSTap5HIQIDSVP1xPPWXQEIR0t
	 T1ual+g9tbMGsG5yw9LUE43H51IuUhqJSF+MlJEIT0WlqsWqKCoNNvKWn7pMxowql5
	 2RONmOlwHGxLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D4D406063A;
	Fri, 25 Dec 2026 13:44:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E9AA76C
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:44:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DBD7E6063A
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:44:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4nCrZDM7S78s for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 13:44:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 299EF60631
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=ehristev@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Tb4usDTg
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 299EF60631
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:44:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AF5BB600B9;
 Fri, 25 Dec 2026 13:44:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 254131F000D9;
 Fri, 25 Dec 2026 13:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798206248;
 bh=pWRw9iHdGVSYrhR+AFA33UufOVK1VDf6I6+cMqkdGV8=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=Tb4usDTg0TT4cZD6C8Li50ftoGNxQPr0ucEnwzk9YoHBqg/aG835XVtjmGbPN8b8X
 OuhE2fKcRM9VoIDuvHKkGICkDkh1pK9myXSmWi08Y1iQbtaO3zxT/arF8P3m1cD6qy
 savg+nyIfQwbaWufonC/xZpUl6dzFjHqCG6Vr+M/CD1iUW6zGdia8Lyh4O3ZL7hCzD
 +VIKz2xJrMAEVt80HnJe3/Hs7uSqGCkp2sw6s8AzfhWswxTIXCufkkePPLLlHJVfGi
 rTSoxJoES00h6y19uSnQMFZZclv7/1w6jjSvbRRdZPCURCOmF0Hu6tuYXYADv9+OXP
 2hylD4g+R5wQg==
Message-ID: <e8635681-e979-4085-9d06-ee53f3bbb14b@kernel.org>
Date: Fri, 25 Dec 2026 15:44:01 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 07/13] mmc: atmel-sdhci: add LAN969x support
To: Robert Marko <robert.marko@sartura.hr>, trini@konsulko.com,
 ilias.apalodimas@linaro.org, lukma@nabladev.com, hs@nabladev.com,
 peng.fan@nxp.com, jh80.chung@samsung.com, tanmay.kathpalia@altera.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr
References: <20261224121002.254921-1-robert.marko@sartura.hr>
 <20261224121002.254921-8-robert.marko@sartura.hr>
Content-Language: en-US
From: Eugen Hristev <ehristev@kernel.org>
In-Reply-To: <20261224121002.254921-8-robert.marko@sartura.hr>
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
> Allow the Atmel SDHCI driver to be selected on Microchip switch SoCs
> and add the LAN9691 compatible.
> 
> LAN969x provides the GCK rate through assigned-clock-rates. Leave the
> rate override unset so each controller uses its device tree rate.
> 
> Signed-off-by: Robert Marko <robert.marko@sartura.hr>
> ---
> 
> Changes in v3:
> - Leave the LAN9691 rate override unset and use the rate configured
>   by assigned-clock-rates.
> 
> Changes in v2:
> - Patch unchanged. ARCH_MICROCHIPSW is now defined earlier.
> 
>  drivers/mmc/Kconfig       | 2 +-
>  drivers/mmc/atmel_sdhci.c | 1 +
>  2 files changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mmc/Kconfig b/drivers/mmc/Kconfig
> index b8735bb1f56..5d71740e172 100644
> --- a/drivers/mmc/Kconfig
> +++ b/drivers/mmc/Kconfig
> @@ -596,7 +596,7 @@ config MMC_SDHCI_ASPEED
>  
>  config MMC_SDHCI_ATMEL
>  	bool "Atmel SDHCI controller support"
> -	depends on ARCH_AT91
> +	depends on ARCH_AT91 || ARCH_MICROCHIPSW
>  	depends on MMC_SDHCI
>  	help
>  	  This enables support for the Atmel SDHCI controller, which supports
> diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
> index 08d79d4e75a..10dd81420f4 100644
> --- a/drivers/mmc/atmel_sdhci.c
> +++ b/drivers/mmc/atmel_sdhci.c
> @@ -168,6 +168,7 @@ static const struct udevice_id atmel_sdhci_ids[] = {
>  	{ .compatible = "atmel,sama5d2-sdhci", .data = ATMEL_SDHC_GCK_RATE },
>  	{ .compatible = "microchip,sam9x60-sdhci", .data = ATMEL_SDHC_GCK_RATE },
>  	{ .compatible = "microchip,sama7g5-sdhci", .data = ATMEL_SDHC_GCK_RATE },
> +	{ .compatible = "microchip,lan9691-sdhci" },

This is not in
Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml ,
So please add it there and have it reviewed, until then, this is NAK.

>  	{ }
>  };
>  

