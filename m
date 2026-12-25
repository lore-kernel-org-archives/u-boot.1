Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B26606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 14:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xMBqP6jO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjUWHpyR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F956405AD;
	Fri, 25 Dec 2026 14:28:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Od43U_WUXckk; Fri, 25 Dec 2026 14:28:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4B196403F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798208898;
	b=fCOstFskPhYINYbuqDTTguoUBe+kv/E16ythh/BsXY3+bc9ImV/WiCyFonzBD8gOLcPL
	 CKjjKbrr7QjUetPPcwHRTkTGeFZQytqxcTbRXIup2d+U1z/qX/ory/1rUMBeX8KruOJm/
	 aczBr1iQlVYjicNCKfvyZEZAV0p6HTkZaDewtLexBz/uwbOSXfS2hDYAPf6DW15dBWIJt
	 Vgj3SU/EsiegDufwyfM7U9qFCuzpBzRkoZ5L6YYYtrSwYnajtpFfzmgkhTOa/953gBQpf
	 HOWUHw+AYs1SD+ZPvcX1/CplR9rSE1YcTFFJuH/AyuCoTkOk+kXAthTYBA53WCS7DIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798208898;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hubxoHysqpLmyQk0ap4rRfz4gsDH+gzK0fVxTvdSxME=;
	b=mb9I9TfehpHHtS7gUxYilBklmz/i7vOFalJI5mNO1xH5vZ7HwU05Sqwa5akNIl3HaF1w
	 x7X6XWirWpc9ZK2/JyBCL6VU2MLH1blysJ1yO6+fAC80QRT2ruOw4+pTJK2zXHt16kegb
	 X2haIzYREdbC1I3NjUOZJJVkPxy3EC/6blGw3iVir13HNAx0DJ0b+FOTdSTvOA3pYWSqS
	 nv3ha9JOECZy/0zdUtya31fE/J3y91kwS3AjYqdVwNN4xVWHFLsO11dhu/OYBFTNhl2MA
	 JYoLq0exillvQogp6hTdiOuAd1xWsVhpxulMCMsOviCiTQQ4Weu5rgse/MrQFDYiH5g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798208898;
	bh=hubxoHysqpLmyQk0ap4rRfz4gsDH+gzK0fVxTvdSxME=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xMBqP6jOYPHzxkb+mi+8ytedR3azH1w01jOhxYtNyTZ1nkmd3sUdws5YsW4btE37m
	 DO2ovFEPaO+gxnwBU2MvpGWy1BdBcDAb6JFOl+k4FHk2zwxLs5k34gbmMHNdkOBEmY
	 OJXOKRP05ZTnhH6AL61FhHGNkyNYz+81+aPwPKemfoWtUAq8mg7f7wBPgHebGHjlRZ
	 o0NkCrcR7iRf+Kc/oS1aqsqVfVMuTtEysR/UO/Ra2F5IWOfLkCEw+xexIFgNIR1yp+
	 cMe6PprhQY57fWLLLvp7w9AXCR+H2bVK1K6w4pTzouBQmIbqr5xIl8C9KmBPdHExL0
	 vwM9CAHbaDp0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B196403F5;
	Fri, 25 Dec 2026 14:28:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0631D345
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 14:28:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E0230400E0
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 14:28:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t0yfm8SHJGUQ for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 14:28:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E5F2C40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=ehristev@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=bjUWHpyR
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E5F2C40079
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 14:28:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AA66840260;
 Fri, 25 Dec 2026 14:28:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 753601F000DA;
 Fri, 25 Dec 2026 14:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798208894;
 bh=hubxoHysqpLmyQk0ap4rRfz4gsDH+gzK0fVxTvdSxME=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=bjUWHpyRfPm/Hw2J0AU0GGl/txfvRPA59EBdrrOl/W3YByFQBlFx79j/OZg062OBd
 57ntT0MQNkOcozrmJ9kqjdlc1XzO94pqoaZ3draVHHPYPwcD0dM/HRC4q88FC1Sb/F
 6QubNasGhViVJK6/FGVXbOHSE4IrqonI3BRS1hO44ZGC+TAbawDCCbDDW2vhcm9sGY
 BO4Xm1hlBfhOFBwa85DJvndTTbv/l+kdEyOUG1al7f/fjJ8Tzg+uS3neFT5zbU6ON2
 c7sYDoWDddnRCbV3ZnAyeWrpbS71twVJPrIj3H2qZa2dQr70of45P6zlnBHzM047vD
 TI64EuwQN5m/w==
