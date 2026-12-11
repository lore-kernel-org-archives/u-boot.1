Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EEA606A335
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 00:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qKxOqPNR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUfaw6o2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1CE56066C;
	Fri, 11 Dec 2026 00:59:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lLm6GWFfaUjg; Fri, 11 Dec 2026 00:59:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D8671605E7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796950778;
	b=PDC+4ZyJpKymvusuD5jE8nIu5mDajNvlYcowZGmdKEMC2payI5Ra6DujIbei/jxqc/4Q
	 Z5TxfsztpkQlk5dVISaW7EvWtl/dBRCKxY9eihKAd4f8EQMpOmyqctEt0GH+hCTjKm2q6
	 W8CgBIz+jotprpIaTmGrgQ+AjWsDOZOJDCceUre8bSN2NXbHlWIHFoSJKaPFFDPvn6PaC
	 IBh7RAAllkNGRc7A2x5RDKbMKh4C9dcRURE2IG5UujpxkzdXiVQhF4NZNXWm0TtAxgajv
	 7QxhnrHBWzfBCSns4CUHoQJLeF1JVWWlQgIYrCXOJBv159fOYwmg/ZggWErJU9UfqfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796950778;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GMnQ+QOW2K22YQxPfCGdVP4N7nrmIPtZXGR1dB3ePFU=;
	b=rK3lqrazoTuE+8Vd/MdQJzz76mrQQyn9VDO7ukYRzkaMFxXfwdVSoBGwASX4wWkvsDk0
	 t0Npyuy3VA7pPo7fFB+KYROkLBJSHnDX+IMfu8znuuNTNA0BdysFRVHn7E5QsOSgYctKq
	 9dsJzEQ+/DYEomc+Y8oVJM1miXlrpv9lGIIh/u9E+d4HUFtSBFbEkcHjP9DsfipG9mQhR
	 zAeb6furtOzWiBp6c3SE42QvtOg70q3J0YTID6GQ6l0F9PoQYZsIZ3V/O/K+WrgSWBomK
	 P2gAfyaU5PAbmG4VuGy0xZwBkMBO9G7SATKBnwi54vI/NFQDsdPbz1E9ncAAlz+UAIA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796950778;
	bh=GMnQ+QOW2K22YQxPfCGdVP4N7nrmIPtZXGR1dB3ePFU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qKxOqPNReajQJf773ubLlwEOCN3RyOaQrw392noUZTXnspmXCSpki1ooq9vVrfLXX
	 WKPYobYSz2KBsXQlOdQTYpaBh3kpqIvA1+BTSQxzPVKj8KOJ36kXE9QG4EpdMIhTlf
	 AazLwLtz4rtxPHXoScuBg+//DEcRnSnqvju8iDSimvdV5cbpkOfhcw6dMGAtYxfezE
	 W1JcNOOxPlgPGGJDKzYlCYIIAnxeth1Hc/3GzppdLZ8K7xyEER+r79rQcGMptUAaRs
	 6HdEnQaLieChJKz/EGg7bSIAd5yFXo+aE1GjaSTqUIVP/xWPt+RWC+0dIH7HExNRgp
	 GOyxhtS48Wcrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D8671605E7;
	Fri, 11 Dec 2026 00:59:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 00549D3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 00:59:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E5E9440149
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 00:59:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hFEo0nAnJWDO for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 00:59:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E6D6840074
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=YUfaw6o2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E6D6840074
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 00:59:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D615760F66;
 Fri, 11 Dec 2026 00:59:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F5BA1F0092B;
 Fri, 11 Dec 2026 00:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796950773;
 bh=GMnQ+QOW2K22YQxPfCGdVP4N7nrmIPtZXGR1dB3ePFU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=YUfaw6o2tT58HrdRQJCc1Pn8Jf9LdheTF0wIP49ed84JbHFesckNjQPZSoBdcJ9hS
 WZTSSdrcNjZV//PVowpKcz1YXwiG0SF7CFyUbDq6hLHUlD+PJPSXAOKY7h6pgftmZ4
 1uskDgu6DXxq+TqzR9A1X0j4G5aElAaJqFDgYnIIMcp3W33ovW2nbdVOBLajsGAetS
 pBXQTAhM/0S4hKakvfRkwFfkN+9UsRc56biVG/qFfxFOGAYiBPZpJyiZXyj14CMNSC
 mH9FFVg117V5BE8Zf+u2CCIJty+bciFiBeZgLElgcPhAU7rw8AEkFMw06O1M0UpewO
 m8qCySYPVYrWA==
Date: Fri, 11 Dec 2026 00:59:31 +0000
From: Yixun Lan <dlan@kernel.org>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 u-boot-spacemit@groups.io, Tom Rini <trini@konsulko.com>,
 Guillaume La Roque <glaroque@baylibre.com>, Bin Liu <b-liu@ti.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 E Shattow <e@freeshell.de>, Eric Chung <eric.chung@riscstar.com>
