Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0A9606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 12:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iftGGpIb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNNFcAgs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD08280C17;
	Mon, 28 Dec 2026 12:34:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dbcly1P_6kT2; Mon, 28 Dec 2026 12:34:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B001B80C3D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798461242;
	b=lsNEAwJ9cS/0iW/3MIcP3qQN0EQQ8TQ/aSF0L9rNWMAZ6SsUFEnN0aHgRFFNPNbHaa9i
	 TH4emSE24nxU5nJUPfv6Zh9U/VMmhXPTz2D2rgGg7ht5lajklZFYOJ88BA8FCYZHVtW6n
	 s8MondVL2pV52VFAmLgxnK/orTYUSExP/TUpB+jT0+rhP/FI8Brblj2HCODmLAPP0XlY+
	 z9iIMEX5DfNkm29HzlPZcFjHDgqC8F6ddngxDAH4iVGWSyufojCJgWJLgUDFRWpAuuSyF
	 hP8HW5kDhKWGUjc6spvxL402TM8xRciTmQck1FrFmJTVk7+XDW/LPGnec/UsKditrDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798461242;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=79M4Q9cvqS20ThIgSh1LmJWPIxqX0iNaqRpUTvuEmfQ=;
	b=bjjR6yBFPCOLzFN7UH5krTt+Y12b0CLmJF4dZa9POxt3uuHzM09PldLPDWGW/U2aewVP
	 dSzo8J9pi1rm5B45J13qi4UZpNGKviHcJ6qn3nqsUxR2DBF+xnHuSjZWMsBPfosnnmgIG
	 jPymB9N1dfwEmI6B/Moc8gSwLmjOMtkEeJFmzdCT65OeGx5lABDz3q0oD6BB++mnLx5ub
	 vaqgDQ6h6i1LXPY96ftK5r7xUnJdE7fQKEKyXlB5JyFnYIH3Te+KSdb6XYhuHapqT43bv
	 UonJG2cJ/AmAnl0zHEGTsAl/q6xP+ZYmhk8xw7ISiQAla8k6FGXPpjv6OkYkdPb7vlg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNNFcAgs;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798461242;
	bh=79M4Q9cvqS20ThIgSh1LmJWPIxqX0iNaqRpUTvuEmfQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iftGGpIbBrsKtLeyhUMZDE+sQ18LtH+jdGCNLVrvHFlZFv2U/yXvpXfTpd3CcKwA9
	 KusaeakymsZl68pzHk4iNwzPrFhRQJpOQJ2wN/vUu5AcgZdtpF/Xymwq2qnWZUPxrJ
	 7Ai4ZNEKCI+GJxsSYpxNYMysD62Rv+ZVygYy1GcAtmKN7J64WbboSs/1t8pG9Bp88K
	 sBZILEH9dxivPbExX1jIlilIETAXTa3Mwh4w1zWV//WcaVKpQc3+a5wccLCCgGlhA2
	 JpzAhRsvaff4AbUXDsFNh77XayliOKm9U2Ov1yafiQZxHPO+6tqUvvX0MRrxO4oKuq
	 kTs84aenEjhXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B001B80C3D;
	Mon, 28 Dec 2026 12:34:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 02C243C4
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 12:34:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DD93B80C0B
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 12:34:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w-gSwiezH7A8 for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 12:34:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 82ACD80C17
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::629; helo=mail-ej1-x629.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=sNNFcAgs
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 82ACD80C17
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 12:33:58 +0000 (UTC)
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c59f95a796eso611728066b.1
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 04:33:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798461236; x=1799066036;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=79M4Q9cvqS20ThIgSh1LmJWPIxqX0iNaqRpUTvuEmfQ=;
 b=sNNFcAgs66yjHm7N6vQKJTkpNHMhvvVg6X3Zoi0LfSwZut31ZVsCgxJx7qqdLIrZgO
 3pob9PUwNEmBQfBHHvWZwylvcZkfVBQU54t/COk84PII3eZ8PI8p3wTomq4T//kHLaDb
 LmJxiXrW2hE3kfCO0V1m9g9kfuJCOGi702zX/hBs5jxYl6SE0pAkII2Su1Qw7yyM7Dxf
 Vsq1RdgeAo04dpml4ga/cMyTYhS/Gb6LDKIQMrVfr8fCrVX6/6PWoz2IPTuHDMEO+WK1
 qCB8JlTvYIwewgaLRZ31nwSFMZwaF37dpuhr2lAFsujJrZGFHJFtZICJrg1FQDlQGl+R
 42Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798461236; x=1799066036;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=79M4Q9cvqS20ThIgSh1LmJWPIxqX0iNaqRpUTvuEmfQ=;
 b=AOcPNpZeMdp0RXVLyqeCYL2ThfhqHBpCxLU942Su9dv/ijqIzxn7+nmE9gQL6cISKf
 pSdN0NTBwJhWY9Zl5oKv7nFsCv4SmfBLUWVkpQitpEIW/qd/TeBrXrlzLy4qZc3FjUzp
 7MqUoXyRRooGwdi1kRX3cHgfs50kuxfrcSr/+n852UehkFPMXGf7a97dU7HvKaJ3bjCb
 Dzi0jzoufVwpc+1bCVlc1IYy2WczRgT7i2TGHjj858HD5OU/vNxencGo1UEUDfVPfd/H
 SIm15FOUW8g8HF7LHnV3Pb6YpBx4vO3mBhfN4HiEHsLKDXt/QkQA5b5kNPrV7uVspA9x
 cOgg==
