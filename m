Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113F5606A687
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 07:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ox6/jyW+;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=HKz7G/BG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D1F9D80D80;
	Tue, 22 Dec 2026 07:24:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OpW-Tp5EW7m1; Tue, 22 Dec 2026 07:24:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E4F1F80C88
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797924252;
	b=UjaWLZEA9iZO/tBsFGTtLNbtGMf/yZpkbQCcoVeg7P2wfXS8e90xp92woU1j2vsvd6Lm
	 BwcpNaibRRSov2jqWeCYYTIzBq5w8SqwYaLEhXJVOnczzyLz68cG5QikYRYpxjygnCW3/
	 DL2I3pK9z1Tg7yW5OhckSMEbl8mPR4M79AQuNQlM/6n5ehqurMXhkuhpEKNUxT9uqT24V
	 9E56Zt9G32UyseZwfbdWFE/GQorW/4WVdx/QI1gUB4DRQ1gUH30ogNE8ExUmnr1JGE2dn
	 agRyxShk59+jDEPXHmEpBqsn46weS/3+JSCl5ZS9qSMkq7Zd/c0r02EjIwT6V+4DXMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797924252;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=K7QzA31mPY3Clh5mMBmc8OBF5y+Bb80/50oL7Qsefq8=;
	b=WIFQKZKZ661PzLkodApQ8PeJxN+EPzyxgL52BQlOU38Tjnb+TfuhftGtILSWw3jaftqB
	 iLHpxuyIbSEh37RjdRJi9oyVhIug59XfmRHVxSO76UjqM13ZtpmYCLdJvwJ17YTLubfA/
	 jzJ0SwNcQr3fmtOqYO653AxZ3gTy2zwPjFZDolf2Zanb8m1kueUUXlWX3NXwzvYapZ3pQ
	 mEDNu9fX84om6orVmXa5QSHNh1vdJ7hIoN2P4EPN1syQ4e9YsH97iuSxYUc6gZS4ULYnI
	 lI8ynV6xTDWV6l8RQBx5+QWk0nlcLw4rL74H88r/dp3IKk+uy08FU2hpemsNXJ/9kug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797924252;
	bh=K7QzA31mPY3Clh5mMBmc8OBF5y+Bb80/50oL7Qsefq8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ox6/jyW+1Ckl3mFJ6mMWZP4VfGRmVm7MFJDy7nh7hn9ebcz84OMoXJxwlAUwNfExG
	 i5Tr6GyZOn15SD0Qd51URIORn3e55La8dUcjyXN8J72SaPmWsICyvhD7gGdOn06mQz
	 zoRF3PGpygAftrgMKZ039Vlp0XnKdJl7hLrAURlJfNo5klJE/lC5hyc6i2CNSA+syd
	 aDZVK+5LR6c/mzW52p7sUqIH9ApXFz3xWnIucMX26WF7JrkyAlRrJXyz7fg+GfC4VE
	 vtkasNqUGcftOmNHrhOUEGqnRHiMVe6ZWvUHLMFRNN8FG3h4KRVsUl06SgDZG5Xcev
	 MhsYHDDwRAwEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E4F1F80C88;
	Tue, 22 Dec 2026 07:24:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A75A31A6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:24:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8CD7140526
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:24:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y_wH9KkBqccw for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 07:24:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A5FC34051A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=HKz7G/BG
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A5FC34051A
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:24:07 +0000 (UTC)
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 07FD740374
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797924245;
 bh=K7QzA31mPY3Clh5mMBmc8OBF5y+Bb80/50oL7Qsefq8=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=HKz7G/BG+6XZhd16b8Bc93MtggRI/ILS6AILvFkjt9j1WJMMbZxW+GMp03+FBfMki
 lc69ksF1+6SnD2UklL204oLXJsaz0/bgVEQ3yWhUrlmjqiTN86SYYC+WTzhlBgbWiK
 2grr5VsVCqDVjR1rebNB/DnS3o/qWWIZDDBAQdsEsbg4RKJiFRa7VK2Rk2lBcsuqnG
 nAMENwGkzjRWwyFl87MomRG02HI13uY3qdScPe6WiDprJQmEmJLWBnaXn5PppiB1Dq
 MjUAlqgUJpBjLgngfrYSUcGM/Q83DG3PrFP7WTGnqrS8Cu7G9BUW+szk3K9SFetLH/
 IzjH1nC+F7gedcM7Z2ZCoSdA/yFBZJHKEpQ92M44N/mpNwysBUGUlZw5HIzZsyT6so
 oqnMSBzXzJtQhf7tJJclQ3TROEIEcmL8CwtJMMvu7YBGvGZ6vTg8yoK38vMLCP2Qor
 mv16zMk3dxv0IzZmLlLZoQ69an6NTk0NAUR3y72tw3QKjtRu8JDbbZa6F4QwApjLtP
 Kp+yoseGw+vNZj84SFQt4GuQTXPXbuE8rnBs7TDeiGT8enlkRT5aBAa0lTfG+xXLg9
 YsIKqNKwynv4DmkuJEW+Ywvh/WitLPuDErWTnG070JAiKU7P5M/pkucTA7XdkjBrZD
 u0RM5XOlNHaXPnYwKYPc2vzY=
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4cdb04d7ecaso295545f8f.1
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 23:24:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797924244; x=1798529044;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K7QzA31mPY3Clh5mMBmc8OBF5y+Bb80/50oL7Qsefq8=;
 b=dh0Kgkv+wwFkjBp9itoLOTBMyvIHNnwA8ugKDhOqplRcFnR4Ys0heu0LgfTuBzmPVV
 9EcAIjEzgrgxtBtE3AXIqCRdeCEArVzsLHaMQh4Odsc2LUP6jFTtNNDa+/72i++eY+5+
 a0p73DuDxX/+HwymIwh9FDynUv7lP/vRlJCkbxIquFJIJM/zOnkhpcQUpNNkJzVOO673
 ME4QrFJpLzfq61SqtloNiFsTfWKhKfB5Wv0IRsbszIqj1Z+oNsxZmpXe4i2OoMgZoeb8
 yc+rIGfBIAMBMD18FZfzuiTyt0qvgklLZcLndsNxoOAkF1X0jOoPERDdZJpm/f9UiAgL
 GqBg==
