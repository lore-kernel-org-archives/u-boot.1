Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3500606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 07:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uBYJ4YWV;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RrgrHIDT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7009C80BED;
	Tue, 22 Dec 2026 07:10:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BwQl-ftNQDH0; Tue, 22 Dec 2026 07:10:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 78B7780C3D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797923438;
	b=n4vU+hMOOje8SeFh/J9/DU5VSBIBnjAWI1uET+P6EvJNESYPzWYtFQnQHRi+fFUD5iUH
	 RqwNWgy58RHF0wYCekMJ0+gX8tSiRqW6uEkGPXoAdY3HFZ4qpX61FS+mPrhyzibDOA/Es
	 /pqw8cAmuBJTjpfYyr7w/kvVTbXZsIeRjPzLvh7HnIl7MJRkfJb7YshSP7aA1YvLS5ApM
	 101B0HgjZhe8fvPbgcmfn7MOW4CXdj50OsuMnwxWU4PxyVJkPADqSoH5+N0EQbDofAPjN
	 bI/TQuxTtklPTcFPkW9tTs3Dp1MJ7ZxHmxXFwcs/Epn3ogIJkyZr8dAByHrUMZyQ4DQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797923438;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wtA0ZMeU9wNSiUjSMBRdLp/4S5IPUOCQbZsk8h63IrY=;
	b=EUF+TJJa4yQ6slcvJa0ZmXVeHsC5vrGeUL5J2zchoNq9azGkFaKqijxQd0ospbDBhEqd
	 Y/MIbmFzjINYXaApeUJ/TULGH/9mBbTtEqXySXuQFWBKJu4LyelGxp2J+qQATBT9Igzn6
	 dXdIGjpDGDBq3qXHXr3bAwVgaTeaipssYtOfeCCcGaToXJBU/pP52xGucAJ2cCe9/cwOd
	 b0eXCFyoGgV/0iaRSGkEbGOKR8ayJ2VLjYw5VEIRRwOu8n3MxhW/RqO1WmKDcuT1bQ2kg
	 QTaPVkP0TLiu4p3v4dyiYZ5mWy/ZvyM5QQgvasdQ5h6OoUsmPeRO1IogSEfLOZ9JV9Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797923438;
	bh=wtA0ZMeU9wNSiUjSMBRdLp/4S5IPUOCQbZsk8h63IrY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uBYJ4YWV3Z6xL61eUi6en+MuA5QiJqyBGiqSAMpXjZX5cpIfhmPY7h4Tb2W0L8VsM
	 IDY75ypYH0NnaY3seNZMpsW4ZuUHdIhu84IeYisGqvAKod/nFLdCvrdOn9Ls3g6IpF
	 tW+KBeIITpaZtmkfkkodKdBpbbpNlGtN++TTCw7ZzuCCp/DbAZXqcTzdmh21AI8wsD
	 JXaoWK1ttEm7RUeLmg81UEhDFoiN9MOfD8uABpf19dlnoWYfxQRZDpBP20l3kHyXu3
	 yW4H3jhwzdJxSGGbT9IiHB/f1i9GV/9Kb8KkAXyPA4phni99k2L6T9CO7+PVM1mCt+
	 WPQKh1IvNtD/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 78B7780C3D;
	Tue, 22 Dec 2026 07:10:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7ED7C6C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:10:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 612354062D
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:10:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l7FNNosjUIHF for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 07:10:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D111940497
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=RrgrHIDT
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D111940497
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:10:34 +0000 (UTC)
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 84DDB40377
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:10:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797923432;
 bh=wtA0ZMeU9wNSiUjSMBRdLp/4S5IPUOCQbZsk8h63IrY=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=RrgrHIDTnl0tWkaLUqA3WqSPeWkIAifebuWQjR8YcjjRAhnkwljx/AxZh/Oqw4klo
 DiIrA3JIpojsaJTSFSoLdPTwDy1MTRMOuTzIkPX2074lLsB/aL1wZzJxfjMu3lacYb
 uE7ytsCNxdg8HfWY9aUcotANi0BFejbX6eA7n2XJM5xAXxs+qZd77CtshFUPIiKnXm
 Zep+zyWHQ1LjQQ9vIjA4JhclBNejsHKkA3AxleLKIFXkqg30TYV9GbmDrsBeHUhU+q
 OapLbX7mzrHokGAmTj5RFjLANiv0yqnQB8R6cHzOu6GMeR2I3VpyCafmvDrZ8dinhD
 00hH37CaBoxsVetS61E1FnNenXu1w9aw14SsrlTKnZzMxpM9eGU0n7STZks5jnYGay
 ucyzx5SLOuxCQpr0vwZplJsyYhsJzy00wOC3NigHRrNOkfhWZMKMcmgPxP9wPXd6j5
 Iz/yeV1/bFUkLVUsneBEfc90nq3n1vt2/Rr41pHSGMu6JootdVyuIebySSGrjvAGco
 e98qO5BgcCuRRZiagl5koAN77uGnMrwiHqfnv1N4q8UtangBvfzGcGIkBwNAoBUy5S
 UN6k1Heys1EQpmZssbuZzU6v9SCKREa/sJhDaQ5sytwcmN1Vl5z/WRNo3DWG7Upr9r
 GC0qX1gXFyT6Bpq14YdQleGw=
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4beee84c431so266022f8f.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 23:10:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797923432; x=1798528232;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wtA0ZMeU9wNSiUjSMBRdLp/4S5IPUOCQbZsk8h63IrY=;
 b=thIBKzJ/QS6LBUkHqBuxpsJ6Q4REMQH6JbfprIS729W+yESNq4j3VlRrK+vKx+a+I7
 bGdmmA/YnhSBy9y8Sz9xbmY+GtnTE5IgQOzxCuiP6kFci7+gbVj0Qes+1ygIm0RKdnAC
 vm3A1VdvOq9TcYUP1z1jycEWlylCEpRWczWsOcYGUID5Y7gxqWgjUs50OY+f92nfC5/d
 X9o+4lPAILvbhLeS50xQuQqrPqL0z/0+mXj6JZ60mc+Ajysd3zUiVzqO6D+cDo3HbD9R
 JUKdr9kznpJNOhgHzrJZ6Uh5QA4ufPOuB+XG8YTkG5rT3tFEpo/L9oTJfHOg7m4dZwMM
 79UA==
