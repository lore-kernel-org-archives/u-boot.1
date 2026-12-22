Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A44606A333
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 07:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=h85Zh2v8;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=jLjzqVPN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A8D97402FB;
	Tue, 22 Dec 2026 07:43:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l13JVbP_jAFe; Tue, 22 Dec 2026 07:43:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EB26C403EB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797925396;
	b=ZxwjVJPxomRNvek8o6lkaNqtDtDoyjmW/Fv6uN1y2lDlCNo5f6n+740lSsdK2DT/0EHy
	 +eLIKb0XCs7NTXBQ1bck0ncvHvf3XzBRGrVKLCIXFyQBWXK1Sj50czYMDHU4qAgvvQdrk
	 A5pjfeaeOAKyh7XGMP3lshHYByRiKj4ijyrOrIyWrk9JDTjqgU01CFJmr+Ock60qk75ez
	 CYYx84v/Xj14uGNJDC0IAxRNnQy4roOPcnz0+SSzJEWDoMzkvAraN0PvmuBDKMfCg+H2l
	 5pSFLX6fSwDGjHQbw72kcxcFxNzjVO0TES0eXASmKx0LRMZlQFQumJJxTHnIE+q6k9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797925396;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=UBQdvW3Y54pBGZ3oFTxO4lrmPWDjnoEbMvviWpt40js=;
	b=NeaojDIN2uiisExjte6A9zEwObFN5WgbZwoQ04VXLz/8XLz2VVTKYIEOF/biOcJNzwPm
	 07k5eNwa5oI/LvjSWGGxyVezCW6uL9fgCX10ALRdCifuBBFJPsM62kCNrA9spTfLuQaIr
	 RyAYCxBPhizJvVwXaoVAaow2b2BvwJEUUbqe9nuBvnIjGoblYilhEm85kxjQC8Hcb/dcv
	 B1gN/SDhGisHukrTX4kbZDG7A79lTQMrGuwAnyp4w08POFntOB0VcpTr///LHVLafhHA3
	 +L1Hw3wrTzlomRi22ZcR6Q8kHwK5RbCDaDRF5aM88evsR4WFtp6Puch88chE/mvKZXQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797925396;
	bh=UBQdvW3Y54pBGZ3oFTxO4lrmPWDjnoEbMvviWpt40js=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h85Zh2v8GZEUzuGbVn/51oIMHdkIvI02NYzTDD0K1h3ZBB3oOcPV78fjsqK6TA5n+
	 VRkCI6816QQiW4gdFHkua1Uvgn4f/b7aInG/LqtH0jTa+Aw6YVKqmgWo0woB4luDqd
	 56F3bVfHNcBeh2piXFP9RW3TjPxoLZkujQBCs/QcupuWbrZ99dotUg1FdQeyhzei1N
	 ASD1F7CdNZjAm57tN4KogNrr5MraaTJNk2ts9iqqWjycsnfTYlLqunlbOPBMbfwoe1
	 2IHI7ahMogp5hOFlqKTCopXQlwUMASbjUiLxw/WXkdau5U/3/O0UNnsWN2gnWGH4ca
	 t4JeUBR0VxGwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EB26C403EB;
	Tue, 22 Dec 2026 07:43:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A4D101A6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:43:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 964B1607C5
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:43:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lGSOtj1WiZv3 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 07:43:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0F88360727
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=jLjzqVPN
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0F88360727
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:43:12 +0000 (UTC)
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id B5B3140214
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797925390;
 bh=UBQdvW3Y54pBGZ3oFTxO4lrmPWDjnoEbMvviWpt40js=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=jLjzqVPNNaLQr9uuN6QGZHc+lxpNce0urKE9LleaU5sPRM4J0Dz9GC6wO9SOqm7e0
 OX/sCKULZDqkK8d2EsL+gE2/G0sDS7/fwvuVOsECpTJYcKKw9/XTOVipbUaVtpULe5
 NverCjS3kXEglaIpMXqUBUxwAAsU1CGyMkaP4GYY7F659YTFs2FVtoBh2W+8euy7Rj
 ctGdKtvX7ox+n7OoOtuLcaFEvvcMMoWriSPnWJHq8+c/0SKSjCc+s8vGLKChV2CFvp
 myLuDztFO8JZC2wUws3kWyc3w1GTjkp9HlspZao5/OjRcZWcrKWOq6mqvc0ifLjqaa
 ThB3RQ9Ylz4yphFN8VoncssoWs/vNJ9dJAmoozQFIdwum5xAPKfta4TZ5JUjJNdkE1
 mYJ+G54vl7PiP9ixK0AEbpAxbNw+PgnzN/TL+B68yBvlCLt63kOBcge7bUgaHaro/N
 U34BZJkT6D3eIM9ayoGJtd/xlAvdmsjg6kp92zxqoD8ZOzEiO0LEXSvb6c/q6t3ect
 F5to/jd+EPnYbwu9L9AHZk1sXTI9rrePCswly5yZGQr4VPpMt7d6sza4VjnpHyQsii
 qm34XJn1YFvLhyrFAg26j4nfNq3pb7ZIPzLCQjd59EC2dWh68G+RKApZgSzAg8FePB
 TIVRELRyXoMRZZeiwCAEGKZ8=
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4a17741243eso3076035e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 23:43:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797925390; x=1798530190;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UBQdvW3Y54pBGZ3oFTxO4lrmPWDjnoEbMvviWpt40js=;
 b=WmoxWDXee/jT5T8VOpu57jYbZb8Nzf7yyCaX77obSnCTxy47b9SZu5WZM9Z7rGUpZI
 UXH4fRZB0SlrlD7e7mmllmYfoZtm+rtsPxfJGIu9ZqUSl2RchLtHohLy+p6LPMWDK1iC
 2HQwtGo+jLLrvDWZO3GEVMn3jCW1MTXCMzAxL4ENf71bHxqrH/hGJqoZ3YF6OK4/eIwI
 aJkG8o8BwdhdubEF7QoisCfrzTWe46CTAOl8GBnVMijBHiomWY8ZZDe/w8Ci1FxdxV/8
 i0xfb4W155c3NPpFVtfR8AYNfr3I+y/JUqOHXHTnDIrBN5OvC4585t/svk+5PrnOe3L1
 XtDg==
