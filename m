Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C0D606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 21:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=te4vGcOG;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EMPi/Iw2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BAB7680F29;
	Tue,  8 Dec 2026 21:06:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xD5gMP0qYmrO; Tue,  8 Dec 2026 21:06:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8514380C9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796764013;
	b=fEU6F9aZmowgtfOf5FXmhHVpuPF/8aCpKF429CyX1pNuu+t9eWnqNaBcSk0h04uj1N3J
	 W9mKJ1ROZoTsnczZN2ts7tbHRjNmvqSXUCFWWx1+ajhP2ha5BQiqliDndo0e+2x6oZZ+K
	 jglnJQ11XfQTP5a7Hzc7GZJKDk2/lmg5Q8G9ujVSuBeavjM/J+G3yVYkeFzG2rH0dBnTV
	 qfWSfKHMzWmQujEWZRJ2xbD/6ykoEGfp8LEru/GBn3NR/2nqEj4YYzXA0qkM7rc50e1ic
	 5oAofT+8/H1oL/96xNxkt88yokyl+55TyVq5gZvSpd+1aqKMMSkhbdeUt0N/bEgYvVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796764013;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Virus-Scanned:X-Virus-Status:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9V5iS8VgZeIVpl0moNQIaapXenrdleLZ79KvzIKWnU8=;
	b=q/H+EGPId9OGx8K3LuYzOlKR/xS8dOggXr0ATe/64R/Ax9Uedlz+j3MDlkQyCaj6GHxD
	 oP7y4cyihjeTnl5KAOGu3b2qPCvX8saP0Voz1CAh8FJQ9ytLWjCErEVgDaRMdzczNbpXn
	 HF3QcDg3v3w8NeVBt71w1CJ/MTmgcYW59pPSLjFIUZEdiwopuRRDF3/S2bdcnaapnpcz0
	 SfhDAu55qPvK69JA0ehgyfW88F2dP7jqX+exPzhWzYG1A+IyfGg8UZ3xEstMYzt1fZAFU
	 60AtyptoXAdgEBy2BR3UnDqcpsknH3AO2Y4ArtWEuKGkexaG9259RgWyzFZIKo/v3YA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796764013;
	bh=9V5iS8VgZeIVpl0moNQIaapXenrdleLZ79KvzIKWnU8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=te4vGcOGxxghSKVYl2HWbKxYPTKwbhB20HWeRbaZ+19SI1IZK+c3PO3tkHRE8AYSV
	 XR/5mbx82zvbsM6LrANlOjYfUF1HMpK/p2UirYo78mogDjXu5qh+32wB3CIgkQhHUq
	 rRFMmAs3f6QlBOsoOhih0Rf7BEq0gLqEBLPvbGESWBCFQSV593jLpydBUJm1lVLLkc
	 EK2OJcbgs7CgUctdVrj8Re5AdkehXbCkrmo/Qs0OnKt5CNlZyl5fOQstMb5SLme9dN
	 LZhVuaDW+M8f/r5Wrpk4idK9ty/bxSmG/ebikF8iVpYni0Vr6dycugUuSYuqZfknDU
	 59QyxNhpM9Rkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8514380C9C;
	Tue,  8 Dec 2026 21:06:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 966DB18CE
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:06:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 886A0405AC
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:06:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6b66MJEfw00q for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 21:06:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 65493405AA
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=EMPi/Iw2
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 65493405AA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:06:48 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 7C57F844F6; Tue,  8 Dec 2026 22:06:44 +0100 (CET)
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 4A63283108
 for <u-boot@lists.denx.de>; Tue,  8 Dec 2026 22:06:37 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=baylibre.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=glaroque@baylibre.com
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so210601f8f.0
 for <u-boot@lists.denx.de>; Tue, 08 Dec 2026 13:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796763996; x=1797368796; darn=lists.denx.de;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9V5iS8VgZeIVpl0moNQIaapXenrdleLZ79KvzIKWnU8=;
 b=EMPi/Iw2SeBAMCeQvrJOGR39XbEqhXXP3vzGsR2goy/ZnTyCJpH7fY8DHTLHNn05/4
 u6oN6ClOIpFGdAt4vfTq1OgxU8sYBJ+khsQ4OyA7YjunZ24v54ISa6MjS3hAl9qpQrny
 gHaes6Y5zlp8caJPw2itinSV0D4ftgObmGe+pa1Ag6Y+/ZewMUdq42lSDQd6xecQrYV0
 TdmxDlrLq+gwiGppAexqwp5EwYfw3BwcnGtwML3ulVmNfBf99mF59RzBGI2U8ui0kFf5
 Wn4A/S4Rw0lMXCY8JV2uSBNT/miqeUa3LKMT5fPSbEySQnc6DoVgb0XQLych5zg7HeJN
 ZGfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763996; x=1797368796;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9V5iS8VgZeIVpl0moNQIaapXenrdleLZ79KvzIKWnU8=;
 b=CZI7wz3cx9Iw0QYOhE3D10JR+H+npkde8AngNsdtnF25Wz1e6rUS6Y7x3C0jbw6z2j
 V/qCGg5JX9ConSHx8+xlX/trUjP3dp3Tgfw5bLzcw7Ad6RJRy4yZ72kGE76bSRp3Bc9j
 O8spYIYrFhK9C68Tkioz4IcHx1dpJSJ+E5HR1IIKj954dGJ6smewUVXaFdSLAnsp6PnJ
 gydBLXwlegeRzn0e1z99fWP/Ov9iCHKLyxTIrgERid2bK2UkXT1rnXVmaIglt30nRJ+i
 ADCnIQwSXdgwhAKJjZPMzfwitw/og+ME3MJeYtahk6j6HxOOlTiMbFSy09Vc07MQ3xuX
 3NiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFhvofK13vJJvjZ2BfcEfNZ3S/2yMibH7P22hL+HaDlgRuZgfZtoC+qT4jlZsrbLYCa3YZAIkY=@lists.denx.de
