Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B65606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 11:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=havro+Wb;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=RdQBn5bt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 17D7380BB3;
	Mon, 28 Dec 2026 11:42:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AVgH_Y-0sVJP; Mon, 28 Dec 2026 11:42:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 02D3D80835
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798458133;
	b=hOzmPgrox3wdp1f2sEJjLJL9pTEGP0S1nUJ5yYyufnjvR8zew9FWdYsqFZ9Pc1S87Bf2
	 s5UvPsHfmJqI0S7z38kwrKJJ0yFxaq4lkJRZ2N1zci7cEs0viWu2ekTEsqV+f+IdMkaoS
	 lZ5/0Anq/xH77INBBegkJZ/RvTrvHznrfQH3dH9LUXUciYi0U150UBWSye9Bj7t7pI+Ky
	 UMQNZmsmVLVuV+queyVwVpgS4P6/c3Lal/LAO81uY2kmwgbfe8YJhhn61Md3rmQJwF0R2
	 8k4mswWah65JjtJIJvKxX4hqEZ0CWH18nPfzDTrk3IrpD5qiYBKcHAL6VQc8E7DHtlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798458133;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QB8Tx9GkZ/6ZdMLPUrPSjrN4tTGW9SOAQZZ/dZQVFxI=;
	b=Tpq+IvGeKnhp32vXQAetIGWSwq3+rMmTYlk6N08+qR8VcrYX2QGK2Z3sUgAZweAjK4+E
	 uUfubGZ+sQrMYSx1IzMaHAw7e+UQc7LCSXwixGIQrtlJqRhG2Ov7uE/b+k7QtVn5uMqaz
	 giT9q36InwtZCDsINZSYL46zEjl6sqw8Gz9EzC5SHrr/2evV/F7Asq892djyE/x6OeyRL
	 q2cnQbMvbi5/fCH0FkQIAxNaxMxB7QekF712Wz5meUZECEnmo8d/YFelRL42fWX+f9glZ
	 +ikSRuUkVlHBqckQtSmR/tI+EuwA9VkHIXj20bPT2KlKlc5j701w556uL2X+4SQ2B4g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798458133;
	bh=QB8Tx9GkZ/6ZdMLPUrPSjrN4tTGW9SOAQZZ/dZQVFxI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=havro+WbW1Fbp1iPx/92HRKPhDSRglt4LcxzGCuxH2MSahS25aQiJJJQ5MIgNT2n4
	 HfBTGaLgjXCTdpyLXm2k1fHQC64BP9C/lCTkyYFMPz/2eIgJJOreYVwxc2HInsKGX1
	 7HXTx5b9m+EsSfOC+bY3u0vxhtz8G0IB4k+wDTc/eWBEU6ECwV3Pc20g7VUg1lQGvA
	 qrONwBmj9zwnER+G7NyDq5ZzvhL7qxZzNTlUrOAh1mZIbX+3Uvui/Rk1osylhgXMtP
	 UEyAjtFXG/xEzPcaBX4xFmt0Hsqod/KaiTMWQaTUD7Q2u+q6uk7hKLEPMJji4ID4Tv
	 QhmtBT/JJVGow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 02D3D80835;
	Mon, 28 Dec 2026 11:42:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C6AC596F
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 11:42:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AC71F400A9
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 11:42:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hPJUy1TTPHLt for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 11:42:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 48C714008D
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b130"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b130; helo=mail-yx1-xb130.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=RdQBn5bt
Received: from mail-yx1-xb130.google.com (mail-yx1-xb130.google.com
 [IPv6:2607:f8b0:4864:20::b130])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 48C714008D
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 11:42:09 +0000 (UTC)
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-68253fd6136so763152d50.1
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 03:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1798458129; x=1799062929;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QB8Tx9GkZ/6ZdMLPUrPSjrN4tTGW9SOAQZZ/dZQVFxI=;
 b=RdQBn5btFUbMeVBxnmKKLcxgH0WHAO/GuTL2Yscd/aZW39SQ3uJ7sTL7R5yBXzwYLT
 S+fRJNWvzJMFfx3940NjM3zedF42D18g7SrDbnTLCDcvnIR3Kwcvg+zxBhM6f6TrH4lo
 l/Wn3y9CXVNhplZ4S8XOKTgYa0LgPEyGm4J9AiIX87U3mk3lqW9lTskIT2mBICZHkeyk
 W5Qiw78qPiQqNKRipaxPSuN9LuHWC+QHGePMyYj4CeQHJnPoy35JgyPIueEYKkNIhrhn
 x0us1hsV/8rkrvoRkLsBKhF853w9l3CAV1opCsNVv/j2eDzPciblwZcGT5dcTHNg58BS
 280w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798458129; x=1799062929;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QB8Tx9GkZ/6ZdMLPUrPSjrN4tTGW9SOAQZZ/dZQVFxI=;
 b=dyV1g7Rvxlkf3YjVGekLjm6th1kgLjxel94szzTUYTPE83vEPXv51pW61YGfVQ3jS3
 VsCHhn6AJ90NB+rrN9Dx0k7XvkfiblyyTOKQaZwblYKU75661Ap8xhdfbiqZ/tSumCzU
 KSn2nbklhQU1JIk8oTnWyoqsSxZjwrSq7taU9D9k7xrxkSTvYupiAmK3xkj5pFrxKjSM
 oUXsvpWsFJhiRNv7Lhx9YmtbVBypy/2hGWiFrmvMGnvGqiqzC6ACDAXm/WL3l9rxjn8Q
 CnW4+zbczr3nOSSVNRvGlVMoizV44lG+nZQbkqFZkg6n/PhXnCgoatI0xRiXIau7WLE/
 WEnw==
