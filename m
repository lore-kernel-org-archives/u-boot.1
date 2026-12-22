Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C482606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 18:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=c3ApFNP6;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HVi0/ahu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4191660A7D;
	Tue, 22 Dec 2026 18:08:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pR207C0RliMo; Tue, 22 Dec 2026 18:08:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D7C96608F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797962934;
	b=SAf42G+Wp7zzWJUCDchPT7T5COpyn23A26AfPUnW3jJk99g0kQ1g9O161c5nAqnb5JZ2
	 9OGMZT+8d4bqh1UAajjwFiGHlJV0qdja1n/Ngud51R7Mq4UBNIHVb8tyNE1FQqeOlTETA
	 m3qfmuT69vSciTBTBSZZn8bLC2DIzb+v+rI6apV2b3XBCUYE0ev+6+P7wGhZtLDgHHTeP
	 1sjVtfit17ymaTSYwEmdiT+LkevkaXmYj7C1RV06m9cPTaDWuI04yCLQ7elrnYi4EKNKz
	 rISbA/YoJ9bxn6aQM1RyQuQtEW+YFgFowUjQqsp5YUnWhJJwzLS8ugiviG+uFILeAFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797962934;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qMKN7BfbXFVpq+bS5eMaXy8zK7upqGnyMethB8jwgHA=;
	b=OblPEnEBZlq6E9kCTy2JJqbh+LWyFCvd1L67nThqt/VAcKjEDxZT6nLgiNjxOXXMdVU5
	 zggkm4sLr5+0fZE/GGfDqHKm3iK6XZTqFxS4iDHCUbTToH3PzhtkSVkuvQFCXX5IN/oLv
	 ylwTw4A0e2pRB4yMoW1YhrOUim/AB5eTtuVf/NCvvTyJ6pXA6MdxogHtZs0O7ckJT98/W
	 VisfPyqie1TJF1WOh5Wx5OnUJ5F5f0gcpnYw0iOtnbrf1taI76UT8o1Iq2Ab9OXZfIOYk
	 T3d+fVZg/RpArTXrdtW93xAtlwuP2trXbICY5giH2jTmGnT/8ydC+FHXGlI6ut0wlPg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797962934;
	bh=qMKN7BfbXFVpq+bS5eMaXy8zK7upqGnyMethB8jwgHA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c3ApFNP6wrTvjl18GylzHabebSmVfpm4okDbj6a7EOEhAz03LzLk1zq91y33TK4dl
	 WV+P1pJwjzyPosw/WeaxO8Er1fbSZwW73m8b3omNdZMukdvbqajPkavnWNV6fzsrMi
	 8JgAoQ4cPtE8pPb13ijYZE4QtDVH8jkyYZIl+DIbyp0HiVTcYEiUdgwwS9QqJ71QGw
	 HzxxtyvVf34L/Ckd2wYsvncn1bM0xGItU4+UQV2zxD9By3HyfYvrLL0BoQTpN5OoKF
	 VjwC+BwWipkfu1ZhtQo0Gc2B+Hd8E012bTbg4RkoUflbyPa1sUYhnYpK7OsE6NvF+x
	 /9Fo0ozm/2KcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D7C96608F3;
	Tue, 22 Dec 2026 18:08:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0AB6B352
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:08:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E428980E5E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:08:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pZ7GDltkl6Bq for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 18:08:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 78F2780E5C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b133"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b133; helo=mail-yx1-xb133.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=HVi0/ahu
Received: from mail-yx1-xb133.google.com (mail-yx1-xb133.google.com
 [IPv6:2607:f8b0:4864:20::b133])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 78F2780E5C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:08:48 +0000 (UTC)
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-6820ec09248so889464d50.0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 10:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797962928; x=1798567728;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=qMKN7BfbXFVpq+bS5eMaXy8zK7upqGnyMethB8jwgHA=;
 b=HVi0/ahuyPEhECl0vgm18cA5nLcMRWcv/3OuJhPtftQSGV7QRKQwUkVrvjZLKdLRd9
 K8zlO3abNZQMQ35vhw9eiMYfwho9bruh1kSvUBKN/7/IYTzu4PZu5YYfbs7FXdFvPkui
 zzIcktVYE7qjhZ+xlcdOhUsbcV4LsuLkn3SCSwT8D9VK8w1PMZS2EWQD/6B3UI2IQuQZ
 S0e2C2MbHk+ad1OURXG5mtgMAWJLV4Le89nAt45mJ6mllMLsOsdqY7F5zsluN4dRlkqA
 NpbvHD5+9yd8stxVMs4W2ltnpaVgIMEDo8T4HGJA2NEUTDiMl3zNcP7mzZtq8YqWSLAv
 C9lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797962928; x=1798567728;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qMKN7BfbXFVpq+bS5eMaXy8zK7upqGnyMethB8jwgHA=;
 b=N82Xvmvb2oF3/X1xtgCP+oZoC2DvPI6Pj7vER0OF0V3iegdhrxNB5YLwVMt3s0g270
 wyWThilXsDbw/b+W5Z1ErDk3fjg6QkGIRNwxdnf3DVpdOVqpDaFfXaumBq/u8stEEsJi
 XxmI6Z9lVrgiMTHZvvb4hAe4o5wB30JDM3Ukv+816oFMEnV2i1x6M3TGyoC+NdV3ziGu
 9f1e9MUOn8QIhZcb7ODt6GqEMd3mnNT1vqOa1CwxJbcMHwTG+qtIhM5aF6ROfMpnJNeV
 AOTzd6vg6Vk2GIYKw4NE6D2mDm+t5lt2n2pQ2oKKLHvBawo0geDkAXMS+b0PK6mFdR3D
 ZRSw==
