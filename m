Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34398606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 12:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OiCOAmbr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tAykmkY6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ABB756071E;
	Thu, 31 Dec 2026 12:28:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wj09sGPDmzk8; Thu, 31 Dec 2026 12:28:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 01D0560707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798720134;
	b=MKwZ+JjQFtzgGYjgnyKF2dejeSiwmjXIyBSc59XUnhj0LUylImlukGarmE9/fZklst5I
	 LpU0JdjwWDwiSP4Jmsb/sMFFMdAyl2izv9whHyLlxNZWpb0Ots3oa9Ny1B2cihyB/7ZIf
	 ZMTF8VJlj5eUdQiGGCcSBjcMCKVMiTyvx44amwGqHJ0gsYIGQIqNKQy9csBGqqbO7Rq3+
	 j3EK+bnCgRjAr0bYrL/7Cp5AtEctDWPIuZnL3G6BnftpIZXSv1oIZs3qKALZ2BNLeh0kN
	 WAL12x9Pc2itj2caQWwhFSuQzss0nrBVg9n99kYHz2k8FrMg6xbwj4lc0YnfKqhBkXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798720134;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EUMf5/qyp9rzIW+ZSnCa037zo363QB3DTveuPpgQ3hU=;
	b=Z/X7E7Gr+wIa0FcSBa0g2NTwTRhPT0/7NVjb0Tyv/cAdtIl4pu3U1kO3Obu0+SbULvYe
	 DIuVvSP5n9hKyKDN69FT6FKlAY7T2UVnTES4zahChZ/GgD8GeUjSj95z9ZIRQS5oGL/az
	 QmA0EVyVxc2FFwZR7AZpBuMQxx2H1vCIHScJQ0y4SfupvdaLd0CV7OmB3X3kjUdYeVs1G
	 CL9qmQoeTQUDIuCqNl8ceJA70OWXr+sy/ba3qmYqTxfp2NK1U4CBJvRdmJm0rBzkHEzEV
	 NS6/wDPJ7XQZrQCKqoYExXVZuaxVATKwpaFG+OEnIGr+zR95HYFKzDhlumRS5vqZvXw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798720134;
	bh=EUMf5/qyp9rzIW+ZSnCa037zo363QB3DTveuPpgQ3hU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OiCOAmbr1oheIqEtp9PKd22Y/GqujZGiQCw+twJjoBnSC1jG8Nyyoe3HKbEJbvK69
	 T3iJHrrAQVBCnlSaEWAg2bGtLFG6APrZty2dspku2Dk9cHNI4gXPhTTJ6UumJ6w0mH
	 I4JRPmu0AwJpP2Q7HU7iEQV/7/6q3kEBTv4fBOYXScm1Tr5HotbGpP+yQiytDEFmkV
	 082cJLdzq1wbFdu9R2IM4uSyviTUqdIRC73vJHY83/wBMPcngAe/zYajaoDS/AR/Xf
	 UFEKLuuKdfm9odWbAj2MICueX8g2DudkTTZX3blllTQw8l/b/inDi9zjaj1q/MvRs3
	 GAnNZ85t8kQaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 01D0560707;
	Thu, 31 Dec 2026 12:28:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DC2B0D7
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 12:28:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C204E4059B
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 12:28:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NlJhntf4hH2Z for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 12:28:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AA2034055D
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=tAykmkY6
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AA2034055D
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 12:28:51 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so910622466b.2
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 04:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798720129; x=1799324929;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EUMf5/qyp9rzIW+ZSnCa037zo363QB3DTveuPpgQ3hU=;
 b=tAykmkY6atmxyuquKqVb9eHIjlTwxEZCVYhC4ln57jFeDMearOyt35a7s6HI++4AzT
 cotKnx/OKvHFiLeeqqhN+n1wAO4UgQmT/dXTKA4LgyXDWifVzo8EeGrFUea256NQ/6v/
 oMYtLMAyS4DDiH8wtJ8V048EZbmIvJAE07dhUgJKFnweb9PpLn/PzWQsz9RuzOmdX/k4
 JEYPYJWVGDfSZWW3FjYEHHYHvMjGIh1tViG53N7JVQCQefB6d3YlieJFi+IfeaYLqiP0
 /GL79EIDTkczPJUayy/kzUE1tbRXA7cmvf5ToLoTjXfIleWFPrRKy5htJ94ksYrZqDrC
 1/2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798720129; x=1799324929;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EUMf5/qyp9rzIW+ZSnCa037zo363QB3DTveuPpgQ3hU=;
 b=Z97VdjaWLxHQ5lzMefJvM3ipu1Mw9IKEBDRIKy/zUi+VMm6pO2UZJuX2+f/mAR4r17
 CtixtC76abfodTDQh6ITRj1DvmdQS6k5ZLdWZcnhacBpQVeYqwzHz3MKd73iPLxvZ2gG
 744U9tlJjgcPZhEO2fjFOYgA09aTsrv035SELIqpTQP4+9nT5Xrk90Bk/KzEbMmaL1H0
 LKtDeZ3zHl4T7fLeGYm3TA/IpvWahpnfXWtljM6E+zb7+NIWJ59uofnLnLnjmie9poeP
 3Gj3cEIjEyz0nC3ZCXZK64GEQFWmPw9mO5IDW137hxRybCPz0h9+tBJq9X6HBKu4Q/Hc
 gjOg==
