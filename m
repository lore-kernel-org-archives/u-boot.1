Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D538A606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AXl6zJmi;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=MAXEVkw/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A774586696;
	Thu,  3 Dec 2026 17:20:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lW-SvhX9RG_L; Thu,  3 Dec 2026 17:20:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B5D40866CF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318443;
	b=ewv2/uiDV8eb/XCEfCTuistY+W1m8rvM16fLakrrPPtHxHoGIkpEtNngZmhEkveGWfjZ
	 9TeMBXlaFT1VffHvt2kpRTTuVWXaQHKrqyBFxQkDzuHux40ZTtlMGPktrhNkocVdtXrXs
	 fZM65TGf7kdfNSHQdu3Dn+McKPkbdqvdQwnfdRq8AiaEhhb+0LxQMq3WGGV6ZbYj0CuKm
	 OntXCiECOGnoeW17I+wylHregYhvyofm3NLt+96kwMCQ4u0ngxwTENrbaT2PCJnw+KAjx
	 ZbwAR2dcK0mWJ3zAOrvlIeqcaia+zGp+K3jF6D2Vcg9FT9xbe8uE7Ggg3ycoQBeZpAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318443;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1MWL5NloqnlQDVCX6MPawP996nCUGalKPNK4Hk9bGng=;
	b=cIdCKFlL6JLprNLFekyX37ZIv350Xf2Juqp4H/dys7GJIohxXVpqfvwDSeAaTy3KHtk3
	 gBUYp5pKOFSd6nfH4/bPsekN/AI0TMT9MOSW2zCbPFtW2ycxmArgUbUXMwF0h7ckMWWhe
	 m02dtI22J7Srw5qrNx/j1gZGyiCazt1SqoF9JF+gygTcN1tnbYW1NzjVivqN7qbgEuqVr
	 /K2bjfORnalux9yw4OjxLJ3aTPgwz3fcfPdvDtk6C5YFN3Z8XDCJ/d4hMKC8YgqwK4t3u
	 1sgScEfKtOGLOwDb0FOIOgwyBMMbhcwTQk9rX72hs66YNVHqZwFhLr8Nn+Zcwz1eksQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.tenstorrent.com;
	dkim=pass header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b="MAXEVkw/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318443;
	bh=1MWL5NloqnlQDVCX6MPawP996nCUGalKPNK4Hk9bGng=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AXl6zJmiqJ7qxgHK5Z1XCvpVJduYSiK2Vf6ZvsnLPYWNOugZ2VpUBW22xfsUK6DlF
	 cLnpWBi9F7KEIOME0OeMFTH/tNV73Ah/UmfsgQ2DrXZYvXWysnHAM36H4Dr/drmn/v
	 HXRCT2tt59NdFtqdao4uc0vAurL8LT4H1X9vFfbzUIkN8kbWHVyjD6mTBjlH231+jm
	 LW8LNSEhr4bXsmnPuTZIOKOz2wMEicAQlfe0sHuDefW4NyyOeFWN8MOaJ1nL6EpLjY
	 zYLR22zljNvMmDuaPf2AgM7Xifw78ZBHO22t+FjLFeuUainK8WiOVe1pCaibTDkmQR
	 BnbGTHzbz9YfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B5D40866CF;
	Thu,  3 Dec 2026 17:20:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D0EC8109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:20:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B948086696
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:20:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PiFAY_KJtwC1 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:20:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 35C0D867C5
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b134"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b134; helo=mail-yx1-xb134.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=MAXEVkw/
Received: from mail-yx1-xb134.google.com (mail-yx1-xb134.google.com
 [IPv6:2607:f8b0:4864:20::b134])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 35C0D867C5
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:20:39 +0000 (UTC)
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67bee1f693bso21524d50.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796318438; x=1796923238;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1MWL5NloqnlQDVCX6MPawP996nCUGalKPNK4Hk9bGng=;
 b=MAXEVkw/9aKD51Y8QI66ewZVuqjc4Ac9MrmKQGbHzqaPtOMxsBJSj4/eveHW0VJ0Er
 tYUZ0oBdsNMKgyKT3ZkDGmd4JGuy8uq+WIgkqQgXp2BXqdftA0MECFHxMGZUi4rivqY2
 4MV3hZ+VXxr70pDIpl5g0Zl6Hqqx5e/5E2ufOTiC+MvE8qaHOVW5xsxmLez2iwwZADaS
 I1RoOZDKdUDTtdAoJj5wJkletEZZv+TJEpO4F8cyta6mPEWBnuB2RapgX9zw26crKC63
 11tVwEspKeRpZKeGpWaox6tbAzBpT7angBcw3RBXVFdl9dQQ8wwviLbCQUcth9o0CUCK
 I8WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318438; x=1796923238;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1MWL5NloqnlQDVCX6MPawP996nCUGalKPNK4Hk9bGng=;
 b=zhJ/skCMejv7tN9gr3jXWDfJi07IBYhl8hAxlToHr+CD4IWBis0JR96maNKghf3uur
 lUUT5tfutCTknDD7+Xy9dZU8XN1FKWh06CIuv4YO5xe7Dqbm9BvkcMXLKGfJfGbrMuCC
 X/QsZpyRZmfBAE8tsT14v2u8fzZVrKazeGjy1qyVJcG+NyxF7lnBXNRN6+aYqaqVCDkc
 s1rGRIF/KGK2/IyS8ZihaGBeG9IseBT3CexQ58LGd7AUKO0DF3N1++yCKBSLdk7fjNaP
 67C6HJJD4Ub4LCzLQHI3LXbFU15ysj++20iHSOzPdIH5WXu5mUBBDtPjkkyP/71YXWJA
 tACw==
