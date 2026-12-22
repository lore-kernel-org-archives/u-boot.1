Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109CA606A691
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 08:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jUsiJA+Z;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yoP0g2zI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4C13C4060F;
	Tue, 22 Dec 2026 08:14:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x1GcEciEMh4h; Tue, 22 Dec 2026 08:14:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 802CF4052C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797927242;
	b=NEEX/TwtNlFSSqeKfhmu1gwM562iDBoaTif1a1OEYQNcCSXMttmawKIU+nb/UrK6w2tc
	 gzaUlwjWcKOUfWicLLlC7YRGxx919qGwKxzr3sk0Hwtfr90oS/LhqShu6aLy1z8MQs5n5
	 2GBnrO4si62gWx7bJDjncwJmLNAV2GywS5TbvVSdXlnTzAuZZC00wVS0AetzwI7gPgUs+
	 lM8LoQ0g2e2irWjjJi64m4r0hbl8rYBCsEt1vH/SANqksFkFD/ZJHeo+fIAFOSRy40XeY
	 KBpuiwmBQsf5EYyYEWXkgidlwb+zNni1xznogD+9g4V1A9LuCxNclLilc8M+meNtjVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797927242;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=nC4hGBRptEi5tCpVp5TorrIj2SgyPnNdhBD7WpXmoyc=;
	b=MeUdJMnHPfhXZ4wi57TiKJOPwkjMD/7YrQ6GGFY5P3DabuWL/Btc2L1Py0tWx1C9fs/Y
	 7l24fhYkSF6oN1T2tuPIPDRyBIZJ9FKVAPpRZZf7w+UUaQdwLCelrs++CWyQMT+iVYYfq
	 yUUsDXMAxkQCqpo+MeVu/Ao+6fJoZEp6OzMaf/PwBwgy7clULfo+cELksncv6IFT+ghIS
	 S4eDV+EqHSskUYGfx4UHIxiS3l/Jfr/IFFl9A8qgk5gdkC8BpBgFd51A3sLBKwYxe9oKT
	 AeOlRqu+ZAFPvI3mvrfWmkt+3Unf7fPRfqlj8SwvKybYTxqshoPQVMdN5tjbVteWkbg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yoP0g2zI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797927242;
	bh=nC4hGBRptEi5tCpVp5TorrIj2SgyPnNdhBD7WpXmoyc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jUsiJA+Z7Cs1kLepOG0udk9XWa5hazfXzgom8vI4ByGEFvcPkT+Fc5r1TaDyAmyPN
	 XQXEy83YIDIw/CHe2YhpqLJqlXl2r+14qyXWRtZOSH0atq5qVT8QbdG65ocpjQKjQV
	 cBOzuEAWKeyjk7Dzewiz2wBh9S9Tog0uEPbuCnKkBo+S5Uz1xcD+GBXZl01wVH/qx+
	 mLdjGCGOYgTeKmcxkAnvKkvM1RjyuHopMaba6GhIVTDwWRxIIeS/Pcib/KNt2tWzqi
	 OzOar7No7gOJy/aOvqm7lt2UOiztUyFkfnOjc8Xox0yxe+OL2HoTVudUXmEK3ML4Pz
	 ABGPUoxhNIwNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 802CF4052C;
	Tue, 22 Dec 2026 08:14:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 306DE2F5
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:14:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0D7804052C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:14:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PH9Il7j6lLRt for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 08:14:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C78B740515
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b134"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b134; helo=mail-yx1-xb134.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=yoP0g2zI
Received: from mail-yx1-xb134.google.com (mail-yx1-xb134.google.com
 [IPv6:2607:f8b0:4864:20::b134])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C78B740515
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:13:59 +0000 (UTC)
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-681ed7a1f78so546636d50.2
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 00:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797927238; x=1798532038;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nC4hGBRptEi5tCpVp5TorrIj2SgyPnNdhBD7WpXmoyc=;
 b=yoP0g2zI21vzbzFtHn/J+vwq+IssEZAoZOAbCZa3LT5RHZTfpw7qrUZLSwFeaARtkJ
 TbLJuZziqWxl+FJHxM+4qBNPZaF++AZQUSdyuk/VfQnI0uL+coaSTW6mNVJHiRlDwjIX
 dqf/6RrmxtBy8aBHS1C7FPsv58G029cder/P4wkUoGM7xyi0lbffoPKLbvKtnxVAhksx
 nEqYfyVFx0zg2s+GizCwuEiyNfnFlmJNfpJiIpBbYpqNapwNI0u19ep9WkrHe9yWhDiA
 1PG7dRQQhqbxyXnwQChJMYnxGpvugp6PJXEQxTgOT7Yo6ZZl5IDSyHqYPMgIWARFhtC/
 NRQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797927238; x=1798532038;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nC4hGBRptEi5tCpVp5TorrIj2SgyPnNdhBD7WpXmoyc=;
 b=ho2sZfO2LzeBqbLOj6hRR9XXER97Gg6fVZBA7pQ/cBWQWvwMhvHsWIbWC61Z4nEwhX
 asw45sD5BptAYwgcwiQ39t2oBAJhlP96SmCGoHWbtXSBjFMUH0/36nElWsIITnIVhctS
 h0sB955y9vobn8HtHi49I1cUp6MPUkujceZoNzgEwB/54UHjqfB69jpXMuVixIZU48Bl
 Npfg7HK13PCnZqdbueY0Ae0Mby1qMbWuSkcfDRrklXt0KkW5qW9KWURgzUs3/iur6jJQ
 R3JAHJlKFyZKXcD2S/t7V5f22HXyvnJfkHSXNNkeP65unzMk1zQgFM8yUFgZqwwnrGND
 bHNA==
