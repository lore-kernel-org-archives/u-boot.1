Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB37D606A334
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cg62lpQZ;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=gE47BFFb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 75E0181FA8;
	Thu, 10 Dec 2026 14:02:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qIaDwAyg6nx0; Thu, 10 Dec 2026 14:01:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D653781F9E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911319;
	b=BAI0NWwRHa+bEr1UToZI/Xpt1cmIUBEGaueyCm1J/4fpzP40XoUFSBHiyIXB7uS9/YP1
	 ItUXpJNFQJf5zDDcHekXhIuQ6OEtmGB506NuL0xaXe9XeZVThhN/vU9+wgBohORUTrEVg
	 JJi9g2FvoQIZn2Ntewzx9GR5YQKgEBPw1cjs04H2n3NFtx6gddG3zXJ2e1bCliO2X60qY
	 r5mJzdk0PQnwiyLzNdT6z6dG3cb3UFfaa8RxKhtPcrdxVskuvIvUA+B5xFigued7tTeQg
	 BGwgum8OpBMOAHDrDsD5slKqrIT6BORhAy6EqsqEJ8+EOYuFxUqsYrLrAZ1qtNFpsZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911319;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Infomaniak-Routing:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=n2zY7/wXgO5LpyP/PNu5NnMIj60wfys7MEJ0Iwk1yzs=;
	b=L/03oJwJJjLCJoYZ9qgZSB43hg/q6s4i8wUuycFCFiLqCtcMXvw92TnT7MTis5K9NaMN
	 RV2ylULCUbAHAgLYouKdhO9cPnU+YLL9ro9Sgbn44fumayLKAp2+4MKxOJ7n/6N2waj3f
	 MFyAtMmWOlYBiDdeEJsZ0iQFSoNAfHiqytHpEKJR5wk+oNlRRmVEXWRLW90xTLNzNhzEv
	 MOZS2wgZdrUtFpOq8ez9DrcxzYskmO1HY+ODH1uGV31UITGLf2M39Y0HkIJsEbLnLkyOv
	 fd0UFhjPppePak35YiTafA0NyTdLQwLDFqwjLGiSx3mISAUYnerTGhK/2EOzDAc2uGw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796911319;
	bh=n2zY7/wXgO5LpyP/PNu5NnMIj60wfys7MEJ0Iwk1yzs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cg62lpQZQ0KpCZPSPxpmPwEiuEv35mEBR2OI0hZH+KIUS3CVOURsQ07wo73hNzYfj
	 GRhQ3Iv7ijqhhKcmGFw6RZnsFfGGkUVODemPkoxf1rOnPShY1nf57Q1u/CqRVDX6Kh
	 K6jBo4hT4+7h56h1PbtHChGxgxCFlL+P8zSP7K7kqip32vMlceMXaVSZelfZVdARPT
	 7ZDvcDJ0tmmYakqCSi39I3isHQhJtTeA7UeMgglMk713anNEBNUkol/CM3UwgJymGG
	 EADYGWphF0032yotErKhjWA4tCmfrm7JoR1cw8z2rGwfO8+0EzGsPvqlvL4/TOShHv
	 Ob8YqlGaBm/BA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D653781F9E;
	Thu, 10 Dec 2026 14:01:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id ECD4D426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:01:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DEF6C400FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:01:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8VI6nnmJP90t for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 14:01:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DD71040071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:d548::bc0d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:d548::bc0d; helo=smtp-bc0d.mail.infomaniak.ch;
 envelope-from=u-boot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=gE47BFFb
Received: from smtp-bc0d.mail.infomaniak.ch (smtp-bc0d.mail.infomaniak.ch
 [IPv6:2001:1600:19:d548::bc0d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DD71040071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:01:56 +0000 (UTC)
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch
 [10.4.36.107])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jlZBn3xCHzXV8;
 Thu, 10 Dec 2026 15:01:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796911313;
 bh=n2zY7/wXgO5LpyP/PNu5NnMIj60wfys7MEJ0Iwk1yzs=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=gE47BFFbUhvwGn5HE12XQVpnIjMn2r8NaiNVeTzmnmA9t3PVqoyQgIhMc2ZqaHtx5
 Rh0/VU5cu6FBs1ddDTJy+5SZu1OuNv/2CJSq3a0KUcIyYxsNIqqiPBp13iQUHNgP/9
 PbqPtKpXXdkw560r0yjqQTZ1zCVfqU94s7M682c2AealNxifJLngjCoPZfSBHJKL8u
 ObdIlcSnBMd4WsBVuLxHaRYs2PDFFASaPKw8GFeJ0Gn4pLmj8z27N2FVPUTn9UWXUM
 M4Uuvf8ju6BiHC9AW0mhfw64zfQA1Wh1t0HKihct+VALdJdzPBNNAUuRDpY5ZDybpO
 TMGemGGJaSUaQ==
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jlZBl0g69zFky; Thu, 10 Dec 2026 15:01:51 +0100 (CET)
Message-ID: <904914b7-4bfe-4cdf-b16d-f6e0bb2996f2@0leil.net>
Date: Thu, 10 Dec 2026 15:01:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v4 10/11] luckfox-pico: Fix booting from the SPI NAND
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Kever Yang <kever.yang@rock-chips.com>,
 Jonas Karlman <jonas@kwiboo.se>, Simon Glass <sjg@chromium.org>,
 Fabio Estevam <festevam@gmail.com>, Fabio Estevam <festevam@nabladev.com>,
 Elaine Zhang <zhangqing@rock-chips.com>, Ye Zhang <ye.zhang@rock-chips.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Chris Packham <judge.packham@gmail.com>,
 Adam Ford <aford173@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Carlo Caione <ccaione@baylibre.com>, Coia Prant <coiaprant@gmail.com>
References: <cover.1796900951.git.angelo.compagnucci@gmail.com>
 <ebc4146263a3ebc724623c15a2d1f9e06e507478.1796900951.git.angelo.compagnucci@gmail.com>
Content-Language: en-US
From: Quentin Schulz <u-boot@0leil.net>
In-Reply-To: <ebc4146263a3ebc724623c15a2d1f9e06e507478.1796900951.git.angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Infomaniak-Routing: alpha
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

Hi Angelo,

On 12/10/26 12:13 PM, Angelo Compagnucci wrote:
> The SPL fails to load U-Boot from the SPI NAND, as only the flash node
> is kept in its devicetree, without the clock and pin controllers the
> SFC needs:
> 
>    Trying to boot from SPI NAND
>    Could not get clock for spi@ffac0000: -22
>    SPI NAND probe failed.
> 
> Mark the oscillator, the GRF, the CRU, the IO controllers, the pin
> controller with its configurations and the SFC with its pins with
> bootph properties, so that they are available in the SPL.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> Changes in v4:
> - New patch
> 
>   .../rv1103-luckfox-pico-mini-b-u-boot.dtsi    | 55 +++++++++++++++++++
>   1 file changed, 55 insertions(+)
> 
> diff --git a/arch/arm/dts/rv1103-luckfox-pico-mini-b-u-boot.dtsi b/arch/arm/dts/rv1103-luckfox-pico-mini-b-u-boot.dtsi
> index 968bf1dfa66..22b61e66551 100644
> --- a/arch/arm/dts/rv1103-luckfox-pico-mini-b-u-boot.dtsi
> +++ b/arch/arm/dts/rv1103-luckfox-pico-mini-b-u-boot.dtsi

This is a DTSI added in this series, so I don't care about the history. 
Squash into the introducing patch so we have a patch that actually works.

Cheers,
Quentin
