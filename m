Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D41606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 18:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dfaTqOJT;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=K00sKoD+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2B36080E7C;
	Tue, 22 Dec 2026 18:30:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LrhvgfpzG-EH; Tue, 22 Dec 2026 18:30:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 44ACD80E5F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964248;
	b=lk6j5z5SWB2crjUAm7fNbU5rsi4+YTXs4S2SQoRT4WmGYmpbulsGrrwKwP9vSLLEiDg1
	 62NhkJ6MUwz1cPcw5zmj8dIus8S/oNWVrcXcx93NPxg38VqwQULiWJrL0jGPCi1KEQJ0k
	 YsIZjO8AwoBUHhJlqFUlAS63/8UVfq6vzIqc0qprp8xN7hDvK4ZH1K7B+ndXYEJdHrWrV
	 It+5yNDtBr2WoJjnop2+vGqIUThX384kt2X3RvTaeQbQP47upNDpDeRDUrO6T1uG/r8VU
	 hBKzhmPCLBO3gzQAZ74WMdwk3hWIdKS8k+4mhr33mFQWTvi2wJVQBgoxkc/t8RExoug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964248;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2nMOOtSQt978Ltp16FoWqjv+2myppYj9LJoShRD3jMw=;
	b=SQBCHg1AAMbRVkvWDC7H0lAOqlYcNX2aJg0yTQ6Q0hV2O/4n6yJqqKNj++VaI63/A3r4
	 b/3zb5MO2pYXD5MUysxH4m/RFO1MuGHcIkbQylFFpFHZXZLVgYEvygut0L7SZ4qh3auqX
	 +XAfYUZiB3p4oJPG2NkkMXi9bYLjg0XFPIjysrJDAnGlUgqVBALVlw2N1GHfyjKcfQuzr
	 eHOE2JUKxdAnRhD5V3QrnmLtDFJezOg9Yd8fT6rn8KTRWA24PoK7iloSXxoKNIqUbo9Wx
	 UPoJBHSoqXTR0XOOHHKLfSHVjZM6SyjAtgBKJg6zHFkLBUNXxAT5LXoG3+6PHLLWaAg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797964248;
	bh=2nMOOtSQt978Ltp16FoWqjv+2myppYj9LJoShRD3jMw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dfaTqOJT63N2AO9LK3bvj6epacp/UGvDOrYdseqgEHXgFLYtJsw398glQahrq27aC
	 Z8e+dkNHnJRTHGQut/1guD2p5BZxXj1sYaxNJYE3R2GMtU8gS0RXcQ9g8pvz9behH7
	 7hMx4bpOtDzXGpRhzlpkta5qpq8jHv5C3Vk8DWc9b5/0OjJC1jwD37cHMQ8EkUoag2
	 nkZy6QlqhTw+cH+heSDry1S4W+NfYup3RaEhzyK2fOfIZYLUye8zdQBZwLNz0+mT0A
	 9heJ2Uu/p7xZ7CMhBYtNGuoMlCKE94GBk5eULq3WmHwCKcAT56ZgkZZX+5l98PoZDR
	 BM597poNpNx4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 44ACD80E5F;
	Tue, 22 Dec 2026 18:30:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 59D7635E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:30:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3E5C0401E0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:30:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vczx3hvpbSDy for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 18:30:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3C78840098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=K00sKoD+
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3C78840098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:30:44 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-8654b652497so663522a34.0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 10:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797964243; x=1798569043;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2nMOOtSQt978Ltp16FoWqjv+2myppYj9LJoShRD3jMw=;
 b=K00sKoD+d4xUuDTlnNJmTKKDP6zTsutXAoh58tOzQ66Zic+zo+Ytx663yqxQFLNYCt
 CUKQtNCXsqrW9EAUSPASZiM99JzJS72udbWfPoOD0iRZWyOKZ4C/k8eMmr19yGXYc3ve
 4FOUxCB8n34XP8yk+NT4s0422Kl99OxoM5Fh0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797964243; x=1798569043;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2nMOOtSQt978Ltp16FoWqjv+2myppYj9LJoShRD3jMw=;
 b=c+CWLdvkAkGDUudscde1nEi43gJ4wyPvgEw9YPLdjBPMqDWMndipFz2x3LFHQoKden
 jw9rSExlhColGh226UZ+MMJ9Sx8xs86HyzDrOLIufojVbVXLeZ68lnPFLQJMfuAR0nyp
 Sjny0sZEezw4X1RY8PR80q5MgWZYY1R2pug6tybCDy2KqVZEcab3t+VHFUaCR8rljMX9
 RxKVosefQzEY6mOsy/awEGa8rC7w8INYl2gPoUdBE3FKk7/bqEjSf09nH4vhrHcQWl4e
 TACffmJO8TdzEdDSnTfXYUlz0FcmOJ195+sll2W1sVGuL+k5UCPFr9ii5WcWmwaTyUrW
 /Ovw==