X-Gm-Message-State: AB4q+uEBvszCkOAT6cdP/nRoLb3P/Ec+u8pkgXl7kRL3D8LpvrF2uvfE
 8sCchd71z6nw9MCM8bc4z98Ef5/YwU4uA51JwBn0bMd+OexMcyj3N73N0OeRWafKzpc9+iRtUbb
 YmbPXMakGPlruuxgWRlngpnTB7NawH8o=
X-Gm-Gg: AZFdTZfRABqGoEmhz8g9+lKBd28BmWTBXkRBTJHD/pvrs8rnfkZPwYv/jdkcOdyJsQu
 xtvx0DVttxJiXBcs6IJHgyCqTBNuWvflt0E2ptTg8MyVZQizmY6D/WAkCKQxohiLeXKocs+aM/a
 ssS+DxsOyrnUaWnVTvhG8JDODoosVDQ14ok7uI2N5Uj0o+lejD0mUVOc6pZq8JVu/j7SsOaDxff
 67Y4FqG8o3D81hqLLAQzzLQP+8ubQAclpml8ru6nstjm7R+gPtdk2fQ8Au+EYSaKsFzuABura12
 A09UkhdxvTYIaqs7aKCXFox7/G7d/mCgYf3tCYLRL1u5lh9p5AqfqjuZ2vfwgk+MkIKfx+rlIDX
 JbDGthG+60xxtDnUccZ5EfCqfkystpa7r2e3YQy33uBn2DMP0wF2fbX3cOiE=
X-Received: by 2002:a17:907:7b91:b0:c55:9069:319c with SMTP id
 a640c23a62f3a-c59ea829848mr1135327566b.31.1798461235903; Mon, 28 Dec 2026
 04:33:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226-rockchip-download-key-v1-0-8820397a9455@pardini.net>
 <20261226-rockchip-download-key-v1-1-8820397a9455@pardini.net>
In-Reply-To: <20261226-rockchip-download-key-v1-1-8820397a9455@pardini.net>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Mon, 28 Dec 2026 13:33:44 +0100
X-Gm-Features: Aa3M54qIkMto-WOMPRAKe_gU1R3CNaKmZSbIUqkiVcWRuU2o_K_TLAJkuoaiQS8
Message-ID: <CAC928HbQHNDMq0cB4WySLMg3qpWSww5BqAaJrtJm5CkomqNUUA@mail.gmail.com>
Subject: Re: [PATCH RFC 1/6] rockchip: Keep boot mode register across the
 download mode reset
To: ricardo@pardini.net
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Quentin Schulz <u-boot@0leil.net>, 
 Jonas Karlman <jonas@kwiboo.se>, Johan Jonker <jbx6244@gmail.com>,
 Tianling Shen <cnsztl@gmail.com>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ricardo,