X-Gm-Message-State: AB4q+uHABvdf89u1ZaDWwc/220CFrvR4EzZjMG8iXp8MHDHjJRKW1QXv
 RT7Bb/vlM32H8GPS+WI6+a0d12J+BRpNDJR7ESVBNsm749WACNY0rORJS/RJW2db6xr9xNH6+m0
 trEkXmIgEHBuCFNxwBiEEDj5I6ZMTkT89f7TpumvA52kzPZlrYmb2XJ1AaaZpVZ9wn5bymBoGcW
 pDSFPEEBQRZQ==
X-Gm-Gg: AZFdTZeXcRCZCugWVWRL1L5dbuFgBKmnIginCzyQZU8c7JxEXROytEcurXJsrbNMqdf
 q1DHpy2Tfku4pEmqSUURGL5IsHcbMK7lk/TDNW0qEEp7sDb9oJxuZFQkTCQOxSgPCCQf+uUlYYa
 vKg1eBBZYcKVj+k55V73IczqoP899LeLlHhxbNeQ0WzWYX9/5pN7szIJIoGuR1PAv6eIWawt4Dl
 UJx/a/qI84zkkJinwt981ovTPqzEWrOzfT6bHf1cGdPbjUyTOzKuw4IHmC0U/yYxMG6SOdt0Jyg
 e0uYp93jdd2MReyxYOarqM1RdXw1j9WD9mQEmHnNBkusutrnHJkBGs4oblXpF04TinAdUVqjGBa
 8+p4ODtuwfz6UStGt4oX87ko6wavzMPbJLKruidDWFX6O4iI3+c+Bc94GcRtGCPxC+n/Z/NxyrP
 HH6pDASsRpgNrjXHHkpfSxlPxBbcYKDM850bfqKm9f+jp6hZ7lgYLVHCYRQk6NOy/utnM057xDy
 mBxL64RIsw=
X-Received: by 2002:a05:6000:3109:b0:4f0:42fa:8b59 with SMTP id
 ffacd0b85a97d-4f042fa8dd8mr1403462f8f.4.1797924244587; 
 Mon, 21 Dec 2026 23:24:04 -0800 (PST)
X-Received: by 2002:a05:6000:3109:b0:4f0:42fa:8b59 with SMTP id
 ffacd0b85a97d-4f042fa8dd8mr1403441f8f.4.1797924244232; 
 Mon, 21 Dec 2026 23:24:04 -0800 (PST)
Received: from ?IPV6:2a02:908:1242:30e0:3cb6:5b8b:4027:b62f?
 ([2a02:908:1242:30e0:3cb6:5b8b:4027:b62f])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419895sm20692898f8f.22.2026.12.21.23.24.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 23:24:03 -0800 (PST)
Message-ID: <9a25de0d-609f-416e-8904-852dfdcbf8d5@canonical.com>
Date: Tue, 22 Dec 2026 08:24:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/22] arm: armv8: Move the SMCCC v1.2 call to its own file
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>, trini@konsulko.com
Cc: u-boot@lists.u-boot-project.org
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
 <20261219094219.1582403-4-ilias.apalodimas@linaro.org>
