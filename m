Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A2B606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 12:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fTm6qg0K;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bIMDqUDO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 62EB7406CE;
	Mon, 14 Dec 2026 12:21:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zKmusmuchuX4; Mon, 14 Dec 2026 12:21:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 63A44405BB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797250870;
	b=GJXzWGODXbEWMolV5BWLOTavCpdfGKiK9tu/TDnmm1hrHletknRsKScLnhtvzfsLqQP4
	 KW7nOxbv+s/YrXKeLV73uRodCJZpP/3XENrVOo3FISUhS3BNNihR1jmwTE+pJNu7h0c2i
	 JE+zKDvqEnxzTIAoOmefiAxR/itaLQZAzstPhj9vVRVirCRIARxvJ47hI1W85q0w/a1I3
	 V2iBuTL8FtyV5yxzE0AaY1kHSr64zDbQAh928deg9k0X4SOwhbY8Kd14sIPjHuGuo8nPZ
	 dC18AqfuRjKzKxABUDgs7R2cM+5pQoQgBr0Jt74lKS88/dVwT6iFL158N2nhCOYVBew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797250870;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=uo6g7Q16VEMR4uwek0eBiraP7H3y1vw9yh6tKyPcAUM=;
	b=eH1ruXHWNmiW9GGlLmQ2sgKPvbKx4DRmn1dj0LCti5QD1a+Xdmwp/Xb+55AIkrHJlx/A
	 va9Osd9V2vQv1aoKk+UffAE4AbI1f+r4dXIfvm+ZzJdbU+cEWzIeuAyjb1iymLaonRjDd
	 ej94GlLXjG26Gbo0zNDYAmT4RWpOlfy9p1tljHikNR1jA7vWWWd1oDdU8XcAmRYiheVtM
	 gB+d1IF4ibS1wVrGqmg6UdlUVz2LKLqcdVbvxOB2qBs5Fzk4SfBN7BTOmcLuF3iPiyM2D
	 RoePCOIm4pPi7EbU+epRtefd9s4aEMlYv7EDs1sBe/DavNBA3+6Qc96IuZZWIIMin6w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797250870;
	bh=uo6g7Q16VEMR4uwek0eBiraP7H3y1vw9yh6tKyPcAUM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fTm6qg0KD51PDPwVfh0eirtA/+Kfash5IikpLkr/VJzBOaoDxcR4ddhRL6lUkDs/u
	 LrMMfD5Cg2fk7BOjTEBu9icz3LA52nY84OL0NWinGXad1DaSaouykR2XSO7Pv6/JXC
	 D17vyfC0ZaR51qTRlFDWNVb/av8NUdFYhBuM8WYUujcraBRxv8jXKBKVw4qFDHGMbt
	 m4ml2zIAS8Xdg2qla2YesYDM5EoutCB5px7x1yyPRrQuxqCbubqTSZF6IEOHJNq0dg
	 LSiYaCM1baeskTjm6YCoYUU114BrieIKaF6jKWquTPSU9b01hmp3tKVynaTVQFZKJK
	 /4SVRIGdfcYeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 63A44405BB;
	Mon, 14 Dec 2026 12:21:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EA2C4AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:21:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8FA3940130
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:21:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m2v6UMX33QWm for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 12:21:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 451FA400E2
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1130"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1130; helo=mail-yw1-x1130.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=bIMDqUDO
Received: from mail-yw1-x1130.google.com (mail-yw1-x1130.google.com
 [IPv6:2607:f8b0:4864:20::1130])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 451FA400E2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:21:07 +0000 (UTC)
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b3402105b9so22029067b3.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 04:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797250867; x=1797855667;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uo6g7Q16VEMR4uwek0eBiraP7H3y1vw9yh6tKyPcAUM=;
 b=bIMDqUDOeOh4DOY0uLQxnbnbALEtuSsA43z9SwxyjAjXyH6iJb4RR+goDJYlVszkeT
 1D38unAr+Gyu7h7KliNg2xTpCvU+Yn/QIQamuKH/1mriIxHxO64oJESwbou1quZas5im
 8rGg19ZMIbN8KfRQ+w/tqgc376lI1Z4wuxDkonjZA7cGZ8+RmGBmVq10e84Drc1TpwS6
 9GiT2MC1nCVaDuihdtoKmYHfj8YAgfPAvvnVqsjN2uaMz2fP8NeghAm01/QjzmqiHvZK
 VfOJNUz5ItL70/I8n4AumQ2bBQ4EfxfwaQOrmwHSsBnzue9OsT2rjAjyf/CiaJ+A2riZ
 sVaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797250867; x=1797855667;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uo6g7Q16VEMR4uwek0eBiraP7H3y1vw9yh6tKyPcAUM=;
 b=FCcspi/UaqM1sh+eK+SyzuBlwEUdKfuVGPIvzKvyGqW4kJvXzRipxpuUBf61d2rXgu
 EQDxvjaduvHKHm3btn0H01zXJJLEKl/ki2sVg3P4O1F+MjwVxL6P2Rh7HFFDSfc5R8gw
 kMJ72WSVT0RFsgBuwtzdl55pUm4OYkEJ9Vc68XJfd3XYHY2OFC50Su0YaSnCUqI7uoJk
 sgQpImr5Lxo/7yXRZ35iW6qRj8HRqs9AjDbBra0R5Re/man7/lXLa11m1Q+/wVyAPTC9
 ypF0ymutY5yWY7Q2edeK0lsqlpwCBV4CNUp3t2Po0jBmq16FYZqm7LLTfQAyjeg4Past
 cyZw==
