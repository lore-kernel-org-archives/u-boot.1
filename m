Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C8E606A689
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 03:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K7+WkLWa;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=S/fr1Dn+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C79EC40680;
	Thu, 31 Dec 2026 03:55:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W-H8LxRoQ-Dl; Thu, 31 Dec 2026 03:55:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 86DEA40609
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798689300;
	b=Eyr6euQIPPQEgcchxbMN5ogiHsfNUP9dpdVrVktpZ9JfuzFOsLpfQzmQmRMpWbmcSN6s
	 plo0IB7kr6xoiJzYcpQMxogexRGpjAXGP5ZnJ1ZOh21uWpTGmoBOJnfVAut//IwX6Udrw
	 PUODwiAQm9JN0nOZvoi4QgcYqoqHBVmD773EouN3k0LA9mf0Z9eozNCqB8EstZ3ZVidSH
	 HQ3Yx/8UtM1MRRB2EQ6CODihs+PH7L1Jgb0dZCDaMC8dGhtPh63bFT57v69DgjxmZoGNb
	 b1ik8vO+5C3guNbGfSZkOEINxgZI678pSXGsHg+mQJRaf+M3QjMZ+TkARNZjpq8OotQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689300;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xoOM3ZPwFxE6DVx72i52Zzn9f1/YaHsUXSK7okpgPhE=;
	b=oIqRsFfsAg1dl6t+aJyxol7ICuNJFMx1YZK+8OT1EgSYm1mKHzVXPP+yOi5S+IyoQ/c4
	 wb9i8U9bNISza3io5TQwx7PUJfeh5eY/2nBpF9isMF5h7wwxXw+Xvbt84lQ60HjVG1yCW
	 n6UAkhW9puu6WiP/zVdlQgcGNubP/fyil6OtLM6vXeg/baHQBFmmewMbnF/433FGGfr28
	 nlfnDvI1MwCbVqDeIYZcUpAtuqQqPjZm4Br6/U4rfzXjt+cylak6Nu8mxxaW2blmDgSUy
	 O4LZQOYOh0Jzxq4KBBozeZITUfb+rlss0PJWPbqE81S+hCxJt0VEKziS3XD+eTB6U8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798689300;
	bh=xoOM3ZPwFxE6DVx72i52Zzn9f1/YaHsUXSK7okpgPhE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K7+WkLWa/rvYG7fBozeJgQDVIMtQE8fucSCK7Ea3jnHzfZxJdzJ30AztYsZ0IgUiU
	 xKPMr1PUO7B/ta0Ic+QTGfib3T6Ash35fbY2/1m/X8//dwry4K+kvt1AQvE6mEZBAx
	 cfhphAw9DSIPUGS1YT1QlCRWSTmFyyUmlxGlDrFzsauCIfBzNEVK39Jc9DDnnjBNYT
	 +iOSTKjRUMO6s7Al6cJckT60UV2uq+CZ7HCaODCvFY7Dd8DreZQjNjj8cHM8XzGj5F
	 nmoITHUc9T3izBqloWWyh1UNH2P4iccjd/4c4VQ0O1iFUqma1cdpgaZTlAIvibCGLj
	 pbbRqzpLpKaqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 86DEA40609;
	Thu, 31 Dec 2026 03:55:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CD29E4E
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6AB2780B75
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HxJfWbuerROD for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 03:54:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8FB9880B6A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::202"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::202; helo=mout-p-202.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=S/fr1Dn+
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org
 [IPv6:2001:67c:2050:0:465::202])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8FB9880B6A
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:42 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4k0CkQ6RQMzMm3d;
 Thu, 31 Dec 2026 04:54:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798689278;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xoOM3ZPwFxE6DVx72i52Zzn9f1/YaHsUXSK7okpgPhE=;
 b=S/fr1Dn+tHb+5BpM8uQB8S6OGyC/G9Wwx9rAlZiBYpLnXMti2OlJEglXKYfoCNOylM+c7z
 KpSYpK1I2p30rooiYRKJrRQTaiDy5Tb/GNzMlh8G9uzR0tKi3wh04NrQ6M4D4K/nTb2hvg
 f2IOH45NMiCZO9edvJVEk7ijk9iVjWkjUs7w5meyyGOQVA/Dr15+3AlxJW3wjH8cX5ttRH
 eqza//90No3nYtGPOamQQB+Yl8JYSKm18ALrNiam79CY0JBSW3y7fvdXzGDD1bCqHXPReg
 jhR7Zzkyms9SQoXEu6c1zoCCfdQ7ZJRjqf+dQlh2PXq/19SpqhplsVN9ZCnhRA==
Message-ID: <b9efc056-30b2-43de-b4c6-eee09ae713a4@mailbox.org>
Date: Tue, 29 Dec 2026 23:47:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 07/14] env: flash: Factor out the flag update of
 env_flash_load()
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
 <20261229-clegoffic-env-flash-erase-v5-7-e055d9382a80@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-7-e055d9382a80@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: tbp9baad5yj9dxq8moduyiuswtbeeccb
X-MBO-RS-ID: 0c560cd56b0b72a4c11
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DATE_IN_PAST_24_48,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 10:26 PM, Clément Le Goffic wrote:
> env_flash_load() unprotects a sector, writes one flag byte and protects
> it again in two places, without checking the unprotect or the write.
> 
> Move that into env_flash_set_flag(), which returns the error.
> env_flash_load() goes on when the flag update fails, as the copy it
> loads is still valid.
> 
> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
> ---
>   env/flash.c | 44 ++++++++++++++++++++++++++------------------
>   1 file changed, 26 insertions(+), 18 deletions(-)
> 
> diff --git a/env/flash.c b/env/flash.c
> index 6d037fe69bca..0501e50b280f 100644
> --- a/env/flash.c
> +++ b/env/flash.c
> @@ -114,6 +114,30 @@ static int env_flash_init(void)
>   }
>   #endif
>   
> +#if defined(CMD_SAVEENV) || defined(LOADENV)
> +static int env_flash_set_flag(env_t *env, char flag)
> +{
> +	ulong	addr = (ulong)env;
> +	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
> +	int	rc;
> +
> +	debug("Protect off %08lX ... %08lX\n", addr, end);
> +	rc = flash_sect_protect(0, addr, end);
> +	if (rc)
> +		goto done;

goto error;

> +
> +	rc = flash_write(&flag, (ulong)&env->flags, sizeof(flag));
> +	if (rc)
> +		flash_perror(rc);
> +
> +done:
> +	/* try to re-protect */
> +	flash_sect_protect(1, addr, end);
> +
> +	return rc;
> +}
> +#endif
[...]
