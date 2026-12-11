Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5A9606A339
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 04:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0aBoWbDC;
	dkim=pass (2048-bit key, unprotected) header.d=ziswiler.com header.i=marcel@ziswiler.com header.a=rsa-sha256 header.s=s1-ionos header.b=chNeOMHx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 48A1660697;
	Fri, 11 Dec 2026 04:07:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C3ou2wSAelfe; Fri, 11 Dec 2026 04:07:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 598D460671
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796962039;
	b=qEu/cj3ZHkk0OyByHLDkSY2S6geAY8DO+rdLOZE4qNwX8JW7ZK0DMjf7wg7beT+5IzAP
	 EQzUZY81CEDLjAiRCXiiNPqxwCI/2x4Id+CaBVYR7wytOmOzCvt+lTvv4ZIZl/TI8mBck
	 nWqoAecqxZqu9KjsN7GgdmEaTKC0AwDpuhrWhQ5Hu5ISUz0koSRnj65t4+/SzkFTlPJ1P
	 xXvqBNRyN8dPpbYmDLyfSFWyWCjrSeUodZfa8nhyOt/j9dCQ5al7xrDvV4vVS2cVZ+Zxt
	 9VkAAWfHa2EaO+du48t154LmkFQWN1heJEn6TEjfeKmNVb2NJynjbBJW6hYOls5zkXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796962039;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NVEypQ9uOKMKG89wdNXUIc6q5cbA5HrqojKO+abru4w=;
	b=PFI5lrM0slSLiuvR1pTJ+GmWzDLiFa9QA3RYjvDkTzN1+z/inOY2tqzUa1Ja6lGh/NKC
	 GO1QkNANvgWr1rUQmIE8lfrWSD6F+VvB41scguEfIsOwC0eZYo/iiCu1L7gpNl2ryb3cM
	 rrpJV3qDKL85WKWB1UPDbYs852lJIu7YAZZ4OMEYyDo8yzSbIHjCVornFTEkajDVIhzXu
	 NLQK+hdgQLFJkQXFyugeNarknYllwjZIXbxgqRcHe9kiusqQs4XruHt3yQLtx8bhg4dAV
	 q7+WqACYiH18Q1rh5KFvRPy1jsVsSBV1R//aEsJypoDDZy8M5UiU3rK8WzdivWvzXNw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=ziswiler.com;
	dkim=pass header.d=ziswiler.com header.i=marcel@ziswiler.com header.a=rsa-sha256 header.s=s1-ionos header.b=chNeOMHx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796962039;
	bh=NVEypQ9uOKMKG89wdNXUIc6q5cbA5HrqojKO+abru4w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0aBoWbDCcwE+HYC3QYhcRDF5043lH4TTn6FVAoiedO0iRcHEbiTCkT5PZkTVAPbeK
	 12K0PtM8bKJDsUJPeV0l/GDCy4czmAejgR3c9+7kce+J0rhAAYQROvnH9MX44Q/c/R
	 taFxBV8m6fCUNcW+ylgLKVPtXGC0uJThzvzh3xm0N4ki/wocgUCDgXX/nE4vHW+lqR
	 wWSETA1uIe6LkUYtAOSiePuZ1rkqWRzG/Fk4WGMr7BGgyfHCNp/Emfmw553zSHy6j8
	 f2LE7+IwqKqXzqAMbsd7Aq/giVaC2Rl1N3ppsWZjKBvro5b68oFPEK8dLqTSESqIdB
	 O+8wSuztb5k7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 598D460671;
	Fri, 11 Dec 2026 04:07:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 54869426
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 04:07:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 45EA360671
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 04:07:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q85K49ZR0FNN for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 04:07:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7F6F560661
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=74.208.4.194
X-Greylist: delayed 312 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 11 Dec 2026 04:07:15 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=ziswiler.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=ziswiler.com header.i=marcel@ziswiler.com
 header.a=rsa-sha256 header.s=s1-ionos header.b=chNeOMHx
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=74.208.4.194;
 helo=mout.perfora.net; envelope-from=marcel@ziswiler.com; receiver=<UNKNOWN> 
Received: from mout.perfora.net (mout.perfora.net [74.208.4.194])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7F6F560661
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 04:07:15 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796962034; mf=PG1hcmNlbEB6aXN3aWxlci5jb20+;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+;
 d=ziswiler.com;
 s=s1-ionos:rsa-sha256:Ex8/NCgRdwdMiPmHh1lq7LHnGsmr
 S3e7b2orHrdxnO3g6rkkJ7g0A6XSvaWwagz492CbJV7WQcwpr4HGwDPWa8iXwFuU3Vc4kZQ2vI0
 flGseuDdEgi9u+XdfAij46aKoAOQQyzHn3jrBFBcmnkfmXkfHgaIQ0sRb7lArIsLYMAMozvyiBQ
 /Hsx7Ej4a4paiiRS9tEJbef+2SyTUOBkEMgfFtR05KZadRmq23gBbLWX6Md5pO70/EHGd7vE9tQ
 uL+iAd6AtaFjNRowlSwQvcmeFCKmxZc5Jn76jC5yn/3jcLAjuWRQ4A3S19Opnyhn+yqrHz44oTP
 eezldoGeBFjjgA==;
