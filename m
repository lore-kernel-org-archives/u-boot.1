Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABA3606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VtYq9LKV;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=L7xsR1iX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4604E605E8;
	Thu, 10 Dec 2026 09:27:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IfBQm3mxDSSO; Thu, 10 Dec 2026 09:27:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B865E60787
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796894821;
	b=aQmkzm+sJJiUq6ZRXpu3O4oUmNocdAc1eBR/g4VpVTDXrOROlv15brSj4f9V9tPxKny+
	 kV10kfOQFmb/wh+P51BRwoCk8WicMWErzNwsepuQRuMDsL4xORf2kibMIhQLjQ//DJjHd
	 yb+DZbf2tAqDUv6V5bVwCM1b7+WX9Hz3DRlN7LnRJ0pcOKkP4/4ETFddyt8MpZr0fDjJZ
	 gfTt1ab+/WPEUhaqW31aU83lF7OJF0KBZ2kF+IKtL7N8hK/tNJFu8CI4Ze1V+7ieddIYJ
	 RbS6f3+zMtdFpnO6kn/9xQLtG5Ad2XAiYfxoGlS7DHq48sB7w4LE3CzfnXh7H1Rp9Vw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796894821;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=iakLKjkwQbYn46g3ghFs9W0nRFZgtIvVm+RqLr+Qm/s=;
	b=nQ8HE9BeofxKy0k8swQoRWHFqun1b9kKkP88ViUus09kN1D8Sv69vSOCauWPnvFve9sz
	 ZyZtAu+NhpLyu+/XYgHY7xJmDp8O9NjXQB3HC1cNSLXZW7Gf6ArieOxHaJCnJqxfBGust
	 3LcQphwHQ7ho/ZlBzxBjied5vL7vw2xwKa36DiBeZpXAcdEPY6HGCvk54yz1kZyrkKgv7
	 Km030AkZoPxJ47YC3CP2nQOlCTT/bm1Z+5EO7ho+JJroKQt3r8HP6k41KjwUantQeTI+c
	 vMfKzmNY8QhoJmpDWz/Tizn77ugUqmdqgbGvLaIZ7uEcfpCDPPyDYJl9ovAJe9pHEAg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796894821;
	bh=iakLKjkwQbYn46g3ghFs9W0nRFZgtIvVm+RqLr+Qm/s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VtYq9LKVFABHmK+C9fMfzwNRxyP4SnEtwgd8omhfmjMGSyc27d7OJAIDS2o5SEODz
	 J+7THBetndBn8CtsbkY/LkBr1UHP2hNTypBKBTHNewrHKwyEnVNjm5qb9k11Wm1D4d
	 4/TnEDzBawXe8OPWlE1CWk7FpUJJTCSsy+n3B56Pw6TcqYcCEfiI7ubLLaw4mlylt8
	 P9cNPXpkTlrTJp5HtE+c7BN+1JeLr7VP8gWHh1cb68AeXvD1eIBUxyitzAGWQ6IT1P
	 rQf9dwq/99sIpiLdYeKWmVVGJv9OxWgqfTHewMQtlIPkfUD4Y1NMFgAqyKL2U2+Fxj
	 x7LDbKtbITGvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B865E60787;
	Thu, 10 Dec 2026 09:27:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D492E36A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:27:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BAEE9400BC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:27:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1gbCwcPI76cC for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:27:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 890ED40071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=L7xsR1iX
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com
 [IPv6:2607:f8b0:4864:20::632])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 890ED40071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:26:58 +0000 (UTC)
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f020d0169eso2049535ad.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796894818; x=1797499618;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iakLKjkwQbYn46g3ghFs9W0nRFZgtIvVm+RqLr+Qm/s=;
 b=L7xsR1iXVVQ8Rz9Eng54Bi77CAs9sYNNc9DjEOnNOyZm8DRuhRgKFTcUj1Ileu77Sb
 J5EGifVSY9cSnfwgfuC9oKewgQrlgb97wquK2UT2C5RzlO0t1sjxhKHsD+tIvvyltz+W
 TPoJ3BzyaavEnPou1UcYnZvDlmx/myZvNFBki2BnHMAVn++MS/r2xqqkSPzIBE/uT+el
 t8bnuWtWPS8QSz0O6oXvyfNxkWocdlGgvzHqcRJOzmB2PnZzTNw0u6y8iDWglZvr3CJr
 HQCdMMh17TZ4m1gbHhDQ754P16MSDVIEg+WY3UayOMOO3xEdk9GPV51Fam/cPc107p1v
 2wwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796894818; x=1797499618;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iakLKjkwQbYn46g3ghFs9W0nRFZgtIvVm+RqLr+Qm/s=;
 b=Emansbw0MKhBU05VgtYCiwfYpIww5qJjewBXUa+egafhFexsdOHJF9mL5kCf5lTF+m
 9V1qUY2u6w3OAHUSsEdwEVwA+odwCUO/eOx2IavkM9ctoZLR4wAi+rmxG6bkoTLbodRt
 vXoBG2RHXCCFUaWriWJblpqblKYtfmjzDxeO3Lg6mX1CTGSM4yEbgeiBvpdxRKa0aVgE
 DOKi1mlVsdwESiGsNF2eNvTXiD5aapO9mCHOT42wAdNDIi+bez1QOGWFMJru5QcM+JAN
 4sZU44ZElWS0LDMAvZgTQhHzO3AUvak28DZlF1Mo/P12waSeRt19avk9E8GX1wb03qmr
 uHzA==