X-Gm-Message-State: AB4q+uEib+Iaq01GqXJvuzfgM+Bhdsk2LeOXNaY+hTRchO2ZIaHlLUSw
 OCiayS8g4/icSc7gZi+CAGHCcXXK1tChQP9R+uos3QWGVmvFaRMafN1Q1r78jYHET1yuYxX8p+v
 z0Rz6wnMeug3/+WE7z8Lum2wEuUu/4lXC4QHxjcvBPw==
X-Gm-Gg: AZFdTZdhVudsyV/k6tRza08LifLAJXIjTVXbzg/kkn3wYVQl1xqObb8+4UKe2DkAgbU
 dW2LrS+fk+9hk/Mj80JCVIcRQxCg40GeaYLz2pcZJwnrOLNkBKu8hU/B2ezdKwEbIA1g2ztjvhI
 aeND+vksF3oe0546SQpCtku/13KSVCYHOuFUzRtGoFLpCI4lIcLFBopDoV+P6dUdvJIRRcV+QIz
 tr8gY5+yMr6OciXpKCvOgiu/GlA+uRUmXqNNRE6L2/ye5h4VOI+FhzhU+b5hN1dR9DMioZnYmBp
 vDw0PG8NTNI/qhL0hVse+S1evzpmvLE8trPy89XQr39CDytJQo9+vYsKetjwMmQN/jtWdN557sL
 6Rnvftdjm8U85xymSYX7suwtLcbgkMl6DwcFHxFJIADHldX4gFofCgB9QODR22df4PwioSvlAxn
 C78iPsgM8GBu6Ei3CicA2+df3S21za+qCTCb0GfNLqGpJ8rsUSmby7qsGqtsdlgLNGxjzPmB190
 kPG/t1+0o+iG6p++IWqjW13oBA7EIN4lA77ud2yy3KK5LmZRN3vF/kKf62m56RVVwGsPvBi2Wqd
 adobN0yirjTvLCTjsA9MK6QX9Xl667x763Gj6Jcd4w3pSicCDGQ1fQgty62OG3goITRuURXUNUb
 HU40v69AvVxhBgeA3dpxoLFM7/OjgE/YiKMf5JLwFcDfuJ/mi8ZxEzTgcUoM03mRrGxy14Vp3UL
 vjzMNV41yb0t7Es2G7qvOZxMP0bo0Nf0BM0sV99UrhGN2SV5F6QcjGYo+5MkXySlIIiEJAEzAT1
 yF86ZBJTeVAKVoZUQ==
