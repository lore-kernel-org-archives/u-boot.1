Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5A0606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sK+PbUIU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bo583oQl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B51DF40BE5;
	Wed,  9 Dec 2026 20:50:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id urbt3_HIQ1Mk; Wed,  9 Dec 2026 20:50:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D434440C34
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796849439;
	b=c3xIKL0Zin5Dm7bkELznou6OaMf9ESKOtgjmrp8jXbpPgY5J+/QGXckJrijxRI3Hj2A4
	 2Q7BgCV6yJJnE7ebvzOLvpnHqZ6zh8xj4lqRpYVVjZFF7jj63T5R/IwdTOe2oAaBMoHd5
	 PqnMrjZT5/2fRNzo3rrV0vJHb6+jk+rzbw/+LkML8yj0u8RiZgBB5QkPHjHzGVTMgpdfJ
	 QlmT/hIjiInRP1ug2TQK9DaVnVrzESp9iJpkH+jCplZKCdlF5Jia8spdk/+rdnTzxbtlL
	 SPomu+59F160JrI8lnPw93gsk8oD9Ar/Rw4Ned/dcm0zpopNerFlxKfUCCcTkW1QJeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796849439;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=UkJTzsZipBjjB5uYWovbYG0yWff46tOINFcEtGSIPlM=;
	b=c3txyJA5B/Hs/zuUSbHyA1OWPy6cOfFjp/PfG7EfEpZLrlGELlfmkBs2sLOHLNar7d/h
	 65TN9KTUZx8qCXbBKuAwIXsCPkjvr+bPWmMZqDnSCk4vUMRENlltNRbhtRPG6ZjO7/Z2/
	 EH4jDGkUwk5DurlaNScgkv7RHsH365a59v9JdQw6M9jKiXBjc62NT8yo/IBdeMGmCtREi
	 GHZ5xjMMgMgLnE5s+s8nmlfFNNTiT9srpSWo2rG4MZbgfbcl+NdJBrUSo7M1rdF+60UjW
	 NfZkc7Sql30cN0nQoal7IpL+n0xhxLf+WZZ+EGvsd+wkpKT1evgxuUXl5RmLGw1OKBg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bo583oQl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796849439;
	bh=UkJTzsZipBjjB5uYWovbYG0yWff46tOINFcEtGSIPlM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sK+PbUIUoWzCH5N6d0vt7jWknbgnOhut7MmViQNJSG/aG1vnyNo3z2Oe6KzQVU2Hh
	 gV56/ZsqVx7zrXB+8SJkvehqHbGionO9otkzvrljz/Rqsm2zOnusz/hX/7VAiYmvtl
	 Wf/vheMG+N5k3nzLbFpCL1NKHR9Vt7Iy3i7iV7m8NUZhT2LKzK+7GSHlPJ7Aqm1pqx
	 xcj4sE8chSOAvclWLqQhKw4iBL+gOhfSTNlDzUbGDxdWu39RmbabHea9bU493u9rPH
	 4Wf0SFb/m0MRngugle2oU6ztYnQ6cU90sF35A5lNQhAmGgy6BGrYsAwFfVLjkxE13O
	 EHMMQI+IPVGhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D434440C34;
	Wed,  9 Dec 2026 20:50:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B6C48372
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:50:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9C95F40C34
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:50:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id redA4PzrEYaO for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:50:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9C9FB40BE5
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::e35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::e35; helo=mail-vs1-xe35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=bo583oQl
Received: from mail-vs1-xe35.google.com (mail-vs1-xe35.google.com
 [IPv6:2607:f8b0:4864:20::e35])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9C9FB40BE5
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:50:35 +0000 (UTC)
Received: by mail-vs1-xe35.google.com with SMTP id
 ada2fe7eead31-74ab99038afso1110409137.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796849434; x=1797454234;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UkJTzsZipBjjB5uYWovbYG0yWff46tOINFcEtGSIPlM=;
 b=bo583oQlkD3Av9YRis02YxM01IDhBGmS0NXWzsyAlHxmj8GXUzMW/GhvfzR2f50kad
 AjBujlPgaoWzBH20/VDvCFOWnuLup0Vkdu28Nrmt97r336fqOYup4QMtSDrBGsgqO86F
 PkGkR6mUQS6NPPL5+HQue75QOTbu1SWLW5MdsCV+6zsIR5iGKV3FteqQc/7yHOOs8KpY
 wQnMd5cm61o2MeaJIJc0pdpX8AcMVQfQyA4+EZLLUJOTfTFTvjAFhrrz4IktbbRc8elX
 iwUtOaDNV/V7yl4jbFHM3zunBKbHLT0DhiQLld+8HWG0flLErnDxuKDmrBRWhUAOMsrs
 i6DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796849434; x=1797454234;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UkJTzsZipBjjB5uYWovbYG0yWff46tOINFcEtGSIPlM=;
 b=vXH7NHmtusoqGY9GGGoe9YL3cB0Rk+8+OlzyhbRbNpCt92UXs6Rksyt3jX4TjUJldJ
 YFqB/z/PS4nbEcJTjA40NRUJ3J0SXePIbKJ8mOuVkAkUCIrV+ZEx9FBoSHMt0et9PCmq
 20cNaLroallTnXOqHssnSs3Nc3Ndkn4wtHRk/WeEfPSZ8qNB7UrLlrHbmNGPFoysIA7A
 8elKbCcTCe355bllNO1uXedleVHVxnaxvFte1fDo0ZbxVoh6MdJmAvw8ZvF7jOX6Q0Sk
 PCXHZ1G0b6fnXL9T8aevyVDTHxf2YdArKOdykLYifMrTT1NXGFXS+tx5TSzVsjFvKu0X
 PGcg==
