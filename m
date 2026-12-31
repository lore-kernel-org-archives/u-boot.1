Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F297606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 12:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DpALG8lT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iiHIJdqt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D37B76064F;
	Thu, 31 Dec 2026 12:30:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rBx44BJfB8ut; Thu, 31 Dec 2026 12:30:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 038126071E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798720247;
	b=Qc0JD8As8BUjccun9wWAvnyUhJFonZ3wx/ytbTEE8Yrt1c7S6SLWywJKxgD+W0BnhxrL
	 SU6NcbSG6iIi13htzmjtCmwL+Uoe0LtknY7xaJGOM++NK7pUS1ppBSvx3Ve5nHmfvYxAP
	 SbkWVczOfOrmIMI18Bj3BZfgoq+/eMvvxsU81tDFgIxDQ8uKFMuFidR+UHC7jtpHvGs+K
	 Dj6R9mLVRHjAz4mlWO073IwifJdygxm7Fa0Fvjc/UPraag1YmvFfgCO+wdWEVf+3pdpmk
	 LXqg352QeZlO3+TtbA5acw5NEExEUk5eaYlPlULF7BVn//Cb8TBqc33tL0k+TvxPj5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798720247;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NIUxuwxxmwz0sWeZIba6iYYEq5pbbP8ur5wRUBBhXuY=;
	b=hIzr7TKZwAwG8sWXnqncGWEg8BEYHszjWxRNjlFWAxR8lyMoTGWLcSAS/3OzqtgaBxJa
	 PI9CLSacpj9HASqv8/qiuBTbqflpyTJ2aIPnzNHzAZxdkRoZQ/oMgz1aIh9WDEdiAesKk
	 kxE8dFzIAhwJh7bi3szS8Y/JgJl3WDdUWHRGS6OTmU4f9iyI8AeG+B+K8XJaHafkoeIXG
	 x7E4VXzckTrCo4P3bC2B85QzQ0N5v255FJWf34cw6eu4kZnoiyGYtHRV95fVUsI9fDS3/
	 ltHWdl7H1RNoDDq1fGFjHiDPJqPGBd5Lsusr/wIxp5/uwfLHXf5D8ZqTvc9ZRU5TcZw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798720247;
	bh=NIUxuwxxmwz0sWeZIba6iYYEq5pbbP8ur5wRUBBhXuY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DpALG8lTlzt9WjUUvAQ4ZR+a4n1u5MCytQ6NW6rxKSXn4NrTiziVaY8WRqJJ9UAKJ
	 I9p74B0WcOiX5x6FLPst3uDzf7sPBKsA9oqzC1oB2bOOdrEI6avfkNZm/eUgIPzbvb
	 pHCIQ3E54w3cGKfze5L4fYBocD+h9CEaQFjGa0E7sna4qS8RRwbZzZ+1y6XARpvvUO
	 PuHp3aK4ORTuB9YELd1jgxDtjmwhqOBdV0iAic1vbhYT2cb0DLQc2fIIf8ToXcJ4J+
	 z6Pg2+sEDCmU79bEfPq7VwPPVWI+KZ8gKPTynmogaI/m+VrZICO7es1Rz72Do9028Z
	 JW8JrdWC4ROeA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 038126071E;
	Thu, 31 Dec 2026 12:30:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E13D2F5
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 12:30:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4F22A80BA6
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 12:30:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1095DUqTiGhA for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 12:30:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 41C3280818
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=iiHIJdqt
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 41C3280818
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 12:30:43 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c55abbe80d3so1124401766b.3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 04:30:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798720242; x=1799325042;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NIUxuwxxmwz0sWeZIba6iYYEq5pbbP8ur5wRUBBhXuY=;
 b=iiHIJdqtbx0FCQXbA7snDthEu69/3iIsjLsd9IYiGzvM7Y6bijg+7M+UIb6m4CsosG
 LDih9iOpjFEaVDS4z3yJ3lXzIDHw2kW3SN9mZEBgJWvR6s5YHLFczJiaGCYtykXIWr36
 NGDT94QkSJll/hIGgJLIvvTZcoVJHP5S0SaDGchRuw3cc6hGxK/R2ktKaYXZe1C9sxEW
 rMOmgBz+D/mHSkPPSWRv6N7A916rRZTnucjYmlzjcRlaZU8PkAuKdZWEhgTlFGW0mH/K
 /lm7yv6YIJlasjF/Me3v5NYnWnx+mtDEAnTl6Fy1vv6WwmxBh+fioWUyNEm3+2eLQAbV
 Wc8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798720242; x=1799325042;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NIUxuwxxmwz0sWeZIba6iYYEq5pbbP8ur5wRUBBhXuY=;
 b=fQnT/HjVnkMXTwQr8saqY+jwx8N2IS971ceK1Q//xGb8qxuWz+HYyXdjKQlnEzvWlN
 MXRt4gU8b/bK+325kwZEjsWxEnCnOt8QbeE0A85MkAUehuCqCXOkDXM0PYe8MaPmaKpP
 jOYwcx07K7tElA5SdYpaNOPrP8E22jCtwfJKSoFDwnnH316wG8Gle3cmK40fFrLavUow
 BMn8QZIMhywOCNxuRBzuruoFSmx+UfiBYD4MkvvJ/8liMYcURGvOSHOTprMBDqQyEk0X
 pZW1xXPPikzusQWqfC4l5wmVgWZVQUF/1riXZBV1+ny1+57k4NLDN7Ln2vduVocQ36Uj
 mKtA==
