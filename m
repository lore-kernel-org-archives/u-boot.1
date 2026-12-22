Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9E6606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 18:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XjQvrj/r;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=E27/Hzbv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B71206087B;
	Tue, 22 Dec 2026 18:10:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i1eVHEA9xMzD; Tue, 22 Dec 2026 18:10:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8C70F60A37
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797963056;
	b=c5z4o3RottAnHFJIwOex4iEXsWWJcliSuivrM66VUS3ct/gyzbUXOFcQbbvCiH49s12k
	 zPZa6G/HVFtEbWvp+Jwgbn4Li4V62OqM3qdPdix8vY8IO2khvLoZbW0SJwIFavfS7uPxp
	 YKlx0IhNu1Al37FGnQldAUNoreLwzI3GMc3u+VsAFfiSsEWx5xgaAsnyI3z4DhanjAr5f
	 QsaIF0mJRAICcDB3VVPFfZnyN/1yIh+Ri0eYrEBilF1v8E3QdLVv6rKNwIVcan45+DDtF
	 BjpbmoutfUeS/AH85nP5nr9w6n0u6xjLse90iecgw7Z+5ul+N7Q0p2914R09zXfpe9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797963056;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=QSi24ixtJO9lBqfX9+lvvHKwBT7Q/ICIYsDWxVayffM=;
	b=JUDg02Fly3UKrZHo5Ut/a+rV9IiZlmWRgiNLTtD5crGDcgUgvoNIGX6qGOrlgYGBBJpb
	 gGiWd+RloIbnUTrephD9SApf0hVTE6BFOohicC78Siq2v0PEy0mGjfP4pLi9pqZnf/5oR
	 ahWbvjslHowLi5YHcPuSEe5kncQz2YQf5X3ZzDKRStEsmWj+kM8QHN6I2KUOwZto5u9Ro
	 o8PwFSejVUbLqhVtrdxyuQhzsxki2ViVyiH+qxgVM7JmVLBIFX5FZ259EpJDW47nsmtiQ
	 j+zfnymjP3+PBoRKio4xCCiYCSro30g/ufK9YHW4g/GOo70pJvrmDHqFi/xYKE3JKFQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797963056;
	bh=QSi24ixtJO9lBqfX9+lvvHKwBT7Q/ICIYsDWxVayffM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XjQvrj/rmaCptg763eFZnVV+Rmief1dLpw3aNJDNq8mdzG76WZpwVC3hIAxubKbfV
	 99X3qQjRO/zQ1Yi0VYvkJGUYCJqXDdwVJZUT4uPXv5f12mVUi3mEhWMGL2UAqji0CN
	 i2gcoyDIDWkNcwlIszO43pqE9UMM2aFQdThXGB4P7+jdxljKRFrrecpROGUuGW+wz3
	 QgRj1Y9G1ZDs/RaPztBbnDJSzzdXDZbSFGu19V51ng4BkmCdCqH/wSXX32wkZQUzOw
	 2R+WhO7/59fm8HT7RQETnl3Oe0DkXlw9hrEmuZBQEbE/s4fQVzUY+eziOxpkrFqHrH
	 4XveGXFDp88Dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C70F60A37;
	Tue, 22 Dec 2026 18:10:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B3F8105
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:10:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 60CFB40667
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:10:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y-McAlc7sxBL for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 18:10:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4970E403F0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::231; helo=mail-oi1-x231.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=E27/Hzbv
Received: from mail-oi1-x231.google.com (mail-oi1-x231.google.com
 [IPv6:2607:f8b0:4864:20::231])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4970E403F0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:10:53 +0000 (UTC)