Message-Instance: m=1; h=sha256: 1FioSVqEel66ZNCX2siDSa60lCBz005yL/wJ1FsQNUo=:
 9FPrSjaCQEtkrl/wvjczEnxXQWniqETAHNKFUSw1FjM=, sha512:
 T2xzo5/vsTgZKM7/0yTo40Xk62GAWOKgIm0GT27nUlYWsI7kGzak63ddomh+KsY9C74JJd6i619elaFi++vyuA==:
 x786ArKn3GCM95jY1ljiTrHlazHtgR2N5eguoyybfme43SbJu2UIm3HcUAxQhzefugECmxL8QDbEIh0mJSJ82w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ziswiler.com;
 s=s1-ionos; t=1796962034; x=1797566834; i=marcel@ziswiler.com;
 bh=NVEypQ9uOKMKG89wdNXUIc6q5cbA5HrqojKO+abru4w=;
 h=X-UI-Sender-Class:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
 References:Content-Type:Content-Transfer-Encoding:MIME-Version:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=chNeOMHxP4Q8jC/Oaka4lyGHiUxSoZR5vHf4InsijcMabV97XEZWZg3iq/Gn26cI
 c6WctlXyaa6EqqB0p4FSbWGxJSC60wXmhK7rM3X5TQALYQS+6CcWyKFN64r+I8ZNw
 qcpeW0QU0iv1y54HGXcz1NsFcDQr2xt7CqMXMcRwEtyab1OyaJO3GSPb0QnQibxzZ
 WaNLnqeDYBqp/k0IfN5H8U1Q4n9w4GhLw9CCWHnYcWdbJpH1N5bhe1B7r9TlsX2m5
 /PS8353J2hZ0CXoFPyY46FOc4IAQ1ksikpvg/kWbea5CFyQdSztq11ysldBGKSCEs
 z2oxT1oqXyCVbe+tZg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelay.perfora.net (mreueus003
 [74.208.114.78]) with ESMTPSA (Nemesis) id 0LyFmN-1yXtqs45GX-00xyhC; Fri, 11
 Dec 2026 05:02:00 +0100
Message-ID: <57906fc107a048d07bd1ecc9362ad47b3590fc33.camel@ziswiler.com>
Subject: Re: [REGRESSION] Re: [PATCH v2 5/9] lib/string.c: implement
 strdup() and strndup() in terms of memdup_nul()
From: Marcel Ziswiler <marcel@ziswiler.com>
To: Rasmus Villemoes <rv@rasmusvillemoes.dk>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, Simon
 Glass	 <sjg@chromium.org>, Adn Elkawass <elkawassadn@gmail.com>
Date: Fri, 11 Dec 2026 05:01:56 +0100
In-Reply-To: <87ld7y13b3.fsf@rasmusvillemoes.dk>
References: <20260421075439.16696-1-ravi@prevas.dk>
 <20260421075439.16696-6-ravi@prevas.dk>
 <AcudIuPdPJ5-kqSj6e-s_SQbe9Z8Q5HcjiZsubil4biPj9gti7a9LBnOeY9773esCblkiUJI8hX-N9MbZi_fjg==@protonmail.internalid>
 <eb6c3466ddd897979fc08742e721d911fafef190.camel@ziswiler.com>
 <dkoQtduO2VZZSg_twn6aEON3-1NIERFMb5inRq_5NFYBZoJupMdXDBX_2xw5aceIk258QYzLZqn1b6Fyfrr5KQ==@protonmail.internalid>
 <87wlrm2fcg.fsf@rasmusvillemoes.dk>	<87h5iq2b5a.fsf@rasmusvillemoes.dk>
 <3LJVTgui0zyiZVaS8LXbBjfYdBiNyhkZtbw-OL2UG6IhaHZ7X136oWy2d1pyHVMeW3rwROI2mlWh_mRc6SIPUQ==@protonmail.internalid>
 <5eae035c16410c2ab0808e3897fb56ea47b23aee.camel@ziswiler.com>
 <87ld7y13b3.fsf@rasmusvillemoes.dk>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:1IINSdARBqoinDeI/AOr01CWrloSetQ9J5aPmQymcOyP/phCHJj
 7mJKeFHwJmxHsHN/Pd9xH/ZslpWfCDCmr5y3Bd3uNedAHljoAaI5RkuZAx6Yg5+KnD5Y17n
 WmbC805+b65aXwwOZtw5G8uAEL2RJJvRXwJyTQVPgMf3bwDYlCf5JhNx6yFOU9VmZrVFzH3
 jbzBgmbXD8Y5Uzdj3ypYQ==
UI-OutboundReport: notjunk:1;M01:P0:p+kXHZK2ox4=;BfLS4+mp3v8sikayios3/fDAOiw
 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
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks Rasmus

Apologies for my late reply, I got diverted by real obligations, vacation a=
nd then talking at OSS Japan. But
now, still in Japan, I finally got some time to have another look at it aga=
in...