Message-ID: <c592bdd9-860a-4949-983e-583febe2e67c@kernel.org>
Date: Fri, 25 Dec 2026 16:27:53 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 12/13] ARM: add Microchip LAN969x support
To: Robert Marko <robert.marko@sartura.hr>, trini@konsulko.com,
 ilias.apalodimas@linaro.org, lukma@nabladev.com, hs@nabladev.com,
 peng.fan@nxp.com, jh80.chung@samsung.com, tanmay.kathpalia@altera.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr
References: <20261224121002.254921-1-robert.marko@sartura.hr>
 <20261224121002.254921-13-robert.marko@sartura.hr>
From: Eugen Hristev <ehristev@kernel.org>
Content-Language: en-US
In-Reply-To: <20261224121002.254921-13-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/24/26 14:08, Robert Marko wrote:
> Add the ARM64 machine support and configuration header for the
> Cortex-A53 based LAN969x switch SoCs. Enable TF-A boot support and
> imply OF_UPSTREAM to use the upstream device tree by default.
> 
> Provide an empty mach/clk.h for shared Atmel drivers that use the
> generic clock API on LAN969x.
> 
> Signed-off-by: Robert Marko <robert.marko@sartura.hr>
> ---
> 
> Changes in v3:
> - Capitalize ARM in the subject and keep this patch focused on SoC
>   support. Move board code, DT includes and defconfig to patch 13.
> - Add an empty mach/clk.h for shared Atmel drivers in place of
>   the v2 SDHCI and I2C conditional include patches.
> - Expand Kconfig help and clean up declarations and SPDX tags.
> 
> Changes in v2:
> - Make ARCH_MICROCHIPSW selectable now that there is a LAN969x target.
> 
>  arch/arm/Kconfig                             |   2 +
>  arch/arm/Makefile                            |   1 +
>  arch/arm/mach-microchipsw/Kconfig            |  28 ++++
>  arch/arm/mach-microchipsw/Makefile           |   3 +
>  arch/arm/mach-microchipsw/include/mach/clk.h |   0
>  arch/arm/mach-microchipsw/include/mach/soc.h |  28 ++++
>  arch/arm/mach-microchipsw/lan969x/Makefile   |   3 +
>  arch/arm/mach-microchipsw/lan969x/soc.c      | 138 +++++++++++++++++++
>  include/configs/lan969x.h                    |  35 +++++
>  9 files changed, 238 insertions(+)
>  create mode 100644 arch/arm/mach-microchipsw/Kconfig
>  create mode 100644 arch/arm/mach-microchipsw/Makefile
>  create mode 100644 arch/arm/mach-microchipsw/include/mach/clk.h
>  create mode 100644 arch/arm/mach-microchipsw/include/mach/soc.h
>  create mode 100644 arch/arm/mach-microchipsw/lan969x/Makefile
>  create mode 100644 arch/arm/mach-microchipsw/lan969x/soc.c
>  create mode 100644 include/configs/lan969x.h
> 
> diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
> index 1c3d67fccad..d5616bf2987 100644
> --- a/arch/arm/Kconfig
> +++ b/arch/arm/Kconfig
> @@ -2480,6 +2480,8 @@ source "arch/arm/mach-nexell/Kconfig"
>  
>  source "arch/arm/mach-npcm/Kconfig"
>  
> +source "arch/arm/mach-microchipsw/Kconfig"
> +
>  source "board/armltd/total_compute/Kconfig"
>  source "board/armltd/corstone1000/Kconfig"
>  source "board/bosch/shc/Kconfig"
> diff --git a/arch/arm/Makefile b/arch/arm/Makefile
> index de975fc9368..b5439c64f89 100644
> --- a/arch/arm/Makefile
> +++ b/arch/arm/Makefile
> @@ -72,6 +72,7 @@ machine-$(CONFIG_ARCH_KIRKWOOD)		+= kirkwood
>  machine-$(CONFIG_ARCH_LPC32XX)		+= lpc32xx
>  machine-$(CONFIG_ARCH_MEDIATEK)		+= mediatek
>  machine-$(CONFIG_ARCH_MESON)		+= meson
> +machine-$(CONFIG_ARCH_MICROCHIPSW)	+= microchipsw
>  machine-$(CONFIG_ARCH_MMP)		+= mmp
>  machine-$(CONFIG_ARCH_MVEBU)		+= mvebu
>  machine-$(CONFIG_ARCH_NEXELL)		+= nexell
> diff --git a/arch/arm/mach-microchipsw/Kconfig b/arch/arm/mach-microchipsw/Kconfig
> new file mode 100644
> index 00000000000..c759b0cbd7c
> --- /dev/null
> +++ b/arch/arm/mach-microchipsw/Kconfig
> @@ -0,0 +1,28 @@
> +if ARCH_MICROCHIPSW
> +
> +config SYS_SOC
> +	default "microchipsw"
> +
> +config SYS_VENDOR
> +	default "microchip"
> +
> +choice
> +	prompt "Microchip switch SoC select"
> +	help
> +	  Select the Microchip Ethernet switch SoC family supported by
> +	  this U-Boot build.
> +
> +config TARGET_LAN969X
> +	bool "Microchip LAN969x SoC"
> +	select ARM64
> +	select ARCH_SUPPORT_TFABOOT
> +	select DM_SERIAL
> +	select DM_GPIO
> +	imply OF_UPSTREAM
> +	help
> +	  Enable support for the Cortex-A53 based Microchip LAN969x
> +	  switch SoCs.
> +
> +endchoice
> +
> +endif
> diff --git a/arch/arm/mach-microchipsw/Makefile b/arch/arm/mach-microchipsw/Makefile
> new file mode 100644
> index 00000000000..39eca321705
> --- /dev/null
> +++ b/arch/arm/mach-microchipsw/Makefile
> @@ -0,0 +1,3 @@
> +# SPDX-License-Identifier: GPL-2.0+
> +
> +obj-$(CONFIG_TARGET_LAN969X) += lan969x/
> diff --git a/arch/arm/mach-microchipsw/include/mach/clk.h b/arch/arm/mach-microchipsw/include/mach/clk.h
> new file mode 100644


