Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF0F606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 08:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YjB+iXi5;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f6Xe842B
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7DE0480DC1;
	Tue, 22 Dec 2026 08:47:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZNOSpVDc-8YH; Tue, 22 Dec 2026 08:47:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C9ADC80DB9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797929275;
	b=SFRItqANMJYfoegWIOw6wAmCIlJvLZ0ZnYAFf6p6IagSaSIpJvtJAr3K+miZbGc+bkul
	 VaG/n/bp6CN+wNwrn6SwpYL5+6QO0e280IC0g8uGJqVM8eqTStmFpuzZPEocQNwzFTMqY
	 Je2tCO7yFwRY+fQIqQfnkkyUvlVUD84FAFBhKo3V/ceTXIaY9FMN4m3umqFKK2d12XW1P
	 Iv3CT5fP+pZnHiygeRq1EUfffj7B/nZPJgLDhgjza666+gHpX9JBKsELnBjMZ32/R/rEI
	 ODlB1Ikcx5Qew6DqB/+c/eZ/59Ih3ijqhSAafsKcBmpzjnXh1AbmJIGR65FeLoJQSDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797929275;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=57pCVnmqwY/p6B3jVgqvbCfUqidAaiIoHIphYnJ69ss=;
	b=X6sYhA/zt2xb54AilSSwWI7nFf9jgy1oFi6kUYCFTVh7qMrRXy8gBMa/mg2hkUTPbrgo
	 XSZGjYJDZs3WJy+bFPf6jWrpS+x3c7kI2xUN+KkY7bhr8EoSLLqP9iiWOM+LktxrgQfzJ
	 xyEu4zKT9Caobb4SyCnb0vaOzV95+BUUumTOVLI5inugV/YWzsQWcHke/WnRJ1kcnwroq
	 X0AqkzXzvXdquB0b4ERekIIoVItO4YmkUDjOJior0d4+hQ0FlWXnlJES2kUzyTEs7FMI2
	 JxWcZvSry0SfyXvlvfbZxSsvwQL+ICqow+hJuklN5AGG/KOoDqWlvaa2EGCGIlPlgrQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f6Xe842B;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797929274;
	bh=57pCVnmqwY/p6B3jVgqvbCfUqidAaiIoHIphYnJ69ss=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YjB+iXi5WHCv8v8y77PX0PBvmHdHwCiij/7ixZvsRWOdxeet/+dVoFdGsYrfvj9Vi
	 F5aX6f0h0c+XTDLkip7h2EuiRB1QBpGes97YmMjaJlbfgC8bz/IdyV099ms3YqaUSb
	 DspbehZrd+aL2r0Mbk5OmgEFlrzOip1bujTJL99rBaIS8b4zgpxyJ4+s2R1aazX5j1
	 qAC6MHBfJA2JcZyrzMe9ZU6jiuSGPvK57QSC/RpA9sTnYV72In5oSQyk/RayvGH7z9
	 a7GL6GYPBPXdqYcruA7s2zWt82pLxr3q7No5qUAGd15cG7UQXzHWvqkiuKCxZMkL+4
	 yR0TRzxKES25w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C9ADC80DB9;
	Tue, 22 Dec 2026 08:47:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A51A7105
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:47:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 966C080DB9
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:47:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vrPB9yXVL1dT for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 08:47:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BE2C180DB8
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b130"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b130; helo=mail-yx1-xb130.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=f6Xe842B
Received: from mail-yx1-xb130.google.com (mail-yx1-xb130.google.com
 [IPv6:2607:f8b0:4864:20::b130])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BE2C180DB8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:47:52 +0000 (UTC)
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-681fe3918beso584627d50.3
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 00:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797929271; x=1798534071;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=57pCVnmqwY/p6B3jVgqvbCfUqidAaiIoHIphYnJ69ss=;
 b=f6Xe842BcQdhpXxnwugR7rYwjGa5vh+jy8FaQgNDXadrWtDcVJe5wJ+ePNagIcOEwB
 gJDOx1yBsD2kpx9KhQQTAxgm/iYP9ngT73X3BvLquIKRt2Mw3uosRX5haJX069gKhzfT
 RU5d96MvZDotmaGJ+FZ6pVpfzy6+PAlFvQLO7vd8FuY6vKTU8qNaYh43Y6W+WLVBL5E1
 B8e4IVDI3S7dDNp+CABr0pf6FQz3VgbAqNGWbQ8ivir2igUhHlnL19BCy5qZ0gwgaLZ6
 Mq3L6QnGtKaIUB7bKAkO2Km1cFi1QOFFTM7dU2ex0eBi9kV4/4LAzXwPEdKmj0z+Vg/N
 e/0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797929271; x=1798534071;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=57pCVnmqwY/p6B3jVgqvbCfUqidAaiIoHIphYnJ69ss=;
 b=NqY39NDEHuEloUzDR8QdC8M9Jf4EQdfuLeLetQ2BYgNaiwL2ZUjmqGxVQsgHxTDDAt
 Pw91QANwyC8wHkxlTC86qFRlKZv1wWYn8eHmrjfyP/1V9N/DGlMjx7dfBx8gH9n7d8Pe
 Kf6tyWAdiSNG6iDznqEbS9PQ032kO2Sq0cNhy17o+z27tgi7lIswcXV+u1KmSQu+8ZL5
 yv0v2GUcTwLml4iaVz/Iq4foTqQtpo2/zxZ/jW9ce0Zkou9VKPeyPxO+WKnxJc22956M
 A6kwXwBKh3TTwSlrWRLxr1ulHFJ9uYxEpelIyqMdkMHmj+Uhaxbc7lkwQqsS1MDfKIGK
 PtLw==
