Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D64606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p265iIyA;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hSdeHvJZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 070F640C32;
	Tue, 15 Dec 2026 14:51:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M0HtiSMbh2Xi; Tue, 15 Dec 2026 14:51:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F04B340C2A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797346276;
	b=AAYAhLJZJZRSV7Sq5Ywd2uuzw3Lpk90W88CIaXOHKQmLGMRhr0ClLAfRPx2xrlsBawj8
	 a18JTMq5Z4bp6XIzM+PWdlkxuZ2ed1+mT+VBAd/7W8jqwe70nJP1qKCckwIdlhBPSfec4
	 1/G+EP/Qn5a2N7Y6H1nz+f05Q1xJFQUZ5Q56ltH3Dp27TCvOvGcBmHYH12fVYyf2MUtiF
	 93xnUSsfqAC63kB4RDLNsPzLrshcrXZ5qTOcvVDZr6f4jYBIvaNHJ3v1UC9x3WyvX56v+
	 NlbMxZWICtq7mKv4n22UVmhE6A9j7kmnkZM5XXczEexype5pyBpHddIlsbrp8yDqp0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797346276;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7KwcaUDoEU6aLFPAdseddtlT8o5zAjbu3Y31DdxDAW8=;
	b=B6F3MszfcCNbv1FmPXn/CiQQxiQWPmYLkgdg2C3Vjy87/3NCHC2HIoH2Azwj2UeIfeNg
	 wsk3XT2u2nzPoaIIH3uqPL1e1BQxY30UeeiFXM6xOurvFjmo/kAhnp84xT9w7XW6Zanm8
	 cd/6RDFH94ieuDvKYvqd3g4tt4i2xuwDpf7kwclQXeh397V/W9YcC+09+qlLiwt6j3fTL
	 Wgk+PraoCd7DH4alRV+7xhDd6WqLxLLTJt8rW5e+khAnOrCVI2Gv7svnKrvKTm+yfv0Xd
	 fylz7IVR5Jv78AUrUz+XedQf4xrppsq75lnMh4lotjn4F6IvnHBahkF+6CNcYtgqM5w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hSdeHvJZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797346276;
	bh=7KwcaUDoEU6aLFPAdseddtlT8o5zAjbu3Y31DdxDAW8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p265iIyAQESVKRmZCiJt5va7jEDvdQXfI7S8aHGD1maj3j6TE9nW/XqmeRCBYUFza
	 uw7OOFS+oTZ2CTWSw5al1yyC1DOrcvrY5oY8rk2G3X0YHynAFz6FLkIeI85qAV+z7R
	 Br166eHnlGqJ7sncYt536HZ1UmR/X6p8O0FkOmfXTWYf7OhrU8Lt5lc3oy9ZafvelA
	 BTKqM6APxVN/5CIE2DOWy47a+WDvPRN4/q5TSMw0rPzibyAr+EsxKddeH5HhMBff1Z
	 0Swyk+YeDRew0geR3OPR+5VJjYRIOkASumP4uxrhQu5o7nZVUNZ4VLVq3zFc7oNGrQ
	 TXtipGIXn0J+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F04B340C2A;
	Tue, 15 Dec 2026 14:51:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B1128D7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:51:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 96F8D40C2A
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:51:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gl3oTUqL75yI for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:51:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4FFA140B8C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12b; helo=mail-yx1-xb12b.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=hSdeHvJZ
Received: from mail-yx1-xb12b.google.com (mail-yx1-xb12b.google.com
 [IPv6:2607:f8b0:4864:20::b12b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4FFA140B8C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:51:11 +0000 (UTC)
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-67db8985419so894195d50.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797346270; x=1797951070;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7KwcaUDoEU6aLFPAdseddtlT8o5zAjbu3Y31DdxDAW8=;
 b=hSdeHvJZKrkW9lnTkahljPsIQ2iMjDhRnTM5XNPlsUKFkh7Fw/lnVuYFB2EtHLMFOj
 FaRggIgnnnqDjiohWF05K1UBEaccu3CuO42rHkUBC8j0WAcqMdkcgaVmq31beHwzDE7r
 jQJtKPhTz2WHYRQNcHWyNQwWG38l3GjNv7a57C3QfsfqB+pCHmmz7K+fgytLwOGScfwT
 1bV3uW1yY4QMr5ybHz370EAo222luU1vMOQit1mLpQZ5ptl7I6g69jEEl7sG662r3UWA
 134NvoaNzysNaRFnp5gWartBS0Hzq9bUVdpTuXM/DaxCi8c9lo7Rx0kl8wLrpk+eJ7OC
 Reeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346270; x=1797951070;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7KwcaUDoEU6aLFPAdseddtlT8o5zAjbu3Y31DdxDAW8=;
 b=WVmjnd1rVgve0ncdO/SlE0mOyrIdwt8vlY9fv25nOT7Fp31xKmZcmzGa8thSqKoLXu
 vAK/0LQlmD2pb9kz5oYbtoJr/ZRvu5snnahjwy7DYDihwZiwGKejsPU3tI4/XR0WCJzE
 mJL2dPjc3y8d5sa5wkeR3CYJoOFN4GI6ofOchPygGveneU4MSBFtE/kLdec4J83Mibhh
 nKjeadv630hJXIzw85NUaA0rH8Rf1R/POKsPZmLPmIx3SzxXk7mwHZ5FbGK2DZ4+1Llx
 JVJNuiNcltsjcjrqrQkAIQlt8raS9JlL0v+fKorEtC4l3ycJq/r8SWMfDjW4CFGWDNqE
 f2jA==
X-Gm-Message-State: AB4q+uGGiAaMJFHfffbZLiEo1udavGw19F5+cOoT7UvtlbJcNcpv8BHU
 httAgq8olR1qchA1T1v+PonMnBFamjntXaquxYYluSuIdCq75Y/hOIgxRBZLQzx3CwCDsfKmPmF
 vtGs9asLeAq4Xu1Av5Wlxt2Ls8x7zy81YxTG1XIeqEA==
X-Gm-Gg: AZFdTZdTQCbWairvymKN/dQeDL6lC6iAayi4hZBQ6Opd6HnQYt6j8SCFlNfbW3AJluI
 FpIgr8BWGtZ+KGR/tGiB5pDz3JaUY0jZdHKoAaFjddUhD4VtJs+8JxsSLRpDG6xABYCXg8tEG1/
 GlA0jLx2oYg3uVL7dNfwz9lYDO4xMzoTLs6pZHEYRXC8RhR6aWcZiYTwev/koOdlJUYKTSurXLL
 MEYKV/rEqTnHyQd1vHqWcwAvJAZiiUworYCk4eg6/Yc0PJUf/j30FHiMvnD1uOLrDY3fq2jrZUD
 aQPyzhIL7zFY3qopg36NzdAIXbk+P9yF2pl0GPnQGcL/WxIVUXKfvsrBqOQUxE7iDrnw/LyMTDT
 UQySyDIuD0IlUOaxtIfOjKIDAMKFWDrhwNmlVlsafMi2HUpU0qThrY9qj157eWUlbqYmPURUgSu
 dX6mpSgowSH9Bc4Dr7wQk2hyxZc5j3M54POTIZLloZAkatRlBZlbX51UAVGYktKLeXut8SsiNDG
 EqAh+Lyppy1Y+ie20dkKSCbpnJ0WRLIttfOseh+UKhSGPq+RGjBb+TGhXqUghTo+yXoAOcMxF2I
 PQAsdYJZ197PV5De9fJaqIT+9ICoXAbJDL9Msdxei4a24J9N20ceMQjQmsoE7B22pWp0M2Af+9v
 eCZgAPkodJ4BtbSQhAX3YAs0bUElVplz/GNf26RqmhUAmIzvN6Z5MXB5yhqGX2z/EJvkhrY4rIx
 vuUkcyBNCdbc56T8T7lRpPwwmDEKrxJM36Ww+N5oqOnQR5sEgIj5qNN8xUIjh7ll48bXy9wYpdQ
 KJ14No1Qd2tWB9dAg==
X-Received: by 2002:a05:690e:4146:b0:67c:2752:e528 with SMTP id
 956f58d0204a3-68093cc0239mr815091d50.63.1797346270116; Tue, 15 Dec 2026
 06:51:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-lld-overlay-v1-1-ca4541b74ea4@maskray.me>
In-Reply-To: <20261208-lld-overlay-v1-1-ca4541b74ea4@maskray.me>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Tue, 15 Dec 2026 16:50:32 +0200
X-Gm-Features: Aa3M54qfGP7RLNuZcre5Fj1Sbi1Tg04xzWvdE2zQyJzxfq1gM4chJ1wKbibYLPY
Message-ID: <CAC_iWj+9fpAA3y0BSBwchDJrxpvHDYuhP-hYpsOQgyv8bNtaTw@mail.gmail.com>
Subject: Re: [PATCH] arm64: Use an OVERLAY command for .rela.dyn and .bss
To: Fangrui Song <i@maskray.me>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Peter Smith <peter.smith@arm.com>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fangrui,


On Tue, 8 Dec 2026 at 20:22, Fangrui Song <i@maskray.me> wrote:
>
> .bss shares memory with .rela.dyn. The script expresses this with the
> (OVERLAY) section type, which makes .bss non-allocatable. GNU ld still
> assigns it the address ADDR(.rela.dyn), but ld.lld gives non-allocatable
> sections address 0, so __bss_start is 0 and U-Boot linked with ld.lld
> does not boot.

Ok, I am not sure this isn't going to be a problem. The U-Boot binary
is indeed unchanged, but the .elf isn't.
the sections in the new/old elf are now different
Old
[11] .bss              PROGBITS        00000000001712e0 1a5720 019560
00   W  0   0 32
vs new
[11] .bss              NOBITS          0000000000171040 1a6040 019500
00  WA  0   0 64

but I dot see code in U-Boot relying on NO_BITS.
e.g load_elf64_image_shdr() clears the memory for NOBITS. This looks
like it will overwrite the reloc entries now, but I am not an expert
on how imx8 boots or uses these functions.

Thanks
/Ilias

>
> Describe the sharing with an OVERLAY command instead. Both sections
> stay allocatable and start at the same address. Define _end inside
> .rela.dyn, since . after the OVERLAY is past the larger of the two.
>
> With GNU ld, u-boot.bin for qemu_arm64 is unchanged, with and without
> CONFIG_MMU_PGPROT. With ld.lld, qemu_arm64 now boots.

That OVERLAY exists in more architectures. I am fine just fixing arm64
for now, but shouldn't we also fix SPL in
./arch/arm/cpu/armv8/u-boot-spl.lds?

>
> LLM-aided
>
> Signed-off-by: Fangrui Song <i@maskray.me>
> ---
> The ld.lld behavior was discussed at
> https://github.com/llvm/llvm-project/issues/202266
>
> ld.lld supports symbol assignments in OVERLAY output sections since
> LLVM 23 [1]. With LLVM 23, a board whose .bss is larger than .rela.dyn
> also needs --hash-style=gnu, because ld.lld may place the orphan .hash
> inside the OVERLAY; LLVM 24 fixes that [2]. An older ld.lld now fails
> at link time instead of producing an image that does not boot.
>
> [1] https://github.com/llvm/llvm-project/pull/203524
> [2] https://github.com/llvm/llvm-project/pull/250072
> ---
>  arch/arm/cpu/armv8/u-boot.lds | 37 +++++++++++++++++++++----------------
>  1 file changed, 21 insertions(+), 16 deletions(-)
>
> diff --git a/arch/arm/cpu/armv8/u-boot.lds b/arch/arm/cpu/armv8/u-boot.lds
> index 231ab28b..bc6e93f4 100644
> --- a/arch/arm/cpu/armv8/u-boot.lds
> +++ b/arch/arm/cpu/armv8/u-boot.lds
> @@ -142,27 +142,32 @@ SECTIONS
>         . = ALIGN(8);
>         __image_copy_end = .;
>
> -       .rela.dyn ALIGN(8) : {
> -               __rel_dyn_start = .;
> -               *(.rela*)
> -               __rel_dyn_end = .;
> -               . = ALIGN(8);
> -       }
> -
> -       _end = .;
> -
>         /*
> +        * These sections occupy the same memory, but their lifetimes do
> +        * not overlap: U-Boot initializes .bss only after applying dynamic
> +        * relocations and therefore after it doesn't need .rela.dyn any more.
> +        *
>          * arch/arm/lib/crt0_64.S assumes __bss_start - __bss_end % 8 == 0
>          */
> -       .bss ADDR(.rela.dyn) (OVERLAY) : {
> -               __bss_start = .;
> -               *(.bss*)
> -               . = ALIGN(8);
> -               __bss_end = .;
> +       OVERLAY ALIGN(8) : {
> +               .rela.dyn {
> +                       __rel_dyn_start = .;
> +                       *(.rela*)
> +                       __rel_dyn_end = .;
> +                       . = ALIGN(8);
> +                       /* _end is the image end, which excludes .bss */
> +                       _end = .;
> +               }
> +               .bss {
> +                       __bss_start = .;
> +                       *(.bss*)
> +                       . = ALIGN(8);
> +                       __bss_end = .;
>  #ifdef CONFIG_MMU_PGPROT
> -               . = ALIGN(CONSTANT(COMMONPAGESIZE));
> +                       . = ALIGN(CONSTANT(COMMONPAGESIZE));
>  #endif
> -               __end_data = .;
> +                       __end_data = .;
> +               }
>         }
>
>         /DISCARD/ : { *(.dynsym) }
>
> ---
> base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
> change-id: 20261208-lld-overlay-2d42b20ba102
>
> Best regards,
> --
> Fangrui Song <i@maskray.me>
>
