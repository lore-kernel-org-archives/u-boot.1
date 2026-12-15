Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FDA606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CZ/q5AFJ;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=5m/+b9Ar
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4542C607D8;
	Tue, 15 Dec 2026 09:22:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3jIwmBemeDil; Tue, 15 Dec 2026 09:22:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2675C60786
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797326524;
	b=qd1itTFynwgK0WvLlJZwHU9kLbFBT7sBO1w/sVomqAKT0lWTwLOTAYxa824ue3+AOowJ
	 FnfkzuUAd74S2QsoMp7eSANrGwxcwx4uwh5tn3PJPlKxszSzNdbfXjTXn4F74JBClI9vP
	 GprwijxQoJ5A/5SaI/TFRRjgn+0fv5lXdPv9/9b92LSbnIrQ9F9GjKEv145wI5C1YJ23O
	 RK4vPuNhVMnfEd/CL73XIrxQT/+NosXrb/TiBjmOJtuqej8KWuQb/gnFXaMr+1H3k1s10
	 xURLcp3tuNCYNM3INkbXD9YQCFooiU5PV4r6+jRG6Y8vF+II570q3J6W/s+RPFk87Vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797326524;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=LK8ho6dUpafGPOPIm2lKdxBCD2QZ+P11LMVGmhN5l6E=;
	b=tAWvg6MzcTIxcCNckC+J6LGHJTqUxNX6MxoD94qawhgKxoU3chO8NgRdgnGRlaDxJyrx
	 VaFhT2s4j8ti9mdGA08eiMZCiUNWSCK4ueku0I6BDPvztliaE9muhgkJVQopn8GQ4YJ00
	 fnLXr5zYbojTxBfuo/Q3RrI7g/ufhVdYmzzAHzPb8NlHCTwEbBJ3VC4gdKl78ULaNlaak
	 2oPTxvYMvTnjkd3g3Begxxukk80I8E+QbacQxSJKg4PNj6CdzEfyPA0CXwKOdnFlWs2WI
	 CQiSsvwhLtbO5p2jdNeEIZKp3DLYSI1TbKlXNL/4e9QvHB5zGEbzuj9sFbPr6+Eh6yw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797326524;
	bh=LK8ho6dUpafGPOPIm2lKdxBCD2QZ+P11LMVGmhN5l6E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CZ/q5AFJKxJadz8xlz++fPb8B9bNFhkFCJ+bZxPYGwxho5o7l//Qq9xx9zLObXsdt
	 utSwgglGF82TDPTlgh8IpQZziZUrsPrhnMm2mea81r0JZLXsFXupuzqVAC+OyJMd3i
	 4bE9OhYUeiJCnTYR/XbR9kldUyRCE73TuPxzldmX9QKyKF6t99ApAaqCBH8elZyiVI
	 kSJZmtKPNf0q5TS0LKnKpNNA506MT9JexlDhCalfyIgMJ4LJu1tYaZh2W8e3SkWyQC
	 n0tl23VuT9ADKmBSVZGu9z1dOt0fYwn3oSfUBrZpO+RuhWwXmCAcJbY++HRiKjZm3Y
	 n4xC5VW9TlTiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2675C60786;
	Tue, 15 Dec 2026 09:22:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F4C025C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:22:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 504FD80BD4
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:22:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mz6Mf2nkeugK for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:21:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E52B280A90
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=5m/+b9Ar
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E52B280A90
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:21:58 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c55ceef2408so78958666b.3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797326517; x=1797931317;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LK8ho6dUpafGPOPIm2lKdxBCD2QZ+P11LMVGmhN5l6E=;
 b=5m/+b9ArfvjAP/98RDb+pgmgKV1FUJLaRIhufKfGjG2+taOsKv/qkMQaG6vf91Q/MD
 b00NRC/GDw5tpzSRymhstBTIhr9NUYbolRLeAYvrIkSIGt8OJFx0smjIS9WWe07zbRJF
 hDIyoQxnO22/vKEH1/SM71jnY8qX8dtOWjL/BPSiupp0xWTlBEqPv+TtGo5Z0SoUJI/r
 mpW83qXHsiNKjBOwnUMGINQ4vY3hl5X0pE3QYOcVbUohLtF+/NDGc60GImb3LaB4m3Nr
 iyGPkSglWVayNZK5x7bAatolXZUEJo5ixtYAr+ZIHiJ6z5tEufOgWQsNx3p9Y5Ew++kX
 5eKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797326517; x=1797931317;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LK8ho6dUpafGPOPIm2lKdxBCD2QZ+P11LMVGmhN5l6E=;
 b=BAgb63Gjfq5OHwimsWPB0VmjwmJEXXKprKaYfr+7W4357atDTqtf4LkzYrqrwPzYvQ
 WU5OV0vlrMC2hNvauhNUkpWhBeFQL7zSK2fp8KozWjKJhjxH/RN6XXObg+dWYrADxP1P
 coDKmuuMakE8v1zoKD5w5FZmZkVN4rC3FDsDUARabXYE0IOr9ul7UOGC57M/bUOTA/e0
 BM/Tt9ptiWEiT2h2pHcu2JjhbyRWs4r33Oov3qyioS/Z9rskcb9q0XoVqVt2dHAE6+2c
 OfkjXtgkqvjtxfNtyMm/btWZf9mcsl6wZVTkSKNm73osPqj0l4jSfYmmZGMakKWi2VpN
 rmRA==
