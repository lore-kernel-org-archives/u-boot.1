Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A2C606A336
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 15:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zdJTYu/Y;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XTKTj1cJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EB78340EC4;
	Fri,  4 Dec 2026 15:51:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CWSxUHzpMKVe; Fri,  4 Dec 2026 15:51:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7DCF740EBA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796399475;
	b=g1oBREkzBOYj/5h4G/0Q0tKIq1ecYoWZwVXuPr9oyxSlow9BiFPP5gH9dW8Id5fxH4rj
	 9EVdsv1reCtiXtnPwySSae7t+xcspcReohIlNkmFX2jjo8RviPbz/GZZLW2wyBT0Pb7LN
	 zWwAjOMYbJM1O4jzn43kaYX22lSBqAW7Y0cKg1Tc/0sKDsCJ2fVvfjf4yqlcx2cz49546
	 qYGCHwhyNOXil/qsHTBWihlWhJJKuJyNaW9DXUVLzFDf50LRQFtpI5naf3QBK4TaK8OV7
	 NqQCCBaVWUOx7x9bVEZN13jc5IuZvz29PtKR+1Vb1KvOW8R/zZAD/pJg1pSFjubdpvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796399475;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=LhNxbkXVM5eopw3Nkfb/TuxmYsPB6Aw81Ys124slt3U=;
	b=lB9foJNtTOKaYnnVkUZuYhGL0rk2GvE4QAT8QVVCm4M8R1x4Gks17Up50TiAoZH66yJp
	 AbiA7+9gwu16wGNjwBSZ8tjvzBdBvwgEDLGK6tkhEIqQzyT/TrdJw3H5MwYfoVTOrLYsX
	 ElWZTMWQxeOMZ0U2uu1xaRj2VvTHXrg+CJXIOqXRHJtC0AC0M4mY+ozgrn4uNyYlNZnbQ
	 HQlTHndWZb9HXn6sYmk9RK8ogxAgpKq6kUx4tV7Nmum8AESFpnyDazTT2TrcyWEGUOVkP
	 ZQQnc74bWJAEdTr30TLUpjWuRXnaKU1RpnpE2apSioyQBijLZJ6pCirGXPFv1hFwYcg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796399475;
	bh=LhNxbkXVM5eopw3Nkfb/TuxmYsPB6Aw81Ys124slt3U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zdJTYu/Ydm4I0RxLPBekyYcl7jivQgzV3WV8LyYZrvtwpgirVRbvTUEdU/R5RWmEH
	 d56aBUWwKU8mt4uYDoqXY8Ctbbb35JRLYwAEGrMlFEaSIkNdyU+w/eMGqAs8nK6wBw
	 G4a/xhAztVSZIg4KU/aZyPuOd9ATFGFpiyDa3hS6XXxq/Hk1A0jO6eh0MKAnQGc1OQ
	 WASR3i8BZpsnxqBi9nLvqtey5STF/KS9vWXcyHo6nYetVuGnovn0+U7zMtOQ2M0EQC
	 +2qkYENqCQONvCf+dPTbViealxBUBXgHZ1xROzeMWt5UiOgOx7na08W83eWx35rbFP
	 +rZcmLjlsUifA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7DCF740EBA;
	Fri,  4 Dec 2026 15:51:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C67EA932
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 15:51:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AC6AA40C4D
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 15:51:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TDr3e3QyUaxM for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 15:51:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 10C2940A45
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112d; helo=mail-yw1-x112d.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=XTKTj1cJ
Received: from mail-yw1-x112d.google.com (mail-yw1-x112d.google.com
 [IPv6:2607:f8b0:4864:20::112d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 10C2940A45
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 15:51:11 +0000 (UTC)
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b60548d721so7716047b3.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 07:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796399470; x=1797004270;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=LhNxbkXVM5eopw3Nkfb/TuxmYsPB6Aw81Ys124slt3U=;
 b=XTKTj1cJqZqtm27aumvNiTkNF/Kx8fr0bcU+TNyxgE4KI55xzUy3d97lNqb3nCnK3X
 Rg16PFoWIGZ/vIm7Mrc+spxMnSIt01p4WGi/YG+n9R2E+W55VOFmuHCx4JQk2L5nR+Gb
 BSsRUFO90QClPpTbIhnC1r0PAr9ep6sMkDSq+lwd0eYyr4NBNpta0Bnt7P1ks20ItH59
 6fZBghx8KCciRP99O9YCrKQoztbuEeCEwQF5QVtWe2B9+o+rxNFzHZbOQLJAr1CpLKnX
 5m2ZbQPFBy1sLyepOLetH3g31DqIZX9cXHvxtLRdy+74eWn/llVH0BMqd5GIfTOF6tHe
 AkJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796399470; x=1797004270;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LhNxbkXVM5eopw3Nkfb/TuxmYsPB6Aw81Ys124slt3U=;
 b=bc/Cfbjh6tzB2eI4l0yhDo1clzvtxaZciRMzLMoen0vW7fS/RDFkxRNct3c67mIdaS
 3RSRU0sxjZ369M3Zyjj/043mlYgF+o+l+/GGfAfhJf32n9OsDvSbEX0HdwTqtY0RbKyr
 WryCUSpP1FaIK3neO5X5iZ20bDryHbCi/4fuNnjtasFHsXARKWnCpU3S5gg2RXM9ivaF
 iMZVCzSX273ypU6xPd1D95BxrjFv5LDRJciSRPqziSA08XUEIH0ecqrQdxHOKdsAdBrk
 nrDJLnHBRCkAmsKdEKZdwOddCrWbdurjggLrj+P2pFRDE0GX9pZ3LMXJdoZtpnjgdpyo
 tp2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEm81TxpbTUJvHu4o6MDXw4QzMr2Mw2Tizo87gKLHZYibbv4ZOpnulb8aia0v77AMT0JQBvcHY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFlIR2chbnYiNIAvpUkvwTt0AzTq1VK5SrvSBqv73o6pT6PV2Ra
 EbAWgkDEssciUzXHLdgDqh8Z1Uj3ihOzg6bHuBgRe6K4d/vn0xFCEPAeG0IjQbyWjCMEm+lUkyB
 9ifEwLAff4En8U5vHXueyREwlajUAiW0Rwfq20pNx/Q==
X-Gm-Gg: AZFdTZfl3f9xaKKkSUVEUi49XQm9MXr/qGWCUv2bXXB/LQzeU8OxVqIIOaVRTaQydD9
 LsPrW1upZMCOZHG1YXuGBsBrbh5lS6xpqGQjC5RVcZMOqtDWnLBu1gzuykc5AccIk9z+4Z/ykEQ
 29DkBpM6Kulw3CwKKyYBDp47RgmsWsUP6RGJiBR68hBtcmbLc9nWxeNYyLEu0mNLk7CVOBiv7A8
 CwkOXBeZdzOO6FeqVz1HlNLTL0mhO4FlkpkjSJ/GeBvno8r8yiKKfu+fZIAmUbX7+7mCEkgCd+s
 U8QXVmoGM4adyd2m41OsgW9g4nxrPpjGbjFCXoudE7lnAaZopGwhCmOmmaf/lil9aUVnjEYqgRj
 payUGm/bl1WeZ+xO9ESV4pTKcIF6y/aChfOYNMm2WSkAXA2p9o3J4OK7lqZatMcn3DU/FKwobWe
 9sknkdZ3wOszW3O9HSTYoOzOUENVmI8P58AaDxYChLg/b1kSeRwSyjTaYujnfaI+YqfuU8N5m6w
 ymBR9MYVuBNzipGDA2lmp56nSajyQK5iddb5QWVPDz69eThzpCCD7THfoHrZmT7pPW+RHv64E9U
 190q15hHJ6PH9uLJUn1cQQ7id9Vt9HSA22KPWGOBrj8VkF+j768f2vgW3BF7gDhyEXEMVPgs63F
 WO8Y8L5urv98OCxFnMGHAhWn2eCAR0pMXS+X61M7OAYW3lGXdSEaIPrmVAC2itF3Iw2vAREkz13
 xjxKKm7LMvJOzUuVST+z44NBFt0lWH/KxTB8WEhd7kD7tLTrC+/9UKqTCoTPXdX7YdK3dY
X-Received: by 2002:a05:690c:6605:b0:8b4:ce97:ad5f with SMTP id
 00721157ae682-8b660676c9fmr10090057b3.31.1796399469893; Fri, 04 Dec 2026
 07:51:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125074122.1965495-2-ilias.apalodimas@linaro.org>
 <3a263d76-c2fc-4e15-9f2c-7795bb27a6e0@cherry.de>
 <CALeDE9NaEmTqxPebzYWYcyT4sYq=s+PCet0mPKuRAUtKZG3CXQ@mail.gmail.com>
 <CAC_iWjLAkaU-r1r=f30rq1iRFFJ==TrUeqJoJ29LG1Eie3cyMQ@mail.gmail.com>
 <20261127184623.GP3176972@bill-the-cat>
 <CAC_iWjLoo1vvEGd-OCH2SMpVFfvTDL2eLTwEBcPAULN6fbtR8w@mail.gmail.com>
 <20261203224236.GC3176972@bill-the-cat>
 <CAC_iWjL3m4gAuEQZ0YGrqfdizSRhdz0V7_pZqQxn470pbwDptQ@mail.gmail.com>
 <20261203230232.GD3176972@bill-the-cat>
 <CAC_iWj+gn6f9XqjegdKBy_7rU8YU2TSzLA=+f538mymYDu3dxA@mail.gmail.com>
 <20261204151219.GF3176972@bill-the-cat>
In-Reply-To: <20261204151219.GF3176972@bill-the-cat>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Fri, 4 Dec 2026 17:50:33 +0200
X-Gm-Features: Aa3M54pVvr4SUq6C1b0jBFp0S4a-2exdnD7Y9w9uNdpHWX6av7HnyJNEte-ysiY
Message-ID: <CAC_iWjLCDxebn2mct=sXWrg8AwwCjYsYO0Y7NrB5bABZyHGKWg@mail.gmail.com>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

On Fri, 4 Dec 2026 at 17:12, Tom Rini <trini@konsulko.com> wrote:
>
> On Fri, Dec 04, 2026 at 08:44:04AM +0200, Ilias Apalodimas wrote:
> > On Fri, 4 Dec 2026 at 01:02, Tom Rini <trini@konsulko.com> wrote:
> > >
> > > On Fri, Dec 04, 2026 at 12:53:01AM +0200, Ilias Apalodimas wrote:
> > > > On Fri, 4 Dec 2026 at 00:42, Tom Rini <trini@konsulko.com> wrote:
> > > > >
> > > > > On Fri, Dec 04, 2026 at 12:27:57AM +0200, Ilias Apalodimas wrote:
> > > > > > Hi Tom
> > > > > >
> > > > > > On Fri, 27 Nov 2026 at 20:46, Tom Rini <trini@konsulko.com> wrote:
> > > > > > >
> > > > > > > On Thu, Nov 26, 2026 at 05:14:26PM +0200, Ilias Apalodimas wrote:
> > > > > > > > Hi both
> > > > > > > >
> > > > > > > > On Thu, 26 Nov 2026 at 14:48, Peter Robinson <pbrobinson@gmail.com> wrote:
> > > > > > > > >
> > > > > > > > >
> > > > > > > > >
> > > > > > > > > On Wed, 25 Nov 2026 at 17:20, Quentin Schulz <quentin.schulz@cherry.de> wrote:
> > > > > > > > >>
> > > > > > > > >> Hi Ilias,
> > > > > > > > >>
> > > > > > > > >> On 11/25/26 8:41 AM, Ilias Apalodimas wrote:
> > > > > > > > >> > Linking U-Boot with -pie emits an R_AARCH64_RELATIVE entry for every
> > > > > > > > >> > pointer that needs fixing up. Each Elf64_Rela entry is 24 bytes, so the
> > > > > > > > >> > .rela.dyn section ends up being quite large.
> > > > > > > > >> >
> > > > > > > > >> > Modern toolchains support packing relative relocations in RELR format
> > > > > > > > >> > via '-z pack-relative-relocs'. Instead of offset/info/addend tuples,
> > > > > > > > >> > RELR stores a stream of 64-bit words. An even word is the link-time
> > > > > > > > >> > address of a word to relocate and an odd word is a bitmap describing
> > > > > > > > >> > which of the 63 words following the previous address need relocating.
> > > > > > > > >> > The addend is the value already stored in the place.
> > > > > > > > >> >
> > > > > > > > >> > Compiling for QEMU with RELA vs RELR looks something like this:
> > > > > > > > >> >
> > > > > > > > >> > $~ readelf -SW u-boot  | grep relr
> > > > > > > > >> > [ 9] .relr.dyn         RELR            000000000016f970 170970 000960 08   A  0   0  8
> > > > > > > > >> > $~ readelf -SW u-boot.old  | grep rela
> > > > > > > > >> > [ 7] .rela.dyn         RELA            0000000000115110 116110 0184f8 18   A  0   0  8
> > > > > > > > >> >
> > > > > > > > >> > which is ~98% decrease in the space reloc entries need.
> > > > > > > > >> >
> > > > > > > > >> > So let's add a Kconfig option and teach U-Boot RELR.
> > > > > > > > >> > - pass '-z pack-relative-relocs' to the linker and add .relr.dyn
> > > > > > > > >> >    in the linker script and the objcopy'ed binary. relr.dyn is still
> > > > > > > > >> >    overlayed by .bss
> > > > > > > > >> > - skip checkarmreloc, since we now expect R_AARCH64_RELATIVE entries
> > > > > > > > >> >    to be packed in .rel*.dyn and older tools don't decode them
> > > > > > > > >> >    properly
> > > > > > > > >> > - process .relr.dyn in pie_fixup. It's worth noting that efi runtime
> > > > > > > > >> >    relocs, due to how ld emits RELR, are now packed in .relr.dyn and
> > > > > > > > >> >    efi_runtime_relocate() doesn't have to relocate anything.
> > > > > > > > >> >    A sideeffect is that we can't support  SetVirtualAddressMap and ConvertPointer
> > > > > > > > >> >    for EFI, but some architectures are already ommitting this call
> > > > > > > > >> >    (e.g Linux on arm64, openBSD doesn't call it at all). [0]
> > > > > > > > >> > - process .relr.dyn in relocate_code(). Note that the places are
> > > > > > > > >> >    link-time addresses, so we still need the link-to-copy offset to find
> > > > > > > > >> >    them, but the stored value has already been shifted to the run address
> > > > > > > > >> >    by pie_fixup, so it needs to be adjusted by the run-to-copy offset
> > > > > > > > >> >
> > > > > > > > >> > [0] EFI runtime services relocate themselves when the OS calls
> > > > > > > > >> > SetVirtualAddressMap, using the relocations between
> > > > > > > > >> > __efi_runtime_rel_start and __efi_runtime_rel_stop. Those are collected
> > > > > > > > >> > by the linker script from the .rela sections of the runtime code.
> > > > > > > > >> > RELR packing, however, is done by the linker as a last step and all
> > > > > > > > >> > relative relocations end up in a single .relr.dyn section for the entire
> > > > > > > > >> > image. There's no way to emit an equivalent __efi_runtime_relr_start
> > > > > > > > >> > marker for the runtime region, or emit RELA relocations for the EFI
> > > > > > > > >> > runtime, so stop advertising SetVirtualAddressMap and ConvertPointer
> > > > > > > > >> > in the EFI_RT_PROPERTIES_TABLE when RELR is enabled.
> > > > > > > > >> >
> > > > > > > > >>
> > > > > > > > >> 6.4% size reduction for u-boot.itb with RELR enabled on
> > > > > > > > >> tiger-rk3588_defconfig.
> > > > > > > > >>
> > > > > > > > >> $ aarch64-linux-gnu-ld --version
> > > > > > > > >> GNU ld version 2.47.20260726
> > > > > > > > >>
> > > > > > > > >> from Fedora 45.
> > > > > > > > >>
> > > > > > > > >> I reached U-Boot proper CLI, which I have been told is sufficient to
> > > > > > > > >> test this series, so:
> > > > > > > > >
> > > > > > > > >
> > > > > > > > > I agree with enabling this by default, it should be opt out if there's issues.
> > > > > > > > >
> > > > > > > > > Looking at various default toolchains across distros (thanks Claude) Ubuntu 22.04 LTS has gcc11/binutils 2.38, RHEL 9 is gcc11/binutils 2.35.2, Debian 12 is gcc12.2/binutils 2.40
> > > > > > > > >
> > > > > > > > > All have options for later versions so I think we should be fine to enable by default and error if the toolchain isn't new enough. The reality is a lot of users will be using old U-Boot if they're on ancient distros anyway.
> > > > > > > > >
> > > > > > > > >>
> > > > > > > > >> suggestion: make this transparent to the user
> > > > > > > > >>
> > > > > > > > >> We've talked about this in private but wanted to put it in writing so
> > > > > > > > >> it's available on the mailing list archive. I think it makes more sense
> > > > > > > > >> to always enable the option (if it's safe!), if the linker supports it.
> > > > > > > > >> According to
> > > > > > > > >> https://rfc.archlinux.page/0023-pack-relative-relocs/#motivation, that
> > > > > > > > >> is GNU ld 2.36 and LLVM 15. We can use the same mechanism as in the
> > > > > > > > >> kernel, c.f. CC_HAS_UBSAN_BOUNDS_STRICT with def_bool
> > > > > > > > >> $(cc-option,-fsanitize=bounds-strict).
> > > > > > > >
> > > > > > > > I don't think that's a good idea. You turn on an option that promises
> > > > > > > > to reduce the binary size. You compile but bercause you now made the
> > > > > > > > linker flags conditional the end user finds an *identical* binary
> > > > > > > > after enabling the option. I prefer breaking the build so users
> > > > > > > > understand that this relies on a newer linker. Whether they can update
> > > > > > > > it or not should not be our problem.
> > > > > > >
> > > > > > > So, we should be doing depends on LD_HAS_RELR_SUPPORT in the new options
> > > > > > > and LD_HAS_RELR_SUPPORT is def_bool ..., and then the new option can be
> > > > > > > default y.
> > > > > >
> > > > > > Ok, I can change thayt
> > > > > >
> > > > > > >
> > > > > > > > >> What I don't like about it is that if it's default off, nobody will turn
> > > > > > > > >> it on. If it's on and we force the option like in this patch, then
> > > > > > > > >> builds will fail on older toolchains. I bet most people don't know where
> > > > > > > > >> to get a newer toolchain than the one they have from their distro, or
> > > > > > > > >> how to install it so lots of headaches for people I guess. If we stay
> > > > > > > > >> with this solution here, is there a way to tell the user how to fix it
> > > > > > > > >> (either via a Make message, or at least a comment next to the places
> > > > > > > > >> where we set the flag?)
> > > > > > > >
> > > > > > > > There should be enough explanation in the commit message and Kconfig
> > > > > > > > option why this is not enabled by default.
> > > > > > > > TL;DR there are implications wrt to EFI if you enable RELR that do not
> > > > > > > > affect Linux for arm64, but Linux is not the only OS we boot. Since we
> > > > > > > > have it documented, I'd rather leave the option off, at least till the
> > > > > > > > EFI implications are gone.
> > > > > > >
> > > > > > > Are the EFI implications something we can / will resolve, or should we
> > > > > > > be asking the other OSes?
> > > > > >
> > > > > > We can but it requires many more changes in the EFI subsystem.
> > > > > >
> > > > > > >  Or, since the BSD folks do make it easy enough
> > > > > > > to try them out, should the pushback be on you to fire up an installer
> > > > > > > image or two? Or... is this something that won't blow up immediately and
> > > > > > > rather you'd have to do some non-trivial testing to confirm?
> > > > > >
> > > > > > In theory (if the OS isn't buggy), nothing will blow up. When RELR is
> > > > > > enabled SetVirtualAddressMap is marked as unsupported. So worst case
> > > > > > is the OS will end up running without them. OS'es that avoid calling
> > > > > > it, just map RT servives 1:1 already and work fine
> > > > >
> > > > > It sounds like we should document the needed EFI change then, but not
> > > > > proactively do it?
> > > >
> > > > Sure, but where? In the commit message? docs?
> > >
> > > How about doc/api/efi.rst ? But..
> >
> > I don't mind, OTOH the commit message explains enough already, I could
> > just expand it.
> >
> > >
> > > >
> > > > > But to try and be clearer, is it easy to test at
> > > > > run-time (in the OS) or a quick grep around the kernel sources, if say a
> > > > > BSD is relying on SetVirtualAddressMap being supported, today?
> > > >
> > > > From memory, openBSD doesn't, but FreeBSD does. I can double check
> > > > tomorrow, but that was the main reason I wanted the feature to be opt
> > > > in for now.
> > >
> > > Ah, OK. So some FOSS OSes do need it. OK, yes. Is it a lot of work
> > > that's needed, or just a bit more sit down and do it work?
> >
> > It requires significant work. We'll have to move all of the code
> > that's annotated with efi_runtime_* in a different folder, compile it
> > as an object and partially link it to U-Boot.  What we currently do
> > under RELA is keep a separate section of efi_runtime* code and we
> > relocate that part only during SVAM. However, the RELR changes are
> > orthogonal. We can still pull this for anyone that *knows* he is
> > booting an OS that doesn't call SVAM, but keep it opt-in, and then
> > enable it by default once the EFI problems are gone.
>
> There's annotations in 18 files, but a few of them aren't arm. If we
> *only* need to refactor the files, that doesn't sound too bad, and we
> should be able to keep the directory structure and manipulate the link
> flags for making one object which is then linked to built-in.o, yes?

It's not that simple (and I don't know all the details yet, I am still
reading up). The problem right now is that the linker bundles all the
relocation in relr.dyn, so we loose access to to the efi.rela.dyn we
keep to enable runtime relocation. Also we overlay .rel* with .bss, so
once we relocate we permanently loose all of the relocation data.  The
idea is to compile those new files as a standalone binary (with -pie)
and preserve the relr relocations for that special binary,  so we can
use them once SVAM is called by the OS. U-Boot will then have to copy
& relocate that EFI RT binary on init. There will also be implications
for functions that both U-Boot and the EFI RT will need, e.g crc32.
Tke kernels' EFI stub is doing something very similar, so that's what
I am looking currently to understand the whole process.

> I
> thought there were examples of that but I don't see one quickly. Because
> I'd really rather do all this at once, rather than RELR now and fix EFI
> later, since EFI is default and it's not a commercial OS that needs it,
> but another FOSS OS.

That's ok, I don't mind keeping this patch until the EFI part is
fixed. The files it touches do not change often, so rebasing it isnt
too much effort

Thanks
/Ilias
>
> --
> Tom