X-Forwarded-Encrypted: i=1;
 AL+hErHoEd44Hw3pnT/38yBb1BpbryQmgpNyn3+kZXs1IvfoKa3P7ZOB7qhLq3L4wK5ZMjzGfER5vmE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFz115B3YtYh3MtAVVZbpAdiYArHsQaCXspwmzb7eAGx3JOdzVO
 49Y7ti4OTNvAieg8M/MZohtrjpt5loR+oYjlMYZlD52tuO+UYrXbFNbgufHcbUrwpMA3Rh61c0V
 jlhGEi52b6CgNjy9O0XvE7m4+G8u2qxhE04+MHg+IYg==
X-Gm-Gg: AZFdTZcTnKUOtefbaf2CA3N0Da7dB2A9BbfHcoYSjzoEBtT7BzJidAQw6i0u0ux0XJh
 QEPhJE+33PeOmwA26gIxxG5Msp3OgalgtIico3yVJ22LEITfBxzOdSj3bRgGeU2MZxq3dXGIsKd
 zAVcJKxyH6Rc4+Y6QVTL58bhbulDtwipjO54sJt4xDI2SttjbjyYgr+MbcfW+h076/akuaYjIqP
 HkeO5zmPEUSy9mJpRzu5Yjt03H8FvwVdQjniLYco45agAGsjSxGYpZxHWYgYf3/kK4oAyLL+bxt
 hnwTptfsH5Og5LnP6kex0Ki6BRI5bjpwoyUUBFQeJHqwhqGKF2Nn/RFHfX2E7aYp0q43uibWOMz
 8wu5O0rwSy4s3+MQ42SzlgsYKJ9vqGm/iWk9o2ml7gIXAadprKTOnwWHPGNB5WjjS9debmAIkXx
 fPZkZ4neKdB1Lquftfo2fuBXOl9OJ3M3+h95+ZYy2D9OL22yNuYz9GYRCs4zfSUmM1dqStwyID+
 FjtRVhcMmHAi9B7Q57GN4dE678SzKLoTBmd2RdAEV9s0YDFSkJeIktt7bzC9AGrykp9UsHFy+3H
 wqliNIw0YSqa83z67kBiRspdqL4I/cqGil+cCPby9wLgWBik7YK2TF3AEP7ENt3cQbzxLnMkuGu
 B3AYTJPstZeYAHVyfUjSsxMP65tksZUhnnQaou+z9aNQaYVV5hl0TyqQrH8n8Lmo/zVbP919Av2
 7HL1HGmpaEvjZLve5BXWxTvHVgsTF5+/scCseSLt6GxoueNX5DHbiAHVPvtHMosPAh4Q5D04S5r
 dR0TySVVEsQt6e2TF/gTYmLJm0CYMWs3jFmUgOmgw==
