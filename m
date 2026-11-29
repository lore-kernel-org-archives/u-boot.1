Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99642606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 12:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=evYw9GzT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1zXOnsg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 61A5F405BB;
	Sun, 29 Nov 2026 12:51:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OU_CdugtAIwp; Sun, 29 Nov 2026 12:51:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 795E7405A9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795956679;
	b=VJjuOblhLb34HYIsdckdSgnyJaE8utR18zpRYoK98BNiMuP6KffqTLwZeFHJPYdeNnOf
	 xCpLNjFo5fre82MeuQZqetOkyLdG9uRANuPExs1X4jrDAekf+HDn46zcfO7fAR98zidRE
	 eNIM76190qlPS8SiljIk0bUTEB5iJ+LPZYFL6rfcY/ljb/DMyz84qZqPOnbXyU/vJ6FZV
	 7rUFWuZDI9ZQyd8CvTRx3VPAVyiDQvdDSi9T+Qv1VXVIdYUmOgCHcQibsYyK89PLdsCuK
	 kOedwa7c7hlZBkyZLwIlVST1zQyyH8YrAI/9VIlUEIFshSFq+U5nBxWhElZsgrCKgIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795956679;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lAd3qE4M6qJaetRgEJC6gPNORSv8JnYLg0DRubwJ+PM=;
	b=EDEtBY8YUHhLxwKsUZryBDwXwHlDhIi4cmy2SUCDS4Oe2PKhTCG5K9f9blaKfOVXDXy+
	 gPQOWQDAb4a9HmK/XiSEtwd294iXcm82gBsomIP1FNXyynKG7E9v0fcDryO3/zbK2q6Xn
	 X7NM9VKZFrVa4p04xQweckQZZh6J0SNXOgkXWY6i4lwKtlRV7zK6ERJ0zB2ANWIV56i4W
	 RkeKlqzVtWkIhTt9Oprdq0u+2OM1rK6XAQp+8+vRmvoONxSLiZa8KZ4UgBaG2+8U5q1HL
	 hmFa11atLQ09J7mlmZlmq9pVGOBln2UOUEHAoRB+WOIyVjYsHcKpYr8GhMPYxnDJ/JQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795956679;
	bh=lAd3qE4M6qJaetRgEJC6gPNORSv8JnYLg0DRubwJ+PM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=evYw9GzTrUXMSOWpvIbxcRGtKxgVICAkX2QgzE/7tlGhtVXoQ6jF744+Mjo6aivFQ
	 hLrrZ6FGyLmE6UOcX37QRCG84gzGGLVp7WH/Mswoi9Bb2PudwU5wsehxSlGFcOi3A/
	 pD97PqBK84s7+i4xGQ3P5Sr6vh59u1hA81vLFM1JkSxAUIm9Z1UuMIgzQcOwm1aowT
	 3Fgy78CLkFUu3PoLNDegasv/42TQ7ZvTa3Q4lAnhk4U5H7WWtGmduqtuX6kQkLrFx8
	 YHHGgusO0/Ck5Td6BqRkw7RpTXpnaDscsrXIBAqwYbR/TKWDTqo7DaYyJK45vpdSWU
	 jKE3UyZ1Imk5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 795E7405A9;
	Sun, 29 Nov 2026 12:51:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0979E2BD
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:51:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E39C84007E
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:51:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ibM5ENjndhw3 for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 12:51:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C5B6340068
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=s1zXOnsg
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C5B6340068
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:51:16 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c515369b627so1043040266b.1
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 04:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795956674; x=1796561474;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lAd3qE4M6qJaetRgEJC6gPNORSv8JnYLg0DRubwJ+PM=;
 b=s1zXOnsgJC4vkuIl173lh3RNksIua8Z8LLRKLoqc0IGPClGVgfIaVoOyACPSlws0Oa
 ylyVv9HsYTP6t4YrMRVagm59Mn14SeEo4kKMGKcFmsDTJe42mR+ZQvMlE0tJbIKMnDXd
 oo4PBThggAEBZF/v8fCtsGPm6a8aZa5NSV2v/8ofAV5cEvKprScspvWOQp8jWNYy5U7a
 66bu1BfVRNPHZeMpVC95sJ/mS9YiIyVNenAJ1HffTX5EO8B9sYLQ9xvLloHg2EtfWi+8
 fr1olBDu6Nkx4O/8ncwSSEGkho26TuP+M+6Q5lZlGYrDQIXb2330wisZtmZW/Q26TLa4
 KB1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795956674; x=1796561474;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lAd3qE4M6qJaetRgEJC6gPNORSv8JnYLg0DRubwJ+PM=;
 b=cU8BlZxPd1FFpwFRJ+IlJdUlZXYFYIAe1Y81AppLNVVANpPXo7FrsxoPZmNa8GfJ1w
 qbDdTjKPYqu5O6Z4vAbndXDb3KUhBrGMzALIErLo+2XELgrHAID/92FxZ8yLSTcPNzJI
 AfzChvd8LRRsQpUwZsee9djSysh6rsarMNtMMS5ZKZO3yRg6G4zRIbaY8Whmb1xZ1xa7
 0XWdfFImu9KAPhqjtltMQtrUphdlR+PEHFzlKrCzphQ53DqBvh1DZazx7YT5nl+Pssj7
 GswIHpxFGEXJY8y0po1YEy4ucgoLxgxyFoSI/mMT8Y8fDJDMcRQuNSbVMDrDk15tT513
 XuTA==
