Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121BD606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 00:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dT5am1YK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lEHodjmN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B9BCF405C5;
	Mon, 21 Dec 2026 00:57:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gUhISo6MYwsQ; Mon, 21 Dec 2026 00:57:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E2254405C0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797814662;
	b=FbazS3eA42rIiPMv6bEWA5Bn83XtikTYvLzvPPbjLdrciSxtTXsZIW1AdzSnUScQXzHQ
	 F8kx8XJkvSh81N//yXSdpvr+7xJUvOcne3h5MQvAuDgE4vgubc3fimKEDORGDxQaFQGAw
	 HSt3gypSwhIor2qvLeqxW1XTUIGIsR/kNKB++I7n60TemdM6lLjEYbMQ/4Du8L0G1SLEF
	 yCdtvi0LiZG5ZbVXIj2lrCjPG/1bxZO5ILH5KRFNPmPzdfoonSh8/3BlRfS1KvEgjct/9
	 BqAVDvI7AJac7MIW1V8R9mXizJqBq5tx+UCuvFrXCJ2U3JczAgklEqS1VoGx38Mubbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797814662;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DAiiBNlymJtT64fZmCMwdpac1KOlNbLt9hHGmwNlCFo=;
	b=Jn3Gn2+mPUP+Vl3EnUREYfLh0/dUosJm74bTDt/yyWd6HARtRFC0/qGWh3gbEoblyP5f
	 gZvfaSkj5o4kCkys366EJtmYdZ1+LclKZXcg1qPBFOj8f5k8GEnYsgEmsYvFf5Ev+ydk5
	 vZm1DcS78WA0V+bTaZMH+LplI5cNL+AGigYKlDzq5SbIjQ3G0mJBmRmv+63Ls5j6IFMNm
	 FCFxJUAeFeG/i2ilmxxOoWsjWeZxJ5JBaG+ruo6gjWBbYC7pvXQZt/gif4QXXDJLg3U8g
	 /SFaz9QzGW04U1ZXKteFuy8FQ9UFNjhY2vRHYt5PlkHjAGjBIy9yrrheYpaNkYEAgTA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lEHodjmN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797814662;
	bh=DAiiBNlymJtT64fZmCMwdpac1KOlNbLt9hHGmwNlCFo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dT5am1YKEiE3eKPjbNoG8QPE56szBNb0+t9mkfBIEI8Ro0nDR3D7l4P/qbUbIyhWw
	 KZJtr2hcKO8sYEx+UJhzmx8erE/pbNE9pap4Panvx8+ZpwUXZA+U8nwMwGHmkMP0A9
	 cIJE2Qb0jaG1a0hNdlioHx7GjwDqiq/7nHkJhPuv1C+5NrDp6I1DcWNCsVWGCTIWj6
	 44TwmHX2RENp62aRG4gM/O8KMGwdg5v99T+++2SLtE4HwOjOqmK4hHksX6Rljy/xwm
	 FgODN8oDWaDNP9nWNsfw7DOfOANEk3twBsxR3mVcn+jxW66oNuw9iU483gAKP2wf/Y
	 CY8TiGYu94yOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E2254405C0;
	Mon, 21 Dec 2026 00:57:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D757C2A8
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:57:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C5198405C0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:57:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8F2_cxQ2-Eco for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 00:57:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8A9E1405BF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=217.140.110.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=217.140.110.172;
 helo=foss.arm.com; envelope-from=andre.przywara@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256
 header.s=foss header.b=lEHodjmN
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8A9E1405BF
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:57:37 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 24F471576;
 Sun, 20 Dec 2026 16:57:34 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 487463F85F;
 Sun, 20 Dec 2026 16:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797814656; bh=WNl64Tjcn0ZcsFf1FzhdNQuJeaYKA5SpBNLK+ZsR0MY=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=lEHodjmNSzO6pWpMgJA9bzpXDiqIRtqMTtIivXyaDOv0HlRAXI9L47pM7aZ3ydxoL
 s1YB2BS2ZH59GY2oPnfmgYtE2plnwev6WgXAcWJDsZ+j6/ccbunjrzhJD0nDbI0uJq
 rJPbPwM8431z9J/yRafL/wlavILJsqhErO9qF450=
Date: Mon, 21 Dec 2026 01:57:04 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Tanmay Kathpalia <tanmay.kathpalia@altera.com>, Peng Fan
 <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini
 <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v2] sunxi: reset the MMC0 pins in the SPL