X-Forwarded-Encrypted: i=1;
 AL+hErHNcPEZRY7Gm7g35GX+cCGehC7vnP50Pz9MXbIjZB5c7afJcvUThYPWYufArvWe94gB49KE4mM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH1Fp21T5x8WgEIg7yBBcaSYCN+GYU7grN8/E/nqBdOP+TFBLdj
 AiJW/IbhAnbQXbpLdjugv/HOc77JurNOwvoftVVPjqlDbeNRngPVF3AUHNJZsy/Q9j2DesAC3bo
 NTXIU/QE+Di9JH+Ai0LXHy9StJLRGNKcPaxU9OiCK8Q==
X-Gm-Gg: AZFdTZcTaSFr+ar2R4UpbgXnIEqOgJ3nY/6dat74uT3vACgHLwDqaHtZ05VZm0XW5Dq
 mfafB49SlPzGablufCLJOWWIZLBoLr+wyRnEgk8hJfhWLsCeNl6pu+tdGgpPsV91y62SP6CLV36
 dpCp2wfdZ6yj8RXd9my5IAodnasqeKJxz3Q0j9KhtYmE/x2PD2Fy4ADOvPuhChGLT/hJytVJPgX
 qT7i0ydQVvULvLNPmFVn9BIQ9EV5qjGSxN2EV7WCqe82xHu4QDB8C+szCJsR1k7/l0bU0kmJlvn
 XdzjRQbEQzzJsdBLWjg4NrA+kxmCXnKg0h5XV88Z8e1TmC9c0BgMQ71K4NuNVvrqIHLr46GVRo+
 wA16Y6VVBIey2rkmBeGfPRgHQNq+u4lJ0vM7+pYWsWr7fj1eCqtcC4LDGXhQsqLKYFduePY30Wn
 2Qs4T4vExeUQlRyIVT28myRV3ZNtHkJlEjBAZMntzE0dv6dXxaZIXFxQ6JbSGBi7GfvE3NMJ05M
 ldCdYtlARRZ5Vcf0JX8uI2VnC18Qx5rlpWBwW6N3H7D+Pa3SaEDwnV3baaos5t1hV1KPwHQtR8S
 S2Ra0gfjuDaacgU8q7IPhA5410whKy04LKYP25YEvD9RRkYPi0EQzNDjPqk1IaIWsO6HbpjDXZq
 7cqTN9o4Hd9AlkW3+eNnaDCH7V4alzY9gO4WToo3irbRhRtGQE0pr4eJcvTfPnwTH0JRlt5QJMC
 W0jbnTGRo5eFfHYT+D4xvwJzzFiY0SBC8O+nzxDP/K5y/FwA0fnwZ/7rxJWnH/HoodoARA
X-Received: by 2002:a05:690c:34c9:b0:8b3:4a7a:599d with SMTP id
 00721157ae682-8b77763225bmr21411577b3.86.1797250866593; Mon, 14 Dec 2026
 04:21:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213164400.181930-1-heinrich.schuchardt@canonical.com>
 <CAC_iWj+ASu_BQO6eedjufm0W=BhOkAAEm856JRUQ7y7xu3XbMA@mail.gmail.com>
