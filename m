Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC4D606A32D
	for <u-boot@archiver.kernel.org>; Sat, 28 Nov 2026 17:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fLA5d7Hr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LpfzTFrX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DB91C80D3D;
	Sat, 28 Nov 2026 17:48:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jRCSmk8I9Z8f; Sat, 28 Nov 2026 17:48:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 49B6380D2D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795888131;
	b=G3b59EhmIdEMe/BTl8wVlYShVzGVMyBi1Jnz9HGuojSf7oAEypGhS9qtkFf5EjI7JT1X
	 P2jrfjZO9N78n48l/LivSuv0TzLPBIOgNxFxWTCqE8fXcuHBkRdG1YDYoDEFaudnuvhvR
	 X/tfZJ56fNqs5xtq2fHIsgE71m4iPbYXWzhbrZ1HzQROKr3DL3hp4491ZfQBhZ7sH2nnH
	 TvikgOr37ljng9s2TWgD6LqQLmDdIVb7ZlzdottWuYH+gADMttR/hQkbMrIG+OI+SZTR7
	 fAASdthLBCY1h67rJ3bcrIoPSmygdmdQYDKlwt1hRCUauxHSqgdPqM3gowkvv4WfKuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795888131;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=iv+Sqkw8D/qo6tltzzx2iL8CNWW9EuexXoDJ4uYslE8=;
	b=gsiiEIlYzfy0hHBwZnYyw4lx8snA8U+40FcxKwnH98OflZPq0RLi/T4H5qVIiantRvCF
	 5/6hYqTuBhcAyjU3hbHKAnU/a+LhyCuO//8qtWUXLJtcDwatgPs7gSK+Ng+XP8VYVU/6L
	 pjo8ay0bY+tKoE4GZ5Br8F40Czs4ir4Zkz3a3hqWOSI9eR7VVvsMuZ7v2wFzJmCN8NVy4
	 d8dQAVohzHv035xowpYy+gWAubXzfL/PokHxWRtw0rINlZbUbLElyFfQjQbBtHP4CgEcN
	 FpSc3w1ZkxZrMcyF73AvtgytYcgPjVmakUNeJNXZQHbmdT2uABDuEo2+ikhDBMc8q6A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LpfzTFrX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795888131;
	bh=iv+Sqkw8D/qo6tltzzx2iL8CNWW9EuexXoDJ4uYslE8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fLA5d7Hro5Cb2P1KW3ICldeEqwkY/TykW+/moFNu9gg3RzaQNljvM0XuF4cBLcpIq
	 q0HG6i0IIbuba1AeTQUCb/gKbEsa6rD8koSXARGTW8jm1Qo9RoKaSQe7NhQL/nGJ8g
	 tQbLq0PiKqLAE2cEbaCgJFhmWn3AkgUWjvaNMFVHjacVNeJ1r5U53mFAZy1wmxyWIZ
	 BY+BM7xNETlXtFDVFpOdSSVyNPtdtyF3Isuw9WN41D3xVQjGFOTeZF+Qd/D5uLS9NI
	 kYkkRJTpNKkenpjqivd/ccbPezhhGZ0HHzIUoBpYMzi4IiN1bt1rFRh0L1E8hKnSpE
	 NfeXiZz0cpxHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 49B6380D2D;
	Sat, 28 Nov 2026 17:48:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A648D266
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 17:48:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8CF0080D2D
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 17:48:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ND_3y5MZR69i for <u-boot@lists.u-boot-project.org>;
 Sat, 28 Nov 2026 17:48:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BBA4880D2C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=dmitrii.vaniushin@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=LpfzTFrX
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BBA4880D2C
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 17:48:49 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-6b1afdf5196so3503840eaf.2
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 09:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795888128; x=1796492928;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iv+Sqkw8D/qo6tltzzx2iL8CNWW9EuexXoDJ4uYslE8=;
 b=LpfzTFrX7JW4VL3FHTi+Y0CKP32nFMxHN2y0ss2TgJZpVEP/eP6EZHyuAknA9dhfBR
 uL2uozwwHSSKZKlnQLAnyvu00pyhJBEFJSr9JAoYKC8C7dJDTIZBKRPahbCqmPUGudGf
 n9hn94dwhI+ZFS/C3MFfP222zGKtRS42SWsaIHQyxLQmrgovhYdJ2ukilRRWHwRQM1ev
 61Kpc8q6d17348pCRg6nT8v2KkVX7I/rzpYjmGMTdE4e3yeEy8eqbzaVtZ9DcYQOIZDu
 tpCaBw3L6q7xpgM+qXRrwVST072uVkDDvzh0fd5TjX4phz/d7UuI+nAx139nnCVekzra
 cKgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795888128; x=1796492928;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iv+Sqkw8D/qo6tltzzx2iL8CNWW9EuexXoDJ4uYslE8=;
 b=IT2rRg6XTsQqQkN4wze+kRs9+kpmaB/g+j5z9+3GGdID3DuOM53LeL9JTpPfETI9oY
 yVzkRdww+DqRE7ml2fCmV3Ym+6jg6E1/wFkUmGEsL+dSzjKWWxO6QbT3i2oaTKKyIk8P
 oAk9vUtq5jAK3i+X23bvTQ5P5xQW/V4GSpqqCq4XXys80oZPmz2UoO+zBNGGEPmHSbZv
 AQu9J6/dBAvQ2z9/sgE6fm/NgOtBpYyHd+BN1hPCV0P4xlJ7C9QVKwezh1d8Wk2GyTH6
 UJEXAVhXN3CL2bAx5gWvQw6yeUM2e0zWnaNF5A3wBivAkeuDYnuYzknnh0isom8lfKjj
 zzpw==
