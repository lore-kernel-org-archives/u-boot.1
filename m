Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580D4606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 08:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Osa25/5A;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p/eLcSUv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2FC834064F;
	Tue, 22 Dec 2026 08:56:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id usYzZb_aXRdJ; Tue, 22 Dec 2026 08:56:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 557B740648
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797929801;
	b=UYshsh0SAcm//Y2fy1P44Qqot0/Fv23XQj+u+//YSZMgVKz1pnWU7bawP8+eIWgMcSTo
	 nS2VloupXz4Qo6NDccgDozEeyUWVzGEK+5RIWzvjBM2iTn8PNrHgGS4L1FyHghlup+VQ9
	 RIB7MnE1CzJUHBtfU5wkmIMYcZ3XxpYj2HOkh1rVYcGaXeTTPzAB7XT2Ws9o1VcHXH+Oh
	 6JG8We+Uijh+KzrrJ+7O5GgUVTyjNt7MDVw5eNvwaOZkwC9RXyCng/jPY+TWngidneOoM
	 psx7xzY9aH/EufHVcx0Z73rRNWexnMBIs58Xc3m1brd1ftTUZR/2+9t5YtXWv19tmTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797929801;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gfq8rulaU9pfJJvCrBoW+2FLHS7sech+tGToaw86rHM=;
	b=auqyfser7qV6l7g4H3Ndwv29pA0vpm/6Cr3cfyRZGiFvYZLjUCqKyfFoz4nekMFPltXF
	 IMg8YdPhbxNNRitFqbwd+/oyVRCwOSqxG+2EnAz4bnYOlMmvsjTs9J2Agsi6UYOSnjmz0
	 ZC5JNtElxC29dc1C06eW3OAd06C+MWCq5lwDH5lcKXiDzrElNX3Pnji3DuJc2xj+b8+7X
	 S8t1oGk9kzMpUSeLall2NS/YvoeDFtBCnMpDjo5kk4LRJgD27SASNHy2YFBxF3JlFeO9A
	 v6JnCafMAxOUkSIeoYVtiL2jerY51K9lJ+jeVDelxpqycf/ZncNv7DdWlxJZBs/tpoA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797929801;
	bh=gfq8rulaU9pfJJvCrBoW+2FLHS7sech+tGToaw86rHM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Osa25/5AbFKNfVmWQorIKxXTo1+qdgamNc0KjHja//pjoTfGOsJFb6/5Xb9cBt+f2
	 RDaGd7Y/wq6jJKErtH4s6kDHViwFuW7SY7iEpj6cUZHecVkUUZT0oGBTAICdW+Si7r
	 RIS+C9HeNhQllO1EBPyTN5flOqYdW+kMy+MICHFy9Hv5yGnXlTyLmG9dH4nm4UOsqY
	 zpBXt8rKUzaTPGtbrXWHDjT+f4GWoZ7LATbbEHL+auOiWdhJd73VW6T8lLhlWkHM5h
	 m8eIGcxOoqDWjJjOSxBBm4VeJ9w2+YrldWJnRxpDFd11UoRoe8nlbMswHhs+OBdClH
	 0RIwG/Jcjianw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 557B740648;
	Tue, 22 Dec 2026 08:56:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B4FD2F5
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:56:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8C9F460816
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:56:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GlBsEGa-P5wN for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 08:56:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 629C4607C5
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b131"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b131; helo=mail-yx1-xb131.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=p/eLcSUv
Received: from mail-yx1-xb131.google.com (mail-yx1-xb131.google.com
 [IPv6:2607:f8b0:4864:20::b131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 629C4607C5
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:56:37 +0000 (UTC)
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-681dc3c31ddso670133d50.0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 00:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797929797; x=1798534597;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gfq8rulaU9pfJJvCrBoW+2FLHS7sech+tGToaw86rHM=;
 b=p/eLcSUv/b9uWZwCEx80u7n7QVVeMTSDPluSebwW2BEDNZxwOdcMEli85e3V7owu3q
 qSp2e8jbE+7U8/avauCA2K+bCwR9rUr/cv+ZD9f44nvNP3vj9mtSz8RJBqE6ws0IoReM
 qYYBOjN3Y6YAeN4Nd4DRJsWof9BY1cYtxc/XXvHGr4ZQNRZIqAlAuUQ3/rDc+41b+LGo
 2ZnnmstiFoFqMv7KnY+Di5UYHfKy7T4xY8JPCJ58INxBYFPzaeN+VAFiP1HW2foBOiGX
 j8ygVKDgUDP9MowFSP1su1WcvdAnUx1fuA3+2y+A/uwNsi03gC9yRS9VWVGEWTIMu2vJ
 4hkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797929797; x=1798534597;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gfq8rulaU9pfJJvCrBoW+2FLHS7sech+tGToaw86rHM=;
 b=RKyhUq0j4QXbyHCFeGxE8AIsqC4sg1C6UusF99CbW83PP+wVcYIxMLuST/RXtuw1wG
 fsg33LSGVTos51IAvjb3Vt1991G3l5lX9KJm5m4jNWW/6Ic6PfMlGvY0FxSKuQD4Ly4h
 79SrrHLSt5Nr2GP2mANEI0KdSRFCLQ3bCCpCVMfIQnjBR9QRrL7ee7ubATPvrrncuWlJ
 RoEe4sjL/D8uPC1If2bvlDKzJvJScuqMgT5sBVnBoWvOp+P5dX0jLnyQyWMCcDyJ0NEu
 xQCY0vHPOcR7YL67r7S2vf/M4FukRJfxjt/VBruBNMMIAa10szQgCYtTZkpzoahDdmo0
 Upxg==
X-Gm-Message-State: AB4q+uGu32vKz3K3r4tnCSRntzFf5qyAmVQO/GQezvdb5MANwoLtWoLd
 AS+DPMNi2ckLdy0++odN2Wu1faz5ZUiIiXf/O7ZAzBp6aP4XvdBVBYRPs5zKfgewri0YfpGokSF
 EvOdGeU3VILofi8itoknPbIeo4/k5DbnYcUakQcbdTg==
X-Gm-Gg: AZFdTZdy2SQNgL7jllj+7QBpat6ZCVSqmUeJATTLYWwGxR7QVf/0UMdZxVabfSQnKPh
 7dGxs1W0UZ5Ml5hl7w+l6D63b6keRU3r9pDDWdn0Z3r6SPHWh2IZjGVi8JhNN3pzqh2Wtdk1wC+
 N0dA+dIRw8bMuuKM8eokVszmL/qLbsTicmVzfZDDNLPTkKgOxoN0VO+Fg+XElpLGzVMQO6uYsOj
 p6VJ5xdZeUHhqWIGUgTGhIjls1Etxm0zqagzIW7XqGl7yvLqTIuT1ysW3fkTmrHhR+GkuEHW+YM
 dkdFNwzw85JLvEjd7Df3F3L/hMhJvt27a4i76H+lZT+2ttls4pEPvbUfkb/bf1xrdMP+4egFxYb
 R9rhh57VHODIQ/n1odP7Jm/jorSv7OJcQYA9sN1sc3kG1Ioi4JNilJxkH75rOmg5IwjgLX69Cs9
 50i5IuKD0JNO1Hd5vqXICq3OOE3OYycZAr3OK5RiXlgNNkT3gljoyoeuZjevtxdHoYSe4VjpqT+
 OrXoSjudzItrN6khL1KqRJMtU+cZb6LmaNr/4+XuFgYbdkU0w/VXysxA4/wSIHlTJ5F8xTXVMBz
 Li7AMIZVsTDdgQyWDVfQOlVacND4GxIwxqnVaIAMGEBBY/qtiPRUVZz/yM9NpfUdNWErrEZkkyo
 UHcFtq2OI4Ay5SAYMUC5dbNtnI40TOt01zUzhTfaLYLflimooIS1UXePmR1VkcOmCrlic0CeWqm
 VQfU0Hgf4emEPp4KNn9H5xRz6Y9/mNeJoFw4E6IwQ1twk2GkNpVaCy4TvdAX74ziIqPP8/DU+sH
 GqZFDZZBfbd6YPzJg4lOlWt10S5Ithh2jzaMZS/Iw==
X-Received: by 2002:a05:690e:449a:b0:681:e221:9f52 with SMTP id
 956f58d0204a3-68208a9d3a8mr764039d50.12.1797929796644; Tue, 22 Dec 2026
 00:56:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
 <20261219094219.1582403-2-ilias.apalodimas@linaro.org>
 <5e9315c5-6582-4e1d-bea6-b536766e7dbc@canonical.com>
In-Reply-To: <5e9315c5-6582-4e1d-bea6-b536766e7dbc@canonical.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Tue, 22 Dec 2026 10:56:00 +0200
X-Gm-Features: Aa3M54oWPkrrSxFymBbmGVeK9Xjxc8aMR5bIWF96nZY6VYgRbIvOD8zPhZbXbsg
Message-ID: <CAC_iWjKjftATtg6vR6iPxL+sxPMx1Op33rK3qwG+AfjSkG3vrQ@mail.gmail.com>
Subject: Re: [PATCH 01/22] lib: crc32: Move the watchdog variants to their own
 file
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heinrich,

On Tue, 22 Dec 2026 at 09:10, Heinrich Schuchardt
<heinrich.schuchardt@canonical.com> wrote:
>
> On 12/19/26 10:40, Ilias Apalodimas wrote:
> > We are trying to move the EFI runtime code as a standalone .o.
> > That code calls crc32() and we will need to recompile a local version
> > of it. Instead of duplicating this function, let's move the unrelated
> > functions in a separate file that we use from U-Boot.
> >
> > Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> > ---
> >   lib/Makefile   |  2 +-
> >   lib/crc32.c    | 46 +----------------------------------------
> >   lib/crc32_wd.c | 55 ++++++++++++++++++++++++++++++++++++++++++++++++++
> >   tools/Makefile |  1 +
> >   4 files changed, 58 insertions(+), 46 deletions(-)
> >   create mode 100644 lib/crc32_wd.c
> >
> > diff --git a/lib/Makefile b/lib/Makefile
> > index 925cb6198071..71b2e1ad98f4 100644
> > --- a/lib/Makefile
> > +++ b/lib/Makefile
> > @@ -120,7 +120,7 @@ obj-y += display_options.o
> >   CFLAGS_display_options.o := $(if $(BUILD_TAG),-DBUILD_TAG='"$(BUILD_TAG)"')
> >   obj-$(CONFIG_BCH) += bch.o
> >   obj-$(CONFIG_MMC_SPI) += crc7.o
> > -obj-$(CONFIG_$(PHASE_)CRC32) += crc32.o
> > +obj-$(CONFIG_$(PHASE_)CRC32) += crc32.o crc32_wd.o
> >   obj-$(CONFIG_CRC32C) += crc32c.o
> >   obj-y += ctype.o
> >   obj-y += div64.o
> > diff --git a/lib/crc32.c b/lib/crc32.c
> > index f36f1763064f..1d3d7d9c277a 100644
> > --- a/lib/crc32.c
> > +++ b/lib/crc32.c
> > @@ -8,17 +8,11 @@
> >    * For conditions of distribution and use, see copyright notice in zlib.h
> >    */
> >
> > -#ifdef USE_HOSTCC
> > -#include <arpa/inet.h>
> > -#else
> > +#ifndef USE_HOSTCC
> >   #include <efi_loader.h>
> >   #endif
> >   #include <compiler.h>
> >   #include <u-boot/crc.h>
> > -
> > -#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
> > -#include <watchdog.h>
> > -#endif
> >   #include "u-boot/zlib.h"
> >
> >   #ifdef USE_HOSTCC
> > @@ -233,41 +227,3 @@ uint32_t __efi_runtime crc32(uint32_t crc, const Bytef *p, uInt len)
> >   {
> >        return crc32_no_comp(crc ^ 0xffffffffL, p, len) ^ 0xffffffffL;
> >   }
> > -
> > -/*
> > - * Calculate the crc32 checksum triggering the watchdog every 'chunk_sz' bytes
> > - * of input.
> > - */
> > -uint32_t crc32_wd(uint32_t crc, const unsigned char *buf, uInt len,
> > -               uInt chunk_sz)
> > -{
> > -#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
> > -     const unsigned char *end, *curr;
> > -     int chunk;
> > -
> > -     curr = buf;
> > -     end = buf + len;
> > -     while (curr < end) {
> > -             chunk = end - curr;
> > -             if (chunk > chunk_sz)
> > -                     chunk = chunk_sz;
> > -             crc = crc32(crc, curr, chunk);
> > -             curr += chunk;
> > -             schedule();
> > -     }
> > -#else
> > -     crc = crc32(crc, buf, len);
> > -#endif
> > -
> > -     return crc;
> > -}
> > -
> > -void crc32_wd_buf(const unsigned char *input, unsigned int ilen,
> > -             unsigned char *output, unsigned int chunk_sz)
> > -{
> > -     uint32_t crc;
> > -
> > -     crc = crc32_wd(0, input, ilen, chunk_sz);
> > -     crc = htonl(crc);
> > -     memcpy(output, &crc, sizeof(crc));
> > -}
> > diff --git a/lib/crc32_wd.c b/lib/crc32_wd.c
> > new file mode 100644
> > index 000000000000..11b036d1a538
> > --- /dev/null
> > +++ b/lib/crc32_wd.c
> > @@ -0,0 +1,55 @@
> > +// SPDX-License-Identifier: GPL-2.0+
> > +/*
> > + * CRC32 with watchdog resets, for long buffers
> > + *
> > + * Split out of lib/crc32.c, so that file only holds the CRC32 computation.
> > + */
> > +
> > +#ifdef USE_HOSTCC
> > +#include <arpa/inet.h>
> > +#endif
> > +#include <compiler.h>
> > +#include <u-boot/crc.h>
> > +#include "u-boot/zlib.h"
> > +
> > +#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
> > +#include <watchdog.h>
> > +#endif
> > +
> > +/*
> > + * Calculate the crc32 checksum triggering the watchdog every 'chunk_sz' bytes
> > + * of input.
> > + */
> > +uint32_t crc32_wd(uint32_t crc, const unsigned char *buf, uInt len,
> > +               uInt chunk_sz)
> > +{
> > +#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
>
> Looking at what schedule() does this #if looks wrong.
>
> CONFIG_$(PHASE_)UTHREAD and CONFIG_$(PHASE_)CYCLIC also require scheduling.

WATCHDOG selects cyclic, so we are ok that. The UTHREAD is a gap, but
it's a pre-existing one. I'd prefer merging this with the current
problems and send a patch to fix those right after.
>
> Why are other check-summing functions not calling schedule() (e.g.
> sha384_csum_wd)?

I am not I am following.  sha384_csum_wd() does call schedule() if
CONFIG_WATCHDOG is enabled.

Thanks
/Ilias

>
> Best regards
>
> Heinrich
>
> > +     const unsigned char *end, *curr;
> > +     int chunk;
> > +
> > +     curr = buf;
> > +     end = buf + len;
> > +     while (curr < end) {
> > +             chunk = end - curr;
> > +             if (chunk > chunk_sz)
> > +                     chunk = chunk_sz;
> > +             crc = crc32(crc, curr, chunk);
> > +             curr += chunk;
> > +             schedule();
> > +     }
> > +#else
> > +     crc = crc32(crc, buf, len);
> > +#endif
> > +
> > +     return crc;
> > +}
> > +
> > +void crc32_wd_buf(const unsigned char *input, unsigned int ilen,
> > +             unsigned char *output, unsigned int chunk_sz)
> > +{
> > +     uint32_t crc;
> > +
> > +     crc = crc32_wd(0, input, ilen, chunk_sz);
> > +     crc = htonl(crc);
> > +     memcpy(output, &crc, sizeof(crc));
> > +}
> > diff --git a/tools/Makefile b/tools/Makefile
> > index a23e8af12ca6..9553bde3183e 100644
> > --- a/tools/Makefile
> > +++ b/tools/Makefile
> > @@ -119,6 +119,7 @@ dumpimage-mkimage-objs := aisimage.o \
> >                       generated/boot/fdt_region.o \
> >                       generated/boot/bootm.o \
> >                       generated/lib/crc32.o \
> > +                     generated/lib/crc32_wd.o \
> >                       default_image.o \
> >                       generated/lib/fdtdec_common.o \
> >                       generated/lib/fdtdec.o \
>
