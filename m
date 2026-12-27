Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19CA606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 14:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z7MNBsbD;
	dkim=pass (1024-bit key, unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=bIlN4LXN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB5C940556;
	Sun, 27 Dec 2026 14:12:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kSIxqWfTnXTt; Sun, 27 Dec 2026 14:12:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A4E7D4054A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380736;
	b=OiOPxFfJZK406vMKkYQE3bFsvkD7a5FdlfzRO/exZLRkAQ4NghDQHIjyZ6/skJSmzo2a
	 FrxA72rRLSgcd4u7hOKeSDNFl6OTSwuJC939D358BMAxKOIGFN6L/ZnTrF7BJHqobl5OF
	 NXVGMErSjSEx/7SFppZ+9ZmKCuoGvNmPAdK5/Gw8AvqaH7vZFSwD7/isF53J1Z0bqTUUY
	 JM/boXutSQfGcEIVJ8lDN7f9PLycndi2T8uRtdSUGjtSXwe0SEUiElEaKSVr/bJmGOu35
	 l+zOHff3xqiO5koCBIcOKq4OhHS2HOi3SWQXG33Ys5i8ic+R/6ZSwFVzzh+BXMcqHIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380736;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=epU13ia7vmAhrCgKkcHn7vGxeUBpQf3z+y0kmih1nuI=;
	b=OQ0Qkauzg+ahP6ukhvsDJ9I56/WQA94vLoDt7cdloUlImUXV93fl6EACpVTZC9cpM+qj
	 pHjVqg5sMLX2DutkithCv8YNPPwhRVarqsR7N/cqqeMN3YMgKPdxvXcmcEwUMizT//Is/
	 Q7cQezA0XTv0F4UrCWInTUgXq6adXJlI6bFBlibtIn26dJ3UDwrZG3yljMIRBGve6ffGV
	 jqaMkEeyn5M8mwcv9olXw6xlz/NBEqiw/8mtHxJSEtP5afXvDxPNgmumLappmPfuYRVdc
	 JWJjkLvHJh2lh0BrDCMPHgPKVTBYHTowYcmRcrrdouoqjNbCcKLhtJICIxeRflfxx6w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798380736;
	bh=epU13ia7vmAhrCgKkcHn7vGxeUBpQf3z+y0kmih1nuI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z7MNBsbDS0bZpcsDAg91uVHyd3bzH/R6jqgvJzk92kq75AL2qYJIK/UP2MWk7GZGP
	 EJvD1mbKX4DtOkWY24jGyiStHm8kFDo/9yHmnJeZR0YpQ4jiQFAGyuvrsvTmyVle2U
	 N6VBWNzxD/Uay8Tum7gHxpIsN8kGW+WY2aqbx8wMVJ92kKdRESylhjMw2flNavZ/8j
	 0Pyb3n8jyKBrqRVWf3xg7OfJRaZdP7whcKKbql8m8P6p7NLL8D0VKs6HzHGNqTVahH
	 KdXxnnL3cuCK5PtnAweVfISxZhA+tccubDno4QqVU3QQ5k89BDQGJqf7M05kAqZfkc
	 nC6QsyxGlDs9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A4E7D4054A;
	Sun, 27 Dec 2026 14:12:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E4120A66
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 14:12:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D6509605D3
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 14:12:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jomEjDmUn1ZU for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 14:12:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B5E5A605A9
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=bIlN4LXN
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B5E5A605A9
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 14:12:12 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=bIlN4LXNB0gFzzOoorLaIByzn+TWOK5TjLmafn2nImGt/hw0Iex5CXEBVGoBSSwu1Z/uIgxrQWyTEwYEInl9yc5nlChZWpiWytjcqhiDTYnijXlEXay2ng6vgHadnm/O+KrUQsi+kJ6G5TdeO40JciPsVoT9DFRJKLW6W0TXx/U=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=epU13ia7vmAhrCgKkcHn7vGxeUBpQf3z+y0kmih1nuI=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179838069674126.252788642671135; 
 Sun, 27 Dec 2026 06:11:36 -0800 (PST)
Date: Sun, 27 Dec 2026 14:11:24 +0000
From: Yao Zi <me@ziyao.cc>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Hiago De Franco <hfranco@baylibre.com>, Yixun Lan <dlan@kernel.org>,
 Raymond Mao <raymond.mao@riscstar.com>, E Shattow <e@freeshell.de>,
 Zhuxu Ran <zhuxu_ran@zohomail.com>, Guodong Xu <guodong@riscstar.com>,
 Stefan Roese <stefan.roese@mailbox.org>,
 Chris Packham <judge.packham@gmail.com>, Adam Ford <aford173@gmail.com>
Subject: Re: [PATCH 2/4] board: tenstorrent: Add Atlantis EVB support
Message-ID: <azEcjFw1WLC9mIUa@pie>
References: <20261201-atlantis-v1-0-0533117f3090@oss.tenstorrent.com>
 <20261201-atlantis-v1-2-0533117f3090@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-atlantis-v1-2-0533117f3090@oss.tenstorrent.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/295.760.39
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:43:54PM -0600, Anirudh Srinivasan wrote:
> Add support for the Tenstorrent Atlantis EVB board. The DT added is from
> a reviewed Linux series [1] and supports the CPU, Interrupt Controllers
> and UART output. This board will be switched to OF_UPSTREAM once U-Boot
> imports the DT from Linux v7.5.
> 
> [1] https://lore.kernel.org/linux-riscv/20261127061432.17306-1-joel@jms.id.au/
> 
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
>  arch/riscv/Kconfig                     |   4 +
>  arch/riscv/dts/Makefile                |   1 +
>  arch/riscv/dts/atlantis-evb.dts        |  29 ++
>  arch/riscv/dts/atlantis-soc.dtsi       | 467 +++++++++++++++++++++++++++++++++
>  board/tenstorrent/atlantis/Kconfig     |  26 ++
>  include/configs/tenstorrent_atlantis.h |  12 +
>  6 files changed, 539 insertions(+)

[...]

> diff --git a/arch/riscv/dts/atlantis-evb.dts b/arch/riscv/dts/atlantis-evb.dts
> new file mode 100644
> index 00000000000..b5ed5548c6c
> --- /dev/null
> +++ b/arch/riscv/dts/atlantis-evb.dts
> @@ -0,0 +1,29 @@
> +// SPDX-License-Identifier: (GPL-2.0 OR MIT)
> +// Copyright 2026 Tenstorrent
> +/dts-v1/;
> +
> +#include "atlantis-soc.dtsi"
> +
> +/ {
> +	model = "Tenstorrent Atlantis development platform";
> +	compatible = "tenstorrent,atlantis-evb", "tenstorrent,atlantis";
> +
> +	aliases {
> +		serial0 = &uart1;
> +	};
> +
> +	chosen {
> +		bootargs = "earlycon=sbi";

We shouldn't hardcode kernel arguments in the devicetree.

> +		stdout-path = "serial0:115200";
> +	};
> +
> +	memory@0 {
> +		device_type = "memory";
> +		reg = <0x0 0x00000000 0x0 0x80000000>,
> +		      <0x1 0x80000000 0x0 0x80000000>;
> +	};
> +};
> +
> +&uart1 {
> +	status = "okay";
> +};
> diff --git a/arch/riscv/dts/atlantis-soc.dtsi b/arch/riscv/dts/atlantis-soc.dtsi
> new file mode 100644
> index 00000000000..9357f64bc36
> --- /dev/null
> +++ b/arch/riscv/dts/atlantis-soc.dtsi

[...]

> +		uart0: serial@d4100000 {
> +			compatible = "snps,dw-apb-uart";
> +			reg = <0x0 0xd4100000 0x0 0x10000>;
> +			interrupts = <38 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks = <&prcm_rcpu CLK_UART0_PCLK>;

"clocks" and "interrupts" are both standard properties, thus please
sort them in alphabetical order.

> +			reg-shift = <2>;
> +			reg-io-width = <4>;
> +
> +			status = "disabled";

Please drop the blank lines before the status property. I think the
requirements described in Linux's dts-coding-style.rst should apply
here.

> +		};

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
