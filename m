Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C01606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 16:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GjNmgqkn;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=FENZ/1gl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BD16A40661;
	Tue, 22 Dec 2026 16:54:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Efngx7cYwm71; Tue, 22 Dec 2026 16:54:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 92674405B1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797958493;
	b=g+aFGvbv3vx6ndL6CAA6fCUe+B2rl+lcnpxMQk8vjb3DXdehNWP2HLCS+B/rF/2p0fQS
	 jIY15Hqz6PldpXyIbbURuBb1bNgQdh19YQf9yt/9G1nppn60Uc744to7mTo3BiD86D3W0
	 rE1qmoEjK3bQbTJMFwN3k13j23pO3JKwnV+OKNC494VoRcYZ9AvdR2WTTcNnZASDiz8rE
	 xiACgpjS1StVxsybVvJJUAX0F0LmIN/E91aZ2yybQy4T1UW+JazjqE9gxeb2lfpRChmC1
	 3arXHTMcmW3y4zqUXqXZ4tmtgukxG3mRVB7OdG4Zbs0kqSNAJiEVGQsHk92VJxQY/AA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797958493;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=oZ7q/WHErqS0g+vHUXj1ZxZMbv1q9AaneyrlBvMBmck=;
	b=UxBx/z9ZbSc6LaIltCRrridFv3xkTgk+dYKgdNLL31S+mRUvmBUTVb9Phw21QzIMnQJz
	 i7uocbrZizx35u06F+CnN5h2TEkJnUBUe+H8jXrtUDiJy5qrHoXVZxz+HF2Kqfhb7iVbV
	 BISD4SKe0B1s+UR1GKIpk2Ld0sfgVYIMxayfP2azceeD89g+wgO+aMubSR2OSegiTDQyI
	 mfHuK3T526VCYgrkCsXEStRCLf15dN58JkecLnGdDhifoi5LBBavV6PLybb3vmKfZVSbi
	 Tf9ALGU6G4YooH2eCY+qeN6BCTp0a4LFZWFXdoDWq9FIUeYz4lpOC4m3Gmts85Dy6Mg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797958493;
	bh=oZ7q/WHErqS0g+vHUXj1ZxZMbv1q9AaneyrlBvMBmck=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=GjNmgqknOQqx7csbs+9opka4MpKmf2jN2A7F3hcOgR/sYidGnPvEapw4sXc6RRy9L
	 9pNIKTiZUx6bSZjFtorS6QFoOYu7QU3dYb+RSXzzUqhGPStuGulfjfrcEPEXUhBkwZ
	 HCdnNieEAeWEEj8lb3Hq6Gv3PQCqMMa+1cXJCsxhOdrX7NpKUjNbj+xrLvE9ViAb/c
	 kEETWoxFTVDLQR/YHMGcAPMNk42OX4V/Yx6OclSisirEWotFLPhiWxMJT6wNWw6Ppa
	 6biYb+/J4ROMY0gvmmdow+CVyYIF3Dh8aEIsTu8n1pkvh0RTdQhIFqOA5PUvKo+1mz
	 s0aWwpQJIkecw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 92674405B1;
	Tue, 22 Dec 2026 16:54:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BD3435E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 16:54:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3DA26400C8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 16:54:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6QSzkWnvxkWY for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 16:54:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 179E540098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::29; helo=mail-oa1-x29.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=FENZ/1gl
Received: from mail-oa1-x29.google.com (mail-oa1-x29.google.com
 [IPv6:2001:4860:4864:20::29])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 179E540098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 16:54:49 +0000 (UTC)
Received: by mail-oa1-x29.google.com with SMTP id
 586e51a60fabf-46556b9e02cso772267fac.1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797958489; x=1798563289;
 darn=lists.u-boot-project.org; 
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oZ7q/WHErqS0g+vHUXj1ZxZMbv1q9AaneyrlBvMBmck=;
 b=FENZ/1glcTGLSuDl1aD67EhPqRcAKPIkpGahbsETiYnmB8PCxenNPMacf7QkTbe4zs
 GdGywSLw/uAm4eV3VMEqsC1xPwGfBtw2lnh5lb9phV2ScIPysxAPi98HINhFnqcwPtbO
 BGkVL3O83lGZ+BzenzBNc35XKa/UnVqvnq9Zk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797958489; x=1798563289;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oZ7q/WHErqS0g+vHUXj1ZxZMbv1q9AaneyrlBvMBmck=;
 b=zaF7FnJxpdxzMeMdfXri/l6zg+LyXZo1vpfXofx7gKJB86Hxo3apZi49RGC9HNCvMN
 lBaZpTwqp9krQ7ZR2XWxSqEnClBOKOAPRgtOu6IJ2IwShPpg7+wkukYq9H1hqnCwbYcW
 j1/BomIeGoP30y4HNbg3Bp1dpjgWOJyXRKdL/Em+R9fsrJVA+NZ/5fpFFgt8C7virseo
 fbFz8MBjg9j8VxqZZCpFdJXDZhK8kw9V4NpyI6UCkZlI4cOCVtAuWUao9v/HIz8xlRV6
 bPk5u7Y2i1sZ/oqnopJ0zC6fgY4YBKdKym56JpgTExvFs8gV5PPo3iNAWBj+IeOyhPWB
 cv6w==
