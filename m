Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB506606A331
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 07:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I6Hg3uIB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWGEIZof
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4C06C4116D;
	Sat, 19 Dec 2026 07:34:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xMk2f3futRxh; Sat, 19 Dec 2026 07:34:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 69C9F410FA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797665690;
	b=L/+EJ36sbx/vE3mf6sR2F3fd3l8nTtBqECRV6Q+eXQi/qO/3tzLjtnE7kOazDS/E4KGX
	 /fDnDfZsUXUWROWJD0Em24shgv4aMvWjfA5zKeAuWtunRhWebyxfwgzaeoMfR/mD5RTWf
	 bxqunFZp/B9erIrLuxZq2EOG9ZuIN9Sf5eRURs8MQJ/LZaHEpHCKX0/knnFu0keJuBp8f
	 Xo3bVaesf8QOszbHdmra0GvCHyklbyfTC1US7ywSOY1tBx+0fgzmQ3sn96fnxCAlkR3c3
	 +WmAUwJ0yIs8gJdJJAhpDu6/Kqh8vggQw9zNlfBiSLDH68h6ApxvBpwZ6cknYIxx7TQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797665690;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1AQcxB7SCGAKRuzivbcNxSuvun+cqe1XhHhzUF06qrc=;
	b=BD19lc98dK+ae94WvepxFJyi6qUEX3HFZV+2DU+lfnt49m0TdUro+PMNnzVqAMtxmWYY
	 Ax3xkxYio9gUeEbnFOwHDSR9o8WT2YOEtDZP40HBeyDenHoH6VfZs5yrqJyLlNmPXzL1o
	 dfxYjA25m0CYCvTSBm59rwdPW0GYRJcutPiEA9MEh0NyVjuWohgSv/iwDNXNiCnCCMb2s
	 NicaXS0+dPjyuVGs4GCJapQpv3k+DkIbmVRKsyyjKU2BggKDtKkB26P59MxobZcyJ3ur6
	 m5mQjDO17tm+FGDknCKadk0Fit65oh9BA9goqvNwf5YZ6AGCHyniZ81llhXPWv1AN0Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWGEIZof;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797665690;
	bh=1AQcxB7SCGAKRuzivbcNxSuvun+cqe1XhHhzUF06qrc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I6Hg3uIBRFBGuIxJWQlNEAnVimiOt+mohC5KOMs9yKcQzFvkbzkpZpKQJLawc8USa
	 YA9VsRWN8CmNBjB/P9cxkdZ40Q/q0lVn3ltZIYkaZwbXRso1lUa60fky1VX1d26cEp
	 QpmKlGWiVKFJKoibxqnU+kHFjEBmoxF91R4EpiDdCBkfFYtsM0gyaDcZbycD8G69Ck
	 Fp+cyLvWAtNBO/LOS2ioJgU1rKYdMb7A4yAB7OFM16J4wFDsl9lFg/hHuLnDXWofwf
	 ZUA2WKSpyC73MX1aU4MvffO45ww8NiaOSVHF6t/IuF3RfX2WhNKHZXQN+Qb6MXp7S+
	 JBUfkCN3Tcf7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 69C9F410FA;
	Sat, 19 Dec 2026 07:34:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C9DF9F3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 07:34:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AFDE0410FA
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 07:34:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EWDjXQ2DE2Ur for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 07:34:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BAE26410F9
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com;
 envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=xWGEIZof
Received: from mail-dy1-x1331.google.com (mail-dy1-x1331.google.com
 [IPv6:2607:f8b0:4864:20::1331])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BAE26410F9
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 07:34:47 +0000 (UTC)
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38a456f1491so7993265eec.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797665686; x=1798270486;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1AQcxB7SCGAKRuzivbcNxSuvun+cqe1XhHhzUF06qrc=;
 b=xWGEIZofnFtPvuFQbkmuZChHHnCi8sQhWncjyF9vlQrtVwBT00GMWDmAwXMeLUNreP
 zRRlpE50wUlcH3JP7QZAV06fHUAPwC9nl11SrthIRsUcFUq4d77/h0vfXHSwEYOUSOEN
 XMMwRNnuu+5fTaOGw8LuCgqnH7TvOpcy2rmHzqzFt2e7IvfRAQV1n8d84vZX5zGFJh+H
 C/tM3dqXF3eTm0LgWNH8RnHHNzWIsz8Kdyst2/Lz017yHoFH5UkrsxDnMqybZaqQ8KoP
 KgaBhhbKxmalj1USS80cW7eH07w10fXYdLxj8oP9i2eJhd1jhAY70Kwj0uLviKW57EDG
 o7wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797665686; x=1798270486;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1AQcxB7SCGAKRuzivbcNxSuvun+cqe1XhHhzUF06qrc=;
 b=0YK82iTY00Ed5JBRLSifYP5jBVpua9cOHsl+Hm9DM5Pyzgbirwv6wQ+VTf1B/mmX7t
 eU9VqhvtjS+q7g4movYlYgPd6LyRA7sXKUe+HgCNEC3P3dEjPdKI6O7ofBhTWnnyZADg
 RftUUW5hJAkKz0TQU+wabNvz3+tv0Zeqq7XJ26hzVWaPGWtv1/sM6BFIiM5Xe0GjaGAs
 CliIzR+AP3mm2ZztslK7KwpYqC1h5g3btVWcFXYwVDOPxFEt55Lvp9Jq7j+Ko7lLLZyb
 kamxc2VOARlaMy8kZ+Glfsq1Y0t5IiBTNapiZexrZ4JrQSWEKqwYpkCQbQS9TQiHl3B2
 SDLw==
