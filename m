Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE79606A320
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 05:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Gn+htEHu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/iePOWS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EC32A405AE;
	Wed,  9 Dec 2026 05:57:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KCR7oUIVK2dl; Wed,  9 Dec 2026 05:57:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DB420405A7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796795872;
	b=gJ2hkmnDkuDr4+siMbP+4m0xnwFL1uqtw1vStiJYrGxLZFNFYEnyBj4G6lORxc62kKtb
	 OSggCT0kL1TB2GKjy+Hi+pwGRRUk2KPldn6IK3uApkhxFiIfPsBcbH2z4D8X8tJEmBPl+
	 RpFCoTDo+GDaJn/TPi3cdzmwgGRHt+q6wAjy8M33w+iDL4nXuVpE9wJe65O6sIOtloTM9
	 RrsOr7FIYWOnYwzSKFR2jtKNTXhEuuq7iHnD8rJSUJAZdH0zDQqOah2G+7AL7pAPk+tiP
	 RKuOF3C+88owDWNIc0A8NbXPT0xymSoUNpwmPE5Y1f/QFiqC4efVXqSwcmOkgx7iHBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796795872;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J5/A2XEHQhZ/2AshvfZV3O0U5QvmYYR2p09azmqoT9A=;
	b=LNwVAGdxVcLTWP3ARN/R95vH47SbG96dmAf4jTAEq3jk/sKDV0deoqWIyvm4oGKkcgH8
	 19h/oU5P3MAKgCF+chPgdQUBRrJXbVfwOif3q9JlAFT5G4PGEDCi+DHomshFoiBlGAHOu
	 tMdEA2hcCcBA5j2ns9OEk4iltQ1gxseEKB9IjYbx0etk/EOPPFmZkxhf1RjOhvMihZ0kD
	 gRHRNqgkqTtdSLtWOmve6QRyl5/L6aM2Uu4dwML5CJZ88+gVK+gJLX2kI7/t4T7BzWtSC
	 vOAYjI8lOt7OWlebC3MZOpQRMhvok5DltO/5pw2IAcSRKCdOr25C4lA85ZXOjL6FROw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796795872;
	bh=J5/A2XEHQhZ/2AshvfZV3O0U5QvmYYR2p09azmqoT9A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gn+htEHu1V5eg1F78KBH1Lh+HtAZUHMWkxGzm5She5iJmt0htMd7zZOy5UOLKQiQc
	 JXuwl/k7FYrUUmP6t/ebqMa5JausAYYp5f4hDrGoNkPM3Yq3UHUv/hO5eMePfCh14M
	 7cyQBz/fa494MzIVgksRjJLWQBwAXu2LOvkj9qRL5HX2XHYQuisglk/lNYuD/+24vx
	 q51fKsCaExNYR6+BDYol+6YuGI5W06y6VjOfDqprdsjdFW8ULhD0zqcIcDrMkgZ0GW
	 QJtq82iiN5XTfgKI6nWQmmSjBLfo1+33t21iY05Ic/BS9hWFZ4l/mB/LI9aAwXSXjk
	 TY32YZDr1KD4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DB420405A7;
	Wed,  9 Dec 2026 05:57:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AE4BE1BF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 05:57:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9438440079
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 05:57:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zRd53H4HI-2w for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 05:57:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A463940105
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=k/iePOWS
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A463940105
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 05:57:49 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c554563b826so117075566b.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 21:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796795867; x=1797400667;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=J5/A2XEHQhZ/2AshvfZV3O0U5QvmYYR2p09azmqoT9A=;
 b=k/iePOWSco4CWUygW15xmNeyYP2F+83CO9zEXAD8sYkH1xITULfBbBihWQdA8pFrdk
 bPoB2cGg3XUhz1ZYokgVMO+5mQHMMUl7E/DJH9PbYTgJWiL5nOyvEYaKqI9RH2jt8tkX
 BO2tcFE3Ddw5xx1cEPcA/2jmyAPTOC1ecMUnbeTwhwsP9qCJg8evI0oXxwGFpPbyJTK3
 ShW0E1uoPhsWvaGhPWz0EBmqRTEju/hy0kMvjZIsVsc4RRT4AYADsXj9EA8+Khhq1/PC
 NBfS+2q+96mzEHYj8KT99EQofTJETil7njquL/ygbPUHMC6Q7I21n+bZwYvVlRopchUa
 ttdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796795867; x=1797400667;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=J5/A2XEHQhZ/2AshvfZV3O0U5QvmYYR2p09azmqoT9A=;
 b=L0W0Uid7qedvf8KnuvxbrFtaWd8RmsUL6JQrmkPNYucSoWEXaPyF9duh5FU3haD2Wv
 TcfCg/Bw9NnIly+2JSe3Grzl3eHl3qNRXDV4pit40uIwXFu847HmXOhFPkEEl0/TnR/j
 A7voyeG4GRNWBjkzx05MTCF8fCZRJArBjR+B6xk8VDyLJ4ylBuOtiJZzwFYYYiRCPx45
 d9kmemod+ywc0CWaaC1yl07DWQZ6qtZXIsPcgNz5AyI86ltq3t37mSfKSmw62q0yFioe
 J69w9ulcTNDUyQaSMbHUdwEXCLKY4X4Y+LOcgnl89vVZCnpecimyHolzIp3CyJPslXxB
 p7ig==
