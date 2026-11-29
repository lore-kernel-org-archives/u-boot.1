Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE35606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 17:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WLj1LqLa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1+aUipY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2DAE340587;
	Sun, 29 Nov 2026 17:12:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nf2zVEHB7lB4; Sun, 29 Nov 2026 17:12:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3D1F940581
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795972363;
	b=p7kEUXLavSq92gLgbcqQQiOLbel2yhqgyrHCWk31aGUk2XWEapCE58iO8LkhTbKlVdrd
	 6zTcQmXsfC+2NyBabCuWXS08t0jRqyKJTkqT6FiGvb3MuX031L6Mmrhw8qCXnoh6PhSBA
	 wOB666BoPHV6xcxnOFasi4cf9OBspULJlsfgiUEFGNeHRCKA8LkMBTlHzF8bBg7eo8U/j
	 hbKxiUM0a13iU+y5eVuhMOmWwlyalSxQSdDP2qOfX2idVfKnuFf8pnvPl+7bgDJGvz1C+
	 gBeb3VZX/IaSLmZbhe7Rz1H5d36wFfudhozLcI+jrVsPnTtujRwy795LoD9EqD2s44Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795972363;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0TDe15Ft4DcmByL1elrgpmJvBbgVQNkM+eE9bGGn+ao=;
	b=EgPa+5IJthoPRlHwoGXedkMEVA9BfGAqQIIa3bdmKwArU5gUqBIhRDewC+nn0uVmMabi
	 ZIG2RE+xYQMvTz+6r5YlwsC6yeIxrRbsHGWPxplNBu8JJf6WTyKwy7P++r1MmcFp0amhH
	 5QZ46Opl7TZix6VfHKtSe+jYldOmebKaiz/XSQqJltHsRpa9YIMginLAGgAtT4IujJQas
	 0WO35wi5YGWDFegbgo8EHkjdhtzVSZo3BhBqBxnMlEH0nCXcLGYsLUrBPaU7BHQRrcejM
	 wUAOcuDM5dsK2mOnDYn3YVlfey/s2udgmx233b2Z5hxJH/pukKNVcVYi1pMY8c0XxnQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795972363;
	bh=0TDe15Ft4DcmByL1elrgpmJvBbgVQNkM+eE9bGGn+ao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WLj1LqLaPR0J2B234/xQeRfMuoCsvIDv+bmVukfmNSV9uIlETJwNYRvksL3J6asDf
	 Zcpsl1tmlTn8KUPUU1Agdmhts2Sw45P53uSGX9l4p7NSp/97/vLbk8TqcGEEGeTTYj
	 3rc8AH5JFROZU1N62hEdacqeD9uDuJrnJImeqKjPIacwHvfkNRdsZIzS9Z+DVhb0rG
	 6HxuqGezBpxInDguILo3Qbk+nKTYIORBRtJGc+MB/kYhH7FxkCh0mSgqqwIkDWZfuG
	 PxvEIxwqv9cNHg84vGYaV7/Qk25GHXk0iWgJl0FI41TJ+fGVVRuOZJJLltWKclLbsj
	 wynmBd54u7XdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3D1F940581;
	Sun, 29 Nov 2026 17:12:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 87A60D1
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:12:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7967F400AC
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:12:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dZQXmWgFJkoj for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 17:12:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 586A7400AB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::132; helo=mail-lf1-x132.google.com;
 envelope-from=indrek.kruusa@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=l1+aUipY