Content-Language: en-US
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20261219094219.1582403-4-ilias.apalodimas@linaro.org>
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
> We are trying to compile the EFI runtime code as a standalone .o.
> 
> Split the smmccc functions that EFI runtime needs so we can
> compile them from U-Boot proper and the new RT efi .o.
> 
> Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> ---
>   arch/arm/cpu/armv8/Makefile         |  2 +-
>   arch/arm/cpu/armv8/smccc-call-1_2.S | 62 +++++++++++++++++++++++++++++
>   arch/arm/cpu/armv8/smccc-call.S     | 51 ------------------------
>   3 files changed, 63 insertions(+), 52 deletions(-)
>   create mode 100644 arch/arm/cpu/armv8/smccc-call-1_2.S
> 
> diff --git a/arch/arm/cpu/armv8/Makefile b/arch/arm/cpu/armv8/Makefile
> index 8b236c71501b..050a8063990c 100644
> --- a/arch/arm/cpu/armv8/Makefile
> +++ b/arch/arm/cpu/armv8/Makefile
> @@ -25,7 +25,7 @@ ifndef CONFIG_ARMV8_PSCI
>   obj-y	+= fwcall.o
>   endif
>   obj-y	+= cpu-dt.o
> -obj-$(CONFIG_ARM_SMCCC)		+= smccc-call.o
> +obj-$(CONFIG_ARM_SMCCC)		+= smccc-call.o smccc-call-1_2.o
>   
>   ifndef CONFIG_XPL_BUILD
>   obj-$(CONFIG_ARMV8_SPIN_TABLE) += spin_table.o spin_table_v8.o
> diff --git a/arch/arm/cpu/armv8/smccc-call-1_2.S b/arch/arm/cpu/armv8/smccc-call-1_2.S
> new file mode 100644
> index 000000000000..09672701a10e
> --- /dev/null
> +++ b/arch/arm/cpu/armv8/smccc-call-1_2.S
> @@ -0,0 +1,62 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Copyright (c) 2015, Linaro Limited
> + * Copyright 2022-2023 Arm Limited and/or its affiliates <open-source-office@arm.com>
> + *
> + * Authors:
> + *   Abdellatif El Khlifi <abdellatif.elkhlifi@arm.com>

Could you, please, add a sentence describing what this file is meant to 
contain, e.g.

Helpers for SMC calls following SMC Calling Convention v1.2 or above.

Best regards

Heinrich

