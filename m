Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36065606A31F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FkCx0tS0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EauvZ2Nq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0F2D64074D;
	Mon,  7 Dec 2026 13:15:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bC3ilOedFNpP; Mon,  7 Dec 2026 13:15:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E20EA406E4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649321;
	b=kmiwhnxbJutR3AyihtC9SB77gGBOYqpQ63RF5fU/rXr6PSA0OIi/7/xc5k05sdDdKIwC
	 S+0jmK8ahYdEPtMcecRbjcZSy7/cII6JMXo21ohdxoasbl5tBy2QVB23KBrM617TGckvj
	 sYpRWH1SeIRRx1KQetA75p6gr5DWmNVoHnAFy0Wx7Q9jJ2WxzFEZJU10rmHdx2ke56h+U
	 6rGUFBpNRPZtAxjIzqFc6RxkO17qq3huuBRXDrOCeUoFAW+N7ex7r4YWlAict1XH3U2LD
	 BlkujM//yG1ZxK0V01EPP63hbrBzFGNT6iAlHfS9ZvriLY9Q7vnJnKHNCpn4mEKEb4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649321;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4JDTC9yEO54vOroip/GgbIOq21vxJZcMrWkQfyhM9WU=;
	b=JxYsYvRVREbZJVWu1guMTdRhixtvrJkbOT8zLDT7Xrf+y17Cqe9moIZGZI7u8h2iTbDI
	 hHt+GI+XpGkz7K1iuzukl/v4yG2xIavRMTvdjJIFQlMUjjFUYyRbg0A31SZuITOfLpfZE
	 a5PXPpdc4siaSKwJ3MKPNlNukOKSPbrIwHAu8gQZ3S3ETilBXhA58PNtRUYltZpTSlhea
	 RXyHnM5DoMlFQ8msCehBEdCH1gbqBYUjwhZ7fBpCv0svGL1nU9+QeopIPlr2BKzmrKpsA
	 eTWHMHQwVyt56/0j5UECaY/syx2GC4xwDjN5sXlg3MzG7rNGIfQGg1YneGvNirCRz8A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649321;
	bh=4JDTC9yEO54vOroip/GgbIOq21vxJZcMrWkQfyhM9WU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FkCx0tS0BMaxVqjyxTc4zbbf/9H0Fvx5+iu06ndPeMVZqSLXyLJHI91yZaCBMH+se
	 kbvKL8aIsymj+tNT+TZvBfgk9FK+psusiOu8GdjlP0rtvpXd7adSljsjCHRY8efduy
	 VWnAuP0Ak8gNeR81q1hQ92Qyi2//TGbGITfHyVpkDtjRqc8JcXwi/9azOtCMTzE71c
	 ARsf+6TTs5KMZI9kpBIqd1LRwczjLbfrIpxAeG8KGGRz2BuaXvqGlPOG92lWVQK5tn
	 cHGzfwldlVucjEGiBgnQnu9GT67rAEbRivKBvocAQhV83LulE3w3vujADmOgjgjsHW
	 yyQzZjmLaVF3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E20EA406E4;
	Mon,  7 Dec 2026 13:15:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BB5631C6
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 04:19:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AD38960618
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 04:19:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Dsr5WPoSqai for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 04:19:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5FAF860602
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=dilipchowdary21@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=EauvZ2Nq
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5FAF860602
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 04:19:27 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c5552e47aaaso85937266b.0
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 20:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796617166; x=1797221966;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4JDTC9yEO54vOroip/GgbIOq21vxJZcMrWkQfyhM9WU=;
 b=EauvZ2NqP40TCkGo9Rt64z8daf3cRQVE9rYULjw7NgE/3VdYw10UQzFcVv4rOzdu7Q
 GI1282Z/gFACIDZcVqeFyFR4nE4UulE47n1oCR5Yn3grVDIuCoxonU4t0n4RC6VLfh51
 sOLr10ikE5CQOox8EGizPZ2g/Pnd3ODfdc6cW7cdKBB6YDEhHJqxPtz9e+iYPwPXEh0g
 zMb5iCg8QB1ZMYazYe+ctJHb9/ElFI/ljF4TvOiyBUN33p0L2Eek9EZlp9gjmxGXON+S
 DBj+UVfUoU34UsFjqKTKm2sC40J2OgYU9ESI9ISUemP2C650LZOvLgP1xbxxdDhJztlO
 AqNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796617166; x=1797221966;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4JDTC9yEO54vOroip/GgbIOq21vxJZcMrWkQfyhM9WU=;
 b=ZtkGHt/pmg+hortzq9g4EICjGGbKMJmW37JMljAwA1StHs7d0QVjEP9kHz9FEXTLre
 hhLkkJFgpggGx9Yr7wDvs+rv0w5HznJllbKeZIO9ZD4jA8roJvbJvH+G+pZUGuY9Ec6p
 QfNj+VZnsLYTpzScNg897fRw1u+CWfmbewmyn3vHGqHi/Hn8r5NYD23tbG/GWQFxqG+f
 E75C9GzkwERJ5E9RlKf+ROv3SvYoDChn2uzO9TjJzd5NTKtcgR9i6r75PFoar+a6rwBp
 +WX55DydKoPV0EnzOHJLK9J/VCVX/+zNiblN/mZZt/uUnaNnhPG/1pX6w5OtHJi63/bQ
 wIPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEaOUqGg8HaW6OFME1zy79bd+s7IpRIoQJIYHWEfNlWCxp+2ug9Ny/gNFBfIbx6PE7DScy+Or0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHcw7UTS6ApUTqhHWSkDhBUrzFrLlUx8AkA1AMW1jzGzjmSgMwb
 hDCAtZri05BnZyRv203T4HXu6azD9nQ84DCpX2r2DxYfHN3Yt3Cen9ujbyIIc6Fjcw2Ky07y+tE
 3Woli8B+5/b78X+Mud0sDr+9P3dWIQN0=
