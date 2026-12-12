Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BCD606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 09:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZtlKn1fH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVY6M089
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2B51B81EB4;
	Sat, 12 Dec 2026 09:25:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HduTCZhyVn1q; Sat, 12 Dec 2026 09:25:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 31B7C81EAD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797067555;
	b=OxjkM0n37s208Th9sKYD6pCzSRr3ooiHU5la9u7JV96f3si8R9Rd/zaZlruO2BfJYK66
	 zT5Arabhe+2PVQRpBMeCDYJf3nnNnBpJBCD2ov/Ip9vJhQJWQg/ON5MxLv3ZceTsOeeho
	 nVgIAX7ep0N2CTAKj+s5qmohxBRf1qG7PptLsn/n+KXkcJgTFGegt9ZBYrdZDNd6P31U0
	 6g7pdYMhD1onzZJvsxMEwIgklpb0wWtAMPiBn86uzcJAaGjveMNvqIVQ1MBrNOMPVZn+Q
	 fIMdoo+KYUxEUdw8aRB7TO6ZWWhzM+mW19fQ47WEiapYhlL9+Arcfhu6oCJUNgSRmmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067555;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nSlp/Uy5Fs0QGoNaxwBqHsPrvoGdk/d7/qFAlIb/Uwg=;
	b=WXh3osQQlYX3by/EhsCvRQeEOkUUI/plhQbeEpNk16GnlCXarTx2dcD8Zu+m/TvPMZJT
	 v0sZo61T0chLFZtoso3aapmKCcgNXMtWAEMePFvQMNlAc4zJ+zNRw1GTZ84X6B6Cz5vfB
	 uwjumvl9VENaT2shTWr+nALi7FDKB+7f9acIuboqQFJ7L15g7LbaZZyIGG5k/+dvYZPTK
	 NWM98qldLhvHlXTWzmpc32H1aD/FZsxN0OjPZPbZPZjkTwbfYWctDY7idLpGiirM3QA1c
	 pB6i9icAppT5u+USobC6tMGg07DOfFcFmv2ugLAWmbrvMNJJs3gzT74mzavj90xjh3Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797067555;
	bh=nSlp/Uy5Fs0QGoNaxwBqHsPrvoGdk/d7/qFAlIb/Uwg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZtlKn1fHMkZAFxYN2EDMmHEI+LvDLXg5RFi5S1mqflOsNnn/VFCmkNGGmtuJbVdxO
	 GFIaMM8To0L2tSX+oDm20Tvj3jZQsaCGn10CcTEGhzJfbhz4YgghiYJt81OApizWNR
	 VaprtZ5CRUOu3mmBzJfJGSmitLLZxa2GeRBCqPUkzUwun2nvoXkWdH7+yG5dEKXPZw
	 mquovmDXdjPfbzq/8J/SKmr47Yq27VW93bcAC+yC6uwwn8F5UyKnhZXhEHqXrXKKHK
	 JlEY2paMAzNzQH63lxvrs7VWx3eDF+bJilc7R79O1sy+LyizC87QleMIvRVEk4zoMx
	 CSQY73DSyO3rA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 31B7C81EAD;
	Sat, 12 Dec 2026 09:25:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D1ACED3
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 09:25:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B73EC4008D
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 09:25:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MyOb6cLEjIHZ for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 09:25:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org ABAE14007C
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=KVY6M089
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id ABAE14007C
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 09:25:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E9DBC43815;
 Sat, 12 Dec 2026 09:25:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1753E1F00936;
 Sat, 12 Dec 2026 09:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797067551;
 bh=nSlp/Uy5Fs0QGoNaxwBqHsPrvoGdk/d7/qFAlIb/Uwg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=KVY6M089/52hBkCzmQhtT2FcUER4s35QbEEn0ys0xDL97W2DNrdhFrncoBegARZwo
 lojuEb66jnsdjP0dx+3Xo8WPclbh3U+veUHpV8I7CzI3tMwDI3KfIbS1Pj0U2gEvGZ
 VeyTLw6vjwk1OSyLqlsSSQQlcr8l+9u8vkLZyXJarj1o9a6C+0D/a6RxtB6OhRNMxu
 m2D74I5DN4LNcj6HqxG1ErQ4gTB4ihvi3rggbafizHrdA495UdpCBweJxmcu81yVnd
 iAzJeT5JQfRznfSFwGC4epHDszeIBYIOpu/pVVvw6GO340Yd+IowtadfYTm/fzC4JL
 CukS75Uqp7aBg==
Date: Sat, 12 Dec 2026 09:25:47 +0000
From: Yixun Lan <dlan@kernel.org>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>
Subject: Re: [PATCH v3 00/13] riscv: spacemit: Add GPIO and pinctrl support
 in SPL
