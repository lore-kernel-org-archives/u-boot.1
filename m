Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE5C606A33B
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 13:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e9wp2Sw3;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o6Eoema/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A7414051F;
	Wed,  9 Dec 2026 13:07:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rROjGj_5iIDL; Wed,  9 Dec 2026 13:07:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1DCD840505
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796821657;
	b=LIcwDNhvf+wk5HjwwWJMUV54ptPhi0dfvtzaWTH12tDb8+bQ4KtPA3OGZeS0H+5M0m/P
	 vOAMwd/pYtrqF+6m/YCbwqywnuC+65LZz8yE0MRyD5PLaUbgKKf5SL17Zuj4Mp+lOuf5H
	 yMQ7VekVjRzsTuRFvSldTYxS9cppPL8Vr2ZKwnOed1M8QAmkrWdeytWV/jTW/tQ7t6Bd5
	 AhSqgEAQnDsF/rUSQzJ3tKlfp3arxe3EJqOwAg/FcMeHcEd2pftHSs99JkZ6qo4XNzUBT
	 /2sCgeASLILv1olhe9b7xqnxJd3G4LsCoQr/+H29PoFscoNiGGlDgsRpJVLl+cy0Upw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796821657;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vtiV52EOr56s2VBPPNFF1xu8w8rCHVFEn796BVM6/uc=;
	b=IfFkENk4acN/e0zy3XA0Z03kmrvQSNFcsjAYL0kKzO1QERcvpy2T2QCatt7KsiKIeeXJ
	 OmOd/81PUMi0LjblkNVCIq9Mo+diaD/Y9o0pGMX6KxCRSEnLcJCsNRgGWEX/OV+5a1vBU
	 qff+9J92TT6bqACwydq31l3Apnon6a+yAF4+sDVI/FbFjFbBHHPHS14SR1cXDwxTDo2Vj
	 IgiIVkEt3IsV3PyM0xDSdNYnW2LPSskMBcYGzXrHWcm1/BBsLMpqDDXR489QlluxR8tTH
	 SXNomHqr25b37yztMi4gDXpMS34GbZoAyynQVnA/sScIJE520VyOGTf4YdkvyfbPtsg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796821657;
	bh=vtiV52EOr56s2VBPPNFF1xu8w8rCHVFEn796BVM6/uc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e9wp2Sw3ZpneFy8EOuwfQ0a4RkaUhvuYKfjR25btAsuSv2RdxwYcPp+nD0vETuKkA
	 tm1jYwpaiieN4HCkWSeaHsKUsacTY4fXGfTBdDYGtVBZl44KIZ+xltX5kWmtzpXyaP
	 DddkbeQyG6qRjKv4i6Ekkp1m3q0a3hlb6X0pWUA5FbSjzbteMOk0+O/FebcG6kXSfV
	 G5lI5uKyZirmHXaQS/pf8B8UuWIWbnVyPwkut/fsIIG1IUtlxYyu6lBLDtpGdruuvZ
	 Cz6FLX/10yU46CSa85ZmiyhPw04vwDxOJEXZ51iEwUHbq0NIq+TTp0zVcqhF8llUyK
	 Hmuljw/kFINdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1DCD840505;
	Wed,  9 Dec 2026 13:07:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B08B1C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 13:07:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0C851400FE
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 13:07:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dh5Jgj4x4tst for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 13:07:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D939640076
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1130"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1130; helo=mail-yw1-x1130.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=o6Eoema/
Received: from mail-yw1-x1130.google.com (mail-yw1-x1130.google.com
 [IPv6:2607:f8b0:4864:20::1130])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D939640076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 13:07:33 +0000 (UTC)
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b5f67966adso8844517b3.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 05:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796821652; x=1797426452;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vtiV52EOr56s2VBPPNFF1xu8w8rCHVFEn796BVM6/uc=;
 b=o6Eoema/10vsSdNy4c3SOFJgG65PHF6yUV731yvIalKKkS3umRso2CacuyWwUm3ZzB
 2px8D68mVlhF04863xNEbGm8LBCs7LCnVpj+sYKvuj1iU/sXAG+0o5PmTdspIiXhT3Po
 eW0rmPcdT9A2yGEeHDi/2gyJz9ZxnmU3x/PC3fb2nuq7kv1+sOUo3mV8H5P743OLnIft
 xv5RQ9CfWuiL/HSihKL8vYOVjyCgogg+fHu8lEypeF7ZxXFNk+HtLQwepACTM6FV7Mgb
 u5cbSwArGQmto3K8mMqSnih8VLzHxPORDeZ8TP5r6LSNZv2sDphgSoUzOsccQ486s50q
 BkEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796821652; x=1797426452;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vtiV52EOr56s2VBPPNFF1xu8w8rCHVFEn796BVM6/uc=;
 b=XaN+bS6wzAFE7GBh9B8KQUYhq6VLDyiZLbySjManWTVVn5Ma+tbk3/F9BM03AX3DGI
 I9/QbZCFvVcKSfYyeNUSP1IFOc1GEqadLMSqW2dOozFpXS10xPCSvvFWbZSjKqj7v6Ge
 imNKFkb7AFc8JhvcETBiVcKY+fYkUcZkjfpNwka+7y5h6uVKp13i9xj8I/sfJ2NLOD8r
 09SjPTxWHzVyx9yLQFgGw3uoBiZkuHmOkRS0wItayUaCq+GDu+K72ODao3W11m3NE1Oo
 V1G1YuHjoS1INgYKdbpmc2jKm5Y3SOVcIggiqBp1nh9S6Q+4GG5miaplurgeTsfnXtm4
 hYkQ==