On Fri, 2026-10-16 at 10:02 +0200, Rasmus Villemoes wrote:
> On Fri, Oct 16 2026, "Marcel Ziswiler" <marcel@ziswiler.com> wrote:
>=20
> > Thanks Rasmus
> >=20
> > On Tue, 2026-10-13 at 11:38 +0200, Rasmus Villemoes wrote:
> > > On Tue, Oct 13 2026, "Rasmus Villemoes" <rv@rasmusvillemoes.dk> wrote=
:
> >=20
> > Yeah, overflow check sounded too easy, but I did try that for a start. =
Still hangs.
> >=20
> > Then, I tried which one actually fails and it is strdup.
> >=20
> > If I just add size_t len =3D strlen(s); to the top of the old working s=
trdup() function, it also hangs.
> > Strange.
> >=20
> > No, wait a minute, it just gets called with null strings, yes.
> >=20
> > But the new implementation should catch that as well. Strange.
> >=20
> > Somehow it does not like another level of indirection. But I haven't qu=
ite figured out what exactly it is
> > that
> > goes wrong. Will keep prodding it...
>=20
> Can you tell me the exact compiler/toolchain versions,

=E2=AC=A2 [zim@toolbx u-boot]$ which ${CROSS_COMPILE}gcc
~/Toolchains/riscv64-glibc-ubuntu-24.04-gcc-2026.10.29-nightly/bin/riscv64-=
unknown-linux-gnu-gcc

=E2=AC=A2 [zim@toolbx u-boot]$ ${CROSS_COMPILE}gcc --version
riscv64-unknown-linux-gnu-gcc (g6afcc4f6d) 16.1.0

That toolchain is from [1] BTW.

> and if using
> clang, can you try gcc (and vice versa of course).

To be honest it was a long-standing goal to switch to clang, but somehow th=
at does not seem so easy on RISC-V
as of yet. Anyway, I wrestled with it some more and found the magic sauce t=
o make that work - AND - :tada:
using clang the issue does not surface itself!!!

This is how I invoke compilation BTW:

make ARCH=3Driscv \
     CC=3Dclang \
     HOSTCC=3D/usr/bin/clang \
     CROSS_COMPILE=3Driscv64-unknown-linux-gnu- \
     KCFLAGS=3D"-fintegrated-as" \
     OPENSBI=3D../opensbi/build/platform/generic/firmware/fw_dynamic.bin \
     -j$(nproc)

The actual toolchain I used now was clang 23.1.0 from riscv64-glibc-ubuntu-=
24.04-llvm-2026.12.08-nightly [1].

LPI4A=3D> ver
U-Boot 2026.10 (Dec 11 2026 - 04:31:43 +0100)

clang version 23.1.0 (https://github.com/llvm/llvm-project.git ea7d852a70e8=
bdfaf601d6626a760f9771b2c4b4)
GNU ld (GNU Binutils) 2.47.20260726

> Is it a 32 bit or 64
> bit target?

It's Sipeed's Lichee PI 4A based on T-HEAD TH1520 SoC which is a 64-bit tar=
get [2].

> Also, even if I can't read risc-v asm very well, can you paste the
> disassembly of the old and new strdup() functions.

old:

Disassembly of section .text.strdup:

0000000000000000 <strdup>:
   0:=09c915                =09beqz=09a0,34 <.L109>

0000000000000002 <.LM284>:
   2:=091101                =09addi=09sp,sp,-32
   4:=09ec06                =09sd=09ra,24(sp)
   6:=09e822                =09sd=09s0,16(sp)
   8:=09e42a                =09sd=09a0,8(sp)

000000000000000a <.LM285>:
   a:=0900000097          =09auipc=09ra,0x0
   e:=09000080e7          =09jalr=09ra # a <.LM285>

0000000000000012 <.LM286>:
  12:=090505                =09addi=09a0,a0,1
  14:=0900000097          =09auipc=09ra,0x0
  18:=09000080e7          =09jalr=09ra # 14 <.LM286+0x2>

000000000000001c <.LVL112>:
  1c:=09842a                =09mv=09s0,a0

000000000000001e <.LM287>:
  1e:=09c511                =09beqz=09a0,2a <.L101>

0000000000000020 <.LM288>:
  20:=0965a2                =09ld=09a1,8(sp)
  22:=0900000097          =09auipc=09ra,0x0
  26:=09000080e7          =09jalr=09ra # 22 <.LM288+0x2>

000000000000002a <.L101>:
  2a:=0960e2                =09ld=09ra,24(sp)
  2c:=098522                =09mv=09a0,s0
  2e:=096442                =09ld=09s0,16(sp)

0000000000000030 <.LM291>:
  30:=096105                =09addi=09sp,sp,32

0000000000000032 <.LM292>:
  32:=098082                =09ret

0000000000000034 <.L109>:
  34:=098082                =09ret

new:

Disassembly of section .text.strdup:

0000000000000000 <strdup>:
   0:=09c115                =09beqz=09a0,24 <.L110>

0000000000000002 <.LM306>:
   2:=091141                =09addi=09sp,sp,-16
   4:=09e022                =09sd=09s0,0(sp)
   6:=09e406                =09sd=09ra,8(sp)
   8:=09842a                =09mv=09s0,a0

000000000000000a <.LM307>:
   a:=0900000097          =09auipc=09ra,0x0
   e:=09000080e7          =09jalr=09ra # a <.LM307>

0000000000000012 <.LM308>:
  12:=0985aa                =09mv=09a1,a0

0000000000000014 <.LM309>:
  14:=098522                =09mv=09a0,s0

