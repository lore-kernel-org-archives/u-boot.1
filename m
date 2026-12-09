Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0BB606A32D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 07:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tQudfj2l;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ynk7j72D
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 22BBA60860;
	Wed,  9 Dec 2026 07:23:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2qiAZmLQ05lo; Wed,  9 Dec 2026 07:23:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 70229608A9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796800991;
	b=cs5JBgP0t6xKH97DCxG6PFYykMJUcEnIFz7x5Z3oB7sR0YTUZPqt6n/+4EKzlA/4bqGj
	 Ry+8vdFN2kP5XwrWKBZ8O+PMurpNhNfiX4azGnyxEsJQLcKr6hEVaDY394w3r5Nd3mK5O
	 44CpPRlBo9IAjsiE2CYU6j658tN/0DDM5xjRv61lKEPqbllppTu8rIUN6Wln52ejrxtpW
	 1AdqtTygcmC/sYL/LJHtmZKzWEOKVvL0+VqJATY48yvyO4p2Nh5fu6jqTipVX9PUDtyyP
	 vDZQA7rKdL9DiQgzMucHBlXoVntqGZzMZzgwdu6ahV8UzelQ7TRTIwrOhz94+nT+QxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796800991;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rqrJhqMAJNxAMwV7bt1REtuI3Sh/4Ye7EhkjxWSJmx4=;
	b=a46Byce20HJBNwVVZz7zIBkwlCUSjjtKoO86H6ZoOo1BE/5T1Znqna20jIC7+zwqvbKt
	 DvCsJTU8e44Tc7cfaafmM7Hv5EWYgTVYsKh7aRJXR1NZrRkEN355msMwV1ML7K44u1Cvc
	 HF22ci/EEzWVYgvoSQ12tz4klo3t4Tnr8vL0G3KTohEWV5MmH+0lXyoA5XbSVIXvHxuH4
	 Mab3kMk/A2qjrOTYL9Nmpugt2TgEQDRIbLTtoP5ORCXohiuVijeq7FXhd8Bs2FCI7GXaT
	 Ethv01eGnYlK9NhoWcC+21hoEJZRWv6VypzGyRhGnVOncmcQGK3b6YvpRSwUA02u0cw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796800991;
	bh=rqrJhqMAJNxAMwV7bt1REtuI3Sh/4Ye7EhkjxWSJmx4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tQudfj2lXFSJ2FlHV7ipyqAhBFV6qpR9qOMn3FraqXKQXRzS1QGT+XmYjlUOrAKKt
	 lQ2H8q6r3r5kc8vHsH8+lDKM6n4H821aE7KIAUOPaCHMzI0xEDxMRBXR/SkWP/xmaA
	 Mr5emlnjm7I7E0VpEImAK15+BT0bsjvgJWmkBiRkAsh/eh6rwcFHqQ9noLnuzPtq7E
	 T3VaM7EEU3p77DpM4mZlNoaSryEpzbNYN5tuaGsWhE18N3rwt8gmf4dbSR0Sy69P+H
	 lHps6V8xBLNc32tBHbkC07IBcl/ZGl+Zkxc3chgAR1u3vP9AKveA81XK6YZPeQnJgr
	 rAciAojlLBgNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70229608A9;
	Wed,  9 Dec 2026 07:23:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 50740111
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 07:23:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4174F409CC
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 07:23:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ITVA2f3MgY1m for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 07:23:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 22DCD409A4
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Ynk7j72D
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com
 [IPv6:2a00:1450:4864:20::62c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 22DCD409A4
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 07:23:08 +0000 (UTC)
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c525b413cceso82677866b.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 23:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796800987; x=1797405787;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rqrJhqMAJNxAMwV7bt1REtuI3Sh/4Ye7EhkjxWSJmx4=;
 b=Ynk7j72DFMGKFa7do3H+Shh6t5KCUtgaA7gFF8RXRWzyCEzgLxc8SD0WkKBDha7W0E
 dgcm4N+f0rS3H8BwltApLG2oGVqqEIEuYnMjftbG02P7J2BX+XQTh8n146F35ogWQZeN
 f6bWnnVx5E0H/KA02Tz2peTmUFN3axVv3KYYOFt6+fCNzruDvqw4RFSBD2bS61sUPuUS
 Iec/lZfOkeB329TMVhsfDEWJF0DNeYNzJm6VnomPXD/CXAuiJk6SiT9IwjEXVwG35OHO
 EaRWVxGzB5Ysa3xw4EeRRCVm6dadTyvElwx10p2JbWD8/WmGecnAFvCFWip+WyMp5wLy
 3XcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796800987; x=1797405787;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rqrJhqMAJNxAMwV7bt1REtuI3Sh/4Ye7EhkjxWSJmx4=;
 b=RzlcizxJMtnbUmJsB0LyFmEIx88g1MFD1rRynYahvAofkY+t3fXZT9rAlv+Oq6171R
 3YVWxnnWxLwzyeBG2DivjIIKt57iXi4wfAX+s5GrbLndNtwOWiSwIwGHtECKn1BuOsx8
 smD3m/0vqGsfQ3qHe9Z+bZOQlxuwOpJCj49ifMMnspZnpplh9sjOlsasNmddHd9Cy1iJ
 xsby6tqFmRdAXs/FRh06JtsEpnMMaiNXhto4aZQyKU8M0uSYpo3IQV/48GJsm96c+tFE
 AheZf0BfVHviKUogcSmqBBqSryNZj3dtMSLPNkenX5vfm2d3gk26jK7OW0pQBwFRJoP6
 1zug==
X-Gm-Message-State: APuU4Z+ubdjZ7IcMbqcX0jQfbiCHLtUJfsUWSwpaVO/5E5Eb0+DOQ1Gq
 XlfiDoDQpPu1dTzaieqxA5PR60JU8SEBQZXVXtI8IbwPkS7bSS7KdkUa7Yfl/5EbDmOTowTRvaL
 6jLjriIaFADd6bnkPEWBMIz07x449poj6yg==
X-Gm-Gg: AZFdTZc+qNMLQUXl14YBKtOSzhDnNEYZA58Sm/BiCKzfYmPKwj9ge8NG7ncUkpNHPHx
 JyryyIjLHi2Jf4XeDXgbq9EvLsoHPm3nqm/MAgfJmXog+1dYV7LIt8QBPq7/KK30fhLEmh2gFmQ
 3NbS7Q18040p+7Ws1bDx7kmk9uFiMpvaRg3pJx4E2Dq90bwTyIaZjxhLwBtm3AKyJvhLSf6sbyO
 HKl2uK3vyf9MzQPNEOsb2jCzvh2Xl8qaYTJW6SJuf7gP72UrLmKBo0vYJRzV9wLfxHapZL23uKj
 sHemVb6Xo48z9s2HBoz/SOl6YHBboD3XRBMG/i5QQTejLZ5qWJ79PVBxLw/pimueR8ZKFAWo1AA
 TRlqis5JrdPlcIAMQohNYHhJyeO37i/0ccM20tQ==
X-Received: by 2002:a17:906:1710:b0:c51:b3bf:14da with SMTP id
 a640c23a62f3a-c5596606a44mr106905466b.39.1796800986510; Tue, 08 Dec 2026
 23:23:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
 <TY4PR01MB157779A6D553D0098407334D7C9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
In-Reply-To: <TY4PR01MB157779A6D553D0098407334D7C9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Wed, 9 Dec 2026 08:22:54 +0100
X-Gm-Features: Aa3M54q_5VgZhNfiWUwuyFMGGeE5MZSJ4tYlX0XU8WSN7YaHxvIm6uKa9p_m2og
Message-ID: <CAC928HZEbG2SKNWnHfj4k-1za0LYWQgN753jhSFtBEM+OvrRKw@mail.gmail.com>
Subject: Re: [PATCH 3/4] rockchip: rk3308: Configure WDT and TSADC to trigger
 first global reset
To: zjm54321 <zhang_jia_ming@outlook.com>
Cc: u-boot@lists.u-boot-project.org, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Lukasz Majewski <lukma@nabladev.com>, Kever Yang <kever.yang@rock-chips.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jia Ming,

Il giorno mar 8 dic 2026 alle ore 05:36 zjm54321 ha scritto:
> Set bits [1:0] of CRU_GLB_RST_CON (TSADC_GLB_SRST_CTRL and
> WDT_GLB_SRST_CTRL) in arch_cpu_init() so both the watchdog and thermal
> shutdown trigger a first global reset, matching PX30 and the Rockchip
> RK3308 vendor initialization.
>
> Signed-off-by: zjm54321 <zhang_jia_ming@outlook.com>
> ---
>  arch/arm/mach-rockchip/rk3308/rk3308.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/arch/arm/mach-rockchip/rk3308/rk3308.c b/arch/arm/mach-rockchip/rk3308/rk3308.c
> index 6916f1a2..ac2aa2f5 100644
> --- a/arch/arm/mach-rockchip/rk3308/rk3308.c
> +++ b/arch/arm/mach-rockchip/rk3308/rk3308.c
> @@ -5,8 +5,10 @@
>  #include <init.h>
>  #include <asm/armv8/mmu.h>
>  #include <asm/arch-rockchip/bootrom.h>
> +#include <asm/arch-rockchip/cru_rk3308.h>
>  #include <asm/arch-rockchip/grf_rk3308.h>
>  #include <asm/arch-rockchip/hardware.h>
> +#include <asm/io.h>
>  #include <linux/bitops.h>
>
>  static struct mm_region rk3308_mem_map[] = {
> @@ -33,6 +35,7 @@ struct mm_region *mem_map = rk3308_mem_map;
>
>  #define GRF_BASE       0xff000000
>  #define SGRF_BASE      0xff2b0000
> +#define CRU_BASE       0xff500000
>
>  enum {
>         GPIO4D3_SHIFT           = 6,
> @@ -123,6 +126,7 @@ int arch_cpu_init(void)
>  {
>         static struct rk3308_sgrf * const sgrf = (void *)SGRF_BASE;
>         static struct rk3308_grf * const grf = (void *)GRF_BASE;
> +       static struct rk3308_cru * const cru = (void *)CRU_BASE;
>
>         /* Set CRYPTO SDMMC EMMC NAND SFC USB master bus to be secure access */
>         rk_clrreg(&sgrf->con_secure0, 0x2b83);
> @@ -146,6 +150,9 @@ int arch_cpu_init(void)
>                      GPIO3B3_SEL_SRC_CTRL_SEL_PLUS << GPIO3B3_SEL_SRC_CTRL_SHIFT |
>                      GPIO3B2_SEL_SRC_CTRL_SEL_PLUS << GPIO3B2_SEL_SRC_CTRL_SHIFT);
>
> +       /* Make TSADC and WDT trigger a first global reset */
> +       clrsetbits_le32(&cru->glb_rst_con, 0x3, 0x3);

Using defines instead of magic numbers (0x3) can make understanding easier
and thus make comment less necessary. Of course, PX30 code can be aligned too.

Regards,
Massimo


> +
>         return 0;
>  }
>  #endif
> --
> 2.56.1
>
