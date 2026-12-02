Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD426606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 21:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FPShpDRg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odAiJplH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 254D781F2C;
	Wed,  2 Dec 2026 21:43:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ky2uGl5F45Dc; Wed,  2 Dec 2026 21:43:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2149F80AEA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796247791;
	b=L9AFw2Zalf6Y8RNrCam2vMlTdG7GDI+mK5hAmAgIzwR5cHFmsZ6vcpyeDLK6ZY/fAH+3
	 +L5c31jnJ+EA901xMhLS3plyT/Ah3cncUkP6z+Ii1JNn4A4aX4WQ6fnd2lEIDvuGywe3U
	 GLtS4xjDrqPtMnx0XBZ0eMkm+uIKUeqNh6jDhizbxE7Ufs9wOtzQ+ZAPkDg4jO5/rvBHz
	 zA8JIjPzLV0ewyiSxoy4qSWI2190vUYLPH/M3TGGG04or/SKlu3NHiLdooH9qx2Nykyy7
	 Z4cxVEIYQ2ZTRKmrjyd8yfYvu9XB7kzgrOUDprCiRHf79DMUmRjGCqh/UiKWBpK/BuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796247791;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rThM0nDCaEiB/cMDIFvDGVH8AO4wRISdIEbt0uejqjM=;
	b=qyJ1EqLSkV1sSXJoANmUfg3YIHBO+xoum29j0zxCFqlUVFTaKY4NVMYYDliTTQQZppJN
	 Ic7BpkVNZcQiKoFTKH+6XS40H3HkISKqcLgGkDyXaWYJKcidLXf+8gDb6xleFnWn38eka
	 3IzRLt4avnxFc3MiKOlxbGksy/TRYdwgaWuhTOdO3PeQP0VyuQK5FCgC5grJ6cSv5yiQB
	 KAJfISAsjYxbP+bd8yIFPNHRwKR4Z47AdyLZQGpP3zwEW6S1D1RxuR72kA6n++ymZGX9F
	 tGQVyeP22LpMuCsPibhEwuvCz1riGf/RPcy4wsg/LQKUmH6GBl2IodAqEFel6YkKqXw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796247791;
	bh=rThM0nDCaEiB/cMDIFvDGVH8AO4wRISdIEbt0uejqjM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FPShpDRgjXjQhuuAX1D0EX8I86TKaxiW7V9gi0nTJO1I2ziWy3qJX1thPihqhMdRr
	 03o6liTiK/Y0c0Q2SjWx7K4rgQ3Dvm9heSkKYJtJjyOstcc4uX0WUitwSN8+0zCQTH
	 6RP3ulfoylQ+8m6nL68fYfiM2Y0Pc1orjrER2s+m5ZqODVdvFDi3UBh3vKexDDFtBF
	 1M15mhHqeUAkJPjw2ts+NRutWXFq1mLvDJHKOSKno+bYKzga25Jgk/gIzhH/qiUJj+
	 VMdtxICNgXmNbgEjk9hventI4sGQLMoUbo7hUX2jlJRQD/V9nVvZ0btsp/P0kQ167S
	 q01+QJoSaflZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2149F80AEA;
	Wed,  2 Dec 2026 21:43:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CE256109
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 20:45:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B3FEA403F1
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 20:45:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r0kRhO00XfGN for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 20:45:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6E696400FD
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::629; helo=mail-ej1-x629.google.com;
 envelope-from=linmag7@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=odAiJplH
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6E696400FD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 20:45:45 +0000 (UTC)
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c50ac25cdd4so1678167466b.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 12:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796244344; x=1796849144;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rThM0nDCaEiB/cMDIFvDGVH8AO4wRISdIEbt0uejqjM=;
 b=odAiJplHntW7RThsXLYwRdLHdaIsKXS4jIvxHoEQX33BjWjxja8P/Hrx5I4sTwUWEg
 Lh1nqpJUt28Owtgm/2KtLOlZGe77wtgliN7oL28JXXFtSLK2366XplIAS6BDxIX1skUs
 /bnp8WF6gO1kHkvgXrtgzov2BHHEkHxgC5Md71Lz6okXuHnMKka/xMQ0NmEvv6SjMTqP
 8SZTZbU/T6ASHvTssSvTwUshQr9CKa/0442zpav0ZQtu6s3Czf9t/kB+YAOXDElLbvoT
 RAOl1bB3E4kqDc7+x6zjLF8cj5Yr+nggYbDJJKLuTQfY2wHb8AOuBJFWvEwG0U7IL+U5
 d67w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244344; x=1796849144;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rThM0nDCaEiB/cMDIFvDGVH8AO4wRISdIEbt0uejqjM=;
 b=pbrNzIJ5AEKiHCYp99MsjNFLkENUZAWE3yKDzKIKY05iXBt29QdA5tBkOI283wt9Um
 VPXTxTrW7u6KL+n3jkADzs/GKmpCiom9ApLzl81YWtqU9r/YIPbt2U0AGL2XLApyoJrl
 7NsqdpqZnOf8NiV29bbIJD3YzcdKeJEB2uSRlO2MOc9xLeLIeW3Z8yAQz7oPGlA0uPCq
 AnSNJNS7ITgw1Bxlni//BFRDzfJ0t8WQ78kg+kl5YXgvIKYjNifz+KQsirx3fnhCeYlC
 gfjtXo/XhjzmQ38bX+JCA9oVUS7pa/srW8CDTkYvo5aRc1Yi5wTMzF20E8+gHw8VJ6Pe
 AEFw==