Subject: Re: [PATCH v3 0/5] riscv: spacemit: k3: Add SPL LPDDR5 initialization
Message-ID: <20261211005931-GKE92780@kernel.org>
References: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Junhui,

On 19:31 Thu 10 Dec     , Junhui Liu wrote:
> Add initial SPL support for LPDDR5 initialization on the SpacemiT K3
> SoC.
> 
> The DDR driver follows the vendor initialization sequence, selects a
> memory profile using the DDR part number read from the board's EEPROM,
> and configures both DDR controllers and PHYs to perform LPDDR5 training.
> 
> Loading the next boot stage is not implemented yet. SPL currently
> returns BOOT_DEVICE_NONE and stops with "Unsupported Boot Device!"
I think above is obsolete, as we do implement SPL support now..

> after successful DRAM initialization. No LPDDR4X boards are currently
> available for testing, so LPDDR4X support will be added in a separate
> series in the future.
> 
> Tested on 8 GiB and 16 GiB Pico-ITX boards and an 8 GiB COM260 board by
> entering BootROM USB download mode and running:
> 
>   fastboot stage spl/u-boot-spl-mkimage.bin && fastboot continue
> 
> This series depends on:
> [PATCH v3 05/13] pinctrl: spacemit: Add SPL support for K1/K3 pinctrl driver
> https://lore.kernel.org/u-boot/20261127103030.4647-6-linux.amoon@gmail.com/
> 
> ---
> Changes in v3:
> - Allow DDR profile fallback when reading the part number from EEPROM
>   fails.
> - Collect tags.
> - Link to v2: https://patch.msgid.link/20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech
> 
> Changes in v2:
> - Fall back to MT62F1G32D2DS for missing or unsupported part numbers
>   in the DDR driver.
> - Replace manual I2C pinmux setup with the SPL pinctrl driver.
> - Rename the DDR controller node to memory-controller@cb000000.
> - Revise commit messages.
> - Link to v1: https://patch.msgid.link/20261106-k3-ddr-v1-0-1e60e1d78020@pigmoral.tech
> 
> ---
> Junhui Liu (5):
>       ram: spacemit: Add DDR driver for K3 SoC
>       riscv: spacemit: k3: Add SPL initialization support
>       riscv: dts: spacemit: k3: Add SPL device and image descriptions
>       configs: spacemit: k3: Enable SPL support
>       doc: spacemit: k3: Add SPL build instructions
> 
As all subsequent patches depend on this series, I would take it

Reviewed-by: Yixun Lan <dlan@kernel.org>

>  arch/riscv/cpu/k3/Kconfig                      |    6 +-
>  arch/riscv/cpu/k3/Makefile                     |    1 +
>  arch/riscv/cpu/k3/spl.c                        |   52 +
>  arch/riscv/dts/spacemit-k3-binman.dtsi         |   24 +
>  arch/riscv/dts/spacemit-k3-u-boot.dtsi         |   66 +
>  arch/riscv/include/asm/arch-k3/csr.h           |   20 +
>  arch/riscv/include/asm/arch-k3/spl.h           |   11 +
>  board/spacemit/k3/Makefile                     |    5 +
>  board/spacemit/k3/spl.c                        |  100 ++
>  configs/spacemit_k3_defconfig                  |   25 +-
>  doc/board/spacemit/spacemit-pico-itx.rst       |   12 +-
>  drivers/ram/Kconfig                            |    1 +
>  drivers/ram/Makefile                           |    1 +
>  drivers/ram/spacemit/Kconfig                   |    6 +
>  drivers/ram/spacemit/Makefile                  |    3 +
>  drivers/ram/spacemit/k3/Makefile               |    9 +
>  drivers/ram/spacemit/k3/k3_ddr.c               |  125 ++
>  drivers/ram/spacemit/k3/k3_ddr.h               |  169 +++
>  drivers/ram/spacemit/k3/k3_ddr_ctrl.c          |   73 ++
>  drivers/ram/spacemit/k3/k3_ddr_lpddr5.c        |  538 ++++++++
>  drivers/ram/spacemit/k3/k3_ddr_lpddr5_tables.c | 1668 ++++++++++++++++++++++++
>  drivers/ram/spacemit/k3/k3_ddr_phy.c           |  149 +++
>  drivers/ram/spacemit/k3/k3_ddr_profile.c       |   57 +
>  include/configs/spacemit-k3.h                  |    3 +
>  include/soc/spacemit/k3-ddr.h                  |   13 +
>  25 files changed, 3131 insertions(+), 6 deletions(-)

-- 
Yixun Lan (dlan)
