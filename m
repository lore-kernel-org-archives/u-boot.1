Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181E1606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 08:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IJPJqJVM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCizlT/h
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 629E4822DE;
	Fri, 18 Dec 2026 08:11:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dS40oEzA92UV; Fri, 18 Dec 2026 08:11:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 40EA3822D6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797581477;
	b=KzZ1VWZla0IDpWAdsLB/0o+gjwfn7W3XZ1L3RYLznn3MRv9T8D2nlrszE/aqCDB1zY8P
	 XoYKQ+qqL3YBvVAewf+ExMicqEhJGbFTJTWY/hrZGUxlwKJ41mNtnK8cDBtyC1zEWfkDD
	 hurtkO7HVntViHl+p1hgoLs9i8+PyNydrCAaVv8J0XdgkkyZSHRGf4iGzlQDb77AhGGPZ
	 cFy1Qu1jmAxl27RxDj98ErBaazRBu/gTlNz9I1TU1VYzXfINv24RgjC9pNWkt2HeLItvs
	 4RvETkWg839L+F9l9clVZZC/h/qA64URLkf4FOeiWtnfglMPkvVKa+DMBfU1GfD7WkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797581477;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=4h2vQsROM4B7RQvkBKPQxD9/T0/oUAtLRBIwjleuQb0=;
	b=nSUAmWuB3kXy5Zq+WGYwEZctO8SAWmNLhMwJwUGHQRP8upAflOty0J6DD3ETzae+mZs3
	 0b3sc1UvDIO4jApKJSy9DB4rFSQ6wVgKLsQGJ7lxuQ8BwGvUM1MZK/YsTVbMav1MFgXQo
	 vIDATnGxcgpsA1B/JdQtGn/i65KqpZnAlwlsveCl7ofqyXkAh+PUbDKF3yEQS1nNg6Buj
	 QzOFLqhDFPFo/yt9FqLNVxMuenZWL8e1+jd125oLTqxv5GdI5qp9KePFGP/OaoeE0oudL
	 H27QEne7r7AR881kWtluBjlxizRkevIQVeoFjIwoVzBr9x68dTCr/rFNI2y6mxWEj7Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797581477;
	bh=4h2vQsROM4B7RQvkBKPQxD9/T0/oUAtLRBIwjleuQb0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IJPJqJVM9CHoAEM/PIdiusPxVOhnv0Zcg7AO6h/9bVwWMPae2vnuot7sT3/7AHiOk
	 efJDdur5FkZgmpx/yDMskzLj+uPRVUrULOCmc2rigJtdEaKiD9862T8y8QT0MFZOFP
	 xNZN0/MRtAD2saT3IhuB3XaYzl5iJUbQLTJKWPvNsL3pE0/7TnM1GGy8tsXyR+nGJK
	 UEWXyxOiPBKUpx/tJrDazPXi0pTIanNoRicKrDgVp0sBY39kWoTjYZv5TeV4xyA2uV
	 rDLUTclxAF8D2PWRo+2YtJj4UlwanvxhjF0wDivDoTTMJCDl+WTSqWWrtMne7Jj+08
	 u85hD+IBtrIUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 40EA3822D6;
	Fri, 18 Dec 2026 08:11:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D1CE22A8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:11:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B662341002
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:11:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nMKBTBv_BMJy for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 08:11:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6062E40FEE
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=CCizlT/h
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6062E40FEE
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:11:13 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c56b64846dbso94179466b.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 00:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797581472; x=1798186272;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4h2vQsROM4B7RQvkBKPQxD9/T0/oUAtLRBIwjleuQb0=;
 b=CCizlT/hurdRTpqYjqRXJQBbeDhWzSQ4BfJA+Oz3DuzmEWhf4pNh10aQ/c5Mn1hbTf
 9h77D2M1rKYsm6SwuGW1xQn77HHwee7EEAjFc34yQPfsW8GyEd+1QzStmflC2zBAQEMX
 JQr9OtgDr2ywDH9RffvPGS/EwjdLU+IwQXFgk7N9xZZhxUYkz7VlWpfnF7LiamfmK3+o
 /+DbTqDyLZoHWBMP2J+qQKvgej1UAJBJbc+TNFCf7jhcYOIrJeSiPn26EOEfotVXEW/z
 37+txnCRe4Is8oyIP+EM2nqoII0HaQgRo9z4ts/lfsAJW3QaCkQ8j2oY/dYxjCYPWuql
 U1Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797581472; x=1798186272;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4h2vQsROM4B7RQvkBKPQxD9/T0/oUAtLRBIwjleuQb0=;
 b=nMkCceAXC6AYIpG/02+IG7Lo1/oDfPqPIiCdaw8g3TnjajMqAYyjIAj8XkKotzKT0X
 sECHq8QTK25myO94u/YejprL3AC/vtVMHz85irHw5GzT5toMUxOCR1yvATEOCGeBp8Qw
 vGfqFB1MCDLO23NrzmQH59ZZQqK66U/WmQMaNwFREE2OX9M8RKMkvWc2kOChNBnbahsy
 Af7s1dP1CKRAFZWubh8DD5ZaJVFiBY5wm6FuwgxQC9IDiipe7FJ+Eibif3GyobHKcDSe
 qzqRqmErcLkPgw5YqdDprJKr0a9NNhwwg1QGPJxyBLm8YxSC9q5C8+USUfiJ8A5ypg0n
 wo5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEEtL7DV6EDFLdskyQPkD3DVoIv0UysB4d9MrONtsDlXRfoN3XMKSLcnkhiM2JUsCGN8kk765A=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFVSk4XQ/eM3Ieyl3IOVnhN96nuBWv3FCBMdBjBUcjV5G3HFKmw
 biB7ss97mujb7hukGNQMIEsjfR1Kdc1cFTQb2/8ld38PU/rHN0UMtZ7dgyM/fM3rkYrhOmYypv9
 +DzlVE/8QdCxo4TuFkJXGs7pE1XxjiHmsnix0VBw=
