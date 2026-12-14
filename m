Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4C1606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 22:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I9EceKPl;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NJKS1L6l
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C5FCA60A83;
	Mon, 14 Dec 2026 22:35:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GhRxSisGKzTo; Mon, 14 Dec 2026 22:35:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EB28360A8A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797287741;
	b=qrZjqHEO+qfKJSAg8DkYvRqaJmG4cXOcoqzHQoiceWBFgGzClpsraw2CmxeBjfwvPACj
	 f9Zcu2LaTzPEH55Z8vBqPdecNeA8IvATk04SD+OpboGCCghi6Umy2V3U7dz29ifBbXyGT
	 PZujZogjSQ9J7ws4MwnkvDCwtP73RNOK/49BXqpkqrrIhk7QikwwTxULIv6fmffLfRDUC
	 YGxMlHoKnK8tgP+j/wiCfa+qM7B8u2Ya0KqinPvX5FB2dEF8l5EJtao+pVC1pBW5DNNuD
	 AE1hsxAaF02qd2yHhMzQEm0WTSkkgrhB8Um3SStxjawvYUq32omeW5iqa74sPJ1SB+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797287741;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+QrZpnV6DAiHDCMZQIT3rUATis0kPXemd86glBxlUIE=;
	b=ZgksltEEQtQ3Vl763Ev5v3yWZplFAjTMWGKfpcfDROi1vX78M98Y/p44yPTfgXDw/cib
	 utnG+UQWJ9C8mz4ZrZwwRaZIzSaoStgzYB8QFOfhe1jB/zP2Rem531PM8H3/gaYaDlrjq
	 +0A/XXjn1usHjfNM5E+leAfcn+pDBZBrQGd8dEEmTXiVd+PRen0V/HQdoLggWofem7TVi
	 kx3DHOYr3isACmA12eDcUCXos6wg7csWDoVblsDCeZNYNgsZfJS5Gy1jKjzTe37cvJr1x
	 UOI+7opqZfWC/h2Wj6MxayDxofOnebhPWcjbAyrW7upDcGR3Fl8V4RvHJYeBBQIPioQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797287741;
	bh=+QrZpnV6DAiHDCMZQIT3rUATis0kPXemd86glBxlUIE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I9EceKPlHX0cfxDPUom0UKisw7RUBt44BVt7s+ZwcSHy1XdacwcOu2yEysu1QEi/2
	 oTX51ARmTr3JRMIVc7fsxw4Py93XWwl+iDk58UR2og1cp9ja1Lqr0gUSXDqFfB0qKQ
	 HxPYCoFTB6aHRpuoIWFCyTm7dANi+AlJwOcQ6O8dZclFnrrF5W2aetEiCqSftRYW+v
	 PjfccMWwacPpBgWOSb/mLqW5/eH3dfAn6bAIJDvGa8yuRhPxZLgvFPU41uVJHJ8SrK
	 3x7bhAh/nPgFhRVc+GooL3Wpgu9AemjKTkVKuDz71DJvuz4t1PChpE3ZhYmNU06pXl
	 WSFV6mSso81Cw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB28360A8A;
	Mon, 14 Dec 2026 22:35:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F3BD01E3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 22:35:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E58F8405E2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 22:35:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LIkd71cRAkVN for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 22:35:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 35395405DD
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=NJKS1L6l
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 35395405DD
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 22:35:38 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-8451a619da7so9917a34.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 14:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797287737; x=1797892537;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+QrZpnV6DAiHDCMZQIT3rUATis0kPXemd86glBxlUIE=;
 b=NJKS1L6lTbU/OXBVJ5bRgwiUhNr36w3yjdDjTa84OPeIVeV1DAQ+6EmYeQGEGkVn1P
 48WNG46m58hRwHfZxtJ5jQrxjJO+68LfZOmzsUsl07zwsXNnf9pHZijyiacTXMVk4/CG
 q/yRUAG3XOFBl/qteVPSS3BFfdBQr3THJ6HibnkubW0futs5wfnlmqjvSrffq3vQkfC3
 h5XqIR/L7bIu6qakQM06c4F8qnSLCj9BxWq4Zqqe/UPiuDJwu2kPNeWa/F9WxI7vWB5J
 7T+Qe/+O81N/deFWc4bJf2n9472NGE1ewWT03+obRbQp0s5SIBYxjo3UYoG72JKRNLPA
 MRSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797287737; x=1797892537;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+QrZpnV6DAiHDCMZQIT3rUATis0kPXemd86glBxlUIE=;
 b=W+mkpqagijZl2tus+O55E079CHtRYGQk8CM/vU0v214grltEFF5pcgri7SP/v7ccNh
 cSsLxQaPg4QubDHkAGRzjynO8Ue3PqA9au4S+PMa3/0OSdLSQVrCyXz/k/TEyYVByjeH
 YOsYVToyqEoTo0SxlL3LXeiItCzBDEZNEzoi958/K8DEhfxXqIjSs4BQWLRuXjR8/+iK
 LAM4LgLVn2Gw0KOSjCmBfisN9RUJW2qzRVqIkHSjWI8U4qyLE6CJ39dnoOmn1MMqkPxX
 Olq8yGv+e4HXnd5uAw8nrgLLUgsT8CjFKevGYxPgw/jAAi/r1KKIIyGWTYQfRIPDN8Dn
 u22w==