0000000000000016 <.LM310>:
  16:=096402                =09ld=09s0,0(sp)

0000000000000018 <.LM311>:
  18:=0960a2                =09ld=09ra,8(sp)
  1a:=090141                =09addi=09sp,sp,16

000000000000001c <.LM312>:
  1c:=0900000317          =09auipc=09t1,0x0
  20:=0900030067          =09jr=09t1 # 1c <.LM312>

0000000000000024 <.L110>:
  24:=098082                =09ret

> And the exact command line
> used to build lib/string.c, found in lib/.string.o.cmd . For both U-Boot
> proper and SPL (i.e. spl/lib/.string.o.cmd for the latter).

old proper:

cmd_lib/string.o :=3D /var/home/zim/Toolchains/riscv64-glibc-ubuntu-24.04-g=
cc-2026.10.29-nightly/bin/riscv64-
unknown-linux-gnu-gcc -Wp,-MMD,lib/.string.o.d -nostdinc -isystem /var/home=
/zim/Toolchains/riscv64-glibc-
ubuntu-24.04-gcc-2026.10.29-nightly/bin/../lib/gcc/riscv64-unknown-linux-gn=
u/16.1.0/include -Iinclude    -
I./arch/riscv/include -include ./include/linux/kconfig.h -I./dts/upstream/i=
nclude  -D__KERNEL__ -D__UBOOT__ -
Wall -Werror=3Dstrict-prototypes -Wno-trigraphs -fno-strict-aliasing -fno-c=
ommon -fshort-wchar -fno-PIE -
Werror=3Dimplicit-function-declaration -Werror=3Dimplicit-int -Wno-format-s=
ecurity -std=3Dgnu11 -ffreestanding -fno-
builtin -fno-delete-null-pointer-checks -Wno-frame-address -Wno-format-trun=
cation -Wno-format-overflow -Wno-
int-in-bool-context -Wno-address-of-packed-member -Os -fno-stack-protector =
-fno-delete-null-pointer-checks -
Wno-zero-length-bounds -Wno-array-bounds -Wno-stringop-overflow -Wno-maybe-=
uninitialized -fmacro-prefix-map=3D./=3D
-gdwarf-4 -fstack-usage -Wno-format-nonliteral -Wno-address-of-packed-membe=
r -Wno-unused-but-set-variable -Wno-
unused-but-set-variable -Werror=3Ddate-time -Wno-packed-not-aligned -Wno-po=
inter-sign -Wno-stringop-truncation -
fno-strict-overflow -ffixed-x3 -fpic -fno-common -ffunction-sections -fdata=
-sections -pipe -
march=3Drv64imafdc_zicsr_zifencei -mabi=3Dlp64d -mcmodel=3Dmedlow    -DKBUI=
LD_MODFILE=3D'"lib/string"' -
DKBUILD_BASENAME=3D'"string"' -DKBUILD_MODNAME=3D'"string"' -D__KBUILD_MODN=
AME=3Dkmod_string -c -o lib/string.o
lib/string.c =20

source_lib/string.o :=3D lib/string.c

deps_lib/string.o :=3D \
    $(wildcard include/config/tiny/memset.h) \
  include/linux/kconfig.h \
    $(wildcard include/config/booger.h) \
    $(wildcard include/config/foo.h) \
    $(wildcard include/config/spl/.h) \
    $(wildcard include/config/tpl/.h) \
    $(wildcard include/config/tools/.h) \
    $(wildcard include/config/tpl/build.h) \
    $(wildcard include/config/vpl/build.h) \
    $(wildcard include/config/spl/build.h) \
    $(wildcard include/config/tools/foo.h) \
    $(wildcard include/config/xpl/build.h) \
    $(wildcard include/config/spl/foo.h) \
    $(wildcard include/config/tpl/foo.h) \
    $(wildcard include/config/vpl/foo.h) \
    $(wildcard include/config/option.h) \
    $(wildcard include/config/acme.h) \
    $(wildcard include/config/spl/acme.h) \
    $(wildcard include/config/tpl/acme.h) \
    $(wildcard include/config/if/enabled/int.h) \
    $(wildcard include/config/int/option.h) \
  arch/riscv/include/asm/sections.h \
  include/asm-generic/sections.h \
    $(wildcard include/config/arm64.h) \
    $(wildcard include/config/reloc/loader.h) \
  include/linux/types.h \
    $(wildcard include/config/uid16.h) \
  include/linux/posix_types.h \
  include/linux/stddef.h \
  include/linux/compiler_types.h \
    $(wildcard include/config/have/arch/compiler/h.h) \
    $(wildcard include/config/enable/must/check.h) \
    $(wildcard include/config/optimize/inlining.h) \
    $(wildcard include/config/cc/has/asm/inline.h) \
  include/linux/compiler_attributes.h \
  include/linux/compiler-gcc.h \
    $(wildcard include/config/retpoline.h) \
    $(wildcard include/config/arch/use/builtin/bswap.h) \
  arch/riscv/include/asm/posix_types.h \
  arch/riscv/include/asm/types.h \
    $(wildcard include/config/arch/rv64i.h) \
    $(wildcard include/config/dma/addr/t/64bit.h) \
  include/asm-generic/int-ll64.h \
  include/config.h \
  include/configs/th1520_lpi4a.h \
  include/linux/sizes.h \
  include/linux/const.h \
  arch/riscv/include/asm/config.h \
  include/linux/kconfig.h \
  include/config_fallbacks.h \
    $(wildcard include/config/spl/pad/to.h) \
    $(wildcard include/config/spl/max/size.h) \
  include/limits.h \
    $(wildcard include/config/64bit.h) \
    $(wildcard include/config/spl/64bit.h) \
  include/linux/compiler.h \
    $(wildcard include/config/trace/branch/profiling.h) \
    $(wildcard include/config/profile/all/branches.h) \
    $(wildcard include/config/stack/validation.h) \
    $(wildcard include/config/kasan.h) \
  include/linux/ctype.h \
  include/linux/string.h \
    $(wildcard include/config/sandbox.h) \
  arch/riscv/include/asm/string.h \
    $(wildcard include/config/use/arch/memcpy.h) \
    $(wildcard include/config/use/arch/memmove.h) \
    $(wildcard include/config/use/arch/memset.h) \
    $(wildcard include/config/use/arch/strlen.h) \
    $(wildcard include/config/use/arch/strcmp.h) \
    $(wildcard include/config/use/arch/strncmp.h) \
  include/linux/linux_string.h \
  include/malloc.h \
    $(wildcard include/config/sys/malloc/simple.h) \
    $(wildcard include/config/valgrind.h) \