X-Forwarded-Encrypted: i=1;
 AL+hErH+KD47idbjUOCMkvAoSC7C8P0+borG1fW95BcitA0Ke0b/r7/kSsbiownk7kN4W1r2ts+XOfc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFCYnJ+OoOeof4Si5d2nwLi+D6mnxRQSwxM2RB58iPI7n/7/g5k
 XR/MMC1xp7CPDmjwcpeCe2+v+eQB3M27eDuodm5GmneAo+uAZpVOR3G7hjglsFXpbWLN8WEzATe
 cr7rtoKBfCQ==
X-Gm-Gg: AZFdTZclQDy2r2aS8YoWk47bb5PdfHRtlda3fEkdcsfnekktBSs1AOnQyjIhsvr0zyM
 yuzjIaQr/Hr11VyLjcBeMc9hOFxOUTen7/5AJusea/REQ22zSm63a0hDTFpnRW3Z4wb07NZxKOm
 WSsmojePVxos1bDZTAI05kL/gaVZgJtSRMPMUISi4/CIJHCjQ5NTrH9TsbXX3qD4yKvwAYSNW/p
 BEiZ2vVwPBaF/q/3HaKKo9IGdu6tekdWJfMIPtJdH3g4uRYWlb0gcZO5/BEXI9K0Avasdl7YVTr
 MWLm43FKUKIQi9KTnQ0LxXYzCKOR4yiWn+Rxr2pQKPZb43F+Ebp5zH+dkyH5upHkzsl7LdxMVjf
 FwhQoGZhCBH2w60iZ2I+hCUSay1CFFvQWFTtrNwdw38lBEE0Gx6yaG7NCZVFqqW/l3/iiRsQAnJ
 1YDvpUEjy3nc60EFPjDWC70Rxza98pc5XySB/LTxcXO77opJRhyC50HRG9r+vpsrxvyyIeV6Y0J
 dFT1vvFGcJtIPMpI58EeO+xhZzfNZxl1kk4g3EpO6v+zAyO+zbzP5NQDsWG0Fl7tURxOKO0mibj
 6TWmBs1LJJuahq0T/avDb3N0MUnFIZOFS8xKgqlvmrePFAI+5aDVRUr+JCsbhuwUyIiz9MncSXR
 FLnP2G2tSNTAssyafzA1zWl8RkYi0Rt4ToKhPOJSbGoisQiNm+F1CfUUTRovMaxGt11YaJUkmqR
 ZBMsRnJiK86PFFGcXXXVlHUFPd+B+knT5QerCgo3ds0TRmbx8Gffj3
X-Received: by 2002:a05:6820:2c88:b0:71a:f754:a23c with SMTP id
 006d021491bc7-73ac7ca3a66mr1793274eaf.72.1797964243298; 
 Tue, 22 Dec 2026 10:30:43 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d200eb5sm12214284a34.20.2026.12.22.10.30.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 10:30:42 -0800 (PST)
Date: Tue, 22 Dec 2026 12:30:40 -0600
From: Tom Rini <trini@konsulko.com>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH 01/22] lib: crc32: Move the watchdog variants to their
 own file
