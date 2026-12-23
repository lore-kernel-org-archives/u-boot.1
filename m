Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7DD606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 09:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QLh0j+OH;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Y3g4pGmC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F0E8D60AAA;
	Wed, 23 Dec 2026 09:35:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0-aOkH3pKMfP; Wed, 23 Dec 2026 09:35:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1C300606FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798018534;
	b=bNrcX2iJP7bqpZ7yB4/i8UgqiCzpNn/lYAnQlExWgh1fQkiZSTXAl1KAf3cJtO7Tt/7q
	 2j3ajHt9QP1zQB4xDYZKLJrYwGQkbhhbsryaY/GbqTjMTlhUE6wFd7JWeyK55yEavEaar
	 w1IEC7RxfLN0z00yqThat4PBD1JyuM+FeTIFuOKbG1bJF3j7SnURKIzHyhDIoEokGAT/r
	 VibJGXOZZ2MzYuGviSIefD+EBZSjQfWPKsm82UkjpA35dKZqsI45Ebc9+yE7Fdqab5Q9o
	 JdO0UB85bZeZx3QMagIksPlC9okAnwGj7rF4PEL7tB6PaCEoycphQYvnvj86Qv+YAfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798018534;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CYmXhZpHF1KmsABXKssWL91RxzXzWvz4V+WyN7pqftw=;
	b=sKNLhEPWOr5221bAAaiTPEK6lq9cCtNvGRrD3rNgjv4z65ZDR1iijfKuOVASSqKn2w/G
	 KGezGoRdXcHH2SkhRT/6yu1oEAeD52E5XGw2Ge6sdUWmIk7AECSmi+D3ypHRZ90Cr2rLh
	 7j5WWQDo6q2aAfkCPSjeb+GgvRoW88OWuuuEWN+aBYtCN7YSAo/TLfdaoCMf6knpzy1wU
	 /9Rn/IJxD7ua1ZbiBvLMSQra/lU1kMzDgBnyjsii41veg8RdRNE7P3l7w7gLRJrK6DW/8
	 KB3CLcwelFKKlKjFNP0BojoYi4oFIqrFo9NaYsGT4fuk+I/yMh3JPPZV9VpV5NPzQHg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798018534;
	bh=CYmXhZpHF1KmsABXKssWL91RxzXzWvz4V+WyN7pqftw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QLh0j+OHKGU/22zaOEcfHoBJZZp4gt3+Frc1g9QL3xgmXHDG7kF6Ros9inEo4Zxfl
	 Q1iuKBkFvzjc23yu7WIG7m1lOb5z6HHnYm7SbzPTZddhXa679rTkHRwjEESHPm+MLf
	 4sLvUlTlqVenGDsLkpcVn03ZPw7ZqucMUnXrYVpQTYtbjyukJsRNZgS+cUCu/24pAF
	 0kGog6ke++PqhiI7tKuiHu+hcPgMWmCdxF7fIH5Mo16WtN/YjXDcFOYgGNqGqeal8Y
	 NWySPhh9Wqebd34N2WnZXfuTnl9gzxVF2SyWJ64g0peZ7mmtl7J9VUsMT9vlFw+eYX
	 6TSLwPkiR/UrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1C300606FD;
	Wed, 23 Dec 2026 09:35:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A46ED22D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 09:35:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8CEE140AFE
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 09:35:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D1k4J5NF7vcN for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 09:35:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5F58740A8C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=Y3g4pGmC
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5F58740A8C
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 09:35:30 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c526cd606f0so236519166b.3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 01:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798018529; x=1798623329;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CYmXhZpHF1KmsABXKssWL91RxzXzWvz4V+WyN7pqftw=;
 b=Y3g4pGmCYMozxyMUf+jlff0kdAULlYcXUcyBursNw8v2Kue6RK2Ztq0dpPImj6u1bj
 ZQ+AFft4OVsscB5KtpTLaDUhD5DsPXI3Wu5wZQ1HZLaOBfS9P4ICdFLWvelAHlZwdJc3
 Y2J0U+v2x4MFW7/sCB46WZgSiTWm8H+Zd6kLtE3zLJafsvK+2GfYOEE1sYmAOSaF2lIl
 0/SfinKle8jFfOWfCI2SpF6Uqn3EBR7gUsT0wlhvYUjDIqhGnrkbVSQLdebCGqhttehs
 WhvWuKtRVZBDK8VA1mC7jSlsuHZYlttMoWWPwhWF1cSRA9nu11KFwLT4rrkKgD+E8Vik
 j7DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018529; x=1798623329;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CYmXhZpHF1KmsABXKssWL91RxzXzWvz4V+WyN7pqftw=;
 b=FFZ3NMAAOaFOiMTo37qgqlW/u+5aTsJ72pVtOj3bpBIOKh00Ui9L47S7DT4tl9FpKh
 b96rLpp1Xnh/9dyoc2wwR8nsv9e2Vyc1SyhV+AQpNpuptVYZiyQUOEGxJ0ADHT1edfmL
 YnrDf0gIZuVp1KOGGg/tNjrfqtv/ZkG2YdAVAczxA5oYi6MBy/8unA3/ivk+OMbUfn5N
 ND+jsgLGSNHkAyzY/OTP+Zt3U5K04W4PAClqpcptIfp2V0sWpN/MOEoVEv4qhOJQafon
 +3lT+jMN1qvRlND31kTXB0HTcOE+CVJ/xMIW8AJPVle1a44M4EhIwjhoyrpxc5pJraaT
 159A==