Received: by mail-oi1-x231.google.com with SMTP id
 5614622812f47-4ed6d69bdfaso614779b6e.3
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 10:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797963052; x=1798567852;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QSi24ixtJO9lBqfX9+lvvHKwBT7Q/ICIYsDWxVayffM=;
 b=E27/HzbvxGafnXXAVk570k1TmhWU0ad2dGLp5GTDgRx0h4bka2n0PBzwdlWcxWhdzQ
 5pLz/zAboip0NQZetnKfMD06UOH4SW1muQjNpdph+IeWFeZxN5me9aIA9ei/RrTL6zUj
 MjtbmDzfqUrITHpnMTr91tEoK1JSJQwPCdAEA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797963052; x=1798567852;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QSi24ixtJO9lBqfX9+lvvHKwBT7Q/ICIYsDWxVayffM=;
 b=hSBBoFMyOT+1nGYDZJkoxp1i6K1WQ8cQoaI5NThBuwUPpixBIvc/ymL4OdrJO4NQAz
 zgXQhI3LW+nWQP0sqtkrCvfzQ9Zvs80V2K6lVAEtl4Kit/8SKrUPo2obXwEv/RxS7Hq6
 GvkGvOuUXwwCUhbwShrC4z8vypl5Z99l8WAmCRa+PRqhiNAnJaA/kWfJ4r1uvX4yhA0d
 THGBvyShn7KpnoNdkHdiLHJL6p9qxpiQUtVEhMv9h3adblznA14sSkj77XnOi+2TbGaw
 NROwCm6fm/hUIXrecTMRWPzdiIlgf4bOcP33ry6aN914eWFT/lRK0vDX3Qfcwo8fnd76
 5u6Q==
X-Gm-Message-State: AB4q+uEoP0i1oDELGY9cEmcomGGzxeGTYotLi/CuLXMP2mg2qCWqBP5k
 VAQn6lfGpWEcbyak07/z/Ec3xHTWoF1phwvAjJZRFnBRJM/80NGeC0MAdPqgYAn54aI=
X-Gm-Gg: AZFdTZfkW1cwI6Ffj2IkU2H44xH7iHgkr1lykk9Pc5TFLc4tAOS1NliAxvclufn12gX
 6AjrlX/VpwsYbWolcGyvrTrn1ceHe+FuhypPodHaPePQ0lDpVIZA3JWC2GrSbNxSg1NUA43z7n8
 31/anAdONl1WD9rQEI6KKaRVoW9AKgw1zmSla4qcnL0b68fXMEe0RfTfEQUrSkiKnTk9roYW+fN
 mvvszVA7yoiaJEsrmsqzTG9B9DfEfkOb4w2hyWXhV12AD/6Q7bc+f2EJiIRYSkwBeRxt/MDeitM
 Cg7sjKK+7XZPzykYRvx90aQfd4U7GnZ8c74PAhYRF4gxV+zXvbGYZQTnCc312dZauURGtKkMCpH
 qtMTkoihRle36XnZtPrp8c+1skpHCQcT2Eu3e7z4kgx/UiMuUKrABUG13C20HM5JcXFcxG/6aHw
 iyJiVSleVW+jpe2menFZqK3hRKSDtZRT7xTufz+es3GyD0krfq25FmL5ij/JqNLJ4rRKoLX2vNQ
 WAWW7XGkYE2vrDgrp9yH49o4ua5gHMsDDVX3N4+DCaDnh2VJv2S5b+ge2xBd4bavWl707zic3a5
 4KU9b682ePPdSLcolZDnLE8FSMzHigNrF2EUkMzIdR0HPwrc1bOoTR/YgdZWl7CSOWXQfLbCyVn
 BmWTrEpgUvtSLLW1P5mThuzO3n9AX5MPt29rrOA4HVI1++5e7xTq0ANkm9K1z4x4XsTO2ziCWGp
 7U6p08io57WENzkGZ6qm5FqaG5va2PBuCINp79VnBaxTmQeX90a5JE
X-Received: by 2002:a05:6808:c215:b0:57f:5bae:3bfe with SMTP id
 5614622812f47-589a2d3ffe7mr2318117b6e.35.1797963052634; 
 Tue, 22 Dec 2026 10:10:52 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-585664cfec9sm7687436b6e.9.2026.12.22.10.10.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 10:10:52 -0800 (PST)
Date: Tue, 22 Dec 2026 12:10:50 -0600
From: Tom Rini <trini@konsulko.com>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: Re: New Defects reported by Coverity Scan for Das U-Boot
Message-ID: <20261222181050.GG7757@bill-the-cat>
References: <20261222165445.GD7757@bill-the-cat>
 <CAC_iWj+qDqg-Jux13mbiAH-1HJOSQqdgYj6e+RXXbotw=WyOZA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="bP4n2OUm8WTx//I3"
