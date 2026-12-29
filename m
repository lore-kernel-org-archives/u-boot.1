Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7116C606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 10:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=czJsKtq7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMYrL1NI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3137D80B7F;
	Tue, 29 Dec 2026 10:19:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u66zi5VmW2iB; Tue, 29 Dec 2026 10:19:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5473E80B36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798539597;
	b=JFxdliECUejH+D3PRAxxNNDYB4uHQ2vwEKKGsbpT0yAKuyB+Aozed4R7rO1VmBQjHR/D
	 PVq0BPiAamXoDY/dyEkc8HMVTmDcNj6kyRQBPf/uOb9JCuR+jmNlqPZBlArvfX4gvKVLz
	 scJYTOCoztG4G8EZmJA5DjqBo1+N2nJ5u2JvGMOznZTRROmKzNKR5aofKO7O2711f3n0r
	 tiOKKZCohIoElHPNQR84uyV/zMZFISr7LVVRH575AGw0tCQ+T/a/ARnxg/cv9BUBTOPOs
	 Sm0AU/AMVVdjkJtmyw4vKuvn2JSnQviDLCcu5VzwHj228x0yGVoqdxE6QsMWlB6jjfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798539597;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jbB4WXyXu0qLrDFlPRGpv86jmCzga0UmwpaEcN4+2mc=;
	b=h4ukxnRsEQ+uRwfMrhRCY99Pk1JSFSHcklq95UbJwJ+SUc/p3+Q6eHj4mF85m/qG255b
	 djB4zhZ5kX0M/oiw+td1pqx/Z2j99WkY/w9sh3MKcXBMFPu5fe7pZgLnHcnY2kjTJJD/W
	 LRjga0qrpNWclOVUKLtBh8utlq0d/x+6kuRgYlobesoESqz/jD8MCdqZ2GmLQuI80uX3O
	 GsaHuT2Cldksgr2GCrYC4qlC86hPGa5AiulRfkurRRM8TsjML50oxkCg0Gw8Oc+DErmgD
	 FeR4hZow9jiDtKFfBWtQ16GHQiTjcRwLQE6/2625XjOSHv3wdsTzInSIjxy5ihwEp9w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798539597;
	bh=jbB4WXyXu0qLrDFlPRGpv86jmCzga0UmwpaEcN4+2mc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=czJsKtq7MuLrQxl9B1p4UckX/9+3IxFCamlb9HalCqbA3FxE7+c65M/TUeM+tc9j6
	 RVaXSLvd3Ve+5yES/ejifc4/gtRmW++cqURb1coDzCUKCe35EKi6qm56AiSEkuFJV7
	 EBli1bCkADdA98b0dUOFBfEmep4RVc+AwFk8r1XtwBvb/Wf+lveNvvMMO3nJtbDTAw
	 o9qAE6EjUrqX1CHyja8atuJx7vJOGwiZnbXwrndpPuEbIulnmUSZfGwUmwnHaznK6s
	 R3phawulc9IlJzfUJ7tmgJ61Z5+oEvFhuQQl11L3gtDP3uv1lKEEHrRpcqj7yCmowT
	 V9FAjafKoH4Uw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5473E80B36;
	Tue, 29 Dec 2026 10:19:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 916159D5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:19:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 75F0C40087
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:19:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q5C2oOvBStg2 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 10:19:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 37B244006F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=VMYrL1NI
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 37B244006F
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:19:53 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so699297666b.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 02:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798539592; x=1799144392;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jbB4WXyXu0qLrDFlPRGpv86jmCzga0UmwpaEcN4+2mc=;
 b=VMYrL1NIeQJQJ2MzccE+oiPwiZtc0kPvRgP86luwvhmQ+G9VV/8svhDh1/R2aXIqQG
 G8dju6AuaHejfrLbPcxGrT3roIBW4Svuw84FtIMucttdtSHuDbAF0FRk0l3VthX25m8d
 FTg9VODbInAFz3uU6K5RaqDT10xyh0oS5URCPfnoDtLVGkyVP1TcJgv4dwsk7dSk+vz4
 Nn7j76RHQg3+698jkFk1aPRhAdGhF/a2qMl6ay0hSaXZOy9w9IOTV/F/hPOrx48KMdVb
 Ul926wfuV1whK7bFahFkziFT7SL6vv+NNRFINcVmS9YF4uihBjTzZ9fK2trbcmend3cT
 uWFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798539592; x=1799144392;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jbB4WXyXu0qLrDFlPRGpv86jmCzga0UmwpaEcN4+2mc=;
 b=matCRPLk2Q4Xf3ASY6jH+M2zaWAIEblbSUAdP1teNYIM2DsHggjgK+Tvz4Ur2E+1T2
 SXeKlwaNg9LLEngKZqUoJYTz4qk/8nDHLmPbYJTGWz61D9VCX9uqjts3+TPLU+aNzwp+
 N/9XnnVF5+fOhkAAEG5rTgnq+kWnJx5VGN/5YFh6aCBWm5dFCaY6A02niG+bMzSAKjBx
 A9WOZwFikDOErHj2BGJlYfxeKcN/Jrvpztfw6yet7rUvLMT3VLf+zUxV0sRColL4h+Yj
 tAo55moIWfqwV1CO+aK9EvjISVKgHKru2lrOAb0Yp11hohxXCYVCNo0sOuWGmKMixSMQ
 A3GA==
