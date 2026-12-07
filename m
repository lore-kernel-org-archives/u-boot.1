Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C017606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Pjz+ybZG;
	dkim=pass (2048-bit key, unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256 header.s=s2025 header.b=kZz18SkV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EEB9C406D8;
	Mon,  7 Dec 2026 17:06:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g-H5aivxK13Q; Mon,  7 Dec 2026 17:06:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 69F61406E4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796663178;
	b=ajgSraUFS43VMc2d2VlJA5teZ7KnvskklyJV4Q38zCJN2DvJ4WzuHhX3833aii+Dgq7G
	 miFQahYqDoAD0syuxdRaMIZYm0bLybsd7NdJH5iodJmSTFHfug4SQissAaNspVjlx2lrB
	 ZJpQ6I7eSbgUVgtwJtHtKtCXOyKRla0iqsTjpVf3wt6wyoeyC7Ib+s7Mlwb1285DhY91e
	 /XEnR+Cu8RQUUnujUVUBaqNMdh2dWDoogk6nB+PToWnJGxHnryA8qMfY0JmVd4knoBiBT
	 KkfPyphVVh5iR/YCg0tGf1Y+b7BlfzTEpufZEmf4ecfNcyDLXsW8U1E8vTSUompVyDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663178;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=W7m7bqnambfAsDLqtV7qE63Lv9v0/n5LVhiwjykQs7c=;
	b=bVUJKDxNch5mrNyzYHuiviWxrlhEDC0Az1lekJyxBe8qEwHygJOAXcNohsF8Ht6wFMss
	 Yx/gVgQkSoMLO9iOdHxiE9akAZD+Vxhv4F156k0AeLf+Ejhg/czz2aU8HWtyjeVcBoj41
	 ocRb4/UgAp7wYKDbSgOtqX8KFbrSmu3dviClLieOeogOyQU9m6QMxo9eQfQ/mzfuv/Swd
	 TI1MY5mLpq86nUPTlVtLpj16lKde0LmqJdaI4MoNaCk1Y71gI2Zn/eUiMFV0EnMtmXMxC
	 Vpiy4rNzWOt6reFZYHh6laHq/+243PAxHSBZHIuy5Ikx2tkTGy0GA5muTXFaegYH7Vg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796663178;
	bh=W7m7bqnambfAsDLqtV7qE63Lv9v0/n5LVhiwjykQs7c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Pjz+ybZGrKDnpd6z552p2lamlnRQjWx+9CqIrhGI1OcPEmGWnAkDGsN746TDcLxU0
	 LQDpXngWBwN16hxetz27VqmlIrqGfs+L7ZkdAe0gxKNa5y75XtDOjgxjtB0cRZFJMf
	 Saat/s6TwO/YdmuqN199SqWtfpklJlTEFmdRsL1FHeznB7dNUuyNHW4xc+Im4VcMyE
	 uXUBG3+0KHpu3NQD0x+BGpNF9dBIqvFIb5p1c3SKJjZmuSKb+LuGpCc6iX0zgJfnlK
	 cwEg38YV/ajQOP8ayl4toMkPLK0837Iy0MSopUeBP0/pKtEl3fdvue+PWuXy0c8Skr
	 4gdgtJuG62iQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 69F61406E4;
	Mon,  7 Dec 2026 17:06:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 34C6936A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:06:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2605060618
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:06:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id No2f71UoAzZ2 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 17:06:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8030F60609
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=116.202.128.144
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.202.128.144;
 helo=freeshell.de; envelope-from=e@freeshell.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=freeshell.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256
 header.s=s2025 header.b=kZz18SkV
Received: from freeshell.de (freeshell.de [116.202.128.144])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8030F60609
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=freeshell.de;
 s=s2025; t=1796663126;
 bh=W7m7bqnambfAsDLqtV7qE63Lv9v0/n5LVhiwjykQs7c=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=kZz18SkVke7pK/QNvYrnZfIu5CzQ5gtLu16FJCbaOJruLWvhA0wj9ZmlfmUj2sesr
 4kFe1t13LcZ+x7CdADx0LFlLaGWDGCuxdGRilup1EtyJLIzssAXiTICW/o6az6vTej
 QP6aiy9aPlPQJFnJ3KL4owOWa3IWIhrRKnfXUuJM+lfKgM6secU/SLyzuzu7sloKqe
 TkFAamnOQb39Ws0vYKzPn4sO3mv7xWQQhWPdqhz98Vz4adbbDx6mP+Xt5ZTKKVsDei
 1TXcUG2zyrIMt1CUkhG874Qn/N7QxoIChq9TmtHgOR/dTvnFlHousW2zYPml5oNgkF
 qoT94VTJCWb7A==
Received: from [IPV6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc] (unknown
 [IPv6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc])
 (Authenticated sender: e)
 by freeshell.de (Postfix) with ESMTPSA id BE7D6B2215B4;
 Mon,  7 Dec 2026 18:05:23 +0100 (CET)
Message-ID: <0bf02a94-41c4-4b7e-b029-2ec3ac07cd2d@freeshell.de>
Date: Mon, 7 Dec 2026 09:05:14 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/6] riscv: dts: spacemit: k3: add UFS host controller to
 Pico-ITX
