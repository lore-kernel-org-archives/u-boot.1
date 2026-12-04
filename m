Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE309606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 06:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zj/Iw0p9;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L4Df3qbe
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7691684625;
	Fri,  4 Dec 2026 06:44:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8QFsXCYtTmH0; Fri,  4 Dec 2026 06:44:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 388F284737
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796366687;
	b=by7cWq9XQyuR3spysdn8zOrmb94P57i04iQOEYl/iviD5/rukJ9QErGOMeMA8YxeLqZg
	 xAKmEv6Y03Hl5JbPFMHTvO7BUVX8Z2wS/0iQlPAdAGioj7fREUc1YxgOV0NH5pFDnvzDW
	 4z0kesdmO6u+S0pJZp6RRRWrXY+5lzZWeJyrWkzMj6zzgoEok1fAJcEWCY0XPExUBu7sk
	 xkzXGT0FReP5rlCBCZlpbNNQxnrssFbpdzYs5LuowsGBNuF0xiWpd/ijUVDk6OvMCq5yW
	 UHS2TltfckJb+omgbXUq7X9ZYaCh/WWy5CbSHckaTPZZPHlVF1bsaJOEfevwt+iRUDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366687;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=t5crjz+1T5fa9cgjWTzH79An3rWaJYLdmArIYhhRUXU=;
	b=KN12Vvkcygz+9FOv8tfLUGW8XEsO3lBWjuwblws+NOHeFLn+s9q1xOXqppyMJpSAMd2S
	 kf4Rou9Bb9XNBbnkp9wWJF6qAFBxaD0wEV3kA7PDX0/0tzqKr+lRnVllOca1g4l/wrpKt
	 +PnjB78+gPOPeuPGToyaAulfYd7de0ebbEOp7h4+KpQhzPwoIywZDHAyyz8ay0pTFaOhM
	 c5OfYa+73BBwIWC6HbuhHSRviusspR7nik1jxzXWthHucceqZz063diRoz/McIxMekPL+
	 x49l4LjMLMjhbNR67+wlvnwdxbl9LseID0qz5KU3S7Jv/bdvzZxRqm/6vuIgpUZo1ew==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796366687;
	bh=t5crjz+1T5fa9cgjWTzH79An3rWaJYLdmArIYhhRUXU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zj/Iw0p9daBm0hgDizDupR8cc/yBHhiy6rW3d5bUQqJt7nOG04e0HG8gPhsQH1Jj4
	 pBM2lgVeftAQjvyOso1u6v4AyrTaIhHyEdUyltWuW8pyWT/XJFfp7OUQ3h1zRw+zPK
	 iEJdYO9It2BroSZhu7eOrrJEBGV3JWSQBHRLe1zpLQhTjt1iXHlq9oyk3+cQAMxW2o
	 XmPEF+PhEQ3ZoSrvaMVCrvZgwFF+9g41gPZB+/gkMIv38z8DnzDilKIEs+GgrSCKil
	 LlwU5qVnzKITZgJXchqZcxL7HPx3DCYTQ4Vw4kqZx4IzGwNOgKKd2WrFbQISYSJs8Y
	 m7VuGOzqQE5gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 388F284737;
	Fri,  4 Dec 2026 06:44:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AC0C36A
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 06:44:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3C67240141
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 06:44:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i7FWceQuzlUr for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 06:44:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A03204009C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1132; helo=mail-yw1-x1132.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=L4Df3qbe
Received: from mail-yw1-x1132.google.com (mail-yw1-x1132.google.com
 [IPv6:2607:f8b0:4864:20::1132])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A03204009C
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 06:44:43 +0000 (UTC)
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b4efdc8c20so3782147b3.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 22:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796366682; x=1796971482;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=t5crjz+1T5fa9cgjWTzH79An3rWaJYLdmArIYhhRUXU=;
 b=L4Df3qbeJISAJ7tHwXHOJketxHEnFcAHTIzIsZaUZMPLmN1XCkYW8OLnmYh7MJeuOO
 hczFKaG8uCldJ1FORydeYBHSR71EeQ/Xw5tbhKw3VJ0EPLAgIDV7uKNNwvl8fKdsF4ok
 fYadBkXGKVOX9Qsqs+t/RlUIJBSp+4RXU0z7wJWqSqj3RfyD3ROtEfKECu/VB5vHFX8w
 CnqAPusqZdxBF5GML1a9e+lJflb7mQY+kapLYDTJRCWCGcPjOHzrJwNGZ+M2kokDtLFP
 POxEWh83/PEnPWs0mVRgC5CGjnCuVIpJAbcodsWYGSWskFK1Un48ZyEH/32ec2ZcMm/Z
 wltA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796366682; x=1796971482;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=t5crjz+1T5fa9cgjWTzH79An3rWaJYLdmArIYhhRUXU=;
 b=L5oDq4VUb+th5/i0FXHPZEkVT4aT9e7LPq0FXFPRXREV7knpyfM3Z2zWPvjV+aOucI
 0KrnCxxKMwc/N9bNjf/NMHywYAT3TBkNNqHU5lpVYyWmUgPLbGB89zAQ9Me6T0NOLi5G
 yZHSHTTsaYSjblM3H1foCkfTO6rQGYNpEqjfU95gRi6EqIH5tbah+i/pxakDdvCMcWHZ
 nQ7CEkRr5Jw/QC5eTHvHuMkneGfhmbfx/88wtOaMjtvzwP7G53/UMe31NM1g6CNb8ANO
 1IgXQgFPcblXCET+ywU7P/OS+Mxt5cgjnAvmbBcvK7MlDSzrviaW/ZBDIjLiI+5Zoq03
 aciQ==
