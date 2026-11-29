Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B791D606A327
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 07:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Qv2GEUtu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oRwUZBgE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 885D46060E;
	Sun, 29 Nov 2026 07:42:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id asrYMMIelkmR; Sun, 29 Nov 2026 07:42:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A5D5860615
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795938154;
	b=h1Ig/DF2jvROKVmVLK08caBTRgEBCqsAQ95Y/hhwk6shMvmFx39mSVIGuRUxvfipPin6
	 8sm7BeXXgmcevW+/mK7k7Afrvhg9BiYrlzhx/L6F3rga5VDk2fQp1JbjRYkOVXBL+pqXq
	 eNTkgj0xTGXxXOGzzY3GLAUnSCh/CfVzk4sBLd+teq9nb48ybMuHOoafwKitfD0lb0dFd
	 P+XUJK0XhSrnl96KU2DlRbD5pxVJl12CGHWb+1+ZKKuy2MnLx7SEhBaIwg8VQX+y72yr3
	 pqWA4KSoPk9izYoAAK52EaFRQcDz6bHYLGAEoWwaAoz4ERivFAc+ZpdGq1RXNDfCHRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795938154;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dwyguUknTp3rv4KUoebqa8v8KJ/vqfjQMLB1iiIBUgY=;
	b=s11UIqnvYtHDHg4X1qkX3H9EwqDGa3oAjS+5YyPwvjOT1mHaQi8kL5KDwsy/SefPAD5t
	 5gAF6SUXSLzXRBP5SLJTggP24c6CwUA7Hu8h5oscQPAwjTweCYdOx56pdgK4Dz77xQegU
	 klr8xUub1lA2hHeaJXrki1FkDucrH6AuADEnyec/2PX7GDoILjbQZ79UAMpLKfn3vpi1v
	 U/d+hYVXDBju/W+blap4J4zQ5bUaxpEBmjcivXC64NEkrEuxh1q/RqnzkrpycaTuQFDPE
	 zdbNubCVcwaByWJHyqGZrsMr6nIBs+535AWvMuEzD70SgQiIFdoH4xnQor4179/IJwg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oRwUZBgE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795938154;
	bh=dwyguUknTp3rv4KUoebqa8v8KJ/vqfjQMLB1iiIBUgY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Qv2GEUtu3T+R3bvgB9mYWAiWvddpBbN7+rYjc5RKGslQcQ7419Oll4Y6iyVeIzbLf
	 na+O/TA50RNmR/8FulD9wOxab/w0Q+oh8NmtWfTlCjBXWnFm5gALC+CnFaOckiE23H
	 b4p25BAZ8Df0eyPxZH9lhAT13+oFQX8NRNVHaRr2LIKvkq6rOf57AU9itOXfzLoWFF
	 jFgRRlBCGVX6HIgtFephlcIC2DL/lPgP+we0ZPRi8Vd1YB+M6zdxcGIL9MADEiM6y1
	 GnoRkYwbfvI5KP151ms1Ot8KiHqaQRCyhNomKCE+BA16GdvxmSaK/Cik+6v+rIyjRY
	 ol2qLMZ2ik9oA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5D5860615;
	Sun, 29 Nov 2026 07:42:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0600626D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 07:42:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EBE6C60615
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 07:42:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4rH3HbJUHRe5 for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 07:42:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E69B66060E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com;
 envelope-from=dmitrii.vaniushin@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=oRwUZBgE
Received: from mail-ot1-x335.google.com (mail-ot1-x335.google.com
 [IPv6:2607:f8b0:4864:20::335])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E69B66060E
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 07:42:31 +0000 (UTC)
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-86210f31496so5088948a34.2
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 23:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795938150; x=1796542950;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dwyguUknTp3rv4KUoebqa8v8KJ/vqfjQMLB1iiIBUgY=;
 b=oRwUZBgEkaTnjfiPSlCHdW1EJpGF0FrInmEj37e3euE6oE6dnYkK5YC4rE0J5SE9jX
 sCrzBewL6o+nHq04cmmLWYR0aAWo+qYjIfIBJk4wVoNF6X2DamT7ftm30/W8HefqJGn0
 04oKYv7cuDWbcAm5BSMk8psSNagRFU3X+zzAzz4tvr6EHcp4znIiT+tgL37o8sgU7dr/
 9nAOO69ESouhNRgKAy7Gy28bD5C1SdONZWwRe9N+pIHKcHjt/IG5wBQEXVDX6R7Wltbk
 hdE35DhjQL4QY1Z8CjwxiG4J+hJcDS17CLPLC8vSvtuSXpUs1+g87MSDYEHPBGxbuKuc
 Nfpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795938150; x=1796542950;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dwyguUknTp3rv4KUoebqa8v8KJ/vqfjQMLB1iiIBUgY=;
 b=2gE5fNHPeatsmUM+Yg/TF4MUQ/vdJNkm8y6AneZbaHGFk2ffUdwLaq2jB+HOLOCdrj
 GlvKdzGpe6TuebGn9zgGRqZTqvWE7u0zWWL0prZkqZOJcSN1CxvUO4FiFvQIkO3aJGvG
 6cP+dbTONWPjbZi72bBpMB60LkgL8P93W5saHV6t3jGT+wA1LcqkWrxpBO6QruNVeDWZ
 UhCucRGsoXK7HBq0WqNjQMBUxpHmLpyyy0DvkRQE1cxwWMP5SUFV3FoB33oDCm5cqArK
 1Axl2m+xxbBpIB9SECcoEHMPKM8ElKHIkjZCB60GRZVwh0H47SMwQUOXEcy/40AXbCQo
 iYfQ==
