Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD081606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 12:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xfpi0CwO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRiXMOzJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A99A860703;
	Mon, 14 Dec 2026 12:05:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qHczDIvFTzRR; Mon, 14 Dec 2026 12:05:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0581E606E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797249921;
	b=L386Oiof3xx01tHfCIWDXP9e8FCjorsDTX732gtOXkX6gkC4npeiwf+Z1rtfJJbvA+U/
	 pHdhcfovfmoFskF9Ajy81XKV603/o8mo/VLDYdgZAR8h9Cm4wicqlM9+JP3ATTHB/UMcG
	 Fy16xr+BvwX4HmLUJiGCMm6dbxu1Lt6ftsCtLvbWIK1K4VDmrCum4JXjbdn18a9LhtOQ+
	 Fu4ej7XjEduD5s6D0F0rrV08zlssFZ/yiDMg0Y7N4MDC1r4e1u16uX28Bm34aat2ceENq
	 G+HZheNCmqtXUbPF4kx46mCst/q4ChTvrpXgSE1eVKTx7C+penZkb6mquUWcx8SFRJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797249921;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+PecwM/F/D4FE5pUCsxIpVQFFf3niazJ5Iw75UonyAk=;
	b=XnVbMJ+Cwc/ObxTaYQXee9/MubtAsTkRMQW1Ba8k118oBJbyCWKa6YB7kj+WiFCt6UNk
	 SUHp2pstUwUUDLGI8BhpJ1iy1RkKQhgER9A8bodwd7qx4KIYE9QhjYP4UQa/svPo5lwLN
	 SSu7LiaMIZKfTdBlhA2c9o/kSxBF4eddh+lGA+K7tcO+hOpVBc05N2iyDEsY5S5jf6ASK
	 DeL0L+f/RpNzloAyQFLFupf1Gp+Ed7yOAILYVTtb9Z8ktlIvPtcv9FjnM56YRpMis60X+
	 Mn6vVebjiNzKeOQtUOti8nAUB/fV68Wl4y8vHkuL+eNV7EEbjnevT9Zm006sDUYrOpw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797249921;
	bh=+PecwM/F/D4FE5pUCsxIpVQFFf3niazJ5Iw75UonyAk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xfpi0CwO9rNC0Ndc+awNQZ+ic9GeSK8ZtetlSsh+MU92nV7wX8C2x7BmYO150kGYs
	 RaXiBZTkcXwPzkVc2c2qEjrXoFba7z48aDy6i5cIhtK3Dzsjroeu9fjTY2M2g34+qG
	 aAiGGVova9SD65F5rQMOVctM+VSM0nZcMkAUJucXpc+5PgUefbiVMjhZjc3vSqifEg
	 CW179ynwX79/lYl3PDDRm5oNU0TnPh84QdPYHagC2hFxaepfMWadoy6MRxxG4DukJ2
	 MKkYI0XUDqmw812qXxX0XQFs7yjN5+QoWwedVLr1Sy+5w7m3bX10D91jHBtSg36HJj
	 WqspPfrQIUFdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0581E606E0;
	Mon, 14 Dec 2026 12:05:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DBB364AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:05:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C18524072B
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:05:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6MrXSB7G5jnD for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 12:05:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 16AD1406B2
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=ehristev@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=FRiXMOzJ
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 16AD1406B2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:05:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 69FAA62126;
 Mon, 14 Dec 2026 12:05:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A45611F00936;
 Mon, 14 Dec 2026 12:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797249917;
 bh=+PecwM/F/D4FE5pUCsxIpVQFFf3niazJ5Iw75UonyAk=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=FRiXMOzJMScGQelwjQKrgwb6CP9TXwdd3P++jcUMA3sW1gAS/iMolEAc1yuufxEQW
 9VaBm+X0U/Hsklq51TNVYwHkyUQoJTAXsdev0PXXGOBkRnZGrNDOEezDch+UVE03cT
 hVAJVbXUEdc6Cug7DDq6n9iR324CRSKcCDRdYcw3EShNp+jXznYzuwbSk1KHJkQIKT
 RzACRw+JItbMskDOqmNw4gTaRLKMP/05r5WqXjo7ArkCE6wBb2HX8UnS8k1GgELj2g
 dT8xeC9C11Jl0CjuEHz2lkB2dNqKtn+mEL91iNOYvSKk3gl3vtgXtR3FEZfzwKE6ou
 XsVOYSZ0W39+g==
Message-ID: <793ee872-bfd5-4e9d-9ea9-e330d914621a@kernel.org>
Date: Mon, 14 Dec 2026 14:05:06 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/15] i2c: at91-i2c: include arch specific clk.h only
 for AT91
To: Robert Marko <robert.marko@sartura.hr>, trini@konsulko.com,
 lukma@nabladev.com, hs@nabladev.com, peng.fan@nxp.com,
 jh80.chung@samsung.com, tanmay.kathpalia@altera.com,
 jerome.forissier@arm.com, marek.vasut+usb@mailbox.org,
 u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr
References: <20261211133730.975206-1-robert.marko@sartura.hr>
 <20261211133730.975206-10-robert.marko@sartura.hr>
From: Eugen Hristev <ehristev@kernel.org>
Content-Language: en-US
In-Reply-To: <20261211133730.975206-10-robert.marko@sartura.hr>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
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
>  drivers/i2c/at91_i2c.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/i2c/at91_i2c.c b/drivers/i2c/at91_i2c.c
> index 7a9e9c4d4e9..3ff690b810c 100644
> --- a/drivers/i2c/at91_i2c.c
> +++ b/drivers/i2c/at91_i2c.c
> @@ -14,7 +14,9 @@
>  #include <fdtdec.h>
>  #include <i2c.h>
>  #include <linux/bitops.h>
> +#if IS_ENABLED(CONFIG_ARCH_AT91)

Ditto, previous patch

>  #include <mach/clk.h>
> +#endif
>  
>  #include "at91_i2c.h"
>  