X-Gm-Message-State: AB4q+uEbd0km7WiD7mjliqGw8D+iINSRwwKDh8Q2CGRZitIarv9nTx8z
 Mafl3GNMiPHz6xegvBdVDlz+DpkodSMW/ibdV+Fx3A+e3W3ZXCkfnmRkV2u+DcsjClz1x2jj0px
 0HzqbfK0cIGMf6qFWu6OmCVJvkq1EIjc=
X-Gm-Gg: AZFdTZfU3fwrXDk+8nYEmNuMbOUsPntkINjNq7TcLV3xr4e7OIdQJYSg5CVKj0z4X+r
 /REuTXfJd0YfkOzHx7xpyHQICvSDZiVucFUtssAsCaGnKCO0z2XknZHJqgz5MMKDRG5225qkyVl
 GN1ApFaG37iT/VuOkIx9IxhMQ+klW5xiUweWN7rjFwd2fkvBd1yWddKBwmQN1G4MyoAL11zyNov
 Y1IAiETGljE0Te7aOjK4pBkhKVrInOdgdMRTbWyx0oBrTrQHBSTtXwmHfPHUTcrH3ot6/CGaEUP
 iWkdk4FYtbna0fAm8ZSQbZqtCdcPqFCDrEIeAWJm87NzmB5BH6H6ePuXE1V+7ZuO+GtvVxZv7TR
 4WDr9vnnfpekFKmmEe2Lw6YwH1P34Xv0Wc/rLHFuFMzDVA3KI8SxLrCdpjQ==
X-Received: by 2002:a17:907:e007:20b0:c5a:ad74:9c7 with SMTP id
 a640c23a62f3a-c5aad7418d7mr11798566b.25.1798720129388; Thu, 31 Dec 2026
 04:28:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
 <20261229-rk3128-clk-v2-1-77bba1e6501c@gmail.com>
In-Reply-To: <20261229-rk3128-clk-v2-1-77bba1e6501c@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Thu, 31 Dec 2026 13:28:38 +0100
X-Gm-Features: Aa3M54r-S-vMk8BI_X73MHZ4T7X32n9gG4bsj2TVQbXCOG7PM7hVyJeDepf2OMQ
Message-ID: <CAC928HZP=BSNyS3FZJq=fi5NSDoxFuf7Y4duJ3hZpOF_z9ft9w@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] clk: rockchip: rk3128: wait for the PLL lock bit
 to be set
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
> PLL_CON1[10] (LOCK) reads 1 once the PLL has locked (RK312X TRM,
> section 3.9.2), but rkclk_set_pll() loops while the bit is set. It
> returns before the PLL has locked, or never if the PLL locks before the
> first read.
>
> Loop until the bit is set.
>
> Tested on a Powkiddy A12 (RK3128) together with the next patch.
>
> Fixes: 9246d9e54194 ("rockchip: rk3128: add clock driver")
> Signed-off-by: Krzysztof Soko=C5=82owski <krzysiek.sokolowski@gmail.com>

Reviewed-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>

Thanks. Best regards,
Massimo

> ---
>  drivers/clk/rockchip/clk_rk3128.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/clk/rockchip/clk_rk3128.c b/drivers/clk/rockchip/clk=
_rk3128.c
> index a07285593..ab40ff851 100644
> --- a/drivers/clk/rockchip/clk_rk3128.c
> +++ b/drivers/clk/rockchip/clk_rk3128.c
> @@ -69,7 +69,7 @@ static int rkclk_set_pll(struct rk3128_cru *cru, enum r=
k_clk_id clk_id,
>         rk_clrreg(&pll->con1, 1 << PLL_PD_SHIFT);
>
>         /* waiting for pll lock */
> -       while (readl(&pll->con1) & (1 << PLL_LOCK_STATUS_SHIFT))
> +       while (!(readl(&pll->con1) & (1 << PLL_LOCK_STATUS_SHIFT)))
>                 udelay(1);
>
>         return 0;
>
> --
> 2.55.0
>
