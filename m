Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8154606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 23:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LPQ3lc9K;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BOVFUcW1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A86AE80E42;
	Tue,  1 Dec 2026 23:03:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fYvhJYuNnbxj; Tue,  1 Dec 2026 23:03:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ECB25810DC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796166235;
	b=s52P7s73ynHOpbiIN4m3BJ1GT9pgD6ThlZSNqTBHAKfRR0wvLkxpSU2iUXncOT5VeA9c
	 jWhI0HIyFaoCNUnqeHEl7aYISFMLo9kkCHo3b1BRGL3HonHmVQaArHYxve8DO/tSj1Aa5
	 BOU6ztob6lRHmX6myHtTHyv75c+NrZdjfehDLnu55vQOfS07dTwi1lkL9N/Ez+5v5qLNl
	 Tv/hwuWULvP9OchWHSC9+LIsE3hXYqoWcUnNbgGa4baZNUCikIKEQFuGruAqf+t/9mN7s
	 8Op9BaBHEMrkubvZwDegLK/nUJRodJGzQAg7c0CUoY8wvAOG4Bp49YoGLh3SJf/9iLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796166235;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vTatu4fDFTK2nNIKcRWWzxozQzHEbHqESp4PLMiv1fc=;
	b=gria1rwL0YKgIi9FQIpLl8XyQXqXuuTRYlSVNhmcPwWZ+St45PfLl+jLgvJs57eOez5s
	 Z3IB9jhb8J/85BE4XKk3p3T/xDqTZdXsK68wGHT26XBhX1TcwAu0ecRmzvfvqK5pILhAm
	 dtagSFWfPvcSAoEgFAR5FGEhd40v3fjtkWjokz4/SjVFXMOW6R9dEh3AVQI2oG5J2Ij1x
	 plvBB8WX0UOZDv1YMsZSiKqdQrrLbd2RWkCFl/ixRvycv6PUpWxHtfcUGTeQE54pcs6oB
	 AtHDVAWGtgNvu8U2Si28qF7gXfP4lu3D+MNnXG0am1bXg5o+zljbxe7wrHfUNnuW42w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796166235;
	bh=vTatu4fDFTK2nNIKcRWWzxozQzHEbHqESp4PLMiv1fc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LPQ3lc9Kjn6Xt1ed2pw/S9yQW2bBxw+a+OHiv6hxd5MxpObt1mQyIlB1b3yWfT+y+
	 gBnRwpWNV0or3qAd2AUwD4YBuBfwiH9tq/8IQ5bkuJD0S5Zc/qDxF1nEQ8M2Vmo1EU
	 aXteedbF6Mu1rBHsGucus+G/GM0Y/6pSdtFBIQt1iu/4YJCOaC4muREgZwu4mYujZN
	 d9hc7EA+KrRHL1srdOmtA0sCpulDm1mW4XYETErb1ZLVTMNNFpd2zomnkjpyC4hnnC
	 7tL9yWvz/mfleQcxO4IIUjaeOI9HIXBUg/u6oPJstL5mgl57cI/KQIL9wXqUS41LUW
	 KiC2qSc0Dt+oQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ECB25810DC;
	Tue,  1 Dec 2026 23:03:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 667502E4
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:03:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 582604018D
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:03:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rnwbEnlRPKkK for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 23:03:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8FF154008A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::30; helo=mail-oa1-x30.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=BOVFUcW1
Received: from mail-oa1-x30.google.com (mail-oa1-x30.google.com
 [IPv6:2001:4860:4864:20::30])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8FF154008A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:03:53 +0000 (UTC)
Received: by mail-oa1-x30.google.com with SMTP id
 586e51a60fabf-4bd734cf350so7181134fac.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 15:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796166232; x=1796771032;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vTatu4fDFTK2nNIKcRWWzxozQzHEbHqESp4PLMiv1fc=;
 b=BOVFUcW11BCOGOoklZ1m4WppsUOPlQPCg9rsXg7O0G72LIDJoMZws93Uwc2NcSbquC
 8vob+M+zDy2c1YltcRWUEYMUY39bIGQPS7ReGz8eKT/WC09V+FEgVndpHOD4BkbXvYGd
 0o43b2R0pM5EebUvP+xoKLoVrGlW1b/0HU/Vo6OwwhTsRRRzqyfQKnwzQkDtvBiqukPL
 R5F9ldRhU0lHo4wTcmWRLrAZQRjwky1nHeC7vxOkFIuwzS+VF6vlSrxSeYy40FlvPtWA
 pvilS5c8xQSL88jMXC8ZlBDaqdpuTak8q2+AnPrhOlMvWWTuhEvN7g83PVk649kGqrbC
 cIHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796166232; x=1796771032;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vTatu4fDFTK2nNIKcRWWzxozQzHEbHqESp4PLMiv1fc=;
 b=I2udhiizBnovP1/1mVpyVSafokWe2JF5NMzZmF3yyu8lUDEpZTSMsYPVYNsiB+sIDJ
 cclt636Q8UjKNms55EB1HYBomGucjo9zhILftEnybxmcHnq496KCjMPcHZ+uY0FC251J
 MUTYGZbOd1h9HzdvrfsOnav40wVTa6wzLP5sdpga1SymYZOEmGK+/PW4hPA+Nap9hYxl
 +l09AIi815mWOIHDa9MPWp+js/Nz2mqcIv1maP10ij1gOETQ7JmpNNpy/HRFBgXbtUZO
 owuLD45J+Ahg1X1OYRyi972Ta7rbMlBXqyZX8MU8bu1cVof+wVEhFhHQJN31rbgWf4Cr
 D4ag==