X-Gm-Gg: AZFdTZfCsflzlpr300viGCxIlCzTwObFccd+sR2MTkPjSSl2+Kkuqd/14eITnLHBr+L
 sn3Qx1R0a1Gbl9Y54PTK4fWS0G8Ul+qcuEYCcToj0zhKp9AaWuNX5erykFL9tv5VFS2Suj92hIa
 6nKWa7krUD1s8VazyvFB4OCEhrcpJ7EhKHdiPzGIBSVaKs9V0WqJ2s9fW5bGl282OVZNT0xPXGv
 cLWh1BxzoZRVQAIqLZAr/JHk8BU6GavpGeaBW3EUz58L/D4ywJmREDpJXL2AiZDKo4ZOZU7sA2F
 TnYWRRpr1x2nEGDgncxB28G+Bd8jMbN9Frsm4jUPo3m+FWbc3aP+C9qg7B/RvQ4FTmfc0o4CyyU
 jdqUUtnm1Nurj2q5NjxdikFSill8MRvlTDe5V01RAMtk/4Mw/RuemdWmfSps=
X-Received: by 2002:a17:907:d89:b0:c56:10ea:6db7 with SMTP id
 a640c23a62f3a-c56a36fadeemr298039666b.15.1797581471710; Fri, 18 Dec 2026
 00:11:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216152504.GV3263933@bill-the-cat>
 <OSCPR01MB1501918655B99FCDDCCBE129DBC5D2@OSCPR01MB15019.jpnprd01.prod.outlook.com>
 <20261217150840.GD3263933@bill-the-cat>
In-Reply-To: <20261217150840.GD3263933@bill-the-cat>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Fri, 18 Dec 2026 09:11:00 +0100
X-Gm-Features: Aa3M54rFZ90lyTTUdtjOYInt_-bNgEOV8LWGnnLdx09DG6B3yKgOOfpLVO54H_M
Message-ID: <CAC928Hbiv7LcfEZ-ita=UVr2i2Tf+dA=BzGRGVUMs7McSyAdew@mail.gmail.com>
Subject: Re: [PATCH] Makefile: tune LZMA compression parameters for smaller
 binary
To: Shiji Yang <yangshiji66@outlook.com>
Cc: suraj.hanumantkakade@amd.com, u-boot@lists.u-boot-project.org, 
 Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Il giorno gio 17 dic 2026 alle ore 16:08 Tom Rini ha scritto:
> On Thu, Dec 17, 2026 at 08:02:37PM +0800, Shiji Yang wrote:
> > On Wed, 16 Dec 2026 09:25:04 -0600, Tom Rini wrote:
> >
> > >On Wed, Dec 16, 2026 at 10:01:00PM +0800, Shiji Yang wrote:
> > >
> > >> When xz-utils exists, use xz --format=lzma with lc=1,lp=2,pb=2. This
> > >> reduces the image size by ~3 KiB for gardena-smart-gateway-mt7688
> > >> (274128 --> 271138 bytes). Legacy LZMA utils lack support for these
> > >> options, keep the original lzma as fallback.
> > >>
> > >> Signed-off-by: Shiji Yang <yangshiji66@outlook.com>
> > >> ---
> > >>  Makefile | 4 ++++
> > >>  1 file changed, 4 insertions(+)
> > >>
> > >> diff --git a/Makefile b/Makefile
> > >> index b7e0cf5dc12..2ba1a6cc719 100644
> > >> --- a/Makefile
> > >> +++ b/Makefile
> > >> @@ -1359,7 +1359,11 @@ quiet_cmd_pad_cat = CAT     $@
> > >>  cmd_pad_cat = $(cmd_objcopy) && $(append) || { rm -f $@; false; }
> > >>
> > >>  quiet_cmd_lzma = LZMA    $@
> > >> +ifeq ($(shell xz --version >/dev/null 2>&1 && echo yes || echo no),yes)

I would suggest:

ifneq ($(shell command -v xz 2>/dev/null),)

instead.

Regards,
Massimo

