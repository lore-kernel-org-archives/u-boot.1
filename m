Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03603606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xFVO3d+K;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0g/fvLHW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D49E1820AE;
	Thu, 10 Dec 2026 16:53:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NliwqC9ipwQr; Thu, 10 Dec 2026 16:53:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A7919820A5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796921610;
	b=aTMLoZ6XuCJ1rM7gGBWyv7aVIxV1lvhlaBcAfxFKskIsA5kibInm3xSpY3xFBt0LFlTE
	 R3ENDDaM+2u6qoE6Qs+CE4Ta9sjS1aAmpEH7gY59aNnqavdoQemGaf2kAc7HLrFV8OVy/
	 SwuOq8beB7eOQDU8YjEfyfSuM3ahxKI2EgcCZ+uG0W8Fu1A6To9Fwn7Q0Sk07s1m/KSwg
	 P82CpsWB4kEF18FHFRTP6oeckdYP1Orp5U9TkvG2/KYV0NrcN2IrJPt5TN/Wzp1+kNk7L
	 ErK66/1aXCORaQpQbXaTPpKBX9P8TGrUMrjfA7QtkdlqRZAc+nRoEWqrpg3osWLImIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796921610;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=v+20s96M0i6X8aMpkkynXTp0Bx4dhvMr553U7XDWX3E=;
	b=L5V/h0ddpnnVeSgDJDNSL/7AMfx0xbx+XXGhB50WGQz4vke7687CUqOQWkr6wy78RfaJ
	 M5EukhlmBb5ScbZUmFD8hSVAjZFLldRXRcBaTCQV3t1c7lipG0yHnKtMOnwvXDSTzG/LI
	 KrGll0rPd0hqM/PohGXYa10vnH4aRslfwtKOqmGP27qpcld2HXITL2OLXCMR3sobadkZw
	 iSDFT58u/xhAjvICD6vEVCcGuQeIY3qYF0gwVI/Ztn+dVyVoYUv3D6SoRFlJlobQ0B0ZF
	 QZY+XCoYD3SU2vfybStftEHVSYQ0qiqb+2/qCuTuiDaAnh+2MdR0GFuAcBwQBxeGqNw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796921610;
	bh=v+20s96M0i6X8aMpkkynXTp0Bx4dhvMr553U7XDWX3E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xFVO3d+K9V0gztzCNJ79i1AVKmAVbe/IjnreYQfTvhdbzQFeEM6TCVN6KBxFibFNl
	 yFWTbXKrHBTVgG2w4BoZavY7XJlxBEtjR87x6sFtfL7SuPIcvDJemTdv8rsB3m3nQp
	 r5rwwYlFG80+OpjNVRHiBC9gGlrveb40NSc/F/iiz2Kuv8SmW2/LbeycdDO849Y1cC
	 sX2xyI36Uhi9ChQuiEylEVrTs0fUawE0uAomJVkC8b0T3Hylc5ZOCz7ReuGtwS4tw/
	 ZRIfYl/X6X2LqIndULH0YgKLAaXYJFZrf6CMm2z91xehB3MMBEj85q7s10HmkVdMDG
	 v/E041JsMGzyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7919820A5;
	Thu, 10 Dec 2026 16:53:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B65B2FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:25:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 30CF2400D0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:25:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ti9TXTFYsHlr for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 16:25:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DD303400BE
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::629; helo=mail-ej1-x629.google.com;
 envelope-from=dolphine1209@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=0g/fvLHW
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DD303400BE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:25:36 +0000 (UTC)
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c55995a9ca3so94385466b.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796919935; x=1797524735;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=v+20s96M0i6X8aMpkkynXTp0Bx4dhvMr553U7XDWX3E=;
 b=0g/fvLHW+EeYZb+bgI1+cT7N/7fxyKB+0Mq1xDxjyQ16jQfiqMYh/N1zMOhIOZNG1n
 CRCq7EeiNn7AsLhae8HMuqMYfmswP7novvyTJstAxEMI2fBAnyK3JuBGga2VxeU2SkEU
 oyMbBD6JGEXMcsEKcL13k6zJOWK45cCKW4wFdyewvrwxK8IFwvdfF4FCT9U6DquGHm+N
 9tDW0ahrdFDwHszEkYU50PuYVp5VjpmV6uxPs4GnEFyC7H1b14D4tHaujjL645pwhSXT
 DrmREtNJBg9KlNHeQI0WVte8p/uEwhIa/gN54PsdjgOvD7WmMBsxya4En7sz8jQS53Mv
 65uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796919935; x=1797524735;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=v+20s96M0i6X8aMpkkynXTp0Bx4dhvMr553U7XDWX3E=;
 b=tmbUVyDjwjLT34nlqKRgeZnMkqJhNU8YoY6P7SOqmES3hxdTTfH3c02xfMlw3EJ5lc
 /GUXU1q2fCk62egbtOe3CrU//ohxGoax9xh+IG+xZhgIqHdoWkJeWqQJB8oV0/ZoAXoR
 tc9Ta0gOa3geyTNd2PepXfjS4ZZADg/P/6LoDfoJf+kIrCnvCytKOlJTO397XQze3DWF
 rrmQ7kKBD0kuE9qliR2s0PslC8gnQzlYy/WYj5oeH3z6aYHzKzTka0lFz6189Yi15iJQ
 GZOca4ZzOTAoWD6WAoItoIDpO6/g/eZDNBDiUwbzAJADqI8Qtc4qqWyXPxrCjiru+IN3
 i7Pg==