In-Reply-To: <CAC_iWj+ASu_BQO6eedjufm0W=BhOkAAEm856JRUQ7y7xu3XbMA@mail.gmail.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Mon, 14 Dec 2026 14:20:30 +0200
X-Gm-Features: Aa3M54rVx2-OUR50GIBIykV8PPxPp4oskAv4RrAdQBCccgEFfYcGYGNGrzjxbZ0
Message-ID: <CAC_iWjKyheMtm5poYTQX6CQgi595YgYe5uwccJOX0atu8yXPag@mail.gmail.com>
Subject: Re: [PATCH 1/1] efi_loader: avoid out-of-bounds write in efi_load_pe()
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Tom Rini <trini@konsulko.com>,
 "Niklas C . Ekebergh" <niklasekebergh@ufl.edu>, 
 u-boot@lists.u-boot-project.org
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

On Mon, 14 Dec 2026 at 14:12, Ilias Apalodimas
<ilias.apalodimas@linaro.org> wrote:
>
> Hi Heinrich,
>
>
> On Sun, 13 Dec 2026 at 18:44, Heinrich Schuchardt
> <heinrich.schuchardt@canonical.com> wrote:
> >
> > In multiple places we don't check for overflows when calculating addresses
> > and pointers.
> >
> > Use __builtin_add_overflow() instead of simple additions.
> >
> > Reported-by: Ekebergh, Niklas C. <niklasekebergh@ufl.edu>
> > Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> > ---
>
> We got this on the list which I am reviewing now [0].
> It fixes both problems. The VirtualAddress is identical and the
> PointerToRawData is resolved differently.
>
> Any preference on which version I should pick up ?

Ok looking at it again, the previous mail on the list, with
pe_range_ok() covers one case which this patch doesn't.
We also need to check if src > efi_size on your patch.

Cheers
/Ilias
>
>
> [0] https://lore.kernel.org/u-boot/CAC_iWjKEEdvmg8-Hj+9O4+N6HhpuwDMZbivuNKPUx6NyX7wEeg@mail.gmail.com/
> Cheers
> /Ilias
>
> The first check you added is already in that patch.
> >  lib/efi_loader/efi_image_loader.c | 28 +++++++++++++++++++++-------
> >  1 file changed, 21 insertions(+), 7 deletions(-)
> >
> > diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
> > index a03866c2907..38dbd0c8eed 100644
> > --- a/lib/efi_loader/efi_image_loader.c
> > +++ b/lib/efi_loader/efi_image_loader.c
> > @@ -949,9 +949,15 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
> >         /* Calculate upper virtual address boundary */
> >         for (i = num_sections - 1; i >= 0; i--) {
> >                 IMAGE_SECTION_HEADER *sec = &sections[i];
> > +               unsigned long size;
> >
> > -               virt_size = max_t(unsigned long, virt_size,
> > -                                 sec->VirtualAddress + section_size(sec));
> > +               if (__builtin_add_overflow((unsigned long)sec->VirtualAddress,
> > +                                          (unsigned long)section_size(sec),
> > +                                          &size)) {
> > +                       ret = EFI_LOAD_ERROR;
> > +                       goto err;
> > +               }
> > +               virt_size = max_t(unsigned long, virt_size, size);
> >         }
> >
> >         /* Read 32/64bit specific header bits */
> > @@ -1019,15 +1025,23 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
> >         for (i = num_sections - 1; i >= 0; i--) {
> >                 IMAGE_SECTION_HEADER *sec = &sections[i];
> >                 u32 copy_size = section_size(sec);
> > +               uintptr_t dest, src;
> > +
> > +               if (__builtin_add_overflow((uintptr_t)efi_reloc,
> > +                                          (uintptr_t)sec->VirtualAddress,
> > +                                          &dest) ||
> > +                   __builtin_add_overflow((uintptr_t)efi,
> > +                                          (uintptr_t)sec->PointerToRawData,
> > +                                          &src)) {
> > +                       ret = EFI_LOAD_ERROR;
> > +                       goto err;
> > +               }
> >
> >                 if (copy_size > sec->SizeOfRawData) {
> >                         copy_size = sec->SizeOfRawData;
> > -                       memset(efi_reloc + sec->VirtualAddress, 0,
> > -                              sec->Misc.VirtualSize);
> > +                       memset((void *)dest, 0, sec->Misc.VirtualSize);
> >                 }
> > -               memcpy(efi_reloc + sec->VirtualAddress,
> > -                      efi + sec->PointerToRawData,
> > -                      copy_size);
> > +               memcpy((void *)dest, (void *)src, copy_size);
> >         }
> >
> >         /* Run through relocations */
> > --
> > 2.55.0
> >
