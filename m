Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F216606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=J2HeqlJt;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=CNAjNvtz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1C34F60BC2;
	Tue, 15 Dec 2026 13:19:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kscl3xNkMyuX; Tue, 15 Dec 2026 13:19:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6278760897
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340776;
	b=tah6hGfweLCqmxpIA8pFBNEfiM5yOtibQDJLpThROSmiY3wEO7vQvi+sM8vLK4fVl1ea
	 /33UeAITnsb0ZznsH91Met/FYrDm83whQ/ANx07oijpCrisLcLllfymAo87QHpuuzIxca
	 QnOmJ7gySWNv27y8SdGsid0WxDn4tBrL+n76rpy04siLBF4IW93SIOAiVSMFMyumZr41o
	 HF8/n1g3/hBNMt8rcSGXonGMhtHf+2Cg6p1LscwIWQPm76bhEchbaK0LbBqtqT8OUBjqq
	 cla+C25NjdqhOzxFEtZ0+TaogrbtEBoLkxD3bqRuZUa0rnQfun//kqwzYMEjIQonB0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340776;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qdxKK75dVzgKWCIql3rTjwoH4c+Jqqz2+XluDlugKRE=;
	b=Jf92nrAWddHHlGBupPG7YSFyoRSyIKsi+cYmGTZYnFQ3NzprGlJyOvPtBg7uBs6kwDdH
	 aDRtS0xRBETDhGLEH7TyrYrFMzhQKa2DQ8Ai3U0BRLO0CgU9Ejov1LmiyFHbDTgmic1KL
	 BO4Wx5aEV09Az9AS/eBLneyQtde8Zs+wPIGXPUBIKYipbcx5MLIN1r6NrCxTgQFgTKIEW
	 hFZG3HXlHR+IJF0yGH64iio/YoqQBxVgDc4wa09QfemhWhdB3aZ+hCT31BnOSuVQNQDqt
	 txnJFP4LEKXTKIOc1FYLfZE7/8YpdO5+GRLmv2zGsRxV/0WGl37+pf0QyqGyX3Ym66w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340776;
	bh=qdxKK75dVzgKWCIql3rTjwoH4c+Jqqz2+XluDlugKRE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J2HeqlJt7IsEkYUcNLIdyZTIjKyMq97QKAgCmHyGLHtOPgWFwmG0eLDjtVb1ihLVz
	 oFam0EJs8sfDZwrzJhCYTXInzB+DdS0y2h+Olr+rQrkkVFX8/dgwGtCsQJ588FK9CR
	 Kg5LQkuPS9wJEjYVZxKpdseI+YzXOi0aI+iSGjOqEYoZABF/s35xrZ0mIy6e+LOlB7
	 AeO+DHXNNUyNezuk8j4widy7fwidWNt1XGRqTpBFZDTf426B1O6s6HKEVkotGZIWUw
	 vc7BfLwz3m7Hb4PVHPOPPMwWuf2y7LD+7ZbrlVltyddVsPS1l4/MrIMD8mBD52hYQj
	 8zOZtxF1a1NnA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6278760897;
	Tue, 15 Dec 2026 13:19:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F33013C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 12:05:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4502B80F26
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 12:05:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SZlqWTnp4D3M for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 12:05:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 562BD80E0D
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=CNAjNvtz
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 562BD80E0D
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 12:05:53 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c516a574bffso120151666b.3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 04:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797336352; x=1797941152;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=qdxKK75dVzgKWCIql3rTjwoH4c+Jqqz2+XluDlugKRE=;
 b=CNAjNvtz0UfrQ2QToI8rI2eaRcP/aijEhyerNZm1JiEy23Dxf6rrzhcptcG4fQwE8E
 Hy+lq7aafQ0GbhY2lC2t2/EaqgEkHiaJa9KLuC5aX5fnrVJ4O4mbLeinKj3owRVwnjtt
 KR1PrsVrFs9zQmhmL/X72tgnTNf+C1l3ZlbW1toxbL5SLARo8LAfRUkz+LvuJwQANYdr
 QLnb04MnLf5soxVw3KXlu+eJDvrZPkF2jdvO/AZXxbDnv12oMOX6pfDMNOKTDPfsfOIF
 lMPcBqySiA+8XbKcMrcxAcVtaH9D7WFm4F5tHolgc+Ywe0JM12twLKmBMgmIa53fIxfV
 m0uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797336352; x=1797941152;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qdxKK75dVzgKWCIql3rTjwoH4c+Jqqz2+XluDlugKRE=;
 b=Pk27aC5Fykj3k6+27zd/91ImoB04c/vfosJyUuM8kpNyBz8R5JutpTgVUFc+pBrMfj
 4SZdiz4L2uDY2n9CfOOmDCtjcQdJBDx2oRwTjzmnymEjuv45thVFxQLX5XzfgmEJLLD9
 ar0B+kAuliJNi7vPkxvBmjyJq/To6IZmC4xulI5P1I9phXmogSgIECj82l5EJReWWdQU
 ENT8zhymHN2sl8jpiSSjcMF+Eoojw7SycvfOvkUkZQdtcLpv0txOIteUR73bmMxh3vzt
 25PGE5n+/qmrWuEcjwZtZFXxatMVHP/sojXnWpr3z9QscqiP/DQkwLcVd1cPM21lmY4h
 qjZQ==
