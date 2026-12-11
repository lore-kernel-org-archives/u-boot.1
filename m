Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F970606A685
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 10:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cSDpLcXI;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Olp0OHEc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C9906081B;
	Fri, 11 Dec 2026 10:47:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YV3uyLCcXnmR; Fri, 11 Dec 2026 10:47:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6949F60681
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796986036;
	b=ZFkySlRmf0DYDQbPOCxciu81C/aEuSeDssmqvHZh0zYcU1JL/L1ewA9hOWjwky5pXzOG
	 gTZF2i1VcgDMu5NDf1oOJtRkUkoKAlKL0XrLFkRpb6VeSsB2rwfTSJFjXwHA4MkgPXP5m
	 +ncjlmSpzz8ItBj/HfAzPK/dL/r9DIkUlb+nxo2AMVv/9F3yXMsWQMQmm7Xbwn+TbBHPK
	 mmlEX40cwp03bYow06/Tyixj8NgjMug7KOYz4o6zy6D3hsDuGS4PEDb6EyxA+HWFsZicf
	 NFtfULbCvroFoJte2OcJ1IBKPO0gP3C0u/Go3/8DJEzzOaKuNfUJa8T0vH77TTCIF5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796986036;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tEXXvuYrID45NQJa/vMdrpyOKx7ZJNwDMb7YmpJLomg=;
	b=ld+oJHQEnFE3Zt7xE04V6ICgBeFY8/NdtEXXD5rh/ZepZ09O88rrmBfH94EkexgzQqHt
	 URskOj6LM/w5UBElsHEDIYBOpeTMMPrRBz7TSkhosUI81lRTGxZehLsNua1fgK6TLa2ho
	 Il5WUnQhnh2ilJhMwCnE+8sYH27ZYi7/Wpv3H4z8mXP1xAVfm/UQEbs7PTu3k+KryipKv
	 RoBKZAS8yR0w9jFV+vdncXKTKhdzjIuv9HR0FwMjTkR6kRVt//QubBCEzypkNF7UYZn04
	 RCx5sWfKN8kxPTNeR1jtzucPQxoe3Ao3YGJLmHleVlX/MZehu725Rsv0nT4N/ZwrP8A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796986036;
	bh=tEXXvuYrID45NQJa/vMdrpyOKx7ZJNwDMb7YmpJLomg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cSDpLcXIzf8P2lwk26bUX0hbEUp4TT1vxYb9v47z3e84Z4znAqUVZdgUinGpqlGU0
	 2BNixoqsEUhm74tonncoUJasGo8H34FtvpMz/BhtVEnr6hQtVlKNGxdvdfPALDCzTl
	 bOazJHa6k6Ffao3BT6rsaryldGYzC8zLIu17IEVUlkfQWKYQ8dCtK1h4tyY8tK4iLG
	 mrTMJMg1CE+dbaJ7Ht9nvR7RE3kMquOJdcxJiUAC5sQLiYsYBdFh2DkreLW9MqwHEg
	 hJ8OcTwWJkxkRUYseSZyGlMStBBumwXJP2zPIdlbQYnmgKY/HgYj3Huoo/ehtdYZcs
	 Us5VOHCTwd/3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6949F60681;
	Fri, 11 Dec 2026 10:47:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F3BA2FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:47:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 453C3400BD
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:47:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qM9m4Z1is-TW for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 10:47:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3621A40180
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=jpanis@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Olp0OHEc
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3621A40180
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:47:12 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso4936495e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796986030; x=1797590830;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=tEXXvuYrID45NQJa/vMdrpyOKx7ZJNwDMb7YmpJLomg=;
 b=Olp0OHEc3q2mGNLQvayrUp0hz9IGTyZNGuRGXub++2E30+VzeGBSGE3xrU1l+mM8zw
 GbCGmUyScTkgsXsj2t1+GA+AyQeq81UiPiyjLd6gVZQTgw5DEmvSSQbdInTOe49poMrY
 oOKTJtND0AgXPA5Q9KIp/+az+y1/gY516gG9yqqA2Ijfh1GJn/IR7UzLvczVvqlHcHH/
 G8sXoMZ0AMXsNQwGmv1/LLd4st8QX7JXzladbADr4yk7En9NhPDTb1R2Ch4pl4JwlIRi
 /pP30cUxkP81hBYeCWbEQ6ddyC8f/BOjwftZcfCd5Fguu0A9Kw6fEiCiMUl9UoGYJG3Y
 7klA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796986030; x=1797590830;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tEXXvuYrID45NQJa/vMdrpyOKx7ZJNwDMb7YmpJLomg=;
 b=TuBp9g8pkCYJNC1OBXrU0V0TPC0WW/cXRhHiJIaWeGN26yBpIqmag1AgsgY0T9RK1i
 XUlqQAkBSX2+xAfn5GG5X4lKWgYvw3wk4rYZceGyCckLn3pf7Dnu3ovijG7VMEsGVExx
 LNcIQRTldJKrZszFTMQ1LNfKBbrCO6emyaav4yYXP1IyYXXwx2DvoJbCKJVR7Kpow0Od
 xCDuFiPWn2TV1dZ/a+vYHDuNiDk9qZ3yUPzv1P+6fWcTdOamvEQ0AXYuM3HtbzhMVzgb
 F0cax2k9LfK1yRLQMf+1E5us6jPf36pa/CSaksQJ7NWi7Tu8vwMXlG4E+VMaLIR9jsv3
 UZyA==