X-Gm-Message-State: AB4q+uGuFxUJFs9zngAOh0jCpR5pco4psg3hR7yBpaBG3AOHZ8aaOo4Y
 r8ijtwAY2cu0fJ+EVh4QwCctTE4ASKQ6F10fwDidgAzPkoJ9qlARbD0AHGTufUhBbbO8Wo63Duh
 J1Pxk2/efA2hWbcKG9YIx/iwaCF810MO2ZJn7
X-Gm-Gg: AZFdTZeRhXlqqPMnsJi1UGTy/mTGLeinYSrOqgmfBkilr+1cog9hhFgQEw/RA+g8AHI
 2p63+MnCPwBz+RfagHgrl+Z9SIpCTLaJyEmN3cI9XidVdJprW3dMEdqwcqDDxd581dqvmcaI/QV
 JXiYztuzY3BZ5ksKNWqjfICmWEADwO5+rjy8LiqdogEEwIuzbANY6e8UEypMBor/Nk8eBV6iAD8
 6bX5yWfYmMis7CsWWAbvrZSZ42GIJhh9DKdvi9HG/1qYsXaj4iSIWFYvS8tav1xs0pd5BN0PmSg
 1kak4Fua8HWI2hv91hQuzwlGp7DDnemSey+yW2Ay3n2sXXKFqzxpT1fbxocI88HD0ZFCEJowxc/
 w26Yo5iWJEPqBQI7HySdxB/N6QGsG4x5b2dbQKH+3Pif4LkdpotnbwrpGZ2F/PCEqacAWtIY10O
 XYff1V77LgSULiFYGxlo6kW5HpnZ9qy1JPepQdRIevfEtn16C0qnnncCldikmti0U1Ymm67XO4p
 PBGsYBvwg==
X-Received: by 2002:a17:906:4e92:b0:c55:8c17:3791 with SMTP id
 a640c23a62f3a-c55960f25a3mr368941566b.6.1796919934194; Thu, 10 Dec 2026
 08:25:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208035249.264075-1-dolphine1209@gmail.com>
 <CADvTj4q1OsO2qvXOqEzA+-REewMYh1EstAr878NumVhcxqQi2Q@mail.gmail.com>
 <CADvTj4obpVoWXeeFR4SZDdvZKVD-Z2Np7FBDn-kTqg-aiZesSA@mail.gmail.com>