X-Gm-Message-State: AB4q+uEbQvu8cALQX4ES6ZoWm2k1QPOYI6539W8phLO3Gejc0yyF1tR5
 4dzme0oegbY/n9+mXrja1Np8eIBERSko0WomdwsCzHezkmkgDUWzj1hvEHYyJNaiwad1Gxz4eSz
 /yLOVzYkgyyfb7okWZCLkomwdXhAXWAU=
X-Gm-Gg: AZFdTZczbRaDrprQRslmCu2s/8T/Cm+6ap38zZBsV3oUbJDZXA9ADTAwDXWki304qtl
 APKInqanR9APPnj+DMOWJs4mIDyXrU5nas10WMcUM3EbKg+fZZWox5ovYp+Gp9zrl6jchbIfTK4
 nJcrCBiDCTsFPcnJ7yqainbh5HP3boIo0iAETVwFgp/3nW+XtcT7dGPwChJo/xe+/+ZR/CCYOuR
 OBj2hgEA19pkGz8RogSBCiVHdUBUFZ8SjmC7aQ6JzSyQS9R5YUEEiz1FQ4g9WkL4vEjMV6ipImo
 4OxTOSrEv8pTbNBJQYLtYjOVQ6yI8Q3Dx1IWVgyKUT3V756Xjgjg34a5LwYJ39JyEWa7nU2obHe
 q9Jipt2P/lW00vMklGXXsU7RTLEYhMtADVt2wc+NSd3b4+xcvT/dwz1xYrQ==
X-Received: by 2002:a17:907:9605:b0:c56:6835:d7ec with SMTP id
 a640c23a62f3a-c59ea4d2e75mr1611517166b.0.1798720241904; Thu, 31 Dec 2026
 04:30:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
 <20261229-rk3128-clk-v2-4-77bba1e6501c@gmail.com>
In-Reply-To: <20261229-rk3128-clk-v2-4-77bba1e6501c@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Thu, 31 Dec 2026 13:30:31 +0100
X-Gm-Features: Aa3M54qXZr1huLqp0f8uSyizpQUHjVqD94LIj9H-2LQB3ugv88rr2IKUshDBtdg
Message-ID: <CAC928HbMpZJme054E-sMa851RSOy6VMVdKLTKhBDzT3CnpEUgQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/6] clk: rockchip: rk3036: wait for the PLL lock bit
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Il giorno mar 29 dic 2026 alle ore 18:27 Krzysztof Soko=C5=82owski ha scrit=
to:
> rkclk_set_pll() loops while the lock bit, PLL_CON1[10], is set, but the
> bit reads 1 once the PLL has locked. Loop until it is set, as the Linux
> driver does.
>
> Compile-tested only.
>
> Fixes: 3f2ef1392496 ("rockchip: rk3036: Add clock driver")
> Reported-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
> Closes: https://lore.kernel.org/u-boot/CAC928HZ4p4WfUBWBgRggdsN2RYQZjnv4J=
TFKJDpHZxM5XEvqzQ@mail.gmail.com/
> Signed-off-by: Krzysztof Soko=C5=82owski <krzysiek.sokolowski@gmail.com>

Reviewed-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>

Thanks. Best regards,
Massimo

> ---
>  drivers/clk/rockchip/clk_rk3036.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/clk/rockchip/clk_rk3036.c b/drivers/clk/rockchip/clk=
_rk3036.c
> index 274428f2b..ab6522501 100644
> --- a/drivers/clk/rockchip/clk_rk3036.c
> +++ b/drivers/clk/rockchip/clk_rk3036.c
> @@ -72,7 +72,7 @@ static int rkclk_set_pll(struct rk3036_cru *cru, enum r=
k_clk_id clk_id,
>                      div->refdiv << PLL_REFDIV_SHIFT));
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