X-Forwarded-Encrypted: i=1;
 AL+hErF7ivkPqSCP6xwc3rVnc+7kXQRg7R76I/jbU7Y5rPzgf35HFP94d6x3jektO3tnKf1AOKfogeM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8IDaV6OAhVNXctYMrCWVgycePJu6IWkOhZXXj6QbzbjFiXrmJj
 KTQb1OIy4S8+CQwwVg+Cq+WnzZx3qef2Yk8C+Je7+72cS+HjlAbi2tvzXE825YMIOGZ0Ya53CsA
 e4guriQHlxMArqZfJ+uFpT+B9aHgfh1tJRy0VztIe/w==
X-Gm-Gg: AZFdTZebo2iXksaeDJp0d8evN8E1v46KxGZ9ckrsKX01ib4wXt8lt+T7ptmNj8PO871
 /wIZOrQnz3fZJYOJHDP9Vqky4iosXBx7Su7YAw0DH6JGfyWRLp87KVyXpx/6RWH03CJPZACupzF
 X2Cn9Eym9JhdckL42c7EGaliihhZMC+8SxhLXnAchmZEpEtPIz+dQooo5z+UpCxH1GWCTjOKmEh
 PniNrnZgkFMQNZrZ4Czi08g9XHQLGYyNqIoSipMQnaziFwlBR5Q+HP5xr+mpPcoGqBx1GTX/GrY
 5aCEX1sA9hXiC92FEdLOEj+Xc1uIYxAN6MkDYA0vPymLP53bL++8JaFDi5iOn25Rfh+9nAp74Zc
 4cRARzPjA7aRV6xMAJSHa4KO14t2Hwtkc6JnKlIaRtXS0pOxtYuCm7SL4d2jkWY/vjLk=
X-Received: by 2002:a05:690e:1382:b0:67c:ba1:b6ab with SMTP id
 956f58d0204a3-67df42b4e8emr25459387d50.12.1796318438257; Thu, 03 Dec 2026
 09:20:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261107-mimsic_ipi-v1-0-c08bdd2bf482@oss.tenstorrent.com>
