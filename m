Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7F2606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 10:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z4ioYlkq;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=YWqXHIgb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 897D340B1E;
	Wed, 23 Dec 2026 10:25:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YA8oddB9vSZI; Wed, 23 Dec 2026 10:25:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B9D4840B08
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798021524;
	b=rqitle5eTJ+ufkyBstSXlGBw2Ib2FpjunqX3AE+2kzXSJR25NVYQ4T5Dx14dfg8cw7vq
	 zcIlYM6KROa7pThZfHYJRRHtfckAMNsQRLNKkAbYXdo/T5+RPmQe7qHapuE1HvMK/KCfY
	 7SdFSjpiaIGcJg0WbZBhDc6IqaHTodvZqwEGktEIhaJ4AsOt+MKPyO9TxfLZbxDII7TI6
	 sB4Ag5Blo1BiSs9LOGMfCIu11ZpeY0xKPFe5NR0d4/BzBz/8LSX/XQRgHQJW4dzNr1bub
	 4NIZvjkRoNbsGG6zBzS6AAN7m5SuI3hPvkBiY4y0Df2DPlpVFH56N9t9+RoNDUvLiBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798021524;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=H8IqVHKBfSaOfbVTLCCz/O8UpHxd7Uh8NDc9comYP1k=;
	b=izRzzM214brkWQrYhGLwqVpwpvutyMwTQeawH4MTgtwfuWFB2wwtSNZutFJLNuL4gJNk
	 bSi/M7r4MMJB9vhqOKwy4EL+aj4Z2gaijVgrzYrgbhQAdECq+6KZq4uaOOUHZYdWWhHGq
	 nWkSk1Q0L1TXMC6kpKQ6BoQPOLqfpmF8EMXv4XQPYaytcegA36UQ8LSm3yJ+nwK1kvTeu
	 H1pIpJrXFEZ7XYlbWiTIZ1BeqZHSdKxztgYXIgz91vSC0Q15TmeRVJbnU/0P8k9BU6je6
	 5dgbquVaHMLPzxN05BNSldE8Af8lbQV3MhogmyE3xPQXcOy70KoVK8L2Qk0tYfFugVw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798021524;
	bh=H8IqVHKBfSaOfbVTLCCz/O8UpHxd7Uh8NDc9comYP1k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z4ioYlkqWgGsVcPbwD8gpsijpEIyWhIzvsnHzSCIZlR7WoYOX7XEQfJ5CazWQrF3U
	 sGUywXOtLUsrVCT07mezFQq3oliyEWDYjGfMzoZ95jT6ll4BTyA8pw5HL0yo7YCuro
	 IXilFnKUoY2XXBT4LiPYE1ZTnTR7KAa6EwJkY03hDz96XsDWQSwWSy5eub9F5HCwLY
	 AwmMlsddq6tzc1cO1wDandGsHkaXVSxzglMBt0d5gc4kJTxvEvVm4QsO4nsjHAHsre
	 YWmdC8ELMgXm9oxdNOC4By3oJWs9L7oIE8URDC+UEaIqhyU1XgYAT6Mj8tyeRYUFnC
	 cN+Kcx8TH2gZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B9D4840B08;
	Wed, 23 Dec 2026 10:25:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7002D6C
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:25:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4985E80E5F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:25:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j7bvi_HW4sIT for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 10:25:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 49CAA80A7B
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112d; helo=mail-yw1-x112d.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=YWqXHIgb
Received: from mail-yw1-x112d.google.com (mail-yw1-x112d.google.com
 [IPv6:2607:f8b0:4864:20::112d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 49CAA80A7B
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:25:21 +0000 (UTC)
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b8fb9dcb2fso17906357b3.3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 02:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798021520; x=1798626320;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=H8IqVHKBfSaOfbVTLCCz/O8UpHxd7Uh8NDc9comYP1k=;
 b=YWqXHIgbU0JwZIE4kbSJXcpHGdNC634Oa9hok7TUoX1rq4IknTF+AmB622N9++FA0T
 YKkmfof+9/X4ZLw320srSvn1dU9w0NdVlgNoBOoAFTWdvQ6erLE/TqxKCAqofV4IcI5k
 UgZD+AoED/j/808VCzQfJBIfRcLCR1bAFuG/U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798021520; x=1798626320;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=H8IqVHKBfSaOfbVTLCCz/O8UpHxd7Uh8NDc9comYP1k=;
 b=oe900LBm6PrZUmxQMSVQGTyxergvuu2vZnXDd6mPWFMV5yf3qDnfwwkqJ+1wBOMD7Z
 XS3zWTp6emdFF521fHj4TKpoKD/kxVZPI306FIQqKxejj2uPY5a6LrbSKxxCCs1MlYED
 1x9Izi4Ob9Q8ISnqy7kb+XAFFojamnbxvwAdTqfFD9dQGEIodYYbzOGwBFqKWfTn2uHz
 NskDn+RKCCvZNQ8h1Ls3SjcyM+TVrjdCSSWh5jLDqHM9ninZu1xYpaq2eMxLMRowLgON
 GTxQJKABQGiqbLnwxIWkOxna5eEha4nNXp13va7leWoPrx7ktgjpG0cRv39/zo1dHlhO
 bTvw==
X-Gm-Message-State: AB4q+uE1XvOZeHExVypq6q/OywwIoYfv4gLW6nOgajSu7GZ4ictZ0Cvl
 SvckvI0yCibMldEBuFHNctJ/AThnSEu67J+2cPVD4NKPINXX95Fy8Yp+QiFv3mSJ0r3IFmfnqri
 QymO3z1RQ4ka8zfmjGj1n1qvTV15rtOD0HjqrVVyf2g==
X-Gm-Gg: AZFdTZduRbaqDzC12OljYP+nX4mkwcOhn16CKlplSYV9RNl0ieij8C3y5B4scR6uSxe
 GVrLQ2X5gO/hkHTcokmM3e4DCvvp7rZN+XCEHQ2MOq/SjFhdWW9fzqzRb9dgXL+ZfUb5815XqeD
 Qkd7Tl84dOrAeHs5GsOHDejVe8j+gACoaBSKwCA4wosH7D6lHe3MjhJm+hQREXqSjNySIATLshk
 9xdAqbZ+M0IwrZoVCXhtexROFq3ofmEtDI+NKvxiiJBmVOlmSZYkOmQKsoUWW8XgsPFyCu0g8wA
 eABP+xG8TL68aoi6TYKdz8NYLZsgPtOUPSLij2T97o0uK6rlO+R9Yocy+Ol3gqngfQk+IvSRrO5
 eccbcM9oWezu5rlws31Md2yOQ2qsPpvffenthFJ64+t/HFnXSy6WDsTHgLAb5oStwCjrbUfDFZy
 lmGwNgcVQDYYWpWcQ=
X-Received: by 2002:a05:690e:169d:b0:680:cc3a:8aa5 with SMTP id
 956f58d0204a3-6820ebcb5famr1919001d50.106.1798021520595; Wed, 23 Dec 2026
 02:25:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165418.1402287-1-dario.binacchi@amarulasolutions.com>
 <ayt1YNQLImo0fReF@nxa18884-linux-1.ap.freescale.net>
In-Reply-To: <ayt1YNQLImo0fReF@nxa18884-linux-1.ap.freescale.net>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Wed, 23 Dec 2026 11:25:09 +0100
X-Gm-Features: Aa3M54rVb4-DogMkWBuq01V05-1eOUt0ipPOjTDmUW_W_JKAc8TesnFaYuJnzMQ
Message-ID: <CABGWkvoBmpAMhJiHfKrACR03xaxEbwXVngcMT-eYvD461y=biw@mail.gmail.com>
Subject: Re: [PATCH v4] power: domain: add i.MX8MM/i.MX8MN display block
 control driver
To: Peng Fan <peng.fan@oss.nxp.com>
Cc: u-boot@lists.u-boot-project.org, michael@amarulasolutions.com, 
 simon.holesch@bshg.com, linux-amarula@amarulasolutions.com, 
 Ye Li <ye.li@nxp.com>, David Lechner <dlechner@baylibre.com>, 
 Fabio Estevam <festevam@gmail.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Julien Stephan <jstephan@baylibre.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, Peng Fan <peng.fan@nxp.com>, 
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peng,

On Wed, Dec 23, 2026 at 8:20=E2=80=AFAM Peng Fan <peng.fan@oss.nxp.com> wro=
te:
>
> On Mon, Dec 07, 2026 at 05:54:12PM +0100, Dario Binacchi wrote:
> >From: Michael Trimarchi <michael@amarulasolutions.com>
> >
> >Add a driver for the display block control (DISPLAY_BLK_CTRL) of the
> >i.MX8MM and i.MX8MN, which provides the power domains of the LCDIF, the
> >MIPI DSI/CSI and the CSI bridge/ISI, as the Linux imx8m-blk-ctrl driver
> >does. The i.MX8MP media block control is already handled by the
> >imx8mp-mediamix driver.
> >
> >The block control domains sit on top of the GPC DISPMIX and MIPI
> >domains, so add them, together with the GPUMIX, VPUMIX and related
> >domains, to the i.MX8MM/i.MX8MN PGC domain tables.
> >
> >Signed-off-by: Ye Li <ye.li@nxp.com>
>
> Please explain a bit what is changed compared with NXP tree if this
> is derived from NXP tree. And a single Signed-off does not make sense.

It is derived from the NXP tree, commit 6009f15fe225 ("LFU-464-3 power:
Add iMX8M block ctrl driver for dispmix"). Compared with it:

- The i.MX8MP media block control is dropped, as mainline has the
  imx8mp-mediamix driver.
- The domain references are counted by the power domain uclass.
- The allocation of the domains is checked.
- Only the i.MX8MM/i.MX8MN PGC domains are added to
  imx8m-power-domain.c.
- Long lines are wrapped.

In v5 I will add a Co-developed-by tag for Ye Li.

Thanks and regards,
Dario

>
> >Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
> >Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> >---
>
> The code looks good to me.
>
> Thanks
> Peng



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