X-Gm-Message-State: AB4q+uGD9K84wvcbopNfkF8vov/nQx0agw+m/QusaH1x+oIcrD0YqjCu
 DByKmJblq48LaQ7/bsR46tjs5zPNd9ohMZq6b/nkWOtqGofHL/6JqnQTppelVj6uoyFnFTNuYxH
 xznFUAWIlkZwl59Wu6IxQuXiKZBRy+hFypuxXe0NhTw==
X-Gm-Gg: AZFdTZd5NT7pRv+Xfo6xbF5gYX7SANx8z2iDxtAmNIE/vV45col8cggl+fdi3LVIXbR
 C6Ee3VFHVD6YDPFy/WJIArlJ5f5y7/zrfCx76ABKW/tfChdkMHC6ZDa8Kgnhe+vqhIyBMi87FCN
 lhTLVyoE4P1P4OWTktUstCdK6calOj7dy01fgfoqJmeVWvceMxKszGaR95wxV8K6CM+3KgiKK9A
 zUpGrtetkT0MBVSc2cZ/MVK7zem4mm0+U+yzQNNn+1eAJo2Cnr8lP9j9WtaINIC+waxWR28iF36
 Sk1ryuZJCYJepC4zVQtou+D89EfFna9yPwwrSw84bLemC0nKokewJNj2KV4QS9dK8CjxFhpBNEi
 bcMMEU/zltMHriI2Nts0oPEMkLoazO0nCZh193GbXV3HPHIz501weqyLsMZvyuJktfbW960xD7t
 pkfLgAJjbU3PLbauY=
X-Received: by 2002:a05:6938:e090:b0:c56:b19:4374 with SMTP id
 a640c23a62f3a-c560b198611mr331544866b.23.1797326516675; Tue, 15 Dec 2026
 01:21:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
 <20261215-spl_ufs-v6-1-4059f4af7bfc@oss.qualcomm.com>
In-Reply-To: <20261215-spl_ufs-v6-1-4059f4af7bfc@oss.qualcomm.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 15 Dec 2026 13:21:48 +0400
X-Gm-Features: Aa3M54r1BWTg_QULp9WRzgySocfOjD0CpNAlukm8o0tALM4wfLZXobSUBCtE-QE
Message-ID: <CAKTNdwE_=AAeh0TuyCugbqAa8Spug8F5pV9m7w7jUSQB8FAO6Q@mail.gmail.com>
Subject: Re: [PATCH v6 1/6] spl: ufs: rename SPL_UFS_SUPPORT to SPL_UFS
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>, 
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, 
 Johan Jonker <jbx6244@gmail.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 David Lechner <dlechner@baylibre.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Peng Fan <peng.fan@nxp.com>, Daniel Golle <daniel@makrotopia.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Martin Herren <sputnik@on-the-web.ch>, Julien Masson <jmasson@baylibre.com>, 
 =?UTF-8?B?SsO2cmcgU29tbWVy?= <joerg@jo-so.de>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Denis Mukhin <dmukhin@ford.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Balaji,

