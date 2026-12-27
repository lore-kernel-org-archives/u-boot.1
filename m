Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F6E606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 12:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=m3RWSR28;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hsFWr/pP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1733A80A47;
	Sun, 27 Dec 2026 12:17:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WZXibSdogirh; Sun, 27 Dec 2026 12:17:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 422B3809E7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798373855;
	b=TyTiGmBeQRtyUbd+pEPkgqU3+WZwmLQ3QdyqH/kLgwmMEg5QEqx0J8r3zCGlDzet2Rq1
	 QABgOCuNMj4btYeaqnlN+VAaUTNbOyGpfAPj4ByDcwBHGPRUUmU2H/TuCNue8bE/9toty
	 072GpbU2F8AAzpV3bydRMk3irGJH7R4nbKuMCwj7Rn3dwZlV7GxCzNKIiUMolo/PwNCMd
	 xDRXINiqxzPAem/RTRUzaS3GnG7hpAKwaR2HQZpC34q7Bfh6/a+98uCKwziuw2soUBaLI
	 6CczmUBBswOBWEoi0zgUOA+65KPPq0/VOuHob/MUc6simbL/5mmBuAwR8r0WUHhbYQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798373855;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=xpDewNTCHsy5KE3aWzWVoIsHPimAA+cSE0XtlLjl7yY=;
	b=BSLmqsKl3aCPpv6v4y3YkS8btxV3xd+WaZhC7delJsjEWxbUu5PYn9rknkI7kOTZieAH
	 XkY1YcG2/EWhcmIjO4t0Y3EHV6tZlIpNXFPKwexHp6foVsmwicELwufw5YjxyfuN4zCc+
	 u1e0WjWk8kS7QIILwLEDm9POeHdOsQ1U3epcK4lrwktHj2U6qedAY/Pe7dm36d2fA2FR4
	 N/dFDcVbnjpNp4FCioGs2WUdIp/PNVtDMk8eObi3g3HgYWD4MB8Kjc/Qr7A4zcj3zS6iY
	 NbprIe0qWZmtECI6X3iqJ4B6hSKRANHRoV5aAZf1QRp8C8WB46m1MuYP74WmZ1sWi2A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798373855;
	bh=xpDewNTCHsy5KE3aWzWVoIsHPimAA+cSE0XtlLjl7yY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m3RWSR28nlPgopIEgK8cj2IVZdeIHY7nb5tVBAnDO23pCVga73hBsJrNo80EguVIR
	 P0+7GqVHHqFGUvM15zd1RJDq9rJhZEjlmgtBw0DcWy57yRZIpyYitRLootLlN+Jl/X
	 Gedo8fZkt6bOtfhZv92gO5gw2lrfOQ9ycgokJdKxtzAzfn+qu+vVdGGzuvEolF8yZD
	 7u516qdUldeTPIcoc/r2O+0DMdN25o/v5/7Nzb9i7pTA2OulBDegljapyWuPg7ksNp
	 p1/G4C3FyAVLkISnT7ywOe9UF0tHvYw8uARSF03VwJZ+HX8YnW/EkBjaJoqMxIfBo/
	 Zss+TFD6Tyqrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 422B3809E7;
	Sun, 27 Dec 2026 12:17:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AFB7F3C4
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 12:17:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AD6F5605E9
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 12:17:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WasRk7J_zbvN for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 12:17:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AF3D4605E7
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1136; helo=mail-yw1-x1136.google.com;
 envelope-from=prasanth.padarthi10@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=hsFWr/pP