In-Reply-To: <20261107-mimsic_ipi-v1-0-c08bdd2bf482@oss.tenstorrent.com>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Thu, 3 Dec 2026 11:20:27 -0600
X-Gm-Features: Aa3M54psaq4EjsqRRJLktrH-cc3HDCQPSia1ty5nKJfaXgxXa_bLNeS5QKua9qs
Message-ID: <CAEev2e-NYw5CCGVHdiJxp-YzPi7NXoKsV61eCj2D4tFpaifY=A@mail.gmail.com>
Subject: Re: [PATCH 0/2] riscv: Add support for M-mode IPIs using IMSIC
To: Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Minda Chen <minda.chen@starfivetech.com>, 
 Hal Feng <hal.feng@starfivetech.com>, Tianrui Wei <tianrui-wei@outlook.com>, 
 Sean Anderson <seanga2@gmail.com>, Yixun Lan <dlan@kernel.org>, 
 Raymond Mao <raymond.mao@riscstar.com>, Michal Simek <michal.simek@amd.com>, 
 Guodong Xu <guodong@riscstar.com>, Hiago De Franco <hfranco@baylibre.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

On Sat, Nov 7, 2026 at 6:42=E2=80=AFPM Anirudh Srinivasan
<asrinivasan@oss.tenstorrent.com> wrote:
>
> U-boot currently supports M-mode IPIs using the ACLINT MSWI device. This
> series extends U-boot to support IPIs using the M-mode IMSIC present on
> chips implementing AIA. The ACLINT spec was never ratified [1][2]
> as chips with AIA use the M-IMSIC for IPIs instead of the ACLINT MSWI.
> One such example is Tenstorrent Atlantis, which does not implement the
> ACLINT MSWI.
>
> The IMSIC based IPI driver has been kept simple here and supports
> systems with contiugous hart IDs from 0 and a single IMSIC register
> region. While more complex IMSIC register layouts and hart ID numbering
> is possible (OpenSBI and Linux support these), existing hardware out
> there implementing AIA do not support these (Spacemit K3, Tenstorrent
> Atlantis and the QEMU Virt machine's default AIA config with a single
> socket).
>
> This series can be tested by enabling AIA in the riscv machine
> (-M virt,aia=3Daplic-imsic), switching qemu-riscv64_spl_defconfig to use
> M-IMSIC for IPIs like this
>
> sed -i 's/ACLINT_IPI/MIMSIC_IPI/g' arch/riscv/cpu/generic/Kconfig
>
> One question I had is whether I should add a new defconfig that tests
> this, so that it can be run in CI.
>
> [1] https://github.com/riscvarchive/riscv-aclint/blob/4e570bfd3201f2c09e5=
afd290b5091526b0f099a/riscv-aclint.adoc
> [2] https://lists.riscv.org/g/tech-aia/topic/connections_between_aia_and/=
107177435
>
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
> Anirudh Srinivasan (2):
>       riscv: move ACLINT MSWI based IPIs to separate Kconfig symbol
>       riscv: Add driver for M-mode IPIs using M-mode IMSIC
>
>  arch/riscv/Kconfig                   |  28 ++++++++++
>  arch/riscv/cpu/fu540/Kconfig         |   1 +
>  arch/riscv/cpu/fu740/Kconfig         |   1 +
>  arch/riscv/cpu/generic/Kconfig       |   2 +
>  arch/riscv/cpu/jh7110/Kconfig        |   1 +
>  arch/riscv/cpu/k1/Kconfig            |   2 +
>  arch/riscv/cpu/start.S               |  32 +++++++++++
>  arch/riscv/cpu/th1520/Kconfig        |   2 +
>  arch/riscv/include/asm/csr.h         |  11 ++++
>  arch/riscv/include/asm/global_data.h |   5 ++
>  arch/riscv/include/asm/syscon.h      |   1 +
>  arch/riscv/lib/Makefile              |   3 +-
>  arch/riscv/lib/mimsic_ipi.c          | 103 +++++++++++++++++++++++++++++=
++++++
>  board/openpiton/riscv64/Kconfig      |   1 +
>  board/sipeed/maix/Kconfig            |   1 +
>  15 files changed, 193 insertions(+), 1 deletion(-)
> ---
> base-commit: d1d45c926a571fb6c1e6d7105c280833646915ea
> change-id: 20261105-mimsic_ipi-d6df81eebbce

General ping on this series.
