Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FD7606A334
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FGKojsav;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=fKSqJCt+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9932740A43;
	Tue, 22 Dec 2026 19:59:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5oi0IOaU343r; Tue, 22 Dec 2026 19:59:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CD2D24070C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969560;
	b=EFf2aA2mJ0uqvLzFFvf4wOIbOXrik5W6EcayZqOIuffiQqLIWC7qiMXnLb/O60dtP5J6
	 HCLh/sWyg4ZKl3aijpzndUk6OSX/UlmTRVf0yUIUehb+SRpZxBD3uzaXM7fpNzFyEtnW7
	 lDeCqu5YTliUjfZIl51r2IRyeAJB8UUTtaL7DICRCVqWBCP3nH7Wm1MMfLcApekZe0mjl
	 Oy/WyivLqTJWgB8mf58YNfpsFlvjOb/4BWtWjJYUmATlwDD1t+utpiPPpgXMmL20jEics
	 uNMsbMqlq85LBp2K8D4mI1+JLFq07vTHJYpYqnMmdpPKjekTwpK0PgVrAXVO9mKwJLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969560;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=01ozrgEa4Z61skBN91vh3SqVU3FUzcS8U/nkvNDQDhY=;
	b=MUdIubVIqmJ6Z4INbTQ5LDLaqQFboVqbHJ4r6vbotsbp2tICgnYZufdbAkU8bbYdkEui
	 Bge7/E0kB9FCpmtBck5lik72c6SmzTbemTlbJP2Xkl+2ujTDvFLQUUeA1TC7OZRAUOsAy
	 b6/ura0mvc3tu76YTaYrsl5ngFjyrnIVTSHld1gzZLUznySvmPf4SUzMNMzzCp5qR/etg
	 xHzpxQD+0RQYT1Gapkb1lSwv3c0qNgrKGDvSw53G6akilMvKFUjNPwshN819SYXJp+blY
	 xrAJx8edPLSpB5wYXBNkoKhabDXuVQeVjTgNhAcRjt3c+sXd5HqEtCGtfqKAB7JRkEw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969560;
	bh=01ozrgEa4Z61skBN91vh3SqVU3FUzcS8U/nkvNDQDhY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FGKojsavmBOnlWS7rsHGADi/HH/7opp3RmUsz15thsVDofQ582mD94N8o277xVQ38
	 2x1zIwTZ6FIjYb+cldBKCkzKZnpJFpm27xz/T6TjJ2SIpHLU/HJ/tokHPWc1I3Sm0y
	 4zEJ0vJzlfhwNmsNevUlZESz+N8oSA77QiiDLlqLzz1Eycb+4PMd8mg3Hkfu+0l0Fa
	 4e+sRK4XPfGk2EgBdfM3kbokRESaTENIn2RcRzsVoBYdDiQ/hYacdJC/KZkfBjwdD8
	 5kbsMPfJWe1W75KoqCYFNbMOv/AsTVq+ZKPgbrsoEhMpHGf6gcRHChTLl1AjWEsbps
	 8D/+JQ8jCX0Lw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CD2D24070C;
	Tue, 22 Dec 2026 19:59:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 591D2352
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3F22380F24
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZftgPDXfMnGy for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:59:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 514E280E7C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=80.241.56.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.161;
 helo=mout-p-103.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=fKSqJCt+
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 514E280E7C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:11 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jv5YS3GSKzKpBX;
 Tue, 22 Dec 2026 20:59:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969548;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=01ozrgEa4Z61skBN91vh3SqVU3FUzcS8U/nkvNDQDhY=;
 b=fKSqJCt+/5s70/ari8ovkTLup3aqj1PPg0EBJXU134oddGXTwitPqtESHtQlp+TfZeUq2S
 OdleKmbjahNOb+eT+6mtFXmpXzpT3beOddkMdzqjqJ2uPhFVAmJGD/ZgpVbF6jU6HMx7eJ
 w0T2nLOXbhUd2w0SUYe7gXlJyH8ReMvqgGTdK5IfmR7N67h63buBZxAf+TIEGSsuPR2xHn
 g4RgHJ9E4gu623LDCHlFK0zitxka/tNHqdqsFJ/rdf28NlQbkfNB3d75+RKVXBPSHMkp4t
 YXqIBSnjT4oWDJRzRi9dBAvux5l9Tll8tyTkcRbnuVsJfHOUa9bjwNbXrllJIQ==
Message-ID: <6becdab0-d848-4e4c-9485-50e9a73018a2@mailbox.org>
Date: Tue, 22 Dec 2026 20:57:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 5/8] env: flash: Add an erase operation
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Fiona Klute <fiona.klute@gmx.de>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-5-65d35a7f7e67@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-5-65d35a7f7e67@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 9a4e87a083e7be6fe69
X-MBO-RS-META: jspwcu7nqmb7ncd4puog95cr6cbw9a4j
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 10:47 AM, Clément Le Goffic wrote:
> The flash environment driver has load, save and init but no erase.
> 
> Erase the env sector with env_flash_rewrite_sect(), and with
> CONFIG_ENV_ADDR_REDUND the redundant env sector too. The driver only
> builds save and erase with CMD_FLASH, so ENV_IS_IN_FLASH selects
> ENV_SUPPORTS_ERASE only then.
> 
> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
> ---
>   env/Kconfig |  1 +
>   env/flash.c | 16 ++++++++++++++++
>   2 files changed, 17 insertions(+)
> 
> diff --git a/env/Kconfig b/env/Kconfig
> index f3a7a6578d64..0684246b24ad 100644
> --- a/env/Kconfig
> +++ b/env/Kconfig
> @@ -158,6 +158,7 @@ config ENV_IS_IN_EXT4
>   config ENV_IS_IN_FLASH
>   	bool "Environment in flash memory"
>   	depends on !CHAIN_OF_TRUST
> +	select ENV_SUPPORTS_ERASE if CMD_FLASH
>   	default y if ARCH_CINTEGRATOR
>   	default y if ARCH_INTEGRATOR_CP
>   	default y if M548x || M547x || M5282
> diff --git a/env/flash.c b/env/flash.c
> index 7697afa340e5..fbb66ac2a4e7 100644
> --- a/env/flash.c
> +++ b/env/flash.c
> @@ -284,6 +284,21 @@ static int env_flash_save(void)
>   
>   #endif /* CONFIG_ENV_ADDR_REDUND */
>   
> +#ifdef CMD_SAVEENV
> +static int env_flash_erase(void)
> +{
> +	int rc;
> +
> +	if (flash_addr_new) {
> +		rc = env_flash_rewrite_sect((ulong)flash_addr_new, NULL, NULL);
> +		if (rc)
> +			return rc;
> +	}
> +
> +	return env_flash_rewrite_sect((ulong)flash_addr, NULL, NULL);
> +}
> +#endif /* CMD_SAVEENV */
> +
>   #ifdef LOADENV
>   static int env_flash_load(void)
>   {
> @@ -340,6 +355,7 @@ U_BOOT_ENV_LOCATION(flash) = {
>   #endif
>   #ifdef CMD_SAVEENV
>   	.save		= env_save_ptr(env_flash_save),
> +	.erase		= ENV_ERASE_PTR(env_flash_erase),
Shouldn't this be gated by CMD_ERASEENV ?