Message-ID: <20261222183040.GA801377@bill-the-cat>
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
 <20261219094219.1582403-2-ilias.apalodimas@linaro.org>
 <5e9315c5-6582-4e1d-bea6-b536766e7dbc@canonical.com>
 <CAC_iWjKjftATtg6vR6iPxL+sxPMx1Op33rK3qwG+AfjSkG3vrQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="1gBzCgNbGYrt6+Gm"
Content-Disposition: inline
In-Reply-To: <CAC_iWjKjftATtg6vR6iPxL+sxPMx1Op33rK3qwG+AfjSkG3vrQ@mail.gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--1gBzCgNbGYrt6+Gm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 10:56:00AM +0200, Ilias Apalodimas wrote:
> Hi Heinrich,
>=20
> On Tue, 22 Dec 2026 at 09:10, Heinrich Schuchardt
> <heinrich.schuchardt@canonical.com> wrote:
> >
> > On 12/19/26 10:40, Ilias Apalodimas wrote:
> > > We are trying to move the EFI runtime code as a standalone .o.
> > > That code calls crc32() and we will need to recompile a local version
> > > of it. Instead of duplicating this function, let's move the unrelated
> > > functions in a separate file that we use from U-Boot.
> > >
> > > Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> > > ---
> > >   lib/Makefile   |  2 +-
> > >   lib/crc32.c    | 46 +----------------------------------------
> > >   lib/crc32_wd.c | 55 +++++++++++++++++++++++++++++++++++++++++++++++=
+++
> > >   tools/Makefile |  1 +
> > >   4 files changed, 58 insertions(+), 46 deletions(-)
> > >   create mode 100644 lib/crc32_wd.c
> > >
> > > diff --git a/lib/Makefile b/lib/Makefile
> > > index 925cb6198071..71b2e1ad98f4 100644
> > > --- a/lib/Makefile
> > > +++ b/lib/Makefile
> > > @@ -120,7 +120,7 @@ obj-y +=3D display_options.o
> > >   CFLAGS_display_options.o :=3D $(if $(BUILD_TAG),-DBUILD_TAG=3D'"$(B=
UILD_TAG)"')
> > >   obj-$(CONFIG_BCH) +=3D bch.o
> > >   obj-$(CONFIG_MMC_SPI) +=3D crc7.o
> > > -obj-$(CONFIG_$(PHASE_)CRC32) +=3D crc32.o
> > > +obj-$(CONFIG_$(PHASE_)CRC32) +=3D crc32.o crc32_wd.o
> > >   obj-$(CONFIG_CRC32C) +=3D crc32c.o
> > >   obj-y +=3D ctype.o
> > >   obj-y +=3D div64.o
> > > diff --git a/lib/crc32.c b/lib/crc32.c
> > > index f36f1763064f..1d3d7d9c277a 100644
> > > --- a/lib/crc32.c
> > > +++ b/lib/crc32.c
> > > @@ -8,17 +8,11 @@
> > >    * For conditions of distribution and use, see copyright notice in =
zlib.h
> > >    */
> > >
> > > -#ifdef USE_HOSTCC
> > > -#include <arpa/inet.h>
> > > -#else
> > > +#ifndef USE_HOSTCC
> > >   #include <efi_loader.h>
> > >   #endif
> > >   #include <compiler.h>
> > >   #include <u-boot/crc.h>
> > > -
> > > -#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
> > > -#include <watchdog.h>
> > > -#endif
> > >   #include "u-boot/zlib.h"
> > >
> > >   #ifdef USE_HOSTCC
> > > @@ -233,41 +227,3 @@ uint32_t __efi_runtime crc32(uint32_t crc, const=
 Bytef *p, uInt len)
