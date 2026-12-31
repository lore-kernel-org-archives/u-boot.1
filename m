Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDF6606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 12:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v0Xks5pr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9BvCgaz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AAA6A607D8;
	Thu, 31 Dec 2026 12:33:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ubfXuHqc70jt; Thu, 31 Dec 2026 12:33:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B17D760744
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798720380;
	b=P/BYKGRBLVYzLv+FOu/7D1S7qaJ/ZO+UmiZViXq9naxCUG9sUjpCceBuKr4ct9yoeJZ1
	 GT2zOiLhxDpcw4dULWPikjtI4exOvD4v4613M+Vt18ypD5gAudVd2MfQ/9UpUYkYdhVtT
	 bXVEmF8JFmOuqJDrmDCb0vD6GSHLpKxqolwQyMBIVcMtSdtWTlSDUdzdYItxhuFGFg/53
	 BjLe8sZg6UM9WYthvqG6ObK3KcGNJD4EhKuunYSjVbScDmGtVDiwgGXJBqsW5fQ+/zYgs
	 r4gMauI+8zUcKv1EpHzNtD9JPgoLJ+DbqV9ZqfzFoINUt/7ywQMWttcQ5rYSUlCknPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798720380;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=SVkArxzN8959q48VgjKTFMEe4kwK2q5wNx8xIfibfWc=;
	b=n2N4cmw8avBF3ssDDacpkMWjjYH8bQYTsTMDnf84eEAoKF4Vl/QxBkAvXZi1qY51QBYt
	 tHC4S9mIdMi9wHYGXG/fqx6yH/+PdvAK/0mybVhrfsecFoYkgQxK8nbL4aORCwyEc1bB2
	 G/xSsuXThqiGu+83igHzyPaOfcfINUi+ZAHFs0PodpYwX2fAZfYcPROPw89Afzifq+tMN
	 uwcX29ZNQj4i8W1iNO4K2ZKbyVdGUuQ/cJg9OkbZ98hgn2Bf+86g2NW0359tZI2LHjyk4
	 W2ZpuLsADWfY/8p9gHeemZHnKTj/xlrys9mKsSORZxi3a00ytyVEuMJyB3ZJ3Te0c3A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9BvCgaz;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798720380;
	bh=SVkArxzN8959q48VgjKTFMEe4kwK2q5wNx8xIfibfWc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=v0Xks5prR4B2+qrWoCTqKenAQGysqruoqbkPSJ24SxyTac8QF8sEoAoeVEJy89ynD
	 I37rCqiJwtkoOxpsjJnvPNR6+SaY6/+0A4UPFqTYUrXmbqAry/kgw2KRI+mq7xVYmJ
	 HsbKEHkLv6iGhNn+co79wMJ52qLE9xWlu4T7BMmioy9pwaXL72M2ff9/rvxYgAS5El
	 RF0CbGsWa7l6wgbvpGgiOAknhX6DH4hSV5fo94hEnNCF8h+016p+rTo4uj0J2uiggJ
	 LN6hx5a4Po5V7XMGEw6xRtEE56IRjYUCXVGcZpl4DbVn9TBCp8ZJ3C/mAeMow5YGFi
	 Pjsly+2uF0K5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B17D760744;
	Thu, 31 Dec 2026 12:33:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E3FF62F5
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 12:32:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D5E6360744
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 12:32:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s5NpFDQgNI7M for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 12:32:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C708E60668
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::629; helo=mail-ej1-x629.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=b9BvCgaz
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C708E60668
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 12:32:57 +0000 (UTC)
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c59f8a10782so909111566b.2
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 04:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798720375; x=1799325175;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SVkArxzN8959q48VgjKTFMEe4kwK2q5wNx8xIfibfWc=;
 b=b9BvCgazdlnF6WCcUWNCJqKH5yqrphMHpL9b0IBZgxGTWJw6uY6xNZ/LOosoN+Vd7L
 XbgnXpXjh8Ju6AEH93JRmZi05IIv9gHMmH+WC3tFrsX67QMDFE+q/IcyyG6aM6Ui42ix
 9SAA/jDC9ZqsWYFmS28lEOLbfKVaBxJroIMl2CinT75CMzctzy69BJxN7rra950+oN+A
 SsdgCHVW8ZWIF7m7X8O667s7ikXFwZ4ph9nlwAlQ0wsVzEM4PYm8FqfBDZ/7q7NHT+pD
 WqsGWhYskq28IFUh2GmVEqPjR1iTbC9ViGMDLPjLea2A3x/ljfNEfJY8BWuLpKHFhhy2
 Nndw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798720375; x=1799325175;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SVkArxzN8959q48VgjKTFMEe4kwK2q5wNx8xIfibfWc=;
 b=MnEiU5XksxuRVfgiFgLHZtwIWcHOBDC8HpJ+WFixO28Dp7eX/1WBbDmVmAMXEZ+Ckq
 SqvO5NY2kv/gUKlJWadFT7inoas2feo3pNpGBuawOCEwJO4stFsr875RDsVzOqGpfvND
 A7c8QM7SrkhMJPTcXnF13W58dURS8qdQhflyKn0plbcajaUDGTOFl8WOLkib2UdgcDpz
 rcmjj5uTppsX6mwqE5XXyHO3YOqS2R5jspEJKEYM6pJrvX3TpZcZE3c+ZTUEEF5MrQVh
 QcIYMKShM4GsF+5hCZK5etsz/vLbf4N3tm0i2vS1UaAiqGM3LcOYfOwwKvD6Glfoigux
 f50w==
