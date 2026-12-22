Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C93E606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tq6hIhO/;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=QYuJtMKH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3A60440A64;
	Tue, 22 Dec 2026 19:59:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T4Jl4n28tVip; Tue, 22 Dec 2026 19:59:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 83F0940A7A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969561;
	b=EsA6ThhzcmTYCqDyG7aQFCl2XjPGlh8bWnM/CGljhc95R/a/FnV7eQMiPYWEA2D6cW5N
	 aXVYBSxJXkIAhoaaGMKUACLPXJOQDvGwB6CFfZgqknryUiGsp7O3K8dshJPWEf9paUR5G
	 Mxys1JHMzNXxDL4+CAGQ3i84TYuei66/8lPng6JBotpn9G1aRVQ8ZELsv2WIORdPYdBV2
	 HeGyfXGRtwWoMg6y1m8ZJmTi82vLs4MP6EKEDqH+4GL7NuN9tGXiYev4ejHNQaaNENky+
	 MTbn7P/09jRwrHyieV/gr7haUOfLr/1L8tt1VyIUkdSlXx+Nlw/eD13PcTAL7wvtSMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969561;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tGEgbqI9QsAmfajChcnyT/NFgAYEbOsi1i94mlFwqSg=;
	b=YKGEjPM4VgLJ9IrCNsjHc5elg5pYGrwNL1yM96KQ0WMWHlNEYwyuwSp4a2h3bCBjP6nu
	 3vkB4W/z5LWMkzj6a4lqBZXJZqFUDiQIHxKctzK21tOKsOCZbdoZFJqM0D0myBOrF/eR0
	 0WJZ5jbAPa5MGIgB6ohuOLt6gI0xKb9+iKmpkYhjFr6AOixxumWXK9PyABQzPSmt+FPSd
	 vc5EGdFUDYgDjW09FzD1OJZwJJlLe+Tp4//SwWmloY26udmAyGypPC2SsMu3yQBRvPmfg
	 NyeEpnaV6NpmIm3MLQmT83xQ8SDnfNMOIz6Fom98/KGjd3hkfrkvaW3pINDVSg4kU7A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969561;
	bh=tGEgbqI9QsAmfajChcnyT/NFgAYEbOsi1i94mlFwqSg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tq6hIhO/rlIDedQvqEJbJz0QmaPE5TlPKbMekrOUsU8ngJKLRWbFqQqJhurFVI9oC
	 V6zay0kMulIQumP2AUua1rFLz4Sm8KjzEd3wAeLGilX2jKhCE1f1RAixpdbBikzUF3
	 6XBx7ZHeMiWZ/QvTejHtzg+ffdlQjBAUTR8GPk68no24krX9x1DlZjRbH9AU6k4uGW
	 7kQpPXYN6n6PS8VngZtRnESvRioELEcMwhGkk8rQWeLrlhXe5c/Xv0fIaU2Y15Nuz7
	 /r/cd+wcZXKqllWNGY8oy55tqecbXlG2HKGddVEK+J45LP06UIfg26JMmh4GLRJQU2
	 qGoAcSwfxOTwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 83F0940A7A;
	Tue, 22 Dec 2026 19:59:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 663743FF
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 644B880E7C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dTQyLQxL9YAK for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:59:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 90D6680EE7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::101"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::101; helo=mout-p-101.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=QYuJtMKH
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org
 [IPv6:2001:67c:2050:0:465::101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 90D6680EE7
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:12 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jv5YT1RCcz8vss;
 Tue, 22 Dec 2026 20:59:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969549;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=tGEgbqI9QsAmfajChcnyT/NFgAYEbOsi1i94mlFwqSg=;
 b=QYuJtMKHtKGV/Hg86JiAmReT/1lBl+XwfZXpMuo6K+M7+XgGKGNSzRVKvdfD88MUUIB1XH
 QM34QIN5IE6LVVFpYCMrdynt9hYCDtKTtxiERO3uZEad2hkbzUrMEksMHF3GEwwh2yEp7v
 nT4PXQ52MWrFRL6oKUb+K9rhvNWzHNzPSs3eCjgmWPnOI264aZ/EsUvBu2rtdxAj31TIIp
 vrvJrat2qR1sB/5rtzCgg2WO321Kfs9cfE9lyaHeBJqOCjfw5Bryei7zBO7YgwFr7NgftG
 MXIhs5RROeGhflxvIoI2CpPwS+EhikK7msUn7oNhevjjdKXjr/l5sGGw0CZxuQ==
Message-ID: <872e1664-dd90-41ff-bcb6-dd881b06400f@mailbox.org>
Date: Tue, 22 Dec 2026 20:58:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/8] env: flash: Factor out the flag update of
 env_flash_load()
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Fiona Klute <fiona.klute@gmx.de>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-6-65d35a7f7e67@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-6-65d35a7f7e67@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 4edca21aaf47500ab76
X-MBO-RS-META: iohj8ejba4o4agapezqppopppepyrpih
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 10:47 AM, Clément Le Goffic wrote:
> env_flash_load() unprotects a sector, writes one flag byte and protects
> it again in two places, without checking the unprotect or the write.
> Move that into env_flash_set_flag(), which skips the write when the
> unprotect fails and prints the flash error when the write fails.
> 
> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
> ---
>   env/flash.c | 33 +++++++++++++++++++--------------
>   1 file changed, 19 insertions(+), 14 deletions(-)
> 
> diff --git a/env/flash.c b/env/flash.c
> index fbb66ac2a4e7..2340926b07a5 100644
> --- a/env/flash.c
> +++ b/env/flash.c
> @@ -252,6 +252,23 @@ done:
>   }
>   #endif /* CMD_SAVEENV */
>   
> +#ifdef LOADENV
> +static void env_flash_set_flag(env_t *env, char value)
> +{
> +	ulong	addr = (ulong)env;
> +	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
> +	int	rc;
> +
> +	if (!flash_sect_protect(0, addr, end)) {
> +		rc = flash_write(&value, (ulong)&env->flags, sizeof(value));
> +		if (rc)
> +			flash_perror(rc);
> +	}
> +
> +	flash_sect_protect(1, addr, end);
> +}
Why not add proper error handling here, rc = flash_sect_protect(); if 
(rc != 0) ... ?
