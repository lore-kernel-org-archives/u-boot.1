Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8F4606A689
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 03:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eY6MSAsT;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Ss9Oavq7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9663C60744;
	Thu, 31 Dec 2026 03:54:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WrAY929ibmJJ; Thu, 31 Dec 2026 03:54:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CD53B6071E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798689299;
	b=PHQzj4B1UEVnxstFnnDUAyEuWQgNsXe5/LKc5LT4FU9ICqiWZ9hjVC4Kvz0E/pwPuPW8
	 QjPBrc3ABvTaCDsDakGf/v1LXZ+mYZHYyTG+IYsc2qB6k5RLc0wj2Ze4TsmHD4mw7l29E
	 rmBT2HpudRPoLqtScba7jRc3FXKtuBYiJRxjxuOwGaMJgmXVlClXUNjECmJIJ++99/3ek
	 m0tFvuix/pK18Tx+GmQTl+fLPbbD6HBKhYPraw5iq5OpUGPrnxDxc0A8mS7HbtSsJvM/b
	 VQ2TpfOJ1XDgTmlAdmI7JtN2TYWoUxkg3It8eSc0N0giyJtKJEwjKnQvgrjxCfmfEgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689299;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sk2ayMxjQLikFLg1yI35EGMpW08xm8LaqEj+/CoH1k4=;
	b=oKGWWXMss08nSHAzLskKWUlsRUSnfpyaMb8HaiF5AiTwVwTNzBd8qaJKyFfGsq03145Z
	 qXFk1M40p9q+XBs7Zr6P4jInREg2EMTLCKSY+o2sGzqtoDnyJhVkwzgaf0P1ZVKSxY7Ep
	 cT9YJ19Hbvw2zJ4MiWvPquKXJ4AGcBS9xhjg1ChB+/0xk7AL2thVDbv7aVXY81Otnf6RL
	 EhaLszyLiQEEew4a7kQuJANA44CxVeT2SpKv/tQ6V7+wqPt2ym6GnbVInM5fGUMNX5cV0
	 +ATllYQyXvlwKJVefAosK4zV/wA6kty+e2xbuUKAPVJvvEUqvyTcgFGfyjT+tApn5aA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Ss9Oavq7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798689298;
	bh=sk2ayMxjQLikFLg1yI35EGMpW08xm8LaqEj+/CoH1k4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eY6MSAsTo3ozx/AQ8NEB6DfVD1pE7FlvRi+7cu0sIU4N6tfeKDGe/qX9s+jYqkXqz
	 JUGmdUxk6gKn3cQrSlJkfcKkJgRh+upkc9PDRxRe6XIob4jREOC0apWJQ2HtAIuiZj
	 3A5GIE2GZw+/9Pz3rleAFvqV47Fpg5J+mYtCXUl+GGWe7HsqfhwNWI++eCSgLfynBr
	 SSxN+BGlTGuMCfT4v6qwBXRNXUw227UcjTY5MhkgVb9Ugt1cyh7LCO/hf5A8O7+Mk1
	 vqzkhSstPfLUr15YKNS7m7J4ecrc2RqfJ3ic+GkQnKGQkZPdVFfBdVunKBJEiYnkUF
	 QieFHa7o+IaVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CD53B6071E;
	Thu, 31 Dec 2026 03:54:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 579423D9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 44E8960744
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f7rIpMF--zQu for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 03:54:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 489D360720
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::101"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::101; helo=mout-p-101.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=Ss9Oavq7
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org
 [IPv6:2001:67c:2050:0:465::101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 489D360720
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:42 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4k0CkR4Wtmz8vmr;
 Thu, 31 Dec 2026 04:54:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798689279;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=sk2ayMxjQLikFLg1yI35EGMpW08xm8LaqEj+/CoH1k4=;
 b=Ss9Oavq7yS6FFwD368fjxZZx/TjqLOaM5hPH32mN3EgJJR7ewcYwaWts7Oc/LChIEEP630
 /yQGpl+9WSFsBbN4+Ec21B21dhbTM/IRJ/0XuuU7nlvwuoT+XOxKlHvcxPz6DwC86QjUD0
 nbzjsGXKWoemV0IUbM0W4Dnsx7hGuKM8unsTLE4Bda5EDfQPs9gJ4ISTglZv21voiPV40T
 8RA65nGexBBXq+W6LDhMMdVzx0cT9e0WBCUtQf4BnloGTyR3SE9vgfF4iaUNSQ6x5YdP8k
 CtXNXXOoguj6S2r0HWPC/z+7vImijdGH92i6rdR8hEjN8kUAV5LPlUN+eL5Mcg==
Message-ID: <33944933-689e-4f9a-bba5-5b2f5cf90279@mailbox.org>
Date: Tue, 29 Dec 2026 23:51:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 08/14] env: flash: Mark the old copy obsolete with
 env_flash_set_flag()
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
 <20261229-clegoffic-env-flash-erase-v5-8-e055d9382a80@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-8-e055d9382a80@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 648b13eb22586f01dc0
X-MBO-RS-META: 5wegt6in4jrjgi613nkj7kbj7onh6tx3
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
> A redundant env_flash_save() marks the old copy obsolete between the
> write of the new environment and the write of the rest of its sector.
> 
> Do it last, with env_flash_set_flag(), so that the rest of the function
> works on one sector. If the save stops just before this step, both copies
> are active and the next boot uses the one at CONFIG_ENV_ADDR.
> 
> Suggested-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
> ---
>   env/flash.c | 42 ++++++++++++++++--------------------------
>   1 file changed, 16 insertions(+), 26 deletions(-)
> 
> diff --git a/env/flash.c b/env/flash.c
> index 0501e50b280f..49abe3b1e6a7 100644
> --- a/env/flash.c
> +++ b/env/flash.c
> @@ -143,11 +143,8 @@ static int env_flash_save(void)
>   {
>   	ulong	addr = (ulong)flash_addr_new;
>   	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
> -	ulong	old_addr = (ulong)flash_addr;
> -	ulong	old_end = old_addr + CONFIG_ENV_SECT_SIZE - 1;
>   	env_t	env_new;
>   	char	*saved_data = NULL;
> -	char	flag = ENV_REDUND_OBSOLETE, new_flag = ENV_REDUND_ACTIVE;
>   	int	rc;
>   #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
>   	ulong	up_data = 0;
> @@ -156,7 +153,7 @@ static int env_flash_save(void)
>   	rc = env_export(&env_new);
>   	if (rc)
>   		return rc;
> -	env_new.flags	= new_flag;
> +	env_new.flags	= ENV_REDUND_ACTIVE;

This ^ unrelated cosmetic change could be done in a separate patch.

>   #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
>   	up_data = end + 1 - (addr + CONFIG_ENV_SIZE);
> @@ -177,12 +174,6 @@ static int env_flash_save(void)
>   	}
>   #endif
>   
> -	debug("Protect off %08lX ... %08lX\n", old_addr, old_end);
> -
> -	rc = flash_sect_protect(0, old_addr, old_end);
> -	if (rc)
> -		goto done;
> -
>   	debug("Protect off %08lX ... %08lX\n", addr, end);
Please see my comment on [PATCH v5 05/14] env: flash: Return an error 
when saving fails , reorder the function fully first, then start 
extracting common parts. That makes it much easier to review.
