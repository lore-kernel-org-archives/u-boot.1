Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1F6606A333
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 07:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rnlC7+LM;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=ACf9Ey8M
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 70493404C9;
	Tue, 22 Dec 2026 07:33:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BWTxGFWae_So; Tue, 22 Dec 2026 07:33:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4B11C40519
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797924836;
	b=HCOD3nMKK4w4VZ6Ac5lNRiuUYvHRcRHyGnFq8O76F/IdGpaLlyNAkW16PmUSSVOcQYRV
	 YWL6I1bvjZj52vhAjatZCRPqeYgWmFpS+/NtdbVjP8Qiwm9Tq3qKj+BilW7f2ExCjmCsn
	 Wf+wmP6LWJs4DWEr5yf7MJdlqX0GapQndXWCLFQAhFAJDML6APwCl4ZJj87zUdzCPaEuM
	 KnBFAZsLKKFhl5ibbtTiaOOQhFDw8QIAFwo1IU6dCKsBh2kL0a6QQP7ZCX5wOnjFxzor+
	 wiqIky01+AInCOUArhEbbcwEtkCYACAdE3RKymf3svJAYoQpzfJP1Vss74YZk9y+Qxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797924836;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=elonzDU8dTAeRp9G/vXuXWQ6SpAd+hmz+/zTw6ZAuhc=;
	b=Mlu2DbcA7LDkwbeDIiEvVLHzty9Nb6xP3AG4y+zfNxGgSjZX1aMXMFOwWoXA2pGTKebO
	 cAXrcMy8dM+mAm8Q5Uvel4YkzB3xeS3uC/20IaXCYG9tuVaxk8NbH+e/P9eVSq9eQma/y
	 nt56f/1ERCLCi9F8DfldZib3rGSHTouxsGGOfRNyJ/gPAYG6DC3WL09H7eA0ma3v6zvDw
	 YCWCW3sDCRZrs5cHkpEu7wA1ZJoYihJlwvCtqwFKIvmZnFRyruehB1h6VFFEm1SttIHb4
	 Yc/ArjgZMx0Af0Ul8ty9ZPdg0igb4I5Dn0ttgEcM3p+lYlGHY+LKyoQ43s0c5DYnYMQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797924836;
	bh=elonzDU8dTAeRp9G/vXuXWQ6SpAd+hmz+/zTw6ZAuhc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rnlC7+LM13Tbwu1Qos/fQDuBQVO7s0iEMowT+Xy6B1ESOlLF47YB7RH3o9DdxIZ7B
	 /EzeL4K9KvHOcPL0sf48/2Jvv5l29cIYpAe9gkmp79/EIQtvoK+3U0yQ1ieb07x2wS
	 i1OFJWxOQRJjT0NImkUBhXtqPFvUNOqTGv2pqiOhG3CiHEFHZKjaEk0jYNRzIzFsD6
	 29yRQNIJQ0un1A1OwofZ6kgmhfZHJ657XSEzTUPV7sWqHqX32ymvQ4Sui8+Y3owUL1
	 aKyFjPW2KWXQBAXGqbsB/Lglh88U5Y1ARUSNodln/NI3GoOwEtR9XU8UuI+/7ijrCQ
	 D9IHkaHt2FJew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B11C40519;
	Tue, 22 Dec 2026 07:33:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 87BA435E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:33:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6D52080D80
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:33:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WmxNonn-8njN for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 07:33:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6034880D7A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=ACf9Ey8M
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6034880D7A
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:33:52 +0000 (UTC)
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 7D8FC40214
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797924831;
 bh=elonzDU8dTAeRp9G/vXuXWQ6SpAd+hmz+/zTw6ZAuhc=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=ACf9Ey8MQhn+McbCZKrENb500ZX0oaqZ6obARa8nd/vYR5TbrqW9E1IJGlSB6oXYh
 0CMWpekoCezBLQeO4kpmLUMgiGuqn/FNyipMXNEKomwxVNFB9K4aIhAtYfZmD2Wz/j
 3B0iIDZ8S5V3v1GNmGj4JHM3LHhVxQC1w3r7HtZu8ram/D8ZuY3BhEwF5rbCG9fKC3
 QlgSx5KMguvgmqXMIH9xjNF4sGxy8+0H2XYfzndODhkxZNJoFCxXKjVEDV9GMRom6z
 6r6k7vaZQdbQToV/sY+5pNGKMIEJPfQjUOHSi2W07CD6U+h19ZAwnbFyg3gJTKKd06
 OPZQ2dllGRqSGONjNhHaDFqoFC2gATgVV2ZjnckyJRVb5pBh1BvjznIN/qbevjdOQ4
 tzIHxKAIfJve22sSZXJnrPcBol42hkJYdC2WKysDKsOLLBbEZ/zHPIpVR91+SYutxm
 8kilNdG6tLNDHj2w4jN5ENOyjgc1LVHqwx+bFYTcnq50/skcbE8WmBaiH7qlW/pBLl
 G0ut8xvCpD1QeaLZNenbK/xQXWQDnEP3uZPIpTOygLikv4/87tUbdsXNHkFp0eq29F
 4nsDgbbjiSRGD1HPHMA9T8uiH1u/Q2JRv2oZb5PkEYW2vX8TcM9r7X2GmkBxGNYQ21
 Npfc8HZPsrhlFsDBgPKBDoEI=
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4efa931300eso362667f8f.3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 23:33:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797924831; x=1798529631;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=elonzDU8dTAeRp9G/vXuXWQ6SpAd+hmz+/zTw6ZAuhc=;
 b=nNuKyp+ZZuLWP8jh9mTK4aBoJ2A1FTeLFwarSJZbZsdfB2wQzcFnibuu/w3gs9cT2J
 XcBuZ9WI7XR891rm2DDpinHeYtnOLuQOEVm8ETRCXyWhPgOC2+uaOcSGDZfXNetzYAJ7
 SFRKpM3YD1XfK3lwvdAD7/Ietj6Gjw4ufYpIXPGxZFY6i3g+1i45X8iFywMCTvU+sKgG
 flRxFsEOyXKBLIttlYAdgOS/1GukMosm0CDVgswCSe0EVNFZ+60y6dUFvSoF8dp/RoqL
 ZBbb3zn17X9qKZdiEZbOHH252IbMsrdHWc2njUCYC95rXYYapVL9GELio0D1Hrd0xgYt
 Y6kg==
