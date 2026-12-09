Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2AAC606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 07:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=h3lgxxGq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3XBQ6+q
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E736E60909;
	Wed,  9 Dec 2026 07:30:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6ol8CLXmBoOY; Wed,  9 Dec 2026 07:30:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EFC67608A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796801400;
	b=pdDkgI+oL3Rz+qi0DZ18gM9R/pDrOBsH4IYnoT5tndtUHcpH5t8vCAW0D/1ULG/Wicts
	 8cJTOKXkf8moOSmZ+Quf4WpoUvAumOk8d0mx3O7jPFB7bdMAqCPADM9YoX8kbV/oLt9qf
	 XrQhE8+psUU8MLx4Gx5OPV1EIQpbt8YT/N8frihv7hnl4xxhX/vk6lxCu5wt2yQG8nhCR
	 JOXoWpvLnrB4LLFujOhPSUb5OuFBlQsSykQq0TFaarDVrNM1zrSus8MYWvw0gKfowM+nB
	 87cvZ8ooJTVBRPCrA0ff8NmuqwpPQgIe85Vbj2nRcSIiVcXY9cjsQfXUyRcSXFJ+4XQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796801400;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=EPT3nC0bkownF908Pdvc1spQ6hRQkfTPtFt/vC6V5Eg=;
	b=aJU+za93AdSGlClj6eNNwAQCGY0HRSkMfpQ5WM4pAmzr5t2dIwue5ZO/pGfWV611Yk1E
	 eMETKFnjAk1gvEDdY3wKzjvKVNRg9+HP70iDugsohpguh/2y1X+ikJeNpWWUtYacV9v8F
	 GzBkAm/DBDr51JOd2k0drSs1cmNA0v8qZfRa99zcXEKVK3L4VGmlQ7+NDGKS64/kI93vT
	 l5KOQJKsB+uc43yLVtX0rtaUK3JxJNc8b7KtEj8NIVBVx/447myrE2hs6Oyzy00QRB9to
	 su18iKIKi6p10MDmGji/KLNg9B71do6QCGBTJruT3h/muN6lWK0vRxH38aHYmoI3wPw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796801400;
	bh=EPT3nC0bkownF908Pdvc1spQ6hRQkfTPtFt/vC6V5Eg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h3lgxxGq2wO+7q33glpcJy93qrCmjvbyvb1SoNSyjkodRhqezo84ceGM0IBDk7mzS
	 GS1D4xIrkBkOEcz1PsoBmGf+uwGrTD2ku9GOTtrlUGLm11nqMWOprD+4oQrETIZEeS
	 aLolNvCeuWM634Vw8Oh4GBVkGFHiN61FwtJ1caSX9Vz+StqW+DLd+9ayOyt2QTlm1N
	 4zp59GRP3QlB42HFHonMZfxbITNwws49R4hp5RQ/Ca76duCh5vive5Nm1EFrLtFgVQ
	 zttgc1PwPA4jJBHqLC+TxX8sE4/0pi9p11LTs7DelzQ0YRwBBu9E2JsFpOZlSnuIqG
	 l+NzbIZMzRxKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EFC67608A3;
	Wed,  9 Dec 2026 07:29:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 74D3D1BF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 07:29:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 65F9140497
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 07:29:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E1rdnNdIEsEh for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 07:29:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 50C9B40467
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::529"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::529; helo=mail-ed1-x529.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=U3XBQ6+q
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com
 [IPv6:2a00:1450:4864:20::529])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 50C9B40467
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 07:29:57 +0000 (UTC)
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6b8815693e2so664853a12.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 23:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796801396; x=1797406196;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EPT3nC0bkownF908Pdvc1spQ6hRQkfTPtFt/vC6V5Eg=;
 b=U3XBQ6+qB/ycyqutL/zY9RfF2XJ5Dqo7XS3CHfYmEHDXVqouRh2JxSAzbwLCtKOOk/
 QuV59xxUkFVCP2WipGxGKjogcxzjvbj7tlTvaoo/5yFvcpUvXOZmpacIccRUGNpaJ448
 SApA5BhKvdl+07TtkdFkbz1YE8vx/8+/xgYEqJ4rZMlUEiKtEYJZ83yG5cUtEv+QJvtU
 nxlzD0K0jv5XWBqOM5L1hfURii4JugGhNbRUaIUbRkQcMBd3rAy8ar6kek97F+m5T7Lq
 RKLqvIEaGUWTWYk8Dh/D0fEmXM6Uf32ydHCGZfexIf+SOYkLJIDXPXe47KMv12+3o9o+
 oBiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796801396; x=1797406196;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=EPT3nC0bkownF908Pdvc1spQ6hRQkfTPtFt/vC6V5Eg=;
 b=ioifHaWRxg6HWMjPDyr0Qp6e9nlLXYFW3FJNyIETCZkbOeRDIYwjwlADQBCCgg1Kwd
 /IrEePtnYwtmrzkBOCcCRIz7WwX5OTlfnNR5so8y/x4y8PvhacId66xMoYmYlSX/sK71
 cSYo1qwHThTnvg4zsdAT8sDC5Tv2wR1+fuCSr7Q/mUy/cSOsKm1mpdlKP13L2sdeWQ2n
 iknKfEuRt5ZPpsXRMt7s29p4ec5D0gVrdkxN9eEfEuAGfM8hykY6c92qYySun6bJ+/7a
 TrY0GO+i4lupBgZSaOsNmuZRXov6PVbAoSx8h+AJnspAAU93O4c3+VcrL0y9z9tpM3qx
 fJTg==