X-Forwarded-Encrypted: i=1;
 AL+hErESPCZExQFV8hhXnGdamn/Jset6+m1XMcR3B7ge+tisf2DRNUcM+GJmfp5Po+j2CMPEl0dXKCg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFOUz1vyBqmLYIy/eX+BZeXH6oiNEfX1qa+0ouq+iM1CuWFiT28
 hQWEQfkbTZmJY1HUaVXVZdjuR4UiJpLeSHyuw3gEXxsYsMs7EpJ8bCi1UiIvUw8AqSekDrwc2Wq
 WGo4q/Oml3WcYjDdYnT9j8XhKLk/TKc58T+uYsR6Oow==
X-Gm-Gg: AZFdTZcrZ9kY+uGgrspIkPEd27unsC9xfdgCY+9vV6Q3Y5KDM0BcXh0NjE9zdd+YcQp
 zgghkJRNgPg52e959Pry/o6iasI7PO/07zllkNB+ck45VahU02DAXe5miCdQgHCK5r1XqQiaUon
 6AvJV6ut2LyIHvjLTjBNMSzt2bRQORxCwprYc7Ag2hzl/83Bm/Gx9FERTw11rzbdm3qdtWVNbEG
 P6nK38ECS8D9zug6rBGfq5bHdg8ZdBw8eRGE71EloBBSD3J0bkfSpc6vCp8s17jEwzK86YerLME
 FaoS50jwWJ6JVpBxt8fH9TKzb2K+Qk/QuN8BXUASwvOBGVVIvyD1vgL8Yg0vioYS0LFCZeVYWkn
 6PcM2bqfA6DPknWToEsUHTwke8UFmdCnFw6+D+E867eGq8viD7vfmON/iFadB2x5WJ1l2xd9gse
 9MXK/Ih8sltVFPdrlnPMlsi4Nn5gV0hN8qOZaQUeOqNlfxEfxSmjOolywj7b4aFboXF1ecmoWQQ
 NJZmESDcle4eojaDVxTCpWzdyaYMH4D7eQD8ujOqDujyOPp/beEoBiGILgRqt2JZam7Wl9evqjY
 o1iThDYM4fKLFg/VPwzjbi9UhWAMPgfaAziOtLOTkkO3YwkKWLzWqXXlZRRgfmKG2kuWDvAWZZZ
 UwAlnWiQlK5PnojwBxpm9eS6MTvkudhIMsLj/AJ0jCmErWi2kAxIi1cohiHE80h+6DsPu2N6uOx
 eVEVsXh1p9AA4EjVaSlkZIWnNYR1JU7ndELhf75h9mFUJwPDtgoDQsVtxarIUj48CjMG6Y
