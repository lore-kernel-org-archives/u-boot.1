Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B32606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 07:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ldZpisLs;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=p0ah2I3O
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 14FE06063E;
	Tue, 22 Dec 2026 07:19:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UTrBrzLPZhvM; Tue, 22 Dec 2026 07:19:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0829B6078F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797923952;
	b=dCPzNBSq4lE3u99f/RjzTLC7uttwNB8rc9G7rH/u65icUMoqV9qpfejYMRyHUJLuv5wV
	 K7NQ0i25mfXr+7ChWHTpsIZYd8g+IEMwkAP9d26lroS2loOoKV1H1oyW78dzvbFo7XEAF
	 3W7xPqZ267XD2Vbcn5ZAEmqJPk010EwpJNVhVYXvCWMzwFt7egZnS5Ox0xfTd5dJySYnW
	 sz+FRyi3hw/cocjwEugSAMbnk3bmXrhyT1rfEkGsnIXRfZ+ZZ+/ga956Es+k0Lw2O85QO
	 EPBzFBSU1AFNtzedWjm/uOI8ct+gTJ84haLcrvXP6B0egeoWzLWTloMnTsQhuZFqWbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797923952;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NKb2m3xMzpz8WHV6XaqgsG2r/1enDaHPM4lDNKDStoI=;
	b=GS08af/aADqwGP6wCN+kxzznJQja5J7XcCprKU73dpWIMCK6ibFXGDpoKRHYmaVPTljL
	 LKgaP7fhtUStXuoCDPDR7zk9ubj/HQAwgPXjm8PRzftIpBQv9L/R6SrIN70izAgg74Jhl
	 G48ugVzG7Yh5SwJIs6m36sWStoiHvYmmRCDD9jif0eoyrYtoIYy+3zaDbbko1IGCfT7nc
	 BfjbMY+KdJotK6XOCohFvJ8MucusSSq/QjCrjmU2lzPxXI9u8n+wt5HoxJAn6XDr//Fgr
	 L7NS1fGuDljcS0/Yze+y6eoVhjmabRGSYAZovmPiguKBlaBX4ZiAkINZ7LtL6H04RwQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797923952;
	bh=NKb2m3xMzpz8WHV6XaqgsG2r/1enDaHPM4lDNKDStoI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ldZpisLsn3CAA6W53fvtltSXhNzF+GS1ZUAe8rl1F1HZwawEl2ztfy07qNew5frpm
	 sZ3LiftZRpenzuQtPKgvHdeKUTt9lDiO98ZvSzu0MQh+hVaNsman5j+fEguMJCnVBz
	 /rHjOBPF4kfQkH921TaYzNbwGBXPMNAJR1fCX/8bQXwcv4yaqIrZCK8gtnV4Sj2rE/
	 t7MnrH4RfaZFTb1NIfrZyLKgiTGw4kTNaOaqe9AVWQHmqVjrIlzohqS/4wMiLiOyLJ
	 Byu/5SpkH9imHr2XyJUfdlZN4rz1TcSvVP+GUx+loYeDNBcT4xWlWp/TemEU0DfXld
	 a7Zug1oOxFgMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0829B6078F;
	Tue, 22 Dec 2026 07:19:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 637A63DB
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:19:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5567E404E8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:19:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OQ4UEI-uEnbI for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 07:19:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3C5C84048A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=p0ah2I3O
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3C5C84048A
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:19:08 +0000 (UTC)
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 2BE443FC58
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797923947;
 bh=NKb2m3xMzpz8WHV6XaqgsG2r/1enDaHPM4lDNKDStoI=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=p0ah2I3OoYoxSNsXf7NegRJXl5SzVRo50XEf2zJK9+/UHoyiVaNSFeQbdC53/ZUDz
 zZPBAVSrWAqNyFzm43m1G+9DiTfHg3dQWwe1iKOjHBZm2N/675khgFz6ffh+R27I8/
 dCYzhLaleV4fdPX9FcisDMIXW3QvibjzDyrV/YqBv4VUdJoATlr+dzCCpf6cpMEowJ
 G6UWB0Sgj+O9tJAkz/qPkS3WGoNEsjXFrvlKTDoq0sQypkQ0EDNAoIrGiSR8EA2p59
 RlsXRRLWbe5EJG6WhV2o+oz+5zrroyhfZRZDXgmpatX5IztLtO9X5tHvvQL6mTUfAv
 cfL+EuXM/qPyl1x05dxeQrmu4WKMcK9Np7H7A9ISRXU7jagBPob9izU0NjEloApAoo
 Ol1AI3ce/GZJt6A5Pe/dmqX/zYWJcXwUZWJY0RmiVOKOrXa+mejy1C//IwQhB+oNp9
 Tzn6yDCcXi5hBGFOphFWIOOjpXaMhiu9Hgt/i26vOikTTe2Rhxh1NO0uhABJ75v3UP
 LNpef5pwWfWlGYjdNu61BR+8jwiFUysyGD1md1fuPZPP79ChuGcK86KIsmYJBZtTHb
 oEpI1WnrQkYWySz+MN1RakLBUxLV6a+LUzFd3xlK+YuM6dsxInsdR2mT3QSR/J8Evt
 GQ2W1AcPbXxjVtBfmzjnZOEU=
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4effafc7e82so235657f8f.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 23:19:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797923947; x=1798528747;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NKb2m3xMzpz8WHV6XaqgsG2r/1enDaHPM4lDNKDStoI=;
 b=KND0bJWF4Bj1rnX6Og5gI+XNafumkw1PN3ncIVLSHiHLWrCkkhASxP+Wm9IpFIIYJg
 mvbcvzpalna/vgLUGn5q/Y8DIZRaQQCDeNXXUypA0LUBnhvZOQw0VKwP5KsDVKkz+1Ah
 gWoZdpaMXha3Nrxe0HiXfQgOyAkz1ah3ZJKAR1+TVCN8RjcBD6QkGvHJdB+K4kezV0BX
 XzkO2RcY4H5UQDKZruAcZ7NCJ5EnV98aBYpNIHJpWm90QkHcv+EwEa12LiqogJxnEjQc
 B3tlOEcB985P5Qnmn0XCIWAsNPB9DPuhsmavGnuLdVCudX/O1fTdmRFDaA/mdkT5hC8g
 nhtQ==
