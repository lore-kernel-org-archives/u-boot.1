Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D67606A335
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 06:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LAdE/PB2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYr3x+Lf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 40C4440433;
	Wed, 30 Dec 2026 06:28:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9L5pGjXTFKlO; Wed, 30 Dec 2026 06:28:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 48F5640357
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798612130;
	b=f24hd6Jn3u97R1zYTpHy+dQ6v756cujgNhXpDe1dvWp7DBL1jzQnNEVGNF7MS/Grojzy
	 OT9pirb78P+RxpQQjuoqCUK4RSZgTjOiXOLTpMm3U3hw62rGvil/jKvRXWTx7cuXMI821
	 KSTl0zdQiwzBitPwx/585Klix1I4nyysbEKFh+Rr7skMeO9FQD6DPzmQjebDSJoVTPpZw
	 9R2PEELR3rq8C8qbZAdDW7SK1Tch+3GgE0odyhbI+O7C9yjSP5xXMVQejpmqkwVZZWEG3
	 8SAGOkBiGkPv3LvejugWq0K7ZNRoYF3/4yma/ICdQwPri+cq2UFFLX0eHBFEUHUbv6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798612130;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Je2L2CNehBwoSmpWfhAaPhraLQ/s/CyhqLyINf9G6+Y=;
	b=hRmSB8m0GLmL+LDCKu/kr3dkU8y83H0bxFQ157ryn3Nea+789MRzWPefp3vzkVvued0m
	 OLBibG3IetErdWOH/gRY7GIvVdL3MmT1Fcf7LyQkLUjnEQQ6ze6TY3E7qCqcfnw/2ucg2
	 QbbLuCqV4kiE8k4AQSSMtggup/4iaIZAbpjdwD3vPfB0Up9TfFT8Q+Sj5po0HQS7J5raL
	 N5B65EfeR94z/7ODpHtbeWpwfG4imbfJhNGQOlCn5wBVzkjQ9p5/MZaRkIDYRDVrXJyAt
	 H+O6Eal5HxxFqyLLpqvLpvcXc7ZCYYPHRyME+aKQIV5emMu6pOonbJ0Qrd7tNBp7Gpw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYr3x+Lf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798612130;
	bh=Je2L2CNehBwoSmpWfhAaPhraLQ/s/CyhqLyINf9G6+Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LAdE/PB2sykxZglzZ1QGU1cuBFNxNmG+YaTcWefnGlgIdPwQlUE3w+3WRZLrkvOw1
	 9kLRW8obYY6miQtCTYhJv3hMg8M/kG3NSUKIj5UAD0rz0PIBmcpTW4Xk+xCqb9KUpS
	 vwqvGJ8pIgaLSWjtpKZiWaRENn4JhWcqiLY5QUWMblfqedS/k77Q20MW8flXz5rsLl
	 CsmdjPKE19xAegcUb8rB6aC+nuROzKQRbz34b/NAeNahezBBdmD+cCrUSbwECOeWv1
	 oBDjfWiy+ml5UUUEUUOi156mh8hgH/Bl1Fmve3UTQGBliOaxaZYUr8M2Ek8U2sfAEi
	 yUiGJdJdQrvLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 48F5640357;
	Wed, 30 Dec 2026 06:28:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7A04AD7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 06:28:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5FAE240340
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 06:28:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xWdxVpvkPNZA for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 06:28:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6275C403BD
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=IYr3x+Lf
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6275C403BD
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 06:28:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D37AF4049E;
 Wed, 30 Dec 2026 06:28:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F78D1F000DB;
 Wed, 30 Dec 2026 06:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612125;
 bh=Je2L2CNehBwoSmpWfhAaPhraLQ/s/CyhqLyINf9G6+Y=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=IYr3x+LfT4Gx129x3AagFZxXH+isNIzHOCK8jB5NtX/IOoIC2QxJQUTsDfeXv62h0
 VcvwIa2mRNgISgRp/FvQjXY5dVCay0Df8Vtj/AAzrpGZj5YhOMJ+zYnRjFO8Wo7fbn
 6webIlIWpnATzdV8qtg5msScTc4uRZpDUA1+TWsl6HkVPlnKh9bo2/ET1lY4Sj5qr0
 PoAbiFT69KvTmTC0w/8oP35eGxD7UldK9ItJILlobcXFMRMpGMz7Tjb0qo7cjdLFwX
 jGwZkqqCXlH74mnG1aqio9XjTLodFhiUZhWY035clEdTWA8Dh5bvNtPNYW3SWQHXCU
 vUORVtLqOymKw==
