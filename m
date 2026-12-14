Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3470A606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 12:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CqGSAz8O;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oS5KN9Mr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 123BD4061F;
	Mon, 14 Dec 2026 12:05:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GpCuY2kWDIMI; Mon, 14 Dec 2026 12:05:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 68B7C40624
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797249900;
	b=Gy82LOD4YCpkIpoH2zd0t6whFyx8VvuV6ZG3CBULlXksI4sEIR0/Ga1e/ro1Jr9hQgP9
	 6AOe4Vm6v+6wZxcfVJMd9n+5lEr3uLtpDmjuPBZYjDfrvr6ybQYp74RmulOrRvum02frh
	 KBPdk6vqO+IKmfTnDELRh+B0ilKJybPjb10fGRHTULAP204CXTo9FIaagb3zGiR0gqtSL
	 sDx542OizOlaIbn0xEq7XLKGOdizc8RLlo5u4CB8XaP+7VTBClildSN0cRKe8bDVu9QqF
	 /6g6H4hvQvB7N9YGzR6IPLVfScoq2ZDrjiWFrUCiUeNzongMETAT4Nea3piA7yUf0oA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797249900;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qigoUXnqn7tX6Lcymj5aPKk0L6b/syzoNEpEU7g9HYw=;
	b=iEw0Zo6vr3SFiAr7LXzYR7c4NIqPJLqOiBF3ewCi1XkmjzGQ8Z2UYjhFIg7P0oamDd5V
	 2RBCSG4BVo0IlaGE4ug7l75bhYtPic0BGVkX0YkvQtMw76Fr8bt8w+6TQz8RpZhkuiqod
	 6S5labSeQg21aUchng3tYdoVDwBBgb0mJHc0NPX8T20nf3anPC7Qu2w8i2mcdy9VIMQE/
	 jSVwlgsLXsKo9PO2W+ED7DnkEz3GEinzLFF6S+oq/T7ao9DrzxthOL0KqNuyOfEsxzvE7
	 L1GEtwbEn6ZzspuPfbQGh4qDa+o6G3TJyCztHCx4Lpdu2WDkUazEfYbE5Yt2Lhg8z+Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797249900;
	bh=qigoUXnqn7tX6Lcymj5aPKk0L6b/syzoNEpEU7g9HYw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CqGSAz8OjF9QBPRsvOfr2TsiJFchPIAcelUZ7dfWSOXHsVo6gYTVsHqvCaX5IS523
	 FkjLjhWZrYGrH6+W1lQCXDMu1/633S8ch8n8OMXAfvMqHjE7GftQcKgNfp7dgKkkYO
	 uNMUOnHL0qJFnlkdG8RB/j/Hibt208iQzAQvnfiSqF9UYXmpZ06+oLvqT7Ws4eI0bR
	 uE6g8o35i46BAK6vGOxxip5R+L71vR3gLrDVh2nHiz3f6MKa+i6LqNYDnL6Vyfktkw
	 DNCfP6IpkpDNzyKeet31I7RAbUVSbrav1yZOnr7Ud/9IFRKrMu7h0vVfK4RSk0jn3k
	 dKz7FPAv9RLlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 68B7C40624;
	Mon, 14 Dec 2026 12:05:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DEEA61BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:04:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C510880D13
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:04:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4fo0GBdeLASM for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 12:04:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0CF4380C23
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=ehristev@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=oS5KN9Mr
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0CF4380C23
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:04:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 91AC862129;
 Mon, 14 Dec 2026 12:04:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE2BF1F00936;
 Mon, 14 Dec 2026 12:04:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797249895;
 bh=qigoUXnqn7tX6Lcymj5aPKk0L6b/syzoNEpEU7g9HYw=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=oS5KN9Mr2OeGAINMWyUi7KDqBGyxHUR7APyZe31gqlsze0O/jRmeuo0omGriruPCd
 +bfIUjKFU0qdFhmViXT8Cny3KvQdYRQJ5pRmr1ZgiR3VdSFu+MBlPm6QIJLRIAWcM2
 GEpI7aQJFndgELxuw0ytvt86vnyEdQ912swDMwA65+o6rhwjWUQNRC7I2q31f4jBGZ
 sMI1Za6Q5lw6U49BRy6sQUHUVm2E7fLAbAdeq55I87oy5KNy52t2v3Ol0GRhE7Ltvh
 WBUi60Mz/Yrfc9aI90QLMHJD23AKQ5f3Dscj5CLyJsdsGiL2dNqGIjicFmpscKVp/C
 MReYELaU+cykQ==
Message-ID: <2d1fac84-e07c-4656-8e3d-0a4542ceca3c@kernel.org>
Date: Mon, 14 Dec 2026 14:04:33 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/15] mmc: atmel-sdhci: include arch specific clk.h
 only for AT91
To: Robert Marko <robert.marko@sartura.hr>, trini@konsulko.com,
 lukma@nabladev.com, hs@nabladev.com, peng.fan@nxp.com,
 jh80.chung@samsung.com, tanmay.kathpalia@altera.com,
 jerome.forissier@arm.com, marek.vasut+usb@mailbox.org,
 u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr
References: <20261211133730.975206-1-robert.marko@sartura.hr>
 <20261211133730.975206-8-robert.marko@sartura.hr>
From: Eugen Hristev <ehristev@kernel.org>
Content-Language: en-US
In-Reply-To: <20261211133730.975206-8-robert.marko@sartura.hr>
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
> Microchip LAN969x will not include any arch specific clk.h, so in order to
> support it only include <asm/arch/clk.h> when AT91 is selected.
> 
> Signed-off-by: Robert Marko <robert.marko@sartura.hr>
> ---
> 
> Changes in v2:
> - Patch unchanged.
> 
>  drivers/mmc/atmel_sdhci.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
> index f3a030ffde5..2b6d64d1425 100644
> --- a/drivers/mmc/atmel_sdhci.c
> +++ b/drivers/mmc/atmel_sdhci.c
> @@ -8,7 +8,9 @@
>  #include <dm.h>
>  #include <malloc.h>
>  #include <sdhci.h>
> +#if IS_ENABLED(CONFIG_ARCH_AT91)

This is weird.
It is not recommended to include conditionally. The header should
include conditional stuff inside , if AT91 or otherwise.
if it's a dedicated at91 header it should maybe be under some a generic
header, or it is a generic header , in which case it must not be
included conditionally.

>  #include <asm/arch/clk.h>
> +#endif
>  #include <asm/global_data.h>
>  
>  #define ATMEL_SDHC_MIN_FREQ	400000