> > >> +cmd_lzma = xz --format=lzma -c -z -9 --lzma1=lc=1,lp=2,pb=2 $< > $@
> > >> +else
> > >>  cmd_lzma = lzma -c -z -k -9 $< > $@
> > >> +endif
> > >>
> > >>  cfg: u-boot.cfg
> > >>
> > >
> > >This is interesting, and I can see similar results too. How did you come
> > >up with the lc/lp/pb parameters?
> > >
> > >--
> > >Tom
> >
> > I noticed OpenWrt uses these parameters to compress the Linux kernel:
> > https://github.com/openwrt/openwrt/blob/fd8b60429dd515cbcf580a1b89774ba5bc5a3d8d/include/image-commands.mk#L600
> > Then I did some tests and realized this combination of parameters
> > is optimal for the program binaries.
> >
> > Test results:
> >
> > parameters     size
> > lc=1,lp=2,pb=2 0002564c
> > lc=0,lp=2,pb=2 0002565b
> > lc=2,lp=2,pb=2 0002568b
> > lc=0,lp=2,pb=3 000257fc
> > lc=1,lp=2,pb=3 00025812
> > lc=2,lp=2,pb=3 0002589b
> > lc=0,lp=3,pb=2 00025a3e
> > lc=0,lp=2,pb=4 00025a93
> > lc=1,lp=3,pb=2 00025aac
> > lc=1,lp=2,pb=4 00025aae
> > lc=2,lp=2,pb=4 00025af6
> > lc=3,lp=1,pb=2 00025bbb
> > lc=0,lp=2,pb=1 00025bc1
> > lc=0,lp=3,pb=3 00025bdb
> > lc=1,lp=2,pb=1 00025be1
> > lc=2,lp=2,pb=1 00025c25
> > lc=2,lp=1,pb=2 00025c37
> > lc=0,lp=1,pb=2 00025c6b
> > lc=1,lp=1,pb=2 00025c6f
> > lc=1,lp=3,pb=3 00025ccd
> > lc=3,lp=1,pb=3 00025dd4
> > lc=2,lp=1,pb=3 00025ddc
> > lc=0,lp=4,pb=2 00025e0e
> > lc=3,lp=0,pb=2 00025e38
> > lc=1,lp=1,pb=3 00025e4b
> > lc=0,lp=1,pb=3 00025e88
> > lc=0,lp=3,pb=4 00025e8d
> > lc=2,lp=0,pb=2 00025eba
> > lc=4,lp=0,pb=2 00025ed6
> > lc=0,lp=0,pb=2 00025f4b
> > lc=1,lp=3,pb=4 00025f4f
> > lc=1,lp=0,pb=2 00025f51
> > lc=0,lp=3,pb=1 00025f62
> > lc=0,lp=4,pb=3 00025ffd
> > lc=3,lp=1,pb=4 00026008
> > lc=3,lp=0,pb=3 0002602d
> > lc=2,lp=0,pb=3 0002604f
> > lc=2,lp=1,pb=4 00026054
> > lc=1,lp=3,pb=1 0002606d
> > lc=1,lp=1,pb=4 000260a9
> > lc=4,lp=0,pb=3 000260b6
> > lc=0,lp=1,pb=4 000260c3
> > lc=0,lp=0,pb=3 00026124
> > lc=3,lp=1,pb=1 0002612d
> > lc=1,lp=0,pb=3 0002612f
> > lc=2,lp=1,pb=1 00026169
> > lc=1,lp=1,pb=1 000261a9
> > lc=0,lp=1,pb=1 000261b2
> > lc=0,lp=4,pb=4 00026298
> > lc=3,lp=0,pb=4 000262b7
> > lc=2,lp=0,pb=4 000262f5
> > lc=4,lp=0,pb=4 0002634f
> > lc=0,lp=4,pb=1 00026359
> > lc=3,lp=0,pb=1 00026362
> > lc=0,lp=0,pb=4 0002637d
> > lc=1,lp=0,pb=4 0002639c
> > lc=2,lp=0,pb=1 000263a5
> > lc=4,lp=0,pb=1 000263e7
> > lc=1,lp=0,pb=1 00026400
> > lc=0,lp=0,pb=1 00026409
> > lc=1,lp=2,pb=0 00026507
> > lc=2,lp=2,pb=0 00026541
> > lc=0,lp=2,pb=0 00026544
> > lc=0,lp=3,pb=0 00026942
> > lc=1,lp=3,pb=0 000269f7
> > lc=3,lp=1,pb=0 00026adc
> > lc=0,lp=1,pb=0 00026b0c
> > lc=2,lp=1,pb=0 00026b46
> > lc=1,lp=1,pb=0 00026b71
> > lc=0,lp=4,pb=0 00026d42
> > lc=3,lp=0,pb=0 00026d76
> > lc=2,lp=0,pb=0 00026db7
> > lc=4,lp=0,pb=0 00026de5
> > lc=1,lp=0,pb=0 00026e87
> > lc=0,lp=0,pb=0 00026ec5
>
> Thanks. Can you please do a v2 where you mention we're borrowing this
> idea from openwrt?
>
> --
> Tom
