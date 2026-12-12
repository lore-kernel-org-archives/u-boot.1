Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED795606A325
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iIxB65uo;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPZ2Alrv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B9EB840CDE;
	Sat, 12 Dec 2026 07:02:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RVyB4_7rCEcc; Sat, 12 Dec 2026 07:02:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 551CF40CEB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058961;
	b=lvgKhgLn/p5qPvDNjwWyEe2sywPVnUFiFwGaGgGVM/Z9cLp5xMNIPVQgQ4I7k87JDf2n
	 qfW/l8+c/zNQY+dmbVPj+G2wP85pREP750jSwEwYMfwKDaff02VVns2z5m30gRUxxg4Hc
	 +T0J8NfeKVqlDKB3OAB+KRNbEBLODL3zmvCABVF0XpPtfWv11mc2M4wVDvgrKJ24A+mxk
	 JcTLj+vvJv8IrZPHkwJHK+/gjNS3XUQFgKRqAKlaewM/v14vV6Mhig5zWylO6MikFY1c6
	 DBqeeWhV+LM8mP+RpGSWlO1cpqEzBKJpRu+S+os80t2OKX44z9bEKY7IF4LPxW3QBwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058961;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6DYFcqw3eW6q7M5WLFqN4v4NVFri19fjoAliUHsObc8=;
	b=WlZxG85piaP3MpV0YgYpGfEhBXNS24SItDi8tmf10ih4gtV0CX/Rr+wNXyggAG/98agN
	 r/d2SBmSPa3LCa9wif8KOnYFSwc6VAziW3jRaMtSHx1W52CxNjLVCKwPy3SFL3BG3D+DR
	 VSR1Hoam8fVtBr1c6kYRyXNKvdwomRXGiUYkO2OceEJleMCg5tYu1WGuUetA4iab+amAP
	 rQZi0h5AZ5HgSCPbSWz/Dm6+ftVJFW9+yltB7BtT2x662OVkSfv8WQSnZouTmhux1RBDV
	 QrEPOT37VjLrKQwj39OxNebdcbje5rs4p6Xb7Ah1lnZeF3X6hBUrf+l/UNXy6nlfoFg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058961;
	bh=6DYFcqw3eW6q7M5WLFqN4v4NVFri19fjoAliUHsObc8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iIxB65uoveODZz543ku8nOlinN0k3SGOJqGsvZu/vaeWgT9QXB8TVIEq4ahjxNtoN
	 ySz4Z5Ro38h3CPuxS3GJfuKMODY9bsgQGL+gN4A1PdAGivC3nhawh5TSNeFEoQ6WFB
	 +QDwS/J+qUMfdSRyjz39bYzZIJ2AsJFTwWMhygk6+Cl6a+15V40WOfDCsr3z68ezgn
	 MNUnzEm652vKvuOcjv448wPYlUN/QvuDjBR1FJjcQBnYQH1akMUL1QaJwdvmjvLa1e
	 tIyx72pzOYcg0FrjaOF8ccJM0otHSq2tqJDsFa7Ju0vwMvDi4xIEpSRx/GQeP2sVS7
	 nvs6YrH3Cc2hQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 551CF40CEB;
	Sat, 12 Dec 2026 07:02:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E12BA750
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 00:36:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D279460B34
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 00:36:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jI4vch9Bjeqz for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 00:36:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 54DF1606A3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12c; helo=mail-yx1-xb12c.google.com;
 envelope-from=elkawassadn@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=mPZ2Alrv
