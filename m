Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8360606A32F
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 12:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0YbuaFRE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNWJg7fU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 93CCE4052A;
	Wed,  9 Dec 2026 12:54:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4Lp-JVUChDYb; Wed,  9 Dec 2026 12:54:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 029B340359
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796820849;
	b=ezPqjcKuBk9JDhe7X/OUfl81N9/+dpaPWEyqhvHiLbcMJzxmSf/r341+t//QtLUp4xSI
	 Bx3G1mn4Ip1cNXpPteUapQ3MAsO/znkR7gzN5gR93ogKBvKzY53i75OXrB4njlgLalGMy
	 ttbHXxb+KriRqJN7nap9aZUarLN0qAov+HnZC2hbHB0LMAS0knEwx6uYy0WZORGWAnC2Q
	 lilikoeUV33b7zD98zQsXw+R/GKaSrWNZQNdnRrhQiEEnGArOVC7v5k3FKwV+NXHLcbl5
	 ecX1PJHnY2wKfPqn0rHlXAakJ3rL1B2UZ4H2MuOsfc+XebHubULAkHoOD0159jebyMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796820849;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=K4RheIT6Gix/EuqsNUNCLlbsXnwrRM/uejf/Pt4wJQc=;
	b=mEii1yrpjM2x2x5o3kG5nWdOPNLB28PCNgS9bVWg7T5GW3n0vUwmLcZr/HOYLUcRMduU
	 BVKsN+za+ttL+oiJ0rLmmowkIsK1z/VkRa+25rf7s1+NcyCWN/dHxSDYz5/UivjLzhBE1
	 F9vpEYW7i4dmhVMuL4gtshF99LjHqhWdxea2l4kwVp0uY+hDiskgSzvJsGhYPiQ0+cxf+
	 T3dcoQTd9OIyjxEBabJxi4VHEuDYjW8244RHz259B270PekjYWWpFXs6Tj6GR6mRrYg10
	 0d16FwC2soDVvjijYVc3lphtNeZV9TP3nNO5zLj3OvYMksstQxckyofN+FPOsCoFrxA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNWJg7fU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796820849;
	bh=K4RheIT6Gix/EuqsNUNCLlbsXnwrRM/uejf/Pt4wJQc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0YbuaFRE+gqyDXQFjmmVwiPYrbKK3ItS8kWk2WPC+/yyadhL4X0trT1uPUd0LCOfp
	 husQjPJ/KXOfnX5ftQtivPx5qoyz55ozCc051S2hskOSguPmvL1QNEVcGx5SuXJD5Z
	 eLN+mpVmNB77IsJGnytc0MDhf8sYNQZuWq4JV37H3yFTOW+GFowLRYrc2+blWNbgTR
	 BJZE4NOROVyFlei3aEo9M/HMu9APNCbmZNm40ohaDRRUcsr9L8GU1TciF4tupZdZCO
	 wx8d8EEzFYEGBevDR8s65FKbgEC4E/kHbRVAwv4mhnBqDJ1HDkUEdJo409S8TE9kIt
	 HycvCAz4RyvVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 029B340359;
	Wed,  9 Dec 2026 12:54:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D27B2317
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 12:54:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C4AF740526
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 12:54:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FcpRqVYQJua2 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 12:54:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BE1374051D
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=CNWJg7fU
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BE1374051D
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 12:54:04 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c527383d51eso150996966b.0
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 04:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796820843; x=1797425643;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=K4RheIT6Gix/EuqsNUNCLlbsXnwrRM/uejf/Pt4wJQc=;
 b=CNWJg7fUAup5eS9dzxIaM4ZihDAZd5QvE2lkavOvjofEEDhgxz6G6sivXNDIhhXdCg
 VwtvjmkJ5AbMZHgCjP3Q9MoBrvzeqXDx1+E1ROkDBRSluxu/OrdwmOy9JvBHbnUk7VkA
 VeThHdlqUq52uk807CLtDHU594h3MQ93Cg1i3FLMfHuzODuTOCzwKyGY8WJgcyPZv+1Z
 V1UTAEGrfDrThWAKh7zpTHy46KgGmwxxKPHJPbrtp7HQR3vLhfyn1nGFkuHPYzji7OoH
 mCq2thklnZna7ILAHp49MwJb4OqvGjCZxQ3kQq0Y10rkYGc1YAKfx/W7T+DFscOJBFST
 E/Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796820843; x=1797425643;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=K4RheIT6Gix/EuqsNUNCLlbsXnwrRM/uejf/Pt4wJQc=;
 b=v+uqpSddWzRu2I8TuOWgr1xASHtcqJLID44UbyHjPo718++Trn80m6amIwdqTO9zsR
 jtpI0Font/7NG/TV766LblZADInzokiG1bPP3s35HMT/DXB75WFsYfqrNezsGf7cr1Ua
 Kup8iZcJ/wgDYhSnZFJBmWln45+4/kadPlV2gq6mXdRFcrFGU1l1FziHPvSDjqJM3Jl9
 kTUYg5jjH6t5UCQcnXUY3cLgXG6XKwxVa/D+T0Pb87nAm5wZ8Cssemgnxe7CjjU1+Bfc
 35t1BEyeaef41olvxYnt0c6Wi/bhBdJw/neJf9akSrBcZHKt9kxObF+FOWPlPwpC7iOh
 mrcQ==
X-Gm-Message-State: AB4q+uEYaPy9W1v7J2wHiKmPgXW+zVAPURoaLq0as4/8GAWyKbCh6/f7
 5tjQWRqqP+RdG5FZhBio5qzO2xcrxoh/53t79+8vkeRgELiVLpkJLu4R8/CarTyLltw0wh4kk1D
 qbXBVlX4DVXxgYnFben2X//cEJLzgMtgNZwSX