> + */
> +#include <linux/linkage.h>
> +#include <linux/arm-smccc.h>
> +#include <generated/asm-offsets.h>
> +
> +#ifdef CONFIG_ARM64
> +
> +	.macro SMCCC_1_2 instr
> +	/* Save `res` and free a GPR that won't be clobbered */
> +	stp     x1, x19, [sp, #-16]!
> +
> +	/* Ensure `args` won't be clobbered while loading regs in next step */
> +	mov	x19, x0
> +
> +	/* Load the registers x0 - x17 from the struct arm_smccc_1_2_regs */
> +	ldp	x0, x1, [x19, #ARM_SMCCC_1_2_REGS_X0_OFFS]
> +	ldp	x2, x3, [x19, #ARM_SMCCC_1_2_REGS_X2_OFFS]
> +	ldp	x4, x5, [x19, #ARM_SMCCC_1_2_REGS_X4_OFFS]
> +	ldp	x6, x7, [x19, #ARM_SMCCC_1_2_REGS_X6_OFFS]
> +	ldp	x8, x9, [x19, #ARM_SMCCC_1_2_REGS_X8_OFFS]
> +	ldp	x10, x11, [x19, #ARM_SMCCC_1_2_REGS_X10_OFFS]
> +	ldp	x12, x13, [x19, #ARM_SMCCC_1_2_REGS_X12_OFFS]
> +	ldp	x14, x15, [x19, #ARM_SMCCC_1_2_REGS_X14_OFFS]
> +	ldp	x16, x17, [x19, #ARM_SMCCC_1_2_REGS_X16_OFFS]
> +
> +	\instr #0
> +
> +	/* Load the `res` from the stack */
> +	ldr	x19, [sp]
> +
> +	/* Store the registers x0 - x17 into the result structure */
> +	stp	x0, x1, [x19, #ARM_SMCCC_1_2_REGS_X0_OFFS]
> +	stp	x2, x3, [x19, #ARM_SMCCC_1_2_REGS_X2_OFFS]
> +	stp	x4, x5, [x19, #ARM_SMCCC_1_2_REGS_X4_OFFS]
> +	stp	x6, x7, [x19, #ARM_SMCCC_1_2_REGS_X6_OFFS]
> +	stp	x8, x9, [x19, #ARM_SMCCC_1_2_REGS_X8_OFFS]
> +	stp	x10, x11, [x19, #ARM_SMCCC_1_2_REGS_X10_OFFS]
> +	stp	x12, x13, [x19, #ARM_SMCCC_1_2_REGS_X12_OFFS]
> +	stp	x14, x15, [x19, #ARM_SMCCC_1_2_REGS_X14_OFFS]
> +	stp	x16, x17, [x19, #ARM_SMCCC_1_2_REGS_X16_OFFS]
> +
> +	/* Restore original x19 */
> +	ldp     xzr, x19, [sp], #16
> +	ret
> +	.endm
> +
> +/*
> + * void arm_smccc_1_2_smc(const struct arm_smccc_1_2_regs *args,
> + *			  struct arm_smccc_1_2_regs *res);
> + */
> +ENTRY(arm_smccc_1_2_smc)
> +	SMCCC_1_2 smc
> +ENDPROC(arm_smccc_1_2_smc)
> +
> +#endif
> diff --git a/arch/arm/cpu/armv8/smccc-call.S b/arch/arm/cpu/armv8/smccc-call.S
> index 93f66d336681..05fcf8ffc70c 100644
> --- a/arch/arm/cpu/armv8/smccc-call.S
> +++ b/arch/arm/cpu/armv8/smccc-call.S
> @@ -49,54 +49,3 @@ ENDPROC(__arm_smccc_smc)
>   ENTRY(__arm_smccc_hvc)
>   	SMCCC	hvc
>   ENDPROC(__arm_smccc_hvc)
> -
> -#ifdef CONFIG_ARM64
> -
> -	.macro SMCCC_1_2 instr
> -	/* Save `res` and free a GPR that won't be clobbered */
> -	stp     x1, x19, [sp, #-16]!
> -
> -	/* Ensure `args` won't be clobbered while loading regs in next step */
> -	mov	x19, x0
> -
> -	/* Load the registers x0 - x17 from the struct arm_smccc_1_2_regs */
> -	ldp	x0, x1, [x19, #ARM_SMCCC_1_2_REGS_X0_OFFS]
> -	ldp	x2, x3, [x19, #ARM_SMCCC_1_2_REGS_X2_OFFS]
> -	ldp	x4, x5, [x19, #ARM_SMCCC_1_2_REGS_X4_OFFS]
> -	ldp	x6, x7, [x19, #ARM_SMCCC_1_2_REGS_X6_OFFS]
> -	ldp	x8, x9, [x19, #ARM_SMCCC_1_2_REGS_X8_OFFS]
> -	ldp	x10, x11, [x19, #ARM_SMCCC_1_2_REGS_X10_OFFS]
> -	ldp	x12, x13, [x19, #ARM_SMCCC_1_2_REGS_X12_OFFS]
> -	ldp	x14, x15, [x19, #ARM_SMCCC_1_2_REGS_X14_OFFS]
> -	ldp	x16, x17, [x19, #ARM_SMCCC_1_2_REGS_X16_OFFS]
> -
> -	\instr #0
> -
> -	/* Load the `res` from the stack */
> -	ldr	x19, [sp]
> -
> -	/* Store the registers x0 - x17 into the result structure */
> -	stp	x0, x1, [x19, #ARM_SMCCC_1_2_REGS_X0_OFFS]
> -	stp	x2, x3, [x19, #ARM_SMCCC_1_2_REGS_X2_OFFS]
> -	stp	x4, x5, [x19, #ARM_SMCCC_1_2_REGS_X4_OFFS]
> -	stp	x6, x7, [x19, #ARM_SMCCC_1_2_REGS_X6_OFFS]
> -	stp	x8, x9, [x19, #ARM_SMCCC_1_2_REGS_X8_OFFS]
> -	stp	x10, x11, [x19, #ARM_SMCCC_1_2_REGS_X10_OFFS]
> -	stp	x12, x13, [x19, #ARM_SMCCC_1_2_REGS_X12_OFFS]
> -	stp	x14, x15, [x19, #ARM_SMCCC_1_2_REGS_X14_OFFS]
> -	stp	x16, x17, [x19, #ARM_SMCCC_1_2_REGS_X16_OFFS]
> -
> -	/* Restore original x19 */
> -	ldp     xzr, x19, [sp], #16
> -	ret
> -	.endm
> -
> -/*
> - * void arm_smccc_1_2_smc(const struct arm_smccc_1_2_regs *args,
> - *			  struct arm_smccc_1_2_regs *res);
> - */
> -ENTRY(arm_smccc_1_2_smc)
> -	SMCCC_1_2 smc
> -ENDPROC(arm_smccc_1_2_smc)
> -
> -#endif

