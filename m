Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5AA8606A334
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 12:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rTP8IUt4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfIMNNC5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 96D4E405E8;
	Tue,  8 Dec 2026 12:10:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1GkwAR8aqaiI; Tue,  8 Dec 2026 12:10:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CD954405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796731853;
	b=CXp+htqZ4Y9+HHBg6jVlmD6q7FTF22hzKs2+z8EUfuJzXh/MQqxT8ULY6anqDV3cUtj5
	 8fqVCwMDluN3HIJG65+ENQqCOuZLGR+gRMiPFvmPHhC3g2cufU7fV6CDDjRdh5QvQFcyG
	 lO5q+eZfv4TXKAspc8aeNm/JfwZ/BI+agATCN56/iGTQ6IqFlWb3uCIK1Eu7xEFJqoZiU
	 Ew5PVO20ronrSbOj+uYId9LSJ6kk4dXWgIEDDLfx11A5eCeKjliAc2wvC6PvEYvgvXXKf
	 p5s5lXhbuVMjeYLifzO7fZjrexJ9iH5cj5dX8v+z7TTSUV3/D7wgL37RiZicKZHpwfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731853;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=xjLIG8HFJ+xevxfwb8Wicdy/HKk214TrepCfloNGf3A=;
	b=L5duyHNuG2X63dxqNutL2A/Z3LHZAuSn88D8Za7qj6W5o8nXj0csVxsy32PYvSCnEfY0
	 5Ojwf3NbcHkWFYlXllrnNrroNDydv3J4ru7QDp8kQJ2vB9v5QjgW7fppbj7rWVPOylGfE
	 bktIyqOSkwR0nxvRV6dxTUNthtnRNQCcsfE0vM2F4Ukl08i3Rod86+s9+OUg0RWSwfgzm
	 UbN30f3yYQujRh0irhml60i1Fq2oF7NBWqhNRwWUUepYYpmRmUxwyw4TpW9OdQogXbY1o
	 1dkJuT4cNXz1PUm1Zk15LtpGSkisbavtzOIJrVqrU/0DiZZy9zsM9xRbCONfT+yrbXw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796731852;
	bh=xjLIG8HFJ+xevxfwb8Wicdy/HKk214TrepCfloNGf3A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rTP8IUt4Yn2O7Unv3dsaHzpURmZRq8ewkdyxeHOEpIV99gB9xW7UlQ7LsDntWei8h
	 h/UNWhZI6WbP6E+r118JI5LmTRJAVjSFr3KWYZRnAJKhhFgaQAL1lkBkpwL3Jh+djd
	 vaRumCW17CjQRXhOnx412x4Z483nGlKnRi3FYU3kxrHWDxkgKC7LmPCM2YrmdAzYdj
	 QlaLpu/88TSbDn0G/J+t1EEvXklk5wU1EHkPeRiiUoGKK8yhKs7JmLAKLJz2GWyorj
	 r/0Jm5Qc8526T1LAWPDIagjh0/cQOUSg1gvPXF51pYVF9zLJAAN9Lg9r65UqsmSCm1
	 hLeyx0C4s06kA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CD954405D7;
	Tue,  8 Dec 2026 12:10:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 140E61C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 12:10:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EE17C80DB8
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 12:10:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xrqYw6uZ5_9Y for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 12:10:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D88CE80D98
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::636"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=vfIMNNC5
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com
 [IPv6:2a00:1450:4864:20::636])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D88CE80D98
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 12:10:48 +0000 (UTC)
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c50aaad19fbso527997066b.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 04:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796731847; x=1797336647;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xjLIG8HFJ+xevxfwb8Wicdy/HKk214TrepCfloNGf3A=;
 b=vfIMNNC5cdsjvMew/2I0vpNTYBi1mHIjht+yusBmv+uV8XzWMps7hv543FPst4GTQJ
 f7JfN33VNQE6ge2B/OtF9/7IrAR8EhJ4ZLC1EN11A0jRGN9U4KtAZNS04yc7KI9als/x
 RY+IuFnlQuI8Dg+z16/VChKTVaQ12p05yyo87LIOn2jbI2AHDLNpSRC8UNo4ruwNq/kV
 ridiJjHpgNVGmQxOJ7VA3WM+hS1YCte0w3ZQKUYghWX9Pc6IAPUJ7VH6rqCALAlYFqiP
 0tcmgB1JNNBshLdeuGpLke8ebH4BCHqN70jvPx871jiX1lvzAt3PGSFGavO1mC8/W4JN
 h0zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796731847; x=1797336647;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xjLIG8HFJ+xevxfwb8Wicdy/HKk214TrepCfloNGf3A=;
 b=zGuV4WNj7vNZ1oZtV19tiEYx6jcpPV0t6J7o5Wv/jgCQb0tNdYedGslaai1WfxES3N
 ylwXuz4yXft24gWT/9FCNHqzvMpA4ZS90HPTrwYqXZGDtN/zSAWmn3a57LkDoeQ6+BQP
 +o2128EO33DVqn7KOM0oLzkfR7Y0dAqwJSwK5G8ooLHs0weIJztKVuiYl74L2ZlD8iqC
 AMeSlwndkz/0ePcWAO9jRBVtr8wlwSDjls+Nte0r9VRn15WtbEmYrvoCamPm8xH8GeK7
 hLEIge4VfsFaPvtAVIdk6hQ0qtjpGWpN+aGaz8CoWHzK1AHPxSp1z61IjE6CiOnxJREv
 xSkg==