X-Gm-Message-State: AB4q+uGiCPm2f76VsdLPrBuP9dq9X4ObagaGdtSVCNyaQEJW/c2hU6T5
 /pS0PkUvS61wBrJte8Y07SeqAHtJA0qDT0+8JBqkveeau1qpPhFze/wH11w+BWGXXD8=
X-Gm-Gg: AZFdTZeSdZk4Ix/mJVoqYdkDzyRW1UQ2iX/j3Ih23NeTfPOBxxlNYFsUe099fxAUOeh
 lKLNC9c45M68OdhKTaucAR5HmRDOGhogKDZbgWrMOlhj2dFYO/DEMO/+1o5myZ4jDkhyXGIKZiw
 1Vnldgm6IYdD/whN6luzsJ1SMYCLgPsh0pxRwlLqo6kXgsbeyGgVUZ/xVzgzPAsjH8k4gc1UQQ7
 XZChF0WRZlOkOQkk34LIqQWAKHUbkNds0zmRsDW1MEPUYSdMvdGVTqRSDYEz8oY9RS6rGGqelE9
 pJ6JpUN5TN4UyDV1In8k0VRFKGfXpOp6dxVkUBHXl+wv86RhHVpy3LVsK341fqQFhC7+eDEtKYE
 tGBL5WtZOmpvDh2y5Sjr7O0b8Ea88DGUCGHNid2u3HOpYAfF98Fnr0dNTqOyH9Y1uxi958ISJpN
 QxSQHY6LpbR4Uzwj6HbISzWp6fB78lBtXE/Arll9Fmb1E9MxkMF7vfPmhdusbbF5v/fQojq6np9
 UXqLKB4Bm3HNBuXxeakgUU6Uu7Co8PFOW/QtqkFns7RAhVKmzV83E8FmvQzrAVH+nlA7KA9kUFa
 C49adMPTFsm0LDeCiMnp12oc09jAgaxy497C5IfYuhg68YGFLcQ=
X-Received: by 2002:a05:6000:258a:b0:4a4:7328:21f1 with SMTP id
 ffacd0b85a97d-4e047fedd30mr1108736f8f.24.1796763996430; 
 Tue, 08 Dec 2026 13:06:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02867144csm1542198f8f.22.2026.12.08.13.06.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:06:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/9] fastboot: Add
 board_fastboot_flash/erase/get_part_info hooks
From: Guillaume La Roque <glaroque@baylibre.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Thierry Reding <treding@nvidia.com>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 =?utf-8?q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Ion Agorria <ion@agorria.com>, Peter Geis <pgwipeout@gmail.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, u-boot@lists.denx.de
In-Reply-To: <20261205100545.106967-2-clamor95@gmail.com>
References: <20261205100545.106967-1-clamor95@gmail.com>
 <20261205100545.106967-2-clamor95@gmail.com>