X-Forwarded-Encrypted: i=1;
 AL+hErHLwYrECGKd8J93gp6qFtfxPFAFFjcWqCUSXtCg/T97+/5ovqVfG4pUDuUTkJq2ef/AR9UdSKg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFw0QG8lBz240/1TWKNCAsQH2XXZaUkd69h5wgF+V0lavUwepka
 AJNKePeYfAhHpQI39eJLAF793FQ6QfuV5MpgeU7O2uaERv3gmCTP7WBga+KtbTi6I3RhYAl866P
 lTSoWENRYhrx5o9Xg1xZj+ePfNJFGYfu8pHWCIMVM1o5K1D3hA/9sFn4=
X-Gm-Gg: AZFdTZetTwFIvgjWsVsGGjZR4vZJvo4f5FMvvK3I5Gm+ebKosOBezhj59iMcVZCzygK
 ey6Z7OmjUzQaaX1sKXy5q0MebcRBbeey9Kqj6Ouf/AL+2IGCXrcYLLncIlK2yqKA0GBEkgKGMFg
 Gql5B0LVCIzH95VVRcf59JppRv90G0MjXQPWQTNV2gsXqVgZ0Ja0Nwe1DZC6veRv4054aI/IpxE
 PP2T88szgDAXyfttzpTc5XxL6BysvJU76MG5Kks1yq1sHxvtk6Sx5wapDEnimlWASOh3IPtcejm
 eI17sTxKhMjkgvKuZPdbVO95w+OE/+le4IhDPrqlzrVVBHDu8Mw2UoVsUy+epfm0KS8QGtfQ6Yg
 PhEmOdV5eZ4K2HIyrvUJQJIVorr/1fueKn4a4bBaKoYar40/cAZ7D2pyBKJNxWXBH4IbifnaaJI
 aNUUztn7hoPinZaabwHioPqI1zGLh94Se6Ej+d
X-Received: by 2002:a17:907:3d05:b0:c52:75bb:c86e with SMTP id
 a640c23a62f3a-c59ea807f85mr370952966b.26.1798018529113; Wed, 23 Dec 2026
 01:35:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113-nvme-fixes-v1-0-a181c72f40e7@flipper.net>
 <20261113-nvme-fixes-v1-3-a181c72f40e7@flipper.net>
 <CAEUhbmWGwG1y6rXVopFGLmioyRyxW6_u0nWjphaKiy5G=BwjEA@mail.gmail.com>
 <26a2feb3-d49b-42e7-ab95-5bb2c26e1cc8@linaro.org>
