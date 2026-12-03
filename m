Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B82C606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 22:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sQstizT7;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dkPOFFta
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 431AF86486;
	Thu,  3 Dec 2026 22:53:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PkamauajDFkA; Thu,  3 Dec 2026 22:53:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EB90885F17
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796338423;
	b=kVcDSDGZ8myiBsopC/aONUH5F7aqDaiwWRNcHjKR0TuPA83c8h99ORmJkuzSvSUHt0Fm
	 zxnmtNStdzAfi4pCorGvWN4v5itRcNFhWorJtjL5rRt8XfwrDig1p7HbS/lrHj/vIS3Fq
	 6Z0mYaPkSKP5ZY6BzmZeehoW08kwdKlc8X6CLyfRFqmEWm9jrbF9PAPw/OlPd2QjX/4GS
	 c82vzAk2timJmdYtb550OXrEWnAWKQ6mQFY7obpAREhPzbrScuEUodGRdMYSMb+ghIShg
	 +6OFWg0mx0uzpr7Nb2AhHJgWXYpY+3GYHSwk3S2rSiz18GXv4sk8ZGT7AnlpKqmBrjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796338423;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=zxXEJRg8lwMMk1uwB2iXdOWo4/UqC4i4N91YU9QMwpg=;
	b=JoDCvqi7/rbNNJ2sj58/EUMOBqMX8R1s1/4/3i7IHEUustPyKz6iqXwIs6StLOIBjXCy
	 nu1y7yL8KdSi9uGnRgejt7vBfhj62jUpajPyCU7UhRuDuJcWf8yG0nB1EIPpozVsAta0c
	 LJCcN5GsD+aQNh9N04D9w61FaGUxIGZyH0A2wqupN0OizBCuKDroRateI8DF7MySPjEh+
	 8RZOR30pcy/UCup3cbSw+XakTZduiOVnZQAVkPEpJGUyzph4dQXLvHZmVtvTlJfonaDPq
	 +QDQl939A4ecKiPFfywMaFl/PgIp6rntExEK6P9GCrDrZr/JRmitST/VVw6zllxMPZQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796338423;
	bh=zxXEJRg8lwMMk1uwB2iXdOWo4/UqC4i4N91YU9QMwpg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sQstizT7cfjvLi2GrP8F2S/v6g6fqLJpuFR24OcarcPc2OQGtGWE2D8Y0LY5EvXvX
	 8ilt8qqomv4S58FG0W0zS7cE771qwpD3ZdK0Cr6n5dnOtve23DjCHvQhrGe6xnHuwQ
	 AbZMN5C0+/UpSg9X5jTCpqvs2uNIS9IqRAu0voPLGaGx2y3vQ+yIT27HsB1zQ6+Qek
	 FDVZhgFyIejnpUbFxzAW2uyeakTchYY8e0vHhCe3jg+hflZKgvGN5BezEsDIFgUBld
	 NJQCW0K1WxuWwvCDmqHsqUZIop4ladsKPYo6CB/jmyLXqTtcxzxGW+dOgeNuCo3/sY
	 xYoeR2/gknl9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EB90885F17;
	Thu,  3 Dec 2026 22:53:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 712E9932
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:53:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6EC2D40107
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:53:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C3l5rDMBgW7j for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 22:53:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EF568400E3
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1129; helo=mail-yw1-x1129.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=dkPOFFta
Received: from mail-yw1-x1129.google.com (mail-yw1-x1129.google.com
 [IPv6:2607:f8b0:4864:20::1129])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EF568400E3
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:53:39 +0000 (UTC)
Received: by mail-yw1-x1129.google.com with SMTP id
 00721157ae682-8b315dd057bso2233397b3.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 14:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796338418; x=1796943218;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zxXEJRg8lwMMk1uwB2iXdOWo4/UqC4i4N91YU9QMwpg=;
 b=dkPOFFta69U0a2MAwPmhTh1p5C8qIC+zWkZDyhnXvUaOpAgnpYU6/NUbiSlvKxmVnd
 Xsgv2vVM3+9FKhSMXlM6Ey//7VPB+A/N/uvP5tzfclTi54Cg1kxZpD74b0VSxWfi3HGs
 wutkQxkMNxEUr3FHzTKKVwReksX3JFEhtmHAYZ3VD3fkXGpLtjYQRrPB58YgfBYKhzIj
 gu/YogqByNbUT1ve+URPp0Xwlo8L+/1WxtURwE4D5u6AVl5qVEyut66qBl/avpFnoBhP
 35bDHYdOLqWlPR1B1GsUl+KxaQo+/nJAyxhoiB3PnXhQVY9wLeSlrimoFO3L3rLmw9wV
 fo2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796338418; x=1796943218;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zxXEJRg8lwMMk1uwB2iXdOWo4/UqC4i4N91YU9QMwpg=;
 b=NMdOPmkG5/NvDidjE3XArTefroyuh1hPcdSHlz+69RX+TQ4Mt+ShUb78Yk96a5Ihw5
 /OoSO7gMlr0LVv9ApKQPl2aR0dxQ7w5c3LfzKlQUthUx/lb81UShmtoBRrkkET1fLw8i
 uwywZ89OAjCxIExaif8KWrV+28e7BARF0WqTbB4uV9Sk6uefzd1e3UlK6KGH72/28s+H
 w+EI9Ct/m+kI5qfsAwpBWa6kXAyD7RApqgAfDsYB/Y9h7bwL28O3988FRoML3F5EUOip
 Zl44HbceDRkk2/kn8g3aJ+vneOv/231cNLW0/fXoZ1n+iq7g3xmh0Qo9zO3hUTU8Wlc7
 UJ6w==
