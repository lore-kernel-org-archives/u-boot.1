Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F39606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 16:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z61xxT4z;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fu3KKWRA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A2ED361B84;
	Fri,  4 Dec 2026 16:14:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fVLEV4lrTcdG; Fri,  4 Dec 2026 16:14:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 439F760816
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796400873;
	b=oSaXjdyw0K/Q94KiXlVITY03FFL774LqaAegSFJk7vw4dszKJcOrG3xW21bSW/8MYCbC
	 A+fJBbMMi8GJdyuljTfXHiSj7Etlk5inqEP1TmEzgM5HAqM1EEN42Ue+ob3PJscVniRjR
	 GzRRsi9lEIRDR8u6K/r+lveS519eTu/EPzcvN6IvpqjZcaso9sqRG2e4n4ZQC/6R/dCmB
	 PNRmcFJ1yv5r24GE0HD7+HkjQNcI/243eXPIbsyIwXnoayu3R456nrbezQ+XqS4bopVHa
	 UJyBFVDZP8GqkXjiDPJqzqOEPtTokKHGWQNVIJlUYM/OxTrwpU9rLHb+Djzfsm0zrBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796400873;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=5Ru1aBpk+M0y8aMO6UPWuP1tdGJQ8dkSXQFokwP8Tj4=;
	b=SV0/Ob6b22N+KrgMSYYffQ0XPNuBRTzlUSFUd679OAMxlc4wgbW3CYBefFFtMDYXD5uv
	 UCMyoPuAcAZ459Tkh0IYiIYKE4ZLbcQy6Jz+mtWYXovk2j5ZwGFO7rnY5ZJvZ27E2esxY
	 czUZvp2vhO8JbV/cA9ffUyGkyJnLME1hDR15KzsgzVETj2ePSTe/aKelPTPNSYkVMGXwF
	 qBbKEASNdoniiqfaXZwLuckBmFoRCbGSJ0IJ9H3oQcF+O2QsNQxiOEgAc4NrQN+1FuER3
	 om39lXD+yVQ4ta0gPC0I/WlIyKSH1GOmPKy5UuYSpivf+Bq+zdCNFeqsgbH9wGkjn4Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796400873;
	bh=5Ru1aBpk+M0y8aMO6UPWuP1tdGJQ8dkSXQFokwP8Tj4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z61xxT4zCqTC8lQVie5UVsz/iCgZRT7siczLn89U9Lsdn95A//JN8jnDBLn4r39HA
	 +oil0gv3ZbVH6v7FoBO4eBWjiR10Ww5sOZkyVB01nJct1t96akpHuKSi+q850+3sOJ
	 eSSi66YHdK2rvG9om5Avo1VLa+D0QIy0CzqzCsDJp8h2Yse7TyovVOTsEbWRIB352Y
	 1JCxUtUb7IWceNLFL4EyOE/raTpfviA7nmRRIv//OHL4ISTYvzbavvODbdaoe3BOpj
	 5XtcM5nVa5tZj1jFvhZ46oJlOMEOWOBQV6XVZb6zujIVaCOQt79+7WEntTBH+zGq2/
	 E5CXbVv08PcTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 439F760816;
	Fri,  4 Dec 2026 16:14:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BFD3F158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:14:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A5C5C8601B
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:14:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZRIv6WWA3oNN for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 16:14:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D8F4B854C3
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1131"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1131; helo=mail-yw1-x1131.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=fu3KKWRA
Received: from mail-yw1-x1131.google.com (mail-yw1-x1131.google.com
 [IPv6:2607:f8b0:4864:20::1131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D8F4B854C3
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:14:29 +0000 (UTC)
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b4d6981c67so7578267b3.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 08:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796400868; x=1797005668;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5Ru1aBpk+M0y8aMO6UPWuP1tdGJQ8dkSXQFokwP8Tj4=;
 b=fu3KKWRAT1VCLlwcpFzf36nZL0XHrEvw0EC6CEX1g0NURNzgeWYU0+1WoXfg4aF0vH
 w3IMNtOre6oEcVUZbn4/H2ttWE4dx9jyqUi5RsISZul1g0ftMUL/YOiwPkPTdtJ5zJgp
 dNIIvGVDxuDX7u+QWb8xdlzugdkp6O6vj+ejj8B6BwmcIUCH9fdyzOokZZMepmrhKMVX
 NCDeIklMLfx7M/7HopiUtHjKtJXFBf7IqhphJ4dZr0KyU/YTQoDG2yNI7KWP6UUDW08V
 uAvcgBuaFIVcURotfJYkSvo/kbJsrK+6w5xBDcTGRKz9dLuwzvLfL2dm1pkkXKebLLSs
 MX8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400868; x=1797005668;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=5Ru1aBpk+M0y8aMO6UPWuP1tdGJQ8dkSXQFokwP8Tj4=;
 b=yOkqloIemfSLpKiS9J7FLd6cKn6RBuVHAlXIUHg/YmFWdqDkKGGIJDjmQ23hzazSBg
 pQo/g0yQaiVmqvSn/Fo+W6gyYwegUJUv2kpBLDALuyiDbelAdTRTdZ11nPngcQTJn5qi
 IUf3eAGkdFYkfrTIj2tnSXZWMEAd0nmbr1Cxc78Xm6Uyy6YWz4pO3tMooYtIqWdYHT+b
 +ZrGu5cL+Turh3AtBrgdQOc5E+MUuCBRHgRENf41702Jf+dfWSpI4u5lZSBjnhdEueAw
 lxS254kQRLUP1YQ86RrpMWK6pQEU6Yfr6zV5q5OvhDDBgSxOaF7pYb3j00//xg5+bQNH
 4UGg==
X-Forwarded-Encrypted: i=1;
 AL+hErH8UDKggc+my8LcAwGKfgBJ3vRI2ocYexP2ZqZSN2HMk47vwMZr9T3v7IzesNq4aCeJi3PHblE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGf0W3Ja0fL4CquASoe06B4n4uOntCw1Qlcm3RItRk8y3L57H2E
 hHcYUVN2fKMeMdcg6W3tQCGJNY23/MY81FDjlR9KpGRm10LpQk+hFW8BMcpPdIgPp0J3IjlIeI0
 Vr7sx0Y50DYfeUZ0hvzmnb4I998oVt7IQmaqSyGLJeA==
X-Gm-Gg: AZFdTZc8XkpDzpkZI973Fu182ieZ7IqcYRlCC31FT5+qb7ZDJeK5DufSSUeZq9p0QtD
 CiWgSLv6HNSAODpy1fNugokL4pg9oD2PF6nsPZPAEd6zmdRv+SE37SH2VeBWEW1GnOsbtOySgkY
 e01O993ennwUC3OWRVYi5fYH5i+AhCQ7xu5DY8EMbQhRoGeTprG8JGmQY44/zSQIFUyrhVf1V1G
 oo2dTFdEtIPrOpednDL2AakgH4wJ6oAK+G+1hRnuVlGW4agKqT17Z07XlJFq8WWhJXULqgty77M
 /hY8AVNZYO+iYisiETNGYnTGRP4kAX0cJrOtDI4f2CTe6fKOLzpFHi76nN4w94A/bx4adLkHqAn
 yVVzNwzUXZf32CF0smI1otjUFm39m98VGmfmu7HkATW33ThSN7Ol4VJ8850Lq51lnBAy9nJLPTb
 R7gB4lg06VrJLDtkNocnZ1EYobdRGtXxre0xetaeCWQ8ca+P6YC12w9f3d1mgLPmUzjEHd0aOUa
 wuaILkam9iJQYZGaqpC63tOerChSPAMA6GOZXRNVSTv52wzTiKtNcMWAWYbYV5sqVJoB3iRLRIL
 WN7UboVp7A91aH+FNdG9EyM3yANQuV81MY2feJP+4UTeY1XBAI1LY0tCpotcSIW8La0ByJqkCB2
 YB4WjCAnGpSdIfgWLjHYmUoZLeRorcYtn+wZIevEY+pSF2gpCY25m4EVok66rWWErNVm1kX/nVm
 esQU+mp++madAG8mzlHeXoHcpPGro3AvQtzsx05icQQxongtaFPpE/sUbIpl5/Pqu+YjcH
X-Received: by 2002:a05:690c:4486:b0:8b4:c71b:e4e5 with SMTP id
 00721157ae682-8b660d47267mr14796017b3.25.1796400867961; Fri, 04 Dec 2026
 08:14:27 -0800 (PST)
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
 <CAC_iWjLCDxebn2mct=sXWrg8AwwCjYsYO0Y7NrB5bABZyHGKWg@mail.gmail.com>
In-Reply-To: <CAC_iWjLCDxebn2mct=sXWrg8AwwCjYsYO0Y7NrB5bABZyHGKWg@mail.gmail.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Fri, 4 Dec 2026 18:13:50 +0200
X-Gm-Features: Aa3M54rwyzW0f6CEwgKGLTLDv_7O2UprY9Si4h6dYf-OJml_9W33Zh8wIIsmlAs
Message-ID: <CAC_iWj+aTWZP-MwJCEYUa7_3fb2H0e9DWPMyh9o-h-nsGhLzyQ@mail.gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 17:50, Ilias Apalodimas
<ilias.apalodimas@linaro.org> wrote:
>
> Hi Tom,
>
> On Fri, 4 Dec 2026 at 17:12, Tom Rini <trini@konsulko.com> wrote:
> >
> > On Fri, Dec 04, 2026 at 08:44:04AM +0200, Ilias Apalodimas wrote:
> > > On Fri, 4 Dec 2026 at 01:02, Tom Rini <trini@konsulko.com> wrote:
> > > >
> > > > On Fri, Dec 04, 2026 at 12:53:01AM +0200, Ilias Apalodimas wrote:
> > > > > On Fri, 4 Dec 2026 at 00:42, Tom Rini <trini@konsulko.com> wrote:
> > > > > >
> > > > > > On Fri, Dec 04, 2026 at 12:27:57AM +0200, Ilias Apalodimas wrote:
> > > > > > > Hi Tom
> > > > > > >
> > > > > > > On Fri, 27 Nov 2026 at 20:46, Tom Rini <trini@konsulko.com> wrote:
> > > > > > > >
> > > > > > > > On Thu, Nov 26, 2026 at 05:14:26PM +0200, Ilias Apalodimas wrote:
> > > > > > > > > Hi both
> > > > > > > > >
> > > > > > > > > On Thu, 26 Nov 2026 at 14:48, Peter Robinson <pbrobinson@gmail.com> wrote:
> > > > > > > > > >
> > > > > > > > > >
> > > > > > > > > >
> > > > > > > > > > On Wed, 25 Nov 2026 at 17:20, Quentin Schulz <quentin.schulz@cherry.de> wrote:
> > > > > > > > > >>
> > > > > > > > > >> Hi Ilias,
> > > > > > > > > >>
> > > > > > > > > >> On 11/25/26 8:41 AM, Ilias Apalodimas wrote:
> > > > > > > > > >> > Linking U-Boot with -pie emits an R_AARCH64_RELATIVE entry for every
> > > > > > > > > >> > pointer that needs fixing up. Each Elf64_Rela entry is 24 bytes, so the
> > > > > > > > > >> > .rela.dyn section ends up being quite large.
> > > > > > > > > >> >
> > > > > > > > > >> > Modern toolchains support packing relative relocations in RELR format
> > > > > > > > > >> > via '-z pack-relative-relocs'. Instead of offset/info/addend tuples,
> > > > > > > > > >> > RELR stores a stream of 64-bit words. An even word is the link-time
> > > > > > > > > >> > address of a word to relocate and an odd word is a bitmap describing
> > > > > > > > > >> > which of the 63 words following the previous address need relocating.
> > > > > > > > > >> > The addend is the value already stored in the place.
> > > > > > > > > >> >
> > > > > > > > > >> > Compiling for QEMU with RELA vs RELR looks something like this:
> > > > > > > > > >> >
> > > > > > > > > >> > $~ readelf -SW u-boot  | grep relr
> > > > > > > > > >> > [ 9] .relr.dyn         RELR            000000000016f970 170970 000960 08   A  0   0  8
> > > > > > > > > >> > $~ readelf -SW u-boot.old  | grep rela
> > > > > > > > > >> > [ 7] .rela.dyn         RELA            0000000000115110 116110 0184f8 18   A  0   0  8
> > > > > > > > > >> >
> > > > > > > > > >> > which is ~98% decrease in the space reloc entries need.
> > > > > > > > > >> >
> > > > > > > > > >> > So let's add a Kconfig option and teach U-Boot RELR.
> > > > > > > > > >> > - pass '-z pack-relative-relocs' to the linker and add .relr.dyn
> > > > > > > > > >> >    in the linker script and the objcopy'ed binary. relr.dyn is still
> > > > > > > > > >> >    overlayed by .bss
> > > > > > > > > >> > - skip checkarmreloc, since we now expect R_AARCH64_RELATIVE entries
> > > > > > > > > >> >    to be packed in .rel*.dyn and older tools don't decode them
> > > > > > > > > >> >    properly
> > > > > > > > > >> > - process .relr.dyn in pie_fixup. It's worth noting that efi runtime
> > > > > > > > > >> >    relocs, due to how ld emits RELR, are now packed in .relr.dyn and
> > > > > > > > > >> >    efi_runtime_relocate() doesn't have to relocate anything.
> > > > > > > > > >> >    A sideeffect is that we can't support  SetVirtualAddressMap and ConvertPointer
> > > > > > > > > >> >    for EFI, but some architectures are already ommitting this call
> > > > > > > > > >> >    (e.g Linux on arm64, openBSD doesn't call it at all). [0]
> > > > > > > > > >> > - process .relr.dyn in relocate_code(). Note that the places are
> > > > > > > > > >> >    link-time addresses, so we still need the link-to-copy offset to find
> > > > > > > > > >> >    them, but the stored value has already been shifted to the run address
> > > > > > > > > >> >    by pie_fixup, so it needs to be adjusted by the run-to-copy offset
> > > > > > > > > >> >
> > > > > > > > > >> > [0] EFI runtime services relocate themselves when the OS calls
> > > > > > > > > >> > SetVirtualAddressMap, using the relocations between
> > > > > > > > > >> > __efi_runtime_rel_start and __efi_runtime_rel_stop. Those are collected
> > > > > > > > > >> > by the linker script from the .rela sections of the runtime code.
> > > > > > > > > >> > RELR packing, however, is done by the linker as a last step and all
> > > > > > > > > >> > relative relocations end up in a single .relr.dyn section for the entire
> > > > > > > > > >> > image. There's no way to emit an equivalent __efi_runtime_relr_start
> > > > > > > > > >> > marker for the runtime region, or emit RELA relocations for the EFI
> > > > > > > > > >> > runtime, so stop advertising SetVirtualAddressMap and ConvertPointer
> > > > > > > > > >> > in the EFI_RT_PROPERTIES_TABLE when RELR is enabled.
> > > > > > > > > >> >
> > > > > > > > > >>
> > > > > > > > > >> 6.4% size reduction for u-boot.itb with RELR enabled on
> > > > > > > > > >> tiger-rk3588_defconfig.
> > > > > > > > > >>
> > > > > > > > > >> $ aarch64-linux-gnu-ld --version
> > > > > > > > > >> GNU ld version 2.47.20260726
> > > > > > > > > >>
> > > > > > > > > >> from Fedora 45.
> > > > > > > > > >>
> > > > > > > > > >> I reached U-Boot proper CLI, which I have been told is sufficient to
> > > > > > > > > >> test this series, so:
> > > > > > > > > >
> > > > > > > > > >
> > > > > > > > > > I agree with enabling this by default, it should be opt out if there's issues.
> > > > > > > > > >
> > > > > > > > > > Looking at various default toolchains across distros (thanks Claude) Ubuntu 22.04 LTS has gcc11/binutils 2.38, RHEL 9 is gcc11/binutils 2.35.2, Debian 12 is gcc12.2/binutils 2.40
> > > > > > > > > >
> > > > > > > > > > All have options for later versions so I think we should be fine to enable by default and error if the toolchain isn't new enough. The reality is a lot of users will be using old U-Boot if they're on ancient distros anyway.
> > > > > > > > > >
> > > > > > > > > >>
> > > > > > > > > >> suggestion: make this transparent to the user
> > > > > > > > > >>
> > > > > > > > > >> We've talked about this in private but wanted to put it in writing so
> > > > > > > > > >> it's available on the mailing list archive. I think it makes more sense
> > > > > > > > > >> to always enable the option (if it's safe!), if the linker supports it.
> > > > > > > > > >> According to
> > > > > > > > > >> https://rfc.archlinux.page/0023-pack-relative-relocs/#motivation, that
> > > > > > > > > >> is GNU ld 2.36 and LLVM 15. We can use the same mechanism as in the
> > > > > > > > > >> kernel, c.f. CC_HAS_UBSAN_BOUNDS_STRICT with def_bool
> > > > > > > > > >> $(cc-option,-fsanitize=bounds-strict).
> > > > > > > > >
> > > > > > > > > I don't think that's a good idea. You turn on an option that promises
> > > > > > > > > to reduce the binary size. You compile but bercause you now made the
> > > > > > > > > linker flags conditional the end user finds an *identical* binary
> > > > > > > > > after enabling the option. I prefer breaking the build so users
> > > > > > > > > understand that this relies on a newer linker. Whether they can update
> > > > > > > > > it or not should not be our problem.
> > > > > > > >
> > > > > > > > So, we should be doing depends on LD_HAS_RELR_SUPPORT in the new options
> > > > > > > > and LD_HAS_RELR_SUPPORT is def_bool ..., and then the new option can be
> > > > > > > > default y.
> > > > > > >
> > > > > > > Ok, I can change thayt
> > > > > > >
> > > > > > > >
> > > > > > > > > >> What I don't like about it is that if it's default off, nobody will turn
> > > > > > > > > >> it on. If it's on and we force the option like in this patch, then
> > > > > > > > > >> builds will fail on older toolchains. I bet most people don't know where
> > > > > > > > > >> to get a newer toolchain than the one they have from their distro, or
> > > > > > > > > >> how to install it so lots of headaches for people I guess. If we stay
> > > > > > > > > >> with this solution here, is there a way to tell the user how to fix it
> > > > > > > > > >> (either via a Make message, or at least a comment next to the places
> > > > > > > > > >> where we set the flag?)
> > > > > > > > >
> > > > > > > > > There should be enough explanation in the commit message and Kconfig
> > > > > > > > > option why this is not enabled by default.
> > > > > > > > > TL;DR there are implications wrt to EFI if you enable RELR that do not
> > > > > > > > > affect Linux for arm64, but Linux is not the only OS we boot. Since we
> > > > > > > > > have it documented, I'd rather leave the option off, at least till the
> > > > > > > > > EFI implications are gone.
> > > > > > > >
> > > > > > > > Are the EFI implications something we can / will resolve, or should we
> > > > > > > > be asking the other OSes?
> > > > > > >
> > > > > > > We can but it requires many more changes in the EFI subsystem.
> > > > > > >
> > > > > > > >  Or, since the BSD folks do make it easy enough
> > > > > > > > to try them out, should the pushback be on you to fire up an installer
> > > > > > > > image or two? Or... is this something that won't blow up immediately and
> > > > > > > > rather you'd have to do some non-trivial testing to confirm?
> > > > > > >
> > > > > > > In theory (if the OS isn't buggy), nothing will blow up. When RELR is
> > > > > > > enabled SetVirtualAddressMap is marked as unsupported. So worst case
> > > > > > > is the OS will end up running without them. OS'es that avoid calling
> > > > > > > it, just map RT servives 1:1 already and work fine
> > > > > >
> > > > > > It sounds like we should document the needed EFI change then, but not
> > > > > > proactively do it?
> > > > >
> > > > > Sure, but where? In the commit message? docs?
> > > >
> > > > How about doc/api/efi.rst ? But..
> > >
> > > I don't mind, OTOH the commit message explains enough already, I could
> > > just expand it.
> > >
> > > >
> > > > >
> > > > > > But to try and be clearer, is it easy to test at
> > > > > > run-time (in the OS) or a quick grep around the kernel sources, if say a
> > > > > > BSD is relying on SetVirtualAddressMap being supported, today?
> > > > >
> > > > > From memory, openBSD doesn't, but FreeBSD does. I can double check
> > > > > tomorrow, but that was the main reason I wanted the feature to be opt
> > > > > in for now.
> > > >
> > > > Ah, OK. So some FOSS OSes do need it. OK, yes. Is it a lot of work
> > > > that's needed, or just a bit more sit down and do it work?
> > >
> > > It requires significant work. We'll have to move all of the code
> > > that's annotated with efi_runtime_* in a different folder, compile it
> > > as an object and partially link it to U-Boot.  What we currently do
> > > under RELA is keep a separate section of efi_runtime* code and we
> > > relocate that part only during SVAM. However, the RELR changes are
> > > orthogonal. We can still pull this for anyone that *knows* he is
> > > booting an OS that doesn't call SVAM, but keep it opt-in, and then
> > > enable it by default once the EFI problems are gone.
> >
> > There's annotations in 18 files, but a few of them aren't arm. If we
> > *only* need to refactor the files, that doesn't sound too bad, and we
> > should be able to keep the directory structure and manipulate the link
> > flags for making one object which is then linked to built-in.o, yes?
>
> It's not that simple (and I don't know all the details yet, I am still
> reading up). The problem right now is that the linker bundles all the
> relocation in relr.dyn, so we loose access to to the efi.rela.dyn we
> keep to enable runtime relocation. Also we overlay .rel* with .bss, so
> once we relocate we permanently loose all of the relocation data.  The
> idea is to compile those new files as a standalone binary (with -pie)
> and preserve the relr relocations for that special binary,  so we can
> use them once SVAM is called by the OS. U-Boot will then have to copy
> & relocate that EFI RT binary on init. There will also be implications
> for functions that both U-Boot and the EFI RT will need, e.g crc32.
> Tke kernels' EFI stub is doing something very similar, so that's what
> I am looking currently to understand the whole process.

And while reading up. The self contained EFI-RT binary ideally can be
compiled and linked to be pc-relative, so it wont need to relocate
anything (again looking ideas from the kernel)

>
> > I
> > thought there were examples of that but I don't see one quickly. Because
> > I'd really rather do all this at once, rather than RELR now and fix EFI
> > later, since EFI is default and it's not a commercial OS that needs it,
> > but another FOSS OS.
>
> That's ok, I don't mind keeping this patch until the EFI part is
> fixed. The files it touches do not change often, so rebasing it isnt
> too much effort
>
> Thanks
> /Ilias
> >
> > --
> > Tom