X-Gm-Message-State: AB4q+uHaf1p+/vKiAu2fS1xOPYAvfjaOMBcpZrXVtnypgVQGLh1gS0Q5
 bns7Kb04wyjbffpuh4mf/Hqpo5ShrZK2pamZ7JN31H+WshqhdkMORSSh3KoCR+o7pHnF79FO+//
 sCIHzz4RT9e818VhXTfFtxKL7rKserofE5vjnbRq7FAy4/LD5fiGBbW8FuVeNL+hYZ/NcXF798b
 LtoUK7rEqfpg==
X-Gm-Gg: AZFdTZdANRMzOLpV6MUCwnILImc3rO8/Yzmc4oJIhXOBFfsvQDTL5UePausaLBNqosp
 rpkOJMNNzEP7d1Zjsv0DvvQx5Bi0ENZ3FGJWt2uv3hzRTsqKoFyeSSRnJv01j2o2PEXmVK0zw9v
 D1RRt5rwHMHKhkXPphwfwDH0VpxI6DH4+dq1M3d8E4pK0tRGa/mIFY74KxqGssohqTRuIwKnymC
 eRvGpJOSWgXEndab4EbN/R62v6+TtZL5P4OHVXuDRMql8af9cyW+yOHfVA0ktKJcNAzsnVLadGi
 fcugNbjKYUxPpkqOagLc0Qq0iZvm4ed4NZyr7O6OQPQOqkmZa7p3qPjCcisuPBzLredyWuKLxHZ
 xAM+4AxbLS9owoK4sc8vJxk7Twpl7U5PJY/4fUFl58ZJMtomz9iUxPjj5L2xqLGoOXLsluPSj80
 S+6PeAk6IfIoCNaMmDFeD8f2EesbEfeSa11SBmitJEGZxkvR/uX04ckPhORBwLzaGRh5DcePZtO
 3VIUIYanAA=
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id
 5b1f17b1804b1-4bdd20f7cf6mr11038675e9.4.1797925390382; 
 Mon, 21 Dec 2026 23:43:10 -0800 (PST)
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id
 5b1f17b1804b1-4bdd20f7cf6mr11038395e9.4.1797925389874; 
 Mon, 21 Dec 2026 23:43:09 -0800 (PST)