X-Forwarded-Encrypted: i=1;
 AL+hErEbXT8OE7Ofb3FrNnIftADWJdLBti9D22OYFawvapqLQEGjFbftcSCyobt6x5+16NpOmb2j0cc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/1c1DEBIXe3aSOxWRScd2aKy+RifE94XIuaHtg+VvhhTUDbZ1b
 N1HB4kGVCxzuCVsutLg1i6De4O+J5xeMa4Yz96GyGZksvtxG3IztuuSpqq6BN+90gBkhFb/wxye
 0F7mLdh8qVPIcA6MUkvj0MsOMaMuLW0M=
X-Gm-Gg: AZFdTZfYEaorWcFxNfl5x8h0Orqa9vtHWDD4Lr/9NW0XBdJWojeBHMatSQMWjEXBCzC
 XX02zoT+jddBxjinHPRjChBUhfhFOltsGFoUcveab/YXlvzuKawgKdT4b7tyWDaxGeIuFgKyOTd
 78IQ7dmwAS8uptDMV7wxjirfmBN18s3EIzxGjRF3ioA9SPCan5NHYJn5akQbFL0Y0PyXU9aL1zK
 a9E0xCUDpXf9k3OS5PX1gA/dQIBUNSsU1D5zwdHIyFYA1JKIGt52ctFaQiLjzZA6/ues6qlgJ1j
 nTyzoMf26pRa6tbYkznbZv+UNwpMykqiIGvqktaD8zKPxk+TpUETPvJsGk08vY26R/0+VoQZ+nZ
 x3itqfZFt9mJfT4tDh9delb5kIZs/wUU0gzaP
X-Received: by 2002:a17:907:ea5:b0:c52:5165:9f15 with SMTP id
 a640c23a62f3a-c5262522293mr889188866b.33.1796731846615; Tue, 08 Dec 2026
 04:10:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261101185441.755448-1-asai.6265@gmail.com>
In-Reply-To: <20261101185441.755448-1-asai.6265@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Tue, 8 Dec 2026 13:10:34 +0100
X-Gm-Features: Aa3M54qL7sAxhEuIJxJ6S0Sw9pbpSNVN5Sh4TEAaD9mJ8NUXd7AIyH_p8lRAd7o
Message-ID: <CAC928HYcetZN874F9HB+BN6voyqyXdM1CTLDT7Noi=5SSc05nw@mail.gmail.com>
Subject: Re: [RESEND PATCH 0/2] ram: rk3399: Fix LPDDR4 tRFCab for
 high-density devices
To: Shigeaki Asai <asai.6265@gmail.com>
Cc: Kever Yang <kever.yang@rock-chips.com>, Quentin Schulz <u-boot@0leil.net>, 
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shigeaki,

Il giorno dom 1 nov 2026 alle ore 22:06 Shigeaki Asai ha scritto:
> From: Shigeaki Asai <y-asai.0816@docomonet.jp>
>
> Resending, as the original posting was rejected by the mailing list
> (the sender's mail server was blocked by Spamhaus). No changes.
>
> Some ROCK 4C+ boards fail to boot with mainline U-Boot. TPL completes,
> but SPL never starts:
>
>   U-Boot TPL 2027.01-rc1-00126-g3401e006432a
>   ...
>   Channel 0: LPDDR4, 400MHz
>   BW=32 Col=10 Bk=8 CS0 Row=16 CS=1 Die BW=16 Size=2048MB
>   Channel 1: LPDDR4, 400MHz
>   BW=32 Col=10 Bk=8 CS0 Row=16 CS=1 Die BW=16 Size=2048MB
>   256B stride
>   lpddr4_set_rate: change freq to 800MHz 1, 0
>   Trying to boot from BOOTROM
>   Returning to boot ROM...
>   [SPL does not start]
>
> The cause is tRFCab in rk3399-sdram-lpddr4-100.dtsi, which is 180ns.

Is this information in the public domain? I mean, the RK3399 registers used to
configure tRFCab value, and how. Does it come from vendor U-Boot sources or any
document?

Thanks. Regards,
Massimo

> JEDEC requires 280ns for 8Gb per channel devices, which this board
> uses.
>
> This dtsi is shared by other RK3399 boards. Boards that boot today may
> still be out of spec: the ROCK 4SE boots with 180ns, but it reports
> MR8=0x10 (8Gb per channel), so it also needs 280ns.
>
> Patch 1 sets the default tRFCab to 380ns, which is valid for all
> densities. This alone fixes the ROCK 4C+.
> Patch 2 reads MR8 after DRAM init and selects the JEDEC value for the
> density, so smaller devices do not pay for the longer tRFCab.
>
> Tested on main (2027.01-rc1):
> - ROCK 4C+ (MT53E512M32D2NP): fails without the series, boots with
>   patch 1 alone and with both patches.
> - ROCK 4SE (MT53E512M32D4NQ): boots with and without the series.
>
> I could not test devices of 4Gb per channel or less, where patch 2
> selects 180ns. Testing on such boards would be appreciated.
>
> Shigeaki Asai (2):
>   ram: rk3399: Use the maximum LPDDR4 tRFCab as the default
>   ram: rk3399: Select LPDDR4 tRFCab from MR8 density
>
>  arch/arm/dts/rk3399-sdram-lpddr4-100.dtsi | 20 +++----
>  drivers/ram/rockchip/sdram_rk3399.c       | 64 +++++++++++++++++++++++
>  2 files changed, 74 insertions(+), 10 deletions(-)
>
> --
> 2.43.0
>