X-Gm-Message-State: AB4q+uFmfegFJ9cueSV7VjVRB5Y8SGpvC3yIDXnu5CynYKhsnEOibSkx
 pe9pbC109YwHKVPbjJpIYxSfammqNEpYqovOmdOD6ksBxHkrHrA8qhQTN6H8YyAxliy7xFJEM5d
 LVvzgYyKfZkLZra13rHveds+nnLqDxgFAL+/P+NGTEEp7vouxEg/9dVdr0oPKzqzTK/F62Gyd1O
 aF1QkFPTh2BQ==
X-Gm-Gg: AZFdTZewc5IKUy7NbypKKBaCu4NdhCL4zbILpHUjlb7/XjTIBX4eqtNgaZU6/BhIx6i
 AubSop+9Rigu2y8eH3+3d/gJWejADsF0BPXXYY8p8j3aEKWvzPqByov6qdaUgJZfjXbtg6j3Cwk
 vlujxif9Z4X3EIbLk14rMuTld0wKvnuBQcJwK8V1KQlTstAFF17zgPfi0MDaNVBAr4noODPkEJ4
 DqfY97IlWW6gLsDu/1iHgQYJb7gHD/4IG3+GNNlM802aeq/cP2+JcYrJVJr1nh4tRJcj9Dzcrp4
 Q/h3cm+HmKjm71cMoxxTRDBtfH6JzqShSduXCdJ3qRKhagdr7nu8sfpaDxkKYuC0Xr+n/eyZcPe
 ENpWxtbbH71yA2x5JXlba0CbWWdYTPEaLYm6J+fjvXoWAuDFXIA1/8MEDmF6i33JBdE0y4hXqAV
 AemkXZ0IHcuK6GV7LUq6mkKkMeVUtF6QZf8DH/etCqqQiPIH6oC9DwI6f0XVBhf7F+DeAq/hhnq
 rPCFlezROw4
