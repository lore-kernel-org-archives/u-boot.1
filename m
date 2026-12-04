Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D44D606A333
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 15:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iLDZJgWk;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=oDMV6fqq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60F8840EBD;
	Fri,  4 Dec 2026 15:12:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UwALCr69k36V; Fri,  4 Dec 2026 15:12:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EB74140EB9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796397147;
	b=bP4Im18pc+ICL+KX/EoPtSMWenfKlXs8B4gJKdCo7TOkBARz6cAEfPeQguxXVs9eXUBf
	 /5Uqmrv4k+O/ENjmRe2ysyLYBBtmIkcyyrRQgaGz4tfHEpIXSaeHeY1ijpLp7rwN9oFnU
	 /RmxFjCDcZHUFO0jwNi5FCIl9mI8gh1rRSuhlo32OunuPD/wclm/eir0YGaOtr7KP7ZOI
	 rBJpXbSBfV62hjU0P5kJN+bnflzgH83SP4eyDH8GNha9veZjucY5ycKfw6b13WO9jMGvU
	 CUuvFnHBqGuV8sI9ZIxGirxzkJFg/eYBXKO2mRFueyxZsKJTpGrpGlh5j9LFD4vuRQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796397147;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Jr8jXVQ4lIZlij8iHBmk9/lcugu69QIpHaD5QnHY0wo=;
	b=YO0TU4vxjsioLO1b1ssnntEByIgO8XKGUbx8MqZNvCpjsiRci16YMSqtuJ7Ya/t/dbr1
	 nDSDyya30CmKpbcL8raoQKtD38y1J/HJE3CmU+uP8giykwAU5oURTgbuSDGV16b8BsSuy
	 XBdA1g2+pjTnVoBaw/sqB6mbiai7Um89X+bUHG5p2vfiK0JUt9/3V5eqmOM97iesFr71l
	 iF91yUIk+A0x2qkx+azan576d7dGuRbgK48RK577gZtJrZZagmjZPwD+pPIKL3+J9EXD1
	 rXEVJdSOBUeaa8K1wZQiMbMWH5cFhSn9WyNfdCDIXolf0rCEU/mwmrPfJOKXpH6XcRQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796397147;
	bh=Jr8jXVQ4lIZlij8iHBmk9/lcugu69QIpHaD5QnHY0wo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iLDZJgWksulw/iOnGkskI6hS8eGZ0eOPAANW1q+nQoaisj8C9f//jmpODywsWpiAV
	 dIUG5Lseln1BPZYZEcEQLjabBq56Mu5H35M/z4rwdu1luZRPj6tSIV2RTTj9ziFsVc
	 dTVfG91byDkVDYWyA+Tu4kZWtc/eeJU8/hE4HBE88fIeD4A91Fk5yaPfTbTVy0KTNZ
	 3fHnbSHtb95gFz/AYgDz9gPQ+PCIC/yUpcc78wuO6ofl8/zFVveWdgINUaATIQbYM0
	 KbxYZRjXdy9fcgfOTyA7tV2lOO2Nbv07SFiwj6dJ3WFChWheVJ+SF/JlVyqZpacNL8
	 1/aWKCAzrfAGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EB74140EB9;
	Fri,  4 Dec 2026 15:12:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D16F5120
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 15:12:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CF1A98607B
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 15:12:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lw2nlKapLh3r for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 15:12:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7D43786079
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::7"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::7;
 helo=mail-oo2-x07.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=oDMV6fqq
