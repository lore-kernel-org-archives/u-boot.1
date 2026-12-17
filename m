Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C8F606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 15:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MIcHzoVk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WBHmNPvc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 20DFB41149;
	Thu, 17 Dec 2026 15:30:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qkcU1vzhXrws; Thu, 17 Dec 2026 15:30:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 23DC341131
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797521429;
	b=hgaJTy2Q+6GyfhflQaA+da4R6NM83bKwNh0sCs1KONsPuxte+OwvNOlzBbDjzmlKXb7p
	 +X2lNWmrOGJM/AVrbs1S+P3RzN9cdIzu8mLVW4N5R09OfCLyOzxpDg/QDraOLVDeVNXke
	 de1ZRSulYdq28mUmHa6i8M7dnsmnTl+pOqw338A/uQh0XOIc4wkWfgvEV46LAEXKHscK/
	 0J6QG7A/iRsWvlO69jdXVg9tU4o6LWV0jMmyBAP+hcUuJ8uqGXCKBOBtfydifHqWC3Vdn
	 NB3AQjWdU95GyuA1HVuVKZwMzPN4N/DBe2MTXeqeLUyvw1eEeSmMmHCTGmpBSy3adpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797521429;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VdG7SbP8GrjBhnf6f0gjp2AGh0McVtGH7M3mppH9qAA=;
	b=qG1R6Pz+lm85vke/NalrTqKNSikTFKkqd+IJB6nyawnOA+4lrwLUsjYIJsKBj72XeOnc
	 evWZfplYalyX8OapFoNS8qkOXj1w+MPeA42tn6ueXvdFc793ZdUlEL/iBRpWezaCJRNPC
	 WOpky4vY/UC4d4MeBW6As8bMm2zHjejtIbYyvj6hclqv3a02HboDsyKAMgVGHzPRnqv0v
	 D2t6C6r2lQ7QGNv1ibDbNu1H4qC9YmKfkLMTTMgiK3JwhWajN1u0nXz/ZAR5sHWEB3CT6
	 AMXSE54rF5YYWUQDGYgurX1ank/33/xokIImlrH5QoH9oOPExJ5FC/h3tRNauUp7eSA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797521429;
	bh=VdG7SbP8GrjBhnf6f0gjp2AGh0McVtGH7M3mppH9qAA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MIcHzoVkIF2wLxdNGV4Ks5G7zTz6E+f1JgEfJ50ugrL0zW5mcz+9mQc45RUVikCjH
	 iqdFigkXrcss/oOfo/lpWLjHYivMZndredbNNhiE797zckAmElC7XMsHynji7G+P18
	 Y99cnaQ4Ix6wNE+pWimgOzWaydF0pu4bDl4MdUcIWaGmQZBzNkpu9ZH4Xj7uCNG76j
	 I3k8atHMbh2PpcjFJa8AwPWXTmpk09g2yl7fExEP8x7PiptQSzaPflmDhj/gedI7pN
	 j+vn2NyI2uvc95MFalFWMVd2BZ+e+jMC1gC3vEa4wmSeKDWtiRMLv0ogV4RfGmBOVy
	 yWEVpqlbm4BMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 23DC341131;
	Thu, 17 Dec 2026 15:30:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F12DF3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:30:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5120540694
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:30:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q_MMc8QHvLmA for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 15:30:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6CF4740149
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::936"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::936; helo=mail-ua1-x936.google.com;
 envelope-from=pbrobinson@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WBHmNPvc
Received: from mail-ua1-x936.google.com (mail-ua1-x936.google.com
 [IPv6:2607:f8b0:4864:20::936])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6CF4740149
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:30:26 +0000 (UTC)
Received: by mail-ua1-x936.google.com with SMTP id
 a1e0cc1a2514c-99edbaa94b1so150552241.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797521426; x=1798126226;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VdG7SbP8GrjBhnf6f0gjp2AGh0McVtGH7M3mppH9qAA=;
 b=WBHmNPvc+sLfVZNoy/hGQ4smBxz9TP+tije0ig/bVRcgWcpp9h1eV6wY5/CShadW1j
 rwL6EWfEJgKVXTENiH+imzwrUgfkOkQS60P+TBjsB7k7kcllOHs+16FG9opg1+Kk7pJq
 yPRKvQATk3EedVq0zbBcy0rBDt9UBBdYEJgBTk/bFhncYZePFh/WvoluAvdk9FizApt2
 DE2ExO7Y5dFeP9yY3taG7jX0ybGqGGssWukae441R0buCpXR04WxUhIrUI84x/KTJzCH
 yJtz8dB6LnoGY/770Qv4bfuRMGkpjkdvuJMzBJsHsAyE4UJ5cKrz4Q6RLXq54FCqk1yf
 2UTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797521426; x=1798126226;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VdG7SbP8GrjBhnf6f0gjp2AGh0McVtGH7M3mppH9qAA=;
 b=p+q9R+1dGLLDrh4pPyLfEkza2jjHEVtGHPSggZwemMw+ehHfXmaECi8Kay+sIVYkpX
 kerrPL8Q+G/TpG0NU30Jsak8aSWXpQn/RX2CCsKRMN/OHpJIgQ8gMGRn3FljvRlCQoXn
 RXk7gzA1tzkEJXYcOoVxzO5QpHYwxembRazTYFh8uHgmCzYhHkA/59YRH3coJPekEvZf
 BFtXZ18HIrlVMsXfH7lVq8lrShR6JLahR8VldLgZlDWAADlUPRaJaxeNxW0nnvC6QnOL
 IfV317cOhksX0G/pABPh3zHVxdN0euWpSyw5OhVoXxduXCYCiQJgCqw+nXodNArHrUMo
 bEFw==
