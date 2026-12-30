Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355C3606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 19:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=J8S+gEwQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocnqC/D9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F02BB40209;
	Wed, 30 Dec 2026 19:19:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q9DdrL8iBNbk; Wed, 30 Dec 2026 19:19:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5A1B1403AA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798658341;
	b=hNVFfLRhOyFXoQyMR7qyfQuwzox0QT/u7qezi3BBWhk0Y5yscaHxL/M6cESD9ulZNsOC
	 SaMsC4IrE6MewaAF1hhJrbVlOUxUYhWDzwSu0WB2CdgkD/Z7eiq8NCbDX8H0c6bJC8o9z
	 4oEcZhrrElohWN8mhBZIrDLI85tWClhoyHDjXsNUglwuRPfSa/D1HUZE6+b7qLClPNrI8
	 qkyQjTDgphP5OeXiV7x4tyEAw6X8mZxXB7dkk142Q0lRuY8HbgyCHHxzG//JiZNxicNnQ
	 +JRoKCBT5frbXztzwRu4PKPpkUitzv1NiEjcmoYx0S+tguoJV0xG7xcn9wnCb3Wm33g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798658341;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vwqSS+iBZ94j4yny7jbCs4NiuZItw8F20nx38MHu+FM=;
	b=GZQm+W/Rq2ANfhT/BZbe0fX56gywBJlGNHz0dZiMOZihx9fCjr3c4iunrWH3K9ZHMxbS
	 L/l2IeZ7zx65gaPuDHeT7MquTNY0E/+rXb6Kgde1uIqYJEqq9wNcrHwh0prBUEx1afK0W
	 AAfJB59ukhsBceMFaPuI7RW57vC8Wv4/LK8+Yge8nePSpncXQOhbd38p7PRpAJAt5SUw2
	 VNe/aodEfTnB3yyX9q4CPTMUnpTyPZGD64Y1N088NF4roLasQmuO4M+LoHyBqvBDQixPV
	 0z0CZU2Qfw+jvnLAXQmgBoIOhdRhpsUJTgh05QJcN7AcKI6A+E8lfwm8s5WKdjzyUCw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798658341;
	bh=vwqSS+iBZ94j4yny7jbCs4NiuZItw8F20nx38MHu+FM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J8S+gEwQh3Lt/l1+YR+xGDvEhtzKVxP/zkpBPkJcOG/ECs6FgMQEK+zWypsI5wV/7
	 410oSXhs4lwll7MKuR9ngr4VDyGpNOTks/dA7pjxjWhrunRXdcbT/jOmMcOJ8tNtO4
	 UEg6JqCZ4adVA4j2L1hmCa2fVv7MgceqabFm+oaQGmAv2/Z5fQt0cngZMzABEI3Qxp
	 aBxB7v/FTbPDHCxX21oT6e7jjxt+Y7Ug4y0L/rbK4RiVYlU++haKCwreqVmF6if656
	 jvh3dbTBYQikKRDbvSAFfH2McE4DHhhA9GAm/6/9y2Sw/eLtM+51tFJSduINEwef/o
	 39BgY8cnukFKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A1B1403AA;
	Wed, 30 Dec 2026 19:19:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B0A2A106
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:18:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A1F6740079
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:18:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EbGWUsECdHSW for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 19:18:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8CCE34005B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::12c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12c; helo=mail-lf1-x12c.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ocnqC/D9
Received: from mail-lf1-x12c.google.com (mail-lf1-x12c.google.com
 [IPv6:2a00:1450:4864:20::12c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8CCE34005B
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:18:58 +0000 (UTC)
Received: by mail-lf1-x12c.google.com with SMTP id
 2adb3069b0e04-5c5d07c20a7so4240946e87.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798658336; x=1799263136;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vwqSS+iBZ94j4yny7jbCs4NiuZItw8F20nx38MHu+FM=;
 b=ocnqC/D91t8Ss/+nl7iQlxCLrJ5SsHEmipKmbEAPi15iAxfyymgmuMdLEi0VPxYcoX
 tYInJhEyEkwgnWFAIMvhx5tn29c5fVzVtSQszyCED32As4+vGuIWuijMvJtsdrfzNT1H
 9+ZeyMeqgqB5QojGqJCha9flVIcH34LVsCyCgmME7UoQM0Kkk8YX925zgrmwhOUU90F7
 dti8fxo79b7/cuv5RSjZVdCGqwLCwK7n7URxFg/yJr9NflCDhuB6kKboqkxj0vbA+n1F
 B0A/GjoUBAeKfoLS6/QOdjLCRGcJFmdcIIK0jGB7fl/khO4Yw+a9bFD2hdY2QhCP/z32
 uXCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798658336; x=1799263136;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vwqSS+iBZ94j4yny7jbCs4NiuZItw8F20nx38MHu+FM=;
 b=bPVY+Bmyu+WOHw3wIxea5CfFz/ycTatithDBEMbT0Tg126OpwqSzQDtjU1NWeD3owc
 zQ+LMyrN2vUiJ+uJMq3W+GK3h/pqZd2auQS5xWGaTC1TLK4+S8PNPh4IFAEkaUmphsdg
 Rqi9XvlwnNEBhcpx38kdfmj+U7K9KOm3RZcWpcUuhbPljVny5w1+mV1yV/AyZnGs+O/9
 QH6cR08zsBO5+O7F97uenoz0sBtVjzWRB/M0abxxN5JC0oea54yhUCZdjUxfsvxYt+LF
 MfUXrqg1A4V6HcLKxamYDFfdhRrJyrjNFN0WynLHt3o8dRlzXF4m6mheFM5YBly5SAfg
 1j6g==
X-Gm-Message-State: AB4q+uHJ+daLflpG0uKYSrcrWHAwOXSsTSXBKVnHjYpsJgc7FKnRc7ya
 dm1dqles6o4zFJf4JKd+7hxCCLvFqbusEffIuCZMGX9GACfLluf+Fn5GHwknv8wzTSdZ/K4XlBx
 QK9OCsQITnexl0NbAdbKRqIT/bbmIQKQ=
X-Gm-Gg: AZFdTZcl3XaU+NdQBnbF5Bz/raFjnOOqjv7+bIBIlTp0QmN9on6p72/Jr1RYDVAgelT
 rztabNn3G16uiuvS5KUh7lQM4qXqWWVx6db943rcPwEST3yulU1zdwZDYQWNl20UHTuHSh7QpMY
 iDE9+ZFonY32kCXU+71mrK70X2Fj6Xrx+vFI6mA24A2s9IzAOXOt39qoftxAtzhRHQL9ydOzzHS
 CxG/3Q4utWyEnK4XxkYzT2bieyby9W7UEKVM0kyp/vQkdQAB5JcrbD0HG5zndrqB71r7ls9z7tT
 1U2ahPD6fJDLj4S/BBPpLw2JviM2qGxj0qOoMnsfAjc53TQXsUjDHCxJHTwPp6WaokHfuugVkER
 loeXELkJYO3GNz9px6nIjmt/ylF7O0iwyZKwgXj54lLdOiygukvxM9a/gkaKvmdIqGz2SVUdz7Y
 2fhiHz7wkGVkGNMkTwHYKBRZX6xty0K7XphvRxSjDkexNPvmE=
X-Received: by 2002:a05:6512:b1d:b0:5bc:ec69:5f9d with SMTP id
 2adb3069b0e04-5c5a3d09fe6mr7460886e87.33.1798658336150; Wed, 30 Dec 2026
 11:18:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
 <20261229201006.465386-3-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261229201006.465386-3-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Wed, 30 Dec 2026 16:18:43 -0300
X-Gm-Features: Aa3M54otovDTEBlH0_-miQrUWTJQ4mR24rwgCtbOiQ2IWQuh1qqqlsYUMgoBYOk
Message-ID: <CAOMZO5A7faeLoQ+OnA7NkaRgSAbj15J9yfGt7U_1zi+RiWO7MA@mail.gmail.com>
Subject: Re: [PATCH v5 2/7] clk: clk-uclass: fix clk_set_parent() on consumer
 clock handles
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, linux-amarula@amarulasolutions.com, 
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com, 
 Claudiu Beznea <claudiu.beznea@microchip.com>,
 Lukasz Majewski <lukma@nabladev.com>, 
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 5:10=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> With the CCF, the provider of a consumer clock handle looks up the
> registered clocks and calls clk_set_parent() again with them. Back in
> the first call, the handle and its parent still refer to the device of
> the provider, which is then reparented to itself.
>
> Pass the consumer handle to its provider and do nothing else, as the
> registered clock is already bound to its new parent.
>
> Fixes: 4d139f3838b4 ("clk: bind clk to new parent device")
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Reviewed-by: Fabio Estevam <festevam@gmail.com>