X-Gm-Message-State: AB4q+uGa7HSQsNKtRA8qyL3FQMNJ2IOBoDQ0ZbJ3js9Qx9t2WvEcwNSy
 DNKOX9ShIUkfshaiNrapD1UwgAoNQGc2kcNbbKObLS5hZ4mozbzwX37OkpBtRO0068KySALe2ci
 pmMSLMg5BpVx4doHnm4IU84wGxb7s4rA=
X-Gm-Gg: AZFdTZcvdibaTxYRMxgAg308HX/mvyQc2bAvcrku0BrwOWoGUcEh/FMNm/H2qXnUQh/
 uW+2dWOq1KKHf5ISwXb2htKG/hgbgABSHkIwZNpVhFMe9cstFOajcyYF2Kt19sq1R366yaBJIj/
 YgCaC+kUyrzz66djXfRzJl8SA4UJson9w2poHqo7y2EvEvkK3UI/jApa9vrI/Jaa0KCFjZfbpvp
 cCs2fSFWfimb2LyzGruM0628rVuxaJUnJUA6oIE+HXn/BILU3V3hMwiZPKFKUSu8bzgJpLaOeoN
 FfzIZLNClv/5FRvuZQbf05Ydcs0xAma8Et0LYrxlwjHdFsuhSdnuHI8PyRbShBT4dEVnRWWUPgm
 TDon+GpKnqjBFM5wi55jSTh7cc/ecqv1wXbkMLOYDGB4of91ZxQX+ggxqH8xX
X-Received: by 2002:a17:907:e895:b0:c55:4d3f:44a3 with SMTP id
 a640c23a62f3a-c5577007a82mr356451766b.18.1796795866991; Tue, 08 Dec 2026
 21:57:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
 <TY4PR01MB1577751DC354447DE34402D80C9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
In-Reply-To: <TY4PR01MB1577751DC354447DE34402D80C9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Wed, 9 Dec 2026 06:57:34 +0100
X-Gm-Features: Aa3M54qKN92tPUDZdvcgmjZu-g-Ee1tz4d8EDUc2_oIRLqkiKXe4eJjOWlbJ-Kk
Message-ID: <CAC928HZ2mnDLCkbajW3wPsjtqSdQx8GoMHk+CwXPdO5JNkmVgA@mail.gmail.com>
Subject: Re: [PATCH 1/4] clk: rockchip: rk3308: Fix VPLL1 parent rate in
 rk3308_vop_get_clk()
To: zjm54321 <zhang_jia_ming@outlook.com>
Cc: u-boot@lists.u-boot-project.org, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Lukasz Majewski <lukma@nabladev.com>, Kever Yang <kever.yang@rock-chips.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Il giorno mar 8 dic 2026 alle ore 05:36 zjm54321 ha scritto:
> In rk3308_vop_get_clk(), the DCLK_VOP_PLL_SEL_VPLL1 case mistakenly
> reads priv->vpll0_hz instead of priv->vpll1_hz, causing an incorrect
> VOP pixel clock rate to be reported whenever VPLL1 is selected as the
> parent PLL.
>
> Use priv->vpll1_hz for DCLK_VOP_PLL_SEL_VPLL1.
>
> Signed-off-by: zjm54321 <zhang_jia_ming@outlook.com>

Reviewed-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>



> ---
>  drivers/clk/rockchip/clk_rk3308.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/clk/rockchip/clk_rk3308.c b/drivers/clk/rockchip/clk_rk3308.c
> index 97043b86..e0584cdc 100644
> --- a/drivers/clk/rockchip/clk_rk3308.c
> +++ b/drivers/clk/rockchip/clk_rk3308.c
> @@ -571,7 +571,7 @@ static ulong rk3308_vop_get_clk(struct clk *clk)
>                         parent = priv->vpll0_hz;
>                         break;
>                 case DCLK_VOP_PLL_SEL_VPLL1:
> -                       parent = priv->vpll0_hz;
> +                       parent = priv->vpll1_hz;
>                         break;
>                 default:
>                         printf("do not support this vop pll sel\n");
> --
> 2.56.1
>