X-Forwarded-Encrypted: i=1;
 AL+hErFcRzB3amo0TM8w2ymoutrPIXR9AyurcfWMXoqI6dEBXY1CIGGl9KNG4vEKFQRzN1CjfnE4NnA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/gZsd+NDTW8L9daKEtjYkIea0lVFbVuMSqB+gebNU2N6feK0be
 D0fTcryMdpEkp/ILY/rhsZFKeBmrIW6BF0EU7rJmgezRayM8C9ufo7tdtiWJXvS/ZU4=
X-Gm-Gg: AZFdTZf2XMY0jQTa6rENH1XgjvuRHdZdlcV5e1BgrblYQvFd481VJoNwGiuHjpf1luv
 /ALM1g3PZQUAbcnwEJhvFDF8y3ECT1K2fctidDwW3EdpDf6MgeZHMU2Hmz8KZsb4A2dErjSjDdK
 hZKWznDTpLIKlkE1rkHLqrqJmiZWR5TXnjEfg4vUD/qKZKLI2br11gS+gAGIL7uzFvCm4+WS4lR
 uTzSnwp3Lk1ztFhmXxi0cXyNlbcs/i42lwzvnmivY+9tg3HVbcreK+nhtTNI5WpKdn9VNLbLSRs
 aJgIvDgIP7tgvgwHiI7zwQWxSEXcLoXvGz3AmpAuvjSvIbIoyHes7Z+pSHaAJmq7HxZ0D0pmuzS
 KnPxzPgBhtlG/+ZpxNrJCuzh1KnzzJxCaGeH2QH8U0EuwsIRoPFSreZlZK5Df10YlF1JNJLn+NB
 v4ekABuXSx8lxIAD/xdjpMyx2sreOilujePKVEawvUXzemzTyqithqtSA+qtdl2oOgb8cj4TZCP
 2PsGd1lm1O6kF0vTesfL9plYm0RxV67V31HAi87Ot7F0oMKcZ6nXGX2rBdnQamAGSlhsOiWKVx6
 Q/Va7CayADC4nREImPIBIIxPM2qSZ76Z3w6f2+ryhWY58qyLI+iSxS8Eb4kkJgT/4SRe89K7E3P
 VaqFNiG+ZBlTSmxRIufUPyIG04K1Uw4zW5xsI8LHJC/aaqFU7jOjOo0eSRUC/dxE9IWMizR7/yq
 jyLmy9
X-Received: by 2002:a05:600c:3f18:b0:4bb:6f77:1e35 with SMTP id
 5b1f17b1804b1-4bc27b66852mr34292995e9.21.1796986030292; 
 Fri, 11 Dec 2026 02:47:10 -0800 (PST)
Received: from ?IPV6:2a02:842a:9e22:101:549:7be0:3f83:94ca?
 (2a02-842a-9e22-0101-0549-7be0-3f83-94ca.rev.sfr.net.
 [2a02:842a:9e22:101:549:7be0:3f83:94ca])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b1e59sm4580390f8f.15.2026.12.11.02.47.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 02:47:09 -0800 (PST)
Message-ID: <2e927086-252f-4f1e-b7af-8eb80ae0576b@baylibre.com>
Date: Fri, 11 Dec 2026 11:47:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] phy: ti-pipe3: Fix parsing of syscon offset argument
To: Stefan Roese <stefan.roese@mailbox.org>, Peng Fan <peng.fan@nxp.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Judith Mendez <jm@ti.com>,
 Sebin Francis <sebin.francis@ti.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>
References: <20261208-ti-pipe3-phy-args-v1-1-3ab537f1c374@baylibre.com>
Content-Language: en-US
From: Julien Panis <jpanis@baylibre.com>
In-Reply-To: <20261208-ti-pipe3-phy-args-v1-1-3ab537f1c374@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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

On 12/8/26 12:55, Julien Panis (TI) wrote:
> Since commit 6184a9b10670 ("phy: ti-pipe3: Use device API for DT
> parsing"), get_reg() calls dev_read_phandle_with_args() with a NULL
> cells_name and a cell_count of 0. In that case cell_count is the fixed
> number of argument cells, so args_count is always 0 and the
> syscon-phy-power and syscon-pllreset properties are always rejected:
>
>    pipe3_phy phy@4400: syscon-phy-power: missing args
>    Failed to get PHY1 for usb@10000
>
> This breaks USB3 and SATA on DRA7/AM57xx boards.
>
> The binding has exactly one argument cell, the register offset in the
> syscon. Pass a cell_count of 1.
>
> Fixes: 6184a9b10670 ("phy: ti-pipe3: Use device API for DT parsing")
> Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
> ---
>   drivers/phy/ti-pipe3-phy.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/phy/ti-pipe3-phy.c b/drivers/phy/ti-pipe3-phy.c
> index 080016ba417d..08939af9e75d 100644
> --- a/drivers/phy/ti-pipe3-phy.c
> +++ b/drivers/phy/ti-pipe3-phy.c
> @@ -450,7 +450,7 @@ static void *get_reg(struct udevice *dev, const char *name)
>   		return NULL;
>   	}
>   
> -	err = dev_read_phandle_with_args(dev, name, NULL, 0, 0, &phandle);
> +	err = dev_read_phandle_with_args(dev, name, NULL, 1, 0, &phandle);
>   	if (err) {
>   		dev_err(dev, "parse %s failed: %d\n", name, err);
>   		return NULL;
>
> ---
> base-commit: 903c9578eeb36d72f087082da494c605ddaed3b2
> change-id: 20261208-ti-pipe3-phy-args-929e769c7aa7
>
> Best regards,
This patch can be ignored actually.
I just realized that Markus had already posted a similar patch (already applied) :
https://lore.kernel.org/u-boot/20261021-v2027-01-next-topic-am45-ofupstream-ti-pipe3-phy-args-v1-1-0570d8b7861c@baylibre.com/
Sorry for the noise.

Julien