Il giorno sab 26 dic 2026 alle ore 16:23 Ricardo Pardini via B4 Relay
ha scritto:
> From: Jonas Karlman <jonas@kwiboo.se>
>
> To enter BootROM download (MaskROM) mode, U-Boot writes
> BOOT_BROM_DOWNLOAD to BOOT_MODE_REG and resets; the first boot stage
> (e.g. a Rockchip DDR init blob) checks for this value very early and
> returns to the BootROM, which then enters download mode.
>
> On RK3568 and RK3588 BOOT_MODE_REG is reset to 0 when the board is
> reset after TF-A has been loaded, so the flag is lost and the board

It would be useful to specify which version of TF-A you are referring to.

> just boots again. To fix this the SOC_CON1 reg value is reset prior to
> issuing a global reset.

Can you add more details on this? The code in the patch does two different
things for the RK3568 and RK3588, and the TRMs do not help clarify this.
For the RK3568, it clears the 'enable reset hold' bit related to PMUGRF,
where the BOOT_MODE_REG is located. For the RK3588, it clears the entire
PMU1GRF_SOC_CON1 register, setting to 0 the "chip output reset width, equals
to [register value]*256" (description from the TRM): what does this mean and
imply?

BTW, I did not find - in the current TF-A sources for RK3568 - where the
'enable reset hold' bit is set. I also noted that Jonas stated in his RFC
that "the RK356x TF-A blobs will clear SOC_CON1 as part of a PSCI reset",
but I did not find that either. While, for RK3588, the system_reset_init() sets
the reset_width to 0xffff in [1].

[1] https://elixir.bootlin.com/arm-trusted-firmware/v2.16.0/source/plat/rockchip/rk3588/drivers/soc/soc.c#L76

>
> Add a weak rockchip_boot_mode_prepare_dnl_reset() hook, called right
> before the flag is written, and implement it for RK3568 and RK3588.
>
> Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
> Link: https://lore.kernel.org/r/20240202001221.531207-1-jonas@kwiboo.se
> [rpardini: split the SOC_CON1 part out of the RFC, move it to a per-SoC
>  hook with named registers]
> Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
> ---
>  arch/arm/include/asm/arch-rockchip/boot_mode.h |  7 +++++++
>  arch/arm/mach-rockchip/boot_mode.c             |  5 +++++
>  arch/arm/mach-rockchip/rk3568/rk3568.c         | 13 +++++++++++++
>  arch/arm/mach-rockchip/rk3588/rk3588.c         | 15 +++++++++++++++
>  4 files changed, 40 insertions(+)
>
> diff --git a/arch/arm/include/asm/arch-rockchip/boot_mode.h b/arch/arm/include/asm/arch-rockchip/boot_mode.h
> index 6b2a610cf4c..e9b7c760e22 100644
> --- a/arch/arm/include/asm/arch-rockchip/boot_mode.h
> +++ b/arch/arm/include/asm/arch-rockchip/boot_mode.h
> @@ -20,6 +20,13 @@
>
>  #ifndef __ASSEMBLY__
>  int setup_boot_mode(void);
> +
> +/*
> + * SoC hook called right before BOOT_BROM_DOWNLOAD is written to the boot
> + * mode register, to make sure the register keeps its value across the
> + * reset that follows.
> + */
> +void rockchip_boot_mode_prepare_dnl_reset(void);
>  #endif
>
>  #endif
> diff --git a/arch/arm/mach-rockchip/boot_mode.c b/arch/arm/mach-rockchip/boot_mode.c
> index 55e9456668a..6feda78ce5d 100644
> --- a/arch/arm/mach-rockchip/boot_mode.c
> +++ b/arch/arm/mach-rockchip/boot_mode.c
> @@ -22,8 +22,13 @@ int setup_boot_mode(void)
>
>  #else
>
> +__weak void rockchip_boot_mode_prepare_dnl_reset(void)
> +{
> +}

Suggestion: rockchip_dnl_flag_retain_on_reset()

> +
>  void set_back_to_bootrom_dnl_flag(void)
>  {
> +       rockchip_boot_mode_prepare_dnl_reset();
>         writel(BOOT_BROM_DOWNLOAD, CONFIG_ROCKCHIP_BOOT_MODE_REG);
>  }

As this single-line-body function has file scope only and is called just once,
I would drop it and move the line into rockchip_dnl_mode_check(), along with
the call to the new function. I do not see a reason for the new function to
come before the BOOT_MODE_REG setting: I would call it just before do_reset(),
as it is related to reset issuing.

