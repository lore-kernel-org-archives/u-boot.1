Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B16606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 12:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zzOBmIyM;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bPxZ4Op2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1A8D4064A;
	Mon, 14 Dec 2026 12:13:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yV8sw85aXNHq; Mon, 14 Dec 2026 12:13:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BBC93405C4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797250395;
	b=Eed/+kuoQP8cYVk0w91t2AhDSKLVFwfh0Dm6aKp0ZslS3OhIrMwKs4dB4iIsh15ZCARF
	 P/tWiyV/Fhd0a8gTxKOVmOG9OVZeEnhQAREyToZSdAnTMIc8sHta8iKVms69cwR0aQlQP
	 +Jp2wq/G9Zj1WY+fKLXmx/VrJYTwzzI28SO7ALuJL+g1FonYY62r7zibp926NNVMfLH+y
	 NPQXknd8pPNfuE9S9AAL1cLk5S3uid2Xweio9avYAHYw5OKBpmLnpHduJY2YzfqfR9UIh
	 14L5tJ7HcxqnalMAJf8v2Kp86wBES7exM8wbb7iw5X7MTwXxstw68rbnlhijd8HwnTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797250395;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=qSEJtMxS7IRxGgO61q378R/r/MWFFx/2nfxMo8QnqL8=;
	b=WlFVw0mP9dTlmQ4DqGU5iZqKBDtwRmdVIcwmH/GQFB0hKvuiLPrrRnex1Pk7euPmv8ac
	 duPZhn4wuvFAVlIw6vnJFwYLj2J9ayOMEO5rQAazk0kzSccQ4i3OlYSLlqJ0iDLNzNhj1
	 VU0cHQ4e0AHBKP3J2gMgVhi+K9KzOGzYL183hTrZ8ybYCyyXTheIRsiWUxLAcx+iKACzc
	 4X846PRwWn5xT9ROcDfSBXUP68l8w1+XKm4Jjybw8/56Zom5TMv6PiASyBETyRR8o24Nu
	 6oOeVoR59AZ0/kTAKTBYyE8nDhilbxdg7CzqR+XD4honPwh6AVpQJp2SzTJmjSiOVnA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797250395;
	bh=qSEJtMxS7IRxGgO61q378R/r/MWFFx/2nfxMo8QnqL8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zzOBmIyMa8BTymtz7M6nhz5bob3iX6QjWiaSvFdhlH24ErVB4cCiJb/a0n1CYH6dC
	 ATNyTpqjgdB+BAXtjFTT6yAwoTS6tpGXozjexNUEtDmAU7WK9b/EcbNcKiIKkN/QQX
	 YCWTsd4BN4F4S5OL5xpUgEhKoguDBWm10lC2t0vgXxVOQBQ6Bkuv6vPgKH2HkwK3RI
	 JB8Sj6c76LyllSpvud1Sj9nIVoOpA9Tbek8EoMd+1/pTvF/7GmiQRInsrkNTN8W3TG
	 KXkX56vbEUeNM/saqJD7xqin7HTQOACbDwI5FhU1JM1i4lm3E17JNGgizg4lVjT3+I
	 +FaQ12hLCiUNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BBC93405C4;
	Mon, 14 Dec 2026 12:13:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0321D4AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:13:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DD12640130
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:13:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V0kIl1cb4YYS for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 12:13:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B8ECC400E2
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1129; helo=mail-yw1-x1129.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=bPxZ4Op2
Received: from mail-yw1-x1129.google.com (mail-yw1-x1129.google.com
 [IPv6:2607:f8b0:4864:20::1129])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B8ECC400E2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:13:10 +0000 (UTC)
