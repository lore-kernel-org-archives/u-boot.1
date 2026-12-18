Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686E5606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PgC8IZLC;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BCIQ3mPv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C1B0A8232B;
	Fri, 18 Dec 2026 14:40:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EEucndVJTm9e; Fri, 18 Dec 2026 14:40:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 267728231E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797604854;
	b=buHAX7Fu7chU4aDaNJi0VQ+K5fchO8i3Bmyv+2B3BMkaFzH94A+ee/IB6wOZYjKfbkeS
	 Vxqph+aYajV4lYii3xSYiuIMQqaDZ/DFiLHfECXWCglyp8nN3yLI3dsPp56kL6Ow85w2n
	 1+xqvWNQkFmxGS3mFJL07STiGvnwY5PVyIL5kom1yUyvacFC5vYY8fxay5KGTkM7wZ5r7
	 8zBSNQH7Qo3+kkzRHZqNUITSTXYPP26gNUG/FcRZ/mAYceytL3lJUcFo5KpxPmj++8/bu
	 dOAYnvQ98Jl+aYbPPURiPGfJS3L/8DIgpI1eRKop/fVqhv95oOJMhsv3+WjozMtYktA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797604854;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AuAcKewma9dOlFS1rNb4ZwHMmYqj3tITUnKfQHAMRsE=;
	b=aFzaEg4yBRoTQPFgmvl7FA0hIqnHjvOyEQSIOViwG442cCd9W4rjEvOI6gWMhPAWx1/b
	 9bsJe3gpn+GDx3423PJPhUfxzPxElqNnGfzmiDH2HIHvX/Zjfft1tGOLtUKbkV5XYkQZJ
	 g3fZ+GV3ZID7jNq6kOVDOMJGWBCAg0Ipb8dSOeAiGNl3OWQz7rGfC2GLRDUAilT8ljzGA
	 ypf90YZtgaV2oZ732OtHvd+6WongSMuHEK+Y0luswDVdR0TSpkNk7oDjC5eAw+K9sqzWq
	 ef69/BO5sVyPQCYGyI/Y83EyXeV2NGsKChOg8sPsMI9HYDibvOOKY4ewFdiGq0G2SMA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797604854;
	bh=AuAcKewma9dOlFS1rNb4ZwHMmYqj3tITUnKfQHAMRsE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PgC8IZLC8LifGlYrfdVzgv8M2OOuNxmttrhSzXe9/r59qLZMzqPy4Ma+oiW+QauQO
	 XH3IMyq2mjrFGEJCc9R8IAks+5gEqT3fX5ds6TeEYta7AtVpCr7whOhiisIiIL0uJL
	 YgreyzhpxbyYH5a6FkWL10BlmS/LLK1n9V+5+BrXUWWV1SmrFteun74zuLXJdpjAMo
	 qyLHDijmpujnkz9OTrAby9/dcnb5Q22dQoj6j7NoLsi337uLK5Dnmbq1Z0U90Dno08
	 znmD3Ws0nBwbVguQVLcQdVXwbajEe1YOD//bHvoHgbe1+MuEYTFmAVZ+GK8mKS+DL0
	 4dhYp5VmUWw/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 267728231E;
	Fri, 18 Dec 2026 14:40:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 841CB169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:40:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 68FA9402CB
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:40:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WQLd7FnExVUP for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 14:40:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4667740128
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b135"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b135; helo=mail-yx1-xb135.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=BCIQ3mPv
Received: from mail-yx1-xb135.google.com (mail-yx1-xb135.google.com
 [IPv6:2607:f8b0:4864:20::b135])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4667740128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:40:50 +0000 (UTC)
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-67db23d8892so1717373d50.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 06:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797604849; x=1798209649;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=AuAcKewma9dOlFS1rNb4ZwHMmYqj3tITUnKfQHAMRsE=;
 b=BCIQ3mPvK+yemNJmuSNP18PKGJ/dnFdSeNpMd4IVfrp79wle2doRdA5ddTaNAMDjmJ
 XotCoOpDzmq/CRsnpA+DF8Wm/OpKw4mWYvVmIwx31noKS6SLSK+X486t6zlLYQWGPcdr
 Wq6IXZFDnGqAtqN9kKo+nn2EhOdacXfDNqUPsj179REQ2RU/m1QSh59Urzvh6RjR2f1P
 /Gt2jFaobWeQP0bcY0h/QjXEEm1gEQBR25h5bo9Yj7ZmsHRZBFriD7t4v1PDTEQ1OYEG
 pXjJQtclUpe2qOh4yMCQWeGv6tlTB3TmQ/KnkooegdQWzrn2DhMquvbCE4aeCGIiikbe
 QBAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797604849; x=1798209649;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=AuAcKewma9dOlFS1rNb4ZwHMmYqj3tITUnKfQHAMRsE=;
 b=i99PreNTI/L9faVCzQIr4loP4wnRhmfGt/VvSz5UGMYPGd0UFcfIhTWhCSRxRwWHxx
 AJefMnuQ7YCdwtAmTEN/c7kiD14QixMzTxQpaF9vAlwMs/KAUDOJQCrhVrvS4nwyqibh
 t7p4aC3gneLn/a4SkyzoORBgBRaX0QrWg2QeM9p1M5uRjk+9+kZeo1V3pxndTS3YrRwR
 oo9kqoF5r7C7UjOXHyCYN25XtiplnSSBDrhG1iqgBDbHh5LvVJvNNO6pvZB/tH+2CefE
 /JoTHZIvj8BCGciZTACsefy+f0ZaDFlbzgVEa5XZFlF/h7pvrI8CUEToEEeQL6yelkOx
 s+Hg==