X-Gm-Message-State: AB4q+uE26/Bzj2FdAI+DzqXIZZd/0GS6RqmAJ1V1YVyzZGeKc8c0xsux
 Z1Iz9Rb+Os2Oi1irH+lsRyj0DpX0tThJ4cv8S95XIDM9SgsVffenrETYxcu5SqTmgWYHXhJ2grr
 FLWzoCnVuS8Cn9/ykz/+IthYCBN8yxo8=
X-Gm-Gg: AZFdTZfrijo1hpPHY7p8JFPY3THKcVtCEv+Kgs9oWRls0Htl5j0mKMgGZ+7Y/vrcOdL
 gE2pV8FAQ3BigtGV0kqOAiK3vNCUrNW0z3wVKMWlH9RBXzWpfOlvZVNwbo51t7c0cxz5PE8cgnv
 pxtK+InAQpHjb6AhCFRzELPseOnlL5GbSspqLBTpF2AfNl646fF9z6WNJ2iLoAj/XFL83nT4i+u
 oIRH4F4HS2VnBGPvK2f/GO6PUops/5nzLvxJ5kJfY2xW3pOc0DtDyqTkCbK/SfAZFYpV7UhFENN
 yKNZTmLVC3X/lkDjgG9TwpzfcbPTMnJnOkU8AkKFAFAm7KllEO85RBicHUNcwPEce49E78jO+hy
 kQmqGJ+NAIZTei9ec7UMUIed9dQvPffVhxURTjfRCaarTbps5LqfOp3Lu0Q==
X-Received: by 2002:a17:907:728b:b0:c55:dc4a:c2c8 with SMTP id
 a640c23a62f3a-c59ea8258b6mr1661038666b.38.1798720375514; Thu, 31 Dec 2026
 04:32:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
 <20261229-rk3128-clk-v2-6-77bba1e6501c@gmail.com>
In-Reply-To: <20261229-rk3128-clk-v2-6-77bba1e6501c@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Thu, 31 Dec 2026 13:32:44 +0100
X-Gm-Features: Aa3M54omh6VhKU3Zg-lDGmTUtLfWT9Py1TdpWzYTK0bBh53ekrvmdkdPql5eFVY
Message-ID: <CAC928Hb3=BmVKMLepcZwGt+tP=Rh39vHBcSZQKHgPs2Tinh7Gg@mail.gmail.com>
Subject: Re: [PATCH v2 6/6] clk: rockchip: rv1108: wait for the PLL lock bit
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
> rkclk_set_pll() loops while the lock bit, PLL_CON2[31], is set, but the
> bit reads 1 once the PLL has locked. Loop until it is set, as the Linux
> driver does.
>
> Compile-tested only.
>
> Fixes: 5d2cb15c7737 ("ARM: rockchip: rv1108: Sync clock with vendor tree"=
)
> Reported-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
> Closes: https://lore.kernel.org/u-boot/CAC928HZ4p4WfUBWBgRggdsN2RYQZjnv4J=
TFKJDpHZxM5XEvqzQ@mail.gmail.com/
> Signed-off-by: Krzysztof Soko=C5=82owski <krzysiek.sokolowski@gmail.com>

Reviewed-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>

Thanks. Best regards,
Massimo

> ---
>  drivers/clk/rockchip/clk_rv1108.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/clk/rockchip/clk_rv1108.c b/drivers/clk/rockchip/clk=
_rv1108.c
> index e1b9ccf12..93be9927d 100644
> --- a/drivers/clk/rockchip/clk_rv1108.c
> +++ b/drivers/clk/rockchip/clk_rv1108.c
> @@ -103,7 +103,7 @@ static int rkclk_set_pll(struct rv1108_cru *cru, enum=
 rk_clk_id clk_id,
>         rk_clrreg(&pll->con3, 1 << GLOBAL_POWER_DOWN_SHIFT);
>
>         /* waiting for pll lock */
> -       while (readl(&pll->con2) & (1 << LOCK_STA_SHIFT))
> +       while (!(readl(&pll->con2) & (1 << LOCK_STA_SHIFT)))
>                 udelay(1);
>
>         /*
>
> --
> 2.55.0
>