X-Forwarded-Encrypted: i=1;
 AL+hErEYEaOs6Onony3ioCOe5dEiZdeJc3F0QAbYgUfynzEEhCGTe8irF1Pd1Ci59zoLgWnz0AKduWc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9vh70fRdpIk93Bvd98+M6luyRWwQOqkvbFhsCq6buYhIciXp36
 8MNDyctdyZJH7pCq+UYz7ke/CofZiblfV4G8RncynhmVc+UiDiLEgyvlKoIxTRVlgmyPIUBESV9
 RCh3rGiT9GjR+rvtHSSSlm5kwlOUUDFc=
X-Gm-Gg: AZFdTZepOqVyAt/RHEYBpH7G66Qr84FEWBWhyr0YnZpDGoccs/9e/XmXXwMqmKZwXk1
 ++XOIZXaMdhxygpGLGURfXrgjYEO/d67iRTP0CighvAiZtLc/mqaJhzgUCvAdgU8QJAe+V+VTd1
 NCa6/ghKdZwqVazNjJXpEQrjgdZLnsBFZ9rfCrOsqkQjpJMxB9k8eNCJzIw9ipPHzssQsPjPpxB
 GAMXC3p2FTPqO0HDWb0tejlH4+YTvjGDnFfHlP6EYjvqaT4a1OSFpfEWT7z0aaIXHoCmMJ6rUZq
 NRaVCAWf6dFaiSx+sy/ymV6iFgA9ct9tEt6Cb5z0NmAVovMLu40/OKe+N4NlYxZLoQuh5U7sp8z
 yj0e7n3jeRwZR/Tv+bOpdHB3HmIwkS7fYBnM+MWVSf0NqhbFA64b3uSzFTVrm50OEjD07JNYK0r
 LsiGkLLW01CZVxq3rYGgSuLHg=
X-Received: by 2002:a17:907:60c8:b0:c51:de44:dcdf with SMTP id
 a640c23a62f3a-c51de44dddemr1600214766b.43.1796244343916; Wed, 02 Dec 2026
 12:45:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CA+=Fv5SOATeqdsfPoOSYBKByRNMoNFbTURSsMaKUTv_tHRhvbg@mail.gmail.com>
 <CALeDE9M_C=DqXOmQ92XY6HTxNP3bfEENgBUPu5f3G6uL7BBX5Q@mail.gmail.com>
 <CA+=Fv5R+CLEhK__MPHGVM=TEMTZJu06Kx6Apx_a0SpkuFPAsPA@mail.gmail.com>
 <20261202152111.GY3176972@bill-the-cat>