Message-ID: <20261221015704.7debbe86@ryzen.lan>
In-Reply-To: <20261219221307.2140013-1-angelo.compagnucci@gmail.com>
References: <20261219221307.2140013-1-angelo.compagnucci@gmail.com>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 23:13:07 +0100
Angelo Compagnucci <angelo.compagnucci@gmail.com> wrote:

Hi,

> On a T113-S3 board with an SD NAND, the SPL fails to find the card

What is an "SD NAND"? Do you mean a normal SD card? Or raw NAND flash?
Or SPI NAND?

> after about half of the resets:
> 
>   Card did not respond to voltage select! : -110
> 
> The BROM leaves the MMC0 pins in JTAG mode. Function 3 of PF0, PF1,
> PF3 and PF5 is the Cortex-A7 JTAG (T113-S3 User Manual V1.0, section
> 9.7.5.26; T113-S3 Datasheet V1.0, table 4-4):
> - PF0 (D1): JTAG-MS
> - PF1 (D0): JTAG-DI
> - PF3 (CMD): JTAG-DO, an output
> - PF5 (D2): JTAG-CK
> 
> In the SPL, before any code touches port F, PF_CFG0 reads 0x0F3F3F33.
> Its reset value is 0x0FFFFFFF. PF2 (CLK) and PF4 (D3) are disabled. No
> pull is set.
> 
> A dump of the BROM, read at address 0 from U-Boot, shows where this
> comes from. The MMC0 exit code writes 0x0F3F3F33 to PF_CFG0 and clears
> the PF pulls. The hand-over code sets PF0, PF1, PF3 and PF5 to JTAG
> before it jumps to the SPL. No fuse or pin is checked. While it uses the
> card, the BROM pulls the clock down.

I don't understand why this is all relevant? The BROM seems to mux in
the JTAG pins, so what? We program them back to mux 2 in
mmc_pinmux_setup(), so what is the problem here?
 
> CMD is then connected to a SoC output,

What does that mean?

> and the clock floats while the SPL sets up the DRAM.

Is that a problem? The SD card should be offline at this point.

> The card can take a start bit and part of a
> command. CMD0 completes that frame and is lost, so CMD8 gets no answer.

But we set the proper mux and should start from scratch, negotiating
with the SD card?
I don't understand how putting the pins to HighZ temporarily helps here?

Your explanation seems to be use quite some words, but it's not clear
at all what's really happening, nor why this was never reported as a
problem before.

Cheers,
Andre

> In 50 resets, the SPL fails 27 times with the pins as the BROM leaves
> them, and never with PF0, PF1, PF3 and PF5 out of JTAG.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> Changes in v2:
> - New patch, after the review of [Tanmay Kathpalia]. v1 was "mmc: send
>   CMD0 again when CMD8 times out".
> - Never fails in 50 resets and in 50 mmc write + reset. MASK_DATA0 and
>   bit 17 around mmc_update_clk(), or a host reset before CMD0, still
>   fail 12 times in 25.
> 
>  arch/arm/mach-sunxi/board.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/arch/arm/mach-sunxi/board.c b/arch/arm/mach-sunxi/board.c
> index 432b1c10f92..e4e58a23fc9 100644
> --- a/arch/arm/mach-sunxi/board.c
> +++ b/arch/arm/mach-sunxi/board.c
> @@ -469,6 +469,18 @@ u32 spl_mmc_boot_mode(struct mmc *mmc, const u32 boot_device)
>  	return result;
>  }
>  
> +/* The BROM leaves the MMC0 pins in JTAG mode: reset them */
> +static void sunxi_mmc0_pins_reset(void)
> +{
> +	int pin;
> +
> +	if (sunxi_get_boot_source() != SUNXI_BOOTED_FROM_MMC0)
> +		return;
> +
> +	for (pin = SUNXI_GPF(0); pin <= SUNXI_GPF(5); pin++)
> +		sunxi_gpio_set_cfgpin(pin, SUNXI_GPIO_DISABLE);
> +}
> +
>  void board_init_f(ulong dummy)
>  {
>  	sunxi_sram_init();
> @@ -479,6 +491,7 @@ void board_init_f(ulong dummy)
>  	timer_init();
>  	clock_init();
>  	gpio_init();
> +	sunxi_mmc0_pins_reset();
>  
>  	spl_init();
>  	preloader_console_init();