I would add here the ifdef guards for the header, and a comment saying
that it is intended as empty for now, because specific mach drivers
include 'clk.h'


> index 00000000000..e69de29bb2d
> diff --git a/arch/arm/mach-microchipsw/include/mach/soc.h b/arch/arm/mach-microchipsw/include/mach/soc.h
> new file mode 100644
> index 00000000000..8ea55a75032
> --- /dev/null
> +++ b/arch/arm/mach-microchipsw/include/mach/soc.h
> @@ -0,0 +1,28 @@
> +/* SPDX-License-Identifier: BSD-3-Clause */
> +/*
> + * Copyright (C) 2023 Microchip Technology Inc. and its subsidiaries.
> + */
> +
> +#ifndef _MICROCHIPSW_SOC_H_
> +#define _MICROCHIPSW_SOC_H_
> +
> +#if defined(CONFIG_TARGET_LAN969X)
> +#include <asm/types.h>
> +
> +enum lan969x_boot_source {
> +	BOOT_SOURCE_EMMC = 0,
> +	BOOT_SOURCE_QSPI,
> +	BOOT_SOURCE_SDMMC,
> +	BOOT_SOURCE_NONE
> +};
> +
> +phys_size_t tfa_get_dram_size(void);
> +
> +enum lan969x_boot_source tfa_get_boot_source(void);
> +
> +int tfa_get_board_number(void);
> +
> +phys_size_t tfa_get_sram_info(int ix, phys_addr_t *start);
> +
> +#endif /* CONFIG_TARGET_LAN969X */
> +#endif /* _LAN969X_SOC_H_ */
> diff --git a/arch/arm/mach-microchipsw/lan969x/Makefile b/arch/arm/mach-microchipsw/lan969x/Makefile
> new file mode 100644
> index 00000000000..efa5153a3b7
> --- /dev/null
> +++ b/arch/arm/mach-microchipsw/lan969x/Makefile
> @@ -0,0 +1,3 @@
> +# SPDX-License-Identifier: GPL-2.0+
> +
> +obj-y = soc.o
> diff --git a/arch/arm/mach-microchipsw/lan969x/soc.c b/arch/arm/mach-microchipsw/lan969x/soc.c
> new file mode 100644
> index 00000000000..48451f45785
> --- /dev/null
> +++ b/arch/arm/mach-microchipsw/lan969x/soc.c
> @@ -0,0 +1,138 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +
> +#include <asm/io.h>
> +#include <dm/uclass.h>
> +#include <linux/arm-smccc.h>
> +#include <linux/bitfield.h>
> +
> +#include <asm/arch/soc.h>
> +
> +#define CPU_RESET_PROT_STAT	0xe00c0088
> +#define SYS_RST_PROT_VCORE_M	BIT(5)
> +
> +#define GCB_CHIP_ID		0xe2010000
> +#define PART_ID_M		GENMASK(27, 12)
> +
> +#define GCB_SOFT_RST		0xe201000c
> +#define CHIP_SOFT_RST_M		BIT(0)
> +
> +#define SIP_SVC_UID		0x8200ff01
> +#define SIP_SVC_VERSION		0x8200ff02
> +#define SIP_SVC_GET_BOOTSRC	0x8200ff09
> +#define SIP_SVC_GET_DDR_SIZE	0x8200ff0a
> +#define SIP_SVC_GET_BOARD_NO	0x8200ff0b
> +#define SIP_SVC_SRAM_INFO	0x8200ff0d
> +
> +enum lan969x_part_id {
> +	LAN9691VAO = 0x9691,  /* lan969x-40-VAO */
> +	LAN9692VAO = 0x9692,  /* lan969x-65-VAO */
> +	LAN9693VAO = 0x9693,  /* lan969x-100-VAO */
> +	LAN9694	   = 0x9694,  /* lan969x-40 */
> +	LAN9694TSN = 0x9695,  /* lan969x-40-TSN */
> +	LAN9694RED = 0x969A,  /* lan969x-40-RED */
> +	LAN9696    = 0x9696,  /* lan969x-60 */
> +	LAN9696TSN = 0x9697,  /* lan969x-60-TSN */
> +	LAN9696RED = 0x969B,  /* lan969x-60-RED */
> +	LAN9698    = 0x9698,  /* lan969x-100 */
> +	LAN9698TSN = 0x9699,  /* lan969x-100-TSN */
> +	LAN9698RED = 0x969C,  /* lan969x-100-RED */
> +};
> +
> +enum lan969x_boot_source tfa_get_boot_source(void)
> +{
> +	struct arm_smccc_res res;
> +
> +	arm_smccc_smc(SIP_SVC_GET_BOOTSRC, -1, 0, 0, 0, 0, 0, 0, &res);
> +	if (res.a0)
> +		return BOOT_SOURCE_NONE;
> +
> +	return (enum lan969x_boot_source)res.a1;
> +}
> +
> +phys_size_t tfa_get_dram_size(void)
> +{
> +	struct arm_smccc_res res;
> +
> +	arm_smccc_smc(SIP_SVC_GET_DDR_SIZE, -1, 0, 0, 0, 0, 0, 0, &res);
> +	if (res.a0)
> +		return 0;
> +
> +	return res.a1;
> +}
> +
> +int tfa_get_board_number(void)
> +{
> +	struct arm_smccc_res res;
> +
> +	arm_smccc_smc(SIP_SVC_GET_BOARD_NO, -1, 0, 0, 0, 0, 0, 0, &res);
> +	if (res.a0)
> +		return 0;
> +
> +	return res.a1;
> +}
> +
> +phys_size_t tfa_get_sram_info(int ix, phys_addr_t *start)
> +{
> +	struct arm_smccc_res res;
> +
> +	arm_smccc_smc(SIP_SVC_VERSION, 0, 0, 0, 0, 0, 0, 0, &res);
> +	if (res.a0 == 0 && res.a1 <= 1) {
> +		/* SRAM info supported > 0.1 */
> +		return 0;
> +	}
> +
> +	arm_smccc_smc(SIP_SVC_SRAM_INFO, ix, 0, 0, 0, 0, 0, 0, &res);
> +	if (res.a0) {
> +		/* No SRAM segment 'ix' */
> +		return 0;
> +	}
> +
> +	/* Have SRAM segment */
> +	*start = res.a1;
> +	return res.a2;
> +}
> +
> +__weak void reset_cpu(void)
> +{
> +	clrbits_le32(CPU_RESET_PROT_STAT, SYS_RST_PROT_VCORE_M);
> +	setbits_le32(GCB_SOFT_RST, CHIP_SOFT_RST_M);
> +}
> +
> +static char *part_id_string(u32 chip_id_reg)