X-Gm-Message-State: APuU4Z/uMDC8vz5TP0Znx/oLINYYOHKtnoQxDbYmzygGDYrWnqoM5vS7
 shGoD3zLaISu5J6MXQ1q747A8fdoq3Z5O1GCzh/DszurYEyM/n5+vTn9S0X2D24ytDR5H/+XQ+x
 256Fnz3nc6Ob/nuj6DyThdVhqjLwVzJkkG+GAQHL3gg==
X-Gm-Gg: AZFdTZd8wxbLGaLno/t6+7KVazmDzDv3w5PpcITtT+Dnn+CXARPg9AE8oZrNT5r9lGS
 6D8PY60SmTiSK0USZs4w7VZreKeQvoq7Gzq4c1vxvjigHG4NOIrA+lxLTUGgxJ7nnDNCZQqwDZn
 MqH6rFlKdWNx/P2ROFcF7xnl4GaY6BvAVZd5J+zV5dtC1S36mHTXw8JgkzWw5vzBfYwWBk93q/I
 V+sH5dVJBgjGCr42jdDYN2AN0kr+LCM+PLV/zfKMK2p4AliA5xaSAQ2hHjoHMLU6as7WJPWRZA2
 aw+Fwpqm9vB8CbwWGEv3lvyCDAlEBs/003RuGv+Qnnfhf9ApHHO+jlV2nqhkFwKumNL/QYstQXD
 3EKCVvYWs6sqmnGdlexc6NqsgD4AqbK107Zb9Aa7OVEX86x1rvn/g3CdaoanJN68JBN9XSeRs+j
 vKwVgPzFuWtcyLpgrK6VByioksb5RS425gh+AMMKUrOwt3D5dPPXUoHo9Wkuw9iuu5vv30cua9p
 RKwyWUsBYEyd6f4vqFg2jb74r9DzA6+lWhQvYRkOfGegYO/PVG8Aawgf+hQxOIZMWl9J+6PsMQZ
 WOz2hduGGDY4xBBD1hkBf2YYF4YUngHuAdKDSG6GIeg17VK5sarxwo/OL6kOlG+dgbHslrIvzF1
 5C8esojiTDVgLcOf4h4SwHEv2fVGDdjUh6IwWZMJpE3UI4tywoGUntIbUtQkoj1SmbLUMIFntrw
 i/X5xcdUd2KKehAfh1GGeMtHkuid0B62a8OZjjzwOYyJlZRWY0lGG65hH6fdoD/KmFiOqO