Received: by mail-yw1-x1129.google.com with SMTP id
 00721157ae682-8b595601695so28867077b3.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 04:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797250389; x=1797855189;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qSEJtMxS7IRxGgO61q378R/r/MWFFx/2nfxMo8QnqL8=;
 b=bPxZ4Op2U9omjG57QNtT4HHTy7dimI1tJ6sCNoW0HMNrrIYZOnNO8k4cbvIf8dAdJs
 W3IcUb58z2gv8bO2dbhcp9fCoqBfc1X7BsT71BRwAUvKi0An6y//MdPKCLkv7suHjnY7
 dn2UoxGgli4OvIuUDlbZedBlrXitzJU70xOe5+3a/haFOoEn1kU0EtQJPzMGZxKBr7jK
 s9GscBZISXJhcPDtSmMVrNlAHDfrc09XhqdTMYeqV3tgK7Z+pMS0EHCs0ocx804U1Xcr
 gWa1mpATwK1Qi8KbFbWso4Y0AnfMdNwIro9vdKhx28pW57o/5K1mQT5UUO21GVEjIC2L
 9x+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797250389; x=1797855189;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qSEJtMxS7IRxGgO61q378R/r/MWFFx/2nfxMo8QnqL8=;
 b=EBG5VEi8bwci4Mel+3yQQnGtdsuTMzKByjCxwJDo2lY4WtQs8vXyebM5MnGX72rVrV
 Q8+IKkJNP6sC5FzBr0ydi0YofLPL7I9ivQYl4t22GJYg0gq6Jg5pHMbAsjbx+tGOlY0u
 1YoOrmVHrQ4k8jT2s7gUa0OBAVR0Bjls7Sz2sdm0zRUHHtb0qZj50f0EOXUdQvLE9g5A
 w8aVsY8O3ze0WTk3VxwEmVtAMX69f+bDYNyAoSUgjUe2yBEQsHbeQOI3p1XO7cc6tvm3
 3UC7gfXkBWw25y7ukC9VsItapfqQZIiIIoMwAAoDkUlbm0bLSxf6L3AEt9dugKrjNzKY
 bE/A==
X-Forwarded-Encrypted: i=1;
 AL+hErEX7G5xj7lZVeFawp1gvIuzVGveECpdJUFsG8G7a/Oj2SKjS674mDwxhSB0qmnmySt+bVEjFl4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEfENFrtotPyoeV4Tw6/V+ikOjqiJatm1UqLNSZhCc+upmfCcCx
 uG/DGJ1OA0kRkqyfzv06RHBoXPbrtcZPKlimK3KEgYxYh0Y735sl9llZKjvKuK7zblzSnSR5BTX
 Q6NIR/vJAdrjpJU97uBBC6UOYWe+MQ/5N58N2/vrZ6g==
X-Gm-Gg: AZFdTZcLTPiAksWQ/N0w96b9azR5AGEmxkwStwdoVcq7uSGnS3SpR3XnIppbC3BolL6
 d4CVW8RH2KXBSZ1L8fQMyAQCyc9DkJ+Ry0zulJ/9/yCthf08MAtnqLUEKuhCnifXQQOsRcKSzCh
 ACpSOttDc3kxrdV8aJuZIVwCeCv/bdhrio1rdCp/fQqS2mxsqF4j8XO0UPevkg+T5Ft3yy2WHvT
 D6geVCGfwlMw8eHnqNBgICD66/dOgomIDKqM+dYvrX7norWR7Vdh12l4dv2IllTxjsE3zqm/fqj
 /blJELEBnNmt355Kq+VkfQaHoSUoDNd+V6sduNQcR30DaDrUTUVsIRXScGjdZJdJzF3rmXOpeuP
 aZcw1GEI72piW5qWcyKQJD3CuaWhwbPmbWTQ7lZXWpkHWu2rDMzxh2Kh6Fgjsy7uZSsDUIx5wNN
 aCIStIsABrCfUwcymEpNZlNL+qmlmXYRN3MC9LF1RgBR103qRIk1Rwewl4qGO7lmqf9VJZGiwHB
 cSV/dQXekU4xlyKT2wBgO7o5weCLocfg2OR4UrCHMnPS7gnoJ3qe7itE4tvxbHsvfMGX4kVVuEe
 39u+Mj1vAJ5KYw4tRMqiowBtplXtVIBtXXvEFURXl9bKVk21IaBGepcVMfqtr0IYdrXLC5c4KG/
 IFrljFYWvP/tZTarI+m5he7byp6albWcgxEb2dxSo1HOAPAxupQ4Jz3wd57vdv5lfh0SxCuhWR2
 IMIZ5GHK9/urmgJXz+vfoT8KLwR3rqAiTtQTM0qh4Q26ZJC7bponVw2GcmLtsCFqF7bD3hjQ==