X-Gm-Message-State: AB4q+uH6SCaaLBRiAaiZDZ2EfRei/cj5WTgaXrcTNVWRAi2Pbd1kkPSt
 Ny9XBNzP6yAJypx4LSZVqTylPAyRPTu7ASalOzGGVoHc3/9/K9DF9yu0n+RVB9349eHDwnj8kH5
 XRSs3pzBA6yaNluWcmkLeUG9H18uMGOYA+BDdISf8JrlNEnv9JFLBNKH6fS7bwu/9KoQeomiDKy
 syHp0GHy+Ii65Qb3JhlQ==
X-Gm-Gg: AZFdTZfEhFjF3O0lqfv8UD8G8+xho6samYmocwn+Y+R55D7HH8y8idzMQhco65uZltW
 Md5dCs+Xlf/fWJ69eYZ87+UNgaxxiuj4UX+inbmGk5RbJo+x85kZ0cPyZMvHs5Xr6guiXBibNqF
 ePMaUkDJYfwJdvoW4SAWaNxbUJ3Kv2C5Y2qCjvtvikVyFfpZ+mCvmCoE0lh66B+NN/ahiZ5+vvT
 J4iOwlSGCCgmuOYiU2efuiKOkFnDjPSgm5tEcvMOzkePn5aOCBw127JW6wlm7KHKI8I9/NG18M4
 G/+UEi4WkMHtPqBs43PM5bJ6AzQ4aj/WP54qUgcandvMOm0z95nxAs1YQUO6/uolhb535xs7W8P
 9H0+52ubUFU/VXh9SHlUgBduJ4oHTys69pdzMIpeDay5BJTgEY7UYv7UrCb6y0+FMfN2rLkiSBe
 jtUiFzyeL1S5ivTkWhaWAy4Pze85uTPdPJMaBp8ztCnk7JzFpPJeNF3zywPdB4qHbTfvqP2Z4B1
 X4Fm4TSZmUZ
X-Received: by 2002:a05:6000:220e:b0:4e9:3ada:a5dd with SMTP id
 ffacd0b85a97d-4effe8bb430mr1900975f8f.10.1797924830924; 
 Mon, 21 Dec 2026 23:33:50 -0800 (PST)
X-Received: by 2002:a05:6000:220e:b0:4e9:3ada:a5dd with SMTP id
 ffacd0b85a97d-4effe8bb430mr1900935f8f.10.1797924830416; 
 Mon, 21 Dec 2026 23:33:50 -0800 (PST)
Received: from ?IPV6:2a02:908:1242:30e0:3cb6:5b8b:4027:b62f?
 ([2a02:908:1242:30e0:3cb6:5b8b:4027:b62f])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8a077ccsm5048238f8f.26.2026.12.21.23.33.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 23:33:49 -0800 (PST)
Message-ID: <9b21f856-0be8-4aaa-96c4-b71280e87474@canonical.com>
Date: Tue, 22 Dec 2026 08:33:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/22] efi_loader: Move the runtime part of efi_runtime.c
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
 <20261219094219.1582403-6-ilias.apalodimas@linaro.org>