X-Gm-Gg: AZFdTZejnggzOcROmvUw9NOrkZXmWBHJvuLU5c7FFqcGagRstcXsoDbo4gUsls81umL
 hAE2OuHhcWMtvOcreRxpmdQYZBaweAlzIXk43xg2slzPVesoeKAKmCS2tjatHHXybCLbpX3Ilbj
 3mMEt38tP2TZUleg7iNagUhZB3/l+VpVFDpdk5aRAm+HW1Nae4yS/qdHGcyZUX4Zjq76Au+GdH+
 QXnaX/qBcl7J1R8wTP7AE7Um/3c/fr+D+OlILlGel2coKA74SpJJbnQAKo6VZgLpVLSlLRSX39n
 Oqol+p0/7/oSnmLCWrGq3V7Tu36msRrelAOlpZTjK01L1AlKV3wSNsGCxzK5zC9e1QVcP/E3nvc
 MZwupCQvARzBhIseudLqs2zd2f335rV3PwzlAug==
X-Received: by 2002:a17:907:3e96:b0:c51:5589:31dd with SMTP id
 a640c23a62f3a-c557702c461mr464781166b.22.1796820842481; Wed, 09 Dec 2026
 04:54:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
 <TY4PR01MB15777264501CBBF687215AFF1C9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
 <CAC928HZvwnio4HLOHXcRann=bW1EU+7wv7cfNo3WxEyg_asMCg@mail.gmail.com>
In-Reply-To: <CAC928HZvwnio4HLOHXcRann=bW1EU+7wv7cfNo3WxEyg_asMCg@mail.gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Wed, 9 Dec 2026 13:53:50 +0100
X-Gm-Features: Aa3M54qqC8yKPZi9VaMxOBykeqSVDP2lvWdxqJUMvdMpnZL-n7asRImYuz8MQHY
Message-ID: <CAC928HbcyicwRgqCGTi4OEU0JsBTB72s3JKmANnKtcgjYfCRTQ@mail.gmail.com>
Subject: Re: [PATCH 2/4] rockchip: bootrom: Do not re-enter download mode when
 booted from USB
To: zjm54321 <zhang_jia_ming@outlook.com>
Cc: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 Quentin Schulz <u-boot@0leil.net>, 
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jia Ming,

I replied to you instead of replying to all, sorry.
Here is the message for the mailing list.

Il giorno mer 9 dic 2026 alle ore 07:03 Massimo Pegorer ha scritto:
> Hi Jia Ming,
>
> Il giorno mar 8 dic 2026 alle ore 05:36 zjm54321 ha scritto:
> > When a board enters Maskrom download mode via warm reset (leaving
> > BOOT_BROM_DOWNLOAD set in CONFIG_ROCKCHIP_BOOT_MODE_REG) and an external
> > TPL does not clear that register, an SPL payload subsequently uploaded
> > over USB (0x0472) sees BOOT_BROM_DOWNLOAD in save_boot_params() and
> > immediately returns to BootROM download mode instead of continuing boot.
> >
> > Clear CONFIG_ROCKCHIP_BOOT_MODE_REG as before, but skip returning to
> > BootROM download mode when the BootROM bootsource ID indicates the
> > current stage was already loaded over USB.
> >
> > Signed-off-by: zjm54321 <zhang_jia_ming@outlook.com>
> > ---
> >  arch/arm/mach-rockchip/bootrom.c | 14 +++++++++++++-
> >  1 file changed, 13 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/arm/mach-rockchip/bootrom.c b/arch/arm/mach-rockchip/bootrom.c
> > index 1db38546..3e4ba962 100644
> > --- a/arch/arm/mach-rockchip/bootrom.c
> > +++ b/arch/arm/mach-rockchip/bootrom.c
> > @@ -3,6 +3,7 @@
> >   * Copyright (c) 2017 Google, Inc
> >   */
> >
> > +#include <config.h>
> >  #include <hang.h>
> >  #include <setjmp.h>
> >  #include <asm/arch-rockchip/bootrom.h>
> > @@ -30,6 +31,17 @@ void back_to_bootrom(enum rockchip_bootrom_cmd brom_cmd)
> >         _back_to_bootrom(brom_cmd);
> >  }
> >
> > +static bool is_brom_usb_boot(void)
> > +{
> > +#ifdef CFG_IRAM_BASE
> > +       u32 bootsource_id = readl(BROM_BOOTSOURCE_ID_ADDR);
> > +
> > +       return bootsource_id == BROM_BOOTSOURCE_USB || bootsource_id == 0x81;
> > +#else
> > +       return false;
> > +#endif
> > +}
> > +
> >  /*
> >   * we back to bootrom download mode if get a
> >   * BOOT_BROM_DOWNLOAD flag in boot mode register
> > @@ -51,7 +63,7 @@ static bool check_back_to_brom_dnl_flag(void)
> >                 boot_mode = readl(CONFIG_ROCKCHIP_BOOT_MODE_REG);
> >                 if (boot_mode == BOOT_BROM_DOWNLOAD) {
> >                         writel(0, CONFIG_ROCKCHIP_BOOT_MODE_REG);
> > -                       return true;
> > +                       return !is_brom_usb_boot();
>
> You should probably use read_brom_bootsource_id() function, and compare
> the result with BROM_BOOTSOURCE_USB like in [1], instead of duplicating
> the logic. However, take care the code in this file is both for SPL and TPL too,
> while right now read_brom_bootsource_id() is SPL only.
>
> Regards,
> Massimo
>
> [1] https://elixir.bootlin.com/u-boot/v2027.01-rc2/source/arch/arm/mach-rockchip/spl-boot-order.c#L109
>
> >                 }
> >         }
>
>
> >
> > --
> > 2.56.1
> >