X-Received: by 2002:a05:690e:1088:10b0:681:ea3d:ac10 with SMTP id
 956f58d0204a3-6820eb30e7amr750732d50.28.1797962927615; Tue, 22 Dec 2026
 10:08:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222165445.GD7757@bill-the-cat>
In-Reply-To: <20261222165445.GD7757@bill-the-cat>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Tue, 22 Dec 2026 20:08:11 +0200
X-Gm-Features: Aa3M54oRqqFiiPUK2_Xa6WJC_G1TG16w5PbvHSe3iHp9Q56ZM4pKGJWULeYknQs
Message-ID: <CAC_iWj+qDqg-Jux13mbiAH-1HJOSQqdgYj6e+RXXbotw=WyOZA@mail.gmail.com>
Subject: Re: New Defects reported by Coverity Scan for Das U-Boot
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, Heinrich Schuchardt <xypron.glpk@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

All these seem false positives from coverity

Thanks
/Ilias

On Tue, 22 Dec 2026 at 18:54, Tom Rini <trini@konsulko.com> wrote:
>
> Hey all,
>
> A few new problems with the EFI image clean up it seems.
>
> ---------- Forwarded message ---------
> From: <scan-admin@coverity.com>
> Date: Tue, Dec 22, 2026, 10:19=E2=80=AFAM
> Subject: New Defects reported by Coverity Scan for Das U-Boot
> To: <tom.rini@gmail.com>
>
>
> Hi,
>
> Please find the latest report on new defect(s) introduced to *Das U-Boot*
> found with Coverity Scan.
>
>    - *New Defects Found:* 4
>    - *Defects Shown:* Showing 4 of 4 defect(s)
>
> Defect Details
>
>
> ** CID 664290:         (FORWARD_NULL)
> /test/lib/efi_image_loader.c: 480           in
> lib_test_efi_image_parse_section()
> /test/lib/efi_image_loader.c: 485           in
> lib_test_efi_image_parse_section()
>
>
> _________________________________________________________________________=
____________________
> *** CID 664290:           (FORWARD_NULL)
> /test/lib/efi_image_loader.c: 480             in
> lib_test_efi_image_parse_section()
> 474             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTR=
IES, 1);
> 475             img.sections[0].PointerToRawData =3D 0xfffffe00;
> 476             ut_asserteq(false, parse_image(TEST_IMAGE_SIZE));
> 477
> 478             /* The file alignment is not a power of two */
> 479             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTR=
IES, 1);
> >>>     CID 664290:           (FORWARD_NULL)
> >>>     Dereferencing null pointer "img.opt32".
> 480             opt_set(&img, FileAlignment, 3 * TEST_FILE_ALIGN / 2);
> 481             ut_asserteq(false, parse_image(2 * TEST_IMAGE_SIZE));
> 482
> 483             /* The file alignment is 0, which is not a power of two e=
ither */
> 484             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTR=
IES, 1);
> 485             opt_set(&img, FileAlignment, 0);
> /test/lib/efi_image_loader.c: 485             in
> lib_test_efi_image_parse_section()
> 479             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTR=
IES, 1);
> 480             opt_set(&img, FileAlignment, 3 * TEST_FILE_ALIGN / 2);
> 481             ut_asserteq(false, parse_image(2 * TEST_IMAGE_SIZE));
> 482
> 483             /* The file alignment is 0, which is not a power of two e=
ither */
> 484             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTR=
IES, 1);
> >>>     CID 664290:           (FORWARD_NULL)
> >>>     Dereferencing null pointer "img.opt32".
> 485             opt_set(&img, FileAlignment, 0);
> 486             ut_asserteq(false, parse_image(TEST_IMAGE_SIZE));
> 487
> 488             /* Two sections share their raw data */
> 489             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTR=
IES, 2);
> 490             img.sections[1] =3D img.sections[0];
>
> ** CID 664289:       Null pointer dereferences  (FORWARD_NULL)
> /test/lib/efi_image_loader.c: 437           in
> lib_test_efi_image_parse_headers()
>
>
> _________________________________________________________________________=
____________________
> *** CID 664289:         Null pointer dereferences  (FORWARD_NULL)
> /test/lib/efi_image_loader.c: 437             in
> lib_test_efi_image_parse_headers()
> 431     static int lib_test_efi_image_parse_headers(struct unit_test_stat=
e *uts)
> 432     {
> 433             struct test_image img;
> 434
> 435             /* The headers run past the end of the image */
> 436             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTR=
IES, 1);
> >>>     CID 664289:         Null pointer dereferences  (FORWARD_NULL)
> >>>     Dereferencing null pointer "img.opt32".
> 437             opt_set(&img, SizeOfHeaders, 2 * TEST_IMAGE_SIZE);
> 438             ut_asserteq(false, parse_image(TEST_IMAGE_SIZE));
> 439
> 440             /* The optional header is shorter than its fixed fields *=
/
> 441             test_image_init(&img, true, 0, 1);
> 442             img.nt->FileHeader.SizeOfOptionalHeader =3D 0x40;
>
> ** CID 664288:       Null pointer dereferences  (FORWARD_NULL)
> /test/lib/efi_image_loader.c: 423           in lib_test_efi_load_pe_measu=
re()
>
>
> _________________________________________________________________________=
____________________
> *** CID 664288:         Null pointer dereferences  (FORWARD_NULL)
> /test/lib/efi_image_loader.c: 423             in lib_test_efi_load_pe_mea=
sure()
> 417             /*
> 418              * LoadImage() takes a file alignment that is not a power=
 of two, but
> 419              * the image cannot be hashed for its measurement: it mus=
t be marked
> 420              * as not authenticated, so that StartImage() refuses it.
> 421              */
> 422             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTR=
IES, 1);
> >>>     CID 664288:         Null pointer dereferences  (FORWARD_NULL)
> >>>     Dereferencing null pointer "img.opt32".
> 423             opt_set(&img, FileAlignment, 3 * TEST_FILE_ALIGN / 2);
> 424             ut_asserteq_64(EFI_SECURITY_VIOLATION, load_image(TEST_IM=
AGE_SIZE));
> 425
> 426             return 0;
> 427     }
> 428     LIB_TEST(lib_test_efi_load_pe_measure, 0);
>
> ** CID 664287:       Null pointer dereferences  (FORWARD_NULL)
> /test/lib/efi_image_loader.c: 312           in lib_test_efi_load_pe_heade=
rs()
>
>
> _________________________________________________________________________=
____________________
> *** CID 664287:         Null pointer dereferences  (FORWARD_NULL)
> /test/lib/efi_image_loader.c: 312             in lib_test_efi_load_pe_hea=
ders()
> 306             hdr_size =3D ALIGN(table_end, TEST_FILE_ALIGN);
> 307             size =3D hdr_size + TEST_FILE_ALIGN;
> 308             ut_assert(size <=3D sizeof(buf));
> 309
> 310             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTR=
IES,
> 311                             num_sections);
> >>>     CID 664287:         Null pointer dereferences  (FORWARD_NULL)
> >>>     Dereferencing null pointer "img.opt32".
> 312             opt_set(&img, SizeOfHeaders, hdr_size);
> 313             img.sections[0].PointerToRawData =3D hdr_size;
> 314             for (i =3D 1; i < num_sections; i++)
> 315                     memcpy(img.sections[i].Name, ".bss", 4);
> 316
> 317             /* The section with data overlaps the end of the section =
table */
>
>
>
> View Defects in Coverity Scan
> <https://scan.coverity.com/projects/das-u-boot?tab=3Doverview>
>
> Best regards,
>
> The Coverity Scan Admin Team
>
> ----- End forwarded message -----
>
> --
> Tom
