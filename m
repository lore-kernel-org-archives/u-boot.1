Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E603B606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 11:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vtVYrFQ4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah0fdKZB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C195840904;
	Fri, 11 Dec 2026 11:12:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YUlTmFGymb8J; Fri, 11 Dec 2026 11:12:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BC20B40872
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796987558;
	b=tPoojmNLX+1fCmx5DxyJxch7je6+VONORuXL84MBzx1Dx+jt283d58pUYrOvlb5UlTPO
	 Px9UV/va+DpFyVA71N1p3srK7qPtVFWW6rFk/nvfPiz+05L53pxjIR/ytBsTFW738M+4V
	 ejbBSu3uRh5w5FiRw1/Q7t5yYYORoWwPyD6tmgvzhKj1GGrS/KvFjD8PKqgMIc2sHrU4z
	 nd0WGVuPn/JGspnhZ+dztwqJpvwEEtCAi6UdF86vVtvSG1TArz33pJQFEvnwABJ727TCp
	 +6nXgBj+25vupnI2DpCw80+G0X9APRg3MCFe1VzjqPhFOEqeD+ZLAb7DKIA6ClZs2Gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796987558;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6UBWDSHnw4fPndsvRrgAxkFdQSsuYnPIRpshC/7sWTE=;
	b=BQv4XgTyKfIaDZVgoQPCUjX8oXR3ebiQSQuh7MtLiJ0cCCen01+QgiU7yskdCoyaYtUt
	 wehs2EJtYpTrAVOznJ9I9gsqgg6hSWP+nO9JA2Q0Mj4mxx3fwgfn06V7dP0CIC8FAqb9L
	 Y/+GhZV2PK6TJhIHbXh/UuKJ/SPPIFWcX/9iM1Q8tKi7A5H0dSP8B3rp0rfT1LhJlmfTA
	 30ziXDC6fvaH+ql7yRF5aS4JIq3jRyrJO0CyJ0RglrwpdxEVqL+xY7amZWs35OFSqy5Ea
	 LpiTZxpm3p3SuVpeTnBSkq3IKjo+ILOgtdh+okFLQCu0v43NgKDYXZTb6CFQo4aTRRA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796987558;
	bh=6UBWDSHnw4fPndsvRrgAxkFdQSsuYnPIRpshC/7sWTE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vtVYrFQ4kDh0shpkIsAfVfB/j6ihvrtjhhQCMlELjVOwjyNo/DpS/QZfB4dxUKITL
	 OHCtM+iTjtQXUbWJ+ZJXlijfEko2Hd3P1KwgXC61a0bqg572sSHQW1vJLxGxexNPSD
	 l/buH/utNQRSbQaNuBPTpgKlS6ul/jMF9weY8ngoTnuAfogMNoXtJHUhn+zGsIQ5OX
	 63DKWSkaDcIAKbj9Z6veRbPHj1e9o9PFyw5CpHOouVRZjARYV1PYo4V2GY5NEC96JA
	 doz1iGosoVbvWBuBnYECdlodHylZ1WNFO2VvtlA5Crl8glVMqqbtTvtTGYRnSCkD9K
	 uuDyQ5S8gL90Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BC20B40872;
	Fri, 11 Dec 2026 11:12:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E048A25E
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:12:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D1F2E6081B
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:12:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a1NBNbdrVJWJ for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 11:12:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C459860632
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Ah0fdKZB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C459860632
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:12:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5248960CA0;
 Fri, 11 Dec 2026 11:12:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EC661F0092B;
 Fri, 11 Dec 2026 11:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796987554;
 bh=6UBWDSHnw4fPndsvRrgAxkFdQSsuYnPIRpshC/7sWTE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Ah0fdKZBOSW9iJECmO543SHXdCIxKTG+yoi50PX1/AQQ7xHXjUqlUwd4uIyXLYj98
 HIIEZyLMkH8LkxPNjioYbyu3gdMRHfEPzMOADFhcuafzLNJgJfNCXngrjCVIKRtug4
 Dhj78iOz6Zjh1eiyhqo8xt0o9DR6eiHrdphK58qIDF1ZECi9CJv31Cmu2+i2FCetqU
 JxaoQJWgZ+gYKYgsMkfrTwb3A+W874kaUVuLPUI48E9N44JnaVVMislGz0pIphebV6
 7zx4GBlnCU8PBlyhqytEaQoJEJ1MgB7cOFRLLes0X/9AAZR/wya4JiBJ8Zfwt9SiJh
 mrLI4YzjKeoeQ==
