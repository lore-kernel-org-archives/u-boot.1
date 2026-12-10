Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCE5606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 15:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rQ8tZBv8;
	dkim=pass (2048-bit key, unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=T4Cr5r7g
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8F68640C2E;
	Thu, 10 Dec 2026 15:31:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lSBdvBm9mKdH; Thu, 10 Dec 2026 15:31:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 957F140B9F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916676;
	b=iTRBlqQyAwtcB2EMJOR/UbYlcEgSH32NdJqQYyGnojspum6I1ugTq+ufmzinu6Ltcgbt
	 bo3FrB17NgjcnAvSZeuy/zHNQr5cB1NghYbBzhbSEP2C7Qwb3vcRM2UBY/8FmLW3vtBQ9
	 Fes1bjwmA3jFAafRDruSqttydcbNfnwNMr0oRyupLLZsmHJ6I3Np2IwXw6tEtdMeEJkaE
	 N+WngNd1dR/JsULlealjNA9YKVearT9mr+axlEB+3ub7eZM9Fmc7X2puzzQ9/0uvHOmx9
	 Y/GAqEX2vIt+ftwvibyMcRKvvRXBV6qnujdwiiS3Y5BuWRtCDPGjgxPX0h4Zqtydk6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916676;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jaZX4HIKBNKA+g6wHt/2GBiBJaqIRARG3QHO+cR4N6s=;
	b=FtOxPpMHZZirTnJXZUnV/i32Q2eNEB7HNALSi0kHts456C4tG39cqLJYsPhHfzOaUdnn
	 yPkfMZGRIKmy2DCR2DK7QzBWMVG+dNf7NvZ7v8orLAT0Ssv5f7xMNTTCbSkYrZsfpmHvi
	 E8KQJlMlMzBtNlcPLcrb8ngk9j1Edjt4bp/LLRonk+vKYZxe5shHvrUG805Q9AIBtuH7j
	 EfhZzkatmMXbOCZPz01nFL5PJCqZKDO6nkPNzBSzfXLdPsFoxaI7hCk0siMOnAwDLjZWr
	 OSwaFEo0/RmVrLdVh7k53F8v7NJRagT0PlrJ/py3s7O9NANqx73vlxcMxiS7p3sEFuw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796916676;
	bh=jaZX4HIKBNKA+g6wHt/2GBiBJaqIRARG3QHO+cR4N6s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rQ8tZBv88TDhPFg0AL5t1lFPu21f49z3eDBQlXalMXaJrbcTi+WdYQEAWmEO+JmIB
	 TuLMaJWPhZiBe0CDpJcyCe0+VFm0p5vU/qAxTdmgyYBQcqOZ1EeE/oPdX3qbIgvwm6
	 Ysq8fw1PS2HaPtBmpxdD23PRj81RORMI8wjN8Y12jZiR0gmMLORPgrcNVS09CEw4kb
	 Z/Bhe725X2i/Jb/e7r38n+bbs5kAoPGqSdHQcNwWT9WEU6af/Y71eQR5ruYBNBltlk
	 /+7CyiHhmlF4dnhfHaVS7Thl3QZLVRKAeCofQEHJuJnW32a+xPLFddc70dn8TzGOm+
	 tch/IPBsNoxdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 957F140B9F;
	Thu, 10 Dec 2026 15:31:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B2FF436A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:31:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A4F0660A58
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:31:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V6dXmoFAHNDb for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 15:31:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4CEF1608B7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::112a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112a; helo=mail-yw1-x112a.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=T4Cr5r7g
Received: from mail-yw1-x112a.google.com (mail-yw1-x112a.google.com
 [IPv6:2607:f8b0:4864:20::112a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4CEF1608B7
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:31:11 +0000 (UTC)
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so14715897b3.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796916670; x=1797521470;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jaZX4HIKBNKA+g6wHt/2GBiBJaqIRARG3QHO+cR4N6s=;
 b=T4Cr5r7glVR/nQsMY3sllUFlR6iGdKMrFqRFFg5xb89kZCkYiSPOg+cD2vfxbo91tE
 mLzkZKz62Xjlfh7zvcNFL8hBdQEwrVNU6tq3//eW0Hwh5tmvgOniXc9OC/eMEnK0mKYC
 VsxO4+EKqUAScxvaiG+/3BOBpV55zygx2gtLDLK95cEbI4PpO4NgC8HNsKI1d9pb99sE
 fiL9JYKkT/wWkggvmb4gWPpczyhUw5rnhp+iH1bNpF9BnQtFc3wZuABxc8S65LV8Q97z
 h5LDaZuwjJX5Pg1w0X9k8RxudR4zMAt+OVnD8alXZZ8kdyt2DLHgRHTdTdGyyCOnagZ2
 CiQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796916670; x=1797521470;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jaZX4HIKBNKA+g6wHt/2GBiBJaqIRARG3QHO+cR4N6s=;
 b=PQpOac7TO6Owz96oqEFrg7FEClnOvk46a6aGxLc3vydFDekvlgkOcYzxHKM4hMj+4L
 WiTY0vhSCX4sThdduHns5YvsNxiAsb9Y8gdawyARLc0j90RzzHJf9Oaqx1/mxfdn55XN
 HnrpOb4i03+sUmf0Ki9OelZKbWgTwlNIBNqZ/S1cCUO8DcEy6HDwfsmR4Pw6Jsz+FJPH
 zoeHPmT9XkZKFemaj0yD6e6hRavWYWAuMzO8FrBJspCfUctIHd3SkRywpi9cBmmwJjF9
 Ar3QUu5Zg2qETMaeWLLkXciON1SsvAfcV129+EiCfZHS+sp7Y5nD5/I9TDMvq4T3LBle
 vFCQ==
X-Gm-Message-State: APuU4Z/6jNb8Nmw88MSI3MdGjcQlTmh/8hSXCQk9ohcRyK/PAyEA3pqZ
 S/J4y26NIwFqf47PE9SeSu3/xof1HYryx2Hz2YdWbw4cikXf3IlF3Smu1JHoXsu6C+c=
X-Gm-Gg: AZFdTZd1k62pVt42OcIT/s+YLWC8sP4UOp64m2gEIi/ixcC7jlqefLwelPGxE7BK9vA
 /izYq4z41M6FO/zfi4VpxS+cKTwwF52i4lNOJ28/FAGPffhCOOUGTXRDRAh4DDgoifpGXYWFMWX
 EfSm25hz/kE0a+rXvmvR9QL56Vg7gUWUepr40MgyTROVksBfifOynxSjghcFEogrRnhhlnb4Qqw
 9C95LHAC1wPDtncLgojLWgX3SFeIlhPUMsk39PI3NUTRtDbiGzrLBqCnp7hGlZ4Z1bsgWN70JBE
 xXh3riJ3Q9W8YccQlwK2OsDpVfCoVp3IkJis4JIT9/inLLAXvgnG8Y1My76GHRafOMjZ+VEReM2
 CSRUt8CYjMdXHA48ihxvOrZACwsoGwBaGC0RU/mRGOMZ5PaQth0bCw5miCrhHWuimg/p/HOVY4C
 u+hCCrPrG2/QIArp84Zs5MVrCzrxPYI4lqqE/PRIHYzR5VNFp1daKJaQj9ZR3QN4Qswvh+EwQyV
 ISeRhywkNRJ4bAYf0KzTOEd57VLJylv7T1kP8TOsc8oNLlC1JZRy9BVaAyfuxMb5iD5p63M8Hyr
 WZEiayUUCQjBpe3wpMhaQHj40HcaLL5vBkXm8pr/gWCDvdQ++GS6NY5fpohVKnzX7ukgvQ==
X-Received: by 2002:a05:690c:102:b0:873:5c6b:a321 with SMTP id
 00721157ae682-8b748633ademr14218707b3.27.1796916670526; 
 Thu, 10 Dec 2026 07:31:10 -0800 (PST)
Received: from toolbox ([12.55.13.134]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b73664d393sm25236877b3.15.2026.12.10.07.31.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:31:10 -0800 (PST)
Date: Thu, 10 Dec 2026 09:30:58 -0600
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io,
 Tom Rini <trini@konsulko.com>, 
 Yixun Lan <dlan@kernel.org>, Guillaume La Roque <glaroque@baylibre.com>, 
 Bin Liu <b-liu@ti.com>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, E Shattow <e@freeshell.de>,
 Eric Chung <eric.chung@riscstar.com>
Subject: Re: [PATCH v3 0/5] riscv: spacemit: k3: Add SPL LPDDR5 initialization
Message-ID: <chts3e3vkvncfim5u2aiktw7l4xrw2wm2ckllysf2wmlrkb7jl@pecev2bponvg>
References: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 07:31:03PM +0800, Junhui Liu wrote:
> Add initial SPL support for LPDDR5 initialization on the SpacemiT K3
> SoC.
> 
> The DDR driver follows the vendor initialization sequence, selects a
> memory profile using the DDR part number read from the board's EEPROM,
> and configures both DDR controllers and PHYs to perform LPDDR5 training.
> 
> Loading the next boot stage is not implemented yet. SPL currently
> returns BOOT_DEVICE_NONE and stops with "Unsupported Boot Device!"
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
> ---
> base-commit: d1caced3a435607435cb7969e34499051a4ac1e6
> change-id: 20261104-k3-ddr-85685cac0f02
> prerequisite-patch-id: 1061b02f0509e338963de61819acd8ee6476ae78

For the series

Reviewed-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

> 
> Best regards,
> --  
> Junhui Liu <junhui.liu@pigmoral.tech>
> 
