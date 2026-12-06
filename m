Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA04606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 15:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YY2I1H4Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZbHC3ihy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9BC6A406BF;
	Sun,  6 Dec 2026 15:52:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kkxMy_jjXA5v; Sun,  6 Dec 2026 15:52:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C5B62406A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796572336;
	b=O5gjlVGjOhcJWshspis8FI2ewopNN2vq6RupbDYbe8E3kYgaqhQFQyAqiTC9o+DSy48C
	 Wx2teYnjdrAKNpOzzbmtrFhDRwxLjo5QRQ+ClziTTgE4nOTCTLQ2GpUxuIrkcWO2pc5Td
	 htw/RIPLmvJIyEvVlhV11SS4Zw4MJdVHDwp7ANzYR//tCywILrjbWHX8Q5zPgmBFo/upk
	 lY8uQ29V46vba1a57wefdfC5fjX5Rxg5b0AH9C0/9h05aUn/w3aB0W/QFBtThjZAQ9qP0
	 /vM+upy/kGaaqntD4Vih5p6VQypHS9y+G4616tRMj9yqmEGSUR8q9aASiJQ5k/SDrbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796572336;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=pWvbYkKZgY9EfWx4O//ScPQsPiDyeeJOTF351kS6+c0=;
	b=VcAm3Btv9uiXYCJTEwTqMcXkZpYVhmx+HQd+ZlCtnbE7qynCrZdKYg6pqco0AKoL+wGv
	 CK3k+eq8O7J10hJ+qwD8yLLp0XLkXhW/rAzfcFJ2YCn5RwRRTLtE8j2IT4pisBHbqEvEL
	 IUEUvOzgi7DcItPvSRtKgPLeaZwFnHz8RPb35xpJsq79k3Ii2U8RniwrVd0jwQ18xyyoW
	 zprgGth90uXe9eOegPUUGzhz2FEm9K7vVS5cQ9wyIrT6oUpnXjvc0gLAASTjxiDsRpJMr
	 7etzVdPi3x+Xb6I6DDcwd79/bHCKMrbus7azm+Ynudo/lXmoS3XBvh0DvFIyVfBXFyA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796572335;
	bh=pWvbYkKZgY9EfWx4O//ScPQsPiDyeeJOTF351kS6+c0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YY2I1H4Q0eGnb5CxOICZCvukXJC+BY+4OROC7SfELWHkekzrVhJIRjyKirTj2fdpM
	 hh8F+xEI584iN4SUTQkraR2xYULP4oiBDu2g9DK4DDABVle4Dm4ZEivIkwg3Nz01rh
	 SIPXgwz52PtG2y9rKa3OsSZwNsy+Em+OuY2iAl8AiByotC4h8Xjq5iK00bh0UXxJAP
	 xtO15t+yZNhFPWgti4aS/33p8lVV8AcfYqo2Iza0jj1SnjgsBXdh9yDxI+t0WcQZFQ
	 FqMU1dvRnZYZKUA33vvnkTyxtIWzVtgyijUQX/AspP2fF/swjkpeenOSqOD9V23Z3K
	 Z4BoKg3KhR7oA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C5B62406A4;
	Sun,  6 Dec 2026 15:52:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CC79736A
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 15:52:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B2A954006F
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 15:52:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TsJlJsIQsr2x for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 15:52:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 956A840024
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::130"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::130; helo=mail-lf1-x130.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ZbHC3ihy
Received: from mail-lf1-x130.google.com (mail-lf1-x130.google.com
 [IPv6:2a00:1450:4864:20::130])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 956A840024
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 15:52:12 +0000 (UTC)
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-5c39cf38c31so137253e87.3
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 07:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796572330; x=1797177130;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pWvbYkKZgY9EfWx4O//ScPQsPiDyeeJOTF351kS6+c0=;
 b=ZbHC3ihybjRT3W4JIoNE6AxJIPrWsDoSFLnidGva99b+H9JVpxb7L2jVxTdLpBhbov
 xiKev8ImF72NmO4Z5f4zqZIIZFTjZM0BQ8hKVk6tjkfjNIKAicBW6ouLUoI5sGNPPfif
 qCDH72/hllq3tGn/nQnlQd9CvsAWVfbIoXAamXYTPr+ODpN5/pNkbR8rij2ZhSY/Uza9
 gIvseLGcihSwImwwB/DPswgMU3yTeH4QKM/p+h7kZzgcpvstVLVXOKvTnzHOT3T4sLiY
 s4ocnncg7Mr4lA4RhIhFLYqmgxEUhFjOknYaeGhZzX9fXvA90EBdjIBLBAKaixifnEkF
 SjhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796572330; x=1797177130;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pWvbYkKZgY9EfWx4O//ScPQsPiDyeeJOTF351kS6+c0=;
 b=sr1zF7qmJjT3eVptnvaKxo8gYGq/LraagfrbBPvoXt1pq/aD5eaCdd9Y02mWjUDKIc
 wCS+ftf/j/ruMiSJkD3RXpJrwh8paDjD0Bny9IwT/pVqFDQRAVYiFvO+eWcUyaIiU/we
 6+e3GZuZVQmB9khBEGPmCpnaX2qB5gMQAR4u0yX4P7nQPWCqNxDTEh47WSprcugInaQt
 gXv2rVJvU9X2gsB9lRcg/8DXGkih5plqZoFb2mZfvF0W0gxprFdhhhj+fsS6zi4ghnvy
 7edixMFNhlFEJMiZwsm9X+433NV2+SVYveEnXkn2rkLtwtjFQjSZ3kebfe393dE3FRNW
 rSkA==