X-Gm-Message-State: AB4q+uEMjvVj52QHQwDnJR+l7APSIyOw3M7RDWjJfXJTUmAtxQ5ov8Bt
 d9Df+/XXAnR4hP6uQ6lWJOrdAv05YJwROz4pkkuYUYn+skdrBP+9tfG+NdGAU8HhwXwgXgUOsIg
 fZpSlEs9OmCkGAhy/81PJipOGhIkysOJ8tRmxyHX0IsA9FgUSPyfBPcrzrEJKYTacCMIq2yPu1A
 j/irF2YQL+Cxcx8pOgKg==
X-Gm-Gg: AZFdTZc8aVEHjOhvWtwPfkW+YHuZxnD0cUSeg/0lIfN3a555x/YarQFW36GoyQ4ejJY
 Ravqm2KtVo5tEImqyNbSU4qiJgxWiOF8X39DykrPV3mht/Ao6WNQ3CVP8Cgl0LqWu/Rw/0Jb9SI
 dMEyOv2oeE0BgTdQWoZNpP4CzcoM0Q1oLGYG8mzHLwM6U6tys07UNOCdLsB0xrIPV4mo1ehMKc9
 yxW/+XiiLglbu1E5zyRsOqeye2V3EOW7fdyPZCaxdaNKQ/nGpMkMylepspGO5eOlgcIx2dvGl8h
 Q+Xum2aGarfaIEGzLNbIKsrEH6ryqfuCivsz/rQET5yntJ/nF4MJUjT2pxBkrFe4gjs1WW8xQ5b
 1CEoyt28bTqz7sNZJlYxS9cnJPX7VYE5zkh1fNFm+HYPubVNklRWBrZKW+/8smzFnUnf6gMaUlL
 4KHrH0X6uAOcUWtMi+GJ4nCEZ0UJ7q90j0B0hCcRCVg/B2fzfiEcDa5F/W4zbo6X9ej/JigKyxE
 pxsFFaFanbo