X-Gm-Message-State: APuU4Z/+PtCT6v7JmZyEvuRbsrirpQuCA/41LOSSFY3IVaSqmDmyZxlJ
 IBAOD0aJMz+EbT0t8hOkuYEtlLvSjXt+HP3p7Tw4TVqWgAoSNJWYrK3xnp8b+SFiGBVm+Z1PFsK
 C4kPleus45MHpkvOLAkdF1m7ZgmyhtqM=
X-Gm-Gg: AZFdTZeTLT26eRDhOfVAE0zyhixBwzz2T5KzTg9gDnoL3pjX4k9hAsp+PsqOd3/vMwN
 nVT4IWT08v7xsAsxk/IAy8wHijIr6Hr1e3DHHPwQqSl7bfs0Gx1ZRph+wzQr+7XttjKaz9F4dRx
 UinG6JdsM+d4D+GgGl6/kJdAR6Sm9zyoTQVTo1w0KT2giCFfmbWL4VyjxErOt5dQR0D+87tODBH
 nTOU0zmbw3XpcJzprKFs1lk+VdMB1GbCthYCeE5EArn0wDZfEa1DV9px7xKrNuXyMt9/bxR8TOe
 StA6BaqHT7gSiTiZIE6qGc9v0HqZ+JlAZt8MUj8+aaW5VJaH3dIX4AUJMNox70i8ItoeGGTMpTd
 vYyEuDmTgrVmLSh+Sy9Ov8TNiMxIOCO/jZj4T
X-Received: by 2002:a17:907:6095:b0:c51:24eb:4de9 with SMTP id
 a640c23a62f3a-c513ac634admr2263551166b.34.1795956674313; Sun, 29 Nov 2026
 04:51:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117-rk-doc-follow-up-v1-0-2cc0910f9455@cherry.de>
 <20261117-rk-doc-follow-up-v1-9-2cc0910f9455@cherry.de>
 <CAC928HbMefZcDHDMthEYx+VXSt1=5SA=evLREaBiP=tRvb7mXw@mail.gmail.com>
In-Reply-To: <CAC928HbMefZcDHDMthEYx+VXSt1=5SA=evLREaBiP=tRvb7mXw@mail.gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sun, 29 Nov 2026 13:51:03 +0100
X-Gm-Features: Aa3M54qGk7jusRcDWK507QL8GTGqR2M2updTWw79F1wTQ_gcCv_o_P81hHhGDbQ
Message-ID: <CAC928HaW0ADjW6b5YgRauHfHvR8PXYi-c27f2LVabOU65rtN4g@mail.gmail.com>
Subject: Re: [PATCH next 09/10] rockchip: correct [ST]PL_ROCKCHIP_BACK_TO_BROM
 help text
To: Quentin Schulz <foss+uboot@0leil.net>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Quentin Schulz <u-boot@0leil.net>, 
 Kever Yang <kever.yang@rock-chips.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>,
 Eddie Cai <eddie.cai.linux@gmail.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Jonas Karlman <jonas@kwiboo.se>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, 
 Shuqiao Zhang <stevenjoezhang@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Heiko Stuebner <heiko@sntech.de>, Quentin Schulz <quentin.schulz@cherry.de>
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin,