X-Gm-Message-State: APuU4Z8J8f22yTdH5S28Zkm7r0yBpW6AT9p6HJoGvI6bWRohup2LIHqI
 4h5B1lh0iRgLoJw11TnKNAt52CWri1JjZQWrQx+GDuJwwSgPTx3QV8j+yg0p0bpCYzqSVgD3Zwx
 p56qAw9ew/i3iYoie2ArRkGc/UwYo/Lo=
X-Gm-Gg: AZFdTZdemh2yRxZisouWhz2aw5jcFTBB9MG6wlQrM/dxcTjNHz1lJkUwJj98h+tSJM6
 fdeGdnAGhYyXNznLCjjymQ7XYf6yF1BpN8b+vfSGhpa2ZaCaFuBLnQAcLREscqqpK+3bvDMVbBW
 RkRcqeAeYooLt0GV8QzIXzJo5MdDM+e8Q+V6UdOxSjKY067WZeyEmEUDUA1QCy4IDuiOS2OG25F
 /gto9vaoZRYoVB/5Dhq13XoUhRRQ7us2lZ0gJ3YroHuQzClxQ653uMVVUJ5eJt92lgScj7dFcgj
 89KpvadQavf4+puF/u1B9PeMvVBUaxepo/e+0lmiJN8BcgnvxyRTzXkQ0uBeun6FOCFD+xDnz0J
 g2iFIgVRs6HZNZJYCiLBfNbnk7oedigfq8vRDL4zSQMknnc4vSQnKgls=
X-Received: by 2002:a05:6820:809:b0:702:dd8d:3177 with SMTP id
 006d021491bc7-71b39208ce6mr23524214eaf.9.1795888128267; Sat, 28 Nov 2026
 09:48:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAHyrWCPZoVKBKJHR4uHkbGzo9f02UADdbXACemFGroSeZRxBZQ@mail.gmail.com>
 <8c576549-beb3-4d12-b241-4923c7d67e90@freeshell.de>
In-Reply-To: <8c576549-beb3-4d12-b241-4923c7d67e90@freeshell.de>
From: Dmitrii Vaniushin <dmitrii.vaniushin@gmail.com>
Date: Sat, 28 Nov 2026 20:48:35 +0300
X-Gm-Features: Aa3M54qkrfAM3oJDJ_Wc1Hdpm-jB3mXPZOzpT-jLwS7o71ucIM-FFuksj2XI4Pg
Message-ID: <CAHyrWCMOhCneaB+gx1bidErkOUHe3W5Wp8if_NtUW+BWNKNs5Q@mail.gmail.com>
Subject: Re: SpacemiT K1 SoC watchdog support
To: E Shattow <e@freeshell.de>
Cc: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io, 
 eric.chung@riscstar.com, alan.tseng.cs@gmail.com, dlan@kernel.org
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, E!

Thank you for the pointers!

> If I may suggest something the FSL QSPI driver needs a refresh in
> U-Boot, and there are small changes to it in U-Boot that could be
> upstreamed to Linux. It should be helpful to do this and become familiar
> with U-Boot in this year (not 2022) :-)

I'll check what I can do in FSL QSPI driver.

Thank you very much,
Dmitrii