X-Gm-Message-State: AB4q+uGAUjGphYQjLVZq+uNB4or4ueRZ8ZpPwE5nSVJAZqSCAVuoFV1Q
 MFaVo+M0TDR9UVSTQygkQ03IGURdcTJoAWo1SOeA2ArSFUdsGa+6QxmjKm6i29Ma2NYN3wnaFb5
 mQkHzSOrXDw==
X-Gm-Gg: AZFdTZf63CyX2rZsvTzUeY2ferfzbBLjQRxxOYbdThtjQSQs8P6vSPUvHZFwo29yAFs
 SeBAZPupP9PcrX3Vlk/3y0N8vhZmCZFPONsbU7NXPXDxnDVzpgHqvRmXAL8LrIbk0CNaGMhdrTz
 f9XETYPVMiYcu8BI52hmhQAeCkt8YUgfMqsWRTMP1R1ARWOEBhvAbGL4a0OQP655F/tQ9N1VJ79
 grEWkA3bK+GmRl9B0+2vrlQPiddfiA8NMneRBDtW89mtQ3l8pZL/Z7y5vvjV6KtDqKVEPrqUMNe
 7KkZo9l73I7A5LT4Yucd1IpNNG4oYZL7U885kmRM0GWoGvdL043iCtr3ZwPQsBFAmjAWWcRLz91
 MvZb1hAL+B36K7SiMhSgci0R0LXCtokpIiQTRPhLzfrOZjnWev2O7sY/tpRdMV4/xGOMYA2VXzD
 kUKA7fSlObiFz/HdP/pHv9mJOGFbV4Q6Aj4ZPDm1LUqSouX5NCcdA9rwSI/G0K8V32DAYg/vA2n
 ehkCX6rlbCxV/L53c2ATe8tGe75AqADvvu3AEW+q8DSwaSBwBNBZv8eVF7L1DylmwVmemA6XPJF
 mSVfcfmiZo1XIka1UNahQHH+ecOWdcAEMK3GciCPW2VxWUBPQYjqiMDfQYwT0VgcV2s4x/z5y+P
 3oP/5UCixN3ooh5D9Q9Dy7LPuEuQlxtTBax6bWVv4lpRorIiMUww1sNgCK/THEbdNG4F/MZclNC
 Z56elkD6uP4wNJodThNq8q0v9ZCBx2nhD+8GnGPdHkGL22LM9KgbXH
X-Received: by 2002:a05:6870:812f:b0:50e:c516:2840 with SMTP id
 586e51a60fabf-5197cb78f56mr2493783fac.6.1797958488681; 
 Tue, 22 Dec 2026 08:54:48 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-512097ae65asm10019378fac.6.2026.12.22.08.54.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:54:47 -0800 (PST)
Date: Tue, 22 Dec 2026 10:54:45 -0600
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: Fwd: New Defects reported by Coverity Scan for Das U-Boot
Message-ID: <20261222165445.GD7757@bill-the-cat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="Lvy47pHkPLDLBIYo"
Content-Disposition: inline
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


--Lvy47pHkPLDLBIYo
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hey all,

A few new problems with the EFI image clean up it seems.

---------- Forwarded message ---------
=46rom: <scan-admin@coverity.com>
Date: Tue, Dec 22, 2026, 10:19=E2=80=AFAM
Subject: New Defects reported by Coverity Scan for Das U-Boot
To: <tom.rini@gmail.com>


Hi,

Please find the latest report on new defect(s) introduced to *Das U-Boot*
found with Coverity Scan.

   - *New Defects Found:* 4
   - *Defects Shown:* Showing 4 of 4 defect(s)

Defect Details


** CID 664290:         (FORWARD_NULL)
/test/lib/efi_image_loader.c: 480           in
lib_test_efi_image_parse_section()
/test/lib/efi_image_loader.c: 485           in
lib_test_efi_image_parse_section()