X-Gm-Message-State: APuU4Z/U2fk98I5jSY4th4dV8E61oq3uS3pARRpW1qlfPGr+W7618OVO
 1FQ1gzZJ3AvYgWNwIkkhcMaaSoZ8YcC0RrG8NPmB1WdhOKJt/Ku6lKn5cgMVc7E50vM=
X-Gm-Gg: AZFdTZd6sTRPzdMmoGl/5lzVtmrldFY55CFOiw+tnzGJ2O+e9wW7AKhCe+W8nhViakc
 m6Nt6ty2Jom6P5JvLda6dh/gLsZfEX9HEfEpUX7yGpX5tmyUIA8EMHmsQzd6TAg0cd5u6AS7ff/
 xIfd6kz7IOkOcQBjhngDmKqCAo0YpzD6skLjFVy55xL/YrlNK7PZqV5ClVhlKO27eIFKLSMtauE
 fMD92Q+7v7qPZaZlagjRiz9c3dFv+29rIdzTvfxg1eBzGlBrNk8Z3ZeXc0zVFdKcL/T0Mf3xoX2
 3HrIcICzAs6s9IqvfflpLmWcPA70B555TE4iqFea5pYw56XgswW9dV/jPF0+J0R4Pbi3QJgwi+4
 JDTlcJDCFxf6/7S75XYzZ+t7+XIRgiW5UdEJqf1dYhOSt9A3wEZO8ynSFBtdnP5BNqcXrgVRg2w
 mopFySV5/s3JKnr6r+lbe3hWorNNJR6pIoAMeph7Uqe68nJ0fNYjbGquuq/ZHezWwzF9OVXzqTT
 1iMy/vKTgNNIO50yAR3pVkymQ/nZxIoD+HRhI1WP1mWL9eU8fGUVNNKFlNKxWh8YbX87Mlu9swC
 e70mEkOV4yNyU9bMCnamO78CO8Gb3Wnw
X-Received: by 2002:a05:6870:ed91:b0:4a2:4c6c:c9bc with SMTP id
 586e51a60fabf-4bc82991988mr35596261fac.19.1796166231960; 
 Tue, 01 Dec 2026 15:03:51 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:7f4f:87d:32a2:1768])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bcf0794755sm32676008fac.10.2026.12.01.15.03.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 15:03:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 5/9] board: sophgo: milkv_duo: add SPL support
From: David Lechner <dlechner@baylibre.com>
To: Hiago De Franco <hfranco@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Tom Rini <trini@konsulko.com>, Leo Liang <leo.liang@sifive.com>, 
 Tim Ouyang <tim609@andestech.com>, 
 Kongyang Liu <seashell11234455@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Zhuxu Ran <zhuxu_ran@zohomail.com>, 
 Andrei Lalaev <andrey.lalaev@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Paulo_Gon=C3=A7alves?= <jpaulo.silvagoncalves@gmail.com>
In-Reply-To: <20261201-milkv-duo-spl-v2-5-23f9131f7b73@baylibre.com>
References: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
 <20261201-milkv-duo-spl-v2-5-23f9131f7b73@baylibre.com>
Date: Tue, 01 Dec 2026 17:03:16 -0600
Message-Id: <179616619686.3054856.14558256295206308803.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3774; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=zvH+tZpBbd4H2yh2he2LeqDr7F4gWKboYPLk6zFmpZo=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrD1JI49BhpAoWWq/3hP/M4K01TTl+KKrpVnfXF
 fkQQ7/uObaJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaw9SSBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/ATyoH/R4LW88V2E3KIakPJg8qbuwfUTYbhVIzIkV8pCN
 xpkHDBoZE2EI8WtanpvnFtNmSRBI9GpYohYtmAKfcnHyj1YHpPgvIHS3HWK5LYG7KMx15lB+ZZc
 eI0lHatEvefiByO54Hlhs1qPTOqDFWBRtdR61iVJCfvcVmO9Jb6zLQFELR9FEa/jp+ORoj5+vDV
 EeVZKDp/jQn8yI6sb2LTCMqzMut/W6HFS59Ubha14MkSbMLS0p4y0B7mb8Jdlm0h3/9qABoIOWx
 MON2W56vZvM2J2cNowozpo2E355bsrEm340QcQ6qm6O0a46s/2F2H8UCP2zLCZh0jS4MBiHmfZE
 B5m4=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Wire up SPL for the Milk-V Duo so it no longer depends on the vendor
