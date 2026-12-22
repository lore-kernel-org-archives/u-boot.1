Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E06606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 08:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Zp0PVJPp;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J8M6+HMZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 134AB80DC4;
	Tue, 22 Dec 2026 08:05:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yJkHcEUMV1N0; Tue, 22 Dec 2026 08:05:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 06EB180C86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797926701;
	b=i5we0UF7FNmtLTduewgI4UeY8utVoHeUYIP6NUwVVCUksjcPeD35qTeI0HzRam3YiQbf
	 n40XB9dKFLR1wDColEOIFCyofQXQk+LNnETJnAQvsG8nZqd0W69PKMp2WVjFOcHgWNK8l
	 L8KJ6gwDSOTiGAuRHwvFP2jHMtVzF67bpM0DWANfVR5i+Or0gHJ/roEZL51PCtM6prBUG
	 DmlqvAh5C8Lm3f2pOSIFxwGpQPQRmalyYAMzIh1tqe+HCaHQoLUMkFskVV6sy9yc+CEQm
	 E3e5YM/Udqim0ionTc+pYqmXK1cLvr+gaj9vSVuf5ohSD6JDxsc/OydtCkMgo8zkpvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797926701;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AiZgC0hY60+87wDmVV+hfsYhd1zwt76FqxTtYmKu34E=;
	b=Fkgbdmn4bzC0jvU7Wax6ZvvULT9rd3JPqWlSjuSWpONAhniPWbsM++KjOPM65yqySLC1
	 1boHjoPNCHNddEOuycW2XYOENYriepWPnOcvrR+wBqvMQyj9y3FmaFaRoPxpHEbfEI4AZ
	 /h2tfCxRDEZN4yWWUbNo641MZSoPrLDhPRQH9vm0YZl3Q6bIaCTZydaZVDU6M4Nx6ipnl
	 KO0erOPsH0tTkB07Cb6YK/XaHcpl/oF7n7QrHT2BE78Igdz6EX8tnxKBisHGB6fddT5k0
	 HhujrtlxUfYf/lPJtF7+1b+KcQkJxAQRznqkc+cBOLiQL7LK+X0SW6CRebWjNFUS3Sg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797926701;
	bh=AiZgC0hY60+87wDmVV+hfsYhd1zwt76FqxTtYmKu34E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Zp0PVJPp00b+ca6MVXSe93i3+P8Ijhlf6jsqkPTAtqMQaABY4CzwCbcH1ChVCZdoJ
	 1EbBFKezhslvDp+hbtGjsFt4gAz7HthmaUjUtJHU7Yn8vYia+nW34TQSocZ02dBc+d
	 6BywH0ColYpfj7bj8yGj/DL+lupb36/SO0/O57acN1STsUU19j6i1mmhGmBmdJHnu4
	 zGLtGVj38ssS5hIJnqKTGpKnZbYY+U04xTjbamE5+7wADj6D+KXvu2/W2FL5yYmEAy
	 tgpXSAfVa+ARkuF2uGh90lbd3xagSC98iIBpPs24jAAROoYx8MIgFjTRNPHba9yAp6
	 Wx8a0Ueo0V9rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 06EB180C86;
	Tue, 22 Dec 2026 08:05:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C60C81A6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:04:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9A425401C7
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:04:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zuIikJ9YRaIm for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 08:04:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 442C440120
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b132; helo=mail-yx1-xb132.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=J8M6+HMZ
Received: from mail-yx1-xb132.google.com (mail-yx1-xb132.google.com
 [IPv6:2607:f8b0:4864:20::b132])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 442C440120
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:04:56 +0000 (UTC)
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-681ed7a1f78so541398d50.2
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 00:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797926696; x=1798531496;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=AiZgC0hY60+87wDmVV+hfsYhd1zwt76FqxTtYmKu34E=;
 b=J8M6+HMZVtIDPBzZrdOx5G9WNFeJIxVOyJciCIGEQSyqVCdw4VPGLpV4kv0F0waZ21
 JSr1II5FnBNst7j01PjI4uINA+IiMc+jpqukNn0q7rXoLJXWQc5PLA6N5ZQj4L1OiZad
 yarW82wRT9jiZMA+JSsSSYAeyV/LO9hIcep4isswFw2tXKBV5WdSMTqjN8KO4ePab0oc
 XL9wQa0PrGjn/q0JiEzUBBvGnAv5ytxKgJnAjXPu2P5kqwD6foKsf03z6HIpj9BoK1b+
 HzityHLFfUVJ1ku5RixprFhzsZfh8LMUDe8ytz1UQdgoKTy+aQ97pCxWkITh3v6bf9L7
 aPKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797926696; x=1798531496;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=AiZgC0hY60+87wDmVV+hfsYhd1zwt76FqxTtYmKu34E=;
 b=S2W1FEycASL7qrTWACPVMxE5DXWI4fML02F3cFdwdci5rSEtvCng5PSeE18S4wdC3W
 ZrF/AkRFVHoyloOGb67cHLnS4wgjpgkvQlFcY62LcQO1VWGBTUKil34n+3Q6PUxZIyM8
 lNBaYDkUC2XX3N1S/8E2L/0V6KjtB+TmnqabMbCFjfsenKYLjp+cbfg4uBX74kuzmZEo
 2WIQzYMDrKMaIsbu1aY1JjLugIgd+0nGlt0w+9oxOe7g+zFXEkn/8kM8lzeVT/Io5X6E
 7XyBKSfmZRv3vDjZrwVgzEbNU67yrfWG5Zjb607I54OObceCIfni+8U7wQXqQhYvPULP
 FVjQ==
X-Gm-Message-State: AB4q+uEhF0auw6NaA6VCpMOGz1nCpz4nLGBfp0RlzC4iUlSJQvizMMt7
 VMiJ8mhGB5J0hXBPTLMgr9zc7F4jY2+ksrmEhSnZ36gE/aN62EeoGGIsNAmagM9TDJt5Cmp6Eam
 SlgFi/1kGH7tDkCpmNAkHRxlloB+MHu/ac8vxKT3S/PkhKHVDAqDjcPlFKg==