X-Received: by 2002:a05:690c:f89:b0:8b3:8d8:e985 with SMTP id
 00721157ae682-8b735b7ae0bmr14045157b3.57.1796821651909; Wed, 09 Dec 2026
 05:07:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260828042828.3421664-1-padmarao.begari@amd.com>
 <20260828042828.3421664-3-padmarao.begari@amd.com>
In-Reply-To: <20260828042828.3421664-3-padmarao.begari@amd.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Wed, 9 Dec 2026 15:06:55 +0200
X-Gm-Features: Aa3M54piYIOHDJLBNxVEllGcgMrIXWtf-Ihnmkn1y65Yn6HE-OL9Ra9Ajx_a-Es
Message-ID: <CAC_iWj+SdMBmhOqnqbcAmfQ_eb6-oLx8jV1EEkKbLM1fvbQZFQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] efi_loader: expand disk device names with drive
 details
To: Padmarao Begari <padmarao.begari@amd.com>
Cc: u-boot@lists.u-boot-project.org, michal.simek@amd.com, git@amd.com, 
 Simon Glass <sjg@chromium.org>, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Padmarao,
Apologies for the delay.


[..]

> ---
> Changes in v2:
> - Reuse the print_size() formatting through the new snprint_size()
>   helper instead of open-coding the unit selection.
> - Build the suffix with a single snprintf() instead of a chain of
>   strlcat() calls into an intermediate buffer.
> - Limit the device name to 64 instead of 128 characters and fall back to
>   the capacity alone when the identification strings do not fit, so that
>   the entries stay within an 80 column terminal.
> - Document the limitation of the approach in the commit message.
> ---
>  include/efi_loader.h      | 12 +++++--
>  lib/efi_loader/efi_disk.c | 66 ++++++++++++++++++++++++++++++++++++++-
>  2 files changed, 75 insertions(+), 3 deletions(-)
>
> diff --git a/include/efi_loader.h b/include/efi_loader.h
> index 3a4d502631c..2bf48d2e169 100644
> --- a/include/efi_loader.h
> +++ b/include/efi_loader.h
> @@ -289,8 +289,16 @@ const char *__efi_nesting_dec(void);
>  #define EFI_CACHELINE_SIZE 128
>  #endif
>
> -/* max bootmenu title size for volume selection */
> -#define BOOTMENU_DEVICE_NAME_MAX 16
> +/*
> + * Max bootmenu title size for volume selection.
> + *
> + * The menu entries are drawn with absolute cursor positioning starting at
> + * column 7, see bootmenu_print_entry() and eficonfig_print_entry(), and are
> + * not truncated. A title which does not fit into a line wraps and thereby
> + * corrupts the menu layout, so keep it short enough for a terminal with
> + * 80 columns.
> + */
> +#define BOOTMENU_DEVICE_NAME_MAX 64

Won't this afftct the eficonfig information?
eficonfig_edit_boot_option() still uses EFICONFIG_DESCRIPTION_MAX 32