X-Forwarded-Encrypted: i=1;
 AL+hErGlxxCnrjyCjvKKIaeig6Tvnik/RdM6LqpNcAC8cA/gTtEgK5LHHUZOjj4v6IFQr1TQLdRURLs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEjX9TttJZTrb4nuSKzrcccXli9hAVhIJX+1iXhL8FGbXqIYQRo
 lThHPFNmaVdTSsHkwJXJwiY/ycrpxwKENAL5AlP4j4FvwSx545Ske/w/v9G469D8rxI=
X-Gm-Gg: AZFdTZcw8S6XIo7fJ6+SxUCzp4pvA0JB7giAOCzaB7qxgP3FggySa9n4vF1ZCVYrokp
 mRh+3Kyf5hPdLWl12D39tYj2lsK8AFGHoINSP9w+yzNLVRRhbOSibvLHOqtgcB6pSlK4H9sNvW4
 cuhXXPrIpgJ/rHKOBjs3D7ARTbH7VrmFTXxEPkV3zgcrthM7xh2mzBnvQiADMXqzIdiLRKu6df5
 XbnuKwi1CA9FL/sn+g372q6Sb4w8UHKcHt+MINF3RlD6/E0pNwpe3Gc0nZ07teUVTqbzo5LL5jb
 OLSArcEj3PyoeNF7PiDcD7PnnH/4adV/9UX97cogZfFHx+lQ7A7NHvixUzKzduFqFKc1UN6OTEL
 L4tjL3YCaWGKnvTJmi2+LJZZAmxWjFBHDjYSdkff2hlFoVl39YduPBWm5AM5QfHTNzrEZG4ytGD
 DXxLcfdIVZanakR+c3XMBOEnxtGoHNXAszEtGav2MBUFtG0vRYjs4ZxtHSrYuzuS0Yi6FFPqVzV
 /WFRoPAAn8kqpMe2VbuictWIg8glYqZT7SIMR5RANoKwfw9bXtdibE7T9dhX0YZ6Lh3lECNMMQq
 o943zjNjYAO8Ma45iX/BltjYOk6CDzIFqv02nu9FtogUQ2oUTiTXDhtAkKa1ZIxlfFU=
X-Received: by 2002:a17:903:4410:b0:2e9:5714:6079 with SMTP id
 d9443c01a7336-2f42c43a86bmr59717515ad.31.1796894818307; 
 Thu, 10 Dec 2026 01:26:58 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.187])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3b571esm35577565ad.15.2026.12.10.01.26.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:26:57 -0800 (PST)
Date: Thu, 10 Dec 2026 17:26:52 +0800
From: Leo Liang <leo.liang@sifive.com>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org,
 Tim Ouyang <tim609@andestech.com>, Tom Rini <trini@konsulko.com>,
 Minda Chen <minda.chen@starfivetech.com>,
 Hal Feng <hal.feng@starfivetech.com>,
 Tianrui Wei <tianrui-wei@outlook.com>,
 Sean Anderson <seanga2@gmail.com>, Yixun Lan <dlan@kernel.org>,
 Raymond Mao <raymond.mao@riscstar.com>,
 Michal Simek <michal.simek@amd.com>, Guodong Xu <guodong@riscstar.com>,
 Hiago De Franco <hfranco@baylibre.com>
Subject: Re: [PATCH 0/2] riscv: Add support for M-mode IPIs using IMSIC
Message-ID: <axpwXNXMbGNbg6wM@lliang-1876.localdomain>
References: <20261107-mimsic_ipi-v1-0-c08bdd2bf482@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261107-mimsic_ipi-v1-0-c08bdd2bf482@oss.tenstorrent.com>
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 07, 2026 at 06:42:00PM -0600, Anirudh Srinivasan wrote:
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
> (-M virt,aia=aplic-imsic), switching qemu-riscv64_spl_defconfig to use
> M-IMSIC for IPIs like this
> 
> sed -i 's/ACLINT_IPI/MIMSIC_IPI/g' arch/riscv/cpu/generic/Kconfig 
> 
> One question I had is whether I should add a new defconfig that tests
> this, so that it can be run in CI.
> 
> [1] https://github.com/riscvarchive/riscv-aclint/blob/4e570bfd3201f2c09e5afd290b5091526b0f099a/riscv-aclint.adoc
> [2] https://lists.riscv.org/g/tech-aia/topic/connections_between_aia_and/107177435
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
>  arch/riscv/lib/mimsic_ipi.c          | 103 +++++++++++++++++++++++++++++++++++
>  board/openpiton/riscv64/Kconfig      |   1 +
>  board/sipeed/maix/Kconfig            |   1 +
>  15 files changed, 193 insertions(+), 1 deletion(-)
> ---
> base-commit: d1d45c926a571fb6c1e6d7105c280833646915ea
> change-id: 20261105-mimsic_ipi-d6df81eebbce
> 
> Best regards,
> --  
> Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

For the whole series,

Reviewed-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