X-Forwarded-Encrypted: i=1;
 AL+hErGN8HjjYanX48NmwKyps5iQyewsipjgg0WDyoYHyFxBVlUMOYFwy0dgReHL3qPJmRcDDecEEgM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+Kks28k+OqbyB6QsDw7EW1uN4Ab6Hbx6ZFAhUIh4TkkO2EvyhI
 AuL/vE/x3x9OIpbbx2YpHuP9twcDp2U45yVb+xIyksDSClICz5byZ3mswTC5H2y8kp4=
X-Gm-Gg: AZFdTZdAFbGkh/dN6ez7Yz3baIf5q/cnLcDlNQH5ZUAXKx/2TdAdkCHoc9SOulpvXJQ
 MmICQ1yVyKgc7crL3R7IkHgLYzGQoTSONYCndWjECxo8NUihf+gZDPYrtUGabmLl+Pv7Sl6cemG
 189mU44rqw+SqHc0hYBCP+D4wZhxrUvBfTCkL8vlwGYi6iDZlJq8tqQae4r7dliQsqkJ2FMCdN/
 J2uKxzHYPtHlhZqnEoLBYQkUL0XDBsNb58xdDFW62ND9/OqpxC+pgRV+nfbG7Aj67ba8hZHi/ul
 oNDnbn9uJW+m+JGyghKpRxPFbsK5b1/H1GqK8rPhcaRSxmUzIRi9PAmRMMG45n9WF0PQQEWp89c
 vyxbC6TptSrbR7bcBZ/GDBdTZaSW3M/wJma70Fb5T4jFlOcT0go7dZIBTG2T8r2jNXQiu8SioyZ
 pNbNKMFpt29ZqQz33odo+o9ohanYg625G2gbfyJk4wwrdV2JCLxRHLsqHOfXXorF7XhQI0TZ9Q9
 ck3wVMbr9SX1aqI0ShxMEuge5VD/uJqBevm8SY0ZjeHNv0d8VwJqFYEpPhvCQXS219WHOrhrDGu
 ecdHTm7a2XF7qdoUjkcJK8ckMckXOfE/shxBNzdkxw11DdQ+MCuXV4J8/MrnSd9C+153SzrECpL
 b2p0YBYZ4LtPIcEOXGrrPxk8R
X-Received: by 2002:a05:6830:680a:b0:7fa:ac4f:793 with SMTP id
 46e09a7af769-864750da01amr8900473a34.31.1797287737225; 
 Mon, 14 Dec 2026 14:35:37 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:300e:26ab:7b88:ccd9?
 ([2600:8803:e7e4:500:300e:26ab:7b88:ccd9])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8659614673bsm122095a34.6.2026.12.14.14.35.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 14:35:36 -0800 (PST)