Received: from mail-lf1-x132.google.com (mail-lf1-x132.google.com
 [IPv6:2a00:1450:4864:20::132])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 586A7400AB
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:12:40 +0000 (UTC)
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-5be4fea434bso9162486e87.1
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795972358; x=1796577158;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0TDe15Ft4DcmByL1elrgpmJvBbgVQNkM+eE9bGGn+ao=;
 b=l1+aUipYTVhFFc6kfjf95LZT2OryIyOPuOxselRuwnv1zPWnkQmLu/QloobL6p1N0e
 Z8lYEi3or0iP0GMR7Sluv5bNbKUtE9ZQa7HV7chOZgXyuzuRCBcFchEGuo3R1xaMhZRU
 h/V+57GwwodLEq6UViHtfWZCG4jb7pMH/zM1DOTIVTPkZbCbdVJjYqfhrCF1pvCufz7A
 FMdZajDllqEceJd5NPFIXC2x9ReA/X4plJIjlNzhEQ/lofvb2CqMQApCCVvzn+oDG2fJ
 43/M+SHkFh9NATC9sEvWI1OofdEtlu5xxMDIDAtM8GdTOO7nJBcGaE3JG7IdNa5eppc/
 wbnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795972358; x=1796577158;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0TDe15Ft4DcmByL1elrgpmJvBbgVQNkM+eE9bGGn+ao=;
 b=C7Fsem9PF4fvI1CvkLkI7icL+tG9/ZFye+VVGo/S1LsBfljSb9JNUxj5mEuz/bp6hY
 LXRdxAFUxm5F9JiQkS9ixYeR2DwIUmjNW6GHzGN4MKLa1FjrL/qegVRbStTGflEJCBEG
 x7IAGXZ/m040JA5bctcBsHlpTGtD1TvYKp/2bnTTvtDUYf6FQtDk3ReWXRGEvnsqCqMr
 Q21mDWVf8OgnrZ39fzOCg8p1o+LIdGjkPaa28P2H44SIOztL4WL1FS4ENq6z6b65o3zM
 NSvgqromQK4xzVk3pk9UC7HXe8vDAPugH5h59h9G4lIo56Vu2lI4yO6eCb7UlQ4mRhWs
 9i4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHhte/ESADOL4sGa0TphGTcNPk79ZMYJqHvoLNlbYLomU4eIUuspM3l9MAAqFhHLfKk27yFjkw=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8ZoZ0K37pDYnk+A8AtmAw3625HcrmFi5JEYbY5fEt46nZSXOMs
 dmQ5Iv22t1XJrjhViLLqI8GkZefbYsEzT1e37Mt7EMvCequrSTHHacV/
X-Gm-Gg: AZFdTZdR7TNDfVGy0dEBhMu0fM7C8hlIsqXBPWhS4A8jPKhWvwyWspci/bQKrM0cL/X
 wDvAvb5iYgt/N/vC31URAaDLyY2jmnMhOVFNHI+81shZsYEKd9zms7zrCD5SJgnp3NyXFxeuE5V
 YX4aEfQNqLGvH6Twv2Jl580B8NoPgtxZG9ef1HOx+WE6VvaO/FaGMJZ7AfRnHjVy+kAOshjGkhf
 0zd9RSOb9h11iXE/pfhJD0+iYGDRNb00lPdcgYj4B56S3XwNtqtUzqtcG5jJX63T2jruY1ATj3x
 FU/IGJ9db2moyg8C5yuTqS4gn9Ofqzj+RwK85ktWV2lHSzTSW5hcdCxdW64LItfcV5ea4CROKR4
 Mcu5PXFuerZ7giV/k8NdL/bGz/EpZqC4UneIk7tHHwXYDam2clmruDHn4KOhYKnB+15p0la8rZo
 /EVEUiZaqJMODAwnI6JcAYnLbrAxs4pz1ADTgZDuIrnzX1mABh4UjaNURR1577RMPtOhTJJw888
 2nOYz1huIhcy+h2xwe/sdGfrKw2A3Z3wbY2Ws6IbdTsJYGJ5wn7BKNbFm6U8d6x4yxJF4Yikzak
 rRzxukPOMW2Nb95a1v8kRUwBUGEUFwe7XfK3OIoDc8qCS0oeXukpsf5Y71qU/eFOnPg=
X-Received: by 2002:a05:6512:230a:b0:5c3:35f8:f7a3 with SMTP id
 2adb3069b0e04-5c335f90102mr2239919e87.3.1795972357463; 
 Sun, 29 Nov 2026 09:12:37 -0800 (PST)
Received: from ik5070.localdomain (82-131-69-225.ip.elisa.ee. [82.131.69.225])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff8bd3sm7662681e87.27.2026.11.29.09.12.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:12:36 -0800 (PST)
From: Indrek Kruusa <indrek.kruusa@gmail.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>
Cc: Indrek Kruusa <indrek.kruusa@gmail.com>, Yao Zi <me@ziyao.cc>,
 Tom Rini <trini@konsulko.com>, Han Gao <gaohan@iscas.ac.cn>,
 Kongyang Liu <seashell11234455@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 Andre Przywara <andre.przywara@arm.com>,
 Hiago De Franco <hfranco@baylibre.com>, E Shattow <e@freeshell.de>,
 Yixun Lan <dlan@kernel.org>, Raymond Mao <raymond.mao@riscstar.com>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH 1/4] riscv: thead: add a common header for the C9xx CSRs