>
> diff --git a/arch/arm/mach-rockchip/rk3568/rk3568.c b/arch/arm/mach-rockchip/rk3568/rk3568.c
> index 2b1eafee37c..cc593ac3224 100644
> --- a/arch/arm/mach-rockchip/rk3568/rk3568.c
> +++ b/arch/arm/mach-rockchip/rk3568/rk3568.c
> @@ -8,12 +8,14 @@
>  #include <dm.h>
>  #include <misc.h>
>  #include <asm/armv8/mmu.h>
> +#include <asm/arch-rockchip/boot_mode.h>
>  #include <asm/arch-rockchip/bootrom.h>
>  #include <asm/arch-rockchip/grf_rk3568.h>
>  #include <asm/arch-rockchip/hardware.h>
>  #include <dt-bindings/clock/rk3568-cru.h>
>
>  #define PMUGRF_BASE                    0xfdc20000
> +#define PMUGRF_SOC_CON1                        0x0104

I would use the same notation of the TRM (PMU_GRF_SOC_CON1)
or maybe the same definition used by TF-A code:

#define PMU_GRF_SOC_CON(i) (0x0100 + i * 4)

>  #define GRF_BASE                       0xfdc60000
>  #define GRF_GPIO1B_DS_2                        0x218
>  #define GRF_GPIO1B_DS_3                        0x21c
> @@ -114,6 +116,17 @@ void board_debug_uart_init(void)
>                      GPIO0D0_UART2_RXM0 << GPIO0D0_SHIFT);
>  }
>
> +/*
> + * TF-A sets PMUGRF_SOC_CON1, which makes the global reset also clear the
> + * boot mode register: the BOOT_BROM_DOWNLOAD flag is lost and the board
> + * boots normally instead of entering download (MaskROM) mode. Clear it
> + * before the download mode reset.
> + */

Good names for functions, variables, and constants are enough in most cases.
If they are not, I would keep the comment focused on the function code and not
on the wider context. Something like: ensure the dnl flag is preserved through
reset, avoiding the PMUGRF registers (where the dnl flag is stored) being reset
on system reset.

Regards,
Massimo

> +void rockchip_boot_mode_prepare_dnl_reset(void)
> +{
> +       writel(0x00040000, PMUGRF_BASE + PMUGRF_SOC_CON1);
> +}
> +
>  int arch_cpu_init(void)
>  {
>  #ifdef CONFIG_XPL_BUILD
> diff --git a/arch/arm/mach-rockchip/rk3588/rk3588.c b/arch/arm/mach-rockchip/rk3588/rk3588.c
> index f69792670d0..4a23121bd88 100644
> --- a/arch/arm/mach-rockchip/rk3588/rk3588.c
> +++ b/arch/arm/mach-rockchip/rk3588/rk3588.c
> @@ -11,11 +11,15 @@
>  #include <misc.h>
>  #include <spl.h>
>  #include <asm/armv8/mmu.h>
> +#include <asm/arch-rockchip/boot_mode.h>
>  #include <asm/arch-rockchip/bootrom.h>
>  #include <asm/arch-rockchip/grf_rk3588.h>
>  #include <asm/arch-rockchip/hardware.h>
>  #include <asm/arch-rockchip/ioc_rk3588.h>
>
> +#define PMU1GRF_BASE                   0xfd58a000
> +#define PMU1GRF_SOC_CON1               0x0004
> +
>  #define USB_GRF_BASE                   0xfd5ac000
>  #define USB3OTG0_CON1                  0x001c
>  #define USB3OTG1_CON1                  0x0034
> @@ -175,6 +179,17 @@ void rockchip_stimer_init(void)
>  #endif
>
>  #ifndef CONFIG_TPL_BUILD
> +/*
> + * TF-A sets PMU1GRF_SOC_CON1, which makes the global reset also clear the
> + * boot mode register: the BOOT_BROM_DOWNLOAD flag is lost and the board
> + * boots normally instead of entering download (MaskROM) mode. Clear it
> + * before the download mode reset.
> + */
> +void rockchip_boot_mode_prepare_dnl_reset(void)
> +{
> +       writel(0xffff0000, PMU1GRF_BASE + PMU1GRF_SOC_CON1);
> +}
> +
>  int arch_cpu_init(void)
>  {
>  #ifdef CONFIG_XPL_BUILD
>
> --
> 2.56.1
>
>