Message-ID: <8164a72e-9dd0-4ae2-aab0-8472cd4ada81@baylibre.com>
Date: Mon, 14 Dec 2026 16:35:35 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] clk: mediatek: add support for set/clear PLL enable
 registers
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>,
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>,
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Ryder Lee <ryder.lee@mediatek.com>, 
 Weijie Gao <weijie.gao@mediatek.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 Julien Stephan <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>,
 "irving.ch.lin" <irving-ch.lin@mediatek.com>
References: <20261214-mt8196-clk-v1-0-19feddab4129@collabora.com>
 <20261214-mt8196-clk-v1-1-19feddab4129@collabora.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261214-mt8196-clk-v1-1-19feddab4129@collabora.com>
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

On 12/14/26 10:35 AM, Arnaud Ferraris wrote:
> Newest MediaTek SoC's such as MT8196 changed the way they enable/disable
> PLL's: instead of using per-PLL registers, there are now global
> status/set/clear registers where each PLL is represented by a single
> bit.
> 
> Introduce a new `CLK_PLL_SETCLR` flag representing this, add the
> corresponding fields to the `mtk_pll_data` structure and enable (or
> disable) PLL's using those registers when the flag is set.
> 
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
> ---
>  drivers/clk/mediatek/clk-mtk.c | 14 ++++++++++++++
>  drivers/clk/mediatek/clk-mtk.h |  4 ++++
>  2 files changed, 18 insertions(+)
> 
> diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
> index 93a3cdfe02c..06eeadea460 100644
> --- a/drivers/clk/mediatek/clk-mtk.c
> +++ b/drivers/clk/mediatek/clk-mtk.c
> @@ -626,6 +626,15 @@ static int mtk_pll_enable(void __iomem *base, const struct mtk_pll_data *pll)
>  {
>  	u32 r;
>  
> +	if (pll->flags & CLK_PLL_SETCLR) {
> +		writel(pll->en_mask, base + pll->en_set_reg);
> +
> +		/* Wait 20us after enable for the PLL to stabilize */
> +		udelay(20);
> +
> +		return 0;
> +	}
> +
>  	r = readl(base + pll->pwr_reg) | CON0_PWR_ON;
>  	writel(r, base + pll->pwr_reg);
>  	udelay(1);
> @@ -653,6 +662,11 @@ static int mtk_pll_disable(void __iomem *base, const struct mtk_pll_data *pll)
>  {
>  	u32 r;
>  
> +	if (pll->flags & CLK_PLL_SETCLR) {
> +		writel(pll->en_mask, base + pll->en_clr_reg);
> +		return 0;
> +	}
> +
>  	if (pll->flags & CLK_PLL_HAVE_RST_BAR) {
>  		r = readl(base + pll->reg + REG_CON0);
>  		r &= ~pll->rst_bar_mask;
> diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
> index 0ad65357826..36a1c810849 100644
> --- a/drivers/clk/mediatek/clk-mtk.h
> +++ b/drivers/clk/mediatek/clk-mtk.h
> @@ -15,6 +15,7 @@
>  /* flags in struct mtk_clk_tree */
>  
>  #define CLK_PLL_HAVE_RST_BAR		BIT(0)
> +#define CLK_PLL_SETCLR				BIT(1)

Looks like one too many tabs.

>  
>  #define CLK_MUX_DOMAIN_SCPSYS		BIT(0)
>  #define CLK_MUX_SETCLR_UPD		BIT(1)
> @@ -49,6 +50,9 @@ struct mtk_pll_data {
>  	u32 reg;
>  	u32 pwr_reg;
>  	u32 en_mask;
> +	u32 en_reg;

It looks like en_reg is set but never read. Can we drop it?

> +	u32 en_set_reg;
> +	u32 en_clr_reg;
>  	u32 pd_reg;
>  	int pd_shift;
>  	u32 flags;
> 