X-Gm-Gg: AZFdTZeGv3WQ3V0Y3W47cA2cOY2nKJC8mpGzWxtDx7QVOpWohrolVU15cYtFcwRPajH
 WzCT3z+Kvk3Z9WAsm+EvuGc2aUeFH5Uk9ADnfjJ4sCZfKemPtu8xra/WgsBDD2LqvEwX4UpsgCA
 KlXk9WGRyrksIQCxxp6ywOAjkdk9yDE6FpHQ3dy+apKCkExH3qWtNydWQplmDe5q8c/FiMl0/6N
 gZ6ptOCcnlNTuvePq5QRr9XYPN4GN5wkB+a7T5fnTQCfeqay5heLGKT/pNhzdwYPUdVgGz0Bwzi
 FzbZb7k/fyLWfvyA2JzhrEMn0gpNmZogn2GsJUtl8DcqTczCQ0QDs0BLT2e6AC1Di0Z4njvkmau
 qvL7E3r9lEi13yqYxxZ3f6Ui3ZKIgP1EHCXdE2HMGBdkGEurqlLVQYXi/sgCLJnWsKwhkH57/bV
 cbJbvtS3tcwZFVQa/XMjFzSaA7hABf8w/jdCbGzuX7cBQUiIRNHLpMMO5+Y5dmPIimo7g4ZtcFA
 SM3HxMgSOx/0yuroPOkVoK2D/HDBsRbQ+JsLNSUlY8qxGrywS2x+UVtPN0mXIFUZZa5zJ5nMOz7
 eKPVfhDZuuYVByjcwtnRgf4yPwSSSY0YyTgApEy5KQgHImzcoxc5aFMvCymIBgTtqrZ/Vs7Rpmn
 7jnCoy1Hs1IqY5pzWb4HO8pSJSGltosvLJ7d6km1NfTKu8+CBHX4UYcpELgykRUhEZw7nKtucQt
 byQdKGqgov+3HuhmDFqfFe0N/i63EBWt03l8qeqSVtg5KCAQ/xBBVlsqHKgl4yrEbyG2tKvJ//x
 +5gtxL+tnU7CPBMTZu3
X-Received: by 2002:a05:690e:400e:b0:682:f9d:4549 with SMTP id
 956f58d0204a3-6820f9d54c2mr329465d50.6.1797926695412; Tue, 22 Dec 2026
 00:04:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
 <20261219094219.1582403-6-ilias.apalodimas@linaro.org>
 <9b21f856-0be8-4aaa-96c4-b71280e87474@canonical.com>
In-Reply-To: <9b21f856-0be8-4aaa-96c4-b71280e87474@canonical.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Tue, 22 Dec 2026 10:04:19 +0200
X-Gm-Features: Aa3M54puStc1pYv3ZtBXTn65RzCl24htP9oEuoVuXW5j2NwxSrs9UxQ1n9d2yeU
Message-ID: <CAC_iWj+dvr+k3VCW4Pvbv5oco_o+A=i9dJRLAnsJy+DcDcNutQ@mail.gmail.com>
Subject: Re: [PATCH 05/22] efi_loader: Move the runtime part of efi_runtime.c
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com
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

Hi Heinrich,