X-Forwarded-Encrypted: i=1;
 AL+hErG73qps6V8uyQn+9xbyXHnjQM55I9gXbBtZQgf37EjPIAlY2Z+pu0r+mc0uELQBqVQAlB1wrcE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHytxdxjaMT8p8whRwTZIDltckwYIPmZ6XZaN5NVnpLwCMbUwy1
 13fTd1MqZRxGcfYQ5sQXnKg0XCVkc9izH/9hdeP4H1FOB9XTC3BmL6UwoYZrQ0HLe1Tc22bJ5l+
 Iv23qQRWKJl0vokmcf6gjO/x8PnV9WSkKMfOG5UscjA==
X-Gm-Gg: AZFdTZdZMtR206n++P6vrznsbubEF3gXK9qVMkza0QzXhWVIVfGVoRkOL2PnbIkEDlL
 dB0rrSk27hm9/N0ThSi4cTsvugdsSjKIzXaBPncaVpd3osBeYZMzBeFqLFXTZJFXRpZf+JHAuBO
 +XF7YbncuskqLf0WckfCwpILIQHJE5+pbMuym/XXOr7DgsE76deivfYXw0cu5MqehxKnW9ogPtv
 fxCn9x2XA4/fG/OI1688xslFnkWxe0wJ/HSJxGewuowFYYjKTU7ihHPm1cApB3hfQ1vLx56xBDo
 8TfHFulZ4R2vVH/o047jAFeFJxy1H12E8p7oAVHyPrKT41PhSvqgA/BAs/gCIcXJ4MjhZLIlZfw
 LXduiPrOtcc0fOV4jAmIpR1Xrr84Eck5DKXmZmv0CBF1rRJ/nyXxPJmoYbD2q
X-Received: by 2002:a05:690e:4195:b0:67d:b1e1:f76b with SMTP id
 956f58d0204a3-6820eba7ffdmr3559006d50.99.1798458128700; Mon, 28 Dec 2026
 03:42:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-mimsic_maplic_fixup-v5-0-5d363ddeb328@oss.tenstorrent.com>
 <CAEev2e-nPjJqnv7txN9Jt5pppcZmPy08tWcFapNMvErHf9A6_w@mail.gmail.com>
 <ayq_UPn6A62bl-S_@pie>
In-Reply-To: <ayq_UPn6A62bl-S_@pie>
From: Leo Liang <leo.liang@sifive.com>
Date: Mon, 28 Dec 2026 19:41:58 +0800
X-Gm-Features: Aa3M54riKmTw0HEHfw44PzJBy0XpwnBUUHiQnvAD3PuBNUU5rWrEie7QSgSalVI
Message-ID: <CAC7DN2A5+LOy2K5KUqbMn1ArimBmMbZ=XrS3V5=UR0KATppRHw@mail.gmail.com>
Subject: Re: [PATCH v5 0/2] riscv: Add an FDT fixup for M-IMSIC/M-APLIC on AIA
 systems