On Tue, Dec 15, 2026 at 10:22=E2=80=AFAM Balaji Selvanathan
<balaji.selvanathan@oss.qualcomm.com> wrote:
>
> Rename the Kconfig symbol SPL_UFS_SUPPORT to SPL_UFS to match the
> other SPL storage options (SPL_SATA, SPL_MMC). The shorter name works
> with the $(PHASE_) prefix macro, so the Makefiles can use
> CONFIG_$(PHASE_)UFS for both SPL and U-Boot proper.
>
> Build scsi/ and ufs/ with CONFIG_$(PHASE_)UFS in drivers/Makefile and
> drop the unconditional "obj-y +=3D ufs/". Switch the ufs-uclass.o and
> charset.o rules to the $(PHASE_) form.
>
> Update the rk3576-u-boot.dtsi guard and the nanopi-m5-rk3576 and
> rock-4d-rk3576 defconfigs to match the renaming.
>
> Tested-by: David Lechner <dlechner@baylibre.com>
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> ---
> Changes in v5:
> - Squash the lib/Makefile and defconfig rename patches into this one
>   so every step builds and the RK3576 defconfigs keep SPL UFS enabled
> - Rename CONFIG_SPL_UFS_SUPPORT in arch/arm/dts/rk3576-u-boot.dtsi
> - Drop Tom Rini's Reviewed-by from the lib/Makefile patch, since this
>   patch now covers the whole rename
>
> Changes in v4:
> - Use CONFIG_$(PHASE_)UFS for both scsi/ and ufs/ in drivers/Makefile
>   and drop the unconditional "obj-y +=3D ufs/"
> - Switch drivers/ufs/Makefile's ufs-uclass.o rule to the $(PHASE_)
>   prefix macro
>
> Changes in v3:
> - Updated commit description to clarify on why SPL_UFS does not
>   need to depend on CONFIG_UFS
>
> Changes in v2:
> - newly added in v2
> ---
>  arch/arm/dts/rk3576-u-boot.dtsi    | 2 +-
>  common/spl/Kconfig                 | 7 +++----
>  common/spl/Makefile                | 2 +-
>  configs/nanopi-m5-rk3576_defconfig | 2 +-
>  configs/rock-4d-rk3576_defconfig   | 2 +-
>  drivers/Makefile                   | 3 +--
>  drivers/scsi/Makefile              | 2 +-
>  drivers/ufs/Kconfig                | 4 ++--
>  drivers/ufs/Makefile               | 2 +-
>  lib/Makefile                       | 2 +-
>  10 files changed, 13 insertions(+), 15 deletions(-)
>
> diff --git a/arch/arm/dts/rk3576-u-boot.dtsi b/arch/arm/dts/rk3576-u-boot=
.dtsi
> index 8db9495c6d4..a075f1e2cd2 100644
> --- a/arch/arm/dts/rk3576-u-boot.dtsi
> +++ b/arch/arm/dts/rk3576-u-boot.dtsi
> @@ -81,7 +81,7 @@
>         bootph-some-ram;
>  };
>
> -#ifdef CONFIG_SPL_UFS_SUPPORT
> +#ifdef CONFIG_SPL_UFS
>  &gpio4 {
>         /* This is specifically for GPIO4_D0, which is the only 1.2V capa=
ble
>          * pin on RK3576 available for use as the UFS device reset, thus
> diff --git a/common/spl/Kconfig b/common/spl/Kconfig
> index 4930ecb0861..c837f831212 100644
> --- a/common/spl/Kconfig
> +++ b/common/spl/Kconfig
> @@ -1639,9 +1639,8 @@ config SPL_THERMAL
>           automatic power-off when the temperature gets too high or low. =
Other
>           devices may be discrete but connected on a suitable bus.
>
> -config SPL_UFS_SUPPORT
> +config SPL_UFS
>         bool "Support loading from UFS"
> -       depends on UFS

If you are dropping this dependency here, you may want to lift what
UFS itself depends on or selects - at least "depends on SCSI" (which
doesn't have an SPL symbol). Otherwise you'll run into link errors
when those are missing (e.g. when the U-Boot proper is built without
UFS support, so nothing pulls them in independently).

As for CHARSET, maybe we could also select it from here and avoid the
special-case Makefile line?

[...]
> diff --git a/drivers/scsi/Makefile b/drivers/scsi/Makefile
> index c9af60d5d03..6d1f57bf101 100644
> --- a/drivers/scsi/Makefile
> +++ b/drivers/scsi/Makefile
> @@ -16,7 +16,7 @@ ifdef CONFIG_XPL_BUILD
>  ifdef CONFIG_SPL_SATA
>  obj-$(CONFIG_SCSI) +=3D scsi.o scsi-uclass.o
>  endif
> -ifdef CONFIG_SPL_UFS_SUPPORT
> +ifdef CONFIG_SPL_UFS
>  obj-$(CONFIG_SCSI) +=3D scsi.o scsi-uclass.o
>  endif
>  endif

IMO it would be great to introduce a proper SPL_SCSI symbol, and drop
this bunch of special-case switches in the Makefile. That should make
it much cleaner and keep the dependencies in Kconfig, where they
belong. Let's see what Neil thinks.

[...]
> diff --git a/drivers/ufs/Makefile b/drivers/ufs/Makefile
> index d60440ca119..c2744e32b96 100644
> --- a/drivers/ufs/Makefile
> +++ b/drivers/ufs/Makefile
> @@ -3,7 +3,7 @@
>  # Copyright (C) 2019 Texas Instruments Incorporated - https://www.ti.com
>  #
>
> -obj-$(CONFIG_UFS) +=3D ufs-uclass.o
> +obj-$(CONFIG_$(PHASE_)UFS) +=3D ufs-uclass.o
>  obj-$(CONFIG_UFS_AMD_VERSAL2) +=3D ufs-amd-versal2.o ufshcd-dwc.o
>  obj-$(CONFIG_UFS_CADENCE) +=3D cdns-platform.o
>  obj-$(CONFIG_UFS_MEDIATEK) +=3D ufs-mediatek.o
> diff --git a/lib/Makefile b/lib/Makefile
> index 925cb619807..6d1825028bd 100644
> --- a/lib/Makefile
> +++ b/lib/Makefile
> @@ -151,7 +151,7 @@ else
>  obj-$(CONFIG_$(PHASE_)SPRINTF) +=3D vsprintf.o
>  endif
>  obj-$(CONFIG_$(PHASE_)STRTO) +=3D strto.o
> -obj-$(CONFIG_$(PHASE_)UFS_SUPPORT) +=3D charset.o
> +obj-$(CONFIG_$(PHASE_)UFS) +=3D charset.o

Have you tried selecting CHARSET from Kconfig and dropping this bit altoget=
her?

Best regards,
Alexey