To: Julien Stephan <jstephan@baylibre.com>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>
Cc: Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>,
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
 <20261207-k3-pico-itx-add-ufs-support-v1-5-d806b6d2db00@baylibre.com>
Content-Language: en-US
From: E Shattow <e@freeshell.de>
In-Reply-To: <20261207-k3-pico-itx-add-ufs-support-v1-5-d806b6d2db00@baylibre.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 12/7/26 08:18, Julien Stephan wrote:
> The UFS host controller node is not in the upstream k3.dtsi yet. Copy
> it verbatim from the pending Linux DT patch [1] into a U-Boot specific
> dtsi, and enable it on the Pico-ITX board.
> 
> The dtsi is included from the board -u-boot.dtsi as those are pulled
> in before CONFIG_DEVICE_TREE_INCLUDES. Drop it once the node lands in
> dts/upstream.
> 
> [1]: https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org
> 
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> ---
>  arch/riscv/dts/k3-pico-itx-u-boot.dtsi |  6 ++++++
>  arch/riscv/dts/spacemit-k3-ufshc.dtsi  | 34 ++++++++++++++++++++++++++++++++++
>  board/spacemit/k3/MAINTAINERS          |  1 +
>  3 files changed, 41 insertions(+)
> 
> diff --git a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> index 8995d5e137e..615ab4fc326 100644
> --- a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> +++ b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> @@ -3,7 +3,13 @@
>   * Copyright (c) 2026 E Shattow <e@freeshell.de>
>   */
>  

> +#include "spacemit-k3-ufshc.dtsi"

Delete, follow instead the example:

> +
>  /* https://lore.kernel.org/linux-riscv/20261115195112.32120-3-e@freeshell.de/
>   * riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration
>   */
>  / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };

There should be a comment with the upstream series or patch description
and link to that LKML discussion. In this situation it would be as:

/*
https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/
*  riscv: dts: spacemit: k3: Add UFS support
*/
&soc {
	ufshc: ufshc@c0e00000 {
		compatible = "spacemit,k3-ufshc";
		reg = <0x0 0xc0e00000 0x0 0x40000>;
		clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
			 <&syscon_apmu CLK_APMU_UFS_REFCLK>;
		clock-names = "axi", "ref_clk";
		resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
		interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
		lanes-per-direction = <2>;
		operating-points-v2 = <&ufs_opp_table>;
		status = "disabled";

		ufs_opp_table: opp-table {
			compatible = "operating-points-v2";

			opp-1 {
				opp-hz = /bits/ 64 <491520000>,
					 /bits/ 64 <19200000>;
			};
		};
	};
};

> +
> +&ufshc {
> +	status = "okay";
> +};

Delete, this instead goes in each of board-specific -u-boot.dtsi files
k3-com260-u-boot.dtsi and k3-pico-itx-u-boot.dtsi each again with an
upstream series description and link to the LKML discussion. The order
of precedence is intentionally such that spacemit-k3-u-boot.dtsi is
explicitly included before the automatic inclusion of upstream
dts-specific board files, so that this order of operations functions
correctly.

> diff --git a/arch/riscv/dts/spacemit-k3-ufshc.dtsi b/arch/riscv/dts/spacemit-k3-ufshc.dtsi
> new file mode 100644
> index 00000000000..3576876b372
> --- /dev/null
> +++ b/arch/riscv/dts/spacemit-k3-ufshc.dtsi
> @@ -0,0 +1,34 @@
> +// SPDX-License-Identifier: GPL-2.0-only OR MIT
> +/*
> + * SpacemiT K3 UFS host controller.
> + *
> + * Copyright (c) 2026 SpacemiT (Hangzhou) Technology Co. Ltd
> + *
> + * Not part of the upstream k3.dtsi yet. Copied verbatim from the Linux patch
> + * "riscv: dts: spacemit: k3: Add UFS support" (v6), drop this file once the
> + * node lands in dts/upstream.
> + */
> +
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
> diff --git a/board/spacemit/k3/MAINTAINERS b/board/spacemit/k3/MAINTAINERS
> index c37ca985b46..f144d73edf2 100644
> --- a/board/spacemit/k3/MAINTAINERS
> +++ b/board/spacemit/k3/MAINTAINERS
> @@ -7,3 +7,4 @@ F:	configs/spacemit_k3_defconfig
>  F:	include/configs/spacemit-k3.h
>  F:	arch/riscv/dts/spacemit-k3-binman.dtsi
>  F:	arch/riscv/dts/spacemit-k3-u-boot.dtsi
> +F:	arch/riscv/dts/spacemit-k3-ufshc.dtsi
> 

Delete above, arbitrary dtsi file and MAINTAINERS entry are not needed.

We would know from the context of the comment with description and
mailing list link what this is, giving us both permission and context of
when to drop this in the future. See for example U-Boot commit
ffdf122644c9 ("riscv: dts: spacemit: k3: adopt com260/pico-itx 8gb
memory override") which also expands in the commit log body to a link to
the upstream LKML discussion for its purpose.

-E