X-Received: by 2002:a05:600c:540e:b0:4bd:b873:dc9 with SMTP id
 5b1f17b1804b1-4bdcf8a0aecmr18184545e9.16.1797923946770; 
 Mon, 21 Dec 2026 23:19:06 -0800 (PST)
X-Received: by 2002:a05:600c:540e:b0:4bd:b873:dc9 with SMTP id
 5b1f17b1804b1-4bdcf8a0aecmr18183855e9.16.1797923946114; 
 Mon, 21 Dec 2026 23:19:06 -0800 (PST)
Received: from ?IPV6:2a02:908:1242:30e0:3cb6:5b8b:4027:b62f?
 ([2a02:908:1242:30e0:3cb6:5b8b:4027:b62f])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm28731905e9.10.2026.12.21.23.19.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 23:19:05 -0800 (PST)
Message-ID: <f38844c4-4055-4a37-adaa-078e5e1fa748@canonical.com>
Date: Tue, 22 Dec 2026 08:19:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/22] lib: charset: Move u16_strncmp() and u16_strnlen()
 to their own file
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
 <20261219094219.1582403-3-ilias.apalodimas@linaro.org>
Content-Language: en-US
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20261219094219.1582403-3-ilias.apalodimas@linaro.org>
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
> We are trying to compile the EFI runtime code as a standalone .o.
> u16_strncmp() and u16_strnlen() are needed by the EFI runtime so
> move them to separate files we can compile from U-Boot proper and
> the EFI runtime object.

u16_strncmp() is consumed at runtime via macro u16_strcmp().