X-Gm-Message-State: AB4q+uEbQ/x0gNC+0cvUI0CRUXbZ4gdOemfN8RAH8g6jW0kNfeouUYMv
 YRyK7sVPE984+HcYVScRi0NlkgbWi/mBhtU3WJimyh+pLphktYC7JLSj5APlS8EbxwpQaJnzg4I
 LSrd45LSl+Zhow4dEjYRmGepiOpaARU9nVJP1toI=
X-Gm-Gg: AZFdTZeL8w8xNM1FCvRBZOaLIqjb6fz+Zjpms8aCuatXaYzvmi+VdVcr3fwUBlhYU7V
 WQ/h6S+Zqw3OUy5AoR3buP8CsrpR1PZe4FPJ+vZOOSxOP8aPvU7TlQVDPNLn86i3cHgonB2iRjG
 EOKpAL0hX+EYQ2sWwWILtXzroE8mvobIcVIFQ+VBLXmBGS46LwkMvxTSc/AiS1s/4+ZBTjf2iFW
 +MAyLKGJTnTv3aLxXQVVoqAPHBuinARo1kjUjDJbtkHFqd3rGu1By/KJwV3RHYwbgB4uRdasocu
 BrBifCizlSJCWHZHMW0TU4uxSRUyJeyz414eH+4cjYXBhVf214JefM2ifBeuui9QG5iHRWdFvR/
 b/kTBfmmAi0lcgrNxDke+f+6BYqB7Xe0b6R56L7a2jUREA98ZrWcNwN55QA==
X-Received: by 2002:a17:907:94c8:b0:c51:24eb:e5ed with SMTP id
 a640c23a62f3a-c59ea946c5bmr1267350066b.42.1798539591518; Tue, 29 Dec 2026
 02:19:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-rk3128-clk-v1-0-78efd49b3acf@gmail.com>
 <20261221-rk3128-clk-v1-1-78efd49b3acf@gmail.com>
In-Reply-To: <20261221-rk3128-clk-v1-1-78efd49b3acf@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Tue, 29 Dec 2026 11:19:40 +0100
X-Gm-Features: Aa3M54r13Bfh6dQmQpKt68hCPyq4593EVjuz9jyq9FbylWI0gYhjYtzEGq2fSoc
Message-ID: <CAC928HZ4p4WfUBWBgRggdsN2RYQZjnv4JTFKJDpHZxM5XEvqzQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] clk: rockchip: rk3128: wait for the PLL lock bit to
 be set
To: =?UTF-8?Q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Lukasz Majewski <lukma@nabladev.com>, 
 Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

Il giorno lun 21 dic 2026 alle ore 15:33 Krzysztof Soko=C5=82owski ha scrit=
to:
> PLL_CON1[10] (LOCK) reads 1 once the PLL has locked (RK312X TRM,
> section 3.9.2). rkclk_set_pll() loops while the bit is set, so it
> returns at once while the PLL is still unlocked, and it would spin
> forever if the PLL locked before the first read.

This bug also affects the clock drivers of other Rockchip SoCs: RK3036 RK32=
2x
RV1108. I looked at the TRMs in the public domain and the Linux kernel driv=
ers
source code, and can confirm (but cannot run test on hardware). I wonder if=
 it
would be better to fix the missing ! in all these drivers in the same serie=
s or
in a follow-up. Would you like to provide patches for the other drivers as =
well?
Otherwise, I can post another series myself, as you prefer.

>
> Wait for the bit to be set instead, give up after 1 ms, and return the
> error from rkclk_init(), the clock probe and the VOP clock setter
> instead of ignoring it.

In any case, I suggest splitting this patch into more commits. The first sh=
ould
contain only the fix, i.e. negating the while-loop condition:

 -       while (readl(&pll->con1) & (1 << PLL_LOCK_STATUS_SHIFT))
 +       while (!(readl(&pll->con1) & (1 << PLL_LOCK_STATUS_SHIFT)))

This commit should have a Fixes tag, too. And a second one with the other
changes.

Regards,
Massimo