Received: from mail-yw1-x1136.google.com (mail-yw1-x1136.google.com
 [IPv6:2607:f8b0:4864:20::1136])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AF3D4605E7
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 12:17:33 +0000 (UTC)
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b9638d228cso4533457b3.0
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 04:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798373852; x=1798978652;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xpDewNTCHsy5KE3aWzWVoIsHPimAA+cSE0XtlLjl7yY=;
 b=hsFWr/pPrf5sFh3SmRsDLXlwGPE+xJ22tzXheq7EuwF+yUBYPSRbmgiZ6PUo4MPltH
 XXRpJ11vy9rU56GtfkMNHGU83wdMmNYRVs0ocuZF/925c+acroHdNK4qtRIxUSqVdwNi
 U7tmt9axhRFc8zfYMOynp5FZL5pD8yMQL3J97MY9GFHex09e12B+Cci2LqwaoKquqs8l
 P0j9ISm0jxZAi46WSt3HEkZXNi4PVpFV2t0wXMrlr5oIH8iqfOcUg1zYgraq1576XEPm
 9G2JF7yKyVsnRJeyLjbmaupiVYdEIY8nIONyzkjcsw9ET0IGdPLP57VL0JXZgpKR4YKR
 fVTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798373852; x=1798978652;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xpDewNTCHsy5KE3aWzWVoIsHPimAA+cSE0XtlLjl7yY=;
 b=O2dGH/PEswf9WEek7VpYAQeH/3/VN+o0pqAyJ176dvWmLsgqNV0PG2lrM/bHrkzleh
 qgxQCWtsWZrvArr3QsCX2dHHjq0a9f+m5iVYzBHajCjJkpyZh72z6mzZtE+0uKhhylgl
 Em6A+w9P40EulkY9swJ66n/csYB52oWQEYJmGf4KEoGU2SmRrSefhukqa3Y5nVG5FqRP
 sgvDJ06ziCEh35fnY9zKRZhiHnPXum0rZ6Rll4v+NWtGJOGKnBzBqNqtU9/9B8Imm4jr
 2GmwiDKtxNVMp0HYf0ZClAoaAC02y2ohCMyOQJjz62DHPQsLLsq7V7u6MnaOXltnWt8t
 nR5g==
X-Forwarded-Encrypted: i=1;
 AL+hErGWTwHc4ugUtYcXxN9NTFF6M9P/fRgdYd9Uj4VaTPlh9ByuB5TfJnuYgEL1kiVBbgadQLQ3eWU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGQib+XFrWx6xxbRpC46ePPLOKbjImKy06Dcg1WnX9raoZjO9jH
 d4MX+UzUNXpOo8M9ROu0sm4q/Ei1XEgs3xOyomDNgEryZ/26oepBIt4PX8ZO1mHWVYBmczKVmze
 uwSwUacVOmoXlX04EJtA0ydnVjs2viLA=
X-Gm-Gg: AZFdTZcjXjxc3xPLMAHoWoaSXBj81UNwJgyyOEhyoOlrhYESv6AHW7hsmCevvpwc7ij
 jp77wA9PW5+7wFL95vJgwMoGybPgyEuH9Uulb6EfRaPeMboQX0nZPWi5joGbSzhbTkiJLNWYO8Z
 V+uZ1/EU0QKsnob45yVx9jsU6B3mz9YUEsfZAfo4na7NMCZ7kLvh8MVFVKPiUHu52M2G59mniuW
 RrFyYH6C/ha4QF6hSKcmvJAN5y0nH8QtUTokAZ+K9i6ECz2sk5MStBWIZjkIZ0oJqhWDXRa5qNg
 Bpach/JTkAXH4h49LQ6Zrb8HpeqGNwOxa24liKOYdl6MVpK6DKwuNw/GBggeAWYK8LFknnpsHk0
 YVqrut8ADHFxVFUlytmBwDh5rM4kOou6pR9uQ8hk+ZluAJ2sK4DTxPyY8m8jX8nZuRr56AHWkxi
 PaorP+A+7UhuGe
X-Received: by 2002:a05:690c:6a0c:b0:8b9:db:5b04 with SMTP id
 00721157ae682-8b911c79c94mr60170787b3.36.1798373852224; Sun, 27 Dec 2026
 04:17:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226190320.179319-1-prasanth.padarthi10@gmail.com>
 <20261226190320.179319-2-prasanth.padarthi10@gmail.com>
 <CAC928HbnK1K-rMbAH4OgMJ_jw4M_Cts9YY9Yz8qvDvNPakSAqg@mail.gmail.com>