lib/string.o: $(deps_lib/string.o)

$(deps_lib/string.o):

new proper:

cmd_lib/string.o :=3D /var/home/zim/Toolchains/riscv64-glibc-ubuntu-24.04-g=
cc-2026.10.29-nightly/bin/riscv64-
unknown-linux-gnu-gcc -Wp,-MMD,lib/.string.o.d -nostdinc -isystem /var/home=
/zim/Toolchains/riscv64-glibc-
ubuntu-24.04-gcc-2026.10.29-nightly/bin/../lib/gcc/riscv64-unknown-linux-gn=
u/16.1.0/include -Iinclude    -
I./arch/riscv/include -include ./include/linux/kconfig.h -I./dts/upstream/i=
nclude  -D__KERNEL__ -D__UBOOT__ -
Wall -Werror=3Dstrict-prototypes -Wno-trigraphs -fno-strict-aliasing -fno-c=
ommon -fshort-wchar -fno-PIE -
Werror=3Dimplicit-function-declaration -Werror=3Dimplicit-int -Wno-format-s=
ecurity -std=3Dgnu11 -ffreestanding -fno-
builtin -fno-delete-null-pointer-checks -Wno-frame-address -Wno-format-trun=
cation -Wno-format-overflow -Wno-
int-in-bool-context -Wno-address-of-packed-member -Os -fno-stack-protector =
-fno-delete-null-pointer-checks -
Wno-zero-length-bounds -Wno-array-bounds -Wno-stringop-overflow -Wno-maybe-=
uninitialized -fmacro-prefix-map=3D./=3D
-gdwarf-4 -fstack-usage -Wno-format-nonliteral -Wno-address-of-packed-membe=
r -Wno-unused-but-set-variable -Wno-
unused-but-set-variable -Werror=3Ddate-time -Wno-packed-not-aligned -Wno-po=
inter-sign -Wno-stringop-truncation -
fno-strict-overflow -ffixed-x3 -fpic -fno-common -ffunction-sections -fdata=
-sections -pipe -
march=3Drv64imafdc_zicsr_zifencei -mabi=3Dlp64d -mcmodel=3Dmedlow    -DKBUI=
LD_MODFILE=3D'"lib/string"' -
DKBUILD_BASENAME=3D'"string"' -DKBUILD_MODNAME=3D'"string"' -D__KBUILD_MODN=
AME=3Dkmod_string -c -o lib/string.o
lib/string.c =20

source_lib/string.o :=3D lib/string.c

