Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74EF606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 14:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ipkpq/rj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnushrRD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 842F1607FF;
	Wed,  2 Dec 2026 14:11:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GH81-6jVylXT; Wed,  2 Dec 2026 14:11:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E9B3560807
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796220711;
	b=TOm+zIlGDsdNLoDQN3EOcoyhrzvwPgKiyWUTytlRIvU7yYCNFLb0u4dVa1u9X66TD/0t
	 uQPfyk2rEFIhMNqK/LN8hS0mWYg/5S5jYuEyARtr5oZjXwpo9IDr10oMa4zXj6X868Xck
	 smiMlZ56gINZHsRaIyYuVkCNAironOfOAlyzDEBsEVYzasgW5RUSmyPtcOsYZeAUC9naa
	 Z7J252ozAkcsNhngbv/ccpNYW6dIirz499+M/sGt6US6zWOaAlzTKHvj3f+ANw3mTUU2U
	 bR0Bd2ajeIdsYcDwzWcOrqXABOopYA/5SX/T4W8V0oqeJmF5+Ydo0DezVOXotPt2ogQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796220711;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=tyeaZcODrur8WGf24dfpLC0rWiDN9kgFB5ZDTwzqb2o=;
	b=jNdYS3oMpssvbbKV0Zlgejn/SoNg7RfV1m+leePt2NR/0aw7azBb8bQO1ajGjV3OdT39
	 x6M4Dw+BBsBxjHvJNgeQnO1x+d50e5Au0qI0TX8b0cCTtTSpIJtPNeK724kJdGh0cyZAn
	 4X6yaRrNChVjiG8Q8P9/9yFUCAw32snM/bhPzKO3HpF0wi4tq4Hl00Ddn/sevnzfhJaNM
	 VKXTJnMQYQEh0Q0w6lvUbY9+DB/YmU2dQq7tqr4Cxp+LNWNBGNDB9Z+gCetwDNiXUE3Ob
	 ehyLNe9S4qy15+szYueJfLC4cqJ0eX2RpHmofFrD1/TM/H5TyZM3iyZcDfhogClhVCQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnushrRD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796220711;
	bh=tyeaZcODrur8WGf24dfpLC0rWiDN9kgFB5ZDTwzqb2o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ipkpq/rjoQ9G3HvmDyIuiP8F3q2lvuNBK9EH4kkZ/nW3Vcq4YZa3umX+6kq54+qAY
	 +5lfq1HKpkilxXnvhmZTsI1plZ7dvlZOT7PHiJ8jwdlejo9RnNXCW2NvPAjHKT+Z4H
	 /2cKBijE8RV3L/YyShm9kPOO/Eq/EMIU/0WCBfMJHzIlv0vJsixqZa1FUQLXDEJi5e
	 kR3g9J3MfZ/UEj1oNRvpquQ+G1GMaJr2GmZ1gjd9212Zw260LXgpidctE7kFyUx8St
	 OA6gfIoILJIC/XENbu9rVeIrdlC2peMjkueWJAm23ZtApzPfFuJcIGTz/1WQeGjGhK
	 qt3rFcMWSLdCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E9B3560807;
	Wed,  2 Dec 2026 14:11:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 33A2A3D9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 14:11:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 196E760801
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 14:11:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jl1IvUjkFmdF for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 14:11:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 06E0E607E2
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::f35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f35; helo=mail-qv1-xf35.google.com;
 envelope-from=pbrobinson@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AnushrRD
Received: from mail-qv1-xf35.google.com (mail-qv1-xf35.google.com
 [IPv6:2607:f8b0:4864:20::f35])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 06E0E607E2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 14:11:48 +0000 (UTC)