const ?

> +{
> +	switch (FIELD_GET(PART_ID_M, chip_id_reg)) {
> +	case LAN9691VAO:
> +		return "LAN9691VAO";
> +	case LAN9692VAO:
> +		return "LAN9692VAO";
> +	case LAN9693VAO:
> +		return "LAN9693VAO";
> +	case LAN9694:
> +		return "LAN9694";
> +	case LAN9694TSN:
> +		return "LAN9694TSN";
> +	case LAN9694RED:
> +		return "LAN9694RED";
> +	case LAN9696:
> +		return "LAN9696";
> +	case LAN9696TSN:
> +		return "LAN9696TSN";
> +	case LAN9696RED:
> +		return "LAN9696RED";
> +	case LAN9698:
> +		return "LAN9698";
> +	case LAN9698TSN:
> +		return "LAN9698TSN";
> +	case LAN9698RED:
> +		return "LAN9698RED";
> +	default:
> +		return "Unknown ID";
> +	}
> +}
> +
> +int print_cpuinfo(void)
> +{
> +	printf("CPU:   %s\n", part_id_string(readl(GCB_CHIP_ID)));
> +
> +	return 0;
> +}
> diff --git a/include/configs/lan969x.h b/include/configs/lan969x.h
> new file mode 100644
> index 00000000000..f1cf0589045
> --- /dev/null
> +++ b/include/configs/lan969x.h
> @@ -0,0 +1,35 @@
> +/* SPDX-License-Identifier: BSD-3-Clause */
> +/*
> + * Copyright (C) 2022 Microchip Technology Inc. and its subsidiaries.
> + */
> +
> +#ifndef __LAN969X_CONFIG_H
> +#define __LAN969X_CONFIG_H
> +
> +#include <linux/sizes.h>
> +
> +/* LAN969X defines */
> +#define LAN969X_QSPI0_MMAP      UL(0x20000000)
> +#define LAN969X_QSPI0_RANGE     SZ_256M
> +#define LAN969X_SRAM_BASE       UL(0x00100000)
> +#define LAN969X_SRAM_SIZE       SZ_2M
> +#define LAN969X_DDR_BASE        UL(0x60000000)
> +#define LAN969X_DDR_SIZE_DEF    (SZ_1G - (SZ_1G / 8)) /* ECC enabled cost 1/8th capacity */
> +#define LAN969X_DDR_SIZE_MAX    SZ_2G
> +
> +#define LAN969X_DEV_BASE	UL(0xE0000000)
> +#define LAN969X_DEV_SIZE	UL(0x10000000)
> +
> +#define LAN969X_USB_BASE	0x300000
> +#define LAN969X_USB_SIZE	0x80000
> +
> +#define PHYS_SDRAM_1		LAN969X_DDR_BASE
> +#define PHYS_SDRAM_1_SIZE	LAN969X_DDR_SIZE_MAX /* Used for MMU table - only */
> +
> +#define CFG_SYS_SDRAM_BASE      LAN969X_DDR_BASE
> +#define CFG_SYS_INIT_RAM_ADDR	(LAN969X_DDR_BASE + SZ_64M)
> +#define CFG_SYS_INIT_RAM_SIZE	SZ_32K
> +
> +#define CFG_SYS_BOOTMAPSZ	SZ_64M	/* Initial map for Linux*/
> +
> +#endif	/* __LAN969X_CONFIG_H */