deps_lib/string.o :=3D \
    $(wildcard include/config/tiny/memset.h) \
  include/linux/kconfig.h \
    $(wildcard include/config/booger.h) \
    $(wildcard include/config/foo.h) \
    $(wildcard include/config/spl/.h) \
    $(wildcard include/config/tpl/.h) \
    $(wildcard include/config/tools/.h) \
    $(wildcard include/config/tpl/build.h) \
    $(wildcard include/config/vpl/build.h) \
    $(wildcard include/config/spl/build.h) \
    $(wildcard include/config/tools/foo.h) \
    $(wildcard include/config/xpl/build.h) \
    $(wildcard include/config/spl/foo.h) \
    $(wildcard include/config/tpl/foo.h) \
    $(wildcard include/config/vpl/foo.h) \
    $(wildcard include/config/option.h) \
    $(wildcard include/config/acme.h) \
    $(wildcard include/config/spl/acme.h) \
    $(wildcard include/config/tpl/acme.h) \
    $(wildcard include/config/if/enabled/int.h) \
    $(wildcard include/config/int/option.h) \
  arch/riscv/include/asm/sections.h \
  include/asm-generic/sections.h \
    $(wildcard include/config/arm64.h) \
    $(wildcard include/config/reloc/loader.h) \
  include/linux/types.h \
    $(wildcard include/config/uid16.h) \
  include/linux/posix_types.h \
  include/linux/stddef.h \
  include/linux/compiler_types.h \
    $(wildcard include/config/have/arch/compiler/h.h) \
    $(wildcard include/config/enable/must/check.h) \
    $(wildcard include/config/optimize/inlining.h) \
    $(wildcard include/config/cc/has/asm/inline.h) \
  include/linux/compiler_attributes.h \
  include/linux/compiler-gcc.h \
    $(wildcard include/config/retpoline.h) \
    $(wildcard include/config/arch/use/builtin/bswap.h) \
  arch/riscv/include/asm/posix_types.h \
  arch/riscv/include/asm/types.h \
    $(wildcard include/config/arch/rv64i.h) \
    $(wildcard include/config/dma/addr/t/64bit.h) \
  include/asm-generic/int-ll64.h \
  include/config.h \
  include/configs/th1520_lpi4a.h \
  include/linux/sizes.h \
  include/linux/const.h \
  arch/riscv/include/asm/config.h \
  include/linux/kconfig.h \
  include/config_fallbacks.h \
    $(wildcard include/config/spl/pad/to.h) \
    $(wildcard include/config/spl/max/size.h) \
  include/limits.h \
    $(wildcard include/config/64bit.h) \
    $(wildcard include/config/spl/64bit.h) \
  include/linux/compiler.h \
    $(wildcard include/config/trace/branch/profiling.h) \
    $(wildcard include/config/profile/all/branches.h) \
    $(wildcard include/config/stack/validation.h) \
    $(wildcard include/config/kasan.h) \
  include/linux/ctype.h \
  include/linux/string.h \
    $(wildcard include/config/sandbox.h) \
  arch/riscv/include/asm/string.h \
    $(wildcard include/config/use/arch/memcpy.h) \
    $(wildcard include/config/use/arch/memmove.h) \
    $(wildcard include/config/use/arch/memset.h) \
    $(wildcard include/config/use/arch/strlen.h) \
    $(wildcard include/config/use/arch/strcmp.h) \
    $(wildcard include/config/use/arch/strncmp.h) \
  include/linux/linux_string.h \
  include/malloc.h \
    $(wildcard include/config/sys/malloc/simple.h) \
    $(wildcard include/config/valgrind.h) \

lib/string.o: $(deps_lib/string.o)

$(deps_lib/string.o):

old SPL:

cmd_spl/lib/string.o :=3D /var/home/zim/Toolchains/riscv64-glibc-ubuntu-24.=
04-gcc-2026.10.29-nightly/bin/riscv64-
unknown-linux-gnu-gcc -Wp,-MMD,spl/lib/.string.o.d -nostdinc -isystem /var/=
home/zim/Toolchains/riscv64-glibc-
ubuntu-24.04-gcc-2026.10.29-nightly/bin/../lib/gcc/riscv64-unknown-linux-gn=
u/16.1.0/include -Ispl/include -
Iinclude    -I./arch/riscv/include -include ./include/linux/kconfig.h -I./d=
ts/upstream/include  -D__KERNEL__ -
D__UBOOT__ -DCONFIG_XPL_BUILD -DCONFIG_SPL_BUILD -Wall -Werror=3Dstrict-pro=
totypes -Wno-trigraphs -fno-strict-
aliasing -fno-common -fshort-wchar -fno-PIE -Werror=3Dimplicit-function-dec=
laration -Werror=3Dimplicit-int -Wno-
format-security -std=3Dgnu11 -ffreestanding -fno-builtin -fno-delete-null-p=
ointer-checks -Wno-frame-address -Wno-
format-truncation -Wno-format-overflow -Wno-int-in-bool-context -Wno-addres=
s-of-packed-member -Os -fno-stack-
protector -fno-delete-null-pointer-checks -Wno-zero-length-bounds -Wno-arra=
y-bounds -Wno-stringop-overflow -
Wno-maybe-uninitialized -fmacro-prefix-map=3D./=3D -gdwarf-4 -fstack-usage =
-Wno-format-nonliteral -Wno-address-of-
packed-member -Wno-unused-but-set-variable -Wno-unused-but-set-variable -We=
rror=3Ddate-time -Wno-packed-not-
aligned -Wno-pointer-sign -Wno-stringop-truncation -fno-strict-overflow -ff=
unction-sections -fdata-sections -
fno-stack-protector -ffixed-x3 -fpic -fno-common -ffunction-sections -fdata=
-sections -pipe -
march=3Drv64imafdc_zicsr_zifencei -mabi=3Dlp64d -mcmodel=3Dmedlow    -DKBUI=
LD_MODFILE=3D'"spl/lib/string"' -
DKBUILD_BASENAME=3D'"string"' -DKBUILD_MODNAME=3D'"string"' -D__KBUILD_MODN=
AME=3Dkmod_string -c -o spl/lib/string.o
lib/string.c =20

source_spl/lib/string.o :=3D lib/string.c