X-Gm-Gg: AZFdTZdMff4T8KXqnkO/+x4lSY0vAIYaoS5fcglMyV+AegvZ85VgX/aLK6uoNze+iuS
 t9iGKvrWPvCJEYZDVLIk0ibhvmMWeWM+q5YkKeK4Pj2YtqUFm+0tdUD6c7uyBsWNly14wtlxttf
 MFvHskIirQQeIP9IjbYjXWiRGMcjW9Uo1EzGnDomfkZMvYq0stWtHliM7zQSxOmCEAevfPgqv+M
 5rCpNzpRYowAPZDJ3MFHHYT7+QiT8G8MMabxeLIktGSzRdYebcLEzmGSITomYdZMHEhbtaqT9S0
 00hLK4Wvt+VAUXqXNuKfjPgOKEyxWeS9x05ZvCzS21kxrx0fyXa22TUMT0b5cvj3fxaMsYeLRHg
 DJjn/dA/lZ6XmPYpSZmRfInRLroRFcjCcJmCWlmM+lAm4efHwLXEuD6AMLXqSeGjSjuFZlSt25t
 /BejfPIWIvmrKW4SXFV68o1XQ=
X-Received: by 2002:a17:907:1905:b0:c41:e0c0:e6b7 with SMTP id
 a640c23a62f3a-c52621cad02mr542811066b.12.1796617165792; Sun, 06 Dec 2026
 20:19:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116215757.18682-1-dilipchowdary21@gmail.com>
 <59ed1c1b-8fa0-40f2-8141-acbbbe760adf@bootlin.com>
In-Reply-To: <59ed1c1b-8fa0-40f2-8141-acbbbe760adf@bootlin.com>
From: Dilip <dilipchowdary21@gmail.com>
Date: Sun, 6 Dec 2026 22:19:13 -0600
X-Gm-Features: Aa3M54o3kaDkjoaZ4UMwQ2Qx9ZmDfXTZU_bS5guwanD43Gfw7LMQIxdyqolgzVU
Message-ID: <CAPmzV5=L5vdK45u=0aBFXh5RxXbw7niM9pkTMoXM+W6u6D4tDw@mail.gmail.com>
Subject: Re: [PATCH v2] fs/squashfs: fix out-of-bounds free() in symlink path
 resolution
To: Richard GENOUD <richard.genoud@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org, 
 Joao Marcos Costa <joaomarcos.costa@bootlin.com>
Content-Type: multipart/alternative; boundary="000000000000f6e88d0662038741"
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000f6e88d0662038741
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Richard,

Thanks for pointing this out. You're right that /s-> ../x  should remain
valid.

I'll revise the boundary check in v3 to preserve this behavior while
rejecting /s-> ../x../x. I'll also verify the memory cleanup and run
regression tests before submitting v3.

Thanks,
Dilip

On Tue, Nov 17, 2026 at 9:09=E2=80=AFAM Richard GENOUD <richard.genoud@boot=
lin.com>
wrote:

> Le 16/11/2026 =C3=A0 22:57, Dilip Mallavarapu a =C3=A9crit :
> > sqfs_clean_base_path() computes the first index to free as
> > count - updir - 1, where updir is the number of ".." components in an
> > attacker-controlled symlink target and count is the base path depth.
> > When a symlink escapes above its depth (updir >=3D count) the index is
> > negative and free(base[i]) is called on pointer-sized values read from
> > heap memory before the base_tokens[] array (CWE-590). The caller's
> > "if (bc < 0)" guard runs only after the frees.
> >
> > Reject the escaping path and free only entries we own.
> >
> > Reachable from sqfs_search_dir() when resolving a path through a symlin=
k
> > on a crafted squashfs image (e.g. sqfsls host 0 /s/x with /s -> ../x).
> >
> While the driver has a real bug that should be fixed, forbidding
> /s -> ../x is not right IHMO
> We should forbid /s -> ../../x
> But at the root level, /s -> ../x is ok and is the same as /s -> x
>
>
> > Signed-off-by: Dilip Mallavarapu <dilipchowdary21@gmail.com>
> > ---
> >
> > Changes in v2:
> > - Drop the inline explanatory comment (Qu Wenruo, Tom Rini)
> >   fs/squashfs/sqfs.c | 12 +++++++++---
> >   1 file changed, 9 insertions(+), 3 deletions(-)
> >
> > diff --git a/fs/squashfs/sqfs.c b/fs/squashfs/sqfs.c
> > index 2092e3c1c71..caa8baecfeb 100644
> > --- a/fs/squashfs/sqfs.c
> > +++ b/fs/squashfs/sqfs.c
> > @@ -391,12 +391,18 @@ free_strc:
> >    */
> >   static int sqfs_clean_base_path(char **base, int count, int updir)
> >   {
> > -     int i;
> > +     int i, start =3D count - updir - 1;
> >
> > -     for (i =3D count - updir - 1; i < count; i++)
> > +     if (start < 0) {
> > +             for (i =3D 0; i < count; i++)
> > +                     free(base[i]);
> > +             return -1;
> > +     }
> > +
> > +     for (i =3D start; i < count; i++)
> >               free(base[i]);
> >
> > -     return count - updir - 1;
> > +     return start;
> >   }
> >
> >   /*
>
> Thanks!
>
> Regards,
> Richard
>

--000000000000f6e88d0662038741
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p>Hi Richard,</p><p>Thanks for pointing this out. You&#39=
;re right that <code dir=3D"ltr">/s-&gt; ../x=C2=A0</code>=C2=A0should rema=
in valid.</p><p>I&#39;ll revise the boundary check in v3 to preserve this b=
ehavior while rejecting /s-&gt; ../x../x. I&#39;ll also verify the memory c=
leanup and run regression tests before submitting v3.</p><p>Thanks,<br>Dili=
p</p></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D=
"ltr" class=3D"gmail_attr">On Tue, Nov 17, 2026 at 9:09=E2=80=AFAM Richard =
GENOUD &lt;<a href=3D"mailto:richard.genoud@bootlin.com">richard.genoud@boo=
tlin.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-le=
ft:1ex">Le 16/11/2026 =C3=A0 22:57, Dilip Mallavarapu a =C3=A9crit=C2=A0:<b=
r>
&gt; sqfs_clean_base_path() computes the first index to free as<br>
&gt; count - updir - 1, where updir is the number of &quot;..&quot; compone=
nts in an<br>
&gt; attacker-controlled symlink target and count is the base path depth.<b=
r>
&gt; When a symlink escapes above its depth (updir &gt;=3D count) the index=
 is<br>
&gt; negative and free(base[i]) is called on pointer-sized values read from=
<br>
&gt; heap memory before the base_tokens[] array (CWE-590). The caller&#39;s=
<br>
&gt; &quot;if (bc &lt; 0)&quot; guard runs only after the frees.<br>
&gt; <br>
&gt; Reject the escaping path and free only entries we own.<br>
&gt; <br>
&gt; Reachable from sqfs_search_dir() when resolving a path through a symli=
nk<br>
&gt; on a crafted squashfs image (e.g. sqfsls host 0 /s/x with /s -&gt; ../=
x).<br>
&gt; <br>
While the driver has a real bug that should be fixed, forbidding<br>
/s -&gt; ../x is not right IHMO<br>
We should forbid /s -&gt; ../../x<br>
But at the root level, /s -&gt; ../x is ok and is the same as /s -&gt; x<br=
>
<br>
<br>
&gt; Signed-off-by: Dilip Mallavarapu &lt;<a href=3D"mailto:dilipchowdary21=
@gmail.com" target=3D"_blank">dilipchowdary21@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt; <br>
&gt; Changes in v2:<br>
&gt; - Drop the inline explanatory comment (Qu Wenruo, Tom Rini)<br>
&gt;=C2=A0 =C2=A0fs/squashfs/sqfs.c | 12 +++++++++---<br>
&gt;=C2=A0 =C2=A01 file changed, 9 insertions(+), 3 deletions(-)<br>
&gt; <br>
&gt; diff --git a/fs/squashfs/sqfs.c b/fs/squashfs/sqfs.c<br>
&gt; index 2092e3c1c71..caa8baecfeb 100644<br>
&gt; --- a/fs/squashfs/sqfs.c<br>
&gt; +++ b/fs/squashfs/sqfs.c<br>
&gt; @@ -391,12 +391,18 @@ free_strc:<br>
&gt;=C2=A0 =C2=A0 */<br>
&gt;=C2=A0 =C2=A0static int sqfs_clean_base_path(char **base, int count, in=
t updir)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0int i;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0int i, start =3D count - updir - 1;<br>
&gt;=C2=A0 =C2=A0<br>
&gt; -=C2=A0 =C2=A0 =C2=A0for (i =3D count - updir - 1; i &lt; count; i++)<=
br>
&gt; +=C2=A0 =C2=A0 =C2=A0if (start &lt; 0) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; =
count; i++)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0free(base[i]);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -1;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0for (i =3D start; i &lt; count; i++)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0free(base[i]);<b=
r>
&gt;=C2=A0 =C2=A0<br>
&gt; -=C2=A0 =C2=A0 =C2=A0return count - updir - 1;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0return start;<br>
&gt;=C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0/*<br>
<br>
Thanks!<br>
<br>
Regards,<br>
Richard<br>
</blockquote></div>

--000000000000f6e88d0662038741--
