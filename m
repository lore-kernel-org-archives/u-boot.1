Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA0A606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 16:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=V+ck2sL5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzVsTOqi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 52C5E6062B;
	Thu, 31 Dec 2026 16:06:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mmDivSYnofhT; Thu, 31 Dec 2026 16:06:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AF2C560707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798733218;
	b=ihRQ1QxU3ph3H9QBFtra6l1jxPeKQEIYgVgLLTYyl6rSHd5s1/L3bRLbCjTBpAwWyZcT
	 AqzpiA2U70Y7ghbr4m+CIxm2zwUW3n2Ak//afAsKKpQmoPJM7H+ddQZdP3gAz5d18Y8+U
	 ytGos1rBYK8tZFTMBTD3KspA64Cwiv6iJn8gzKWLSQ/j2Uf68OkcXfpRZormzeKnin9Wz
	 7Vc6/jgETzGhS0GGS+ccKep2u9okg5OvKV6soXktabVyyFASclG8JweiK15SgSWcvrc/m
	 tAG057zVx8udBnIPVgRyPanN4GvhROT3RdQV3kRHGQaqrCE0gSgWrPQlYil+mA0lNxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798733218;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=4Sb8NHRk7vkFCHLugMHEy/aJXbXkYGB3gzXsiS160pc=;
	b=CPzx1rPzLHeub8eq7ZLgvZ2Uqr+fFgJ1/5k5SrsM4zrGKp5cXVysGsPW99QopZLfr+eR
	 R7wRfX948UuXZxcniduVncNZfzqf8XKaBZJOoAxd2LB83IsPbVqtaGk9+iYsIxMcu2xuR
	 V7L/am2vZnvtjzDlrx9F0ntJs+SjRf5MsAiYy6NzA+VPKevDq92lNa4TJPogySyb4d2SZ
	 nDApr/K/KkRKyj8uJPELUfTtDOqBr7mYe13f4Sqd7mU+F2S15ob0YLUnGss9vpA6SU6PB
	 m3Q3FJA8plKvnHM14jas+fGbCMEzthDlrqlgEzdiXTVkTBIqoh9vakPKCOYCqXYis8w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798733218;
	bh=4Sb8NHRk7vkFCHLugMHEy/aJXbXkYGB3gzXsiS160pc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=V+ck2sL5ATmzqVsGOk+eFVeCQM1Dpf/nd8Ri1VYZqIr2l0BjD3xN/QbK94c/GYscv
	 a+8gJIPgqhC1rUJbPMWyogdmKBhUTwdKxrNnKrje9YjsP/WD2fc93WTVbo/YHLfSGR
	 mnpJ65GFFyR1n5ZXsWgWLh2CVqKgHLNPcruGNV5Soonrmeh4knj2tcOweLkjfNSJbJ
	 mFkHDBMCpF30sOe/s57yXUX4Vtanu2GEqLGrTiKQ3B+KDIfQ8PqTxWM/QLz6KR1lQN
	 CQ6p4JevWFE6P8Ou576Njg5IkoJbg3fJSq7zx2W/UB4JTSMkn+0Y472MFxIpg02Yug
	 g8bA0XxYZTETg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF2C560707;
	Thu, 31 Dec 2026 16:06:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F3A343
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:06:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1C8894018B
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:06:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KzUOVEuGvj6l for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 16:06:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 28B4A40074
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::630"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=nzVsTOqi
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [IPv6:2a00:1450:4864:20::630])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 28B4A40074
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:06:55 +0000 (UTC)
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c59f8a10782so928894166b.2
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 08:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798733214; x=1799338014;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4Sb8NHRk7vkFCHLugMHEy/aJXbXkYGB3gzXsiS160pc=;
 b=nzVsTOqifgokWQwMqtAWOJ3H+MeT38MdP/+lBMp3zKz8Yc6EI8mfMYk6e+W8Y4iW2r
 gzxprb6ziUq8Lc3mxAdgWQchpPUYUQZLo+MFqKB89QE/pq1dNYmwL7iVpc1KhyQuvJAj
 jGinYOoEfxNC+3FuNJN5zT6HxSTUwzglA88+FsCw4wjH0xndeJN/ewYjPrKx3p/k0BR6
 o6dy8dAyV4HpGWauusOcmLArvfATGFY7AblYsKOjFPd5UxeOcrrkfkxb8pKVuAexe5RT
 04yOdwsBsc+Wq3yBT+JJDXTb2n6scU5gGl3l3ZNxNS+5AES799iSIJuw8SrFIVNrD9TK
 qbwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798733214; x=1799338014;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4Sb8NHRk7vkFCHLugMHEy/aJXbXkYGB3gzXsiS160pc=;
 b=yI9mqsA9o1qoE4Wpk0J5r+UyWq6+JpX0hgmFGoyS6kZ4nunnIU8u4lZ2JekJ/naAdV
 hdQdl+M3dZlgUfv3gd6uENoZcXNYh4YKjldSFb6enIUxcYT8nsMM1eyqzi8E1/Yu4HpK
 AQOvkP0fGlOjH1WuBAsKnTGimlarHBdcsetvzGROs/8/M/8sONVs/8ZLxMtEIdcDtG3E
 BhgXXlOyN+JaWySmbAkPRwwKJb2dBX3I+vL2lCyY40pFl7PgG6jCmOiZ20jBkGOUdeWH
 kWSdBKf27nZCfwxdLhduxz21yzxRVqlJ5BzYHuBL29VGeP/Wx077WvzTsUcLXX3XzoYX
 7vaQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHzaEKO4DYUom3cMck+g/bG6z9lGTZ8U+TgCp7VAuwbgxb6HicHJ/afmdS69wx18yroTbHBWRg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFpJ/DFJ8tM+ThEbK7g0I21S7cSiIkrvHDziikOIcPp2IhMf7GS
 TKh/tqHnoC7fZmsPXGznLKshOQUm0bkLnj6liHX2jUvBCVtUWamNJuLZs/qZFvndJSk/qQxjWbD
 BYVWXYA8gnYmnvL6rO2LE5VEi8FQkRq0=