X-Received: by 2002:a05:690c:588:b0:8b3:2250:aed1 with SMTP id
 00721157ae682-8b66067b594mr6902797b3.26.1796366681720; Thu, 03 Dec 2026
 22:44:41 -0800 (PST)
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
 <CAC_iWjL3m4gAuEQZ0YGrqfdizSRhdz0V7_pZqQxn470pbwDptQ@mail.gmail.com>
 <20261203230232.GD3176972@bill-the-cat>
In-Reply-To: <20261203230232.GD3176972@bill-the-cat>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Fri, 4 Dec 2026 08:44:04 +0200
X-Gm-Features: Aa3M54q4KLWC4a36Ob-NX0WVCJUZNiS15muZXdvIeqCR6HDwnWDVc8p_GC8MkFg
Message-ID: <CAC_iWj+gn6f9XqjegdKBy_7rU8YU2TSzLA=+f538mymYDu3dxA@mail.gmail.com>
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

On Fri, 4 Dec 2026 at 01:02, Tom Rini <trini@konsulko.com> wrote:
>
> On Fri, Dec 04, 2026 at 12:53:01AM +0200, Ilias Apalodimas wrote:
> > On Fri, 4 Dec 2026 at 00:42, Tom Rini <trini@konsulko.com> wrote:
> > >
> > > On Fri, Dec 04, 2026 at 12:27:57AM +0200, Ilias Apalodimas wrote:
> > > > Hi Tom
> > > >
> > > > On Fri, 27 Nov 2026 at 20:46, Tom Rini <trini@konsulko.com> wrote:
> > > > >
> > > > > On Thu, Nov 26, 2026 at 05:14:26PM +0200, Ilias Apalodimas wrote:
> > > > > > Hi both
> > > > > >
> > > > > > On Thu, 26 Nov 2026 at 14:48, Peter Robinson <pbrobinson@gmail.com> wrote:
> > > > > > >
> > > > > > >
> > > > > > >
> > > > > > > On Wed, 25 Nov 2026 at 17:20, Quentin Schulz <quentin.schulz@cherry.de> wrote:
> > > > > > >>
> > > > > > >> Hi Ilias,
> > > > > > >>
> > > > > > >> On 11/25/26 8:41 AM, Ilias Apalodimas wrote:
> > > > > > >> > Linking U-Boot with -pie emits an R_AARCH64_RELATIVE entry for every
> > > > > > >> > pointer that needs fixing up. Each Elf64_Rela entry is 24 bytes, so the
> > > > > > >> > .rela.dyn section ends up being quite large.
> > > > > > >> >
> > > > > > >> > Modern toolchains support packing relative relocations in RELR format
> > > > > > >> > via '-z pack-relative-relocs'. Instead of offset/info/addend tuples,
> > > > > > >> > RELR stores a stream of 64-bit words. An even word is the link-time
> > > > > > >> > address of a word to relocate and an odd word is a bitmap describing
> > > > > > >> > which of the 63 words following the previous address need relocating.
> > > > > > >> > The addend is the value already stored in the place.
> > > > > > >> >
> > > > > > >> > Compiling for QEMU with RELA vs RELR looks something like this:
> > > > > > >> >
> > > > > > >> > $~ readelf -SW u-boot  | grep relr
> > > > > > >> > [ 9] .relr.dyn         RELR            000000000016f970 170970 000960 08   A  0   0  8
> > > > > > >> > $~ readelf -SW u-boot.old  | grep rela
> > > > > > >> > [ 7] .rela.dyn         RELA            0000000000115110 116110 0184f8 18   A  0   0  8
> > > > > > >> >
> > > > > > >> > which is ~98% decrease in the space reloc entries need.
> > > > > > >> >
> > > > > > >> > So let's add a Kconfig option and teach U-Boot RELR.
> > > > > > >> > - pass '-z pack-relative-relocs' to the linker and add .relr.dyn
> > > > > > >> >    in the linker script and the objcopy'ed binary. relr.dyn is still
> > > > > > >> >    overlayed by .bss
> > > > > > >> > - skip checkarmreloc, since we now expect R_AARCH64_RELATIVE entries
> > > > > > >> >    to be packed in .rel*.dyn and older tools don't decode them
> > > > > > >> >    properly
> > > > > > >> > - process .relr.dyn in pie_fixup. It's worth noting that efi runtime
> > > > > > >> >    relocs, due to how ld emits RELR, are now packed in .relr.dyn and
> > > > > > >> >    efi_runtime_relocate() doesn't have to relocate anything.
> > > > > > >> >    A sideeffect is that we can't support  SetVirtualAddressMap and ConvertPointer
> > > > > > >> >    for EFI, but some architectures are already ommitting this call
> > > > > > >> >    (e.g Linux on arm64, openBSD doesn't call it at all). [0]
> > > > > > >> > - process .relr.dyn in relocate_code(). Note that the places are
> > > > > > >> >    link-time addresses, so we still need the link-to-copy offset to find
> > > > > > >> >    them, but the stored value has already been shifted to the run address
> > > > > > >> >    by pie_fixup, so it needs to be adjusted by the run-to-copy offset
> > > > > > >> >
> > > > > > >> > [0] EFI runtime services relocate themselves when the OS calls
> > > > > > >> > SetVirtualAddressMap, using the relocations between
> > > > > > >> > __efi_runtime_rel_start and __efi_runtime_rel_stop. Those are collected
> > > > > > >> > by the linker script from the .rela sections of the runtime code.
> > > > > > >> > RELR packing, however, is done by the linker as a last step and all
> > > > > > >> > relative relocations end up in a single .relr.dyn section for the entire
> > > > > > >> > image. There's no way to emit an equivalent __efi_runtime_relr_start
> > > > > > >> > marker for the runtime region, or emit RELA relocations for the EFI
> > > > > > >> > runtime, so stop advertising SetVirtualAddressMap and ConvertPointer
> > > > > > >> > in the EFI_RT_PROPERTIES_TABLE when RELR is enabled.
> > > > > > >> >
> > > > > > >>
> > > > > > >> 6.4% size reduction for u-boot.itb with RELR enabled on
> > > > > > >> tiger-rk3588_defconfig.
> > > > > > >>
> > > > > > >> $ aarch64-linux-gnu-ld --version
> > > > > > >> GNU ld version 2.47.20260726
> > > > > > >>
> > > > > > >> from Fedora 45.
> > > > > > >>
> > > > > > >> I reached U-Boot proper CLI, which I have been told is sufficient to
> > > > > > >> test this series, so:
> > > > > > >
> > > > > > >
> > > > > > > I agree with enabling this by default, it should be opt out if there's issues.
> > > > > > >
> > > > > > > Looking at various default toolchains across distros (thanks Claude) Ubuntu 22.04 LTS has gcc11/binutils 2.38, RHEL 9 is gcc11/binutils 2.35.2, Debian 12 is gcc12.2/binutils 2.40
> > > > > > >
> > > > > > > All have options for later versions so I think we should be fine to enable by default and error if the toolchain isn't new enough. The reality is a lot of users will be using old U-Boot if they're on ancient distros anyway.
> > > > > > >
> > > > > > >>
> > > > > > >> suggestion: make this transparent to the user
> > > > > > >>
> > > > > > >> We've talked about this in private but wanted to put it in writing so
> > > > > > >> it's available on the mailing list archive. I think it makes more sense
> > > > > > >> to always enable the option (if it's safe!), if the linker supports it.
> > > > > > >> According to
> > > > > > >> https://rfc.archlinux.page/0023-pack-relative-relocs/#motivation, that
> > > > > > >> is GNU ld 2.36 and LLVM 15. We can use the same mechanism as in the
> > > > > > >> kernel, c.f. CC_HAS_UBSAN_BOUNDS_STRICT with def_bool
> > > > > > >> $(cc-option,-fsanitize=bounds-strict).
> > > > > >
> > > > > > I don't think that's a good idea. You turn on an option that promises
> > > > > > to reduce the binary size. You compile but bercause you now made the
> > > > > > linker flags conditional the end user finds an *identical* binary
> > > > > > after enabling the option. I prefer breaking the build so users
> > > > > > understand that this relies on a newer linker. Whether they can update
> > > > > > it or not should not be our problem.
> > > > >
> > > > > So, we should be doing depends on LD_HAS_RELR_SUPPORT in the new options
> > > > > and LD_HAS_RELR_SUPPORT is def_bool ..., and then the new option can be
> > > > > default y.
> > > >
> > > > Ok, I can change thayt
> > > >
> > > > >
> > > > > > >> What I don't like about it is that if it's default off, nobody will turn
> > > > > > >> it on. If it's on and we force the option like in this patch, then
> > > > > > >> builds will fail on older toolchains. I bet most people don't know where
> > > > > > >> to get a newer toolchain than the one they have from their distro, or
> > > > > > >> how to install it so lots of headaches for people I guess. If we stay
> > > > > > >> with this solution here, is there a way to tell the user how to fix it
> > > > > > >> (either via a Make message, or at least a comment next to the places
> > > > > > >> where we set the flag?)
> > > > > >
> > > > > > There should be enough explanation in the commit message and Kconfig
> > > > > > option why this is not enabled by default.
> > > > > > TL;DR there are implications wrt to EFI if you enable RELR that do not
> > > > > > affect Linux for arm64, but Linux is not the only OS we boot. Since we
> > > > > > have it documented, I'd rather leave the option off, at least till the
> > > > > > EFI implications are gone.
> > > > >
> > > > > Are the EFI implications something we can / will resolve, or should we
> > > > > be asking the other OSes?
> > > >
> > > > We can but it requires many more changes in the EFI subsystem.
> > > >
> > > > >  Or, since the BSD folks do make it easy enough
> > > > > to try them out, should the pushback be on you to fire up an installer
> > > > > image or two? Or... is this something that won't blow up immediately and
> > > > > rather you'd have to do some non-trivial testing to confirm?
> > > >
> > > > In theory (if the OS isn't buggy), nothing will blow up. When RELR is
> > > > enabled SetVirtualAddressMap is marked as unsupported. So worst case
> > > > is the OS will end up running without them. OS'es that avoid calling
> > > > it, just map RT servives 1:1 already and work fine
> > >
> > > It sounds like we should document the needed EFI change then, but not
> > > proactively do it?
> >
> > Sure, but where? In the commit message? docs?
>
> How about doc/api/efi.rst ? But..

I don't mind, OTOH the commit message explains enough already, I could
just expand it.

>
> >
> > > But to try and be clearer, is it easy to test at
> > > run-time (in the OS) or a quick grep around the kernel sources, if say a
> > > BSD is relying on SetVirtualAddressMap being supported, today?
> >
> > From memory, openBSD doesn't, but FreeBSD does. I can double check
> > tomorrow, but that was the main reason I wanted the feature to be opt
> > in for now.
>
> Ah, OK. So some FOSS OSes do need it. OK, yes. Is it a lot of work
> that's needed, or just a bit more sit down and do it work?

It requires significant work. We'll have to move all of the code
that's annotated with efi_runtime_* in a different folder, compile it
as an object and partially link it to U-Boot.  What we currently do
under RELA is keep a separate section of efi_runtime* code and we
relocate that part only during SVAM. However, the RELR changes are
orthogonal. We can still pull this for anyone that *knows* he is
booting an OS that doesn't call SVAM, but keep it opt-in, and then
enable it by default once the EFI problems are gone.

Cheers
/Ilias

>  April and
> it's merge window are still not close.
>
> --
> Tom
