Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF48606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uNPO0+HN;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Ptcc9NQT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A4BF6084A;
	Thu, 10 Dec 2026 09:29:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8iEusCREqxlH; Thu, 10 Dec 2026 09:29:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 404C760821
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796894954;
	b=NJlIJcn+WJ0b+PI/jmddgL7L8nOw2zIkX5oSzHJHEy7mNLtMjSx7LTOTLJFdpM5tP9Oj
	 l3/fkOJlhKr9bjlfnnYS4gAbJDV4oLf8rto+9Ok0AxHRUamTV32/5I+kXkHzrtJPc6V/R
	 coYXZCSuFkvovoE6ZN+EEgEBsC49uqi+x1IBq9pGvv17EbHCvQGJpEFhD5v35B+WcJAhR
	 bnQ0YsrFnlB/qOUcT2aDJGJWVeVSDvovVrg9jJr8SReOtsBp/CH5enLKn6fpzhVdyV3yO
	 FVPkqvTkMde1P6E/sIMEYnhBerGP3CEYG0Y+KJl022qZIEmchT54vUXo/AsfBj2n9vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796894954;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=B1S1GyUiA5eyVqC9NhdC11x1t3nYZ15qkw8CA4b+vEg=;
	b=Bzeb1eRl7e1r7LYYEdutayh3k+YQASLYDrToltbFosFQ/NEP2Gy4Ocs4MS5w2BHZf1DE
	 EIUhgnUjOLTgKY+/t8ZR5q0JGfEh7u9NeZW9tDGHUEgsoKyGy8IHiTMl5wQof22p0CmKv
	 TppQWDWX90b2Kr3WI96Dq91m4Hw24UK97j+rwTMVvI2lFBB72BvLJtS9RaBsQnbdw4saY
	 CkWiIsIE8oFP6Sz+dlHvqeUSG9u7RLb6wUWSmLidxaHhu9GJlnpwNBqxqmEElwda8TWFD
	 miqIfEV9ToTQWFlDPRP0fG/z9p+w6wFHQlYvKfIbEKR+zqKwmH1+1xSdarRXo4WWf3A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Ptcc9NQT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796894954;
	bh=B1S1GyUiA5eyVqC9NhdC11x1t3nYZ15qkw8CA4b+vEg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uNPO0+HNiMMPDQ0zJHv9muoRXZYASVZVAzg6q1cGZRk4kA7eIojUS23zhyvGNcyxw
	 aPOIkYPdFSTuYDrTuxGAKjmXjSN0HLd5BrZNvu+Ce/uzVBdX28xAbUCdnxcvu1K5/9
	 TfxCCT6sgwWdENW8QltXgvzyjSZKICcjqqOzxyTNPJj/MPdPsci5f6bGPT//+9D+NE
	 sGVVykzvMQRKL9324UCzYiufesPoOMS231Qj4UHw2jpKjcKrFuC6tpaDSSF8oYgwmf
	 UFpfyCJquvNDPB9cpYXrHQe4+BAHEjpH0D8qsepGNEKQeAGS2kWD6fomN0FEEwlbdE
	 CaM6D2nVAZ/0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 404C760821;
	Thu, 10 Dec 2026 09:29:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E4217372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:29:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D636660821
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:29:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y_gktmjtQv8j for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:29:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C5DED605E8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=Ptcc9NQT
Received: from mail-pj1-x102f.google.com (mail-pj1-x102f.google.com
 [IPv6:2607:f8b0:4864:20::102f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C5DED605E8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:29:11 +0000 (UTC)
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b53db3d0a5so919211a91.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796894951; x=1797499751;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=B1S1GyUiA5eyVqC9NhdC11x1t3nYZ15qkw8CA4b+vEg=;
 b=Ptcc9NQTURcHUiPD89Ew7tFomK/WoWtN8iOuTLDiOgSI0JpyYfvt1owFsO3SZCGzbL
 8ohCXGvwr0J8bnHe1RTxT+esb6hhZU5PfXIZe31omHelU5efE/QD9RQyrobEjVRG8vw9
 YSVAKsqQXBtptI2gy+xkZVv3s5N+p1bPeLlZy0FmNl/3jRa3sd9ylB2KufDdQWyFCf0a
 rCc4xQsGcGfhbuGAua/IKh8GCMcjAdil+LZG0H8r6uILz9Icgqa47T0ddEOyCDskWTIo
 9rk5tTA6tIGPgGWbLjA3ECpL9j15bW0XIhNSq+TSe4FquDGJ1cdvxyD05rC5q8XTSyUO
 FD2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796894951; x=1797499751;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=B1S1GyUiA5eyVqC9NhdC11x1t3nYZ15qkw8CA4b+vEg=;
 b=aL5ipoT7FfsHeQWqMFBorX542eDupKRuwwrepnPz+2wcMARBvxuNBPmLfojJIGdTt0
 PY5N8weaDKwILEDhZ0D3J7LUQo0YJn7sYXSVXStGwLwHagVH+ds3wE1+wW/GW2l7BeWe
 kv/LqPHFK6rhpuMzJzYwU5aq81CIquYfs7mNBuRejS3qGOixFQenV9nzMbWLfbOfuB7z
 bcbhTrb1GpHtw9yuqm3TpsVLATqeaV44Y2HGkbVgjgl4QUtVd7dAjsb0w12mjNWQPrfm
 JEbWhFGP1k9FcXjmr+ki2KaL5uQV5IkzMVKVR78+ZC+dbvhOw1CNIk6vNmElEK5l6/vJ
 jsNw==
X-Forwarded-Encrypted: i=1;
 AL+hErHXZmZZplD3N7rPPNKKweYMsEcRK066N6KavR5rDcRs/zMmVQidZ0Fvc3MyHhTDCt2UBALkFPE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFAHZ3JKzojvr9kov6N8Tt9RqRhRUXnCCSd2WhLabRrVkvpNUvx
 Gyp56qsQHDnpoy+aR4DX0oZIDSbeswZLwINGhGVUA3R0/Qdv3Uw1N/47ez7WJlRO5js=
X-Gm-Gg: AZFdTZe5lqEHUiG4De7uB8ccZkc7SbS9EiofTeWEJDDVBtTBYaOw9ZdgKGQnBrxtZH0
 VDYgQRCaJxIbBXDLhiOS+lbFw5vvdVgOBKhXtoMhHnQDJOVdoBhREYY4/rD4CMs2zSO60Me2sDs
 aJWCt9dv9PCueUdBMhc+kQK4Mi0Zw8QHz4mijRkLPqbf/da/eE9Sczf4UZVkMyBxatQPX9t9a8j
 Jt1tBevOOkYfe1RD31fDBVAmYuE7daUwnv8mQX5mYGAW657YWwAJmxNbUFTPomdoy01NlzlpQz1
 LV77xV3M6XhgSBXLC1NU7AN6oUxuXveIbOu+hnmYb4TVa1gIWM6FwpGllm2GFHIFKa47pV+HDSe
 jva4bze0avNocJwATMth8pdfRB8LYL8c8FWQrooNcqfdF6fVkw5xB68mL5Ua/CTEm4yeqDWZyRh
 mpggMioyqLpzNvmKYxULuEHXs3IuMUAtfx9uVe2qECMYCRMSEibpzTPsKpB001ob3+JEUHxMnCL
 00Q2zPmwjIvanYzWPrHTyuaM4Tq590wsyHCqZPoJKfJTV0cFMNjrQr8hZIzGkbdWebEIbzPHUlp
 m56B4muYjAUlDYH9tARRJOJVT4XEC65JwIW8etcRrHQ5zQ==
X-Received: by 2002:a17:90b:2d48:b0:3b4:97f:8fc7 with SMTP id
 98e67ed59e1d1-3b86f6b85d7mr5774575a91.12.1796894950731; 
 Thu, 10 Dec 2026 01:29:10 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.202])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fc76ef70sm3478521b3a.46.2026.12.10.01.29.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:29:10 -0800 (PST)
