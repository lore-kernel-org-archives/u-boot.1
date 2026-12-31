Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916F2606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 16:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yx3VHyOM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgLLfN5J
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ED82360707;
	Thu, 31 Dec 2026 16:07:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AIn7bQ1Dntzx; Thu, 31 Dec 2026 16:07:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 66BE06062B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798733275;
	b=nE99p6GjuDWNz7WTvbKaEyrJoJZOAI5LXbwesCMaECoVijDEn2Mnr5N1GIv35dWUJQMH
	 mkut+W9THtLpe2ahINoN4+T2TlbdOWPCv9c7INap4bqKDCjzdTj5cmWsM1Lu1TqRdpP+b
	 Sj/vuuvrmwKhBeP1+Hszoq07dUe96IG6z6n+OHjuZrpKjEFDxexrMEZ4slS4j6PH+2Lll
	 lLiZWGVfQHV3iZO61rLiFaRzlQngK/N7Kz2bbO/LYbIm6O83o31ghzufbkUdARB6AK/cc
	 ro98eYeHV2f1ehwnX1WIvt3LgnYAEzo+HAQSSQf66W2XAkqpqOcXGBJXD2f2XCbnYzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798733275;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=itLMjVUXZ/G4cSGLe2rkSYVgTBfMiY5CLw1G0HFYgaE=;
	b=UHKR/6MQZrJmJfELIdxq8NdGf+/HW2QvyKScv9p89htN4FKv2NxcGez8VOhV5P8y6+u7
	 Nbsz00CR2lfThPfPcQYuml9uteyW/c7oc/wnesU3YpLk5KfnnwePzV6QLv37mRet1UO5E
	 OjFlX+uJlPl+LqtUtGrbSP1pIQlZsvlJ3XuSEZ/8GwE5vsxKm7LRrDfjeDOeQG9uR80/G
	 /qsT7DTfjD24fBlyo4t/9hEijUHMZijBpislefzfgM2Jnd/A2NrJP2Fjk1SslTCCsoTfG
	 AmSrjGt7T/fa/Ye2cEWQ4kF4k6HMsIrfd7BiUjTUw2fB44iSV3RbyxreBPc6r5KQyag==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798733275;
	bh=itLMjVUXZ/G4cSGLe2rkSYVgTBfMiY5CLw1G0HFYgaE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yx3VHyOMLZOwsOfMD+m4khcIqtlIg0l7tFlbNamyqVR22wpwEb8avlRzdGydUInGm
	 0iepo9MOQlcgu/2lqjafsjrH5KRNqJxNveXUdF/hKqwITrDqfa+GEJ/a4AqDSbKgIb
	 dvPM/+nRP08h2/egZ/00WcDKQkO8LyicKEGj1Sc2FP7spi6JdyUMeMtBpO4S6bq7zy
	 Juc+ogjAEPgk1IQMiwSz2m9nT5V6qs6bhdue+V5J2538Y2GNknBt0215Dwf2oUOZDs
	 hlcyNcFQIHq2LemDK6vCbU6Ai4KyQPdoKF1NMzTYNIulrpiWnhJl/tf1x2OwaI/nLq
	 J1zc2l4ehEYWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 66BE06062B;
	Thu, 31 Dec 2026 16:07:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C0F493C4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:07:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B226640608
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:07:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2QVVANMFuBKx for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 16:07:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C293440422
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::629; helo=mail-ej1-x629.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GgLLfN5J
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C293440422
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:07:50 +0000 (UTC)
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c599d98db65so996207666b.1
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 08:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798733269; x=1799338069;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=itLMjVUXZ/G4cSGLe2rkSYVgTBfMiY5CLw1G0HFYgaE=;
 b=GgLLfN5JcIr6xpAfl4NJz2cd4Fg08LRRH3VBlPclDSiLqoJV1Y9uVQbB3xTmvvzTFt
 y+rx0VnhNjtveOIgTG0rwUWOPYBO3Wm6MHe1EOwIy7ewQeSYudqZ4/zHad9VqfZHrypN
 eWeZ1Hf4l8jnzjfalqAbv6XIkAmNr/fdEMw9RSY09Cemr6mNz0w0XiP35z9dg6quejC2
 e9CEpt5vTCH+B+/3LGQFGJYrXlIiIDE07EiCl1MPvRWCjTfJT3FKyCGHfEZpWxISDLiU
 eB7aDaTzU1xRbsDeCbQzDTyXJjbKuA7PEW2VqSm8hVqTGaFjV2E/rAPvrE8IzM9VdFEh
 8K3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798733269; x=1799338069;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=itLMjVUXZ/G4cSGLe2rkSYVgTBfMiY5CLw1G0HFYgaE=;
 b=Ekaa9PFs9juRL9yZVByWGmwFCoTbx+wdGBPegTI11x3u3mHq/9Kl9HYkLjFnCwr1Dw
 2xYSgTxwsgNuP79UA6zEIjkmMqm+C5gvxnyele6rNVAq78+IxYHpPxOt8auF+WrtQ4mZ
 BVM+LI8i2sA/SaAi5T5pmUJA+FbtCS6F/iOrMQeF55vxAXkZprPEv92ivzRcA2o1mzUM
 pKFheZCT71ZzxN84xe41ZpqzBoZL0HTUmsiO4kKMYSLFDwqCLM/5Pg2EVeoUQaPwHmah
 mrRyTQcWp21kXx95o7asAGlAKUhEB2ctG7F8Wf+Tm2ilfRakzF+FcKMwZv1y1rudJ9HT
 nSmg==