Date: Fri, 11 Dec 2026 11:12:31 +0000
From: Yixun Lan <dlan@kernel.org>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Johan Jonker <jbx6244@gmail.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>,
 Guillaume La Roque <glaroque@baylibre.com>
Subject: Re: [PATCH v3 5/6] riscv: dts: spacemit: k3: add com260/pico-itx UFS
 host controller
Message-ID: <20261211111231-GKD230918@kernel.org>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
 <20261211-k3-pico-itx-add-ufs-support-v3-5-5623243c47e6@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211-k3-pico-itx-add-ufs-support-v3-5-5623243c47e6@baylibre.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 11:11 Fri 11 Dec     , Julien Stephan wrote:
> Adopt [1] "riscv: dts: spacemit: k3: Add UFS support" until it lands in
> dts/upstream, and enable it on the CoM260 and Pico-ITX boards.
> 
> Only tested on the Pico-ITX.
> 
> Link: https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/ [1]
> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>

I'd be fine to accept device tree info into U-Boot specific DTSI file,
we could clean up once it lands into dts/upstream. Although I have some
minor comments, but with or without fixed, you can add

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
>  arch/riscv/dts/k3-com260-ifx-u-boot.dtsi | 29 +++++++++++++++++++++++++++++
>  arch/riscv/dts/k3-pico-itx-u-boot.dtsi   | 29 +++++++++++++++++++++++++++++
>  2 files changed, 58 insertions(+)
> 
> diff --git a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
> index cce42122a01..a456f367589 100644
> --- a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
> +++ b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
> @@ -7,3 +7,32 @@
>   * riscv: dts: spacemit: k3: use com260 8gb memory configuration
>   */
>  / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };
> +
..
> +/* https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/
> + * riscv: dts: spacemit: k3: Add UFS support
> + */
I would drop above comment, already mentioned in commit message, quite redundant

> +&soc {
> +	ufshc: ufshc@c0e00000 {
> +		compatible = "spacemit,k3-ufshc";
> +		reg = <0x0 0xc0e00000 0x0 0x40000>;
> +		clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
> +			 <&syscon_apmu CLK_APMU_UFS_REFCLK>;
> +		clock-names = "axi", "ref_clk";
> +		resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
> +		interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
> +		lanes-per-direction = <2>;
> +		operating-points-v2 = <&ufs_opp_table>;
> +		status = "disabled";
> +
> +		ufs_opp_table: opp-table {
> +			compatible = "operating-points-v2";
> +
> +			opp-1 {
> +				opp-hz = /bits/ 64 <491520000>,
> +					 /bits/ 64 <19200000>;
> +			};
> +		};
> +	};
> +};
> +
..
> +&ufshc { status = "okay"; };
why not merged into original "ufshc@c0e00000" section?
it's kind of tedious to override in same dts file

> diff --git a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> index 8995d5e137e..7924699b74f 100644
> --- a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> +++ b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> @@ -7,3 +7,32 @@
>   * riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration
>   */
>  / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };
> +
> +/* https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/
> + * riscv: dts: spacemit: k3: Add UFS support
> + */
> +&soc {
> +	ufshc: ufshc@c0e00000 {
> +		compatible = "spacemit,k3-ufshc";
> +		reg = <0x0 0xc0e00000 0x0 0x40000>;
> +		clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
> +			 <&syscon_apmu CLK_APMU_UFS_REFCLK>;
> +		clock-names = "axi", "ref_clk";
> +		resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
> +		interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
> +		lanes-per-direction = <2>;
> +		operating-points-v2 = <&ufs_opp_table>;
> +		status = "disabled";
> +
> +		ufs_opp_table: opp-table {
> +			compatible = "operating-points-v2";
> +
> +			opp-1 {
> +				opp-hz = /bits/ 64 <491520000>,
> +					 /bits/ 64 <19200000>;
> +			};
> +		};
> +	};
> +};
> +
> +&ufshc { status = "okay"; };
There are some duplications, does it work if putting the ufshc node into
arch/riscv/dts/spacemit-k3-u-boot.dtsi ? 

-- 
Yixun Lan (dlan)