Content-Language: en-US
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20261219094219.1582403-6-ilias.apalodimas@linaro.org>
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 10:40, Ilias Apalodimas wrote:
> Move the runtime services table and the functions of efi_runtime.c that
> are used after ExitBootServices() to lib/efi_loader/runtime/efi_runtime.c
> and drop their annotations, since those are prefixed and added
> independently.
> 
> The boot time services that the table points to until ExitBootServices(),
> and the runtime services efi_relocate_runtime_table() installs, are now
> used by U-Boot proper and efi_rt.o so add a new  include/efi_runtime.h
> and move all runtime objects there.
> 
> Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> ---
>   doc/api/efi.rst                      |   2 +
>   include/efi_loader.h                 |   8 +-
>   include/efi_runtime.h                |  57 +++++
>   lib/efi_loader/efi_runtime.c         | 343 +--------------------------
>   lib/efi_loader/runtime/Makefile      |   2 +
>   lib/efi_loader/runtime/efi_runtime.c | 332 ++++++++++++++++++++++++++
>   6 files changed, 403 insertions(+), 341 deletions(-)
>   create mode 100644 include/efi_runtime.h
>   create mode 100644 lib/efi_loader/runtime/efi_runtime.c
> 
> diff --git a/doc/api/efi.rst b/doc/api/efi.rst
> index a98298f93dc5..ba8166b9ec25 100644
> --- a/doc/api/efi.rst
> +++ b/doc/api/efi.rst
> @@ -89,6 +89,8 @@ Runtime services
>   
>   .. kernel-doc:: lib/efi_loader/efi_runtime.c
>      :internal:
> +.. kernel-doc:: lib/efi_loader/runtime/efi_runtime.c
> +   :internal:
>   
>   Variable services
>   ~~~~~~~~~~~~~~~~~
> diff --git a/include/efi_loader.h b/include/efi_loader.h
> index 7b865fe900ab..83b6d85ed2b6 100644
> --- a/include/efi_loader.h
> +++ b/include/efi_loader.h
> @@ -966,11 +966,11 @@ extern void *efi_bounce_buffer;
>   efi_status_t efi_init_runtime_supported(void);
>   
>   /* Update CRC32 in table header */
> -void __efi_runtime efi_update_table_header_crc32(struct efi_table_hdr *table);
> +void efi_update_table_header_crc32(struct efi_table_hdr *table);
>   
>   /* Boards may provide the functions below to implement RTS functionality */
>   
> -void __efi_runtime EFIAPI efi_reset_system(
> +void EFIAPI efi_reset_system(
>   			enum efi_reset_type reset_type,
>   			efi_status_t reset_status,
>   			unsigned long data_size, void *reset_data);
> @@ -978,11 +978,11 @@ void __efi_runtime EFIAPI efi_reset_system(
>   /* Architecture specific initialization of the EFI subsystem */
>   efi_status_t efi_reset_system_init(void);
>   
> -efi_status_t __efi_runtime EFIAPI efi_get_time(
> +efi_status_t EFIAPI efi_get_time(
>   			struct efi_time *time,
>   			struct efi_time_cap *capabilities);
>   
> -efi_status_t __efi_runtime EFIAPI efi_set_time(struct efi_time *time);
> +efi_status_t EFIAPI efi_set_time(struct efi_time *time);
>   
>   /*
>    * Entry point for the tests of the EFI API.
> diff --git a/include/efi_runtime.h b/include/efi_runtime.h
> new file mode 100644
> index 000000000000..9d2a4589db44
> --- /dev/null
> +++ b/include/efi_runtime.h
> @@ -0,0 +1,57 @@
> +/* SPDX-License-Identifier: GPL-2.0+ */
> +/*
> + * Interfaces shared between U-Boot proper and the EFI runtime
> + *
> + * Everything that must still be available after ExitBootServices() lives in
> + * lib/efi_loader/runtime. That directory is partially linked into a single
> + * object whose sections are prefixed with .efi_rt and which the linker
> + * scripts place in the EFI runtime region. This header declares the symbols
> + * defined there that are also used by boot time code, and the boot time
> + * symbols the runtime services table points to until ExitBootServices().

We offer variable services at runtime. The description above leaves it 
unclear why they are not defined in this include.

Best regards

Heinrich

> + */
> +
> +#ifndef _EFI_RUNTIME_H
> +#define _EFI_RUNTIME_H
> +
> +#include <efi_loader.h>
> +
> +#if CONFIG_IS_ENABLED(EFI_LOADER)
> +
> +/* Defined in lib/efi_loader/runtime/efi_runtime.c */
> +extern struct efi_mem_desc *efi_virtmap;
> +extern efi_uintn_t efi_descriptor_count;
> +extern efi_uintn_t efi_descriptor_size;
> +
> +efi_status_t EFIAPI efi_update_capsule_unsupported(
> +			struct efi_capsule_header **capsule_header_array,
> +			efi_uintn_t capsule_count,
> +			u64 scatter_gather_list);
> +efi_status_t EFIAPI efi_query_capsule_caps_unsupported(
> +			struct efi_capsule_header **capsule_header_array,
> +			efi_uintn_t capsule_count,
> +			u64 *maximum_capsule_size,
> +			u32 *reset_type);
> +efi_status_t EFIAPI efi_set_virtual_address_map_runtime(
> +			efi_uintn_t memory_map_size,
> +			efi_uintn_t descriptor_size,
> +			uint32_t descriptor_version,
> +			struct efi_mem_desc *virtmap);
> +efi_status_t EFIAPI efi_convert_pointer_runtime(efi_uintn_t debug_disposition,
> +						void **address);
> +
> +/* Defined in lib/efi_loader/efi_runtime.c, used until ExitBootServices() */
> +void EFIAPI efi_reset_system_boottime(enum efi_reset_type reset_type,
> +				      efi_status_t reset_status,
> +				      unsigned long data_size,
> +				      void *reset_data);
> +efi_status_t EFIAPI efi_get_time_boottime(struct efi_time *time,
> +					  struct efi_time_cap *capabilities);
> +efi_status_t EFIAPI efi_set_time_boottime(struct efi_time *time);
> +efi_status_t EFIAPI efi_set_virtual_address_map(efi_uintn_t memory_map_size,
> +						efi_uintn_t descriptor_size,
> +						uint32_t descriptor_version,
> +						struct efi_mem_desc *virtmap);
> +
> +#endif /* CONFIG_IS_ENABLED(EFI_LOADER) */
> +
> +#endif /* _EFI_RUNTIME_H */
> diff --git a/lib/efi_loader/efi_runtime.c b/lib/efi_loader/efi_runtime.c
> index 73d4097464c0..b2cb1d16c9c4 100644
> --- a/lib/efi_loader/efi_runtime.c
> +++ b/lib/efi_loader/efi_runtime.c
> @@ -12,6 +12,7 @@
>   #include <dm.h>
>   #include <elf.h>
>   #include <efi_loader.h>
> +#include <efi_runtime.h>
>   #include <efi_variable.h>
>   #include <log.h>
>   #include <malloc.h>
> @@ -37,8 +38,6 @@ struct efi_runtime_mmio_list {
>   /* This list contains all runtime available mmio regions */
>   static LIST_HEAD(efi_runtime_mmio);
>   
> -static efi_status_t __efi_runtime EFIAPI efi_unimplemented(void);
> -
>   /*
>    * TODO(sjg@chromium.org): These defines and structures should come from the ELF
>    * header for each architecture (or a generic header) rather than being repeated
> @@ -93,10 +92,6 @@ struct elf_rela {
>   	long addend;
>   };
>   
> -static __efi_runtime_data struct efi_mem_desc *efi_virtmap;
> -static __efi_runtime_data efi_uintn_t efi_descriptor_count;
> -static __efi_runtime_data efi_uintn_t efi_descriptor_size;
> -
>   /*
>    * EFI runtime code lives in two stages. In the first stage, U-Boot and an EFI
>    * payload are running concurrently at the same time. In this mode, we can
> @@ -188,63 +183,6 @@ efi_status_t efi_init_runtime_supported(void)
>   	return ret;
>   }
>   
> -/**
> - * efi_memcpy_runtime() - copy memory area
> - *
> - * At runtime memcpy() is not available.
> - *
> - * Overlapping memory areas can be copied safely if src >= dest.
> - *
> - * @dest:	destination buffer
> - * @src:	source buffer
> - * @n:		number of bytes to copy
> - * Return:	pointer to destination buffer
> - */
> -void __efi_runtime efi_memcpy_runtime(void *dest, const void *src, size_t n)
> -{
> -	u8 *d = dest;
> -	const u8 *s = src;
> -
> -	for (; n; --n)
> -		*d++ = *s++;
> -}
> -
> -/**
> - * efi_memcmp_runtime() - compare memory areas
> - *
> - * At runtime memcmp() is not available.
> - *
> - * @s1:		first memory area
> - * @s2:		second memory area
> - * @n:		number of bytes to compare
> - * Return:	0 if equal, negative if s1 < s2, positive if s1 > s2
> - */
> -int __efi_runtime efi_memcmp_runtime(const void *s1, const void *s2, size_t n)
> -{
> -	const u8 *pos1 = s1;
> -	const u8 *pos2 = s2;
> -
> -	for (; n; --n) {
> -		if (*pos1 != *pos2)
> -			return *pos1 - *pos2;
> -		++pos1;
> -		++pos2;
> -	}
> -	return 0;
> -}
> -
> -/**
> - * efi_update_table_header_crc32() - Update crc32 in table header
> - *
> - * @table:	EFI table
> - */
> -void __efi_runtime efi_update_table_header_crc32(struct efi_table_hdr *table)
> -{
> -	table->crc32 = 0;
> -	table->crc32 = crc32(0, (const unsigned char *)table,
> -			     table->headersize);
> -}
> -
>   /**
>    * efi_reset_system_boottime() - reset system at boot time
>    *
> @@ -259,7 +197,7 @@ void __efi_runtime efi_update_table_header_crc32(struct efi_table_hdr *table)
>    * @data_size:		size of reset_data
>    * @reset_data:		information about the reset
>    */
> -static void EFIAPI efi_reset_system_boottime(
> +void EFIAPI efi_reset_system_boottime(
>   			enum efi_reset_type reset_type,
>   			efi_status_t reset_status,
>   			unsigned long data_size, void *reset_data)
> @@ -307,7 +245,7 @@ static void EFIAPI efi_reset_system_boottime(
>    * @capabilities:	pointer to structure to receive RTC properties
>    * Returns:		status code
>    */
> -static efi_status_t EFIAPI efi_get_time_boottime(
> +efi_status_t EFIAPI efi_get_time_boottime(
>   			struct efi_time *time,
>   			struct efi_time_cap *capabilities)
>   {
> @@ -398,7 +336,7 @@ static int efi_validate_time(struct efi_time *time)
>    * @time:		pointer to structure to with current time
>    * Returns:		status code
>    */
> -static efi_status_t EFIAPI efi_set_time_boottime(struct efi_time *time)
> +efi_status_t EFIAPI efi_set_time_boottime(struct efi_time *time)
>   {
>   #ifdef CONFIG_EFI_SET_TIME
>   	efi_status_t ret = EFI_SUCCESS;
> @@ -447,30 +385,6 @@ out:
>   	return EFI_EXIT(EFI_UNSUPPORTED);
>   #endif
>   }
> -/**
> - * efi_reset_system() - reset system
> - *
> - * This function implements the ResetSystem() runtime service after
> - * SetVirtualAddressMap() is called. As this placeholder cannot reset the
> - * system it simply return to the caller.
> - *
> - * Boards may override the helpers below to implement reset functionality.
> - *
> - * See the Unified Extensible Firmware Interface (UEFI) specification for
> - * details.
> - *
> - * @reset_type:		type of reset to perform
> - * @reset_status:	status code for the reset
> - * @data_size:		size of reset_data
> - * @reset_data:		information about the reset
> - */
> -void __weak __efi_runtime EFIAPI efi_reset_system(
> -			enum efi_reset_type reset_type,
> -			efi_status_t reset_status,
> -			unsigned long data_size, void *reset_data)
> -{
> -	return;
> -}
>   
>   /**
>    * efi_reset_system_init() - initialize the reset driver
> @@ -482,89 +396,6 @@ efi_status_t __weak efi_reset_system_init(void)
>   	return EFI_SUCCESS;
>   }
>   
> -/**
> - * efi_get_time() - get current time
> - *
> - * This function implements the GetTime runtime service after
> - * SetVirtualAddressMap() is called. As the U-Boot driver are not available
> - * anymore only an error code is returned.
> - *
> - * See the Unified Extensible Firmware Interface (UEFI) specification
> - * for details.
> - *
> - * @time:		pointer to structure to receive current time
> - * @capabilities:	pointer to structure to receive RTC properties
> - * Returns:		status code
> - */
> -efi_status_t __weak __efi_runtime EFIAPI efi_get_time(
> -			struct efi_time *time,
> -			struct efi_time_cap *capabilities)
> -{
> -	return EFI_UNSUPPORTED;
> -}
> -
> -/**
> - * efi_set_time() - set current time
> - *
> - * This function implements the SetTime runtime service after
> - * SetVirtualAddressMap() is called. As the U-Boot driver are not available
> - * anymore only an error code is returned.
> - *
> - * See the Unified Extensible Firmware Interface (UEFI) specification
> - * for details.
> - *
> - * @time:		pointer to structure to with current time
> - * Returns:		status code
> - */
> -efi_status_t __weak __efi_runtime EFIAPI efi_set_time(struct efi_time *time)
> -{
> -	return EFI_UNSUPPORTED;
> -}
> -
> -/**
> - * efi_update_capsule_unsupported() - process information from operating system
> - *
> - * This function implements the UpdateCapsule() runtime service.
> - *
> - * See the Unified Extensible Firmware Interface (UEFI) specification for
> - * details.
> - *
> - * @capsule_header_array:	pointer to array of virtual pointers
> - * @capsule_count:		number of pointers in capsule_header_array
> - * @scatter_gather_list:	pointer to array of physical pointers
> - * Returns:			status code
> - */
> -static efi_status_t __efi_runtime EFIAPI efi_update_capsule_unsupported(
> -			struct efi_capsule_header **capsule_header_array,
> -			efi_uintn_t capsule_count,
> -			u64 scatter_gather_list)
> -{
> -	return EFI_UNSUPPORTED;
> -}
> -
> -/**
> - * efi_query_capsule_caps_unsupported() - check if capsule is supported
> - *
> - * This function implements the QueryCapsuleCapabilities() runtime service.
> - *
> - * See the Unified Extensible Firmware Interface (UEFI) specification for
> - * details.
> - *
> - * @capsule_header_array:	pointer to array of virtual pointers
> - * @capsule_count:		number of pointers in capsule_header_array
> - * @maximum_capsule_size:	maximum capsule size
> - * @reset_type:			type of reset needed for capsule update
> - * Returns:			status code
> - */
> -static efi_status_t __efi_runtime EFIAPI efi_query_capsule_caps_unsupported(
> -			struct efi_capsule_header **capsule_header_array,
> -			efi_uintn_t capsule_count,
> -			u64 *maximum_capsule_size,
> -			u32 *reset_type)
> -{
> -	return EFI_UNSUPPORTED;
> -}
> -
>   /**
>    * efi_is_runtime_service_pointer() - check if pointer points to runtime table
>    *
> @@ -600,108 +431,7 @@ void efi_runtime_detach(void)
>   	efi_update_table_header_crc32(&efi_runtime_services.hdr);
>   }
>   
> -/**
> - * efi_set_virtual_address_map_runtime() - change from physical to virtual
> - *					   mapping
> - *
> - * This function implements the SetVirtualAddressMap() runtime service after
> - * it is first called.
> - *
> - * See the Unified Extensible Firmware Interface (UEFI) specification for
> - * details.
> - *
> - * @memory_map_size:	size of the virtual map
> - * @descriptor_size:	size of an entry in the map
> - * @descriptor_version:	version of the map entries
> - * @virtmap:		virtual address mapping information
> - * Return:		status code EFI_UNSUPPORTED
> - */
> -static __efi_runtime efi_status_t EFIAPI efi_set_virtual_address_map_runtime(
> -			efi_uintn_t memory_map_size,
> -			efi_uintn_t descriptor_size,
> -			uint32_t descriptor_version,
> -			struct efi_mem_desc *virtmap)
> -{
> -	return EFI_UNSUPPORTED;
> -}
> -
> -/**
> - * efi_convert_pointer_runtime() - convert from physical to virtual pointer
> - *
> - * This function implements the ConvertPointer() runtime service after
> - * the first call to SetVirtualAddressMap().
> - *
> - * See the Unified Extensible Firmware Interface (UEFI) specification for
> - * details.
> - *
> - * @debug_disposition:	indicates if pointer may be converted to NULL
> - * @address:		pointer to be converted
> - * Return:		status code EFI_UNSUPPORTED
> - */
> -static __efi_runtime efi_status_t EFIAPI efi_convert_pointer_runtime(
> -			efi_uintn_t debug_disposition, void **address)
> -{
> -	return EFI_UNSUPPORTED;
> -}
> -
> -/**
> - * efi_convert_pointer() - convert from physical to virtual pointer
> - *
> - * This function implements the ConvertPointer() runtime service until
> - * the first call to SetVirtualAddressMap().
> - *
> - * See the Unified Extensible Firmware Interface (UEFI) specification for
> - * details.
> - *
> - * @debug_disposition:	indicates if pointer may be converted to NULL
> - * @address:		pointer to be converted
> - * Return:		status code
> - */
> -__efi_runtime efi_status_t EFIAPI
> -efi_convert_pointer(efi_uintn_t debug_disposition, void **address)
> -{
> -	efi_physical_addr_t addr;
> -	efi_uintn_t i;
> -	efi_status_t ret = EFI_NOT_FOUND;
> -
> -	if (!efi_virtmap) {
> -		ret = EFI_UNSUPPORTED;
> -		goto out;
> -	}
> -
> -	if (!address) {
> -		ret = EFI_INVALID_PARAMETER;
> -		goto out;
> -	}
> -	if (!*address) {
> -		if (debug_disposition & EFI_OPTIONAL_PTR)
> -			return EFI_SUCCESS;
> -		else
> -			return EFI_INVALID_PARAMETER;
> -	}
> -
> -	addr = (uintptr_t)*address;
> -	for (i = 0; i < efi_descriptor_count; i++) {
> -		struct efi_mem_desc *map = (void *)efi_virtmap +
> -					   (efi_descriptor_size * i);
> -
> -		if (addr >= map->physical_start &&
> -		    (addr < map->physical_start
> -			    + (map->num_pages << EFI_PAGE_SHIFT))) {
> -			*address = (void *)(uintptr_t)
> -				   (addr + map->virtual_start -
> -				    map->physical_start);
> -
> -			ret = EFI_SUCCESS;
> -			break;
> -		}
> -	}
> -
> -out:
> -	return ret;
> -}
> -
> -static __efi_runtime void efi_relocate_runtime_table(ulong offset)
> +static void efi_relocate_runtime_table(ulong offset)
>   {
>   	ulong patchoff;
>   	void **pos;
> @@ -831,7 +561,7 @@ void efi_runtime_relocate(ulong offset, struct efi_mem_desc *map)
>    * @virtmap:		virtual address mapping information
>    * Return:		status code
>    */
> -static efi_status_t EFIAPI efi_set_virtual_address_map(
> +efi_status_t EFIAPI efi_set_virtual_address_map(
>   			efi_uintn_t memory_map_size,
>   			efi_uintn_t descriptor_size,
>   			uint32_t descriptor_version,
> @@ -973,64 +703,3 @@ efi_status_t efi_add_runtime_mmio(void *mmio_ptr, u64 len)
>   
>   	return EFI_SUCCESS;
>   }
> -
> -/*
> - * In the second stage, U-Boot has disappeared. To isolate our runtime code
> - * that at this point still exists from the rest, we put it into a special
> - * section.
> - *
> - *        !!WARNING!!
> - *
> - * This means that we can not rely on any code outside of this file in any
> - * function or variable below this line.
> - *
> - * Please keep everything fully self-contained and annotated with
> - * __efi_runtime and __efi_runtime_data markers.
> - */
> -
> -/*
> - * Relocate the EFI runtime stub to a different place. We need to call this
> - * the first time we expose the runtime interface to a user and on set virtual
> - * address map calls.
> - */
> -
> -/**
> - * efi_unimplemented() - replacement function, returns EFI_UNSUPPORTED
> - *
> - * This function is used after SetVirtualAddressMap() is called as replacement
> - * for services that are not available anymore due to constraints of the U-Boot
> - * implementation.
> - *
> - * Return:	EFI_UNSUPPORTED
> - */
> -static efi_status_t __efi_runtime EFIAPI efi_unimplemented(void)
> -{
> -	return EFI_UNSUPPORTED;
> -}
> -
> -struct efi_runtime_services __efi_runtime_data efi_runtime_services = {
> -	.hdr = {
> -		.signature = EFI_RUNTIME_SERVICES_SIGNATURE,
> -		.revision = EFI_SPECIFICATION_VERSION,
> -		.headersize = sizeof(struct efi_runtime_services),
> -	},
> -	.get_time = &efi_get_time_boottime,
> -	.set_time = &efi_set_time_boottime,
> -	.get_wakeup_time = (void *)&efi_unimplemented,
> -	.set_wakeup_time = (void *)&efi_unimplemented,
> -	.set_virtual_address_map = &efi_set_virtual_address_map,
> -	.convert_pointer = efi_convert_pointer,
> -	.get_variable = efi_get_variable,
> -	.get_next_variable_name = efi_get_next_variable_name,
> -	.set_variable = efi_set_variable,
> -	.get_next_high_mono_count = (void *)&efi_unimplemented,
> -	.reset_system = &efi_reset_system_boottime,
> -#ifdef CONFIG_EFI_RUNTIME_UPDATE_CAPSULE
> -	.update_capsule = efi_update_capsule,
> -	.query_capsule_caps = efi_query_capsule_caps,
> -#else
> -	.update_capsule = efi_update_capsule_unsupported,
> -	.query_capsule_caps = efi_query_capsule_caps_unsupported,
> -#endif
> -	.query_variable_info = efi_query_variable_info,
> -};
> diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
> index 859d4f5840cb..c806b143d022 100644
> --- a/lib/efi_loader/runtime/Makefile
> +++ b/lib/efi_loader/runtime/Makefile
> @@ -4,6 +4,8 @@
>   # independent code
>   # Copyright (c) 2026, Ilias Apalodimas <ilias.apalodimas@linaro.org>
>   
> +rt-y += efi_runtime.o
> +
>   # Sources U-Boot proper builds as well, built a second time for the runtime
>   rt-y += lib-crc32.o
>   rt-y += lib-u16_string.o
> diff --git a/lib/efi_loader/runtime/efi_runtime.c b/lib/efi_loader/runtime/efi_runtime.c
> new file mode 100644
> index 000000000000..3cf485071f93
> --- /dev/null
> +++ b/lib/efi_loader/runtime/efi_runtime.c
> @@ -0,0 +1,332 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + *  EFI application runtime services, runtime part
> + *
> + *  Copyright (c) 2016 Alexander Graf
> + */
> +
> +#include <efi_loader.h>
> +#include <efi_runtime.h>
> +#include <efi_variable.h>
> +#include <u-boot/crc.h>
> +
> +/*
> + * In the second stage, U-Boot has disappeared. To isolate our runtime code
> + * that at this point still exists from the rest, everything in this
> + * directory is partially linked into a single object whose sections are
> + * prefixed with .efi_rt.
> + *
> + *        !!WARNING!!
> + *
> + * This means that we can not rely on any code outside of this directory in
> + * any function or variable defined here.
> + */
> +
> +struct efi_mem_desc *efi_virtmap;
> +efi_uintn_t efi_descriptor_count;
> +efi_uintn_t efi_descriptor_size;
> +
> +/**
> + * efi_memcpy_runtime() - copy memory area
> + *
> + * At runtime memcpy() is not available.
> + *
> + * Overlapping memory areas can be copied safely if src >= dest.
> + *
> + * @dest:	destination buffer
> + * @src:	source buffer
> + * @n:		number of bytes to copy
> + * Return:	pointer to destination buffer
> + */
> +void efi_memcpy_runtime(void *dest, const void *src, size_t n)
> +{
> +	u8 *d = dest;
> +	const u8 *s = src;
> +
> +	for (; n; --n)
> +		*d++ = *s++;
> +}
> +
> +/**
> + * efi_memcmp_runtime() - compare memory areas
> + *
> + * At runtime memcmp() is not available.
> + *
> + * @s1:		first memory area
> + * @s2:		second memory area
> + * @n:		number of bytes to compare
> + * Return:	0 if equal, negative if s1 < s2, positive if s1 > s2
> + */
> +int efi_memcmp_runtime(const void *s1, const void *s2, size_t n)
> +{
> +	const u8 *pos1 = s1;
> +	const u8 *pos2 = s2;
> +
> +	for (; n; --n) {
> +		if (*pos1 != *pos2)
> +			return *pos1 - *pos2;
> +		++pos1;
> +		++pos2;
> +	}
> +	return 0;
> +}
> +
> +/**
> + * efi_update_table_header_crc32() - Update crc32 in table header
> + *
> + * @table:	EFI table
> + */
> +void efi_update_table_header_crc32(struct efi_table_hdr *table)
> +{
> +	table->crc32 = 0;
> +	table->crc32 = crc32(0, (const unsigned char *)table,
> +			     table->headersize);
> +}
> +
> +/**
> + * efi_reset_system() - reset system
> + *
> + * This function implements the ResetSystem() runtime service after
> + * SetVirtualAddressMap() is called. As this placeholder cannot reset the
> + * system it simply return to the caller.
> + *
> + * Boards may override the helpers below to implement reset functionality.
> + *
> + * See the Unified Extensible Firmware Interface (UEFI) specification for
> + * details.
> + *
> + * @reset_type:		type of reset to perform
> + * @reset_status:	status code for the reset
> + * @data_size:		size of reset_data
> + * @reset_data:		information about the reset
> + */
> +void __weak EFIAPI efi_reset_system(enum efi_reset_type reset_type,
> +				    efi_status_t reset_status,
> +				    unsigned long data_size, void *reset_data)
> +{
> +	return;
> +}
> +
> +/**
> + * efi_get_time() - get current time
> + *
> + * This function implements the GetTime runtime service after
> + * SetVirtualAddressMap() is called. As the U-Boot driver are not available
> + * anymore only an error code is returned.
> + *
> + * See the Unified Extensible Firmware Interface (UEFI) specification
> + * for details.
> + *
> + * @time:		pointer to structure to receive current time
> + * @capabilities:	pointer to structure to receive RTC properties
> + * Returns:		status code
> + */
> +efi_status_t __weak EFIAPI efi_get_time(struct efi_time *time,
> +					struct efi_time_cap *capabilities)
> +{
> +	return EFI_UNSUPPORTED;
> +}
> +
> +/**
> + * efi_set_time() - set current time
> + *
> + * This function implements the SetTime runtime service after
> + * SetVirtualAddressMap() is called. As the U-Boot driver are not available
> + * anymore only an error code is returned.
> + *
> + * See the Unified Extensible Firmware Interface (UEFI) specification
> + * for details.
> + *
> + * @time:		pointer to structure to with current time
> + * Returns:		status code
> + */
> +efi_status_t __weak EFIAPI efi_set_time(struct efi_time *time)
> +{
> +	return EFI_UNSUPPORTED;
> +}
> +
> +/**
> + * efi_update_capsule_unsupported() - process information from operating system
> + *
> + * This function implements the UpdateCapsule() runtime service.
> + *
> + * See the Unified Extensible Firmware Interface (UEFI) specification for
> + * details.
> + *
> + * @capsule_header_array:	pointer to array of virtual pointers
> + * @capsule_count:		number of pointers in capsule_header_array
> + * @scatter_gather_list:	pointer to array of physical pointers
> + * Returns:			status code
> + */
> +efi_status_t EFIAPI efi_update_capsule_unsupported(
> +			struct efi_capsule_header **capsule_header_array,
> +			efi_uintn_t capsule_count,
> +			u64 scatter_gather_list)
> +{
> +	return EFI_UNSUPPORTED;
> +}
> +
> +/**
> + * efi_query_capsule_caps_unsupported() - check if capsule is supported
> + *
> + * This function implements the QueryCapsuleCapabilities() runtime service.
> + *
> + * See the Unified Extensible Firmware Interface (UEFI) specification for
> + * details.
> + *
> + * @capsule_header_array:	pointer to array of virtual pointers
> + * @capsule_count:		number of pointers in capsule_header_array
> + * @maximum_capsule_size:	maximum capsule size
> + * @reset_type:			type of reset needed for capsule update
> + * Returns:			status code
> + */
> +efi_status_t EFIAPI efi_query_capsule_caps_unsupported(
> +			struct efi_capsule_header **capsule_header_array,
> +			efi_uintn_t capsule_count,
> +			u64 *maximum_capsule_size,
> +			u32 *reset_type)
> +{
> +	return EFI_UNSUPPORTED;
> +}
> +
> +/**
> + * efi_set_virtual_address_map_runtime() - change from physical to virtual
> + *					   mapping
> + *
> + * This function implements the SetVirtualAddressMap() runtime service after
> + * it is first called.
> + *
> + * See the Unified Extensible Firmware Interface (UEFI) specification for
> + * details.
> + *
> + * @memory_map_size:	size of the virtual map
> + * @descriptor_size:	size of an entry in the map
> + * @descriptor_version:	version of the map entries
> + * @virtmap:		virtual address mapping information
> + * Return:		status code EFI_UNSUPPORTED
> + */
> +efi_status_t EFIAPI efi_set_virtual_address_map_runtime(
> +			efi_uintn_t memory_map_size,
> +			efi_uintn_t descriptor_size,
> +			uint32_t descriptor_version,
> +			struct efi_mem_desc *virtmap)
> +{
> +	return EFI_UNSUPPORTED;
> +}
> +
> +/**
> + * efi_convert_pointer_runtime() - convert from physical to virtual pointer
> + *
> + * This function implements the ConvertPointer() runtime service after
> + * the first call to SetVirtualAddressMap().
> + *
> + * See the Unified Extensible Firmware Interface (UEFI) specification for
> + * details.
> + *
> + * @debug_disposition:	indicates if pointer may be converted to NULL
> + * @address:		pointer to be converted
> + * Return:		status code EFI_UNSUPPORTED
> + */
> +efi_status_t EFIAPI efi_convert_pointer_runtime(
> +			efi_uintn_t debug_disposition, void **address)
> +{
> +	return EFI_UNSUPPORTED;
> +}
> +
> +/**
> + * efi_convert_pointer() - convert from physical to virtual pointer
> + *
> + * This function implements the ConvertPointer() runtime service until
> + * the first call to SetVirtualAddressMap().
> + *
> + * See the Unified Extensible Firmware Interface (UEFI) specification for
> + * details.
> + *
> + * @debug_disposition:	indicates if pointer may be converted to NULL
> + * @address:		pointer to be converted
> + * Return:		status code
> + */
> +efi_status_t EFIAPI efi_convert_pointer(efi_uintn_t debug_disposition,
> +					void **address)
> +{
> +	efi_physical_addr_t addr;
> +	efi_uintn_t i;
> +	efi_status_t ret = EFI_NOT_FOUND;
> +
> +	if (!efi_virtmap) {
> +		ret = EFI_UNSUPPORTED;
> +		goto out;
> +	}
> +
> +	if (!address) {
> +		ret = EFI_INVALID_PARAMETER;
> +		goto out;
> +	}
> +	if (!*address) {
> +		if (debug_disposition & EFI_OPTIONAL_PTR)
> +			return EFI_SUCCESS;
> +		else
> +			return EFI_INVALID_PARAMETER;
> +	}
> +
> +	addr = (uintptr_t)*address;
> +	for (i = 0; i < efi_descriptor_count; i++) {
> +		struct efi_mem_desc *map = (void *)efi_virtmap +
> +					   (efi_descriptor_size * i);
> +
> +		if (addr >= map->physical_start &&
> +		    (addr < map->physical_start
> +			    + (map->num_pages << EFI_PAGE_SHIFT))) {
> +			*address = (void *)(uintptr_t)
> +				   (addr + map->virtual_start -
> +				    map->physical_start);
> +
> +			ret = EFI_SUCCESS;
> +			break;
> +		}
> +	}
> +
> +out:
> +	return ret;
> +}
> +
> +/**
> + * efi_unimplemented() - replacement function, returns EFI_UNSUPPORTED
> + *
> + * This function is used after SetVirtualAddressMap() is called as replacement
> + * for services that are not available anymore due to constraints of the U-Boot
> + * implementation.
> + *
> + * Return:	EFI_UNSUPPORTED
> + */
> +static efi_status_t EFIAPI efi_unimplemented(void)
> +{
> +	return EFI_UNSUPPORTED;
> +}
> +
> +struct efi_runtime_services efi_runtime_services = {
> +	.hdr = {
> +		.signature = EFI_RUNTIME_SERVICES_SIGNATURE,
> +		.revision = EFI_SPECIFICATION_VERSION,
> +		.headersize = sizeof(struct efi_runtime_services),
> +	},
> +	.get_time = &efi_get_time_boottime,
> +	.set_time = &efi_set_time_boottime,
> +	.get_wakeup_time = (void *)&efi_unimplemented,
> +	.set_wakeup_time = (void *)&efi_unimplemented,
> +	.set_virtual_address_map = &efi_set_virtual_address_map,
> +	.convert_pointer = efi_convert_pointer,
> +	.get_variable = efi_get_variable,
> +	.get_next_variable_name = efi_get_next_variable_name,
> +	.set_variable = efi_set_variable,
> +	.get_next_high_mono_count = (void *)&efi_unimplemented,
> +	.reset_system = &efi_reset_system_boottime,
> +#ifdef CONFIG_EFI_RUNTIME_UPDATE_CAPSULE
> +	.update_capsule = efi_update_capsule,
> +	.query_capsule_caps = efi_query_capsule_caps,
> +#else
> +	.update_capsule = efi_update_capsule_unsupported,
> +	.query_capsule_caps = efi_query_capsule_caps_unsupported,
> +#endif
> +	.query_variable_info = efi_query_variable_info,
> +};