X-Gm-Message-State: AB4q+uEa8uCIHTftHR9uzRLQx42c6XDqy3Sw5T/lC8JzSqNjLa4cAyAK
 +PztthBv4VroBfUk/rRC0nMSeZs4ZgfUkHtNzGtfnU4GFAIKOnnoZuqqnJ7uD7RR5GDl9MAGKBz
 d4zZZNpKQPG4HVxmX7SJ+h8yuqRsz9x0=
X-Gm-Gg: AZFdTZdSc1OagleYDIlJIiy7cVWPvpuD7HxJraVb3xIJJTuLswHdaTuTD+i6d+Nv7aO
 KbSan34fzaopq4NXjWb60yDWi9rSz0Y0pks7nf7ON6Uqvelv5gvMRO1O7OPgw49KG9UWvtEQUai
 disdzCWeYnjlOyNE8M4GbZM5+Ngnjjh0Gph2GhMIWVKVyL7iQfX/CPUwKhRAevqD6RtRuZHMhQg
 vjuBLZyf5t4EjKuqnHO9OuqBY5nZ3jjDjSEF3k8KL23Xl1cbhOSjqN8odBsB7axdhgg4klZxPwy
 0FY1EuwH3GVf6kNUDDY67Mx+uw23jPqHjMgiBbX60ZXoxgxbm+iP9obWcNSUbFidH7RIQYQFzer
 kSROxsKEJq2A7UlnPPPILTrDlc4rMqNUCf8S7bNXOiNTYGq7Akl3FmjLtxg==
X-Received: by 2002:a17:907:cd07:b0:c53:8d44:8acf with SMTP id
 a640c23a62f3a-c59ea81665amr1780050866b.27.1798733268915; Thu, 31 Dec 2026
 08:07:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
 <20261229-rk3128-clk-v2-3-77bba1e6501c@gmail.com>
In-Reply-To: <20261229-rk3128-clk-v2-3-77bba1e6501c@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Thu, 31 Dec 2026 17:07:37 +0100
X-Gm-Features: Aa3M54qx9lc8wHoYQfxhHW_tpT-aaBjtJ6HOlfV3DzD0hvGZ97sheB2bL8lRm88
Message-ID: <CAC928HZOg1z+v5_ZB-O8QHJmKJZB6HYRES71R8OM3hn0h-PLNQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/6] clk: rockchip: rk3128: handle the SD card clock IDs
To: =?UTF-8?Q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Lukasz Majewski <lukma@nabladev.com>, 
 Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>, 
 Pablo Mazzini <pmazzini@gmail.com>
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

Il giorno mar 29 dic 2026 alle ore 18:27 Krzysztof Soko=C5=82owski ha scrit=
to:
> rockchip_dw_mmc sets the rate of SCLK_SDMMC for the SD card, but
> rk3128_clk_set_rate() returns -ENOENT for it.
> rockchip_dwmmc_get_mmc_clk() then returns 0 and dwmci_setup_bus() fails
> with -EINVAL.
>
> Pass HCLK_SDMMC and SCLK_SDMMC to rockchip_mmc_get_clk() and
> rockchip_mmc_set_clk(), which already handle them. Add HCLK_EMMC to
> get_rate too, as set_rate already has it.
>
> The set_rate change was tested on a Powkiddy A12 (RK3128), which loads
> Linux from the SD card.
>
> Fixes: 9246d9e54194 ("rockchip: rk3128: add clock driver")
> Signed-off-by: Krzysztof Soko=C5=82owski <krzysiek.sokolowski@gmail.com>

Reviewed-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>

Thanks. Best regards,
Massimo

> ---
>  drivers/clk/rockchip/clk_rk3128.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/drivers/clk/rockchip/clk_rk3128.c b/drivers/clk/rockchip/clk=
_rk3128.c
> index 291a1cbf8..240bd1c22 100644
> --- a/drivers/clk/rockchip/clk_rk3128.c
> +++ b/drivers/clk/rockchip/clk_rk3128.c
> @@ -496,10 +496,16 @@ static ulong rk3128_vop_get_rate(struct rk3128_cru =
*cru, ulong clk_id)
>  static ulong rk3128_clk_get_rate(struct clk *clk)
>  {
>         struct rk3128_clk_priv *priv =3D dev_get_priv(clk->dev);
> +       ulong gclk_rate;
>
> +       gclk_rate =3D rkclk_pll_get_rate(priv->cru, CLK_GENERAL);
>         switch (clk->id) {
>         case 0 ... 63:
>                 return rkclk_pll_get_rate(priv->cru, clk->id);
> +       case HCLK_EMMC:
> +       case HCLK_SDMMC:
> +       case SCLK_SDMMC:
> +               return rockchip_mmc_get_clk(priv->cru, gclk_rate, clk->id=
);
>         case PCLK_I2C0:
>         case PCLK_I2C1:
>         case PCLK_I2C2:
> @@ -533,6 +539,8 @@ static ulong rk3128_clk_set_rate(struct clk *clk, ulo=
ng rate)
>                                               clk->id, rate);
>                 break;
>         case HCLK_EMMC:
> +       case HCLK_SDMMC:
> +       case SCLK_SDMMC:
>                 new_rate =3D rockchip_mmc_set_clk(priv->cru, gclk_rate,
>                                                 clk->id, rate);
>                 break;
>
> --
> 2.55.0
>