In-Reply-To: <CADvTj4obpVoWXeeFR4SZDdvZKVD-Z2Np7FBDn-kTqg-aiZesSA@mail.gmail.com>
From: Shi Liang <dolphine1209@gmail.com>
Date: Thu, 10 Dec 2026 11:25:21 -0500
X-Gm-Features: Aa3M54pRf7iKNoYASecr8UCuEIOiPR9JzH5zyweENASMjgIqStKns7rqBLHUtW4
Message-ID: <CAJDWMwSiwpuhOBZn-wGwR6i2FTvSUdRZ4mrdrFACa70t+zfQjQ@mail.gmail.com>
Subject: Re: [PATCH] mtd: rawnand: fix Toshiba 43 nm SLC detection on GoFlex
 Home
To: u-boot@lists.u-boot-project.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
 dario.binacchi@amarulasolutions.com, 
 michael@amarulasolutions.com, trini@konsulko.com
Content-Type: multipart/alternative; boundary="0000000000005e1b6406624a06e4"
X-Mailman-Approved-At: Thu, 10 Dec 2026 16:53:21 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000005e1b6406624a06e4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:50=E2=80=AFPM James Hilliard <james.hilliard1@gmai=
l.com>
wrote:

> On Wed, Dec 9, 2026 at 1:29=E2=80=AFPM James Hilliard <james.hilliard1@gm=
ail.com>
> wrote:
> >
> > On Mon, Dec 7, 2026 at 8:52=E2=80=AFPM Shi Liang <dolphine1209@gmail.co=
m> wrote:
> > >
> > > The Toshiba NAND on the Seagate GoFlex Home returns the ID
> > > 98 da 90 15 76 14 03 00. The TC58NVG1S3H entry matches the first
> > > five bytes and bypasses Toshiba's extended-ID decoder, which
> > > previously selected a 64-byte OOB and a 1-bit ECC requirement per
> > > 512 bytes. The five-byte match instead selects a 128-byte OOB and
> > > an 8-bit ECC requirement per 512 bytes.
> > >
> > > Add an eight-byte entry before the TC58NVG1S3H entry to restore
> > > the correct geometry and ECC requirement for the GoFlex Home chip.
> >
> > What's the complete model for your chip? Mine is TC58NVG1S3HTA00.
> >
> > I guess I should also use a full eight-byte entry?
>
> Added the full eight-byte entry for mine here for u-boot:
>
> https://lore.kernel.org/u-boot/20261209-submit-toshiba-tc58nvg1s3h-id-v1-=
v1-1-999b3cac40cc@gmail.com/
>
> And for Linux here:
>
> https://lore.kernel.org/all/20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-=
1-c783ab628c0d@gmail.com/
>

Hi James,

Thanks for addressing the regression by extending the TC58NVG1S3H ID match
to eight bytes. I agree that this is a more general solution, as it
prevents older Toshiba NAND devices sharing the same first five ID bytes
from being incorrectly identified.

I have now physically inspected the NAND chip on my Seagate GoFlex Home and
confirmed its exact model number: Toshiba TC58NVG1S3ETA00.

The complete eight-byte ID is:

98 da 90 15 76 14 03 00

This confirms that the older TC58NVG1S3E and the newer TC58NVG1S3H share
the first five ID bytes despite having different OOB sizes and ECC
requirements.

While your patch should resolve the original regression, I am considering
revising my patch as a separate model-specific full-ID entry for the
TC58NVG1S3E, similar to the existing TC58NVG0S3E entry.

This would explicitly document the device's geometry and ECC requirements
rather than rely on generic extended-ID decoding. I am also checking the
SDR timing parameters against the Toshiba datasheet.

Would you consider such an explicit entry worthwhile?

I will test your patch independently on my GoFlex Home as well.

Thanks,
Shi