X-Gm-Message-State: AB4q+uH2ij6ZLS+YDZK369ZmqzrqMnUET9yH5Tw+Mnt63oRr/sykS7B1
 fXsChafpQsI3Sghu3jTUA4xR1+S6aA8C4Nie0Hfmza5iFw4DePPhOrB0g8uSQf/ciDRk1LBmUqb
 gSqfraz3spyi85EGCH7Q0ZftexmTin97eYQWb
X-Gm-Gg: AZFdTZeJfpbQO5WTzkIkEq9QvqAPEycAICDB41Ma0Y480FuANTNH9oCKit3xWBKQ0JA
 oISGSzgwBUpBV+0cfr+5byvoiaAKo7mebBa3EBYmAS3gNbBU8YiJucc87HWutOZeDo6UDbzJyyE
 ODkJodjl3EEoyqbTJNK9OrxoZMwgPUiqh0333BSz8ikzeFuACaVLaiezRSu+C4pAjEBbQChUVXW
 eDMxkaItAFWSHZyGxfO64xhw/gS90rv4+WXE9RDf6pH7vfNukJzC4OTMa2cBxyx6i3izc2zBn14
 sC96zF+f3Zg5ESfvoCT4in94WYr+OsdLXCVHEtJIAmQ0iEoTAV/wYaM5KCkdEGSB7OgH9UHSXm7
 KyrDaiDmRN7R2MPVwaOXVTa3biyGHlL+WLKD7wiRh5vnT98MG47uXORCSZOHJTMkW+nb4zYxlZP
 SnPE9VFCbfFMlJTc9t4v0uF5q6lcDZ684nJ56nxliKHiZ3o334ICH8jQ/WqLjwDc9DenSkJO32S
 9teXO9dBDruF/4vT7fnonP0lujvVewrlvVT9oFsdOH0UpIvrLiwvf+3yJWjoghKRRjybdQK/8v7
 PdCyBnnYLacnPXxI
X-Received: by 2002:a05:6102:8495:20b0:7be:37d8:1567 with SMTP id
 ada2fe7eead31-7dd6c18ae51mr629958137.10.1797521425420; Thu, 17 Dec 2026
 07:30:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAMdxF8Bt5ht_Ao8aXjqJP_FGfJZbECtf-dnWaqPvhC5QYFwJPg@mail.gmail.com>
In-Reply-To: <CAMdxF8Bt5ht_Ao8aXjqJP_FGfJZbECtf-dnWaqPvhC5QYFwJPg@mail.gmail.com>
From: Peter Robinson <pbrobinson@gmail.com>
Date: Thu, 17 Dec 2026 15:30:13 +0000
X-Gm-Features: Aa3M54pcG7fIlrDaj_IqY7gzAjL_bQwdvialhO3eoMcLS-Fphok1pmkABSdNp2U
Message-ID: <CALeDE9OLbdLERNvUh+d=Pdxng_wFBzk4_a_rC+RdC2XJN44-aw@mail.gmail.com>
Subject: Re: Feature request: F2FS support
To: =?UTF-8?B?SsOpcsOpbXkgQsOpemFpcmll?= <jeremy.bezairie@gmail.com>
Cc: u-boot@lists.u-boot-project.org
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi J=C3=A9r=C3=A9my,

> Googling "u-boot f2fs" I only found https://u-boot.denx.narkive.com/hZVrG=
P3R/f2fs-support .
>
> I want U-Boot able to boot a F2FS partition, within /efi/boot/bootaa64.ef=
i .

The U-Boot project is a volunteer project, it doesn't really work by
requesting features, features typically land when the people need them
and contribute them, either personally or their employer pays them to
contribute them.

There's also a number of companies that provide services around their
knowledge and ability to contribute to U-Boot if your request is for
your employer.

> btw for the PC I tried: https://forums.debian.net/viewtopic.php?t=3D16093=
0 , https://www.bios-mods.com/forum/Thread-Support-of-F2FS-on-BIOS-UEFI , h=
ttps://www.reddit.com/r/pcmasterrace/comments/1r2mmby/support_of_f2fs_on_bi=
os_uefi/ .

Regards,
Peter