X-Forwarded-Encrypted: i=1;
 AL+hErFR93YCM64P5SiQAYYCpRXOUMiAatdxgvxE0YN9jHNOsWFLanZL3/v6VQ8EgUocUxtfM7bKfvg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9qLmcBUsE4u6rikCdSoBd+4xrarAfwKXeoCds9XlX64kFbzSYT
 YaedRletEt/n6UirPy1IurSorFUm+JTg0iE+sntjhGG/bpRG/3yT0BbJ2ZqOfZveRmKXS8feBaz
 HcSiAfVz2eC7E3TTdbB7j7otONOO3AI7KN3Le2htHAw==
X-Gm-Gg: AZFdTZdMc0KZBgbK2DYaSwICXtUH0oDSD4czsM6o26EFexWOHGL8z0E6OoOB1CHpa1w
 0fMpFk76SEYF36yOnffBperapFt4qeqne+9FDkmGfGE/WGK+olt2KFKfwdjSrmonu25wXUE4+XG
 jdwH061OY3kx+6RPQY6aW+AlBTVAsEBG5xsI8Btdd6mRhn5idG6jbgYhsJKXHqT6UMmj/nd1MaY
 dO3BgU2ZNKdCPb1LTN/oDE8xThX5ehxsYIhG68XKcO58hR5CLNfnquUbErh0z/cUuNPDvYctlHV
 dZKSwh/G/rM2ZkXSDshthzlgl9cK999DYaMxVKWt3UpNJpoyFzZpMialknf+zG0EUbl++RUhLmi
 Gi9f8wH9/6rf3IFeKKabSt38knYVQ8/TLMLuPtrCBCE0tJUMfvUgOYdzQZhYOwhWJ1kFIpy46dr
 jWzkA+GClh0P+aAeo5CIhs6FCKdySROCJORKDM0T6mluVs/Gr9L4yhD1YZZIKnTh9l27t2aAzk1
 3GYaUQZfZpNlJoibAzqHoysfuhaf74wWSJBZTU1N9h+caE8QWPfNbUAS79F7xCj5PGF+/gdmdG4
 O4WRRFAW8xI+silom/1jPgG6D7oQnufs3/eSssFiLOs8je9LUD+kyW3V5O1+Z6OKlShq3KspU94
 zpBGsy8rsqjqsSSM+Ol9TDtb8paWq/86GD7YEiVYA6JjP01ar+4p9Uuor0SpXcHyGy5LUjEya8P
 b1eVMAyT2FG78AFa7EuJqqRyFZB6voHytdMrheRe8au+mYM1eO+i2Z5joGTIdz/WukCccl
X-Received: by 2002:a05:690c:6611:b0:8b4:ecc0:2fd with SMTP id
 00721157ae682-8b660d4bb52mr2055487b3.31.1796338417877; Thu, 03 Dec 2026
 14:53:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125074122.1965495-1-ilias.apalodimas@linaro.org>
 <20261125074122.1965495-2-ilias.apalodimas@linaro.org>
 <3a263d76-c2fc-4e15-9f2c-7795bb27a6e0@cherry.de>
 <CALeDE9NaEmTqxPebzYWYcyT4sYq=s+PCet0mPKuRAUtKZG3CXQ@mail.gmail.com>
 <CAC_iWjLAkaU-r1r=f30rq1iRFFJ==TrUeqJoJ29LG1Eie3cyMQ@mail.gmail.com>
 <20261127184623.GP3176972@bill-the-cat>
 <CAC_iWjLoo1vvEGd-OCH2SMpVFfvTDL2eLTwEBcPAULN6fbtR8w@mail.gmail.com>
 <20261203224236.GC3176972@bill-the-cat>