--0000000000005e1b6406624a06e4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><p><span style=3D"background-color:transp=
arent">On Wed, Dec 9, 2026 at 3:50=E2=80=AFPM James Hilliard &lt;<a href=3D=
"mailto:james.hilliard1@gmail.com">james.hilliard1@gmail.com</a>&gt; wrote:=
</span></p></div><div class=3D"gmail_quote gmail_quote_container"><blockquo=
te class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px =
solid rgb(204,204,204);padding-left:1ex">On Wed, Dec 9, 2026 at 1:29=E2=80=
=AFPM James Hilliard &lt;<a href=3D"mailto:james.hilliard1@gmail.com" targe=
t=3D"_blank">james.hilliard1@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; On Mon, Dec 7, 2026 at 8:52=E2=80=AFPM Shi Liang &lt;<a href=3D"mailto=
:dolphine1209@gmail.com" target=3D"_blank">dolphine1209@gmail.com</a>&gt; w=
rote:<br>
&gt; &gt;<br>
&gt; &gt; The Toshiba NAND on the Seagate GoFlex Home returns the ID<br>
&gt; &gt; 98 da 90 15 76 14 03 00. The TC58NVG1S3H entry matches the first<=
br>
&gt; &gt; five bytes and bypasses Toshiba&#39;s extended-ID decoder, which<=
br>
&gt; &gt; previously selected a 64-byte OOB and a 1-bit ECC requirement per=
<br>
&gt; &gt; 512 bytes. The five-byte match instead selects a 128-byte OOB and=
<br>
&gt; &gt; an 8-bit ECC requirement per 512 bytes.<br>
&gt; &gt;<br>
&gt; &gt; Add an eight-byte entry before the TC58NVG1S3H entry to restore<b=
r>
&gt; &gt; the correct geometry and ECC requirement for the GoFlex Home chip=
.<br>
&gt;<br>
&gt; What&#39;s the complete model for your chip? Mine is TC58NVG1S3HTA00.<=
br>
&gt;<br>
&gt; I guess I should also use a full eight-byte entry?<br>
<br>
Added the full eight-byte entry for mine here for u-boot:<br>
<a href=3D"https://lore.kernel.org/u-boot/20261209-submit-toshiba-tc58nvg1s=
3h-id-v1-v1-1-999b3cac40cc@gmail.com/" rel=3D"noreferrer" target=3D"_blank"=
>https://lore.kernel.org/u-boot/20261209-submit-toshiba-tc58nvg1s3h-id-v1-v=
1-1-999b3cac40cc@gmail.com/</a><br>
<br>
And for Linux here:<br>
<a href=3D"https://lore.kernel.org/all/20261209-submit-toshiba-tc58nvg1s3h-=
id-v1-v1-1-c783ab628c0d@gmail.com/" rel=3D"noreferrer" target=3D"_blank">ht=
tps://lore.kernel.org/all/20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-c7=
83ab628c0d@gmail.com/</a><br>
<span style=3D"background-color:transparent">=C2=A0</span></blockquote><div=
><div dir=3D"ltr"><p>Hi James,</p><p>Thanks for addressing the regression b=
y extending the TC58NVG1S3H ID match to eight bytes. I agree that this is a=
 more general solution, as it prevents older Toshiba NAND devices sharing t=
he same first five ID bytes from being incorrectly identified.</p><p>I have=
 now physically inspected the NAND chip on my Seagate GoFlex Home and confi=
rmed its exact model number: Toshiba TC58NVG1S3ETA00.</p><p>The complete ei=
ght-byte ID is:</p><pre><code>98 da 90 15 76 14 03 00</code></pre><p>This c=
onfirms that the older TC58NVG1S3E and the newer TC58NVG1S3H share the firs=
t five ID bytes despite having different OOB sizes and ECC requirements.</p=
><p>While your patch should resolve the original regression, I am consideri=
ng revising my patch as a separate model-specific full-ID entry for the TC5=
8NVG1S3E, similar to the existing TC58NVG0S3E entry.</p><p>This would expli=
citly document the device&#39;s geometry and ECC requirements rather than r=
ely on generic extended-ID decoding. I am also checking the SDR timing para=
meters against the Toshiba datasheet.</p><p>Would you consider such an expl=
icit entry worthwhile?</p><p>I will test your patch independently on my GoF=
lex Home as well.</p><p>Thanks,<br>Shi</p></div></div></div></div>

--0000000000005e1b6406624a06e4--