X-Received: by 2002:a5d:5847:0:b0:4e7:4fad:79fe with SMTP id
 ffacd0b85a97d-4effb7ac370mr1890433f8f.1.1797923431920; 
 Mon, 21 Dec 2026 23:10:31 -0800 (PST)
X-Received: by 2002:a5d:5847:0:b0:4e7:4fad:79fe with SMTP id
 ffacd0b85a97d-4effb7ac370mr1890391f8f.1.1797923431498; 
 Mon, 21 Dec 2026 23:10:31 -0800 (PST)
Received: from ?IPV6:2a02:908:1242:30e0:3cb6:5b8b:4027:b62f?
 ([2a02:908:1242:30e0:3cb6:5b8b:4027:b62f])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0bcc1ee0bsm1402106f8f.4.2026.12.21.23.10.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 23:10:30 -0800 (PST)
Message-ID: <5e9315c5-6582-4e1d-bea6-b536766e7dbc@canonical.com>
Date: Tue, 22 Dec 2026 08:10:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/22] lib: crc32: Move the watchdog variants to their own
 file
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
 <20261219094219.1582403-2-ilias.apalodimas@linaro.org>
Content-Language: en-US
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20261219094219.1582403-2-ilias.apalodimas@linaro.org>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 10:40, Ilias Apalodimas wrote:
> We are trying to move the EFI runtime code as a standalone .o.
> That code calls crc32() and we will need to recompile a local version
> of it. Instead of duplicating this function, let's move the unrelated
> functions in a separate file that we use from U-Boot.
> 
> Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> ---
>   lib/Makefile   |  2 +-
>   lib/crc32.c    | 46 +----------------------------------------
>   lib/crc32_wd.c | 55 ++++++++++++++++++++++++++++++++++++++++++++++++++
>   tools/Makefile |  1 +
>   4 files changed, 58 insertions(+), 46 deletions(-)
>   create mode 100644 lib/crc32_wd.c
> 
> diff --git a/lib/Makefile b/lib/Makefile
> index 925cb6198071..71b2e1ad98f4 100644
> --- a/lib/Makefile
> +++ b/lib/Makefile
> @@ -120,7 +120,7 @@ obj-y += display_options.o
>   CFLAGS_display_options.o := $(if $(BUILD_TAG),-DBUILD_TAG='"$(BUILD_TAG)"')
>   obj-$(CONFIG_BCH) += bch.o
>   obj-$(CONFIG_MMC_SPI) += crc7.o
> -obj-$(CONFIG_$(PHASE_)CRC32) += crc32.o
> +obj-$(CONFIG_$(PHASE_)CRC32) += crc32.o crc32_wd.o
>   obj-$(CONFIG_CRC32C) += crc32c.o
>   obj-y += ctype.o
>   obj-y += div64.o
> diff --git a/lib/crc32.c b/lib/crc32.c
> index f36f1763064f..1d3d7d9c277a 100644
> --- a/lib/crc32.c
> +++ b/lib/crc32.c
> @@ -8,17 +8,11 @@
>    * For conditions of distribution and use, see copyright notice in zlib.h
>    */
>   
> -#ifdef USE_HOSTCC
> -#include <arpa/inet.h>
> -#else
> +#ifndef USE_HOSTCC
>   #include <efi_loader.h>
>   #endif
>   #include <compiler.h>
>   #include <u-boot/crc.h>
> -
> -#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
> -#include <watchdog.h>
> -#endif
>   #include "u-boot/zlib.h"
>   
>   #ifdef USE_HOSTCC
> @@ -233,41 +227,3 @@ uint32_t __efi_runtime crc32(uint32_t crc, const Bytef *p, uInt len)
>   {
>        return crc32_no_comp(crc ^ 0xffffffffL, p, len) ^ 0xffffffffL;
>   }
> -
> -/*
> - * Calculate the crc32 checksum triggering the watchdog every 'chunk_sz' bytes
> - * of input.
> - */
> -uint32_t crc32_wd(uint32_t crc, const unsigned char *buf, uInt len,
> -		  uInt chunk_sz)
> -{
> -#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
> -	const unsigned char *end, *curr;
> -	int chunk;
> -
> -	curr = buf;
> -	end = buf + len;
> -	while (curr < end) {
> -		chunk = end - curr;
> -		if (chunk > chunk_sz)
> -			chunk = chunk_sz;
> -		crc = crc32(crc, curr, chunk);
> -		curr += chunk;
> -		schedule();
> -	}
> -#else
> -	crc = crc32(crc, buf, len);
> -#endif
> -
> -	return crc;
> -}
> -
> -void crc32_wd_buf(const unsigned char *input, unsigned int ilen,
> -		unsigned char *output, unsigned int chunk_sz)
> -{
> -	uint32_t crc;
> -
> -	crc = crc32_wd(0, input, ilen, chunk_sz);
> -	crc = htonl(crc);
> -	memcpy(output, &crc, sizeof(crc));
> -}
> diff --git a/lib/crc32_wd.c b/lib/crc32_wd.c
> new file mode 100644
> index 000000000000..11b036d1a538
> --- /dev/null
> +++ b/lib/crc32_wd.c
> @@ -0,0 +1,55 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * CRC32 with watchdog resets, for long buffers
> + *
> + * Split out of lib/crc32.c, so that file only holds the CRC32 computation.
> + */
> +
> +#ifdef USE_HOSTCC
> +#include <arpa/inet.h>
> +#endif
> +#include <compiler.h>
> +#include <u-boot/crc.h>
> +#include "u-boot/zlib.h"
> +
> +#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
> +#include <watchdog.h>
> +#endif
> +
> +/*
> + * Calculate the crc32 checksum triggering the watchdog every 'chunk_sz' bytes
> + * of input.
> + */
> +uint32_t crc32_wd(uint32_t crc, const unsigned char *buf, uInt len,
> +		  uInt chunk_sz)
> +{
> +#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)

Looking at what schedule() does this #if looks wrong.

CONFIG_$(PHASE_)UTHREAD and CONFIG_$(PHASE_)CYCLIC also require scheduling.

Why are other check-summing functions not calling schedule() (e.g. 
sha384_csum_wd)?

Best regards

Heinrich

> +	const unsigned char *end, *curr;
> +	int chunk;
> +
> +	curr = buf;
> +	end = buf + len;
> +	while (curr < end) {
> +		chunk = end - curr;
> +		if (chunk > chunk_sz)
> +			chunk = chunk_sz;
> +		crc = crc32(crc, curr, chunk);
> +		curr += chunk;
> +		schedule();
> +	}
> +#else
> +	crc = crc32(crc, buf, len);
> +#endif
> +
> +	return crc;
> +}
> +
> +void crc32_wd_buf(const unsigned char *input, unsigned int ilen,
> +		unsigned char *output, unsigned int chunk_sz)
> +{
> +	uint32_t crc;
> +
> +	crc = crc32_wd(0, input, ilen, chunk_sz);
> +	crc = htonl(crc);
> +	memcpy(output, &crc, sizeof(crc));
> +}
> diff --git a/tools/Makefile b/tools/Makefile
> index a23e8af12ca6..9553bde3183e 100644
> --- a/tools/Makefile
> +++ b/tools/Makefile
> @@ -119,6 +119,7 @@ dumpimage-mkimage-objs := aisimage.o \
>   			generated/boot/fdt_region.o \
>   			generated/boot/bootm.o \
>   			generated/lib/crc32.o \
> +			generated/lib/crc32_wd.o \
>   			default_image.o \
>   			generated/lib/fdtdec_common.o \
>   			generated/lib/fdtdec.o \

