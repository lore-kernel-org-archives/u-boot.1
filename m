Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EF8606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 09:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XW1XuZMi;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EyLdgeCI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 398B760B3E;
	Thu, 24 Dec 2026 09:30:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6NEhkXbP4eQ5; Thu, 24 Dec 2026 09:30:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 375ED60B16
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798104653;
	b=LMgAS0+sN7hsFEegNxXU3elE+/F5ZO/0r5gMxWiRinGG/+98YHsh0KPEWZnYT1zCY+bR
	 7KFmCm4TNfki92wtk8ETUrqYfxaI8ML18OVuXs/1gu5p8OCR2UCOgkQKdRm/IummPQ8Ax
	 31KFVsLNOvK4pObxptOojhBW/+n70+6uTTbSwwa+uYmVa1a5O6HnGpJYSN3wfUekpybmS
	 shslJcXmBQYzqYdY6o1rZKYGo6ejTajvSpVUPjstr8LIpVf+ye1TeaA2Vrw9kbAy/BCn9
	 31cl+KS3rRfEfX3BVoC+wAG4eF8h/HLKsklkzef3p0pdRn1q7wqKdtnncgWXgRyuUUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798104653;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=IQFwwDxxgiFoJYVJEHmmqM5Gv8h+XLlBWafn1vCxwng=;
	b=McC1dgXExFhHMsbzBxR93mSnruNI6hxkKnOHHxRsKxy9plWKJcvwTK54d7dXenbOChGQ
	 FwRtGAgty3CBzndQ1dOtFlxnv+TpNzOgHcGC/P/iTZeKWq2mAqYEgQjg7o0xrwz965WRn
	 qcTZ31Td6777j4hQSkoNMJCwA/jSbhLPnV8sh8j6mvM8b0gs+gI1NlmLcDxa7uTgKnZZ3
	 zlq4bB/Bvq7989rOQuCKkhtwbZ2AcPv5xRyVLc/y3Ra1nIQeXNH4GntuVrN6a2Ta1mE+P
	 ua3at8a8ifMFv/crj4AMJr3UNYxdA6Twx2QLjzdvt6ow+dhJ5TrQDtBqO8cP+aGY1FQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798104653;
	bh=IQFwwDxxgiFoJYVJEHmmqM5Gv8h+XLlBWafn1vCxwng=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XW1XuZMiQAsTZqI0f77LyfaouA44bx7EU7oon/d21UyZDwRFjmf1TjU1ruqruejjG
	 7sjN3THcwUJold0kDn6J/Unijqp9irGtFlhHo6LFhOBP7l7o0DeGv8Vnsu8j4dBRcI
	 4Fr2cG6m9xlTQr16nUzVLSyk0ezGWc7zF9NKSZrzEpij7c5jL2uguqw1uEvPIzBPG6
	 OHoNa9xLpM8O1i1Jc+HQIPL9zVD10h4tNNvfdcIGyJGWJt/vkyjW4FK0GZUsIc9HWu
	 cmbp2ID4jkmCV2ohu96y0vsnUX6leQaTZ3mvhdFLJYIhjwDsN/29/ESBoQj8MmxfNO
	 IlZUI/kBUEJiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 375ED60B16;
	Thu, 24 Dec 2026 09:30:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B4E031A6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 09:30:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A6655810B1
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 09:30:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k8EibNjpkzex for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 09:30:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6ED1B8108F
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112d; helo=mail-yw1-x112d.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=EyLdgeCI
Received: from mail-yw1-x112d.google.com (mail-yw1-x112d.google.com
 [IPv6:2607:f8b0:4864:20::112d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6ED1B8108F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 09:30:49 +0000 (UTC)
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b90daf44d5so26961877b3.2
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 01:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798104649; x=1798709449;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IQFwwDxxgiFoJYVJEHmmqM5Gv8h+XLlBWafn1vCxwng=;
 b=EyLdgeCItEszvzDKZkNPPo9w2PO04RlNKD6KiQaPXG2iv/R+3xBOmTKJ5VD68HCpxB
 2eEzWLwJcHVLvfUtGZPZuup5Mk4GTgfdfF8OXGuLsWGpkBH+VwQhcdVOHGYgvicKtR8U
 PJd5yRMtEQ2EXBqkZubPv6nE5mrJ1wpji7B4LzsKEEed9PZ1Zw0i1KPYjJL3Gq7YP/EE
 zBV17PnEETQ455fmcfmOTyWUQ9OVHeQ3SSPsTsBztLnU+CZ+oXeloboZTnJZXmpoQHyx
 xbfjIAS4cGQDTBDIlPnzzH9fz4o88fA7gI+XWHnEhvo+bFupkzg1P+ZDfIx+mUrdgaj2
 jZYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798104649; x=1798709449;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=IQFwwDxxgiFoJYVJEHmmqM5Gv8h+XLlBWafn1vCxwng=;
 b=ifW9qeF9IbCXr2ioSKvV0ODP3VNp/6sWTpnjVBTLCWI0RfN2PwXCruHlrpERs1A+ox
 m6uxtcQd8hgBNkJeAzi8xbrnFAQDhbEhvB9gG2eVMjb9WFCBN2JiZRNlsrwUsvVy3SHD
 wjgcwIhAz5y0PIFTqahTl2owW90NLjFmiamRMlPZb6Qa5cQGrmj2YwXrxPmg0RhWuOit
 r7+NMU9PjHI/bQaArJRPqWJbgjTG0SG1F1PpatstdEVN/89iNGI2OYsFD2TcqJm+EuFB
 75/XFw/qBvLRVnVDSUN+UrbWsnXAUY7nNCO2ey69xZZK/NrCTuu1E2uIBkeELRYmdKfP
 PtGA==
X-Gm-Message-State: AB4q+uHdcNyeCvO3CpEHYSr7w3/PVX9rF7fM//HwSoVsKMoTM62Z3lfL
 e5CK3YHaNxCrhN94a8gNSW7LrQ1hAW1Eru2xQhfDcoth5SeEoBaYby2VFmJqyMsOPzUi2SQtt1s
 U2V5mgu5SMAeUs5rgaZmp5k0VhNmR44G7ll/2EcP9ug==
X-Gm-Gg: AZFdTZe1GdXYtR+U5LPnLGhXJxxN6P32k5gRQGfSVrYKa5v0TUFLyDP1fP5m/udYtHS
 Qr91+n8PJPod3XOziqmPcWO1ytzMnIHXhADMqvJMKYJK/0rd7gK1Xg501pnxY+l9UlhDDLiC2kT
 pJ6045kXJiKuaLhqj86SIvHdjf5FenahBQISOQIzbQ20y6Vc0RuIvhzYxyqVpDqbXUjKN7/uWFp
 xpdxpPvW2hffarzi71CIAJ2B6bWFPav8EcLgySk6dcOfWrJBm5QWiexg6w5EAATIpP4HYmD2GJf
 QBTsmM1THavPbE0+blnGmls0gnJFCiq+Pw8A+HXqIGU9wGpJSTPJyI6ldOm5sJTJIbpeoypd1uY
 lY/dgOPCE3bYTlZlpegVY9hT8zLcDcPLd00WVoDF2x3dkgxru6bNgsoQ4hB6w2qryJ+8FsXxvZY
 cyJYdhsBm8/BhP6u4FqWV4TWAXSX7f55FXlu2jMu45tHVlesoICaSYPjX5eR2nvHeRoiqmecJHK
 OqFpTcx+dDMYeMofevDdI5bFH7SDk6/cd8cNfpTq3bVNWxn0qcFKvqsmqU87gOxTtR6NERxUpcp
 ygOWc0Na1WcuFLlB1Z9gtbqazPgQUR+3DOE+QO6ijYc+O5iqsjH3vDB+FC69MFAxInK6/tvzU7X
 +5tOcUkkexAoLzBNWV0QoneoT47WuTDYJRu7Uw6PgdQn3Qxwu5+ubstXxuYn/2tRKrw7/mo8mkX
 rJ8XBk+2u+R4nFEi+t7IaWzDCyYFj2X/3aWnmYL6NQa4AS3xmi2qLZef3d8aJlewNAcoFIB5vXv
 4Su8q6pJ61SAl9r5g==
X-Received: by 2002:a05:690e:806:20b0:682:240a:76b2 with SMTP id
 956f58d0204a3-682240a7d40mr909088d50.19.1798104648747; Thu, 24 Dec 2026
 01:30:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223-efi-capsule-key-dep-v1-1-7b1300549535@flipper.net>
In-Reply-To: <20261223-efi-capsule-key-dep-v1-1-7b1300549535@flipper.net>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Thu, 24 Dec 2026 11:30:11 +0200
X-Gm-Features: Aa3M54oceLYsl-KCDE73AFSqUYPlGU6V157YL_JcHK0D5cOJa1EI7pZCvbQIo5k
Message-ID: <CAC_iWjKa-UcszwCsiuKoVUsL4uwkZFL_cYGRywEHr9bWrV0gEQ@mail.gmail.com>
Subject: Re: [PATCH] efi_loader: Make efi_capsule_key.o depend on the capsule
 ESL
To: Alexey Charkov <alchark@flipper.net>
Cc: u-boot@lists.u-boot-project.org, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Tom Rini <trini@konsulko.com>, Anthony Pighin <anthony.pighin@nokia.com>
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

On Wed, 23 Dec 2026 at 16:39, Alexey Charkov <alchark@flipper.net> wrote:
>
> efi_capsule_key.S pulls the generated ESL in with .incbin, but the
> prerequisite sits on efi_capsule.o, which only refers to the
> __efi_capsule_sig_begin/end symbols and does not need the file to
> build. Nothing then orders the ESL before efi_capsule_key.o, so a
> parallel build can assemble it before the ESL has been written. This
> reproduces sporadically in the CI's sandbox allyesconfig build:
>
>     CAPSULE_ESL_GEN capsule_esl_file
>     ...
>     AS      lib/efi_loader/efi_capsule_key.o
>     ...
>   lib/efi_loader/efi_capsule_key.S: Assembler messages:
>   lib/efi_loader/efi_capsule_key.S:14: Error: file not found: ./capsule_esl_file
>   make[3]: *** [scripts/Makefile.build:345: lib/efi_loader/efi_capsule_key.o] Error 1
>
> Move the prerequisite to the object that actually consumes the file.
>
> Fixes: fd58c275f6ba ("efi_loader: Move public cert for capsules to .rodata")
> Reported-by: Anthony Pighin <anthony.pighin@nokia.com>
> Closes: https://lore.kernel.org/all/BN0PR08MB6951841AE35F95A242553D91837BA@BN0PR08MB6951.namprd08.prod.outlook.com/
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---

Reviewed-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>

> CI for this patch: https://git.u-boot-project.org/u-boot/contributors/alchark/u-boot/-/pipelines/2577
> ---
>  lib/efi_loader/Makefile | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/lib/efi_loader/Makefile b/lib/efi_loader/Makefile
> index 567db518a8fb..44f510f7f11b 100644
> --- a/lib/efi_loader/Makefile
> +++ b/lib/efi_loader/Makefile
> @@ -93,7 +93,7 @@ $(objtree)/capsule_esl_file: FORCE
>         fi
>         $(call cmd,capsule_esl_gen)
>
> -$(obj)/efi_capsule.o: $(objtree)/capsule_esl_file FORCE
> +$(obj)/efi_capsule_key.o: $(objtree)/capsule_esl_file FORCE
>  asflags-y += -DCAPSULE_ESL_PATH=\"$(objtree)/capsule_esl_file\"
>  endif
>
>
> ---
> base-commit: 904d52b8cc8ae5e7983fc2a328a1fde200702c93
> change-id: 20261223-efi-capsule-key-dep-fe5e2e7150f8
>
> Best regards,
> --
> Alexey Charkov <alchark@flipper.net>
>