X-Forwarded-Encrypted: i=1;
 AL+hErGsUmibH1jMc2kM5AcVMOcKlnEVRC6fliNcqXV4qaM9IRp9vFAieX8CMniuO2cDndLUA/ovb4o=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHUsGhN0WWHr2vHbj8GO/KmN6QUb7LDO/eq63ziYW3OoJNYxIHy
 5ssKDEOsTl3kp9u/kNYxVGiF9nzSd5cvXY4oliIklCLHhC2XV/x075nygronlcksHZ8Mg5qvtYg
 eloMYF2n4YY0b0E6wsmRJ0AXNXWPgPis=
X-Gm-Gg: AZFdTZedgt2YHluGStM4w4WZzEc0HgqCALd4dfSdhgET9ZAnIzQKQH5qb/nCahE/Djs
 +Z/bdVkz1lmMs16+4CuW/sd7tW0D60kS4h+mNB6LZgvWbyfOWRmODExbFTn198NPXHhO1ao/iCT
 gWN8OxBWpSKHwA93zrHZ1sMouQtgG6j18pg2Y5FfiOSS2xzYIMXc59JGXbBM1vEmpBF8baJQGiB
 /NHD62NtmjIOgDEeux9d2Wv25dMqh46k0kvOWuyG+UC9ZVpVBKX/skveXd8j7kMqv3FHRCkHCPn
 uImNbi5eQUCVDJdEugNcTTVU5G+sm6aTmodcWNAhwccLZXCIMP/qG8FjyOo1DMjxTb1oo/sNsLU
 Tm64W6j5WmcvEz/5oDG81wCJRj/A00g8kiS+/ZyA/Ajedte43RP6XJfBEg7NDNTDS/jEReMWB+e
 YflRANCWc8C98weNNEw1/C60DB+wca5kuxVF6mL4rQlwzzsOVt4Go=
X-Received: by 2002:a05:7300:214b:b0:387:5be7:7a7 with SMTP id
 5a478bee46e88-38a9a042637mr1406917eec.12.1797665686154; Fri, 18 Dec 2026
 23:34:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213092209.113995-1-clamor95@gmail.com>
 <20261218223903.GA1650642@bill-the-cat>
In-Reply-To: <20261218223903.GA1650642@bill-the-cat>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 19 Dec 2026 09:34:35 +0200
X-Gm-Features: Aa3M54oyjB59BWUMET5StjQMZb5bZ5Vq6luRdeONxT__tHRNr-0vbSp6SEpPOz8
Message-ID: <CAPVz0n3-zxEWyvKR3oc7M4NZ8hwNuCMqStOuvqxZJCP5YHnE6Q@mail.gmail.com>
Subject: Re: [PATCH v1] boot: fdt: Handle already reserved memory in
 boot_fdt_handle_region()
To: Tom Rini <trini@konsulko.com>
Cc: Pranav Tilak <pranav.vinaytilak@amd.com>,
 David Lechner <dlechner@baylibre.com>, 
 Randolph Sapp <rs@ti.com>, Carlo Caione <ccaione@baylibre.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, u-boot@lists.u-boot-project.org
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

=D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 00:3=
9 Tom Rini <trini@konsulko.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Sun, Dec 13, 2026 at 11:22:09AM +0200, Svyatoslav Ryhel wrote:
>
> > This fixes the same issue described in commit 5a6aa7d59133 ("boot: fdt:
> > Handle already reserved memory in boot_fdt_reserve_region()"), with the
> > only difference being that boot_fdt_reserve_region() returns void and
> > therefore does not block the further boot process. However, error messa=
ges
> > still remain.
> >
> > Fixes: 623f6c5b6ab7 ("boot: image-fdt: free old dtb reservations")
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  boot/image-fdt.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/boot/image-fdt.c b/boot/image-fdt.c
> > index b2065404a55..439b658d8c5 100644
> > --- a/boot/image-fdt.c
> > +++ b/boot/image-fdt.c
> > @@ -112,7 +112,7 @@ static void boot_fdt_handle_region(u64 addr, u64 si=
ze, u32 flags, bool free)
> >               ret =3D lmb_alloc_mem(LMB_MEM_ALLOC_ADDR, 0, &rsv_addr, s=
ize,
> >                                   flags);
> >
> > -     if (!ret || ret =3D=3D -EFAULT) {
> > +     if (!ret || ret =3D=3D -EFAULT || ret =3D=3D -EEXIST) {
> >               debug("   %s fdt memory region%s: addr=3D%llx size=3D%llx=
 flags=3D%x ret=3D%ld\n",
> >                     free ? "free" : "reserve", ret ? " failed" : "",
> >                     (unsigned long long)addr, (unsigned long long)size,=
 flags, ret);
>
> Pranav, does this also solve the problem you fixed with
> https://lore.kernel.org/r/20261207043253.254780-1-pranav.vinaytilak@amd.c=
om/ ?
> Or Svyatoslav, do you prefer that other patch instead? Thanks!
>

I do not mind any patch from anyone as long as issue is fixed tbh.

> --
> Tom