deps_spl/lib/string.o :=3D \
    $(wildcard include/config/spl/tiny/memset.h) \
  include/linux/kconfig.h \
    $(wildcard include/config/booger.h) \
    $(wildcard include/config/foo.h) \
    $(wildcard include/config/spl/.h) \
    $(wildcard include/config/tpl/.h) \
    $(wildcard include/config/tools/.h) \
    $(wildcard include/config/tpl/build.h) \
    $(wildcard include/config/vpl/build.h) \
    $(wildcard include/config/spl/build.h) \
    $(wildcard include/config/spl/foo.h) \
    $(wildcard include/config/tools/foo.h) \
    $(wildcard include/config/xpl/build.h) \
    $(wildcard include/config/tpl/foo.h) \
    $(wildcard include/config/vpl/foo.h) \
    $(wildcard include/config/spl/option.h) \
    $(wildcard include/config/spl/acme.h) \
    $(wildcard include/config/acme.h) \
    $(wildcard include/config/tpl/acme.h) \
    $(wildcard include/config/if/enabled/int.h) \
    $(wildcard include/config/spl/int/option.h) \
  arch/riscv/include/asm/sections.h \
  include/asm-generic/sections.h \
    $(wildcard include/config/arm64.h) \
    $(wildcard include/config/spl/reloc/loader.h) \
  include/linux/types.h \
    $(wildcard include/config/uid16.h) \
  include/linux/posix_types.h \
  include/linux/stddef.h \
  include/linux/compiler_types.h \
    $(wildcard include/config/have/arch/compiler/h.h) \
    $(wildcard include/config/enable/must/check.h) \
    $(wildcard include/config/spl/optimize/inlining.h) \
    $(wildcard include/config/cc/has/asm/inline.h) \
  include/linux/compiler_attributes.h \
  include/linux/compiler-gcc.h \
    $(wildcard include/config/retpoline.h) \
    $(wildcard include/config/arch/use/builtin/bswap.h) \
  arch/riscv/include/asm/posix_types.h \
  arch/riscv/include/asm/types.h \
    $(wildcard include/config/arch/rv64i.h) \
    $(wildcard include/config/dma/addr/t/64bit.h) \
  include/asm-generic/int-ll64.h \
  include/config.h \
  include/configs/th1520_lpi4a.h \
  include/linux/sizes.h \
  include/linux/const.h \
  arch/riscv/include/asm/config.h \
  include/linux/kconfig.h \
  include/config_fallbacks.h \
    $(wildcard include/config/spl/pad/to.h) \
    $(wildcard include/config/spl/max/size.h) \
  include/limits.h \
    $(wildcard include/config/64bit.h) \
    $(wildcard include/config/spl/64bit.h) \
  include/linux/compiler.h \
    $(wildcard include/config/trace/branch/profiling.h) \
    $(wildcard include/config/profile/all/branches.h) \
    $(wildcard include/config/stack/validation.h) \
    $(wildcard include/config/kasan.h) \
  include/linux/ctype.h \
  include/linux/string.h \
    $(wildcard include/config/sandbox.h) \
  arch/riscv/include/asm/string.h \
    $(wildcard include/config/spl/use/arch/memcpy.h) \
    $(wildcard include/config/spl/use/arch/memmove.h) \
    $(wildcard include/config/spl/use/arch/memset.h) \
    $(wildcard include/config/spl/use/arch/strlen.h) \
    $(wildcard include/config/spl/use/arch/strcmp.h) \
    $(wildcard include/config/spl/use/arch/strncmp.h) \
  include/linux/linux_string.h \
  include/malloc.h \
    $(wildcard include/config/spl/sys/malloc/simple.h) \
    $(wildcard include/config/valgrind.h) \

spl/lib/string.o: $(deps_spl/lib/string.o)

$(deps_spl/lib/string.o):

new SPL:

cmd_spl/lib/string.o :=3D /var/home/zim/Toolchains/riscv64-glibc-ubuntu-24.=
04-gcc-2026.10.29-nightly/bin/riscv64-
unknown-linux-gnu-gcc -Wp,-MMD,spl/lib/.string.o.d -nostdinc -isystem /var/=
home/zim/Toolchains/riscv64-glibc-
ubuntu-24.04-gcc-2026.10.29-nightly/bin/../lib/gcc/riscv64-unknown-linux-gn=
u/16.1.0/include -Ispl/include -
Iinclude    -I./arch/riscv/include -include ./include/linux/kconfig.h -I./d=
ts/upstream/include  -D__KERNEL__ -
D__UBOOT__ -DCONFIG_XPL_BUILD -DCONFIG_SPL_BUILD -Wall -Werror=3Dstrict-pro=
totypes -Wno-trigraphs -fno-strict-
aliasing -fno-common -fshort-wchar -fno-PIE -Werror=3Dimplicit-function-dec=
laration -Werror=3Dimplicit-int -Wno-
format-security -std=3Dgnu11 -ffreestanding -fno-builtin -fno-delete-null-p=
ointer-checks -Wno-frame-address -Wno-
format-truncation -Wno-format-overflow -Wno-int-in-bool-context -Wno-addres=
s-of-packed-member -Os -fno-stack-
protector -fno-delete-null-pointer-checks -Wno-zero-length-bounds -Wno-arra=
y-bounds -Wno-stringop-overflow -
Wno-maybe-uninitialized -fmacro-prefix-map=3D./=3D -gdwarf-4 -fstack-usage =
-Wno-format-nonliteral -Wno-address-of-
packed-member -Wno-unused-but-set-variable -Wno-unused-but-set-variable -We=
rror=3Ddate-time -Wno-packed-not-
aligned -Wno-pointer-sign -Wno-stringop-truncation -fno-strict-overflow -ff=
unction-sections -fdata-sections -
fno-stack-protector -ffixed-x3 -fpic -fno-common -ffunction-sections -fdata=
-sections -pipe -
march=3Drv64imafdc_zicsr_zifencei -mabi=3Dlp64d -mcmodel=3Dmedlow    -DKBUI=
LD_MODFILE=3D'"spl/lib/string"' -
DKBUILD_BASENAME=3D'"string"' -DKBUILD_MODNAME=3D'"string"' -D__KBUILD_MODN=
AME=3Dkmod_string -c -o spl/lib/string.o
lib/string.c =20