In-Reply-To: <20261202152111.GY3176972@bill-the-cat>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Wed, 2 Dec 2026 21:45:32 +0100
X-Gm-Features: Aa3M54qfAdVvdZfzvaSmYvdta1XSd6nUA7eJ6Pxhr7o82ZeGYHyjIhGNuIrrqtU
Message-ID: <CA+=Fv5TC20ewLY_xiNAjUo_Cr8q=r+S9Tx_4F0iEGmcB15yh1A@mail.gmail.com>
Subject: Re: Restoring SPARC32 support in U-Boot
To: Tom Rini <trini@konsulko.com>
Cc: Peter Robinson <pbrobinson@gmail.com>, u-boot@lists.u-boot-project.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 02 Dec 2026 21:43:09 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

On Wed, Dec 2, 2026 at 4:21=E2=80=AFPM Tom Rini <trini@konsulko.com> wrote:
>
> On Wed, Dec 02, 2026 at 03:46:48PM +0100, Magnus Lindholm wrote:
> > Hi Peter
> >
> > On Wed, Dec 2, 2026 at 3:11=E2=80=AFPM Peter Robinson <pbrobinson@gmail=
.com> wrote:
> > >
> > > Hi Magnus.
> > >
> > >> I came across your 2017 patch removing SPARC support after the port =
lost
> > >> its maintainer. I've been working on SPARC32 Linux and have a
> > >> GR-LEON4-ITX here for testing. Would you be open to bringing SPARC32
> > >> back to U-Boot, starting with LEON? I'd be happy to help maintain th=
e
> > >> port and test changes on the board.
> > >
> > >
> > > If there's a person that's prepared to be an active maintainer. The o=
ne concern I would have is around upstream Linux support, what is the state=
 in Linux, is there plans to remove sparc32 [1] at all?
> > >
> >
> > I'm prepared to take an active role as a maintainer. A while back
> > there were some discussions
> > on removing legacy sun sparc32 from the kernel (not LEON). Sun4m/d
> > support remains and in
> > fact there are patches in Andreas Larsson for-next branch that fixes
> > several sparc32 related
> > issues and even lets legacy sun boxes run modern kernels again.
> >
> > https://git.kernel.org/pub/scm/linux/kernel/git/alarsson/linux-sparc.gi=
t/log/?h=3Dfor-next
> >
> > >>
> > >> I've put together a four-patch RFC against v2026.10. It gets a seria=
l
> > >> prompt in RAM with a polled GRLIB UART and timer. I've tested it in =
QEMU
> > >> on leon3_generic so reviewers can try it without the hardware.
> > >
> > >
> > > You would want to be testing against either the main/HEAD (2027.01-rc=
X) or the next branch for a new architecture, at this point the earliest we=
 could expect it to land would be for the 2027.04 release.
> > >
> >
> > Thanks, rebase the patch series on the u-boot's next branch. There is n=
o
> > hurry so 2027.04 works fine for me.
>
> This is all good to hear, thanks. Since you're not currently an active
> member of the U-Boot community, an unfortunate thing I need to bring up
> in this day and age is that we aren't overly LLM-friendly. And it is a
> problem we get of people showing up with useful-sounding features and
> patch sets but that aren't in something anyone is really using. I am
> quite fine with a human hobbyist (or someone dealing with CRA type
> fallout on legacy systsems!) wanting to bring this back. But I'm not
> fine with LLM brought the old code up to (probably) modern standards,
> can it come back in? type code.
>
> --
> Tom

Thanks for the feedback. My sparc32 work is still experimental. I'll keep
grinding some more before it's "upstream ready". Anyway I'll follow the
u-boot work more closely in the meantime. u-boot works really well
and is a nice tool for booting Linux on the LEON board. Not that there
are that many of those around but still, a working and flexible bootloader
comes in handy when doing linux work on sparc32. To me this is good
news, bringing sparc32 support back into u-boot is, as I understand it,
at least not out of the question. The onboard u-boot loader that comes
with the LEON board is dated 2009.

In the meantime I'll follow the list and keep testing here. Thanks for
taking the time to reply.

Thanks,
Magnus