In-Reply-To: <CAC928HbnK1K-rMbAH4OgMJ_jw4M_Cts9YY9Yz8qvDvNPakSAqg@mail.gmail.com>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Sun, 27 Dec 2026 17:47:20 +0530
X-Gm-Features: Aa3M54pGK_a3OAvPmevKyegTXHac2b-l6kchijajNOYnjYbDhFrP8NNq0G9FW-E
Message-ID: <CAMFFDGgsgjhD9YNWy4VnM75weTyqtm123beSp1WqakOZYF6X2A@mail.gmail.com>
Subject: Re: [PATCH 1/4] spl: fit: do not ignore FDT load errors for loadables
To: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Cc: Tom Rini <trini@konsulko.com>, ilias.apalodimas@linaro.org, 
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, 
 BMC-SW@aspeedtech.com, Joel Stanley <joel@jms.id.au>,
 u-boot@lists.u-boot-project.org
Content-Type: multipart/alternative; boundary="000000000000a2a41c06639c8ab5"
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

--000000000000a2a41c06639c8ab5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Massimo,

Thanks for the review and for pointing out commit 088e6f84ba52. I'll rebase
on the latest next, update the logic accordingly, and send future revisions
to u-boot@lists.u-boot-project.org.

Best regards, Prasanth

On Sun, 27 Dec, 2026, 4:47=E2=80=AFpm Massimo Pegorer, <
massimo.pegorer+oss@gmail.com> wrote:

> Hi Prasanth,
>
> Il giorno sab 26 dic 2026 alle ore 20:13 Prasanth Kumar Padarthi ha
> scritto:
> >
> > When the "firmware" image takes a device tree, spl_load_simple_fit()
> > stops if spl_fit_append_fdt() fails, except for a U-Boot image, which
> > may embed its own device tree. The same call for a loadable ignores the
> > result for every OS type.
> >
> > A loadable such as an OP-TEE or Linux image whose configured FDT fails
> > to load or to verify is then handed off without a device tree, and
> > spl_image->fdt_addr is still updated from image_info.fdt_addr, which th=
e
> > failed call did not set.
> >
> > Apply the firmware path's rule to loadables: return the error unless th=
e
> > loadable is a U-Boot image.
> >
> > Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > ---
> >  common/spl/spl_fit.c | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/common/spl/spl_fit.c b/common/spl/spl_fit.c
> > index 46ebcabe56a..8bf2ab723b5 100644
> > --- a/common/spl/spl_fit.c
> > +++ b/common/spl/spl_fit.c
> > @@ -904,7 +904,10 @@ int spl_load_simple_fit(struct spl_image_info
> *spl_image,
> >                         debug("Loadable is %s\n",
> genimg_get_os_name(os_type));
> >
> >                 if (os_takes_devicetree(os_type)) {
> > -                       spl_fit_append_fdt(&image_info, info, offset,
> &ctx);
> > +                       ret =3D spl_fit_append_fdt(&image_info, info,
> offset,
> > +                                                &ctx);
> > +                       if (ret < 0 && os_type !=3D IH_OS_U_BOOT)
> > +                               return ret;
> >                         spl_image->fdt_addr =3D image_info.fdt_addr;
> >                 }
>
> It seems your patch is not based on the latest next: commit 088e6f84ba52
> ("spl:
> fit: reject failures loading an explicitly requested FDT") has already
> changed
> these lines, albeit with slightly different logic. Have a look at it.
>
> Note that the current mailing list address is
> u-boot@lists.u-boot-project.org
> (I've updated it in this reply).
>
> Regards,
> Massimo
>
>
>
>
> >
> > --
> > 2.47.3
> >
>

--000000000000a2a41c06639c8ab5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><p dir=3D"ltr">Hi Massimo,</p><p dir=3D"ltr">Thanks for t=
he review and for pointing out commit 088e6f84ba52. I&#39;ll rebase on the =
latest <code>next</code>, update the logic accordingly, and send future rev=
isions to <a href=3D"mailto:u-boot@lists.u-boot-project.org">u-boot@lists.u=
-boot-project.org</a>.</p><p dir=3D"ltr">Best regards,
Prasanth</p><div dir=3D"auto"></div></div><br><div class=3D"gmail_quote gma=
il_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, 27 Dec, 2=
026, 4:47=E2=80=AFpm Massimo Pegorer, &lt;<a href=3D"mailto:massimo.pegorer=
%2Boss@gmail.com">massimo.pegorer+oss@gmail.com</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex">Hi Prasanth,<br>
<br>
Il giorno sab 26 dic 2026 alle ore 20:13 Prasanth Kumar Padarthi ha scritto=
:<br>
&gt;<br>
&gt; When the &quot;firmware&quot; image takes a device tree, spl_load_simp=
le_fit()<br>
&gt; stops if spl_fit_append_fdt() fails, except for a U-Boot image, which<=
br>
&gt; may embed its own device tree. The same call for a loadable ignores th=
e<br>
&gt; result for every OS type.<br>
&gt;<br>
&gt; A loadable such as an OP-TEE or Linux image whose configured FDT fails=
<br>
&gt; to load or to verify is then handed off without a device tree, and<br>
&gt; spl_image-&gt;fdt_addr is still updated from image_info.fdt_addr, whic=
h the<br>
&gt; failed call did not set.<br>
&gt;<br>
&gt; Apply the firmware path&#39;s rule to loadables: return the error unle=
ss the<br>
&gt; loadable is a U-Boot image.<br>
&gt;<br>
&gt; Signed-off-by: Prasanth Kumar Padarthi &lt;<a href=3D"mailto:prasanth.=
padarthi10@gmail.com" target=3D"_blank" rel=3D"noreferrer">prasanth.padarth=
i10@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 common/spl/spl_fit.c | 5 ++++-<br>
&gt;=C2=A0 1 file changed, 4 insertions(+), 1 deletion(-)<br>
&gt;<br>
&gt; diff --git a/common/spl/spl_fit.c b/common/spl/spl_fit.c<br>
&gt; index 46ebcabe56a..8bf2ab723b5 100644<br>
&gt; --- a/common/spl/spl_fit.c<br>
&gt; +++ b/common/spl/spl_fit.c<br>
&gt; @@ -904,7 +904,10 @@ int spl_load_simple_fit(struct spl_image_info *sp=
l_image,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0debug(&quot;Loadable is %s\n&quot;, genimg_get_os_name(=
os_type));<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (os_ta=
kes_devicetree(os_type)) {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0spl_fit_append_fdt(&amp;image_info, info, offset, &amp;ctx);<=
br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0ret =3D spl_fit_append_fdt(&amp;image_info, info, offset,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &amp;ctx);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0if (ret &lt; 0 &amp;&amp; os_type !=3D IH_OS_U_BOOT)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return ret;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0spl_image-&gt;fdt_addr =3D image_info.fdt_addr;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
<br>
It seems your patch is not based on the latest next: commit 088e6f84ba52 (&=
quot;spl:<br>
fit: reject failures loading an explicitly requested FDT&quot;) has already=
 changed<br>
these lines, albeit with slightly different logic. Have a look at it.<br>
<br>
Note that the current mailing list address is <a href=3D"mailto:u-boot@list=
s.u-boot-project.org" target=3D"_blank" rel=3D"noreferrer">u-boot@lists.u-b=
oot-project.org</a><br>
(I&#39;ve updated it in this reply).<br>
<br>
Regards,<br>
Massimo<br>
<br>
<br>
<br>
<br>
&gt;<br>
&gt; --<br>
&gt; 2.47.3<br>
&gt;<br>
</blockquote></div>

--000000000000a2a41c06639c8ab5--