>
> Tested on a Powkiddy A12 (RK3128), booting from the SD card, also from
> a cold power-on.
>
> Fixes: 9246d9e54194 ("rockchip: rk3128: add clock driver")
> Signed-off-by: Krzysztof Soko=C5=82owski <krzysiek.sokolowski@gmail.com>
> ---
>  drivers/clk/rockchip/clk_rk3128.c | 31 +++++++++++++++++++++----------
>  1 file changed, 21 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/clk/rockchip/clk_rk3128.c b/drivers/clk/rockchip/clk=
_rk3128.c
> index a07285593..80d33c68e 100644
> --- a/drivers/clk/rockchip/clk_rk3128.c
> +++ b/drivers/clk/rockchip/clk_rk3128.c
> @@ -41,6 +41,7 @@ static int rkclk_set_pll(struct rk3128_cru *cru, enum r=
k_clk_id clk_id,
>                          const struct pll_div *div)
>  {
>         int pll_id =3D rk_pll_id(clk_id);
> +       int timeout =3D 1000;
>         struct rk3128_pll *pll =3D &cru->pll[pll_id];
>
>         /* All PLLs have same VCO and output frequency range restrictions=
. */
> @@ -68,9 +69,12 @@ static int rkclk_set_pll(struct rk3128_cru *cru, enum =
rk_clk_id clk_id,
>         /* Power Up */
>         rk_clrreg(&pll->con1, 1 << PLL_PD_SHIFT);
>
> -       /* waiting for pll lock */
> -       while (readl(&pll->con1) & (1 << PLL_LOCK_STATUS_SHIFT))
> +       /* LOCK is active high; allow up to 1 ms for the PLL to settle. *=
/
> +       while (!(readl(&pll->con1) & PLL_LOCK_STATUS_MASK)) {
> +               if (!timeout--)
> +                       return -ETIMEDOUT;
>                 udelay(1);
> +       }
>
>         return 0;
>  }
> @@ -139,8 +143,9 @@ static int pll_para_config(u32 freq_hz, struct pll_di=
v *div)
>         return 0;
>  }
>
> -static void rkclk_init(struct rk3128_cru *cru)
> +static int rkclk_init(struct rk3128_cru *cru)
>  {
> +       int ret;
>         u32 aclk_div;
>         u32 hclk_div;
>         u32 pclk_div;
> @@ -152,8 +157,12 @@ static void rkclk_init(struct rk3128_cru *cru)
>                      APLL_MODE_SLOW << APLL_MODE_SHIFT);
>
>         /* init pll */
> -       rkclk_set_pll(cru, CLK_ARM, &apll_init_cfg);
> -       rkclk_set_pll(cru, CLK_GENERAL, &gpll_init_cfg);
> +       ret =3D rkclk_set_pll(cru, CLK_ARM, &apll_init_cfg);
> +       if (ret)
> +               return ret;
> +       ret =3D rkclk_set_pll(cru, CLK_GENERAL, &gpll_init_cfg);
> +       if (ret)
> +               return ret;
>
>         /*
>          * select apll as cpu/core clock pll source and
> @@ -234,6 +243,8 @@ static void rkclk_init(struct rk3128_cru *cru)
>                      NANDC_PLL_SEL_MASK | NANDC_CLK_DIV_MASK,
>                      NANDC_PLL_SEL_GPLL << NANDC_PLL_SEL_SHIFT |
>                      3 << NANDC_CLK_DIV_SHIFT);
> +
> +       return 0;
>  }
>
>  /* Get pll rate by id */
> @@ -417,7 +428,7 @@ static ulong rk3128_saradc_set_clk(struct rk3128_cru =
*cru, uint hz)
>
>  static ulong rk3128_vop_set_clk(struct rk3128_cru *cru, ulong clk_id, ui=
nt hz)
>  {
> -       int src_clk_div;
> +       int src_clk_div, ret;
>         struct pll_div cpll_config =3D {0};
>
>         src_clk_div =3D GPLL_HZ / hz;
> @@ -439,7 +450,9 @@ static ulong rk3128_vop_set_clk(struct rk3128_cru *cr=
u, ulong clk_id, uint hz)
>         case DCLK_VOP:
>                 if (pll_para_config(hz, &cpll_config))
>                         return -1;
> -               rkclk_set_pll(cru, CLK_CODEC, &cpll_config);
> +               ret =3D rkclk_set_pll(cru, CLK_CODEC, &cpll_config);
> +               if (ret)
> +                       return ret;
>
>                 rk_clrsetreg(&cru->cru_clksel_con[27],
>                              DCLK_VOP_SEL_MASK | DCLK_VOP_DIV_CON_MASK,
> @@ -558,9 +571,7 @@ static int rk3128_clk_probe(struct udevice *dev)
>  {
>         struct rk3128_clk_priv *priv =3D dev_get_priv(dev);
>
> -       rkclk_init(priv->cru);
> -
> -       return 0;
> +       return rkclk_init(priv->cru);
>  }
>
>  static int rk3128_clk_bind(struct udevice *dev)
>
> --
> 2.55.0
>