X-Forwarded-Encrypted: i=1;
 AL+hErG9rglJUDwQQg/f4+VxxVDX3HwM/tE4erFLwkfSM39rMWLB9BAnInTLKtOjimbQSKRHmxuuGp4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFxyhX43VEd/IO8Sg4ppr+9rpGE6iPWlWnUMtZEBltcBL6PCbO6
 RnUCBJN0YXmUnSolhj619KLNKsBS93nNe+DAreffWKZHNOAkywv+3Oo/AbQYzISPQoFr6xY8v4b
 5AZ6cqRnl617IMQbzzdBwNoOJjGF3mMqAWw==
X-Gm-Gg: AZFdTZd+2taO2fQK+/xrnWGxf+y3UEIcZFrahYudfUexpcj8M0aLdd4f2mffBOJpVK5
 WKIjOcQHtzeYY67ppjj9xUYvvB+hZ0dYIb4vvowj/2fSPoUS+SR4jtA+Q1ge2RUJOLandoASAHq
 ZKwJSqTUh7RsZ6qJmrUAZ48E6vjAOOIoCIg/IcxbRgSD0q84XcDRs6Gep66CEX38Nf2nkgBa/nr
 Hcp5fxpOAuzoz2FWC76uZrgds+UhaenoytEch1yfLy5pS4TFqCR+MH4YAbtwJiFmyfAf+sxj60A
 u++ceHullku8L9jx48wXebPozhnDeaKU5bqVM4fg7rdoo8glYQBtcNQ9WDC70qtkx5eOthytSv6
 Vns/f0HjKuGWTLZZ99Fb2JBP7zDhiSHOe6BQCvp/BisLHWRX2lVSRbIfFNRjjrDeQpnPoVJN/2h
 QIEmda1wJNF7K3vlUS088+n4zN
X-Received: by 2002:a05:6512:2528:b0:5c3:6b7c:8d46 with SMTP id
 2adb3069b0e04-5c38617afa1mr1908285e87.26.1796572329849; Sun, 06 Dec 2026
 07:52:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-imx8mp-mipi-dsi-pd-v1-0-5f4fe604564f@mechasystems.com>
 <CAOMZO5Cq=KJO+GUaFeRW8t2_5ao80yJ2gq2dEasp+93ZnLMsxA@mail.gmail.com>
 <CAAPs2HSBf2_e26rFk130RhMJ7J-60DHL97o3jEdFB8YAwsAd7A@mail.gmail.com>
In-Reply-To: <CAAPs2HSBf2_e26rFk130RhMJ7J-60DHL97o3jEdFB8YAwsAd7A@mail.gmail.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Sun, 6 Dec 2026 12:51:58 -0300
X-Gm-Features: Aa3M54oiv1CQxUo1rSEkMKtZM6sC22TCR-eEl2e6gWIgkrZCOoL70QqdPbFyhHk
Message-ID: <CAOMZO5C2inZsYFd+quYkrLesoeeVdEo5sFRWjGo-oz9bWtUZkA@mail.gmail.com>
Subject: Re: [PATCH 0/3] imx8mp: enable LCDIF1 -> MIPI DSI clocks and power
 domains
To: Advait Dhamorikar <advaitd@mechasystems.com>
Cc: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, u-boot@lists.u-boot-project.org,
 Lukasz Majewski <lukma@nabladev.com>, Stefano Babic <sbabic@nabladev.com>,
 Tom Rini <trini@konsulko.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Marek Vasut <marex@nabladev.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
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

Hi Advait,

On Sun, Dec 6, 2026 at 2:30=E2=80=AFAM Advait Dhamorikar
<advaitd@mechasystems.com> wrote:

> Yes, we do plan to upstream the Mecha Comet.
>
> The panel driver is already on the list:
> https://lore.kernel.org/all/20261024060535.95010-1-advaitd@mechasystems.c=
om/
>
> Once Dario's DSIM series and the panel driver are merged, the display
> pipeline will be complete. We plan to send the Comet DT and board
> changes in the coming months.

It sounds good to me.

Please resend this series after all prerequisites land upstream.

Thanks