> 
> Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> ---
>   MAINTAINERS           |  1 +
>   examples/api/Makefile |  1 +
>   lib/Makefile          |  4 ++--
>   lib/charset.c         | 32 --------------------------------
>   lib/u16_string.c      | 43 +++++++++++++++++++++++++++++++++++++++++++
>   5 files changed, 47 insertions(+), 34 deletions(-)
>   create mode 100644 lib/u16_string.c
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 08da8a965ae8..f7631ec2a758 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -977,6 +977,7 @@ F:	include/asm-generic/pe.h
>   F:	include/mm_communication.h
>   F:	lib/charset.c
>   F:	lib/efi*/
> +F:	lib/u16_string.c
>   F:	test/lib/efi_*
>   F:	test/py/tests/test_efi*
>   F:	test/py/tests/test_efi*/
> diff --git a/examples/api/Makefile b/examples/api/Makefile
> index be97b8015bd3..6829efa60293 100644
> --- a/examples/api/Makefile
> +++ b/examples/api/Makefile
> @@ -27,6 +27,7 @@ EXT_COBJ-y += lib/string.o
>   EXT_COBJ-y += lib/time.o
>   EXT_COBJ-y += lib/vsprintf.o
>   EXT_COBJ-y += lib/charset.o
> +EXT_COBJ-y += lib/u16_string.o
>   EXT_COBJ-$(CONFIG_LIB_UUID) += lib/uuid.o
>   EXT_SOBJ-$(CONFIG_PPC) += arch/powerpc/lib/ppcstring.o
>   ifneq ($(CONFIG_ARM)$(CONFIG_RISCV),)
> diff --git a/lib/Makefile b/lib/Makefile
> index 71b2e1ad98f4..0c4b4631d7f0 100644
> --- a/lib/Makefile
> +++ b/lib/Makefile
> @@ -25,7 +25,7 @@ obj-$(CONFIG_FW_LOADER) += fw_loader.o
>   
>   ifndef API_BUILD
>   ifneq ($(CONFIG_CHARSET),)
> -obj-y += charset.o
> +obj-y += charset.o u16_string.o
>   endif
>   endif
>   
> @@ -151,7 +151,7 @@ else
>   obj-$(CONFIG_$(PHASE_)SPRINTF) += vsprintf.o
>   endif
>   obj-$(CONFIG_$(PHASE_)STRTO) += strto.o
> -obj-$(CONFIG_$(PHASE_)UFS_SUPPORT) += charset.o
> +obj-$(CONFIG_$(PHASE_)UFS_SUPPORT) += charset.o u16_string.o
>   else
>   # Main U-Boot always uses the full printf support
>   obj-y += vsprintf.o strto.o
> diff --git a/lib/charset.c b/lib/charset.c
> index 8ccac4048c0e..5e26efb8c0a8 100644
> --- a/lib/charset.c
> +++ b/lib/charset.c
> @@ -376,38 +376,6 @@ int u16_strcasecmp(const u16 *s1, const u16 *s2)
>   	return ret;
>   }
>   
> -/*
> - * u16_strncmp() - compare two u16 string
> - *
> - * @s1:		first string to compare
> - * @s2:		second string to compare
> - * @n:		maximum number of u16 to compare
> - * Return:	0  if the first n u16 are the same in s1 and s2
> - *		< 0 if the first different u16 in s1 is less than the
> - *		corresponding u16 in s2
> - *		> 0 if the first different u16 in s1 is greater than the
> - *		corresponding u16 in s2
> - */
> -int __efi_runtime u16_strncmp(const u16 *s1, const u16 *s2, size_t n)
> -{
> -	int ret = 0;
> -
> -	for (; n; --n, ++s1, ++s2) {
> -		ret = *s1 - *s2;
> -		if (ret || !*s1)
> -			break;
> -	}
> -
> -	return ret;
> -}
> -
> -size_t __efi_runtime u16_strnlen(const u16 *in, size_t count)
> -{
> -	size_t i;
> -	for (i = 0; count-- && in[i]; i++);
> -	return i;
> -}
> -
>   size_t u16_strsize(const void *in)
>   {
>   	return (u16_strlen(in) + 1) * sizeof(u16);
> diff --git a/lib/u16_string.c b/lib/u16_string.c
> new file mode 100644
> index 000000000000..9e1efcba5647
> --- /dev/null
> +++ b/lib/u16_string.c
> @@ -0,0 +1,43 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + *  u16 string helpers
> + *
> + *  Split out of lib/charset.c, as they are needed by the EFI runtime.
> + *
> + *  Copyright (c) 2017 Rob Clark
> + */
> +
> +#include <charset.h>
> +#include <efi_loader.h>
> +
> +/*
> + * u16_strncmp() - compare two u16 string
> + *
> + * @s1:		first string to compare
> + * @s2:		second string to compare
> + * @n:		maximum number of u16 to compare
> + * Return:	0  if the first n u16 are the same in s1 and s2
> + *		< 0 if the first different u16 in s1 is less than the
> + *		corresponding u16 in s2
> + *		> 0 if the first different u16 in s1 is greater than the
> + *		corresponding u16 in s2
> + */
> +int __efi_runtime u16_strncmp(const u16 *s1, const u16 *s2, size_t n)
> +{
> +	int ret = 0;
> +
> +	for (; n; --n, ++s1, ++s2) {
> +		ret = *s1 - *s2;
> +		if (ret || !*s1)
> +			break;
> +	}
> +
> +	return ret;
> +}
> +
> +size_t __efi_runtime u16_strnlen(const u16 *in, size_t count)
> +{
> +	size_t i;

This does not not pass checkpatch.pl:

WARNING: Missing a blank line after declarations

> +	for (i = 0; count-- && in[i]; i++);

ERROR: trailing statements should be on next line

Best regards

Heinrich

> +	return i;
> +}