Date: Wed, 30 Dec 2026 06:28:43 +0000
From: Yixun Lan <dlan@kernel.org>
To: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
Cc: Eric Chung <eric.chung@riscstar.com>, E Shattow <e@freeshell.de>,
 Tom Rini <trini@konsulko.com>, Leo Liang <leo.liang@sifive.com>,
 Tim Ouyang <tim609@andestech.com>, Yao Zi <me@ziyao.cc>,
 Guodong Xu <guodong.xu@linux.dev>,
 Raymond Mao <raymond.mao@riscstar.com>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v2] spacemit: k1: add Milk-V Jupiter
Message-ID: <20261230062843-GKD22052@kernel.org>
References: <20261226043802.525206-1-alan.tseng.cs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261226043802.525206-1-alan.tseng.cs@gmail.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12:38 Sat 26 Dec     , Hung-Chun Tseng wrote:
> The SPL already maps the Milk-V Jupiter EEPROM product name
> "k1-x_milkv-jupiter" to "spacemit/k1-milkv-jupiter", and the upstream
> device tree for the board is in dts/upstream, but the board is not in
> CONFIG_OF_LIST. board_fit_config_name_match() therefore finds no
> configuration for it and U-Boot proper starts with the default
> (Banana Pi BPI-F3) device tree.
> 
> Add a u-boot.dtsi for the board and list it in CONFIG_OF_LIST. The
> board is close to the BPI-F3: the EEPROM is at 0x50 on i2c2 and the P1
> PMIC at 0x41 on i2c8, with the same buck1/buck3/aldo1 rails, so the
> dtsi follows k1-bananapi-f3-u-boot.dtsi. Like the MusePi Pro, the
> Jupiter has an SPI NOR flash on the QSPI controller, so mark it
> bootph-pre-ram as well.
> 
> Signed-off-by: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
> ---
> Changes in v2:
> - Rebase on next.
> - Drop the "vdd_1v8_mmc" regulator-name from aldo1 and update the
>   comment, following commit e07305ad2636 ("spacemit: k1: do not force
>   the SD I/O rail to 1.8 V in SPL").
> - Tested on hardware; v1 was compile-tested only.
> 
> v1: https://lore.kernel.org/u-boot/20261012151530.1564771-1-alan.tseng.cs@gmail.com/
> 
> E Shattow asked for the bootph-pre-ram nodes to go to Linux first. I
> have not sent that series yet. Yixun suggested targeting Jupiter support
> at next now, so this v2 still carries the nodes in the u-boot.dtsi, as
> the BPI-F3 and MusePi Pro do. Once they are accepted in Linux, they can
> be dropped from here.
> 
> Tested on a 4 GiB Milk-V Jupiter (K1), with the signed SPL and
> u-boot.itb booted from an SD card:
> 
>   U-Boot SPL 2027.01-rc5-g6573287b2592 (Dec 26 2026 - 12:22:19 +0800)
>   Get board name:k1-x_milkv-jupiter
>   vdd_core, value:900000
>   vdd_1v8, value:1800000
>   DDR firmware: [0xc081f5c0]:0xf0227179, size:0x8d98
>   DDR is ready
>   Trying to boot from MMC2
>   ...
>   DRAM:  4 GiB
>   => fdt addr ${fdtcontroladdr}; fdt print / model
>   Working FDT set to 7ef1cd10
>   model = "Milk-V Jupiter (K1)"
> 
> Loading the SPL over USB fastboot, and booting from eMMC or SPI NOR,
> were not tested.
> 
>  arch/riscv/dts/k1-milkv-jupiter-u-boot.dtsi | 132 ++++++++++++++++++++
>  configs/spacemit_k1_defconfig               |   2 +-
>  2 files changed, 133 insertions(+), 1 deletion(-)
>  create mode 100644 arch/riscv/dts/k1-milkv-jupiter-u-boot.dtsi
> 
> diff --git a/arch/riscv/dts/k1-milkv-jupiter-u-boot.dtsi b/arch/riscv/dts/k1-milkv-jupiter-u-boot.dtsi
> new file mode 100644
> index 00000000000..69ddf006e59
> --- /dev/null
> +++ b/arch/riscv/dts/k1-milkv-jupiter-u-boot.dtsi
> @@ -0,0 +1,132 @@
> +// SPDX-License-Identifier: GPL-2.0+ OR MIT
> +/*
> + * Copyright (C) 2026 RISCstar Ltd.
> + * Copyright (C) 2026 Hung-Chun Tseng <alan.tseng.cs@gmail.com>
> + *
..
> + * Based on k1-bananapi-f3-u-boot.dtsi.
I'll simply drop above comment, it's quite normal that
people copy files around, leave it here only cause confusion
once become to diverge, besides you already mentioned in commit
message which is enough..

For this patch, with

Reviewed-by: Yixun Lan <dlan@kernel.org>
 

-- 
Yixun Lan (dlan)