X-Gm-Message-State: AB4q+uFll0U0Z5thIg2CRWZb2zdSHTiqKElHk7qSb/WPGSee1/NYckRG
 4VA/G2LDxK6Vf2iXBYNCK98moRG0VtM0TIF0bwXZkMz0cFCcwB5xVjhldPLXFOSe2p2aDlLVT/W
 kQwadj2K3c/TzmmKHjH/WUC0RIlbZqdM95+Bc6Dkqew==
X-Gm-Gg: AZFdTZfxcp4dnAIblx+Peucke9ft40PfLAhmNE5/PeCBFEdlgmlHBS+SMdeeJ1ioIRZ
 F2tgsFdVrCbAUsH4TEyfGR01yiOqEzL3aTrRn9B2mDfa20HH7jpH+zasHd6k8d5merR2Mjc6bgJ
 eClEUnV3zINHNYogG3/cxMa+xqMJnHrFXj3ls2P9O+N6O3yymF76jOivUYGflrR9+WZeJaMXQga
 +oaQTG0SsBjFgoqOrIk4hZ+IHDfzrSfbAqP15PfoFt1NYtLX8QQETdxXynNNgT8aoaUfNY9lR1u
 dPfO4LkcsiYPXQrbVj/rXlpW9/8jresLgptaVNtEoq1+3LqpqxKrHXLLuorO+TnMu8YQDGq/6xN
 1utIAp8WbtO1L1+8ozq409LPDhxQ8sr+DaRHPIGMJjgb7P/oSnmRoeEl6ts28e5KktdcfM10s00
 zcjOI9+bFU/KswvF3Fzb+zqEj6tEnYauYc0BJcPrtdkmhCZISliqR7UuzfnSFtQDr1ysta78pzQ
 72JcuDOpwGM9RwVmibJNSW6M3eowuzJ2UyAk17DEK8Pv91v7KZGJEYqv1Dl4wg2pBtM0ndeVGhP
 KPhbGOA5VlSrmF01EtIZA8Q15kvO9FuOABxWmbkXGLinUWiFMUqBO0MajfNRIV2G94Xe4wpllgK
 MvAxfiuOgLbNLcXYC60PieIhzl5+2gn3a6sudqTrOxTLAC9NBesi2M9fi1Tg8nsR1uLiGJ3vpxr
 qHm8FkPAUtfDJxzOEOwZ4wL935os+uX+zQm6gxwBdUWoMxcgTh96twQyV9mq3dU+/Gx4VTx9bFh
 ogOswf6PGHWawT3xzNvog==
X-Received: by 2002:a05:690e:4089:b0:67d:c5bc:c2ad with SMTP id
 956f58d0204a3-6820e98f8b0mr495475d50.11.1797929271022; Tue, 22 Dec 2026
 00:47:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
 <20261219094219.1582403-3-ilias.apalodimas@linaro.org>
 <f38844c4-4055-4a37-adaa-078e5e1fa748@canonical.com>
In-Reply-To: <f38844c4-4055-4a37-adaa-078e5e1fa748@canonical.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Tue, 22 Dec 2026 10:47:14 +0200
X-Gm-Features: Aa3M54rCU13GgWTFSmQd66fAZbqwYArsL3w8OfgWN20s-hSCPZLKI57wV072Ueg
Message-ID: <CAC_iWjLzU55Yws9zuiuJCKNK1SdzOKH_G55MZxCGyiLeyX-h-A@mail.gmail.com>
Subject: Re: [PATCH 02/22] lib: charset: Move u16_strncmp() and u16_strnlen()
 to their own file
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heinrich,

On Tue, 22 Dec 2026 at 09:19, Heinrich Schuchardt
<heinrich.schuchardt@canonical.com> wrote:
>
> On 12/19/26 10:40, Ilias Apalodimas wrote:
> > We are trying to compile the EFI runtime code as a standalone .o.
> > u16_strncmp() and u16_strnlen() are needed by the EFI runtime so
> > move them to separate files we can compile from U-Boot proper and
> > the EFI runtime object.
>
> u16_strncmp() is consumed at runtime via macro u16_strcmp().

Macros are always inlined no? I don't think I have to change anything here.

[...]

> > +}
> > +
> > +size_t __efi_runtime u16_strnlen(const u16 *in, size_t count)
> > +{
> > +     size_t i;
>
> This does not not pass checkpatch.pl:
>
> WARNING: Missing a blank line after declarations
>
> > +     for (i = 0; count-- && in[i]; i++);
>
> ERROR: trailing statements should be on next line

Yes, but I was just moving code around, so making no changes was
easier to move/review. Do you want me to fix those up in the current
version?

Thanks
/Ilias
>
> Best regards
>
> Heinrich
>
> > +     return i;
> > +}
>