X-Gm-Message-State: APuU4Z+oCHEh/1dYniWj6wTC3sddmOYLbKYPiIduTcgW+nG0RcsJ+gzd
 S4HyTji3bitjozupyJYJl/KYsK400zF3FLqbiMCeT1q5XKNAY1/lBPBXk4sGzE5hGuibqJ7lm9q
 bS1JSZX5v2GZTCj2w4BAJjUwxhtr+6tY=
X-Gm-Gg: AZFdTZdJfJtzoqY7SglSEd5kv4cxC0gANzYt+LOJHYyvdOkZiN0eQzgFYQdGeJYBlxo
 ervJJK2XMpir8ARm9RJXWxnAJg4UAzKJG5Qsu8Uagqgmjh9pWdxoQwDAj44oyZqJ+EJrdFVoxsA
 x1EIQp1I1qqAX5ZBP2gBP8I+IpTxgJ4GRhtYnwnsxU9sVwHmGupdrejCXPAvV87Z5Glai8FLBJt
 D//dLlVgsULkPXO3+0ZQR/uIQhXPN7AN0nfSM8LRfYSG/EjPLO7oYriUe8SkTq+pOGaLLFsGPvF
 ygcRP88sAyR49j30z9u67BrgpF8Txrlpx1nYm4EdZIwel5uQ1TIgrfo//AM3yuSrzRyg2HDn2Bf
 iPaCCPqo3qFqmtWeqW3UlefgHfeJBPks+fnR7dWLL+4rBTsoMOoIUjeA=
X-Received: by 2002:a05:6808:c3d2:b0:4e9:3412:14ac with SMTP id
 5614622812f47-57a0af3421bmr31959407b6e.33.1795938150632; Sat, 28 Nov 2026
 23:42:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAHyrWCPZoVKBKJHR4uHkbGzo9f02UADdbXACemFGroSeZRxBZQ@mail.gmail.com>
 <20261129011334-GKC27669@kernel.org>
In-Reply-To: <20261129011334-GKC27669@kernel.org>
From: Dmitrii Vaniushin <dmitrii.vaniushin@gmail.com>
Date: Sun, 29 Nov 2026 10:42:19 +0300
X-Gm-Features: Aa3M54qjBJ5xNXU4c-PLQcwhffPp5_JkvYTWMZiR876tDGjYp8agcJmFAzS_nyY
Message-ID: <CAHyrWCN_wHcmnYzs6JTcqP3gyCXQN=ZdAq0AMKz6QCTzV_04PA@mail.gmail.com>
Subject: Re: SpacemiT K1 SoC watchdog support
To: Yixun Lan <dlan@kernel.org>
Cc: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io, 
 eric.chung@riscstar.com, alan.tseng.cs@gmail.com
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yixun,

Thank you!
It looks like SoC watchdog was not upstreamed to mainline Linux as
well, so I'll start from there.
And after it's approved in Linux, I'll port it to U-Boot.

>Also, I'm interested in adding reset support, so able to
>execute 'reset' command in console. Last time I checked,
>it didn't work..

I'll check the reset afterwards.

Regards,
Dmitrii

On Sun, Nov 29, 2026 at 4:13=E2=80=AFAM Yixun Lan <dlan@kernel.org> wrote:
>
> Hi Dmitrii,
>
> On 11:09 Sat 28 Nov     , Dmitrii Vaniushin wrote:
> > Hello!
> >
> > I would like to contribute to u-boot. As I have a Banana Pi BPI-F3
> > available, I was thinking about adding support for the SpacemiT K1 SoC
> > watchdog to mainline U-Boot, using the existing vendor implementation
> > as a reference.
> > https://github.com/spacemit-com/uboot-2022.10/blob/k1-bl-v2.2.y/drivers=
/watchdog/spacemit_wdt.c
> >
> > Is anyone already working on upstream watchdog support for the K1 or
> > K3? Would such a contribution be welcome?
> >
> I haven't seen anyone working on this, so much welcome!
>
> Also, I'm interested in adding reset support, so able to
> execute 'reset' command in console. Last time I checked,
> it didn't work..
>
> You can check the reset function once you added the watchdog
> driver. Another point, vendor implemented another reset driver
> via the PMIC hardware reset functionality.
>
> https://github.com/spacemit-com/uboot-2022.10/blob/c3b72c939319d1f379acfa=
7da13adbd331f83bdc/drivers/sysreset/sysreset_spacemit.c
>
> --
> Yixun Lan (dlan)