Received: by mail-qv1-xf35.google.com with SMTP id
 6a1803df08f44-920fed989b2so122217626d6.2
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 06:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796220707; x=1796825507;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=tyeaZcODrur8WGf24dfpLC0rWiDN9kgFB5ZDTwzqb2o=;
 b=AnushrRDJUs3SarcKuE3VQwoSa6TbUA4BEuDYlElXiL6mdjOIR5/dJLOdX7b0EDRmh
 lCJ6hyu6TnqxGJQ3A613fW7fKI0740aCDyptqdpTP07bzOHA1SFfs8UU7oI7JJNHhgbX
 WI4aorP+X2vTtTBr/jJnMGweVmAqLrJhd2CeogvUa6At410QiKbNnwM1TnW1qtl5GMKR
 eOsXaV0TE1b5thsqxQsdNmg2i+srxqgZNcK9gDGHHmJTVh6JOF7ysNorFv0knq1eA7hk
 BkDwAJa3NU45MqCd16ayZs8H7+Zsn98z26bvuQSmuEJ3HSW0vJBClr1M1TUMzY5YayJV
 pULg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796220707; x=1796825507;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=tyeaZcODrur8WGf24dfpLC0rWiDN9kgFB5ZDTwzqb2o=;
 b=VdJRrQmYUW4QitREOUEzhyj57sKDM04/Ad37i0Jj8NJvprQpdPmd7ax9ohI7Fw0FXb
 FSdV2QpttGePe3u8Mnuj25NnGSaNIs5tT0V/LNbgmN3mLA5s+LSTNX41GQmWS7EqVBtL
 7C82ZV9GfngBrhqtgk7RtSbUYrUrO1ogZ4wu6CPnvTNvznbnfbaY6RoPbquiZ7i1xQBo
 ALvv9A/TS2uu6oG0PRTNGShZ0v66nWmgY4QP66n+noeoEzcw9X4rdBD6TJb4A7d7018T
 s4dUiTEcYZDxkka/K4foHcd9jY1jDTtfFzGY1pSrOEBcMQCm1asfBCvGUaH5dyr5jG/9
 RzkA==
X-Forwarded-Encrypted: i=1;
 AL+hErFdhrt/3v5xjfhStdMlzekPU9H7H8fnoff+Lk9XeDgQWBuBwEuTzdWXGRgld0IVIvw63i2OfAA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+Sbz5xfUYyD+DYqkSqQ7J/Q94bLi7oIu/qJgrF5L4IdNux5NBp
 X4P+XgiWpahQdrr2Xjhn/DFucHCg8v/RCrSJFBIOe96tWezo1ItO8dLJKbf0MU0a2VHM8bgJ6vu
 zrmMLCXy//xYunenhuOZMc4AuSL9Xr6qpsiYL
X-Gm-Gg: AZFdTZfcgBi/KhrXgB7S1wwaerty07oeIpiBWjk8v+1pDYVEuBlODMjeSRop1vpnhph
 swHzYbdNMLcmrcPkmz3QtnnIPS7TjDoBxnmkXs7tu3Sg4qtb/6AaDl5de6SREFbZYd2tLSLiZky
 2PpkfiYgaJ8E0DNeUQ7F8ZNIM7w2G91rfX7Ds0N/tYeUwUgkIF1aRMqICLIWX/P2lBFBy1md3Tw
 4/Uxge6ierp2mj4rBQVGQSdAforuV559nncCfK6IlrX0fYcgSIwO2h5yzufcY/xigkfGL9Yojp6
 4Md3ENwBT0pUm7SFo4/o8s7IZLusnpaF1P8pFsHLHJjfR74bm8zUHfnaL5MXqXJHsWSMOXsP8fT
 lkkcoKcHFjydH50DwZVva38QgpQ9PvbDqmdwH3rDVAYQxiqOk/mt5J8JXxzN7T1ubFpeAO0fKGj
 9Gvk5VNjmL9hpenDZJ0AgzSbbXV3X6hORiFB1weQzQkMnerFBK85FKYRLh25Wf4JMO65JgXP6Z3
 lT39PuzAmG8BCFI6n2ItLcht3s60JroJZmxqisQU9V0KBha72Rw75g3
X-Received: by 2002:a05:6214:8018:b0:91f:2222:b498 with SMTP id
 6a1803df08f44-92134b20d5amr608547826d6.27.1796220707427; Wed, 02 Dec 2026
 06:11:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CA+=Fv5SOATeqdsfPoOSYBKByRNMoNFbTURSsMaKUTv_tHRhvbg@mail.gmail.com>