X-Gm-Message-State: APuU4Z/VuPEf768veIwDXPfcFgH+jJyw1svl8Txwck78ofMVbYVzaGwD
 A0mLdf7QmtKsUlZOVjQ0+IUPnSdRIxHnRG4460+rmgE1M5WJmhWjVw6+Sb1U1rkRA9Hug2LGS7o
 KZmC40S8fj8UKlK+WzoCjIBZiAM1Bo+LsBC2bQGVTfw==
X-Gm-Gg: AZFdTZcYGwGrlRuJuwNG0uP7fi0aS1oG8rKPfiPSan2YFHOlKuSrfQtcg1Vl0RwY3Vw
 /MM6uObP5fFgxg/jyW5vj1y7MChRMMUm/madOWWndmowlwduKTfDLqxSLBC3Dbjvf2J4zckQgEp
 wTHRwEofLCJ0EAWJPwup6BS78GDZV6RRy4qvXqLw1d6PJ3BsFUTL0J70CU3YWXmGKDh9OQz0Zbd
 remrorspwnD+WHEWSDNUrCrOGtk+xm6q4a32h8Lr2No1bEn1GXwjsq36OVmJ4bM8q6fjyT3tnne
 LuyKF5ikztFDHK/xKBGLganh/3E0ftQF9eJjGbZ7kdEcKvE6zXstHynkm5Fn67kzthwUhW9anNx
 h58znJNsvNwFxjC1iDTpy8+LBF9neAZ7UtPSt815U2Nw8ml01GS+qYKPWuk4+jzTkrJ66noRw7M
 f/7wA0z1zUrtJ4Fqw=
X-Received: by 2002:a17:906:f51b:b0:c49:9383:a28 with SMTP id
 a640c23a62f3a-c55f39b6fd4mr590222366b.35.1797336351883; Tue, 15 Dec 2026
 04:05:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
In-Reply-To: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 15 Dec 2026 16:05:40 +0400
X-Gm-Features: Aa3M54rJtnpRxu-295tGBJ2CGV2XSlwvzhyY1vAZfotEBTCTQny2nkrbmvdnWXQ
Message-ID: <CAKTNdwGySnpAk7F8h5En_dQi8WN4zh82ndt9OECy7P_PZNVwmQ@mail.gmail.com>
Subject: Re: [PATCH v6 0/6] spl: ufs: add UFS boot support for Qualcomm
 Snapdragon in SPL
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>, 
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, 
 Johan Jonker <jbx6244@gmail.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 David Lechner <dlechner@baylibre.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Peng Fan <peng.fan@nxp.com>, Daniel Golle <daniel@makrotopia.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Martin Herren <sputnik@on-the-web.ch>, Julien Masson <jmasson@baylibre.com>, 
 =?UTF-8?B?SsO2cmcgU29tbWVy?= <joerg@jo-so.de>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Denis Mukhin <dmukhin@ford.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 15 Dec 2026 13:19:13 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Balaji,

On Tue, Dec 15, 2026 at 10:22=E2=80=AFAM Balaji Selvanathan
<balaji.selvanathan@oss.qualcomm.com> wrote:
>
> On Lemans EVK, XBL hands over to U-Boot SPL, which loads the
> TFA-OPTEE-U-Boot FIT image from a UFS partition. SPL_UFS_SUPPORT
> currently only works on the RK3576 boards, which load U-Boot from a
> fixed sector.
>
> This series renames SPL_UFS_SUPPORT to SPL_UFS, so the Makefiles can
> use CONFIG_$(PHASE_)UFS, and updates the RK3576 defconfigs and
> rk3576-u-boot.dtsi to match. It then builds the UFS/SCSI core in SPL
> whenever SPL_UFS is set, adds the Qualcomm UFS host controller and QMP
> PHY drivers for SPL, and lets the SPL UFS loader find U-Boot by
> partition name or number.
>
> This series does not depend on my other series. It is build tested on
> rock-4d-rk3576 and nanopi-m5-rk3576, the two existing SPL_UFS users.
>
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> ---

On the series as a whole, this is a welcome addition, but please make
sure to test it thoroughly, including weird partition numbers or
names, different counts of LUs provisioned on the UFS, etc. Please
also give special attention to the SPL simple malloc, whose free is a
no-op, so it leaks 16KiB memory for each GPT entry it walks through,
and the malloc arena is just 2MiB on the devices I use - so a single
pass of the partition lookup can use the whole of it up.

It failed for me in the very first test I threw at it: for every LU it
tries all 128 GPT slots, and each call leaks the 16KiB entry array
under the simple allocator, quickly exhausting all the 2MiB it has.

Best regards,
Alexey
