Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14724606A683
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 03:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nt3D1mRs;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=N2vfOTEO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D6F040663;
	Thu, 31 Dec 2026 03:54:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L0Ty6wxNBplM; Thu, 31 Dec 2026 03:54:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9C92340651
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798689295;
	b=rm3q56c6a4p5RywP7v+/Zh83/e9p4dwMi9Zgizz5Vs49kyQeDhmhrb+34wjnqQBoKBu3
	 QnEWwMReQg3NFKXFuCshW1T00jPvflCAMQmYoYc+ClZOSeuWxlsQf8omCSZPBMhXrSMef
	 7viu36ORUaDOWxNhrsYIw8ltficEoFpjpyhA8etuN698v/P5n9LJcYKqNbaBVMzQzIpJ3
	 gjrpi3qPEKay/zX5io1fQSHIzpZ6PdAVoUD6Qw1ioCafQb6z6k/tpSqIynkrDWo7cA8+Q
	 BemlSAkZ1ujNgBfJ1H49gztIruKquHeCDJVAE0PIAB0+/D+Ifa87dzcgT4OJ9uUYkCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689295;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zawIUAa/7byJEisvugRNlvWR/TbKszjbNCuASI+pAyo=;
	b=KnWFKAl2pUcGAUJI8HuBjNM3i8u1bS7dFMc+fdZyhcKMzQ+65tJwSCzlCUfyFFzsPZOE
	 AaC266GxqkVidchdG4ZbYqcFeH3pDRdn52wTn1/Sk1tLwDSkTvg70wduBKIJWoCYWKGtb
	 icwDdNq+erjPaR7Yado7I3x4qLBjcLah0T/4SjzgEopXeTwNNRs8Jn8nCxphZVcM3EU9r
	 zPHxLBQJ2sKHUjFNWtfp92GxhMiJOiurkkTAGFXo1U7TvJSYZJjxTCvT3T2hNIMkFLw7C
	 KthyfEjxU1l9a1S/+cCUs4I/E3NmGnDoqP/o7u3hzntVCJVEozlPIsvyBGol6pEiE9A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=N2vfOTEO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798689295;
	bh=zawIUAa/7byJEisvugRNlvWR/TbKszjbNCuASI+pAyo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nt3D1mRsnpLkwL4onmago6IjIcYJ+0xKcvyiTenkaUAmX61NSifF+51ACAmn8L/3k
	 iEJsNF8oZxsj4DgIMKzA9Nh9yo1o4fCe6Rz6vvitbgvegtciyCTpfYvyDBXKCH2+yV
	 UVidz6L5bIMIWZTBPQpR0f5BSiL09RExAQ7hNHKVgnctBhAI8bPEpkGDmIWYbGoTNr
	 nUrRDFumD8Cwzl5ZK5xWS2R/Z/vB8+F7UnYfgXUvR9ML5brSrsvWPLORgBAt6kjzmH
	 LqZfPuanMnI2pcaO225pxySXrNlMIn128RFK0UNnV0lQKEvVJn5tBagVYnyW2jmn18
	 Wneo2NNEfHD9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C92340651;
	Thu, 31 Dec 2026 03:54:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 322213D9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 17B7E405A4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AQUp6APAdUUD for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 03:54:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 03AF34051A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=80.241.56.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.171;
 helo=mout-p-201.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=N2vfOTEO
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 03AF34051A
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:41 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4k0CkQ1KpDzMly5;
 Thu, 31 Dec 2026 04:54:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798689278;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zawIUAa/7byJEisvugRNlvWR/TbKszjbNCuASI+pAyo=;
 b=N2vfOTEOsQAgZdZOPR/P8VmW/lWsKbO8Kz2d/1VKI2c8HZbUZvqJi0ZtzaUWrSK7zsotK3
 8QsPn8cRPTgDlmj6x+TQioSS2IBhOROUE8GTMHqegYqvWzOLbj569j6Tycx9BvCL1i3Wpm
 lKXmfFiTOQeQBzkV9fBmXVBymHyYsCF30bIoUJJIRvBKjCpKlGeTVby1XLQwwwv3X8rTwQ
 Ex2Ci9pLE/5rlEEg+XRAJCPx5pNrwQwj+MkE33UJ0G+rO55xf8kYeKXadZzaGxaVN6pzes
 YoQa910HSFTFdmBnS/daqYrrwwvb9TtEZU3HPZyHdxpjlXsU+B7U/6IlYvvf1A==
Message-ID: <0492629e-5fd7-4978-a5eb-f4e9cf3a8bec@mailbox.org>
Date: Tue, 29 Dec 2026 23:44:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 06/14] env: flash: Prepare the data before unprotecting
 the flash
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
 <20261229-clegoffic-env-flash-erase-v5-6-e055d9382a80@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-6-e055d9382a80@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 98c84857f39da703c0c
X-MBO-RS-META: cofk7e1r73jey9s5tcyouhxxgjq8joup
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 10:26 PM, Clément Le Goffic wrote:
> Both env_flash_save() variants export the environment and copy the rest
> of the sector, but in a different order around the flash unprotect.
> 
> Do both first in each variant, so that a failed export or malloc leaves the
> flash untouched and protected, and the function can return directly.
> With the same order in both variants, it is also easier to validate their
> factorisation later.
> 
> Suggested-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
> ---
>   env/flash.c | 41 +++++++++++++++++++++--------------------
>   1 file changed, 21 insertions(+), 20 deletions(-)
> 
> diff --git a/env/flash.c b/env/flash.c
> index a376476a45ac..6d037fe69bca 100644
> --- a/env/flash.c
> +++ b/env/flash.c
> @@ -129,18 +129,6 @@ static int env_flash_save(void)
>   	ulong	up_data = 0;
>   #endif
>   
> -	debug("Protect off %08lX ... %08lX\n", old_addr, old_end);
> -
> -	rc = flash_sect_protect(0, old_addr, old_end);
> -	if (rc)
> -		goto done;
> -
> -	debug("Protect off %08lX ... %08lX\n", addr, end);
> -
> -	rc = flash_sect_protect(0, addr, end);
> -	if (rc)
> -		goto done;
> -
>   	rc = env_export(&env_new);
>   	if (rc)
>   		return rc;
> @@ -154,8 +142,7 @@ static int env_flash_save(void)
>   		if (saved_data == NULL) {
>   			printf("Unable to save the rest of sector (%ld)\n",
>   				up_data);
> -			rc = -ENOMEM;
> -			goto done;
> +			return -ENOMEM;
>   		}
>   		memcpy(saved_data,
>   			(void *)(addr + CONFIG_ENV_SIZE),
> @@ -165,6 +152,19 @@ static int env_flash_save(void)
>   			up_data, saved_data);
>   	}
>   #endif
> +
> +	debug("Protect off %08lX ... %08lX\n", old_addr, old_end);
> +
> +	rc = flash_sect_protect(0, old_addr, old_end);
> +	if (rc)
> +		goto done;
> +
> +	debug("Protect off %08lX ... %08lX\n", addr, end);
> +
> +	rc = flash_sect_protect(0, addr, end);
> +	if (rc)
> +		goto done;
The protect handling can be more fine grained -- unprotect the flash, 
erase, program, protect the flash, then update the old copy -- 
unprotect, write, protect.