Date: Tue, 08 Dec 2026 22:06:32 +0100
Message-Id: <179676399294.839739.6764328372501882126.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796763995; l=8436;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=ghwTbf6ayApHoA+3foY5hHaA+1swhHDKQQZ/crXoPbk=;
 b=IILTwpgTM7ZhZxtkPyUuvbJPEblYxglypgSuR8HFvBTQZ2YX8B+ZcOizGc2xPrw8qPMbCX5Uq
 pyPkHrrSEpwBl7Qq62TiBEQ3MSP1xZBr52NjtzvCaXVFC3k2jzErHrs
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,
	SPF_HELO_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,


> This allows boards to intercept fastboot flash/erase and modify/change
> behavior according to board specifics like AES encryption or RSA signing.
> Add board_fastboot_get_part_info to provide info as fastboot tool queries
> during flash/erase.
> 
> Signed-off-by: Ion Agorria <ion@agorria.com>
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  doc/android/fastboot.rst      | 28 ++++++++++++++
>  drivers/fastboot/fb_command.c | 70 +++++++++++++++++++++++++++++++++++
>  drivers/fastboot/fb_getvar.c  | 30 +++++++++++++++
>  3 files changed, 128 insertions(+)
>
> diff --git a/doc/android/fastboot.rst b/doc/android/fastboot.rst
> index 8e15f287f9b4..e97a20365a7c 100644
> --- a/doc/android/fastboot.rst
> +++ b/doc/android/fastboot.rst
> @@ -331,6 +331,34 @@ In this case, ``cmd_parameter`` argument of the function ``fastboot_oem_board()`
>  will contain string "write_bootloader" and ``data`` argument is a pointer to
>  fastboot input buffer, which contains the contents of bootloader.img file.
>  
> +Adding Custom Flashing/Erasing Hooks
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +U-Boot allows adding a custom hook that intercepts fastboot flash and erase
> +commands for partitions requiring special handling. The hook requires
> +FASTBOOT_FLASH to be enabled and is implemented via the ``board_fastboot_flash()``,
> +``board_fastboot_erase()``, and ``board_fastboot_get_part_info()`` helpers.
> +
> +``board_fastboot_flash()`` and ``board_fastboot_erase()`` intercept flash and erase
> +operations. The ``char *cmd_parameter`` argument contains the partition name and
> +should be used to determine which partition to operate on, even if it is not a
> +physical partition. For example, Tegra devices require the bootloader to be
> +encrypted with the internal AES engine (for production devices pre-Tegra 4) and
> +the BCT to be decrypted, updated, and re-encrypted. This hook lets you perform
> +this operation seamlessly for the end user via just::
> +
> +    $ fastboot flash bootloader u-boot-dtb-tegra.bin
> +
> +``board_fastboot_get_part_info()`` reports the size of special partitions. For
> +example, Tegra devices use boot0/boot1 to store the bootloader and BCT. This
> +allows exposing the entire mmcblk0 to the user without risking the boot chain,
> +while none of those special partitions can be exposed through standard means.
> +This helper resolves that limitation.
> +
> +Helpers that handle the request must return 0, after which no further handlers
> +for this parameter are called. Returning -ENOTSUPP continues normal execution,
> +while returning a negative error code (-error) aborts.
> +
>  References
>  ----------
>  
> diff --git a/drivers/fastboot/fb_command.c b/drivers/fastboot/fb_command.c
> index 63b0f5705fe3..8a336913839f 100644
> --- a/drivers/fastboot/fb_command.c
> +++ b/drivers/fastboot/fb_command.c
> @@ -27,6 +27,49 @@
>  
>  #define FASTBOOT_DOT_LINE_WIDTH_DEFAULT	74
>  
> +/**
> + * board_fastboot_flash() - board-specific hook for flashing
> + *
> + * @cmd_parameter: Pointer to command parameter
> + * @download_buffer: Pointer to fastboot download parameter
> + * @download_bytes: Size of downloaded file in bytes
> + * @response: Pointer to fastboot response buffer
> + *
> + * Implement a board-specific hook for partitions that require specific
> + * treatment, such as encryption, dependency updates, etc.
> + *
> + * This call is triggered first, before any other fastboot flash helpers.
> + *
> + * Return: 0 on success, or a negative errno on failure, which will trigger an
> + * abort of any fastboot flash events. Returning -ENOTSUPP will not trigger a
> + * stop of fastboot flash events.
> + */
> +__weak int board_fastboot_flash(char *cmd_parameter, void *download_buffer,
> +				u32 download_bytes, char *response)
> +{
> +	return -ENOTSUPP;
> +}
> +
> +/**
> + * board_fastboot_erase() - board-specific hook for erasing
> + *
> + * @cmd_parameter: Pointer to command parameter
> + * @response: Pointer to fastboot response buffer
> + *
> + * Implement a board-specific hook for partitions that require specific
> + * treatment, such as dependency updates, flags setting, etc.
> + *
> + * This call is triggered first, before any other fastboot erase helpers.
> + *
> + * Return: 0 on success, or a negative errno on failure, which will trigger an
> + * abort of any fastboot erase events. Returning -ENOTSUPP will not trigger a
> + * stop of fastboot erase events.
> + */
> +__weak int board_fastboot_erase(const char *cmd_parameter, char *response)
> +{
> +	return -ENOTSUPP;
> +}
> +
>  /**
>   * image_size - final fastboot image size
>   */
> @@ -458,9 +501,23 @@ void fastboot_data_complete(char *response)
>   */
>  static void __maybe_unused flash(char *cmd_parameter, char *response)
>  {
> +	int ret;
> +
>  	if (flashing_refuse_if_locked(response))
>  		return;
>  
> +	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH)) {

not needed flash was enable only if FASTBOOT_FLASH is set.

> +		ret = board_fastboot_flash(cmd_parameter, fastboot_buf_addr,
> +					   image_size, response);
> +		if (!ret)
> +			return;
> +
> +		if (ret && ret != -ENOTSUPP) {
> +			pr_debug("board_fastboot_flash failed with %d", ret);
> +			return;
> +		}
> +	}
> +
>  	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK))
>  		fastboot_block_flash_write(cmd_parameter, fastboot_buf_addr,
>  					   image_size, response);
> @@ -489,6 +546,19 @@ static void __maybe_unused flash(char *cmd_parameter, char *response)
>   */
>  static void __maybe_unused erase_partition(const char *name, char *response)
>  {
> +	int ret;
> +
> +	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH)) {

Same here

> +		ret = board_fastboot_erase(name, response);
> +		if (!ret)
> +			return;
> +
> +		if (ret && ret != -ENOTSUPP) {
> +			pr_debug("board_fastboot_flash failed with %d", ret);
nit flash instead of erase 
> +			return;
> +		}
> +	}
> +

erase_partition() is also called by flashing_wipe_userdata(), for
"userdata" and "metadata" on every lock state change. A board hook
that returns 0 for those without erasing them would skip that wipe.
Could you mention it in the kernel-doc, so boards know this hook is
on that path too?

Guillaume

>  	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK))
>  		fastboot_block_erase(name, response);
>  
> diff --git a/drivers/fastboot/fb_getvar.c b/drivers/fastboot/fb_getvar.c
> index a85e1b0915a8..fee269b5d856 100644
> --- a/drivers/fastboot/fb_getvar.c
> +++ b/drivers/fastboot/fb_getvar.c
> @@ -32,6 +32,30 @@ static void getvar_is_userspace(char *var_parameter, char *response);
>  static void getvar_unlocked(char *var_parameter, char *response);
>  #endif
>  
> +/**
> + * board_fastboot_get_part_info() - board-specific hook to get partition size
> + *
> + * @part_name: Info for which partition name to look for
> + * @response: Pointer to fastboot response buffer
> + * @size: If not NULL, will contain partition size
> + *
> + * Implement a board-specific size check hook for partitions that require
> + * specific treatment, such as composed or hidden partitions etc.
> + *
> + * This call is triggered first, before any other fastboot get_part_info
> + * helpers.
> + *
> + * Return: the partition number on match (starting on 0), -1 on no match, or
> + * a negative errno on failure, which will trigger an abort of any fastboot
> + * get_part_info events. Returning -ENOTSUPP will not trigger a stop of
> + * fastboot get_part_info events.
> + */
> +__weak int board_fastboot_get_part_info(const char *part_name, char *response,
> +					size_t *size)
> +{
> +	return -ENOTSUPP;
> +}
> +
>  static const struct {
>  	const char *variable;
>  	bool list;
> @@ -125,6 +149,12 @@ static int getvar_get_part_info(const char *part_name, char *response,
>  	struct disk_partition disk_part;
>  	struct part_info *part_info;
>  
> +	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH)) {

same here


> +		r = board_fastboot_get_part_info(part_name, response, size);
> +		if (r != -ENOTSUPP)
> +			return r;
> +	}
> +
>  	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK)) {
>  		r = fastboot_block_get_part_info(part_name, &dev_desc, &disk_part,
>  						 response);
Guillaume

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