Date: Thu, 10 Dec 2026 17:29:04 +0800
From: Leo Liang <leo.liang@sifive.com>
To: Indrek Kruusa <indrek.kruusa@gmail.com>
Cc: Tim Ouyang <tim609@andestech.com>, Yao Zi <me@ziyao.cc>,
 Tom Rini <trini@konsulko.com>, Han Gao <gaohan@iscas.ac.cn>,
 Kongyang Liu <seashell11234455@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Samuel Holland <samuel@sholland.org>,
 Andre Przywara <andre.przywara@arm.com>,
 Hiago De Franco <hfranco@baylibre.com>, E Shattow <e@freeshell.de>,
 Yixun Lan <dlan@kernel.org>, Raymond Mao <raymond.mao@riscstar.com>,
 Michal Simek <michal.simek@amd.com>,
 Charles Perry <charles.perry@microchip.com>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v2 0/4] riscv: consolidate the T-Head C9xx cache
 operations and CSRs
Message-ID: <axpw4Bx-xdz_wVpk@lliang-1876.localdomain>
References: <20261201223345.475507-1-indrek.kruusa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201223345.475507-1-indrek.kruusa@gmail.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 12:33:41AM +0200, Indrek Kruusa wrote:
> This series consolidates the T-Head C9xx cache operations and the
> machine-mode CSRs those ports use, and implements the whole-cache
> operations.  It is a prerequisite for the upcoming Allwinner D1/D1s
> support.
> 
> The whole-cache operations have an earlier version in Samuel Holland's
> d1-wip branch [1], reworked here for the in-tree ports.
> 
> CV1800B is covered by the same code: its U-Boot runs in S-mode, so only
> the instruction-based operations apply there.
> 
> Build tested for th1520_lpi4a, including the SPL link, and for
> milkv_duo.
> 
> [1] https://github.com/smaeul/u-boot/tree/d1-wip
> 
> Best regards,
> Indrek
> 
> Signed-off-by: Indrek Kruusa <indrek.kruusa@gmail.com>
> 
> Changes in v2:
> - split the cache operations by mechanism (Yao Zi)
> - move the CSR definitions verbatim (Junhui Liu), except for a
>   spelling fix in CSR_MHINT_TLB_BRAOD_DIS.
> - name the L2 option SYS_CACHE_THEAD_CMO_L2, matching the parent
>   option's form and making the dependency visible.
> - Link to v1: https://patch.msgid.link/20261124195237.692679-1-indrek.kruusa@gmail.com
> 
> base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
> 
> Indrek Kruusa (4):
>   riscv: thead: move the C9xx CSR definitions to a common header
>   riscv: thead: add the whole-cache and L2 operations
>   riscv: lib: add a weak default for invalidate_dcache_all()
>   riscv: thead: move the cache enable and disable operations to common
>     code
> 
>  arch/riscv/Kconfig                 | 15 ++++++-
>  arch/riscv/cpu/th1520/Kconfig      |  2 +
>  arch/riscv/cpu/th1520/Makefile     |  1 -
>  arch/riscv/cpu/th1520/cache.c      | 34 ----------------
>  arch/riscv/cpu/th1520/spl.c        | 49 +----------------------
>  arch/riscv/include/asm/thead_csr.h | 64 ++++++++++++++++++++++++++++++
>  arch/riscv/lib/Makefile            |  1 +
>  arch/riscv/lib/cache.c             |  4 ++
>  arch/riscv/lib/thead_cache.c       | 56 ++++++++++++++++++++++++++
>  arch/riscv/lib/thead_cmo.c         | 40 +++++++++++++++++++
>  10 files changed, 183 insertions(+), 83 deletions(-)
>  delete mode 100644 arch/riscv/cpu/th1520/cache.c
>  create mode 100644 arch/riscv/include/asm/thead_csr.h
>  create mode 100644 arch/riscv/lib/thead_cache.c

For the whole series,

Reviewed-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
