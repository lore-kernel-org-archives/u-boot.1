Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0C9606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 12:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y0qI/+bh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tqJhm7zZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0614560757;
	Thu, 31 Dec 2026 12:31:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0kDgm6sslG0H; Thu, 31 Dec 2026 12:31:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F13526071E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798720310;
	b=A+vUa49DwaLpHUqxwpJoNrwKgzP/Ius/DvveFPnZl5DhxQsnfDWRzwDW1IQuKoNkgwdo
	 eWw8ez2ptrDyRqI5BliUd3VR++S48pG/rbCzOQUiw45ecrmMo4FBZeOVbbq0VxNKvnmCs
	 r01XM2dHM5k63M2NpCYFH9N88M37sZVlRGSsPTbCc3lD/Y8C4BfIip39jwocTJtD5QVYW
	 uUfrn2MLKG7gT+8+w77WyuhRAApdyFSLe2LeFw0txdd1tA3VgsVRP3VakeaYnLW7q1SyN
	 ISOQqt1fOVf/ujJCvC2RDTqzn4yf9j+kymVAeNrlgqgPSwr/7w2isIorpPJRq7c8Srw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798720310;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=iDn3JW8X3AsDIxFuQRJzlpBAPXmsFOWEKUUDsO6VHn0=;
	b=kPsTKXtIZAnr5QvlEM/1Jt74dwWNU8wgSlFn0F5RrPp6UkKRyzzO5E7wvgI2qwC6Q80F
	 xG+TdlwjTlU9QRG3YzZp8YVjgMyveElM5dJisohJgG3yBpV++hV2mRXtLIhGRhCvVr+Kx
	 JYOZS19/CmeoCn+qjW0Qqp4TFimSXJk8IVpvEPF735t9BeI7l6PqH8diqwQBMqTZ+W9tM
	 zAz3SXcoNQ2DCkR7jPQm7iGlHiBxTetlo0kGNj/OlLdYwKn0FWMlBCoBXtkLAsHyS/2ec
	 rpjcQJyku8ToZDjs+LuJQXT90jj2v/Qm5fsEc3zTlEfkxmCX8fQ1yPicSpVskaRpTtA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tqJhm7zZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798720310;
	bh=iDn3JW8X3AsDIxFuQRJzlpBAPXmsFOWEKUUDsO6VHn0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y0qI/+bhAttP/RDszM7o3FmI5JTw1/yHyuxyWY3Po1tnJRvkFjNbg+g9ETCWzPwYP
	 GL4cetEfsY5YNzveytxRSupxOuvfkevw1H9Et8lvYX7CXVcEbgRTLCPl8r6OsBDuOi
	 On55yVk8SWQjjeNaenzkeNxmOnaViXa5wFzWt/8kvC7DwuqaeFzQlcmARdJGXqqeX0
	 NQ+hDrFYE1iJxk3xRZg18eaLi0XhtWDpoen/fvd/wGHSNOytqXMbJ5iF9rgbdcv+5l
	 QYYjm7SkxPw3rHnCDIPpRKZZFQcwdmi34vMaxBq1TqYGoVerKkI7A4AA+MELYF/ARg
	 PzDq2Oiw/WYFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F13526071E;
	Thu, 31 Dec 2026 12:31:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D7D243
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 12:31:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 23B756071E
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 12:31:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9mINgpJfuvCp for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 12:31:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ECC6560668
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::52e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52e; helo=mail-ed1-x52e.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=tqJhm7zZ
Received: from mail-ed1-x52e.google.com (mail-ed1-x52e.google.com
 [IPv6:2a00:1450:4864:20::52e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ECC6560668
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 12:31:46 +0000 (UTC)
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6d27e65e629so12758301a12.0
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 04:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798720305; x=1799325105;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iDn3JW8X3AsDIxFuQRJzlpBAPXmsFOWEKUUDsO6VHn0=;
 b=tqJhm7zZYE7rI60CKl7FuUpUpL2QyLmaAQkUMChXO4MC6isWkXM3YEFzk7sNlkfMkF
 /GmQ4WqvNMKRsSL7BfCghgonfsqSrSBt1iV5FOFbzwL95ou0jjLgXcsB9CPYoA+p33+L
 NuDmkynmDQgGjYz4mFoTjy4P7JDyMs/rKOco7HoiTU/w1ert7xxeYDZsP40yUSKZJIJg
 Kw1EhMmYIGjKaHL3DKkP18p6HppjNCXMum/soIi3DYE3zQIJLWG7H8TeYiC/L0n4t+7t
 1errRyDIbfC+qOJd1i/xE8nFw0O79G/ilXuHiu6XAdWbUYOvzUNWRUNdR1iIk8tnMDbm
 Pekw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798720305; x=1799325105;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iDn3JW8X3AsDIxFuQRJzlpBAPXmsFOWEKUUDsO6VHn0=;
 b=AdnyjIv+Hezd9cF4fEDLoE/rVUDXuhoZW3NZbX6HYO+Jg2xkoGludaJj5cAguyS0iP
 4V/m5ReHWJ0/3HGxcRcwbVzTYljdwO0R3Nbu6Y/67Ena26Bc4C5bs1bZucXbh/Uc61hW
 izA5FZ6bsUCC/nwY3sCWJ2wMbaOJlMVZ1+T2bsMo2JLeiswigocC64FizPYC7xx/Z0LD
 Axer6237BB2oMV8cCMzy7B6dlNJyTJ2k1/u/mlo7iu4JnoiIKhn4ySkP+5szs1IAaHry
 AnjyXm/ER+XCXPpLyGN2zm9lC1dKcVjCD7yY/Hc6RAG4IIQyifDaysr39o+asaNTtxky
 8R6A==
X-Gm-Message-State: AB4q+uFQeQKf9YwDRViZEgc0ngBtqfnJ6i579SdLS09x3C+CSSz2rWHj
 4DherUrqmzQZ8SSEG/hq1muPGPX9ULoY69k1DUYdoVXhUmrZyGyJ6u7UA66LupKuptbIfSY0J8g
 lnDdbjzrWlwTSwLjMEcvgC1d7Z59/YTw=
X-Gm-Gg: AZFdTZfJn0HYKvlMAG3TL6fxafpY6d8EaNk7+DCWOjHc4lXbzc1y2vzg8l/n2SPuOxD
 xM6Mzbq0fFCkdryeRYiWlg41fWLEOHDt2QQKBCbM5f8QkAiB7kSVgyE072PUZb9Rn0sBObzee8T
 xUQPkPTDgbwVgkOHK04+0cFyEXFhBpfwrE2hAdRagzOPc5uwHTafl8N09ucBMJxiEe0oTZ65Tj/
 1Os0paMNJcPw+iwxL0RvSVAwCH/BkDHfVi0ucmSagzVIrFQTXOQXDXNTnhhy+7y09bihjFAaaKT
 ilNu16cM43lIt24wpUbH1pQCynUsvMa7AevOu67/mfSXHwIhA3KXTPXkAh9ociV2FJ9gDROjAQs
 i3EysphUNiLOP/QgwWvThyBIuvFuXqry0t+Txm5/Ez1K5UTg3g7Yvb78B9w==
X-Received: by 2002:a17:907:940f:b0:c56:5714:9b79 with SMTP id
 a640c23a62f3a-c59ea82bfd7mr1779326066b.29.1798720304544; Thu, 31 Dec 2026
 04:31:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
 <20261229-rk3128-clk-v2-5-77bba1e6501c@gmail.com>
In-Reply-To: <20261229-rk3128-clk-v2-5-77bba1e6501c@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Thu, 31 Dec 2026 13:31:33 +0100
X-Gm-Features: Aa3M54pXGwIGF6Ar5K5H3pIoeu3xYm58qkuxsZnNxMOtbksN8QgfFEJfCYnTHvE
Message-ID: <CAC928HZSSUfviKLjZ+Q=Pc2tcSsE_pp4SQTP1ZSbkXTKQUimng@mail.gmail.com>
Subject: Re: [PATCH v2 5/6] clk: rockchip: rk322x: wait for the PLL lock bit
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
> rkclk_set_pll() loops while the lock bit, PLL_CON1[10], is set, but the
> bit reads 1 once the PLL has locked. Loop until it is set, as the Linux
> driver does.
>
> Compile-tested only.
>
> Fixes: 045029cbd167 ("rockchip: rk322x: add clock driver")
> Reported-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
> Closes: https://lore.kernel.org/u-boot/CAC928HZ4p4WfUBWBgRggdsN2RYQZjnv4J=
TFKJDpHZxM5XEvqzQ@mail.gmail.com/
> Signed-off-by: Krzysztof Soko=C5=82owski <krzysiek.sokolowski@gmail.com>

Reviewed-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>

Thanks. Best regards,
Massimo

> ---
>  drivers/clk/rockchip/clk_rk322x.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/clk/rockchip/clk_rk322x.c b/drivers/clk/rockchip/clk=
_rk322x.c
> index 9b71fd863..7d49e6fe4 100644
> --- a/drivers/clk/rockchip/clk_rk322x.c
> +++ b/drivers/clk/rockchip/clk_rk322x.c
> @@ -74,7 +74,7 @@ static int rkclk_set_pll(struct rk322x_cru *cru, enum r=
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