X-Gm-Message-State: AB4q+uFN3JY7EAUiRRUZzmjoCAZm1C1Z87WztZ3CTShxGCKbPqPtztBj
 GAXSaMlzDaM88F7cfND5w4Hnzysy/ZLAR7/sH2ks49F3J0HYBQEX06KrnbuI4+ZTX0QkQ8V7Dbh
 uUhBcUhtG34cWH4keAVRpbsW0gFRFcQxOHB/sNFsv6bHSDYDiQ3p2IohZNQ==
X-Gm-Gg: AZFdTZeujGokHh0YLv0BmrHzq6q3P3KWI4mEAEsSEMrdgJOXN58TAfLIe0UyZOmNfyb
 8V2jpd64ZSwnVxXw3qVV1zqToS/9oEDRJdQtu3pw0SypxHx/sVvt48jmHtqzgB4Kz4LwcaHjHw8
 zGlW16fXlBTRcPnOyXQnQir8yH7Ao2tRpXeY3hzSwvcInzgVISOfpD796vt8qlFnhkqvFNcViIK
 NI2Pb/gM744Fp6StaCLOdPlnjlH5XMsCSTZwkjq/HEvki23C85n9sbtmgv1L6jCDv5lyHWE+khi
 pI0Wn1XfAOns5cVShw3wQjWNQR4FRabcEmG4yRaXvhf1hbc4YkgpaKtkfgQUTduF9EV4G9Vom/L
 dCR5BoHpaJZNDXLaN6uuFRj9+eIdngthfb7ZckNLWlZJ1cDEa44+ngW78iDbRTeuPiEi53l019M
 H0Pgynesh8Fu+UaJCY2OJMepocJTQihDDHbu5Ft785Jxh3X+p8EYDEDnEPJBiYEVCiz5NRIS6Bk
 naW0nsrBV5/sTDeeEeqrtgPXflzAFoQreGRAIsbakYhnVqAwPWVZpehkyoGAjXZpuT3aAqO5VS3
 /c+jCSRTAg4OgBP7rGa5+XPCpxUsBlpLxOLMYDkzaMC/GK4m274ftJlqh8/hpSAfZ93xagt7fba
 rOJRoT7bqvvPfGL7F488fyTjSFeF17KJdJUmmO41tPRE5vpZxcyMjErtEkLfYu0prSKyEIPzjfQ
 uvKyrxsCjUjYVxrlILy9Je9uqF2i5X4oli2EUw0WO7jaOuf3e1mEJBH3x1YFWAOyCqMuHlanorY
 KSQKRL575PqCQSpH30=
X-Received: by 2002:a05:690e:807:20b0:680:abe4:d19f with SMTP id
 956f58d0204a3-680cf951122mr782896d50.58.1797604849375; Fri, 18 Dec 2026
 06:40:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217222424.834621-1-raymondmaoca@gmail.com>
 <20261217222424.834621-9-raymondmaoca@gmail.com>
In-Reply-To: <20261217222424.834621-9-raymondmaoca@gmail.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Fri, 18 Dec 2026 16:40:10 +0200
X-Gm-Features: Aa3M54oPZTsN-ZykqwElK5XCfqgTClkfbFGex1WzKAZnDaCLFiUIT3xdd6nRgT0
Message-ID: <CAC_iWjLvmbj=vt8de3OpZ-=j6Viw9ZC8Pb4hi_GkEBV4Ci3_3w@mail.gmail.com>
Subject: Re: [PATCH 08/25] arm64: Require native hash contexts for SHA-1 and
 SHA-256 CE
To: Raymond Mao <raymondmaoca@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Johan Jonker <jbx6244@gmail.com>, Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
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

Thanks Raymond,


On Fri, 18 Dec 2026 at 00:26, Raymond Mao <raymondmaoca@gmail.com> wrote:
>
> The ARMv8 CE routines access the state in U-Boot hash contexts.
> PSA hash operations do not expose that state. Follow the SHA-512
> selection rule and keep CE available with native and alternate
> hashing.
>
> Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
> ---


Reviewed-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
>  arch/arm/cpu/armv8/Kconfig | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/arch/arm/cpu/armv8/Kconfig b/arch/arm/cpu/armv8/Kconfig
> index bcc850b1bf5..abc936f2a6f 100644
> --- a/arch/arm/cpu/armv8/Kconfig
> +++ b/arch/arm/cpu/armv8/Kconfig
> @@ -213,10 +213,12 @@ menuconfig ARMV8_CRYPTO
>  if ARMV8_CRYPTO
>
>  config ARMV8_CE_SHA1
> +       depends on !SHA1_MBEDTLS
>         bool "SHA-1 digest algorithm (ARMv8 Crypto Extensions)"
>         default y if SHA1
>
>  config ARMV8_CE_SHA256
> +       depends on !SHA256_MBEDTLS
>         bool "SHA-256 digest algorithm (ARMv8 Crypto Extensions)"
>         default y if SHA256
>
> --
> 2.25.1
>