> > >   {
> > >        return crc32_no_comp(crc ^ 0xffffffffL, p, len) ^ 0xffffffffL;
> > >   }
> > > -
> > > -/*
> > > - * Calculate the crc32 checksum triggering the watchdog every 'chunk=
_sz' bytes
> > > - * of input.
> > > - */
> > > -uint32_t crc32_wd(uint32_t crc, const unsigned char *buf, uInt len,
> > > -               uInt chunk_sz)
> > > -{
> > > -#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
> > > -     const unsigned char *end, *curr;
> > > -     int chunk;
> > > -
> > > -     curr =3D buf;
> > > -     end =3D buf + len;
> > > -     while (curr < end) {
> > > -             chunk =3D end - curr;
> > > -             if (chunk > chunk_sz)
> > > -                     chunk =3D chunk_sz;
> > > -             crc =3D crc32(crc, curr, chunk);
> > > -             curr +=3D chunk;
> > > -             schedule();
> > > -     }
> > > -#else
> > > -     crc =3D crc32(crc, buf, len);
> > > -#endif
> > > -
> > > -     return crc;
> > > -}
> > > -
> > > -void crc32_wd_buf(const unsigned char *input, unsigned int ilen,
> > > -             unsigned char *output, unsigned int chunk_sz)
> > > -{
> > > -     uint32_t crc;
> > > -
> > > -     crc =3D crc32_wd(0, input, ilen, chunk_sz);
> > > -     crc =3D htonl(crc);
> > > -     memcpy(output, &crc, sizeof(crc));
> > > -}
> > > diff --git a/lib/crc32_wd.c b/lib/crc32_wd.c
> > > new file mode 100644
> > > index 000000000000..11b036d1a538
> > > --- /dev/null
> > > +++ b/lib/crc32_wd.c
> > > @@ -0,0 +1,55 @@
> > > +// SPDX-License-Identifier: GPL-2.0+
> > > +/*
> > > + * CRC32 with watchdog resets, for long buffers
> > > + *
> > > + * Split out of lib/crc32.c, so that file only holds the CRC32 compu=
tation.
> > > + */
> > > +
> > > +#ifdef USE_HOSTCC
> > > +#include <arpa/inet.h>
> > > +#endif
> > > +#include <compiler.h>
> > > +#include <u-boot/crc.h>
> > > +#include "u-boot/zlib.h"
> > > +
> > > +#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
> > > +#include <watchdog.h>
> > > +#endif
> > > +
> > > +/*
> > > + * Calculate the crc32 checksum triggering the watchdog every 'chunk=
_sz' bytes
> > > + * of input.
> > > + */
> > > +uint32_t crc32_wd(uint32_t crc, const unsigned char *buf, uInt len,
> > > +               uInt chunk_sz)
> > > +{
> > > +#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
> >
> > Looking at what schedule() does this #if looks wrong.
> >
> > CONFIG_$(PHASE_)UTHREAD and CONFIG_$(PHASE_)CYCLIC also require schedul=
ing.
>=20
> WATCHDOG selects cyclic, so we are ok that. The UTHREAD is a gap, but
> it's a pre-existing one. I'd prefer merging this with the current
> problems and send a patch to fix those right after.
> >
> > Why are other check-summing functions not calling schedule() (e.g.
> > sha384_csum_wd)?
>=20
> I am not I am following.  sha384_csum_wd() does call schedule() if
> CONFIG_WATCHDOG is enabled.

I think for all of these classes of problems, we should be either fixing
them in a prior stand alone series, or handling them in a follow-up. I
suggest follow-up only because I really think the RELR stuff needs to
also be included for v2027.04 because the size savings is important on a
lot of platforms as I can see places where I'm getting a bit stuck on
"good useful generic change... blows up a very constrained platform".

--=20
Tom

--1gBzCgNbGYrt6+Gm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayrBzQAKCRAr4qD1Cr/k
CtsyAQD/beRjk9fdUJN48kCvcWjj83asGkduemz1wyotI+nF5wD+NdLQBQQwBrQT
RDvVO2L41dUIemaUooLkJ+jp4RhDbQQ=
=yv6x
-----END PGP SIGNATURE-----

--1gBzCgNbGYrt6+Gm--