Message-ID: <20261212092547-GKB238707@kernel.org>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261127103030.4647-1-linux.amoon@gmail.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hi Anand,


On 10:29 Fri 27 Nov     , Anand Moon wrote:
> This series improves SPL initialization and SD card support for
> SpacemiT K1-based boards, including the Banana Pi BPI-F3 and
> MusePi Pro.
> 
> Start by consolidating common U-Boot-specific device tree nodes
> and properties into a shared K1 DTSI and removing redundant
> board-specific overrides.
> 
> Add GPIO and AIB clock support in SPL, followed by SPL support
> for the SpacemiT GPIO and pinctrl drivers. This allows GPIO-based
> card detection and device tree-based pin configuration during
> early boot.
> 
> Improve the SpacemiT SDHCI driver by adding voltage switching
> diagnostics and selecting the appropriate pinctrl state based
> on the requested signal voltage rather than the timing mode.
> 
> Adjust the SPL stack and malloc configuration, retain the GPIO
> and pinctrl nodes required during early boot, and enable GPIO,
> pinctrl and MMC UHS support.
> 
This series is quite large and complicated, which is hard to review
and test.. till now I'm writing this message, the patches of 4-6
 are queued in SpacemiT custodian tree at the 'for-next' branch.

For the next, I'd request to separate out MMC (patch 7-8) and UHS
support, and send them as an independent series, as I'd like to 
combine few other MMC patches for testing. So, as result will leave
adding SPL support in this series, should be more clean


> Finally, enable uncompressed multi-DTB FIT support in SPL and
> update the Binman configuration to accommodate multi-DTB SPL
> images. Using an uncompressed FIT avoids the additional memory
> allocation required for FIT decompression within the limited
> SPL SRAM.
> 
> The series lays the groundwork for supporting multiple K1-based
> boards with a single SPL binary.
> 
> Changes in v2:
> v2: https://patchwork.ozlabs.org/project/uboot/list/?series=535531
> - Consolidate additional common U-Boot properties into
>   spacemit-k1-u-boot.dtsi.
> - Reduce duplication in the board-specific DTSI files.
> - Retain board-specific configuration where required.
> 
> v1: https://patchwork.ozlabs.org/project/uboot/list/?series=530594
> 
> Thanks
> -Anand
> 
> Anand Moon (13):
>   riscv: dts: spacemit: k1: Move common U-Boot nodes to shared DTSI
>   riscv: dts: spacemit: k1-musepi-pro: Drop redundant DT overrides
>   riscv: dts: spacemit: k1: Move common U-Boot properties to shared DTSI
>   clk: spacemit: k1: Add GPIO and AIB clock support in SPL
>   pinctrl: spacemit: Add SPL support for K1/K3 pinctrl driver
>   gpio: spacemit: Add SPL support for K1/K3 GPIO driver
>   mmc: spacemit_sdhci: Improve voltage switching diagnostics
>   mmc: spacemit_sdhci: Select pinctrl state based on signal voltage
>   riscv: spacemit: k1: Adjust SPL stack and malloc configuration
>   riscv: dts: spacemit: k1: Retain GPIO and pinctrl nodes in SPL
>   riscv: spacemit: k1: Enable GPIO, pinctrl and MMC UHS support
>   riscv: spacemit: k1: Enable uncompressed multi-DTB FIT support in SPL
>   riscv: dts: spacemit: k1: Support multi-DTB SPL images in Binman
> 
>  arch/riscv/dts/k1-bananapi-f3-u-boot.dtsi |  86 -------------
>  arch/riscv/dts/k1-musepi-pro-u-boot.dtsi  | 113 -----------------
>  arch/riscv/dts/spacemit-k1-binman.dtsi    |  30 +++++
>  arch/riscv/dts/spacemit-k1-u-boot.dtsi    | 133 ++++++++++++++++++++
>  configs/spacemit_k1_defconfig             |  14 ++-
>  drivers/clk/spacemit/clk-k1.c             |  29 +++--
>  drivers/gpio/Kconfig                      |   7 ++
>  drivers/mmc/spacemit_sdhci.c              | 144 +++++++++++++++-------
>  drivers/pinctrl/spacemit/Kconfig          |   8 ++
>  9 files changed, 306 insertions(+), 258 deletions(-)
>  create mode 100644 arch/riscv/dts/spacemit-k1-binman.dtsi
>  create mode 100644 arch/riscv/dts/spacemit-k1-u-boot.dtsi
> 
> 
> base-commit: 9d67454e920b3908529c9fc642a8c911db040896
> -- 
> 2.56.1
> 

-- 
Yixun Lan (dlan)