Date: Sun, 29 Nov 2026 19:12:24 +0200
Message-ID: <20261129171227.180634-1-indrek.kruusa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <DN4DR7Y17SY4.2ZHAVQDW8UMV1@pigmoral.tech>
References: <20261124195237.692679-1-indrek.kruusa@gmail.com>
 <20261124195237.692679-2-indrek.kruusa@gmail.com>
 <DN4DR7Y17SY4.2ZHAVQDW8UMV1@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Junhui,

On Wed, 25 Nov 2026 23:00:41 +0800, Junhui Liu wrote:
>Hi Indrek,
>
>Thanks for doing these!
>

You are welcome, and thanks for the review!

>On Wed Nov 25, 2026 at 3:52 AM CST, Indrek Kruusa wrote:
>> Add a header with the register numbers and bitfields currently used by the
>> C9xx ports. It is placed in asm/ so that both SPL and U-Boot proper can
>> include it. M-mode only.
>>
>> Signed-off-by: Indrek Kruusa <indrek.kruusa@gmail.com>
>> ---
>>  arch/riscv/include/asm/thead_csr.h | 105 +++++++++++++++++++++++++++++
>>  1 file changed, 105 insertions(+)
>>  create mode 100644 arch/riscv/include/asm/thead_csr.h
>>
>> diff --git a/arch/riscv/include/asm/thead_csr.h b/arch/riscv/include/asm/thead_csr.h
>> new file mode 100644
>> index 00000000000..32d3bf773ee
>> --- /dev/null
>> +++ b/arch/riscv/include/asm/thead_csr.h
>> @@ -0,0 +1,105 @@
>> +/* SPDX-License-Identifier: GPL-2.0+ */
>> +/*
>> + * Copyright (C) 2025 Yao Zi <ziyao@disroot.org>
>> + * Copyright (C) 2026, Indrek Kruusa <indrek.kruusa@gmail.com>
>> + *
>> + * T-Head C9xx machine-mode control registers.
>> + *
>> + * Register numbers are shared, but the fields defined here are only those used
>> + * by the in-tree ports. Availability and layout may differ between cores. Any
>> + * known differences that could cause incorrect configuration are noted at the
>> + * corresponding definitions.
>> + */
>> +
>> +#ifndef _ASM_RISCV_THEAD_CSR_H
>> +#define _ASM_RISCV_THEAD_CSR_H
>> +
>> +#include <linux/bitops.h>
>> +
>> +/* M-mode control registers */
>> +#define CSR_MXSTATUS		0x7c0
>> +#define CSR_MHCR		0x7c1
>> +#define CSR_MCOR		0x7c2
>> +#define CSR_MHINT		0x7c5
>> +
>> +/* not decoded by every core */
>> +#define CSR_MCCR2		0x7c3
>> +#define CSR_MHINT2		0x7cc
>> +#define CSR_MHINT4		0x7ce
>> +#define CSR_MSMPR		0x7f3
>> +
>> +/* MXSTATUS - machine-mode status */
>> +#define MXSTATUS_THEADISAEE	BIT(22)	/* T-HEAD ISA extensions enable */
>> +#define MXSTATUS_MAEE		BIT(21)	/* MMU honours the PTE memory type */
>> +#define MXSTATUS_CLINTEE	BIT(17)	/* CLINT extension enable */
>> +#define MXSTATUS_UCME		BIT(16)	/* user-mode cache ops enable */
>> +#define MXSTATUS_MM		BIT(15)	/* misaligned access enable */
>
>Could you keep Ziyao's original style, with the bit definitions grouped
>under each CSR definition? That makes it easier to see which register
>each bit belongs to.
>
>Could you also keep the existing names, e.g. CSR_MXSTATUS_THEADISAEE?
>Then patches 1 and 2 could be combined into a straightforward move of
>the definitions into the common header, without renaming their uses
>in arch/riscv/cpu/th1520/spl.c. Any new definitions could be added in a
>separate patch, or later in the D1 series when needed. This keeps the
>code move separate from other changes and makes it easier to review.
>

OK, I will keep the existing names and Ziyao's original style in the next
version.