To: Yao Zi <me@ziyao.cc>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Yixun Lan <dlan@kernel.org>, 
 Tim Ouyang <tim609@andestech.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Guodong Xu <guodong@riscstar.com>, 
 Raymond Mao <raymond.mao@riscstar.com>, Hiago De Franco <hfranco@baylibre.com>,
 Michal Simek <michal.simek@amd.com>, u-boot@lists.u-boot-project.org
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 2:20=E2=80=AFAM Yao Zi <me@ziyao.cc> wrote:
>
> On Mon, Dec 21, 2026 at 06:27:56PM -0600, Anirudh Srinivasan wrote:
> > Hi Yao/Leo/Yixun,
> >
> > On Wed, Dec 9, 2026 at 10:36=E2=80=AFAM Anirudh Srinivasan
> > <asrinivasan@oss.tenstorrent.com> wrote:
> > >
> > > This series adds an FDT fixup to have S-Mode U-Boot mark the
> > > M-IMSIC/M-APLIC nodes on AIA systems as reserved before passing the D=
T
> > > to the next stage. This fixup is behind a new Kconfig symbol
> > > (CONFIG_RISCV_AIA_FDT_FIXUP), disabled by default. This symbol is
> > > enabled for the spacemit k3.
> > >
> > > Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> > > ---
> > > Changes in v5:
> > > - Add a Kconfig symbol RISCV_AIA_FDT_FIXUP that the fixup is behind
> > > - Enable this symbol for spacemit k3 by default
> > > - Drop E's Reviewed-by because patch has changed a bit
> > > - Link to v4: https://patch.msgid.link/20261203-mimsic_maplic_fixup-v=
4-1-41acf30f9b68@oss.tenstorrent.com
> > >
> > > Changes in v4:
> > > - Mark nodes as reserved instead of disabled
> > > - Added blank lines for readability
> > > - Check if APLIC/IMSIC nodes are enabled before reserving them
> > > - Reorder node disabling blocks so that APLIC-only config is disabled=
 at the end
> > > - Checkpath warning about fdtdec_get_is_enabled() can be ignored as w=
e aren't modifying
> > > the live DT that u-boot is using
> > > - Link to v3: https://patch.msgid.link/20261119-mimsic_maplic_fixup-v=
3-1-e028e28fb958@oss.tenstorrent.com
> > >
> > > Changes in v3:
> > > - Reword commit title to say M-APLIC/M-IMSIC and drop references to M=
 Mode to avoid any confusion
> > > - Link to v2: https://patch.msgid.link/20261119-mimsic_maplic_fixup-v=
2-1-e29e04bf1b76@oss.tenstorrent.com
> > >
> > > Changes in v2:
> > > - Rename riscv_aia_mmode_aplic_imsic_fixup to riscv_aia_mimsic_maplic=
_fixup
> > > - Drop most references to OpenSBI/Linux in commit message and just us=
e M-mode/s-mode software
> > > - Link to v1: https://patch.msgid.link/20261118-mimsic_maplic_fixup-v=
1-1-52dea8f39779@oss.tenstorrent.com
> > >
> > > ---
> > > Anirudh Srinivasan (2):
> > >       riscv: Mark M-IMSIC and M-APLIC nodes as reserved in DT passed =
to next stage in S mode
> > >       riscv: spacemit: Enable AIA FDT fixups for k3
> > >
> > >  arch/riscv/Kconfig         |  9 +++++
> > >  arch/riscv/cpu/k3/Kconfig  |  1 +
> > >  arch/riscv/lib/fdt_fixup.c | 95 ++++++++++++++++++++++++++++++++++++=
++++++++++
> > >  3 files changed, 105 insertions(+)
> >
> > Since this patch is for the K3, I was wondering if Yixun could take it
> > via the spacemit tree.
> >
> > Could Yao or Leo Ack this if they think this okay?
>
> This makes sense, but I don't deal with pull requests thus cannot make a
> decision. Let's wait a bit for Leo to show up.
>
Hi Anirudh,

Sorry for the delay!
I am fine with Yixun taking this patchset through the spacemit tree!

Thanks! For the whole patchset,
Acked-by: Leo Yu-Chi Liang <leo.liang@sifive.com>

Best regards,
Leo

> > Regards
> > Anirudh Srinivasan
>
> --
> Thanks,
> Yao Zi
>
> Meow-mrrp-mrow, I'm a cat.
