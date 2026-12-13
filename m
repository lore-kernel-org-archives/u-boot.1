Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440E7606A32C
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 08:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=reqqmSgU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tbOdh2uU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5ED7F60667;
	Sun, 13 Dec 2026 08:45:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CSMxhYldoLH3; Sun, 13 Dec 2026 08:45:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5173F6066D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797151522;
	b=BhRkMHIiyscg/kK7EapcNYuk22HG1PMhqSeeXpou7QcjCAdoeefZAtKDkHH/RUGGAW35
	 365G7D9tmlcLeSkhczdm+rTOFy1JvbnU6Y3Bj7pHLJ7FV6J7sRAMRXrbXta5xzSEHGuyH
	 rBthXvUM2Tf91Fb8zM16dB0hFNrHhw10Xn5xCPNTy1xRSyPT8xmo4yiSkNBtaXu+279+K
	 cxj+UfyTJDRINyLo/EvfSTXbfkHhJ5UyDbqfFk6im0e+EoLzGt/y0bQgLnBhJ0dKpCR9l
	 oL91YinYgCx9uOupVnRyQYdaRUplD48N0ibWw4ePbZeTZEcMI9m6ogTH+sQqv9km6Zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797151522;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=qKohChfjijU3QKl0tcaFegtwONg3r6eip1nHZLlg5Ic=;
	b=k1P0uUiU+bAlEOo64y6fhoO5pk5WvnX4dM2lB6ULIK5QUvRSbvffxgdwBch3PkYL9pSO
	 g4TDR2bzxI6RQYl/jLKpeOTg6zRpFNdacBGwDi9WB+dxmrrNnLi2XWbuatGrGH9eH1Psu
	 3DGx31rXt+pmeeMkpiwtcBAK7AlrbWzI5IKOg2xwSG2Yyjd3L9+wLGETt0xS5Q+RS0xhY
	 Jmv/zApIBCQimAHZH5WfWoKCZy4qmZf/8aQ7HVFS9+N12lphy+jiaxd5uj6k0A/PzNpT0
	 qUMcF4kHBO6PJlrOVZk93FkK5+TXEZUYEuRvdead+afStc9bcEEsFrlpgvhHtA2wqmA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797151522;
	bh=qKohChfjijU3QKl0tcaFegtwONg3r6eip1nHZLlg5Ic=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=reqqmSgU/wd7V9MXarD7PXzY4v0PNDxY63M8hRVEQad8y5L2ch38YN6o/MgRrCBKa
	 u3PAsE8CHcQ7NLSQIxXZ3vLtrTHhCXGR/lctumnXmXkdnBFO9yTbBbpl7C3aFqEscx
	 SY/OjonbRx4tmkRi+i19VZ2KUGJQ+ijkb/YcUciajtEsJCi7eW+hA8/Xea0kMzBjTJ
	 RyimjUzLc/dNW6qGNJTGBifcLFOv7clmG8ryabVjIsI1N/uz1hnHAuDz2twFJq9Vno
	 x3vgzIi9kOjBJtzLzFpPRI3218vvPQaTz5ym3QLn9ltG+mYdZSVSDNo7V6cyKcnKR0
	 QUS0Q+kYjoxmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5173F6066D;
	Sun, 13 Dec 2026 08:45:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2505E92E
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 08:45:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 168F880F6B
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 08:45:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KVwP3XUCwhgL for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 08:45:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9690C80F3C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62a; helo=mail-ej1-x62a.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=tbOdh2uU
Received: from mail-ej1-x62a.google.com (mail-ej1-x62a.google.com
 [IPv6:2a00:1450:4864:20::62a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9690C80F3C
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 08:45:18 +0000 (UTC)
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c55abbe80d3so402391666b.3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 00:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797151516; x=1797756316;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qKohChfjijU3QKl0tcaFegtwONg3r6eip1nHZLlg5Ic=;
 b=tbOdh2uUvsdtieDpwB+5akME9DTZzl56Dc7Zqpxk8xJW5h/vAElDfDvTSBA4yw+M1g
 cNJRi/R3vn0U1r+QILAHyXQnFeil/MEGLaEMp7Ev4+0fOH26FxKtJtsD4W5vt+IHutIc
 aiUZHWq1Rbor2HvK4edtHHjUXlgmThO6gZ/gKroPQqoLGiKfnGxmoxbsexswbzdzXitO
 ICE5G2q4BFZabjVRI/9fKf4cmFHgUKFBWGiCwbTl/e+k0wcqTlGhzGkME2p8Pry/fvUK
 CRx8rvB+JGHGQd6Nk7KsQT5D0BYy2nKqmNOb1IO3dHtRPOFzySvdiYTYvG9x8YwkHCcI
 dqdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797151516; x=1797756316;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qKohChfjijU3QKl0tcaFegtwONg3r6eip1nHZLlg5Ic=;
 b=AefGiFuPNUBJoMz3ZXp2Eq4i+ueyRV1h7HZidi7En6qLPRZPp0+o2OKAd52TomYl4r
 RH/3mGJDLFHYNLljHZi8lM15Fkul5uFp+exaBul3B9q1y381/KihUJx+R08RoeR0N6pG
 JiawmKOImgFTX3Z0R5mDlYBbvJRKCGlb3UmsLxgKfBsjCI2Mqhr54Ls1oSIl4hiOmu/1
 i3iHmI+hNN5SSFhuUXU5ZcCg/tnZXS42a7cc70IqCrK9FF1h2gGxTJ7zWtGg13ChIJ5l
 7b8hxA1X68tie/AnmZVw9EqzPgBF9iKd2vM88+dFkAi7sQEBaAcdw6//44tIK+tLoZcc
 DJnw==
X-Forwarded-Encrypted: i=1;
 AL+hErFHz64ZlCilEWb1o3P/pNH/tl1HRhtkRxKNNDCq9AFwnZBxzO8wM5FcKowgkpfJUqKmsZP/E48=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH4glgSCzwcMh1HC+QbmmOuxbzoy2/ydY7MlHOR4QUQY3UYiekC
 DbVgwIfxkDvpI7sdZ7k2Cyi5qPD3p8MvzMSA8odKmq5UTVAnNtoB4CconnNBS83Im1A1GACIZW7
 eS4eJecIhzYlTYUr2oEZavP83tCHpBUk=
X-Gm-Gg: AZFdTZfEq4ReJIJmFNJs5V6odBNkBx2A9IPCZpkJWpc42D3Q0F8IqQC71319lcfDPDb
 9rIrNWoAzhqORzOps1CG0/8YGk+mineXRsdRabjXxcb/Ou3Hfbgh99lzzyi62zCbq35M+YLLAXn
 xZoFLCFFzfT8UX6A+3cvjMMigOP+jQLojNArCHUQdY0n27A4MiypU2Au2OmIbY+dKBLOhN1QldP
 W8rf6M1RCYQmo4a1IYPz/3oWgR+bIAc6wIU+wVm58SnURnw88zFy33u1bauauYqNLE4XuH7MI3K
 mLdpV+tzYq+UKkE6sasv0jLWyy6LTVPSUKjYy5pwNn/JX9VMmGvln+Xxmml/mBgVqkh4IRy1krM
 d6xGLPgvkH9hRUQ3ao4AwuwdQDWyW/oXNspyY6w==
X-Received: by 2002:a17:906:d555:b0:c52:7180:8abf with SMTP id
 a640c23a62f3a-c55ede23f29mr201427166b.49.1797151516096; Sun, 13 Dec 2026
 00:45:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAC928Hbq3tLvM4kDKFoXaDaoToF3mGdbmFTSi5kM-yTm=9a8Vw@mail.gmail.com>
 <20261213025248.1783494-1-asai.6265@gmail.com>
In-Reply-To: <20261213025248.1783494-1-asai.6265@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sun, 13 Dec 2026 09:45:03 +0100
X-Gm-Features: Aa3M54pGi20_HkiviahulckAitboPNAko5p8cCcsQN_ybP1ikF_tHvrMO5AX0dc
Message-ID: <CAC928Hb5E0Gz=wHJM+Fypui4PPDLz=+eEdTRL=ZkgdHo2rSOEw@mail.gmail.com>
Subject: Re: [RESEND PATCH 0/2] ram: rk3399: Fix LPDDR4 tRFCab for
 high-density devices
To: Shigeaki Asai <asai.6265@gmail.com>
Cc: Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>, 
 Simon Glass <sjg@chromium.org>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, u-boot@lists.u-boot-project.org,
 Shigeaki Asai <y-asai.0816@docomonet.jp>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shigeaki,

Il giorno dom 13 dic 2026 alle ore 03:53 Shigeaki Asai ha scritto:
> Hi Massimo,
>
> On Sat, Dec 12, 2026, Massimo Pegorer wrote:
> > Thank you very much for pointing out the TF-A sources as reference to
> > help understanding the issue.
> > I had a look at them, but unfortunately I have some concerns. The main
> > one is that tRFC
> > values used by TF-A are in agreement with those in the DTSI:
> >
> > https://github.com/ARM-software/arm-trusted-firmware/blob/master/plat/rockchip/rk3399/drivers/dram/dram_spec_timing.c#L891-L893
> >
> > #define LPDDR4_TRFC_12GBIT (280) /* tRFC, 280ns(>=12Gb) */
> > #define LPDDR4_TRFC_6GBIT (180) /* 6Gb/8Gb 180ns */
> > #define LPDDR4_TRFC_4GBIT (130) /* 4Gb 130ns */
> >
> > Therefore it seems a deliberate choice by Rockchip (I have no idea why).
> > You would probably propose the patch and start the discussion in the
> > TF-A project,
> > based on their source code.
>
> Thanks for looking into the TF-A code.
>
> TF-A calculates the capacity treating a 16-bit wide device (i.e., one
> LPDDR4 channel) as a "die". For the ROCK 4C+, this results in 8Gb,
> leading to the selection of 180ns.
>
> However, according to JEDEC and Micron, 180ns applies only up to 4Gb
> per channel, while 8Gb per channel requires 280ns. It appears that the
> thresholds in TF-A are based on the capacity of a two-channel die, so
> the selected value is one step too short. Table 4 in the Micron
> datasheet specifies "8Gb per channel: 280ns" for this part number.
>
> As suggested, I have raised this as an issue in TF-A:
> https://github.com/TrustedFirmware-A/trusted-firmware-a/issues/201
>
> I will share their feedback here when I get it.
>
> > Moreover, without your patches, do you see any problem on 4C+ boards after
> > bootstrap? If, at runtime, on DDR frequency scaling, TF-A sets back 180 ns tRFC,
> > I would expect the boards to have further RAM problems.
>
> Without the patches, the ROCK 4C+ does not boot at all (SPL does not
> start), so I cannot check anything after boot.

Sorry I mistyped, I meant with your patches, not without them.

>
> On this board, DMC devfreq is not enabled (only the GPU is listed in
> /sys/class/devfreq/), so TF-A does not change the DDR frequency after
> boot and does not reprogram tRFC. LibreELEC runs without issues with
> the patched U-Boot.

Thanks, this answers to my previous question: if the DDR frequency
scaling is not enabled, the related TF-A code is never executed, of
course.

Regards,
Massimo

>
> > I am sorry that I can't help further with your patch, but I don't have enough
> > knowledge of the topic. Maybe Quentin can help. Kever is not active in the
> > mailing list since months and is no longer a custodian [1].
>
> Thank you for letting me know about Kever, and for taking the time to
> review this. I will wait for Quentin's review.
>
> Thanks,
> Shigeaki