> FSBL.
> 
> The SPL uses the BootROM ROMAPI to load the FIT image with OpenSBI,
> U-Boot and the device tree, from offset 0x40000 of fip.bin.
> 
> The BootROM loads the SPL into the 100 KiB VC SRAM at 0x3bc00000 and
> jumps past the 32-byte BL2 header, so SPL_TEXT_BASE is 0x3bc00020.
> SPL_MAX_SIZE (0x13fe0) is exactly SPL_BSS_START_ADDR (0x3bc14000) minus
> SPL_TEXT_BASE, so the SPL image cannot grow into its own BSS.
> SPL_BSS_MAX_SIZE (0x1000) caps that 4 KiB BSS, ending at 0x3bc15000, and
> SPL_STACK (0x3bc19000) is the end of the SRAM, leaving 16 KiB below it
> for the stack, the pre-relocation malloc_f pool (SPL_SYS_MALLOC_F_LEN, 8
> KiB) and the global data, as the generic SPL board_init_f flow expects.
> 
> In DRAM, SPL_OPENSBI_LOAD_ADDR (0x80000000) is the base of RAM: the
> fixed link address OpenSBI's "generic" platform uses for fw_dynamic, and
> the load address given to it in the FIT. SPL_CUSTOM_SYS_MALLOC_ADDR
> (0x81000000) moves the SPL heap into DRAM once it is up, 16 MiB in,
> clear of SYS_LOAD_ADDR (0x80080000), U-Boot's default load address, and
> of TEXT_BASE (0x80200000).
> 
> SPL_SMP is disabled, as only one hart is brought up. The UART clock is
> provided through CFG_SYS_NS16550_CLK, since the 8250 devicetree binding
> does not allow clocks and clock-frequency to coexist, and the default
> OpenSBI scratch options are kept so that the boot banner stays disabled.
> 
> Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
> ---
>  arch/riscv/dts/cv1800b-milkv-duo-u-boot.dtsi  | 85 +++++++++++++++++++++++++++
>  arch/riscv/include/asm/arch-cv1800b/rom_api.h | 36 ++++++++++++
>  board/sophgo/milkv_duo/Kconfig                |  5 ++
>  board/sophgo/milkv_duo/MAINTAINERS            |  2 +
>  board/sophgo/milkv_duo/Makefile               |  1 +
>  board/sophgo/milkv_duo/spl.c                  | 75 +++++++++++++++++++++++
>  configs/milkv_duo_defconfig                   | 17 ++++++
>  include/configs/milkv_duo.h                   |  2 +
>  8 files changed, 223 insertions(+)
>
> diff --git a/arch/riscv/dts/cv1800b-milkv-duo-u-boot.dtsi b/arch/riscv/dts/cv1800b-milkv-duo-u-boot.dtsi
> index 3a1d01e8940..a9d45a476f8 100644
> --- a/arch/riscv/dts/cv1800b-milkv-duo-u-boot.dtsi
> +++ b/arch/riscv/dts/cv1800b-milkv-duo-u-boot.dtsi
> @@ -5,6 +5,73 @@
>   * Copyright (C) 2026 Zhuxu Ran <zhuxu_ran@zohomail.com>
>   */
>  
> +#include <config.h>
> +
> +/ {
> +	binman {
> +		filename = "fip.bin";
> +
> +		sophgo-cv18xx-fip {
> +			u-boot-spl {
> +			};
> +		};
> +
> +		fit {
> +			/* Keep in sync with CV18XX_ITB_OFFSET in spl.c */
> +			offset = <0x40000>;
> +			description = "OpenSBI and S-mode U-Boot";
> +			#address-cells = <2>;
> +			fit,fdt-list = "of-list";
> +

...

> diff --git a/board/sophgo/milkv_duo/spl.c b/board/sophgo/milkv_duo/spl.c
> new file mode 100644
> index 00000000000..2423c5d41d6
> --- /dev/null
> +++ b/board/sophgo/milkv_duo/spl.c
> @@ -0,0 +1,75 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright (c) 2026, Hiago De Franco <hfranco@baylibre.com>
> + */
> +
> +#include <asm/arch/rom_api.h>
> +#include <asm/system.h>
> +#include <dm.h>
> +#include <hang.h>
> +#include <spl.h>
> +#include <spl_load.h>
> +#include <vsprintf.h>
> +
> +/*
> + * Offset of the FIT image in fip.bin, keep in sync with the fit node in
> + * cv1800b-milkv-duo-u-boot.dtsi
> + */
> +#define CV18XX_ITB_OFFSET		0x40000

We could use binman symbols to read this from the FIT description rather than
writing 0x40000 in two places. Then we don't have to depend on comments to keep
them in sync.

-- 
David Lechner <dlechner@baylibre.com>