Received: from ?IPV6:2a02:908:1242:30e0:3cb6:5b8b:4027:b62f?
 ([2a02:908:1242:30e0:3cb6:5b8b:4027:b62f])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm1691572f8f.7.2026.12.21.23.43.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 23:43:09 -0800 (PST)
Message-ID: <ee8edafa-268f-4ecd-bd79-ba55438e2055@canonical.com>
Date: Tue, 22 Dec 2026 08:43:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 19/22] efi_loader: Move the RISC-V SBI implementation of
 ResetSystem()
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
 <20261219094219.1582403-20-ilias.apalodimas@linaro.org>
Content-Language: en-US
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20261219094219.1582403-20-ilias.apalodimas@linaro.org>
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

On 12/19/26 10:41, Ilias Apalodimas wrote:
> Continue moving runtime services to their own self contained .o.
> 
> Move efi_reset_system() for the SBI system reset extension from
> lib/efi_driver to lib/efi_loader/runtime.
> 
> Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>


Reviewed-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>

> ---
>   lib/efi_driver/Makefile                                  | 1 -
>   lib/efi_loader/runtime/Makefile                          | 1 +
>   lib/{efi_driver => efi_loader/runtime}/efi_reset_riscv.c | 8 ++++----
>   3 files changed, 5 insertions(+), 5 deletions(-)
>   rename lib/{efi_driver => efi_loader/runtime}/efi_reset_riscv.c (79%)
> 
> diff --git a/lib/efi_driver/Makefile b/lib/efi_driver/Makefile
> index 0da20fe91d36..f2b6c05cc240 100644
> --- a/lib/efi_driver/Makefile
> +++ b/lib/efi_driver/Makefile
> @@ -9,4 +9,3 @@ obj-y += efi_uclass.o
>   ifeq ($(CONFIG_PARTITIONS),y)
>   obj-y += efi_block_device.o
>   endif
> -obj-$(CONFIG_SYSRESET_SBI) += efi_reset_riscv.o
> diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
> index 2551d5d10ed8..7c7395233f7b 100644
> --- a/lib/efi_loader/runtime/Makefile
> +++ b/lib/efi_loader/runtime/Makefile
> @@ -24,6 +24,7 @@ ifeq ($(CONFIG_FSL_LAYERSCAPE)_$(CONFIG_PSCI_RESET),y_)
>   rt-y += efi_reset_layerscape.o fsl-layerscape-reset_cpu.o
>   endif
>   rt-$(CONFIG_SYSRESET_X86) += efi_reset_x86.o
> +rt-$(CONFIG_SYSRESET_SBI) += efi_reset_riscv.o
>   
>   # Sources U-Boot proper builds as well, built a second time for the runtime
>   rt-y += lib-crc32.o
> diff --git a/lib/efi_driver/efi_reset_riscv.c b/lib/efi_loader/runtime/efi_reset_riscv.c
> similarity index 79%
> rename from lib/efi_driver/efi_reset_riscv.c
> rename to lib/efi_loader/runtime/efi_reset_riscv.c
> index 89b23522e95b..d5ed17177327 100644
> --- a/lib/efi_driver/efi_reset_riscv.c
> +++ b/lib/efi_loader/runtime/efi_reset_riscv.c
> @@ -3,10 +3,10 @@
>   #include <efi_loader.h>
>   #include <asm/sbi.h>
>   
> -void __efi_runtime EFIAPI efi_reset_system(enum efi_reset_type reset_type,
> -					   efi_status_t reset_status,
> -					   unsigned long data_size,
> -					   void *reset_data)
> +void EFIAPI efi_reset_system(enum efi_reset_type reset_type,
> +			     efi_status_t reset_status,
> +			     unsigned long data_size,
> +			     void *reset_data)
>   {
>   	register unsigned long eid asm("a7") = SBI_EXT_SRST;
>   	register unsigned long fid asm("a6") = SBI_EXT_SRST_RESET;