In-Reply-To: <26a2feb3-d49b-42e7-ab95-5bb2c26e1cc8@linaro.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 23 Dec 2026 13:35:17 +0400
X-Gm-Features: Aa3M54pJfYjpV8NOb71DLGEeQzMSlV5bLo6kMXFeJV8XEVrZHW1nUOLiIYUUg6c
Message-ID: <CAKTNdwGpmfy=BvsJaN_oyzctGTOU9ScrzNezZF1Ed0+cVzXb+w@mail.gmail.com>
Subject: Re: [PATCH 3/3] nvme: Drop late completions of commands that timed out
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bin Meng <bmeng.cn@gmail.com>, u-boot@lists.u-boot-project.org, 
 Zhikang Zhang <zhikang.zhang@nxp.com>, Wenbin Song <wenbin.song@nxp.com>, 
 Tom Rini <trini@konsulko.com>, Prashant Kamble <prashant.kamble223@gmail.com>, 
 Torsten Duwe <duwe@suse.de>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 17, 2026 at 12:56=E2=80=AFPM Neil Armstrong
<neil.armstrong@linaro.org> wrote:
>
> Ha,
>
> On 11/20/26 01:52, Bin Meng wrote:
> > On Fri, Nov 13, 2026 at 8:00=E2=80=AFPM Alexey Charkov <alchark@flipper=
.net> wrote:
> >>
> >> When a command times out, nvme_submit_sync_cmd() returns without
> >> consuming its completion queue entry, so the entry posted when the
> >> command does finish is taken as the completion of the next command.
> >> That command then returns before its own data has arrived, and every
> >> later one stays a completion behind for as long as the queue lives.
> >>
> >> On a Rock 5B whose disk is slow to serve its first read, this turns a
> >> failed GPT probe of LBA 0 into a successful DOS probe, which consumes
> >> the late completion of the GPT read and leaves the disk recorded as
> >> having a single whole-disk partition of type 0xee.
> >>
> >> Check the command ID of each completion, and consume the entries of
> >> other commands instead of returning them, so a timed-out command no
> >> longer desynchronises the queue.
> >>
> >> Fixes: 982388eaa991 ("nvme: Add NVM Express driver support")
> >> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> >> ---
> >>   drivers/nvme/nvme.c | 18 ++++++++++++++++--
> >>   1 file changed, 16 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
> >> index a7950227abb8..37f5a3ce4b10 100644
> >> --- a/drivers/nvme/nvme.c
> >> +++ b/drivers/nvme/nvme.c
> >> @@ -209,8 +209,22 @@ static int nvme_submit_sync_cmd(struct nvme_queue=
 *nvmeq,
> >>
> >>          for (;;) {
> >>                  status =3D nvme_read_completion_status(nvmeq, nvmeq->=
cq_head);
> >> -               if ((status & 0x01) =3D=3D nvmeq->cq_phase)
> >> -                       break;
> >> +               if ((status & 0x01) =3D=3D nvmeq->cq_phase) {
> >> +                       u16 cid =3D readw(&nvmeq->cqes[nvmeq->cq_head]=
.command_id);
> >
> > I think this should be using le16_to_cpu()

That would bring back the double conversion of the type b12f62374e83 remove=
d.

I think I'd rather drop the extra conversion at the source instead,
because currently the `command_id` is stored as `le16` in a `u16`
variable, which makes sparse unhappy, and there is no functional
benefit anyway (the controller only echoes it back to the host with no
processing). Moreover, the current code makes BE hosts print it byte
swapped in warning messages.

On BE PPC in Qemu with simulated timeout for testing:

  nvme read: device 0 block # 256, count 1 ... nvme: cmd 0x601 timed out
  0 blocks read: ERROR
  nvme read: device 0 block # 512, count 1 ... nvme: dropping late
completion of cmd 0x106
  1 blocks read: OK

Note how the same command prints swapped in the timeout message and
correctly in the dropping late completion message.

With the extra swapping dropped:

  nvme read: device 0 block # 256, count 1 ... nvme: cmd 0x106 timed out
  0 blocks read: ERROR
  nvme read: device 0 block # 512, count 1 ... nvme: dropping late
completion of cmd 0x106
  1 blocks read: OK

> >> +                       if (cid =3D=3D le16_to_cpu(cmd->common.command=
_id))
> >
> > Just cid =3D=3D cmd->common.command_id, because cmd->common.command_id =
is
> > already host endian by nvme_get_cmd_id()

Not really. nvme_get_cmd_id() does `return cpu_to_le16(cmdid++);`, and
the function return type is __le16 currently.

I'll drop the double conversion in v2 and just make command_id
host-order everywhere, as on Linux.

> Please fix patch 3 with Bin's comments,

Will send a v2 shortly. Thanks for merging the other two patches!

Best regards,
Alexey