X-Gm-Message-State: AB4q+uHIURZ3zWGoNCiFhA96kysyB0qKOcontW3z05ymmgGgijzBo8pn
 upgTH9rxIeUijsD7qEW2L19WX6tipVzNY4kdb9Wj76Md/f9Xa7IPH42jeiFCOiZKhfqE7cgguc7
 Ani+4Be/g+eNVHvjFXD/936Te317AxmQ=
X-Gm-Gg: AZFdTZdeS3F0tdrt/SPOhQqPajuTHYlWf7plMBBsvt93jwNPKJJwaazzheYd0Tt6RyZ
 u/+7PiP3sml5BZNGTe+1bpfPBKY1MQBDG9xHUR3ZMCnPMTK+xpAWyb2pqvL9tw4DIeFKrnlkFVH
 s5ADmbMinh2KnjWfvGC/+Y5kmJPUMZEJKZmJE02IejmEWdJf07tHlfGq2+zVkFzUeE7fW/IlSmw
 6xmDqK/NX+bRmLkWerkyxAMi4hHZqSmaPEKPFlaCOWPHz5Bzqg5t7TPTUi8QZTOjauTVHD5p95C
 eP5GJb9HlBV5PjthQNSYO2XfNCvRYQj5pkj2td48JFhW18ML3vOwyRyVQv+5v7BiXhcMawRGI6O
 +FTKI8ZHsGQS4odrrTZtaegjKZqHED7I2bSjbzkgOce06RI3hqU++NGV5LeJcJYDvQDwW9j+/e5
 nQ4/uw3yEq5qnGfZbTbORxmAmK62+OUezYqkgmDGw5bt0ZPRtHMqH8RpZ+dQehT99NqncaW+Jv4
 2zH8nR45jU68vFYUCE7vWErCBcLQIJDYuSNoI1a3jbwyIl0ABnR4w==
X-Received: by 2002:a05:6102:6f09:b0:7d2:8dd0:2ed with SMTP id
 ada2fe7eead31-7db48ed2a8dmr1524688137.10.1796849433777; Wed, 09 Dec 2026
 12:50:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208035249.264075-1-dolphine1209@gmail.com>
 <CADvTj4q1OsO2qvXOqEzA+-REewMYh1EstAr878NumVhcxqQi2Q@mail.gmail.com>