source_spl/lib/string.o :=3D lib/string.c

deps_spl/lib/string.o :=3D \
    $(wildcard include/config/spl/tiny/memset.h) \
  include/linux/kconfig.h \
    $(wildcard include/config/booger.h) \
    $(wildcard include/config/foo.h) \
    $(wildcard include/config/spl/.h) \
    $(wildcard include/config/tpl/.h) \
    $(wildcard include/config/tools/.h) \
    $(wildcard include/config/tpl/build.h) \
    $(wildcard include/config/vpl/build.h) \
    $(wildcard include/config/spl/build.h) \
    $(wildcard include/config/spl/foo.h) \
    $(wildcard include/config/tools/foo.h) \
    $(wildcard include/config/xpl/build.h) \
    $(wildcard include/config/tpl/foo.h) \
    $(wildcard include/config/vpl/foo.h) \
    $(wildcard include/config/spl/option.h) \
    $(wildcard include/config/spl/acme.h) \
    $(wildcard include/config/acme.h) \
    $(wildcard include/config/tpl/acme.h) \
    $(wildcard include/config/if/enabled/int.h) \
    $(wildcard include/config/spl/int/option.h) \
  arch/riscv/include/asm/sections.h \
  include/asm-generic/sections.h \
    $(wildcard include/config/arm64.h) \
    $(wildcard include/config/spl/reloc/loader.h) \
  include/linux/types.h \
    $(wildcard include/config/uid16.h) \
  include/linux/posix_types.h \
  include/linux/stddef.h \
  include/linux/compiler_types.h \
    $(wildcard include/config/have/arch/compiler/h.h) \
    $(wildcard include/config/enable/must/check.h) \
    $(wildcard include/config/spl/optimize/inlining.h) \
    $(wildcard include/config/cc/has/asm/inline.h) \
  include/linux/compiler_attributes.h \
  include/linux/compiler-gcc.h \
    $(wildcard include/config/retpoline.h) \
    $(wildcard include/config/arch/use/builtin/bswap.h) \
  arch/riscv/include/asm/posix_types.h \
  arch/riscv/include/asm/types.h \
    $(wildcard include/config/arch/rv64i.h) \
    $(wildcard include/config/dma/addr/t/64bit.h) \
  include/asm-generic/int-ll64.h \
  include/config.h \
  include/configs/th1520_lpi4a.h \
  include/linux/sizes.h \
  include/linux/const.h \
  arch/riscv/include/asm/config.h \
  include/linux/kconfig.h \
  include/config_fallbacks.h \
    $(wildcard include/config/spl/pad/to.h) \
    $(wildcard include/config/spl/max/size.h) \
  include/limits.h \
    $(wildcard include/config/64bit.h) \
    $(wildcard include/config/spl/64bit.h) \
  include/linux/compiler.h \
    $(wildcard include/config/trace/branch/profiling.h) \
    $(wildcard include/config/profile/all/branches.h) \
    $(wildcard include/config/stack/validation.h) \
    $(wildcard include/config/kasan.h) \
  include/linux/ctype.h \
  include/linux/string.h \
    $(wildcard include/config/sandbox.h) \
  arch/riscv/include/asm/string.h \
    $(wildcard include/config/spl/use/arch/memcpy.h) \
    $(wildcard include/config/spl/use/arch/memmove.h) \
    $(wildcard include/config/spl/use/arch/memset.h) \
    $(wildcard include/config/spl/use/arch/strlen.h) \
    $(wildcard include/config/spl/use/arch/strcmp.h) \
    $(wildcard include/config/spl/use/arch/strncmp.h) \
  include/linux/linux_string.h \
  include/malloc.h \
    $(wildcard include/config/spl/sys/malloc/simple.h) \
    $(wildcard include/config/valgrind.h) \

spl/lib/string.o: $(deps_spl/lib/string.o)

$(deps_spl/lib/string.o):

> Because playing around with this code in godbolt I can definitely see
> the compiler eliding the NULL checks in some cases, but that also
> applies to the old implementation, i.e. I see an unconditional call of
> strlen(). But I assume godbolt's toolchain always sees userspace
> <string.h> which has __attribute__((nonnull(1))) on strdup(), and we
> don't. But it can also be the compiler which "knows" that strdup() has a
> non-null contract, i.e. the compiler might have a built-in prototype for
> strdup(). Anyway, there are too many variables in play here, so I'd like
> to narrow it down a bit to your exact setup.
>=20
> Rasmus

[1] https://github.com/riscv-collab/riscv-gnu-toolchain
[2] https://git.u-boot-project.org/u-boot/u-boot/-/blob/main/doc/board/thea=
d/lpi4a.rst

Cheers

Marcel
