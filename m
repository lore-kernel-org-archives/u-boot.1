Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A69606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 09:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z4wEoEX9;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yiOPzmNR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8CAEA81013;
	Thu, 24 Dec 2026 09:34:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 95AFimALT7nJ; Thu, 24 Dec 2026 09:34:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C17D0810BA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798104894;
	b=ihX/U6lKjepKTK0uGlfpQUj+dXmorVAeZ0xdQYvhmVFr6iVHentQxBMwjvr82fa8JZPe
	 lBKgMgxeXtT+D6e1k+v7wprAQv+nPDyoluDbmSQkRrBNjj8N9SGyT6n70a8c7nEUt29nV
	 8BnsIWCyB89ylV5lcrqFwlVzneLc23jKZIyncExJoir6RJRkVe4lTDXDWGZLgLuag8wG3
	 24pUcyYSlm7Xp0zN7BEhqXAdMEkncY6AuTxyABpSVSjOp5WiUCQVp3mV8T1xm5MoDFO6Q
	 ijdGlTwwPRbJmAdB1g3d61A6zYHdPa5mAh7Qy5Um5/L1VBWyljK0hiJcILlNSbTFLYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798104894;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=2rhmpxooPSuspyga7NB7a3dvvUckb8oF/nRVMTJ9KiA=;
	b=ZSXT3v0W+I4cxgyeJ9CgcxOpfiIagg5ncbbNFZKctZlQILo+Du05khVhki93EbVmPOG4
	 WbSGxTAkX5kHjJ6EYvjSYqHVs4yXH/ZX112vGRhja9kv7imZHbJOGlp/KgSzw7Ga3O1zI
	 xZe5xUPoy9exAq5RXVgwZo+KOHDLiHs6rKZnTsT9+iDOC20uoEyLm/xLVyBUTBFPJL8jH
	 ebzGHF2lsHsv3al79oeiVIO9ECqAAOIfd1gjGtap5n6CoQmnUINikdH9VcKJpSBIAXcgp
	 3ILd8PVbNEXZ2/831ud2BtqLphWVAKVkPVqDtgVrYEEfWLmRpZVSAYaSFLO3mANda5Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798104894;
	bh=2rhmpxooPSuspyga7NB7a3dvvUckb8oF/nRVMTJ9KiA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z4wEoEX9UWKB5dDTSRCwbSXb4rHoOEca8OGBppQBgqvPgCayBqEA6seL47DPLYNOZ
	 8ZkP2b1OIhjtzB6dn2XKLYeKhmYOGFO4myBXfDoDCsnIa89xC/Q+UMYRaWt5Oh5DQP
	 OE1AuaQaVLyB32Xc8kdF+NR1D+cklWCEtUApIfRMvLhstq+UOVxyKztaFqUSEOEQoe
	 Yj78Waqi+x2F4V7Z3HuZCc46IzDzds3ngvTYsJSsGbApSJ0iCEXCpmAkIkus13bZwN
	 z54jN18eysDZD0m/JSXHTVK2F+SJVHkzIp6K+ikbfLvWr3aThwCvufIpAQ4q/jyjc2
	 ZRSpPuPTEB5MQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C17D0810BA;
	Thu, 24 Dec 2026 09:34:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9BDA16C
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 09:34:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 81E4E400B3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 09:34:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8OgzmyA2I0DE for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 09:34:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 865E04008F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12b; helo=mail-yx1-xb12b.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=yiOPzmNR
Received: from mail-yx1-xb12b.google.com (mail-yx1-xb12b.google.com
 [IPv6:2607:f8b0:4864:20::b12b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 865E04008F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 09:34:51 +0000 (UTC)
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-681ead3b7d8so2423137d50.3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 01:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798104890; x=1798709690;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2rhmpxooPSuspyga7NB7a3dvvUckb8oF/nRVMTJ9KiA=;
 b=yiOPzmNR+2VOooUpLtPibCSMG6BGSLcLZVy0w5qEt1vOhjycWGXjaoFzyE8o6ZN4wG
 gphOF2jgYUgdiWzjkhatM8UdBmIZSLKPCuYjiBN7NZVEEL2+qkIlNaEdNIz1CCHBNJAK
 e9DyZT/Vjax+r6c5wOAy14ycscIJ4SFFmmjQYef5HfMzHQuIKceKYJSR8Pbj+Wv18h84
 uyXM3o3GaFaytFigjOdfNYjIfimamfFmgURB0BsWTlvFDKSyQWZHtmNZXTAFBp4+GyZZ
 xxsiGmOt0zrtYljeKQK5kXwZu/8Ts4c+cqcjUpH1xlfI52rZQzZfbcK7nLBgev6IKPzH
 YM2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798104890; x=1798709690;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2rhmpxooPSuspyga7NB7a3dvvUckb8oF/nRVMTJ9KiA=;
 b=bZlvx+4uoimHNu4vstnUl0KlhHlnughZ9uTJN3fCXWtz98oVZV8T+0vNBpFD8B5lgH
 FFDP3lwlBt+tYABUFfBPSpaWgG6JfWLbxG1p9M3THhP0LMPbMBbGqBBorhYQb+Wkf9K7
 SxpU/r3pZ5jEojRFjXEAqqr/v+UOBSRBC7PKjxvKIZcis5gU9B0qNr2ao2XMSlGL3YUs
 n3Xw7zuAWg250k/5y0VSKZB30rei40qmC54BKedHNNA1lHRvtL2exY2hRt4zoe/H2vlj
 wA5DTExgwkAYtwdO0T4zqPnXnASwP2zijaAbIbVhh6p8mpp36CVt7smY8rXwdfNhd3NK
 uyjg==
X-Forwarded-Encrypted: i=1;
 AL+hErGxF4tlnIxG/CYFhliP2YuCgz5nL4yR2+18iXPd9x5ONUEvJwTAqgBVK9EqgFQCS7JsCZLfiCc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH5C36EI32euB5ON80PXk3ekUT3P8KuUfTI+SG3Vt4E/crzG6Dt
 c+1AnL6mreXxorqJxIlkzqzOWdBA7N55bueJPeyM8ZkUweVVlOIR72BnDKuQluM6dyFD6kuRRMS
 Di8GyyI7f1svtMY3R3yfORm/LnpJJNfnNJnmFRvJHUA==
X-Gm-Gg: AZFdTZeHGaeYlpZKMQu7a2VjwDdr1kSMxVbH7T3sS4USk2mPFWfMTu4jDicK2wLIHCh
 iB4qKWustjSzl2P+XM3+zwkTie9tkH/M+i18UnCEukpKFcKcd1d6PVPKiBHhZhZzqPMeyUv0sqY
 0Do6WKCZA1L+xSkmYC0nEUgKEVp+XuEiJWBQGtExyn88SkSCIy0FPbePVriXoqTchQpnSghJZ6W
 a5HxDDrTel9Pham+clNg6+hrgkslpwNoYipWlluHxCYD6N064DO5czdommpzwrjQ3PlUTmRiv3r
 rD8YKBG/FbHR1hUjCrHucE2btQ78bcPappRCjqhbQ2qx0nAkWFre5lgkf4MJVvnN16EfQVO/ERF
 Vvh9ZHmzKuCCU5D3803ECCwqdwnWYc//tMf8xq+jB++WeG8VucU/RhZRtsprcwX+e5/BDgyr8Bq
 p2Q+pqlcUuBPBIXMWr61/w5oP3Sz/5O/13crUYruwbFjBINrPLqhLQEWeSeejKQayY0v/3iU2rq
 tltI/0lXvt5Py1ixaF7GTQ8abddI8/XRJdNbQ3UP8YuBdzkrGYw0s/BG+kCdBYUiBPYvEDElK1I
 vizcUJEJDt0hEvqzY5T8SsyC5eO0qaFYXQPnL3KhSvZKvSKUfjY5fMCMQCZDIlYFj7GDthyi55f
 r1pJi0nbm2TH2W10qGt9ul5GPWWDS5wHrjdmHJnug9fpMGqXvGO+Oy+41rU8yL8+F1toU94NmXV
 W3ZiOtWfFtnxBI+agadeHKCcDnC6zXKMwI1F9JeKwfmmzXz2bzVQ9xoO95t6FQ03tMhzHS0LW6d
 u0YPxyqrs9G9wIFvA==
X-Received: by 2002:a05:690e:4513:20b0:680:a710:b0ef with SMTP id
 956f58d0204a3-6820eb8f9f1mr1522395d50.121.1798104889917; Thu, 24 Dec 2026
 01:34:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222072543.180047-1-aswin.murugan@oss.qualcomm.com>
 <20261222072543.180047-4-aswin.murugan@oss.qualcomm.com>
In-Reply-To: <20261222072543.180047-4-aswin.murugan@oss.qualcomm.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Thu, 24 Dec 2026 11:34:12 +0200
X-Gm-Features: Aa3M54rWLt5UYnqgMa9c7H8uFNnVce_7Jy5WlLeAtQPhLZTQMH0w7fL5cZBEtFI
Message-ID: <CAC_iWjKxjHXCkje=C3b0b=9UsDRRmDsnZuHVneA+AnPbHEZF8A@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] efi_loader: Skip serial console-size query when
 disconnected
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, xypron.glpk@gmx.de, 
 balaji.selvanathan@oss.qualcomm.com, david@ixit.cz, Michael.Srba@seznam.cz, 
 quentin.schulz@cherry.de, hehongbo918@gmail.com, kforce@gmail.com, 
 tomaspaukrt@email.cz, jbx6244@gmail.com, naveen.osdev@gmail.com, 
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aswin

Can you split this into 3 patches? The uclass, the driver and the EFI
changes so we can review them per subsystem?

Thanks
/Ilias

On Tue, 22 Dec 2026 at 09:26, Aswin Murugan
<aswin.murugan@oss.qualcomm.com> wrote:
>
> efi_setup_console_size() falls back to query_console_serial(), which
> sends an ANSI cursor-position query and waits up to 100 ms for a
> response. Without a connected debug cable, this introduces an
> unnecessary delay during EFI image startup.
>
> Add an optional is_connected() serial driver operation and a
> serial_is_connected() uclass wrapper, defaulting to connected for
> drivers without this operation. Implement it in the MSM GENI driver
> using the existing cable state and skip the console-size probe
> when the active serial device is disconnected.
>
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
> ---
>  drivers/serial/serial-uclass.c   | 10 ++++++++++
>  drivers/serial/serial_msm_geni.c |  8 ++++++++
>  include/serial.h                 | 24 ++++++++++++++++++++++++
>  lib/efi_loader/efi_console.c     | 17 ++++++++++++++++-
>  4 files changed, 58 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/serial/serial-uclass.c b/drivers/serial/serial-uclass.c
> index 9be2ad270ad..7b96cf37638 100644
> --- a/drivers/serial/serial-uclass.c
> +++ b/drivers/serial/serial-uclass.c
> @@ -470,6 +470,16 @@ int serial_getinfo(struct udevice *dev, struct serial_device_info *info)
>         return -EINVAL;
>  }
>
> +bool serial_is_connected(struct udevice *dev)
> +{
> +       struct dm_serial_ops *ops = serial_get_ops(dev);
> +
> +       if (ops->is_connected)
> +               return ops->is_connected(dev);
> +
> +       return true;
> +}
> +
>  void serial_stdio_init(void)
>  {
>  }
> diff --git a/drivers/serial/serial_msm_geni.c b/drivers/serial/serial_msm_geni.c
> index d278d606645..4172df7ff1e 100644
> --- a/drivers/serial/serial_msm_geni.c
> +++ b/drivers/serial/serial_msm_geni.c
> @@ -532,11 +532,19 @@ static int msm_serial_pending(struct udevice *dev, bool input)
>                            TX_FIFO_WC_MSK;
>  }
>
> +static bool msm_serial_is_connected(struct udevice *dev)
> +{
> +       struct msm_serial_data *priv = dev_get_priv(dev);
> +
> +       return priv->cable_connected;
> +}
> +
>  static const struct dm_serial_ops msm_serial_ops = {
>         .putc = msm_serial_putc,
>         .pending = msm_serial_pending,
>         .getc = msm_serial_getc,
>         .setbrg = msm_serial_setbrg,
> +       .is_connected = msm_serial_is_connected,
>  };
>
>  static int geni_set_oversampling(struct udevice *dev)
> diff --git a/include/serial.h b/include/serial.h
> index 0a707ca730d..eced408d8e0 100644
> --- a/include/serial.h
> +++ b/include/serial.h
> @@ -265,6 +265,21 @@ struct dm_serial_ops {
>          * @return 0 if OK, -ve on error
>          */
>         int (*getinfo)(struct udevice *dev, struct serial_device_info *info);
> +       /**
> +        * is_connected() - Check whether a remote terminal/host is attached
> +        *
> +        * This is optional and only meaningful for drivers that can sense a
> +        * real transport-level connection, e.g. a UART that detects a
> +        * disconnected debug cable through a sustained break condition.
> +        * Drivers that do not implement it are assumed to always be
> +        * connected, so callers must treat the absence of this op the same
> +        * as a true return value.
> +        *
> +        * @dev: Device pointer
> +        * @return true if connected or connection state is unknown, false
> +        * if known to be disconnected
> +        */
> +       bool (*is_connected)(struct udevice *dev);
>  };
>
>  /**
> @@ -322,6 +337,15 @@ int serial_setconfig(struct udevice *dev, uint config);
>   */
>  int serial_getinfo(struct udevice *dev, struct serial_device_info *info);
>
> +/**
> + * serial_is_connected() - Check whether a remote terminal/host is attached
> + *
> + * @dev: Device pointer
> + * Return: true if connected or connection state is unknown, false if known
> + * to be disconnected
> + */
> +bool serial_is_connected(struct udevice *dev);
> +
>  /**
>   * fetch_baud_from_dtb() - Fetch the baudrate value from DT
>   *
> diff --git a/lib/efi_loader/efi_console.c b/lib/efi_loader/efi_console.c
> index 8d076058280..025607b81d0 100644
> --- a/lib/efi_loader/efi_console.c
> +++ b/lib/efi_loader/efi_console.c
> @@ -17,10 +17,14 @@
>  #include <efi_loader.h>
>  #include <env.h>
>  #include <log.h>
> +#include <serial.h>
>  #include <stdio_dev.h>
>  #include <video_console.h>
> +#include <asm/global_data.h>
>  #include <linux/delay.h>
>
> +DECLARE_GLOBAL_DATA_PTR;
> +
>  #define EFI_COUT_MODE_2 2
>  #define EFI_MAX_COUT_MODE 3
>
> @@ -371,7 +375,18 @@ void efi_setup_console_size(void)
>         if (IS_ENABLED(CONFIG_VIDEO))
>                 ret = query_vidconsole(&rows, &cols);
>         if (ret) {
> -               if (no_ansi)
> +               /*
> +                * Querying the size over a serial line relies on a remote
> +                * terminal answering an ANSI escape sequence. If the serial
> +                * driver knows no cable/terminal is attached, that answer
> +                * can never arrive, so skip the query instead of waiting
> +                * out its timeout.
> +                */
> +               bool serial_disconnected = CONFIG_IS_ENABLED(DM_SERIAL) &&
> +                       gd->cur_serial_dev &&
> +                       !serial_is_connected(gd->cur_serial_dev);
> +
> +               if (no_ansi || serial_disconnected)
>                         ret = 0;
>                 else
>                         ret = query_console_serial(&rows, &cols);
> --
> 2.34.1
>