X-Gm-Gg: AZFdTZemIwDqKSG9c3pXhLCsn+5+a74D5HogN1/11yJr/a4TFcs9VrVGlK5aXN7SuAN
 koFY310sMhmIdKuEek8g4/uJBTDFi/188wvvCVIoCz56Qq88d4uuZ9qw5CFC4d/SSA9O98OBTfr
 9ccKAYfgFhOHrv3dAx/yndI5XJLBFBpR0LTY15TnNeL6g32t7Aux8DBYgJGIojvd9YdFPD64gMT
 T4TGipEo0Zl1ZkaE/uuNAYXL/183CK6FKOG0W346OxjEMJaRwPsjJgALIcU8PLE83KFFPjpRcy6
 y+kGCdBGAYfYLA4HWcSMw203PWPqRg3f0mOfd6ZJY3Ve/Nm/6ZfolazkR6YjYpML/OrybNBV6ia
 GGDWwBDh/4iIkHfFtK3oejXwV7+lyrY6BQmcEopij2bjyM8F6RGFg6lLkTf8=
X-Received: by 2002:a17:907:3f04:b0:c59:dbf5:ea21 with SMTP id
 a640c23a62f3a-c59ea80f02amr1572058366b.36.1798733213650; Thu, 31 Dec 2026
 08:06:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210020009.323501-1-pmazzini@gmail.com>
 <20261210020009.323501-2-pmazzini@gmail.com>
In-Reply-To: <20261210020009.323501-2-pmazzini@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Thu, 31 Dec 2026 17:06:42 +0100
X-Gm-Features: Aa3M54qaeoTZIc984uhiMONLnSsuJfKiRRrJPEvA6pH3SZwvqGou0F0UIjYgPdM
Message-ID: <CAC928HbkeU8H0L_60PNtnQjc03K1M_qfYwHXwctGUpS2H96H_Q@mail.gmail.com>
Subject: Re: [PATCH 1/3] clk: rockchip: rk3128: Handle the MMC card clocks
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Quentin Schulz <u-boot@0leil.net>, Lukasz Majewski <lukma@nabladev.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Il giorno gio 10 dic 2026 alle ore 03:12 Pablo Mazzini ha scritto:
> The MMC controllers set the rate of their card clock, SCLK_EMMC or
> SCLK_SDMMC, but rk3128_clk_set_rate() only handles HCLK_EMMC and returns
> -ENOENT for both, so the controllers cannot set their bus clock.
>
> Handle SCLK_EMMC and SCLK_SDMMC in rk3128_clk_set_rate().
>
> Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>

Reviewed-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>

Thanks. Best regards,
Massimo

> ---
>  drivers/clk/rockchip/clk_rk3128.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/clk/rockchip/clk_rk3128.c b/drivers/clk/rockchip/clk_rk3128.c
> index a07285593b5..0e0b0312c29 100644
> --- a/drivers/clk/rockchip/clk_rk3128.c
> +++ b/drivers/clk/rockchip/clk_rk3128.c
> @@ -326,6 +326,7 @@ static ulong rockchip_mmc_set_clk(struct rk3128_cru *cru, uint clk_general_rate,
>
>         switch (periph) {
>         case HCLK_EMMC:
> +       case SCLK_EMMC:
>                 rk_clrsetreg(&cru->cru_clksel_con[12],
>                              EMMC_PLL_MASK | EMMC_DIV_MASK,
>                              mux << EMMC_PLL_SHIFT |
> @@ -520,6 +521,8 @@ static ulong rk3128_clk_set_rate(struct clk *clk, ulong rate)
>                                               clk->id, rate);
>                 break;
>         case HCLK_EMMC:
> +       case SCLK_EMMC:
> +       case SCLK_SDMMC:
>                 new_rate = rockchip_mmc_set_clk(priv->cru, gclk_rate,
>                                                 clk->id, rate);
>                 break;
> --
> 2.53.1
>