In-Reply-To: <20261203224236.GC3176972@bill-the-cat>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Fri, 4 Dec 2026 00:53:01 +0200
X-Gm-Features: Aa3M54qxGyZc41m2Mqhf6TwqxA_LXiyPo4QwYeYRB3MFwyu6-e1cXE8WrUJ6_dM
Message-ID: <CAC_iWjL3m4gAuEQZ0YGrqfdizSRhdz0V7_pZqQxn470pbwDptQ@mail.gmail.com>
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

On Fri, 4 Dec 2026 at 00:42, Tom Rini <trini@konsulko.com> wrote:
>
> On Fri, Dec 04, 2026 at 12:27:57AM +0200, Ilias Apalodimas wrote:
> > Hi Tom
> >
> > On Fri, 27 Nov 2026 at 20:46, Tom Rini <trini@konsulko.com> wrote:
> > >
> > > On Thu, Nov 26, 2026 at 05:14:26PM +0200, Ilias Apalodimas wrote:
> > > > Hi both
> > > >
> > > > On Thu, 26 Nov 2026 at 14:48, Peter Robinson <pbrobinson@gmail.com> wrote:
> > > > >
> > > > >
> > > > >
> > > > > On Wed, 25 Nov 2026 at 17:20, Quentin Schulz <quentin.schulz@cherry.de> wrote:
> > > > >>
> > > > >> Hi Ilias,
> > > > >>
> > > > >> On 11/25/26 8:41 AM, Ilias Apalodimas wrote:
> > > > >> > Linking U-Boot with -pie emits an R_AARCH64_RELATIVE entry for every
> > > > >> > pointer that needs fixing up. Each Elf64_Rela entry is 24 bytes, so the
> > > > >> > .rela.dyn section ends up being quite large.
> > > > >> >
> > > > >> > Modern toolchains support packing relative relocations in RELR format
> > > > >> > via '-z pack-relative-relocs'. Instead of offset/info/addend tuples,
> > > > >> > RELR stores a stream of 64-bit words. An even word is the link-time
> > > > >> > address of a word to relocate and an odd word is a bitmap describing
> > > > >> > which of the 63 words following the previous address need relocating.
> > > > >> > The addend is the value already stored in the place.
> > > > >> >
> > > > >> > Compiling for QEMU with RELA vs RELR looks something like this:
> > > > >> >
> > > > >> > $~ readelf -SW u-boot  | grep relr
> > > > >> > [ 9] .relr.dyn         RELR            000000000016f970 170970 000960 08   A  0   0  8
> > > > >> > $~ readelf -SW u-boot.old  | grep rela
> > > > >> > [ 7] .rela.dyn         RELA            0000000000115110 116110 0184f8 18   A  0   0  8
> > > > >> >
> > > > >> > which is ~98% decrease in the space reloc entries need.
> > > > >> >
> > > > >> > So let's add a Kconfig option and teach U-Boot RELR.
> > > > >> > - pass '-z pack-relative-relocs' to the linker and add .relr.dyn
> > > > >> >    in the linker script and the objcopy'ed binary. relr.dyn is still
> > > > >> >    overlayed by .bss
> > > > >> > - skip checkarmreloc, since we now expect R_AARCH64_RELATIVE entries
> > > > >> >    to be packed in .rel*.dyn and older tools don't decode them
> > > > >> >    properly
> > > > >> > - process .relr.dyn in pie_fixup. It's worth noting that efi runtime
> > > > >> >    relocs, due to how ld emits RELR, are now packed in .relr.dyn and
> > > > >> >    efi_runtime_relocate() doesn't have to relocate anything.
> > > > >> >    A sideeffect is that we can't support  SetVirtualAddressMap and ConvertPointer
> > > > >> >    for EFI, but some architectures are already ommitting this call
> > > > >> >    (e.g Linux on arm64, openBSD doesn't call it at all). [0]
> > > > >> > - process .relr.dyn in relocate_code(). Note that the places are
> > > > >> >    link-time addresses, so we still need the link-to-copy offset to find
> > > > >> >    them, but the stored value has already been shifted to the run address
> > > > >> >    by pie_fixup, so it needs to be adjusted by the run-to-copy offset
> > > > >> >
> > > > >> > [0] EFI runtime services relocate themselves when the OS calls
> > > > >> > SetVirtualAddressMap, using the relocations between
> > > > >> > __efi_runtime_rel_start and __efi_runtime_rel_stop. Those are collected
> > > > >> > by the linker script from the .rela sections of the runtime code.
> > > > >> > RELR packing, however, is done by the linker as a last step and all
> > > > >> > relative relocations end up in a single .relr.dyn section for the entire
> > > > >> > image. There's no way to emit an equivalent __efi_runtime_relr_start
> > > > >> > marker for the runtime region, or emit RELA relocations for the EFI
> > > > >> > runtime, so stop advertising SetVirtualAddressMap and ConvertPointer
> > > > >> > in the EFI_RT_PROPERTIES_TABLE when RELR is enabled.
> > > > >> >
> > > > >>
> > > > >> 6.4% size reduction for u-boot.itb with RELR enabled on
> > > > >> tiger-rk3588_defconfig.
> > > > >>
> > > > >> $ aarch64-linux-gnu-ld --version
> > > > >> GNU ld version 2.47.20260726
> > > > >>
> > > > >> from Fedora 45.
> > > > >>
> > > > >> I reached U-Boot proper CLI, which I have been told is sufficient to
> > > > >> test this series, so:
> > > > >
> > > > >
> > > > > I agree with enabling this by default, it should be opt out if there's issues.
> > > > >
> > > > > Looking at various default toolchains across distros (thanks Claude) Ubuntu 22.04 LTS has gcc11/binutils 2.38, RHEL 9 is gcc11/binutils 2.35.2, Debian 12 is gcc12.2/binutils 2.40
> > > > >
> > > > > All have options for later versions so I think we should be fine to enable by default and error if the toolchain isn't new enough. The reality is a lot of users will be using old U-Boot if they're on ancient distros anyway.
> > > > >
> > > > >>
> > > > >> suggestion: make this transparent to the user
> > > > >>
> > > > >> We've talked about this in private but wanted to put it in writing so
> > > > >> it's available on the mailing list archive. I think it makes more sense
> > > > >> to always enable the option (if it's safe!), if the linker supports it.
> > > > >> According to
> > > > >> https://rfc.archlinux.page/0023-pack-relative-relocs/#motivation, that
> > > > >> is GNU ld 2.36 and LLVM 15. We can use the same mechanism as in the
> > > > >> kernel, c.f. CC_HAS_UBSAN_BOUNDS_STRICT with def_bool
> > > > >> $(cc-option,-fsanitize=bounds-strict).
> > > >
> > > > I don't think that's a good idea. You turn on an option that promises
> > > > to reduce the binary size. You compile but bercause you now made the
> > > > linker flags conditional the end user finds an *identical* binary
> > > > after enabling the option. I prefer breaking the build so users
> > > > understand that this relies on a newer linker. Whether they can update
> > > > it or not should not be our problem.
> > >
> > > So, we should be doing depends on LD_HAS_RELR_SUPPORT in the new options
> > > and LD_HAS_RELR_SUPPORT is def_bool ..., and then the new option can be
> > > default y.
> >
> > Ok, I can change thayt
> >
> > >
> > > > >> What I don't like about it is that if it's default off, nobody will turn
> > > > >> it on. If it's on and we force the option like in this patch, then
> > > > >> builds will fail on older toolchains. I bet most people don't know where
> > > > >> to get a newer toolchain than the one they have from their distro, or
> > > > >> how to install it so lots of headaches for people I guess. If we stay
> > > > >> with this solution here, is there a way to tell the user how to fix it
> > > > >> (either via a Make message, or at least a comment next to the places
> > > > >> where we set the flag?)
> > > >
> > > > There should be enough explanation in the commit message and Kconfig
> > > > option why this is not enabled by default.
> > > > TL;DR there are implications wrt to EFI if you enable RELR that do not
> > > > affect Linux for arm64, but Linux is not the only OS we boot. Since we
> > > > have it documented, I'd rather leave the option off, at least till the
> > > > EFI implications are gone.
> > >
> > > Are the EFI implications something we can / will resolve, or should we
> > > be asking the other OSes?
> >
> > We can but it requires many more changes in the EFI subsystem.
> >
> > >  Or, since the BSD folks do make it easy enough
> > > to try them out, should the pushback be on you to fire up an installer
> > > image or two? Or... is this something that won't blow up immediately and
> > > rather you'd have to do some non-trivial testing to confirm?
> >
> > In theory (if the OS isn't buggy), nothing will blow up. When RELR is
> > enabled SetVirtualAddressMap is marked as unsupported. So worst case
> > is the OS will end up running without them. OS'es that avoid calling
> > it, just map RT servives 1:1 already and work fine
>
> It sounds like we should document the needed EFI change then, but not
> proactively do it?

Sure, but where? In the commit message? docs?

> But to try and be clearer, is it easy to test at
> run-time (in the OS) or a quick grep around the kernel sources, if say a
> BSD is relying on SetVirtualAddressMap being supported, today?

From memory, openBSD doesn't, but FreeBSD does. I can double check
tomorrow, but that was the main reason I wanted the feature to be opt
in for now.

Cheers
/Ilias
>
> --
> Tom
