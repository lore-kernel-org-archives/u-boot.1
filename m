Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A9B606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 22:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BS0vaGTB;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ne1uCWLh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 183FB40D75;
	Thu,  3 Dec 2026 22:28:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dS3jwPOuZRCp; Thu,  3 Dec 2026 22:28:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CE80240D4C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796336919;
	b=IkCUqQU1yQYkOgsp3mRFlC6lpcSx+cjidfwAZB9f5xr2CZoNLyiVj+T3TgVs4Xlrf9Wn
	 3pscWRcO7/ISgZLkGOdCeCt3aUIUkJYg7/KVauwlGqA6abmgKlF9gAufjmaidV5Nzd3Zw
	 jqgVcYArGw8jVpf8Px4uabRPIh26wnXY6b+KwRSuecdJST0TRAvT4PDm8a1eHVC/tPvHA
	 2g5ZF2YeD+9pUTuSOSZdG2FnAsC+3jFnZARuQo8ge7YoCCpdP6yLyeZD5dzmUsYpcDiTM
	 GnKZqbw1HuHuDeYg0eyPttwmlfm60ctrL8SLq855zspsYInZd6Jlx9A4By/N6kda9UQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796336919;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=3hSYWAOYqkhphKzkOucBePl/K3d6OrIQaLbBBX+PZwE=;
	b=sQEtWFKygE2RYiLPG28F5KgzuRnOdhYmZjcjowZAD97NqWehMQJxFgIocExoSZovjvR1
	 BIFUY7v9C6XC5+yTMO/sMXtLKOoDTeFrbgR4WESV+iukRFFhBqqqxr3bnAz0Vk7Y0BWUv
	 CdvypMMo+j+LrKpt4nNgsHgZRRHdN1k+PbJzFcBvaf5u3YOUSYMZDFsy1tKZWRO1EiTI4
	 iy+gjEOfVPCo/HlSNU70wdRQX5R0DwJNba9+QtdTyDJ7HdQnlnzrjdldRddpwi7RdV2f3
	 p2vmz1rwYZR6gC13l6wzwbWzCX9vCdJCheMkTyvey9fFoacvAwdtznKmRZ4NMXAz0WQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ne1uCWLh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796336918;
	bh=3hSYWAOYqkhphKzkOucBePl/K3d6OrIQaLbBBX+PZwE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BS0vaGTBh6BXU/rfWbAyo/l6BfMDq6bIB1IQQOzZFMyAepnaWjyF4GBW9kdH47ywA
	 BktBxHATPrI8KzoWipiIUr9SoewVYEl4FALugrqxQ+av96I23avE+Y0bXeJpo8zEWX
	 4lSRQr7A8NcaT7kpGCKJ98bZjh2hkfST+UFwj4EJR49OfmPcqyUVx1lNP4LDDshJlb
	 OPIgBPr+jXCN5ndqEpGQgPyL3yM5nUwJX4Hs5WFVGZeV5TGIy0FrYt8/SixAYl4SBm
	 V6PQAb8FBByiQwaPjHLgMGGRW4QrlcCz6ATHm/KLrF2mr5mKAvoJz7WRvKg+qimMXa
	 lIX7lVqQwBKLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE80240D4C;
	Thu,  3 Dec 2026 22:28:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id ED29D237
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:28:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D21BA40D4C
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:28:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5zBoC_htOvn2 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 22:28:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AF82240D03
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112d; helo=mail-yw1-x112d.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=ne1uCWLh
Received: from mail-yw1-x112d.google.com (mail-yw1-x112d.google.com
 [IPv6:2607:f8b0:4864:20::112d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AF82240D03
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:28:35 +0000 (UTC)
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b4c2da74c0so2057637b3.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 14:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796336914; x=1796941714;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3hSYWAOYqkhphKzkOucBePl/K3d6OrIQaLbBBX+PZwE=;
 b=ne1uCWLh2b551wqoAIGcH4dBCdrjjf6ecyvvaWaxL31IDhoESE2ADoZQYalQu64N/d
 5f8otE5NChmp4pCPaehBatpM9R+JMY9Q706HYHEjYCh8A69P8gbVuI468X2ISmQnWiu+
 qinLShdD4pVVSzdaiLDNIAFz1TsK/74MKBCDDj/1ZnV3l0/TTvXsAUVgXo90aoq6G7Nf
 dqDq0HjuDMUQYDk5rODm08aU77ZM9mApy4GO6cWiv4faK6CC/Sz996QsJhKpnBbQqRdv
 +2JLLxSzdmcUFRT0ITZzBVuF8x6f7J4PGTLiA15/TNRrzk4slnpuP2VwNAke8cfLKMA+
 oC/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796336914; x=1796941714;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3hSYWAOYqkhphKzkOucBePl/K3d6OrIQaLbBBX+PZwE=;
 b=lCXdV7PpRWw/EZZNhERP5t+9HD7TF3ASKp3i+5EmEKv4vuecPQ+tY764xAcTGgJTCc
 D5bqiKZA80TAj+TeSKRVe4ROFvVWmFdEspc7hEQ1CUEJgxlpzrTIXzXzk9qyN7OJbgTZ
 mwN8BVeYh6qPMTQI5Fb0OJKKD4IBohzQ8Wk+I29IHZ/PnzBAlALuDvKNPSyUJHBEhO2a
 5izkVp3Ovx55sCUlcaUYqrP6CZmxpMAmOgnBMgC8mIGJQcs5uHzBwQyX5XheECLJfnZw
 jNNWNu4yMwjYg2Mz8XeO90X96QZHDW5NYDKt7m1EG1Bz2c1ofRWSg33hexnM4OVUrpnb
 B/QA==
X-Forwarded-Encrypted: i=1;
 AL+hErHFzxI/F8NM4Y7ppiYlthdl33hX+jFcIQqLCFxLF45l1mVK/L3SB0jhCeK+jNggexClULkLOQM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9rVEa/svqnIb3TwzYv7N6KdO1u31kwocoIU1tvaLn4py8v9lHd
 6KlLx0ztHtqqyFf1ispRIN/GtmAzkG/YbWgWFvY2xmVlTzXmsUut+j7F8oKDhFV/shFjCREcByu
 6ILusp0qcBVXJG5zaBOBNJO7TSBjOT1AXYsWfJT9fKg==
X-Gm-Gg: AZFdTZdVZWR9zFd2/k7rZMqlH07M6Ssbboyp/8qO5u/3P+bIt8zAKU1wx5Gem1N2kq6
 T3LjvEOgLFNKYzTKtcM4XSG4yDniD0zEo3wmnPORJAv823XzB1ZrL9B/llw7mXQExS8lQsxMxzF
 OJaaSziLJycYvXaxIm12z87YmEsRgSHmHlhjExSXbzNtlCJ0kJted4O11xP6MXFjJHdd7haLgxQ
 BLiFyT0pV5tx1umma2AyB9IQp1/mDYWR+PovPMsKeGjqwzCSXpHrFkWzLleT5RlsG2sJGiKvp+m
 2HOIcLkbzVsLOrg4UevXmapdOB3pTh2inQgnVJJOAc8iyvHosbzw1bCslKilQevqg/WjEutS1/e
 DFPp+e2QScd1feZkpHoI1UF+Zv6RbJA4GZ91FTNfo+J0DEshvqTSDX8o/yESjcRiX5FF/ACO4k3
 CSGgiRkhsLUjEunJXhUwKrANp6Cy/cpskMRygSEsqTT5D3EYnKognLrNjcSyRCP8lJQQGTfgNVb
 Y8OeY5tLiQM2OYqphfp9p80QrFennCSSuPEEollO83RJRyq+MMuivQkyXGFKK/DRdU/J3fb7e0V
 CSbL6CS99HCooNunekVQX5VUXaZn2b2LZufeTqqbAgHBRusSYkHEBGes8nH7dwfi+O74m909+0O
 0uAsttNTZKEc/yH43ibE5tXNcaVD9x8GvZSnL/RKEZLOaBaQbfVDhNcnMnxvEA3xUPnnkG5RQoz
 NQ0/LGV9A6Tb4jRrhB2v9hh/1GpGsZA4HglGWN2nVwbtVbDV7BzkgjnTFlIA/6mnz+8aYq
X-Received: by 2002:a05:690c:6b83:b0:8b5:6331:7986 with SMTP id
 00721157ae682-8b660d67c2dmr1242507b3.42.1796336913605; Thu, 03 Dec 2026
 14:28:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125074122.1965495-1-ilias.apalodimas@linaro.org>
 <20261125074122.1965495-2-ilias.apalodimas@linaro.org>
 <3a263d76-c2fc-4e15-9f2c-7795bb27a6e0@cherry.de>
 <CALeDE9NaEmTqxPebzYWYcyT4sYq=s+PCet0mPKuRAUtKZG3CXQ@mail.gmail.com>
 <CAC_iWjLAkaU-r1r=f30rq1iRFFJ==TrUeqJoJ29LG1Eie3cyMQ@mail.gmail.com>
 <20261127184623.GP3176972@bill-the-cat>
In-Reply-To: <20261127184623.GP3176972@bill-the-cat>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Fri, 4 Dec 2026 00:27:57 +0200
X-Gm-Features: Aa3M54ophyfmBixSzC2h0w_Q52YKQy2Fhy-RpvbXn3zQLsNAhpNiqxKR3Z9ZYis
Message-ID: <CAC_iWjLoo1vvEGd-OCH2SMpVFfvTDL2eLTwEBcPAULN6fbtR8w@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: Add RELR relocs
To: Tom Rini <trini@konsulko.com>
Cc: Peter Robinson <pbrobinson@gmail.com>,
 Quentin Schulz <quentin.schulz@cherry.de>, 
 richard.henderson@linaro.org, casey.connolly@linaro.org, 
 u-boot@lists.u-boot-project.org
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom

On Fri, 27 Nov 2026 at 20:46, Tom Rini <trini@konsulko.com> wrote:
>
> On Thu, Nov 26, 2026 at 05:14:26PM +0200, Ilias Apalodimas wrote:
> > Hi both
> >
> > On Thu, 26 Nov 2026 at 14:48, Peter Robinson <pbrobinson@gmail.com> wrote:
> > >
> > >
> > >
> > > On Wed, 25 Nov 2026 at 17:20, Quentin Schulz <quentin.schulz@cherry.de> wrote:
> > >>
> > >> Hi Ilias,
> > >>
> > >> On 11/25/26 8:41 AM, Ilias Apalodimas wrote:
> > >> > Linking U-Boot with -pie emits an R_AARCH64_RELATIVE entry for every
> > >> > pointer that needs fixing up. Each Elf64_Rela entry is 24 bytes, so the
> > >> > .rela.dyn section ends up being quite large.
> > >> >
> > >> > Modern toolchains support packing relative relocations in RELR format
> > >> > via '-z pack-relative-relocs'. Instead of offset/info/addend tuples,
> > >> > RELR stores a stream of 64-bit words. An even word is the link-time
> > >> > address of a word to relocate and an odd word is a bitmap describing
> > >> > which of the 63 words following the previous address need relocating.
> > >> > The addend is the value already stored in the place.
> > >> >
> > >> > Compiling for QEMU with RELA vs RELR looks something like this:
> > >> >
> > >> > $~ readelf -SW u-boot  | grep relr
> > >> > [ 9] .relr.dyn         RELR            000000000016f970 170970 000960 08   A  0   0  8
> > >> > $~ readelf -SW u-boot.old  | grep rela
> > >> > [ 7] .rela.dyn         RELA            0000000000115110 116110 0184f8 18   A  0   0  8
> > >> >
> > >> > which is ~98% decrease in the space reloc entries need.
> > >> >
> > >> > So let's add a Kconfig option and teach U-Boot RELR.
> > >> > - pass '-z pack-relative-relocs' to the linker and add .relr.dyn
> > >> >    in the linker script and the objcopy'ed binary. relr.dyn is still
> > >> >    overlayed by .bss
> > >> > - skip checkarmreloc, since we now expect R_AARCH64_RELATIVE entries
> > >> >    to be packed in .rel*.dyn and older tools don't decode them
> > >> >    properly
> > >> > - process .relr.dyn in pie_fixup. It's worth noting that efi runtime
> > >> >    relocs, due to how ld emits RELR, are now packed in .relr.dyn and
> > >> >    efi_runtime_relocate() doesn't have to relocate anything.
> > >> >    A sideeffect is that we can't support  SetVirtualAddressMap and ConvertPointer
> > >> >    for EFI, but some architectures are already ommitting this call
> > >> >    (e.g Linux on arm64, openBSD doesn't call it at all). [0]
> > >> > - process .relr.dyn in relocate_code(). Note that the places are
> > >> >    link-time addresses, so we still need the link-to-copy offset to find
> > >> >    them, but the stored value has already been shifted to the run address
> > >> >    by pie_fixup, so it needs to be adjusted by the run-to-copy offset
> > >> >
> > >> > [0] EFI runtime services relocate themselves when the OS calls
> > >> > SetVirtualAddressMap, using the relocations between
> > >> > __efi_runtime_rel_start and __efi_runtime_rel_stop. Those are collected
> > >> > by the linker script from the .rela sections of the runtime code.
> > >> > RELR packing, however, is done by the linker as a last step and all
> > >> > relative relocations end up in a single .relr.dyn section for the entire
> > >> > image. There's no way to emit an equivalent __efi_runtime_relr_start
> > >> > marker for the runtime region, or emit RELA relocations for the EFI
> > >> > runtime, so stop advertising SetVirtualAddressMap and ConvertPointer
> > >> > in the EFI_RT_PROPERTIES_TABLE when RELR is enabled.
> > >> >
> > >>
> > >> 6.4% size reduction for u-boot.itb with RELR enabled on
> > >> tiger-rk3588_defconfig.
> > >>
> > >> $ aarch64-linux-gnu-ld --version
> > >> GNU ld version 2.47.20260726
> > >>
> > >> from Fedora 45.
> > >>
> > >> I reached U-Boot proper CLI, which I have been told is sufficient to
> > >> test this series, so:
> > >
> > >
> > > I agree with enabling this by default, it should be opt out if there's issues.
> > >
> > > Looking at various default toolchains across distros (thanks Claude) Ubuntu 22.04 LTS has gcc11/binutils 2.38, RHEL 9 is gcc11/binutils 2.35.2, Debian 12 is gcc12.2/binutils 2.40
> > >
> > > All have options for later versions so I think we should be fine to enable by default and error if the toolchain isn't new enough. The reality is a lot of users will be using old U-Boot if they're on ancient distros anyway.
> > >
> > >>
> > >> suggestion: make this transparent to the user
> > >>
> > >> We've talked about this in private but wanted to put it in writing so
> > >> it's available on the mailing list archive. I think it makes more sense
> > >> to always enable the option (if it's safe!), if the linker supports it.
> > >> According to
> > >> https://rfc.archlinux.page/0023-pack-relative-relocs/#motivation, that
> > >> is GNU ld 2.36 and LLVM 15. We can use the same mechanism as in the
> > >> kernel, c.f. CC_HAS_UBSAN_BOUNDS_STRICT with def_bool
> > >> $(cc-option,-fsanitize=bounds-strict).
> >
> > I don't think that's a good idea. You turn on an option that promises
> > to reduce the binary size. You compile but bercause you now made the
> > linker flags conditional the end user finds an *identical* binary
> > after enabling the option. I prefer breaking the build so users
> > understand that this relies on a newer linker. Whether they can update
> > it or not should not be our problem.
>
> So, we should be doing depends on LD_HAS_RELR_SUPPORT in the new options
> and LD_HAS_RELR_SUPPORT is def_bool ..., and then the new option can be
> default y.

Ok, I can change thayt

>
> > >> What I don't like about it is that if it's default off, nobody will turn
> > >> it on. If it's on and we force the option like in this patch, then
> > >> builds will fail on older toolchains. I bet most people don't know where
> > >> to get a newer toolchain than the one they have from their distro, or
> > >> how to install it so lots of headaches for people I guess. If we stay
> > >> with this solution here, is there a way to tell the user how to fix it
> > >> (either via a Make message, or at least a comment next to the places
> > >> where we set the flag?)
> >
> > There should be enough explanation in the commit message and Kconfig
> > option why this is not enabled by default.
> > TL;DR there are implications wrt to EFI if you enable RELR that do not
> > affect Linux for arm64, but Linux is not the only OS we boot. Since we
> > have it documented, I'd rather leave the option off, at least till the
> > EFI implications are gone.
>
> Are the EFI implications something we can / will resolve, or should we
> be asking the other OSes?

We can but it requires many more changes in the EFI subsystem.

>  Or, since the BSD folks do make it easy enough
> to try them out, should the pushback be on you to fire up an installer
> image or two? Or... is this something that won't blow up immediately and
> rather you'd have to do some non-trivial testing to confirm?

In theory (if the OS isn't buggy), nothing will blow up. When RELR is
enabled SetVirtualAddressMap is marked as unsupported. So worst case
is the OS will end up running without them. OS'es that avoid calling
it, just map RT servives 1:1 already and work fine
>
> --
> Tom

Cheers
/Ilias