X-Gm-Message-State: AB4q+uF4yZnPKjhuBS/aYTD1BFucM2ZvmJlLEpO/vIyArpayAsIhDHej
 kfmzXs2r4eEQ9W+UYcaQgagUNbPTIXO4z8I+cp5FK1ImRvmPG7kmKEXIISpU5f2IZzUczV6Nz5I
 YGcCSiyohAIdj7yh/SR+dwCwDfMwqUqg=
X-Gm-Gg: AZFdTZebuJhO1UWd8c+hTqkLudeDREo3AI4TlnD2pYVoAB7RZHIy8cGM1WQRCWWcs5S
 4fcXBzJHdMIYyJSsUz+77MxBpFMVEaXanVztAUC4bAIpUSDnPm7j81wLrxwIWE791nQujo6VjpC
 vquUEbietaoaTNIeGC8ugQwjUNUc7NWJA2RhBkeQGbxay3coZL0Ke56suSTMuGPan9Y4IGQ5bw9
 C6hHmhsvOeRsneq7VBtkgVPwSHgfaH6ac9Nyj7eLvpPmYGIzrfNnOsEJXwMzxsKCfXqrAM6+31s
 b/hCtZVkMVGslC7ACXRZ6VkHDtgXC91nIZmKLb/eFiNI5EoNyNl+2kQUTrXQHMBpjPKPFqRK/EY
 LrgGEsgl6KhPfMAsXJm3hTZuVt2Wsm2ihXG8EzoDt8MZLE9z0JR69hsxU088=
X-Received: by 2002:a17:906:b207:b0:c52:58d6:d69d with SMTP id
 a640c23a62f3a-c55961f83efmr107860966b.39.1796801395667; Tue, 08 Dec 2026
 23:29:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
 <TY4PR01MB157773DEF7247B593131025B5C9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
In-Reply-To: <TY4PR01MB157773DEF7247B593131025B5C9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Wed, 9 Dec 2026 08:29:44 +0100
X-Gm-Features: Aa3M54p0acCzH4-6Y4ZOg6NoH-glCyqTCT18y9E8KXLp1tU8tmhRRJFX-Mf2XOY
Message-ID: <CAC928HbQTwVaUEL4hL8fJtj50aBHGEPxaCiRhOcRZfN1GAJ_NA@mail.gmail.com>
Subject: Re: [PATCH 4/4] rockchip: rk3308: Retire active BootROM USB IRQ
 before leaving SPL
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jia Ming,

Il giorno mar 8 dic 2026 alle ore 05:36 zjm54321 ha scritto:
> When SPL is loaded over USB Maskrom (0x0472), the RK3308 BootROM jumps
> to the downloaded payload from inside its DWC2 USB OTG interrupt handler
> (GIC_SPI 66, INTID 98 / 0x62) without writing GICC_EOIR.
>
> As a result, INTID 98 remains active in GICD_ISACTIVER3 and CPU0 keeps
> an elevated active priority in the GIC-400 CPU interface. Rockchip's
> proprietary Boot1 explicitly writes 0x62 to GICC_EOIR and disables
> GICD_ICENABLER0..3 before handing off to BL31, whereas mainline U-Boot
> SPL does not. Because BL31 does not clear active SPIs or active
> priorities, Linux subsequently hangs during secondary CPU bring-up
> (IPI), TSADC, and FIQ debugger initialization.
>
> Add a weak spl_soc_prepare_for_boot() hook called from Rockchip's
> spl_board_prepare_for_boot(), and implement it on RK3308 to retire
> INTID 98 and clear GIC-400 distributor and CPU interface active state
> when INTID 98 is still active on SPL exit. Cold boots from eMMC/SD/SPI
> leave INTID 98 inactive and return immediately without touching the GIC.
>
> Tested on an RK3308B board booting mainline U-Boot SPL over USB Maskrom
> (0x0472) into BL31 and Linux 6.12: all 4 CPU cores, TSADC, and
> fiq-debugger initialize and operate normally.
>
> Signed-off-by: zjm54321 <zhang_jia_ming@outlook.com>
> ---
>  arch/arm/mach-rockchip/rk3308/rk3308.c | 39 ++++++++++++++++++++++++++
>  arch/arm/mach-rockchip/spl.c           |  6 ++++
>  2 files changed, 45 insertions(+)
>
> diff --git a/arch/arm/mach-rockchip/rk3308/rk3308.c b/arch/arm/mach-rockchip/rk3308/rk3308.c
> index ac2aa2f5..688c719d 100644
> --- a/arch/arm/mach-rockchip/rk3308/rk3308.c
> +++ b/arch/arm/mach-rockchip/rk3308/rk3308.c
> @@ -4,6 +4,7 @@
>   */
>  #include <init.h>
>  #include <asm/armv8/mmu.h>
> +#include <asm/gic.h>
>  #include <asm/arch-rockchip/bootrom.h>
>  #include <asm/arch-rockchip/cru_rk3308.h>
>  #include <asm/arch-rockchip/grf_rk3308.h>
> @@ -36,6 +37,10 @@ struct mm_region *mem_map = rk3308_mem_map;
>  #define GRF_BASE       0xff000000
>  #define SGRF_BASE      0xff2b0000
>  #define CRU_BASE       0xff500000
> +#define GICD_BASE      0xff581000
> +#define GICC_BASE      0xff582000