X-Received: by 2002:a05:690e:13cd:b0:680:6844:cc33 with SMTP id
 956f58d0204a3-6806844cdfemr1881836d50.124.1797250388896; Mon, 14 Dec 2026
 04:13:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213164400.181930-1-heinrich.schuchardt@canonical.com>
In-Reply-To: <20261213164400.181930-1-heinrich.schuchardt@canonical.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Mon, 14 Dec 2026 14:12:32 +0200
X-Gm-Features: Aa3M54plQaZzow1ZCrkuRgTVezXogkOtRnfg-BGvI72L0K_NeD4peMe4JHa_XWk
Message-ID: <CAC_iWj+ASu_BQO6eedjufm0W=BhOkAAEm856JRUQ7y7xu3XbMA@mail.gmail.com>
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

Hi Heinrich,


On Sun, 13 Dec 2026 at 18:44, Heinrich Schuchardt
<heinrich.schuchardt@canonical.com> wrote:
>
> In multiple places we don't check for overflows when calculating addresses
> and pointers.
>
> Use __builtin_add_overflow() instead of simple additions.
>
> Reported-by: Ekebergh, Niklas C. <niklasekebergh@ufl.edu>
> Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> ---

We got this on the list which I am reviewing now [0].
It fixes both problems. The VirtualAddress is identical and the
PointerToRawData is resolved differently.

Any preference on which version I should pick up ?


[0] https://lore.kernel.org/u-boot/CAC_iWjKEEdvmg8-Hj+9O4+N6HhpuwDMZbivuNKPUx6NyX7wEeg@mail.gmail.com/
Cheers
/Ilias

The first check you added is already in that patch.
>  lib/efi_loader/efi_image_loader.c | 28 +++++++++++++++++++++-------
>  1 file changed, 21 insertions(+), 7 deletions(-)
>
> diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
> index a03866c2907..38dbd0c8eed 100644
> --- a/lib/efi_loader/efi_image_loader.c
> +++ b/lib/efi_loader/efi_image_loader.c
> @@ -949,9 +949,15 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
>         /* Calculate upper virtual address boundary */
>         for (i = num_sections - 1; i >= 0; i--) {
>                 IMAGE_SECTION_HEADER *sec = &sections[i];
> +               unsigned long size;
>
> -               virt_size = max_t(unsigned long, virt_size,
> -                                 sec->VirtualAddress + section_size(sec));
> +               if (__builtin_add_overflow((unsigned long)sec->VirtualAddress,
> +                                          (unsigned long)section_size(sec),
> +                                          &size)) {
> +                       ret = EFI_LOAD_ERROR;
> +                       goto err;
> +               }
> +               virt_size = max_t(unsigned long, virt_size, size);
>         }
>
>         /* Read 32/64bit specific header bits */
> @@ -1019,15 +1025,23 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
>         for (i = num_sections - 1; i >= 0; i--) {
>                 IMAGE_SECTION_HEADER *sec = &sections[i];
>                 u32 copy_size = section_size(sec);
> +               uintptr_t dest, src;
> +
> +               if (__builtin_add_overflow((uintptr_t)efi_reloc,
> +                                          (uintptr_t)sec->VirtualAddress,
> +                                          &dest) ||
> +                   __builtin_add_overflow((uintptr_t)efi,
> +                                          (uintptr_t)sec->PointerToRawData,
> +                                          &src)) {
> +                       ret = EFI_LOAD_ERROR;
> +                       goto err;
> +               }
>
>                 if (copy_size > sec->SizeOfRawData) {
>                         copy_size = sec->SizeOfRawData;
> -                       memset(efi_reloc + sec->VirtualAddress, 0,
> -                              sec->Misc.VirtualSize);
> +                       memset((void *)dest, 0, sec->Misc.VirtualSize);
>                 }
> -               memcpy(efi_reloc + sec->VirtualAddress,
> -                      efi + sec->PointerToRawData,
> -                      copy_size);
> +               memcpy((void *)dest, (void *)src, copy_size);
>         }
>
>         /* Run through relocations */
> --
> 2.55.0
>