In-Reply-To: <CADvTj4q1OsO2qvXOqEzA+-REewMYh1EstAr878NumVhcxqQi2Q@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 9 Dec 2026 13:50:22 -0700
X-Gm-Features: Aa3M54o-7O0t9k3c9HYa76wZ1-nZm-fdYXuxICdWAh7ttw7bKZOEOlf-mUP-ynU
Message-ID: <CADvTj4obpVoWXeeFR4SZDdvZKVD-Z2Np7FBDn-kTqg-aiZesSA@mail.gmail.com>
Subject: Re: [PATCH] mtd: rawnand: fix Toshiba 43 nm SLC detection on GoFlex
 Home
To: Shi Liang <dolphine1209@gmail.com>
Cc: u-boot@lists.u-boot-project.org, dario.binacchi@amarulasolutions.com, 
 michael@amarulasolutions.com, trini@konsulko.com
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 1:29=E2=80=AFPM James Hilliard <james.hilliard1@gmai=
l.com> wrote:
>
> On Mon, Dec 7, 2026 at 8:52=E2=80=AFPM Shi Liang <dolphine1209@gmail.com>=
 wrote:
> >
> > The Toshiba NAND on the Seagate GoFlex Home returns the ID
> > 98 da 90 15 76 14 03 00. The TC58NVG1S3H entry matches the first
> > five bytes and bypasses Toshiba's extended-ID decoder, which
> > previously selected a 64-byte OOB and a 1-bit ECC requirement per
> > 512 bytes. The five-byte match instead selects a 128-byte OOB and
> > an 8-bit ECC requirement per 512 bytes.
> >
> > Add an eight-byte entry before the TC58NVG1S3H entry to restore
> > the correct geometry and ECC requirement for the GoFlex Home chip.
>
> What's the complete model for your chip? Mine is TC58NVG1S3HTA00.
>
> I guess I should also use a full eight-byte entry?

Added the full eight-byte entry for mine here for u-boot:
https://lore.kernel.org/u-boot/20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1=
-1-999b3cac40cc@gmail.com/

And for Linux here:
https://lore.kernel.org/all/20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-=
c783ab628c0d@gmail.com/

>
> >
> > Fixes: 1dee9a4539b7 ("mtd: rawnand: add Toshiba TC58NVG1S3H")
> > Signed-off-by: Shi Liang <dolphine1209@gmail.com>
> > ---
> >  drivers/mtd/nand/raw/nand_ids.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/drivers/mtd/nand/raw/nand_ids.c b/drivers/mtd/nand/raw/nan=
d_ids.c
> > index 966972beca2..62ab77c0fdc 100644
> > --- a/drivers/mtd/nand/raw/nand_ids.c
> > +++ b/drivers/mtd/nand/raw/nand_ids.c
> > @@ -32,6 +32,10 @@ struct nand_flash_dev nand_flash_ids[] =3D {
> >                 { .id =3D {0x98, 0xd1, 0x90, 0x15, 0x76, 0x14, 0x01, 0x=
00} },
> >                   SZ_2K, SZ_128, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1, SZ=
_512),
> >                   2 },
> > +       {"Toshiba 43nm SLC 2G 3.3V 8-bit",
> > +               { .id =3D {0x98, 0xda, 0x90, 0x15, 0x76, 0x14, 0x03, 0x=
00} },
> > +                 SZ_2K, SZ_256, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1, SZ=
_512),
> > +                 2 },
> >         {"TC58NVG1S3H 2G 3.3V 8-bit",
> >                 { .id =3D {0x98, 0xda, 0x90, 0x15, 0x76} },
> >                   SZ_2K, SZ_256, SZ_128K, 0, 5, 128, NAND_ECC_INFO(8, S=
Z_512),
> > --
> > 2.53.0
> >