Il giorno lun 23 nov 2026 alle ore 18:42 Massimo Pegorer ha scritto:
> Hi Quentin,
>
> Il giorno mar 17 nov 2026 alle ore 10:20 Quentin Schulz
> <foss+uboot@0leil.net> ha scritto:
> >
> > From: Quentin Schulz <quentin.schulz@cherry.de>
> >
> > User code can actually return multiple times to BootROM (on some SoCs,
> > up to 4 times) so saying it'll load "a second loader binary" is
> > potentially incorrect and misleading. Instead, just say that user code
> > can return to BootROM and have that load and execute the next binary in
> > an image. For TPL, provide the typical scenario, which is to return to
> > BootROM for it to load and execute the SPL next.

I've just realized that there is another case that requires the
ROCKCHIP_BROM_HELPER code, which is completely independent of the
BootROM ability to load and execute a further binary in an image.
That is the BROM_BOOT_ENTER_DNL case (when BOOT_BROM_DOWNLOAD flag
is read in the ROCKCHIP_BOOT_MODE_REG register).

Probably, it should be cited in the help text of these configuration options.

The comment in bootrom.c states that in this case the execution returns
to BootROM which enters download mode: what does "download mode" mean
exactly here? Is it the "mask-rom-mode", where BootROM listens for USB
control commands 0x471/0x472? If this is the case, the comment could probably
be clarified and made consistent with the new maskROM mode naming.

Regards,
Massimo

> >
> > Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
> > ---
> >  arch/arm/mach-rockchip/Kconfig | 15 +++++++++------
> >  1 file changed, 9 insertions(+), 6 deletions(-)
> >
> > diff --git a/arch/arm/mach-rockchip/Kconfig b/arch/arm/mach-rockchip/Kconfig
> > index fef5932844e6..f8cc51d9b4b6 100644
> > --- a/arch/arm/mach-rockchip/Kconfig
> > +++ b/arch/arm/mach-rockchip/Kconfig
> > @@ -606,9 +606,10 @@ config SPL_ROCKCHIP_BACK_TO_BROM
> >         select SPL_BOOTROM_SUPPORT
> >         depends on SPL
> >         help
> > -         Rockchip SoCs have the ability to load a second loader binary
> > -         after the SPL phase. If enabled, SPL will return to the BootROM,
> > -         which will then load and execute the U-Boot binary.
> > +         On Rockchip platforms, user code can return control to BootROM which
> > +         will load and execute the next binary in an image.
> > +         If enabled, SPL will return to the BootROM after it's finished
> > +         executing.
>
> What to you think of next alternative?
>
>   +         If enabled, SPL, once its execution finishes, returns control to
>   +         BootROM, instructing it to load and execute the next binary in
>   +         the image.
>
> >
> >  config TPL_ROCKCHIP_BACK_TO_BROM
>
> What about dropping this config option altogether? It is not relevant at
> all: all Rockchip TPLs go back to BootROM, unconditionally. The default
> for this config option is y, and no configuration unsets it, but even if
> deselected, the built artifacts do not change.
>
> It seems a configuration option that doesn't really exist.
>
> In any case I can send a follow up patch, of course.
>
> Regards,
> Massimo
>
>
>
> >         bool "TPL returns to BootROM"
> > @@ -617,9 +618,11 @@ config TPL_ROCKCHIP_BACK_TO_BROM
> >         select TPL_BOOTROM_SUPPORT
> >         depends on TPL
> >         help
> > -         Rockchip SoCs have the ability to load a second loader binary
> > -         after the TPL phase. If enabled, TPL will return to the BootROM,
> > -         which will then load and execute a SPL binary.
> > +         On Rockchip platforms, user code can return control to BootROM which
> > +         will load and execute the next binary in an image.
> > +         If enabled, TPL will return to the BootROM after it's finished
> > +         executing. The typical bootflow is for the BootROM to then load and
> > +         execute SPL next.
> >
> >  config ROCKCHIP_COMMON_BOARD
> >         bool "Rockchip common board file"
> >
> > --
> > 2.56.1
> >