On Tue, 22 Dec 2026 at 09:33, Heinrich Schuchardt
<heinrich.schuchardt@canonical.com> wrote:
>
> On 12/19/26 10:40, Ilias Apalodimas wrote:
> > Move the runtime services table and the functions of efi_runtime.c that
> > are used after ExitBootServices() to lib/efi_loader/runtime/efi_runtime.c
> > and drop their annotations, since those are prefixed and added
> > independently.
> >
> > The boot time services that the table points to until ExitBootServices(),
> > and the runtime services efi_relocate_runtime_table() installs, are now
> > used by U-Boot proper and efi_rt.o so add a new  include/efi_runtime.h
> > and move all runtime objects there.
> >
> > Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> > ---
> >   doc/api/efi.rst                      |   2 +
> >   include/efi_loader.h                 |   8 +-
> >   include/efi_runtime.h                |  57 +++++
> >   lib/efi_loader/efi_runtime.c         | 343 +--------------------------
> >   lib/efi_loader/runtime/Makefile      |   2 +
> >   lib/efi_loader/runtime/efi_runtime.c | 332 ++++++++++++++++++++++++++
> >   6 files changed, 403 insertions(+), 341 deletions(-)
> >   create mode 100644 include/efi_runtime.h
> >   create mode 100644 lib/efi_loader/runtime/efi_runtime.c
> >
> > diff --git a/doc/api/efi.rst b/doc/api/efi.rst
> > index a98298f93dc5..ba8166b9ec25 100644
> > --- a/doc/api/efi.rst
> > +++ b/doc/api/efi.rst
> > @@ -89,6 +89,8 @@ Runtime services
> >
> >   .. kernel-doc:: lib/efi_loader/efi_runtime.c
> >      :internal:
> > +.. kernel-doc:: lib/efi_loader/runtime/efi_runtime.c
> > +   :internal:
> >
> >   Variable services
> >   ~~~~~~~~~~~~~~~~~
> > diff --git a/include/efi_loader.h b/include/efi_loader.h
> > index 7b865fe900ab..83b6d85ed2b6 100644
> > --- a/include/efi_loader.h
> > +++ b/include/efi_loader.h
> > @@ -966,11 +966,11 @@ extern void *efi_bounce_buffer;
> >   efi_status_t efi_init_runtime_supported(void);
> >
> >   /* Update CRC32 in table header */
> > -void __efi_runtime efi_update_table_header_crc32(struct efi_table_hdr *table);
> > +void efi_update_table_header_crc32(struct efi_table_hdr *table);
> >
> >   /* Boards may provide the functions below to implement RTS functionality */
> >
> > -void __efi_runtime EFIAPI efi_reset_system(
> > +void EFIAPI efi_reset_system(
> >                       enum efi_reset_type reset_type,
> >                       efi_status_t reset_status,
> >                       unsigned long data_size, void *reset_data);
> > @@ -978,11 +978,11 @@ void __efi_runtime EFIAPI efi_reset_system(
> >   /* Architecture specific initialization of the EFI subsystem */
> >   efi_status_t efi_reset_system_init(void);
> >
> > -efi_status_t __efi_runtime EFIAPI efi_get_time(
> > +efi_status_t EFIAPI efi_get_time(
> >                       struct efi_time *time,
> >                       struct efi_time_cap *capabilities);
> >
> > -efi_status_t __efi_runtime EFIAPI efi_set_time(struct efi_time *time);
> > +efi_status_t EFIAPI efi_set_time(struct efi_time *time);
> >
> >   /*
> >    * Entry point for the tests of the EFI API.
> > diff --git a/include/efi_runtime.h b/include/efi_runtime.h
> > new file mode 100644
> > index 000000000000..9d2a4589db44
> > --- /dev/null
> > +++ b/include/efi_runtime.h
> > @@ -0,0 +1,57 @@
> > +/* SPDX-License-Identifier: GPL-2.0+ */
> > +/*
> > + * Interfaces shared between U-Boot proper and the EFI runtime
> > + *
> > + * Everything that must still be available after ExitBootServices() lives in
> > + * lib/efi_loader/runtime. That directory is partially linked into a single
> > + * object whose sections are prefixed with .efi_rt and which the linker
> > + * scripts place in the EFI runtime region. This header declares the symbols
> > + * defined there that are also used by boot time code, and the boot time
> > + * symbols the runtime services table points to until ExitBootServices().
>
> We offer variable services at runtime. The description above leaves it
> unclear why they are not defined in this include.

I just moved the ones we definbe in  lib/efi_loader/runtime to this
header, doesn't the first sentence cover that?
If you have any suggestions, I can update it.

Cheers
/Ilias

>
> Best regards
>
> Heinrich
>
> > + */
> > +
> > +#ifndef _EFI_RUNTIME_H
> > +#define _EFI_RUNTIME_H
> > +
> > +#include <efi_loader.h>
> > +
> > +#if CONFIG_IS_ENABLED(EFI_LOADER)
> > +
> > +/* Defined in lib/efi_loader/runtime/efi_runtime.c */
> > +extern struct efi_mem_desc *efi_virtmap;
> > +extern efi_uintn_t efi_descriptor_count;
> > +extern efi_uintn_t efi_descriptor_size;
> > +
> > +efi_status_t EFIAPI efi_update_capsule_unsupported(
> > +                     struct efi_capsule_header **capsule_header_array,
> > +                     efi_uintn_t capsule_count,
> > +                     u64 scatter_gather_list);
> > +efi_status_t EFIAPI efi_query_capsule_caps_unsupported(
> > +                     struct efi_capsule_header **capsule_header_array,
> > +                     efi_uintn_t capsule_count,
> > +                     u64 *maximum_capsule_size,
> > +                     u32 *reset_type);
> > +efi_status_t EFIAPI efi_set_virtual_address_map_runtime(
> > +                     efi_uintn_t memory_map_size,
> > +                     efi_uintn_t descriptor_size,
> > +                     uint32_t descriptor_version,
> > +                     struct efi_mem_desc *virtmap);
> > +efi_status_t EFIAPI efi_convert_pointer_runtime(efi_uintn_t debug_disposition,
> > +                                             void **address);
> > +
> > +/* Defined in lib/efi_loader/efi_runtime.c, used until ExitBootServices() */
> > +void EFIAPI efi_reset_system_boottime(enum efi_reset_type reset_type,
> > +                                   efi_status_t reset_status,
> > +                                   unsigned long data_size,
> > +                                   void *reset_data);
> > +efi_status_t EFIAPI efi_get_time_boottime(struct efi_time *time,
> > +                                       struct efi_time_cap *capabilities);
> > +efi_status_t EFIAPI efi_set_time_boottime(struct efi_time *time);
> > +efi_status_t EFIAPI efi_set_virtual_address_map(efi_uintn_t memory_map_size,
> > +                                             efi_uintn_t descriptor_size,
> > +                                             uint32_t descriptor_version,
> > +                                             struct efi_mem_desc *virtmap);
> > +
> > +#endif /* CONFIG_IS_ENABLED(EFI_LOADER) */
> > +
> > +#endif /* _EFI_RUNTIME_H */
> > diff --git a/lib/efi_loader/efi_runtime.c b/lib/efi_loader/efi_runtime.c
> > index 73d4097464c0..b2cb1d16c9c4 100644
> > --- a/lib/efi_loader/efi_runtime.c
> > +++ b/lib/efi_loader/efi_runtime.c
> > @@ -12,6 +12,7 @@
> >   #include <dm.h>
> >   #include <elf.h>
> >   #include <efi_loader.h>
> > +#include <efi_runtime.h>
> >   #include <efi_variable.h>
> >   #include <log.h>
> >   #include <malloc.h>
> > @@ -37,8 +38,6 @@ struct efi_runtime_mmio_list {
> >   /* This list contains all runtime available mmio regions */
> >   static LIST_HEAD(efi_runtime_mmio);
> >
> > -static efi_status_t __efi_runtime EFIAPI efi_unimplemented(void);
> > -
> >   /*
> >    * TODO(sjg@chromium.org): These defines and structures should come from the ELF
> >    * header for each architecture (or a generic header) rather than being repeated
> > @@ -93,10 +92,6 @@ struct elf_rela {
> >       long addend;
> >   };
> >
> > -static __efi_runtime_data struct efi_mem_desc *efi_virtmap;
> > -static __efi_runtime_data efi_uintn_t efi_descriptor_count;
> > -static __efi_runtime_data efi_uintn_t efi_descriptor_size;
> > -
> >   /*
> >    * EFI runtime code lives in two stages. In the first stage, U-Boot and an EFI
> >    * payload are running concurrently at the same time. In this mode, we can
> > @@ -188,63 +183,6 @@ efi_status_t efi_init_runtime_supported(void)
> >       return ret;
> >   }
> >
> > -/**
> > - * efi_memcpy_runtime() - copy memory area
> > - *
> > - * At runtime memcpy() is not available.
> > - *
> > - * Overlapping memory areas can be copied safely if src >= dest.
> > - *
> > - * @dest:    destination buffer
> > - * @src:     source buffer
> > - * @n:               number of bytes to copy
> > - * Return:   pointer to destination buffer
> > - */
> > -void __efi_runtime efi_memcpy_runtime(void *dest, const void *src, size_t n)
> > -{
> > -     u8 *d = dest;
> > -     const u8 *s = src;
> > -
> > -     for (; n; --n)
> > -             *d++ = *s++;
> > -}
> > -
> > -/**
> > - * efi_memcmp_runtime() - compare memory areas
> > - *
> > - * At runtime memcmp() is not available.
> > - *
> > - * @s1:              first memory area
> > - * @s2:              second memory area
> > - * @n:               number of bytes to compare
> > - * Return:   0 if equal, negative if s1 < s2, positive if s1 > s2
> > - */
> > -int __efi_runtime efi_memcmp_runtime(const void *s1, const void *s2, size_t n)
> > -{
> > -     const u8 *pos1 = s1;
> > -     const u8 *pos2 = s2;
> > -
> > -     for (; n; --n) {
> > -             if (*pos1 != *pos2)
> > -                     return *pos1 - *pos2;
> > -             ++pos1;
> > -             ++pos2;
> > -     }
> > -     return 0;
> > -}
> > -
> > -/**
> > - * efi_update_table_header_crc32() - Update crc32 in table header
> > - *
> > - * @table:   EFI table
> > - */
> > -void __efi_runtime efi_update_table_header_crc32(struct efi_table_hdr *table)
> > -{
> > -     table->crc32 = 0;
> > -     table->crc32 = crc32(0, (const unsigned char *)table,
> > -                          table->headersize);
> > -}
> > -
> >   /**
> >    * efi_reset_system_boottime() - reset system at boot time
> >    *
> > @@ -259,7 +197,7 @@ void __efi_runtime efi_update_table_header_crc32(struct efi_table_hdr *table)
> >    * @data_size:              size of reset_data
> >    * @reset_data:             information about the reset
> >    */
> > -static void EFIAPI efi_reset_system_boottime(
> > +void EFIAPI efi_reset_system_boottime(
> >                       enum efi_reset_type reset_type,
> >                       efi_status_t reset_status,
> >                       unsigned long data_size, void *reset_data)
> > @@ -307,7 +245,7 @@ static void EFIAPI efi_reset_system_boottime(
> >    * @capabilities:   pointer to structure to receive RTC properties
> >    * Returns:         status code
> >    */
> > -static efi_status_t EFIAPI efi_get_time_boottime(
> > +efi_status_t EFIAPI efi_get_time_boottime(
> >                       struct efi_time *time,
> >                       struct efi_time_cap *capabilities)
> >   {
> > @@ -398,7 +336,7 @@ static int efi_validate_time(struct efi_time *time)
> >    * @time:           pointer to structure to with current time
> >    * Returns:         status code
> >    */
> > -static efi_status_t EFIAPI efi_set_time_boottime(struct efi_time *time)
> > +efi_status_t EFIAPI efi_set_time_boottime(struct efi_time *time)
> >   {
> >   #ifdef CONFIG_EFI_SET_TIME
> >       efi_status_t ret = EFI_SUCCESS;
> > @@ -447,30 +385,6 @@ out:
> >       return EFI_EXIT(EFI_UNSUPPORTED);
> >   #endif
> >   }
> > -/**
> > - * efi_reset_system() - reset system
> > - *
> > - * This function implements the ResetSystem() runtime service after
> > - * SetVirtualAddressMap() is called. As this placeholder cannot reset the
> > - * system it simply return to the caller.
> > - *
> > - * Boards may override the helpers below to implement reset functionality.
> > - *
> > - * See the Unified Extensible Firmware Interface (UEFI) specification for
> > - * details.
> > - *
> > - * @reset_type:              type of reset to perform
> > - * @reset_status:    status code for the reset
> > - * @data_size:               size of reset_data
> > - * @reset_data:              information about the reset
> > - */
> > -void __weak __efi_runtime EFIAPI efi_reset_system(
> > -                     enum efi_reset_type reset_type,
> > -                     efi_status_t reset_status,
> > -                     unsigned long data_size, void *reset_data)
> > -{
> > -     return;
> > -}
> >
> >   /**
> >    * efi_reset_system_init() - initialize the reset driver
> > @@ -482,89 +396,6 @@ efi_status_t __weak efi_reset_system_init(void)
> >       return EFI_SUCCESS;
> >   }
> >
> > -/**
> > - * efi_get_time() - get current time
> > - *
> > - * This function implements the GetTime runtime service after
> > - * SetVirtualAddressMap() is called. As the U-Boot driver are not available
> > - * anymore only an error code is returned.
> > - *
> > - * See the Unified Extensible Firmware Interface (UEFI) specification
> > - * for details.
> > - *
> > - * @time:            pointer to structure to receive current time
> > - * @capabilities:    pointer to structure to receive RTC properties
> > - * Returns:          status code
> > - */
> > -efi_status_t __weak __efi_runtime EFIAPI efi_get_time(
> > -                     struct efi_time *time,
> > -                     struct efi_time_cap *capabilities)
> > -{
> > -     return EFI_UNSUPPORTED;
> > -}
> > -
> > -/**
> > - * efi_set_time() - set current time
> > - *
> > - * This function implements the SetTime runtime service after
> > - * SetVirtualAddressMap() is called. As the U-Boot driver are not available
> > - * anymore only an error code is returned.
> > - *
> > - * See the Unified Extensible Firmware Interface (UEFI) specification
> > - * for details.
> > - *
> > - * @time:            pointer to structure to with current time
> > - * Returns:          status code
> > - */
> > -efi_status_t __weak __efi_runtime EFIAPI efi_set_time(struct efi_time *time)
> > -{
> > -     return EFI_UNSUPPORTED;
> > -}
> > -
> > -/**
> > - * efi_update_capsule_unsupported() - process information from operating system
> > - *
> > - * This function implements the UpdateCapsule() runtime service.
> > - *
> > - * See the Unified Extensible Firmware Interface (UEFI) specification for
> > - * details.
> > - *
> > - * @capsule_header_array:    pointer to array of virtual pointers
> > - * @capsule_count:           number of pointers in capsule_header_array
> > - * @scatter_gather_list:     pointer to array of physical pointers
> > - * Returns:                  status code
> > - */
> > -static efi_status_t __efi_runtime EFIAPI efi_update_capsule_unsupported(
> > -                     struct efi_capsule_header **capsule_header_array,
> > -                     efi_uintn_t capsule_count,
> > -                     u64 scatter_gather_list)
> > -{
> > -     return EFI_UNSUPPORTED;
> > -}
> > -
> > -/**
> > - * efi_query_capsule_caps_unsupported() - check if capsule is supported
> > - *
> > - * This function implements the QueryCapsuleCapabilities() runtime service.
> > - *
> > - * See the Unified Extensible Firmware Interface (UEFI) specification for
> > - * details.
> > - *
> > - * @capsule_header_array:    pointer to array of virtual pointers
> > - * @capsule_count:           number of pointers in capsule_header_array
> > - * @maximum_capsule_size:    maximum capsule size
> > - * @reset_type:                      type of reset needed for capsule update
> > - * Returns:                  status code
> > - */
> > -static efi_status_t __efi_runtime EFIAPI efi_query_capsule_caps_unsupported(
> > -                     struct efi_capsule_header **capsule_header_array,
> > -                     efi_uintn_t capsule_count,
> > -                     u64 *maximum_capsule_size,
> > -                     u32 *reset_type)
> > -{
> > -     return EFI_UNSUPPORTED;
> > -}
> > -
> >   /**
> >    * efi_is_runtime_service_pointer() - check if pointer points to runtime table
> >    *
> > @@ -600,108 +431,7 @@ void efi_runtime_detach(void)
> >       efi_update_table_header_crc32(&efi_runtime_services.hdr);
> >   }
> >
> > -/**
> > - * efi_set_virtual_address_map_runtime() - change from physical to virtual
> > - *                                      mapping
> > - *
> > - * This function implements the SetVirtualAddressMap() runtime service after
> > - * it is first called.
> > - *
> > - * See the Unified Extensible Firmware Interface (UEFI) specification for
> > - * details.
> > - *
> > - * @memory_map_size: size of the virtual map
> > - * @descriptor_size: size of an entry in the map
> > - * @descriptor_version:      version of the map entries
> > - * @virtmap:         virtual address mapping information
> > - * Return:           status code EFI_UNSUPPORTED
> > - */
> > -static __efi_runtime efi_status_t EFIAPI efi_set_virtual_address_map_runtime(
> > -                     efi_uintn_t memory_map_size,
> > -                     efi_uintn_t descriptor_size,
> > -                     uint32_t descriptor_version,
> > -                     struct efi_mem_desc *virtmap)
> > -{
> > -     return EFI_UNSUPPORTED;
> > -}
> > -
> > -/**
> > - * efi_convert_pointer_runtime() - convert from physical to virtual pointer
> > - *
> > - * This function implements the ConvertPointer() runtime service after
> > - * the first call to SetVirtualAddressMap().
> > - *
> > - * See the Unified Extensible Firmware Interface (UEFI) specification for
> > - * details.
> > - *
> > - * @debug_disposition:       indicates if pointer may be converted to NULL
> > - * @address:         pointer to be converted
> > - * Return:           status code EFI_UNSUPPORTED
> > - */
> > -static __efi_runtime efi_status_t EFIAPI efi_convert_pointer_runtime(
> > -                     efi_uintn_t debug_disposition, void **address)
> > -{
> > -     return EFI_UNSUPPORTED;
> > -}
> > -
> > -/**
> > - * efi_convert_pointer() - convert from physical to virtual pointer
> > - *
> > - * This function implements the ConvertPointer() runtime service until
> > - * the first call to SetVirtualAddressMap().
> > - *
> > - * See the Unified Extensible Firmware Interface (UEFI) specification for
> > - * details.
> > - *
> > - * @debug_disposition:       indicates if pointer may be converted to NULL
> > - * @address:         pointer to be converted
> > - * Return:           status code
> > - */
> > -__efi_runtime efi_status_t EFIAPI
> > -efi_convert_pointer(efi_uintn_t debug_disposition, void **address)
> > -{
> > -     efi_physical_addr_t addr;
> > -     efi_uintn_t i;
> > -     efi_status_t ret = EFI_NOT_FOUND;
> > -
> > -     if (!efi_virtmap) {
> > -             ret = EFI_UNSUPPORTED;
> > -             goto out;
> > -     }
> > -
> > -     if (!address) {
> > -             ret = EFI_INVALID_PARAMETER;
> > -             goto out;
> > -     }
> > -     if (!*address) {
> > -             if (debug_disposition & EFI_OPTIONAL_PTR)
> > -                     return EFI_SUCCESS;
> > -             else
> > -                     return EFI_INVALID_PARAMETER;
> > -     }
> > -
> > -     addr = (uintptr_t)*address;
> > -     for (i = 0; i < efi_descriptor_count; i++) {
> > -             struct efi_mem_desc *map = (void *)efi_virtmap +
> > -                                        (efi_descriptor_size * i);
> > -
> > -             if (addr >= map->physical_start &&
> > -                 (addr < map->physical_start
> > -                         + (map->num_pages << EFI_PAGE_SHIFT))) {
> > -                     *address = (void *)(uintptr_t)
> > -                                (addr + map->virtual_start -
> > -                                 map->physical_start);
> > -
> > -                     ret = EFI_SUCCESS;
> > -                     break;
> > -             }
> > -     }
> > -
> > -out:
> > -     return ret;
> > -}
> > -
> > -static __efi_runtime void efi_relocate_runtime_table(ulong offset)
> > +static void efi_relocate_runtime_table(ulong offset)
> >   {
> >       ulong patchoff;
> >       void **pos;
> > @@ -831,7 +561,7 @@ void efi_runtime_relocate(ulong offset, struct efi_mem_desc *map)
> >    * @virtmap:                virtual address mapping information
> >    * Return:          status code
> >    */
> > -static efi_status_t EFIAPI efi_set_virtual_address_map(
> > +efi_status_t EFIAPI efi_set_virtual_address_map(
> >                       efi_uintn_t memory_map_size,
> >                       efi_uintn_t descriptor_size,
> >                       uint32_t descriptor_version,
> > @@ -973,64 +703,3 @@ efi_status_t efi_add_runtime_mmio(void *mmio_ptr, u64 len)
> >
> >       return EFI_SUCCESS;
> >   }
> > -
> > -/*
> > - * In the second stage, U-Boot has disappeared. To isolate our runtime code
> > - * that at this point still exists from the rest, we put it into a special
> > - * section.
> > - *
> > - *        !!WARNING!!
> > - *
> > - * This means that we can not rely on any code outside of this file in any
> > - * function or variable below this line.
> > - *
> > - * Please keep everything fully self-contained and annotated with
> > - * __efi_runtime and __efi_runtime_data markers.
> > - */
> > -
> > -/*
> > - * Relocate the EFI runtime stub to a different place. We need to call this
> > - * the first time we expose the runtime interface to a user and on set virtual
> > - * address map calls.
> > - */
> > -
> > -/**
> > - * efi_unimplemented() - replacement function, returns EFI_UNSUPPORTED
> > - *
> > - * This function is used after SetVirtualAddressMap() is called as replacement
> > - * for services that are not available anymore due to constraints of the U-Boot
> > - * implementation.
> > - *
> > - * Return:   EFI_UNSUPPORTED
> > - */
> > -static efi_status_t __efi_runtime EFIAPI efi_unimplemented(void)
> > -{
> > -     return EFI_UNSUPPORTED;
> > -}
> > -
> > -struct efi_runtime_services __efi_runtime_data efi_runtime_services = {
> > -     .hdr = {
> > -             .signature = EFI_RUNTIME_SERVICES_SIGNATURE,
> > -             .revision = EFI_SPECIFICATION_VERSION,
> > -             .headersize = sizeof(struct efi_runtime_services),
> > -     },
> > -     .get_time = &efi_get_time_boottime,
> > -     .set_time = &efi_set_time_boottime,
> > -     .get_wakeup_time = (void *)&efi_unimplemented,
> > -     .set_wakeup_time = (void *)&efi_unimplemented,
> > -     .set_virtual_address_map = &efi_set_virtual_address_map,
> > -     .convert_pointer = efi_convert_pointer,
> > -     .get_variable = efi_get_variable,
> > -     .get_next_variable_name = efi_get_next_variable_name,
> > -     .set_variable = efi_set_variable,
> > -     .get_next_high_mono_count = (void *)&efi_unimplemented,
> > -     .reset_system = &efi_reset_system_boottime,
> > -#ifdef CONFIG_EFI_RUNTIME_UPDATE_CAPSULE
> > -     .update_capsule = efi_update_capsule,
> > -     .query_capsule_caps = efi_query_capsule_caps,
> > -#else
> > -     .update_capsule = efi_update_capsule_unsupported,
> > -     .query_capsule_caps = efi_query_capsule_caps_unsupported,
> > -#endif
> > -     .query_variable_info = efi_query_variable_info,
> > -};
> > diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
> > index 859d4f5840cb..c806b143d022 100644
> > --- a/lib/efi_loader/runtime/Makefile
> > +++ b/lib/efi_loader/runtime/Makefile
> > @@ -4,6 +4,8 @@
> >   # independent code
> >   # Copyright (c) 2026, Ilias Apalodimas <ilias.apalodimas@linaro.org>
> >
> > +rt-y += efi_runtime.o
> > +
> >   # Sources U-Boot proper builds as well, built a second time for the runtime
> >   rt-y += lib-crc32.o
> >   rt-y += lib-u16_string.o
> > diff --git a/lib/efi_loader/runtime/efi_runtime.c b/lib/efi_loader/runtime/efi_runtime.c
> > new file mode 100644
> > index 000000000000..3cf485071f93
> > --- /dev/null
> > +++ b/lib/efi_loader/runtime/efi_runtime.c
> > @@ -0,0 +1,332 @@
> > +// SPDX-License-Identifier: GPL-2.0+
> > +/*
> > + *  EFI application runtime services, runtime part
> > + *
> > + *  Copyright (c) 2016 Alexander Graf
> > + */
> > +
> > +#include <efi_loader.h>
> > +#include <efi_runtime.h>
> > +#include <efi_variable.h>
> > +#include <u-boot/crc.h>
> > +
> > +/*
> > + * In the second stage, U-Boot has disappeared. To isolate our runtime code
> > + * that at this point still exists from the rest, everything in this
> > + * directory is partially linked into a single object whose sections are
> > + * prefixed with .efi_rt.
> > + *
> > + *        !!WARNING!!
> > + *
> > + * This means that we can not rely on any code outside of this directory in
> > + * any function or variable defined here.
> > + */
> > +
> > +struct efi_mem_desc *efi_virtmap;
> > +efi_uintn_t efi_descriptor_count;
> > +efi_uintn_t efi_descriptor_size;
> > +
> > +/**
> > + * efi_memcpy_runtime() - copy memory area
> > + *
> > + * At runtime memcpy() is not available.
> > + *
> > + * Overlapping memory areas can be copied safely if src >= dest.
> > + *
> > + * @dest:    destination buffer
> > + * @src:     source buffer
> > + * @n:               number of bytes to copy
> > + * Return:   pointer to destination buffer
> > + */
> > +void efi_memcpy_runtime(void *dest, const void *src, size_t n)
> > +{
> > +     u8 *d = dest;
> > +     const u8 *s = src;
> > +
> > +     for (; n; --n)
> > +             *d++ = *s++;
> > +}
> > +
> > +/**
> > + * efi_memcmp_runtime() - compare memory areas
> > + *
> > + * At runtime memcmp() is not available.
> > + *
> > + * @s1:              first memory area
> > + * @s2:              second memory area
> > + * @n:               number of bytes to compare
> > + * Return:   0 if equal, negative if s1 < s2, positive if s1 > s2
> > + */
> > +int efi_memcmp_runtime(const void *s1, const void *s2, size_t n)
> > +{
> > +     const u8 *pos1 = s1;
> > +     const u8 *pos2 = s2;
> > +
> > +     for (; n; --n) {
> > +             if (*pos1 != *pos2)
> > +                     return *pos1 - *pos2;
> > +             ++pos1;
> > +             ++pos2;
> > +     }
> > +     return 0;
> > +}
> > +
> > +/**
> > + * efi_update_table_header_crc32() - Update crc32 in table header
> > + *
> > + * @table:   EFI table
> > + */
> > +void efi_update_table_header_crc32(struct efi_table_hdr *table)
> > +{
> > +     table->crc32 = 0;
> > +     table->crc32 = crc32(0, (const unsigned char *)table,
> > +                          table->headersize);
> > +}
> > +
> > +/**
> > + * efi_reset_system() - reset system
> > + *
> > + * This function implements the ResetSystem() runtime service after
> > + * SetVirtualAddressMap() is called. As this placeholder cannot reset the
> > + * system it simply return to the caller.
> > + *
> > + * Boards may override the helpers below to implement reset functionality.
> > + *
> > + * See the Unified Extensible Firmware Interface (UEFI) specification for
> > + * details.
> > + *
> > + * @reset_type:              type of reset to perform
> > + * @reset_status:    status code for the reset
> > + * @data_size:               size of reset_data
> > + * @reset_data:              information about the reset
> > + */
> > +void __weak EFIAPI efi_reset_system(enum efi_reset_type reset_type,
> > +                                 efi_status_t reset_status,
> > +                                 unsigned long data_size, void *reset_data)
> > +{
> > +     return;
> > +}
> > +
> > +/**
> > + * efi_get_time() - get current time
> > + *
> > + * This function implements the GetTime runtime service after
> > + * SetVirtualAddressMap() is called. As the U-Boot driver are not available
> > + * anymore only an error code is returned.
> > + *
> > + * See the Unified Extensible Firmware Interface (UEFI) specification
> > + * for details.
> > + *
> > + * @time:            pointer to structure to receive current time
> > + * @capabilities:    pointer to structure to receive RTC properties
> > + * Returns:          status code
> > + */
> > +efi_status_t __weak EFIAPI efi_get_time(struct efi_time *time,
> > +                                     struct efi_time_cap *capabilities)
> > +{
> > +     return EFI_UNSUPPORTED;
> > +}
> > +
> > +/**
> > + * efi_set_time() - set current time
> > + *
> > + * This function implements the SetTime runtime service after
> > + * SetVirtualAddressMap() is called. As the U-Boot driver are not available
> > + * anymore only an error code is returned.
> > + *
> > + * See the Unified Extensible Firmware Interface (UEFI) specification
> > + * for details.
> > + *
> > + * @time:            pointer to structure to with current time
> > + * Returns:          status code
> > + */
> > +efi_status_t __weak EFIAPI efi_set_time(struct efi_time *time)
> > +{
> > +     return EFI_UNSUPPORTED;
> > +}
> > +
> > +/**
> > + * efi_update_capsule_unsupported() - process information from operating system
> > + *
> > + * This function implements the UpdateCapsule() runtime service.
> > + *
> > + * See the Unified Extensible Firmware Interface (UEFI) specification for
> > + * details.
> > + *
> > + * @capsule_header_array:    pointer to array of virtual pointers
> > + * @capsule_count:           number of pointers in capsule_header_array
> > + * @scatter_gather_list:     pointer to array of physical pointers
> > + * Returns:                  status code
> > + */
> > +efi_status_t EFIAPI efi_update_capsule_unsupported(
> > +                     struct efi_capsule_header **capsule_header_array,
> > +                     efi_uintn_t capsule_count,
> > +                     u64 scatter_gather_list)
> > +{
> > +     return EFI_UNSUPPORTED;
> > +}
> > +
> > +/**
> > + * efi_query_capsule_caps_unsupported() - check if capsule is supported
> > + *
> > + * This function implements the QueryCapsuleCapabilities() runtime service.
> > + *
> > + * See the Unified Extensible Firmware Interface (UEFI) specification for
> > + * details.
> > + *
> > + * @capsule_header_array:    pointer to array of virtual pointers
> > + * @capsule_count:           number of pointers in capsule_header_array
> > + * @maximum_capsule_size:    maximum capsule size
> > + * @reset_type:                      type of reset needed for capsule update
> > + * Returns:                  status code
> > + */
> > +efi_status_t EFIAPI efi_query_capsule_caps_unsupported(
> > +                     struct efi_capsule_header **capsule_header_array,
> > +                     efi_uintn_t capsule_count,
> > +                     u64 *maximum_capsule_size,
> > +                     u32 *reset_type)
> > +{
> > +     return EFI_UNSUPPORTED;
> > +}
> > +
> > +/**
> > + * efi_set_virtual_address_map_runtime() - change from physical to virtual
> > + *                                      mapping
> > + *
> > + * This function implements the SetVirtualAddressMap() runtime service after
> > + * it is first called.
> > + *
> > + * See the Unified Extensible Firmware Interface (UEFI) specification for
> > + * details.
> > + *
> > + * @memory_map_size: size of the virtual map
> > + * @descriptor_size: size of an entry in the map
> > + * @descriptor_version:      version of the map entries
> > + * @virtmap:         virtual address mapping information
> > + * Return:           status code EFI_UNSUPPORTED
> > + */
> > +efi_status_t EFIAPI efi_set_virtual_address_map_runtime(
> > +                     efi_uintn_t memory_map_size,
> > +                     efi_uintn_t descriptor_size,
> > +                     uint32_t descriptor_version,
> > +                     struct efi_mem_desc *virtmap)
> > +{
> > +     return EFI_UNSUPPORTED;
> > +}
> > +
> > +/**
> > + * efi_convert_pointer_runtime() - convert from physical to virtual pointer
> > + *
> > + * This function implements the ConvertPointer() runtime service after
> > + * the first call to SetVirtualAddressMap().
> > + *
> > + * See the Unified Extensible Firmware Interface (UEFI) specification for
> > + * details.
> > + *
> > + * @debug_disposition:       indicates if pointer may be converted to NULL
> > + * @address:         pointer to be converted
> > + * Return:           status code EFI_UNSUPPORTED
> > + */
> > +efi_status_t EFIAPI efi_convert_pointer_runtime(
> > +                     efi_uintn_t debug_disposition, void **address)
> > +{
> > +     return EFI_UNSUPPORTED;
> > +}
> > +
> > +/**
> > + * efi_convert_pointer() - convert from physical to virtual pointer
> > + *
> > + * This function implements the ConvertPointer() runtime service until
> > + * the first call to SetVirtualAddressMap().
> > + *
> > + * See the Unified Extensible Firmware Interface (UEFI) specification for
> > + * details.
> > + *
> > + * @debug_disposition:       indicates if pointer may be converted to NULL
> > + * @address:         pointer to be converted
> > + * Return:           status code
> > + */
> > +efi_status_t EFIAPI efi_convert_pointer(efi_uintn_t debug_disposition,
> > +                                     void **address)
> > +{
> > +     efi_physical_addr_t addr;
> > +     efi_uintn_t i;
> > +     efi_status_t ret = EFI_NOT_FOUND;
> > +
> > +     if (!efi_virtmap) {
> > +             ret = EFI_UNSUPPORTED;
> > +             goto out;
> > +     }
> > +
> > +     if (!address) {
> > +             ret = EFI_INVALID_PARAMETER;
> > +             goto out;
> > +     }
> > +     if (!*address) {
> > +             if (debug_disposition & EFI_OPTIONAL_PTR)
> > +                     return EFI_SUCCESS;
> > +             else
> > +                     return EFI_INVALID_PARAMETER;
> > +     }
> > +
> > +     addr = (uintptr_t)*address;
> > +     for (i = 0; i < efi_descriptor_count; i++) {
> > +             struct efi_mem_desc *map = (void *)efi_virtmap +
> > +                                        (efi_descriptor_size * i);
> > +
> > +             if (addr >= map->physical_start &&
> > +                 (addr < map->physical_start
> > +                         + (map->num_pages << EFI_PAGE_SHIFT))) {
> > +                     *address = (void *)(uintptr_t)
> > +                                (addr + map->virtual_start -
> > +                                 map->physical_start);
> > +
> > +                     ret = EFI_SUCCESS;
> > +                     break;
> > +             }
> > +     }
> > +
> > +out:
> > +     return ret;
> > +}
> > +
> > +/**
> > + * efi_unimplemented() - replacement function, returns EFI_UNSUPPORTED
> > + *
> > + * This function is used after SetVirtualAddressMap() is called as replacement
> > + * for services that are not available anymore due to constraints of the U-Boot
> > + * implementation.
> > + *
> > + * Return:   EFI_UNSUPPORTED
> > + */
> > +static efi_status_t EFIAPI efi_unimplemented(void)
> > +{
> > +     return EFI_UNSUPPORTED;
> > +}
> > +
> > +struct efi_runtime_services efi_runtime_services = {
> > +     .hdr = {
> > +             .signature = EFI_RUNTIME_SERVICES_SIGNATURE,
> > +             .revision = EFI_SPECIFICATION_VERSION,
> > +             .headersize = sizeof(struct efi_runtime_services),
> > +     },
> > +     .get_time = &efi_get_time_boottime,
> > +     .set_time = &efi_set_time_boottime,
> > +     .get_wakeup_time = (void *)&efi_unimplemented,
> > +     .set_wakeup_time = (void *)&efi_unimplemented,
> > +     .set_virtual_address_map = &efi_set_virtual_address_map,
> > +     .convert_pointer = efi_convert_pointer,
> > +     .get_variable = efi_get_variable,
> > +     .get_next_variable_name = efi_get_next_variable_name,
> > +     .set_variable = efi_set_variable,
> > +     .get_next_high_mono_count = (void *)&efi_unimplemented,
> > +     .reset_system = &efi_reset_system_boottime,
> > +#ifdef CONFIG_EFI_RUNTIME_UPDATE_CAPSULE
> > +     .update_capsule = efi_update_capsule,
> > +     .query_capsule_caps = efi_query_capsule_caps,
> > +#else
> > +     .update_capsule = efi_update_capsule_unsupported,
> > +     .query_capsule_caps = efi_query_capsule_caps_unsupported,
> > +#endif
> > +     .query_variable_info = efi_query_variable_info,
> > +};
>