___________________________________________________________________________=
__________________
*** CID 664290:           (FORWARD_NULL)
/test/lib/efi_image_loader.c: 480             in
lib_test_efi_image_parse_section()
474     	test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTRIES, 1);
475     	img.sections[0].PointerToRawData =3D 0xfffffe00;
476     	ut_asserteq(false, parse_image(TEST_IMAGE_SIZE));
477
478     	/* The file alignment is not a power of two */
479     	test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTRIES, 1);
>>>     CID 664290:           (FORWARD_NULL)
>>>     Dereferencing null pointer "img.opt32".
480     	opt_set(&img, FileAlignment, 3 * TEST_FILE_ALIGN / 2);
481     	ut_asserteq(false, parse_image(2 * TEST_IMAGE_SIZE));
482
483     	/* The file alignment is 0, which is not a power of two either */
484     	test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTRIES, 1);
485     	opt_set(&img, FileAlignment, 0);
/test/lib/efi_image_loader.c: 485             in
lib_test_efi_image_parse_section()
479     	test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTRIES, 1);
480     	opt_set(&img, FileAlignment, 3 * TEST_FILE_ALIGN / 2);
481     	ut_asserteq(false, parse_image(2 * TEST_IMAGE_SIZE));
482
483     	/* The file alignment is 0, which is not a power of two either */
484     	test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTRIES, 1);
>>>     CID 664290:           (FORWARD_NULL)
>>>     Dereferencing null pointer "img.opt32".
485     	opt_set(&img, FileAlignment, 0);
486     	ut_asserteq(false, parse_image(TEST_IMAGE_SIZE));
487
488     	/* Two sections share their raw data */
489     	test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTRIES, 2);
490     	img.sections[1] =3D img.sections[0];

** CID 664289:       Null pointer dereferences  (FORWARD_NULL)
/test/lib/efi_image_loader.c: 437           in
lib_test_efi_image_parse_headers()


___________________________________________________________________________=
__________________
*** CID 664289:         Null pointer dereferences  (FORWARD_NULL)
/test/lib/efi_image_loader.c: 437             in
lib_test_efi_image_parse_headers()
431     static int lib_test_efi_image_parse_headers(struct unit_test_state =
*uts)
432     {
433     	struct test_image img;
434
435     	/* The headers run past the end of the image */
436     	test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTRIES, 1);
>>>     CID 664289:         Null pointer dereferences  (FORWARD_NULL)
>>>     Dereferencing null pointer "img.opt32".
437     	opt_set(&img, SizeOfHeaders, 2 * TEST_IMAGE_SIZE);
438     	ut_asserteq(false, parse_image(TEST_IMAGE_SIZE));
439
440     	/* The optional header is shorter than its fixed fields */
441     	test_image_init(&img, true, 0, 1);
442     	img.nt->FileHeader.SizeOfOptionalHeader =3D 0x40;

** CID 664288:       Null pointer dereferences  (FORWARD_NULL)
/test/lib/efi_image_loader.c: 423           in lib_test_efi_load_pe_measure=
()


___________________________________________________________________________=
__________________
*** CID 664288:         Null pointer dereferences  (FORWARD_NULL)
/test/lib/efi_image_loader.c: 423             in lib_test_efi_load_pe_measu=
re()
417     	/*
418     	 * LoadImage() takes a file alignment that is not a power of two, =
but
419     	 * the image cannot be hashed for its measurement: it must be mark=
ed
420     	 * as not authenticated, so that StartImage() refuses it.
421     	 */
422     	test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTRIES, 1);
>>>     CID 664288:         Null pointer dereferences  (FORWARD_NULL)
>>>     Dereferencing null pointer "img.opt32".
423     	opt_set(&img, FileAlignment, 3 * TEST_FILE_ALIGN / 2);
424     	ut_asserteq_64(EFI_SECURITY_VIOLATION, load_image(TEST_IMAGE_SIZE)=
);
425
426     	return 0;
427     }
428     LIB_TEST(lib_test_efi_load_pe_measure, 0);

** CID 664287:       Null pointer dereferences  (FORWARD_NULL)
/test/lib/efi_image_loader.c: 312           in lib_test_efi_load_pe_headers=
()


___________________________________________________________________________=
__________________
*** CID 664287:         Null pointer dereferences  (FORWARD_NULL)
/test/lib/efi_image_loader.c: 312             in lib_test_efi_load_pe_heade=
rs()
306     	hdr_size =3D ALIGN(table_end, TEST_FILE_ALIGN);
307     	size =3D hdr_size + TEST_FILE_ALIGN;
308     	ut_assert(size <=3D sizeof(buf));
309
310     	test_image_init(&img, true, IMAGE_NUMBEROF_DIRECTORY_ENTRIES,
311     			num_sections);
>>>     CID 664287:         Null pointer dereferences  (FORWARD_NULL)
>>>     Dereferencing null pointer "img.opt32".
312     	opt_set(&img, SizeOfHeaders, hdr_size);
313     	img.sections[0].PointerToRawData =3D hdr_size;
314     	for (i =3D 1; i < num_sections; i++)
315     		memcpy(img.sections[i].Name, ".bss", 4);
316
317     	/* The section with data overlaps the end of the section table */



View Defects in Coverity Scan
<https://scan.coverity.com/projects/das-u-boot?tab=3Doverview>

Best regards,

The Coverity Scan Admin Team

----- End forwarded message -----

--=20
Tom

--Lvy47pHkPLDLBIYo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayqrTgAKCRAr4qD1Cr/k
CmSBAQDLF8hDJgLczSc6UnZSto707GSI6ke62rVdkka3nfoaAwD/UP5wdLkH7Nyo
cnWnyUXXfPzBtjTFI9MHgwVRl1QczAw=
=f3Me
-----END PGP SIGNATURE-----

--Lvy47pHkPLDLBIYo--