Received: from mail-yx1-xb12c.google.com (mail-yx1-xb12c.google.com
 [IPv6:2607:f8b0:4864:20::b12c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 54DF1606A3
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 00:36:50 +0000 (UTC)
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-67db23d8892so1332067d50.2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797035810; x=1797640610;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6DYFcqw3eW6q7M5WLFqN4v4NVFri19fjoAliUHsObc8=;
 b=mPZ2Alrv7uwqTGpNvmij/OvaUA8pSfCimBNQeXlTdE19qqV1wlxPqF5LL5Om1baoF7
 KV2j4bmt4ZXBLAsb+ZIjpFAg7dtxuNfF/z5PCzhyFQIzYsaFmkG7LKbBiNHFrJEdZd79
 ur60BlP+0sR1H3EFyas3tMZ6DYLIEh5+X7iY9aghdj/5TDQBgmbOssR24ZzK32o/e28w
 HAoUs38f/ULk+1GhT5iJzgasag0R4pWWluMx2e3gbpf9k0drIApP7pdTb9B0B7els4M2
 ebHYbgjoWYX5KWUjg3LCKfL8JKDn/BofKH3ISgV6oSmfrfv1HfPPjWExwvfLYOW0OIdy
 s2uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797035810; x=1797640610;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6DYFcqw3eW6q7M5WLFqN4v4NVFri19fjoAliUHsObc8=;
 b=qE4te5+ROmf5QydfRYGjWVrLCqL06r6JvgBmlVV8dirHeVYTLq2NICSnzP2htCyjUn
 hOU6YveZb7Brs+MxZZEQeXdZ0yrmvnlwB6v5YvrDKhZK6hWx9UXREkgxUrxq3cOINBMS
 +YTnvPmByPCVE55JxFcTgmnnbEHdBiGH9+qMS3p+Q/9xfpHb7RP1HCMA2nphL3fYE+k8
 X+zfGhAgCY73vtr4YjQGk9c9QEAUudNr1E/Axgvsik5CGORUVp099pIzYPKA+BBLKrNR
 Czo9dAYHVXwd3GCcFNtVn2onTj40D86NoPonOfcxbDtK5y5Vrlac6HRBZ1X2fvdZ3A66
 CgQg==
X-Forwarded-Encrypted: i=1;
 AL+hErFoEQ/wI/EalsOQQLvxbQH8iQ9moBTA8TtTlJVzefGk2TB0zsTn6d76a3Ua/uZyLeexw9+3zYw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEU/TeXVuNdXEbTGzY6cBvxxuRnfrar7gEwkebWPkDHDfJ7khjV
 2wZOR8Ghu6w8hJ+avMe3mA6yCWIfBpLllMWVXagmQhmkCUWq0WBT9mI0Ti5EYTzvPvchUY98zq0
 7EupdFN88hfvZ9MnPJfM/0Vc5R7J7I9E=
X-Gm-Gg: AZFdTZfmbar+E1c8USoJmgD3Nq7dG4jxyce3mrj3o7UOmEGy/qbLEOVxIx8qd4s6y4V
 MeQTxaUw2uBpjhI4xzYPL5MBWlj0IYW79xfbACvhus8vOth1ceB0BSis4mQHXJeihSf3CKDLyz6
 r8Xhg3K4DZ+5cVU7pxdtlq3unSzTGyJCesFqji8e/Yoib1+9675kyJEHtLlO09RM1QnSthQaj4G
 7ILZxbMGfIivlZe+xhZxKJ6+BMfJNZtAQhxe0MvzHOyzI0WAyyKPUljZbZynSycSBUBExJer3MS
 OvRW49vNhI7/FwsFAkVpW1fnR49ZZdz11rkdDSK8CbVc6LCMEBgoYETFcn4eP6Z+Bzk8JYWsff3
 2IuKEMNZIEnrT9in9KXaKiQz9CxEYkgXjet+mZo1oWsJZztxBB2L4p9nX6SIlAolmU6tVvKy22d
 8sOgw=
X-Received: by 2002:a05:690e:4388:b0:67b:fad3:5fa0 with SMTP id
 956f58d0204a3-680501c0349mr1748654d50.87.1797035809764; Fri, 11 Dec 2026
 16:36:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260421075439.16696-1-ravi@prevas.dk>
 <20260421075439.16696-6-ravi@prevas.dk>
 <AcudIuPdPJ5-kqSj6e-s_SQbe9Z8Q5HcjiZsubil4biPj9gti7a9LBnOeY9773esCblkiUJI8hX-N9MbZi_fjg==@protonmail.internalid>
 <eb6c3466ddd897979fc08742e721d911fafef190.camel@ziswiler.com>
 <dkoQtduO2VZZSg_twn6aEON3-1NIERFMb5inRq_5NFYBZoJupMdXDBX_2xw5aceIk258QYzLZqn1b6Fyfrr5KQ==@protonmail.internalid>
 <87wlrm2fcg.fsf@rasmusvillemoes.dk> <87h5iq2b5a.fsf@rasmusvillemoes.dk>
 <3LJVTgui0zyiZVaS8LXbBjfYdBiNyhkZtbw-OL2UG6IhaHZ7X136oWy2d1pyHVMeW3rwROI2mlWh_mRc6SIPUQ==@protonmail.internalid>
 <5eae035c16410c2ab0808e3897fb56ea47b23aee.camel@ziswiler.com>
 <87ld7y13b3.fsf@rasmusvillemoes.dk>
 <57906fc107a048d07bd1ecc9362ad47b3590fc33.camel@ziswiler.com>
In-Reply-To: <57906fc107a048d07bd1ecc9362ad47b3590fc33.camel@ziswiler.com>
From: Adn Elkawass <elkawassadn@gmail.com>
Date: Sat, 12 Dec 2026 02:36:38 +0200
X-Gm-Features: Aa3M54oYnXhuj-KAaDBV4t6XVdNd6SJvprOq-cOMebBrop5GvDSTQBP3ABX32F0
Message-ID: <CAMdMtqTYmAfziKmYKGbO76RsMYAPfAAobnHPeL0hC--pHngQQg@mail.gmail.com>
Subject: Re: [REGRESSION] Re: [PATCH v2 5/9] lib/string.c: implement strdup()
 and strndup() in terms of memdup_nul()
To: Marcel Ziswiler <marcel@ziswiler.com>
Cc: Rasmus Villemoes <rv@rasmusvillemoes.dk>, u-boot@lists.u-boot-project.org, 
 Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>
Content-Type: multipart/alternative; boundary="00000000000016f7f5066265016a"
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000016f7f5066265016a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Marcel, Rasmus,

I managed to get access to my BeagleV-Ahead again, so I spent some time
investigating the issue.

I was able to reproduce a similar failure using GCC 15.2.0 (Ubuntu
15.2.0-16ubuntu1) and GNU Binutils 2.46, where SPL hangs after printing
"Trying to boot from RAM". Reverting ee8be5d4a103 restored boot on my side
as well.
While bisecting my AON series, the first failing commit was 6a662e30f218
("riscv: cpu: th1520: Deassert module reset for AON subsystem"). However,
replacing the actual register write with a NOP in the failing binary did
not restore boot.
After several binary-level tests, I noticed that the issue seems to be
sensitive to the SPL binary layout and even small instruction changes.

disabling instruction cache prefetching by removing CSR_MHINT_ICACHE_PREF
from the MHINT configuration in
 arch/riscv/cpu/th1520/spl.c also restores boot without reverting the
string changes.
To make sure this wasn't due to a change in the binary layout, I modified
the original failing binary directly, changing the value written to MHINT
from 0x66e30c to 0x66e20c (clearing bit 8). I verified using cmp that the
two binaries differ by only one bit.

i got
Original binary: hangs in SPL.
Instruction prefetching disabled: boots reproducibly.
Instruction cache disabled throughout SPL: boots.
Data cache disabled throughout SPL: hangs.
Branch prediction and return-address stack disabled: hangs.

I rebuilt and tested the complete AON series with only
CSR_MHINT_ICACHE_PREF removed, and it booted successfully without reverting
the string changes.
I am still not sure about the cause, but I thought these findings might be
useful.

Marcel, could you try disabling CSR_MHINT_ICACHE_PREF on your Lichee Pi 4A
and see if you get the same results?

Thanks,
Adn






On Fri, 11 Dec 2026 at 06:02, Marcel Ziswiler <marcel@ziswiler.com> wrote:

> Thanks Rasmus
>
> Apologies for my late reply, I got diverted by real obligations, vacation
> and then talking at OSS Japan. But
> now, still in Japan, I finally got some time to have another look at it
> again...
>
> On Fri, 2026-10-16 at 10:02 +0200, Rasmus Villemoes wrote:
> > On Fri, Oct 16 2026, "Marcel Ziswiler" <marcel@ziswiler.com> wrote:
> >
> > > Thanks Rasmus
> > >
> > > On Tue, 2026-10-13 at 11:38 +0200, Rasmus Villemoes wrote:
> > > > On Tue, Oct 13 2026, "Rasmus Villemoes" <rv@rasmusvillemoes.dk>
> wrote:
> > >
> > > Yeah, overflow check sounded too easy, but I did try that for a start=
.
> Still hangs.
> > >
> > > Then, I tried which one actually fails and it is strdup.
> > >
> > > If I just add size_t len =3D strlen(s); to the top of the old working
> strdup() function, it also hangs.
> > > Strange.
> > >
> > > No, wait a minute, it just gets called with null strings, yes.
> > >
> > > But the new implementation should catch that as well. Strange.
> > >
> > > Somehow it does not like another level of indirection. But I haven't
> quite figured out what exactly it is
> > > that
> > > goes wrong. Will keep prodding it...
> >
> > Can you tell me the exact compiler/toolchain versions,
>
> =E2=AC=A2 [zim@toolbx u-boot]$ which ${CROSS_COMPILE}gcc
>
> ~/Toolchains/riscv64-glibc-ubuntu-24.04-gcc-2026.10.29-nightly/bin/riscv6=
4-unknown-linux-gnu-gcc
>
> =E2=AC=A2 [zim@toolbx u-boot]$ ${CROSS_COMPILE}gcc --version
> riscv64-unknown-linux-gnu-gcc (g6afcc4f6d) 16.1.0
>
> That toolchain is from [1] BTW.
>
> > and if using
> > clang, can you try gcc (and vice versa of course).
>
> To be honest it was a long-standing goal to switch to clang, but somehow
> that does not seem so easy on RISC-V
> as of yet. Anyway, I wrestled with it some more and found the magic sauce
> to make that work - AND - :tada:
> using clang the issue does not surface itself!!!
>
> This is how I invoke compilation BTW:
>
> make ARCH=3Driscv \
>      CC=3Dclang \
>      HOSTCC=3D/usr/bin/clang \
>      CROSS_COMPILE=3Driscv64-unknown-linux-gnu- \
>      KCFLAGS=3D"-fintegrated-as" \
>      OPENSBI=3D../opensbi/build/platform/generic/firmware/fw_dynamic.bin =
\
>      -j$(nproc)
>
> The actual toolchain I used now was clang 23.1.0 from
> riscv64-glibc-ubuntu-24.04-llvm-2026.12.08-nightly [1].
>
> LPI4A=3D> ver
> U-Boot 2026.10 (Dec 11 2026 - 04:31:43 +0100)
>
> clang version 23.1.0 (https://github.com/llvm/llvm-project.git
> ea7d852a70e8bdfaf601d6626a760f9771b2c4b4)
> GNU ld (GNU Binutils) 2.47.20260726
>
> > Is it a 32 bit or 64
> > bit target?
>
> It's Sipeed's Lichee PI 4A based on T-HEAD TH1520 SoC which is a 64-bit
> target [2].
>
> > Also, even if I can't read risc-v asm very well, can you paste the
> > disassembly of the old and new strdup() functions.
>
> old:
>
> Disassembly of section .text.strdup:
>
> 0000000000000000 <strdup>:
>    0:   c915                    beqz    a0,34 <.L109>
>
> 0000000000000002 <.LM284>:
>    2:   1101                    addi    sp,sp,-32
>    4:   ec06                    sd      ra,24(sp)
>    6:   e822                    sd      s0,16(sp)
>    8:   e42a                    sd      a0,8(sp)
>
> 000000000000000a <.LM285>:
>    a:   00000097                auipc   ra,0x0
>    e:   000080e7                jalr    ra # a <.LM285>
>
> 0000000000000012 <.LM286>:
>   12:   0505                    addi    a0,a0,1
>   14:   00000097                auipc   ra,0x0
>   18:   000080e7                jalr    ra # 14 <.LM286+0x2>
>
> 000000000000001c <.LVL112>:
>   1c:   842a                    mv      s0,a0
>
> 000000000000001e <.LM287>:
>   1e:   c511                    beqz    a0,2a <.L101>
>
> 0000000000000020 <.LM288>:
>   20:   65a2                    ld      a1,8(sp)
>   22:   00000097                auipc   ra,0x0
>   26:   000080e7                jalr    ra # 22 <.LM288+0x2>
>
> 000000000000002a <.L101>:
>   2a:   60e2                    ld      ra,24(sp)
>   2c:   8522                    mv      a0,s0
>   2e:   6442                    ld      s0,16(sp)
>
> 0000000000000030 <.LM291>:
>   30:   6105                    addi    sp,sp,32
>
> 0000000000000032 <.LM292>:
>   32:   8082                    ret
>
> 0000000000000034 <.L109>:
>   34:   8082                    ret
>
> new:
>
> Disassembly of section .text.strdup:
>
> 0000000000000000 <strdup>:
>    0:   c115                    beqz    a0,24 <.L110>
>
> 0000000000000002 <.LM306>:
>    2:   1141                    addi    sp,sp,-16
>    4:   e022                    sd      s0,0(sp)
>    6:   e406                    sd      ra,8(sp)
>    8:   842a                    mv      s0,a0
>
> 000000000000000a <.LM307>:
>    a:   00000097                auipc   ra,0x0
>    e:   000080e7                jalr    ra # a <.LM307>
>
> 0000000000000012 <.LM308>:
>   12:   85aa                    mv      a1,a0
>
> 0000000000000014 <.LM309>:
>   14:   8522                    mv      a0,s0
>
> 0000000000000016 <.LM310>:
>   16:   6402                    ld      s0,0(sp)
>
> 0000000000000018 <.LM311>:
>   18:   60a2                    ld      ra,8(sp)
>   1a:   0141                    addi    sp,sp,16
>
> 000000000000001c <.LM312>:
>   1c:   00000317                auipc   t1,0x0
>   20:   00030067                jr      t1 # 1c <.LM312>
>
> 0000000000000024 <.L110>:
>   24:   8082                    ret
>
> > And the exact command line
> > used to build lib/string.c, found in lib/.string.o.cmd . For both U-Boo=
t
> > proper and SPL (i.e. spl/lib/.string.o.cmd for the latter).
>
> old proper:
>
> cmd_lib/string.o :=3D
> /var/home/zim/Toolchains/riscv64-glibc-ubuntu-24.04-gcc-2026.10.29-nightl=
y/bin/riscv64-
> unknown-linux-gnu-gcc -Wp,-MMD,lib/.string.o.d -nostdinc -isystem
> /var/home/zim/Toolchains/riscv64-glibc-
> ubuntu-24.04-gcc-2026.10.29-nightly/bin/../lib/gcc/riscv64-unknown-linux-=
gnu/16.1.0/include
> -Iinclude    -
> I./arch/riscv/include -include ./include/linux/kconfig.h
> -I./dts/upstream/include  -D__KERNEL__ -D__UBOOT__ -
> Wall -Werror=3Dstrict-prototypes -Wno-trigraphs -fno-strict-aliasing
> -fno-common -fshort-wchar -fno-PIE -
> Werror=3Dimplicit-function-declaration -Werror=3Dimplicit-int
> -Wno-format-security -std=3Dgnu11 -ffreestanding -fno-
> builtin -fno-delete-null-pointer-checks -Wno-frame-address
> -Wno-format-truncation -Wno-format-overflow -Wno-
> int-in-bool-context -Wno-address-of-packed-member -Os -fno-stack-protecto=
r
> -fno-delete-null-pointer-checks -
> Wno-zero-length-bounds -Wno-array-bounds -Wno-stringop-overflow
> -Wno-maybe-uninitialized -fmacro-prefix-map=3D./=3D
> -gdwarf-4 -fstack-usage -Wno-format-nonliteral
> -Wno-address-of-packed-member -Wno-unused-but-set-variable -Wno-
> unused-but-set-variable -Werror=3Ddate-time -Wno-packed-not-aligned
> -Wno-pointer-sign -Wno-stringop-truncation -
> fno-strict-overflow -ffixed-x3 -fpic -fno-common -ffunction-sections
> -fdata-sections -pipe -
> march=3Drv64imafdc_zicsr_zifencei -mabi=3Dlp64d -mcmodel=3Dmedlow
> -DKBUILD_MODFILE=3D'"lib/string"' -
> DKBUILD_BASENAME=3D'"string"' -DKBUILD_MODNAME=3D'"string"'
> -D__KBUILD_MODNAME=3Dkmod_string -c -o lib/string.o
> lib/string.c
>
> source_lib/string.o :=3D lib/string.c
>
> deps_lib/string.o :=3D \
>     $(wildcard include/config/tiny/memset.h) \
>   include/linux/kconfig.h \
>     $(wildcard include/config/booger.h) \
>     $(wildcard include/config/foo.h) \
>     $(wildcard include/config/spl/.h) \
>     $(wildcard include/config/tpl/.h) \
>     $(wildcard include/config/tools/.h) \
>     $(wildcard include/config/tpl/build.h) \
>     $(wildcard include/config/vpl/build.h) \
>     $(wildcard include/config/spl/build.h) \
>     $(wildcard include/config/tools/foo.h) \
>     $(wildcard include/config/xpl/build.h) \
>     $(wildcard include/config/spl/foo.h) \
>     $(wildcard include/config/tpl/foo.h) \
>     $(wildcard include/config/vpl/foo.h) \
>     $(wildcard include/config/option.h) \
>     $(wildcard include/config/acme.h) \
>     $(wildcard include/config/spl/acme.h) \
>     $(wildcard include/config/tpl/acme.h) \
>     $(wildcard include/config/if/enabled/int.h) \
>     $(wildcard include/config/int/option.h) \
>   arch/riscv/include/asm/sections.h \
>   include/asm-generic/sections.h \
>     $(wildcard include/config/arm64.h) \
>     $(wildcard include/config/reloc/loader.h) \
>   include/linux/types.h \
>     $(wildcard include/config/uid16.h) \
>   include/linux/posix_types.h \
>   include/linux/stddef.h \
>   include/linux/compiler_types.h \
>     $(wildcard include/config/have/arch/compiler/h.h) \
>     $(wildcard include/config/enable/must/check.h) \
>     $(wildcard include/config/optimize/inlining.h) \
>     $(wildcard include/config/cc/has/asm/inline.h) \
>   include/linux/compiler_attributes.h \
>   include/linux/compiler-gcc.h \
>     $(wildcard include/config/retpoline.h) \
>     $(wildcard include/config/arch/use/builtin/bswap.h) \
>   arch/riscv/include/asm/posix_types.h \
>   arch/riscv/include/asm/types.h \
>     $(wildcard include/config/arch/rv64i.h) \
>     $(wildcard include/config/dma/addr/t/64bit.h) \
>   include/asm-generic/int-ll64.h \
>   include/config.h \
>   include/configs/th1520_lpi4a.h \
>   include/linux/sizes.h \
>   include/linux/const.h \
>   arch/riscv/include/asm/config.h \
>   include/linux/kconfig.h \
>   include/config_fallbacks.h \
>     $(wildcard include/config/spl/pad/to.h) \
>     $(wildcard include/config/spl/max/size.h) \
>   include/limits.h \
>     $(wildcard include/config/64bit.h) \
>     $(wildcard include/config/spl/64bit.h) \
>   include/linux/compiler.h \
>     $(wildcard include/config/trace/branch/profiling.h) \
>     $(wildcard include/config/profile/all/branches.h) \
>     $(wildcard include/config/stack/validation.h) \
>     $(wildcard include/config/kasan.h) \
>   include/linux/ctype.h \
>   include/linux/string.h \
>     $(wildcard include/config/sandbox.h) \
>   arch/riscv/include/asm/string.h \
>     $(wildcard include/config/use/arch/memcpy.h) \
>     $(wildcard include/config/use/arch/memmove.h) \
>     $(wildcard include/config/use/arch/memset.h) \
>     $(wildcard include/config/use/arch/strlen.h) \
>     $(wildcard include/config/use/arch/strcmp.h) \
>     $(wildcard include/config/use/arch/strncmp.h) \
>   include/linux/linux_string.h \
>   include/malloc.h \
>     $(wildcard include/config/sys/malloc/simple.h) \
>     $(wildcard include/config/valgrind.h) \
>
> lib/string.o: $(deps_lib/string.o)
>
> $(deps_lib/string.o):
>
> new proper:
>
> cmd_lib/string.o :=3D
> /var/home/zim/Toolchains/riscv64-glibc-ubuntu-24.04-gcc-2026.10.29-nightl=
y/bin/riscv64-
> unknown-linux-gnu-gcc -Wp,-MMD,lib/.string.o.d -nostdinc -isystem
> /var/home/zim/Toolchains/riscv64-glibc-
> ubuntu-24.04-gcc-2026.10.29-nightly/bin/../lib/gcc/riscv64-unknown-linux-=
gnu/16.1.0/include
> -Iinclude    -
> I./arch/riscv/include -include ./include/linux/kconfig.h
> -I./dts/upstream/include  -D__KERNEL__ -D__UBOOT__ -
> Wall -Werror=3Dstrict-prototypes -Wno-trigraphs -fno-strict-aliasing
> -fno-common -fshort-wchar -fno-PIE -
> Werror=3Dimplicit-function-declaration -Werror=3Dimplicit-int
> -Wno-format-security -std=3Dgnu11 -ffreestanding -fno-
> builtin -fno-delete-null-pointer-checks -Wno-frame-address
> -Wno-format-truncation -Wno-format-overflow -Wno-
> int-in-bool-context -Wno-address-of-packed-member -Os -fno-stack-protecto=
r
> -fno-delete-null-pointer-checks -
> Wno-zero-length-bounds -Wno-array-bounds -Wno-stringop-overflow
> -Wno-maybe-uninitialized -fmacro-prefix-map=3D./=3D
> -gdwarf-4 -fstack-usage -Wno-format-nonliteral
> -Wno-address-of-packed-member -Wno-unused-but-set-variable -Wno-
> unused-but-set-variable -Werror=3Ddate-time -Wno-packed-not-aligned
> -Wno-pointer-sign -Wno-stringop-truncation -
> fno-strict-overflow -ffixed-x3 -fpic -fno-common -ffunction-sections
> -fdata-sections -pipe -
> march=3Drv64imafdc_zicsr_zifencei -mabi=3Dlp64d -mcmodel=3Dmedlow
> -DKBUILD_MODFILE=3D'"lib/string"' -
> DKBUILD_BASENAME=3D'"string"' -DKBUILD_MODNAME=3D'"string"'
> -D__KBUILD_MODNAME=3Dkmod_string -c -o lib/string.o
> lib/string.c
>
> source_lib/string.o :=3D lib/string.c
>
> deps_lib/string.o :=3D \
>     $(wildcard include/config/tiny/memset.h) \
>   include/linux/kconfig.h \
>     $(wildcard include/config/booger.h) \
>     $(wildcard include/config/foo.h) \
>     $(wildcard include/config/spl/.h) \
>     $(wildcard include/config/tpl/.h) \
>     $(wildcard include/config/tools/.h) \
>     $(wildcard include/config/tpl/build.h) \
>     $(wildcard include/config/vpl/build.h) \
>     $(wildcard include/config/spl/build.h) \
>     $(wildcard include/config/tools/foo.h) \
>     $(wildcard include/config/xpl/build.h) \
>     $(wildcard include/config/spl/foo.h) \
>     $(wildcard include/config/tpl/foo.h) \
>     $(wildcard include/config/vpl/foo.h) \
>     $(wildcard include/config/option.h) \
>     $(wildcard include/config/acme.h) \
>     $(wildcard include/config/spl/acme.h) \
>     $(wildcard include/config/tpl/acme.h) \
>     $(wildcard include/config/if/enabled/int.h) \
>     $(wildcard include/config/int/option.h) \
>   arch/riscv/include/asm/sections.h \
>   include/asm-generic/sections.h \
>     $(wildcard include/config/arm64.h) \
>     $(wildcard include/config/reloc/loader.h) \
>   include/linux/types.h \
>     $(wildcard include/config/uid16.h) \
>   include/linux/posix_types.h \
>   include/linux/stddef.h \
>   include/linux/compiler_types.h \
>     $(wildcard include/config/have/arch/compiler/h.h) \
>     $(wildcard include/config/enable/must/check.h) \
>     $(wildcard include/config/optimize/inlining.h) \
>     $(wildcard include/config/cc/has/asm/inline.h) \
>   include/linux/compiler_attributes.h \
>   include/linux/compiler-gcc.h \
>     $(wildcard include/config/retpoline.h) \
>     $(wildcard include/config/arch/use/builtin/bswap.h) \
>   arch/riscv/include/asm/posix_types.h \
>   arch/riscv/include/asm/types.h \
>     $(wildcard include/config/arch/rv64i.h) \
>     $(wildcard include/config/dma/addr/t/64bit.h) \
>   include/asm-generic/int-ll64.h \
>   include/config.h \
>   include/configs/th1520_lpi4a.h \
>   include/linux/sizes.h \
>   include/linux/const.h \
>   arch/riscv/include/asm/config.h \
>   include/linux/kconfig.h \
>   include/config_fallbacks.h \
>     $(wildcard include/config/spl/pad/to.h) \
>     $(wildcard include/config/spl/max/size.h) \
>   include/limits.h \
>     $(wildcard include/config/64bit.h) \
>     $(wildcard include/config/spl/64bit.h) \
>   include/linux/compiler.h \
>     $(wildcard include/config/trace/branch/profiling.h) \
>     $(wildcard include/config/profile/all/branches.h) \
>     $(wildcard include/config/stack/validation.h) \
>     $(wildcard include/config/kasan.h) \
>   include/linux/ctype.h \
>   include/linux/string.h \
>     $(wildcard include/config/sandbox.h) \
>   arch/riscv/include/asm/string.h \
>     $(wildcard include/config/use/arch/memcpy.h) \
>     $(wildcard include/config/use/arch/memmove.h) \
>     $(wildcard include/config/use/arch/memset.h) \
>     $(wildcard include/config/use/arch/strlen.h) \
>     $(wildcard include/config/use/arch/strcmp.h) \
>     $(wildcard include/config/use/arch/strncmp.h) \
>   include/linux/linux_string.h \
>   include/malloc.h \
>     $(wildcard include/config/sys/malloc/simple.h) \
>     $(wildcard include/config/valgrind.h) \
>
> lib/string.o: $(deps_lib/string.o)
>
> $(deps_lib/string.o):
>
> old SPL:
>
> cmd_spl/lib/string.o :=3D
> /var/home/zim/Toolchains/riscv64-glibc-ubuntu-24.04-gcc-2026.10.29-nightl=
y/bin/riscv64-
> unknown-linux-gnu-gcc -Wp,-MMD,spl/lib/.string.o.d -nostdinc -isystem
> /var/home/zim/Toolchains/riscv64-glibc-
> ubuntu-24.04-gcc-2026.10.29-nightly/bin/../lib/gcc/riscv64-unknown-linux-=
gnu/16.1.0/include
> -Ispl/include -
> Iinclude    -I./arch/riscv/include -include ./include/linux/kconfig.h
> -I./dts/upstream/include  -D__KERNEL__ -
> D__UBOOT__ -DCONFIG_XPL_BUILD -DCONFIG_SPL_BUILD -Wall
> -Werror=3Dstrict-prototypes -Wno-trigraphs -fno-strict-
> aliasing -fno-common -fshort-wchar -fno-PIE
> -Werror=3Dimplicit-function-declaration -Werror=3Dimplicit-int -Wno-
> format-security -std=3Dgnu11 -ffreestanding -fno-builtin
> -fno-delete-null-pointer-checks -Wno-frame-address -Wno-
> format-truncation -Wno-format-overflow -Wno-int-in-bool-context
> -Wno-address-of-packed-member -Os -fno-stack-
> protector -fno-delete-null-pointer-checks -Wno-zero-length-bounds
> -Wno-array-bounds -Wno-stringop-overflow -
> Wno-maybe-uninitialized -fmacro-prefix-map=3D./=3D -gdwarf-4 -fstack-usag=
e
> -Wno-format-nonliteral -Wno-address-of-
> packed-member -Wno-unused-but-set-variable -Wno-unused-but-set-variable
> -Werror=3Ddate-time -Wno-packed-not-
> aligned -Wno-pointer-sign -Wno-stringop-truncation -fno-strict-overflow
> -ffunction-sections -fdata-sections -
> fno-stack-protector -ffixed-x3 -fpic -fno-common -ffunction-sections
> -fdata-sections -pipe -
> march=3Drv64imafdc_zicsr_zifencei -mabi=3Dlp64d -mcmodel=3Dmedlow
> -DKBUILD_MODFILE=3D'"spl/lib/string"' -
> DKBUILD_BASENAME=3D'"string"' -DKBUILD_MODNAME=3D'"string"'
> -D__KBUILD_MODNAME=3Dkmod_string -c -o spl/lib/string.o
> lib/string.c
>
> source_spl/lib/string.o :=3D lib/string.c
>
> deps_spl/lib/string.o :=3D \
>     $(wildcard include/config/spl/tiny/memset.h) \
>   include/linux/kconfig.h \
>     $(wildcard include/config/booger.h) \
>     $(wildcard include/config/foo.h) \
>     $(wildcard include/config/spl/.h) \
>     $(wildcard include/config/tpl/.h) \
>     $(wildcard include/config/tools/.h) \
>     $(wildcard include/config/tpl/build.h) \
>     $(wildcard include/config/vpl/build.h) \
>     $(wildcard include/config/spl/build.h) \
>     $(wildcard include/config/spl/foo.h) \
>     $(wildcard include/config/tools/foo.h) \
>     $(wildcard include/config/xpl/build.h) \
>     $(wildcard include/config/tpl/foo.h) \
>     $(wildcard include/config/vpl/foo.h) \
>     $(wildcard include/config/spl/option.h) \
>     $(wildcard include/config/spl/acme.h) \
>     $(wildcard include/config/acme.h) \
>     $(wildcard include/config/tpl/acme.h) \
>     $(wildcard include/config/if/enabled/int.h) \
>     $(wildcard include/config/spl/int/option.h) \
>   arch/riscv/include/asm/sections.h \
>   include/asm-generic/sections.h \
>     $(wildcard include/config/arm64.h) \
>     $(wildcard include/config/spl/reloc/loader.h) \
>   include/linux/types.h \
>     $(wildcard include/config/uid16.h) \
>   include/linux/posix_types.h \
>   include/linux/stddef.h \
>   include/linux/compiler_types.h \
>     $(wildcard include/config/have/arch/compiler/h.h) \
>     $(wildcard include/config/enable/must/check.h) \
>     $(wildcard include/config/spl/optimize/inlining.h) \
>     $(wildcard include/config/cc/has/asm/inline.h) \
>   include/linux/compiler_attributes.h \
>   include/linux/compiler-gcc.h \
>     $(wildcard include/config/retpoline.h) \
>     $(wildcard include/config/arch/use/builtin/bswap.h) \
>   arch/riscv/include/asm/posix_types.h \
>   arch/riscv/include/asm/types.h \
>     $(wildcard include/config/arch/rv64i.h) \
>     $(wildcard include/config/dma/addr/t/64bit.h) \
>   include/asm-generic/int-ll64.h \
>   include/config.h \
>   include/configs/th1520_lpi4a.h \
>   include/linux/sizes.h \
>   include/linux/const.h \
>   arch/riscv/include/asm/config.h \
>   include/linux/kconfig.h \
>   include/config_fallbacks.h \
>     $(wildcard include/config/spl/pad/to.h) \
>     $(wildcard include/config/spl/max/size.h) \
>   include/limits.h \
>     $(wildcard include/config/64bit.h) \
>     $(wildcard include/config/spl/64bit.h) \
>   include/linux/compiler.h \
>     $(wildcard include/config/trace/branch/profiling.h) \
>     $(wildcard include/config/profile/all/branches.h) \
>     $(wildcard include/config/stack/validation.h) \
>     $(wildcard include/config/kasan.h) \
>   include/linux/ctype.h \
>   include/linux/string.h \
>     $(wildcard include/config/sandbox.h) \
>   arch/riscv/include/asm/string.h \
>     $(wildcard include/config/spl/use/arch/memcpy.h) \
>     $(wildcard include/config/spl/use/arch/memmove.h) \
>     $(wildcard include/config/spl/use/arch/memset.h) \
>     $(wildcard include/config/spl/use/arch/strlen.h) \
>     $(wildcard include/config/spl/use/arch/strcmp.h) \
>     $(wildcard include/config/spl/use/arch/strncmp.h) \
>   include/linux/linux_string.h \
>   include/malloc.h \
>     $(wildcard include/config/spl/sys/malloc/simple.h) \
>     $(wildcard include/config/valgrind.h) \
>
> spl/lib/string.o: $(deps_spl/lib/string.o)
>
> $(deps_spl/lib/string.o):
>
> new SPL:
>
> cmd_spl/lib/string.o :=3D
> /var/home/zim/Toolchains/riscv64-glibc-ubuntu-24.04-gcc-2026.10.29-nightl=
y/bin/riscv64-
> unknown-linux-gnu-gcc -Wp,-MMD,spl/lib/.string.o.d -nostdinc -isystem
> /var/home/zim/Toolchains/riscv64-glibc-
> ubuntu-24.04-gcc-2026.10.29-nightly/bin/../lib/gcc/riscv64-unknown-linux-=
gnu/16.1.0/include
> -Ispl/include -
> Iinclude    -I./arch/riscv/include -include ./include/linux/kconfig.h
> -I./dts/upstream/include  -D__KERNEL__ -
> D__UBOOT__ -DCONFIG_XPL_BUILD -DCONFIG_SPL_BUILD -Wall
> -Werror=3Dstrict-prototypes -Wno-trigraphs -fno-strict-
> aliasing -fno-common -fshort-wchar -fno-PIE
> -Werror=3Dimplicit-function-declaration -Werror=3Dimplicit-int -Wno-
> format-security -std=3Dgnu11 -ffreestanding -fno-builtin
> -fno-delete-null-pointer-checks -Wno-frame-address -Wno-
> format-truncation -Wno-format-overflow -Wno-int-in-bool-context
> -Wno-address-of-packed-member -Os -fno-stack-
> protector -fno-delete-null-pointer-checks -Wno-zero-length-bounds
> -Wno-array-bounds -Wno-stringop-overflow -
> Wno-maybe-uninitialized -fmacro-prefix-map=3D./=3D -gdwarf-4 -fstack-usag=
e
> -Wno-format-nonliteral -Wno-address-of-
> packed-member -Wno-unused-but-set-variable -Wno-unused-but-set-variable
> -Werror=3Ddate-time -Wno-packed-not-
> aligned -Wno-pointer-sign -Wno-stringop-truncation -fno-strict-overflow
> -ffunction-sections -fdata-sections -
> fno-stack-protector -ffixed-x3 -fpic -fno-common -ffunction-sections
> -fdata-sections -pipe -
> march=3Drv64imafdc_zicsr_zifencei -mabi=3Dlp64d -mcmodel=3Dmedlow
> -DKBUILD_MODFILE=3D'"spl/lib/string"' -
> DKBUILD_BASENAME=3D'"string"' -DKBUILD_MODNAME=3D'"string"'
> -D__KBUILD_MODNAME=3Dkmod_string -c -o spl/lib/string.o
> lib/string.c
>
> source_spl/lib/string.o :=3D lib/string.c
>
> deps_spl/lib/string.o :=3D \
>     $(wildcard include/config/spl/tiny/memset.h) \
>   include/linux/kconfig.h \
>     $(wildcard include/config/booger.h) \
>     $(wildcard include/config/foo.h) \
>     $(wildcard include/config/spl/.h) \
>     $(wildcard include/config/tpl/.h) \
>     $(wildcard include/config/tools/.h) \
>     $(wildcard include/config/tpl/build.h) \
>     $(wildcard include/config/vpl/build.h) \
>     $(wildcard include/config/spl/build.h) \
>     $(wildcard include/config/spl/foo.h) \
>     $(wildcard include/config/tools/foo.h) \
>     $(wildcard include/config/xpl/build.h) \
>     $(wildcard include/config/tpl/foo.h) \
>     $(wildcard include/config/vpl/foo.h) \
>     $(wildcard include/config/spl/option.h) \
>     $(wildcard include/config/spl/acme.h) \
>     $(wildcard include/config/acme.h) \
>     $(wildcard include/config/tpl/acme.h) \
>     $(wildcard include/config/if/enabled/int.h) \
>     $(wildcard include/config/spl/int/option.h) \
>   arch/riscv/include/asm/sections.h \
>   include/asm-generic/sections.h \
>     $(wildcard include/config/arm64.h) \
>     $(wildcard include/config/spl/reloc/loader.h) \
>   include/linux/types.h \
>     $(wildcard include/config/uid16.h) \
>   include/linux/posix_types.h \
>   include/linux/stddef.h \
>   include/linux/compiler_types.h \
>     $(wildcard include/config/have/arch/compiler/h.h) \
>     $(wildcard include/config/enable/must/check.h) \
>     $(wildcard include/config/spl/optimize/inlining.h) \
>     $(wildcard include/config/cc/has/asm/inline.h) \
>   include/linux/compiler_attributes.h \
>   include/linux/compiler-gcc.h \
>     $(wildcard include/config/retpoline.h) \
>     $(wildcard include/config/arch/use/builtin/bswap.h) \
>   arch/riscv/include/asm/posix_types.h \
>   arch/riscv/include/asm/types.h \
>     $(wildcard include/config/arch/rv64i.h) \
>     $(wildcard include/config/dma/addr/t/64bit.h) \
>   include/asm-generic/int-ll64.h \
>   include/config.h \
>   include/configs/th1520_lpi4a.h \
>   include/linux/sizes.h \
>   include/linux/const.h \
>   arch/riscv/include/asm/config.h \
>   include/linux/kconfig.h \
>   include/config_fallbacks.h \
>     $(wildcard include/config/spl/pad/to.h) \
>     $(wildcard include/config/spl/max/size.h) \
>   include/limits.h \
>     $(wildcard include/config/64bit.h) \
>     $(wildcard include/config/spl/64bit.h) \
>   include/linux/compiler.h \
>     $(wildcard include/config/trace/branch/profiling.h) \
>     $(wildcard include/config/profile/all/branches.h) \
>     $(wildcard include/config/stack/validation.h) \
>     $(wildcard include/config/kasan.h) \
>   include/linux/ctype.h \
>   include/linux/string.h \
>     $(wildcard include/config/sandbox.h) \
>   arch/riscv/include/asm/string.h \
>     $(wildcard include/config/spl/use/arch/memcpy.h) \
>     $(wildcard include/config/spl/use/arch/memmove.h) \
>     $(wildcard include/config/spl/use/arch/memset.h) \
>     $(wildcard include/config/spl/use/arch/strlen.h) \
>     $(wildcard include/config/spl/use/arch/strcmp.h) \
>     $(wildcard include/config/spl/use/arch/strncmp.h) \
>   include/linux/linux_string.h \
>   include/malloc.h \
>     $(wildcard include/config/spl/sys/malloc/simple.h) \
>     $(wildcard include/config/valgrind.h) \
>
> spl/lib/string.o: $(deps_spl/lib/string.o)
>
> $(deps_spl/lib/string.o):
>
> > Because playing around with this code in godbolt I can definitely see
> > the compiler eliding the NULL checks in some cases, but that also
> > applies to the old implementation, i.e. I see an unconditional call of
> > strlen(). But I assume godbolt's toolchain always sees userspace
> > <string.h> which has __attribute__((nonnull(1))) on strdup(), and we
> > don't. But it can also be the compiler which "knows" that strdup() has =
a
> > non-null contract, i.e. the compiler might have a built-in prototype fo=
r
> > strdup(). Anyway, there are too many variables in play here, so I'd lik=
e
> > to narrow it down a bit to your exact setup.
> >
> > Rasmus
>
> [1] https://github.com/riscv-collab/riscv-gnu-toolchain
> [2]
> https://git.u-boot-project.org/u-boot/u-boot/-/blob/main/doc/board/thead/=
lpi4a.rst
>
> Cheers
>
> Marcel
>

--00000000000016f7f5066265016a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p dir=3D"auto"><span>Hi Marcel, Rasmus,</span></p><p dir=
=3D"auto"><span>I managed to get access to my BeagleV-Ahead again, so I spe=
nt some time investigating the issue.</span></p><p dir=3D"auto"><span>I was=
 able to reproduce a similar failure using GCC 15.2.0 (Ubuntu 15.2.0-16ubun=
tu1) and GNU Binutils 2.46, where SPL hangs after printing &quot;Trying to =
boot from RAM&quot;. Reverting ee8be5d4a103 restored boot on my side as wel=
l.<br>While bisecting my AON series, the first failing commit was 6a662e30f=
218 (&quot;riscv: cpu: th1520: Deassert module reset for AON subsystem&quot=
;). However, replacing the actual register write with a NOP in the failing =
binary did not restore boot.<br>After several binary-level tests, I noticed=
 that the issue seems to be sensitive to the SPL binary layout and even sma=
ll instruction changes.<br><br>disabling instruction cache prefetching by r=
emoving CSR_MHINT_ICACHE_PREF from the MHINT configuration in<br>=C2=A0arch=
/riscv/cpu/th1520/spl.c also restores boot without reverting the string cha=
nges.<br>To make sure this wasn&#39;t due to a change in the binary layout,=
 I modified the original failing binary directly, changing the value writte=
n to MHINT from 0x66e30c to 0x66e20c (clearing bit 8). I verified using cmp=
 that the two binaries differ by only one bit.</span></p><p><span>i got<br>=
Original binary: hangs in SPL.<br>Instruction prefetching disabled: boots r=
eproducibly.<br>Instruction cache disabled throughout SPL: boots.<br>Data c=
ache disabled throughout SPL: hangs.<br>Branch prediction and return-addres=
s stack disabled: hangs.<br><br></span></p><p dir=3D"auto"><span>I rebuilt =
and tested the complete AON series with only CSR_MHINT_ICACHE_PREF removed,=
 and it booted successfully without reverting the string changes.<br>I am s=
till not sure about the cause, but I thought these findings might be useful=
.</span></p><p dir=3D"auto"><span>Marcel, could you try disabling CSR_MHINT=
_ICACHE_PREF on your Lichee Pi 4A and see if you get the same results?</spa=
n></p><p dir=3D"auto"><span>Thanks,</span><br><span>Adn</span></p><p><br><s=
pan><br></span></p><p><br></p><br></div><br><div class=3D"gmail_quote gmail=
_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, 11 Dec 2026=
 at 06:02, Marcel Ziswiler &lt;<a href=3D"mailto:marcel@ziswiler.com">marce=
l@ziswiler.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padd=
ing-left:1ex">Thanks Rasmus<br>
<br>
Apologies for my late reply, I got diverted by real obligations, vacation a=
nd then talking at OSS Japan. But<br>
now, still in Japan, I finally got some time to have another look at it aga=
in...<br>
<br>
On Fri, 2026-10-16 at 10:02 +0200, Rasmus Villemoes wrote:<br>
&gt; On Fri, Oct 16 2026, &quot;Marcel Ziswiler&quot; &lt;<a href=3D"mailto=
:marcel@ziswiler.com" target=3D"_blank">marcel@ziswiler.com</a>&gt; wrote:<=
br>
&gt; <br>
&gt; &gt; Thanks Rasmus<br>
&gt; &gt; <br>
&gt; &gt; On Tue, 2026-10-13 at 11:38 +0200, Rasmus Villemoes wrote:<br>
&gt; &gt; &gt; On Tue, Oct 13 2026, &quot;Rasmus Villemoes&quot; &lt;<a hre=
f=3D"mailto:rv@rasmusvillemoes.dk" target=3D"_blank">rv@rasmusvillemoes.dk<=
/a>&gt; wrote:<br>
&gt; &gt; <br>
&gt; &gt; Yeah, overflow check sounded too easy, but I did try that for a s=
tart. Still hangs.<br>
&gt; &gt; <br>
&gt; &gt; Then, I tried which one actually fails and it is strdup.<br>
&gt; &gt; <br>
&gt; &gt; If I just add size_t len =3D strlen(s); to the top of the old wor=
king strdup() function, it also hangs.<br>
&gt; &gt; Strange.<br>
&gt; &gt; <br>
&gt; &gt; No, wait a minute, it just gets called with null strings, yes.<br=
>
&gt; &gt; <br>
&gt; &gt; But the new implementation should catch that as well. Strange.<br=
>
&gt; &gt; <br>
&gt; &gt; Somehow it does not like another level of indirection. But I have=
n&#39;t quite figured out what exactly it is<br>
&gt; &gt; that<br>
&gt; &gt; goes wrong. Will keep prodding it...<br>
&gt; <br>
&gt; Can you tell me the exact compiler/toolchain versions,<br>
<br>
=E2=AC=A2 [zim@toolbx u-boot]$ which ${CROSS_COMPILE}gcc<br>
~/Toolchains/riscv64-glibc-ubuntu-24.04-gcc-2026.10.29-nightly/bin/riscv64-=
unknown-linux-gnu-gcc<br>
<br>
=E2=AC=A2 [zim@toolbx u-boot]$ ${CROSS_COMPILE}gcc --version<br>
riscv64-unknown-linux-gnu-gcc (g6afcc4f6d) 16.1.0<br>
<br>
That toolchain is from [1] BTW.<br>
<br>
&gt; and if using<br>
&gt; clang, can you try gcc (and vice versa of course).<br>
<br>
To be honest it was a long-standing goal to switch to clang, but somehow th=
at does not seem so easy on RISC-V<br>
as of yet. Anyway, I wrestled with it some more and found the magic sauce t=
o make that work - AND - :tada:<br>
using clang the issue does not surface itself!!!<br>
<br>
This is how I invoke compilation BTW:<br>
<br>
make ARCH=3Driscv \<br>
=C2=A0 =C2=A0 =C2=A0CC=3Dclang \<br>
=C2=A0 =C2=A0 =C2=A0HOSTCC=3D/usr/bin/clang \<br>
=C2=A0 =C2=A0 =C2=A0CROSS_COMPILE=3Driscv64-unknown-linux-gnu- \<br>
=C2=A0 =C2=A0 =C2=A0KCFLAGS=3D&quot;-fintegrated-as&quot; \<br>
=C2=A0 =C2=A0 =C2=A0OPENSBI=3D../opensbi/build/platform/generic/firmware/fw=
_dynamic.bin \<br>
=C2=A0 =C2=A0 =C2=A0-j$(nproc)<br>
<br>
The actual toolchain I used now was clang 23.1.0 from riscv64-glibc-ubuntu-=
24.04-llvm-2026.12.08-nightly [1].<br>
<br>
LPI4A=3D&gt; ver<br>
U-Boot 2026.10 (Dec 11 2026 - 04:31:43 +0100)<br>
<br>
clang version 23.1.0 (<a href=3D"https://github.com/llvm/llvm-project.git" =
rel=3D"noreferrer" target=3D"_blank">https://github.com/llvm/llvm-project.g=
it</a> ea7d852a70e8bdfaf601d6626a760f9771b2c4b4)<br>
GNU ld (GNU Binutils) 2.47.20260726<br>
<br>
&gt; Is it a 32 bit or 64<br>
&gt; bit target?<br>
<br>
It&#39;s Sipeed&#39;s Lichee PI 4A based on T-HEAD TH1520 SoC which is a 64=
-bit target [2].<br>
<br>
&gt; Also, even if I can&#39;t read risc-v asm very well, can you paste the=
<br>
&gt; disassembly of the old and new strdup() functions.<br>
<br>
old:<br>
<br>
Disassembly of section .text.strdup:<br>
<br>
0000000000000000 &lt;strdup&gt;:<br>
=C2=A0 =C2=A00:=C2=A0 =C2=A0c915=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 beqz=C2=A0 =C2=A0 a0,34 &lt;.L109&gt;<br>
<br>
0000000000000002 &lt;.LM284&gt;:<br>
=C2=A0 =C2=A02:=C2=A0 =C2=A01101=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 addi=C2=A0 =C2=A0 sp,sp,-32<br>
=C2=A0 =C2=A04:=C2=A0 =C2=A0ec06=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 sd=C2=A0 =C2=A0 =C2=A0 ra,24(sp)<br>
=C2=A0 =C2=A06:=C2=A0 =C2=A0e822=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 sd=C2=A0 =C2=A0 =C2=A0 s0,16(sp)<br>
=C2=A0 =C2=A08:=C2=A0 =C2=A0e42a=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 sd=C2=A0 =C2=A0 =C2=A0 a0,8(sp)<br>
<br>
000000000000000a &lt;.LM285&gt;:<br>
=C2=A0 =C2=A0a:=C2=A0 =C2=A000000097=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 auipc=C2=A0 =C2=A0ra,0x0<br>
=C2=A0 =C2=A0e:=C2=A0 =C2=A0000080e7=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 jalr=C2=A0 =C2=A0 ra # a &lt;.LM285&gt;<br>
<br>
0000000000000012 &lt;.LM286&gt;:<br>
=C2=A0 12:=C2=A0 =C2=A00505=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 addi=C2=A0 =C2=A0 a0,a0,1<br>
=C2=A0 14:=C2=A0 =C2=A000000097=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 auipc=C2=A0 =C2=A0ra,0x0<br>
=C2=A0 18:=C2=A0 =C2=A0000080e7=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 jalr=C2=A0 =C2=A0 ra # 14 &lt;.LM286+0x2&gt;<br>
<br>
000000000000001c &lt;.LVL112&gt;:<br>
=C2=A0 1c:=C2=A0 =C2=A0842a=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 mv=C2=A0 =C2=A0 =C2=A0 s0,a0<br>
<br>
000000000000001e &lt;.LM287&gt;:<br>
=C2=A0 1e:=C2=A0 =C2=A0c511=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 beqz=C2=A0 =C2=A0 a0,2a &lt;.L101&gt;<br>
<br>
0000000000000020 &lt;.LM288&gt;:<br>
=C2=A0 20:=C2=A0 =C2=A065a2=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 ld=C2=A0 =C2=A0 =C2=A0 a1,8(sp)<br>
=C2=A0 22:=C2=A0 =C2=A000000097=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 auipc=C2=A0 =C2=A0ra,0x0<br>
=C2=A0 26:=C2=A0 =C2=A0000080e7=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 jalr=C2=A0 =C2=A0 ra # 22 &lt;.LM288+0x2&gt;<br>
<br>
000000000000002a &lt;.L101&gt;:<br>
=C2=A0 2a:=C2=A0 =C2=A060e2=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 ld=C2=A0 =C2=A0 =C2=A0 ra,24(sp)<br>
=C2=A0 2c:=C2=A0 =C2=A08522=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 mv=C2=A0 =C2=A0 =C2=A0 a0,s0<br>
=C2=A0 2e:=C2=A0 =C2=A06442=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 ld=C2=A0 =C2=A0 =C2=A0 s0,16(sp)<br>
<br>
0000000000000030 &lt;.LM291&gt;:<br>
=C2=A0 30:=C2=A0 =C2=A06105=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 addi=C2=A0 =C2=A0 sp,sp,32<br>
<br>
0000000000000032 &lt;.LM292&gt;:<br>
=C2=A0 32:=C2=A0 =C2=A08082=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 ret<br>
<br>
0000000000000034 &lt;.L109&gt;:<br>
=C2=A0 34:=C2=A0 =C2=A08082=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 ret<br>
<br>
new:<br>
<br>
Disassembly of section .text.strdup:<br>
<br>
0000000000000000 &lt;strdup&gt;:<br>
=C2=A0 =C2=A00:=C2=A0 =C2=A0c115=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 beqz=C2=A0 =C2=A0 a0,24 &lt;.L110&gt;<br>
<br>
0000000000000002 &lt;.LM306&gt;:<br>
=C2=A0 =C2=A02:=C2=A0 =C2=A01141=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 addi=C2=A0 =C2=A0 sp,sp,-16<br>
=C2=A0 =C2=A04:=C2=A0 =C2=A0e022=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 sd=C2=A0 =C2=A0 =C2=A0 s0,0(sp)<br>
=C2=A0 =C2=A06:=C2=A0 =C2=A0e406=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 sd=C2=A0 =C2=A0 =C2=A0 ra,8(sp)<br>
=C2=A0 =C2=A08:=C2=A0 =C2=A0842a=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 mv=C2=A0 =C2=A0 =C2=A0 s0,a0<br>
<br>
000000000000000a &lt;.LM307&gt;:<br>
=C2=A0 =C2=A0a:=C2=A0 =C2=A000000097=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 auipc=C2=A0 =C2=A0ra,0x0<br>
=C2=A0 =C2=A0e:=C2=A0 =C2=A0000080e7=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 jalr=C2=A0 =C2=A0 ra # a &lt;.LM307&gt;<br>
<br>
0000000000000012 &lt;.LM308&gt;:<br>
=C2=A0 12:=C2=A0 =C2=A085aa=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 mv=C2=A0 =C2=A0 =C2=A0 a1,a0<br>
<br>
0000000000000014 &lt;.LM309&gt;:<br>
=C2=A0 14:=C2=A0 =C2=A08522=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 mv=C2=A0 =C2=A0 =C2=A0 a0,s0<br>
<br>
0000000000000016 &lt;.LM310&gt;:<br>
=C2=A0 16:=C2=A0 =C2=A06402=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 ld=C2=A0 =C2=A0 =C2=A0 s0,0(sp)<br>
<br>
0000000000000018 &lt;.LM311&gt;:<br>
=C2=A0 18:=C2=A0 =C2=A060a2=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 ld=C2=A0 =C2=A0 =C2=A0 ra,8(sp)<br>
=C2=A0 1a:=C2=A0 =C2=A00141=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 addi=C2=A0 =C2=A0 sp,sp,16<br>
<br>
000000000000001c &lt;.LM312&gt;:<br>
=C2=A0 1c:=C2=A0 =C2=A000000317=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 auipc=C2=A0 =C2=A0t1,0x0<br>
=C2=A0 20:=C2=A0 =C2=A000030067=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 jr=C2=A0 =C2=A0 =C2=A0 t1 # 1c &lt;.LM312&gt;<br>
<br>
0000000000000024 &lt;.L110&gt;:<br>
=C2=A0 24:=C2=A0 =C2=A08082=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 ret<br>
<br>
&gt; And the exact command line<br>
&gt; used to build lib/string.c, found in lib/.string.o.cmd . For both U-Bo=
ot<br>
&gt; proper and SPL (i.e. spl/lib/.string.o.cmd for the latter).<br>
<br>
old proper:<br>
<br>
cmd_lib/string.o :=3D /var/home/zim/Toolchains/riscv64-glibc-ubuntu-24.04-g=
cc-2026.10.29-nightly/bin/riscv64-<br>
unknown-linux-gnu-gcc -Wp,-MMD,lib/.string.o.d -nostdinc -isystem /var/home=
/zim/Toolchains/riscv64-glibc-<br>
ubuntu-24.04-gcc-2026.10.29-nightly/bin/../lib/gcc/riscv64-unknown-linux-gn=
u/16.1.0/include -Iinclude=C2=A0 =C2=A0 -<br>
I./arch/riscv/include -include ./include/linux/kconfig.h -I./dts/upstream/i=
nclude=C2=A0 -D__KERNEL__ -D__UBOOT__ -<br>
Wall -Werror=3Dstrict-prototypes -Wno-trigraphs -fno-strict-aliasing -fno-c=
ommon -fshort-wchar -fno-PIE -<br>
Werror=3Dimplicit-function-declaration -Werror=3Dimplicit-int -Wno-format-s=
ecurity -std=3Dgnu11 -ffreestanding -fno-<br>
builtin -fno-delete-null-pointer-checks -Wno-frame-address -Wno-format-trun=
cation -Wno-format-overflow -Wno-<br>
int-in-bool-context -Wno-address-of-packed-member -Os -fno-stack-protector =
-fno-delete-null-pointer-checks -<br>
Wno-zero-length-bounds -Wno-array-bounds -Wno-stringop-overflow -Wno-maybe-=
uninitialized -fmacro-prefix-map=3D./=3D<br>
-gdwarf-4 -fstack-usage -Wno-format-nonliteral -Wno-address-of-packed-membe=
r -Wno-unused-but-set-variable -Wno-<br>
unused-but-set-variable -Werror=3Ddate-time -Wno-packed-not-aligned -Wno-po=
inter-sign -Wno-stringop-truncation -<br>
fno-strict-overflow -ffixed-x3 -fpic -fno-common -ffunction-sections -fdata=
-sections -pipe -<br>
march=3Drv64imafdc_zicsr_zifencei -mabi=3Dlp64d -mcmodel=3Dmedlow=C2=A0 =C2=
=A0 -DKBUILD_MODFILE=3D&#39;&quot;lib/string&quot;&#39; -<br>
DKBUILD_BASENAME=3D&#39;&quot;string&quot;&#39; -DKBUILD_MODNAME=3D&#39;&qu=
ot;string&quot;&#39; -D__KBUILD_MODNAME=3Dkmod_string -c -o lib/string.o<br=
>
lib/string.c=C2=A0 <br>
<br>
source_lib/string.o :=3D lib/string.c<br>
<br>
deps_lib/string.o :=3D \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tiny/memset.h) \<br>
=C2=A0 include/linux/kconfig.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/booger.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tools/.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/vpl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tools/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/xpl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/vpl/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/option.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/acme.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/acme.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/acme.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/if/enabled/int.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/int/option.h) \<br>
=C2=A0 arch/riscv/include/asm/sections.h \<br>
=C2=A0 include/asm-generic/sections.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/arm64.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/reloc/loader.h) \<br>
=C2=A0 include/linux/types.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/uid16.h) \<br>
=C2=A0 include/linux/posix_types.h \<br>
=C2=A0 include/linux/stddef.h \<br>
=C2=A0 include/linux/compiler_types.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/have/arch/compiler/h.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/enable/must/check.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/optimize/inlining.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/cc/has/asm/inline.h) \<br>
=C2=A0 include/linux/compiler_attributes.h \<br>
=C2=A0 include/linux/compiler-gcc.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/retpoline.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/arch/use/builtin/bswap.h) \<br>
=C2=A0 arch/riscv/include/asm/posix_types.h \<br>
=C2=A0 arch/riscv/include/asm/types.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/arch/rv64i.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/dma/addr/t/64bit.h) \<br>
=C2=A0 include/asm-generic/int-ll64.h \<br>
=C2=A0 include/config.h \<br>
=C2=A0 include/configs/th1520_lpi4a.h \<br>
=C2=A0 include/linux/sizes.h \<br>
=C2=A0 include/linux/const.h \<br>
=C2=A0 arch/riscv/include/asm/config.h \<br>
=C2=A0 include/linux/kconfig.h \<br>
=C2=A0 include/config_fallbacks.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/pad/to.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/max/size.h) \<br>
=C2=A0 include/limits.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/64bit.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/64bit.h) \<br>
=C2=A0 include/linux/compiler.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/trace/branch/profiling.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/profile/all/branches.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/stack/validation.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/kasan.h) \<br>
=C2=A0 include/linux/ctype.h \<br>
=C2=A0 include/linux/string.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/sandbox.h) \<br>
=C2=A0 arch/riscv/include/asm/string.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/use/arch/memcpy.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/use/arch/memmove.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/use/arch/memset.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/use/arch/strlen.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/use/arch/strcmp.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/use/arch/strncmp.h) \<br>
=C2=A0 include/linux/linux_string.h \<br>
=C2=A0 include/malloc.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/sys/malloc/simple.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/valgrind.h) \<br>
<br>
lib/string.o: $(deps_lib/string.o)<br>
<br>
$(deps_lib/string.o):<br>
<br>
new proper:<br>
<br>
cmd_lib/string.o :=3D /var/home/zim/Toolchains/riscv64-glibc-ubuntu-24.04-g=
cc-2026.10.29-nightly/bin/riscv64-<br>
unknown-linux-gnu-gcc -Wp,-MMD,lib/.string.o.d -nostdinc -isystem /var/home=
/zim/Toolchains/riscv64-glibc-<br>
ubuntu-24.04-gcc-2026.10.29-nightly/bin/../lib/gcc/riscv64-unknown-linux-gn=
u/16.1.0/include -Iinclude=C2=A0 =C2=A0 -<br>
I./arch/riscv/include -include ./include/linux/kconfig.h -I./dts/upstream/i=
nclude=C2=A0 -D__KERNEL__ -D__UBOOT__ -<br>
Wall -Werror=3Dstrict-prototypes -Wno-trigraphs -fno-strict-aliasing -fno-c=
ommon -fshort-wchar -fno-PIE -<br>
Werror=3Dimplicit-function-declaration -Werror=3Dimplicit-int -Wno-format-s=
ecurity -std=3Dgnu11 -ffreestanding -fno-<br>
builtin -fno-delete-null-pointer-checks -Wno-frame-address -Wno-format-trun=
cation -Wno-format-overflow -Wno-<br>
int-in-bool-context -Wno-address-of-packed-member -Os -fno-stack-protector =
-fno-delete-null-pointer-checks -<br>
Wno-zero-length-bounds -Wno-array-bounds -Wno-stringop-overflow -Wno-maybe-=
uninitialized -fmacro-prefix-map=3D./=3D<br>
-gdwarf-4 -fstack-usage -Wno-format-nonliteral -Wno-address-of-packed-membe=
r -Wno-unused-but-set-variable -Wno-<br>
unused-but-set-variable -Werror=3Ddate-time -Wno-packed-not-aligned -Wno-po=
inter-sign -Wno-stringop-truncation -<br>
fno-strict-overflow -ffixed-x3 -fpic -fno-common -ffunction-sections -fdata=
-sections -pipe -<br>
march=3Drv64imafdc_zicsr_zifencei -mabi=3Dlp64d -mcmodel=3Dmedlow=C2=A0 =C2=
=A0 -DKBUILD_MODFILE=3D&#39;&quot;lib/string&quot;&#39; -<br>
DKBUILD_BASENAME=3D&#39;&quot;string&quot;&#39; -DKBUILD_MODNAME=3D&#39;&qu=
ot;string&quot;&#39; -D__KBUILD_MODNAME=3Dkmod_string -c -o lib/string.o<br=
>
lib/string.c=C2=A0 <br>
<br>
source_lib/string.o :=3D lib/string.c<br>
<br>
deps_lib/string.o :=3D \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tiny/memset.h) \<br>
=C2=A0 include/linux/kconfig.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/booger.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tools/.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/vpl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tools/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/xpl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/vpl/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/option.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/acme.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/acme.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/acme.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/if/enabled/int.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/int/option.h) \<br>
=C2=A0 arch/riscv/include/asm/sections.h \<br>
=C2=A0 include/asm-generic/sections.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/arm64.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/reloc/loader.h) \<br>
=C2=A0 include/linux/types.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/uid16.h) \<br>
=C2=A0 include/linux/posix_types.h \<br>
=C2=A0 include/linux/stddef.h \<br>
=C2=A0 include/linux/compiler_types.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/have/arch/compiler/h.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/enable/must/check.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/optimize/inlining.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/cc/has/asm/inline.h) \<br>
=C2=A0 include/linux/compiler_attributes.h \<br>
=C2=A0 include/linux/compiler-gcc.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/retpoline.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/arch/use/builtin/bswap.h) \<br>
=C2=A0 arch/riscv/include/asm/posix_types.h \<br>
=C2=A0 arch/riscv/include/asm/types.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/arch/rv64i.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/dma/addr/t/64bit.h) \<br>
=C2=A0 include/asm-generic/int-ll64.h \<br>
=C2=A0 include/config.h \<br>
=C2=A0 include/configs/th1520_lpi4a.h \<br>
=C2=A0 include/linux/sizes.h \<br>
=C2=A0 include/linux/const.h \<br>
=C2=A0 arch/riscv/include/asm/config.h \<br>
=C2=A0 include/linux/kconfig.h \<br>
=C2=A0 include/config_fallbacks.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/pad/to.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/max/size.h) \<br>
=C2=A0 include/limits.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/64bit.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/64bit.h) \<br>
=C2=A0 include/linux/compiler.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/trace/branch/profiling.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/profile/all/branches.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/stack/validation.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/kasan.h) \<br>
=C2=A0 include/linux/ctype.h \<br>
=C2=A0 include/linux/string.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/sandbox.h) \<br>
=C2=A0 arch/riscv/include/asm/string.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/use/arch/memcpy.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/use/arch/memmove.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/use/arch/memset.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/use/arch/strlen.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/use/arch/strcmp.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/use/arch/strncmp.h) \<br>
=C2=A0 include/linux/linux_string.h \<br>
=C2=A0 include/malloc.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/sys/malloc/simple.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/valgrind.h) \<br>
<br>
lib/string.o: $(deps_lib/string.o)<br>
<br>
$(deps_lib/string.o):<br>
<br>
old SPL:<br>
<br>
cmd_spl/lib/string.o :=3D /var/home/zim/Toolchains/riscv64-glibc-ubuntu-24.=
04-gcc-2026.10.29-nightly/bin/riscv64-<br>
unknown-linux-gnu-gcc -Wp,-MMD,spl/lib/.string.o.d -nostdinc -isystem /var/=
home/zim/Toolchains/riscv64-glibc-<br>
ubuntu-24.04-gcc-2026.10.29-nightly/bin/../lib/gcc/riscv64-unknown-linux-gn=
u/16.1.0/include -Ispl/include -<br>
Iinclude=C2=A0 =C2=A0 -I./arch/riscv/include -include ./include/linux/kconf=
ig.h -I./dts/upstream/include=C2=A0 -D__KERNEL__ -<br>
D__UBOOT__ -DCONFIG_XPL_BUILD -DCONFIG_SPL_BUILD -Wall -Werror=3Dstrict-pro=
totypes -Wno-trigraphs -fno-strict-<br>
aliasing -fno-common -fshort-wchar -fno-PIE -Werror=3Dimplicit-function-dec=
laration -Werror=3Dimplicit-int -Wno-<br>
format-security -std=3Dgnu11 -ffreestanding -fno-builtin -fno-delete-null-p=
ointer-checks -Wno-frame-address -Wno-<br>
format-truncation -Wno-format-overflow -Wno-int-in-bool-context -Wno-addres=
s-of-packed-member -Os -fno-stack-<br>
protector -fno-delete-null-pointer-checks -Wno-zero-length-bounds -Wno-arra=
y-bounds -Wno-stringop-overflow -<br>
Wno-maybe-uninitialized -fmacro-prefix-map=3D./=3D -gdwarf-4 -fstack-usage =
-Wno-format-nonliteral -Wno-address-of-<br>
packed-member -Wno-unused-but-set-variable -Wno-unused-but-set-variable -We=
rror=3Ddate-time -Wno-packed-not-<br>
aligned -Wno-pointer-sign -Wno-stringop-truncation -fno-strict-overflow -ff=
unction-sections -fdata-sections -<br>
fno-stack-protector -ffixed-x3 -fpic -fno-common -ffunction-sections -fdata=
-sections -pipe -<br>
march=3Drv64imafdc_zicsr_zifencei -mabi=3Dlp64d -mcmodel=3Dmedlow=C2=A0 =C2=
=A0 -DKBUILD_MODFILE=3D&#39;&quot;spl/lib/string&quot;&#39; -<br>
DKBUILD_BASENAME=3D&#39;&quot;string&quot;&#39; -DKBUILD_MODNAME=3D&#39;&qu=
ot;string&quot;&#39; -D__KBUILD_MODNAME=3Dkmod_string -c -o spl/lib/string.=
o<br>
lib/string.c=C2=A0 <br>
<br>
source_spl/lib/string.o :=3D lib/string.c<br>
<br>
deps_spl/lib/string.o :=3D \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/tiny/memset.h) \<br>
=C2=A0 include/linux/kconfig.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/booger.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tools/.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/vpl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tools/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/xpl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/vpl/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/option.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/acme.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/acme.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/acme.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/if/enabled/int.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/int/option.h) \<br>
=C2=A0 arch/riscv/include/asm/sections.h \<br>
=C2=A0 include/asm-generic/sections.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/arm64.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/reloc/loader.h) \<br>
=C2=A0 include/linux/types.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/uid16.h) \<br>
=C2=A0 include/linux/posix_types.h \<br>
=C2=A0 include/linux/stddef.h \<br>
=C2=A0 include/linux/compiler_types.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/have/arch/compiler/h.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/enable/must/check.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/optimize/inlining.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/cc/has/asm/inline.h) \<br>
=C2=A0 include/linux/compiler_attributes.h \<br>
=C2=A0 include/linux/compiler-gcc.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/retpoline.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/arch/use/builtin/bswap.h) \<br>
=C2=A0 arch/riscv/include/asm/posix_types.h \<br>
=C2=A0 arch/riscv/include/asm/types.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/arch/rv64i.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/dma/addr/t/64bit.h) \<br>
=C2=A0 include/asm-generic/int-ll64.h \<br>
=C2=A0 include/config.h \<br>
=C2=A0 include/configs/th1520_lpi4a.h \<br>
=C2=A0 include/linux/sizes.h \<br>
=C2=A0 include/linux/const.h \<br>
=C2=A0 arch/riscv/include/asm/config.h \<br>
=C2=A0 include/linux/kconfig.h \<br>
=C2=A0 include/config_fallbacks.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/pad/to.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/max/size.h) \<br>
=C2=A0 include/limits.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/64bit.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/64bit.h) \<br>
=C2=A0 include/linux/compiler.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/trace/branch/profiling.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/profile/all/branches.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/stack/validation.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/kasan.h) \<br>
=C2=A0 include/linux/ctype.h \<br>
=C2=A0 include/linux/string.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/sandbox.h) \<br>
=C2=A0 arch/riscv/include/asm/string.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/use/arch/memcpy.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/use/arch/memmove.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/use/arch/memset.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/use/arch/strlen.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/use/arch/strcmp.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/use/arch/strncmp.h) \<br>
=C2=A0 include/linux/linux_string.h \<br>
=C2=A0 include/malloc.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/sys/malloc/simple.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/valgrind.h) \<br>
<br>
spl/lib/string.o: $(deps_spl/lib/string.o)<br>
<br>
$(deps_spl/lib/string.o):<br>
<br>
new SPL:<br>
<br>
cmd_spl/lib/string.o :=3D /var/home/zim/Toolchains/riscv64-glibc-ubuntu-24.=
04-gcc-2026.10.29-nightly/bin/riscv64-<br>
unknown-linux-gnu-gcc -Wp,-MMD,spl/lib/.string.o.d -nostdinc -isystem /var/=
home/zim/Toolchains/riscv64-glibc-<br>
ubuntu-24.04-gcc-2026.10.29-nightly/bin/../lib/gcc/riscv64-unknown-linux-gn=
u/16.1.0/include -Ispl/include -<br>
Iinclude=C2=A0 =C2=A0 -I./arch/riscv/include -include ./include/linux/kconf=
ig.h -I./dts/upstream/include=C2=A0 -D__KERNEL__ -<br>
D__UBOOT__ -DCONFIG_XPL_BUILD -DCONFIG_SPL_BUILD -Wall -Werror=3Dstrict-pro=
totypes -Wno-trigraphs -fno-strict-<br>
aliasing -fno-common -fshort-wchar -fno-PIE -Werror=3Dimplicit-function-dec=
laration -Werror=3Dimplicit-int -Wno-<br>
format-security -std=3Dgnu11 -ffreestanding -fno-builtin -fno-delete-null-p=
ointer-checks -Wno-frame-address -Wno-<br>
format-truncation -Wno-format-overflow -Wno-int-in-bool-context -Wno-addres=
s-of-packed-member -Os -fno-stack-<br>
protector -fno-delete-null-pointer-checks -Wno-zero-length-bounds -Wno-arra=
y-bounds -Wno-stringop-overflow -<br>
Wno-maybe-uninitialized -fmacro-prefix-map=3D./=3D -gdwarf-4 -fstack-usage =
-Wno-format-nonliteral -Wno-address-of-<br>
packed-member -Wno-unused-but-set-variable -Wno-unused-but-set-variable -We=
rror=3Ddate-time -Wno-packed-not-<br>
aligned -Wno-pointer-sign -Wno-stringop-truncation -fno-strict-overflow -ff=
unction-sections -fdata-sections -<br>
fno-stack-protector -ffixed-x3 -fpic -fno-common -ffunction-sections -fdata=
-sections -pipe -<br>
march=3Drv64imafdc_zicsr_zifencei -mabi=3Dlp64d -mcmodel=3Dmedlow=C2=A0 =C2=
=A0 -DKBUILD_MODFILE=3D&#39;&quot;spl/lib/string&quot;&#39; -<br>
DKBUILD_BASENAME=3D&#39;&quot;string&quot;&#39; -DKBUILD_MODNAME=3D&#39;&qu=
ot;string&quot;&#39; -D__KBUILD_MODNAME=3Dkmod_string -c -o spl/lib/string.=
o<br>
lib/string.c=C2=A0 <br>
<br>
source_spl/lib/string.o :=3D lib/string.c<br>
<br>
deps_spl/lib/string.o :=3D \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/tiny/memset.h) \<br>
=C2=A0 include/linux/kconfig.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/booger.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tools/.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/vpl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tools/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/xpl/build.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/vpl/foo.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/option.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/acme.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/acme.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/tpl/acme.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/if/enabled/int.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/int/option.h) \<br>
=C2=A0 arch/riscv/include/asm/sections.h \<br>
=C2=A0 include/asm-generic/sections.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/arm64.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/reloc/loader.h) \<br>
=C2=A0 include/linux/types.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/uid16.h) \<br>
=C2=A0 include/linux/posix_types.h \<br>
=C2=A0 include/linux/stddef.h \<br>
=C2=A0 include/linux/compiler_types.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/have/arch/compiler/h.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/enable/must/check.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/optimize/inlining.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/cc/has/asm/inline.h) \<br>
=C2=A0 include/linux/compiler_attributes.h \<br>
=C2=A0 include/linux/compiler-gcc.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/retpoline.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/arch/use/builtin/bswap.h) \<br>
=C2=A0 arch/riscv/include/asm/posix_types.h \<br>
=C2=A0 arch/riscv/include/asm/types.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/arch/rv64i.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/dma/addr/t/64bit.h) \<br>
=C2=A0 include/asm-generic/int-ll64.h \<br>
=C2=A0 include/config.h \<br>
=C2=A0 include/configs/th1520_lpi4a.h \<br>
=C2=A0 include/linux/sizes.h \<br>
=C2=A0 include/linux/const.h \<br>
=C2=A0 arch/riscv/include/asm/config.h \<br>
=C2=A0 include/linux/kconfig.h \<br>
=C2=A0 include/config_fallbacks.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/pad/to.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/max/size.h) \<br>
=C2=A0 include/limits.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/64bit.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/64bit.h) \<br>
=C2=A0 include/linux/compiler.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/trace/branch/profiling.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/profile/all/branches.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/stack/validation.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/kasan.h) \<br>
=C2=A0 include/linux/ctype.h \<br>
=C2=A0 include/linux/string.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/sandbox.h) \<br>
=C2=A0 arch/riscv/include/asm/string.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/use/arch/memcpy.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/use/arch/memmove.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/use/arch/memset.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/use/arch/strlen.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/use/arch/strcmp.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/use/arch/strncmp.h) \<br>
=C2=A0 include/linux/linux_string.h \<br>
=C2=A0 include/malloc.h \<br>
=C2=A0 =C2=A0 $(wildcard include/config/spl/sys/malloc/simple.h) \<br>
=C2=A0 =C2=A0 $(wildcard include/config/valgrind.h) \<br>
<br>
spl/lib/string.o: $(deps_spl/lib/string.o)<br>
<br>
$(deps_spl/lib/string.o):<br>
<br>
&gt; Because playing around with this code in godbolt I can definitely see<=
br>
&gt; the compiler eliding the NULL checks in some cases, but that also<br>
&gt; applies to the old implementation, i.e. I see an unconditional call of=
<br>
&gt; strlen(). But I assume godbolt&#39;s toolchain always sees userspace<b=
r>
&gt; &lt;string.h&gt; which has __attribute__((nonnull(1))) on strdup(), an=
d we<br>
&gt; don&#39;t. But it can also be the compiler which &quot;knows&quot; tha=
t strdup() has a<br>
&gt; non-null contract, i.e. the compiler might have a built-in prototype f=
or<br>
&gt; strdup(). Anyway, there are too many variables in play here, so I&#39;=
d like<br>
&gt; to narrow it down a bit to your exact setup.<br>
&gt; <br>
&gt; Rasmus<br>
<br>
[1] <a href=3D"https://github.com/riscv-collab/riscv-gnu-toolchain" rel=3D"=
noreferrer" target=3D"_blank">https://github.com/riscv-collab/riscv-gnu-too=
lchain</a><br>
[2] <a href=3D"https://git.u-boot-project.org/u-boot/u-boot/-/blob/main/doc=
/board/thead/lpi4a.rst" rel=3D"noreferrer" target=3D"_blank">https://git.u-=
boot-project.org/u-boot/u-boot/-/blob/main/doc/board/thead/lpi4a.rst</a><br=
>
<br>
Cheers<br>
<br>
Marcel<br>
</blockquote></div>

--00000000000016f7f5066265016a--