Content-Disposition: inline
In-Reply-To: <CAC_iWj+qDqg-Jux13mbiAH-1HJOSQqdgYj6e+RXXbotw=WyOZA@mail.gmail.com>
X-Clacks-Overhead: GNU Terry Pratchett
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


--bP4n2OUm8WTx//I3
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 08:08:11PM +0200, Ilias Apalodimas wrote:

> Hi Tom,
>=20
> All these seem false positives from coverity

OK, thanks, I'll update the dash board when I pop in there next.

>=20
> Thanks
> /Ilias
>=20
> On Tue, 22 Dec 2026 at 18:54, Tom Rini <trini@konsulko.com> wrote:
> >
> > Hey all,
> >
> > A few new problems with the EFI image clean up it seems.
> >
> > ---------- Forwarded message ---------
> > From: <scan-admin@coverity.com>
> > Date: Tue, Dec 22, 2026, 10:19=E2=80=AFAM
> > Subject: New Defects reported by Coverity Scan for Das U-Boot
> > To: <tom.rini@gmail.com>
> >
> >
> > Hi,
> >
> > Please find the latest report on new defect(s) introduced to *Das U-Boo=
t*
> > found with Coverity Scan.
> >
> >    - *New Defects Found:* 4
> >    - *Defects Shown:* Showing 4 of 4 defect(s)
> >
> > Defect Details
> >
> >
> > ** CID 664290:         (FORWARD_NULL)
> > /test/lib/efi_image_loader.c: 480           in
> > lib_test_efi_image_parse_section()
> > /test/lib/efi_image_loader.c: 485           in
> > lib_test_efi_image_parse_section()
> >
> >
> > _______________________________________________________________________=
______________________
> > *** CID 664290:           (FORWARD_NULL)
> > /test/lib/efi_image_loader.c: 480             in
> > lib_test_efi_image_parse_section()
> > 474             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_EN=
TRIES, 1);
> > 475             img.sections[0].PointerToRawData =3D 0xfffffe00;
> > 476             ut_asserteq(false, parse_image(TEST_IMAGE_SIZE));
> > 477
> > 478             /* The file alignment is not a power of two */
> > 479             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_EN=
TRIES, 1);
> > >>>     CID 664290:           (FORWARD_NULL)
> > >>>     Dereferencing null pointer "img.opt32".
> > 480             opt_set(&img, FileAlignment, 3 * TEST_FILE_ALIGN / 2);
> > 481             ut_asserteq(false, parse_image(2 * TEST_IMAGE_SIZE));
> > 482
> > 483             /* The file alignment is 0, which is not a power of two=
 either */
> > 484             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_EN=
TRIES, 1);
> > 485             opt_set(&img, FileAlignment, 0);
> > /test/lib/efi_image_loader.c: 485             in
> > lib_test_efi_image_parse_section()
> > 479             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_EN=
TRIES, 1);
> > 480             opt_set(&img, FileAlignment, 3 * TEST_FILE_ALIGN / 2);
> > 481             ut_asserteq(false, parse_image(2 * TEST_IMAGE_SIZE));
> > 482
> > 483             /* The file alignment is 0, which is not a power of two=
 either */
> > 484             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_EN=
TRIES, 1);
> > >>>     CID 664290:           (FORWARD_NULL)
> > >>>     Dereferencing null pointer "img.opt32".
> > 485             opt_set(&img, FileAlignment, 0);
> > 486             ut_asserteq(false, parse_image(TEST_IMAGE_SIZE));
> > 487
> > 488             /* Two sections share their raw data */
> > 489             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_EN=
TRIES, 2);
> > 490             img.sections[1] =3D img.sections[0];
> >
> > ** CID 664289:       Null pointer dereferences  (FORWARD_NULL)
> > /test/lib/efi_image_loader.c: 437           in
> > lib_test_efi_image_parse_headers()
> >
> >
> > _______________________________________________________________________=
______________________
> > *** CID 664289:         Null pointer dereferences  (FORWARD_NULL)
> > /test/lib/efi_image_loader.c: 437             in
> > lib_test_efi_image_parse_headers()
> > 431     static int lib_test_efi_image_parse_headers(struct unit_test_st=
ate *uts)
> > 432     {
> > 433             struct test_image img;
> > 434
> > 435             /* The headers run past the end of the image */
> > 436             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_EN=
TRIES, 1);
> > >>>     CID 664289:         Null pointer dereferences  (FORWARD_NULL)
> > >>>     Dereferencing null pointer "img.opt32".
> > 437             opt_set(&img, SizeOfHeaders, 2 * TEST_IMAGE_SIZE);
> > 438             ut_asserteq(false, parse_image(TEST_IMAGE_SIZE));
> > 439
> > 440             /* The optional header is shorter than its fixed fields=
 */