To be consistent with what has been done for PX0 and RV1126, these should be
in include/configs/rk3308_common.h probably.

> +#define GICC_CTLR_EOIMODES     BIT(9)
> +#define RK3308_USB_OTG_INTID   98      /* GIC_SPI 66 + 32 */
>
>  enum {
>         GPIO4D3_SHIFT           = 6,
> @@ -155,6 +160,40 @@ int arch_cpu_init(void)
>
>         return 0;
>  }
> +
> +void spl_soc_prepare_for_boot(void)
> +{
> +       void __iomem *gicd = (void *)GICD_BASE;
> +       void __iomem *gicc = (void *)GICC_BASE;
> +       u32 reg = GICD_ISACTIVERn + (RK3308_USB_OTG_INTID / 32) * 4;
> +       u32 bit = BIT(RK3308_USB_OTG_INTID % 32);
> +       u32 lines, i;
> +
> +       if (!IS_ENABLED(CONFIG_SPL_BUILD))
> +               return;

This function is designed to be an SPL specific function, therefore it is not
expected to be used in other context, and the check seems unnecessary.

> +
> +       /*
> +        * On USB Maskrom (0x0472) boot, the RK3308 BootROM jumps to SPL from
> +        * inside its DWC2 USB IRQ handler (INTID 98) without issuing GICC_EOIR.
> +        * Retire the active IRQ and clear GIC-400 state before entering BL31.
> +        */
> +       if (!(readl(gicd + reg) & bit))
> +               return;
> +
> +       writel(RK3308_USB_OTG_INTID, gicc + GICC_EOIR);
> +       if (readl(gicc + GICC_CTLR) & GICC_CTLR_EOIMODES)
> +               writel(RK3308_USB_OTG_INTID, gicc + GICC_DIR);
> +
> +       lines = (readl(gicd + GICD_TYPER) & 0x1f) + 1;
> +       for (i = 0; i < lines; i++) {
> +               writel(0xffffffff, gicd + GICD_ICENABLERn + i * 4);
> +               writel(0xffffffff, gicd + GICD_ICPENDRn + i * 4);
> +               writel(0xffffffff, gicd + GICD_ICACTIVERn + i * 4);
> +       }
> +
> +       writel(0, gicc + GICC_APRn);
> +       writel(0, gicc + GICC_NSAPRn);
> +}
>  #endif
>
>  #define RK3308_GRF_CHIP_ID     0xFF000800
> diff --git a/arch/arm/mach-rockchip/spl.c b/arch/arm/mach-rockchip/spl.c
> index e989c148..9bb24371 100644
> --- a/arch/arm/mach-rockchip/spl.c
> +++ b/arch/arm/mach-rockchip/spl.c
> @@ -145,8 +145,14 @@ void board_init_f(ulong dummy)
>         preloader_console_init();
>  }
>
> +__weak void spl_soc_prepare_for_boot(void)
> +{
> +}
> +
>  void spl_board_prepare_for_boot(void)
>  {
> +       spl_soc_prepare_for_boot();

I would prefer the interrupt condition to be cleared as soon as possible at the
start of SPL execution, instead of doing it at the end, just before booting the
next stage. What do you think about managing it in arch_cpu_init(), instead?

Thanks. Regards,
Massimo

> +
>         if (!IS_ENABLED(CONFIG_ARM64) || CONFIG_IS_ENABLED(SYS_DCACHE_OFF))
>                 return;
>
> --
> 2.56.1
>