>
>  /* Key identifying current memory map */
>  extern efi_uintn_t efi_memory_map_key;
> diff --git a/lib/efi_loader/efi_disk.c b/lib/efi_loader/efi_disk.c
> index 4a3ace3a304..a9913ad33c4 100644
> --- a/lib/efi_loader/efi_disk.c
> +++ b/lib/efi_loader/efi_disk.c
> @@ -8,6 +8,7 @@
>  #define LOG_CATEGORY LOGC_EFI
>
>  #include <blk.h>
> +#include <display_options.h>
>  #include <dm.h>
>  #include <dm/device-internal.h>
>  #include <dm/tag.h>
> @@ -20,6 +21,8 @@
>  #include <part.h>
>  #include <malloc.h>
>
> +#include <linux/string.h>
> +
>  struct efi_system_partition efi_system_partition = {
>         .uclass_id = UCLASS_INVALID,
>  };
> @@ -814,9 +817,68 @@ int efi_disk_remove(void *ctx, struct event *event)
>
>  }
>
> +/**
> + * efi_disk_append_detail() - append capacity and vendor info to a device label
> + *
> + * Appends a " (size, vendor product)" suffix to @buf when the block
> + * descriptor carries readable capacity or identification strings.
> + *
> + * @desc:      block device descriptor
> + * @buf:       label buffer to append to (already contains base name)
> + * @size:      total size of @buf in bytes
> + */
> +static void efi_disk_append_detail(const struct blk_desc *desc,
> +                                  char *buf, int size)
> +{
> +       u64 capacity = (u64)desc->lba * desc->blksz;

isn't that the capacity of the entire disk? What happens if we got 2
partitions on the sam disk? won't both show the wrong size?

> +       char capacity_str[SIZE_STR_LEN];
> +       char vendor_buf[BLK_VEN_SIZE + 1];
> +       char product_buf[BLK_PRD_SIZE + 1];
> +       char *vendor, *product;
> +       int len = strlen(buf);
> +       int ret;
> +
> +       capacity_str[0] = '\0';
> +
> +       if (capacity)
> +               snprint_size(capacity_str, sizeof(capacity_str), capacity);
> +
> +       /*
> +        * Some drivers, e.g. usb_storage and nvme, do not strip the blanks the
> +        * identification strings are padded with. Use copies as strim()
> +        * modifies the string.
> +        */
> +       strlcpy(vendor_buf, desc->vendor, sizeof(vendor_buf));
> +       strlcpy(product_buf, desc->product, sizeof(product_buf));
> +       vendor = strim(vendor_buf);
> +       product = strim(product_buf);
> +
> +       if (!capacity_str[0] && !vendor[0] && !product[0])
> +               return;
> +
> +       ret = snprintf(buf + len, size - len, " (%s%s%s%s%s)", capacity_str,
> +                      capacity_str[0] && (vendor[0] || product[0]) ? ", " : "",
> +                      vendor, vendor[0] && product[0] ? " " : "",
> +                      product);
> +       if (ret >= size - len) {
> +               /*
> +                * The identification strings are too long to be shown in a
> +                * menu entry. Fall back to the capacity instead of displaying
> +                * a string cut in the middle.
> +                */
> +               buf[len] = '\0';
> +               if (capacity_str[0])
> +                       snprintf(buf + len, size - len, " (%s)", capacity_str);
> +       }
> +}
> +
>  /**
>   * efi_disk_get_device_name() - get U-Boot device name associated with EFI handle
>   *
> + * Fills @buf with a human-readable label such as "mmc 0 (7.5 GiB, SanDisk
> + * AJTD4R)". Capacity and trimmed vendor/product strings are appended when
> + * available.
> + *
>   * @handle:    pointer to the EFI handle
>   * @buf:       pointer to the buffer to store the string
>   * @size:      size of buffer
> @@ -834,7 +896,7 @@ efi_status_t efi_disk_get_device_name(const efi_handle_t handle, char *buf, int
>         bool is_partition = false;
>         struct disk_part *part_data;
>
> -       if (!handle || !buf || !size)
> +       if (!handle || !buf || size <= 0)
>                 return EFI_INVALID_PARAMETER;
>
>         dev = handle->dev;
> @@ -862,6 +924,8 @@ efi_status_t efi_disk_get_device_name(const efi_handle_t handle, char *buf, int
>         if (count < 0 || (count + 1) > size)
>                 return EFI_INVALID_PARAMETER;
>
> +       efi_disk_append_detail(desc, buf, size);

This function is used in a few places and in eficonfig. This change
will change the behavior of U-Boot. I am fine with it I just think we
should metion it on the commit message.
Before the patch the name wasn't part of the entry and the
autogenerated boot options depended only on the slot. Now we include
the id and size of the device, which will be regenerated if a
different device is plugged in.

Thanks
/Ilias
> +
>         return EFI_SUCCESS;
>  }
>
> --
> 2.34.1
>
