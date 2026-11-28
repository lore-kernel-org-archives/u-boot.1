Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCDB606A31C
	for <u-boot@archiver.kernel.org>; Sat, 28 Nov 2026 22:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cxwXZNOa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQJ7TsRR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5065880D2C;
	Sat, 28 Nov 2026 22:29:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kq7sItTZrSCI; Sat, 28 Nov 2026 22:29:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7A93B80D36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795904962;
	b=iJ3hDV8OJH+tQaUNwP/u6edudqGfDNcaObLHBsY034lVc9ZZW2HS/++mYA2y8n3coQJm
	 irCc3Vo1pACBbaVuq1MkyYSnEVFKZmSPmzsXCV/WLGQh9m+L/o8XYiT8LGy/x4X78qA9S
	 zXTAmBDD+gFoVaDZbrAYGJT1qkOXdcs5Ecz5vuZi8N6NLRf49rYc3PMwdY6kyZjby90a1
	 fJzDFrCxJJUVbYHwwQLwL/nTc+iQCYbKlKk6vSUlLWh1t+TkLiV778A+Qhh98N7AC4kFm
	 72IJ7uus+1fTtBLeO/rpdiR3Da7BYgV4CxaCtylRp7MIRUoat5ZLHndG1XECDHQbNZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795904962;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DBxs9QrVL+ufrsri9FzlPnxpw6BPDE/17qPM/Cwxgrw=;
	b=H6HBelhtiWWgp9+8jR1ivJvJxJW9blbLiaCXMNjl4MVUicCJGxho05pI4uE5k/o9dW2E
	 OqPAj3aAOqCcwlMMuZRj1SRYFwQXMB1NyQlUdrUJ5LFSEKUyDLb7ZW6MuAyHVSN6bifvC
	 lYR+xO2MSV281ZTT7hnFYzwYgj3TAsy0sPvk4NGdamTwcau5wL2Q7Pj2qCRelRV9A72D7
	 o5QwI81amtotMSP7P2RQaATLNKlXfvYwnL6l3fAA2NJRJiVhE5iBt9ygCTkbD8cPC9Q4L
	 IUyJTgLIs0RKxjz1e725Hgb1nrFTKqlTh04Z1K1VojoBjUzRJjCh9z2ZgN6WTYoQKLQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795904962;
	bh=DBxs9QrVL+ufrsri9FzlPnxpw6BPDE/17qPM/Cwxgrw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cxwXZNOaXSlfaSSBGeekt0bjmwebrT1ZK7eWTLr6IEYp5xyhOt7rs+RoA6BLL9wjz
	 gsBXYnsfDD/atu5hklHh00wTt3uGmunoBZlolzd0QDPnx9s9Z4qwWbzT/ZOtw3lAIH
	 FzETGtEhsIBHbls0HTXxdRkaoBpoUywRtCkBeu928GOCHNS5oxytGuH4nW3XiHN2N6
	 ++HFOc8OqMB0ujbcEuOZt6pwwesKsAXbm+j4Sc99AzR158McmMGLctI1gvdgysIO/c
	 5HlkG0ANigAIVvoAxp5Ibw6UHu0H0Yrak75Wjf46vSvLx43bYqfD40lYcoYcaBLh0m
	 zQnqXg+MDZSjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A93B80D36;
	Sat, 28 Nov 2026 22:29:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B8F826D
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:29:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 517F240081
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:29:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WVgU5mNfg3B7 for <u-boot@lists.u-boot-project.org>;
 Sat, 28 Nov 2026 22:29:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7793B4005D
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=linusw@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=iQJ7TsRR
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7793B4005D
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:29:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 62165438E4
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:29:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4921F1F00893
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795904959;
 bh=DBxs9QrVL+ufrsri9FzlPnxpw6BPDE/17qPM/Cwxgrw=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc;
 b=iQJ7TsRRXvt+R4r/GzPWf93TcIG8KbhCtBsaSHSKKvjq3360eD+cgOUchTgc1u7xU
 xPZTeVrrUFiFibg/S0HakAYKvi+aRxm0PnfGEOAI1QS+3uGd0gNbAPx4nRThVojaEa
 BdBAXrRPiqj8oMORUfK2uQYme5KRsemA4gQOAJo3+/cqsOXsQEVZptQV/iiGK/SzTM
 aR0wsBUKzEcYkhjzTIL/Vy7pty8NTKUE6RwbCNbJPuogD4mZzwG/azH3hkuEUoMgrl
 fnIKg42cm+ii+8KnOtge0+oyYUycV52voEnQ3x01FIi59WeyCnLCSQiW7pSRA3ihH9
 cxHjkO4w7Uuuw==
Received: by mail-lf1-f41.google.com with SMTP id
 2adb3069b0e04-5be4fea434bso8792571e87.1
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 14:29:19 -0800 (PST)
X-Gm-Message-State: APuU4Z828a/LDUGNiiicKyRG13gu8rEWUbK1R1alVyn+17p71ik7UmbZ
 aCOvwcnzbhm2Xh+eXGjD5JgDA3dufet2FQrXeoF8Xu/8/ulaJEBEZJuAkZvSlgWfI+ZTx0+0c/R
 FOGcl3aEGitPBPkAW9vgQHgbFNTHAIiU=
X-Received: by 2002:a05:6512:350d:b0:5c3:371f:fb38 with SMTP id
 2adb3069b0e04-5c3371ffb71mr2075944e87.1.1795904958038; Sat, 28 Nov 2026
 14:29:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123-ux500-secondary-bootloader-ids-v1-1-a90bd12873cb@kernel.org>
 <awnFpMWwJnCAfgN4@linaro.org>
In-Reply-To: <awnFpMWwJnCAfgN4@linaro.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 28 Nov 2026 23:29:05 +0100
X-Gmail-Original-Message-ID: <CAD++jL=RHxa3u=jKoYb6HHG7+qjmy54+hfWuqc0F=iAyMQnKCg@mail.gmail.com>
X-Gm-Features: Aa3M54rqpT54_txkYsqrM80iOKN8qDALyeJ4mf28iobveCx-T1MrgeSlyIXlzoI
Message-ID: <CAD++jL=RHxa3u=jKoYb6HHG7+qjmy54+hfWuqc0F=iAyMQnKCg@mail.gmail.com>
Subject: Re: [PATCH] arm: stemmy: Recognize legacy Janice and Codina machine
 IDs
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Stefan Hansson <newbyte@postmarketos.org>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 7:02=E2=80=AFPM Stephan Gerhold
<stephan.gerhold@linaro.org> wrote:
> On Mon, Nov 23, 2026 at 10:17:42PM +0100, Linus Walleij wrote:

> > The stock Samsung secondary bootloader on Janice
> > passes machine ID 3294, Codina has similarly ID 3297.
> >
> > Some of the secondary IDs are already supported but apparently
> > I missed some.
> >
> > Fixes: 5d50adae908d ("arm: u8500: Package Stemmy device trees in FIT")
> > Signed-off-by: Linus Walleij <linusw@kernel.org>
>
> I can't find those in the downstream Linux kernel sources I have
> access to, but this could be some old firmware I guess?

All vendor kernels I have are imported into this git:
https://github.com/linusw/u8500

I requested some more from Samsung but sometimes they
forget to answer. Or get a panic because I ask for super old stuff,
dunno which...

I thought the "sec" variants are used when you boot the
secondary kernel since the devices have two kernels,
a primary and secondary? But I don't know if that makes
sense...

> Anyway, doesn't hurt to define them additionally:
>
> Acked-by: Stephan Gerhold <stephan.gerhold@linaro.org>

Thanks!
Linus Walleij