Received: from mail-oo2-x07.google.com (mail-oo2-x07.google.com
 [IPv6:2607:f8b0:4864:31::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7D43786079
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 15:12:23 +0000 (UTC)
Received: by mail-oo2-x07.google.com with SMTP id
 46e09a7af769-861b66a5ac3so198299a34.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 07:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796397143; x=1797001943;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Jr8jXVQ4lIZlij8iHBmk9/lcugu69QIpHaD5QnHY0wo=;
 b=oDMV6fqqx/JVMVGvuctfNvZEpzDjZspahMfVHqXUHG2jfxkKvGbqBw0WoVmV8/erEn
 ycZyon8s+J4+k/OiQ6wVXiTQHdupkOC3sTZQ6/KocDrkvXKzCe4niHYSSEtcGynnWTnL
 pPKilXCX6q7IDMwJEOcS/G5X3bPqJ3UeBh2FM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796397143; x=1797001943;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Jr8jXVQ4lIZlij8iHBmk9/lcugu69QIpHaD5QnHY0wo=;
 b=BXrJRMJoiK3l8XpF1WH4YDilKYVpzuxosUS63jaPuNoj8bk9k9P9WzISYwAAt2Mrr1
 hrXSAgTUQc4SF3SGpVDBxpxIqRxzd2limil+VBlTgCzXzZR1nWHxabsSjpWrcaJ/Dodx
 E2TOsgKK9htRTbheQK88TUbYiSghz1cvqiReKpqqcPRzIa02C1XuXulHPbu+pFe7o9fa
 bAwWldYi3xzEF672rf8WF9AnIidLtSxCftxSy90EOawN8fOcTJqKSQYcEJV2kpSHFFt9
 Bl5jDz8MEA0LdEU3Fi01x4A4CftUduoKeFo28N2sWgcvgc41aQfHDVinzv7CPnO9kGfB
 Vcig==
X-Forwarded-Encrypted: i=1;
 AL+hErHQ49nDps5mdVrEOOGNz0atJtvKelfQshjQXmmM+Enax05Ozw1xAQVzNC4kRAlLmuKRYtK6FBc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+FvDXyE222AfYsyGRV/F3Lf/5++i7LpZEGBC1l2oJ9Q2CY/3h2
 +ssWZrXlJrjJ1BRzgjBvb3CmJgetqU1hjiRPcVWRJjJ65gmCmnrEj+rb2Qk/Emb74r8=
X-Gm-Gg: AZFdTZfnDGHny1dtR7YnRITba1WygDt/lh5NDrdTGexbySi+R1WvA4t4J+Im1Zppf6J
 ziJazIsbQro9Im7ubYCQlCTbGGqUA/M0QdPpHqZxHukHenB4MZsvNV2qR8nQGxN2hlCeipLhvIF
 YGrR9wjAgUinwLoPwefzVwbGbdwo+XOTFd2OcdHPzYdV2rE5BtRveA36VjsjZt/gi/j0R1+S5bI
 +adjGL7dDFFKgfFfoYuIpGIG8wXBZ1V0BBxaSUvlEBseCqfHUt1BbW6jL+tkcybQXry8NvhLQ2U
 kUrsD1O9rGl5zDmZpg/UVcS1dW+oVTszJlj3gJfczU4i3bl9ONZ6nHZqxiGCPNunsPkZ4MgCiqj
 5ztQG62UYOMulw1kWpUSoHSoCc18G061sCHO8HzAMHAys7TUHcQvlg59GyKFtOL+7/8NFiJu6xj
 sme0X5s/7R5m4sP40L7uGHoPi+S5kNZ01rT4yTTzm8N/GOIMqbHHE0d7C/yru6a9IIE8HfEbJ8w
 LFmcE7hF+BwnP9sCGyuJDIcqNl086fu79UGj19Cd+5ngG45GxdJTZI9WBcDccBq+BmZch9b4dnz
 WpyShYC9VxeijD8AZNYi9CxjlZQuWqwp6TUMwp7KGS+xbKGvQxwt+KLZG/F239br0UBVzdnPRuZ
 KZhBPd/AwRoRQmYx3YmbIHuTFaDl5C2O5CuWxv34We9VnDxNk1HA6sxt0tn0oVPxTmwynMSvUMa
 tvhRLfwNj4vYfIQdhacl9Le0mwht+4BZc=
X-Received: by 2002:a05:6820:80e:b0:71a:fe11:aa36 with SMTP id
 006d021491bc7-71bf21c08f5mr1927066eaf.63.1796397142431; 
 Fri, 04 Dec 2026 07:12:22 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm2493661eaf.6.2026.12.04.07.12.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 07:12:21 -0800 (PST)
Date: Fri, 4 Dec 2026 09:12:19 -0600
From: Tom Rini <trini@konsulko.com>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Peter Robinson <pbrobinson@gmail.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 richard.henderson@linaro.org, casey.connolly@linaro.org,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH 2/2] arm64: Add RELR relocs
Message-ID: <20261204151219.GF3176972@bill-the-cat>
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="sgPplN6A2VFpU4eM"
Content-Disposition: inline
In-Reply-To: <CAC_iWj+gn6f9XqjegdKBy_7rU8YU2TSzLA=+f538mymYDu3dxA@mail.gmail.com>
X-Clacks-Overhead: GNU Terry Pratchett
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


--sgPplN6A2VFpU4eM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2026 at 08:44:04AM +0200, Ilias Apalodimas wrote:
> On Fri, 4 Dec 2026 at 01:02, Tom Rini <trini@konsulko.com> wrote:
> >
> > On Fri, Dec 04, 2026 at 12:53:01AM +0200, Ilias Apalodimas wrote:
> > > On Fri, 4 Dec 2026 at 00:42, Tom Rini <trini@konsulko.com> wrote:
> > > >
> > > > On Fri, Dec 04, 2026 at 12:27:57AM +0200, Ilias Apalodimas wrote:
> > > > > Hi Tom
> > > > >
> > > > > On Fri, 27 Nov 2026 at 20:46, Tom Rini <trini@konsulko.com> wrote:
> > > > > >
> > > > > > On Thu, Nov 26, 2026 at 05:14:26PM +0200, Ilias Apalodimas wrot=
e:
> > > > > > > Hi both
> > > > > > >
> > > > > > > On Thu, 26 Nov 2026 at 14:48, Peter Robinson <pbrobinson@gmai=
l.com> wrote:
> > > > > > > >
> > > > > > > >
> > > > > > > >
> > > > > > > > On Wed, 25 Nov 2026 at 17:20, Quentin Schulz <quentin.schul=
z@cherry.de> wrote:
> > > > > > > >>
> > > > > > > >> Hi Ilias,
> > > > > > > >>
> > > > > > > >> On 11/25/26 8:41 AM, Ilias Apalodimas wrote:
> > > > > > > >> > Linking U-Boot with -pie emits an R_AARCH64_RELATIVE ent=
ry for every
> > > > > > > >> > pointer that needs fixing up. Each Elf64_Rela entry is 2=
4 bytes, so the
> > > > > > > >> > .rela.dyn section ends up being quite large.
> > > > > > > >> >
> > > > > > > >> > Modern toolchains support packing relative relocations i=
n RELR format
> > > > > > > >> > via '-z pack-relative-relocs'. Instead of offset/info/ad=
dend tuples,
> > > > > > > >> > RELR stores a stream of 64-bit words. An even word is th=
e link-time
> > > > > > > >> > address of a word to relocate and an odd word is a bitma=
p describing
> > > > > > > >> > which of the 63 words following the previous address nee=
d relocating.
> > > > > > > >> > The addend is the value already stored in the place.
> > > > > > > >> >
> > > > > > > >> > Compiling for QEMU with RELA vs RELR looks something lik=
e this:
> > > > > > > >> >
> > > > > > > >> > $~ readelf -SW u-boot  | grep relr
> > > > > > > >> > [ 9] .relr.dyn         RELR            000000000016f970 =
170970 000960 08   A  0   0  8
> > > > > > > >> > $~ readelf -SW u-boot.old  | grep rela
> > > > > > > >> > [ 7] .rela.dyn         RELA            0000000000115110 =
116110 0184f8 18   A  0   0  8
> > > > > > > >> >
> > > > > > > >> > which is ~98% decrease in the space reloc entries need.
> > > > > > > >> >
> > > > > > > >> > So let's add a Kconfig option and teach U-Boot RELR.
> > > > > > > >> > - pass '-z pack-relative-relocs' to the linker and add .=
relr.dyn
> > > > > > > >> >    in the linker script and the objcopy'ed binary. relr.=
dyn is still
> > > > > > > >> >    overlayed by .bss
> > > > > > > >> > - skip checkarmreloc, since we now expect R_AARCH64_RELA=
TIVE entries
> > > > > > > >> >    to be packed in .rel*.dyn and older tools don't decod=
e them
> > > > > > > >> >    properly
> > > > > > > >> > - process .relr.dyn in pie_fixup. It's worth noting that=
 efi runtime
> > > > > > > >> >    relocs, due to how ld emits RELR, are now packed in .=
relr.dyn and
> > > > > > > >> >    efi_runtime_relocate() doesn't have to relocate anyth=
ing.
> > > > > > > >> >    A sideeffect is that we can't support  SetVirtualAddr=
essMap and ConvertPointer
> > > > > > > >> >    for EFI, but some architectures are already ommitting=
 this call
> > > > > > > >> >    (e.g Linux on arm64, openBSD doesn't call it at all).=
 [0]
> > > > > > > >> > - process .relr.dyn in relocate_code(). Note that the pl=
aces are
> > > > > > > >> >    link-time addresses, so we still need the link-to-cop=
y offset to find
> > > > > > > >> >    them, but the stored value has already been shifted t=
o the run address
> > > > > > > >> >    by pie_fixup, so it needs to be adjusted by the run-t=
o-copy offset
> > > > > > > >> >
> > > > > > > >> > [0] EFI runtime services relocate themselves when the OS=
 calls
> > > > > > > >> > SetVirtualAddressMap, using the relocations between
> > > > > > > >> > __efi_runtime_rel_start and __efi_runtime_rel_stop. Thos=
e are collected
> > > > > > > >> > by the linker script from the .rela sections of the runt=
ime code.
> > > > > > > >> > RELR packing, however, is done by the linker as a last s=
tep and all
> > > > > > > >> > relative relocations end up in a single .relr.dyn sectio=
n for the entire
> > > > > > > >> > image. There's no way to emit an equivalent __efi_runtim=
e_relr_start
> > > > > > > >> > marker for the runtime region, or emit RELA relocations =
for the EFI
> > > > > > > >> > runtime, so stop advertising SetVirtualAddressMap and Co=
nvertPointer
> > > > > > > >> > in the EFI_RT_PROPERTIES_TABLE when RELR is enabled.
> > > > > > > >> >
> > > > > > > >>
> > > > > > > >> 6.4% size reduction for u-boot.itb with RELR enabled on
> > > > > > > >> tiger-rk3588_defconfig.
> > > > > > > >>
> > > > > > > >> $ aarch64-linux-gnu-ld --version
> > > > > > > >> GNU ld version 2.47.20260726
> > > > > > > >>
> > > > > > > >> from Fedora 45.
> > > > > > > >>
> > > > > > > >> I reached U-Boot proper CLI, which I have been told is suf=
ficient to
> > > > > > > >> test this series, so:
> > > > > > > >
> > > > > > > >
> > > > > > > > I agree with enabling this by default, it should be opt out=
 if there's issues.
> > > > > > > >
> > > > > > > > Looking at various default toolchains across distros (thank=
s Claude) Ubuntu 22.04 LTS has gcc11/binutils 2.38, RHEL 9 is gcc11/binutil=
s 2.35.2, Debian 12 is gcc12.2/binutils 2.40
> > > > > > > >
> > > > > > > > All have options for later versions so I think we should be=
 fine to enable by default and error if the toolchain isn't new enough. The=
 reality is a lot of users will be using old U-Boot if they're on ancient d=
istros anyway.
> > > > > > > >
> > > > > > > >>
> > > > > > > >> suggestion: make this transparent to the user
> > > > > > > >>
> > > > > > > >> We've talked about this in private but wanted to put it in=
 writing so
> > > > > > > >> it's available on the mailing list archive. I think it mak=
es more sense
> > > > > > > >> to always enable the option (if it's safe!), if the linker=
 supports it.
> > > > > > > >> According to
> > > > > > > >> https://rfc.archlinux.page/0023-pack-relative-relocs/#moti=
vation, that
> > > > > > > >> is GNU ld 2.36 and LLVM 15. We can use the same mechanism =
as in the
> > > > > > > >> kernel, c.f. CC_HAS_UBSAN_BOUNDS_STRICT with def_bool
> > > > > > > >> $(cc-option,-fsanitize=3Dbounds-strict).
> > > > > > >
> > > > > > > I don't think that's a good idea. You turn on an option that =
promises
> > > > > > > to reduce the binary size. You compile but bercause you now m=
ade the
> > > > > > > linker flags conditional the end user finds an *identical* bi=
nary
> > > > > > > after enabling the option. I prefer breaking the build so use=
rs
> > > > > > > understand that this relies on a newer linker. Whether they c=
an update
> > > > > > > it or not should not be our problem.
> > > > > >
> > > > > > So, we should be doing depends on LD_HAS_RELR_SUPPORT in the ne=
w options
> > > > > > and LD_HAS_RELR_SUPPORT is def_bool ..., and then the new optio=
n can be
> > > > > > default y.
> > > > >
> > > > > Ok, I can change thayt
> > > > >
> > > > > >
> > > > > > > >> What I don't like about it is that if it's default off, no=
body will turn
> > > > > > > >> it on. If it's on and we force the option like in this pat=
ch, then
> > > > > > > >> builds will fail on older toolchains. I bet most people do=
n't know where
> > > > > > > >> to get a newer toolchain than the one they have from their=
 distro, or
> > > > > > > >> how to install it so lots of headaches for people I guess.=
 If we stay
> > > > > > > >> with this solution here, is there a way to tell the user h=
ow to fix it
> > > > > > > >> (either via a Make message, or at least a comment next to =
the places
> > > > > > > >> where we set the flag?)
> > > > > > >
> > > > > > > There should be enough explanation in the commit message and =
Kconfig
> > > > > > > option why this is not enabled by default.
> > > > > > > TL;DR there are implications wrt to EFI if you enable RELR th=
at do not
> > > > > > > affect Linux for arm64, but Linux is not the only OS we boot.=
 Since we
> > > > > > > have it documented, I'd rather leave the option off, at least=
 till the
> > > > > > > EFI implications are gone.
> > > > > >
> > > > > > Are the EFI implications something we can / will resolve, or sh=
ould we
> > > > > > be asking the other OSes?
> > > > >
> > > > > We can but it requires many more changes in the EFI subsystem.
> > > > >
> > > > > >  Or, since the BSD folks do make it easy enough
> > > > > > to try them out, should the pushback be on you to fire up an in=
staller
> > > > > > image or two? Or... is this something that won't blow up immedi=
ately and
> > > > > > rather you'd have to do some non-trivial testing to confirm?
> > > > >
> > > > > In theory (if the OS isn't buggy), nothing will blow up. When REL=
R is
> > > > > enabled SetVirtualAddressMap is marked as unsupported. So worst c=
ase
> > > > > is the OS will end up running without them. OS'es that avoid call=
ing
> > > > > it, just map RT servives 1:1 already and work fine
> > > >
> > > > It sounds like we should document the needed EFI change then, but n=
ot
> > > > proactively do it?
> > >
> > > Sure, but where? In the commit message? docs?
> >
> > How about doc/api/efi.rst ? But..
>=20
> I don't mind, OTOH the commit message explains enough already, I could
> just expand it.
>=20
> >
> > >
> > > > But to try and be clearer, is it easy to test at
> > > > run-time (in the OS) or a quick grep around the kernel sources, if =
say a
> > > > BSD is relying on SetVirtualAddressMap being supported, today?
> > >
> > > From memory, openBSD doesn't, but FreeBSD does. I can double check
> > > tomorrow, but that was the main reason I wanted the feature to be opt
> > > in for now.
> >
> > Ah, OK. So some FOSS OSes do need it. OK, yes. Is it a lot of work
> > that's needed, or just a bit more sit down and do it work?
>=20
> It requires significant work. We'll have to move all of the code
> that's annotated with efi_runtime_* in a different folder, compile it
> as an object and partially link it to U-Boot.  What we currently do
> under RELA is keep a separate section of efi_runtime* code and we
> relocate that part only during SVAM. However, the RELR changes are
> orthogonal. We can still pull this for anyone that *knows* he is
> booting an OS that doesn't call SVAM, but keep it opt-in, and then
> enable it by default once the EFI problems are gone.

There's annotations in 18 files, but a few of them aren't arm. If we
*only* need to refactor the files, that doesn't sound too bad, and we
should be able to keep the directory structure and manipulate the link
flags for making one object which is then linked to built-in.o, yes? I
thought there were examples of that but I don't see one quickly. Because
I'd really rather do all this at once, rather than RELR now and fix EFI
later, since EFI is default and it's not a commercial OS that needs it,
but another FOSS OS.

--=20
Tom

--sgPplN6A2VFpU4eM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxLYTwAKCRAr4qD1Cr/k
CkgCAP4wcEvGlWYNyV+F5MYOUe5HVM3p/sx9MipzLp5MiF87+QD/S3xHQBaUpLMt
Nodwx5JeRWBXcn3XkwuTr76T/jmBYwE=
=7JNi
-----END PGP SIGNATURE-----

--sgPplN6A2VFpU4eM--