>> +
>> +/*
>> + * MHCR - machine-mode hardware configuration
>> + *
>> + * WB and WBR are read-only and always read back as 1.
>> + */
>> +#define MHCR_IE			BIT(0)	/* I-cache enable */
>> +#define MHCR_DE			BIT(1)	/* D-cache enable */
>> +#define MHCR_WA			BIT(2)	/* D-cache write allocate */
>> +#define MHCR_WB			BIT(3)	/* D-cache write back */
>> +#define MHCR_RS			BIT(4)	/* return stack enable */
>> +#define MHCR_BPE		BIT(5)	/* branch prediction enable */
>> +#define MHCR_BTB		BIT(6)	/* branch target buffer enable */
>> +#define MHCR_WBR		BIT(8)	/* write-back read allocate */
>> +
>> +/*
>> + * MCOR - machine-mode cache operation
>> + *
>> + * The address is common but the encoding is not: the C906 decodes a single
>> + * INV and CLR bit qualified by a cache select field, the C910 four separate
>> + * invalidate bits.  The layout below is the C910's; a core whose manual
>> + * documents the C906 form must not reuse these bits.
>> + */
>> +#define MCOR_CACHE_SEL(n)	((n) << 0)	/* 1: I-cache, 2: D-cache, 3: both */
>> +#define MCOR_INV		BIT(4)		/* invalidate the selected caches */
>> +#define MCOR_BHT_INV		BIT(16)		/* branch history table */
>> +#define MCOR_BTB_INV		BIT(17)		/* branch target buffer */
>> +#define MCOR_IBP_INV		BIT(18)		/* indirect branch predictor */
>> +
>> +/* MCCR2 - machine-mode L2 cache configuration */
>> +#define MCCR2_RFE		BIT(0)		/* read allocate enable */
>> +#define MCCR2_L2EN		BIT(3)		/* L2 cache enable */
>> +#define MCCR2_DLNTCY(n)		((n) << 16)	/* data RAM latency */
>> +#define MCCR2_DSETUP		BIT(19)		/* data RAM setup time */
>> +#define MCCR2_TLNTCY(n)		((n) << 22)	/* tag RAM latency */
>> +#define MCCR2_TSETUP		BIT(25)		/* tag RAM setup time */
>> +#define MCCR2_IPRF(n)		((n) << 29)	/* instruction prefetch lines */
>> +#define MCCR2_TPRF		BIT(31)		/* tag RAM prefetch enable */
>> +
>> +/*
>> + * MHINT - machine-mode implicit operation
>> + *
>> + * AMR selects how many consecutive stores to the same 4 KiB region make the
>> + * core stop allocating cache lines for the rest of it.  It is a two-bit field
>> + * on the C906 but the C910 only decodes bit 3.
>> + *
>> + * Some of the fields the C906 does not have also mean something else there:
>> + * bit 20 is L2STPLD on the C910 and AEE on the C906, so it is left undefined
>> + * until one of them needs it.
>> + */
>> +#define MHINT_DPLD		BIT(2)		/* D-cache prefetch enable */
>> +#define MHINT_AMR(n)		((n) << 3)	/* write-allocate adjustment */
>> +#define MHINT_IPLD		BIT(8)		/* I-cache prefetch enable */
>> +#define MHINT_LPE		BIT(9)		/* loop prefetch enable */
>> +#define MHINT_DCACHE_PREF_DIST(n)	((n) << 13)	/* in 64 B lines */
>> +/* not decoded by every core */
>> +#define MHINT_L2PLD		BIT(15)		/* L2 prefetch enable */
>> +#define MHINT_L2_PREF_DIST(n)	((n) << 16)	/* in 64 B lines */
>> +#define MHINT_NSFE		BIT(18)
>> +#define MHINT_TLB_BROAD_DIS	BIT(21)		/* keep TLB ops hart-local */
>> +#define MHINT_FENCERW_BROAD_DIS	BIT(22)	/* keep fence rw hart-local */
>> +
>> +/* MHINT2 - per-unit clock gating */
>> +#define MHINT2_LOCAL_ICG_EN(n)	BIT((n) + 14)
>> +
>> +/* MSMPR - machine-mode SMP control */
>> +#define MSMPR_SMPEN		BIT(0)		/* cache snooping enable */
>
>I think most of the comments in this file can be dropped. The CSR and
>bit names are generally clear enough, and the details are available in
>the XuanTie manuals. Brief notes about differences between cores should
>be enough.

Agreed, I will drop the comments.

Thanks,
Indrek