> > 441             test_image_init(&img, true, 0, 1);
> > 442             img.nt->FileHeader.SizeOfOptionalHeader =3D 0x40;
> >
> > ** CID 664288:       Null pointer dereferences  (FORWARD_NULL)
> > /test/lib/efi_image_loader.c: 423           in lib_test_efi_load_pe_mea=
sure()
> >
> >
> > _______________________________________________________________________=
______________________
> > *** CID 664288:         Null pointer dereferences  (FORWARD_NULL)
> > /test/lib/efi_image_loader.c: 423             in lib_test_efi_load_pe_m=
easure()
> > 417             /*
> > 418              * LoadImage() takes a file alignment that is not a pow=
er of two, but
> > 419              * the image cannot be hashed for its measurement: it m=
ust be marked
> > 420              * as not authenticated, so that StartImage() refuses i=
t.
> > 421              */
> > 422             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_EN=
TRIES, 1);
> > >>>     CID 664288:         Null pointer dereferences  (FORWARD_NULL)
> > >>>     Dereferencing null pointer "img.opt32".
> > 423             opt_set(&img, FileAlignment, 3 * TEST_FILE_ALIGN / 2);
> > 424             ut_asserteq_64(EFI_SECURITY_VIOLATION, load_image(TEST_=
IMAGE_SIZE));
> > 425
> > 426             return 0;
> > 427     }
> > 428     LIB_TEST(lib_test_efi_load_pe_measure, 0);
> >
> > ** CID 664287:       Null pointer dereferences  (FORWARD_NULL)
> > /test/lib/efi_image_loader.c: 312           in lib_test_efi_load_pe_hea=
ders()
> >
> >
> > _______________________________________________________________________=
______________________
> > *** CID 664287:         Null pointer dereferences  (FORWARD_NULL)
> > /test/lib/efi_image_loader.c: 312             in lib_test_efi_load_pe_h=
eaders()
> > 306             hdr_size =3D ALIGN(table_end, TEST_FILE_ALIGN);
> > 307             size =3D hdr_size + TEST_FILE_ALIGN;
> > 308             ut_assert(size <=3D sizeof(buf));
> > 309
> > 310             test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_EN=
TRIES,
> > 311                             num_sections);
> > >>>     CID 664287:         Null pointer dereferences  (FORWARD_NULL)
> > >>>     Dereferencing null pointer "img.opt32".
> > 312             opt_set(&img, SizeOfHeaders, hdr_size);
> > 313             img.sections[0].PointerToRawData =3D hdr_size;
> > 314             for (i =3D 1; i < num_sections; i++)
> > 315                     memcpy(img.sections[i].Name, ".bss", 4);
> > 316
> > 317             /* The section with data overlaps the end of the sectio=
n table */
> >
> >
> >
> > View Defects in Coverity Scan
> > <https://scan.coverity.com/projects/das-u-boot?tab=3Doverview>
> >
> > Best regards,
> >
> > The Coverity Scan Admin Team
> >
> > ----- End forwarded message -----
> >
> > --
> > Tom

--=20
Tom

--bP4n2OUm8WTx//I3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayq9KQAKCRAr4qD1Cr/k
ChVHAQCpdF5ETDO1kEbhHIKqs7tVba6dX0SwwSwes30sMlF6JAEAv30bKiJrHn3n
ukOim4ciGEpeUoFU/zZJM8Bv7B3b0gg=
=oMYN
-----END PGP SIGNATURE-----

--bP4n2OUm8WTx//I3--