In-Reply-To: <CA+=Fv5SOATeqdsfPoOSYBKByRNMoNFbTURSsMaKUTv_tHRhvbg@mail.gmail.com>
From: Peter Robinson <pbrobinson@gmail.com>
Date: Wed, 2 Dec 2026 14:11:34 +0000
X-Gm-Features: Aa3M54oR4LST0O6PrmPgZOxOQg1aHWWu1GrLcGZCnbH5ZdqQ2PZJY1mzHsQNIzQ
Message-ID: <CALeDE9M_C=DqXOmQ92XY6HTxNP3bfEENgBUPu5f3G6uL7BBX5Q@mail.gmail.com>
Subject: Re: Restoring SPARC32 support in U-Boot
To: Magnus Lindholm <linmag7@gmail.com>
Cc: trini@konsulko.com, u-boot@lists.u-boot-project.org
Content-Type: multipart/alternative; boundary="000000000000345cd70661a739eb"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000345cd70661a739eb
Content-Type: text/plain; charset="UTF-8"

Hi Magnus.

I came across your 2017 patch removing SPARC support after the port lost
> its maintainer. I've been working on SPARC32 Linux and have a
> GR-LEON4-ITX here for testing. Would you be open to bringing SPARC32
> back to U-Boot, starting with LEON? I'd be happy to help maintain the
> port and test changes on the board.
>

If there's a person that's prepared to be an active maintainer. The one
concern I would have is around upstream Linux support, what is the state in
Linux, is there plans to remove sparc32 [1] at all?


> I've put together a four-patch RFC against v2026.10. It gets a serial
> prompt in RAM with a polled GRLIB UART and timer. I've tested it in QEMU
> on leon3_generic so reviewers can try it without the hardware.
>

You would want to be testing against either the main/HEAD (2027.01-rcX) or
the next branch for a new architecture, at this point the earliest we could
expect it to land would be for the 2027.04 release.


> I also have a later prototype running on the ITX board. The factory
> U-Boot loads it into RAM, then the new U-Boot reads a Linux kernel from
> ext4 on a PCI SCSI disk. Gentoo reached userspace on that disk with both
> CPUs online. The Linux handoff still uses the factory PROM services.
>
> Would a RAM target that reaches a serial prompt on LEON, with a QEMU
> test that anyone can run, be a useful starting point for upstream?


IMO it would be the minimum starting point, but a good start.

Peter

[1] https://lwn.net/Articles/1035727/

--000000000000345cd70661a739eb
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Magnus.</div><br><div class=3D"gmail_quote gmail_q=
uote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0=
px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
I came across your 2017 patch removing SPARC support after the port lost<br=
>
its maintainer. I&#39;ve been working on SPARC32 Linux and have a<br>
GR-LEON4-ITX here for testing. Would you be open to bringing SPARC32<br>
back to U-Boot, starting with LEON? I&#39;d be happy to help maintain the<b=
r>
port and test changes on the board.<br></blockquote><div><br></div><div>If =
there&#39;s a person that&#39;s prepared to be an active maintainer. The on=
e concern I would have is around upstream Linux support, what is the state =
in Linux, is there plans to remove sparc32 [1] at all?=C2=A0</div><div>=C2=
=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex">
I&#39;ve put together a four-patch RFC against v2026.10. It gets a serial<b=
r>
prompt in RAM with a polled GRLIB UART and timer. I&#39;ve tested it in QEM=
U<br>
on leon3_generic so reviewers can try it without the hardware.<br></blockqu=
ote><div><br></div><div>You would want to be testing against either the mai=
n/HEAD (2027.01-rcX) or the next branch for a new architecture, at this poi=
nt the earliest we could expect it to land would be for the 2027.04 release=
.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
I also have a later prototype running on the ITX board. The factory<br>
U-Boot loads it into RAM, then the new U-Boot reads a Linux kernel from<br>
ext4 on a PCI SCSI disk. Gentoo reached userspace on that disk with both<br=
>
CPUs online. The Linux handoff still uses the factory PROM services.<br>
<br>
Would a RAM target that reaches a serial prompt on LEON, with a QEMU<br>
test that anyone can run, be a useful starting point for upstream?</blockqu=
ote><div><br></div><div>IMO it would be the minimum starting point, but a g=
ood start.</div><div><br></div><div>Peter=C2=A0</div><div><br></div><div>[1=
]=C2=A0<a href=3D"https://lwn.net/Articles/1035727/">https://lwn.net/Articl=
es/1035727/</a>=C2=A0</div></div></div>

--000000000000345cd70661a739eb--