X-Received: by 2002:a05:690e:1502:b0:680:811c:b738 with SMTP id
 956f58d0204a3-6820eb2d0f0mr362474d50.35.1797927238097; Tue, 22 Dec 2026
 00:13:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
 <20261219094219.1582403-4-ilias.apalodimas@linaro.org>
 <9a25de0d-609f-416e-8904-852dfdcbf8d5@canonical.com>
In-Reply-To: <9a25de0d-609f-416e-8904-852dfdcbf8d5@canonical.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Tue, 22 Dec 2026 10:13:22 +0200
X-Gm-Features: Aa3M54r1F7cPEe5st3eb3P0rqSL_G45KqKSnsobvbW-EM8cFFb6Wr8AZrmZdvmE
Message-ID: <CAC_iWj+TkstyEPkA4-WRgwY8+FQsj0jZ2VMv1WfedS8d2DKWXA@mail.gmail.com>
Subject: Re: [PATCH 03/22] arm: armv8: Move the SMCCC v1.2 call to its own file
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: trini@konsulko.com, u-boot@lists.u-boot-project.org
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

On Tue, 22 Dec 2026 at 09:24, Heinrich Schuchardt
<heinrich.schuchardt@canonical.com> wrote:
>
> On 12/19/26 10:40, Ilias Apalodimas wrote:
> > We are trying to compile the EFI runtime code as a standalone .o.
> >
> > Split the smmccc functions that EFI runtime needs so we can
> > compile them from U-Boot proper and the new RT efi .o.
> >
> > Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> > ---
> >   arch/arm/cpu/armv8/Makefile         |  2 +-
> >   arch/arm/cpu/armv8/smccc-call-1_2.S | 62 +++++++++++++++++++++++++++++
> >   arch/arm/cpu/armv8/smccc-call.S     | 51 ------------------------
> >   3 files changed, 63 insertions(+), 52 deletions(-)
> >   create mode 100644 arch/arm/cpu/armv8/smccc-call-1_2.S
> >
> > diff --git a/arch/arm/cpu/armv8/Makefile b/arch/arm/cpu/armv8/Makefile
> > index 8b236c71501b..050a8063990c 100644
> > --- a/arch/arm/cpu/armv8/Makefile
> > +++ b/arch/arm/cpu/armv8/Makefile
> > @@ -25,7 +25,7 @@ ifndef CONFIG_ARMV8_PSCI
> >   obj-y       += fwcall.o
> >   endif
> >   obj-y       += cpu-dt.o
> > -obj-$(CONFIG_ARM_SMCCC)              += smccc-call.o
> > +obj-$(CONFIG_ARM_SMCCC)              += smccc-call.o smccc-call-1_2.o
> >
> >   ifndef CONFIG_XPL_BUILD
> >   obj-$(CONFIG_ARMV8_SPIN_TABLE) += spin_table.o spin_table_v8.o
> > diff --git a/arch/arm/cpu/armv8/smccc-call-1_2.S b/arch/arm/cpu/armv8/smccc-call-1_2.S
> > new file mode 100644
> > index 000000000000..09672701a10e
> > --- /dev/null
> > +++ b/arch/arm/cpu/armv8/smccc-call-1_2.S
> > @@ -0,0 +1,62 @@
> > +/* SPDX-License-Identifier: GPL-2.0 */
> > +/*
> > + * Copyright (c) 2015, Linaro Limited
> > + * Copyright 2022-2023 Arm Limited and/or its affiliates <open-source-office@arm.com>
> > + *
> > + * Authors:
> > + *   Abdellatif El Khlifi <abdellatif.elkhlifi@arm.com>
>
> Could you, please, add a sentence describing what this file is meant to
> contain, e.g.
>
> Helpers for SMC calls following SMC Calling Convention v1.2 or above.
>

Sure

> Best regards
>
> Heinrich
>

[...]

Cheers
/Ilias
